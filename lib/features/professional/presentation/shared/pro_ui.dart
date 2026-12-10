import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:material_symbols_icons/symbols.dart';

import '../../../../core/design_system/design_system.dart';
import '../../../../core/responsive/breakpoints.dart';
import '../../../../core/responsive/responsive_layout.dart';
import '../../../../shared/widgets/widgets.dart';
import '../../data/pro_providers.dart';
import '../../domain/pro_models.dart';
import 'pro_format.dart';

/// Building blocks of the professional workspace, drawn from
/// WEB / Professional / Client Profile on the canvas.

/// Error banner with retry when workspace data could not be loaded or saved.
class _ProLoadBanner extends ConsumerWidget {
  const _ProLoadBanner();

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final e = ref.watch(proLoadErrorProvider);
    if (e == null) return const SizedBox.shrink();
    return Padding(
      padding: const EdgeInsets.only(top: 16),
      child: MfErrorBanner(
        title: e.offline ? 'You’re offline' : 'Something didn’t load or save',
        body: e.message,
        onRetry: () => refreshWorkspace(ref),
      ),
    );
  }
}

// ── Page scaffold ─────────────────────────────────────────────────────────

/// Scrolling workspace page: margins per size, content max width, a page
/// header and children that rise in with a 60 ms stagger.
class ProPage extends StatelessWidget {
  const ProPage({
    super.key,
    required this.title,
    required this.children,
    this.subtitle,
    this.eyebrow,
    this.actions = const [],
    this.breadcrumbs,
    this.onBreadcrumb,
    this.maxWidth,
    this.header,
  });

  final String title;
  final String? subtitle;
  final String? eyebrow;
  final List<Widget> actions;
  final List<String>? breadcrumbs;
  final void Function(int index)? onBreadcrumb;
  final List<Widget> children;
  final double? maxWidth;

  /// Replaces the standard header entirely.
  final Widget? header;

  @override
  Widget build(BuildContext context) {
    final pad = MfBreakpoints.margin(context.mfSize);
    return SingleChildScrollView(
      padding: EdgeInsets.fromLTRB(pad, pad, pad, pad + 16),
      child: MfContentWidth(
        max: maxWidth,
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            MfRise(
              child:
                  header ??
                  Column(
                    crossAxisAlignment: CrossAxisAlignment.stretch,
                    children: [
                      if (breadcrumbs != null) ...[
                        MfBreadcrumbs(breadcrumbs!, onTap: onBreadcrumb),
                        const SizedBox(height: 8),
                      ],
                      MfPageHeader(
                        title: title,
                        subtitle: subtitle,
                        eyebrow: eyebrow,
                        actions: actions,
                      ),
                    ],
                  ),
            ),
            const _ProLoadBanner(),
            for (var i = 0; i < children.length; i++) ...[
              const SizedBox(height: 24),
              MfRise(index: i + 1, child: children[i]),
            ],
          ],
        ),
      ),
    );
  }
}

/// Section card with an `st` title, optional badge/trailing and body.
class ProSection extends StatelessWidget {
  const ProSection({
    super.key,
    required this.title,
    required this.child,
    this.trailing,
    this.padding = const EdgeInsets.all(24),
    this.gap = 12,
    this.borderColor,
    this.semanticLabel,
  });

  final String title;
  final Widget child;
  final Widget? trailing;
  final EdgeInsets padding;
  final double gap;
  final Color? borderColor;
  final String? semanticLabel;

  @override
  Widget build(BuildContext context) {
    return MfCard(
      padding: padding,
      borderColor: borderColor,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          Wrap(
            alignment: WrapAlignment.spaceBetween,
            crossAxisAlignment: WrapCrossAlignment.center,
            spacing: 8,
            runSpacing: 8,
            children: [
              Semantics(
                header: true,
                child: Text(title, style: context.type.section),
              ),
              ?trailing,
            ],
          ),
          SizedBox(height: gap),
          child,
        ],
      ),
    );
  }
}

