import 'dart:async';
import 'dart:io';

import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';
import 'package:in_app_purchase/in_app_purchase.dart';
import 'package:in_app_purchase_android/in_app_purchase_android.dart';
import 'package:provider/provider.dart';

import '../l10n/l10n.dart';
import '../providers/app_provider.dart';
import '../services/api_client.dart';
import '../theme/app_theme.dart';
import '../widgets/guest_sign_in_dialog.dart';

class SubscriptionScreen extends StatefulWidget {
  const SubscriptionScreen({super.key});

  @override
  State<SubscriptionScreen> createState() => _SubscriptionScreenState();
}

class _SubscriptionScreenState extends State<SubscriptionScreen> {
  static const _productId = String.fromEnvironment(
    'PRO_MONTHLY_PRODUCT_ID',
    defaultValue: 'yakurtlife_pro_monthly',
  );
  static const _basePlanId = String.fromEnvironment(
    'PRO_MONTHLY_BASE_PLAN_ID',
    defaultValue: 'monthly',
  );

  late final ApiClient _api;
  final _store = InAppPurchase.instance;
  StreamSubscription<List<PurchaseDetails>>? _purchaseStream;
  Map<String, dynamic>? _subscription;
  GooglePlayProductDetails? _product;
  String? _message;
  bool _loading = true;
  bool _busy = false;
  bool _storeAvailable = false;

  @override
  void initState() {
    super.initState();
    _api = context.read<ApiClient>();
    _purchaseStream = _store.purchaseStream.listen(
      _handlePurchaseUpdates,
      onError: (Object error) {
        if (mounted) {
          setState(() => _message = L10nHelpers.apiError(context.l10n, error));
        }
      },
    );
    if (context.read<AppProvider>().isGuestMode) {
      _loading = false;
    } else {
      _load();
    }
  }

  @override
  void dispose() {
    _purchaseStream?.cancel();
    super.dispose();
  }

  Future<void> _load() async {
    if (mounted) {
      setState(() => _loading = true);
    }
    try {
      final subscription = await _api.getSubscription();
      GooglePlayProductDetails? product;
      var storeAvailable = false;
      if (!kIsWeb &&
          Platform.isAndroid &&
          subscription['billing_enabled'] == true) {
        storeAvailable = await _store.isAvailable();
        if (storeAvailable) {
          final response = await _store.queryProductDetails({_productId});
          for (final detail in response.productDetails) {
            if (detail is! GooglePlayProductDetails ||
                detail.id != _productId ||
                detail.subscriptionIndex == null) {
              continue;
            }
            final offers = detail.productDetails.subscriptionOfferDetails;
            final index = detail.subscriptionIndex!;
            if (offers != null &&
                index < offers.length &&
                offers[index].basePlanId == _basePlanId) {
              product = detail;
              break;
            }
          }
        }
      }
      if (!mounted) {
        return;
      }
      setState(() {
        _subscription = subscription;
        _product = product;
        _storeAvailable = storeAvailable;
        _loading = false;
      });
    } catch (error) {
      if (!mounted) {
        return;
      }
      setState(() {
        _message = L10nHelpers.apiError(context.l10n, error);
        _loading = false;
      });
    }
  }

  Future<void> _buy() async {
    final product = _product;
    final accountId = _subscription?['billing_account_id'] as String?;
    if (product == null || accountId == null) {
      return;
    }
    final l10n = context.l10n;
    setState(() {
      _busy = true;
      _message = null;
    });
    try {
      final result = await _store.buyNonConsumable(
        purchaseParam: GooglePlayPurchaseParam(
          productDetails: product,
          applicationUserName: accountId,
          offerToken: product.offerToken,
        ),
      );
      if (!result && mounted) {
        setState(() => _message = l10n.playCouldNotStart);
      }
    } catch (error) {
      if (mounted) {
        setState(() => _message = L10nHelpers.apiError(l10n, error));
      }
    } finally {
      if (mounted) {
        setState(() => _busy = false);
      }
    }
  }

  Future<void> _restore() async {
    final l10n = context.l10n;
    setState(() {
      _busy = true;
      _message = null;
    });
    try {
      await _store.restorePurchases();
    } catch (error) {
      if (mounted) {
        setState(() => _message = L10nHelpers.apiError(l10n, error));
      }
    } finally {
      if (mounted) {
        setState(() => _busy = false);
      }
    }
  }

