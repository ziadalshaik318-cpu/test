import 'package:flutter/widgets.dart';
import 'package:go_router/go_router.dart';

extension NavigationExtension on BuildContext {
  void goLogin() => go("/login");

  void goHome() => go("/home");

  void goRegister() => go("/register");

  void goSearch() => go("/search");

  void goAddPerson() => go("/add-person");

  void goReports() => go("/reports");

  void goSettings() => go("/settings");

  void back() => pop();
}
