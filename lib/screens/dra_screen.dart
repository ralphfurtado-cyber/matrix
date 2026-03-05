import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import '../theme/app_colors.dart';
import 'home_screen.dart';
import 'dra_client_detail_screen.dart';

// ── Colour aliases ─────────────────────────────────────────────────────────

const _headerBg    = AppColors.darkNavy;
const _primaryBlue = AppColors.primaryBlue;
const _lightBg     = AppColors.backgroundLight;
const _cardBg      = AppColors.surface;
const _divider     = AppColors.border;
const _textPrimary = AppColors.textPrimary;
const _textSecondary = AppColors.textSecondary;
const _textTertiary  = AppColors.textTertiary;
const _textMuted     = AppColors.textMuted;
const _navGray       = AppColors.textInactiveNav;
const _blueLight     = AppColors.blueLight;
const _borderColor   = AppColors.border;
const _accentBlue    = AppColors.accentBlue;
const _warning       = AppColors.warning;
const _error         = AppColors.error;

// ── Mock data ──────────────────────────────────────────────────────────────

const _draClients = [
  DraClient(name: 'Amit Sharma',  createdOn: '02 Jan', opened: true,  firstTrade: true,  active: true,  brokerage: '₹ 8,500',  draName: 'Rahul S'),
  DraClient(name: 'Riya Mehta',   createdOn: '05 Jan', opened: true,  firstTrade: false, active: false, brokerage: '₹ 0',      draName: 'Rahul S'),
  DraClient(name: 'Karan Gupta',  createdOn: '10 Jan', opened: true,  firstTrade: true,  active: true,  brokerage: '₹ 12,200', draName: 'Meera K'),
  DraClient(name: 'Pooja Verma',  createdOn: '14 Jan', opened: false, firstTrade: false, active: false, brokerage: '₹ 0',      draName: 'Meera K'),
  DraClient(name: 'Suresh Nair',  createdOn: '18 Jan', opened: true,  firstTrade: true,  active: false, brokerage: '₹ 3,100',  draName: 'Rahul S'),
  DraClient(name: 'Divya Pillai', createdOn: '22 Jan', opened: true,  firstTrade: true,  active: true,  brokerage: '₹ 6,750',  draName: 'Anita R'),
];

class _DraPerf {
  final String name;
  final int leads;
  final int accounts;
  final int active;
  final String brokerage;
  const _DraPerf(this.name, this.leads, this.accounts, this.active, this.brokerage);
}

const _draPerformance = [
  _DraPerf('Rahul S',  120, 85,  62, '4.2L'),
  _DraPerf('Meera K',  210, 140, 90, '7.8L'),
  _DraPerf('Anita R',   98, 72,  44, '3.1L'),
  _DraPerf('Vikram T',  65, 45,  30, '1.9L'),
];

// ── Main Screen ────────────────────────────────────────────────────────────

class DraScreen extends StatefulWidget {
  const DraScreen({super.key});

  @override
  State<DraScreen> createState() => _DraScreenState();
}

class _DraScreenState extends State<DraScreen> {
  int _activeTab = 0;   // 0 = Dashboard, 1 = Client List
  bool _isAdmin = true; // role toggle (true = DRA Admin)

  @override
  Widget build(BuildContext context) {
    return AnnotatedRegion<SystemUiOverlayStyle>(
      value: SystemUiOverlayStyle.light,
      child: Scaffold(
        backgroundColor: _lightBg,
        body: Column(
          children: [
            _DraHeader(
              isAdmin: _isAdmin,
              onRoleToggle: () => setState(() => _isAdmin = !_isAdmin),
            ),
            _DraTabBar(
              activeTab: _activeTab,
              onTabTap: (i) => setState(() => _activeTab = i),
            ),
            Expanded(
              child: _activeTab == 0
                  ? _DashboardTab(isAdmin: _isAdmin)
                  : _ClientListTab(isAdmin: _isAdmin),
            ),
          ],
        ),
        bottomNavigationBar: _DraBottomNav(),
      ),
    );
  }
}

// ── Header ─────────────────────────────────────────────────────────────────

class _DraHeader extends StatelessWidget {
  final bool isAdmin;
  final VoidCallback onRoleToggle;
  const _DraHeader({required this.isAdmin, required this.onRoleToggle});

