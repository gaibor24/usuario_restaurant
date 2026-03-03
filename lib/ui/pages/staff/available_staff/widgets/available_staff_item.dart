import 'package:flutter/material.dart';
import 'package:mobile_app/domain/modals/user/user_entity_model.dart';
import 'package:mobile_app/presentation/presentation.dart';

class AvailableStaffItem extends StatelessWidget {
  const AvailableStaffItem({super.key, required this.item});

  final UserEntityModel item;

  @override
  Widget build(BuildContext context) {
    final style = TextsStyle(context);

    return Column(
      spacing: 10,
      children: [
        Expanded(
          child: LayoutBuilder(
            builder: (context, constraints) {
              return CustomCard(
                backgroundColor: Colors.black,
                height: constraints.maxHeight,
                width: constraints.maxHeight,
              );
            },
          ),
        ),
        Text('${item.firstName} ${item.lastName}', style: style.bodyLarge),
      ],
    );
  }
}
