import 'package:flutter/material.dart';

import 'api.dart';
import 'models.dart';
import 'screens/driver/driver_home.dart';
import 'screens/hajj/campaign_home.dart';
import 'screens/hajj/hajj_volunteer_home.dart';
import 'screens/ops/ops_home.dart';
import 'screens/pilgrim/pilgrim_home.dart';
import 'screens/welcome_screen.dart';

/// كل دور له صفحته (نفس home_for_role في الموقع)
Widget homeFor(AppUser? u) {
  if (u == null) return const WelcomeScreen();
  if (u.isStaff) return const OpsHome();
  if (u.role == 'driver') return const DriverHome();
  if (u.role == 'campaign') return const CampaignHome();
  if (u.role == 'hajj_volunteer') return const HajjVolunteerHome();
  return const PilgrimHome();
}

void goHome(BuildContext context) {
  Navigator.of(context).pushAndRemoveUntil(MaterialPageRoute(builder: (_) => homeFor(Api.I.user)), (_) => false);
}

Future<void> logout(BuildContext context) async {
  await Api.I.logout();
  if (context.mounted) goHome(context);
}