  @override
  Widget build(BuildContext context) {
    final top = MediaQuery.of(context).padding.top;
    return Container(
      color: _headerBg,
      padding: EdgeInsets.fromLTRB(16, top + 12, 16, 16),
      child: Row(
        children: [
          GestureDetector(
            onTap: () => Navigator.of(context).maybePop(),
            child: Container(
              width: 36,
              height: 36,
              alignment: Alignment.center,
              child: const Icon(Icons.arrow_back_ios_new_rounded,
                  color: Colors.white, size: 20),
            ),
          ),
          const SizedBox(width: 8),
          Expanded(
            child: Text.rich(
              TextSpan(children: [
                const TextSpan(
                  text: 'DRA ',
                  style: TextStyle(
                    color: Colors.white,
                    fontSize: 23,
                    fontWeight: FontWeight.w700,
                    letterSpacing: -0.46,
                  ),
                ),
                TextSpan(
                  text: '(BlinkX)',
                  style: TextStyle(
                    color: Colors.white.withValues(alpha: 0.8),
                    fontSize: 23,
                    fontWeight: FontWeight.w300,
                    letterSpacing: -0.46,
                  ),
                ),
              ]),
            ),
          ),
          // Role toggle chip (demo: switches between DRA and Admin views)
          GestureDetector(
            onTap: onRoleToggle,
            child: Container(
              padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 5),
              decoration: BoxDecoration(
                color: Colors.white.withValues(alpha: 0.15),
                borderRadius: BorderRadius.circular(20),
                border: Border.all(
                    color: Colors.white.withValues(alpha: 0.3), width: 1),
              ),
              child: Row(
                mainAxisSize: MainAxisSize.min,
                children: [
                  Text(
                    isAdmin ? 'Admin' : 'DRA',
                    style: const TextStyle(
                        color: Colors.white,
                        fontSize: 12,
                        fontWeight: FontWeight.w500),
                  ),
                  const SizedBox(width: 4),
                  const Icon(Icons.swap_horiz, color: Colors.white, size: 14),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }
}

// ── Tab Bar ────────────────────────────────────────────────────────────────

class _DraTabBar extends StatelessWidget {
  final int activeTab;
  final ValueChanged<int> onTabTap;
  const _DraTabBar({required this.activeTab, required this.onTabTap});

  @override
  Widget build(BuildContext context) {
    return Container(
      color: _cardBg,
      padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
      child: Container(
        height: 44,
        decoration: BoxDecoration(
          color: _lightBg,
          borderRadius: BorderRadius.circular(50),
        ),
        padding: const EdgeInsets.all(3),
        child: Row(
          children: [
            _Tab(label: 'Dashboard',   active: activeTab == 0, onTap: () => onTabTap(0)),
            _Tab(label: 'Client List', active: activeTab == 1, onTap: () => onTabTap(1)),
          ],
        ),
      ),
    );
  }
}

class _Tab extends StatelessWidget {
  final String label;
  final bool active;
  final VoidCallback onTap;
  const _Tab({required this.label, required this.active, required this.onTap});

  @override
  Widget build(BuildContext context) {
    return Expanded(
      child: GestureDetector(
        onTap: onTap,
        behavior: HitTestBehavior.opaque,
        child: Container(
          alignment: Alignment.center,
          decoration: active
              ? BoxDecoration(
                  color: _primaryBlue,
                  border: Border.all(color: _primaryBlue, width: 1.1),
                  borderRadius: BorderRadius.circular(50),
                )
              : null,
          child: Text(
            label,
            style: TextStyle(
              fontSize: 14,
              fontWeight: active ? FontWeight.w500 : FontWeight.w400,
              color: active ? Colors.white : _textTertiary,
            ),
          ),
        ),
      ),
    );
  }
}

// ── Dashboard Tab ──────────────────────────────────────────────────────────

class _DashboardTab extends StatelessWidget {
  final bool isAdmin;
  const _DashboardTab({required this.isAdmin});

  @override
  Widget build(BuildContext context) {
    return SingleChildScrollView(
      padding: const EdgeInsets.fromLTRB(16, 20, 16, 24),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          _DashFilterRow(isAdmin: isAdmin),
          const SizedBox(height: 20),
          // Hero brokerage card
          _HeroBrokerageCard(isAdmin: isAdmin),
          const SizedBox(height: 20),
          // Conversion funnel (DRA) or KPI grid (Admin)
          if (isAdmin) ...[
            _AdminKpiGrid(),
            const SizedBox(height: 20),
            _DraLeaderboard(),
          ] else ...[
            _ConversionFunnel(),
          ],
          const SizedBox(height: 20),
          _TradeSummaryCards(),
        ],
      ),
    );
  }
}

// Filter row
class _DashFilterRow extends StatelessWidget {
  final bool isAdmin;
  const _DashFilterRow({required this.isAdmin});

  @override
  Widget build(BuildContext context) {
    return Row(
      children: [
        _FilterDropdown(label: isAdmin ? 'Month-to-Date' : 'Last 30 Days'),
        if (isAdmin) ...[
          const SizedBox(width: 10),
          _FilterDropdown(label: 'All DRAs'),
        ],
      ],
    );
  }
}

class _FilterDropdown extends StatelessWidget {
  final String label;
  const _FilterDropdown({required this.label});

  @override
  Widget build(BuildContext context) {
    return Container(
      height: 36,
      padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 8),
      decoration: BoxDecoration(
        color: _cardBg,
        borderRadius: BorderRadius.circular(20),
        border: Border.all(color: _borderColor),
        boxShadow: const [
          BoxShadow(color: Color(0x08000000), blurRadius: 4, offset: Offset(0, 1)),
        ],
      ),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          Text(
            label,
            style: const TextStyle(
                fontSize: 13,
                fontWeight: FontWeight.w500,
                color: _textSecondary),
          ),
          const SizedBox(width: 4),
          const Icon(Icons.keyboard_arrow_down_rounded,
              size: 16, color: _textTertiary),
        ],
      ),
    );
  }
}

// ── Hero Brokerage Card ────────────────────────────────────────────────────

class _HeroBrokerageCard extends StatelessWidget {
  final bool isAdmin;
  const _HeroBrokerageCard({required this.isAdmin});

