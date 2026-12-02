import 'package:dio/dio.dart';
import 'package:smart_teacher_erp/core/networking/api_constants.dart';
import 'package:smart_teacher_erp/core/networking/api_service.dart';

import '../domain/finance_models.dart';

class FinanceRemoteDataSource {
  const FinanceRemoteDataSource(this._api);

  final ApiService _api;

  Future<PendingFinanceReceiptPage> loadPendingReceipts({
    required int page,
    required int pageSize,
  }) async {
    final payload = _asMap(
      await _api.get(
        '${ApiConstants.finance}/instapay-receipts/pending',
        queryParameters: {'page': page, 'pageSize': pageSize},
      ),
    );
    final rawItems = payload['items'];
    final parsedPage = payload['page'];
    final parsedPageSize = payload['pageSize'];
    final totalCount = payload['totalCount'];
    if (rawItems is! List<Object?> ||
        parsedPage is! int ||
        parsedPageSize is! int ||
        totalCount is! int) {
      throw const FormatException('Invalid pending receipt response.');
    }
    return PendingFinanceReceiptPage(
      items: rawItems
          .map((raw) => _parseReceipt(_asMap(raw)))
          .toList(growable: false),
      page: parsedPage,
      pageSize: parsedPageSize,
      totalCount: totalCount,
    );
  }

  Future<void> decideReceipt({
    required String transactionId,
    required bool approve,
  }) async {
    final action = approve ? 'approve' : 'reject';
    await _api.post(
      '${ApiConstants.finance}/instapay-receipts/${Uri.encodeComponent(transactionId)}/$action',
    );
  }

  Future<TeacherInstaPaySettings?> loadInstaPaySettings() async {
    final payload = await _api.get('${ApiConstants.finance}/instapay-settings');
    if (payload == null) return null;
    return _parseSettings(_asMap(payload));
  }

  Future<TeacherInstaPaySettings> updateInstaPaySettings({
    required String link,
    String? qrImagePath,
    String? fileName,
  }) async {
    final form = FormData.fromMap({
      'InstaPayLink': link,
      if (qrImagePath != null && fileName != null)
        'QrImage': await MultipartFile.fromFile(qrImagePath, filename: fileName),
    });
    return _parseSettings(
      _asMap(
        await _api.putMultipart(
          '${ApiConstants.finance}/instapay-settings',
          form,
        ),
      ),
    );
  }

  Future<MonthlyCollectionReport> loadMonthlyCollections({
    required int year,
    required int month,
    required int page,
    required int pageSize,
    required int debtPage,
    required int debtPageSize,
    String? centerId,
  }) async {
    final payload = _asMap(
      await _api.get(
        ApiConstants.teacherMonthlyCollections,
        queryParameters: {
          'year': year,
          'month': month,
          'page': page,
          'pageSize': pageSize,
          'debtPage': debtPage,
          'debtPageSize': debtPageSize,
          if (centerId != null) 'centerId': centerId,
        },
      ),
    );
    final rawMethods = payload['byMethodAndType'];
    if (rawMethods is! List<Object?>) {
      throw const FormatException('Invalid monthly collection methods.');
    }
    return MonthlyCollectionReport(
      year: _int(payload, 'year'),
      month: _int(payload, 'month'),
      totals: _parseCollectionTotals(_asMap(payload['totals'])),
      byMethodAndType: rawMethods
          .map((raw) => _parseMethodSummary(_asMap(raw)))
          .toList(growable: false),
      transactions: _parsePage(
        payload['transactions'],
        _parseCollectionTransaction,
        label: 'collection transactions',
      ),
      outstandingDebts: _parsePage(
        payload['outstandingDebts'],
        _parseOutstandingDebt,
        label: 'outstanding debts',
      ),
    );
  }

  Future<FinancePage<TeacherPlatformCommission>> loadTeacherCommissions({
    required int year,
    required int month,
    required bool unsettledOnly,
    required int page,
    required int pageSize,
    String? centerId,
  }) async => _parsePage(
    await _api.get(
      ApiConstants.teacherPlatformCommissions,
      queryParameters: {
        'year': year,
        'month': month,
        'unsettledOnly': unsettledOnly,
        'page': page,
        'pageSize': pageSize,
        if (centerId != null) 'centerId': centerId,
      },
    ),
    _parseTeacherCommission,
    label: 'platform commissions',
  );

