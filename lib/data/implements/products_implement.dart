import 'package:dartz/dartz.dart';
import 'package:mobile_app/data/entities/responses/products/products_response.dart';
import 'package:mobile_app/data/exceptions/data_exception.dart';

abstract class ProductsImplement {
  Future<Either<DataException, ProductsResponse>> getCategories();
}
