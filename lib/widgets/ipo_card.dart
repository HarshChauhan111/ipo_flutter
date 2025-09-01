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
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  // ✅ Leading Circle Avatar
                  CircleAvatar(
                    radius: 24,
                    child: Text(
                      ipo.name.isNotEmpty ? ipo.name[0] : "?",
                      style: const TextStyle(
                        fontSize: 18,
                        fontWeight: FontWeight.bold,
                        color: Colors.indigo,
                      ),
                    ),
                  ),

                  const SizedBox(width: 12),

                  // ✅ Details Section
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        // IPO Name
                        Text(
                          ipo.name,
                          style: const TextStyle(
                            fontSize: 18,
                            fontWeight: FontWeight.bold,
                          ),
                        ),

                        const SizedBox(height: 4),

                        // Company (separate line)
                        Text(
                          ipo.company,
                          style: TextStyle(
                            fontSize: 14,
                            color: Colors.grey[700],
                          ),
                        ),

                        // Time (separate line)
                        Text(
                          ipo.time,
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
                  _buildInfoColumn("Price Range", ipo.price_range),
                  _buildInfoColumn("GMP", ipo.gmp),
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
          style: const TextStyle(
            fontSize: 14,
            fontWeight: FontWeight.bold,
          ),
        ),
      ],
    );
  }
}
