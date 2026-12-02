import 'compensation_models.dart';

abstract interface class CompensationRepository {
  Future<CompensationPage> loadPending({
    required int page,
    required int pageSize,
  });
  Future<void> decide({required String recordId, required bool approve});
}
