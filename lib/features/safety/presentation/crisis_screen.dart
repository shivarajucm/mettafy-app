import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:material_symbols_icons/symbols.dart';

import '../../../app/router/routes.dart';
import '../../../core/design_system/design_system.dart';
import '../../../core/i18n/i18n.dart';
import '../../../core/responsive/breakpoints.dart';
import '../../../core/responsive/responsive_layout.dart';
import '../../../shared/utils/dialer.dart';
import '../../../shared/widgets/widgets.dart';
import '../data/safety_repository.dart';

/// Route `/help-now` · immersive, calm and immediate.
///
/// Never paywalled and never behind sign-in (blueprint §10, §18.2). One
/// responsive layout: a single readable column on every size. Nothing on this
/// page moves except the entrance, and that stops under reduced motion.
class CrisisScreen extends ConsumerWidget {
  const CrisisScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final c = context.mf;
    final t = context.type;
    final l = context.l10n;
    final contacts = ref.watch(crisisContactsProvider);
    final pad = MfBreakpoints.margin(context.mfSize);

    void close() {
      if (context.canPop()) {
        context.pop();
      } else {
        context.go(Routes.home);
      }
    }

    final children = <Widget>[
      Semantics(
        header: true,
        child: Text(l.safetyCrisisTitle, style: context.isWide ? t.h1 : t.h2),
      ),
      Text(l.safetyCrisisIntro, style: t.bodyLarge.copyWith(color: c.tx2)),
      for (var i = 0; i < contacts.length; i++)
        _ContactCard(contact: contacts[i], emphasised: i == 0),
      const _TrustedPersonCard(),
      const _GroundingCard(),
      const _NoteCard(),
    ];

    return Scaffold(
      backgroundColor: c.bg,
      body: DecoratedBox(
        decoration: BoxDecoration(gradient: context.wellGradient),
        child: SafeArea(
          child: Column(
            children: [
              Padding(
                padding: EdgeInsetsDirectional.fromSTEB(pad - 8, 8, pad - 8, 0),
                child: Row(
                  children: [
                    const SizedBox(width: 8),
                    MfIcon(Symbols.favorite, color: c.coralt, size: 20),
                    const SizedBox(width: 8),
                    Expanded(
                      child: Text(
                        l.safetyCrisisHeader,
                        style: t.label.copyWith(color: c.tx2),
                      ),
                    ),
                    MfIconButton(
                      icon: Symbols.close,
                      label: l.safetyCrisisClose,
                      onPressed: close,
                    ),
                  ],
                ),
              ),
              Expanded(
                child: SingleChildScrollView(
                  padding: EdgeInsetsDirectional.fromSTEB(pad, 8, pad, 32),
                  child: MfContentWidth(
                    max: 560,
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.stretch,
                      children: [
                        for (var i = 0; i < children.length; i++) ...[
                          if (i > 0) SizedBox(height: i == 1 ? 8 : 16),
                          MfRise(index: i, child: children[i]),
                        ],
                      ],
                    ),
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

/// Calls the number (tel: link), or copies it where calling isn't possible.
void _call(BuildContext context, CrisisContact contact) =>
    dialNumber(context, contact.number, name: contact.name);

class _ContactCard extends StatelessWidget {
  const _ContactCard({required this.contact, this.emphasised = false});
  final CrisisContact contact;
  final bool emphasised;

  @override
  Widget build(BuildContext context) {
    final c = context.mf;
    final t = context.type;
    return MfCard(
      padding: const EdgeInsets.all(20),
      borderColor: emphasised ? c.coral : null,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          Row(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              MfIconTile(
                contact.icon,
                tone: emphasised ? MfTone.coral : MfTone.primary,
              ),
              const SizedBox(width: 12),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Semantics(
                      header: true,
                      child: Text(contact.name, style: t.section),
                    ),
                    const SizedBox(height: 2),
                    SelectableText(
                      contact.number,
                      style: t.metric.copyWith(color: c.tx).tabular,
                      semanticsLabel: context.l10n.safetyNumberSemantics(
                        contact.number.split('').join(' '),
                      ),
                    ),
                  ],
                ),
              ),
            ],
          ),
          const SizedBox(height: 8),
          Text(contact.detail, style: t.bodySmall.copyWith(color: c.tx2)),
          const SizedBox(height: 16),
          MfButton(
            label: contact.actionLabel,
            icon: Symbols.call,
            size: MfButtonSize.large,
            variant: emphasised
                ? MfButtonVariant.primary
                : MfButtonVariant.secondary,
            expand: true,
            semanticLabel: context.l10n.safetyCallSemantics(
              contact.actionLabel,
              contact.name,
            ),
            onPressed: () => _call(context, contact),
          ),
        ],
      ),
    );
  }
}

class _TrustedPersonCard extends StatelessWidget {
  const _TrustedPersonCard();

  @override
  Widget build(BuildContext context) {
    final c = context.mf;
    final t = context.type;
    final l = context.l10n;
    return MfCard(
      padding: const EdgeInsets.all(20),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          Row(
            children: [
              const MfIconTile(Symbols.diversity_1, tone: MfTone.coral),
              const SizedBox(width: 12),
              Expanded(
                child: Semantics(
                  header: true,
                  child: Text(l.safetyTrustedTitle, style: t.section),
                ),
              ),
            ],
          ),
          const SizedBox(height: 12),
          Text(l.safetyTrustedBody, style: t.bodySmall.copyWith(color: c.tx2)),
          const SizedBox(height: 12),
          Container(
            padding: const EdgeInsets.all(16),
            decoration: BoxDecoration(
              color: c.sf2,
              borderRadius: BorderRadius.circular(MfRadius.option),
            ),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  l.safetyTrustedEyebrow,
                  style: t.eyebrow.copyWith(color: c.tx2),
                ),
                const SizedBox(height: 6),
                Text(l.safetyQuoted(trustedMessage), style: t.body),
              ],
            ),
          ),
          const SizedBox(height: 12),
          MfButton.secondary(
            label: l.safetyTrustedCopy,
            icon: Symbols.content_copy,
            expand: true,
            onPressed: () {
              Clipboard.setData(ClipboardData(text: trustedMessage));
              showMfToast(context, l.safetyTrustedCopied);
            },
          ),
        ],
      ),
    );
  }
}

