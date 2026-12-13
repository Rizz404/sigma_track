import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:sigma_track/core/constants/route_constant.dart';
import 'package:sigma_track/core/extensions/localization_extension.dart';
import 'package:sigma_track/shared/presentation/widgets/role_shell.dart';

/// * Staff Shell dengan bottom navigation untuk Dashboard, Scan, dan Profile
class StaffShell extends StatelessWidget {
  const StaffShell({required this.navigationShell, super.key});

  final StatefulNavigationShell navigationShell;

  @override
  Widget build(BuildContext context) {
    return RoleShell(
      navigationShell: navigationShell,
      homeRoute: RouteConstant.staffDashboard,
      homeLabel: context.l10n.staffShellBottomNavDashboard,
      homeIcon: Icons.dashboard_outlined,
      homeSelectedIcon: Icons.dashboard,
      scanLabel: context.l10n.staffShellBottomNavScanAsset,
      profileLabel: context.l10n.staffShellBottomNavProfile,
    );
  }
}
