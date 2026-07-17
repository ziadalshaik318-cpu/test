import 'package:flutter/material.dart';

class RecentPersons extends StatelessWidget {
  const RecentPersons({super.key, required controller});

  @override
  Widget build(BuildContext context) {
    return Card(
      child: Padding(
        padding: const EdgeInsets.all(15),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: const [
            Text(
              "Recently Added",
              style: TextStyle(
                fontSize: 18,
                fontWeight: FontWeight.bold,
              ),
            ),
            SizedBox(height: 20),
            Center(
              child: Text(
                "No Data",
              ),
            ),
          ],
        ),
      ),
    );
  }
}