/// Splits into a main column and a side column when wide enough, otherwise
/// stacks them (the canvas uses `flex: 2 1 520px` / `flex: 1 1 320px`).
class ProTwoColumn extends StatelessWidget {
  const ProTwoColumn({
    super.key,
    required this.main,
    required this.side,
    this.breakpoint = 860,
    this.gap = 24,
    this.sideFlex = 1,
    this.mainFlex = 2,
  });

  final List<Widget> main;
  final List<Widget> side;
  final double breakpoint;
  final double gap;
  final int mainFlex;
  final int sideFlex;

  @override
  Widget build(BuildContext context) {
    Widget col(List<Widget> ws) => Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        for (var i = 0; i < ws.length; i++) ...[
          if (i > 0) SizedBox(height: gap),
          ws[i],
        ],
      ],
    );
    return LayoutBuilder(
      builder: (context, box) {
        if (box.maxWidth < breakpoint) {
          return col([...main, ...side]);
        }
        return Row(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Expanded(flex: mainFlex, child: col(main)),
            SizedBox(width: gap),
            Expanded(flex: sideFlex, child: col(side)),
          ],
        );
      },
    );
  }
}

// ── Data classification marks (blueprint §13.4) ───────────────────────────

/// 32 px source mark, drawn exactly as the canvas legend:
/// user = neutral tile, questionnaire = indigo tile, AI = cyan tile with a
/// dashed cyan border, machine = cyan ring, observation = coral tile,
/// diagnosis = deep indigo tile with white glyph.
class SourceMark extends StatelessWidget {
  const SourceMark(this.source, {super.key, this.size = 32});
  final DataSource source;
  final double size;

  @override
  Widget build(BuildContext context) {
    final c = context.mf;
    final r = size * 10 / 32;
    final ic = size * 18 / 32;
    switch (source) {
      case DataSource.userReported:
        return _tile(c.sf2, c.tx2, r, ic);
      case DataSource.questionnaire:
        return _tile(c.soft, c.pri, r, ic);
      case DataSource.clinicianObservation:
        return _tile(c.scoral, c.coralt, r, ic);
      case DataSource.clinicianDiagnosis:
        return _tile(c.deep, Colors.white, r, ic);
      case DataSource.aiSummary:
        return CustomPaint(
          foregroundPainter: DashedRRectPainter(color: c.cy, radius: r),
          child: _tile(c.scy, c.cyt, r, ic),
        );
      case DataSource.machineFeature:
        return Container(
          width: size,
          height: size,
          decoration: BoxDecoration(
            shape: BoxShape.circle,
            border: Border.all(color: c.cy, width: 1.5),
          ),
          alignment: Alignment.center,
          child: MfIcon(source.icon, size: ic, color: c.cyt),
        );
    }
  }

  Widget _tile(Color bg, Color fg, double r, double ic) => Container(
    width: size,
    height: size,
    decoration: BoxDecoration(
      color: bg,
      borderRadius: BorderRadius.circular(r),
    ),
    alignment: Alignment.center,
    child: MfIcon(source.icon, size: ic, color: fg),
  );
}

/// Pill badge naming the source of a block of data.
class SourceBadge extends StatelessWidget {
  const SourceBadge(this.source, {super.key, this.text});
  final DataSource source;
  final String? text;

