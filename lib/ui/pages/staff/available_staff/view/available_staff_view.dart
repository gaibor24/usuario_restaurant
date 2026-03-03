import 'package:flutter/material.dart';
import 'package:mobile_app/ui/widgets/layouts/generic_layout.dart';

import '../widgets/available_staff_content.dart';

class AvailableStaffView extends StatelessWidget {
  const AvailableStaffView({super.key});

  @override
  Widget build(BuildContext context) {
    return GenericLayout(body: AvailableStaffContent());
  }
}
