import 'package:flutter/material.dart';
import '../../data/repositories/cart_repository.dart';
import 'cart_badge.dart';

class CustomAppBar extends StatelessWidget implements PreferredSizeWidget {
  final String title;
  final bool showCartBadge;
  final VoidCallback? onCartTap;

  const CustomAppBar({
    super.key,
    required this.title,
    this.showCartBadge = true,
    this.onCartTap,
  });

  @override
  Widget build(BuildContext context) {
    final cartRepository = CartRepository();

    return AppBar(
      title: Text(title),
      actions: [
        if (showCartBadge && onCartTap != null)
          CartBadge(
            itemCount: cartRepository.totalItems,
            onTap: onCartTap!,
          ),
        const SizedBox(width: 8),
      ],
    );
  }

  @override
  Size get preferredSize => const Size.fromHeight(kToolbarHeight);
}
