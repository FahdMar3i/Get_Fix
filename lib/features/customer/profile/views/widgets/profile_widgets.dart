import 'package:animate_do/animate_do.dart';
import 'package:flutter/material.dart';
import 'package:get_fix/core/utils/colors/app_colors.dart';
import 'package:get_fix/core/utils/styles/app_text_styles.dart';

// ─────────────────────────────────────────────────────────────────────────────
// Stats bar widget — shows booking count, reviews, etc.
// ─────────────────────────────────────────────────────────────────────────────
class ProfileStatsBar extends StatelessWidget {
  final int bookingsCount;
  final int reviewsCount;

  const ProfileStatsBar({
    super.key,
    required this.bookingsCount,
    required this.reviewsCount,
  });

  @override
  Widget build(BuildContext context) {
    return FadeInUp(
      delay: const Duration(milliseconds: 300),
      child: Container(
        margin: const EdgeInsets.symmetric(horizontal: 20),
        padding: const EdgeInsets.symmetric(vertical: 18, horizontal: 12),
        decoration: BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.circular(20),
          boxShadow: [
            BoxShadow(
              color: Colors.black.withOpacity(0.07),
              blurRadius: 20,
              offset: const Offset(0, 6),
            ),
          ],
        ),
        child: Row(
          children: [
            _StatItem(
              icon: Icons.construction_rounded,
              label: 'Bookings',
              value: bookingsCount.toString(),
              color: const Color(0xFF3B82F6),
            ),
            _buildDivider(),
            _StatItem(
              icon: Icons.star_rounded,
              label: 'Reviews',
              value: reviewsCount.toString(),
              color: AppColors.primary,
            ),
            _buildDivider(),
            const _StatItem(
              icon: Icons.verified_rounded,
              label: 'Status',
              value: 'Active',
              color: Color(0xFF22C55E),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildDivider() => Container(
        width: 1,
        height: 40,
        color: const Color(0xFFE2E8F0),
      );
}

class _StatItem extends StatelessWidget {
  final IconData icon;
  final String label;
  final String value;
  final Color color;

  const _StatItem({
    required this.icon,
    required this.label,
    required this.value,
    required this.color,
  });

  @override
  Widget build(BuildContext context) {
    return Expanded(
      child: Column(
        children: [
          Icon(icon, color: color, size: 22),
          const SizedBox(height: 6),
          Text(
            value,
            style: AppTextStyles.title18Black.copyWith(
              fontWeight: FontWeight.w900,
              fontSize: 18,
            ),
          ),
          Text(
            label,
            style: AppTextStyles.title16Grey.copyWith(
              fontSize: 11,
              color: const Color(0xFF94A3B8),
            ),
          ),
        ],
      ),
    );
  }
}

// ─────────────────────────────────────────────────────────────────────────────
// Section title
// ─────────────────────────────────────────────────────────────────────────────
class ProfileSectionTitle extends StatelessWidget {
  final String title;
  final int delay;

  const ProfileSectionTitle({super.key, required this.title, this.delay = 0});

  @override
  Widget build(BuildContext context) {
    return FadeInLeft(
      delay: Duration(milliseconds: delay),
      child: Padding(
        padding: const EdgeInsets.only(bottom: 12),
        child: Text(
          title,
          style: AppTextStyles.title18Black.copyWith(
            fontWeight: FontWeight.w900,
            letterSpacing: 0.3,
            fontSize: 16,
          ),
        ),
      ),
    );
  }
}

// ─────────────────────────────────────────────────────────────────────────────
// Info card for phone / city
// ─────────────────────────────────────────────────────────────────────────────
class InfoCard extends StatelessWidget {
  final IconData icon;
  final String title;
  final String value;
  final int index;
  final Color? iconColor;
  final Color? iconBg;

  const InfoCard({
    super.key,
    required this.icon,
    required this.title,
    required this.value,
    this.index = 0,
    this.iconColor,
    this.iconBg,
  });

  @override
  Widget build(BuildContext context) {
    return FadeInLeft(
      delay: Duration(milliseconds: 400 + (index * 80)),
      duration: const Duration(milliseconds: 500),
      child: Container(
        margin: const EdgeInsets.only(bottom: 12),
        padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 14),
        decoration: BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.circular(18),
          border: Border.all(color: const Color(0xFFF1F5F9)),
          boxShadow: [
            BoxShadow(
              color: Colors.black.withOpacity(0.04),
              blurRadius: 12,
              offset: const Offset(0, 4),
            ),
          ],
        ),
        child: Row(
          children: [
            Container(
              padding: const EdgeInsets.all(10),
              decoration: BoxDecoration(
                color: iconBg ?? const Color(0xFFFFF7C0),
                borderRadius: BorderRadius.circular(12),
              ),
              child: Icon(icon,
                  color: iconColor ?? const Color(0xFF0F172A), size: 20),
            ),
            const SizedBox(width: 14),
            Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  title,
                  style: AppTextStyles.title16Grey.copyWith(
                    fontSize: 11,
                    letterSpacing: 0.5,
                    color: const Color(0xFF94A3B8),
                    fontWeight: FontWeight.bold,
                  ),
                ),
                const SizedBox(height: 2),
                Text(
                  value,
                  style: AppTextStyles.title16BlackBold.copyWith(fontSize: 15),
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }
}

// ─────────────────────────────────────────────────────────────────────────────
// Action tile for settings, history, etc.
// ─────────────────────────────────────────────────────────────────────────────
class ActionTile extends StatelessWidget {
  final IconData icon;
  final String title;
  final VoidCallback onTap;
  final Color? color;
  final int index;
  final String? badge;

  const ActionTile({
    super.key,
    required this.icon,
    required this.title,
    required this.onTap,
    this.color,
    this.index = 0,
    this.badge,
  });

  @override
  Widget build(BuildContext context) {
    final isDestructive = color != null;
    return FadeInUp(
      delay: Duration(milliseconds: 500 + (index * 80)),
      duration: const Duration(milliseconds: 500),
      child: Container(
        margin: const EdgeInsets.only(bottom: 10),
        child: Material(
          color: Colors.transparent,
          child: InkWell(
            onTap: onTap,
            borderRadius: BorderRadius.circular(18),
            child: Ink(
              padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 14),
              decoration: BoxDecoration(
                color: isDestructive
                    ? const Color(0xFFFFF1F2)
                    : Colors.white,
                borderRadius: BorderRadius.circular(18),
                border: Border.all(
                  color: isDestructive
                      ? const Color(0xFFFECACA)
                      : const Color(0xFFF1F5F9),
                ),
                boxShadow: [
                  BoxShadow(
                    color: Colors.black.withOpacity(0.025),
                    blurRadius: 10,
                    offset: const Offset(0, 4),
                  ),
                ],
              ),
              child: Row(
                children: [
                  Container(
                    padding: const EdgeInsets.all(10),
                    decoration: BoxDecoration(
                      color: isDestructive
                          ? const Color(0xFFFECACA)
                          : const Color(0xFFF8FAFC),
                      borderRadius: BorderRadius.circular(12),
                    ),
                    child: Icon(
                      icon,
                      color: isDestructive
                          ? (color ?? Colors.redAccent)
                          : const Color(0xFF0F172A),
                      size: 20,
                    ),
                  ),
                  const SizedBox(width: 14),
                  Expanded(
                    child: Text(
                      title,
                      style: AppTextStyles.title16BlackBold.copyWith(
                        fontSize: 15,
                        color: isDestructive
                            ? (color ?? Colors.redAccent)
                            : const Color(0xFF0F172A),
                      ),
                    ),
                  ),
                  if (badge != null)
                    Container(
                      padding: const EdgeInsets.symmetric(
                          horizontal: 8, vertical: 3),
                      decoration: BoxDecoration(
                        color: AppColors.primary,
                        borderRadius: BorderRadius.circular(12),
                      ),
                      child: Text(
                        badge!,
                        style: AppTextStyles.title16Grey.copyWith(
                          fontSize: 11,
                          color: Colors.black,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                    )
                  else
                    Icon(
                      Icons.arrow_forward_ios_rounded,
                      color: isDestructive
                          ? (color ?? Colors.redAccent).withOpacity(0.5)
                          : const Color(0xFFCBD5E1),
                      size: 14,
                    ),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }
}
