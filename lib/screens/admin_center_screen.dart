import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../services/api_client.dart';
import '../services/api_exception.dart';
import '../services/app_text.dart';
import '../theme/app_theme.dart';

class AdminCenterScreen extends StatefulWidget {
  const AdminCenterScreen({super.key});

  @override
  State<AdminCenterScreen> createState() => _AdminCenterScreenState();
}

class _AdminCenterScreenState extends State<AdminCenterScreen> {
  late final ApiClient _api;
  late Future<Map<String, dynamic>> _capabilities;
  int _selectedIndex = 0;

  @override
  void initState() {
    super.initState();
    _api = context.read<ApiClient>();
    _capabilities = _api.getAdminCapabilities();
  }

  @override
  Widget build(BuildContext context) {
    final p = context.palette;
    return FutureBuilder<Map<String, dynamic>>(
      future: _capabilities,
      builder: (context, snapshot) {
        if (snapshot.connectionState != ConnectionState.done) {
          return const Scaffold(
            body: Center(child: CircularProgressIndicator()),
          );
        }
        if (snapshot.hasError || snapshot.data == null) {
          return Scaffold(
            appBar: AppBar(title: const Text('Admin Center')),
            body: Center(
              child: Text(context.tr(
                'Admin access is unavailable for this account.',
                'Tài khoản này chưa được cấp quyền quản trị.',
              )),
            ),
          );
        }

        final capabilities =
            snapshot.data!['capabilities'] as Map<String, dynamic>;
        final tabs = <_AdminTab>[
          if (capabilities['view_metrics'] == true)
            _AdminTab(
              label: context.tr('Overview', 'Tổng quan'),
              icon: Icons.dashboard_outlined,
              page: _OverviewTab(api: _api),
            ),
          if (capabilities['view_metrics'] == true)
            _AdminTab(
              label: context.tr('AI feedback', 'Feedback AI'),
              icon: Icons.rate_review_outlined,
              page: _FeedbackTab(api: _api),
            ),
          if (capabilities['view_users'] == true)
            _AdminTab(
              label: context.tr('Users', 'Người dùng'),
              icon: Icons.people_outline_rounded,
              page: _UsersTab(api: _api, capabilities: capabilities),
            ),
          if (capabilities['view_audit'] == true)
            _AdminTab(
              label: context.tr('Audit', 'Nhật ký'),
              icon: Icons.receipt_long_outlined,
              page: _AuditTab(api: _api),
            ),
        ];
        if (tabs.isEmpty) {
          return Scaffold(
            appBar: AppBar(title: const Text('Admin Center')),
            body: Center(
              child: Text(context.tr(
                'No admin permissions are assigned.',
                'Tài khoản chưa có quyền quản trị nào.',
              )),
            ),
          );
        }
        if (_selectedIndex >= tabs.length) _selectedIndex = 0;

        return Scaffold(
          backgroundColor: p.background,
          appBar: AppBar(
            title: Text(context.tr('Admin Center', 'Trung tâm quản trị')),
            actions: [
              Padding(
                padding: const EdgeInsets.only(right: 16),
                child: Center(
                  child: Text(
                    (snapshot.data!['role'] as String).toUpperCase(),
                    style: TextStyle(
                      color: p.brand,
                      fontSize: 11,
                      fontWeight: FontWeight.w800,
                      letterSpacing: .7,
                    ),
                  ),
                ),
              ),
            ],
          ),
          body: IndexedStack(
            index: _selectedIndex,
            children: [for (final tab in tabs) tab.page],
          ),
          bottomNavigationBar: NavigationBar(
            selectedIndex: _selectedIndex,
            onDestinationSelected: (index) =>
                setState(() => _selectedIndex = index),
            destinations: [
              for (final tab in tabs)
                NavigationDestination(
                  icon: Icon(tab.icon),
                  label: tab.label,
                ),
            ],
          ),
        );
      },
    );
  }
}

class _AdminTab {
  const _AdminTab(
      {required this.label, required this.icon, required this.page});
  final String label;
  final IconData icon;
  final Widget page;
}

class _OverviewTab extends StatefulWidget {
  const _OverviewTab({required this.api});
  final ApiClient api;

  @override
  State<_OverviewTab> createState() => _OverviewTabState();
}

class _OverviewTabState extends State<_OverviewTab> {
  late Future<Map<String, dynamic>> _future;

  @override
  void initState() {
    super.initState();
    _future = widget.api.getAdminOverview();
  }

  Future<void> _refresh() async {
    setState(() => _future = widget.api.getAdminOverview());
    await _future;
  }

