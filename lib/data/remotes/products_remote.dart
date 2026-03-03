import 'package:dartz/dartz.dart';
import 'package:mobile_app/data/api/end_points_constants.dart';
import 'package:mobile_app/data/entities/responses/products/products_response.dart';
import 'package:mobile_app/data/exceptions/data_exception.dart';
import 'package:mobile_app/data/implements/products_implement.dart';
import 'package:mobile_app/data/remotes/api_remote.dart';

class ProductsRemote extends ProductsImplement {
  @override
  Future<Either<DataException, ProductsResponse>> getCategories() async {
    final response = await ApiRemote.safeApiCall(
      url: EndPointsConstants.productsByCategory,
      method: HttpMethod.GET,
      fromMap: ProductsResponse.fromMap,
    );

    return response;
  }
}