  Future<void> _handlePurchaseUpdates(
    List<PurchaseDetails> purchases,
  ) async {
    for (final purchase in purchases) {
      if (purchase.productID != _productId) {
        continue;
      }
      var verified = false;
      if (purchase.status == PurchaseStatus.pending) {
        if (mounted) {
          setState(() => _message = context.l10n.playPending);
        }
        continue;
      }
      if (purchase.status == PurchaseStatus.purchased ||
          purchase.status == PurchaseStatus.restored) {
        try {
          final result = await _api.verifyGooglePlaySubscription(
            productId: purchase.productID,
            purchaseToken: purchase.verificationData.serverVerificationData,
          );
          verified = result['is_pro'] == true;
          if (verified && mounted) {
            setState(() {
              _subscription = {...?_subscription, ...result, 'is_pro': true};
              _message = context.l10n.proActivated;
            });
          }
        } catch (error) {
          if (mounted) {
            setState(
              () => _message = L10nHelpers.apiError(context.l10n, error),
            );
          }
        }
      } else if (purchase.status == PurchaseStatus.error) {
        if (mounted) {
          setState(() => _message = context.l10n.purchaseFailed);
        }
        verified = true;
      } else {
        verified = true;
      }

      if (verified && purchase.pendingCompletePurchase) {
        await _store.completePurchase(purchase);
      }
    }
    if (mounted) {
      setState(() => _busy = false);
    }
  }

