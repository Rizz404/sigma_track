import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:sigma_track/core/constants/route_constant.dart';
import 'package:sigma_track/core/extensions/localization_extension.dart';
import 'package:sigma_track/shared/presentation/widgets/role_shell.dart';

/// * Admin Shell dengan bottom navigation untuk Dashboard, Scan, dan Profile
class AdminShell extends StatelessWidget {
  const AdminShell({required this.navigationShell, super.key});

  final StatefulNavigationShell navigationShell;

  @override
  Widget build(BuildContext context) {
    return RoleShell(
      navigationShell: navigationShell,
      homeRoute: RouteConstant.adminDashboard,
      homeLabel: context.l10n.adminShellBottomNavDashboard,
      homeIcon: Icons.dashboard_outlined,
      homeSelectedIcon: Icons.dashboard,
      scanLabel: context.l10n.adminShellBottomNavScanAsset,
      profileLabel: context.l10n.adminShellBottomNavProfile,
    );
  }
}
