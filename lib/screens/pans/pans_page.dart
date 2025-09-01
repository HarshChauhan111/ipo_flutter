import 'package:flutter/material.dart';
import 'pans_list_view.dart';

class PANsPage extends StatelessWidget {
  const PANsPage({super.key});

  @override
  Widget build(BuildContext context) {
    return DefaultTabController(
      length: 2,
      child: Scaffold(
        appBar: AppBar(
          title: const Text("PANs"),
          bottom: const TabBar(
            tabs: [
              Tab(text: "Saved"),
              Tab(text: "Unsaved"),
            ],
          ),
        ),
        body: const TabBarView(
          children: [
            PANsListView(title: "Saved PANs"),
            PANsListView(title: "Unsaved PANs"),
          ],
        ),
        floatingActionButton: FloatingActionButton(
          onPressed: () {
            ScaffoldMessenger.of(context).showSnackBar(
              const SnackBar(content: Text("Add New PAN Clicked")),
            );
          },
          child: const Icon(Icons.add),
        ),
      ),
    );
  }
}
