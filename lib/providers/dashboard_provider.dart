import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../screens/home/controllers/dashboard_controller.dart';

final dashboardProvider = ChangeNotifierProvider(
  (ref) => DashboardController(),
);
