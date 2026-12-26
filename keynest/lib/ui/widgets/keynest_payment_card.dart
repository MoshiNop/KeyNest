import 'package:flutter/material.dart';
import 'package:keynest/l10n-generated/app_localizations.dart';
import 'package:keynest/ui/design_system/design_system.dart';
import 'package:keynest/ui/widgets/keynest_search_highlight.dart';
import 'package:keynest/utils/loc.dart';

enum CardFinish { matte, metal, plastic }

enum GradientDirection { diagonal, horizontal, vertical }

enum CardOrientation { landscape, portrait }

enum NamePosition { left, center, right }

class KeyNestPaymentCardView extends StatelessWidget {
  const KeyNestPaymentCardView({
    super.key,
    this.cardholderName = '',
    this.cardNumber = '•••• •••• •••• ••••',
    this.expiry = '',
    this.cardNetwork = 'Auto',
    this.cardColor = const Color(0xFF1E293B),
    Color? secondaryColor,
    this.finish = CardFinish.matte,
    this.gradientDirection = GradientDirection.diagonal,
    this.orientation = CardOrientation.landscape,
    this.namePosition = NamePosition.left,
    Color? nameColor,
    this.isMasked = true,
    this.onToggleMask,
    this.searchQuery,
  }) : _secondaryColor = secondaryColor,
       _nameColor = nameColor;

  /// Text and icons drawn on a light [cardColor].
  static const _foregroundOnLight = Color(0xFF0F172A);

  /// Color of a card for which none was chosen, by its network, so that two
  /// such cards can be told apart.
  static Color defaultColorFor(String network, String number) {
    final name = network.toLowerCase();
    final digits = number.replaceAll(RegExp(r'\D'), '');
    bool isIt(String label, String pattern) =>
        name.contains(label) ||
        ((name.isEmpty || name == 'auto') &&
            RegExp('^(?:$pattern)').hasMatch(digits));
    if (isIt('amex', '3[47]') || name.contains('american')) {
      return const Color(0xFF0B5C6B);
    }
    if (isIt('visa', '4')) {
      return const Color(0xFF2B3596);
    }
    if (isIt('master', '5[1-5]|2[2-7]')) {
      return const Color(0xFF7A2E1D);
    }
    if (isIt('discover', '6')) {
      return const Color(0xFF7A4A08);
    }
    return const Color(0xFF1E293B);
  }

  /// Safely parses hex color strings (supports #, 0x, 6-digit RRGGBB, and 8-digit AARRGGBB),
  /// preventing 100% transparent or failed color rendering.
  static Color parseCardColor(
    String? rawColorHex, [
    Color defaultColor = const Color(0xFF1E293B),
  ]) {
    if (rawColorHex == null) {
      return defaultColor;
    }
    var clean = rawColorHex.trim();
    while (clean.startsWith('#')) {
      clean = clean.substring(1).trim();
    }
    if (clean.toLowerCase().startsWith('0x')) {
      clean = clean.substring(2).trim();
    }
    if (clean.isEmpty) {
      return defaultColor;
    }
    if (clean.length == 6) {
      clean = 'FF$clean';
    }
    final val = int.tryParse(clean, radix: 16);
    if (val == null) {
      return defaultColor;
    }
    return Color(val);
  }

  /// A placeholder is shown where [cardholderName] or [expiry] is empty.
  final String cardholderName;
  final String cardNumber;
  final String expiry;
  final String cardNetwork;
  final Color cardColor;
  final Color? _secondaryColor;
  final CardFinish finish;
  final GradientDirection gradientDirection;
  final CardOrientation orientation;
  final NamePosition namePosition;
  final Color? _nameColor;

  /// Whether [cardColor] is light enough that white text would be hard to
  /// read on it (e.g. the amber preset, about 2:1 against white).
  bool get _isLightCard =>
      ThemeData.estimateBrightnessForColor(cardColor) == Brightness.light;

  /// White on dark cards, near-black on light ones.
  Color get _foreground => _isLightCard ? _foregroundOnLight : Colors.white;

  /// For secondary details: expiry and decorative icons.
  Color get _mutedForeground => _isLightCard
      ? _foregroundOnLight.withValues(alpha: 0.75)
      : Colors.white70;

  /// The far end of the gradient. Left unset, a light card fades into a
  /// darker shade of itself rather than into the dark default, which the
  /// dark foreground would vanish on.
  Color get secondaryColor =>
      _secondaryColor ??
      (_isLightCard
          ? Color.lerp(cardColor, Colors.black, 0.3)!
          : const Color(0xFF0F172A));

  Color get nameColor => _nameColor ?? _foreground;
  final bool isMasked;
  final VoidCallback? onToggleMask;
  final String? searchQuery;

