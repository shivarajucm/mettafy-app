import 'dart:ui' show ImageFilter;

import 'package:flutter/material.dart';
import 'package:material_symbols_icons/symbols.dart';

import '../../core/design_system/design_system.dart';
import 'mf_pressable.dart';

enum MfCardVariant { normal, soft, flat, outline }

/// Card · radius 20 · 1 px border · level 1 at rest.
/// With [onTap] on a pointer device it lifts 2 px to level 2 on hover.
class MfCard extends StatelessWidget {
  const MfCard({
    super.key,
    required this.child,
    this.padding = const EdgeInsets.all(16),
    this.onTap,
    this.variant = MfCardVariant.normal,
    this.color,
    this.borderColor,
    this.radius = MfRadius.card,
    this.clip = false,
    this.semanticLabel,
    this.selected = false,
  });

  final Widget child;
  final EdgeInsetsGeometry padding;
  final VoidCallback? onTap;
  final MfCardVariant variant;
  final Color? color;
  final Color? borderColor;
  final double radius;
  final bool clip;
  final String? semanticLabel;
  final bool selected;

  @override
  Widget build(BuildContext context) {
    final c = context.mf;
    final br = BorderRadius.circular(radius);

    BoxDecoration deco(bool hover) {
      final bg =
          color ??
          switch (variant) {
            MfCardVariant.soft => c.soft,
            _ => c.sf,
          };
      final border = selected
          ? c.pri
          : borderColor ??
                switch (variant) {
                  MfCardVariant.soft => Colors.transparent,
                  _ => hover ? c.bd2 : c.bd,
                };
      final shadows = switch (variant) {
        MfCardVariant.normal => hover ? context.sh2 : context.sh1,
        _ => const <BoxShadow>[],
      };
      return BoxDecoration(
        color: bg,
        borderRadius: br,
        border: Border.all(color: border, width: selected ? 1.5 : 1),
        boxShadow: shadows,
      );
    }

    Widget body(bool hover) => AnimatedContainer(
      duration: MfMotion.component,
      curve: MfMotion.standard,
      transform: Matrix4.translationValues(
        0,
        hover && !context.reduceMotion ? -2 : 0,
        0,
      ),
      decoration: deco(hover),
      clipBehavior: clip ? Clip.antiAlias : Clip.none,
      padding: padding,
      child: child,
    );

    if (onTap == null) return body(false);
    return MfPressable(
      onTap: onTap,
      pressScale: .99,
      borderRadius: br,
      semanticLabel: semanticLabel,
      selected: selected,
      builder: (context, s, _) => body(s.hovered),
      child: const SizedBox.shrink(),
    );
  }
}

enum MfTileSize { small, regular, large }

/// Icon tile (.ico) · 44 × 44 radius 14 (small 32 / r10, large 72 / r24).
class MfIconTile extends StatelessWidget {
  const MfIconTile(
    this.icon, {
    super.key,
    this.tone = MfTone.primary,
    this.size = MfTileSize.regular,
    this.fill = false,
  });

  final IconData icon;
  final MfTone tone;
  final MfTileSize size;
  final bool fill;

  @override
  Widget build(BuildContext context) {
    final (bg, fg) = context.mf.tone(tone);
    final (double box, double r, double ic) = switch (size) {
      MfTileSize.small => (32.0, 10.0, 18.0),
      MfTileSize.regular => (44.0, 14.0, 24.0),
      MfTileSize.large => (72.0, 24.0, 32.0),
    };
    return Container(
      width: box,
      height: box,
      decoration: BoxDecoration(
        color: bg,
        borderRadius: BorderRadius.circular(r),
      ),
      alignment: Alignment.center,
      child: MfIcon(icon, size: ic, color: fg, fill: fill),
    );
  }
}

/// Avatar with initials (.av). Coral = a professional / human care.
class MfAvatar extends StatelessWidget {
  const MfAvatar(
    this.initials, {
    super.key,
    this.size = 44,
    this.coral = false,
    this.online = false,
  });

  final String initials;
  final double size;
  final bool coral;
  final bool online;

