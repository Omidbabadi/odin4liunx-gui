abstract class Odin {
  const Odin({
    required this.path,
    this.args,
    this.flashFilePath,
    this.devicePath,
  });
  final String path;
  final String? devicePath;
  final List<String>? flashFilePath;
  final List<String>? args;
}
