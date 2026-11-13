/// Authentication provider types
enum AuthProvider {
  email,
  google,
  apple,
  facebook;

  /// Convert enum to string for storage
  String toValue() {
    return name;
  }

  /// Create enum from string value
  static AuthProvider fromValue(String value) {
    return AuthProvider.values.firstWhere(
      (e) => e.name == value.toLowerCase(),
      orElse: () => AuthProvider.email,
    );
  }

  /// Display name for UI
  String get displayName {
    switch (this) {
      case AuthProvider.email:
        return 'Email';
      case AuthProvider.google:
        return 'Google';
      case AuthProvider.apple:
        return 'Apple';
      case AuthProvider.facebook:
        return 'Facebook';
    }
  }

  /// Icon name for UI (you can use this with your icon library)
  String get iconName {
    switch (this) {
      case AuthProvider.email:
        return 'email';
      case AuthProvider.google:
        return 'google';
      case AuthProvider.apple:
        return 'apple';
      case AuthProvider.facebook:
        return 'facebook';
    }
  }
}

/// User subscription types
enum SubscriptionType {
  free,
  premium,
  pro;

  /// Convert enum to string for storage
  String toValue() {
    return name;
  }

  /// Create enum from string value
  static SubscriptionType fromValue(String value) {
    return SubscriptionType.values.firstWhere(
      (e) => e.name == value.toLowerCase(),
      orElse: () => SubscriptionType.free,
    );
  }

  /// Display name for UI
  String get displayName {
    switch (this) {
      case SubscriptionType.free:
        return 'Free';
      case SubscriptionType.premium:
        return 'Premium';
      case SubscriptionType.pro:
        return 'Pro';
    }
  }

  /// Check if subscription is premium or higher
  bool get isPremium {
    return this == SubscriptionType.premium || this == SubscriptionType.pro;
  }

  /// Check if subscription is free
  bool get isFree {
    return this == SubscriptionType.free;
  }

  /// Get subscription level (for comparison)
  int get level {
    switch (this) {
      case SubscriptionType.free:
        return 0;
      case SubscriptionType.premium:
        return 1;
      case SubscriptionType.pro:
        return 2;
    }
  }

  /// Check if this subscription is higher than another
  bool isHigherThan(SubscriptionType other) {
    return level > other.level;
  }

  /// Get color for UI
  String get colorHex {
    switch (this) {
      case SubscriptionType.free:
        return '#9E9E9E'; // Gray
      case SubscriptionType.premium:
        return '#FFD700'; // Gold
      case SubscriptionType.pro:
        return '#9C27B0'; // Purple
    }
  }
}