  @override
  Widget build(BuildContext context) {
    final amount   = isAdmin ? '₹ 52L' : '₹ 4,25,000';
    final trend    = isAdmin ? '+18%' : '+12%';
    final progress = isAdmin ? 0.74 : 0.85;
    final target   = isAdmin ? 'of ₹ 70L target' : 'of ₹ 5,00,000 target';
    final subtitle = isAdmin ? '18 Active DRAs · Month-to-Date' : 'Last 30 Days';

    return Container(
      width: double.infinity,
      padding: const EdgeInsets.all(20),
      decoration: BoxDecoration(
        gradient: const LinearGradient(
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
          colors: [_headerBg, _primaryBlue],
        ),
        borderRadius: BorderRadius.circular(16),
        boxShadow: [
          BoxShadow(
            color: _primaryBlue.withValues(alpha: 0.30),
            blurRadius: 20,
            offset: const Offset(0, 6),
          ),
        ],
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          // Label row
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  const Text(
                    'Brokerage Generated',
                    style: TextStyle(
                      color: Colors.white70,
                      fontSize: 13,
                      fontWeight: FontWeight.w400,
                    ),
                  ),
                  const SizedBox(height: 2),
                  Text(
                    subtitle,
                    style: const TextStyle(
                      color: Colors.white38,
                      fontSize: 11,
                      fontWeight: FontWeight.w400,
                    ),
                  ),
                ],
              ),
              // Trend badge
              Container(
                padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 5),
                decoration: BoxDecoration(
                  color: Colors.white.withValues(alpha: 0.12),
                  borderRadius: BorderRadius.circular(20),
                  border: Border.all(
                      color: Colors.white.withValues(alpha: 0.3)),
                ),
                child: Row(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    const Icon(Icons.trending_up_rounded,
                        color: Colors.white, size: 14),
                    const SizedBox(width: 4),
                    Text(
                      trend,
                      style: const TextStyle(
                        color: Colors.white,
                        fontSize: 13,
                        fontWeight: FontWeight.w600,
                      ),
                    ),
                  ],
                ),
              ),
            ],
          ),
          const SizedBox(height: 14),
          // Large amount
          Text(
            amount,
            style: const TextStyle(
              color: Colors.white,
              fontSize: 32,
              fontWeight: FontWeight.w800,
              letterSpacing: -1,
            ),
          ),
          const SizedBox(height: 16),
          // Progress bar
          Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Text(
                    '${(progress * 100).toInt()}% achieved',
                    style: const TextStyle(
                        color: Colors.white70,
                        fontSize: 12,
                        fontWeight: FontWeight.w500),
                  ),
                  Text(
                    target,
                    style: const TextStyle(
                        color: Colors.white38,
                        fontSize: 11,
                        fontWeight: FontWeight.w400),
                  ),
                ],
              ),
              const SizedBox(height: 8),
              ClipRRect(
                borderRadius: BorderRadius.circular(4),
                child: Stack(
                  children: [
                    Container(
                      height: 6,
                      color: Colors.white.withValues(alpha: 0.15),
                    ),
                    FractionallySizedBox(
                      widthFactor: progress,
                      child: Container(
                        height: 6,
                        decoration: BoxDecoration(
                          gradient: const LinearGradient(
                            colors: [_accentBlue, Colors.white],
                          ),
                          borderRadius: BorderRadius.circular(4),
                        ),
                      ),
                    ),
                  ],
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }
}