  @override
  Widget build(BuildContext context) {
    final c = context.mf;
    final label = text ?? source.short;
    final (Color bg, Color fg) = switch (source) {
      DataSource.userReported => (c.sf2, c.tx2),
      DataSource.questionnaire => (c.soft, c.pri),
      DataSource.aiSummary => (c.scy, c.cyt),
      DataSource.machineFeature => (c.scy, c.cyt),
      DataSource.clinicianObservation => (c.scoral, c.coralt),
      DataSource.clinicianDiagnosis => (c.deep, Colors.white),
    };
    return Semantics(
      label: 'Source: $label',
      excludeSemantics: true,
      child: Container(
        height: 24,
        padding: const EdgeInsets.symmetric(horizontal: 10),
        decoration: BoxDecoration(
          color: bg,
          borderRadius: BorderRadius.circular(MfRadius.pill),
        ),
        child: Row(
          mainAxisSize: MainAxisSize.min,
          children: [
            MfIcon(source.icon, size: 16, color: fg),
            const SizedBox(width: 4),
            Flexible(
              child: Text(
                label,
                maxLines: 1,
                overflow: TextOverflow.ellipsis,
                style: context.type.caption.copyWith(
                  color: fg,
                  fontWeight: FontWeight.w600,
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}

/// "Where each item comes from" — the six-source legend card.
class SourceLegend extends StatelessWidget {
  const SourceLegend({super.key, this.sources = DataSource.values});
  final List<DataSource> sources;

  @override
  Widget build(BuildContext context) {
    final c = context.mf;
    return MfCard(
      padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 16),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            'Where each item comes from'.toUpperCase(),
            style: context.type.eyebrow.copyWith(color: c.tx2),
          ),
          const SizedBox(height: 12),
          Wrap(
            spacing: 20,
            runSpacing: 8,
            children: [
              for (final s in sources)
                Row(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    SourceMark(s),
                    const SizedBox(width: 8),
                    Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      mainAxisSize: MainAxisSize.min,
                      children: [
                        Text(s.label, style: context.type.bodySmall.w6),
                        Text(
                          s.description,
                          style: context.type.caption.copyWith(color: c.tx2),
                        ),
                      ],
                    ),
                  ],
                ),
            ],
          ),
        ],
      ),
    );
  }
}

/// Dashed rounded-rectangle border (the AI marker on the canvas).
class DashedRRectPainter extends CustomPainter {
  DashedRRectPainter({
    required this.color,
    required this.radius,
    this.strokeWidth = 1.5,
    this.dash = 5,
    this.gap = 4,
  });

  final Color color;
  final double radius;
  final double strokeWidth;
  final double dash;
  final double gap;

  @override
  void paint(Canvas canvas, Size size) {
    final rect = Offset.zero & size;
    final path = Path()
      ..addRRect(
        RRect.fromRectAndRadius(
          rect.deflate(strokeWidth / 2),
          Radius.circular(radius),
        ),
      );
    final paint = Paint()
      ..color = color
      ..strokeWidth = strokeWidth
      ..style = PaintingStyle.stroke;
    for (final m in path.computeMetrics()) {
      var d = 0.0;
      while (d < m.length) {
        canvas.drawPath(m.extractPath(d, d + dash), paint);
        d += dash + gap;
      }
    }
  }

  @override
  bool shouldRepaint(DashedRRectPainter old) =>
      old.color != color || old.radius != radius;
}

/// Card with a dashed cyan border: AI-generated content, always reviewable.
class AiCard extends StatelessWidget {
  const AiCard({
    super.key,
    required this.child,
    this.padding = const EdgeInsets.all(24),
  });
  final Widget child;
  final EdgeInsets padding;

  @override
  Widget build(BuildContext context) {
    final c = context.mf;
    return CustomPaint(
      foregroundPainter: DashedRRectPainter(color: c.cy, radius: MfRadius.card),
      child: Container(
        padding: padding,
        decoration: BoxDecoration(
          color: c.sf,
          borderRadius: BorderRadius.circular(MfRadius.card),
        ),
        child: child,
      ),
    );
  }
}

/// Clinician-only card: deep-indigo 1.5 px border, lock and
/// "Entered by clinician" badge.
class ClinicianOnlyCard extends StatelessWidget {
  const ClinicianOnlyCard({
    super.key,
    required this.title,
    required this.child,
    this.padding = const EdgeInsets.all(24),
  });
  final String title;
  final Widget child;
  final EdgeInsets padding;

  @override
  Widget build(BuildContext context) {
    final c = context.mf;
    return Container(
      padding: padding,
      decoration: BoxDecoration(
        color: c.sf,
        borderRadius: BorderRadius.circular(MfRadius.card),
        border: Border.all(color: c.deep, width: 1.5),
        boxShadow: context.sh1,
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              Expanded(
                child: Semantics(
                  header: true,
                  child: Text(title, style: context.type.section),
                ),
              ),
              MfIcon(
                Symbols.lock,
                size: 20,
                color: c.pri,
                label: 'Clinician only',
              ),
            ],
          ),
          const SizedBox(height: 12),
          const SourceBadge(DataSource.clinicianDiagnosis),
          const SizedBox(height: 12),
          child,
        ],
      ),
    );
  }
}

