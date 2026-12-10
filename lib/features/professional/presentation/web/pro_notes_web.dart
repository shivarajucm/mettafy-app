import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:material_symbols_icons/symbols.dart';

import '../../../../core/design_system/design_system.dart';
import '../../../../shared/widgets/widgets.dart';
import '../../data/pro_providers.dart';
import '../../domain/pro_models.dart';
import '../shared/pro_format.dart';
import '../shared/pro_ui.dart';

enum _NoteFilter { drafts, signed, all }

/// WEB / Professional / Clinical Notes — encounter notes in structured,
/// SOAP-like sections. AI drafts are labelled and must be confirmed before
/// a note can be signed; signed notes are locked and take addenda only.
class ProNotesWeb extends ConsumerStatefulWidget {
  const ProNotesWeb({super.key});

  @override
  ConsumerState<ProNotesWeb> createState() => _ProNotesWebState();
}

class _ProNotesWebState extends ConsumerState<ProNotesWeb> {
  _NoteFilter _filter = _NoteFilter.drafts;
  bool _listOpen = false;
  final Map<String, TextEditingController> _ctl = {};

  @override
  void dispose() {
    for (final c in _ctl.values) {
      c.dispose();
    }
    super.dispose();
  }

  TextEditingController _controller(EncounterNote n, NoteSection s) =>
      _ctl.putIfAbsent(
        '${n.id}|${s.name}',
        () => TextEditingController(text: n.sections[s] ?? ''),
      );

  bool _matches(EncounterNote n) => switch (_filter) {
    _NoteFilter.drafts => !n.locked,
    _NoteFilter.signed => n.locked,
    _NoteFilter.all => true,
  };

  Future<void> _newNote() async {
    final r = await showMfModal<(String, SessionType)>(
      context,
      title: 'New encounter note',
      maxWidth: 520,
      builder: (_) => const _NewNoteForm(),
    );
    if (r == null) return;
    final id = ref.read(notesProvider.notifier).create(r.$1, r.$2);
    ref.read(selectedNoteProvider.notifier).select(id);
    setState(() {
      _filter = _NoteFilter.drafts;
      _listOpen = false;
    });
  }

  @override
  Widget build(BuildContext context) {
    final notes = ref.watch(notesProvider);
    final selId = ref.watch(selectedNoteProvider);

    EncounterNote? current;
    for (final n in notes) {
      if (n.id == selId) current = n;
    }
    if (current == null) {
      for (final n in notes) {
        if (!n.locked) {
          current = n;
          break;
        }
      }
    }
    current ??= notes.isEmpty ? null : notes.first;

    final filtered = notes.where(_matches).toList();
    final drafts = notes.where((n) => !n.locked).length;

    void select(String id) {
      ref.read(selectedNoteProvider.notifier).select(id);
      setState(() => _listOpen = false);
    }

    Widget list() => _NoteList(
      notes: filtered,
      currentId: current?.id,
      filter: _filter,
      counts: {
        _NoteFilter.drafts: drafts,
        _NoteFilter.signed: notes.length - drafts,
        _NoteFilter.all: notes.length,
      },
      onFilter: (f) => setState(() => _filter = f),
      onSelect: select,
    );

    final editor = current == null
        ? MfEmptyState(
            icon: Symbols.clinical_notes,
            title: 'No notes yet',
            body:
                'Start a note after a consultation, or from a client’s profile.',
            action: 'New note',
            onAction: _newNote,
          )
        : _NoteEditor(
            key: ValueKey(current.id),
            note: current,
            controllerFor: (s) => _controller(current!, s),
          );

    return ProPage(
      title: 'Clinical notes',
      subtitle:
          'Encounter notes in structured sections. Only you can write them; AI drafts stay marked until you confirm them.',
      actions: [
        MfButton(
          label: 'New note',
          icon: Symbols.edit_note,
          onPressed: _newNote,
        ),
      ],
      children: [
        LayoutBuilder(
          builder: (context, box) {
            if (box.maxWidth < 900) {
              return Column(
                crossAxisAlignment: CrossAxisAlignment.stretch,
                children: [
                  MfButton.secondary(
                    label: _listOpen
                        ? 'Hide notes list'
                        : 'All notes · $drafts ${drafts == 1 ? 'draft' : 'drafts'}',
                    icon: _listOpen ? Symbols.expand_less : Symbols.list,
                    expand: true,
                    onPressed: () => setState(() => _listOpen = !_listOpen),
                  ),
                  if (_listOpen) ...[const SizedBox(height: 12), list()],
                  const SizedBox(height: 24),
                  editor,
                ],
              );
            }
            return Row(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                SizedBox(width: 320, child: list()),
                const SizedBox(width: 24),
                Expanded(child: editor),
              ],
            );
          },
        ),
      ],
    );
  }
}

