import 'package:flutter/material.dart';

import '../../models/person_model.dart';

import 'widgets/action_buttons.dart';
import 'widgets/education_card.dart';
import 'widgets/guardian_card.dart';
import 'widgets/image_slider.dart';
import 'widgets/person_info_card.dart';
import 'widgets/person_status_card.dart';

class PersonDetails extends StatelessWidget {
  const PersonDetails({super.key});

  @override
  Widget build(BuildContext context) {
    final PersonModel person =
        ModalRoute.of(context)!.settings.arguments as PersonModel;

    return Scaffold(
      appBar: AppBar(
        title: Text(person.fullName),
        centerTitle: true,
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            ImageSlider(
              images: person.images,
            ),
            const SizedBox(height: 15),
            PersonInfoCard(person: person),
            const SizedBox(height: 15),
            GuardianCard(
              person: person,
            ),
            const SizedBox(height: 15),
            EducationCard(
              person: person,
            ),
            const SizedBox(height: 15),
            PersonStatusCard(
              person: person,
            ),
            const SizedBox(height: 20),
            ActionButtons(
              onEdit: () {
                Navigator.pushNamed(
                  context,
                  "/editPerson",
                  arguments: person,
                );
              },
              onArchive: () {},
              onPrint: () {},
              onDelete: () async {
                final result = await showDialog<bool>(
                  context: context,
                  builder: (_) {
                    return AlertDialog(
                      title: const Text(
                        "حذف",
                      ),
                      content: const Text(
                        "هل أنت متأكد من حذف هذا الشخص؟",
                      ),
                      actions: [
                        TextButton(
                          onPressed: () {
                            Navigator.pop(
                              context,
                              false,
                            );
                          },
                          child: const Text(
                            "إلغاء",
                          ),
                        ),
                        FilledButton(
                          onPressed: () {
                            Navigator.pop(
                              context,
                              true,
                            );
                          },
                          child: const Text(
                            "حذف",
                          ),
                        ),
                      ],
                    );
                  },
                );

                if (result == true) {
                  // Delete
                }
              },
            ),
            const SizedBox(height: 40),
          ],
        ),
      ),
    );
  }
}
