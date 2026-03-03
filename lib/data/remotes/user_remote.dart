import 'package:dartz/dartz.dart';
import 'package:mobile_app/data/api/end_points_constants.dart';
import 'package:mobile_app/data/entities/responses/user/user_response.dart';
import 'package:mobile_app/data/exceptions/data_exception.dart';
import 'package:mobile_app/data/implements/user_implement.dart';
import 'package:mobile_app/data/remotes/api_remote.dart';

class UserRemote extends UserImplement {
  @override
  Future<Either<DataException, UserResponse>> getUser() async {
    final response = await ApiRemote.safeApiCall(
      url: EndPointsConstants.user,
      method: HttpMethod.GET,
      fromMap: UserResponse.fromMap,
    );

    return response;
  }
}
