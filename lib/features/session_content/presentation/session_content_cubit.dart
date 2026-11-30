import 'package:dio/dio.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import '../../../core/errors/failures.dart';
import '../../../core/utils/pagination.dart';
import '../domain/session_content_models.dart';
import '../domain/session_content_repository.dart';

enum SessionContentStatus { initial, loading, success, failure }

class SessionContentState {
  const SessionContentState({
    this.status = SessionContentStatus.initial,
    this.attachments = const [],
    this.page = 0,
    this.hasMore = false,
    this.totalCount = 0,
    this.sessionAttachmentCount = 0,
    this.kindFilter,
    this.isLoadingMore = false,
    this.loadError,
    this.isUploading = false,
    this.uploadingFileName,
    this.uploadError,
    this.deletingAttachmentId,
    this.mutationError,
  });

  final SessionContentStatus status;
  final List<SessionContentAttachment> attachments;
  final int page;
  final bool hasMore;
  final int totalCount;
  final int sessionAttachmentCount;
  final SessionAttachmentKind? kindFilter;
  final bool isLoadingMore;
  final String? loadError;
  final bool isUploading;
  final String? uploadingFileName;
  final String? uploadError;
  final String? deletingAttachmentId;
  final String? mutationError;

  SessionContentState copyWith({
    SessionContentStatus? status,
    List<SessionContentAttachment>? attachments,
    int? page,
    bool? hasMore,
    int? totalCount,
    int? sessionAttachmentCount,
    SessionAttachmentKind? kindFilter,
    bool clearKindFilter = false,
    bool? isLoadingMore,
    String? loadError,
    bool clearLoadError = false,
    bool? isUploading,
    String? uploadingFileName,
    bool clearUploadingFileName = false,
    String? uploadError,
    bool clearUploadError = false,
    String? deletingAttachmentId,
    bool clearDeletingAttachmentId = false,
    String? mutationError,
    bool clearMutationError = false,
  }) => SessionContentState(
    status: status ?? this.status,
    attachments: attachments ?? this.attachments,
    page: page ?? this.page,
    hasMore: hasMore ?? this.hasMore,
    totalCount: totalCount ?? this.totalCount,
    sessionAttachmentCount:
        sessionAttachmentCount ?? this.sessionAttachmentCount,
    kindFilter: clearKindFilter ? null : kindFilter ?? this.kindFilter,
    isLoadingMore: isLoadingMore ?? this.isLoadingMore,
    loadError: clearLoadError ? null : loadError ?? this.loadError,
    isUploading: isUploading ?? this.isUploading,
    uploadingFileName: clearUploadingFileName
        ? null
        : uploadingFileName ?? this.uploadingFileName,
    uploadError: clearUploadError ? null : uploadError ?? this.uploadError,
    deletingAttachmentId: clearDeletingAttachmentId
        ? null
        : deletingAttachmentId ?? this.deletingAttachmentId,
    mutationError: clearMutationError
        ? null
        : mutationError ?? this.mutationError,
  );
}

class SessionContentCubit extends Cubit<SessionContentState> {
  SessionContentCubit(this._repository) : super(const SessionContentState());

  static const int pageSize = 20;
  static const int maxFilesPerSession = 30;
  final SessionContentRepository _repository;
  int _requestSequence = 0;

  Future<void> loadAttachments({
    required String sessionId,
    SessionAttachmentKind? kind,
    bool append = false,
  }) async {
    if (isClosed || state.isUploading || state.deletingAttachmentId != null) {
      return;
    }
    if (append && (state.isLoadingMore || !state.hasMore)) return;
    final sequence = ++_requestSequence;
    final filterChanged = kind != state.kindFilter;
    final page = append && !filterChanged ? state.page + 1 : 1;
    emit(
      state.copyWith(
        status: append && state.attachments.isNotEmpty
            ? SessionContentStatus.success
            : SessionContentStatus.loading,
        attachments: filterChanged ? const [] : null,
        page: filterChanged ? 0 : null,
        hasMore: filterChanged ? false : null,
        totalCount: filterChanged ? 0 : null,
        kindFilter: kind,
        clearKindFilter: kind == null,
        isLoadingMore: append,
        clearLoadError: true,
      ),
    );
    try {
      final result = await _repository.loadAttachments(
        sessionId: sessionId,
        page: PageRequest(page: page, pageSize: pageSize),
        kind: kind,
      );
      if (isClosed || sequence != _requestSequence) return;
      emit(
        state.copyWith(
          status: SessionContentStatus.success,
          attachments: append
              ? _appendUnique(state.attachments, result.items)
              : result.items,
          page: result.page,
          hasMore: result.hasMore,
          totalCount: result.totalCount ?? result.items.length,
          sessionAttachmentCount: kind == null
              ? (result.totalCount ?? result.items.length)
              : null,
          isLoadingMore: false,
          clearLoadError: true,
        ),
      );
    } catch (error) {
      if (isClosed || sequence != _requestSequence) return;
      emit(
        state.copyWith(
          status: state.attachments.isEmpty
              ? SessionContentStatus.failure
              : SessionContentStatus.success,
          isLoadingMore: false,
          loadError: _message(error),
        ),
      );
    }
  }

