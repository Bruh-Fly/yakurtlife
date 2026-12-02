import 'dart:async';
import 'dart:io';

import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';
import 'package:in_app_purchase/in_app_purchase.dart';
import 'package:in_app_purchase_android/in_app_purchase_android.dart';
import 'package:provider/provider.dart';

import '../services/api_client.dart';
import '../services/api_exception.dart';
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
        _message = ApiException.userMessageFor(
          error,
          languageCode: Localizations.localeOf(context).languageCode,
        );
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
        if (mounted) {
          setState(() => _message = context.tr(
                'Purchase pending in Google Play.',
                'Đang chờ Google Play xác nhận thanh toán.',
              ));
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
              _message = context.tr(
                'YakurtLife Pro is active.',
                'YakurtLife Pro đã được kích hoạt.',
              );
            });
          }
        } catch (error) {
          if (mounted) {
            setState(
              () => _message = ApiException.userMessageFor(
                error,
                languageCode: Localizations.localeOf(context).languageCode,
              ),
            );
          }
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
      backgroundColor: const Color(0xFFFFFBF6),
      appBar: AppBar(
        backgroundColor: const Color(0xFFFFFBF6),
        title: Text(context.tr('YakurtLife Pro', 'YakurtLife Pro')),
      ),
      body: _loading
          ? const Center(child: CircularProgressIndicator())
          : ListView(
              physics: const BouncingScrollPhysics(),
              padding: const EdgeInsets.fromLTRB(20, 4, 20, 30),
              children: [
                Container(
                  height: 206,
                  decoration: BoxDecoration(
                    gradient: const LinearGradient(
                      colors: [Color(0xFFF4F0FF), Color(0xFFE3FAF3)],
                      begin: Alignment.topLeft,
                      end: Alignment.bottomRight,
                    ),
                    borderRadius: BorderRadius.circular(30),
                  ),
                  child: const Stack(alignment: Alignment.center, children: [
                    Positioned(
                        top: 18,
                        left: 29,
                        child: Icon(Icons.auto_awesome,
                            color: Color(0xFFFFCE52), size: 25)),
                    Positioned(
                        top: 45,
                        right: 31,
                        child: Icon(Icons.auto_awesome,
                            color: Color(0xFF9F8AF3), size: 20)),
                    Positioned(
                        bottom: 15,
                        left: 33,
                        child: Icon(Icons.auto_awesome,
                            color: Color(0xFF6AD7BB), size: 18)),
                    Text('🍓   🥣   🥕', style: TextStyle(fontSize: 57)),
                  ]),
                ),
                const SizedBox(height: 18),
                Text(
                  context.tr('A little more support for your goals',
                      'Thêm động lực cho mục tiêu của bạn'),
                  textAlign: TextAlign.center,
                  style: Theme.of(context).textTheme.headlineSmall?.copyWith(
                        fontWeight: FontWeight.w900,
                        height: 1.12,
                        color: const Color(0xFF25252B),
                      ),
                ),
                const SizedBox(height: 8),
                Text(
                  context.tr(
                      'Simple nutrition tracking, with more room to grow.',
                      'Theo dõi dinh dưỡng nhẹ nhàng, thoải mái phát triển thói quen.'),
                  textAlign: TextAlign.center,
                  style: TextStyle(color: p.textSecondary, height: 1.4),
                ),
                const SizedBox(height: 17),
                Container(
                  padding: const EdgeInsets.all(18),
                  decoration: BoxDecoration(
                    color: const Color(0xFFE6FBF5),
                    borderRadius: BorderRadius.circular(25),
                    border:
                        Border.all(color: const Color(0xFF35B995), width: 2),
                  ),
                  child: Row(children: [
                    Container(
                      width: 42,
                      height: 42,
                      decoration: const BoxDecoration(
                          color: Color(0xFFCBF4E8), shape: BoxShape.circle),
                      child: const Icon(Icons.favorite_rounded,
                          color: Color(0xFF16A784)),
                    ),
                    const SizedBox(width: 11),
                    Expanded(
                        child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                          Text(context.tr('Monthly plan', 'Gói hàng tháng'),
                              style: const TextStyle(
                                  fontWeight: FontWeight.w800, fontSize: 17)),
                          Text(
                              context.tr('Cancel anytime',
                                  'Có thể hủy bất cứ lúc nào'),
                              style: TextStyle(
                                  color: p.textSecondary, fontSize: 12)),
                        ])),
                    Column(
                        crossAxisAlignment: CrossAxisAlignment.end,
                        children: [
                          Text(_product?.price ?? r'$2.00',
                              style: const TextStyle(
                                  fontWeight: FontWeight.w900, fontSize: 20)),
                          Text(context.tr('/ month', '/ tháng'),
                              style: TextStyle(
                                  color: p.textSecondary, fontSize: 12)),
                        ]),
                  ]),
                ),
                if (_product == null && !isPro)
                  Padding(
                    padding: const EdgeInsets.only(top: 8),
                    child: Text(
                      context.tr(
                          'Target price. Google Play will show your local price when billing is set up.',
                          'Giá dự kiến. Google Play sẽ hiển thị giá theo khu vực khi thanh toán được cấu hình.'),
                      textAlign: TextAlign.center,
                      style: TextStyle(color: p.textSecondary, fontSize: 11),
                    ),
                  ),
                const SizedBox(height: 15),
                _PlanRow(
                  icon: Icons.auto_awesome_rounded,
                  title: context.tr('30 AI food scans each day',
                      '30 lượt phân tích món ăn mỗi ngày'),
                  subtitle:
                      '${context.tr('Free includes', 'Gói miễn phí gồm')} ${_subscription?['free_analyses_per_day'] ?? 5} ${context.tr('scans per day', 'lượt mỗi ngày')}.',
                ),
                const SizedBox(height: 8),
                _PlanRow(
                  icon: Icons.translate_rounded,
                  title: context.tr('Recipes in your language',
                      'Công thức theo ngôn ngữ của bạn'),
                  subtitle: context.tr(
                      'Keep translations and nutrition guidance together.',
                      'Xem bản dịch và hướng dẫn dinh dưỡng cùng nhau.'),
                ),
                const SizedBox(height: 8),
                _PlanRow(
                  icon: Icons.sync_rounded,
                  title: context.tr(
                      'Restore across devices', 'Khôi phục trên thiết bị khác'),
                  subtitle: context.tr('Pro follows your YakurtLife account.',
                      'Gói Pro gắn với tài khoản YakurtLife.'),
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
                    style: FilledButton.styleFrom(
                      backgroundColor: const Color(0xFF242526),
                      foregroundColor: Colors.white,
                      minimumSize: const Size.fromHeight(58),
                      shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(20)),
                    ),
                    label: Text(
                      '${context.tr('Continue', 'Tiếp tục')} · $price ${context.tr('/ month', '/ tháng')}',
                      style: const TextStyle(
                          fontSize: 16, fontWeight: FontWeight.w800),
                    ),
                  ),
                if (!isPro && _product == null)
                  Padding(
                    padding: const EdgeInsets.only(top: 8),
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
                const SizedBox(height: 6),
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
