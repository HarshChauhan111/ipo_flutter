import 'package:flutter/material.dart';
import '../models/ipo_model.dart';

class IPOCard extends StatelessWidget {
  final IPOModel ipo;
  final VoidCallback onTap;

  const IPOCard({super.key, required this.ipo, required this.onTap});

  @override
  Widget build(BuildContext context) {
    return Card(
      margin: const EdgeInsets.symmetric(vertical: 8),
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(12),
      ),
      elevation: 3,
      child: InkWell(
        borderRadius: BorderRadius.circular(12),
        onTap: onTap,
        child: Padding(
          padding: const EdgeInsets.all(12),
          child: Column(
            children: [
              Row(
                crossAxisAlignment: CrossAxisAlignment.center,
                children: [
                  // Leading Circle Avatar
                  CircleAvatar(
                    radius: 24,
                    backgroundColor: ipo.isMainBoard 
                        ? Colors.blue.withValues(alpha: 0.1)
                        : Colors.orange.withValues(alpha: 0.1),
                    child: Text(
                      ipo.cleanName.isNotEmpty ? ipo.cleanName[0] : "?",
                      style: TextStyle(
                        fontSize: 18,
                        fontWeight: FontWeight.bold,
                        color: ipo.isMainBoard ? Colors.blue : Colors.orange,
                      ),
                    ),
                  ),

                  const SizedBox(width: 12),

                  // Details Section
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        // IPO Name
                        Text(
                          ipo.cleanName,
                          style: const TextStyle(
                            fontSize: 18,
                            fontWeight: FontWeight.bold,
                          ),
                        ),

                        const SizedBox(height: 4),

                        // Board Type
                        Container(
                          padding: const EdgeInsets.symmetric(
                            horizontal: 8,
                            vertical: 4,
                          ),
                          decoration: BoxDecoration(
                            color: ipo.isMainBoard
                                ? Colors.blue.withValues(alpha: 0.1)
                                : Colors.orange.withValues(alpha: 0.1),
                            borderRadius: BorderRadius.circular(4),
                          ),
                          child: Text(
                            ipo.isMainBoard ? 'MAINBOARD' : 'BSE SME',
                            style: TextStyle(
                              color: ipo.isMainBoard ? Colors.blue : Colors.orange,
                              fontWeight: FontWeight.w500,
                              fontSize: 12,
                            ),
                          ),
                        ),

                        const SizedBox(height: 4),

                        // Date
                        Text(
                          ipo.date,
                          style: TextStyle(
                            fontSize: 13,
                            color: Colors.grey[600],
                          ),
                        ),

                        const SizedBox(height: 12),


                      ],
                    ),
                  ),
                ],
              ),
              // Horizontal row with headings + values
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  _buildInfoColumn("Price Range", ipo.priceRange),
                  _buildInfoColumn("GMP",ipo.gmp),
                  _buildInfoColumn("Subscription", ipo.subscription),
                ],
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildInfoColumn(String heading, String value) {
    return Column(
      children: [
        Text(
          heading,
          style: const TextStyle(
            fontSize: 12,
            fontWeight: FontWeight.w600,
            color: Colors.grey,
          ),
        ),
        const SizedBox(height: 4),
        Text(
          value,
          style: TextStyle(
            fontSize: 14,
            color: heading == "GMP" ? Colors.green : Colors.black,
            fontWeight: FontWeight.bold,
          ),
        ),
      ],
    );
  }
}
