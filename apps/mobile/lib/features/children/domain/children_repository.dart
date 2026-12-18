import 'entities/portal_child.dart';

abstract interface class ChildrenRepository {
  /// Linked children (parent) or the student themself.
  Future<List<PortalChild>> children();

  /// The child a parent last picked (remembered across launches).
  Future<String?> rememberedChildId(String userId);
  Future<void> rememberChild(String userId, String studentId);
}
