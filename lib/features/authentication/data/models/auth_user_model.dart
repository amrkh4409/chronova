import 'package:chronova/core/enums/auth_enums.dart';

class AuthUserModel {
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

  AuthUserModel({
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

  factory AuthUserModel.fromFirebaseUser(
    dynamic firebaseUser, {
    String? fullName,
    AuthProvider? provider,
  }) {
    return AuthUserModel(
      uid: firebaseUser.uid,
      email: firebaseUser.email ?? '',
      fullName: fullName ?? firebaseUser.displayName ?? '',
      displayName: firebaseUser.displayName,
      photoUrl: firebaseUser.photoURL,
      emailVerified: firebaseUser.emailVerified,
      provider: provider ?? AuthProvider.email,
      subscriptionType: SubscriptionType.free, // Default to free for new users
      createdAt: firebaseUser.metadata.creationTime ?? DateTime.now(),
      subscriptionStartDate: null, // Set when user subscribes
      subscriptionExpiryDate: null, // Set when user subscribes
    );
  }

  Map<String, dynamic> toMap() {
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

  factory AuthUserModel.fromMap(Map<String, dynamic> map) {
    return AuthUserModel(
      uid: map['uid'] ?? '',
      email: map['email'] ?? '',
      fullName: map['fullName'] ?? map['displayName'] ?? '',
      displayName: map['displayName'],
      photoUrl: map['photoUrl'],
      emailVerified: map['emailVerified'] ?? false,
      provider: map['provider'] != null
          ? AuthProvider.fromValue(map['provider'] as String)
          : AuthProvider.email,
      subscriptionType: map['subscriptionType'] != null
          ? SubscriptionType.fromValue(map['subscriptionType'] as String)
          : SubscriptionType.free,
      createdAt: map['createdAt'] != null
          ? DateTime.parse(map['createdAt'])
          : DateTime.now(),
      subscriptionStartDate: map['subscriptionStartDate'] != null
          ? DateTime.parse(map['subscriptionStartDate'])
          : null,
      subscriptionExpiryDate: map['subscriptionExpiryDate'] != null
          ? DateTime.parse(map['subscriptionExpiryDate'])
          : null,
    );
  }

  AuthUserModel copyWith({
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
    return AuthUserModel(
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
}
