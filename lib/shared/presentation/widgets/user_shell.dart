import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:sigma_track/core/constants/route_constant.dart';
import 'package:sigma_track/core/extensions/localization_extension.dart';
import 'package:sigma_track/shared/presentation/widgets/role_shell.dart';

/// * User Shell dengan bottom navigation untuk Home, Scan, dan Profile
class UserShell extends StatelessWidget {
  const UserShell({required this.navigationShell, super.key});

  final StatefulNavigationShell navigationShell;

  @override
  Widget build(BuildContext context) {
    return RoleShell(
      navigationShell: navigationShell,
      homeRoute: RouteConstant.home,
      homeLabel: context.l10n.userShellBottomNavHome,
      homeIcon: Icons.home_outlined,
      homeSelectedIcon: Icons.home,
      scanLabel: context.l10n.userShellBottomNavScanAsset,
      profileLabel: context.l10n.userShellBottomNavProfile,
    );
  }
}