// ── Conversion Funnel (DRA view) ───────────────────────────────────────────

class _ConversionFunnel extends StatelessWidget {
  static const _steps = [
    _FunnelStep('Total Leads', 120, 1.0, _primaryBlue),
    _FunnelStep('Accounts Opened', 85, 0.708, _accentBlue),
    _FunnelStep('Active Traders', 62, 0.517, _headerBg),
  ];

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        const Text(
          'Conversion Pipeline',
          style: TextStyle(
              fontSize: 16, fontWeight: FontWeight.w700, color: _textSecondary),
        ),
        const SizedBox(height: 12),
        Container(
          padding: const EdgeInsets.all(16),
          decoration: BoxDecoration(
            color: _cardBg,
            borderRadius: BorderRadius.circular(14),
            boxShadow: const [
              BoxShadow(
                  color: Color(0x0A000000), blurRadius: 8, offset: Offset(0, 1)),
            ],
          ),
          child: Column(
            children: _steps.asMap().entries.map((e) {
              final step = e.value;
              final isLast = e.key == _steps.length - 1;
              return Column(
                children: [
                  Row(
                    children: [
                      SizedBox(
                        width: 110,
                        child: Text(
                          step.label,
                          style: const TextStyle(
                              fontSize: 12,
                              fontWeight: FontWeight.w500,
                              color: _textMuted),
                        ),
                      ),
                      Expanded(
                        child: LayoutBuilder(builder: (ctx, constraints) {
                          return Stack(
                            children: [
                              Container(
                                height: 22,
                                decoration: BoxDecoration(
                                  color: step.color.withValues(alpha: 0.10),
                                  borderRadius: BorderRadius.circular(4),
                                ),
                              ),
                              FractionallySizedBox(
                                widthFactor: step.fraction,
                                child: Container(
                                  height: 22,
                                  decoration: BoxDecoration(
                                    color: step.color.withValues(alpha: 0.85),
                                    borderRadius: BorderRadius.circular(4),
                                  ),
                                ),
                              ),
                              Positioned.fill(
                                child: Padding(
                                  padding: const EdgeInsets.symmetric(horizontal: 8),
                                  child: Row(
                                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                                    children: [
                                      Text(
                                        '${step.value}',
                                        style: const TextStyle(
                                          color: Colors.white,
                                          fontSize: 12,
                                          fontWeight: FontWeight.w700,
                                        ),
                                      ),
                                      Text(
                                        '${(step.fraction * 100).toInt()}%',
                                        style: TextStyle(
                                          color: Colors.white.withValues(alpha: 0.85),
                                          fontSize: 11,
                                          fontWeight: FontWeight.w500,
                                        ),
                                      ),
                                    ],
                                  ),
                                ),
                              ),
                            ],
                          );
                        }),
                      ),
                    ],
                  ),
                  if (!isLast) const SizedBox(height: 10),
                ],
              );
            }).toList(),
          ),
        ),
      ],
    );
  }
}

class _FunnelStep {
  final String label;
  final int value;
  final double fraction;
  final Color color;
  const _FunnelStep(this.label, this.value, this.fraction, this.color);
}

// ── Admin KPI Grid ─────────────────────────────────────────────────────────

class _AdminKpiGrid extends StatelessWidget {
  static const _kpis = [
    _KpiTile('Total DRAs', '18', '+2', Icons.group_outlined, _primaryBlue),
    _KpiTile('Total Leads', '2,350', '+11%', Icons.person_add_alt_outlined, _accentBlue),
    _KpiTile('Accounts Opened', '1,420', '+9%', Icons.how_to_reg_outlined, _warning),
    _KpiTile('Active Traders', '890', '+7%', Icons.show_chart_rounded, _primaryBlue),
  ];

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        const Text(
          'Key Metrics',
          style: TextStyle(
              fontSize: 16, fontWeight: FontWeight.w700, color: _textSecondary),
        ),
        const SizedBox(height: 12),
        Row(children: [
          Expanded(child: _KpiTileCard(kpi: _kpis[0])),
          const SizedBox(width: 12),
          Expanded(child: _KpiTileCard(kpi: _kpis[1])),
        ]),
        const SizedBox(height: 12),
        Row(children: [
          Expanded(child: _KpiTileCard(kpi: _kpis[2])),
          const SizedBox(width: 12),
          Expanded(child: _KpiTileCard(kpi: _kpis[3])),
        ]),
      ],
    );
  }
}

