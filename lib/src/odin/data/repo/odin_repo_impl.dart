import 'package:dartz/dartz.dart';
import 'package:myapp/core/common/entity/odin.dart';
import '../../../../core/errors/exceptions.dart';
import '../../../../core/errors/failures.dart';
import '../../../../core/utils/typedefs.dart';
import '../../domain/repos/odin_repo.dart';
import '../datasource/odin_datasrc.dart';

class OdinRepoImpl implements OdinRepo {
  const OdinRepoImpl(this._datasrc);
  final OdinDatasrc _datasrc;
  @override
  ResultFuture<Odin?> initOdin(String? path) async {
    try {
      final odin = await _datasrc.initOdin(path);
      if (odin == null) {
        throw BinaryException(message: 'Odin not found', statusCode: -1);
      }
      return Right(odin);
    } on BinaryException catch (e) {
      return Left(BinaryFailure.fromException(e));
    }
  }

  @override
  ResultFuture<List<String>> listDevices(Odin odin) async {
    try {
      final devices = await _datasrc.listDevices(odin.path);

      return Right(devices);
    } on BinaryException catch (e) {
      return Left(BinaryFailure.fromException(e));
    }
  }

  @override
  ResultFuture<Map<String, bool>> dependencyChecker() async {
    try {
      final Map<String, bool> checkResult = await _datasrc.dependecyChecker(
        
      );
      return Right(checkResult);
    } on BinaryException catch (e) {
      return Left(BinaryFailure.fromException(e));
    }
  }
}
