import 'enums.dart';

extension RequestTypeUtils on RequestType {
  String get method {
    return switch (this) {
      RequestType.get => 'GET',
      RequestType.post => 'POST',
      RequestType.put => 'PUT',
      RequestType.patch => 'PATCH',
      RequestType.delete => 'DELETE',
      RequestType.multipartPost => 'POST',
      RequestType.multipartPatch => 'PATCH',
    };
  }
}

extension StringUtils on String {
  String addStringToStart(String start) {
    return '$start$this';
  }
}


