import '../../../../core/common/entity/odin.dart';
import '../../../../core/usecase/usecase.dart';
import '../../../../core/utils/typedefs.dart';
import '../repos/odin_repo.dart';

class ListDevicesUsecase extends UsecaseWithParams<List<String>, Odin> {
  const ListDevicesUsecase(this._repo);
  final OdinRepo _repo;

  @override
  ResultFuture<List<String>> call(Odin params) => _repo.listDevices(params);
}
