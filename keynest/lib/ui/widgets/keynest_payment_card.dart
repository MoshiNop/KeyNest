import 'package:flutter/material.dart';
import 'package:keynest/ui/design_system/design_system.dart';
import 'package:keynest/ui/widgets/keynest_search_highlight.dart';

enum CardFinish { matte, metal, plastic }

enum GradientDirection { diagonal, horizontal, vertical }

enum CardOrientation { landscape, portrait }

enum NamePosition { left, center, right }

class KeyNestPaymentCardView extends StatelessWidget {
  const KeyNestPaymentCardView({
    super.key,
    this.cardholderName = 'CARDHOLDER NAME',
    this.cardNumber = '•••• •••• •••• ••••',
    this.expiry = 'MM/YY',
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
          cardColor.withValues(alpha: 0.8),
          Colors.white.withValues(alpha: 0.25),
          cardColor,
          secondaryColor,
        ],
        stops: const [0.0, 0.35, 0.5, 0.65, 1.0],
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
            fontSize: 20,
            fontWeight: FontWeight.w900,
            fontStyle: FontStyle.italic,
            letterSpacing: 1.5,
          ),
        );
      case 'Mastercard':
        return Row(
          mainAxisSize: MainAxisSize.min,
          children: [
            Container(
              width: 18,
              height: 18,
              decoration: const BoxDecoration(
                color: Color(0xFFEB001B),
                shape: BoxShape.circle,
              ),
            ),
            Transform.translate(
              offset: const Offset(-6, 0),
              child: Container(
                width: 18,
                height: 18,
                decoration: BoxDecoration(
                  color: const Color(0xFFF79E1B).withValues(alpha: 0.9),
                  shape: BoxShape.circle,
                ),
              ),
            ),
          ],
        );
      case 'American Express':
        return Container(
          padding: const EdgeInsets.symmetric(horizontal: 6, vertical: 2),
          decoration: BoxDecoration(
            color: const Color(0xFF006FCF),
            borderRadius: BorderRadius.circular(4),
          ),
          child: const Text(
            'AMEX',
            style: TextStyle(
              color: Colors.white,
              fontWeight: FontWeight.w900,
              fontSize: 12,
            ),
          ),
        );
      default:
        return Icon(
          Icons.credit_card_rounded,
          color: _mutedForeground,
          size: 26,
        );
    }
  }

  @override
  Widget build(BuildContext context) {
    final isLandscape = orientation == CardOrientation.landscape;
    final width = isLandscape ? 340.0 : 240.0;
    final height = isLandscape ? 210.0 : 340.0;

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
          decoration: BoxDecoration(
          gradient: _buildGradient(),
          borderRadius: BorderRadius.circular(KeyNestTokens.radiusPane),
          boxShadow: [
            BoxShadow(
              color: cardColor.withValues(alpha: 0.28),
              blurRadius: 24,
              offset: const Offset(0, 12),
            ),
          ],
        ),
        child: ClipRRect(
          borderRadius: BorderRadius.circular(KeyNestTokens.radiusPane),
          child: Stack(
            children: [
              Positioned.fill(
                child: CustomPaint(
                  painter: _CardArtPainter(
                    _foreground.withValues(
                      alpha: finish == CardFinish.plastic ? 0.11 : 0.07,
                    ),
                  ),
                ),
              ),
              Padding(
                padding: const EdgeInsets.all(22),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.stretch,
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    // Top Row: Chip + Contactless + optional visibility toggle button
                    Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        // Chip
                        CustomPaint(
                          size: const Size(46, 34),
                          painter: _ChipPainter(),
                        ),
                        Row(
                          mainAxisSize: MainAxisSize.min,
                          children: [
                            if (onToggleMask != null) ...[
                              Material(
                                color: Colors.transparent,
                                child: InkWell(
                                  borderRadius: BorderRadius.circular(16),
                                  onTap: onToggleMask,
                                  child: Container(
                                    padding: const EdgeInsets.symmetric(
                                      horizontal: 8,
                                      vertical: 4,
                                    ),
                                    decoration: BoxDecoration(
                                      color: Colors.black.withValues(
                                        alpha: 0.25,
                                      ),
                                      borderRadius: BorderRadius.circular(16),
                                      border: Border.all(
                                        color: Colors.white.withValues(
                                          alpha: 0.2,
                                        ),
                                        width: 0.8,
                                      ),
                                    ),
                                    child: Icon(
                                      isMasked
                                          ? Icons.visibility_off_rounded
                                          : Icons.visibility_rounded,
                                      color: Colors.white,
                                      size: 16,
                                    ),
                                  ),
                                ),
                              ),
                              const SizedBox(width: 8),
                            ],
                            Icon(
                              Icons.contactless_rounded,
                              color: _mutedForeground,
                              size: 26,
                            ),
                          ],
                        ),
                      ],
                    ),

                    // Middle: Card Number
                    Padding(
                      padding: const EdgeInsets.symmetric(vertical: 8),
                      child: FittedBox(
                        fit: BoxFit.scaleDown,
                        alignment: Alignment.centerLeft,
                        child: KeyNestSearchHighlight.text(
                          text: _displayCardNumber,
                          query: searchQuery,
                          isDark: false,
                          highlightColor: Colors.amberAccent,
                          style: TextStyle(
                            color: _foreground,
                            fontSize: 18,
                            letterSpacing: 1.8,
                            fontWeight: FontWeight.w600,
                            fontFamily: 'JetBrainsMono',
                          ),
                        ),
                      ),
                    ),

                    // Bottom Row: Name, Expiry, Network Logo
                    Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      crossAxisAlignment: CrossAxisAlignment.end,
                      children: [
                        Expanded(
                          child: Column(
                            crossAxisAlignment: nameAlign,
                            mainAxisSize: MainAxisSize.min,
                            children: [
                              KeyNestSearchHighlight.text(
                                text: cardholderName.isEmpty
                                    ? 'CARDHOLDER NAME'
                                    : cardholderName.toUpperCase(),
                                query: searchQuery,
                                isDark: false,
                                highlightColor: Colors.amberAccent,
                                maxLines: 1,
                                overflow: TextOverflow.ellipsis,
                                style: TextStyle(
                                  color: nameColor,
                                  fontSize: 13,
                                  fontWeight: FontWeight.w700,
                                  letterSpacing: 1.2,
                                ),
                              ),
                              const SizedBox(height: 4),
                              Text(
                                expiry.isEmpty ? 'MM/YY' : expiry,
                                style: TextStyle(
                                  color: _mutedForeground,
                                  fontSize: 12,
                                  letterSpacing: 1.0,
                                  fontWeight: FontWeight.w500,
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
            ],
          ),
        ),
        ),
      ),
    );
  }
}

/// Two large waved shapes that run off the edge of the card.
class _CardArtPainter extends CustomPainter {
  const _CardArtPainter(this.color);

  final Color color;

  @override
  void paint(Canvas canvas, Size size) {
    final paint = Paint()..color = color;
    void shape(Offset center, double radius, int lobes) => canvas.drawPath(
      KeyNestCookieBorder.unitPath(lobes, 0.08, 0.2).transform(
        (Matrix4.translationValues(center.dx, center.dy, 0)
              ..scaleByDouble(radius, radius, 1, 1))
            .storage,
      ),
      paint,
    );
    shape(Offset(size.width * 0.96, size.height * 0.1), 118, 9);
    shape(Offset(size.width * 0.72, size.height * 1.12), 92, 7);
  }

  @override
  bool shouldRepaint(_CardArtPainter oldDelegate) => oldDelegate.color != color;
}

class _ChipPainter extends CustomPainter {
  @override
  void paint(Canvas canvas, Size size) {
    final rect = Offset.zero & size;
    canvas.drawRRect(
      RRect.fromRectAndRadius(rect, const Radius.circular(9)),
      Paint()
        ..shader = const LinearGradient(
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
          colors: [Color(0xFFF8E7B4), Color(0xFFCFA74E)],
        ).createShader(rect),
    );
    final line = Paint()
      ..color = const Color(0xFF7A5510).withValues(alpha: 0.55)
      ..strokeWidth = 1.2
      ..style = PaintingStyle.stroke;
    final core = RRect.fromRectAndRadius(
      Rect.fromCenter(center: rect.center, width: 15, height: 17),
      const Radius.circular(5),
    );
    canvas.drawRRect(core, line);
    for (final y in [size.height * 0.34, size.height * 0.66]) {
      canvas
        ..drawLine(Offset(0, y), Offset(core.left, y), line)
        ..drawLine(Offset(core.right, y), Offset(size.width, y), line);
    }
  }

  @override
  bool shouldRepaint(covariant CustomPainter oldDelegate) => false;
}
