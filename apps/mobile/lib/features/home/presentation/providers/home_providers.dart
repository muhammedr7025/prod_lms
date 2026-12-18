import 'package:riverpod_annotation/riverpod_annotation.dart';

import '../../../../core/providers/core_providers.dart';
import '../../../children/presentation/providers/children_providers.dart';
import '../../data/home_remote_data_source.dart';
import '../../data/home_repository_impl.dart';
import '../../domain/entities/portal_home.dart';
import '../../domain/home_repository.dart';

part 'home_providers.g.dart';

@Riverpod(keepAlive: true)
HomeRepository homeRepository(Ref ref) => HomeRepositoryImpl(HomeRemoteDataSource(ref.watch(apiClientProvider)));

/// Home for the student, or for the parent's active child.
@riverpod
Future<PortalHome> portalHome(Ref ref) async {
  final studentId = await ref.watch(activeStudentIdProvider.future);
  return ref.watch(homeRepositoryProvider).home(studentId: studentId);
}
