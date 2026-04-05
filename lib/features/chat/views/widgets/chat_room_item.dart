import 'package:flutter/material.dart';
import 'package:get_fix/core/helper/time_ago.dart';
import 'package:get_fix/core/utils/colors/app_colors.dart';
import 'package:get_fix/core/utils/styles/app_text_styles.dart';
import 'package:get_fix/core/app_route/route_names.dart';
import 'package:get_fix/features/chat/models/chat_room_model.dart';

class ChatRoomItem extends StatelessWidget {
  final ChatRoomModel chatRoom;

  const ChatRoomItem({super.key, required this.chatRoom});

  @override
  Widget build(BuildContext context) {
    String timeString = chatRoom.lastMessageTime;
    if (DateTime.tryParse(chatRoom.lastMessageTime) != null) {
      timeString = timeAgo(DateTime.parse(chatRoom.lastMessageTime));
    }

    final bool isImageMessage = chatRoom.lastMessage == '[Image]';

    return _AnimatedChatItem(
      child: GestureDetector(
        onTap: () {
          Navigator.pushNamed(
            context,
            RouteNames.chatDetailScreen,
            arguments: chatRoom,
          );
        },
        child: Container(
          padding: const EdgeInsets.all(12),
          decoration: BoxDecoration(
            color: Colors.white,
            borderRadius: BorderRadius.circular(20),
            boxShadow: [
              BoxShadow(
                color: Colors.black.withOpacity(0.04),
                blurRadius: 15,
                offset: const Offset(0, 8),
              ),
            ],
            border: Border.all(color: const Color(0xFFF1F5F9)),
          ),
          child: Row(
            children: [
              Stack(
                children: [
                  Container(
                    padding: const EdgeInsets.all(2),
                    decoration: BoxDecoration(
                      shape: BoxShape.circle,
                      border: Border.all(
                        color: chatRoom.unreadCount > 0 ? AppColors.primary : Colors.transparent,
                        width: 2,
                      ),
                    ),
                    child: CircleAvatar(
                      radius: 28,
                      backgroundColor: Colors.grey.shade200,
                      backgroundImage: chatRoom.participantImage.startsWith('assets') 
                        ? AssetImage(chatRoom.participantImage) 
                        : (chatRoom.participantImage.isNotEmpty 
                            ? NetworkImage(chatRoom.participantImage) 
                            : null) as ImageProvider?,
                      child: chatRoom.participantImage.isEmpty
                          ? const Icon(Icons.person, color: Colors.grey)
                          : null,
                    ),
                  ),
                  if (chatRoom.isOnline)
                    Positioned(
                      right: 4,
                      bottom: 4,
                      child: Container(
                        width: 14,
                        height: 14,
                        decoration: BoxDecoration(
                          color: const Color(0xFF22C55E),
                          shape: BoxShape.circle,
                          border: Border.all(color: Colors.white, width: 2),
                        ),
                      ),
                    ),
                ],
              ),
              const SizedBox(width: 16),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        Text(
                          chatRoom.participantName,
                          style: AppTextStyles.title16BlackBold.copyWith(fontSize: 16),
                        ),
                        Text(
                          timeString,
                          style: AppTextStyles.title16Grey.copyWith(
                            fontSize: 12,
                            color: chatRoom.unreadCount > 0 ? AppColors.primary : const Color(0xFF94A3B8),
                            fontWeight: chatRoom.unreadCount > 0 ? FontWeight.bold : FontWeight.normal,
                          ),
                        ),
                      ],
                    ),
                    const SizedBox(height: 6),
                    Row(
                      children: [
                        Expanded(
                          child: Row(
                            children: [
                              if (isImageMessage)
                                const Padding(
                                  padding: EdgeInsets.only(right: 6.0),
                                  child: Icon(Icons.image, size: 16, color: Color(0xFF94A3B8)),
                                ),
                              Expanded(
                                child: Text(
                                  isImageMessage ? "Photo" : chatRoom.lastMessage,
                                  maxLines: 1,
                                  overflow: TextOverflow.ellipsis,
                                  style: AppTextStyles.title16Grey.copyWith(
                                    fontSize: 14,
                                    color: chatRoom.unreadCount > 0 ? Colors.black87 : const Color(0xFF64748B),
                                    fontWeight: chatRoom.unreadCount > 0 ? FontWeight.w500 : FontWeight.normal,
                                    fontStyle: isImageMessage ? FontStyle.italic : FontStyle.normal,
                                  ),
                                ),
                              ),
                            ],
                          ),
                        ),
                        if (chatRoom.unreadCount > 0)
                          Container(
                            padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
                            decoration: BoxDecoration(
                              color: AppColors.primary,
                              borderRadius: BorderRadius.circular(10),
                              boxShadow: [
                                BoxShadow(
                                  color: AppColors.primary.withOpacity(0.3),
                                  blurRadius: 8,
                                  offset: const Offset(0, 2),
                                ),
                              ],
                            ),
                            child: Text(
                              chatRoom.unreadCount.toString(),
                              style: const TextStyle(
                                fontSize: 10,
                                fontWeight: FontWeight.bold,
                                color: Colors.black,
                              ),
                            ),
                          ),
                      ],
                    ),
                  ],
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

class _AnimatedChatItem extends StatefulWidget {
  final Widget child;
  const _AnimatedChatItem({required this.child});

  @override
  State<_AnimatedChatItem> createState() => _AnimatedChatItemState();
}

class _AnimatedChatItemState extends State<_AnimatedChatItem> with SingleTickerProviderStateMixin {
  late AnimationController _controller;
  late Animation<double> _scaleAnimation;

  @override
  void initState() {
    super.initState();
    _controller = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 100),
    );
    _scaleAnimation = Tween<double>(begin: 1.0, end: 0.96).animate(
      CurvedAnimation(parent: _controller, curve: Curves.easeInOut),
    );
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onPanDown: (_) => _controller.forward(),
      onPanCancel: () => _controller.reverse(),
      onPanEnd: (_) => _controller.reverse(),
      child: ScaleTransition(
        scale: _scaleAnimation,
        child: widget.child,
      ),
    );
  }
}
