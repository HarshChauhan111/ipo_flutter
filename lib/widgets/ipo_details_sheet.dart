import 'package:flutter/material.dart';
import '../models/ipo_model.dart';
import '../services/pan_service.dart';
import '../screens/ipo/allotment_result_page.dart';

class IPODetailsSheet extends StatelessWidget {
  final IPOModel ipo;

  const IPODetailsSheet({super.key, required this.ipo});

  bool get isMainBoard => ipo.name.toLowerCase().contains('mainboard');
  bool get isAllotted => ipo.type.toLowerCase() == 'allotted';
  bool get isOngoing => ipo.type.toLowerCase() == 'ongoing';

  @override
  Widget build(BuildContext context) {
    return Container(
      decoration: const BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.vertical(top: Radius.circular(20)),
      ),
      padding: const EdgeInsets.all(16),
      child: Column(
        mainAxisSize: MainAxisSize.min,
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      ipo.cleanName,
                      style: const TextStyle(
                        fontSize: 20,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                    const SizedBox(height: 4),
                    Container(
                      padding: const EdgeInsets.symmetric(
                        horizontal: 8,
                        vertical: 4,
                      ),
                      decoration: BoxDecoration(
                        color: isMainBoard
                            ? Colors.blue.withValues(alpha: 0.1)
                            : Colors.orange.withValues(alpha: 0.1),
                        borderRadius: BorderRadius.circular(4),
                      ),
                      child: Text(
                        isMainBoard ? 'MAINBOARD' : 'BSE SME',
                        style: TextStyle(
                          color: isMainBoard ? Colors.blue : Colors.orange,
                          fontWeight: FontWeight.w500,
                        ),
                      ),
                    ),
                  ],
                ),
              ),
              IconButton(
                onPressed: () => Navigator.pop(context),
                icon: const Icon(Icons.close),
              ),
            ],
          ),
          const Divider(height: 24),
          _buildInfoRow('Price Range', ipo.priceRange),
          _buildInfoRow('GMP', '₹${ipo.gmp}'),
          _buildInfoRow('Subscription', '${ipo.subscription}x'),
          _buildInfoRow('Date', ipo.date),
          _buildInfoRow('Details', ipo.details),
          const SizedBox(height: 24),
          if (isAllotted || isOngoing)
            SizedBox(
              width: double.infinity,
              child: ElevatedButton(
                onPressed: () async {
                  if (isAllotted) {
                    final panService = PANService();
                    final pans = await panService.getPANs();
                    
                    if (!context.mounted) return;
                    
                    if (pans.isEmpty) {
                      ScaffoldMessenger.of(context).showSnackBar(
                        const SnackBar(
                          content: Text('Please add a PAN first to check allotment'),
                        ),
                      );
                      return;
                    }

                    // Navigate directly to result page

                    if (context.mounted) {
                      // Navigate to result page to check all PANs
                      Navigator.push(
                        context,
                        MaterialPageRoute(
                          builder: (context) => AllotmentResultPage(
                            companyName: ipo.cleanName,
                          ),
                        ),
                      );
                    }
                  } else {
                    ScaffoldMessenger.of(context).showSnackBar(
                      SnackBar(
                        content: Text('Apply for ${ipo.cleanName} IPO'),
                      ),
                    );
                  }
                },
                style: ElevatedButton.styleFrom(
                  padding: const EdgeInsets.all(16),
                  backgroundColor: isAllotted ? Colors.green : Colors.blue,
                  foregroundColor: Colors.white,
                ),
                child: Text(
                  isAllotted ? 'Check Allotment' : 'Apply IPO',
                  style: const TextStyle(fontSize: 16),
                ),
              ),
            ),
          const SizedBox(height: 16),
        ],
      ),
    );
  }

  Widget _buildInfoRow(String label, String value) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 12),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          SizedBox(
            width: 120,
            child: Text(
              label,
              style: const TextStyle(
                color: Colors.grey,
                fontSize: 14,
              ),
            ),
          ),
          Expanded(
            child: Text(
              value,
              style: const TextStyle(
                fontSize: 14,
                fontWeight: FontWeight.w500,
              ),
            ),
          ),
        ],
      ),
    );
  }
}