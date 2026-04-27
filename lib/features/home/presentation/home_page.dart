import 'dart:io';

import 'package:app_tracking_transparency/app_tracking_transparency.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../core/ads/ad_setup.dart';
import '../../../core/ads/app_promo_manager.dart';
import '../../../core/ads/banner_ad_widget.dart';
import '../../../core/providers/timer_settings_provider.dart';
import '../../../core/timer/timer_settings.dart';
import '../../../l10n/app_localizations.dart';
import '../../focus_timer/domain/focus_phase.dart';
import '../../focus_timer/presentation/focus_timer_controller.dart';
import '../../focus_timer/presentation/widgets/hourglass_timer_widget.dart';

class HomePage extends ConsumerStatefulWidget {
  const HomePage({super.key});

  @override
  ConsumerState<HomePage> createState() => _HomePageState();
}

class _HomePageState extends ConsumerState<HomePage>
    with WidgetsBindingObserver {
  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addObserver(this);
    _initializeTracking();
  }

  @override
  void dispose() {
    WidgetsBinding.instance.removeObserver(this);
    super.dispose();
  }

  @override
  void didChangeAppLifecycleState(AppLifecycleState state) {
    if (state == AppLifecycleState.resumed) {
      ref.read(focusTimerControllerProvider.notifier).syncWithNow();
    }
  }

  Future<void> _initializeTracking() async {
    if (AdSetup.isUiTest) {
      return;
    }
    if (Platform.isIOS) {
      final status = await AppTrackingTransparency.trackingAuthorizationStatus;
      if (status == TrackingStatus.notDetermined) {
        await AppTrackingTransparency.requestTrackingAuthorization();
      }
    }
  }

  void _showMessage(String message) {
    if (!mounted) return;
    ScaffoldMessenger.of(
      context,
    ).showSnackBar(SnackBar(content: Text(message)));
  }

  Future<void> _openHowToSheet(AppLocalizations l10n) async {
    await showModalBottomSheet<void>(
      context: context,
      isScrollControlled: true,
      showDragHandle: true,
      builder: (context) {
        final theme = Theme.of(context);
        return SafeArea(
          key: const ValueKey('howToSheet'),
          child: Padding(
            padding: const EdgeInsets.fromLTRB(16, 8, 16, 16),
            child: ListView(
              shrinkWrap: true,
              children: [
                Text(
                  l10n.menuHowToUse,
                  style: theme.textTheme.titleLarge?.copyWith(
                    fontWeight: FontWeight.w700,
                  ),
                ),
                const SizedBox(height: 12),
                _HowToSection(
                  title: l10n.howToUse1Title,
                  description: l10n.howToUse1Desc,
                ),
                _HowToSection(
                  title: l10n.howToUse2Title,
                  description: l10n.howToUse2Desc,
                ),
                _HowToSection(
                  title: l10n.howToUse3Title,
                  description: l10n.howToUse3Desc,
                ),
                _HowToSection(
                  title: l10n.howToUse4Title,
                  description: l10n.howToUse4Desc,
                ),
              ],
            ),
          ),
        );
      },
    );
  }

  Future<void> _openSettingsSheet() async {
    await showModalBottomSheet<void>(
      context: context,
      isScrollControlled: true,
      showDragHandle: true,
      builder: (context) => const _TimerSettingsSheet(),
    );
    ref
        .read(focusTimerControllerProvider.notifier)
        .applyDurationsFromSettings();
  }

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context)!;
    final timerState = ref.watch(focusTimerControllerProvider);
    final timerController = ref.read(focusTimerControllerProvider.notifier);
    final settings = ref.watch(timerSettingsProvider);

    return Scaffold(
      endDrawer: Drawer(
        child: SafeArea(
          child: ListView(
            padding: EdgeInsets.zero,
            children: [
              ListTile(
                key: const ValueKey('drawerHowToItem'),
                leading: Icon(
                  Icons.help_outline,
                  color: Theme.of(context).colorScheme.primary,
                ),
                title: Text(
                  l10n.menuHowToUse,
                  maxLines: 2,
                  overflow: TextOverflow.ellipsis,
                ),
                onTap: () async {
                  Navigator.of(context).pop();
                  await _openHowToSheet(l10n);
                },
              ),
              ListTile(
                key: const ValueKey('drawerSettingsItem'),
                leading: Icon(
                  Icons.settings_outlined,
                  color: Theme.of(context).colorScheme.primary,
                ),
                title: Text(
                  l10n.menuSettings,
                  maxLines: 2,
                  overflow: TextOverflow.ellipsis,
                ),
                onTap: () async {
                  Navigator.of(context).pop();
                  await _openSettingsSheet();
                },
              ),
              ListTile(
                leading: Icon(
                  Icons.storefront_outlined,
                  color: Theme.of(context).colorScheme.primary,
                ),
                title: Text(
                  l10n.menuRecommendedApps,
                  maxLines: 2,
                  overflow: TextOverflow.ellipsis,
                ),
                onTap: () async {
                  Navigator.of(context).pop();
                  final ok = await AppPromoManager.openDeveloperAppsPage();
                  if (!context.mounted) return;
                  if (!ok) _showMessage(l10n.appPromoOpenError);
                },
              ),
            ],
          ),
        ),
      ),
      appBar: AppBar(
        title: Text(l10n.appTitle),
        actions: [
          if (AdSetup.isUiTest)
            IconButton(
              key: const ValueKey('uiTestOpenHowToButton'),
              onPressed: () => _openHowToSheet(l10n),
              icon: const Icon(Icons.help_outline),
            ),
          if (AdSetup.isUiTest)
            IconButton(
              key: const ValueKey('uiTestOpenSettingsButton'),
              onPressed: _openSettingsSheet,
              icon: const Icon(Icons.settings_outlined),
            ),
        ],
      ),
      body: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          if (AdSetup.showScreenshotCatchcopy)
            SafeArea(
              bottom: false,
              child: Container(
                width: double.infinity,
                color: const Color(0xFFFFEB3B),
                padding: const EdgeInsets.symmetric(
                  horizontal: 12,
                  vertical: 10,
                ),
                child: Text(
                  l10n.screenshotCatchcopy,
                  textAlign: TextAlign.center,
                  softWrap: true,
                  style: Theme.of(context).textTheme.titleMedium?.copyWith(
                    fontWeight: FontWeight.w700,
                    color: const Color(0xFF3E2723),
                  ),
                ),
              ),
            ),
          const BannerAdWidget(),
          Expanded(
            child: SafeArea(
              top: false,
              child: LayoutBuilder(
                builder: (context, constraints) {
                  const maxWidth = 520.0;
                  final horizontalPadding = constraints.maxWidth >= 600
                      ? 24.0
                      : 16.0;
                  return SingleChildScrollView(
                    padding: EdgeInsets.fromLTRB(
                      horizontalPadding,
                      16,
                      horizontalPadding,
                      24,
                    ),
                    child: ConstrainedBox(
                      constraints: BoxConstraints(
                        minHeight: constraints.maxHeight - 40,
                      ),
                      child: Center(
                        child: ConstrainedBox(
                          constraints: const BoxConstraints(maxWidth: maxWidth),
                          child: Card(
                            child: Padding(
                              padding: const EdgeInsets.all(16),
                              child: Column(
                                children: [
                                  SizedBox(
                                    height: 320,
                                    child: HourglassTimerWidget(
                                      remainingSeconds:
                                          timerState.remaining.inSeconds,
                                      totalSeconds: timerState.total.inSeconds,
                                      isRunning: timerState.isRunning,
                                      style: settings.hourglassStyle,
                                    ),
                                  ),
                                  const SizedBox(height: 12),
                                  _TimerDisplayWidget(
                                    remaining: timerState.remaining,
                                    progress: timerState.progress,
                                    style: settings.timerStyle,
                                  ),
                                  const SizedBox(height: 12),
                                  SegmentedButton<FocusPhase>(
                                    segments: <ButtonSegment<FocusPhase>>[
                                      ButtonSegment(
                                        value: FocusPhase.focus,
                                        label: Text(l10n.categoryWork),
                                      ),
                                      ButtonSegment(
                                        value: FocusPhase.shortBreak,
                                        label: Text(l10n.categoryPrivate),
                                      ),
                                    ],
                                    selected: <FocusPhase>{timerState.phase},
                                    showSelectedIcon: false,
                                    onSelectionChanged: (selection) {
                                      timerController.switchPhase(
                                        selection.first,
                                      );
                                    },
                                  ),
                                  const SizedBox(height: 12),
                                  ClipRRect(
                                    borderRadius: BorderRadius.circular(8),
                                    child: LinearProgressIndicator(
                                      value: timerState.progress,
                                      minHeight: 10,
                                    ),
                                  ),
                                  const SizedBox(height: 12),
                                  Wrap(
                                    alignment: WrapAlignment.center,
                                    spacing: 10,
                                    runSpacing: 8,
                                    children: [
                                      FilledButton.icon(
                                        onPressed:
                                            timerController.togglePlayPause,
                                        icon: Icon(
                                          timerState.isRunning
                                              ? Icons.pause_circle_filled_rounded
                                              : Icons.play_circle_fill_rounded,
                                        ),
                                        label: Text(
                                          timerState.isRunning
                                              ? l10n.skip
                                              : l10n.next,
                                        ),
                                      ),
                                      OutlinedButton.icon(
                                        onPressed:
                                            timerController.resetCurrentPhase,
                                        icon: const Icon(Icons.refresh),
                                        label: Text(l10n.cancel),
                                      ),
                                    ],
                                  ),
                                ],
                              ),
                            ),
                          ),
                        ),
                      ),
                    ),
                  );
                },
              ),
            ),
          ),
        ],
      ),
    );
  }

}