  @override
  Widget build(BuildContext context) {
    final c = context.mf;
    final (bg, fg) = coral ? (c.scoral, c.coralt) : (c.slav, c.pri);
    final fs = size >= 72 ? 22.0 : (size <= 32 ? 12.0 : 15.0);
    return Semantics(
      label: initials,
      child: SizedBox.square(
        dimension: size,
        child: Stack(
          clipBehavior: Clip.none,
          children: [
            Container(
              width: size,
              height: size,
              decoration: BoxDecoration(color: bg, shape: BoxShape.circle),
              alignment: Alignment.center,
              // No name given: a person icon, never a "?".
              child: initials.trim().isEmpty || initials.trim() == '?'
                  ? MfIcon(Symbols.person, size: size * .5, color: fg)
                  : Text(
                      initials,
                      style: context.type.cardTitle.copyWith(
                        color: fg,
                        fontSize: fs,
                        fontFamily: context.type.h3.fontFamily,
                      ),
                    ),
            ),
            if (online)
              PositionedDirectional(
                end: 0,
                bottom: 0,
                child: Container(
                  width: size * .26,
                  height: size * .26,
                  decoration: BoxDecoration(
                    color: c.ok,
                    shape: BoxShape.circle,
                    border: Border.all(color: c.sf, width: 2),
                  ),
                ),
              ),
          ],
        ),
      ),
    );
  }
}

/// Badge · 24 high · pill · Inter 600 12.
class MfBadge extends StatelessWidget {
  const MfBadge(
    this.text, {
    super.key,
    this.tone = MfTone.neutral,
    this.icon,
    this.onImage = false,
  });

  final String text;
  final MfTone tone;
  final IconData? icon;

  /// Badge over a cover (gradient or picture): white text on a translucent
  /// deep-indigo pill, readable on pale and dark images alike.
  final bool onImage;

  @override
  Widget build(BuildContext context) {
    var (bg, fg) = context.mf.tone(tone);
    if (onImage) {
      bg = const Color(0xFF1E1A4D).withValues(alpha: .46);
      fg = Colors.white;
    }
    return Container(
      height: 24,
      padding: const EdgeInsets.symmetric(horizontal: 10),
      decoration: BoxDecoration(
        color: bg,
        borderRadius: BorderRadius.circular(MfRadius.pill),
      ),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          if (icon != null) ...[
            MfIcon(icon!, size: 14, color: fg),
            const SizedBox(width: 4),
          ],
          Text(
            text,
            style: context.type.caption.copyWith(
              color: fg,
              fontWeight: FontWeight.w600,
            ),
          ),
        ],
      ),
    );
  }
}

/// Gradient panel with the two soft light blobs from `.art` (one drifts on
/// an 8 s loop). Used for session covers, hero cards and players.
///
/// With [image] (a full URL) the picture fades in over the gradient and
/// covers it; while it loads, or if it can't be loaded, the gradient shows.
class MfArtPanel extends StatefulWidget {
  const MfArtPanel({
    super.key,
    required this.art,
    this.child,
    this.height,
    this.padding = const EdgeInsets.all(16),
    this.radius = 0,
    this.animate = true,
    this.legibility = true,
    this.image,
    this.imageShade = .08,
    this.imageScrim = MfImageScrim.bottom,
    this.imageBlur = 0,
  });

  final MfArt art;
  final Widget? child;
  final double? height;
  final EdgeInsetsGeometry padding;
  final double radius;
  final bool animate;

  /// Adds the bottom darkening so white text keeps contrast.
  final bool legibility;

  /// Cover picture; null keeps the drawn gradient.
  final String? image;

  /// Even darkening over the picture (players use more, so controls read).
  final double imageShade;

  /// Where the text sits over a picture, so it gets a darker backdrop there.
  final MfImageScrim imageScrim;

  /// Softens a picture used as a full-screen backdrop (players).
  final double imageBlur;

  @override
  State<MfArtPanel> createState() => _MfArtPanelState();
}