  String get _displayCardNumber {
    if (cardNumber.isEmpty) {
      return '•••• •••• •••• ••••';
    }
    final clean = cardNumber.replaceAll(RegExp(r'\D'), '');
    if (isMasked) {
      if (cardNumber.contains('•') || cardNumber.contains('*')) {
        return cardNumber;
      }
      if (clean.length >= 4) {
        return '•••• •••• •••• ${clean.substring(clean.length - 4)}';
      }
      return '•••• •••• •••• ••••';
    } else {
      if (clean.length <= 4) {
        return clean;
      }
      return clean
          .replaceAllMapped(RegExp(r'.{4}'), (m) => '${m.group(0)} ')
          .trim();
    }
  }

  String _detectedNetwork() {
    if (cardNetwork != 'Auto') {
      return cardNetwork;
    }
    final clean = cardNumber.replaceAll(RegExp(r'\s+'), '');
    if (clean.startsWith('4')) {
      return 'Visa';
    }
    if (clean.startsWith(RegExp(r'5[1-5]')) ||
        clean.startsWith(RegExp(r'2[2-7]'))) {
      return 'Mastercard';
    }
    if (clean.startsWith('34') || clean.startsWith('37')) {
      return 'American Express';
    }
    if (clean.startsWith('6011') || clean.startsWith('65')) {
      return 'Discover';
    }
    if (clean.startsWith(RegExp(r'35[2-8]'))) {
      return 'JCB';
    }
    if (clean.startsWith(RegExp(r'30[0-5]')) ||
        clean.startsWith('36') ||
        clean.startsWith('38')) {
      return 'Diners Club';
    }
    if (clean.startsWith(RegExp(r'(508|60|65)'))) {
      return 'RuPay';
    }
    return 'Card';
  }

  LinearGradient _buildGradient() {
    Alignment begin;
    Alignment end;
    switch (gradientDirection) {
      case GradientDirection.horizontal:
        begin = Alignment.centerLeft;
        end = Alignment.centerRight;
        break;
      case GradientDirection.vertical:
        begin = Alignment.topCenter;
        end = Alignment.bottomCenter;
        break;
      case GradientDirection.diagonal:
        begin = Alignment.topLeft;
        end = Alignment.bottomRight;
        break;
    }

    if (finish == CardFinish.metal) {
      return LinearGradient(
        begin: begin,
        end: end,
        colors: [
          cardColor,
          Color.lerp(cardColor, Colors.white, 0.16)!,
          cardColor,
          secondaryColor,
        ],
        stops: const [0.0, 0.32, 0.62, 1.0],
      );
    }

    return LinearGradient(
      begin: begin,
      end: end,
      colors: [cardColor, secondaryColor],
    );
  }

  Widget _buildNetworkBadge() {
    final net = _detectedNetwork();
    switch (net) {
      case 'Visa':
        return Text(
          'VISA',
          style: TextStyle(
            color: _foreground,
            fontSize: 25,
            height: 1,
            fontWeight: FontWeight.w700,
            fontStyle: FontStyle.italic,
            letterSpacing: -0.4,
          ),
        );
      case 'Mastercard':
        return const CustomPaint(
          size: Size(42, 26),
          painter: _MastercardPainter(),
        );
      case 'American Express':
      case 'Amex':
        return Container(
          padding: const EdgeInsets.symmetric(horizontal: 7, vertical: 4),
          decoration: BoxDecoration(
            border: Border.all(color: _foreground, width: 1.4),
            borderRadius: BorderRadius.circular(5),
          ),
          child: Text(
            'AMEX',
            style: TextStyle(
              color: _foreground,
              fontWeight: FontWeight.w700,
              fontSize: 13,
              height: 1,
              letterSpacing: 0.6,
            ),
          ),
        );
      case 'Card':
        return Icon(
          KeyNestSymbols.creditCard,
          color: _mutedForeground,
          size: 26,
        );
      default:
        return Text(
          net,
          style: TextStyle(
            color: _foreground,
            fontSize: 16,
            height: 1.1,
            fontWeight: FontWeight.w600,
          ),
        );
    }
  }

  Widget _buildMaskButton(AppLocalizations loc) => Material(
    type: MaterialType.transparency,
    child: InkResponse(
      radius: 20,
      onTap: onToggleMask,
      child: SizedBox.square(
        dimension: 44,
        child: Center(
          child: Container(
            width: 34,
            height: 34,
            decoration: BoxDecoration(
              color: _foreground.withValues(alpha: 0.12),
              shape: BoxShape.circle,
            ),
            child: Icon(
              isMasked
                  ? KeyNestSymbols.visibility
                  : KeyNestSymbols.visibilityOff,
              color: _foreground,
              size: 19,
              semanticLabel: isMasked
                  ? loc.paymentCardShowNumber
                  : loc.paymentCardHideNumber,
            ),
          ),
        ),
      ),
    ),
  );

