import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:sigma_track/core/constants/route_constant.dart';
import 'package:sigma_track/core/enums/model_entity_enums.dart';
import 'package:sigma_track/core/extensions/localization_extension.dart';
import 'package:sigma_track/core/extensions/theme_extension.dart';
import 'package:sigma_track/core/themes/app_colors.dart';
import 'package:sigma_track/shared/presentation/widgets/label_ui.dart';
import 'package:sigma_track/shared/presentation/widgets/app_image.dart';
import 'package:sigma_track/di/auth_providers.dart';
import 'package:sigma_track/di/common_providers.dart';
import 'package:sigma_track/feature/auth/presentation/providers/auth_state.dart';
import 'package:sigma_track/shared/presentation/widgets/app_text.dart';

/// * End Drawer dengan konten berbeda berdasarkan role user
class AppEndDrawer extends ConsumerWidget {
  const AppEndDrawer({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final authState = ref.watch(authNotifierProvider);

    return Drawer(
      child: authState.when(
        data: (state) {
          if (state.status != AuthStatus.authenticated) {
            return _buildUnauthenticatedDrawer(context);
          }

          final isAdmin = state.user?.role == UserRole.admin;
          final isStaff = state.user?.role == UserRole.staff;

          if (isAdmin) {
            return _buildAdminDrawer(context, ref, state);
          } else if (isStaff) {
            return _buildStaffDrawer(context, ref, state);
          } else {
            return _buildUserDrawer(context, ref, state);
          }
        },
        loading: () => Center(
          child: CircularProgressIndicator(color: context.colorScheme.primary),
        ),
        error: (_, __) => _buildUnauthenticatedDrawer(context),
      ),
    );
  }

  Widget _buildUnauthenticatedDrawer(BuildContext context) {
    return SafeArea(
      child: Column(
        children: [
          _buildDrawerHeader(context),
          const Spacer(),
          Padding(
            padding: const EdgeInsets.all(16),
            child: AppText(
              context.l10n.appEndDrawerPleaseLoginFirst,
              style: AppTextStyle.bodyMedium,
              color: context.colorScheme.onSurface,
            ),
          ),
          const Spacer(),
        ],
      ),
    );
  }

  Widget _buildUserDrawer(
    BuildContext context,
    WidgetRef ref,
    AuthState state,
  ) {
    return SafeArea(
      child: Column(
        children: [
          _buildDrawerHeader(context),
          _buildUserInfo(context, state),
          const _RailRule(),
          Expanded(
            child: ListView(
              padding: EdgeInsets.zero,
              children: [
                _buildDrawerTile(
                  context: context,
                  icon: Icons.home,
                  title: context.l10n.appEndDrawerHome,
                  route: RouteConstant.home,
                ),
                _buildDrawerTile(
                  context: context,
                  icon: Icons.qr_code_scanner,
                  title: context.l10n.appEndDrawerScanAsset,
                  route: RouteConstant.scanAsset,
                ),
                _buildDrawerTile(
                  context: context,
                  icon: Icons.inventory_2,
                  title: context.l10n.appEndDrawerMyAssets,
                  route: RouteConstant.myAssets,
                ),
                _buildDrawerTile(
                  context: context,
                  icon: Icons.notifications,
                  title: context.l10n.appEndDrawerNotifications,
                  route: RouteConstant.myNotifications,
                ),
                _buildDrawerTile(
                  context: context,
                  icon: Icons.report_problem,
                  title: context.l10n.appEndDrawerMyIssueReports,
                  route: RouteConstant.myIssueReports,
                ),
                _buildDrawerTile(
                  context: context,
                  icon: Icons.person,
                  title: context.l10n.appEndDrawerProfile,
                  route: RouteConstant.userDetailProfile,
                ),
              ],
            ),
          ),
          const _RailRule(),
          _buildSettingsSection(context, ref),
          _buildLogoutButton(context, ref),
        ],
      ),
    );
  }

  Widget _buildAdminDrawer(
    BuildContext context,
    WidgetRef ref,
    AuthState state,
  ) {
    return SafeArea(
      child: Column(
        children: [
          _buildDrawerHeader(context),
          _buildUserInfo(context, state),
          const _RailRule(),
          Expanded(
            child: ListView(
              padding: EdgeInsets.zero,
              children: [
                _buildDrawerTile(
                  context: context,
                  icon: Icons.dashboard,
                  title: context.l10n.appEndDrawerDashboard,
                  route: RouteConstant.adminDashboard,
                ),
                _buildDrawerTile(
                  context: context,
                  icon: Icons.qr_code_scanner,
                  title: context.l10n.appEndDrawerScanAsset,
                  route: RouteConstant.adminScanAsset,
                ),
                const _RailRule(),
                // * Management Section
                Padding(
                  padding: const EdgeInsets.fromLTRB(16, 8, 16, 4),
                  child: AppText(
                    context.l10n.appEndDrawerManagementSection,
                    style: AppTextStyle.labelMedium,
                    color: context.isDarkMode
                        ? context.colors.textSecondary
                        : AppColors.kraftInk,
                    fontWeight: FontWeight.w600,
                  ),
                ),
                _buildDrawerTile(
                  context: context,
                  icon: Icons.inventory_2,
                  title: context.l10n.appEndDrawerAssets,
                  route: RouteConstant.adminAssets,
                ),
                _buildDrawerTile(
                  context: context,
                  icon: Icons.swap_horiz,
                  title: context.l10n.appEndDrawerAssetMovements,
                  route: RouteConstant.adminAssetMovements,
                ),
                _buildDrawerTile(
                  context: context,
                  icon: Icons.category,
                  title: context.l10n.appEndDrawerCategories,
                  route: RouteConstant.adminCategories,
                ),
                _buildDrawerTile(
                  context: context,
                  icon: Icons.location_on,
                  title: context.l10n.appEndDrawerLocations,
                  route: RouteConstant.adminLocations,
                ),
                _buildDrawerTile(
                  context: context,
                  icon: Icons.people,
                  title: context.l10n.appEndDrawerUsers,
                  route: RouteConstant.adminUsers,
                ),
                const _RailRule(),
                // * Maintenance Section
                Padding(
                  padding: const EdgeInsets.fromLTRB(16, 8, 16, 4),
                  child: AppText(
                    context.l10n.appEndDrawerMaintenanceSection,
                    style: AppTextStyle.labelMedium,
                    color: context.isDarkMode
                        ? context.colors.textSecondary
                        : AppColors.kraftInk,
                    fontWeight: FontWeight.w600,
                  ),
                ),
                _buildDrawerTile(
                  context: context,
                  icon: Icons.schedule,
                  title: context.l10n.appEndDrawerMaintenanceSchedules,
                  route: RouteConstant.adminMaintenanceSchedules,
                ),
                _buildDrawerTile(
                  context: context,
                  icon: Icons.history,
                  title: context.l10n.appEndDrawerMaintenanceRecords,
                  route: RouteConstant.adminMaintenanceRecords,
                ),
                const _RailRule(),
                // * Reports Section
                Padding(
                  padding: const EdgeInsets.fromLTRB(16, 8, 16, 4),
                  child: AppText(
                    context.l10n.appEndDrawerReports,
                    style: AppTextStyle.labelMedium,
                    color: context.isDarkMode
                        ? context.colors.textSecondary
                        : AppColors.kraftInk,
                    fontWeight: FontWeight.w600,
                  ),
                ),
                _buildDrawerTile(
                  context: context,
                  icon: Icons.report_problem,
                  title: context.l10n.appEndDrawerIssueReports,
                  route: RouteConstant.adminIssueReports,
                ),
                _buildDrawerTile(
                  context: context,
                  icon: Icons.history_toggle_off,
                  title: context.l10n.appEndDrawerScanLogs,
                  route: RouteConstant.adminScanLogs,
                ),
                _buildDrawerTile(
                  context: context,
                  icon: Icons.notifications,
                  title: context.l10n.appEndDrawerNotifications,
                  route: RouteConstant.adminNotifications,
                ),
                const _RailRule(),
                _buildDrawerTile(
                  context: context,
                  icon: Icons.person,
                  title: context.l10n.appEndDrawerProfile,
                  route: RouteConstant.adminUserDetailProfile,
                ),
              ],
            ),
          ),
          const _RailRule(),
          _buildSettingsSection(context, ref),
          _buildLogoutButton(context, ref),
        ],
      ),
    );
  }

  Widget _buildStaffDrawer(
    BuildContext context,
    WidgetRef ref,
    AuthState state,
  ) {
    return SafeArea(
      child: Column(
        children: [
          _buildDrawerHeader(context),
          _buildUserInfo(context, state),
          const _RailRule(),
          Expanded(
            child: ListView(
              padding: EdgeInsets.zero,
              children: [
                _buildDrawerTile(
                  context: context,
                  icon: Icons.dashboard,
                  title: context.l10n.appEndDrawerDashboard,
                  route: RouteConstant.staffDashboard,
                ),
                _buildDrawerTile(
                  context: context,
                  icon: Icons.qr_code_scanner,
                  title: context.l10n.appEndDrawerScanAsset,
                  route: RouteConstant.staffScanAsset,
                ),
                const _RailRule(),
                // * Management Section
                Padding(
                  padding: const EdgeInsets.fromLTRB(16, 8, 16, 4),
                  child: AppText(
                    context.l10n.appEndDrawerManagementSection,
                    style: AppTextStyle.labelMedium,
                    color: context.isDarkMode
                        ? context.colors.textSecondary
                        : AppColors.kraftInk,
                    fontWeight: FontWeight.w600,
                  ),
                ),
                _buildDrawerTile(
                  context: context,
                  icon: Icons.inventory_2,
                  title: context.l10n.appEndDrawerAssets,
                  route: RouteConstant.staffAssets,
                ),
                _buildDrawerTile(
                  context: context,
                  icon: Icons.swap_horiz,
                  title: context.l10n.appEndDrawerAssetMovements,
                  route: RouteConstant.staffAssetMovements,
                ),
                const _RailRule(),
                // * Maintenance Section
                Padding(
                  padding: const EdgeInsets.fromLTRB(16, 8, 16, 4),
                  child: AppText(
                    context.l10n.appEndDrawerMaintenanceSection,
                    style: AppTextStyle.labelMedium,
                    color: context.isDarkMode
                        ? context.colors.textSecondary
                        : AppColors.kraftInk,
                    fontWeight: FontWeight.w600,
                  ),
                ),
                _buildDrawerTile(
                  context: context,
                  icon: Icons.schedule,
                  title: context.l10n.appEndDrawerMaintenanceSchedules,
                  route: RouteConstant.staffMaintenanceSchedules,
                ),
                _buildDrawerTile(
                  context: context,
                  icon: Icons.history,
                  title: context.l10n.appEndDrawerMaintenanceRecords,
                  route: RouteConstant.staffMaintenanceRecords,
                ),
                const _RailRule(),
                // * Reports Section
                Padding(
                  padding: const EdgeInsets.fromLTRB(16, 8, 16, 4),
                  child: AppText(
                    context.l10n.appEndDrawerReports,
                    style: AppTextStyle.labelMedium,
                    color: context.isDarkMode
                        ? context.colors.textSecondary
                        : AppColors.kraftInk,
                    fontWeight: FontWeight.w600,
                  ),
                ),
                _buildDrawerTile(
                  context: context,
                  icon: Icons.report_problem,
                  title: context.l10n.appEndDrawerIssueReports,
                  route: RouteConstant.staffIssueReports,
                ),
                _buildDrawerTile(
                  context: context,
                  icon: Icons.history_toggle_off,
                  title: context.l10n.appEndDrawerScanLogs,
                  route: RouteConstant.staffScanLogs,
                ),
                _buildDrawerTile(
                  context: context,
                  icon: Icons.notifications,
                  title: context.l10n.appEndDrawerNotifications,
                  route: RouteConstant.staffNotifications,
                ),
                const _RailRule(),
                _buildDrawerTile(
                  context: context,
                  icon: Icons.person,
                  title: context.l10n.appEndDrawerProfile,
                  route: RouteConstant.staffUserDetailProfile,
                ),
              ],
            ),
          ),
          const _RailRule(),
          _buildSettingsSection(context, ref),
          _buildLogoutButton(context, ref),
        ],
      ),
    );
  }

  Widget _buildDrawerHeader(BuildContext context) {
    return Container(
      width: double.infinity,
      height: 64,
      padding: const EdgeInsets.symmetric(horizontal: 16),
      alignment: Alignment.centerLeft,
      child: LabelWordmark(name: context.l10n.appEndDrawerTitle),
    );
  }

  Widget _buildUserInfo(BuildContext context, AuthState state) {
    final user = state.user;
    if (user == null) return const SizedBox.shrink();

    return Padding(
      padding: const EdgeInsets.all(16),
      child: Row(
        children: [
          AppImage(
            size: ImageSize.large,
            imageUrl: user.avatarUrl,
            shape: ImageShape.circle,
            placeholder: Icon(
              Icons.person,
              size: 24,
              color: context.colorScheme.onSurfaceVariant,
            ),
          ),
          const SizedBox(width: 12),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                AppText(
                  user.name,
                  style: AppTextStyle.titleMedium,
                  fontWeight: FontWeight.bold,
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                ),
                AppText(
                  user.email,
                  style: AppTextStyle.bodySmall,
                  color: context.colorScheme.onSurfaceVariant,
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildDrawerTile({
    required BuildContext context,
    required IconData icon,
    required String title,
    required String route,
  }) {
    final currentLocation = GoRouterState.of(context).uri.path;
    final isActive = currentLocation == route;
    final ink = context.isDarkMode
        ? context.colors.textPrimary
        : AppColors.kraftInk;

    // * Kraft rail item; the active one is a paper tab with a label shadow.
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 1),
      child: DecoratedBox(
        decoration: BoxDecoration(
          color: isActive ? context.colors.background : Colors.transparent,
          borderRadius: BorderRadius.circular(AppColors.radiusMd),
          boxShadow: isActive
              ? const [
                  BoxShadow(
                    color: Color(0x0F151515),
                    offset: Offset(0, 1),
                    blurRadius: 2,
                  ),
                  BoxShadow(
                    color: Color(0x24151515),
                    offset: Offset(0, 6),
                    blurRadius: 16,
                    spreadRadius: -6,
                  ),
                ]
              : null,
        ),
        child: ListTile(
          dense: true,
          minTileHeight: 48,
          leading: Icon(
            icon,
            size: 20,
            color: isActive ? context.colors.textPrimary : ink,
          ),
          title: AppText(
            title,
            style: AppTextStyle.bodyMedium,
            color: isActive ? context.colors.textPrimary : ink,
            fontWeight: isActive ? FontWeight.w600 : FontWeight.w500,
          ),
          selected: isActive,
          selectedTileColor: Colors.transparent,
          onTap: () {
            if (isActive) {
              // * Close drawer saja jika sudah di route yang sama
              context.pop();
            } else {
              // * Navigate ke route baru
              context.pop();
              context.push(route);
            }
          },
        ),
      ),
    );
  }

  Widget _buildSettingsSection(BuildContext context, WidgetRef ref) {
    return Column(
      children: [
        // * Theme Switcher
        ListTile(
          leading: Icon(
            Icons.brightness_6,
            color: context.colorScheme.onSurface,
          ),
          title: AppText(
            context.l10n.appEndDrawerTheme,
            style: AppTextStyle.bodyLarge,
          ),
          trailing: _buildThemeSwitch(context, ref),
        ),
        // * Language Switcher
        ListTile(
          leading: Icon(Icons.language, color: context.colorScheme.onSurface),
          title: AppText(
            context.l10n.appEndDrawerLanguage,
            style: AppTextStyle.bodyLarge,
          ),
          trailing: _buildLanguageDropdown(context, ref),
        ),
      ],
    );
  }

  Widget _buildThemeSwitch(BuildContext context, WidgetRef ref) {
    final themeMode = ref.watch(themeProvider);
    final isDark =
        themeMode == ThemeMode.dark ||
        (themeMode == ThemeMode.system && context.isDarkMode);

    return Switch(
      value: isDark,
      onChanged: (value) {
        ref
            .read(themeProvider.notifier)
            .changeTheme(value ? ThemeMode.dark : ThemeMode.light);
      },
    );
  }

  Widget _buildLanguageDropdown(BuildContext context, WidgetRef ref) {
    final currentLocale = ref.watch(localeProvider);

    return DropdownButton<Locale>(
      value: currentLocale,
      underline: const SizedBox.shrink(),
      items: [
        DropdownMenuItem(
          value: const Locale('en'),
          child: Row(
            mainAxisSize: MainAxisSize.min,
            children: [
              AppText(
                context.l10n.appEndDrawerEnglish,
                style: AppTextStyle.bodyMedium,
              ),
            ],
          ),
        ),
        DropdownMenuItem(
          value: const Locale('id'),
          child: Row(
            mainAxisSize: MainAxisSize.min,
            children: [
              AppText(
                context.l10n.appEndDrawerIndonesian,
                style: AppTextStyle.bodyMedium,
              ),
            ],
          ),
        ),
        DropdownMenuItem(
          value: const Locale('ja'),
          child: Row(
            mainAxisSize: MainAxisSize.min,
            children: [
              AppText(
                context.l10n.appEndDrawerJapanese,
                style: AppTextStyle.bodyMedium,
              ),
            ],
          ),
        ),
      ],
      onChanged: (Locale? newLocale) {
        if (newLocale != null) {
          ref.read(localeProvider.notifier).changeLocale(newLocale);
        }
      },
    );
  }

  Widget _buildLogoutButton(BuildContext context, WidgetRef ref) {
    return Padding(
      padding: const EdgeInsets.all(16),
      child: SizedBox(
        width: double.infinity,
        child: OutlinedButton.icon(
          onPressed: () {
            Navigator.of(context).pop();
            ref.read(authNotifierProvider.notifier).logout();
          },
          icon: const Icon(Icons.logout, size: 18),
          label: Text(context.l10n.appEndDrawerLogout),
          style: OutlinedButton.styleFrom(
            foregroundColor: context.colorScheme.error,
            backgroundColor: Colors.transparent,
            side: BorderSide(color: context.colorScheme.error),
          ),
        ),
      ),
    );
  }
}

/// Hairline between rail groups (kraft rule on the light rail).
class _RailRule extends StatelessWidget {
  const _RailRule();

  @override
  Widget build(BuildContext context) => Divider(
    color: context.isDarkMode ? context.colors.border : AppColors.kraft300,
    height: 17,
    indent: 16,
    endIndent: 16,
  );
}
