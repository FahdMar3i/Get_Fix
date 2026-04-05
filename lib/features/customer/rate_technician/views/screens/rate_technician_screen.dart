import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:animate_do/animate_do.dart';
import 'package:custom_quick_alert/custom_quick_alert.dart';
import 'package:get_fix/core/utils/colors/app_colors.dart';
import 'package:get_fix/core/utils/styles/app_text_styles.dart';
import 'package:get_fix/features/customer/rate_technician/view_models/rate_technician_cubit/rate_technician_cubit.dart';
import 'package:get_fix/features/customer/rate_technician/view_models/rate_technician_cubit/rate_technician_state.dart';

class RateTechnicianScreen extends StatelessWidget {
  final String technicianName;
  final String technicianImage;
  final String technicianId;
  final String requestId;

  const RateTechnicianScreen({
    super.key,
    required this.technicianName,
    required this.technicianImage,
    required this.technicianId,
    required this.requestId,
  });

  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (_) => RateTechnicianCubit(),
      child: _RateTechnicianView(
        technicianName: technicianName,
        technicianImage: technicianImage,
        technicianId: technicianId,
        requestId: requestId,
      ),
    );
  }
}

class _RateTechnicianView extends StatefulWidget {
  final String technicianName;
  final String technicianImage;
  final String technicianId;
  final String requestId;

  const _RateTechnicianView({
    required this.technicianName,
    required this.technicianImage,
    required this.technicianId,
    required this.requestId,
  });

  @override
  State<_RateTechnicianView> createState() => _RateTechnicianViewState();
}

class _RateTechnicianViewState extends State<_RateTechnicianView> {
  int _selectedRating = 0;
  final TextEditingController _commentController = TextEditingController();
  final Set<String> _selectedTags = {};

  final List<String> _tags = [
    'Professional',
    'On Time',
    'Clean Work',
    'Friendly',
    'Skilled',
    'Good Price',
  ];

  String get _ratingLabel {
    switch (_selectedRating) {
      case 1:
        return 'Poor 😟';
      case 2:
        return 'Fair 😐';
      case 3:
        return 'Good 🙂';
      case 4:
        return 'Very Good 😊';
      case 5:
        return 'Excellent! 🌟';
      default:
        return 'Tap a star to rate';
    }
  }