// ── List ──────────────────────────────────────────────────────────────────

class _NoteList extends ConsumerWidget {
  const _NoteList({
    required this.notes,
    required this.currentId,
    required this.filter,
    required this.counts,
    required this.onFilter,
    required this.onSelect,
  });

  final List<EncounterNote> notes;
  final String? currentId;
  final _NoteFilter filter;
  final Map<_NoteFilter, int> counts;
  final ValueChanged<_NoteFilter> onFilter;
  final ValueChanged<String> onSelect;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final c = context.mf;
    final t = context.type;
    String label(_NoteFilter f) => switch (f) {
      _NoteFilter.drafts => 'Drafts',
      _NoteFilter.signed => 'Signed',
      _NoteFilter.all => 'All',
    };
    return MfCard(
      padding: const EdgeInsets.symmetric(vertical: 12),
      clip: true,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 16),
            child: Wrap(
              spacing: 6,
              runSpacing: 6,
              children: [
                for (final f in _NoteFilter.values)
                  MfChip(
                    label: '${label(f)} ${counts[f]}',
                    small: true,
                    selected: f == filter,
                    onTap: () => onFilter(f),
                  ),
              ],
            ),
          ),
          const SizedBox(height: 8),
          if (notes.isEmpty)
            Padding(
              padding: const EdgeInsets.all(16),
              child: Text(
                'No notes here.',
                style: t.bodySmall.copyWith(color: c.tx2),
              ),
            ),
          FocusTraversalGroup(
            child: Column(
              children: [
                for (final n in notes)
                  Builder(
                    builder: (context) {
                      final client = ref.watch(proClientProvider(n.clientId));
                      final on = n.id == currentId;
                      final ai =
                          n.aiDraft != null || n.aiAcceptedInto.isNotEmpty;
                      return MfPressable(
                        onTap: () => onSelect(n.id),
                        selected: on,
                        pressScale: 1,
                        borderRadius: BorderRadius.zero,
                        semanticLabel:
                            '${client?.name ?? 'Client'}, ${n.type.label}, ${ProFormat.date(n.date)}, ${n.status.label}${ai ? ', AI draft needs review' : ''}',
                        builder: (context, s, child) => AnimatedContainer(
                          duration: MfMotion.micro,
                          padding: const EdgeInsets.symmetric(
                            horizontal: 16,
                            vertical: 10,
                          ),
                          decoration: BoxDecoration(
                            color: on ? c.soft : (s.hovered ? c.sf2 : c.sf),
                            border: Border(top: BorderSide(color: c.bd)),
                          ),
                          child: child,
                        ),
                        child: Row(
                          children: [
                            Expanded(
                              child: client == null
                                  ? Text('Unknown client', style: t.bodySmall)
                                  : ClientCell(
                                      client: client,
                                      sub:
                                          '${ProFormat.short(n.date)} · ${n.type.label}',
                                    ),
                            ),
                            if (ai) ...[
                              const SizedBox(width: 6),
                              MfIcon(
                                Symbols.auto_awesome,
                                size: 18,
                                color: c.cyt,
                                label: 'AI draft needs review',
                              ),
                            ],
                            const SizedBox(width: 6),
                            MfIcon(
                              n.locked ? Symbols.lock : Symbols.edit,
                              size: 18,
                              color: n.locked ? c.okt : c.pri,
                            ),
                          ],
                        ),
                      );
                    },
                  ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}

// ── Editor ────────────────────────────────────────────────────────────────

class _NoteEditor extends ConsumerWidget {
  const _NoteEditor({
    super.key,
    required this.note,
    required this.controllerFor,
  });

  final EncounterNote note;
  final TextEditingController Function(NoteSection) controllerFor;

  static const _required = [
    NoteSection.subjective,
    NoteSection.assessment,
    NoteSection.plan,
  ];

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final c = context.mf;
    final t = context.type;
    final client = ref.watch(proClientProvider(note.clientId));
    final self = ref.watch(proSelfProvider);
    final n = ref.read(notesProvider.notifier);
    final first = client?.firstName ?? 'the client';
    final showAi =
        note.aiDraft != null &&
        !note.locked &&
        (client?.consent.shares(ShareScope.aiSummary) ?? false);

    final missing = [
      for (final s in _required)
        if ((note.sections[s] ?? '').trim().isEmpty) s.label,
    ];
    final blocked = <String>[
      if (missing.isNotEmpty) 'Complete ${missing.join(', ')}.',
      if (note.aiAcceptedInto.isNotEmpty)
        'Confirm the AI-drafted text in ${note.aiAcceptedInto.map((s) => s.label).join(', ')}.',
    ];

    Future<void> sign() async {
      final ok = await showMfConfirm(
        context,
        title: 'Sign and lock this note?',
        body:
            'Once signed, the note cannot be edited. You can add an addendum later. Signing is recorded in the audit trail with your name and the time.',
        confirm: 'Sign and lock',
      );
      if (ok == true) {
        n.sign(note.id);
        if (context.mounted) showMfToast(context, 'Note signed and locked');
      }
    }

    Future<void> addendum() async {
      final text = await showMfModal<String>(
        context,
        title: 'Add addendum',
        maxWidth: 520,
        builder: (_) => const _AddendumForm(),
      );
      if (text == null || text.trim().isEmpty) return;
      final now = ref.read(proNowProvider);
      n.addAddendum(
        note.id,
        '${ProFormat.date(now)}, ${ProFormat.time(now)} · ${text.trim()}',
      );
      if (context.mounted) showMfToast(context, 'Addendum added');
    }

    final header = MfCard(
      padding: const EdgeInsets.all(20),
      child: Wrap(
        spacing: 12,
        runSpacing: 12,
        alignment: WrapAlignment.spaceBetween,
        crossAxisAlignment: WrapCrossAlignment.center,
        children: [
          ConstrainedBox(
            constraints: const BoxConstraints(maxWidth: 420),
            child: client == null
                ? Text('Client', style: t.cardTitle)
                : ClientCell(
                    client: client,
                    size: 40,
                    sub: '${note.type.label} · ${ProFormat.dayTime(note.date)}',
                  ),
          ),
          MfBadge(
            note.status.label,
            tone: note.locked ? MfTone.ok : MfTone.primary,
            icon: note.locked ? Symbols.lock : Symbols.edit,
          ),
        ],
      ),
    );

    Widget sectionBody(NoteSection s) {
      final text = note.sections[s] ?? '';
      if (note.locked) {
        return Container(
          width: double.infinity,
          padding: const EdgeInsets.all(12),
          decoration: BoxDecoration(
            color: c.sf2,
            borderRadius: BorderRadius.circular(14),
          ),
          child: Text(
            text.isEmpty ? 'Not recorded' : text,
            style: t.body.copyWith(color: text.isEmpty ? c.tx3 : c.tx),
          ),
        );
      }
      return Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          if (note.aiAcceptedInto.contains(s)) ...[
            _AiTextBanner(onConfirm: () => n.confirmAiText(note.id, s)),
            const SizedBox(height: 8),
          ],
          MfTextField(
            controller: controllerFor(s),
            hint: s.hint,
            maxLines: null,
            minLines: s == NoteSection.diagnosis ? 2 : 3,
            keyboardType: TextInputType.multiline,
            onChanged: (v) => n.setSection(note.id, s, v),
          ),
        ],
      );
    }

    Widget section(NoteSection s) {
      if (s == NoteSection.diagnosis) {
        return ClinicianOnlyCard(
          title: s.label,
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              Text(
                'Entered by you only. Never filled by AI, and never shown to the client unless you share it in the care plan.',
                style: t.caption.copyWith(color: c.tx2),
              ),
              const SizedBox(height: 12),
              sectionBody(s),
            ],
          ),
        );
      }
      return MfCard(
        padding: const EdgeInsets.all(24),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            Wrap(
              spacing: 8,
              runSpacing: 8,
              alignment: WrapAlignment.spaceBetween,
              crossAxisAlignment: WrapCrossAlignment.center,
              children: [
                Semantics(header: true, child: Text(s.label, style: t.section)),
                SourceBadge(
                  s.source,
                  text: s == NoteSection.subjective
                      ? 'Client-reported, written by you'
                      : null,
                ),
              ],
            ),
            const SizedBox(height: 4),
            Text(s.hint, style: t.caption.copyWith(color: c.tx2)),
            const SizedBox(height: 12),
            sectionBody(s),
          ],
        ),
      );
    }

    final aiCard = !showAi
        ? null
        : AiCard(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: [
                Wrap(
                  spacing: 8,
                  runSpacing: 8,
                  alignment: WrapAlignment.spaceBetween,
                  crossAxisAlignment: WrapCrossAlignment.center,
                  children: [
                    Row(
                      mainAxisSize: MainAxisSize.min,
                      children: [
                        const SourceMark(DataSource.aiSummary),
                        const SizedBox(width: 8),
                        Semantics(
                          header: true,
                          child: Text(
                            'Suggested subjective summary',
                            style: t.section,
                          ),
                        ),
                      ],
                    ),
                    const SourceBadge(
                      DataSource.aiSummary,
                      text: 'AI draft · needs your review',
                    ),
                  ],
                ),
                const SizedBox(height: 12),
                Text(note.aiDraft!, style: t.body),
                const SizedBox(height: 8),
                Text(
                  'Drafted from $first’s shared check-ins. Not a clinical finding. It stays marked in your note until you confirm it.',
                  style: t.bodySmall.copyWith(color: c.tx2),
                ),
                const SizedBox(height: 12),
                Wrap(
                  spacing: 8,
                  runSpacing: 8,
                  children: [
                    MfButton(
                      label: 'Insert into Subjective',
                      size: MfButtonSize.dense,
                      onPressed: () {
                        n.acceptAiDraft(note.id, NoteSection.subjective);
                        final updated = ref
                            .read(notesProvider.notifier)
                            .byId(note.id);
                        controllerFor(NoteSection.subjective).text =
                            updated?.sections[NoteSection.subjective] ?? '';
                      },
                    ),
                    MfButton.ghost(
                      label: 'Dismiss',
                      size: MfButtonSize.dense,
                      onPressed: () => n.dismissAiDraft(note.id),
                    ),
                  ],
                ),
              ],
            ),
          );

    final signBar = note.locked
        ? null
        : MfCard(
            padding: const EdgeInsets.all(20),
            child: Wrap(
              spacing: 16,
              runSpacing: 12,
              alignment: WrapAlignment.spaceBetween,
              crossAxisAlignment: WrapCrossAlignment.center,
              children: [
                ConstrainedBox(
                  constraints: const BoxConstraints(maxWidth: 480),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        blocked.isEmpty
                            ? 'Ready to sign'
                            : 'Before you can sign',
                        style: t.cardTitle,
                      ),
                      const SizedBox(height: 2),
                      Text(
                        blocked.isEmpty
                            ? 'Draft saved. Signing locks the note as ${self.name}.'
                            : blocked.join(' '),
                        style: t.caption.copyWith(color: c.tx2),
                      ),
                    ],
                  ),
                ),
                MfButton(
                  label: 'Sign and lock',
                  icon: Symbols.lock,
                  onPressed: blocked.isEmpty ? sign : null,
                ),
              ],
            ),
          );

    final children = <Widget>[
      header,
      if (note.locked)
        MfBanner(
          icon: Symbols.lock,
          tone: MfTone.ok,
          title:
              'Signed by ${self.name} · ${note.signedAt == null ? '' : '${ProFormat.date(note.signedAt!)}, ${ProFormat.time(note.signedAt!)}'} · Locked',
          body:
              'Signed notes cannot be edited. Add an addendum to correct or extend the record.',
          action: MfButton.secondary(
            label: 'Add addendum',
            size: MfButtonSize.dense,
            onPressed: addendum,
          ),
        ),
      ?aiCard,
      for (final s in NoteSection.values) section(s),
      if (note.addenda.isNotEmpty)
        ProSection(
          title: 'Addenda',
          gap: 4,
          child: Column(
            children: [
              for (var i = 0; i < note.addenda.length; i++)
                ProListLine(
                  first: i == 0,
                  child: Text(note.addenda[i], style: t.bodySmall),
                ),
            ],
          ),
        ),
      ?signBar,
      const PrivacyNote(
        'Every edit, signature and addendum is written to the audit trail with your name and the time. Notes are never shown to administrators.',
        icon: Symbols.history,
      ),
    ];

    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        for (var i = 0; i < children.length; i++) ...[
          if (i > 0) const SizedBox(height: 16),
          children[i],
        ],
      ],
    );
  }
}

