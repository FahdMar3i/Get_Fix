import 'package:supabase_flutter/supabase_flutter.dart';
import 'package:get_fix/test/check_supabase.dart' as test_env;

void main() async {
  await test_env.init();
  final supabase = Supabase.instance.client;
  
  try {
    // get user directly bypassing auth? Or use a hardcoded user ID?
    // User doesn't matter, we can just query all rooms.
    final res = await supabase
        .from('chat_rooms')
        .select('*, customer_profiles:profiles!customer_id(*), technician_profiles:profiles!technician_id(*)');
    
    print('Query succeeded');
    print(res);
  } catch (e, st) {
    print('Query failed');
    print(e);
    print(st);
  }
}
