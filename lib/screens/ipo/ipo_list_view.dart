import 'package:flutter/material.dart';
import '../../models/ipo_model.dart';
import '../../services/ipo_service.dart';
import '../../widgets/ipo_card.dart';
import '../../widgets/ipo_details_sheet.dart';


class IPOListView extends StatefulWidget {
  final String title;
  final String searchQuery;

  const IPOListView({
    super.key, 
    required this.title,
    this.searchQuery = '',
  });

  @override
  State<IPOListView> createState() => _IPOListViewState();
}

class FilterButton extends StatelessWidget {
  final String label;
  final bool isSelected;
  final Color activeColor;
  final VoidCallback onTap;

  const FilterButton({
    Key? key,
    required this.label,
    required this.isSelected,
    required this.activeColor,
    required this.onTap,
  }) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
        decoration: BoxDecoration(
          color: isSelected ? activeColor.withValues(alpha: 0.1) : Colors.grey[200],
          borderRadius: BorderRadius.circular(20),
          border: Border.all(
            color: isSelected ? activeColor : Colors.grey[400]!,
            width: 1.5,
          ),
        ),
        child: Row(
          mainAxisSize: MainAxisSize.min,
          children: [
            Icon(
              isSelected ? Icons.toggle_on : Icons.toggle_off,
              color: isSelected ? activeColor : Colors.grey[600],
              size: 20,
            ),
            const SizedBox(width: 8),
            Text(
              label,
              style: TextStyle(
                color: isSelected ? activeColor : Colors.grey[700],
                fontWeight: FontWeight.w500,
                fontSize: 14,
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class _IPOListViewState extends State<IPOListView> {
  late Future<List<IPOModel>> futureIPOs;
  String? boardFilter;

  @override
  void initState() {
    super.initState();
    futureIPOs = IPOService().fetchIPOs(widget.title);
  }

  void _setFilter(String? value) {
    setState(() {
      boardFilter = value;
    });
  }

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        Padding(
          padding: const EdgeInsets.all(12.0),
          child: Center(
            child: Container(
              padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 10),
              decoration: BoxDecoration(
                color: Colors.white,
                borderRadius: BorderRadius.circular(25),
                boxShadow: [
                  BoxShadow(
                    color: Colors.grey.withValues(alpha: 0.3),
                    spreadRadius: 1,
                    blurRadius: 4,
                    offset: const Offset(0, 2),
                  ),
                ],
              ),
              child: Row(
                mainAxisSize: MainAxisSize.min,
                children: [
                  const Text(
                    'MAINBOARD',
                    style: TextStyle(
                      fontSize: 14,
                      fontWeight: FontWeight.w500,
                    ),
                  ),
                  Padding(
                    padding: const EdgeInsets.symmetric(horizontal: 8),
                    child: Switch(
                      value: boardFilter == 'BSE SME',
                      onChanged: (value) => _setFilter(value ? 'BSE SME' : 'MAINBOARD'),
                      activeThumbColor: Colors.orange,
                      activeTrackColor: Colors.orange.withValues(alpha: 0.3),
                      inactiveThumbColor: Colors.blue,
                      inactiveTrackColor: Colors.blue.withValues(alpha: 0.3),
                    ),
                  ),
                  const Text(
                    'BSE SME',
                    style: TextStyle(
                      fontSize: 14,
                      fontWeight: FontWeight.w500,
                    ),
                  ),
                ],
              ),
            ),
          ),
        ),
        Expanded(
          child: FutureBuilder<List<IPOModel>>(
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
              var filteredIpos = boardFilter == null 
                  ? ipos 
                  : ipos.where((ipo) => 
                      ipo.isMainBoard == (boardFilter == 'MAINBOARD')).toList();
              
              // Apply search filter if search query is not empty
              if (widget.searchQuery.isNotEmpty) {
                filteredIpos = filteredIpos.where((ipo) =>
                    ipo.cleanName.toLowerCase().contains(widget.searchQuery.toLowerCase()) ||
                    ipo.details.toLowerCase().contains(widget.searchQuery.toLowerCase())
                ).toList();
              }
                  
              if (filteredIpos.isEmpty) {
                return Center(
                  child: Text(
                    'No ${boardFilter ?? ''} IPOs available',
                    style: const TextStyle(fontSize: 16),
                  ),
                );
              }

              return CustomScrollView(
                slivers: [

                  // Single list of all filtered IPOs
                  SliverPadding(
                    padding: const EdgeInsets.symmetric(horizontal: 12),
                    sliver: SliverList(
                      delegate: SliverChildBuilderDelegate(
                        (context, index) {
                          final ipo = filteredIpos[index];
                          return Padding(
                            padding: const EdgeInsets.only(bottom: 8),
                            child: IPOCard(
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
                          );
                        },
                        childCount: filteredIpos.length,
                      ),
                    ),
                  ),
                ],
              );
            },
          ),
        ),
      ],
    );
  }
}
