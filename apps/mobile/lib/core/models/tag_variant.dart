import 'package:json_annotation/json_annotation.dart';

/// Server-computed tag style (`zTagVariant`: accent|neutral|outline|ink|solid|plain).
/// Screens render it; they never derive it from business state.
@JsonEnum()
enum TagVariant { accent, neutral, outline, ink, solid, plain }
