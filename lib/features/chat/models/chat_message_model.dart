enum MessageType { text, image, file, system }

class ChatMessageModel {
  final String id;
  final String senderId;
  final String content;
  final DateTime timestamp;
  final MessageType type;
  final bool isMe;

  const ChatMessageModel({
    required this.id,
    required this.senderId,
    required this.content,
    required this.timestamp,
    this.type = MessageType.text,
    required this.isMe,
  });

  factory ChatMessageModel.fromMap(Map<String, dynamic> map, String currentUserId) {
    return ChatMessageModel(
      id: map['id'] ?? '',
      senderId: map['sender_id'] ?? '',
      content: map['content'] ?? '',
      timestamp: map['created_at'] != null 
          ? DateTime.parse(map['created_at']) 
          : DateTime.now(),
      type: _parseMessageType(map['type']),
      isMe: map['sender_id'] == currentUserId,
    );
  }

  static MessageType _parseMessageType(String? type) {
    switch (type) {
      case 'image': return MessageType.image;
      case 'file': return MessageType.file;
      case 'system': return MessageType.system;
      default: return MessageType.text;
    }
  }
}
