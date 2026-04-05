import 'package:flutter/material.dart';
import 'package:get_fix/core/widgets/custom_app_bar.dart';
import '../widgets/select_role_screen_body.dart';

class SelectRoleScreen extends StatelessWidget {
  const SelectRoleScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return const Scaffold(
      appBar: CustomAppBar(shopName: "GetFix"),
      body: SelectRoleScreenBody(),
    );
  }
}
