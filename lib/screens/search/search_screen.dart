import 'package:flutter/material.dart' hide SearchController;

import 'controllers/search_controller.dart';
import 'widgets/filter_widget.dart';
// ignore: unused_import
import 'widgets/person_card.dart';
import 'widgets/search_bar_widget.dart';
import 'widgets/voice_search_button.dart';

class SearchScreen extends StatefulWidget {
  const SearchScreen({super.key});

  @override
  State<SearchScreen> createState() => _SearchScreenState();
}

class _SearchScreenState extends State<SearchScreen> {
  late SearchController controller;

  String filter = "All";

  @override
  void initState() {
    super.initState();

    controller = SearchController();

    controller.addListener(() {
      if (mounted) setState(() {});
    });
  }

  @override
  void dispose() {
    controller.dispose();
    super.dispose();
  }

  List get persons {
    if (filter == "All") {
      return controller.filtered;
    }

    return controller.filtered.where((e) {
      return e.educationLevel == filter;
    }).toList();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text("Search"),
      ),
      floatingActionButton: VoiceSearchButton(
        onPressed: () {
          // Voice Search
        },
      ),
      body: Padding(
        padding: const EdgeInsets.all(15),
        child: Column(
          children: [
            SearchBarWidget(
              controller: controller.searchController,
            ),
            const SizedBox(height: 15),
            FilterWidget(
              selected: filter,
              onChanged: (value) {
                setState(() {
                  filter = value;
                });
              },
            ),
            const SizedBox(height: 15),
            Expanded(
              child: controller.loading
                  ? const Center(
                      child: CircularProgressIndicator(),
                    )
                  : persons.isEmpty
                      ? const Center(
                          child: Text(
                            "No Persons",
                          ),
                        )
                      : ListView.builder(
                          itemCount: persons.length,
                          itemBuilder: (_, index) {
                            return PersonCard(
                              person: persons[index],
                            );
                          },
                        ),
            ),
          ],
        ),
      ),
    );
  }
}
