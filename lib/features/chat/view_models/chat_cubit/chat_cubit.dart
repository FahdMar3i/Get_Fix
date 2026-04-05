import 'dart:async';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:get_fix/core/helper/pick_image.dart';
import 'package:get_fix/features/chat/models/chat_message_model.dart';
import 'package:get_fix/features/chat/models/chat_room_model.dart';
import 'package:image_picker/image_picker.dart';
import 'package:supabase_flutter/supabase_flutter.dart';
import 'chat_state.dart';

class ChatCubit extends Cubit<ChatState> {
  ChatCubit() : super(ChatInitial());

  final _supabase = Supabase.instance.client;
  StreamSubscription? _messageSubscription;

  Future<ChatRoomModel?> findOrCreateRoom(String customerId, String technicianId) async {
    try {
      emit(ChatLoading());
      final currentUserId = _supabase.auth.currentUser!.id;

      // 1. Try to find existing room
      final res = await _supabase
          .from('chat_rooms')
          .select('*, customer_profiles:profiles!customer_id(*), technician_profiles:profiles!technician_id(*)')
          .or('and(customer_id.eq.$customerId,technician_id.eq.$technicianId),and(customer_id.eq.$technicianId,technician_id.eq.$customerId)')
          .maybeSingle();

      if (res != null) {
        final room = ChatRoomModel.fromMap(res, currentUserId);
        emit(ChatRoomLoaded(room));
        return room;
      }

      // 2. Create new room if not found
      final newRoomRes = await _supabase
          .from('chat_rooms')
          .insert({
            'customer_id': customerId,
            'technician_id': technicianId,
          })
          .select('*, customer_profiles:profiles!customer_id(*), technician_profiles:profiles!technician_id(*)')
          .single();

      final room = ChatRoomModel.fromMap(newRoomRes, currentUserId);
      emit(ChatRoomCreated(room));
      return room;
    } catch (e) {
      emit(ChatError("Failed to initialize chat: ${e.toString()}"));
      return null;
    }
  }

  void listenToMessages(String roomId) {
    _messageSubscription?.cancel();
    
    final currentUserId = _supabase.auth.currentUser!.id;

    _messageSubscription = _supabase
        .from('chat_messages')
        .stream(primaryKey: ['id'])
        .eq('room_id', roomId)
        .order('created_at', ascending: false)
        .listen((data) {
          final messages = data.map((e) => ChatMessageModel.fromMap(e, currentUserId)).toList();
          emit(ChatMessagesLoaded(messages, roomId));
        }, onError: (e) {
          emit(ChatError("Connection error: ${e.toString()}"));
        });
  }

  Future<void> fetchUserChats() async {
    try {
      emit(ChatLoading());
      final currentUserId = _supabase.auth.currentUser!.id;

      final res = await _supabase
          .from('chat_rooms')
          .select('*, customer_profiles:profiles!customer_id(*), technician_profiles:profiles!technician_id(*)')
          .or('customer_id.eq.$currentUserId,technician_id.eq.$currentUserId')
          .order('last_message_time', ascending: false);

      final List<Map<String, dynamic>> resData = List<Map<String, dynamic>>.from(res);
      final rooms = resData.map((e) => ChatRoomModel.fromMap(e, currentUserId)).toList();
      
      emit(ChatsListLoaded(rooms));
    } catch (e) {
      emit(ChatError("Failed to fetch chats: ${e.toString()}"));
    }
  }

  Future<void> sendMessage(String roomId, String content, {String type = 'text'}) async {
    try {
      final userId = _supabase.auth.currentUser!.id;
      
      await _supabase.from('chat_messages').insert({
        'room_id': roomId,
        'sender_id': userId,
        'content': content,
        'type': type,
      });

      // Update last message in room
      await _supabase.from('chat_rooms').update({
        'last_message': type == 'text' ? content : '[Image]',
        'last_message_time': DateTime.now().toIso8601String(),
      }).eq('id', roomId);

    } catch (e) {
      emit(ChatError("Failed to send message: ${e.toString()}"));
    }
  }

  Future<void> sendImageMessage(String roomId) async {
    try {
      final image = await pickImage(source: ImageSource.gallery);
      if (image == null) return;
      
      final userId = _supabase.auth.currentUser!.id;
      final timestamp = DateTime.now().millisecondsSinceEpoch;
      final fileName = 'chat_${roomId}_${userId}_$timestamp.jpg';

      await _supabase.storage
          .from('chat_images')
          .upload(fileName, image, fileOptions: const FileOptions(upsert: true));

      final imageUrl = _supabase.storage
          .from('chat_images')
          .getPublicUrl(fileName);

      await sendMessage(roomId, imageUrl, type: 'image');

    } catch (e) {
      emit(ChatError("Failed to upload image: ${e.toString()}"));
    }
  }

  @override
  Future<void> close() {
    _messageSubscription?.cancel();
    return super.close();
  }
}
