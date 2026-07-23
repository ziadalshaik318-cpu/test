import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';

import '../../core/extensions/navigation_extension.dart';
import '../../data/repositories/auth_repository.dart';
import '../../providers/dashboard_provider.dart';
import '../home/controllers/dashboard_controller.dart';
import '../search/widgets/person_card.dart';

class Dashboard extends ConsumerWidget {
  const Dashboard({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final controller = ref.watch(dashboardProvider);
    final theme = Theme.of(context);

    return Scaffold(
      appBar: AppBar(
        title: const Text("لوحة التحكم"),
        actions: [
          IconButton(
            icon: const Icon(Icons.search),
            onPressed: () => context.goSearch(),
          ),
          IconButton(
            icon: const Icon(Icons.settings),
            onPressed: () => context.goSettings(),
          ),
          IconButton(
            icon: const Icon(Icons.logout),
            onPressed: () async {
              await AuthRepository.instance.logout();
              if (context.mounted) context.goLogin();
            },
          ),
        ],
      ),
      body: controller.loading
          ? const Center(child: CircularProgressIndicator())
          : RefreshIndicator(
              onRefresh: () async => controller.load(),
              child: ListView(
                padding: const EdgeInsets.all(16),
                children: [
                  _StatsGrid(controller: controller),
                  const SizedBox(height: 24),
                  _QuickActions(),
                  const SizedBox(height: 24),
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Text(
                        "آخر المسجلين",
                        style: theme.textTheme.titleLarge,
                      ),
                      TextButton(
                        onPressed: () => context.goSearch(),
                        child: const Text("عرض الكل"),
                      ),
                    ],
                  ),
                  const SizedBox(height: 8),
                  if (controller.recent.isEmpty)
                    Card(
                      child: Padding(
                        padding: const EdgeInsets.all(32),
                        child: Center(
                          child: Text(
                            "لا يوجد مسجلين بعد",
                            style: theme.textTheme.bodyLarge,
                          ),
                        ),
                      ),
                    )
                  else
                    ...controller.recent.map(
                      (person) => PersonCard(
                        person: person,
                        onTap: () => context.push(
                          "/details",
                          extra: person,
                        ),
                      ),
                    ),
                ],
              ),
            ),
    );
  }
}

class _StatsGrid extends StatelessWidget {
  final DashboardController controller;

  const _StatsGrid({required this.controller});

  @override
  Widget build(BuildContext context) {
    return GridView.count(
      crossAxisCount: 3,
      shrinkWrap: true,
      physics: const NeverScrollableScrollPhysics(),
      crossAxisSpacing: 12,
      mainAxisSpacing: 12,
      childAspectRatio: 1,
      children: [
        _StatCard(
          label: "الإجمالي",
          value: "${controller.totalPersons}",
          icon: Icons.people,
          color: Colors.green,
        ),
        _StatCard(
          label: "المتخرجون",
          value: "${controller.graduated}",
          icon: Icons.school,
          color: Colors.blue,
        ),
        _StatCard(
          label: "المؤرشفون",
          value: "${controller.archive}",
          icon: Icons.archive,
          color: Colors.orange,
        ),
      ],
    );
  }
}

class _StatCard extends StatelessWidget {
  final String label;
  final String value;
  final IconData icon;
  final Color color;

  const _StatCard({
    required this.label,
    required this.value,
    required this.icon,
    required this.color,
  });

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);

    return Card(
      elevation: 0,
      color: color.withValues(alpha: 0.1),
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(16),
      ),
      child: Padding(
        padding: const EdgeInsets.all(12),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Icon(icon, color: color, size: 32),
            const SizedBox(height: 8),
            Text(
              value,
              style: theme.textTheme.headlineMedium?.copyWith(
                color: color,
                fontWeight: FontWeight.bold,
              ),
            ),
            Text(
              label,
              style: theme.textTheme.bodyMedium,
            ),
          ],
        ),
      ),
    );
  }
}

class _QuickActions extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return Row(
      children: [
        Expanded(
          child: _ActionButton(
            icon: Icons.person_add,
            label: "إضافة شخص",
            onTap: () => context.goAddPerson(),
          ),
        ),
        const SizedBox(width: 12),
        Expanded(
          child: _ActionButton(
            icon: Icons.search,
            label: "بحث",
            onTap: () => context.goSearch(),
          ),
        ),
        const SizedBox(width: 12),
        Expanded(
          child: _ActionButton(
            icon: Icons.bar_chart,
            label: "تقارير",
            onTap: () => context.goReports(),
          ),
        ),
      ],
    );
  }
}

class _ActionButton extends StatelessWidget {
  final IconData icon;
  final String label;
  final VoidCallback onTap;

  const _ActionButton({
    required this.icon,
    required this.label,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);

    return Card(
      child: InkWell(
        borderRadius: BorderRadius.circular(12),
        onTap: onTap,
        child: Padding(
          padding: const EdgeInsets.symmetric(vertical: 20),
          child: Column(
            children: [
              Icon(icon, size: 32, color: theme.colorScheme.primary),
              const SizedBox(height: 8),
              Text(label, style: theme.textTheme.bodyMedium),
            ],
          ),
        ),
      ),
    );
  }
}
