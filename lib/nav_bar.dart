import 'package:flutter/material.dart';

import 'app_theme.dart';
import 'widgets.dart';

class NavBar extends StatelessWidget {
  const NavBar({super.key, required this.items, required this.onHome});

  /// Label -> callback that scrolls to that section.
  final Map<String, VoidCallback> items;
  final VoidCallback onHome;

  @override
  Widget build(BuildContext context) {
    final wide = isWide(context);
    return Container(
      height: 68,
      decoration: const BoxDecoration(
        color: Color(0xEB0A1128),
        border: Border(bottom: BorderSide(color: AppColors.border)),
      ),
      child: Center(
        child: ConstrainedBox(
          constraints: const BoxConstraints(maxWidth: 1100),
          child: Padding(
            padding: EdgeInsets.symmetric(horizontal: wide ? 32 : 20),
            child: Row(
              children: [
                InkWell(
                  onTap: onHome,
                  borderRadius: BorderRadius.circular(8),
                  child: const Padding(
                    padding: EdgeInsets.symmetric(horizontal: 4, vertical: 6),
                    child: Text.rich(
                      TextSpan(
                        text: 'AA',
                        style: TextStyle(
                          fontSize: 22,
                          fontWeight: FontWeight.w900,
                        ),
                        children: [
                          TextSpan(
                            text: '.',
                            style: TextStyle(color: AppColors.accent),
                          ),
                        ],
                      ),
                    ),
                  ),
                ),
                const Spacer(),
                if (wide) ...[
                  for (final entry in items.entries)
                    Padding(
                      padding: const EdgeInsets.only(left: 4),
                      child: TextButton(
                        onPressed: entry.value,
                        style: TextButton.styleFrom(
                          foregroundColor: AppColors.muted,
                          padding: const EdgeInsets.symmetric(horizontal: 14),
                        ),
                        child: Text(
                          entry.key,
                          style: const TextStyle(
                            fontSize: 15,
                            fontWeight: FontWeight.w600,
                          ),
                        ),
                      ),
                    ),
                ] else
                  PopupMenuButton<String>(
                    icon: const Icon(Icons.menu),
                    color: AppColors.surfaceHigh,
                    onSelected: (label) => items[label]?.call(),
                    itemBuilder: (context) => [
                      for (final label in items.keys)
                        PopupMenuItem<String>(value: label, child: Text(label)),
                    ],
                  ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