class _KpiTile {
  final String label, value, trend;
  final IconData icon;
  final Color color;
  const _KpiTile(this.label, this.value, this.trend, this.icon, this.color);
}

class _KpiTileCard extends StatelessWidget {
  final _KpiTile kpi;
  const _KpiTileCard({required this.kpi});

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(14),
      decoration: BoxDecoration(
        color: _cardBg,
        borderRadius: BorderRadius.circular(14),
        boxShadow: const [
          BoxShadow(
              color: Color(0x0A000000), blurRadius: 8, offset: Offset(0, 1)),
        ],
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Container(
                width: 32,
                height: 32,
                decoration: BoxDecoration(
                  color: kpi.color.withValues(alpha: 0.12),
                  borderRadius: BorderRadius.circular(8),
                ),
                child: Icon(kpi.icon, size: 16, color: kpi.color),
              ),
              Container(
                padding: const EdgeInsets.symmetric(horizontal: 6, vertical: 2),
                decoration: BoxDecoration(
                  color: _blueLight,
                  borderRadius: BorderRadius.circular(20),
                ),
                child: Row(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    const Icon(Icons.arrow_upward_rounded,
                        size: 10, color: _primaryBlue),
                    const SizedBox(width: 2),
                    Text(
                      kpi.trend,
                      style: const TextStyle(
                          fontSize: 10,
                          fontWeight: FontWeight.w600,
                          color: _primaryBlue),
                    ),
                  ],
                ),
              ),
            ],
          ),
          const SizedBox(height: 12),
          Text(
            kpi.value,
            style: const TextStyle(
              fontSize: 22,
              fontWeight: FontWeight.w800,
              color: _textPrimary,
              letterSpacing: -0.5,
            ),
          ),
          const SizedBox(height: 4),
          Text(
            kpi.label,
            style: const TextStyle(
                fontSize: 12, fontWeight: FontWeight.w400, color: _textMuted),
          ),
        ],
      ),
    );
  }
}

// ── DRA Leaderboard (Admin) ────────────────────────────────────────────────

class _DraLeaderboard extends StatelessWidget {
  // brokerage values in Lakhs for bar calculation
  static const _maxBrokerage = 7.8;
  static const _rankColors = [
    _warning,       // 1st — warm gold feel
    _textMuted,     // 2nd — silver/muted
    _accentBlue,    // 3rd — accent blue
    _textTertiary,  // 4th — subtle grey
  ];

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            const Text(
              'DRA Leaderboard',
              style: TextStyle(
                  fontSize: 16,
                  fontWeight: FontWeight.w700,
                  color: _textSecondary),
            ),
            Container(
              padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 4),
              decoration: BoxDecoration(
                color: _blueLight,
                borderRadius: BorderRadius.circular(20),
              ),
              child: const Text(
                'By Brokerage',
                style: TextStyle(
                    fontSize: 11,
                    fontWeight: FontWeight.w600,
                    color: _primaryBlue),
              ),
            ),
          ],
        ),
        const SizedBox(height: 12),
        Container(
          decoration: BoxDecoration(
            color: _cardBg,
            borderRadius: BorderRadius.circular(14),
            boxShadow: const [
              BoxShadow(
                  color: Color(0x0A000000), blurRadius: 8, offset: Offset(0, 1)),
            ],
          ),
          child: Column(
            children: _draPerformance.asMap().entries.map((e) {
              final rank = e.key;
              final perf = e.value;
              final isLast = rank == _draPerformance.length - 1;
              // parse brokerage e.g. "4.2L" → 4.2
              final brokVal = double.tryParse(
                      perf.brokerage.replaceAll('L', '').replaceAll('₹', '').trim()) ??
                  0.0;
              final fraction = (brokVal / _maxBrokerage).clamp(0.0, 1.0);

              return Container(
                padding: const EdgeInsets.symmetric(
                    horizontal: 16, vertical: 14),
                decoration: BoxDecoration(
                  border: isLast
                      ? null
                      : const Border(bottom: BorderSide(color: _divider)),
                ),
                child: Row(
                  children: [
                    // Rank badge
                    Container(
                      width: 26,
                      height: 26,
                      decoration: BoxDecoration(
                        color: _rankColors[rank].withValues(alpha: 0.15),
                        shape: BoxShape.circle,
                      ),
                      child: Center(
                        child: Text(
                          '#${rank + 1}',
                          style: TextStyle(
                            fontSize: 11,
                            fontWeight: FontWeight.w700,
                            color: _rankColors[rank],
                          ),
                        ),
                      ),
                    ),
                    const SizedBox(width: 10),
                    // Name
                    SizedBox(
                      width: 60,
                      child: Text(
                        perf.name,
                        style: const TextStyle(
                            fontSize: 13,
                            fontWeight: FontWeight.w600,
                            color: _textPrimary),
                        overflow: TextOverflow.ellipsis,
                      ),
                    ),
                    const SizedBox(width: 10),
                    // Bar
                    Expanded(
                      child: ClipRRect(
                        borderRadius: BorderRadius.circular(4),
                        child: Stack(
                          children: [
                            Container(
                                height: 8,
                                color: _lightBg),
                            FractionallySizedBox(
                              widthFactor: fraction,
                              child: Container(
                                height: 8,
                                decoration: BoxDecoration(
                                  gradient: LinearGradient(
                                    colors: [
                                      _primaryBlue,
                                      _rankColors[rank],
                                    ],
                                  ),
                                  borderRadius: BorderRadius.circular(4),
                                ),
                              ),
                            ),
                          ],
                        ),
                      ),
                    ),
                    const SizedBox(width: 10),
                    // Brokerage
                    SizedBox(
                      width: 42,
                      child: Text(
                        perf.brokerage,
                        textAlign: TextAlign.right,
                        style: const TextStyle(
                          fontSize: 13,
                          fontWeight: FontWeight.w700,
                          color: _primaryBlue,
                        ),
                      ),
                    ),
                    const SizedBox(width: 8),
                    // View
                    GestureDetector(
                      onTap: () {},
                      child: Container(
                        padding: const EdgeInsets.symmetric(
                            horizontal: 8, vertical: 4),
                        decoration: BoxDecoration(
                          color: _blueLight,
                          borderRadius: BorderRadius.circular(4),
                        ),
                        child: const Text(
                          'View',
                          style: TextStyle(
                              fontSize: 11,
                              fontWeight: FontWeight.w600,
                              color: _primaryBlue),
                        ),
                      ),
                    ),
                  ],
                ),
              );
            }).toList(),
          ),
        ),
      ],
    );
  }
}

