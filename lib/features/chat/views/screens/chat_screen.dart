import 'package:flutter/material.dart';
import 'package:animate_do/animate_do.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:get_fix/core/utils/colors/app_colors.dart';
import 'package:get_fix/core/utils/sizes/sized_config.dart';
import 'package:get_fix/core/utils/styles/app_text_styles.dart';
import 'package:get_fix/core/widgets/main_bottom_nav_bar.dart';
import 'package:get_fix/features/chat/view_models/chat_cubit/chat_cubit.dart';
import 'package:get_fix/features/chat/view_models/chat_cubit/chat_state.dart';
import 'package:get_fix/features/chat/views/widgets/chat_room_item.dart';

class ChatScreen extends StatefulWidget {
  final bool showBottomNav;
  const ChatScreen({super.key, this.showBottomNav = true});

  @override
  State<ChatScreen> createState() => _ChatScreenState();
}

class _ChatScreenState extends State<ChatScreen> {
  @override
  void initState() {
    super.initState();
    context.read<ChatCubit>().fetchUserChats();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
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
      floatingActionButton: ZoomIn(
        delay: const Duration(milliseconds: 800),
        child: FloatingActionButton(
          onPressed: () {},
          backgroundColor: AppColors.primary,
          child: const Icon(Icons.edit_note_rounded, color: Colors.black, size: 28),
        ),
      ),
      body: BlocBuilder<ChatCubit, ChatState>(
        builder: (context, state) {
          if (state is ChatLoading) {
            return const Center(child: CircularProgressIndicator(color: AppColors.primary));
          } else if (state is ChatsListLoaded) {
            final chatRooms = state.rooms;
            if (chatRooms.isEmpty) {
              return Center(
                child: Text(
                  "No messages yet.",
                  style: AppTextStyles.title16BlackBold.copyWith(color: Colors.grey),
                ),
              );
            }
            return ListView.separated(
              padding: EdgeInsets.symmetric(
                horizontal: SizeConfig.width * 0.05,
                vertical: 20,
              ),
              itemCount: chatRooms.length,
              separatorBuilder: (context, index) => const SizedBox(height: 16),
              itemBuilder: (context, index) {
                return FadeInUp(
                  duration: Duration(milliseconds: 300 + (index * 100)),
                  child: ChatRoomItem(chatRoom: chatRooms[index]),
                );
              },
            );
          } else if (state is ChatError) {
            return Center(child: Text(state.message, style: const TextStyle(color: Colors.red)));
          }
          return const SizedBox.shrink();
        },
      ),
      bottomNavigationBar: widget.showBottomNav 
          ? const MainBottomNavBar(currentIndex: 1) 
          : null,
    );
  }
}
