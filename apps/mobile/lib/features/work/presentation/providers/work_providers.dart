import 'package:riverpod_annotation/riverpod_annotation.dart';

import '../../../../core/providers/core_providers.dart';
import '../../data/work_remote_data_source.dart';
import '../../data/work_repository_impl.dart';
import '../../domain/entities/work.dart';
import '../../domain/work_repository.dart';

part 'work_providers.g.dart';

@Riverpod(keepAlive: true)
WorkRepository workRepository(Ref ref) => WorkRepositoryImpl(WorkRemoteDataSource(ref.watch(apiClientProvider)));

@riverpod
Future<PortalWork> portalWork(Ref ref) => ref.watch(workRepositoryProvider).work();
