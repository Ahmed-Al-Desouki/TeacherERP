import 'dart:async';

import 'package:flutter/foundation.dart';
import 'package:jwt_decoder/jwt_decoder.dart';
import '../storage/secure_storage_helper.dart';

enum SessionStatus { valid, invalid }

class SessionManager extends ChangeNotifier {
  final Future<bool> Function()? _refreshSession;
  final Future<void> Function()? _onAuthenticated;
  final Future<void> Function()? _onSigningOut;
  String? _cachedUserId;
  String? _cachedRole;
  List<String> _tokenRoles = const [];
  String? _cachedEmail;
  String _cachedTimeZoneId = 'UTC';
  bool _requiresProfileCompletion = false;
  bool _requiresPasswordSetup = false;
  bool _requiresRoleDiscovery = false;
  bool _offlineSession = false;
  SessionStatus? _lastStatus;

  SessionManager({
    Future<bool> Function()? refreshSession,
    Future<void> Function()? onAuthenticated,
    Future<void> Function()? onSigningOut,
  }) : _refreshSession = refreshSession,
       _onAuthenticated = onAuthenticated,
       _onSigningOut = onSigningOut;

  String get userId => _cachedUserId ?? '';
  String get userRole => _cachedRole ?? '';
  String get userEmail => _cachedEmail ?? '';
  String get userTimeZoneId => _cachedTimeZoneId;
  bool get requiresProfileCompletion => _requiresProfileCompletion;
  bool get requiresPasswordSetup => _requiresPasswordSetup;
  bool get requiresRoleDiscovery => _requiresRoleDiscovery;
  bool get isOfflineSession => _offlineSession;
  bool get isAdministrator => userRole.toLowerCase() == 'administrator';
  bool get isTenantOwner =>
      userRole.toLowerCase() == 'superadmin' ||
      userRole.toLowerCase() == 'teacher';
  bool get isTenantStaff => userRole.toLowerCase() == 'assistant';
  bool get canAccessTenantStaffOperations => isTenantOwner || isTenantStaff;
  bool get isTenantStudent => userRole.toLowerCase() == 'student';
  bool get canUseTeacherOnlyEndpoints =>
      _tokenRoles.any((role) => role.toLowerCase() == 'superadmin');

  Future<String?> get activeWorkspaceId =>
      SecureStorageHelper.getActiveTeacherId();

  Future<SessionStatus> validateSession() async {
    try {
      final accessToken = await SecureStorageHelper.getAccessToken();

      if (_offlineSession &&
          accessToken != null &&
          JwtDecoder.isExpired(accessToken)) {
        _setStatus(SessionStatus.valid);
        return SessionStatus.valid;
      }

      if (accessToken != null && !JwtDecoder.isExpired(accessToken)) {
        _extractClaims(JwtDecoder.decode(accessToken));
        _offlineSession = false;
        await _restoreSelectedRole();
        await _restoreSessionRequirements();
        _setStatus(SessionStatus.valid);
        unawaited(_registerPushDevice());
        return SessionStatus.valid;
      }

      final refreshToken = await SecureStorageHelper.getRefreshToken();
      final refreshSession = _refreshSession;
      if (refreshToken != null && refreshSession != null) {
        final refreshed = await refreshSession();
        final renewedAccessToken = await SecureStorageHelper.getAccessToken();
        if (refreshed &&
            renewedAccessToken != null &&
            !JwtDecoder.isExpired(renewedAccessToken)) {
          _extractClaims(JwtDecoder.decode(renewedAccessToken));
          _offlineSession = false;
          await _restoreSelectedRole();
          await _restoreSessionRequirements();
          _setStatus(SessionStatus.valid);
          unawaited(_registerPushDevice());
          return SessionStatus.valid;
        }
      }

      final retainedAccessToken = await SecureStorageHelper.getAccessToken();
      final retainedRefreshToken = await SecureStorageHelper.getRefreshToken();
      if (accessToken != null &&
          retainedAccessToken == accessToken &&
          retainedRefreshToken != null &&
          retainedRefreshToken.isNotEmpty &&
          await _restoreOfflineSession(accessToken)) {
        return SessionStatus.valid;
      }

      await clearSession();
      return SessionStatus.invalid;
    } catch (_) {
      if (kDebugMode) debugPrint('Session validation failed.');
      await clearSession();
      return SessionStatus.invalid;
    }
  }

