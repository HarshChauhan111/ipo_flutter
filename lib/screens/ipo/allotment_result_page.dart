import 'package:flutter/material.dart';
import '../../services/pan_service.dart';

import 'package:http/http.dart' as http;
import 'dart:convert';
import 'package:flutter_dotenv/flutter_dotenv.dart';

class AllotmentResultPage extends StatefulWidget {
  final String companyName;

  const AllotmentResultPage({
    super.key,
    required this.companyName,
  });

  @override
  State<AllotmentResultPage> createState() => _AllotmentResultPageState();
}

class _AllotmentResultPageState extends State<AllotmentResultPage> {
  final PANService _panService = PANService();
 
  late Future<List<Map<String, dynamic>>> _allotmentResults;

  @override
  void initState() {
    super.initState();
    _allotmentResults = _fetchAllotments();
  }


Future<List<Map<String, dynamic>>> _fetchAllotments() async {
  try {
    // 1️⃣ Get stored PANs
    final storedPANs = await _panService.getPANs();
    final storedSet = storedPANs.map((p) => p.number.trim().toUpperCase()).toSet();

    if (storedSet.isEmpty) return [];

    // 2️⃣ Build API URL with all stored PANs
    final panParam = storedSet.join(',');
    final url = dotenv.env['ALLOTMENT_CHECK_URL'];
    final apiUrl = Uri.parse('$url=11800?PAN=$panParam');

    

    // 3️⃣ Call API
    final response = await http.get(apiUrl);
    if (response.statusCode != 200) {
      throw Exception("Failed to fetch allotments (status ${response.statusCode})");
    }

    final apiData = jsonDecode(response.body) as List;
   

    // 4️⃣ Build results based on API response
    final results = storedSet.map((pan) {
      // Find this PAN in API response
      final apiPanData = apiData.firstWhere(
        (e) => e['pan']?.toString().trim().toUpperCase() == pan,
        orElse: () => null,
      );

      String status;

      if (apiPanData == null ||
          apiPanData['allotment'] == null ||
          apiPanData['error'] != null) {
        status = 'Not Allotted';
      } else {
        status = 'Allotted';
      }

      return {
        'pan': pan,
        'status': status,
      };
    }).toList();

   
    return results;
  } catch (e) {
   
    return [
      {'pan': 'N/A', 'status': 'Error: $e'}
    ];
  }
}



  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text('Allotments for ${widget.companyName}'),
      ),
      body: FutureBuilder<List<Map<String, dynamic>>>(
        future: _allotmentResults,
        builder: (context, snapshot) {
          if (snapshot.connectionState == ConnectionState.waiting) {
            return const Center(child: CircularProgressIndicator());
          }

          if (snapshot.hasError) {
            return Center(child: Text('Error: ${snapshot.error}'));
          }

          final results = snapshot.data ?? [];

          return ListView.builder(
            padding: const EdgeInsets.all(16),
            itemCount: results.length,
            itemBuilder: (context, index) {
              final result = results[index];
              final isAllotted = result['status'] == 'Allotted';

              return Card(
                margin: const EdgeInsets.only(bottom: 16),
                child: Padding(
                  padding: const EdgeInsets.all(16.0),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        'PAN: ${result['pan']}',
                        style: Theme.of(context).textTheme.titleMedium,
                      ),
                      const Divider(height: 24),
                      Container(
                        padding: const EdgeInsets.all(12),
                        decoration: BoxDecoration(
                          color: isAllotted
                              ? Colors.green.withValues(alpha:0.1)
                              : Colors.red.withValues(alpha:0.1),
                          borderRadius: BorderRadius.circular(8),
                        ),
                        child: Row(
                          children: [
                            Icon(
                              isAllotted
                                  ? Icons.check_circle_outline
                                  : Icons.cancel_outlined,
                              color: isAllotted ? Colors.green : Colors.red,
                            ),
                            const SizedBox(width: 12),
                            Expanded(
                              child: Text(
                                result['status'],
                                style: TextStyle(
                                  color: isAllotted
                                      ? Colors.green[800]
                                      : Colors.red[800],
                                  fontWeight: FontWeight.bold,
                                  fontSize: 16,
                                ),
                              ),
                            ),
                          ],
                        ),
                      ),
                    ],
                  ),
                ),
              );
            },
          );
        },
      ),
    );
  }
}
