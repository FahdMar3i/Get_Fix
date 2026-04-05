import 'package:animate_do/animate_do.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:get_fix/core/utils/colors/app_colors.dart';
import 'package:get_fix/core/utils/sizes/sized_config.dart';
import 'package:get_fix/core/utils/styles/app_text_styles.dart';
import 'package:get_fix/features/customer/home/view_models/category_technicians_cubit/category_technicians_cubit.dart';
import 'package:get_fix/features/customer/home/view_models/category_technicians_cubit/category_technicians_state.dart';
import 'package:get_fix/features/customer/home/views/widgets/technician_card.dart';

class CategoryTechniciansScreenBody extends StatefulWidget {
  final String categoryTitle;
  const CategoryTechniciansScreenBody({super.key, required this.categoryTitle});

  @override
  State<CategoryTechniciansScreenBody> createState() => _CategoryTechniciansScreenBodyState();
}

class _CategoryTechniciansScreenBodyState extends State<CategoryTechniciansScreenBody> {
  final TextEditingController _searchController = TextEditingController();
  String _searchQuery = "";

  @override
  Widget build(BuildContext context) {
    return BlocBuilder<CategoryTechniciansCubit, CategoryTechniciansState>(
      builder: (context, state) {
        return SafeArea(
          child: Column(
            children: [
              _buildAppBar(context),
              _buildSearchAndFilter(),
              Expanded(
                child: _buildContent(state),
              ),
            ],
          ),
        );
      },
    );
  }

  Widget _buildContent(CategoryTechniciansState state) {
    if (state is CategoryTechniciansLoading) {
      return const Center(child: CircularProgressIndicator(color: AppColors.primary));
    } else if (state is CategoryTechniciansError) {
      return Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            const Icon(Icons.error_outline, size: 60, color: Colors.redAccent),
            const SizedBox(height: 16),
            Text(state.message, style: AppTextStyles.title16BlackBold),
            TextButton(
              onPressed: () => context.read<CategoryTechniciansCubit>().fetchCategoryTechnicians(widget.categoryTitle),
              child: const Text("Retry"),
            ),
          ],
        ),
      );
    } else if (state is CategoryTechniciansLoaded) {
      final filteredList = state.technicians
          .where((t) => t.name.toLowerCase().contains(_searchQuery.toLowerCase()))
          .toList();

      if (filteredList.isEmpty) {
        return _buildEmptyState();
      }

      return ListView.builder(
        padding: EdgeInsets.symmetric(
          horizontal: SizeConfig.width * 0.05,
          vertical: 16,
        ),
        itemCount: filteredList.length,
        itemBuilder: (context, index) {
          return FadeInUp(
            duration: const Duration(milliseconds: 500),
            delay: Duration(milliseconds: 100 * index),
            child: Padding(
              padding: const EdgeInsets.only(bottom: 16),
              child: TechnicianCard(technician: filteredList[index]),
            ),
          );
        },
      );
    }
    return const SizedBox.shrink();
  }

  Widget _buildAppBar(BuildContext context) {
    return Padding(
      padding: EdgeInsets.symmetric(
        horizontal: SizeConfig.width * 0.03,
        vertical: 10,
      ),
      child: Row(
        children: [
          IconButton(
            onPressed: () => Navigator.pop(context),
            icon: const Icon(Icons.arrow_back_ios_new, size: 20),
          ),
          const SizedBox(width: 8),
          Text(
            widget.categoryTitle,
            style: AppTextStyles.title20BlackBold,
          ),
        ],
      ),
    );
  }

  Widget _buildSearchAndFilter() {
    return Padding(
      padding: EdgeInsets.symmetric(horizontal: SizeConfig.width * 0.05),
      child: Row(
        children: [
          Expanded(
            child: Container(
              height: 50,
              decoration: BoxDecoration(
                color: const Color(0xFFF8FAFC),
                borderRadius: BorderRadius.circular(12),
                border: Border.all(color: const Color(0xFFF1F5F9)),
              ),
              child: TextField(
                controller: _searchController,
                onChanged: (val) => setState(() => _searchQuery = val),
                decoration: InputDecoration(
                  hintText: "Search technician...",
                  hintStyle: AppTextStyles.title16Grey.copyWith(fontSize: 14),
                  prefixIcon: const Icon(Icons.search, color: Color(0xFF94A3B8)),
                  border: InputBorder.none,
                  contentPadding: const EdgeInsets.symmetric(vertical: 15),
                ),
              ),
            ),
          ),
          const SizedBox(width: 12),
          GestureDetector(
            onTap: _showFilterBottomSheet,
            child: Container(
              height: 50,
              width: 50,
              decoration: BoxDecoration(
                color: AppColors.primary,
                borderRadius: BorderRadius.circular(12),
              ),
              child: const Icon(Icons.tune, color: Colors.white),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildEmptyState() {
    return Center(
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Icon(Icons.search_off, size: 80, color: Colors.grey.withOpacity(0.5)),
          const SizedBox(height: 16),
          Text(
            "No technicians found",
            style: AppTextStyles.title18Black.copyWith(color: Colors.grey),
          ),
        ],
      ),
    );
  }

  void _showFilterBottomSheet() {
    showModalBottomSheet(
      context: context,
      shape: const RoundedRectangleBorder(
        borderRadius: BorderRadius.vertical(top: Radius.circular(20)),
      ),
      builder: (context) {
        return Container(
          padding: const EdgeInsets.all(24),
          height: SizeConfig.height * 0.4,
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Text("Filters", style: AppTextStyles.title20BlackBold),
                  IconButton(
                    onPressed: () => Navigator.pop(context),
                    icon: const Icon(Icons.close),
                  ),
                ],
              ),
              const SizedBox(height: 24),
              Text("Sort By", style: AppTextStyles.title16BlackBold),
              const SizedBox(height: 12),
              Wrap(
                spacing: 8,
                children: [
                  _buildFilterChip("Rating"),
                  _buildFilterChip("Distance", isSelected: true),
                  _buildFilterChip("Recommended"),
                ],
              ),
              const Spacer(),
              SizedBox(
                width: double.infinity,
                child: ElevatedButton(
                  onPressed: () => Navigator.pop(context),
                  style: ElevatedButton.styleFrom(
                    backgroundColor: AppColors.primary,
                    padding: const EdgeInsets.symmetric(vertical: 16),
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(12),
                    ),
                  ),
                  child: const Text(
                    "Apply Filters",
                    style: TextStyle(color: Colors.white, fontWeight: FontWeight.bold),
                  ),
                ),
              ),
            ],
          ),
        );
      },
    );
  }

  Widget _buildFilterChip(String label, {bool isSelected = false}) {
    return FilterChip(
      label: Text(label),
      onSelected: (val) {},
      backgroundColor: Colors.white,
      selected: isSelected,
      selectedColor: AppColors.primary.withOpacity(0.2),
      checkmarkColor: AppColors.primary,
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(8),
        side: BorderSide(color: isSelected ? AppColors.primary : Colors.grey.shade200),
      ),
    );
  }
}
