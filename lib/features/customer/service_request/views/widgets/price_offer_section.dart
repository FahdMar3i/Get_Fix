import 'package:flutter/material.dart';
import 'package:get_fix/core/utils/styles/app_text_styles.dart';

class PriceOfferSection extends StatelessWidget {
  final TextEditingController controller;
  const PriceOfferSection({super.key, required this.controller});

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            Text(
              "Your Price Offer",
              style: AppTextStyles.title20BlackBold.copyWith(fontSize: 18),
            ),
            Text(
              "Fixed Labor",
              style: AppTextStyles.title16Grey.copyWith(
                fontSize: 12,
                fontWeight: FontWeight.w600,
                color: const Color(0xFFEAB308),
              ),
            ),
          ],
        ),
        const SizedBox(height: 12),
        Container(
          decoration: BoxDecoration(
            color: Colors.white,
            borderRadius: BorderRadius.circular(24),
            border: Border.all(color: const Color(0xFFF1F5F9)),
            boxShadow: [
              BoxShadow(
                color: Colors.black.withOpacity(0.04),
                blurRadius: 20,
                offset: const Offset(0, 8),
              ),
            ],
          ),
          child: Row(
            children: [
              Container(
                margin: const EdgeInsets.only(left: 12),
                padding: const EdgeInsets.all(12),
                decoration: BoxDecoration(
                  color: const Color(0xFFF1F5F9),
                  borderRadius: BorderRadius.circular(16),
                ),
                child: const Icon(Icons.payments_rounded, color: Color(0xFF64748B), size: 24),
              ),
              Expanded(
                child: TextField(
                  controller: controller,
                  keyboardType: TextInputType.number,
                  textAlign: TextAlign.right,
                  style: AppTextStyles.title18Black.copyWith(
                    fontWeight: FontWeight.w900,
                    fontSize: 28,
                    color: Colors.black,
                  ),
                  decoration: InputDecoration(
                    suffixIcon: Padding(
                      padding: const EdgeInsets.only(right: 20, left: 8),
                      child: Text(
                        "EGP",
                        style: AppTextStyles.title16Black.copyWith(
                          fontWeight: FontWeight.w900,
                          color: const Color(0xFF94A3B8),
                          fontSize: 16,
                        ),
                      ),
                    ),
                    suffixIconConstraints: const BoxConstraints(minWidth: 0, minHeight: 0),
                    hintText: "0.00",
                    hintStyle: AppTextStyles.title18Black.copyWith(
                      fontWeight: FontWeight.w900,
                      fontSize: 28,
                      color: const Color(0xFFCBD5E1),
                    ),
                    border: InputBorder.none,
                    contentPadding: const EdgeInsets.symmetric(vertical: 24),
                  ),
                ),
              ),
            ],
          ),
        ),
        const SizedBox(height: 12),
        Container(
          padding: const EdgeInsets.all(12),
          decoration: BoxDecoration(
            color: const Color(0xFFFEF9C3),
            borderRadius: BorderRadius.circular(12),
          ),
          child: Row(
            children: [
              const Icon(Icons.lightbulb_outline_rounded, size: 16, color: Color(0xFF854D0E)),
              const SizedBox(width: 8),
              Expanded(
                child: Text(
                  "Pro tip: Setting a fair price gets you 3x faster responses.",
                  style: AppTextStyles.title16Grey.copyWith(
                    fontSize: 12,
                    color: const Color(0xFF854D0E),
                    fontWeight: FontWeight.w500,
                  ),
                ),
              ),
            ],
          ),
        ),
      ],
    );
  }
}
