import 'package:material_ui/material_ui.dart';

import '../../../../core/routing/routes.dart';

/// One bottom-nav / rail destination (one `StatefulShellBranch`).
@immutable
class PortalDestination {
  const PortalDestination({required this.path, required this.label, required this.icon, required this.selectedIcon});
  final String path;
  final String label;
  final IconData icon;
  final IconData selectedIcon;
}

/// Student: Home · Timetable · Notes · Work · Tests · Marks · Fees (as `NAV.student` on the web).
const studentDestinations = <PortalDestination>[
  PortalDestination(path: Routes.student, label: 'Home', icon: Icons.home_outlined, selectedIcon: Icons.home),
  PortalDestination(path: Routes.studentTimetable, label: 'Timetable', icon: Icons.calendar_today_outlined, selectedIcon: Icons.calendar_today),
  PortalDestination(path: Routes.studentNotes, label: 'Notes', icon: Icons.menu_book_outlined, selectedIcon: Icons.menu_book),
  PortalDestination(path: Routes.studentWork, label: 'Work', icon: Icons.description_outlined, selectedIcon: Icons.description),
  PortalDestination(path: Routes.studentTests, label: 'Tests', icon: Icons.fact_check_outlined, selectedIcon: Icons.fact_check),
  PortalDestination(path: Routes.studentMarks, label: 'Marks', icon: Icons.workspace_premium_outlined, selectedIcon: Icons.workspace_premium),
  PortalDestination(path: Routes.studentFees, label: 'Fees', icon: Icons.currency_rupee_outlined, selectedIcon: Icons.currency_rupee),
];

/// Parent: Home · Attendance · Marks · Fees · Alerts.
const parentDestinations = <PortalDestination>[
  PortalDestination(path: Routes.parent, label: 'Home', icon: Icons.home_outlined, selectedIcon: Icons.home),
  PortalDestination(path: Routes.parentAttendance, label: 'Attendance', icon: Icons.assignment_turned_in_outlined, selectedIcon: Icons.assignment_turned_in),
  PortalDestination(path: Routes.parentMarks, label: 'Marks', icon: Icons.workspace_premium_outlined, selectedIcon: Icons.workspace_premium),
  PortalDestination(path: Routes.parentFees, label: 'Fees', icon: Icons.currency_rupee_outlined, selectedIcon: Icons.currency_rupee),
  PortalDestination(path: Routes.parentAlerts, label: 'Alerts', icon: Icons.notifications_none_outlined, selectedIcon: Icons.notifications),
];
