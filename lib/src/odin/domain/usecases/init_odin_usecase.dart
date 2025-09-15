import '../../../../core/common/entity/odin.dart';
import '../../../../core/usecase/usecase.dart';
import '../../../../core/utils/typedefs.dart';
import '../repos/odin_repo.dart';

class InitOdinUsecase extends UsecaseWithParams<Odin?,String?> {
  const InitOdinUsecase(this._repo);
  final OdinRepo _repo;

  @override
  ResultFuture<Odin?> call(String? path) => _repo.initOdin(path);
}
