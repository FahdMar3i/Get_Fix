import 'package:animate_do/animate_do.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:get_fix/core/widgets/main_bottom_nav_bar.dart';
import 'package:get_fix/core/utils/styles/app_text_styles.dart';
import 'package:get_fix/features/chat/view_models/chat_cubit/chat_cubit.dart';
import '../widgets/technician_messages_screen_body.dart';

class TechnicianMessagesScreen extends StatelessWidget {
  const TechnicianMessagesScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (context) => ChatCubit(),
      child: Scaffold(
        backgroundColor: Colors.white,
        appBar: AppBar(
          elevation: 0,
          backgroundColor: Colors.white,
          title: ElasticIn(
            child: Text(
              "Messages",
              style: AppTextStyles.title24BlackBold.copyWith(fontSize: 22),
            ),
          ),
          centerTitle: true,
          actions: [
            IconButton(
              onPressed: () {},
              icon: const Icon(Icons.search, color: Colors.black),
            ),
            IconButton(
              onPressed: () {},
              icon: const Icon(Icons.more_vert, color: Colors.black),
            ),
          ],
        ),
        body: const TechnicianMessagesScreenBody(),
        bottomNavigationBar: const MainBottomNavBar(currentIndex: 1),
      ),
    );
  }
}
