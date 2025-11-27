class ApiException implements Exception {
  final String status;
  final String message;

  const ApiException(this.status, this.message);

  @override
  String toString() {
    return 'STATUS: $status MESSAGE: $message';
  }
}
