import 'package:flutter/material.dart';
import 'package:get_fix/core/utils/styles/app_text_styles.dart';

class SearchServicesWidget extends StatelessWidget {
  const SearchServicesWidget({super.key});

  @override
  Widget build(BuildContext context) {
    return Container(
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(16),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(0.04),
            blurRadius: 10,
            offset: const Offset(0, 4),
          ),
        ],
      ),
      child: TextField(
        decoration: InputDecoration(
          hintText: "Search for services (Plumbing, Electric...",
          hintStyle: AppTextStyles.title16Grey.copyWith(fontSize: 14),
          prefixIcon: const Icon(Icons.search, color: Color(0xFF64748B), size: 24),
          border: OutlineInputBorder(
            borderRadius: BorderRadius.circular(16),
            borderSide: BorderSide.none,
          ),
          filled: true,
          fillColor: Colors.white,
          contentPadding: const EdgeInsets.symmetric(vertical: 16),
        ),
      ),
    );
  }
}
