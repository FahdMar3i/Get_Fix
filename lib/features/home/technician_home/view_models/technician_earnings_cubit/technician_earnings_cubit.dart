import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:supabase_flutter/supabase_flutter.dart';
import 'package:get_fix/features/home/technician_home/models/job_model.dart';
import 'technician_earnings_state.dart';

class TechnicianEarningsCubit extends Cubit<TechnicianEarningsState> {
  TechnicianEarningsCubit() : super(TechnicianEarningsInitial());

  final _supabase = Supabase.instance.client;

  Future<void> fetchEarningsData() async {
    emit(TechnicianEarningsLoading());
    try {
      final userId = _supabase.auth.currentUser!.id;

      // 1. Fetch all completed service requests for this technician
      final response = await _supabase
          .from('service_requests')
          .select('*, profiles!fk_customer_profile(full_name)')
          .eq('technician_id', userId)
          .eq('status', 'completed')
          .order('created_at', ascending: false);

      final List<JobModel> history = (response as List).map((data) {
        return JobModel.fromMap(data);
      }).toList();

      // 2. Calculate Total Balance
      double totalBalance = 0;
      for (var job in history) {
        // Extract numeric price from "$100.00" format
        final numericPrice = double.tryParse(
                job.price.replaceAll(r'$', '').replaceAll(',', '')) ??
            0;
        totalBalance += numericPrice;
      }

      // 3. Calculate Today's Earnings
      double todayEarnings = 0;
      final now = DateTime.now();
      final today = DateTime(now.year, now.month, now.day);
      for (var job in history) {
        final jobDate = job.createdAt;
        if (jobDate.isAfter(today)) {
          final numericPrice = double.tryParse(
                  job.price.replaceAll(r'$', '').replaceAll(',', '')) ??
              0;
          todayEarnings += numericPrice;
        }
      }

      emit(TechnicianEarningsLoaded(
        totalBalance: totalBalance,
        todayEarnings: todayEarnings,
        completedJobsCount: history.length,
        history: history,
      ));
    } catch (e) {
      emit(TechnicianEarningsError(e.toString()));
    }
  }
}
