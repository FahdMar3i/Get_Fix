import 'package:flutter/material.dart';
import 'package:animate_do/animate_do.dart';
import 'package:get_fix/core/utils/colors/app_colors.dart';
import 'package:get_fix/core/utils/styles/app_text_styles.dart';
import 'package:get_fix/features/chat/models/chat_room_model.dart';
import 'package:get_fix/features/chat/views/widgets/message_bubble.dart';

import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:get_fix/features/chat/view_models/chat_cubit/chat_cubit.dart';
import 'package:get_fix/features/chat/view_models/chat_cubit/chat_state.dart';

class ChatDetailScreen extends StatefulWidget {
  final ChatRoomModel chatRoom;

  const ChatDetailScreen({super.key, required this.chatRoom});

  @override
  State<ChatDetailScreen> createState() => _ChatDetailScreenState();
}

class _ChatDetailScreenState extends State<ChatDetailScreen> {
  final TextEditingController _messageController = TextEditingController();
  final ScrollController _scrollController = ScrollController();

  @override
  void initState() {
    super.initState();
    context.read<ChatCubit>().listenToMessages(widget.chatRoom.id);
  }

  @override
  void dispose() {
    _messageController.dispose();
    _scrollController.dispose();
    super.dispose();
  }

  void _scrollToBottom() {
    if (_scrollController.hasClients) {
      _scrollController.animateTo(
        0.0,
        duration: const Duration(milliseconds: 300),
        curve: Curves.easeOut,
      );
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFF8FAFC),
      appBar: _buildAppBar(),
      body: Column(
        children: [
          Expanded(
            child: BlocBuilder<ChatCubit, ChatState>(
              builder: (context, state) {
                if (state is ChatLoading) {
                  return const Center(child: CircularProgressIndicator());
                } else if (state is ChatMessagesLoaded) {
                  final messages = state.messages;
                  WidgetsBinding.instance.addPostFrameCallback((_) => _scrollToBottom());

                  return ListView.builder(
                    controller: _scrollController,
                    reverse: true,
                    padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 20),
                    itemCount: messages.isEmpty ? 1 : messages.length + 1,
                    itemBuilder: (context, index) {
                      if (index == messages.length) return _buildDateBreaker();
                      if (messages.isEmpty) return const SizedBox.shrink();

                      // With reverse: true, index 0 is the newest message
                      // But the list is usually ordered ascending in the DB
                      // So we reverse the mapping in Cubit or handle here.
                      // Let's assume Cubit sends them in a way order is correct.
                      final msgIndex = index;

                      return FadeInUp(
                        duration: const Duration(milliseconds: 400),
                        child: Padding(
                          padding: const EdgeInsets.only(bottom: 16.0),
                          child: MessageBubble(
                            message: messages[msgIndex],
                            imageUrl: messages[msgIndex].isMe 
                                ? widget.chatRoom.myImage 
                                : widget.chatRoom.participantImage,
                            showImage: true, 
                          ),
                        ),
                      );
                    },
                  );
                } else if (state is ChatError) {
                  return Center(child: Text(state.message));
                }
                return const Center(child: Text("No messages yet."));
              },
            ),
          ),
          _buildArrivalBanner(),
          _buildMessageInput(),
        ],
      ),
    );
  }

  PreferredSizeWidget _buildAppBar() {
    return AppBar(
      elevation: 0,
      backgroundColor: Colors.white,
      leading: IconButton(
        icon: const Icon(Icons.arrow_back_ios_new, color: Colors.black, size: 20),
        onPressed: () => Navigator.pop(context),
      ),
      title: Row(
        children: [
          Stack(
            children: [
              CircleAvatar(
                radius: 18,
                backgroundColor: Colors.grey.shade200,
                backgroundImage: widget.chatRoom.participantImage.startsWith('assets') 
                    ? AssetImage(widget.chatRoom.participantImage) 
                    : (widget.chatRoom.participantImage.isNotEmpty 
                        ? NetworkImage(widget.chatRoom.participantImage) 
                        : null) as ImageProvider?,
                child: widget.chatRoom.participantImage.isEmpty
                    ? const Icon(Icons.person, color: Colors.grey, size: 20)
                    : null,
              ),
              if (widget.chatRoom.isOnline)
                Positioned(
                  right: 0,
                  bottom: 0,
                  child: Container(
                    width: 10,
                    height: 10,
                    decoration: BoxDecoration(
                      color: const Color(0xFF22C55E),
                      shape: BoxShape.circle,
                      border: Border.all(color: Colors.white, width: 2),
                    ),
                  ),
                ),
            ],
          ),
          const SizedBox(width: 8),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              mainAxisSize: MainAxisSize.min,
              children: [
                Text(
                  widget.chatRoom.participantName,
                  style: AppTextStyles.title16BlackBold.copyWith(fontSize: 14),
                ),
                Text(
                  widget.chatRoom.isOnline ? "Online" : "Away",
                  style: AppTextStyles.title14Grey.copyWith(
                    fontSize: 11,
                    color: widget.chatRoom.isOnline ? const Color(0xFF22C55E) : const Color(0xFF94A3B8),
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
      actions: [
        IconButton(
          onPressed: () {},
          icon: const Icon(Icons.phone_outlined, color: Colors.black),
        ),
        IconButton(
          onPressed: () {},
          icon: const Icon(Icons.more_vert, color: Colors.black),
        ),
      ],
    );
  }

  Widget _buildDateBreaker() {
    return FadeInDown(
      duration: const Duration(milliseconds: 600),
      child: Padding(
        padding: const EdgeInsets.only(bottom: 24.0, top: 4.0),
        child: Center(
          child: Container(
            padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 6),
            decoration: BoxDecoration(
              color: const Color(0xFFE2E8F0),
              borderRadius: BorderRadius.circular(20),
            ),
            child: Text(
              "TODAY",
              style: AppTextStyles.title14Black.copyWith(
                fontSize: 11,
                fontWeight: FontWeight.bold,
                color: const Color(0xFF475569),
                letterSpacing: 0.5,
              ),
            ),
          ),
        ),
      ),
    );
  }

  Widget _buildMessageInput() {
    return SlideInUp(
      duration: const Duration(milliseconds: 600),
      child: Container(
        padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
        decoration: BoxDecoration(
          color: Colors.white,
          border: Border(
            top: BorderSide(color: const Color(0xFFE2E8F0).withOpacity(0.5)),
          ),
        ),
        child: SafeArea(
          child: Row(
            children: [
              FadeIn(
                delay: const Duration(milliseconds: 300),
                child: Container(
                  height: 48,
                  width: 48,
                  decoration: const BoxDecoration(
                    color: Color(0xFFF1F5F9),
                    shape: BoxShape.circle,
                  ),
                  child: IconButton(
                    onPressed: () {},
                    icon: const Icon(Icons.add, color: Color(0xFF0F172A), size: 24),
                  ),
                ),
              ),
              const SizedBox(width: 12),
              Expanded(
                child: ZoomIn(
                  delay: const Duration(milliseconds: 400),
                  child: Container(
                    height: 48,
                    padding: const EdgeInsets.symmetric(horizontal: 16),
                    decoration: BoxDecoration(
                      color: const Color(0xFFF1F5F9),
                      borderRadius: BorderRadius.circular(24),
                    ),
                    child: Row(
                      children: [
                        Expanded(
                          child: TextField(
                            controller: _messageController,
                            decoration: const InputDecoration(
                              hintText: "Type a message...",
                              border: InputBorder.none,
                              hintStyle: TextStyle(
                                color: Color(0xFF64748B),
                                fontSize: 15,
                              ),
                            ),
                            onSubmitted: (_) => _handleSendAction(),
                          ),
                        ),
                        IconButton(
                          padding: EdgeInsets.zero,
                          constraints: const BoxConstraints(),
                          icon: const Icon(
                            Icons.image_outlined,
                            color: Color(0xFF64748B),
                            size: 24,
                          ),
                          onPressed: () {
                            context.read<ChatCubit>().sendImageMessage(widget.chatRoom.id);
                          },
                        ),
                      ],
                    ),
                  ),
                ),
              ),
              const SizedBox(width: 12),
              ElasticIn(
                delay: const Duration(milliseconds: 500),
                child: Container(
                  height: 48,
                  width: 48,
                  decoration: const BoxDecoration(
                    color: AppColors.primary,
                    shape: BoxShape.circle,
                  ),
                  child: IconButton(
                    onPressed: _handleSendAction,
                    icon: const Icon(
                      Icons.send_rounded,
                      color: Colors.black,
                      size: 24,
                    ),
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  void _handleSendAction() {
    if (_messageController.text.trim().isNotEmpty) {
      context.read<ChatCubit>().sendMessage(
        widget.chatRoom.id,
        _messageController.text.trim(),
      );
      _messageController.clear();
      _scrollToBottom();
    }
  }

  Widget _buildArrivalBanner() {
    return Container(
      margin: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
      padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
      decoration: BoxDecoration(
        color: const Color(0xFFFEF9C3), // Light yellow
        borderRadius: BorderRadius.circular(12),
        border: Border.all(color: Colors.amber.withOpacity(0.3)),
      ),
      child: Row(
        children: [
          Container(
            padding: const EdgeInsets.all(8),
            decoration: BoxDecoration(
              color: Colors.white,
              borderRadius: BorderRadius.circular(8),
            ),
            child: const Icon(Icons.local_shipping_rounded, color: AppColors.primary, size: 20),
          ),
          const SizedBox(width: 12),
          const Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  "Technician is arriving now",
                  style: TextStyle(
                    color: Color(0xFF854D0E),
                    fontWeight: FontWeight.bold,
                    fontSize: 13,
                  ),
                ),
                Text(
                  "Be ready at your location",
                  style: TextStyle(
                    color: Color(0xFF854D0E),
                    fontSize: 11,
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