class _HowToSection extends StatelessWidget {
  const _HowToSection({required this.title, required this.description});

  final String title;
  final String description;

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 14),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            title,
            style: Theme.of(
              context,
            ).textTheme.titleMedium?.copyWith(fontWeight: FontWeight.w700),
          ),
          const SizedBox(height: 6),
          Text(description, style: Theme.of(context).textTheme.bodyMedium),
        ],
      ),
    );
  }
}

class _TimerSettingsSheet extends ConsumerWidget {
  const _TimerSettingsSheet();

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final l10n = AppLocalizations.of(context)!;
    final settings = ref.watch(timerSettingsProvider);
    final notifier = ref.read(timerSettingsProvider.notifier);

    Future<void> setPreset(int focus, int brk) async {
      await notifier.updateDurations(focusMinutes: focus, breakMinutes: brk);
    }

    return SafeArea(
      key: const ValueKey('settingsSheet'),
      child: Padding(
        padding: const EdgeInsets.fromLTRB(16, 8, 16, 16),
        child: ListView(
          shrinkWrap: true,
          children: [
            Text(
              l10n.settingsTitle,
              style: Theme.of(
                context,
              ).textTheme.titleLarge?.copyWith(fontWeight: FontWeight.w700),
            ),
            const SizedBox(height: 12),
            Wrap(
              spacing: 8,
              runSpacing: 8,
              children: [
                ChoiceChip(
                  label: Text(l10n.settingsPreset255),
                  selected:
                      settings.focusMinutes == 25 && settings.breakMinutes == 5,
                  onSelected: (_) => setPreset(25, 5),
                ),
                ChoiceChip(
                  label: Text(l10n.settingsPreset5010),
                  selected:
                      settings.focusMinutes == 50 &&
                      settings.breakMinutes == 10,
                  onSelected: (_) => setPreset(50, 10),
                ),
                ChoiceChip(
                  label: Text(l10n.settingsPreset153),
                  selected:
                      settings.focusMinutes == 15 && settings.breakMinutes == 3,
                  onSelected: (_) => setPreset(15, 3),
                ),
              ],
            ),
            const SizedBox(height: 12),
            Text(l10n.settingsFocusMinutes(settings.focusMinutes)),
            Slider(
              value: settings.focusMinutes.toDouble(),
              min: 5,
              max: 90,
              divisions: 17,
              label: '${settings.focusMinutes}',
              onChanged: (v) {
                notifier.updateDurations(
                  focusMinutes: v.round(),
                  breakMinutes: settings.breakMinutes,
                );
              },
            ),
            Text(l10n.settingsBreakMinutes(settings.breakMinutes)),
            Slider(
              value: settings.breakMinutes.toDouble(),
              min: 1,
              max: 30,
              divisions: 29,
              label: '${settings.breakMinutes}',
              onChanged: (v) {
                notifier.updateDurations(
                  focusMinutes: settings.focusMinutes,
                  breakMinutes: v.round(),
                );
              },
            ),
            SwitchListTile(
              value: settings.notificationsEnabled,
              onChanged: notifier.setNotifications,
              title: Text(l10n.settingsEnableNotifications),
            ),
            SwitchListTile(
              value: settings.backgroundModeEnabled,
              onChanged: notifier.setBackgroundMode,
              title: Text(l10n.settingsEnableBackground),
            ),
            SwitchListTile(
              value: settings.ambientSoundEnabled,
              onChanged: notifier.setAmbientSound,
              title: Text(l10n.settingsEnableAmbientSound),
            ),
            const SizedBox(height: 8),
            Text(
              l10n.settingsHourglassAppearance,
              style: Theme.of(
                context,
              ).textTheme.titleMedium?.copyWith(fontWeight: FontWeight.w700),
            ),
            const SizedBox(height: 8),
            SegmentedButton<HourglassVisualStyle>(
              segments: <ButtonSegment<HourglassVisualStyle>>[
                ButtonSegment(
                  value: HourglassVisualStyle.classic,
                  label: Text(l10n.settingsHourglassClassic),
                ),
                ButtonSegment(
                  value: HourglassVisualStyle.modern,
                  label: Text(l10n.settingsHourglassModern),
                ),
              ],
              selected: <HourglassVisualStyle>{settings.hourglassStyle},
              showSelectedIcon: false,
              onSelectionChanged: (selection) {
                notifier.setHourglassStyle(selection.first);
              },
            ),
            const SizedBox(height: 12),
            Text(
              l10n.settingsTimerAppearance,
              style: Theme.of(
                context,
              ).textTheme.titleMedium?.copyWith(fontWeight: FontWeight.w700),
            ),
            const SizedBox(height: 8),
            SegmentedButton<TimerVisualStyle>(
              segments: <ButtonSegment<TimerVisualStyle>>[
                ButtonSegment(
                  value: TimerVisualStyle.digital,
                  label: Text(l10n.settingsTimerDigital),
                ),
                ButtonSegment(
                  value: TimerVisualStyle.ring,
                  label: Text(l10n.settingsTimerRing),
                ),
              ],
              selected: <TimerVisualStyle>{settings.timerStyle},
              showSelectedIcon: false,
              onSelectionChanged: (selection) {
                notifier.setTimerStyle(selection.first);
              },
            ),
          ],
        ),
      ),
    );
  }
}

