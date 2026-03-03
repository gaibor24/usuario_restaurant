import 'package:dartz/dartz.dart';
import 'package:mobile_app/data/exceptions/data_exception.dart';
import 'package:mobile_app/data/remotes/products_remote.dart';
import 'package:mobile_app/domain/modals/products/products_model.dart';

class ProductsRepository {
  final _remote = ProductsRemote();

  Future<Either<DataException, ProductsModel>> getCategories() async {
    final response = await _remote.getCategories();

    return response.fold(
      (l) => Left(l),
      (r) => Right(ProductsModel.fromMap(r)),
    );
  }
}
