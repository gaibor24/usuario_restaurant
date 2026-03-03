// ignore_for_file: use_build_context_synchronously

import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:mobile_app/domain/modals/products/product_entity_model.dart';

import '../../../../presentation/presentation.dart';
import '../../../cubit/generic_cubit.dart';

class CartItem extends StatelessWidget {
  const CartItem({super.key, required this.item});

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
              // Product image
              ClipRRect(
                borderRadius: BorderRadius.circular(8),
                child: item.imageUrl != null && item.imageUrl!.isNotEmpty
                    ? Image.network(
                        item.imageUrl!,
                        width: width * 0.25,
                        height: width * 0.25,
                        fit: BoxFit.cover,
                        errorBuilder: (context, error, stackTrace) {
                          return _buildPlaceholder(width);
                        },
                      )
                    : _buildPlaceholder(width),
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
                    Align(
                      alignment: Alignment.bottomRight,
                      child: Text(
                        StringsUtils.formatPrice(item.price),
                        style: TextsStyle(context).titleMedium,
                      ),
                    ),
                  ],
                ),
              ),
            ],
          ),

          Row(
            spacing: 10,
            crossAxisAlignment: CrossAxisAlignment.center,
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              CustomCard(
                width: 50,
                height: 50,
                borderRadius: 16,
                backgroundColor: Colors.white,
                shadowType: CardShadowType.low,
                child: Center(child: Icon(Icons.add)),
                onTap: () {
                  context.read<GenericCubit>().increaseQuantity(item.id).then((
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
              SizedBox(
                width: 80,
                child: Center(
                  child: Text(
                    item.quantity.toString(),
                    style: TextsStyle(context).bodyMedium,
                  ),
                ),
              ),
              CustomCard(
                width: 50,
                height: 50,
                borderRadius: 16,
                backgroundColor: Colors.redAccent.shade100,
                shadowType: CardShadowType.low,
                child: Center(child: Icon(Icons.remove, color: Colors.white)),
                onTap: () {
                  context.read<GenericCubit>().decreaseQuantity(item.id).then((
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
            ],
          ),
        ],
      ),
    );
  }

  Widget _buildPlaceholder(double width) {
    return Container(
      width: width * 0.25,
      height: width * 0.25,
      decoration: BoxDecoration(
        color: Colors.grey.shade200,
        borderRadius: BorderRadius.circular(8),
      ),
      child: Icon(Icons.restaurant, color: Colors.grey.shade400, size: 30),
    );
  }
}
