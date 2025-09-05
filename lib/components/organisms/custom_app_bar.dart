import 'package:flutter/material.dart';

class CustomAppBar extends StatelessWidget implements PreferredSizeWidget {
  final String title;
  final List<Widget>? actions;
  final bool showLogo;
  final VoidCallback? onSearchPressed;
  final VoidCallback? onCartPressed;
  final VoidCallback? onProfilePressed;
  final int cartItemCount;

  const CustomAppBar({
    super.key,
    required this.title,
    this.actions,
    this.showLogo = true,
    this.onSearchPressed,
    this.onCartPressed,
    this.onProfilePressed,
    this.cartItemCount = 0,
  });

  @override
  Widget build(BuildContext context) {
    const Color primaryGreen = Color(0xFF2E7D32);

    return AppBar(
      backgroundColor: Colors.white,
      elevation: 0,
      title: showLogo
          ? Row(
              children: [
                Image.asset(
                  'assets/imagens/LogoFeiraGreen.png',
                  height: 35,
                ),
                const SizedBox(width: 8),
              ],
            )
          : Text(title),
      actions: actions ?? [
        if (onSearchPressed != null)
          IconButton(
            icon: Icon(Icons.search, color: primaryGreen),
            onPressed: onSearchPressed,
          ),
        if (onCartPressed != null)
          Stack(
            children: [
              IconButton(
                icon: Icon(Icons.shopping_cart, color: primaryGreen),
                onPressed: onCartPressed,
              ),
              if (cartItemCount > 0)
                Positioned(
                  right: 8,
                  top: 8,
                  child: Container(
                    padding: const EdgeInsets.all(2),
                    decoration: BoxDecoration(
                      color: Colors.red,
                      borderRadius: BorderRadius.circular(6),
                    ),
                    constraints: const BoxConstraints(
                      minWidth: 12,
                      minHeight: 12,
                    ),
                    child: Text(
                      cartItemCount.toString(),
                      style: const TextStyle(
                        color: Colors.white,
                        fontSize: 8,
                        fontWeight: FontWeight.bold,
                      ),
                      textAlign: TextAlign.center,
                    ),
                  ),
                ),
            ],
          ),
        if (onProfilePressed != null)
          IconButton(
            icon: Icon(Icons.person, color: primaryGreen),
            onPressed: onProfilePressed,
          ),
        const SizedBox(width: 8),
      ],
    );
  }

  @override
  Size get preferredSize => const Size.fromHeight(kToolbarHeight);
}
