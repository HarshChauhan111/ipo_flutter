import 'package:flutter/material.dart';
import '../../services/pan_service.dart';
import '../../widgets/add_pan_dialog.dart';
import 'pans_list_view.dart';

class PANsPage extends StatefulWidget {
  const PANsPage({super.key});

  @override
  State<PANsPage> createState() => _PANsPageState();
}

class _PANsPageState extends State<PANsPage> {
  final _listViewKey = GlobalKey<PANsListViewState>();

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text("PANs"),
      ),
      body: PANsListView(key: _listViewKey),
      floatingActionButton: FloatingActionButton(
        onPressed: () async {
          try {
            final result = await showDialog<String>(
              context: context,
              builder: (context) => const AddPANDialog(),
            );
            
            if (result != null) {
              final panService = PANService();
              await panService.addPAN(result);
              if (context.mounted) {
                _listViewKey.currentState?.refreshPans();
                ScaffoldMessenger.of(context).showSnackBar(
                  const SnackBar(
                    content: Text("PAN added successfully"),
                    behavior: SnackBarBehavior.floating,
                  ),
                );
              }
            }
          } catch (e) {
            if (context.mounted) {
              ScaffoldMessenger.of(context).showSnackBar(
                SnackBar(
                  content: Text(e.toString()),
                  backgroundColor: Colors.red,
                  behavior: SnackBarBehavior.floating,
                ),
              );
            }
          }
        },
        child: const Icon(Icons.add),
      ),
    );
  }
}
