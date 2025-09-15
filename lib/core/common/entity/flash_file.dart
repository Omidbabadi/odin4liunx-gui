import '../enums.dart';

abstract class FlashFile {
  const FlashFile({required this.path, required this.fileType});
  final String path;
  final FlashFileType fileType;
}
