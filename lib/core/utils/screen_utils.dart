import 'package:flutter/material.dart';
import 'package:lucide_icons/lucide_icons.dart';
import '../theme/pawlex_colors.dart';

class ScreenUtils {
  static Widget getPrefixIcon(String type, {bool disabled = false, double size = 18}) {
    IconData icon;
    switch (type) {
      case 'user':
        icon = LucideIcons.user;
        break;
      case 'email':
        icon = LucideIcons.mail;
        break;
      case 'phone':
        icon = LucideIcons.phone;
        break;
      case 'role':
        icon = LucideIcons.shieldAlert;
        break;
      case 'dog':
        icon = LucideIcons.footprints;
        break;
      default:
        icon = LucideIcons.info;
    }

    return Container(
      margin: const EdgeInsets.only(left: 12, right: 8),
      child: Icon(
        icon,
        color: disabled ? PawlexColors.textMuted : PawlexColors.brand,
        size: size,
      ),
    );
  }
}
