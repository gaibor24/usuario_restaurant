import 'package:dartz/dartz.dart';
import 'package:mobile_app/data/data.dart';
import 'package:mobile_app/data/exceptions/data_exception.dart';

abstract class StaffImplement {
  Future<Either<DataException, UserResponse>> getStaff();
}
