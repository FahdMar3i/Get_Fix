import 'package:flutter/material.dart';
import 'package:animate_do/animate_do.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:get_fix/core/utils/colors/app_colors.dart';
import 'package:get_fix/core/utils/sizes/sized_config.dart';
import 'package:get_fix/core/utils/styles/app_text_styles.dart';
import 'package:get_fix/features/chat/view_models/chat_cubit/chat_cubit.dart';
import 'package:get_fix/features/chat/view_models/chat_cubit/chat_state.dart';
import 'package:get_fix/features/chat/views/widgets/chat_room_item.dart';

class TechnicianMessagesScreenBody extends StatefulWidget {
  const TechnicianMessagesScreenBody({super.key});

  @override
  State<TechnicianMessagesScreenBody> createState() => _TechnicianMessagesScreenBodyState();
}

class _TechnicianMessagesScreenBodyState extends State<TechnicianMessagesScreenBody> {
  @override
  void initState() {
    super.initState();
    context.read<ChatCubit>().fetchUserChats();
  }

  @override
  Widget build(BuildContext context) {
    return BlocBuilder<ChatCubit, ChatState>(
      builder: (context, state) {
        if (state is ChatLoading) {
          return const Center(child: CircularProgressIndicator(color: AppColors.primary));
        } else if (state is ChatsListLoaded) {
          final chatRooms = state.rooms;
          if (chatRooms.isEmpty) {
            return Center(
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  FadeInDown(
                    child: Icon(Icons.chat_bubble_outline_rounded, 
                      size: 80, 
                      color: Colors.grey.withOpacity(0.3)
                    ),
                  ),
                  const SizedBox(height: 20),
                  FadeInUp(
                    child: Text(
                      "No messages with customers yet.",
                      style: AppTextStyles.title16Grey.copyWith(letterSpacing: 0.5),
                    ),
                  ),
                ],
              ),
            );
          }
          return RefreshIndicator(
            onRefresh: () => context.read<ChatCubit>().fetchUserChats(),
            color: AppColors.primary,
            child: ListView.separated(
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
            ),
          );
        } else if (state is ChatError) {
          return Center(
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                const Icon(Icons.error_outline_rounded, color: Colors.red, size: 40),
                const SizedBox(height: 12),
                Text(state.message, style: const TextStyle(color: Colors.red)),
              ],
            ),
          );
        }
        return const SizedBox.shrink();
      },
    );
  }
}
