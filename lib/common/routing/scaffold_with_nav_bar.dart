import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:news_app/common/icons/news__icons_icons.dart';

class ScaffoldWithNavBar extends StatelessWidget {
  final StatefulNavigationShell navigationShell;

  const ScaffoldWithNavBar({super.key, required this.navigationShell});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: navigationShell,
      bottomNavigationBar: Padding(
        padding: const EdgeInsets.only(left: 19, right: 19, bottom: 19),
        child: SizedBox(
          height: 84,

          child: Material(
            color: Theme.of(context).colorScheme.surfaceContainer,
            shape: RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(16),
              side: BorderSide(
                color: Theme.of(context).colorScheme.outlineVariant,
                width: .5,
              ),
            ),
            elevation: 50,
            shadowColor: Colors.black.withValues(alpha: .15),
            child: SafeArea(
              top: false,
              child: Row(
                mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                children: [
                  _NavBarItem(
                    icon: NewsIcons.news,
                    selectedIcon: NewsIcons.news,
                    isSelected: navigationShell.currentIndex == 0,
                    onTap: () => navigationShell.goBranch(0),
                  ),
                  _NavBarItem(
                    icon: NewsIcons.favourites,
                    selectedIcon: NewsIcons.favourites,
                    size: 28 * 1.3,
                    isSelected: navigationShell.currentIndex == 1,
                    onTap: () => navigationShell.goBranch(1),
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

class _NavBarItem extends StatelessWidget {
  final IconData icon;
  final IconData selectedIcon;
  final bool isSelected;
  final VoidCallback onTap;
  final double? size;

  const _NavBarItem({
    required this.icon,
    required this.selectedIcon,
    required this.isSelected,
    required this.onTap,
    this.size,
  });

  @override
  Widget build(BuildContext context) {
    final colorScheme = Theme.of(context).colorScheme;

    return Expanded(
      child: SizedBox(
        height: double.infinity,
        child: InkWell(
          onTap: onTap,
          borderRadius: BorderRadius.circular(16),
          child: Align(
            alignment: Alignment.topCenter,

            child: Padding(
              padding: const EdgeInsets.only(top: 28),
              child: Icon(
                isSelected ? selectedIcon : icon,
                color: isSelected
                    ? const Color(0xFF2F78FF)
                    : colorScheme.onSurfaceVariant,
                size: size ?? 28,
              ),
            ),
          ),
        ),
      ),
    );
  }
}
