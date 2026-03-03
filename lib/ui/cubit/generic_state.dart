// ignore_for_file: public_member_api_docs, sort_constructors_first
part of 'generic_cubit.dart';

enum TokenStatus { initial, noTokenExists, tokenExists, tokenLogout }

class GenericState extends Equatable {
  const GenericState({
    this.tokenStatus = TokenStatus.initial,
    this.user,

    this.staff = const [],
    this.staffStatus = StatusPage.initial,
    this.userSelected,

    // Products
    this.categories = const [],
    this.categoriesStatus = StatusPage.initial,

    // Cart
    this.cart = const [],
    this.cartStatus = StatusPage.initial,

    // Orders
    this.confirmOrderStatus = StatusPage.initial,
    this.confirmOrderTextError = '',
  });

  final TokenStatus tokenStatus;
  final UserEntityModel? user;

  final StatusPage staffStatus;
  final List<UserEntityModel> staff;
  final UserEntityModel? userSelected;

  final StatusPage categoriesStatus;
  final List<ProductCategoryEntityModel> categories;

  final StatusPage cartStatus;
  final List<ProductEntityModel> cart;

  // Orders
  final StatusPage confirmOrderStatus;
  final String confirmOrderTextError;

  @override
  List<Object?> get props => [
    tokenStatus,
    user,

    staffStatus,
    staff,
    categoriesStatus,
    categories,
    cartStatus,
    cart,
    userSelected,

    // Orders
    confirmOrderStatus,
    confirmOrderTextError,
  ];

  GenericState copyWith({
    TokenStatus? tokenStatus,
    UserEntityModel? user,
    StatusPage? staffStatus,
    List<UserEntityModel>? staff,
    UserEntityModel? userSelected,
    StatusPage? categoriesStatus,
    List<ProductCategoryEntityModel>? categories,
    StatusPage? cartStatus,
    List<ProductEntityModel>? cart,
    StatusPage? confirmOrderStatus,
    String? confirmOrderTextError,
  }) {
    return GenericState(
      tokenStatus: tokenStatus ?? this.tokenStatus,
      user: user ?? this.user,
      staffStatus: staffStatus ?? this.staffStatus,
      staff: staff ?? this.staff,
      userSelected: userSelected ?? this.userSelected,
      categoriesStatus: categoriesStatus ?? this.categoriesStatus,
      categories: categories ?? this.categories,
      cartStatus: cartStatus ?? this.cartStatus,
      cart: cart ?? this.cart,
      confirmOrderStatus: confirmOrderStatus ?? this.confirmOrderStatus,
      confirmOrderTextError:
          confirmOrderTextError ?? this.confirmOrderTextError,
    );
  }
}
