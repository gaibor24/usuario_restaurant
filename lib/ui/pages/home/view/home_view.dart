import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:mobile_app/presentation/customs/buttons/custom_button.dart';
import 'package:mobile_app/ui/pages/home/cubit/home_cubit.dart';
import 'package:mobile_app/ui/pages/home/widgets/home_content.dart';
import 'package:mobile_app/ui/pages/staff/available_staff/view/available_staff_view.dart';
import 'package:mobile_app/ui/widgets/layouts/generic_layout.dart';

class HomeView extends StatelessWidget {
  const HomeView({super.key});

  @override
  Widget build(BuildContext context) {
    return GenericLayout(
      title: 'Historial de pedidos',
      body: BlocProvider(
        create: (context) =>
            HomeCubit(RepositoryProvider.of(context))..getOrders(),
        child: Stack(
          children: [
            HomeContent(),
            Positioned(
              bottom: 10,
              right: 30,
              left: 30,
              child: CustomButton(
                value: 'Generar nuevo pedido',
                onTap: () {
                  Navigator.push(
                    context,
                    MaterialPageRoute(
                      builder: (context) => AvailableStaffView(),
                    ),
                  );
                },
              ),
            ),
          ],
        ),
      ),
    );
  }
}
