bool isValidInstaPayPaymentLink(String value) {
  final uri = Uri.tryParse(value.trim());
  if (uri == null ||
      uri.scheme.toLowerCase() != 'https' ||
      uri.host.toLowerCase() != 'ipn.eg' ||
      uri.userInfo.isNotEmpty) {
    return false;
  }

  final segments = uri.pathSegments;
  return segments.length >= 3 &&
      segments.first.toLowerCase() == 's' &&
      segments[2].toLowerCase() == 'instapay';
}
