import 'package:flutter/material.dart';
import 'package:app_ru_reverso/core/theme/app_theme.dart';

class UtfprNavDestination {
  const UtfprNavDestination({
    required this.label,
    required this.icon,
    required this.activeIcon,
  });

  final String label;
  final IconData icon;
  final IconData activeIcon;
}

class UtfprBottomNavigationBar extends StatelessWidget {
  const UtfprBottomNavigationBar({
    super.key,
    required this.currentIndex,
    required this.onTap,
  });

  final int currentIndex;
  final ValueChanged<int> onTap;

  static const List<UtfprNavDestination> _destinations = [
    UtfprNavDestination(
      label: 'Aluno',
      icon: Icons.badge_outlined,
      activeIcon: Icons.badge,
    ),
    UtfprNavDestination(
      label: 'Horários',
      icon: Icons.access_time_outlined,
      activeIcon: Icons.access_time_filled,
    ),
    UtfprNavDestination(
      label: 'Boletim',
      icon: Icons.assignment_outlined,
      activeIcon: Icons.assignment,
    ),
    UtfprNavDestination(
      label: 'RU',
      icon: Icons.qr_code_2_rounded,
      activeIcon: Icons.qr_code_2_rounded,
    ),
    UtfprNavDestination(
      label: 'Menu',
      icon: Icons.menu_rounded,
      activeIcon: Icons.menu_open_rounded,
    ),
  ];

  @override
  Widget build(BuildContext context) {
    return Container(
      decoration: BoxDecoration(
        color: AppColors.surface,
        border: Border(
          top: BorderSide(
            color: Colors.white.withValues(alpha: 0.06),
            width: 1,
          ),
        ),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withValues(alpha: 0.35),
            blurRadius: 12,
            offset: const Offset(0, -2),
          ),
        ],
      ),
      child: SafeArea(
        top: false,
        child: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 8),
          child: Row(
            mainAxisAlignment: MainAxisAlignment.spaceAround,
            children: List.generate(
              _destinations.length,
              (index) => Expanded(
                child: _UtfprBottomNavItem(
                  destination: _destinations[index],
                  isSelected: currentIndex == index,
                  onTap: () => onTap(index),
                ),
              ),
            ),
          ),
        ),
      ),
    );
  }
}

class _UtfprBottomNavItem extends StatelessWidget {
  const _UtfprBottomNavItem({
    required this.destination,
    required this.isSelected,
    required this.onTap,
  });

  final UtfprNavDestination destination;
  final bool isSelected;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    return InkWell(
      onTap: onTap,
      borderRadius: BorderRadius.circular(16),
      splashColor: AppColors.utfprYellow.withValues(alpha: 0.15),
      highlightColor: Colors.transparent,
      child: Padding(
        padding: const EdgeInsets.symmetric(vertical: 4),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            AnimatedContainer(
              duration: const Duration(milliseconds: 220),
              curve: Curves.easeOutCubic,
              padding: EdgeInsets.symmetric(
                horizontal: isSelected ? 16 : 10,
                vertical: 5,
              ),
              decoration: BoxDecoration(
                color: isSelected ? AppColors.utfprYellow : Colors.transparent,
                borderRadius: BorderRadius.circular(999),
              ),
              child: Icon(
                isSelected ? destination.activeIcon : destination.icon,
                size: 22,
                color: isSelected
                    ? AppColors.textOnYellow
                    : AppColors.textSecondary,
              ),
            ),
            const SizedBox(height: 4),
            Text(
              destination.label,
              maxLines: 1,
              overflow: TextOverflow.ellipsis,
              style: TextStyle(
                fontSize: 12,
                fontWeight: isSelected ? FontWeight.w700 : FontWeight.w500,
                color: isSelected
                    ? AppColors.textPrimary
                    : AppColors.textSecondary,
              ),
            ),
          ],
        ),
      ),
    );
  }
}

