import 'package:riverpod_annotation/riverpod_annotation.dart';

import '../../../../core/providers/core_providers.dart';
import '../../../children/presentation/providers/children_providers.dart';
import '../../data/fees_remote_data_source.dart';
import '../../data/fees_repository_impl.dart';
import '../../domain/entities/fee_models.dart';
import '../../domain/fees_repository.dart';

part 'fees_providers.g.dart';

@Riverpod(keepAlive: true)
FeesRepository feesRepository(Ref ref) => FeesRepositoryImpl(FeesRemoteDataSource(ref.watch(apiClientProvider)));

@riverpod
Future<PortalFees> portalFees(Ref ref) async {
  final studentId = await ref.watch(activeStudentIdProvider.future);
  return ref.watch(feesRepositoryProvider).fees(studentId: studentId);
}
