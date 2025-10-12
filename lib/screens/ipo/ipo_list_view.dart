import 'package:flutter/material.dart';
import '../../models/ipo_model.dart';
import '../../services/ipo_service.dart';
import '../../widgets/ipo_card.dart';
import '../../widgets/ipo_details_sheet.dart';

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
            final isMainBoard = ipo.isMainBoard;
            return Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                if (index == 0 || ipos[index - 1].isMainBoard != isMainBoard)
                  Padding(
                    padding: EdgeInsets.only(
                      left: 4,
                      bottom: 8,
                      top: index == 0 ? 0 : 16,
                    ),
                    child: Container(
                      padding: const EdgeInsets.symmetric(
                        horizontal: 12,
                        vertical: 6,
                      ),
                      decoration: BoxDecoration(
                        color: isMainBoard
                            ? Colors.blue.withValues(alpha: 0.1)
                            : Colors.orange.withValues(alpha: 0.1),
                        borderRadius: BorderRadius.circular(16),
                      ),
                      child: Text(
                        isMainBoard ? 'MAINBOARD' : 'BSE SME',
                        style: TextStyle(
                          color: isMainBoard ? Colors.blue : Colors.orange,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                    ),
                  ),
                IPOCard(
                  ipo: ipo,
                  onTap: () {
                    showModalBottomSheet(
                      context: context,
                      isScrollControlled: true,
                      backgroundColor: Colors.transparent,
                      builder: (context) => DraggableScrollableSheet(
                        initialChildSize: 0.85,
                        minChildSize: 0.5,
                        maxChildSize: 0.95,
                        builder: (_, controller) => SingleChildScrollView(
                          controller: controller,
                          child: IPODetailsSheet(ipo: ipo),
                        ),
                      ),
                    );
                  },
                ),
              ],
            );
          },
        );
      },
    );
  }
}
