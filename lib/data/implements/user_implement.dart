import 'package:dartz/dartz.dart';
import 'package:mobile_app/data/data.dart';

import '../exceptions/data_exception.dart';

abstract class UserImplement {
  Future<Either<DataException, UserResponse>> getUser();
}