// ── Trade Summary Cards ────────────────────────────────────────────────────

class _TradeSummaryCards extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        const Text(
          'Trade Summary',
          style: TextStyle(
              fontSize: 16, fontWeight: FontWeight.w700, color: _textSecondary),
        ),
        const SizedBox(height: 12),
        Row(
          children: [
            Expanded(
              child: _TradeStatCard(
                label: 'Total\nTrades',
                value: '1,240',
                icon: Icons.receipt_long_outlined,
                bgColor: _blueLight,
                iconColor: _primaryBlue,
                valueColor: _primaryBlue,
              ),
            ),
            const SizedBox(width: 10),
            Expanded(
              child: _TradeStatCard(
                label: 'Total\nTurnover',
                value: '₹ 3.2Cr',
                icon: Icons.trending_up_rounded,
                bgColor: _lightBg,
                iconColor: _accentBlue,
                valueColor: _accentBlue,
              ),
            ),
            const SizedBox(width: 10),
            Expanded(
              child: _TradeStatCard(
                label: 'Avg per\nClient',
                value: '₹ 5K',
                icon: Icons.account_balance_wallet_outlined,
                bgColor: AppColors.warning.withValues(alpha: 0.12),
                iconColor: _warning,
                valueColor: _warning,
              ),
            ),
          ],
        ),
      ],
    );
  }
}

class _TradeStatCard extends StatelessWidget {
  final String label, value;
  final IconData icon;
  final Color bgColor, iconColor, valueColor;
  const _TradeStatCard({
    required this.label,
    required this.value,
    required this.icon,
    required this.bgColor,
    required this.iconColor,
    required this.valueColor,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(14),
      decoration: BoxDecoration(
        color: bgColor,
        borderRadius: BorderRadius.circular(14),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Container(
            width: 34,
            height: 34,
            decoration: BoxDecoration(
              color: iconColor.withValues(alpha: 0.15),
              borderRadius: BorderRadius.circular(8),
            ),
            child: Icon(icon, size: 18, color: iconColor),
          ),
          const SizedBox(height: 10),
          Text(
            value,
            style: TextStyle(
              fontSize: 18,
              fontWeight: FontWeight.w800,
              color: valueColor,
              letterSpacing: -0.5,
            ),
          ),
          const SizedBox(height: 4),
          Text(
            label,
            style: TextStyle(
              fontSize: 11,
              fontWeight: FontWeight.w400,
              color: valueColor.withValues(alpha: 0.7),
              height: 1.3,
            ),
          ),
        ],
      ),
    );
  }
}