  @override
  Widget build(BuildContext context) => FutureBuilder<Map<String, dynamic>>(
        future: _future,
        builder: (context, snapshot) {
          if (snapshot.connectionState != ConnectionState.done) {
            return const Center(child: CircularProgressIndicator());
          }
          if (snapshot.hasError || snapshot.data == null) {
            return _AdminError(onRetry: _refresh);
          }
          final data = snapshot.data!;
          return RefreshIndicator(
            onRefresh: _refresh,
            child: ListView(
              padding: const EdgeInsets.all(16),
              children: [
                Text(
                  context.tr('Last 30 days', '30 ngày gần nhất'),
                  style: Theme.of(context).textTheme.titleMedium,
                ),
                const SizedBox(height: 12),
                _MetricGrid(metrics: [
                  _Metric(
                    context.tr('Total users', 'Tổng người dùng'),
                    '${data['users_total']}',
                    Icons.people_alt_outlined,
                  ),
                  _Metric(
                    context.tr('New users', 'Người dùng mới'),
                    '${data['users_new_30d']}',
                    Icons.person_add_alt_1_outlined,
                  ),
                  _Metric(
                    context.tr('AI scans', 'Lượt phân tích AI'),
                    '${data['food_scans_30d']}',
                    Icons.auto_awesome_outlined,
                  ),
                  _Metric(
                    context.tr('Scans today', 'Lượt hôm nay'),
                    '${data['food_scans_today']}',
                    Icons.today_outlined,
                  ),
                  _Metric(
                    context.tr('Feedback responses', 'Lượt feedback'),
                    '${data['feedback_responses_30d']}',
                    Icons.rate_review_outlined,
                  ),
                  _Metric(
                    context.tr('Accuracy feedback', 'Đánh giá chính xác'),
                    data['feedback_accuracy_percent'] == null
                        ? '—'
                        : '${data['feedback_accuracy_percent']}%',
                    Icons.verified_outlined,
                  ),
                  _Metric(
                    context.tr('Pro subscribers', 'Thuê bao Pro'),
                    '${data['pro_subscribers']}',
                    Icons.workspace_premium_outlined,
                  ),
                  _Metric(
                    context.tr('Pro conversion', 'Tỷ lệ lên Pro'),
                    '${data['pro_conversion_percent']}%',
                    Icons.trending_up_rounded,
                  ),
                ]),
                const SizedBox(height: 16),
                Text(
                  context.tr(
                    'Metrics are aggregated. Personal meal and weight records are not shown here.',
                    'Số liệu được tổng hợp; nhật ký ăn và cân nặng cá nhân không hiển thị ở đây.',
                  ),
                  style: TextStyle(
                    color: context.palette.textSecondary,
                    fontSize: 12,
                  ),
                ),
              ],
            ),
          );
        },
      );
}

class _FeedbackTab extends StatefulWidget {
  const _FeedbackTab({required this.api});
  final ApiClient api;

  @override
  State<_FeedbackTab> createState() => _FeedbackTabState();
}

class _FeedbackTabState extends State<_FeedbackTab> {
  late Future<Map<String, dynamic>> _future;

  @override
  void initState() {
    super.initState();
    _future = widget.api.getAdminFeedbackMetrics();
  }

  Future<void> _refresh() async {
    setState(() => _future = widget.api.getAdminFeedbackMetrics());
    await _future;
  }

  @override
  Widget build(BuildContext context) => FutureBuilder<Map<String, dynamic>>(
        future: _future,
        builder: (context, snapshot) {
          if (snapshot.connectionState != ConnectionState.done) {
            return const Center(child: CircularProgressIndicator());
          }
          if (snapshot.hasError || snapshot.data == null) {
            return _AdminError(onRetry: _refresh);
          }
          final data = snapshot.data!;
          final reasons = data['inaccuracy_reasons'] as Map<String, dynamic>;
          return RefreshIndicator(
            onRefresh: _refresh,
            child: ListView(
              padding: const EdgeInsets.all(16),
              children: [
                _MetricGrid(metrics: [
                  _Metric(
                    context.tr('Responses', 'Phản hồi'),
                    '${data['responses']}',
                    Icons.forum_outlined,
                  ),
                  _Metric(
                    context.tr('Marked accurate', 'Đánh giá đúng'),
                    data['accuracy_rate_percent'] == null
                        ? '—'
                        : '${data['accuracy_rate_percent']}%',
                    Icons.thumb_up_alt_outlined,
                  ),
                ]),
                const SizedBox(height: 20),
                Text(
                  context.tr('Reported issue', 'Lý do báo sai'),
                  style: Theme.of(context).textTheme.titleMedium,
                ),
                const SizedBox(height: 8),
                for (final entry in reasons.entries)
                  Card(
                    child: ListTile(
                      leading: const Icon(Icons.label_outline_rounded),
                      title: Text(_reasonLabel(context, entry.key)),
                      trailing: Text('${entry.value}'),
                    ),
                  ),
                if (reasons.isEmpty)
                  Padding(
                    padding: const EdgeInsets.only(top: 12),
                    child: Text(context.tr(
                      'No issue reports in this period.',
                      'Chưa có báo cáo lỗi trong giai đoạn này.',
                    )),
                  ),
                const SizedBox(height: 14),
                Text(
                  context.tr(
                    'Only aggregate feedback is shown; individual users and meals are not exposed.',
                    'Chỉ hiển thị feedback tổng hợp; không lộ người dùng hay món ăn cá nhân.',
                  ),
                  style: TextStyle(
                    color: context.palette.textSecondary,
                    fontSize: 12,
                  ),
                ),
              ],
            ),
          );
        },
      );
}

