import 'package:flutter/material.dart';
import 'package:get_fix/core/utils/assets/images/app_images.dart';
import 'package:get_fix/core/utils/colors/app_colors.dart';
import 'package:get_fix/features/chat/models/chat_message_model.dart';
import 'package:intl/intl.dart';
import 'package:animate_do/animate_do.dart';

class MessageBubble extends StatelessWidget {
  final ChatMessageModel message;
  final String? imageUrl;
  final bool showImage;

  const MessageBubble({
    super.key,
    required this.message,
    this.imageUrl,
    this.showImage = true,
  });

  @override
  Widget build(BuildContext context) {
    if (message.type == MessageType.system) {
      return Padding(
        padding: const EdgeInsets.symmetric(vertical: 24),
        child: Center(
          child: Container(
            padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 10),
            decoration: BoxDecoration(
              color: const Color(0xFFFFF9E6), // Light yellow background
              borderRadius: BorderRadius.circular(8),
              border: Border.all(color: Colors.amber.withOpacity(0.3)),
            ),
            child: Row(
              mainAxisSize: MainAxisSize.min,
              children: [
                BounceInLeft(
                  child: const Icon(Icons.local_shipping_rounded, color: AppColors.primary, size: 20),
                ),
                const SizedBox(width: 8),
                FadeIn(
                  delay: const Duration(milliseconds: 300),
                  child: Text(
                    message.content,
                    style: const TextStyle(
                      color: Color(0xFF1E293B),
                      fontSize: 13,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                ),
              ],
            ),
          ),
        ),
      );
    }

    return Padding(
      padding: const EdgeInsets.only(bottom: 24.0),
      child: Column(
        crossAxisAlignment: message.isMe ? CrossAxisAlignment.end : CrossAxisAlignment.start,
        children: [
          Row(
            mainAxisAlignment: message.isMe ? MainAxisAlignment.end : MainAxisAlignment.start,
            crossAxisAlignment: CrossAxisAlignment.end,
            children: [
              if (!message.isMe && showImage) ...[
                ZoomIn(
                  child: CircleAvatar(
                    radius: 16,
                    backgroundColor: Colors.grey.shade200,
                    backgroundImage: (imageUrl != null && imageUrl!.isNotEmpty)
                        ? (imageUrl!.startsWith('http') 
                            ? NetworkImage(imageUrl!) 
                            : AssetImage(imageUrl!) as ImageProvider)
                        : const AssetImage(AppImages.customer),
                    child: (imageUrl == null || imageUrl!.isEmpty)
                        ? const Icon(Icons.person, size: 16, color: Colors.grey)
                        : null,
                  ),
                ),
                const SizedBox(width: 8),
              ],
              
              if (message.type == MessageType.image)
                _buildImageBubble(context)
              else
                _buildTextBubble(context),

              if (message.isMe && showImage) ...[
                const SizedBox(width: 8),
                ZoomIn(
                  child: CircleAvatar(
                    radius: 16,
                    backgroundColor: Colors.grey.shade200,
                    backgroundImage: (imageUrl != null && imageUrl!.isNotEmpty)
                        ? (imageUrl!.startsWith('http') 
                            ? NetworkImage(imageUrl!) 
                            : AssetImage(imageUrl!) as ImageProvider)
                        : const AssetImage(AppImages.customer),
                    child: (imageUrl == null || imageUrl!.isEmpty)
                        ? const Icon(Icons.person, size: 16, color: Colors.grey)
                        : null,
                  ),
                ),
              ],
            ],
          ),
          
          if (message.type != MessageType.image)
            Padding(
              padding: EdgeInsets.only(
                top: 4,
                left: message.isMe ? 0 : 40,
                right: message.isMe ? 20 : 0,
              ),
              child: Row(
                mainAxisSize: MainAxisSize.min,
                children: [
                  Text(
                    DateFormat('hh:mm a').format(message.timestamp),
                    style: const TextStyle(
                      color: Color(0xFF94A3B8),
                      fontSize: 10,
                    ),
                  ),
                  if (message.isMe) ...[
                    const SizedBox(width: 4),
                    const Icon(Icons.done_all, size: 14, color: Color(0xFF38BDF8)),
                  ],
                ],
              ),
            ),
        ],
      ),
    );
  }

  Widget _buildTextBubble(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
      constraints: BoxConstraints(
        maxWidth: MediaQuery.of(context).size.width * 0.75,
      ),
      decoration: BoxDecoration(
        color: message.isMe ? AppColors.primary : const Color(0xFFF1F5F9),
        borderRadius: BorderRadius.only(
          topLeft: const Radius.circular(20),
          topRight: const Radius.circular(20),
          bottomLeft: Radius.circular(message.isMe ? 20 : 4),
          bottomRight: Radius.circular(message.isMe ? 4 : 20),
        ),
        boxShadow: [
          if (!message.isMe)
            BoxShadow(
              color: Colors.black.withOpacity(0.04),
              blurRadius: 10,
              offset: const Offset(0, 4),
            ),
        ],
      ),
      child: Text(
        message.content,
        style: TextStyle(
          color: message.isMe ? Colors.black : const Color(0xFF1E293B),
          fontSize: 15,
          height: 1.4,
          fontWeight: FontWeight.w400,
        ),
      ),
    );
  }

  Widget _buildImageBubble(BuildContext context) {
    return Container(
      constraints: BoxConstraints(
        maxWidth: MediaQuery.of(context).size.width * 0.75,
      ),
      decoration: BoxDecoration(
        color: AppColors.primary, 
        borderRadius: BorderRadius.circular(20),
      ),
      padding: const EdgeInsets.all(3),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.end,
        children: [
          ClipRRect(
            borderRadius: BorderRadius.only(
              topLeft: const Radius.circular(13),
              topRight: const Radius.circular(13),
              bottomLeft: Radius.circular(message.isMe ? 13 : 2),
              bottomRight: Radius.circular(message.isMe ? 2 : 13),
            ),
            child: Image.network(
              message.content,
              fit: BoxFit.cover,
            ),
          ),
          Padding(
            padding: const EdgeInsets.only(top: 4, right: 8, bottom: 2),
            child: Row(
              mainAxisSize: MainAxisSize.min,
              children: [
                Text(
                  DateFormat('hh:mm a').format(message.timestamp),
                  style: const TextStyle(
                    color: Color(0xFF64748B), // Darker grey for light background
                    fontSize: 10,
                  ),
                ),
                if (message.isMe) ...[
                  const SizedBox(width: 4),
                  const Icon(Icons.done_all, size: 14, color: Color(0xFF38BDF8)),
                ],
              ],
            ),
          ),
        ],
      ),
    );
  }
}