// ── Consent ───────────────────────────────────────────────────────────────

MfTone consentTone(ConsentStatus s) => switch (s) {
  ConsentStatus.active => MfTone.ok,
  ConsentStatus.expiring => MfTone.warn,
  ConsentStatus.paused || ConsentStatus.ended => MfTone.neutral,
  ConsentStatus.pending => MfTone.info,
};

IconData consentIcon(ConsentStatus s) => switch (s) {
  ConsentStatus.active => Symbols.share,
  ConsentStatus.expiring => Symbols.schedule,
  ConsentStatus.paused => Symbols.pause_circle,
  ConsentStatus.ended => Symbols.block,
  ConsentStatus.pending => Symbols.hourglass_empty,
};

/// Consent badge. [long] uses the scope summary ("Sharing screening
/// results and 4-week trends"); short uses the status.
class ConsentBadge extends StatelessWidget {
  const ConsentBadge(
    this.consent, {
    super.key,
    this.long = false,
    this.onImage = false,
  });
  final SharingConsent consent;
  final bool long;
  final bool onImage;

  @override
  Widget build(BuildContext context) {
    final text = long ? consent.summary : consent.status.label;
    return Semantics(
      label:
          '${consent.status.label}. ${consent.summary}.'
          '${consent.expiresOn != null ? ' Until ${ProFormat.date(consent.expiresOn!)}.' : ''}',
      excludeSemantics: true,
      child: ProPill(
        text,
        tone: consentTone(consent.status),
        icon: consentIcon(consent.status),
        onImage: onImage,
      ),
    );
  }
}

/// Badge that may wrap onto two lines instead of overflowing on narrow
/// screens (`MfBadge` keeps a single line).
class ProPill extends StatelessWidget {
  const ProPill(
    this.text, {
    super.key,
    this.tone = MfTone.neutral,
    this.icon,
    this.onImage = false,
  });
  final String text;
  final MfTone tone;
  final IconData? icon;
  final bool onImage;

  @override
  Widget build(BuildContext context) {
    var (bg, fg) = context.mf.tone(tone);
    if (onImage) {
      bg = Colors.white.withValues(alpha: .18);
      fg = Colors.white;
    }
    return Container(
      constraints: const BoxConstraints(minHeight: 24),
      padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 4),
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
          Flexible(
            child: Text(
              text,
              style: context.type.caption.copyWith(
                color: fg,
                fontWeight: FontWeight.w600,
              ),
            ),
          ),
        ],
      ),
    );
  }
}

/// One line of consent detail: "Until 10 Jan 2027" / "Paused 2 Dec".
String consentDetail(SharingConsent c) => switch (c.status) {
  ConsentStatus.active || ConsentStatus.expiring =>
    c.expiresOn == null
        ? 'No end date'
        : 'Until ${ProFormat.date(c.expiresOn!)}',
  ConsentStatus.paused =>
    c.changedOn == null
        ? 'Paused by client'
        : 'Paused ${ProFormat.short(c.changedOn!)}',
  ConsentStatus.ended =>
    c.changedOn == null
        ? 'Ended by client'
        : 'Ended ${ProFormat.short(c.changedOn!)}',
  ConsentStatus.pending => 'Client has not chosen yet',
};

/// The full consent panel: status, purpose, every scope with on/off, and
/// the expiry. Shown wherever shared data is shown.
class ConsentPanel extends StatelessWidget {
  const ConsentPanel({super.key, required this.client, this.compact = false});
  final ProClient client;
  final bool compact;

