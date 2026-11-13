import 'package:chronova/features/subscription/domain/entities/subscription_entity.dart';
import 'package:equatable/equatable.dart';

/// Base state for subscription
abstract class SubscriptionState extends Equatable {
  const SubscriptionState();

  @override
  List<Object?> get props => [];
}

/// Initial state
class SubscriptionInitial extends SubscriptionState {
  const SubscriptionInitial();
}

/// Loading state
class SubscriptionLoading extends SubscriptionState {
  const SubscriptionLoading();
}

/// Loaded state with subscription data
class SubscriptionLoaded extends SubscriptionState {
  final SubscriptionEntity? subscription;
  final bool hasActiveSubscription;

  const SubscriptionLoaded({
    this.subscription,
    required this.hasActiveSubscription,
  });

  @override
  List<Object?> get props => [subscription, hasActiveSubscription];
}

/// Purchasing state
class SubscriptionPurchasing extends SubscriptionState {
  final String productId;

  const SubscriptionPurchasing(this.productId);

  @override
  List<Object?> get props => [productId];
}

/// Purchase successful state
class SubscriptionPurchased extends SubscriptionState {
  final SubscriptionEntity subscription;

  const SubscriptionPurchased(this.subscription);

  @override
  List<Object?> get props => [subscription];
}

/// Restoring purchases state
class SubscriptionRestoring extends SubscriptionState {
  const SubscriptionRestoring();
}

/// Purchases restored state
class SubscriptionRestored extends SubscriptionState {
  final List<SubscriptionEntity> subscriptions;

  const SubscriptionRestored(this.subscriptions);

  @override
  List<Object?> get props => [subscriptions];
}

/// Error state
class SubscriptionError extends SubscriptionState {
  final String message;
  final SubscriptionEntity? subscription;

  const SubscriptionError(this.message, {this.subscription});

  @override
  List<Object?> get props => [message, subscription];
}
