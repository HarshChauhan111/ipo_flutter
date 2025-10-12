import 'package:flutter/material.dart';
import 'dart:async';
import 'ipo_list_view.dart';

class IPOPage extends StatefulWidget {
  const IPOPage({super.key});

  @override
  State<IPOPage> createState() => _IPOPageState();
}

class _IPOPageState extends State<IPOPage> {
  bool _isSearching = false;
  final TextEditingController _searchController = TextEditingController();
  Timer? _debounce;

  @override
  void dispose() {
    _searchController.dispose();
    _debounce?.cancel();
    super.dispose();
  }

  String _searchQuery = '';

  void _onSearchChanged(String query) {
    if (_debounce?.isActive ?? false) _debounce!.cancel();
    _debounce = Timer(const Duration(milliseconds: 500), () {
      setState(() {
        _searchQuery = query;
      });
    });
  }

  @override
  Widget build(BuildContext context) {
    return DefaultTabController(
      length: 3,
      child: Scaffold(
        appBar: AppBar(
          title: _isSearching
              ? TextField(
                  controller: _searchController,
                  autofocus: true,
                  decoration: const InputDecoration(
                    hintText: 'Search IPOs...',
                    border: InputBorder.none,
                    hintStyle: TextStyle(color: Colors.white70),
                  ),
                  style: const TextStyle(color: Colors.white),
                  onChanged: _onSearchChanged,
                )
              : const Text("IPO"),
          actions: [
            IconButton(
              onPressed: () {
                setState(() {
                  if (_isSearching) {
                    _searchController.clear();
                    _onSearchChanged('');
                  }
                  _isSearching = !_isSearching;
                });
              },
              icon: Icon(_isSearching ? Icons.close : Icons.search),
            )
          ],
          bottom: const TabBar(
            tabs: [
              Tab(text: "Upcoming"),
              Tab(text: "Ongoing"),
              Tab(text: "Allotted"),
            ],
          ),
        ),
        body: TabBarView(
          children: [
            IPOListView(title: "Upcoming IPOs", searchQuery: _searchQuery),
            IPOListView(title: "Ongoing IPOs", searchQuery: _searchQuery),
            IPOListView(title: "Allotted IPOs", searchQuery: _searchQuery),
          ],
        ),
      ),
    );
  }
}
