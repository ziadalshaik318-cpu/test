import 'package:cached_network_image/cached_network_image.dart';
import 'package:flutter/material.dart';

import '../../../models/person_model.dart';

class PersonCard extends StatelessWidget {
  final PersonModel person;

  final VoidCallback? onTap;
  final VoidCallback? onEdit;
  final VoidCallback? onDelete;
  final VoidCallback? onArchive;
  final VoidCallback? onPrint;

  const PersonCard({
    super.key,
    required this.person,
    this.onTap,
    this.onEdit,
    this.onDelete,
    this.onArchive,
    this.onPrint,
  });

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);

    return Card(
      margin: const EdgeInsets.symmetric(
        horizontal: 12,
        vertical: 8,
      ),
      elevation: 1,
      clipBehavior: Clip.antiAlias,
      child: InkWell(
        onTap: onTap,
        child: Padding(
          padding: const EdgeInsets.all(14),
          child: Row(
            children: [
              Hero(
                tag: "person_${person.id}",
                child: ClipRRect(
                  borderRadius: BorderRadius.circular(14),
                  child: person.images.isNotEmpty
                      ? CachedNetworkImage(
                          imageUrl: person.images.first,
                          width: 85,
                          height: 85,
                          fit: BoxFit.cover,
                          placeholder: (_, __) =>
                              const SizedBox(
                            width: 85,
                            height: 85,
                            child: Center(
                              child:
                                  CircularProgressIndicator(),
                            ),
                          ),
                          errorWidget: (_, __, ___) =>
                              Container(
                            width: 85,
                            height: 85,
                            color: Colors.grey.shade300,
                            child: const Icon(
                              Icons.person,
                              size: 35,
                            ),
                          ),
                        )
                      : Container(
                          width: 85,
                          height: 85,
                          color: Colors.grey.shade300,
                          child: const Icon(
                            Icons.person,
                            size: 35,
                          ),
                        ),
                ),
              ),

              const SizedBox(width: 16),

              Expanded(
                child: Column(
                  crossAxisAlignment:
                      CrossAxisAlignment.start,
                  children: [
                    Text(
                      person.fullName,
                      style: theme.textTheme.titleMedium
                          ?.copyWith(
                        fontWeight: FontWeight.bold,
                      ),
                    ),

                    const SizedBox(height: 6),

                    Row(
                      children: [
                        const Icon(
                          Icons.badge,
                          size: 16,
                        ),
                        const SizedBox(width: 6),
                        Expanded(
                          child: Text(
                            person.nationalId,
                            overflow:
                                TextOverflow.ellipsis,
                          ),
                        ),
                      ],
                    ),

                    const SizedBox(height: 4),

                    Row(
                      children: [
                        const Icon(
                          Icons.phone,
                          size: 16,
                        ),
                        const SizedBox(width: 6),
                        Text(person.phone),
                      ],
                    ),

                    const SizedBox(height: 8),

                    Wrap(
                      spacing: 8,
                      runSpacing: 6,
                      children: [
                        Chip(
                          label: Text(
                            person.educationLevel,
                          ),
                        ),

                        Chip(
                          avatar: Icon(
                            person.graduated
                                ? Icons.school
                                : Icons.menu_book,
                            size: 18,
                          ),
                          label: Text(
                            person.graduated
                                ? "Graduated"
                                : "Studying",
                          ),
                        ),

                        if (person.isDeleted)
                          const Chip(
                            backgroundColor:
                                Colors.red,
                            label: Text(
                              "Archived",
                              style: TextStyle(
                                color: Colors.white,
                              ),
                            ),
                          ),
                      ],
                    ),
                  ],
                ),
              ),

              PopupMenuButton<String>(
                onSelected: (value) {
                  switch (value) {
                    case "details":
                      onTap?.call();
                      break;

                    case "edit":
                      onEdit?.call();
                      break;

                    case "archive":
                      onArchive?.call();
                      break;

                    case "delete":
                      onDelete?.call();
                      break;

                    case "print":
                      onPrint?.call();
                      break;
                  }
                },
                itemBuilder: (_) => const [
                  PopupMenuItem(
                    value: "details",
                    child: ListTile(
                      leading:
                          Icon(Icons.visibility),
                      title: Text("Details"),
                    ),
                  ),
                  PopupMenuItem(
                    value: "edit",
                    child: ListTile(
                      leading: Icon(Icons.edit),
                      title: Text("Edit"),
                    ),
                  ),
                  PopupMenuItem(
                    value: "archive",
                    child: ListTile(
                      leading: Icon(Icons.archive),
                      title: Text("Archive"),
                    ),
                  ),
                  PopupMenuItem(
                    value: "print",
                    child: ListTile(
                      leading: Icon(Icons.print),
                      title: Text("Print"),
                    ),
                  ),
                  PopupMenuItem(
                    value: "delete",
                    child: ListTile(
                      leading: Icon(
                        Icons.delete,
                        color: Colors.red,
                      ),
                      title: Text("Delete"),
                    ),
                  ),
                ],
              ),
            ],
          ),
        ),
      ),
    );
  }
}