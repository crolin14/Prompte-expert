import 'package:flutter/material.dart';

class SimpleBottomNavigation extends StatefulWidget {
  final int currentIndex;
  final Function(int) onTap;
  final List<SimpleNavItem> items;

  const SimpleBottomNavigation({
    super.key,
    required this.currentIndex,
    required this.onTap,
    required this.items,
  });

  @override
  State<SimpleBottomNavigation> createState() => _SimpleBottomNavigationState();
}

class _SimpleBottomNavigationState extends State<SimpleBottomNavigation> {
  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.only(
        left: 16.0,
        right: 16.0,
        bottom: 24.0, // Espacement pour l'effet flottant
      ),
      child: Container(
        height: 70, // Hauteur réduite pour éviter l'overflow
        decoration: BoxDecoration(
          gradient: LinearGradient(
            begin: Alignment.topCenter,
            end: Alignment.bottomCenter,
            colors: [
              const Color(0xFF1E1E3F).withValues(alpha: 0.85),
              const Color(0xFF0F0F23).withValues(alpha: 0.90),
            ],
          ),
          borderRadius: BorderRadius.circular(
            30,
          ), // Arrondi pour l'effet flottant
          boxShadow: [
            BoxShadow(
              color: Colors.black.withValues(alpha: 0.3),
              blurRadius: 30,
              offset: const Offset(0, 4),
            ),
            BoxShadow(
              color: const Color(
                0xFF4da6ff,
              ).withValues(alpha: 0.05), // Lueur bleue très subtile
              blurRadius: 40,
              offset: const Offset(0, 0),
            ),
          ],
        ),
        child: Padding(
          padding: const EdgeInsets.symmetric(
            horizontal: 12,
            vertical: 8,
          ), // Padding réduit
          child: Row(
            mainAxisAlignment: MainAxisAlignment.spaceAround,
            children: widget.items.asMap().entries.map((entry) {
              final index = entry.key;
              final item = entry.value;
              final isActive = index == widget.currentIndex;

              return Expanded(
                child: GestureDetector(
                  onTap: () => widget.onTap(index),
                  behavior: HitTestBehavior.opaque,
                  child: Container(
                    height: 54, // Hauteur optimisée pour éviter l'overflow
                    padding: const EdgeInsets.symmetric(
                      horizontal: 4,
                    ), // Padding horizontal réduit
                    child: Column(
                      mainAxisAlignment: MainAxisAlignment.center,
                      mainAxisSize: MainAxisSize.min,
                      children: [
                        // Icon container avec design flottant
                        Container(
                          width: 36,
                          height: 36,
                          decoration: BoxDecoration(
                            color: isActive
                                ? const Color(0xFF4da6ff).withValues(alpha: 0.2)
                                : Colors.transparent,
                            borderRadius: BorderRadius.circular(18),
                            border: isActive
                                ? Border.all(
                                    color: const Color(0xFF4da6ff),
                                    width: 1.5,
                                  )
                                : null,
                          ),
                          child: Icon(
                            item.icon,
                            size: 20, // Taille d'icône réduite
                            color: isActive
                                ? const Color(0xFF4da6ff)
                                : Colors.grey[400],
                          ),
                        ),

                        const SizedBox(height: 2), // Espacement réduit
                        // Text avec protection contre l'overflow
                        Flexible(
                          child: Text(
                            item.label,
                            style: TextStyle(
                              fontSize: 10, // Taille de police réduite
                              fontWeight: isActive
                                  ? FontWeight.bold
                                  : FontWeight.normal,
                              color: isActive
                                  ? const Color(0xFF4da6ff)
                                  : Colors.grey[500],
                            ),
                            textAlign: TextAlign.center,
                            maxLines: 1,
                            overflow: TextOverflow.ellipsis,
                          ),
                        ),
                      ],
                    ),
                  ),
                ),
              );
            }).toList(),
          ),
        ),
      ),
    );
  }
}

class SimpleNavItem {
  final IconData icon;
  final String label;

  const SimpleNavItem({required this.icon, required this.label});
}