  Future<void> clearSession() async {
    final hadSessionState =
        _lastStatus != SessionStatus.invalid ||
        _cachedUserId != null ||
        _cachedRole != null ||
        _cachedEmail != null ||
        _cachedTimeZoneId != 'UTC' ||
        _requiresProfileCompletion ||
        _requiresPasswordSetup ||
        _requiresRoleDiscovery;
    _cachedUserId = null;
    _cachedRole = null;
    _tokenRoles = const [];
    _cachedEmail = null;
    _cachedTimeZoneId = 'UTC';
    _requiresProfileCompletion = false;
    _requiresPasswordSetup = false;
    _requiresRoleDiscovery = false;
    _offlineSession = false;
    _lastStatus = SessionStatus.invalid;
    await _unregisterPushDevice();
    await SecureStorageHelper.clearAll();
    if (hadSessionState) notifyListeners();
  }

  Future<void> selectWorkspace(String teacherId) async {
    final normalizedId = teacherId.trim();
    if (normalizedId.isEmpty) return;
    await SecureStorageHelper.saveActiveTeacherId(normalizedId);
    notifyListeners();
  }

  Future<void> clearWorkspace() async {
    await SecureStorageHelper.clearActiveTeacherId();
    notifyListeners();
  }

  Future<void> markProfileComplete() async {
    if (!_requiresProfileCompletion) return;
    _requiresProfileCompletion = false;
    await SecureStorageHelper.updateSessionRequirements(
      requiresProfileCompletion: false,
    );
    notifyListeners();
  }

  Future<void> markPasswordSetupComplete() async {
    if (!_requiresPasswordSetup) return;
    _requiresPasswordSetup = false;
    await SecureStorageHelper.updateSessionRequirements(
      requiresPasswordSetup: false,
    );
    notifyListeners();
  }

  Future<void> markRoleDiscoveryComplete() async {
    if (!_requiresRoleDiscovery) return;
    _requiresRoleDiscovery = false;
    await SecureStorageHelper.updateSessionRequirements(
      requiresRoleDiscovery: false,
    );
    notifyListeners();
  }

  Future<bool> selectAssignedRole(
    String role,
    List<String> assignedRoles,
  ) async {
    final candidate = role.trim();
    final isAssigned = assignedRoles.any(
      (assigned) => assigned.toLowerCase() == candidate.toLowerCase(),
    );
    final isInToken = _tokenRoles.any(
      (tokenRole) => tokenRole.toLowerCase() == candidate.toLowerCase(),
    );
    if (candidate.isEmpty || !isAssigned || !isInToken) return false;
    _cachedRole = candidate;
    await SecureStorageHelper.updateActiveRole(candidate);
    notifyListeners();
    return true;
  }

  Future<void> _restoreSessionRequirements() async {
    final profileRequired =
        await SecureStorageHelper.getRequiresProfileCompletion();
    final passwordRequired =
        await SecureStorageHelper.getRequiresPasswordSetup();
    final roleDiscoveryRequired =
        await SecureStorageHelper.getRequiresRoleDiscovery();
    final timeZoneId = await SecureStorageHelper.getUserTimeZoneId();
    if (profileRequired == _requiresProfileCompletion &&
        passwordRequired == _requiresPasswordSetup &&
        roleDiscoveryRequired == _requiresRoleDiscovery &&
        timeZoneId == _cachedTimeZoneId) {
      return;
    }
    _requiresProfileCompletion = profileRequired;
    _requiresPasswordSetup = passwordRequired;
    _requiresRoleDiscovery = roleDiscoveryRequired;
    _cachedTimeZoneId = timeZoneId;
    notifyListeners();
  }

