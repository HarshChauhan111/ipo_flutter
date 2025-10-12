import 'package:flutter/material.dart';
import '../../models/ipo_model.dart';
import '../../services/ipo_service.dart';
import '../../widgets/ipo_card.dart';

class IPOListView extends StatefulWidget {
  final String title;

  const IPOListView({super.key, required this.title});

  @override
  State<IPOListView> createState() => _IPOListViewState();
}

class _IPOListViewState extends State<IPOListView> {
  late Future<List<IPOModel>> futureIPOs;

  @override
  void initState() {
    super.initState();
    futureIPOs = IPOService().fetchIPOs(widget.title);
  }

  @override
  Widget build(BuildContext context) {
    return FutureBuilder<List<IPOModel>>(
      future: futureIPOs,
      builder: (context, snapshot) {
        if (snapshot.connectionState == ConnectionState.waiting) {
          return const Center(child: CircularProgressIndicator());
        } else if (snapshot.hasError) {
          return Center(child: Text("Error: ${snapshot.error}"));
        } else if (!snapshot.hasData || snapshot.data!.isEmpty) {
          return const Center(child: Text("No IPOs available"));
        }

        final ipos = snapshot.data!;
        return ListView.builder(
          padding: const EdgeInsets.all(12),
          itemCount: ipos.length,
          itemBuilder: (context, index) {
            final ipo = ipos[index];
            return IPOCard(
              ipo: ipo,
              onTap: () {
                ScaffoldMessenger.of(context).showSnackBar(
                  SnackBar(
                    content: Text(
                      "Selected ${ipo.name}",
                      style: const TextStyle(color: Colors.white), // ✅ text color
                    ),
                    backgroundColor: Colors.lightBlue, // ✅ background color
                    behavior: SnackBarBehavior.floating, // optional (nice floating style)
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(12), // rounded corners
                    ),
                    duration: const Duration(seconds: 2), // how long it stays visible
                  ),
                );

              },
            );
          },
        );
      },
    );
  }
}
