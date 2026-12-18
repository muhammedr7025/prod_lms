import 'package:riverpod_annotation/riverpod_annotation.dart';

import '../../../../core/providers/core_providers.dart';
import '../../data/alerts_remote_data_source.dart';
import '../../data/alerts_repository_impl.dart';
import '../../domain/alerts_repository.dart';
import '../../domain/entities/alerts.dart';

part 'alerts_providers.g.dart';

@Riverpod(keepAlive: true)
AlertsRepository alertsRepository(Ref ref) => AlertsRepositoryImpl(AlertsRemoteDataSource(ref.watch(apiClientProvider)));

@riverpod
Future<PortalAlerts> portalAlerts(Ref ref) => ref.watch(alertsRepositoryProvider).alerts();
