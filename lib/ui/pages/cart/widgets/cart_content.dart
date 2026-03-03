import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:mobile_app/presentation/presentation.dart';
import 'package:mobile_app/ui/cubit/generic_cubit.dart';

import 'cart_item.dart';

class CartContent extends StatelessWidget {
  const CartContent({super.key});

  double _calculateTotal(List cart) {
    return cart.fold(0.0, (sum, item) => sum + (item.price * item.quantity));
  }

  @override
  Widget build(BuildContext context) {
    final size = MediaQuery.of(context).size;
    final cubit = context.read<GenericCubit>();

    return BlocBuilder<GenericCubit, GenericState>(
      builder: (context, state) {
        final total = _calculateTotal(state.cart);

        return Column(
          children: [
            // Cart items list
            Expanded(
              child: state.cart.isEmpty
                  ? _buildEmptyCart(context)
                  : ListView.separated(
                      itemCount: state.cart.length,
                      padding: EdgeInsets.symmetric(vertical: 20),
                      separatorBuilder: (context, index) => Padding(
                        padding: EdgeInsets.symmetric(
                          vertical: 10,
                          horizontal: ThemeConstants.paddingHorizontal(context),
                        ),
                        child: Divider(),
                      ),
                      itemBuilder: (context, index) {
                        return CartItem(item: state.cart[index]);
                      },
                    ),
            ),

            // Order summary and confirm button
            if (state.cart.isNotEmpty)
              Container(
                padding: EdgeInsets.all(
                  ThemeConstants.paddingHorizontal(context),
                ),
                decoration: BoxDecoration(
                  color: Colors.white,
                  boxShadow: [
                    BoxShadow(
                      color: Colors.black.withValues(alpha: 0.1),
                      blurRadius: 10,
                      offset: Offset(0, -5),
                    ),
                  ],
                ),
                child: SafeArea(
                  child: Column(
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      // Subtotal row
                      Row(
                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        children: [
                          Text(
                            'Subtotal',
                            style: TextsStyle(
                              context,
                            ).bodyMedium.copyWith(color: Colors.grey),
                          ),
                          Text(
                            StringsUtils.formatPrice(total),
                            style: TextsStyle(context).bodyMedium,
                          ),
                        ],
                      ),
                      SizedBox(height: 8),

                      // Service fee row
                      Row(
                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        children: [
                          Text(
                            'Cobro por servicio',
                            style: TextsStyle(
                              context,
                            ).bodyMedium.copyWith(color: Colors.grey),
                          ),
                          Text(
                            StringsUtils.formatPrice(0),
                            style: TextsStyle(context).bodyMedium,
                          ),
                        ],
                      ),

                      SizedBox(height: 12),
                      Divider(),
                      SizedBox(height: 12),

                      // Total row
                      Row(
                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        children: [
                          Text(
                            'Total',
                            style: TextsStyle(
                              context,
                            ).titleMedium.copyWith(fontWeight: FontWeight.bold),
                          ),
                          Text(
                            StringsUtils.formatPrice(total),
                            style: TextsStyle(context).titleMedium.copyWith(
                              fontWeight: FontWeight.bold,
                              color: AppColors.primary,
                            ),
                          ),
                        ],
                      ),

                      SizedBox(height: 16),

                      // Confirm button
                      CustomCard(
                        width: size.width,
                        borderRadius: 12,
                        height: 55,
                        backgroundColor: AppColors.primary,
                        onTap: () async {
                          await ModalsUtils.genericModal(
                            context,
                            title: 'Confirmar pedido',
                            subtitle:
                                'Revisa los platillos seleccionados antes de enviar tu pedido a cocina',
                            onAccept: cubit.confirmOrder,
                          );
                        },
                        child: Center(
                          child: Row(
                            mainAxisAlignment: MainAxisAlignment.center,
                            children: [
                              Icon(
                                Icons.check_circle_outline,
                                color: Colors.white,
                                size: 20,
                              ),
                              SizedBox(width: 8),
                              Text(
                                'Confirmar pedido',
                                textAlign: TextAlign.center,
                                style: TextsStyle(context).button,
                              ),
                            ],
                          ),
                        ),
                      ),
                    ],
                  ),
                ),
              ),
          ],
        );
      },
    );
  }

  Widget _buildEmptyCart(BuildContext context) {
    return Center(
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Icon(
            Icons.shopping_cart_outlined,
            size: 80,
            color: Colors.grey.shade300,
          ),
          SizedBox(height: 16),
          Text(
            'Tu carrito está vacío',
            style: TextsStyle(context).titleMedium.copyWith(color: Colors.grey),
          ),
          SizedBox(height: 8),
          Text(
            'Agrega productos para comenzar',
            style: TextsStyle(
              context,
            ).bodyMedium.copyWith(color: Colors.grey.shade400),
          ),
        ],
      ),
    );
  }
}