class _GroundingCard extends StatelessWidget {
  const _GroundingCard();

  @override
  Widget build(BuildContext context) {
    final c = context.mf;
    final t = context.type;
    final l = context.l10n;
    return MfCard(
      variant: MfCardVariant.soft,
      padding: const EdgeInsets.all(20),
      onTap: () => context.push(Routes.breathingSession('five-senses')),
      semanticLabel: l.safetyGroundSemantics,
      child: Row(
        children: [
          Container(
            width: 44,
            height: 44,
            decoration: BoxDecoration(
              color: c.sf,
              borderRadius: BorderRadius.circular(MfRadius.control),
            ),
            alignment: Alignment.center,
            child: MfIcon(Symbols.visibility, color: c.pri),
          ),
          const SizedBox(width: 12),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(l.safetyGroundTitle, style: t.cardTitle),
                const SizedBox(height: 2),
                Text(
                  l.safetyGroundBody,
                  style: t.bodySmall.copyWith(color: c.tx2),
                ),
              ],
            ),
          ),
          const SizedBox(width: 8),
          MfIcon(Symbols.arrow_forward, size: 20, color: c.pri),
        ],
      ),
    );
  }
}

class _NoteCard extends StatelessWidget {
  const _NoteCard();

  @override
  Widget build(BuildContext context) {
    final c = context.mf;
    final t = context.type;
    final l = context.l10n;
    Widget line(IconData icon, String text) => Row(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        MfIcon(icon, size: 20, color: c.tx2),
        const SizedBox(width: 12),
        Expanded(
          child: Text(text, style: t.bodySmall.copyWith(color: c.tx2)),
        ),
      ],
    );
    return Padding(
      padding: const EdgeInsetsDirectional.only(top: 8),
      child: Column(
        children: [
          line(Symbols.volunteer_activism, l.safetyNoteFree),
          const SizedBox(height: 12),
          line(Symbols.info, l.safetyNoteNotEmergency),
        ],
      ),
    );
  }
}
