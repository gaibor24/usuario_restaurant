import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:mobile_app/presentation/presentation.dart';
import 'package:mobile_app/ui/core/routes/app_router_name.dart';
import 'package:mobile_app/ui/cubit/generic_cubit.dart';
import 'package:mobile_app/ui/pages/staff/available_staff/widgets/available_staff_item.dart';

class AvailableStaffContent extends StatefulWidget {
  const AvailableStaffContent({super.key});

  @override
  State<AvailableStaffContent> createState() => _AvailableStaffContentState();
}

class _AvailableStaffContentState extends State<AvailableStaffContent> {
  late PageController pageController;
  int currentIndex = 0;

  @override
  void initState() {
    super.initState();
    pageController = PageController();
  }

  @override
  Widget build(BuildContext context) {
    final size = MediaQuery.of(context).size;
    final style = TextsStyle(context);
    final cubit = context.read<GenericCubit>();

    return BlocBuilder<GenericCubit, GenericState>(
      builder: (context, state) {
        return Column(
          spacing: 40,
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Column(
              spacing: 7,
              children: [
                Text('Personal disponible', style: style.titleMedium),
                Text(
                  'Escoge al mesero de tu preferencia',
                  style: style.bodyMedium.copyWith(color: Colors.grey),
                ),
              ],
            ),

            SizedBox(
              width: size.width,
              height: size.width * 0.6,
              child: Stack(
                alignment: Alignment.center,
                children: [
                  PageView.builder(
                    controller: pageController,
                    itemCount: state.staff.length,
                    onPageChanged: (index) {
                      setState(() => currentIndex = index);
                    },
                    itemBuilder: (_, index) {
                      return AvailableStaffItem(item: state.staff[index]);
                    },
                  ),

                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      IconButton(
                        onPressed: () {
                          pageController.previousPage(
                            duration: Duration(milliseconds: 200),
                            curve: Curves.easeInOut,
                          );
                        },
                        icon: const Icon(Icons.arrow_back_ios_new_rounded),
                      ),
                      IconButton(
                        onPressed: () {
                          pageController.nextPage(
                            duration: Duration(milliseconds: 200),
                            curve: Curves.easeInOut,
                          );
                        },
                        icon: const Icon(Icons.arrow_forward_ios_rounded),
                      ),
                    ],
                  ),
                ],
              ),
            ),

            CustomButton(
              width: size.width * 0.7,
              value: 'Aceptar',
              onTap: () async {
                final selectedUser = state.staff[currentIndex];

                await ModalsUtils.genericModal(
                  context,
                  title: 'Confirmar personal',
                  subtitle:
                      '¿Estás seguro de seleccionar a este mesero? Una vez confirmado, no podrás cambiarlo para la entrega de tu pedido',
                  valueAccept: 'Continuar',
                  onAccept: () async {
                    await cubit.selectedStaff(selectedUser).then((value) {
                      Navigator.pushNamedAndRemoveUntil(
                        context,
                        AppRouterName.products,
                        (_) => false,
                      );
                    });
                  },
                );
              },
            ),
          ],
        );
      },
    );
  }
}