class _TimerDisplayWidget extends StatelessWidget {
  const _TimerDisplayWidget({
    required this.remaining,
    required this.progress,
    required this.style,
  });

  final Duration remaining;
  final double progress;
  final TimerVisualStyle style;

  @override
  Widget build(BuildContext context) {
    final formatted = _formatDuration(remaining);
    if (style == TimerVisualStyle.digital) {
      return Text(
        formatted,
        style: Theme.of(
          context,
        ).textTheme.displaySmall?.copyWith(fontWeight: FontWeight.w700),
      );
    }

    final remainingRatio = (1 - progress).clamp(0.0, 1.0);
    final ringColor = Color.lerp(
      const Color(0xFFE85D5D),
      const Color(0xFF43A047),
      remainingRatio,
    )!;
    final ringTrackColor = Color.lerp(
      Theme.of(context).colorScheme.surfaceContainerHighest,
      ringColor.withValues(alpha: 0.15),
      0.35,
    )!;

    return SizedBox(
      width: 150,
      height: 150,
      child: Stack(
        alignment: Alignment.center,
        children: [
          CircularProgressIndicator(
            value: progress,
            strokeWidth: 10,
            color: ringColor,
            backgroundColor: ringTrackColor,
          ),
          Text(
            formatted,
            style: Theme.of(
              context,
            ).textTheme.headlineSmall?.copyWith(fontWeight: FontWeight.w700),
          ),
        ],
      ),
    );
  }

  static String _formatDuration(Duration duration) {
    final minutes = duration.inMinutes.remainder(60).toString().padLeft(2, '0');
    final seconds = duration.inSeconds.remainder(60).toString().padLeft(2, '0');
    return '$minutes:$seconds';
  }
}
