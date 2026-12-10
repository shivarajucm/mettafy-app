import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:material_symbols_icons/symbols.dart';

import '../../core/design_system/design_system.dart';
import '../../core/i18n/i18n.dart';
import 'mf_button.dart';
import 'mf_pressable.dart';

/// Text field · 52 (40 dense) · radius 14 · label always visible above.
/// Focus: indigo border plus a 4 px ring that fades in over 200 ms.
class MfTextField extends StatefulWidget {
  const MfTextField({
    super.key,
    this.label,
    this.hint,
    this.helper,
    this.error,
    this.controller,
    this.initialValue,
    this.onChanged,
    this.onSubmitted,
    this.keyboardType,
    this.inputFormatters,
    this.textInputAction,
    this.obscure = false,
    this.enabled = true,
    this.dense = false,
    this.prefixIcon,
    this.suffix,
    this.maxLines = 1,
    this.minLines,
    this.autofocus = false,
    this.autofillHints,
    this.focusNode,
  });

  final String? label;
  final String? hint;
  final String? helper;
  final String? error;
  final TextEditingController? controller;
  final String? initialValue;
  final ValueChanged<String>? onChanged;
  final ValueChanged<String>? onSubmitted;
  final TextInputType? keyboardType;

  /// Restricts what can be typed (e.g. digits only).
  final List<TextInputFormatter>? inputFormatters;
  final TextInputAction? textInputAction;
  final bool obscure;
  final bool enabled;
  final bool dense;
  final IconData? prefixIcon;
  final Widget? suffix;
  final int? maxLines;
  final int? minLines;
  final bool autofocus;
  final Iterable<String>? autofillHints;
  final FocusNode? focusNode;

  @override
  State<MfTextField> createState() => _MfTextFieldState();
}

class _MfTextFieldState extends State<MfTextField> {
  late final FocusNode _focus = widget.focusNode ?? FocusNode();
  late final TextEditingController _ctrl =
      widget.controller ?? TextEditingController(text: widget.initialValue);
  bool _hover = false;
  late bool _obscured = widget.obscure;

  @override
  void initState() {
    super.initState();
    _focus.addListener(_rebuild);
  }

  void _rebuild() => setState(() {});

  @override
  void dispose() {
    _focus.removeListener(_rebuild);
    if (widget.focusNode == null) _focus.dispose();
    if (widget.controller == null) _ctrl.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final c = context.mf;
    final focused = _focus.hasFocus;
    final hasError = widget.error != null;
    final multiline = (widget.maxLines ?? 2) > 1;
    final h = widget.dense ? 40.0 : 52.0;
    final r = widget.dense ? 10.0 : 14.0;

    final borderColor = !widget.enabled
        ? c.bd
        : hasError
        ? c.err
        : focused
        ? c.fc
        : _hover
        ? c.tx3
        : c.bd2;

    Widget suffix = widget.suffix ?? const SizedBox.shrink();
    if (widget.obscure) {
      suffix = MfIconButton(
        icon: _obscured ? Symbols.visibility : Symbols.visibility_off,
        label: _obscured
            ? context.l10n.commonShowPassword
            : context.l10n.commonHidePassword,
        iconSize: 20,
        onPressed: () => setState(() => _obscured = !_obscured),
      );
    }

    final field = MouseRegion(
      onEnter: (_) => setState(() => _hover = true),
      onExit: (_) => setState(() => _hover = false),
      child: AnimatedContainer(
        duration: MfMotion.component,
        curve: MfMotion.standard,
        constraints: BoxConstraints(minHeight: h),
        decoration: BoxDecoration(
          color: widget.enabled ? c.sf : c.sf2,
          borderRadius: BorderRadius.circular(r),
          border: Border.all(color: borderColor, width: 1.5),
          boxShadow: focused && !hasError
              ? [BoxShadow(color: c.fc.withValues(alpha: .18), spreadRadius: 4)]
              : null,
        ),
        child: Row(
          crossAxisAlignment: multiline
              ? CrossAxisAlignment.start
              : CrossAxisAlignment.center,
          children: [
            if (widget.prefixIcon != null)
              Padding(
                padding: EdgeInsetsDirectional.only(
                  start: 16,
                  top: multiline ? 14 : 0,
                  end: 2,
                ),
                child: MfIcon(widget.prefixIcon!, size: 20, color: c.tx2),
              ),
            Expanded(
              child: TextField(
                controller: _ctrl,
                focusNode: _focus,
                enabled: widget.enabled,
                obscureText: _obscured,
                keyboardType: widget.keyboardType,
                inputFormatters: widget.inputFormatters,
                textInputAction: widget.textInputAction,
                onChanged: widget.onChanged,
                onSubmitted: widget.onSubmitted,
                maxLines: widget.obscure ? 1 : widget.maxLines,
                minLines: widget.minLines,
                autofocus: widget.autofocus,
                autofillHints: widget.autofillHints,
                style: context.type.body.copyWith(
                  color: widget.enabled ? c.tx : c.tx3,
                  fontSize: widget.dense ? 14 : 15,
                  height: 20 / 15,
                ),
                cursorColor: c.pri,
                decoration: InputDecoration(
                  isDense: true,
                  border: InputBorder.none,
                  hintText: widget.hint,
                  hintStyle: context.type.body.copyWith(
                    color: c.tx2,
                    fontSize: widget.dense ? 14 : 15,
                    height: 20 / 15,
                  ),
                  contentPadding: EdgeInsets.symmetric(
                    horizontal: widget.prefixIcon != null ? 12 : 16,
                    vertical: multiline ? 14 : 0,
                  ),
                ),
              ),
            ),
            if (widget.obscure || widget.suffix != null)
              Padding(
                padding: const EdgeInsetsDirectional.only(end: 4),
                child: suffix,
              ),
          ],
        ),
      ),
    );

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      mainAxisSize: MainAxisSize.min,
      children: [
        if (widget.label != null) ...[
          Text(widget.label!, style: context.type.label),
          const SizedBox(height: 6),
        ],
        Semantics(
          textField: true,
          label: widget.label,
          hint: widget.error ?? widget.helper,
          child: field,
        ),
        if (hasError || widget.helper != null) ...[
          const SizedBox(height: 6),
          Text(
            widget.error ?? widget.helper!,
            style: context.type.caption.copyWith(
              color: hasError ? c.errt : c.tx2,
            ),
          ),
        ],
      ],
    );
  }
}

