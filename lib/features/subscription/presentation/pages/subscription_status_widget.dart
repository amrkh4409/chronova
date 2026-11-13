import 'package:chronova/core/themes/colors.dart';
import 'package:chronova/features/subscription/presentation/cubit/subscription_cubit.dart';
import 'package:chronova/features/subscription/presentation/cubit/subscription_state.dart';
import 'package:chronova/generated/l10n.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:solar_icons/solar_icons.dart';

/// Widget displaying subscription status badge
class SubscriptionStatusWidget extends StatelessWidget {
  final bool showDetails;

  const SubscriptionStatusWidget({
    super.key,
    this.showDetails = true,
  });

  @override
  Widget build(BuildContext context) {
    return BlocBuilder<SubscriptionCubit, SubscriptionState>(
      builder: (context, state) {
        if (state is SubscriptionLoading || state is SubscriptionInitial) {
          return const SizedBox.shrink();
        }

        final subscription = state is SubscriptionLoaded
            ? state.subscription
            : state is SubscriptionError
                ? state.subscription
                : null;

        final hasActive = state is SubscriptionLoaded
            ? state.hasActiveSubscription
            : false;

        return _buildBadge(context, subscription, hasActive);
      },
    );
  }

  Widget _buildBadge(BuildContext context, dynamic subscription, bool hasActive) {
    if (!hasActive) {
      return _buildFreeBadge(context);
    }

    if (subscription != null && subscription.isExpiringSoon) {
      return _buildExpiringSoonBadge(context, subscription);
    }

    return _buildPremiumBadge(context, subscription);
  }

  Widget _buildFreeBadge(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
      decoration: BoxDecoration(
        color: Colors.grey[300],
        borderRadius: BorderRadius.circular(20),
      ),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          Icon(
            SolarIconsOutline.user,
            size: 16,
            color: Colors.grey[700],
          ),
          const SizedBox(width: 6),
          Text(
            S.of(context).free,
            style: TextStyle(
              color: Colors.grey[700],
              fontWeight: FontWeight.bold,
              fontSize: 12,
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildPremiumBadge(BuildContext context, dynamic subscription) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
      decoration: BoxDecoration(
        gradient: LinearGradient(
          colors: [AppColors.primary, AppColors.primary.withOpacity(0.7)],
        ),
        borderRadius: BorderRadius.circular(20),
      ),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          const Icon(
            SolarIconsOutline.crownLine,
            size: 16,
            color: Colors.white,
          ),
          const SizedBox(width: 6),
          Text(
            S.of(context).premium,
            style: const TextStyle(
              color: Colors.white,
              fontWeight: FontWeight.bold,
              fontSize: 12,
            ),
          ),
          if (showDetails && subscription != null) ...[
            const SizedBox(width: 4),
            Text(
              '• ${subscription.daysRemaining}d',
              style: const TextStyle(
                color: Colors.white70,
                fontSize: 11,
              ),
            ),
          ],
        ],
      ),
    );
  }

  Widget _buildExpiringSoonBadge(BuildContext context, dynamic subscription) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
      decoration: BoxDecoration(
        color: Colors.orange[100],
        border: Border.all(color: Colors.orange, width: 1.5),
        borderRadius: BorderRadius.circular(20),
      ),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          const Icon(
            SolarIconsOutline.dangerTriangle,
            size: 16,
            color: Colors.orange,
          ),
          const SizedBox(width: 6),
          Text(
            '${S.of(context).premium} • ${subscription.daysRemaining}d',
            style: const TextStyle(
              color: Colors.orange,
              fontWeight: FontWeight.bold,
              fontSize: 12,
            ),
          ),
        ],
      ),
    );
  }
}
