import '../../../../core/common/entity/odin.dart';

class OdinModel extends Odin {
  OdinModel({
    required super.path,
    super.args,
    super.devicePath,
    super.flashFilePath,
  });

  OdinModel copyWith({
    String? path,
    List<String>? args,
    String? devicePath,
    List<String>? flashFilePath,
  }) {
    return OdinModel(
      path: path ?? this.path,
      args: args ?? this.args,
      devicePath: devicePath ?? this.devicePath,
      flashFilePath: flashFilePath ?? this.flashFilePath,
    );
  }
}
