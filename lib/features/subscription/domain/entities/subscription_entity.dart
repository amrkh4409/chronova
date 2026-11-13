import 'package:equatable/equatable.dart';

/// Represents a subscription entity with all purchase details
class SubscriptionEntity extends Equatable {
  final String id;
  final String userId;
  final String productId;
  final String purchaseToken;
  final String? orderId;
  final DateTime purchaseTime;
  final DateTime expiryTime;
  final bool autoRenewing;
  final bool isActive;
  final String platform;

  const SubscriptionEntity({
    required this.id,
    required this.userId,
    required this.productId,
    required this.purchaseToken,
    this.orderId,
    required this.purchaseTime,
    required this.expiryTime,
    this.autoRenewing = true,
    this.isActive = true,
    this.platform = 'android',
  });

  /// Check if subscription is currently valid (not expired)
  bool get isValid {
    return isActive && DateTime.now().isBefore(expiryTime);
  }

  /// Check if subscription has expired
  bool get isExpired {
    return DateTime.now().isAfter(expiryTime);
  }

  /// Get days remaining until expiry
  int get daysRemaining {
    if (isExpired) return 0;
    return expiryTime.difference(DateTime.now()).inDays;
  }

  /// Check if subscription is expiring soon (within 7 days)
  bool get isExpiringSoon {
    return daysRemaining > 0 && daysRemaining <= 7;
  }

  /// Get hours remaining until expiry
  int get hoursRemaining {
    if (isExpired) return 0;
    return expiryTime.difference(DateTime.now()).inHours;
  }

  /// Copy with method for creating modified copies
  SubscriptionEntity copyWith({
    String? id,
    String? userId,
    String? productId,
    String? purchaseToken,
    String? orderId,
    DateTime? purchaseTime,
    DateTime? expiryTime,
    bool? autoRenewing,
    bool? isActive,
    String? platform,
  }) {
    return SubscriptionEntity(
      id: id ?? this.id,
      userId: userId ?? this.userId,
      productId: productId ?? this.productId,
      purchaseToken: purchaseToken ?? this.purchaseToken,
      orderId: orderId ?? this.orderId,
      purchaseTime: purchaseTime ?? this.purchaseTime,
      expiryTime: expiryTime ?? this.expiryTime,
      autoRenewing: autoRenewing ?? this.autoRenewing,
      isActive: isActive ?? this.isActive,
      platform: platform ?? this.platform,
    );
  }

  /// Convert to JSON for storage
  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'userId': userId,
      'productId': productId,
      'purchaseToken': purchaseToken,
      'orderId': orderId,
      'purchaseTime': purchaseTime.toIso8601String(),
      'expiryTime': expiryTime.toIso8601String(),
      'autoRenewing': autoRenewing,
      'isActive': isActive,
      'platform': platform,
    };
  }

  /// Create from JSON
  factory SubscriptionEntity.fromJson(Map<String, dynamic> json) {
    return SubscriptionEntity(
      id: json['id'] as String,
      userId: json['userId'] as String,
      productId: json['productId'] as String,
      purchaseToken: json['purchaseToken'] as String,
      orderId: json['orderId'] as String?,
      purchaseTime: DateTime.parse(json['purchaseTime'] as String),
      expiryTime: DateTime.parse(json['expiryTime'] as String),
      autoRenewing: json['autoRenewing'] as bool? ?? true,
      isActive: json['isActive'] as bool? ?? true,
      platform: json['platform'] as String? ?? 'android',
    );
  }

  /// Create from Supabase response
  factory SubscriptionEntity.fromSupabase(Map<String, dynamic> data) {
    return SubscriptionEntity(
      id: data['id'] as String,
      userId: data['user_id'] as String,
      productId: data['product_id'] as String,
      purchaseToken: data['purchase_token'] as String,
      orderId: data['order_id'] as String?,
      purchaseTime: DateTime.parse(data['purchase_time'] as String),
      expiryTime: DateTime.parse(data['expiry_time'] as String),
      autoRenewing: data['auto_renewing'] as bool? ?? true,
      isActive: data['is_active'] as bool? ?? true,
      platform: data['platform'] as String? ?? 'android',
    );
  }

  /// Convert to Supabase format
  Map<String, dynamic> toSupabase() {
    return {
      'id': id,
      'user_id': userId,
      'product_id': productId,
      'purchase_token': purchaseToken,
      'order_id': orderId,
      'purchase_time': purchaseTime.toIso8601String(),
      'expiry_time': expiryTime.toIso8601String(),
      'auto_renewing': autoRenewing,
      'is_active': isActive,
      'platform': platform,
    };
  }

  @override
  List<Object?> get props => [
        id,
        userId,
        productId,
        purchaseToken,
        orderId,
        purchaseTime,
        expiryTime,
        autoRenewing,
        isActive,
        platform,
      ];

  @override
  String toString() {
    return 'SubscriptionEntity(id: $id, productId: $productId, isValid: $isValid, expiryTime: $expiryTime)';
  }
}
