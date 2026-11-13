import 'package:flutter/material.dart';

class ProfilePictureHelper {
  /// Get initials from a full name (first letter of first and last name)
  static String getInitials(String fullName) {
    if (fullName.trim().isEmpty) return '?';
    
    final parts = fullName.trim().split(' ');
    if (parts.length == 1) {
      return parts[0][0].toUpperCase();
    }
    
    // Get first letter of first name and last name
    return '${parts.first[0]}${parts.last[0]}'.toUpperCase();
  }

  /// Generate a color based on the user's name (consistent color for same name)
  static Color getColorFromName(String name) {
    if (name.isEmpty) return Colors.grey;
    
    final colors = [
      const Color(0xFF6366F1), // Indigo
      const Color(0xFF8B5CF6), // Purple
      const Color(0xFFEC4899), // Pink
      const Color(0xFFF59E0B), // Amber
      const Color(0xFF10B981), // Emerald
      const Color(0xFF3B82F6), // Blue
      const Color(0xFF14B8A6), // Teal
      const Color(0xFFF97316), // Orange
    ];
    
    // Use hash code to get consistent color
    final index = name.hashCode.abs() % colors.length;
    return colors[index];
  }

  /// Build a circular avatar with initials
  static Widget buildInitialsAvatar({
    required String fullName,
    required double size,
    double fontSize = 24,
  }) {
    final initials = getInitials(fullName);
    final color = getColorFromName(fullName);

    return Container(
      width: size,
      height: size,
      decoration: BoxDecoration(
        shape: BoxShape.circle,
        color: color,
      ),
      child: Center(
        child: Text(
          initials,
          style: TextStyle(
            color: Colors.white,
            fontSize: fontSize,
            fontWeight: FontWeight.bold,
          ),
        ),
      ),
    );
  }
}
