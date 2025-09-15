import 'package:myapp/core/utils/typedefs.dart';

import '../../../../core/usecase/usecase.dart';
import '../repos/odin_repo.dart';

class DependencyCheck extends UsecaseWithOutParams<Map<String, bool>> {
  const DependencyCheck(this._repo);
  final OdinRepo _repo;

  @override
  ResultFuture<Map<String, bool>> call() => _repo.dependencyChecker();
}
