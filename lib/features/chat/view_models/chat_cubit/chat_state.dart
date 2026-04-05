import 'package:equatable/equatable.dart';
import 'package:get_fix/features/chat/models/chat_message_model.dart';
import 'package:get_fix/features/chat/models/chat_room_model.dart';

abstract class ChatState extends Equatable {
  const ChatState();

  @override
  List<Object?> get props => [];
}

class ChatInitial extends ChatState {}

class ChatLoading extends ChatState {}

class ChatMessagesLoaded extends ChatState {
  final List<ChatMessageModel> messages;
  final String roomId;

  const ChatMessagesLoaded(this.messages, this.roomId);

  @override
  List<Object?> get props => [messages, roomId];
}

class ChatRoomCreated extends ChatState {
  final ChatRoomModel chatRoom;

  const ChatRoomCreated(this.chatRoom);

  @override
  List<Object?> get props => [chatRoom];
}

class ChatRoomLoaded extends ChatState {
  final ChatRoomModel chatRoom;

  const ChatRoomLoaded(this.chatRoom);

  @override
  List<Object?> get props => [chatRoom];
}

class ChatsListLoaded extends ChatState {
  final List<ChatRoomModel> rooms;

  const ChatsListLoaded(this.rooms);

  @override
  List<Object?> get props => [rooms];
}

class ChatError extends ChatState {
  final String message;

  const ChatError(this.message);

  @override
  List<Object?> get props => [message];
}