  @override
  void dispose() {
    _commentController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return BlocListener<RateTechnicianCubit, RateTechnicianState>(
      listener: (context, state) {
        if (state is RateTechnicianLoading) {
          CustomQuickAlert.loading();
        } else if (state is RateTechnicianSuccess) {
          CustomQuickAlert.dismiss();
        } else if (state is RateTechnicianError) {
          CustomQuickAlert.dismiss();
          CustomQuickAlert.error(
            title: 'Error',
            message: state.message,
          );
        }
      },
      child: Scaffold(
        backgroundColor: const Color(0xFFF8FAFC),
        appBar: AppBar(
          backgroundColor: Colors.white,
          elevation: 0,
          centerTitle: true,
          leading: IconButton(
            icon: const Icon(Icons.arrow_back_ios_new, color: Colors.black, size: 20),
            onPressed: () => Navigator.pop(context),
          ),
          title: Text(
            'Rate Technician',
            style: AppTextStyles.title20BlackBold.copyWith(fontSize: 18),
          ),
          bottom: PreferredSize(
            preferredSize: const Size.fromHeight(1),
            child: Container(height: 1, color: const Color(0xFFE2E8F0)),
          ),
        ),
        body: BlocBuilder<RateTechnicianCubit, RateTechnicianState>(
          builder: (context, state) {
            if (state is RateTechnicianSuccess) {
              return _buildSuccessState(context);
            }
            return SingleChildScrollView(
              padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 28),
              child: Column(
                children: [
                  FadeInDown(
                    duration: const Duration(milliseconds: 600),
                    child: _buildTechnicianCard(),
                  ),
                  const SizedBox(height: 32),
                  FadeInUp(
                    delay: const Duration(milliseconds: 200),
                    child: _buildStarSection(),
                  ),
                  const SizedBox(height: 28),
                  FadeInUp(
                    delay: const Duration(milliseconds: 300),
                    child: _buildTagsSection(),
                  ),
                  const SizedBox(height: 28),
                  FadeInUp(
                    delay: const Duration(milliseconds: 400),
                    child: _buildCommentSection(),
                  ),
                  const SizedBox(height: 32),
                  FadeInUp(
                    delay: const Duration(milliseconds: 500),
                    child: _buildSubmitButton(context),
                  ),
                  const SizedBox(height: 16),
                  FadeInUp(
                    delay: const Duration(milliseconds: 600),
                    child: TextButton(
                      onPressed: () => Navigator.pop(context),
                      child: Text(
                        'Skip for now',
                        style: AppTextStyles.title16Grey.copyWith(
                          color: const Color(0xFF94A3B8),
                        ),
                      ),
                    ),
                  ),
                  const SizedBox(height: 20),
                ],
              ),
            );
          },
        ),
      ),
    );
  }

  Widget _buildTechnicianCard() {
    return Container(
      padding: const EdgeInsets.all(20),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(20),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(0.05),
            blurRadius: 15,
            offset: const Offset(0, 5),
          ),
        ],
      ),
      child: Row(
        children: [
          Container(
            padding: const EdgeInsets.all(3),
            decoration: BoxDecoration(
              shape: BoxShape.circle,
              border: Border.all(color: AppColors.primary, width: 2.5),
            ),
            child: CircleAvatar(
              radius: 28,
              backgroundColor: Colors.grey.shade200,
              backgroundImage: widget.technicianImage.isEmpty
                  ? null
                  : (widget.technicianImage.startsWith('assets')
                          ? AssetImage(widget.technicianImage)
                          : NetworkImage(widget.technicianImage))
                      as ImageProvider,
              child: widget.technicianImage.isEmpty
                  ? const Icon(Icons.person, size: 28, color: Colors.grey)
                  : null,
            ),
          ),
          const SizedBox(width: 16),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  'How was your experience with',
                  style: AppTextStyles.title16Grey.copyWith(
                    fontSize: 13,
                    color: const Color(0xFF64748B),
                  ),
                ),
                const SizedBox(height: 4),
                Text(
                  widget.technicianName,
                  style: AppTextStyles.title16BlackBold.copyWith(fontSize: 17),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildStarSection() {
    return Column(
      children: [
        Text(
          _ratingLabel,
          style: AppTextStyles.title18Black.copyWith(
            fontSize: 20,
            color: _selectedRating > 0
                ? const Color(0xFF0F172A)
                : const Color(0xFF94A3B8),
            fontWeight: FontWeight.bold,
          ),
        ),
        const SizedBox(height: 16),
        Row(
          mainAxisAlignment: MainAxisAlignment.center,
          children: List.generate(5, (index) {
            final filled = index < _selectedRating;
            return GestureDetector(
              onTap: () => setState(() => _selectedRating = index + 1),
              child: AnimatedContainer(
                duration: const Duration(milliseconds: 200),
                margin: const EdgeInsets.symmetric(horizontal: 6),
                child: Icon(
                  filled ? Icons.star_rounded : Icons.star_border_rounded,
                  size: 50,
                  color: filled ? AppColors.primary : const Color(0xFFCBD5E1),
                ),
              ),
            );
          }),
        ),
      ],
    );
  }

  Widget _buildTagsSection() {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          'What went well?',
          style: AppTextStyles.title16BlackBold.copyWith(fontSize: 15),
        ),
        const SizedBox(height: 12),
        Wrap(
          spacing: 8,
          runSpacing: 8,
          children: _tags.map((tag) {
            final selected = _selectedTags.contains(tag);
            return GestureDetector(
              onTap: () => setState(() {
                selected ? _selectedTags.remove(tag) : _selectedTags.add(tag);
              }),
              child: AnimatedContainer(
                duration: const Duration(milliseconds: 200),
                padding:
                    const EdgeInsets.symmetric(horizontal: 14, vertical: 8),
                decoration: BoxDecoration(
                  color: selected ? AppColors.primary : Colors.white,
                  borderRadius: BorderRadius.circular(20),
                  border: Border.all(
                    color: selected
                        ? AppColors.primary
                        : const Color(0xFFE2E8F0),
                  ),
                  boxShadow: selected
                      ? []
                      : [
                          BoxShadow(
                            color: Colors.black.withOpacity(0.04),
                            blurRadius: 6,
                            offset: const Offset(0, 2),
                          ),
                        ],
                ),
                child: Text(
                  tag,
                  style: AppTextStyles.title16Grey.copyWith(
                    fontSize: 13,
                    color: selected
                        ? Colors.black
                        : const Color(0xFF475569),
                    fontWeight:
                        selected ? FontWeight.bold : FontWeight.w500,
                  ),
                ),
              ),
            );
          }).toList(),
        ),
      ],
    );
  }

  Widget _buildCommentSection() {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          'Leave a comment (optional)',
          style: AppTextStyles.title16BlackBold.copyWith(fontSize: 15),
        ),
        const SizedBox(height: 12),
        TextField(
          controller: _commentController,
          maxLines: 4,
          maxLength: 300,
          decoration: InputDecoration(
            hintText: 'Share your experience...',
            hintStyle: AppTextStyles.title16Grey.copyWith(
              fontSize: 14,
              color: const Color(0xFFCBD5E1),
            ),
            filled: true,
            fillColor: Colors.white,
            contentPadding: const EdgeInsets.all(16),
            border: OutlineInputBorder(
              borderRadius: BorderRadius.circular(16),
              borderSide: const BorderSide(color: Color(0xFFE2E8F0)),
            ),
            enabledBorder: OutlineInputBorder(
              borderRadius: BorderRadius.circular(16),
              borderSide: const BorderSide(color: Color(0xFFE2E8F0)),
            ),
            focusedBorder: OutlineInputBorder(
              borderRadius: BorderRadius.circular(16),
              borderSide: BorderSide(color: AppColors.primary, width: 2),
            ),
          ),
        ),
      ],
    );
  }

  Widget _buildSubmitButton(BuildContext context) {
    final isEnabled = _selectedRating > 0;
    return SizedBox(
      width: double.infinity,
      height: 56,
      child: ElevatedButton(
        onPressed: isEnabled
            ? () {
                context.read<RateTechnicianCubit>().submitRating(
                      requestId: widget.requestId,
                      technicianId: widget.technicianId,
                      rating: _selectedRating,
                      comment: _commentController.text,
                      tags: _selectedTags.toList(),
                    );
              }
            : null,
        style: ElevatedButton.styleFrom(
          backgroundColor: AppColors.primary,
          disabledBackgroundColor: const Color(0xFFE2E8F0),
          shape:
              RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
          elevation: 0,
        ),
        child: Text(
          'Submit Review',
          style: AppTextStyles.title18Black.copyWith(
            fontWeight: FontWeight.bold,
            color: isEnabled ? Colors.black : const Color(0xFF94A3B8),
          ),
        ),
      ),
    );
  }

  Widget _buildSuccessState(BuildContext context) {
    return SizedBox(
      height: MediaQuery.of(context).size.height * 0.75,
      child: Center(
        child: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 32),
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              ZoomIn(
                child: Container(
                  width: 100,
                  height: 100,
                  decoration: BoxDecoration(
                    color: AppColors.primary.withOpacity(0.2),
                    shape: BoxShape.circle,
                  ),
                  child: const Center(
                    child: Icon(Icons.check_rounded, size: 50, color: Colors.black),
                  ),
                ),
              ),
              const SizedBox(height: 24),
              FadeInDown(
                delay: const Duration(milliseconds: 300),
                child: Text(
                  'Thank You!',
                  style: AppTextStyles.title20BlackBold.copyWith(fontSize: 28),
                ),
              ),
              const SizedBox(height: 12),
              FadeInDown(
                delay: const Duration(milliseconds: 400),
                child: Text(
                  'Your review helps others find\ngreat technicians.',
                  textAlign: TextAlign.center,
                  style: AppTextStyles.title16Grey.copyWith(
                    fontSize: 15,
                    color: const Color(0xFF64748B),
                  ),
                ),
              ),
              const SizedBox(height: 40),
              FadeInUp(
                delay: const Duration(milliseconds: 500),
                child: SizedBox(
                  width: double.infinity,
                  height: 56,
                  child: ElevatedButton(
                    onPressed: () =>
                        Navigator.of(context).popUntil((r) => r.isFirst),
                    style: ElevatedButton.styleFrom(
                      backgroundColor: AppColors.primary,
                      shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(16)),
                      elevation: 0,
                    ),
                    child: Text(
                      'Back to Home',
                      style: AppTextStyles.title18Black
                          .copyWith(fontWeight: FontWeight.bold),
                    ),
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
