import 'dart:async';

import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:riverpod_annotation/riverpod_annotation.dart';

import '../../../../core/providers/core_providers.dart';
import '../../../auth/presentation/providers/auth_providers.dart';
import '../../data/children_remote_data_source.dart';
import '../../data/children_repository_impl.dart';
import '../../domain/children_repository.dart';
import '../../domain/entities/portal_child.dart';

part 'children_providers.g.dart';

@Riverpod(keepAlive: true)
ChildrenRepository childrenRepository(Ref ref) =>
    ChildrenRepositoryImpl(ChildrenRemoteDataSource(ref.watch(apiClientProvider)), ref.watch(keyValueStoreProvider));

/// The child switcher list (`GET /api/portal/children`), per signed-in user.
@riverpod
Future<List<PortalChild>> portalChildren(Ref ref) {
  ref.watch(currentUserProvider.select((u) => u?.id));
  return ref.watch(childrenRepositoryProvider).children();
}

/// The parent's chosen child id (remembered per user); null until chosen.
@Riverpod(keepAlive: true)
class SelectedChild extends _$SelectedChild {
  @override
  Future<String?> build() async {
    final userId = ref.watch(currentUserProvider.select((u) => u?.id));
    if (userId == null) return null;
    return ref.read(childrenRepositoryProvider).rememberedChildId(userId);
  }

  Future<void> select(String studentId) async {
    state = AsyncData(studentId);
    final userId = ref.read(currentUserProvider)?.id;
    if (userId != null) unawaited(ref.read(childrenRepositoryProvider).rememberChild(userId, studentId));
  }
}

/// Which student the portal queries are about: `null` for a student (the
/// server uses their own enrollment); for a parent the chosen child, or the
/// first linked child.
@riverpod
Future<String?> activeStudentId(Ref ref) async {
  final user = ref.watch(currentUserProvider);
  if (user == null || user.isStudent) return null;
  final kids = await ref.watch(portalChildrenProvider.future);
  final chosen = await ref.watch(selectedChildProvider.future);
  if (kids.isEmpty) return null;
  return kids.any((k) => k.studentId == chosen) ? chosen : kids.first.studentId;
}

/// The active child's row (parent screens' header fallback).
@riverpod
Future<PortalChild?> activeChild(Ref ref) async {
  final id = await ref.watch(activeStudentIdProvider.future);
  if (id == null) return null;
  final kids = await ref.watch(portalChildrenProvider.future);
  for (final k in kids) {
    if (k.studentId == id) return k;
  }
  return null;
}
