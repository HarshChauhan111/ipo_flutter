import 'package:flutter/material.dart';
import '../../widgets/custom_card.dart';

class PANsListView extends StatelessWidget {
  final String title;

  const PANsListView({super.key, required this.title});

  @override
  Widget build(BuildContext context) {
    // Dummy PAN data
    final List<String> pans = List.generate(
      6,
          (i) => "$title - XYZ${i}1234",
    );

    return ListView.builder(
      padding: const EdgeInsets.all(12),
      itemCount: pans.length,
      itemBuilder: (context, index) {
        return CustomCard(
          leadingText: pans[index][0],
          title: pans[index],
          subtitle: "Holder Name ${index + 1}",
          onTap: () {
            ScaffoldMessenger.of(context).showSnackBar(
              SnackBar(content: Text("Selected ${pans[index]}")),
            );
          },
        );
      },
    );
  }
}