  @override
  Widget build(BuildContext context) {
    final loc = context.loc;
    // Proportions of a real card, 85.6 by 54 mm.
    final isLandscape = orientation == CardOrientation.landscape;
    final width = isLandscape ? 360.0 : 226.0;
    final height = isLandscape ? 227.0 : 358.0;
    final radius = BorderRadius.circular(16);

    final nameAlign = namePosition == NamePosition.left
        ? CrossAxisAlignment.start
        : namePosition == NamePosition.right
        ? CrossAxisAlignment.end
        : CrossAxisAlignment.center;

    return Center(
      child: FittedBox(
        fit: BoxFit.scaleDown,
        child: Container(
          width: width,
          height: height,
          clipBehavior: Clip.antiAlias,
          decoration: BoxDecoration(
            gradient: _buildGradient(),
            borderRadius: radius,
            boxShadow: [
              BoxShadow(
                color: Colors.black.withValues(alpha: 0.16),
                blurRadius: 20,
                offset: const Offset(0, 8),
              ),
            ],
          ),
          child: CustomPaint(
            painter: _CardArtPainter(_foreground, finish),
            child: Padding(
              padding: const EdgeInsets.fromLTRB(22, 20, 22, 20),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.stretch,
                children: [
                  SizedBox(
                    height: 34,
                    child: Row(
                      children: [
                        const CustomPaint(
                          size: Size(42, 32),
                          painter: _ChipPainter(),
                        ),
                        const SizedBox(width: 10),
                        CustomPaint(
                          size: const Size(16, 20),
                          painter: _ContactlessPainter(_mutedForeground),
                        ),
                        const Spacer(),
                        if (onToggleMask != null)
                          // The touch area reaches into the margin of the card.
                          Transform.translate(
                            offset: const Offset(5, 0),
                            child: SizedBox(
                              width: 44,
                              child: OverflowBox(
                                maxHeight: 44,
                                child: _buildMaskButton(loc),
                              ),
                            ),
                          ),
                      ],
                    ),
                  ),
                  const Spacer(),
                  FittedBox(
                    fit: BoxFit.scaleDown,
                    alignment: Alignment.centerLeft,
                    child: KeyNestSearchHighlight.text(
                      text: _displayCardNumber,
                      query: searchQuery,
                      isDark: false,
                      highlightColor: Colors.amberAccent,
                      style: TextStyle(
                        color: _foreground,
                        fontSize: 21,
                        height: 1.2,
                        letterSpacing: 0.9,
                        fontWeight: FontWeight.w500,
                        fontFamily: 'JetBrainsMono',
                      ),
                    ),
                  ),
                  const Spacer(),
                  Row(
                    crossAxisAlignment: CrossAxisAlignment.end,
                    children: [
                      Expanded(
                        child: Column(
                          crossAxisAlignment: nameAlign,
                          mainAxisSize: MainAxisSize.min,
                          children: [
                            Text(
                              expiry.isEmpty
                                  ? loc.paymentCardExpiryPlaceholder
                                  : expiry,
                              style: TextStyle(
                                color: _mutedForeground,
                                fontSize: 12.5,
                                height: 1.25,
                                letterSpacing: 0.6,
                                fontWeight: FontWeight.w500,
                                fontFeatures: const [
                                  FontFeature.tabularFigures(),
                                ],
                              ),
                            ),
                            const SizedBox(height: 4),
                            KeyNestSearchHighlight.text(
                              text: cardholderName.isEmpty
                                  ? loc.paymentCardHolderPlaceholder
                                  : cardholderName.toUpperCase(),
                              query: searchQuery,
                              isDark: false,
                              highlightColor: Colors.amberAccent,
                              maxLines: 1,
                              overflow: TextOverflow.ellipsis,
                              style: TextStyle(
                                color: nameColor,
                                fontSize: 13.5,
                                height: 1.25,
                                fontWeight: FontWeight.w500,
                                letterSpacing: 0.8,
                              ),
                            ),
                          ],
                        ),
                      ),
                      const SizedBox(width: 12),
                      _buildNetworkBadge(),
                    ],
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

/// Surface of the card: two wide planes that overlap at the corner, and what
/// the finish adds to them. A thin light edge closes the outline.
class _CardArtPainter extends CustomPainter {
  const _CardArtPainter(this.color, this.finish);

  final Color color;
  final CardFinish finish;

  @override
  void paint(Canvas canvas, Size size) {
    final reach = size.longestSide;
    final plane = Paint()..color = color.withValues(alpha: 0.035);
    canvas
      ..drawCircle(Offset(size.width * 0.98, -reach * 0.1), reach * 0.52, plane)
      ..drawCircle(Offset(size.width * 1.1, size.height), reach * 0.6, plane);

    final line = Paint()
      ..color = color.withValues(alpha: 0.045)
      ..style = PaintingStyle.stroke
      ..strokeWidth = 0.8;
    switch (finish) {
      case CardFinish.matte:
        // Fine rings, like the engraving on a bank note.
        for (var i = 0; i < 9; i++) {
          canvas.drawCircle(
            Offset(size.width * 1.1, size.height),
            reach * (0.63 + i * 0.03),
            line,
          );
        }
      case CardFinish.metal:
        // Brushed: hair-thin strokes in one direction.
        for (var y = 1.5; y < size.height; y += 3) {
          canvas.drawLine(Offset(0, y), Offset(size.width, y), line);
        }
      case CardFinish.plastic:
        // Gloss: one clean reflection across the card.
        canvas.drawPath(
          Path()
            ..moveTo(size.width * 0.38, 0)
            ..lineTo(size.width * 0.78, 0)
            ..lineTo(size.width * 0.4, size.height)
            ..lineTo(0, size.height)
            ..close(),
          Paint()..color = Colors.white.withValues(alpha: 0.07),
        );
    }
    canvas.drawRRect(
      RRect.fromRectAndRadius(
        (Offset.zero & size).deflate(0.5),
        const Radius.circular(15.5),
      ),
      Paint()
        ..color = Colors.white.withValues(alpha: 0.14)
        ..style = PaintingStyle.stroke,
    );
  }

  @override
  bool shouldRepaint(_CardArtPainter oldDelegate) =>
      oldDelegate.color != color || oldDelegate.finish != finish;
}

class _ChipPainter extends CustomPainter {
  const _ChipPainter();

  @override
  void paint(Canvas canvas, Size size) {
    final rect = Offset.zero & size;
    canvas.drawRRect(
      RRect.fromRectAndRadius(rect, const Radius.circular(7)),
      Paint()
        ..shader = const LinearGradient(
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
          colors: [Color(0xFFF0E3C0), Color(0xFFCBB078)],
        ).createShader(rect),
    );
    final line = Paint()
      ..color = const Color(0xFF6B5320).withValues(alpha: 0.5)
      ..strokeWidth = 1
      ..style = PaintingStyle.stroke;
    final core = RRect.fromRectAndRadius(
      Rect.fromCenter(
        center: rect.center,
        width: size.width * 0.34,
        height: size.height * 0.5,
      ),
      const Radius.circular(4),
    );
    canvas
      ..drawRRect(core, line)
      ..drawLine(
        Offset(size.width / 2, 0),
        Offset(size.width / 2, core.top),
        line,
      )
      ..drawLine(
        Offset(size.width / 2, core.bottom),
        Offset(size.width / 2, size.height),
        line,
      );
    for (final y in [size.height * 0.36, size.height * 0.64]) {
      canvas
        ..drawLine(Offset(0, y), Offset(core.left, y), line)
        ..drawLine(Offset(core.right, y), Offset(size.width, y), line);
    }
  }

  @override
  bool shouldRepaint(_ChipPainter oldDelegate) => false;
}

/// The four waves printed on cards that pay without contact.
class _ContactlessPainter extends CustomPainter {
  const _ContactlessPainter(this.color);

  final Color color;

  @override
  void paint(Canvas canvas, Size size) {
    final paint = Paint()
      ..color = color
      ..style = PaintingStyle.stroke
      ..strokeCap = StrokeCap.round
      ..strokeWidth = 1.7;
    final center = Offset(-size.width * 0.35, size.height / 2);
    for (var i = 0; i < 4; i++) {
      canvas.drawArc(
        Rect.fromCircle(center: center, radius: size.width * (0.5 + i * 0.27)),
        -0.62,
        1.24,
        false,
        paint,
      );
    }
  }

  @override
  bool shouldRepaint(_ContactlessPainter oldDelegate) =>
      oldDelegate.color != color;
}

class _MastercardPainter extends CustomPainter {
  const _MastercardPainter();

  @override
  void paint(Canvas canvas, Size size) {
    final r = size.height / 2;
    final left = Rect.fromCircle(center: Offset(r, r), radius: r);
    final right = Rect.fromCircle(center: Offset(size.width - r, r), radius: r);
    canvas
      ..drawOval(left, Paint()..color = const Color(0xFFEB001B))
      ..drawOval(right, Paint()..color = const Color(0xFFF79E1B))
      ..drawPath(
        Path.combine(
          PathOperation.intersect,
          Path()..addOval(left),
          Path()..addOval(right),
        ),
        Paint()..color = const Color(0xFFFF5F00),
      );
  }

  @override
  bool shouldRepaint(_MastercardPainter oldDelegate) => false;
}
