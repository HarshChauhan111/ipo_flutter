import 'package:flutter/material.dart';
import 'ipo_list_view.dart';

class IPOPage extends StatelessWidget {
  const IPOPage({super.key});

  @override
  Widget build(BuildContext context) {
    return DefaultTabController(
      length: 3,
      child: Scaffold(
        appBar: AppBar(
          title: const Text("IPO"),
          actions: [
            IconButton(
                onPressed: (){
                  ScaffoldMessenger.of(context).showSnackBar(
                    SnackBar(content: Text("Work in progress")),
                  );
                },
                icon: Icon(Icons.search))
          ],
          bottom: const TabBar(
            tabs: [
              Tab(text: "Upcoming"),
              Tab(text: "Ongoing"),
              Tab(text: "Allotted"),
            ],
          ),
        ),
        body: const TabBarView(
          children: [
            IPOListView(title: "Upcoming IPOs"),
            IPOListView(title: "Ongoing IPOs"),
            IPOListView(title: "Allotted IPOs"),
          ],
        ),
      ),
    );
  }
}
