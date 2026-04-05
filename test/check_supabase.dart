import 'package:supabase_flutter/supabase_flutter.dart';

void main() async {
  final supabase = SupabaseClient(
    "https://sxhqekukygpkghrtylih.supabase.co",
    "eyJhbGciOiJIUzI1NiIsInR5cCI6IkpXVCJ9.eyJpc3MiOiJzdXBhYmFzZSIsInJlZiI6InN4aHFla3VreWdwa2docnR5bGloIiwicm9sZSI6ImFub24iLCJpYXQiOjE3NzM0MzExNjgsImV4cCI6MjA4OTAwNzE2OH0.O11LUKg6ktG40kSXSNN9b-JgJils2JF3YWkidTERrD4",
  );

  final customerId = "26a96bd7-46ab-471a-b0df-baae1c0db937"; // Example UUID
  final technicianId = "815ccf8a-493e-46ff-bcca-bb5083f2def2"; // Example UUID

  print("Connecting to Supabase and running chat_rooms query...");

  try {
    final res = await supabase
        .from('chat_rooms')
        .select('*, customer_profiles:profiles!customer_id(*), technician_profiles:profiles!technician_id(*)')
        .match({
          'customer_id': customerId,
          'technician_id': technicianId,
        })
        .maybeSingle();
        
    print("RES: $res");
  } catch (e) {
    print("SUPABASE ERROR: $e");
  }
}
