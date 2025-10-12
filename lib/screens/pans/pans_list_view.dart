import 'package:flutter/material.dart';
import '../../models/pan_model.dart';
import '../../services/pan_service.dart';

class PANsListView extends StatefulWidget {
  const PANsListView({super.key});

  @override
  PANsListViewState createState() => PANsListViewState();
}

class PANsListViewState extends State<PANsListView> {
  final PANService _panService = PANService();
  late Future<List<PAN>> _pansFuture;

  @override
  void initState() {
    super.initState();
    refreshPans();
  }

  void refreshPans() {
    setState(() {
      _pansFuture = _panService.getPANs();
    });
  }

  @override
  Widget build(BuildContext context) {
    return RefreshIndicator(
      onRefresh: () async {
        refreshPans();
      },
      child: FutureBuilder<List<PAN>>(
        future: _pansFuture,
        builder: (context, snapshot) {
          if (snapshot.connectionState == ConnectionState.waiting) {
            return const Center(child: CircularProgressIndicator());
          }

          if (!snapshot.hasData || snapshot.data!.isEmpty) {
            return ListView(
              children: const [
                SizedBox(height: 200),
                Center(
                  child: Column(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      Icon(Icons.credit_card, size: 64, color: Colors.grey),
                      SizedBox(height: 16),
                      Text(
                        'No PANs saved',
                        style: TextStyle(
                          fontSize: 18,
                          color: Colors.grey,
                        ),
                      ),
                    ],
                  ),
                ),
              ],
            );
          }

          final pans = snapshot.data!;
          return ListView.builder(
            padding: const EdgeInsets.all(12),
            itemCount: pans.length,
            itemBuilder: (context, index) {
              final pan = pans[index];
              return Dismissible(
                key: Key(pan.id),
                direction: DismissDirection.endToStart,
                background: Container(
                  alignment: Alignment.centerRight,
                  padding: const EdgeInsets.only(right: 20),
                  color: Colors.red,
                  child: const Icon(
                    Icons.delete_sweep,
                    color: Colors.white,
                  ),
                ),
                onDismissed: (direction) async {
                  await _panService.deletePAN(pan.id);
                  refreshPans();
                  if (context.mounted) {
                    ScaffoldMessenger.of(context).showSnackBar(
                      SnackBar(
                        content: Text('${pan.number} deleted'),
                        action: SnackBarAction(
                          label: 'Undo',
                          onPressed: () async {
                            await _panService.addPAN(pan.number);
                            refreshPans();
                          },
                        ),
                      ),
                    );
                  }
                },
                child: Card(
                  elevation: 2,
                  margin: const EdgeInsets.symmetric(vertical: 4),
                  child: ListTile(
                    leading: Container(
                      width: 40,
                      height: 40,
                      decoration: BoxDecoration(
                        color: Theme.of(context).primaryColor.withValues(alpha: 0.1),
                        borderRadius: BorderRadius.circular(8),
                      ),
                      child: Center(
                        child: Text(
                          pan.number[0],
                          style: TextStyle(
                            fontSize: 20,
                            fontWeight: FontWeight.bold,
                            color: Theme.of(context).primaryColor,
                          ),
                        ),
                      ),
                    ),
                    title: Text(
                      pan.number,
                      style: const TextStyle(
                        fontSize: 16,
                        fontWeight: FontWeight.w500,
                      ),
                    ),
                    subtitle: Text(
                      'Added on ${_formatDate(pan.id)}',
                      style: TextStyle(
                        color: Colors.grey[600],
                        fontSize: 12,
                      ),
                    ),
                  ),
                ),
              );
            },
          );
        },
      ),
    );
  }

  String _formatDate(String id) {
    final date = DateTime.fromMillisecondsSinceEpoch(int.parse(id));
    return '${date.day}/${date.month}/${date.year}';
  }
}
