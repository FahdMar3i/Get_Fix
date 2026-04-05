import 'package:flutter/material.dart';
import 'package:get_fix/core/utils/colors/app_colors.dart';
import 'package:get_fix/core/utils/styles/app_text_styles.dart';

class CustomerAppBar extends StatelessWidget implements PreferredSizeWidget {
  final String userName;
  final String? userImageUrl;

  const CustomerAppBar({
    super.key,
    required this.userName,
    this.userImageUrl,
  });

  @override
  Widget build(BuildContext context) {
    return AppBar(
      elevation: 0,
      backgroundColor: Colors.transparent,
      surfaceTintColor: Colors.transparent,
      leading: IconButton(
        onPressed: () {},
        icon: const Icon(Icons.menu, color: Colors.black, size: 28),
      ),
      title: Text(
        "Welcome, ${userName.split(' ').first}",
        style: AppTextStyles.title24BlackBold.copyWith(fontSize: 22, color: Colors.black87),
      ),
      centerTitle: true,
      actions: [
        Padding(
          padding: const EdgeInsets.only(right: 16),
          child: GestureDetector(
            onTap: () {
              // Navigate to profile or show dialog
            },
            child: Container(
              padding: const EdgeInsets.all(2),
              decoration: BoxDecoration(
                color: AppColors.primary.withOpacity(0.2),
                shape: BoxShape.circle,
              ),
              child: CircleAvatar(
                radius: 20,
                backgroundColor: AppColors.primary,
                backgroundImage: userImageUrl != null && userImageUrl!.isNotEmpty
                    ? NetworkImage(userImageUrl!)
                    : null,
                child: userImageUrl == null || userImageUrl!.isEmpty
                    ? const Icon(Icons.person, color: Colors.white, size: 24)
                    : null,
              ),
            ),
          ),
        ),
      ],
    );
  }

  @override
  Size get preferredSize => const Size.fromHeight(kToolbarHeight);
}
