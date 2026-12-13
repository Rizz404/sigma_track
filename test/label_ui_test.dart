import 'dart:io';

import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:sigma_track/core/enums/model_entity_enums.dart';
import 'package:sigma_track/core/themes/app_colors.dart';
import 'package:sigma_track/core/themes/app_theme.dart';
import 'package:sigma_track/shared/presentation/widgets/app_button.dart';
import 'package:sigma_track/shared/presentation/widgets/label_ui.dart';

/// Load the real fonts so goldens show actual glyphs instead of Ahem boxes.
Future<void> _loadFonts() async {
  // Material icons ship with the Flutter SDK, not the app bundle.
  final root = Platform.environment['FLUTTER_ROOT'];
  final icons = File('$root/bin/cache/artifacts/material_fonts/MaterialIcons-Regular.otf');
  if (root != null && icons.existsSync()) {
    await (FontLoader('MaterialIcons')
          ..addFont(Future.value(ByteData.sublistView(icons.readAsBytesSync()))))
        .load();
  }
  // google_fonts resolves bundled google_fonts/*.ttf assets itself.
  await GoogleFonts.pendingFonts([
    for (final w in [FontWeight.w400, FontWeight.w500, FontWeight.w600, FontWeight.w700])
      GoogleFonts.archivo(fontWeight: w),
    GoogleFonts.b612Mono(),
    GoogleFonts.b612Mono(fontWeight: FontWeight.w700),
  ]);
}

Widget _app(ThemeData theme, Widget child) => MaterialApp(
  debugShowCheckedModeBanner: false,
  theme: theme,
  home: Scaffold(
    body: SingleChildScrollView(padding: const EdgeInsets.all(16), child: child),
  ),
);

Widget _specimen() => Column(
  crossAxisAlignment: CrossAxisAlignment.stretch,
  children: [
    const LabelWordmark(name: 'Inventory'),
    const SizedBox(height: 16),
    ThermalLabel(
      tag: 'FURN-00002',
      name: 'Epson Whiteboard',
      matrix: const ColoredBox(color: AppColors.ink),
      sticker: const LabelChip(label: 'Active', tone: LabelTone.ok),
      meta: const Row(
        children: [Icon(Icons.place_outlined), SizedBox(width: 4), Text('Annex Building')],
      ),
    ),
    const SizedBox(height: 16),
    const WaybillStrip(
      tag: 'LAP-0142',
      name: 'ThinkPad T14',
      from: WaybillStop(location: 'WH-A', person: 'Foster Kulas'),
      to: WaybillStop(location: 'HQ-3F'),
      fromLabel: 'From',
      toLabel: 'To',
      notSetLabel: 'Not set',
      trailing: Text('12 Dec 2026'),
    ),
    const SizedBox(height: 16),
    Wrap(
      spacing: 6,
      runSpacing: 6,
      children: [
        for (final s in AssetStatus.values)
          LabelChip(label: s.value, tone: LabelChip.forStatus(s)),
        for (final c in AssetCondition.values)
          LabelChip(label: c.value, tone: LabelChip.forCondition(c)),
      ],
    ),
    const SizedBox(height: 16),
    AppButton(text: 'Sign in', onPressed: () {}),
    const SizedBox(height: 8),
    AppButton(text: 'Cancel', variant: AppButtonVariant.outlined, onPressed: () {}),
    const SizedBox(height: 8),
    const TextField(decoration: InputDecoration(labelText: 'Email')),
  ],
);

void main() {
  TestWidgetsFlutterBinding.ensureInitialized();
  setUpAll(() async {
    GoogleFonts.config.allowRuntimeFetching = false;
    await _loadFonts();
  });

  test('status tones follow the web chip palette', () {
    expect(LabelChip.forStatus(AssetStatus.active), LabelTone.ok);
    expect(LabelChip.forStatus(AssetStatus.maintenance), LabelTone.attention);
    expect(LabelChip.forStatus(AssetStatus.lost), LabelTone.gone);
    expect(LabelChip.forCondition(AssetCondition.damaged), LabelTone.bad);
    expect(LabelChip.forPriority(IssuePriority.critical), LabelTone.sticker);
    expect(LabelChip.forIssueStatus(IssueStatus.closed), LabelTone.outline);
  });

  test('primary action is sticker orange with ink text', () {
    final theme = AppTheme.lightTheme;
    final style = theme.elevatedButtonTheme.style!;
    expect(style.backgroundColor!.resolve({}), AppColors.sticker);
    expect(style.foregroundColor!.resolve({}), AppColors.ink);
    expect(theme.scaffoldBackgroundColor, AppColors.paper);
  });

  for (final (name, theme) in [
    ('light', AppTheme.lightTheme),
    ('dark', AppTheme.darkTheme),
  ]) {
    testWidgets('label specimen renders ($name)', (tester) async {
      tester.view.physicalSize = const Size(390 * 3, 900 * 3);
      tester.view.devicePixelRatio = 3;
      addTearDown(tester.view.reset);
      await tester.pumpWidget(_app(theme, _specimen()));
      await tester.pumpAndSettle();
      expect(find.text('FURN-00002'), findsOneWidget);
      expect(tester.takeException(), isNull);
      await expectLater(
        find.byType(MaterialApp),
        matchesGoldenFile('goldens/label_specimen_$name.png'),
      );
    });
  }
}
