import 'package:animate_do/animate_do.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:get_fix/core/utils/colors/app_colors.dart';
import 'package:get_fix/core/utils/sizes/sized_config.dart';
import 'package:get_fix/core/utils/styles/app_text_styles.dart';
import 'package:get_fix/features/customer/bookings/models/booking_model.dart';
import 'package:get_fix/features/customer/bookings/view_models/bookings_cubit/bookings_cubit.dart';
import 'package:get_fix/features/customer/bookings/view_models/bookings_cubit/bookings_state.dart';
import 'package:get_fix/features/customer/bookings/views/widgets/booking_card.dart';

class BookingsScreenBody extends StatefulWidget {
  const BookingsScreenBody({super.key});

  @override
  State<BookingsScreenBody> createState() => _BookingsScreenBodyState();
}

class _BookingsScreenBodyState extends State<BookingsScreenBody> {
  String _selectedStatus = "All";

  final List<String> _statuses = [
    "All",
    "Pending",
    "Accepted",
    "In Progress",
    "Completed",
    "Canceled",
    "Rejected",
  ];

  @override
  Widget build(BuildContext context) {
    return SafeArea(
      child: BlocBuilder<BookingsCubit, BookingsState>(
        builder: (context, state) {
          if (state is BookingsLoading) {
            return const Center(
              child: CircularProgressIndicator(color: AppColors.primary),
            );
          } else if (state is BookingsError) {
            return Center(child: Text("Error: ${state.message}"));
          } else if (state is BookingsLoaded) {
            final filteredBookings = _filterBookings(state.allBookings);
            return Column(
              children: [
                const SizedBox(height: 16),
                _buildFilterRow(),
                const SizedBox(height: 10),
                Expanded(
                  child: _buildBookingList(
                    filteredBookings,
                    "No bookings found for this status",
                  ),
                ),
              ],
            );
          }
          return const SizedBox.shrink();
        },
      ),
    );
  }

  List<BookingModel> _filterBookings(List<BookingModel> bookings) {
    if (_selectedStatus == "All") return bookings;
    return bookings
        .where(
          (b) =>
              b.status.toLowerCase() ==
              _selectedStatus.toLowerCase().replaceAll(' ', '_'),
        )
        .toList();
  }

  Widget _buildFilterRow() {
    return SizedBox(
      height: 44,
      child: ListView.builder(
        scrollDirection: Axis.horizontal,
        padding: EdgeInsets.symmetric(horizontal: SizeConfig.width * 0.05),
        itemCount: _statuses.length,
        itemBuilder: (context, index) {
          bool isSelected = _selectedStatus == _statuses[index];
          return Padding(
            padding: const EdgeInsets.only(right: 8),
            child: ChoiceChip(
              label: Text(_statuses[index]),
              selected: isSelected,
              onSelected: (selected) {
                if (selected) {
                  setState(() => _selectedStatus = _statuses[index]);
                }
              },
              selectedColor: AppColors.primary,
              backgroundColor: Colors.white,
              labelStyle: TextStyle(
                color: isSelected ? Colors.white : const Color(0xFF64748B),
                fontWeight: isSelected ? FontWeight.bold : FontWeight.w500,
                fontSize: 13,
              ),
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(12),
                side: BorderSide(
                  color: isSelected
                      ? AppColors.primary
                      : const Color(0xFFE2E8F0),
                  width: 1,
                ),
              ),
              padding: const EdgeInsets.symmetric(horizontal: 4),
            ),
          );
        },
      ),
    );
  }

  Widget _buildBookingList(List<BookingModel> bookings, String emptyMsg) {
    if (bookings.isEmpty) {
      return Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            const Icon(
              Icons.event_note_outlined,
              size: 80,
              color: Color(0xFFE2E8F0),
            ),
            const SizedBox(height: 16),
            Text(emptyMsg, style: AppTextStyles.title16Grey),
          ],
        ),
      );
    }

    return RefreshIndicator(
      onRefresh: () => context.read<BookingsCubit>().fetchBookings(),
      color: AppColors.primary,
      child: ListView.builder(
        padding: EdgeInsets.symmetric(horizontal: SizeConfig.width * 0.05),
        itemCount: bookings.length,
        itemBuilder: (context, index) {
          return FadeInUp(
            duration: const Duration(milliseconds: 500),
            delay: Duration(milliseconds: 100 * index),
            child: BookingCard(booking: bookings[index]),
          );
        },
      ),
    );
  }
}