String _reasonLabel(BuildContext context, String value) => switch (value) {
      'wrong_food' => context.tr('Wrong food', 'Nhận diện sai món'),
      'portion' => context.tr('Portion size', 'Sai khẩu phần'),
      'nutrition' => context.tr('Nutrition values', 'Sai dinh dưỡng'),
      _ => context.tr('Other', 'Khác'),
    };

class _UsersTab extends StatefulWidget {
  const _UsersTab({required this.api, required this.capabilities});
  final ApiClient api;
  final Map<String, dynamic> capabilities;

  @override
  State<_UsersTab> createState() => _UsersTabState();
}

class _UsersTabState extends State<_UsersTab> {
  final _search = TextEditingController();
  late Future<Map<String, dynamic>> _future;

  @override
  void initState() {
    super.initState();
    _future = widget.api.getAdminUsers();
  }

  @override
  void dispose() {
    _search.dispose();
    super.dispose();
  }

  Future<void> _load([String query = '']) async {
    setState(() => _future = widget.api.getAdminUsers(query: query));
    await _future;
  }

  Future<void> _manageUser(Map<String, dynamic> user) async {
    final selected = await showModalBottomSheet<String>(
      context: context,
      builder: (sheetContext) => SafeArea(
        child: Column(mainAxisSize: MainAxisSize.min, children: [
          ListTile(
            title: Text(user['display_name']?.toString().isNotEmpty == true
                ? user['display_name'] as String
                : user['email'] as String),
            subtitle: Text(
                '${user['role']} · ${user['is_active'] == true ? 'Active' : 'Disabled'}'),
          ),
          if (widget.capabilities['manage_roles'] == true)
            for (final role in ['user', 'support', 'analyst', 'admin', 'owner'])
              ListTile(
                leading: Icon(user['role'] == role
                    ? Icons.check_circle
                    : Icons.shield_outlined),
                title: Text(context.tr(role, role)),
                onTap: () => Navigator.pop(sheetContext, 'role:$role'),
              ),
          if (widget.capabilities['manage_users'] == true)
            ListTile(
              leading: Icon(user['is_active'] == true
                  ? Icons.person_off_outlined
                  : Icons.person_outline),
              title: Text(user['is_active'] == true
                  ? context.tr('Disable account', 'Khóa tài khoản')
                  : context.tr('Enable account', 'Mở khóa tài khoản')),
              onTap: () => Navigator.pop(
                  sheetContext, 'status:${user['is_active'] != true}'),
            ),
        ]),
      ),
    );
    if (selected == null || !mounted) return;
    final parts = selected.split(':');
    try {
      if (parts.first == 'role') {
        await widget.api.updateAdminUserRole(user['id'] as String, parts.last);
      } else {
        await widget.api.updateAdminUserStatus(
          user['id'] as String,
          parts.last == 'true',
        );
      }
      await _load(_search.text);
    } catch (error) {
      if (!mounted) return;
      final lang = Localizations.localeOf(context).languageCode;
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          content: Text(ApiException.userMessageFor(error, languageCode: lang)),
        ),
      );
    }
  }

  @override
  Widget build(BuildContext context) => Column(children: [
        Padding(
          padding: const EdgeInsets.fromLTRB(14, 14, 14, 8),
          child: TextField(
            controller: _search,
            textInputAction: TextInputAction.search,
            onSubmitted: _load,
            decoration: InputDecoration(
              hintText:
                  context.tr('Search name or email', 'Tìm tên hoặc email'),
              prefixIcon: const Icon(Icons.search),
              suffixIcon: IconButton(
                icon: const Icon(Icons.arrow_forward),
                onPressed: () => _load(_search.text),
              ),
            ),
          ),
        ),
        Expanded(
          child: FutureBuilder<Map<String, dynamic>>(
            future: _future,
            builder: (context, snapshot) {
              if (snapshot.connectionState != ConnectionState.done) {
                return const Center(child: CircularProgressIndicator());
              }
              if (snapshot.hasError || snapshot.data == null) {
                return _AdminError(onRetry: () => _load(_search.text));
              }
              final users = snapshot.data!['users'] as List<dynamic>;
              return RefreshIndicator(
                onRefresh: () => _load(_search.text),
                child: ListView.builder(
                  itemCount: users.length,
                  itemBuilder: (context, index) {
                    final user = users[index] as Map<String, dynamic>;
                    return ListTile(
                      leading: CircleAvatar(
                        backgroundColor: user['is_active'] == true
                            ? context.palette.brandSoft
                            : context.palette.surfaceRaised,
                        child: Icon(
                          user['is_active'] == true
                              ? Icons.person_outline
                              : Icons.person_off_outlined,
                          color: context.palette.brand,
                        ),
                      ),
                      title: Text(
                          user['display_name']?.toString().isNotEmpty == true
                              ? user['display_name'] as String
                              : user['email'] as String),
                      subtitle: Text(
                          '${user['email']} · ${user['role']} · ${user['is_active'] == true ? 'Active' : 'Disabled'}'),
                      trailing: const Icon(Icons.more_vert),
                      onTap: () => _manageUser(user),
                    );
                  },
                ),
              );
            },
          ),
        ),
      ]);
}

