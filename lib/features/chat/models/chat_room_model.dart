class ChatRoomModel {
  final String id;
  final String participantName;
  final String participantImage;
  final String myName;
  final String myImage;
  final String lastMessage;
  final String lastMessageTime;
  final int unreadCount;
  final bool isOnline;
  final String? customerId;
  final String? technicianId;

  const ChatRoomModel({
    required this.id,
    required this.participantName,
    required this.participantImage,
    required this.myName,
    required this.myImage,
    required this.lastMessage,
    required this.lastMessageTime,
    this.unreadCount = 0,
    this.isOnline = false,
    this.customerId,
    this.technicianId,
  });

  factory ChatRoomModel.fromMap(Map<String, dynamic> map, String currentUserId) {
    // Determine who the participant is
    final isCustomerInDb = map['customer_id'] == currentUserId;
    final participantKey = isCustomerInDb ? 'technician_profiles' : 'customer_profiles';
    final myKey = isCustomerInDb ? 'customer_profiles' : 'technician_profiles';
    
    final participantProfile = map[participantKey];
    final myProfile = map[myKey];

    return ChatRoomModel(
      id: map['id'] ?? '',
      participantName: participantProfile?['full_name'] ?? 'User',
      participantImage: participantProfile?['image_url'] ?? '',
      myName: myProfile?['full_name'] ?? 'Me',
      myImage: myProfile?['image_url'] ?? '',
      lastMessage: map['last_message'] ?? '',
      lastMessageTime: map['last_message_time'] ?? '',
      unreadCount: 0,
      isOnline: false,
      customerId: map['customer_id'],
      technicianId: map['technician_id'],
    );
  }
}
