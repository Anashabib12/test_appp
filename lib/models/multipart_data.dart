import 'package:image_picker/image_picker.dart';

class MultipartData {
  final XFile file;
  final String fieldName;

  MultipartData({required this.file, required this.fieldName});
}