  @override
  Widget build(BuildContext context) {
    final c = context.mf;
    final k = client.consent;
    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        Wrap(
          spacing: 8,
          runSpacing: 4,
          alignment: WrapAlignment.spaceBetween,
          crossAxisAlignment: WrapCrossAlignment.center,
          children: [
            ConsentBadge(k),
            Text(
              consentDetail(k),
              style: context.type.caption.copyWith(color: c.tx2),
            ),
          ],
        ),
        const SizedBox(height: 8),
        Text(
          'Purpose: ${k.purpose}. Set by ${client.firstName}, who can change or stop it at any time.',
          style: context.type.caption.copyWith(color: c.tx2),
        ),
        const SizedBox(height: 8),
        for (final s in ShareScope.values)
          if (!compact || k.scopes.contains(s))
            Padding(
              padding: const EdgeInsets.symmetric(vertical: 4),
              child: Row(
                children: [
                  MfIcon(
                    k.shares(s) ? Symbols.check_circle : Symbols.block,
                    size: 18,
                    color: k.shares(s) ? c.okt : c.tx3,
                  ),
                  const SizedBox(width: 8),
                  Expanded(
                    child: Text(
                      s.label,
                      style: context.type.bodySmall.copyWith(
                        color: k.shares(s) ? c.tx : c.tx3,
                      ),
                    ),
                  ),
                  Text(
                    k.shares(s) ? 'Shared' : 'Not shared',
                    style: context.type.caption.copyWith(color: c.tx2),
                  ),
                ],
              ),
            ),
      ],
    );
  }
}

/// Locked placeholder for data the client has not shared.
class NotSharedState extends StatelessWidget {
  const NotSharedState({super.key, required this.client, required this.what});
  final ProClient client;
  final String what;

  @override
  Widget build(BuildContext context) {
    final body = switch (client.consent.status) {
      ConsentStatus.paused =>
        '${client.firstName} paused sharing${client.consent.changedOn == null ? '' : ' on ${ProFormat.short(client.consent.changedOn!)}'}. $what stays hidden until they share again. Your own clinical notes remain available.',
      ConsentStatus.pending =>
        '${client.firstName} has not chosen what to share yet. You can ask in a message; they decide.',
      _ =>
        '${client.firstName} has not shared $what with you. Only what a client chooses to share appears here.',
    };
    return MfEmptyState(
      icon: Symbols.lock,
      title: '$what not shared',
      body: body,
      tone: MfTone.neutral,
    );
  }
}

// ── Results ───────────────────────────────────────────────────────────────

/// Screening range badge. Neutral on purpose: no alarming colours.
class RangeBadge extends StatelessWidget {
  const RangeBadge(this.range, {super.key});
  final ResultRange range;
  @override
  Widget build(BuildContext context) => MfBadge(range.label);
}

class ReviewBadge extends StatelessWidget {
  const ReviewBadge(this.status, {super.key});
  final ReviewStatus status;
  @override
  Widget build(BuildContext context) => MfBadge(
    status.label,
    tone: switch (status) {
      ReviewStatus.needsReview => MfTone.primary,
      ReviewStatus.reviewed => MfTone.ok,
      ReviewStatus.discussed => MfTone.neutral,
    },
    icon: switch (status) {
      ReviewStatus.needsReview => Symbols.radio_button_unchecked,
      ReviewStatus.reviewed => Symbols.check_circle,
      ReviewStatus.discussed => Symbols.forum,
    },
  );
}

/// "A screening result, not a diagnosis."
class NotADiagnosisNote extends StatelessWidget {
  const NotADiagnosisNote({super.key, this.text});
  final String? text;
  @override
  Widget build(BuildContext context) {
    final c = context.mf;
    return Row(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        MfIcon(Symbols.info, size: 16, color: c.tx2),
        const SizedBox(width: 6),
        Expanded(
          child: Text(
            text ??
                'A screening result, not a diagnosis. Ranges are neutral bands from the instrument’s scoring.',
            style: context.type.caption.copyWith(color: c.tx2),
          ),
        ),
      ],
    );
  }
}