  Future<TeacherPlatformCommissionSummary> loadTeacherCommissionSummary({
    required int year,
    required int month,
    String? centerId,
  }) async {
    final payload = _asMap(
      await _api.get(
        '${ApiConstants.teacherPlatformCommissions}/summary',
        queryParameters: {
          'year': year,
          'month': month,
          if (centerId != null) 'centerId': centerId,
        },
      ),
    );
    return TeacherPlatformCommissionSummary(
      tenantId: _string(payload, 'tenantId'),
      tenantName: _optionalString(payload['tenantName']),
      teacherId: _optionalString(payload['teacherId']),
      teacherName: _optionalString(payload['teacherName']),
      entryCount: _int(payload, 'entryCount'),
      totalAmount: _number(payload, 'totalAmount'),
      settledCount: _int(payload, 'settledCount'),
      settledAmount: _number(payload, 'settledAmount'),
      outstandingCount: _int(payload, 'outstandingCount'),
      outstandingAmount: _number(payload, 'outstandingAmount'),
    );
  }

  Future<MonthlyCollectionReport> loadAdministratorMonthlyCollections({
    required int year,
    required int month,
    required int page,
    required int pageSize,
    required int debtPage,
    required int debtPageSize,
    String? tenantId,
  }) async {
    final payload = _asMap(
      await _api.get(
        ApiConstants.administrationMonthlyCollections,
        queryParameters: {
          'year': year,
          'month': month,
          'page': page,
          'pageSize': pageSize,
          'debtPage': debtPage,
          'debtPageSize': debtPageSize,
          if (tenantId != null) 'tenantId': tenantId,
        },
      ),
    );
    final rawMethods = payload['byMethodAndType'];
    if (rawMethods is! List<Object?>) {
      throw const FormatException('Invalid monthly collection methods.');
    }
    return MonthlyCollectionReport(
      year: _int(payload, 'year'),
      month: _int(payload, 'month'),
      totals: _parseCollectionTotals(_asMap(payload['totals'])),
      byMethodAndType: rawMethods
          .map((raw) => _parseMethodSummary(_asMap(raw)))
          .toList(growable: false),
      transactions: _parsePage(
        payload['transactions'],
        _parseCollectionTransaction,
        label: 'collection transactions',
      ),
      outstandingDebts: _parsePage(
        payload['outstandingDebts'],
        _parseOutstandingDebt,
        label: 'outstanding debts',
      ),
    );
  }

  Future<FinancePage<PendingPaymobAdjustment>>
  loadPendingPaymobAdjustments({
    required int page,
    required int pageSize,
  }) async => _parsePage(
    await _api.get(
      '${ApiConstants.administrationPaymobAdjustments}/pending',
      queryParameters: {'page': page, 'pageSize': pageSize},
    ),
    _parsePaymobAdjustment,
    label: 'Paymob adjustments',
  );

  Future<PaymobAdjustmentResolution> resolvePaymobAdjustment({
    required String reviewId,
    required bool approved,
    required double studentDebtAdjustmentAmount,
    required double commissionReversalAmount,
    required String? decisionNote,
  }) async => _parseResolution(
    _asMap(
      await _api.post(
        '${ApiConstants.administrationPaymobAdjustments}/${Uri.encodeComponent(reviewId)}/resolve',
        {
          'approved': approved,
          'studentDebtAdjustmentAmount': studentDebtAdjustmentAmount,
          'commissionReversalAmount': commissionReversalAmount,
          'decisionNote': decisionNote,
        },
      ),
    ),
  );

  Future<PlatformCommissionSettings> loadPlatformCommissionSettings() async =>
      _parseCommissionSettings(
        _asMap(
          await _api.get(
            '${ApiConstants.administrationPlatformCommissions}/settings',
          ),
        ),
      );

  Future<PlatformCommissionSettings> updatePlatformCommissionSettings({
    required double perSessionAmount,
    required double monthlySubscriptionAmount,
  }) async => _parseCommissionSettings(
    _asMap(
      await _api.put(
        '${ApiConstants.administrationPlatformCommissions}/settings',
        {
          'perSessionAmount': perSessionAmount,
          'monthlySubscriptionAmount': monthlySubscriptionAmount,
        },
      ),
    ),
  );

  Future<FinancePage<TeacherPlatformCommission>>
  loadAdministratorCommissions({
    required int year,
    required int month,
    required bool unsettledOnly,
    required int page,
    required int pageSize,
  }) async => _parsePage(
    await _api.get(
      ApiConstants.administrationPlatformCommissions,
      queryParameters: {
        'year': year,
        'month': month,
        'unsettledOnly': unsettledOnly,
        'page': page,
        'pageSize': pageSize,
      },
    ),
    _parseTeacherCommission,
    label: 'platform commissions',
  );

