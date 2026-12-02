import 'package:dio/dio.dart';
import 'package:smart_teacher_erp/core/networking/api_constants.dart';
import 'package:smart_teacher_erp/core/networking/api_service.dart';
import '../domain/student_payment_models.dart';

class StudentPaymentRemoteDataSource {
  const StudentPaymentRemoteDataSource(this._api);
  final ApiService _api;

  Future<StudentPaymentDetails> loadOptions({required String sessionId}) async {
    final response = _asMap(
      await _api.get(
        '${ApiConstants.studentPayments}/sessions/${Uri.encodeComponent(sessionId)}/payment-options',
      ),
    );
    final options = _asMap(response['financialOptions']);
    final rawDebts = options['debts'];
    final rawPayments = options['recentPayments'];
    if (rawDebts is! List<Object?> || rawPayments is! List<Object?>) {
      throw const FormatException('Invalid student payment options.');
    }
    final rawInstaPay = response['instaPay'];
    return StudentPaymentDetails(
      options: FinancialPaymentOptions(
        studentId: _string(options, 'studentId'),
        groupId: _string(options, 'groupId'),
        sessionId: _string(options, 'sessionId'),
        groupName: _string(options, 'groupName'),
        perSessionPrice: _optionalNumber(options['perSessionPrice']),
        monthlyPrice: _optionalNumber(options['monthlyPrice']),
        debts: rawDebts
            .map((raw) => _parseDebt(_asMap(raw)))
            .toList(growable: false),
        totalOutstanding: _number(options, 'totalOutstanding'),
        accountBalance: _number(options, 'accountBalance'),
        walletCredit: _number(options, 'walletCredit'),
        recentPayments: rawPayments
            .map((raw) => _parsePayment(_asMap(raw)))
            .toList(growable: false),
        hasMonthlySubscription: _bool(options, 'hasMonthlySubscription'),
        subscriptionYear: _int(options, 'subscriptionYear'),
        subscriptionMonth: _int(options, 'subscriptionMonth'),
        canPrepayPerSession: options['canPrepayPerSession'] == true,
      ),
      instaPay: rawInstaPay == null
          ? null
          : _parseInstaPay(_asMap(rawInstaPay)),
    );
  }

  Future<String> submitReceipt({
    required String sessionId,
    required String type,
    required double amount,
    required String filePath,
    required String fileName,
  }) async {
    final form = FormData.fromMap({
      'sessionId': sessionId,
      'type': type,
      'amount': amount.toStringAsFixed(2),
      'receipt': await MultipartFile.fromFile(filePath, filename: fileName),
    });
    final response = _asMap(
      await _api.postMultipart(
        '${ApiConstants.studentPayments}/receipts',
        form,
      ),
    );
    return _string(response, 'transactionId');
  }

  Future<PaymobIntentResult> createPaymobIntent({
    required String sessionId,
    required String type,
    required double amount,
    required String integration,
    required String idempotencyKey,
  }) async {
    final response = _asMap(
      await _api.postWithHeaders(
        '${ApiConstants.studentPayments}/paymob/intents',
        {
          'sessionId': sessionId,
          'type': type,
          'amount': amount,
          'integration': integration,
        },
        headers: {'Idempotency-Key': idempotencyKey},
      ),
    );
    return PaymobIntentResult(
      transactionId: _string(response, 'transactionId'),
      status: _string(response, 'status'),
      amount: _number(response, 'amount'),
      currency: _string(response, 'currency'),
      isProcessing: _bool(response, 'isProcessing'),
      clientSecret: _optionalString(response['clientSecret']),
      publicKey: _optionalString(response['publicKey']),
      errorCode: _optionalString(response['errorCode']),
    );
  }

  StudentDebt _parseDebt(Map<String, Object?> json) => StudentDebt(
    sessionId: _string(json, 'sessionId'),
    groupName: _string(json, 'groupName'),
    sessionStart: _date(json, 'sessionStartUtc'),
    originalAmount: _number(json, 'originalAmount'),
    paidAmount: _number(json, 'paidAmount'),
    outstandingAmount: _number(json, 'outstandingAmount'),
  );

  StudentPaymentTransaction _parsePayment(Map<String, Object?> json) =>
      StudentPaymentTransaction(
        id: _string(json, 'id'),
        amount: _number(json, 'amount'),
        type: _string(json, 'type'),
        status: _string(json, 'status'),
        createdAt: _date(json, 'createdAt'),
      );

  InstaPayDetails _parseInstaPay(Map<String, Object?> json) => InstaPayDetails(
    link: _string(json, 'instaPayLink'),
    qrImageUrl: _string(json, 'qrImageUrl'),
  );

  Map<String, Object?> _asMap(Object? value) {
    if (value is! Map<Object?, Object?>)
      throw const FormatException('Expected an object response.');
    final result = <String, Object?>{};
    for (final entry in value.entries) {
      if (entry.key is! String)
        throw const FormatException('Invalid JSON key.');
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
  double _number(Map<String, Object?> json, String key) {
    final value = json[key];
    if (value is! num) throw FormatException('Invalid $key field.');
    return value.toDouble();
  }

  double? _optionalNumber(Object? value) =>
      value is num ? value.toDouble() : null;
  bool _bool(Map<String, Object?> json, String key) {
    final value = json[key];
    if (value is! bool) throw FormatException('Invalid $key field.');
    return value;
  }

  int _int(Map<String, Object?> json, String key) {
    final value = json[key];
    if (value is! int) throw FormatException('Invalid $key field.');
    return value;
  }

  DateTime _date(Map<String, Object?> json, String key) {
    final value = json[key];
    final parsed = value is String ? DateTime.tryParse(value) : null;
    if (parsed == null) throw FormatException('Invalid $key field.');
    return parsed.toLocal();
  }
}