// ── Tables (.tr) ──────────────────────────────────────────────────────────

@immutable
class ProColumn {
  const ProColumn(this.label, {this.flex = 1, this.alignEnd = false});
  final String label;
  final double flex;
  final bool alignEnd;
}

@immutable
class ProRow {
  const ProRow({
    required this.cells,
    required this.semanticLabel,
    this.onTap,
    this.selected = false,
  });
  final List<Widget> cells;
  final String semanticLabel;
  final VoidCallback? onTap;
  final bool selected;
}

/// Data table in the canvas style: 12/16 padding, hairline rows, a sf2
/// header row, hover sf2, selected soft. Rows are focusable buttons:
/// Tab / Shift-Tab or the arrow keys move between them, Enter opens.
/// Scrolls horizontally below [minWidth].
class ProTable extends StatelessWidget {
  const ProTable({
    super.key,
    required this.columns,
    required this.rows,
    this.minWidth = 560,
    this.rowHeight = 56,
    this.empty,
    this.label,
  });

  final List<ProColumn> columns;
  final List<ProRow> rows;
  final double minWidth;
  final double rowHeight;
  final Widget? empty;
  final String? label;

  @override
  Widget build(BuildContext context) {
    final c = context.mf;
    final t = context.type;

    Widget cells(List<Widget> ws) => Row(
      children: [
        for (var i = 0; i < columns.length; i++) ...[
          if (i > 0) const SizedBox(width: 12),
          Expanded(
            flex: (columns[i].flex * 100).round(),
            child: Align(
              alignment: columns[i].alignEnd
                  ? Alignment.centerRight
                  : Alignment.centerLeft,
              child: i < ws.length ? ws[i] : const SizedBox.shrink(),
            ),
          ),
        ],
      ],
    );

    final header = Semantics(
      header: true,
      child: Container(
        padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
        decoration: BoxDecoration(
          color: c.sf2,
          border: Border(bottom: BorderSide(color: c.bd)),
        ),
        child: cells([
          for (final col in columns)
            Text(
              col.label,
              maxLines: 1,
              overflow: TextOverflow.ellipsis,
              style: t.caption.copyWith(
                color: c.tx2,
                fontWeight: FontWeight.w600,
              ),
            ),
        ]),
      ),
    );

    final body = DefaultTextStyle.merge(
      style: t.bodySmall.copyWith(color: c.tx),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          header,
          if (rows.isEmpty && empty != null)
            Padding(padding: const EdgeInsets.all(16), child: empty)
          else
            for (final r in rows)
              _ProTableRow(row: r, height: rowHeight, child: cells(r.cells)),
        ],
      ),
    );

    return Semantics(
      label: label,
      container: true,
      child: Shortcuts(
        shortcuts: const {
          SingleActivator(LogicalKeyboardKey.arrowDown): NextFocusIntent(),
          SingleActivator(LogicalKeyboardKey.arrowUp): PreviousFocusIntent(),
        },
        child: FocusTraversalGroup(
          child: LayoutBuilder(
            builder: (context, box) {
              if (box.maxWidth >= minWidth) return body;
              return SingleChildScrollView(
                scrollDirection: Axis.horizontal,
                child: SizedBox(width: minWidth, child: body),
              );
            },
          ),
        ),
      ),
    );
  }
}

class _ProTableRow extends StatelessWidget {
  const _ProTableRow({
    required this.row,
    required this.child,
    required this.height,
  });
  final ProRow row;
  final Widget child;
  final double height;

