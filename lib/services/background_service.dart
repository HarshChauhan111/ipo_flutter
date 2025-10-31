import 'dart:convert';
import 'package:flutter_secure_storage/flutter_secure_storage.dart';
import 'package:workmanager/workmanager.dart';
import 'ipo_service.dart';
import 'notification_service.dart';

const String taskName = 'checkNewIPOs';

class BackgroundService {
  static const FlutterSecureStorage _storage = FlutterSecureStorage();

  static void callbackDispatcher() {
    Workmanager().executeTask((task, inputData) async {
      try {
        await NotificationService.initialize();

        final service = IPOService();

        // Fetch upcoming IPOs
        final upcomingIPOs = await service.fetchIPOs('upcoming');
        final allottedIPOs = await service.fetchIPOs('allotted');

        // Get stored IPO IDs
        final storedUpcoming = await _getStoredIPOs('upcoming');
        final storedAllotted = await _getStoredIPOs('allotted');

        // Check for new upcoming IPOs
        final newUpcoming = upcomingIPOs.where((ipo) => !storedUpcoming.contains(ipo.companyId)).toList();
        if (newUpcoming.isNotEmpty) {
          await NotificationService.showNotification(
            id: 1,
            title: 'New Upcoming IPO',
            body: '${newUpcoming.length} new upcoming IPO(s) available: ${newUpcoming.map((e) => e.cleanName).join(', ')}',
          );
        }

        // Check for new allotted IPOs
        final newAllotted = allottedIPOs.where((ipo) => !storedAllotted.contains(ipo.companyId)).toList();
        if (newAllotted.isNotEmpty) {
          await NotificationService.showNotification(
            id: 2,
            title: 'New Allotted IPO',
            body: '${newAllotted.length} new allotted IPO(s): ${newAllotted.map((e) => e.cleanName).join(', ')}',
          );
        }

        // Update stored IPOs
        await _storeIPOs('upcoming', upcomingIPOs.map((e) => e.companyId).toList());
        await _storeIPOs('allotted', allottedIPOs.map((e) => e.companyId).toList());

        return Future.value(true);
      } catch (e) {
        
        return Future.value(false);
      }
    });
  }

  static Future<void> initialize() async {
    await Workmanager().initialize(callbackDispatcher, isInDebugMode: true);
    await Workmanager().registerPeriodicTask(
      taskName,
      taskName,
      frequency: const Duration(hours: 1), // Check every hour
    );
  }

  // Test function to manually trigger notification
  static Future<void> testNotification() async {
    await NotificationService.initialize();
    await NotificationService.showNotification(
      id: 999,
      title: 'Test Notification',
      body: 'This is a test notification for new IPOs.',
    );
  }

  static Future<List<String>> _getStoredIPOs(String type) async {
    final data = await _storage.read(key: 'ipo_$type');
    if (data == null) return [];
    return List<String>.from(jsonDecode(data));
  }

  static Future<void> _storeIPOs(String type, List<String> ids) async {
    await _storage.write(key: 'ipo_$type', value: jsonEncode(ids));
  }
}

  