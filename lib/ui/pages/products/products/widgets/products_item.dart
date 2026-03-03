// ignore_for_file: use_build_context_synchronously

import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:mobile_app/domain/modals/products/product_entity_model.dart';
import 'package:mobile_app/presentation/customs/customs.dart';
import 'package:mobile_app/presentation/themes/themes.dart';
import 'package:mobile_app/presentation/utils/strings_utils.dart';
import 'package:mobile_app/ui/cubit/generic_cubit.dart';

class ProductsItem extends StatelessWidget {
  const ProductsItem({super.key, required this.item});

  final ProductEntityModel item;

  @override
  Widget build(BuildContext context) {
    final width = TextsStyle(context).width;

    return CustomCard(
      backgroundColor: Colors.white,
      margin: EdgeInsets.symmetric(
        horizontal: ThemeConstants.paddingHorizontal(context),
      ),
      padding: EdgeInsets.all(10),
      child: Column(
        spacing: 15,
        children: [
          Row(
            crossAxisAlignment: CrossAxisAlignment.start,
            spacing: 10,
            children: [
              CustomCard(
                width: width * 0.25,
                height: width * 0.25,
                backgroundColor: Colors.black,
              ),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Column(
                      spacing: 5,
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          item.name,
                          maxLines: 1,
                          overflow: TextOverflow.ellipsis,
                          style: TextsStyle(context).bodyLarge,
                        ),
                        Text(
                          item.description,
                          maxLines: 2,
                          overflow: TextOverflow.ellipsis,
                          style: TextsStyle(
                            context,
                          ).bodySmall.copyWith(color: Colors.grey),
                        ),
                      ],
                    ),
                  ],
                ),
              ),
            ],
          ),

          Row(
            spacing: 15,
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Expanded(
                child: CustomButton(
                  value:
                      'Agregar ${StringsUtils.formatPrice((item.price * item.quantity))}',
                  onTap: () {
                    context.read<GenericCubit>().addCart(item).then((
                      value,
                    ) async {
                      if (value.isNotEmpty) {
                        await ModalsUtils.genericModal(
                          context,
                          title: 'Ocurrio un problema',
                          showCancelButton: false,
                          subtitle: value,
                        );
                      }
                    });
                  },
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }
}
