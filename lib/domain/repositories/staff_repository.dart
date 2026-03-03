import 'package:dartz/dartz.dart';
import 'package:mobile_app/data/exceptions/data_exception.dart';
import 'package:mobile_app/data/remotes/staff_remote.dart';
import 'package:mobile_app/domain/modals/user/user_model.dart';

class StaffRepository {
  final _remote = StaffRemote();

  Future<Either<DataException, UserModel>> getStaff() async {
    final response = await _remote.getStaff();
    return response.fold((l) => Left(l), (r) => Right(UserModel.fromMap(r)));
  }
}
