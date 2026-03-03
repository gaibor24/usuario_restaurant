import 'package:equatable/equatable.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:mobile_app/data/data.dart';
import 'package:mobile_app/domain/modals/products/product_category_entity_model.dart';
import 'package:mobile_app/domain/modals/products/product_entity_model.dart';
import 'package:mobile_app/domain/modals/user/user_entity_model.dart';
import 'package:mobile_app/domain/repositories/orders_repository.dart';
import 'package:mobile_app/domain/repositories/products_repository.dart';
import 'package:mobile_app/domain/repositories/staff_repository.dart';
import 'package:mobile_app/domain/repositories/user_repository.dart';
import 'package:mobile_app/presentation/presentation.dart';

part 'generic_state.dart';

class GenericCubit extends Cubit<GenericState> {
  GenericCubit(
    this.staffRepository,
    this.productsRepository,
    this.ordersRepository,
    this.userRepository,
  ) : super(GenericState());

  final UserRepository userRepository;
  final StaffRepository staffRepository;
  final ProductsRepository productsRepository;
  final OrdersRepository ordersRepository;

  void getToken() async {
    emit(const GenericState());

    final userId = await TokenRepository().getAccessToken();

    if (userId.isNotEmpty) {
      await Future.delayed(const Duration(seconds: 3));
      emit(state.copyWith(tokenStatus: TokenStatus.tokenExists));
    } else {
      await Future.delayed(const Duration(seconds: 3));
      emit(state.copyWith(tokenStatus: TokenStatus.noTokenExists));
    }
  }

  Future<void> selectedStaff(UserEntityModel user) async {
    emit(state.copyWith(userSelected: user));
  }

  Future<bool> getProfile() async {
    final response = await userRepository.getUser();
    return response.fold((l) => false, (r) {
      emit(state.copyWith(user: r.user));
      return true;
    });
  }

  void getStaff() async {
    emit(state.copyWith(staffStatus: StatusPage.loading));

    await Future.delayed(const Duration(seconds: 2));

    final response = await staffRepository.getStaff();

    response.fold(
      (l) {
        emit(state.copyWith(staffStatus: StatusPage.error));
      },
      (r) {
        emit(state.copyWith(staffStatus: StatusPage.complete, staff: r.staff));
      },
    );
  }

  void getCategories() async {
    emit(state.copyWith(categoriesStatus: StatusPage.loading));

    await Future.delayed(const Duration(seconds: 2));

    final response = await productsRepository.getCategories();

    response.fold(
      (l) {
        emit(state.copyWith(categoriesStatus: StatusPage.error));
      },
      (r) {
        emit(
          state.copyWith(
            categoriesStatus: StatusPage.complete,
            categories: r.categories,
          ),
        );
      },
    );
  }

  Future<String> addCart(ProductEntityModel item) async {
    try {
      final exists = state.cart.any((cartItem) => cartItem.id == item.id);

      if (exists) {
        return 'El producto ya está en el carrito';
      }

      final cart = [item, ...state.cart];
      emit(state.copyWith(cart: cart));

      return '';
    } catch (e) {
      return 'Ocurrió un error al agregar el producto';
    }
  }

  Future<String> increaseQuantity(String productId) async {
    try {
      final cart = state.cart.map((item) {
        if (item.id == productId) {
          return item.copyWith(quantity: item.quantity + 1);
        }
        return item;
      }).toList();

      emit(state.copyWith(cart: cart));
      return '';
    } catch (e) {
      return 'Ocurrió un error al aumentar la cantidad';
    }
  }

  Future<String> decreaseQuantity(String productId) async {
    try {
      final cart = state.cart.map((item) {
        if (item.id == productId && item.quantity > 1) {
          return item.copyWith(quantity: item.quantity - 1);
        }
        return item;
      }).toList();

      emit(state.copyWith(cart: cart));
      return '';
    } catch (e) {
      return 'Ocurrió un error al disminuir la cantidad';
    }
  }

  void confirmOrder() async {
    emit(state.copyWith(confirmOrderStatus: StatusPage.loading));

    final response = await ordersRepository.confirmOrder(
      user: state.userSelected!,
      products: state.cart,
      table: '1',
      comment: 'Comentario',
    );

    response.fold(
      (l) {
        emit(
          state.copyWith(
            confirmOrderStatus: StatusPage.error,
            confirmOrderTextError: l.message,
          ),
        );
      },
      (r) {
        getCategories();
        emit(state.copyWith(confirmOrderStatus: StatusPage.complete, cart: []));
      },
    );
  }
}
