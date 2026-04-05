import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:get_fix/core/utils/colors/app_colors.dart';
import 'package:get_fix/core/utils/sizes/sized_config.dart';
import 'package:get_fix/core/utils/styles/app_text_styles.dart';
import 'package:get_fix/features/home/technician_home/view_models/technician_earnings_cubit/technician_earnings_cubit.dart';
import 'package:get_fix/features/home/technician_home/view_models/technician_earnings_cubit/technician_earnings_state.dart';
import 'earnings_history_item.dart';

class TechnicianEarningsScreenBody extends StatelessWidget {
  const TechnicianEarningsScreenBody({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocBuilder<TechnicianEarningsCubit, TechnicianEarningsState>(
      builder: (context, state) {
        if (state is TechnicianEarningsLoading || state is TechnicianEarningsInitial) {
          return const Center(child: CircularProgressIndicator());
        }

        if (state is TechnicianEarningsError) {
          return Center(
            child: Text(
              "Error: ${state.message}",
              style: AppTextStyles.title16Grey.copyWith(color: Colors.red),
            ),
          );
        }

        if (state is TechnicianEarningsLoaded) {
          return RefreshIndicator(
            onRefresh: () => context.read<TechnicianEarningsCubit>().fetchEarningsData(),
            child: SingleChildScrollView(
              physics: const AlwaysScrollableScrollPhysics(),
              padding: EdgeInsets.symmetric(horizontal: SizeConfig.width * 0.05),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  SizedBox(height: SizeConfig.height * 0.03),
                  _buildBalanceCard(state.totalBalance, state.todayEarnings),
                  SizedBox(height: SizeConfig.height * 0.04),
                  _buildSectionHeader("Quick Statistics"),
                  SizedBox(height: SizeConfig.height * 0.02),
                  _buildStatsRow(state.completedJobsCount),
                  SizedBox(height: SizeConfig.height * 0.04),
                  _buildSectionHeader("Transaction History"),
                  SizedBox(height: SizeConfig.height * 0.02),
                  if (state.history.isEmpty)
                    _buildEmptyState()
                  else
                    Column(
                      children: state.history.map((job) {
                        return EarningsHistoryItem(
                          title: job.customerName ?? job.title,
                          amount: double.tryParse(job.price
                                  .replaceAll(r'$', '')
                                  .replaceAll(',', '')) ??
                              0,
                          date: job.createdAt,
                          status: job.status,
                        );
                      }).toList(),
                    ),
                  SizedBox(height: SizeConfig.height * 0.05),
                ],
              ),
            ),
          );
        }

        return const SizedBox();
      },
    );
  }

  Widget _buildBalanceCard(double total, double today) {
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.all(24),
      decoration: BoxDecoration(
        gradient: LinearGradient(
          colors: [
            AppColors.primary,
            AppColors.primary.withOpacity(0.8),
          ],
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
        ),
        borderRadius: BorderRadius.circular(24),
        boxShadow: [
          BoxShadow(
            color: AppColors.primary.withOpacity(0.3),
            blurRadius: 20,
            offset: const Offset(0, 10),
          ),
        ],
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Text(
                "Total Balance",
                style: AppTextStyles.title16Grey.copyWith(color: Colors.white70),
              ),
              const Icon(Icons.account_balance_wallet_outlined, color: Colors.white70),
            ],
          ),
          const SizedBox(height: 8),
          Text(
            "\$${total.toStringAsFixed(2)}",
            style: AppTextStyles.title32TextPrimaryBold.copyWith(
              color: Colors.white,
              fontSize: 36,
            ),
          ),
          const SizedBox(height: 24),
          Container(
            padding: const EdgeInsets.all(12),
            decoration: BoxDecoration(
              color: Colors.white.withOpacity(0.2),
              borderRadius: BorderRadius.circular(12),
            ),
            child: Row(
              mainAxisSize: MainAxisSize.min,
              children: [
                const Icon(Icons.arrow_upward, color: Colors.white, size: 16),
                const SizedBox(width: 4),
                Text(
                  "Today: +\$${today.toStringAsFixed(2)}",
                  style: const TextStyle(
                    color: Colors.white,
                    fontWeight: FontWeight.bold,
                    fontSize: 14,
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildSectionHeader(String title) {
    return Text(
      title,
      style: AppTextStyles.title24BlackBold.copyWith(fontSize: 20),
    );
  }

  Widget _buildStatsRow(int jobsCount) {
    return Row(
      children: [
        _buildStatCard("Jobs", jobsCount.toString(), Icons.check_circle_outline),
        const SizedBox(width: 16),
        _buildStatCard("Payouts", "Weekly", Icons.calendar_today_outlined),
      ],
    );
  }

  Widget _buildStatCard(String label, String value, IconData icon) {
    return Expanded(
      child: Container(
        padding: const EdgeInsets.all(16),
        decoration: BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.circular(16),
          border: Border.all(color: Colors.grey.shade100),
        ),
        child: Row(
          children: [
            Icon(icon, color: AppColors.primary, size: 20),
            const SizedBox(width: 12),
            Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  label,
                  style: AppTextStyles.title16Grey.copyWith(fontSize: 12),
                ),
                Text(
                  value,
                  style: AppTextStyles.title18BlackBold.copyWith(fontSize: 14),
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildEmptyState() {
    return Center(
      child: Padding(
        padding: const EdgeInsets.symmetric(vertical: 40),
        child: Column(
          children: [
            Icon(Icons.history_toggle_off, size: 64, color: Colors.grey.shade300),
            const SizedBox(height: 16),
            Text(
              "No transactions yet.",
              style: AppTextStyles.title16Grey,
            ),
          ],
        ),
      ),
    );
  }
}
