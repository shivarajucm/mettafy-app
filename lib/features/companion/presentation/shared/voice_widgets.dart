import 'package:flutter/material.dart';

/// Translucent white text for immersive screens (.imm .t2).
TextStyle immSecondary(TextStyle s) =>
    s.copyWith(color: Colors.white.withValues(alpha: .8));