  Future<List<TeacherPlatformCommissionSummary>>
  loadAdministratorCommissionSummaries({
    required int year,
    required int month,
  }) async {
    final payload = await _api.get(
      '${ApiConstants.administrationPlatformCommissions}/summary',
      queryParameters: {'year': year, 'month': month},
    );
    if (payload is! List<Object?>) {
      throw const FormatException('Invalid platform commission summaries.');
    }
    return payload
        .map((raw) => _parseCommissionSummary(_asMap(raw)))
        .toList(growable: false);
  }

  Future<PlatformCommissionCollectionRequestResult>
  requestCommissionCollection({
    required String tenantId,
    required int year,
    required int month,
  }) async => _parseCollectionRequestResult(
    _asMap(
      await _api.post(
        '${ApiConstants.administrationPlatformCommissions}/request-month',
        {'tenantId': tenantId, 'year': year, 'month': month},
      ),
    ),
  );

  Future<PlatformCommissionSettlementResult> settlePlatformCommissions({
    required String tenantId,
    required int year,
    required int month,
    required String settlementReference,
  }) async => _parseSettlementResult(
    _asMap(
      await _api.post(
        '${ApiConstants.administrationPlatformCommissions}/settle-month',
        {
          'tenantId': tenantId,
          'year': year,
          'month': month,
          'settlementReference': settlementReference,
        },
      ),
    ),
  );

  PendingFinanceReceipt _parseReceipt(Map<String, Object?> json) {
    final rawType = json['type'];
    final type = switch (rawType) {
      'PerSession' => FinancePaymentType.perSession,
      'MonthlySubscription' => FinancePaymentType.monthlySubscription,
      'DebtSettlement' => FinancePaymentType.debtSettlement,
      _ => throw const FormatException('Invalid receipt payment type.'),
    };
    final amount = json['amount'];
    final createdAt = json['createdAt'];
    final date = createdAt is String ? DateTime.tryParse(createdAt) : null;
    final imageUrl = json['receiptImageUrl'];
    final profileImageUrl = json['profileImageUrl'];
    if (json['id'] is! String ||
        json['studentId'] is! String ||
        json['studentName'] is! String ||
        amount is! num ||
        date == null ||
        json['sessionId'] is! String ||
        imageUrl is! String) {
      throw const FormatException('Invalid pending receipt item.');
    }
    return PendingFinanceReceipt(
      id: json['id']! as String,
      studentId: json['studentId']! as String,
      studentName: json['studentName']! as String,
      profileImageUrl: profileImageUrl is String ? profileImageUrl : null,
      amount: amount.toDouble(),
      type: type,
      createdAt: date.toLocal(),
      sessionId: json['sessionId']! as String,
      receiptImageUrl: imageUrl,
    );
  }

  TeacherInstaPaySettings _parseSettings(Map<String, Object?> json) {
    final link = json['instaPayLink'];
    final qrImageUrl = json['qrImageUrl'];
    if (link is! String || qrImageUrl is! String) {
      throw const FormatException('Invalid InstaPay settings response.');
    }
    return TeacherInstaPaySettings(link: link, qrImageUrl: qrImageUrl);
  }

  MonthlyCollectionTotals _parseCollectionTotals(Map<String, Object?> json) =>
      MonthlyCollectionTotals(
        successfulCount: _int(json, 'successfulCount'),
        successfulAmount: _number(json, 'successfulAmount'),
        pendingCount: _int(json, 'pendingCount'),
        pendingAmount: _number(json, 'pendingAmount'),
        reviewCount: _int(json, 'reviewCount'),
        reviewAmount: _number(json, 'reviewAmount'),
        failedCount: _int(json, 'failedCount'),
        failedAmount: _number(json, 'failedAmount'),
        refundedCount: _int(json, 'refundedCount'),
        refundedAmount: _number(json, 'refundedAmount'),
        outstandingDebtCount: _int(json, 'outstandingDebtCount'),
        outstandingDebtAmount: _number(json, 'outstandingDebtAmount'),
      );