  Future<bool> uploadAttachment({
    required String sessionId,
    required SessionContentUpload upload,
  }) async {
    if (isClosed || state.isUploading || state.deletingAttachmentId != null) {
      return false;
    }
    if (state.sessionAttachmentCount >= maxFilesPerSession) {
      emit(
        state.copyWith(
          uploadError: 'SessionContent.LimitReached',
          clearMutationError: true,
        ),
      );
      return false;
    }
    emit(
      state.copyWith(
        isUploading: true,
        uploadingFileName: upload.fileName,
        clearUploadError: true,
        clearMutationError: true,
      ),
    );
    _requestSequence++;
    try {
      final uploaded = await _repository.uploadAttachment(
        sessionId: sessionId,
        upload: upload,
      );
      if (isClosed) return false;
      final alreadyListed = state.attachments.any(
        (item) => item.id == uploaded.id,
      );
      final clearFilter =
          state.kindFilter != null && state.kindFilter != uploaded.kind;
      final updatedSessionCount =
          state.sessionAttachmentCount + (alreadyListed ? 0 : 1);
      if (clearFilter) _requestSequence++;
      emit(
        state.copyWith(
          attachments: clearFilter
              ? [uploaded]
              : alreadyListed
              ? state.attachments
              : [uploaded, ...state.attachments].take(pageSize).toList(),
          page: clearFilter || state.page == 0 ? 1 : state.page,
          hasMore: clearFilter ? updatedSessionCount > 1 : null,
          totalCount: clearFilter
              ? updatedSessionCount
              : state.kindFilter == null || state.kindFilter == uploaded.kind
              ? state.totalCount + (alreadyListed ? 0 : 1)
              : null,
          sessionAttachmentCount: updatedSessionCount,
          clearKindFilter: clearFilter,
          status: SessionContentStatus.success,
          clearLoadError: true,
        ),
      );
      if (clearFilter) {
        try {
          final refreshed = await _repository.loadAttachments(
            sessionId: sessionId,
            page: const PageRequest(page: 1, pageSize: pageSize),
          );
          if (!isClosed) {
            emit(
              state.copyWith(
                status: SessionContentStatus.success,
                attachments: refreshed.items,
                page: refreshed.page,
                hasMore: refreshed.hasMore,
                totalCount: refreshed.totalCount ?? updatedSessionCount,
                sessionAttachmentCount:
                    refreshed.totalCount ?? updatedSessionCount,
                clearKindFilter: true,
                clearLoadError: true,
              ),
            );
          }
        } catch (error) {
          if (!isClosed) emit(state.copyWith(loadError: _message(error)));
        }
      }
      return true;
    } catch (error) {
      if (!isClosed) {
        emit(state.copyWith(uploadError: _message(error)));
      }
      return false;
    } finally {
      if (!isClosed) {
        emit(state.copyWith(isUploading: false, clearUploadingFileName: true));
      }
    }
  }

  Future<bool> deleteAttachment(String attachmentId) async {
    if (isClosed || state.isUploading || state.deletingAttachmentId != null) {
      return false;
    }
    emit(
      state.copyWith(
        deletingAttachmentId: attachmentId,
        clearMutationError: true,
      ),
    );
    _requestSequence++;
    try {
      await _repository.deleteAttachment(attachmentId);
      if (isClosed) return false;
      final deleted = state.attachments.where(
        (item) => item.id == attachmentId,
      );
      final deletedItem = deleted.isEmpty ? null : deleted.first;
      emit(
        state.copyWith(
          attachments: state.attachments
              .where((item) => item.id != attachmentId)
              .toList(growable: false),
          totalCount:
              deletedItem == null ||
                  (state.kindFilter != null &&
                      state.kindFilter != deletedItem.kind)
              ? null
              : (state.totalCount - 1).clamp(0, maxFilesPerSession),
          sessionAttachmentCount: (state.sessionAttachmentCount - 1).clamp(
            0,
            maxFilesPerSession,
          ),
          clearMutationError: true,
        ),
      );
      return true;
    } catch (error) {
      if (!isClosed) emit(state.copyWith(mutationError: _message(error)));
      return false;
    } finally {
      if (!isClosed) {
        emit(state.copyWith(clearDeletingAttachmentId: true));
      }
    }
  }

  List<SessionContentAttachment> _appendUnique(
    List<SessionContentAttachment> current,
    List<SessionContentAttachment> next,
  ) {
    final ids = current.map((item) => item.id).toSet();
    return [...current, ...next.where((item) => ids.add(item.id))];
  }

  String _message(Object error) {
    if (error is DioException) {
      return ServerFailure.fromDioException(error).errmessage;
    }
    if (error is Failure) return error.errmessage;
    return ServerFailure.unexpected().errmessage;
  }
}
