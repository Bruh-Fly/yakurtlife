import 'dart:async';
import 'dart:io';

import 'package:flutter/material.dart';
import 'package:in_app_purchase/in_app_purchase.dart';
import 'package:in_app_purchase_android/in_app_purchase_android.dart';

import '../services/api_client.dart';
import '../services/app_text.dart';
import '../theme/app_theme.dart';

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

  final _api = ApiClient();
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
    _purchaseStream = _store.purchaseStream.listen(
      _handlePurchaseUpdates,
      onError: (Object error) {
        if (mounted) setState(() => _message = error.toString());
      },
    );
    _load();
  }

  @override
  void dispose() {
    _purchaseStream?.cancel();
    super.dispose();
  }

  Future<void> _load() async {
    if (mounted) setState(() => _loading = true);
    try {
      final subscription = await _api.getSubscription();
      GooglePlayProductDetails? product;
      var storeAvailable = false;
      if (Platform.isAndroid && subscription['billing_enabled'] == true) {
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
      if (!mounted) return;
      setState(() {
        _subscription = subscription;
        _product = product;
        _storeAvailable = storeAvailable;
        _loading = false;
      });
    } catch (error) {
      if (!mounted) return;
      setState(() {
        _message = error.toString();
        _loading = false;
      });
    }
  }

  Future<void> _buy() async {
    final product = _product;
    final accountId = _subscription?['billing_account_id'] as String?;
    if (product == null || accountId == null) return;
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
        setState(() => _message = context.tr(
              'Google Play could not start the purchase.',
              'Google Play chưa thể bắt đầu thanh toán.',
            ));
      }
    } catch (error) {
      if (mounted) setState(() => _message = error.toString());
    } finally {
      if (mounted) setState(() => _busy = false);
    }
  }

  Future<void> _restore() async {
    setState(() {
      _busy = true;
      _message = null;
    });
    try {
      await _store.restorePurchases();
    } catch (error) {
      if (mounted) setState(() => _message = error.toString());
    } finally {
      if (mounted) setState(() => _busy = false);
    }
  }

  Future<void> _handlePurchaseUpdates(
    List<PurchaseDetails> purchases,
  ) async {
    for (final purchase in purchases) {
      if (purchase.productID != _productId) continue;
      var verified = false;
      if (purchase.status == PurchaseStatus.pending) {
        if (mounted)
          setState(() => _message = context.tr(
                'Purchase pending in Google Play.',
                'Đang chờ Google Play xác nhận thanh toán.',
              ));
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
              _message = context.tr(
                'YakurtLife Pro is active.',
                'YakurtLife Pro đã được kích hoạt.',
              );
            });
          }
        } catch (error) {
          if (mounted) setState(() => _message = error.toString());
        }
      } else if (purchase.status == PurchaseStatus.error) {
        if (mounted) {
          setState(() => _message = purchase.error?.message ??
              context.tr('Purchase failed.', 'Thanh toán chưa thành công.'));
        }
        verified = true;
      } else {
        verified = true;
      }

      // Keep failed verifications pending so Play can deliver the purchase again.
      if (verified && purchase.pendingCompletePurchase) {
        await _store.completePurchase(purchase);
      }
    }
    if (mounted) setState(() => _busy = false);
  }

  @override
  Widget build(BuildContext context) {
    final p = context.palette;
    final isPro = _subscription?['is_pro'] == true;
    final price = _product?.price ?? r'$2.00';
    return Scaffold(
      appBar:
          AppBar(title: Text(context.tr('YakurtLife Pro', 'YakurtLife Pro'))),
      body: _loading
          ? const Center(child: CircularProgressIndicator())
          : ListView(
              padding: const EdgeInsets.all(20),
              children: [
                Container(
                  padding: const EdgeInsets.all(22),
                  decoration: BoxDecoration(
                    gradient: LinearGradient(
                      colors: [p.brand, p.brand.withValues(alpha: .72)],
                    ),
                    borderRadius: BorderRadius.circular(AppRadius.lg),
                  ),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      const Icon(Icons.workspace_premium_rounded,
                          color: Colors.white, size: 38),
                      const SizedBox(height: 12),
                      Text(
                        context.tr('More room for healthy habits',
                            'Theo dõi dinh dưỡng thoải mái hơn'),
                        style: const TextStyle(
                          color: Colors.white,
                          fontSize: 22,
                          fontWeight: FontWeight.w800,
                        ),
                      ),
                      const SizedBox(height: 8),
                      Text(
                        context.tr(
                          '30 AI food scans every day, with nutrition history and recipe translation kept in one place.',
                          '30 lượt phân tích món ăn mỗi ngày, cùng lịch sử dinh dưỡng và dịch công thức.',
                        ),
                        style: const TextStyle(color: Colors.white),
                      ),
                    ],
                  ),
                ),
                const SizedBox(height: 18),
                _PlanRow(
                  icon: Icons.auto_awesome,
                  title: context.tr(
                      '30 AI food scans/day', '30 lượt phân tích AI/ngày'),
                  subtitle: context.tr(
                    'Free includes ${_subscription?['free_analyses_per_day'] ?? 5} scans/day.',
                    'Gói miễn phí có ${_subscription?['free_analyses_per_day'] ?? 5} lượt/ngày.',
                  ),
                ),
                _PlanRow(
                  icon: Icons.sync_rounded,
                  title: context.tr('Pro follows your YakurtLife account',
                      'Gói Pro gắn với tài khoản YakurtLife'),
                  subtitle: context.tr(
                    'Restore the subscription after signing in on another device.',
                    'Khôi phục đăng ký sau khi đăng nhập trên thiết bị khác.',
                  ),
                ),
                const SizedBox(height: 12),
                if (isPro)
                  Card(
                    child: ListTile(
                      leading: Icon(Icons.verified_rounded, color: p.brand),
                      title: Text(context.tr(
                          'Pro is active', 'Gói Pro đang hoạt động')),
                      subtitle: Text(_subscription?['expires_at'] == null
                          ? context.tr(
                              'Subscription verified', 'Đã xác minh đăng ký')
                          : context.tr(
                              'Access through ${DateTime.parse(_subscription!['expires_at'] as String).toLocal()}',
                              'Có quyền Pro đến ${DateTime.parse(_subscription!['expires_at'] as String).toLocal()}',
                            )),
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
                    label: Text(context.tr(
                      'Subscribe for $price / month',
                      'Đăng ký với giá $price / tháng',
                    )),
                  ),
                if (!isPro && _product == null)
                  Padding(
                    padding: const EdgeInsets.only(top: 10),
                    child: Text(
                      !_storeAvailable
                          ? context.tr(
                              'Google Play billing is unavailable on this device.',
                              'Google Play Billing chưa khả dụng trên thiết bị này.',
                            )
                          : context.tr(
                              'The subscription is not available yet. It must be created in Play Console and installed from a Play testing track.',
                              'Gói đăng ký chưa khả dụng. Cần tạo trong Play Console và cài app từ kênh kiểm thử của Play.',
                            ),
                      textAlign: TextAlign.center,
                      style: TextStyle(color: p.textSecondary, fontSize: 12),
                    ),
                  ),
                TextButton(
                  onPressed: _busy ? null : _restore,
                  child: Text(
                      context.tr('Restore purchases', 'Khôi phục giao dịch')),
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
                const SizedBox(height: 8),
                Text(
                  context.tr(
                    'Subscription billed monthly by Google Play. The price shown by Google Play at checkout applies. Manage or cancel it from your Google Play subscriptions.',
                    'Google Play thu phí hằng tháng. Giá hiển thị tại bước thanh toán là giá áp dụng. Quản lý hoặc hủy trong mục đăng ký của Google Play.',
                  ),
                  textAlign: TextAlign.center,
                  style: TextStyle(color: p.textSecondary, fontSize: 11),
                ),
              ],
            ),
    );
  }
}

class _PlanRow extends StatelessWidget {
  const _PlanRow(
      {required this.icon, required this.title, required this.subtitle});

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
