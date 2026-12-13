import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:go_router/go_router.dart';
import 'package:sigma_track/core/extensions/localization_extension.dart';
import 'package:sigma_track/core/extensions/theme_extension.dart';
import 'package:sigma_track/core/themes/app_colors.dart';
import 'package:sigma_track/core/utils/toast_utils.dart';
import 'package:sigma_track/shared/presentation/widgets/app_end_drawer.dart';
import 'package:sigma_track/shared/presentation/widgets/custom_app_bar.dart';

/// Bottom-tab shell shared by every role, matching the web mobile layout:
/// home tab, a raised sticker-orange Scan action in the middle, profile tab.
/// Branch order in the router is always [home, scan, profile].
class RoleShell extends StatefulWidget {
  const RoleShell({
    super.key,
    required this.navigationShell,
    required this.homeRoute,
    required this.homeLabel,
    required this.homeIcon,
    required this.homeSelectedIcon,
    required this.scanLabel,
    required this.profileLabel,
  });

  final StatefulNavigationShell navigationShell;
  final String homeRoute;
  final String homeLabel;
  final IconData homeIcon;
  final IconData homeSelectedIcon;
  final String scanLabel;
  final String profileLabel;

  @override
  State<RoleShell> createState() => _RoleShellState();
}

class _RoleShellState extends State<RoleShell> {
  DateTime? _lastBackPressed;

  bool _shouldExit(BuildContext context) {
    final isOnHome =
        GoRouterState.of(context).matchedLocation == widget.homeRoute;
    if (!isOnHome) {
      widget.navigationShell.goBranch(0, initialLocation: true);
      return false;
    }
    final now = DateTime.now();
    if (_lastBackPressed == null ||
        now.difference(_lastBackPressed!) > const Duration(seconds: 2)) {
      _lastBackPressed = now;
      AppToast.info(context.l10n.shellDoubleBackToExitApp);
      return false;
    }
    return true;
  }

  void _go(int index) {
    widget.navigationShell.goBranch(
      index,
      initialLocation: index == widget.navigationShell.currentIndex,
    );
  }

  @override
  Widget build(BuildContext context) {
    final current = widget.navigationShell.currentIndex;
    return PopScope(
      canPop: false,
      onPopInvokedWithResult: (didPop, _) {
        if (didPop) return;
        if (_shouldExit(context)) SystemNavigator.pop();
      },
      child: Scaffold(
        appBar: const CustomAppBar(),
        body: widget.navigationShell,
        endDrawer: const AppEndDrawer(),
        endDrawerEnableOpenDragGesture: false,
        bottomNavigationBar: DecoratedBox(
          decoration: BoxDecoration(
            color: context.colors.navBar,
            border: Border(top: BorderSide(color: context.colors.border)),
          ),
          child: SafeArea(
            top: false,
            child: SizedBox(
              height: 68,
              child: Row(
                children: [
                  _TabItem(
                    icon: widget.homeIcon,
                    selectedIcon: widget.homeSelectedIcon,
                    label: widget.homeLabel,
                    selected: current == 0,
                    onTap: () => _go(0),
                  ),
                  _ScanAction(
                    label: widget.scanLabel,
                    selected: current == 1,
                    onTap: () => _go(1),
                  ),
                  _TabItem(
                    icon: Icons.person_outline,
                    selectedIcon: Icons.person,
                    label: widget.profileLabel,
                    selected: current == 2,
                    onTap: () => _go(2),
                  ),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }
}

class _TabItem extends StatelessWidget {
  const _TabItem({
    required this.icon,
    required this.selectedIcon,
    required this.label,
    required this.selected,
    required this.onTap,
  });

  final IconData icon;
  final IconData selectedIcon;
  final String label;
  final bool selected;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    final c = context.colors;
    final color = selected ? c.navSelected : c.navUnselected;
    return Expanded(
      child: Semantics(
        button: true,
        selected: selected,
        label: label,
        excludeSemantics: true,
        child: InkWell(
          onTap: onTap,
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Icon(selected ? selectedIcon : icon, size: 22, color: color),
              const SizedBox(height: 4),
              Text(
                label,
                maxLines: 1,
                overflow: TextOverflow.ellipsis,
                style: context.textTheme.labelMedium?.copyWith(
                  color: color,
                  fontWeight: selected ? FontWeight.w700 : FontWeight.w500,
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

/// Central scan action: a priority sticker raised above the bar.
class _ScanAction extends StatelessWidget {
  const _ScanAction({
    required this.label,
    required this.selected,
    required this.onTap,
  });

  final String label;
  final bool selected;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    return Expanded(
      child: Semantics(
        button: true,
        selected: selected,
        label: label,
        excludeSemantics: true,
        child: Center(
          child: Transform.translate(
            offset: const Offset(0, -14),
            child: Material(
              color: AppColors.sticker,
              shape: CircleBorder(
                side: BorderSide(color: context.colors.navBar, width: 4),
              ),
              elevation: 3,
              shadowColor: AppColors.ink.withValues(alpha: 0.4),
              child: InkWell(
                customBorder: const CircleBorder(),
                onTap: onTap,
                child: const SizedBox.square(
                  dimension: 64,
                  child: Icon(
                    Icons.qr_code_scanner,
                    size: 28,
                    color: AppColors.ink,
                  ),
                ),
              ),
            ),
          ),
        ),
      ),
    );
  }
}