  @override
  Widget build(BuildContext context) {
    final p = context.palette;
    final l10n = context.l10n;
    final isGuest = context.watch<AppProvider>().isGuestMode;
    if (isGuest) {
      return Scaffold(
        backgroundColor: p.background,
        appBar: AppBar(title: Text(l10n.yakurtLifePro)),
        body: ListView(
          physics: const BouncingScrollPhysics(),
          padding: const EdgeInsets.fromLTRB(20, 16, 20, 30),
          children: [
            GuestAccountNoticeCard(
              featureTitle: l10n.guestFeaturePro,
              onUpgraded: _load,
            ),
          ],
        ),
      );
    }
    final isPro = _subscription?['is_pro'] == true;
    final price = _product?.price ?? r'$2.00';
    final freeScans = (_subscription?['free_analyses_per_day'] as int?) ?? 5;
    final rawExpiry = _subscription?['expires_at'] as String?;
    final expiryDate = rawExpiry == null ? null : DateTime.tryParse(rawExpiry);

    return Scaffold(
      backgroundColor: p.background,
      appBar: AppBar(title: Text(l10n.yakurtLifePro)),
      body: _loading
          ? const Center(child: CircularProgressIndicator())
          : ListView(
              physics: const BouncingScrollPhysics(),
              padding: const EdgeInsets.fromLTRB(20, 4, 20, 30),
              children: [
                Container(
                  height: 206,
                  decoration: BoxDecoration(
                    gradient: LinearGradient(
                      colors: [p.brandSoft, p.surfaceRaised],
                      begin: Alignment.topLeft,
                      end: Alignment.bottomRight,
                    ),
                    borderRadius: BorderRadius.circular(30),
                  ),
                  child: Stack(
                    alignment: Alignment.center,
                    children: [
                      PositionedDirectional(
                        top: 18,
                        start: 29,
                        child: Icon(
                          Icons.auto_awesome,
                          color: p.carbs,
                          size: 25,
                        ),
                      ),
                      PositionedDirectional(
                        top: 45,
                        end: 31,
                        child: Icon(
                          Icons.auto_awesome,
                          color: p.protein,
                          size: 20,
                        ),
                      ),
                      PositionedDirectional(
                        bottom: 15,
                        start: 33,
                        child: Icon(
                          Icons.auto_awesome,
                          color: p.brand,
                          size: 18,
                        ),
                      ),
                      const Text('🍓   🥣   🥕',
                          style: TextStyle(fontSize: 54)),
                    ],
                  ),
                ),
                const SizedBox(height: 18),
                Text(
                  l10n.proHeroTitle,
                  textAlign: TextAlign.center,
                  style: Theme.of(context).textTheme.headlineSmall?.copyWith(
                        fontWeight: FontWeight.w900,
                        height: 1.12,
                        color: p.textPrimary,
                      ),
                ),
                const SizedBox(height: 8),
                Text(
                  l10n.proHeroSubtitle,
                  textAlign: TextAlign.center,
                  style: TextStyle(color: p.textSecondary, height: 1.4),
                ),
                const SizedBox(height: 17),
                Container(
                  padding: const EdgeInsets.all(18),
                  decoration: BoxDecoration(
                    color: p.brandSoft,
                    borderRadius: BorderRadius.circular(25),
                    border: Border.all(color: p.brand, width: 2),
                  ),
                  child: Row(
                    children: [
                      Container(
                        width: 42,
                        height: 42,
                        decoration: BoxDecoration(
                          color: p.brand.withValues(alpha: .16),
                          shape: BoxShape.circle,
                        ),
                        child: Icon(Icons.favorite_rounded, color: p.brand),
                      ),
                      const SizedBox(width: 11),
                      Expanded(
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text(
                              l10n.monthlyPlan,
                              style: const TextStyle(
                                fontWeight: FontWeight.w800,
                                fontSize: 17,
                              ),
                            ),
                            Text(
                              l10n.cancelAnytime,
                              style: TextStyle(
                                color: p.textSecondary,
                                fontSize: 12,
                              ),
                            ),
                          ],
                        ),
                      ),
                      Column(
                        crossAxisAlignment: CrossAxisAlignment.end,
                        children: [
                          Text(
                            price,
                            style: const TextStyle(
                              fontWeight: FontWeight.w900,
                              fontSize: 20,
                            ),
                          ),
                          Text(
                            l10n.perMonth,
                            style: TextStyle(
                              color: p.textSecondary,
                              fontSize: 12,
                            ),
                          ),
                        ],
                      ),
                    ],
                  ),
                ),
                if (_product == null && !isPro)
                  Padding(
                    padding: const EdgeInsets.only(top: 8),
                    child: Text(
                      l10n.targetPriceNote,
                      textAlign: TextAlign.center,
                      style: TextStyle(color: p.textSecondary, fontSize: 11),
                    ),
                  ),
                const SizedBox(height: 15),
                _PlanRow(
                  icon: Icons.auto_awesome_rounded,
                  title: l10n.proFeatureScansTitle,
                  subtitle: l10n.proFeatureScansSub(freeScans),
                ),
                const SizedBox(height: 8),
                _PlanRow(
                  icon: Icons.translate_rounded,
                  title: l10n.proFeatureRecipesTitle,
                  subtitle: l10n.proFeatureRecipesSub,
                ),
                const SizedBox(height: 8),
                _PlanRow(
                  icon: Icons.sync_rounded,
                  title: l10n.proFeatureRestoreTitle,
                  subtitle: l10n.proFeatureRestoreSub,
                ),
                const SizedBox(height: 12),
                if (isPro)
                  Card(
                    child: ListTile(
                      leading: Icon(Icons.verified_rounded, color: p.brand),
                      title: Text(l10n.proIsActive),
                      subtitle: Text(
                        expiryDate == null
                            ? l10n.subscriptionVerified
                            : l10n.proAccessThrough(
                                L10nHelpers.formatDateTime(
                                  context,
                                  expiryDate.toLocal(),
                                ),
                              ),
                      ),
                    ),
                  )
                else
                  FilledButton.icon(
                    onPressed: !_busy && _product != null ? _buy : null,
                    icon: _busy
                        ? const SizedBox.square(
                            dimension: 18,
                            child: CircularProgressIndicator(strokeWidth: 2),
                          )
                        : const Icon(Icons.lock_open_rounded),
                    style: FilledButton.styleFrom(
                      backgroundColor: p.brand,
                      foregroundColor: p.onBrand,
                      minimumSize: const Size.fromHeight(58),
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(20),
                      ),
                    ),
                    label: Text(
                      '${l10n.continueBtn} · $price ${l10n.perMonth}',
                      style: const TextStyle(
                        fontSize: 16,
                        fontWeight: FontWeight.w800,
                      ),
                    ),
                  ),
                if (!isPro && _product == null)
                  Padding(
                    padding: const EdgeInsets.only(top: 8),
                    child: Text(
                      !_storeAvailable
                          ? l10n.playBillingUnavailable
                          : l10n.playSubUnavailable,
                      textAlign: TextAlign.center,
                      style: TextStyle(color: p.textSecondary, fontSize: 12),
                    ),
                  ),
                TextButton(
                  onPressed: _busy ? null : _restore,
                  child: Text(l10n.restorePurchases),
                ),
                if (_message != null)
                  Padding(
                    padding: const EdgeInsets.only(top: 8),
                    child: Text(
                      _message!,
                      textAlign: TextAlign.center,
                      style: TextStyle(color: p.textSecondary),
                    ),
                  ),
                const SizedBox(height: 6),
                Text(
                  l10n.playBillingFooter,
                  textAlign: TextAlign.center,
                  style: TextStyle(color: p.textSecondary, fontSize: 11),
                ),
              ],
            ),
    );
  }
}

class _PlanRow extends StatelessWidget {
  const _PlanRow({
    required this.icon,
    required this.title,
    required this.subtitle,
  });

  final IconData icon;
  final String title;
  final String subtitle;

  @override
  Widget build(BuildContext context) => Card(
        child: ListTile(
          leading: Icon(icon, color: context.palette.brand),
          title: Text(title),
          subtitle: Text(subtitle),
        ),
      );
}
