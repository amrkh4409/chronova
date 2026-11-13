import 'package:chronova/core/themes/colors.dart';
import 'package:chronova/features/subscription/presentation/cubit/subscription_cubit.dart';
import 'package:chronova/features/subscription/presentation/cubit/subscription_state.dart';
import 'package:chronova/generated/l10n.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:solar_icons/solar_icons.dart';

/// Subscription page showing available plans and purchase options
class SubscriptionPage extends StatefulWidget {
  const SubscriptionPage({super.key});

  @override
  State<SubscriptionPage> createState() => _SubscriptionPageState();
}

class _SubscriptionPageState extends State<SubscriptionPage> {
  @override
  void initState() {
    super.initState();
    // Load subscription status when page opens
    WidgetsBinding.instance.addPostFrameCallback((_) {
      context.read<SubscriptionCubit>().loadSubscription();
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text(S.of(context).subscription),
        centerTitle: true,
      ),
      body: BlocConsumer<SubscriptionCubit, SubscriptionState>(
        listener: (context, state) {
          if (state is SubscriptionPurchased) {
            ScaffoldMessenger.of(context).showSnackBar(
              SnackBar(
                content: Text(S.of(context).subscriptionPurchaseSuccess),
                backgroundColor: Colors.green,
              ),
            );
          } else if (state is SubscriptionError) {
            ScaffoldMessenger.of(context).showSnackBar(
              SnackBar(
                content: Text(state.message),
                backgroundColor: Colors.red,
              ),
            );
          } else if (state is SubscriptionRestored) {
            ScaffoldMessenger.of(context).showSnackBar(
              SnackBar(
                content: Text(S.of(context).subscriptionRestoreSuccess),
                backgroundColor: Colors.green,
              ),
            );
          }
        },
        builder: (context, state) {
          if (state is SubscriptionLoading || state is SubscriptionInitial) {
            return const Center(child: CircularProgressIndicator());
          }

          final subscription = state is SubscriptionLoaded
              ? state.subscription
              : state is SubscriptionError
                  ? state.subscription
                  : null;

          final hasActive = state is SubscriptionLoaded
              ? state.hasActiveSubscription
              : false;

          return SingleChildScrollView(
            padding: const EdgeInsets.all(20),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: [
                // Current Status Card
                _buildStatusCard(context, subscription, hasActive),
                const SizedBox(height: 24),

                // Premium Features
                if (!hasActive) ...[
                  _buildPremiumFeatures(context),
                  const SizedBox(height: 24),

                  // Subscription Plan Card
                  _buildSubscriptionPlan(context, state),
                  const SizedBox(height: 24),
                ],

                // Restore Purchases Button
                if (!hasActive)
                  _buildRestoreButton(context, state),

                // Manage Subscription (if active)
                if (hasActive && subscription != null)
                  _buildManageSection(context, subscription),
              ],
            ),
          );
        },
      ),
    );
  }

  Widget _buildStatusCard(
    BuildContext context,
    dynamic subscription,
    bool hasActive,
  ) {
    return Card(
      elevation: 2,
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
      child: Padding(
        padding: const EdgeInsets.all(20),
        child: Column(
          children: [
            Icon(
              hasActive ? SolarIconsOutline.shieldCheck : SolarIconsOutline.shieldMinus,
              size: 48,
              color: hasActive ? Colors.green : Colors.grey,
            ),
            const SizedBox(height: 12),
            Text(
              hasActive
                  ? S.of(context).subscriptionActive
                  : S.of(context).subscriptionFree,
              style: Theme.of(context).textTheme.headlineSmall?.copyWith(
                    fontWeight: FontWeight.bold,
                  ),
            ),
            if (subscription != null && hasActive) ...[
              const SizedBox(height: 8),
              Text(
                '${S.of(context).expiresOn}: ${_formatDate(subscription.expiryTime)}',
                style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                      color: Colors.grey[600],
                    ),
              ),
              if (subscription.daysRemaining <= 7) ...[
                const SizedBox(height: 4),
                Text(
                  '${subscription.daysRemaining} ${S.of(context).daysRemaining}',
                  style: Theme.of(context).textTheme.bodySmall?.copyWith(
                        color: Colors.orange,
                        fontWeight: FontWeight.bold,
                      ),
                ),
              ],
            ],
          ],
        ),
      ),
    );
  }

  Widget _buildPremiumFeatures(BuildContext context) {
    final features = [
      (SolarIconsOutline.cloudCheck, S.of(context).unlimitedCloudSync),
      (SolarIconsOutline.bill, S.of(context).advancedNotifications),
      (SolarIconsOutline.fileText, S.of(context).pdfExport),
      (SolarIconsOutline.chartSquare, S.of(context).detailedAnalytics),
      (SolarIconsOutline.palette, S.of(context).customThemes),
      (SolarIconsOutline.shield, S.of(context).prioritySupport),
    ];

    return Card(
      elevation: 2,
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
      child: Padding(
        padding: const EdgeInsets.all(20),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              S.of(context).premiumFeatures,
              style: Theme.of(context).textTheme.titleLarge?.copyWith(
                    fontWeight: FontWeight.bold,
                  ),
            ),
            const SizedBox(height: 16),
            ...features.map((feature) => Padding(
                  padding: const EdgeInsets.symmetric(vertical: 8),
                  child: Row(
                    children: [
                      Icon(feature.$1, color: AppColors.primary, size: 24),
                      const SizedBox(width: 12),
                      Expanded(
                        child: Text(
                          feature.$2,
                          style: Theme.of(context).textTheme.bodyLarge,
                        ),
                      ),
                    ],
                  ),
                )),
          ],
        ),
      ),
    );
  }

  Widget _buildSubscriptionPlan(BuildContext context, SubscriptionState state) {
    final isPurchasing = state is SubscriptionPurchasing;

    return Card(
      elevation: 4,
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
      color: AppColors.primary.withOpacity(0.1),
      child: Padding(
        padding: const EdgeInsets.all(24),
        child: Column(
          children: [
            Text(
              S.of(context).premiumMonthly,
              style: Theme.of(context).textTheme.headlineSmall?.copyWith(
                    fontWeight: FontWeight.bold,
                  ),
            ),
            const SizedBox(height: 8),
            Row(
              mainAxisAlignment: MainAxisAlignment.center,
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  '\$',
                  style: Theme.of(context).textTheme.titleLarge?.copyWith(
                        fontWeight: FontWeight.bold,
                        color: AppColors.primary,
                      ),
                ),
                Text(
                  '4.99',
                  style: Theme.of(context).textTheme.displayMedium?.copyWith(
                        fontWeight: FontWeight.bold,
                        color: AppColors.primary,
                      ),
                ),
                Text(
                  '/${S.of(context).month}',
                  style: Theme.of(context).textTheme.titleMedium?.copyWith(
                        color: Colors.grey[600],
                      ),
                ),
              ],
            ),
            const SizedBox(height: 20),
            SizedBox(
              width: double.infinity,
              height: 50,
              child: ElevatedButton(
                onPressed: isPurchasing
                    ? null
                    : () {
                        context.read<SubscriptionCubit>().purchaseSubscription(
                              'monthly_premium',
                            );
                      },
                style: ElevatedButton.styleFrom(
                  backgroundColor: AppColors.primary,
                  foregroundColor: Colors.white,
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(12),
                  ),
                ),
                child: isPurchasing
                    ? const SizedBox(
                        height: 20,
                        width: 20,
                        child: CircularProgressIndicator(
                          strokeWidth: 2,
                          valueColor: AlwaysStoppedAnimation<Color>(Colors.white),
                        ),
                      )
                    : Text(
                        S.of(context).subscribeToPremium,
                        style: const TextStyle(
                          fontSize: 16,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
              ),
            ),
            const SizedBox(height: 12),
            Text(
              S.of(context).subscriptionAutoRenew,
              style: Theme.of(context).textTheme.bodySmall?.copyWith(
                    color: Colors.grey[600],
                  ),
              textAlign: TextAlign.center,
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildRestoreButton(BuildContext context, SubscriptionState state) {
    final isRestoring = state is SubscriptionRestoring;

    return TextButton.icon(
      onPressed: isRestoring
          ? null
          : () {
              context.read<SubscriptionCubit>().restorePurchases();
            },
      icon: Icon(
        isRestoring ? Icons.hourglass_empty : SolarIconsOutline.refresh,
      ),
      label: Text(
        isRestoring
            ? S.of(context).restoring
            : S.of(context).restorePurchases,
      ),
    );
  }

  Widget _buildManageSection(BuildContext context, dynamic subscription) {
    return Card(
      elevation: 2,
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
      child: Padding(
        padding: const EdgeInsets.all(20),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              S.of(context).manageSubscription,
              style: Theme.of(context).textTheme.titleLarge?.copyWith(
                    fontWeight: FontWeight.bold,
                  ),
            ),
            const SizedBox(height: 16),
            ListTile(
              leading: const Icon(SolarIconsOutline.calendar),
              title: Text(S.of(context).startDate),
              subtitle: Text(_formatDate(subscription.purchaseTime)),
            ),
            ListTile(
              leading: const Icon(SolarIconsOutline.calendarMark),
              title: Text(S.of(context).expiryDate),
              subtitle: Text(_formatDate(subscription.expiryTime)),
            ),
            ListTile(
              leading: const Icon(SolarIconsOutline.refresh),
              title: Text(S.of(context).autoRenew),
              subtitle: Text(
                subscription.autoRenewing
                    ? "S.of(context).enabled"
                    : "S.of(context).disabled",
              ),
            ),
            const SizedBox(height: 16),
            Text(
              S.of(context).manageSubscriptionNote,
              style: Theme.of(context).textTheme.bodySmall?.copyWith(
                    color: Colors.grey[600],
                  ),
            ),
          ],
        ),
      ),
    );
  }

  String _formatDate(DateTime date) {
    return '${date.day}/${date.month}/${date.year}';
  }
}
