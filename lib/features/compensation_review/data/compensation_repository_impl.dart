import '../domain/compensation_models.dart';
import '../domain/compensation_repository.dart';
import 'compensation_remote_data_source.dart';

class CompensationRepositoryImpl implements CompensationRepository {
  CompensationRepositoryImpl(this._remote);
  final CompensationRemoteDataSource _remote;

  @override
  Future<CompensationPage> loadPending({
    required int page,
    required int pageSize,
  }) => _remote.loadPending(page: page, pageSize: pageSize);

  @override
  Future<void> decide({required String recordId, required bool approve}) =>
      _remote.decide(recordId: recordId, approve: approve);
}