  Future<bool> _restoreOfflineSession(String accessToken) async {
    try {
      _extractClaims(JwtDecoder.decode(accessToken));
      if (_cachedUserId == null ||
          _cachedUserId!.isEmpty ||
          _tokenRoles.isEmpty) {
        return false;
      }
      await _restoreSelectedRole();
      if (!isTenantStudent) return false;
      await _restoreSessionRequirements();
      _offlineSession = true;
      _setStatus(SessionStatus.valid);
      return true;
    } catch (_) {
      return false;
    }
  }

  Future<void> saveUserFromToken({
    required String accessToken,
    required String refreshToken,
    bool requiresProfileCompletion = false,
    bool requiresPasswordSetup = false,
    bool requiresRoleDiscovery = true,
    String timeZoneId = 'UTC',
  }) async {
    final payload = JwtDecoder.decode(accessToken);

    final userId = (payload['nameid'] ?? payload['sub'] ?? '').toString();
    final previousUserId = await SecureStorageHelper.getUserId();
    if (previousUserId != null && previousUserId != userId) {
      // A workspace selected by the previous account must not be sent as the
      // X-Teacher-Id header after switching Google or password accounts.
      await SecureStorageHelper.clearActiveTeacherId();
    }
    final email = (payload['unique_name'] ?? payload['email'] ?? '').toString();
    _tokenRoles = _roles(payload['role'] ?? payload['Role']);
    final role = _tokenRoles.isEmpty ? 'Student' : _tokenRoles.first;

    _cachedUserId = userId;
    _cachedEmail = email;
    _cachedRole = role;
    _requiresProfileCompletion = requiresProfileCompletion;
    _requiresPasswordSetup = requiresPasswordSetup;
    _requiresRoleDiscovery = requiresRoleDiscovery;
    _offlineSession = false;
    _cachedTimeZoneId = timeZoneId;
    _lastStatus = SessionStatus.valid;

    await SecureStorageHelper.saveUserData(
      accessToken: accessToken,
      refreshToken: refreshToken,
      role: role,
      userId: userId,
      email: email,
      requiresProfileCompletion: requiresProfileCompletion,
      requiresPasswordSetup: requiresPasswordSetup,
      requiresRoleDiscovery: requiresRoleDiscovery,
      timeZoneId: timeZoneId,
    );
    await _registerPushDevice();
    notifyListeners();
  }

  void _extractClaims(Map<String, dynamic> payload) {
    final previousRole = _cachedRole;
    _cachedUserId = (payload['nameid'] ?? payload['sub'] ?? '').toString();
    _cachedEmail = (payload['unique_name'] ?? payload['email'] ?? '')
        .toString();
    _tokenRoles = _roles(payload['role'] ?? payload['Role']);
    _cachedRole = _tokenRoles.isEmpty ? '' : _tokenRoles.first;
    if (_cachedRole != previousRole) notifyListeners();
  }

  Future<void> _restoreSelectedRole() async {
    final savedRole = await SecureStorageHelper.getUserRole();
    if (savedRole == null) return;
    final tokenRole = _tokenRoles.where(
      (role) => role.toLowerCase() == savedRole.toLowerCase(),
    );
    if (tokenRole.isNotEmpty) _cachedRole = tokenRole.first;
  }

  void _setStatus(SessionStatus status) {
    if (_lastStatus == status) return;
    _lastStatus = status;
    notifyListeners();
  }

  List<String> _roles(Object? claim) {
    if (claim is String) return claim.isEmpty ? const [] : [claim];
    if (claim is List<Object?>) {
      return claim
          .whereType<String>()
          .where((role) => role.isNotEmpty)
          .toList();
    }
    return const [];
  }

  Future<void> _registerPushDevice() async {
    try {
      await _onAuthenticated?.call();
    } catch (_) {
      // Push registration must never block sign-in or session restoration.
    }
  }

  Future<void> _unregisterPushDevice() async {
    try {
      await _onSigningOut?.call();
    } catch (_) {
      // Local sign-out must still finish if the push endpoint is unavailable.
    }
  }
}