class _MfArtPanelState extends State<MfArtPanel>
    with SingleTickerProviderStateMixin {
  late final AnimationController _drift = AnimationController(
    vsync: this,
    duration: MfMotion.orbDrift,
  );

  @override
  void didChangeDependencies() {
    super.didChangeDependencies();
    if (widget.animate && !context.reduceMotion) {
      _drift.repeat(reverse: true);
    } else {
      _drift.stop();
    }
  }

  @override
  void dispose() {
    _drift.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final tint = switch (widget.art) {
      MfArt.brand => MfGradients.brandTint,
      MfArt.ai => MfGradients.aiTint,
      _ => null,
    };
    return ClipRRect(
      borderRadius: BorderRadius.circular(widget.radius),
      child: SizedBox(
        height: widget.height,
        child: Stack(
          fit: StackFit.passthrough,
          children: [
            Positioned.fill(
              child: DecoratedBox(
                decoration: BoxDecoration(gradient: widget.art.gradient),
              ),
            ),
            if (tint != null) Positioned.fill(child: ColoredBox(color: tint)),
            if (widget.image != null)
              Positioned.fill(
                child: _CoverImage(
                  widget.image!,
                  shade: widget.imageShade,
                  blur: widget.imageBlur,
                ),
              ),
            if (widget.image != null && widget.imageScrim != MfImageScrim.none)
              Positioned.fill(
                child: IgnorePointer(
                  child: DecoratedBox(
                    decoration: BoxDecoration(
                      gradient: widget.imageScrim == MfImageScrim.left
                          ? MfGradients.photoLeft
                          : MfGradients.photoBottom,
                    ),
                  ),
                ),
              ),
            if (widget.legibility && tint == null && widget.image == null)
              const Positioned.fill(
                child: DecoratedBox(
                  decoration: BoxDecoration(gradient: MfGradients.legibility),
                ),
              ),
            if (widget.image == null)
              Positioned.fill(
                child: LayoutBuilder(
                  builder: (context, box) {
                    final w = box.maxWidth;
                    final h = box.maxHeight.isFinite ? box.maxHeight : w * .6;
                    return AnimatedBuilder(
                      animation: _drift,
                      builder: (context, _) {
                        final t = MfMotion.standard.transform(_drift.value);
                        final d2 = w * .56;
                        return Stack(
                          clipBehavior: Clip.none,
                          children: [
                            Positioned(
                              right: -w * .18,
                              top: -h * .34,
                              child: _blob(w * .7, Colors.white, .3),
                            ),
                            Positioned(
                              left: -w * .14 + d2 * .04 * t,
                              bottom: -h * .42 + d2 * .05 * t,
                              child: _blob(d2, const Color(0xFF57C9EA), .42),
                            ),
                          ],
                        );
                      },
                    );
                  },
                ),
              ),
            Padding(
              padding: widget.padding,
              child: DefaultTextStyle.merge(
                style: const TextStyle(color: Colors.white),
                child: IconTheme.merge(
                  data: const IconThemeData(color: Colors.white),
                  child: widget.child ?? const SizedBox.shrink(),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _blob(double d, Color color, double a) => IgnorePointer(
    child: Container(
      width: d,
      height: d,
      decoration: BoxDecoration(
        shape: BoxShape.circle,
        gradient: RadialGradient(
          colors: [
            color.withValues(alpha: a),
            color.withValues(alpha: 0),
          ],
          stops: const [0, .66],
        ),
      ),
    ),
  );
}

/// Section header: title on the left, optional action on the right.
class MfSectionHeader extends StatelessWidget {
  const MfSectionHeader(
    this.title, {
    super.key,
    this.action,
    this.onAction,
    this.eyebrow,
    this.trailing,
  });

  final String title;
  final String? eyebrow;
  final String? action;
  final VoidCallback? onAction;
  final Widget? trailing;

  @override
  Widget build(BuildContext context) {
    final c = context.mf;
    return Row(
      crossAxisAlignment: eyebrow == null
          ? CrossAxisAlignment.center
          : CrossAxisAlignment.end,
      children: [
        Expanded(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              if (eyebrow != null)
                Padding(
                  padding: const EdgeInsets.only(bottom: 4),
                  child: Text(
                    eyebrow!.toUpperCase(),
                    style: context.type.eyebrow.copyWith(color: c.pri),
                  ),
                ),
              Semantics(
                header: true,
                child: Text(title, style: context.type.section),
              ),
            ],
          ),
        ),
        if (trailing != null) trailing!,
        if (action != null)
          Semantics(
            button: true,
            child: GestureDetector(
              onTap: onAction,
              child: MouseRegion(
                cursor: SystemMouseCursors.click,
                child: Container(
                  constraints: const BoxConstraints(
                    minHeight: 44,
                    minWidth: 44,
                  ),
                  alignment: AlignmentDirectional.centerEnd,
                  padding: const EdgeInsetsDirectional.only(start: 8),
                  child: Text(
                    action!,
                    style: context.type.bodySmall.copyWith(
                      color: c.pri,
                      fontWeight: FontWeight.w600,
                    ),
                  ),
                ),
              ),
            ),
          ),
      ],
    );
  }
}

/// 1 px hairline divider (.sep).
class MfDivider extends StatelessWidget {
  const MfDivider({super.key, this.vertical = false, this.indent = 0});
  final bool vertical;
  final double indent;
  @override
  Widget build(BuildContext context) => vertical
      ? Container(width: 1, color: context.mf.bd)
      : Container(
          height: 1,
          margin: EdgeInsetsDirectional.only(start: indent),
          color: context.mf.bd,
        );
}

/// Soft tone banner: icon, title, body and an optional trailing action.
class MfBanner extends StatelessWidget {
  const MfBanner({
    super.key,
    required this.icon,
    required this.title,
    this.body,
    this.tone = MfTone.info,
    this.action,
    this.radius = 16,
  });

  final IconData icon;
  final String title;
  final String? body;
  final MfTone tone;
  final Widget? action;
  final double radius;

  @override
  Widget build(BuildContext context) {
    final (bg, fg) = context.mf.tone(tone);
    return Container(
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: bg,
        borderRadius: BorderRadius.circular(radius),
      ),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          MfIcon(icon, color: fg),
          const SizedBox(width: 12),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(title, style: context.type.cardTitle),
                if (body != null) ...[
                  const SizedBox(height: 2),
                  Text(
                    body!,
                    style: context.type.bodySmall.copyWith(
                      color: context.mf.tx2,
                    ),
                  ),
                ],
              ],
            ),
          ),
          if (action != null) ...[const SizedBox(width: 8), action!],
        ],
      ),
    );
  }
}

