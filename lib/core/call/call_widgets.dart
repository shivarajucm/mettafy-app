import 'package:flutter/material.dart';
import 'package:flutter_webrtc/flutter_webrtc.dart';
import 'package:material_symbols_icons/symbols.dart';

import '../design_system/design_system.dart';
import '../i18n/i18n.dart';
import '../../shared/widgets/widgets.dart';
import 'call_session.dart';

/// A live video, or [fallback] when there is none to show (camera off, not
/// connected yet, demo). Our own preview is mirrored, like a mirror.
class CallVideo extends StatelessWidget {
  const CallVideo({
    super.key,
    required this.renderer,
    required this.show,
    required this.fallback,
    this.mirror = false,
  });

  final RTCVideoRenderer renderer;
  final bool show;
  final Widget fallback;
  final bool mirror;

  @override
  Widget build(BuildContext context) {
    if (!show) return fallback;
    return ExcludeSemantics(
      child: RTCVideoView(
        renderer,
        mirror: mirror,
        objectFit: RTCVideoViewObjectFit.RTCVideoViewObjectFitCover,
      ),
    );
  }
}

/// The in-call chat. Messages travel over the call's data channel to the
/// other person only; nothing is stored.
class CallChatPanel extends StatelessWidget {
  const CallChatPanel({
    super.key,
    required this.messages,
    required this.input,
    required this.otherName,
    required this.onSend,
    required this.onClose,
  });

  final List<CallMessage> messages;
  final TextEditingController input;
  final String otherName;
  final VoidCallback onSend;
  final VoidCallback onClose;

  @override
  Widget build(BuildContext context) {
    final c = context.mf;
    final l = context.l10n;
    return Semantics(
      container: true,
      label: l.callChatWith(otherName),
      child: Container(
        decoration: BoxDecoration(
          color: c.sf,
          borderRadius: BorderRadius.circular(MfRadius.card),
          border: Border.all(color: c.bd),
          boxShadow: context.sh3,
        ),
        child: Column(
          children: [
            Padding(
              padding: const EdgeInsetsDirectional.fromSTEB(16, 8, 8, 0),
              child: Row(
                children: [
                  Expanded(
                    child: Semantics(
                      header: true,
                      child: Text(l.callChat, style: context.type.section),
                    ),
                  ),
                  MfIconButton(
                    icon: Symbols.close,
                    label: l.callCloseChat,
                    onPressed: onClose,
                  ),
                ],
              ),
            ),
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 16),
              child: Text(
                l.callChatPrivacy(otherName),
                style: context.type.caption.copyWith(color: c.tx2),
              ),
            ),
            Expanded(
              child: messages.isEmpty
                  ? Center(
                      child: Padding(
                        padding: const EdgeInsets.all(24),
                        child: Text(
                          l.callChatEmpty,
                          textAlign: TextAlign.center,
                          style: context.type.bodySmall.copyWith(color: c.tx2),
                        ),
                      ),
                    )
                  : ListView.separated(
                      padding: const EdgeInsets.all(16),
                      itemCount: messages.length,
                      separatorBuilder: (_, _) => const SizedBox(height: 8),
                      itemBuilder: (_, i) => MfChatBubble(
                        fromMe: messages[i].fromMe,
                        text: messages[i].text,
                      ),
                    ),
            ),
            Padding(
              padding: const EdgeInsets.fromLTRB(12, 0, 12, 12),
              child: Row(
                children: [
                  Expanded(
                    child: MfTextField(
                      controller: input,
                      hint: l.callWriteMessage,
                      textInputAction: TextInputAction.send,
                      onSubmitted: (_) => onSend(),
                    ),
                  ),
                  const SizedBox(width: 8),
                  MfIconButton(
                    icon: Symbols.send,
                    label: l.callSendMessage,
                    variant: MfIconButtonVariant.soft,
                    onPressed: onSend,
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}