class _AiTextBanner extends StatelessWidget {
  const _AiTextBanner({required this.onConfirm});
  final VoidCallback onConfirm;

  @override
  Widget build(BuildContext context) {
    final c = context.mf;
    return CustomPaint(
      foregroundPainter: DashedRRectPainter(color: c.cy, radius: 12),
      child: Container(
        padding: const EdgeInsets.fromLTRB(12, 8, 8, 8),
        decoration: BoxDecoration(
          color: c.scy,
          borderRadius: BorderRadius.circular(12),
        ),
        child: Wrap(
          spacing: 8,
          runSpacing: 4,
          alignment: WrapAlignment.spaceBetween,
          crossAxisAlignment: WrapCrossAlignment.center,
          children: [
            Row(
              mainAxisSize: MainAxisSize.min,
              children: [
                MfIcon(Symbols.auto_awesome, size: 18, color: c.cyt),
                const SizedBox(width: 6),
                Flexible(
                  child: Text(
                    'Contains AI-drafted text. Edit or confirm before signing.',
                    style: context.type.caption.copyWith(
                      color: c.cyt,
                      fontWeight: FontWeight.w600,
                    ),
                  ),
                ),
              ],
            ),
            MfButton.ghost(
              label: 'Confirm reviewed',
              size: MfButtonSize.dense,
              onPressed: onConfirm,
            ),
          ],
        ),
      ),
    );
  }
}