  MonthlyPaymentMethodSummary _parseMethodSummary(Map<String, Object?> json) =>
      MonthlyPaymentMethodSummary(
        method: _string(json, 'method'),
        type: _paymentType(json['type']),
        successfulCount: _int(json, 'successfulCount'),
        successfulAmount: _number(json, 'successfulAmount'),
        pendingCount: _int(json, 'pendingCount'),
        pendingAmount: _number(json, 'pendingAmount'),
        reviewCount: _int(json, 'reviewCount'),
        reviewAmount: _number(json, 'reviewAmount'),
        failedCount: _int(json, 'failedCount'),
        failedAmount: _number(json, 'failedAmount'),
        refundedCount: _int(json, 'refundedCount'),
        refundedAmount: _number(json, 'refundedAmount'),
      );

  MonthlyCollectionTransaction _parseCollectionTransaction(
    Map<String, Object?> json,
  ) => MonthlyCollectionTransaction(
    transactionId: _string(json, 'transactionId'),
    tenantId: _string(json, 'tenantId'),
    tenantName: _string(json, 'tenantName'),
    teacherId: _string(json, 'teacherId'),
    teacherName: _string(json, 'teacherName'),
    studentId: _string(json, 'studentId'),
    studentName: _string(json, 'studentName'),
    type: _paymentType(json['type']),
    method: _string(json, 'method'),
    status: _string(json, 'status'),
    amount: _number(json, 'amount'),
    refundedAmount: _number(json, 'refundedAmount'),
    createdAt: _date(json, 'createdAt'),
    updatedAt: _optionalDate(json['updatedAt']),
    occurredAt: _date(json, 'occurredAtUtc'),
    relatedSessionId: _optionalString(json['relatedSessionId']),
    centerId: _optionalString(json['centerId']),
  );

  MonthlyOutstandingDebt _parseOutstandingDebt(Map<String, Object?> json) =>
      MonthlyOutstandingDebt(
        tenantId: _string(json, 'tenantId'),
        tenantName: _string(json, 'tenantName'),
        teacherId: _string(json, 'teacherId'),
        teacherName: _string(json, 'teacherName'),
        studentId: _string(json, 'studentId'),
        studentName: _string(json, 'studentName'),
        sessionId: _string(json, 'sessionId'),
        groupName: _string(json, 'groupName'),
        sessionStart: _date(json, 'sessionStartUtc'),
        amount: _number(json, 'amount'),
        paidAmount: _number(json, 'paidAmount'),
        outstandingAmount: _number(json, 'outstandingAmount'),
        centerId: _optionalString(json['centerId']),
      );

  TeacherPlatformCommission _parseTeacherCommission(
    Map<String, Object?> json,
  ) => TeacherPlatformCommission(
    id: _string(json, 'id'),
    tenantId: _string(json, 'tenantId'),
    tenantName: _string(json, 'tenantName'),
    teacherId: _string(json, 'teacherId'),
    teacherName: _string(json, 'teacherName'),
    studentId: _string(json, 'studentId'),
    studentName: _string(json, 'studentName'),
    sourceTransactionId: _string(json, 'sourceTransactionId'),
    sessionId: _optionalString(json['sessionId']),
    type: _string(json, 'type'),
    amount: _number(json, 'amount'),
    createdAt: _date(json, 'createdAt'),
    settledAt: _optionalDate(json['settledAtUtc']),
    settlementReference: _optionalString(json['settlementReference']),
    collectionRequestedAt: _optionalDate(json['collectionRequestedAtUtc']),
  );

  PendingPaymobAdjustment _parsePaymobAdjustment(
    Map<String, Object?> json,
  ) => PendingPaymobAdjustment(
    id: _string(json, 'id'),
    tenantId: _string(json, 'tenantId'),
    tenantName: _string(json, 'tenantName'),
    transactionId: _string(json, 'transactionId'),
    studentId: _string(json, 'studentId'),
    studentName: _string(json, 'studentName'),
    paymentType: _paymentType(json['paymentType']),
    paymentAmount: _number(json, 'paymentAmount'),
    sessionId: _optionalString(json['sessionId']),
    previouslyRefundedAmount: _number(json, 'previouslyRefundedAmount'),
    providerEventId: _string(json, 'providerEventId'),
    type: _string(json, 'type'),
    providerAmount: _number(json, 'providerAmount'),
    currency: _string(json, 'currency'),
    createdAt: _date(json, 'createdAt'),
  );

  PaymobAdjustmentResolution _parseResolution(Map<String, Object?> json) =>
      PaymobAdjustmentResolution(
        id: _string(json, 'id'),
        status: _string(json, 'status'),
        providerAmount: _number(json, 'providerAmount'),
        studentDebtAdjustmentAmount: _number(
          json,
          'studentDebtAdjustmentAmount',
        ),
        commissionReversalAmount: _number(json, 'commissionReversalAmount'),
        reviewedAt: _date(json, 'reviewedAtUtc'),
      );

