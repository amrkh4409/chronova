import 'package:chronova/core/enums/auth_enums.dart';

class AuthUserEntity {
  final String uid;
  final String email;
  final String fullName;
  final String? displayName;
  final String? photoUrl;
  final bool emailVerified;
  final AuthProvider provider;
  final SubscriptionType subscriptionType;
  final DateTime createdAt;
  final DateTime? subscriptionStartDate;
  final DateTime? subscriptionExpiryDate;

  AuthUserEntity({
    required this.uid,
    required this.email,
    required this.fullName,
    this.displayName,
    this.photoUrl,
    required this.emailVerified,
    this.provider = AuthProvider.email,
    this.subscriptionType = SubscriptionType.free,
    required this.createdAt,
    this.subscriptionStartDate,
    this.subscriptionExpiryDate,
  });

  AuthUserEntity copyWith({
    String? uid,
    String? email,
    String? fullName,
    String? displayName,
    String? photoUrl,
    bool? emailVerified,
    AuthProvider? provider,
    SubscriptionType? subscriptionType,
    DateTime? createdAt,
    DateTime? subscriptionStartDate,
    DateTime? subscriptionExpiryDate,
  }) {
    return AuthUserEntity(
      uid: uid ?? this.uid,
      email: email ?? this.email,
      fullName: fullName ?? this.fullName,
      displayName: displayName ?? this.displayName,
      photoUrl: photoUrl ?? this.photoUrl,
      emailVerified: emailVerified ?? this.emailVerified,
      provider: provider ?? this.provider,
      subscriptionType: subscriptionType ?? this.subscriptionType,
      createdAt: createdAt ?? this.createdAt,
      subscriptionStartDate: subscriptionStartDate ?? this.subscriptionStartDate,
      subscriptionExpiryDate: subscriptionExpiryDate ?? this.subscriptionExpiryDate,
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'uid': uid,
      'email': email,
      'fullName': fullName,
      'displayName': displayName,
      'photoUrl': photoUrl,
      'emailVerified': emailVerified,
      'provider': provider.toValue(),
      'subscriptionType': subscriptionType.toValue(),
      'createdAt': createdAt.toIso8601String(),
      'subscriptionStartDate': subscriptionStartDate?.toIso8601String(),
      'subscriptionExpiryDate': subscriptionExpiryDate?.toIso8601String(),
    };
  }

  factory AuthUserEntity.fromJson(Map<String, dynamic> json) {
    return AuthUserEntity(
      uid: json['uid'] as String,
      email: json['email'] as String,
      fullName: json['fullName'] as String? ?? '',
      displayName: json['displayName'] as String?,
      photoUrl: json['photoUrl'] as String?,
      emailVerified: json['emailVerified'] as bool? ?? false,
      provider: json['provider'] != null
          ? AuthProvider.fromValue(json['provider'] as String)
          : AuthProvider.email,
      subscriptionType: json['subscriptionType'] != null
          ? SubscriptionType.fromValue(json['subscriptionType'] as String)
          : SubscriptionType.free,
      createdAt: json['createdAt'] != null
          ? DateTime.parse(json['createdAt'] as String)
          : DateTime.now(),
      subscriptionStartDate: json['subscriptionStartDate'] != null
          ? DateTime.parse(json['subscriptionStartDate'] as String)
          : null,
      subscriptionExpiryDate: json['subscriptionExpiryDate'] != null
          ? DateTime.parse(json['subscriptionExpiryDate'] as String)
          : null,
    );
  }

  // Helper methods
  bool get isPremium => subscriptionType.isPremium;
  bool get isFree => subscriptionType.isFree;
  
  // Get provider display name
  String get providerDisplayName => provider.displayName;
  
  // Get subscription display name
  String get subscriptionDisplayName => subscriptionType.displayName;
  
  // Check if subscription is active (not expired)
  bool get isSubscriptionActive {
    if (subscriptionExpiryDate == null) return false;
    return DateTime.now().isBefore(subscriptionExpiryDate!);
  }
  
  // Check if subscription has expired
  bool get isSubscriptionExpired {
    if (subscriptionExpiryDate == null) return false;
    return DateTime.now().isAfter(subscriptionExpiryDate!);
  }
  
  // Get days remaining in subscription
  int? get subscriptionDaysRemaining {
    if (subscriptionExpiryDate == null) return null;
    final now = DateTime.now();
    if (now.isAfter(subscriptionExpiryDate!)) return 0;
    return subscriptionExpiryDate!.difference(now).inDays;
  }
  
  // Get subscription duration in days
  int? get subscriptionDurationDays {
    if (subscriptionStartDate == null || subscriptionExpiryDate == null) return null;
    return subscriptionExpiryDate!.difference(subscriptionStartDate!).inDays;
  }
  
  // Check if subscription is expiring soon (within 7 days)
  bool get isSubscriptionExpiringSoon {
    final daysRemaining = subscriptionDaysRemaining;
    if (daysRemaining == null) return false;
    return daysRemaining > 0 && daysRemaining <= 7;
  }
}