// ── Client List Tab ────────────────────────────────────────────────────────

class _ClientListTab extends StatelessWidget {
  final bool isAdmin;
  const _ClientListTab({required this.isAdmin});

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        // Filter + Export row
        Container(
          color: _cardBg,
          padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
          child: Row(
            children: [
              _FilterDropdown(label: 'Last 30 Days'),
              if (isAdmin) ...[
                const SizedBox(width: 8),
                _FilterDropdown(label: 'All DRAs'),
              ],
              const Spacer(),
              // Export button
              Container(
                height: 36,
                padding:
                    const EdgeInsets.symmetric(horizontal: 12, vertical: 8),
                decoration: BoxDecoration(
                  color: _primaryBlue,
                  borderRadius: BorderRadius.circular(20),
                ),
                child: Row(
                  mainAxisSize: MainAxisSize.min,
                  children: const [
                    Text('Export',
                        style: TextStyle(
                            color: Colors.white,
                            fontSize: 13,
                            fontWeight: FontWeight.w500)),
                    SizedBox(width: 4),
                    Icon(Icons.download_rounded,
                        color: Colors.white, size: 16),
                  ],
                ),
              ),
            ],
          ),
        ),
        // Client cards
        Expanded(
          child: ListView.builder(
            padding: const EdgeInsets.fromLTRB(16, 16, 16, 24),
            itemCount: _draClients.length,
            itemBuilder: (context, i) {
              return _ClientCard(
                client: _draClients[i],
                isAdmin: isAdmin,
                onTap: () => Navigator.of(context).push(
                  MaterialPageRoute(
                    builder: (_) =>
                        DraClientDetailScreen(client: _draClients[i]),
                  ),
                ),
              );
            },
          ),
        ),
      ],
    );
  }
}

class _ClientCard extends StatelessWidget {
  final DraClient client;
  final bool isAdmin;
  final VoidCallback onTap;
  const _ClientCard({
    required this.client,
    required this.isAdmin,
    required this.onTap,
  });

  // initials from full name
  String get _initials {
    final parts = client.name.trim().split(' ');
    if (parts.length >= 2) return '${parts[0][0]}${parts[1][0]}'.toUpperCase();
    return parts[0][0].toUpperCase();
  }

  Widget _statusPill(String label, bool active) {
    final pillBg  = active ? _blueLight : _error.withValues(alpha: 0.10);
    final pillTxt = active ? _primaryBlue : _error;
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
      decoration: BoxDecoration(
        color: pillBg,
        borderRadius: BorderRadius.circular(20),
      ),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          Icon(
            active ? Icons.check_circle_rounded : Icons.cancel_rounded,
            size: 12,
            color: pillTxt,
          ),
          const SizedBox(width: 4),
          Text(
            label,
            style: TextStyle(
              fontSize: 11,
              fontWeight: FontWeight.w500,
              color: pillTxt,
            ),
          ),
        ],
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final hasBrokerage = client.brokerage != '₹ 0';