/// A cover picture that fades in; nothing (the gradient) on failure.
class _CoverImage extends StatelessWidget {
  const _CoverImage(this.url, {required this.shade, this.blur = 0});
  final String url;
  final double shade;
  final double blur;

  @override
  Widget build(BuildContext context) {
    final reduce = context.reduceMotion;
    final image = Image.network(
      url,
      fit: BoxFit.cover,
      gaplessPlayback: true,
      excludeFromSemantics: true,
      frameBuilder: (context, child, frame, sync) {
        final shown = sync || frame != null;
        return AnimatedOpacity(
          opacity: shown ? 1 : 0,
          duration: reduce || sync ? Duration.zero : MfMotion.screen,
          child: shade > 0
              ? Stack(
                  fit: StackFit.expand,
                  children: [
                    child,
                    ColoredBox(
                      color: const Color(0xFF14112E).withValues(alpha: shade),
                    ),
                  ],
                )
              : child,
        );
      },
      errorBuilder: (_, _, _) => const SizedBox.shrink(),
    );
    return IgnorePointer(
      child: blur > 0
          // Slightly enlarged so the blur's soft edge falls outside the frame.
          ? ImageFiltered(
              imageFilter: ImageFilter.blur(
                sigmaX: blur,
                sigmaY: blur,
                tileMode: TileMode.clamp,
              ),
              child: Transform.scale(scale: 1.12, child: image),
            )
          : image,
    );
  }
}

/// Which part of a picture carries text (and gets a dark backdrop).
enum MfImageScrim { none, bottom, left }