  PlatformCommissionSettings _parseCommissionSettings(
    Map<String, Object?> json,
  ) => PlatformCommissionSettings(
    perSessionAmount: _number(json, 'perSessionAmount'),
    monthlySubscriptionAmount: _number(json, 'monthlySubscriptionAmount'),
    updatedByUserId: _optionalString(json['updatedByUserId']),
    updatedAt: _optionalDate(json['updatedAtUtc']),
  );

  TeacherPlatformCommissionSummary _parseCommissionSummary(
    Map<String, Object?> json,
  ) => TeacherPlatformCommissionSummary(
    tenantId: _string(json, 'tenantId'),
    tenantName: _optionalString(json['tenantName']),
    teacherId: _optionalString(json['teacherId']),
    teacherName: _optionalString(json['teacherName']),
    entryCount: _int(json, 'entryCount'),
    totalAmount: _number(json, 'totalAmount'),
    settledCount: _int(json, 'settledCount'),
    settledAmount: _number(json, 'settledAmount'),
    outstandingCount: _int(json, 'outstandingCount'),
    outstandingAmount: _number(json, 'outstandingAmount'),
  );

  PlatformCommissionCollectionRequestResult _parseCollectionRequestResult(
    Map<String, Object?> json,
  ) => PlatformCommissionCollectionRequestResult(
    tenantId: _string(json, 'tenantId'),
    year: _int(json, 'year'),
    month: _int(json, 'month'),
    commissionCount: _int(json, 'commissionCount'),
    amount: _number(json, 'amount'),
    requestedAt: _date(json, 'requestedAtUtc'),
  );

  PlatformCommissionSettlementResult _parseSettlementResult(
    Map<String, Object?> json,
  ) => PlatformCommissionSettlementResult(
    tenantId: _string(json, 'tenantId'),
    year: _int(json, 'year'),
    month: _int(json, 'month'),
    commissionCount: _int(json, 'commissionCount'),
    amount: _number(json, 'amount'),
    settledAt: _date(json, 'settledAtUtc'),
    settlementReference: _string(json, 'settlementReference'),
  );

  FinancePage<T> _parsePage<T>(
    Object? payload,
    T Function(Map<String, Object?> json) parse, {
    required String label,
  }) {
    final json = _asMap(payload);
    final rawItems = json['items'];
    if (rawItems is! List<Object?>) {
      throw FormatException('Invalid $label response.');
    }
    return FinancePage(
      items: rawItems
          .map((raw) => parse(_asMap(raw)))
          .toList(growable: false),
      page: _int(json, 'page'),
      pageSize: _int(json, 'pageSize'),
      totalCount: _int(json, 'totalCount'),
    );
  }

  FinancePaymentType _paymentType(Object? value) => switch (value) {
    'PerSession' => FinancePaymentType.perSession,
    'MonthlySubscription' => FinancePaymentType.monthlySubscription,
    'DebtSettlement' => FinancePaymentType.debtSettlement,
    _ => throw const FormatException('Invalid finance payment type.'),
  };

  Map<String, Object?> _asMap(Object? value) {
    if (value is! Map<Object?, Object?>) {
      throw const FormatException('Expected an object response.');
    }
    final result = <String, Object?>{};
    for (final entry in value.entries) {
      if (entry.key is! String) {
        throw const FormatException('Invalid JSON key.');
      }
      result[entry.key! as String] = entry.value;
    }
    return result;
  }

  String _string(Map<String, Object?> json, String key) {
    final value = json[key];
    if (value is! String) throw FormatException('Invalid $key field.');
    return value;
  }

  String? _optionalString(Object? value) => value is String ? value : null;

  int _int(Map<String, Object?> json, String key) {
    final value = json[key];
    if (value is! int) throw FormatException('Invalid $key field.');
    return value;
  }

  double _number(Map<String, Object?> json, String key) {
    final value = json[key];
    if (value is! num) throw FormatException('Invalid $key field.');
    return value.toDouble();
  }

  DateTime _date(Map<String, Object?> json, String key) {
    final value = json[key];
    final parsed = value is String ? DateTime.tryParse(value) : null;
    if (parsed == null) throw FormatException('Invalid $key field.');
    return parsed.toLocal();
  }

  DateTime? _optionalDate(Object? value) =>
      value is String ? DateTime.tryParse(value)?.toLocal() : null;
}
