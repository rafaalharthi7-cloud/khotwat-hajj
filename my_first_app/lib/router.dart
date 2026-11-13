import 'package:flutter/material.dart';

import 'api.dart';
import 'models.dart';
import 'screens/driver/driver_home.dart';
import 'screens/ops/ops_home.dart';
import 'screens/pilgrim/pilgrim_home.dart';
import 'screens/welcome_screen.dart';

/// كل دور له صفحته (نفس home_for_role في الموقع)
Widget homeFor(AppUser? u) {
  if (u == null) return const WelcomeScreen();
  if (u.isStaff) return const OpsHome();
  if (u.role == 'driver') return const DriverHome();
  return const PilgrimHome();
}

void goHome(BuildContext context) {
  Navigator.of(context).pushAndRemoveUntil(MaterialPageRoute(builder: (_) => homeFor(Api.I.user)), (_) => false);
}

Future<void> logout(BuildContext context) async {
  await Api.I.logout();
  if (context.mounted) goHome(context);
}