// ── Modals ────────────────────────────────────────────────────────────────

class _NewNoteForm extends ConsumerStatefulWidget {
  const _NewNoteForm();
  @override
  ConsumerState<_NewNoteForm> createState() => _NewNoteFormState();
}

class _NewNoteFormState extends ConsumerState<_NewNoteForm> {
  String? _client;
  SessionType _type = SessionType.followUp;

  @override
  Widget build(BuildContext context) {
    final t = context.type;
    final clients = ref.watch(proClientsProvider);
    return Column(
      mainAxisSize: MainAxisSize.min,
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        Text('Client', style: t.label),
        const SizedBox(height: 6),
        Wrap(
          spacing: 8,
          runSpacing: 8,
          children: [
            for (final cl in clients)
              MfChip(
                label: cl.name,
                small: true,
                selected: _client == cl.id,
                onTap: () => setState(() => _client = cl.id),
              ),
          ],
        ),
        const SizedBox(height: 16),
        Text('Encounter type', style: t.label),
        const SizedBox(height: 6),
        Wrap(
          spacing: 8,
          runSpacing: 8,
          children: [
            for (final s in SessionType.values)
              MfChip(
                label: s.label,
                small: true,
                selected: _type == s,
                onTap: () => setState(() => _type = s),
              ),
          ],
        ),
        const SizedBox(height: 12),
        Text(
          'Only clients with an active care relationship are listed.',
          style: t.caption.copyWith(color: context.mf.tx2),
        ),
        const SizedBox(height: 20),
        MfButton(
          label: 'Start note',
          onPressed: _client == null
              ? null
              : () => Navigator.pop(context, (_client!, _type)),
        ),
      ],
    );
  }
}

class _AddendumForm extends StatefulWidget {
  const _AddendumForm();
  @override
  State<_AddendumForm> createState() => _AddendumFormState();
}

class _AddendumFormState extends State<_AddendumForm> {
  final _text = TextEditingController();

  @override
  void dispose() {
    _text.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Column(
      mainAxisSize: MainAxisSize.min,
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        MfTextField(
          label: 'Addendum',
          hint: 'What you are adding or correcting, and why',
          controller: _text,
          maxLines: 6,
          minLines: 3,
          autofocus: true,
        ),
        const SizedBox(height: 8),
        Text(
          'The original note stays unchanged. The addendum is timestamped and signed with your name.',
          style: context.type.caption.copyWith(color: context.mf.tx2),
        ),
        const SizedBox(height: 20),
        MfButton(
          label: 'Add addendum',
          onPressed: () => Navigator.pop(context, _text.text),
        ),
      ],
    );
  }
}
