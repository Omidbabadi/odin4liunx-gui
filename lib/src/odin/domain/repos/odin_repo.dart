import '../../../../core/common/entity/odin.dart';
import '../../../../core/utils/typedefs.dart';

abstract class OdinRepo {
  const OdinRepo();
  ResultFuture<Map<String,bool>> dependencyChecker();
  ResultFuture<Odin?> initOdin(String? path);
  ResultFuture<List<String>> listDevices(Odin odin);
}
