import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:mobile_app/presentation/customs/customs.dart';
import 'package:mobile_app/ui/core/routes/app_router_name.dart';
import 'package:mobile_app/ui/cubit/generic_cubit.dart';
import 'package:mobile_app/ui/utils/response_utils.dart';
import 'package:mobile_app/ui/widgets/layouts/generic_layout.dart';

import '../widgets/cart_content.dart';

class CartView extends StatelessWidget {
  const CartView({super.key});

  @override
  Widget build(BuildContext context) {
    return GenericLayout(
      title: 'Mi Pedido',
      body: BlocListener<GenericCubit, GenericState>(
        listenWhen: (previous, current) =>
            previous.confirmOrderStatus != current.confirmOrderStatus,
        listener: (context, state) async {
          await ResponseUtils.response(
            context,
            status: state.confirmOrderStatus,
            textError: state.confirmOrderTextError,
            onComplete: () async {
              await ModalsUtils.genericModal(
                context,
                title: '¡Pedido confirmado!',
                subtitle: 'En un momento su pedido estara listo, ¡Gracias!',
                showCancelButton: false,
                onAccept: () async {
                  Navigator.pushNamedAndRemoveUntil(
                    context,
                    AppRouterName.home,
                    (_) => false,
                  );
                },
              );
            },
          );
        },
        child: CartContent(),
      ),
    );
  }
}