/// Search field with the leading magnifier.
class MfSearchField extends StatelessWidget {
  const MfSearchField({
    super.key,
    this.hint,
    this.onChanged,
    this.controller,
    this.dense = false,
    this.label,
  });

  /// Defaults to "Search".
  final String? hint;
  final ValueChanged<String>? onChanged;
  final TextEditingController? controller;
  final bool dense;
  final String? label;

  @override
  Widget build(BuildContext context) => MfTextField(
    label: label,
    hint: hint ?? context.l10n.commonSearch,
    controller: controller,
    onChanged: onChanged,
    dense: dense,
    prefixIcon: Symbols.search,
    textInputAction: TextInputAction.search,
  );
}

/// A field-shaped button that opens a picker (date, language, select).
class MfPickerField extends StatelessWidget {
  const MfPickerField({
    super.key,
    required this.label,
    required this.value,
    required this.onTap,
    this.icon = Symbols.expand_more,
    this.dense = false,
  });

  final String? label;
  final String value;
  final VoidCallback onTap;
  final IconData icon;
  final bool dense;

  @override
  Widget build(BuildContext context) {
    final c = context.mf;
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      mainAxisSize: MainAxisSize.min,
      children: [
        if (label != null) ...[
          Text(label!, style: context.type.label),
          const SizedBox(height: 6),
        ],
        MfPressable(
          onTap: onTap,
          pressScale: 1,
          semanticLabel: '${label ?? ''} $value',
          borderRadius: BorderRadius.circular(dense ? 10 : 14),
          builder: (context, s, child) => AnimatedContainer(
            duration: MfMotion.component,
            height: dense ? 40 : 52,
            padding: const EdgeInsets.symmetric(horizontal: 16),
            decoration: BoxDecoration(
              color: c.sf,
              borderRadius: BorderRadius.circular(dense ? 10 : 14),
              border: Border.all(color: s.hovered ? c.tx3 : c.bd2, width: 1.5),
            ),
            child: child,
          ),
          child: Row(
            children: [
              Expanded(
                child: Text(
                  value,
                  style: context.type.body.copyWith(fontSize: dense ? 14 : 15),
                ),
              ),
              MfIcon(icon, size: 20, color: c.tx2),
            ],
          ),
        ),
      ],
    );
  }
}
