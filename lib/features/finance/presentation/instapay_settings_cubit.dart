import 'package:dio/dio.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import '../../../core/errors/failures.dart';
import '../domain/finance_models.dart';
import '../domain/finance_repository.dart';

class InstaPaySettingsState {
  const InstaPaySettingsState({
    this.settings,
    this.loading = false,
    this.working = false,
    this.loadError = false,
    this.saveError = false,
    this.errorMessage,
    this.saveSequence = 0,
  });

  final TeacherInstaPaySettings? settings;
  final bool loading;
  final bool working;
  final bool loadError;
  final bool saveError;
  final String? errorMessage;
  final int saveSequence;
}

class InstaPaySettingsCubit extends Cubit<InstaPaySettingsState> {
  InstaPaySettingsCubit(this._repository) : super(const InstaPaySettingsState());

  final FinanceRepository _repository;

  Future<void> load() async {
    if (state.loading || state.working) return;
    emit(
      InstaPaySettingsState(
        settings: state.settings,
        loading: true,
        saveSequence: state.saveSequence,
      ),
    );
    try {
      final settings = await _repository.loadInstaPaySettings();
      emit(
        InstaPaySettingsState(
          settings: settings,
          saveSequence: state.saveSequence,
        ),
      );
    } catch (error) {
      emit(
        InstaPaySettingsState(
          settings: state.settings,
          loadError: true,
          errorMessage: _errorMessage(error),
          saveSequence: state.saveSequence,
        ),
      );
    }
  }

  Future<void> save({
    required String link,
    String? qrImagePath,
    String? fileName,
  }) async {
    if (state.working) return;
    final previous = state;
    emit(
      InstaPaySettingsState(
        settings: previous.settings,
        working: true,
        saveSequence: previous.saveSequence,
      ),
    );
    try {
      final settings = await _repository.updateInstaPaySettings(
        link: link,
        qrImagePath: qrImagePath,
        fileName: fileName,
      );
      emit(
        InstaPaySettingsState(
          settings: settings,
          saveSequence: previous.saveSequence + 1,
        ),
      );
    } catch (error) {
      emit(
        InstaPaySettingsState(
          settings: previous.settings,
          saveError: true,
          errorMessage: _errorMessage(error),
          saveSequence: previous.saveSequence + 1,
        ),
      );
    }
  }

  String? _errorMessage(Object error) => error is DioException
      ? ServerFailure.fromDioException(error).errmessage
      : null;
}
