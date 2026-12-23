import 'dart:async';

import 'package:clock/clock.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:kdbx/kdbx.dart';
import 'package:keynest/services/security_service.dart';
import 'package:keynest/theme.dart';
import 'package:keynest/ui/design_system/design_system.dart';
import 'package:keynest/utils/entry_totp_helper.dart';
import 'package:percent_indicator/percent_indicator.dart';

/// Interactive, live-updating TOTP authenticator tile for entry view mode across
/// Logins, Cards, and Notes. Displays generated time-based codes, a countdown badge,
/// and provides tap-to-copy and visibility toggle.
class KeyNestTotpTile extends StatefulWidget {
  const KeyNestTotpTile({
    super.key,
    required this.entry,
    this.secret,
    this.label,
    this.isMasked = false,
    this.onToggleMask,
    this.onDelete,
    this.compact = false,
    this.isGrouped = false,
  });

  final KdbxEntry entry;
  final String? secret;
  final String? label;
  final bool isMasked;
  final VoidCallback? onToggleMask;
  final VoidCallback? onDelete;
  final bool compact;

  /// The tile is a row inside a [KeyNestFieldGroup] that draws the surface.
  final bool isGrouped;

  @override
  State<KeyNestTotpTile> createState() => _KeyNestTotpTileState();
}

class _KeyNestTotpTileState extends State<KeyNestTotpTile>
    with WidgetsBindingObserver {
  Timer? _timer;
  int? _currentStep;
  String? _totpCode;
  int _remaining = 30;
  int _period = 30;

  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addObserver(this);
    _recompute();
    _startTimer();
  }

  @override
  void didUpdateWidget(KeyNestTotpTile oldWidget) {
    super.didUpdateWidget(oldWidget);
    if (oldWidget.entry != widget.entry ||
        oldWidget.secret != widget.secret ||
        oldWidget.isMasked != widget.isMasked) {
      _currentStep = null;
      _recompute();
    }
  }

  @override
  void didChangeAppLifecycleState(AppLifecycleState state) {
    if (state == AppLifecycleState.resumed) {
      _startTimer();
    } else {
      _stopTimer();
    }
  }

  void _startTimer() {
    if (_timer != null && _timer!.isActive) {
      return;
    }
    _timer?.cancel();
    _timer = Timer.periodic(const Duration(seconds: 1), (_) {
      _recompute();
    });
  }

  void _stopTimer() {
    _timer?.cancel();
    _timer = null;
  }

  @override
  void dispose() {
    WidgetsBinding.instance.removeObserver(this);
    _stopTimer();
    super.dispose();
  }

  void _recompute() {
    final nowMs = clock.now().millisecondsSinceEpoch;
    final nowSec = nowMs ~/ 1000;
    final activePeriod = _period > 0 ? _period : 30;
    final step = nowSec ~/ activePeriod;

    if (_currentStep != step || _totpCode == null) {
      _currentStep = step;
      final EntryTotpInfo? info;
      final customSecret = widget.secret?.trim();
      if (customSecret != null && customSecret.isNotEmpty) {
        info = EntryTotpHelper.getTotpInfoForSecret(
          customSecret,
          entry: widget.entry,
          timestampMs: nowMs,
        );
      } else {
        info = EntryTotpHelper.getTotpInfo(
          widget.entry,
          timestampMs: nowMs,
        );
      }

      _totpCode = info?.code;
      if (info != null && info.period > 0) {
        _period = info.period;
      }
    }

    final period = _period > 0 ? _period : 30;
    final remaining = period - (nowSec % period);
    if (mounted) {
      setState(() {
        _remaining = remaining;
      });
    }
  }

  @override
  Widget build(BuildContext context) {
    final isDark = Theme.of(context).brightness == Brightness.dark;
    final displayLabel = widget.label ?? 'One-time password';

    final VoidCallback? copyCallback = _totpCode != null
        ? () {
            HapticFeedback.lightImpact();
            SecurityService.copySensitive(
              context,
              _totpCode!,
              label: displayLabel,
            );
          }
        : null;

    final isUrgent = _remaining <= 5;
    final accent = isUrgent
        ? KeyNestTokens.errorColorFor(isDark)
        : KeyNestTokens.primaryColorFor(isDark);
    final code = _totpCode;
    final text = widget.isMasked ? '••••••' : (code ?? '------');
    // Groups the digits with a gap that is not part of the text, so that
    // selecting or reading the code yields the digits alone.
    final split = !widget.isMasked && text.length == 6 ? 3 : 0;

    final row = KeyNestFieldRow(
      label: displayLabel,
      onTap: copyCallback,
      value: Text.rich(
        TextSpan(
          children: [
            if (split > 0) ...[
              TextSpan(text: text.substring(0, split - 1)),
              TextSpan(
                text: text[split - 1],
                style: const TextStyle(letterSpacing: 7),
              ),
            ],
            TextSpan(text: text.substring(split)),
          ],
        ),
        style: TextStyle(
          fontFamily: widget.isMasked ? null : KeyNestTheme.monoFontFamily,
          fontWeight: widget.isMasked ? null : FontWeight.w600,
          fontSize: widget.isMasked ? null : (widget.compact ? 15 : 17),
          letterSpacing: widget.isMasked ? 2 : 0.5,
          height: 1.3,
        ),
      ),
      actions: [
        if (code != null)
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 6),
            child: Row(
              mainAxisSize: MainAxisSize.min,
              children: [
                Text(
                  '${_remaining}s',
                  textScaler: TextScaler.noScaling,
                  style: TextStyle(
                    fontSize: 12,
                    fontFeatures: const [FontFeature.tabularFigures()],
                    color: isUrgent
                        ? accent
                        : KeyNestTokens.textSecondaryFor(isDark),
                  ),
                ),
                const SizedBox(width: 6),
                CircularPercentIndicator(
                  radius: 8,
                  lineWidth: 2,
                  percent: (_remaining / _period).clamp(0.0, 1.0),
                  progressColor: accent,
                  backgroundColor: KeyNestTokens.hairline(isDark),
                  circularStrokeCap: CircularStrokeCap.round,
                ),
              ],
            ),
          ),
        if (widget.onToggleMask != null)
          KeyNestRowAction(
            icon: widget.isMasked
                ? Icons.visibility_outlined
                : Icons.visibility_off_outlined,
            tooltip: widget.isMasked ? 'Reveal TOTP' : 'Hide TOTP',
            onPressed: widget.onToggleMask,
          ),
        if (widget.onDelete != null)
          KeyNestRowAction(
            icon: Icons.delete_outline_rounded,
            tooltip: 'Delete field',
            color: KeyNestTokens.errorColorFor(isDark),
            onPressed: widget.onDelete,
          ),
      ],
    );
    return widget.isGrouped
        ? row
        : KeyNestFieldGroup(
            margin: EdgeInsets.only(bottom: widget.compact ? 8 : 12),
            children: [row],
          );
  }
}