  @override
  Widget build(BuildContext context) {
    final c = context.mf;
    Widget box(bool hover) => AnimatedContainer(
      duration: MfMotion.micro,
      constraints: BoxConstraints(minHeight: height),
      padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 10),
      decoration: BoxDecoration(
        color: row.selected
            ? c.soft
            : (hover ? c.sf2 : c.sf2.withValues(alpha: 0)),
        border: Border(bottom: BorderSide(color: c.bd)),
      ),
      alignment: Alignment.centerLeft,
      child: child,
    );
    if (row.onTap == null) {
      return Semantics(label: row.semanticLabel, child: box(false));
    }
    return MfPressable(
      onTap: row.onTap,
      pressScale: 1,
      selected: row.selected,
      semanticLabel: row.semanticLabel,
      borderRadius: BorderRadius.zero,
      builder: (context, s, ch) => box(s.hovered),
      child: const SizedBox.shrink(),
    );
  }
}

/// Avatar + name (+ sub line) cell.
class ClientCell extends StatelessWidget {
  const ClientCell({super.key, required this.client, this.sub, this.size = 32});
  final ProClient client;
  final String? sub;
  final double size;

  @override
  Widget build(BuildContext context) {
    final c = context.mf;
    return Row(
      children: [
        MfAvatar(client.initials, size: size),
        const SizedBox(width: 10),
        Flexible(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            mainAxisSize: MainAxisSize.min,
            children: [
              Text(
                client.name,
                maxLines: 1,
                overflow: TextOverflow.ellipsis,
                style: context.type.bodySmall.w6,
              ),
              if (sub != null)
                Text(
                  sub!,
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                  style: context.type.caption.copyWith(color: c.tx2),
                ),
            ],
          ),
        ),
      ],
    );
  }
}

// ── Small pieces ──────────────────────────────────────────────────────────

/// Metric tile: icon tile, big number, label and an optional hint.
class ProStat extends StatelessWidget {
  const ProStat({
    super.key,
    required this.icon,
    required this.value,
    required this.label,
    this.hint,
    this.tone = MfTone.primary,
    this.onTap,
  });

  final IconData icon;
  final String value;
  final String label;
  final String? hint;
  final MfTone tone;
  final VoidCallback? onTap;

  @override
  Widget build(BuildContext context) {
    final c = context.mf;
    return MfCard(
      onTap: onTap,
      semanticLabel: '$label: $value${hint == null ? '' : '. $hint'}',
      padding: const EdgeInsets.all(20),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          MfIconTile(icon, tone: tone),
          const SizedBox(width: 16),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  value,
                  style: context.type.metric.copyWith(
                    fontSize: 28,
                    height: 32 / 28,
                  ),
                ),
                const SizedBox(height: 2),
                Text(label, style: context.type.bodySmall.w5),
                if (hint != null)
                  Text(
                    hint!,
                    style: context.type.caption.copyWith(color: c.tx2),
                  ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}

/// Grey footnote with a shield icon, used under privacy-sensitive views.
class PrivacyNote extends StatelessWidget {
  const PrivacyNote(this.text, {super.key, this.icon = Symbols.shield_person});
  final String text;
  final IconData icon;
  @override
  Widget build(BuildContext context) {
    final c = context.mf;
    return Row(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        MfIcon(icon, size: 18, color: c.tx2),
        const SizedBox(width: 8),
        Expanded(
          child: Text(text, style: context.type.caption.copyWith(color: c.tx2)),
        ),
      ],
    );
  }
}

/// Bordered list row (`min-height: 48px; border-top`) for card lists.
class ProListLine extends StatelessWidget {
  const ProListLine({
    super.key,
    required this.child,
    this.first = false,
    this.minHeight = 48,
  });
  final Widget child;
  final bool first;
  final double minHeight;
  @override
  Widget build(BuildContext context) => Container(
    constraints: BoxConstraints(minHeight: minHeight),
    padding: const EdgeInsets.symmetric(vertical: 8),
    decoration: BoxDecoration(
      border: first ? null : Border(top: BorderSide(color: context.mf.bd)),
    ),
    alignment: Alignment.centerLeft,
    child: child,
  );
}

/// Chooses the phone or wide layout for a workspace screen.
Widget proResponsive({
  required WidgetBuilder mobile,
  required WidgetBuilder web,
}) => ResponsiveLayout(mobile: mobile, web: web);
