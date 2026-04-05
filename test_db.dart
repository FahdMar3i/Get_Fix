import 'package:supabase_flutter/supabase_flutter.dart';

void main() async {
  try {
    await Supabase.initialize(
      url: "https://sxhqekukygpkghrtylih.supabase.co",
      anonKey: "eyJhbGciOiJIUzI1NiIsInR5cCI6IkpXVCJ9.eyJpc3MiOiJzdXBhYmFzZSIsInJlZiI6InN4aHFla3VreWdwa2docnR5bGloIiwicm9sZSI6ImFub24iLCJpYXQiOjE3NzM0MzExNjgsImV4cCI6MjA4OTAwNzE2OH0.O11LUKg6ktG40kSXSNN9b-JgJils2JF3YWkidTERrD4",
    );
    final supabase = Supabase.instance.client;
    final res = await supabase.from('chat_rooms').select().limit(1);
    print('chat_rooms exists: $res');
  } catch (e) {
    print('chat_rooms does not exist or error: $e');
  }
}