    return GestureDetector(
      onTap: onTap,
      child: Container(
        margin: const EdgeInsets.only(bottom: 12),
        decoration: BoxDecoration(
          color: _cardBg,
          borderRadius: BorderRadius.circular(14),
          boxShadow: const [
            BoxShadow(
              color: Color(0x0D000000),
              blurRadius: 12,
              offset: Offset(0, 2),
            ),
          ],
        ),
        child: Padding(
          padding: const EdgeInsets.all(16),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              // ── Top row: avatar + name + chevron ──
              Row(
                crossAxisAlignment: CrossAxisAlignment.center,
                children: [
                  // Avatar
                  Container(
                    width: 44,
                    height: 44,
                    decoration: const BoxDecoration(
                      color: _blueLight,
                      shape: BoxShape.circle,
                    ),
                    child: Center(
                      child: Text(
                        _initials,
                        style: const TextStyle(
                          color: _primaryBlue,
                          fontSize: 15,
                          fontWeight: FontWeight.w700,
                        ),
                      ),
                    ),
                  ),
                  const SizedBox(width: 12),
                  // Name + meta
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          client.name,
                          style: const TextStyle(
                            fontSize: 15,
                            fontWeight: FontWeight.w700,
                            color: _textPrimary,
                            letterSpacing: -0.2,
                          ),
                        ),
                        const SizedBox(height: 3),
                        Row(
                          children: [
                            if (isAdmin && client.draName.isNotEmpty) ...[
                              Container(
                                padding: const EdgeInsets.symmetric(
                                    horizontal: 7, vertical: 2),
                                decoration: BoxDecoration(
                                  color: _blueLight,
                                  borderRadius: BorderRadius.circular(4),
                                ),
                                child: Text(
                                  client.draName,
                                  style: const TextStyle(
                                    fontSize: 11,
                                    fontWeight: FontWeight.w600,
                                    color: _primaryBlue,
                                  ),
                                ),
                              ),
                              Container(
                                margin: const EdgeInsets.symmetric(horizontal: 6),
                                width: 3,
                                height: 3,
                                decoration: const BoxDecoration(
                                  color: _textMuted,
                                  shape: BoxShape.circle,
                                ),
                              ),
                            ],
                            Text(
                              'Created ${client.createdOn}',
                              style: const TextStyle(
                                fontSize: 12,
                                fontWeight: FontWeight.w400,
                                color: _textMuted,
                              ),
                            ),
                          ],
                        ),
                      ],
                    ),
                  ),
                  // Chevron
                  Container(
                    width: 28,
                    height: 28,
                    decoration: BoxDecoration(
                      color: _lightBg,
                      shape: BoxShape.circle,
                    ),
                    child: const Icon(
                      Icons.arrow_forward_ios_rounded,
                      size: 12,
                      color: _textTertiary,
                    ),
                  ),
                ],
              ),

              const SizedBox(height: 14),
              Container(height: 1, color: _divider),
              const SizedBox(height: 12),

              // ── Status pills ──
              Wrap(
                spacing: 8,
                runSpacing: 6,
                children: [
                  _statusPill('Account', client.opened),
                  _statusPill('First Trade', client.firstTrade),
                  _statusPill('Active', client.active),
                ],
              ),

              const SizedBox(height: 12),
              Container(height: 1, color: _divider),
              const SizedBox(height: 12),

              // ── Brokerage row ──
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  const Text(
                    'Brokerage',
                    style: TextStyle(
                      fontSize: 13,
                      fontWeight: FontWeight.w400,
                      color: _textMuted,
                    ),
                  ),
                  Text(
                    client.brokerage,
                    style: TextStyle(
                      fontSize: 16,
                      fontWeight: FontWeight.w700,
                      color: hasBrokerage ? _primaryBlue : _textMuted,
                      letterSpacing: -0.3,
                    ),
                  ),
                ],
              ),
            ],
          ),
        ),
      ),
    );
  }
}

// ── Bottom Nav ─────────────────────────────────────────────────────────────

class _DraBottomNav extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    final bottom = MediaQuery.of(context).padding.bottom;
    return Container(
      decoration: const BoxDecoration(
        color: Colors.white,
        boxShadow: [
          BoxShadow(
              color: Color(0x33989898),
              blurRadius: 10,
              offset: Offset(0, -2)),
        ],
        border: Border(top: BorderSide(color: Color(0x1A969BA1))),
      ),
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          SizedBox(
            height: 60,
            child: Row(
              mainAxisAlignment: MainAxisAlignment.spaceAround,
              children: [
                _NavItem(
                  icon: Icons.home_rounded,
                  label: 'Home',
                  active: true,
                  onTap: () => Navigator.of(context).pushAndRemoveUntil(
                    MaterialPageRoute(builder: (_) => const HomeScreen()),
                    (route) => false,
                  ),
                ),
                _NavItem(icon: Icons.people_outlined, label: 'Clients', active: false, onTap: () {}),
                _NavItem(icon: Icons.bar_chart_outlined, label: 'Analytics', active: false, onTap: () {}),
                _NavItem(icon: Icons.menu_rounded, label: 'More', active: false, onTap: () {}),
              ],
            ),
          ),
          SizedBox(height: bottom),
        ],
      ),
    );
  }
}

class _NavItem extends StatelessWidget {
  final IconData icon;
  final String label;
  final bool active;
  final VoidCallback onTap;
  const _NavItem({required this.icon, required this.label, required this.active, required this.onTap});

  @override
  Widget build(BuildContext context) {
    final color = active ? _primaryBlue : _navGray;
    return GestureDetector(
      onTap: onTap,
      child: SizedBox(
        width: 60,
        height: 60,
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Icon(icon, size: 20, color: color),
            const SizedBox(height: 6),
            Text(label,
                style: TextStyle(
                    color: color,
                    fontSize: 12,
                    fontWeight:
                        active ? FontWeight.w600 : FontWeight.w500)),
          ],
        ),
      ),
    );
  }
}