class _AuditTab extends StatefulWidget {
  const _AuditTab({required this.api});
  final ApiClient api;

  @override
  State<_AuditTab> createState() => _AuditTabState();
}

class _AuditTabState extends State<_AuditTab> {
  late Future<Map<String, dynamic>> _future;

  @override
  void initState() {
    super.initState();
    _future = widget.api.getAdminAuditEvents();
  }

  Future<void> _refresh() async {
    setState(() => _future = widget.api.getAdminAuditEvents());
    await _future;
  }

  @override
  Widget build(BuildContext context) => FutureBuilder<Map<String, dynamic>>(
        future: _future,
        builder: (context, snapshot) {
          if (snapshot.connectionState != ConnectionState.done) {
            return const Center(child: CircularProgressIndicator());
          }
          if (snapshot.hasError || snapshot.data == null) {
            return _AdminError(onRetry: _refresh);
          }
          final events = snapshot.data!['events'] as List<dynamic>;
          return RefreshIndicator(
            onRefresh: _refresh,
            child: ListView.builder(
              padding: const EdgeInsets.all(8),
              itemCount: events.length,
              itemBuilder: (context, index) {
                final event = events[index] as Map<String, dynamic>;
                final metadata = event['metadata'] as Map<String, dynamic>;
                return Card(
                  child: ListTile(
                    leading: const Icon(Icons.history_rounded),
                    title: Text(event['action'] as String),
                    subtitle: Text(
                      '${event['created_at']}\n${metadata.entries.map((entry) => '${entry.key}: ${entry.value}').join(' · ')}',
                    ),
                    isThreeLine: true,
                  ),
                );
              },
            ),
          );
        },
      );
}

class _Metric {
  const _Metric(this.label, this.value, this.icon);
  final String label;
  final String value;
  final IconData icon;
}

class _MetricGrid extends StatelessWidget {
  const _MetricGrid({required this.metrics});
  final List<_Metric> metrics;

  @override
  Widget build(BuildContext context) => LayoutBuilder(
        builder: (context, constraints) {
          final columns = constraints.maxWidth > 600 ? 3 : 2;
          return GridView.count(
            crossAxisCount: columns,
            shrinkWrap: true,
            physics: const NeverScrollableScrollPhysics(),
            mainAxisSpacing: 10,
            crossAxisSpacing: 10,
            childAspectRatio: 1.35,
            children: [
              for (final metric in metrics)
                Container(
                  padding: const EdgeInsets.all(13),
                  decoration: BoxDecoration(
                    color: context.palette.surface,
                    borderRadius: BorderRadius.circular(AppRadius.md),
                    border: Border.all(color: context.palette.outline),
                  ),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Icon(metric.icon, color: context.palette.brand),
                      Text(metric.value,
                          style: Theme.of(context).textTheme.titleLarge),
                      Text(metric.label,
                          style: TextStyle(
                            color: context.palette.textSecondary,
                            fontSize: 11,
                          )),
                    ],
                  ),
                ),
            ],
          );
        },
      );
}

class _AdminError extends StatelessWidget {
  const _AdminError({required this.onRetry});
  final Future<void> Function() onRetry;

  @override
  Widget build(BuildContext context) => Center(
        child: Padding(
          padding: const EdgeInsets.all(24),
          child: Column(mainAxisSize: MainAxisSize.min, children: [
            Text(context.tr(
              'Could not load this admin view.',
              'Không tải được dữ liệu quản trị.',
            )),
            const SizedBox(height: 12),
            OutlinedButton.icon(
              onPressed: onRetry,
              icon: const Icon(Icons.refresh),
              label: Text(context.tr('Retry', 'Thử lại')),
            ),
          ]),
        ),
      );
}
