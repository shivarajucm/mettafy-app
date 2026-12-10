import 'package:flutter/foundation.dart';

/// Design-review shortcuts (the assessment preview picker and `?demo=`
/// states). On in debug builds only, so real members never land in a made-up
/// result. Turn on in a release build for a design review with
/// `--dart-define=MF_DESIGN_PREVIEWS=true`.
const bool designPreviews = bool.fromEnvironment(
  'MF_DESIGN_PREVIEWS',
  defaultValue: kDebugMode,
);
