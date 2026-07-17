import 'package:flutter/material.dart';

import '../controllers/dashboard_controller.dart';

class StatisticsCards extends StatelessWidget {
  final DashboardController controller;

  const StatisticsCards({
    super.key,
    required this.controller,
  });

  @override
  Widget build(BuildContext context) {
    if (controller.loading) {
      return const Center(
        child: CircularProgressIndicator(),
      );
    }

    return GridView.count(
      shrinkWrap: true,
      physics: const NeverScrollableScrollPhysics(),
      crossAxisCount: 2,
      crossAxisSpacing: 15,
      mainAxisSpacing: 15,
      childAspectRatio: 1.3,
      children: [
        _Card(
          title: "Persons",
          value: controller.totalPersons.toString(),
          icon: Icons.people,
        ),
        _Card(
          title: "Graduated",
          value: controller.graduated.toString(),
          icon: Icons.school,
        ),
        _Card(
          title: "Archive",
          value: controller.archive.toString(),
          icon: Icons.archive,
        ),
        _Card(
          title: "Active",
          value: (controller.totalPersons - controller.archive).toString(),
          icon: Icons.person,
        ),
      ],
    );
  }
}

class _Card extends StatelessWidget {
  final String title;
  final String value;
  final IconData icon;

  const _Card({
    required this.title,
    required this.value,
    required this.icon,
  });

  @override
  Widget build(BuildContext context) {
    return Card(
      elevation: 3,
      child: Padding(
        padding: const EdgeInsets.all(18),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.spaceEvenly,
          children: [
            Icon(icon, size: 38),
            Text(
              value,
              style: const TextStyle(
                fontWeight: FontWeight.bold,
                fontSize: 28,
              ),
            ),
            Text(title),
          ],
        ),
      ),
    );
  }
}
