import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import '../theme/app_colors.dart';
import 'home_screen.dart';

// ── Colour aliases ─────────────────────────────────────────────────────────────

const _headerBg     = Color(0xFF0F1E4A);
const _lightBg      = AppColors.backgroundLight;
const _cardBg       = Colors.white;
const _divider      = AppColors.border;
const _textPrimary  = AppColors.textPrimary;
const _textSec      = AppColors.textSecondary;
const _textTertiary = AppColors.textTertiary;
const _textMuted    = AppColors.textMuted;
const _blueLight    = AppColors.blueLight;
const _primaryBlue  = AppColors.primaryBlue;
const _navGray      = AppColors.textInactiveNav;
const _tileInactive = Color(0xFFEEF1F8);

// ── Data models ────────────────────────────────────────────────────────────────

enum _LocationType { office, video }

class _MeetingData {
  final String day, month, name, tag, detail, time;
  final _LocationType locationType;
  final bool showStart;
  const _MeetingData({
    required this.day,
    required this.month,
    required this.name,
    required this.tag,
    required this.locationType,
    required this.detail,
    required this.time,
    required this.showStart,
  });
}

const _upcomingMeetings = [
  _MeetingData(
    day: '03', month: 'APR',
    name: 'Amit Patel', tag: 'H',
    locationType: _LocationType.office,
    detail: 'Client Office, Andheri',
    time: '2:00 - 3:00 PM',
    showStart: true,
  ),
  _MeetingData(
    day: '05', month: 'APR',
    name: 'Biren Singh', tag: 'UHNI',
    locationType: _LocationType.video,
    detail: 'Video-Conference',
    time: '4:05 - 4:55 PM',
    showStart: false,
  ),
  _MeetingData(
    day: '07', month: 'APR',
    name: 'Chetan Mehta', tag: 'Retail',
    locationType: _LocationType.office,
    detail: 'Client Office, Bandra',
    time: '10:00 - 11:00 AM',
    showStart: false,
  ),
  _MeetingData(
    day: '12', month: 'APR',
    name: 'Deepak Nair', tag: 'H',
    locationType: _LocationType.video,
    detail: 'Video-Conference',
    time: '3:00 - 4:00 PM',
    showStart: false,
  ),
  _MeetingData(
    day: '15', month: 'APR',
    name: 'Rahul Verma', tag: 'Retail',
    locationType: _LocationType.office,
    detail: 'Client Office, Worli',
    time: '11:30 - 12:30 PM',
    showStart: false,
  ),
  _MeetingData(
    day: '18', month: 'APR',
    name: 'Riya Kapoor', tag: 'UHNI',
    locationType: _LocationType.video,
    detail: 'Video-Conference',
    time: '5:00 - 6:00 PM',
    showStart: false,
  ),
];

const _pastMeetings = [
  _MeetingData(
    day: '12', month: 'JAN',
    name: 'Amit Patel', tag: 'H',
    locationType: _LocationType.office,
    detail: 'Client Office, Andheri',
    time: '2:00 - 3:00 PM',
    showStart: false,
  ),
  _MeetingData(
    day: '10', month: 'JAN',
    name: 'Abhinav Sinha', tag: 'Retail',
    locationType: _LocationType.video,
    detail: 'Video-Conference',
    time: '4:05 - 4:55 PM',
    showStart: false,
  ),
  _MeetingData(
    day: '08', month: 'JAN',
    name: 'Sanjay Patel', tag: 'UHNI',
    locationType: _LocationType.office,
    detail: 'Client Office, Nariman Point',
    time: '10:00 - 11:00 AM',
    showStart: false,
  ),
  _MeetingData(
    day: '03', month: 'JAN',
    name: 'Deepak Nair', tag: 'H',
    locationType: _LocationType.video,
    detail: 'Video-Conference',
    time: '3:00 - 4:00 PM',
    showStart: false,
  ),
  _MeetingData(
    day: '02', month: 'JAN',
    name: 'Rahul Verma', tag: 'Retail',
    locationType: _LocationType.office,
    detail: 'Client Office, Worli',
    time: '11:30 - 12:30 PM',
    showStart: false,
  ),
];

// ── Quick action tiles ─────────────────────────────────────────────────────────

class _QuickTile {
  final IconData icon;
  final String label;
  const _QuickTile(this.icon, this.label);
}

const _quickTiles = [
  _QuickTile(Icons.calendar_month_outlined, 'Create Meet'),
  _QuickTile(Icons.near_me_outlined,        'Clients Near Me'),
  _QuickTile(Icons.receipt_long_outlined,   'Log Meet'),
];

// ── Screen ─────────────────────────────────────────────────────────────────────

class MeetingsScreen extends StatefulWidget {
  const MeetingsScreen({super.key});

  @override
  State<MeetingsScreen> createState() => _MeetingsScreenState();
}

class _MeetingsScreenState extends State<MeetingsScreen> {
  int _activeTab = 0; // 0 = Upcoming, 1 = Past

  List<_MeetingData> get _meetings =>
      _activeTab == 0 ? _upcomingMeetings : _pastMeetings;

  @override
  Widget build(BuildContext context) {
    return AnnotatedRegion<SystemUiOverlayStyle>(
      value: SystemUiOverlayStyle.light,
      child: Scaffold(
        backgroundColor: _lightBg,
        body: Column(
          children: [
            _MeetingsHeader(),
            Expanded(
              child: _MeetingsBody(
                activeTab: _activeTab,
                onTabChange: (i) => setState(() => _activeTab = i),
                meetings: _meetings,
              ),
            ),
          ],
        ),
        bottomNavigationBar: const _MeetingsBottomNav(),
      ),
    );
  }
}

// ── Header ─────────────────────────────────────────────────────────────────────

class _MeetingsHeader extends StatelessWidget {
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
          const Text(
            'Meetings',
            style: TextStyle(
              color: Colors.white,
              fontSize: 23,
              fontWeight: FontWeight.w700,
              letterSpacing: -0.46,
            ),
          ),
        ],
      ),
    );
  }
}

// ── Body ───────────────────────────────────────────────────────────────────────

class _MeetingsBody extends StatelessWidget {
  final int activeTab;
  final ValueChanged<int> onTabChange;
  final List<_MeetingData> meetings;
  const _MeetingsBody({
    required this.activeTab,
    required this.onTabChange,
    required this.meetings,
  });

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        // Quick Actions
        Container(
          color: _lightBg,
          padding: const EdgeInsets.fromLTRB(16, 20, 16, 0),
          child: Container(
            decoration: BoxDecoration(
              color: _cardBg,
              borderRadius: BorderRadius.circular(12),
              boxShadow: const [
                BoxShadow(
                  color: Color(0x0A000000),
                  blurRadius: 8,
                  offset: Offset(0, 1),
                ),
              ],
            ),
            child: Row(
              children: _quickTiles.map((t) {
                return Expanded(
                  child: _QuickTileWidget(tile: t),
                );
              }).toList(),
            ),
          ),
        ),

        const SizedBox(height: 20),

        // Tab bar + list
        Expanded(
          child: Container(
            margin: const EdgeInsets.symmetric(horizontal: 16),
            decoration: BoxDecoration(
              color: _cardBg,
              borderRadius: BorderRadius.circular(12),
              boxShadow: const [
                BoxShadow(
                  color: Color(0x0A000000),
                  blurRadius: 8,
                  offset: Offset(0, 1),
                ),
              ],
            ),
            child: Column(
              children: [
                // Tabs
                _TabBar(activeTab: activeTab, onTabChange: onTabChange),
                // Meeting list
                Expanded(
                  child: ListView.builder(
                    padding: EdgeInsets.zero,
                    itemCount: meetings.length,
                    itemBuilder: (_, i) => _MeetingCard(
                      meeting: meetings[i],
                      isFirst: i == 0,
                      isLast: i == meetings.length - 1,
                    ),
                  ),
                ),
              ],
            ),
          ),
        ),

        const SizedBox(height: 16),
      ],
    );
  }
}

// ── Quick Tile ─────────────────────────────────────────────────────────────────

class _QuickTileWidget extends StatelessWidget {
  final _QuickTile tile;
  const _QuickTileWidget({required this.tile});

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 12, horizontal: 4),
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          Container(
            width: double.infinity,
            height: 56,
            margin: const EdgeInsets.symmetric(horizontal: 8),
            decoration: BoxDecoration(
              color: _tileInactive,
              borderRadius: BorderRadius.circular(10),
            ),
            child: Icon(tile.icon, size: 24, color: _primaryBlue),
          ),
          const SizedBox(height: 8),
          Text(
            tile.label,
            textAlign: TextAlign.center,
            style: const TextStyle(
              fontSize: 10,
              color: _textSec,
              fontWeight: FontWeight.w400,
            ),
          ),
        ],
      ),
    );
  }
}

// ── Tab Bar ────────────────────────────────────────────────────────────────────

class _TabBar extends StatelessWidget {
  final int activeTab;
  final ValueChanged<int> onTabChange;
  const _TabBar({required this.activeTab, required this.onTabChange});

  @override
  Widget build(BuildContext context) {
    return Container(
      height: 44,
      decoration: const BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.vertical(top: Radius.circular(12)),
      ),
      child: Row(
        children: [
          _Tab(label: 'Upcoming', active: activeTab == 0,
              onTap: () => onTabChange(0)),
          _Tab(label: 'Past', active: activeTab == 1,
              onTap: () => onTabChange(1)),
        ],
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
          // Active: filled blue pill matching Figma spec
          // bg=#1F317F, border 1.083px, borderRadius 50px, fills full 179×44 frame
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

// ── Meeting Card ───────────────────────────────────────────────────────────────

class _MeetingCard extends StatelessWidget {
  final _MeetingData meeting;
  final bool isFirst, isLast;
  const _MeetingCard(
      {required this.meeting, required this.isFirst, required this.isLast});

  @override
  Widget build(BuildContext context) {
    return Container(
      decoration: BoxDecoration(
        border: isLast
            ? null
            : const Border(bottom: BorderSide(color: _divider)),
      ),
      padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 20),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          // Date chip
          Column(
            children: [
              Container(
                width: 36,
                height: 36,
                decoration: BoxDecoration(
                  color: _lightBg,
                  borderRadius: BorderRadius.circular(11),
                ),
                alignment: Alignment.center,
                child: Text(
                  meeting.day,
                  style: const TextStyle(
                    color: _textSec,
                    fontSize: 15,
                    fontWeight: FontWeight.w600,
                  ),
                ),
              ),
              const SizedBox(height: 6),
              Text(
                meeting.month,
                style: const TextStyle(
                  color: _textMuted,
                  fontSize: 12,
                  fontWeight: FontWeight.w400,
                ),
              ),
            ],
          ),
          const SizedBox(width: 16),
          // Content
          Expanded(
            child: Row(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      // Name + tag
                      Row(
                        children: [
                          Flexible(
                            child: Text(
                              meeting.name,
                              style: const TextStyle(
                                color: _textPrimary,
                                fontSize: 16,
                                fontWeight: FontWeight.w500,
                              ),
                            ),
                          ),
                          const SizedBox(width: 8),
                          Container(
                            padding: const EdgeInsets.symmetric(
                                horizontal: 7, vertical: 1),
                            decoration: BoxDecoration(
                              color: _blueLight,
                              borderRadius: BorderRadius.circular(4),
                            ),
                            child: Text(
                              meeting.tag,
                              style: const TextStyle(
                                color: _primaryBlue,
                                fontSize: 10,
                                fontWeight: FontWeight.w500,
                              ),
                            ),
                          ),
                        ],
                      ),
                      const SizedBox(height: 10),
                      // Location
                      Row(
                        children: [
                          Icon(
                            meeting.locationType == _LocationType.office
                                ? Icons.location_on_outlined
                                : Icons.videocam_outlined,
                            size: 14,
                            color: _textTertiary,
                          ),
                          const SizedBox(width: 4),
                          Flexible(
                            child: Text(
                              meeting.detail,
                              style: const TextStyle(
                                color: _textTertiary,
                                fontSize: 14,
                              ),
                            ),
                          ),
                        ],
                      ),
                      const SizedBox(height: 10),
                      Text(
                        meeting.time,
                        style: const TextStyle(
                          color: _textMuted,
                          fontSize: 13,
                        ),
                      ),
                    ],
                  ),
                ),
                if (meeting.showStart) ...[
                  const SizedBox(width: 12),
                  Container(
                    padding: const EdgeInsets.symmetric(
                        horizontal: 12, vertical: 8),
                    decoration: BoxDecoration(
                      border: Border.all(color: const Color(0xFFD1D2D9)),
                      borderRadius: BorderRadius.circular(6),
                    ),
                    child: const Text(
                      'Start',
                      style: TextStyle(
                        color: _textSec,
                        fontSize: 12,
                        fontWeight: FontWeight.w500,
                      ),
                    ),
                  ),
                ],
                const SizedBox(width: 8),
                const Icon(Icons.arrow_forward_ios_rounded,
                    size: 12, color: _textSec),
              ],
            ),
          ),
        ],
      ),
    );
  }
}

// ── Bottom Nav ─────────────────────────────────────────────────────────────────

class _MeetingsBottomNav extends StatelessWidget {
  const _MeetingsBottomNav();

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
            offset: Offset(0, -2),
          ),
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
                _NavItem(
                  icon: Icons.people_outlined,
                  label: 'Clients',
                  active: false,
                  onTap: () {},
                ),
                _NavItem(
                  icon: Icons.bar_chart_outlined,
                  label: 'Analytics',
                  active: false,
                  onTap: () {},
                ),
                _NavItem(
                  icon: Icons.menu_rounded,
                  label: 'More',
                  active: false,
                  onTap: () {},
                ),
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
  const _NavItem({
    required this.icon,
    required this.label,
    required this.active,
    required this.onTap,
  });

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
            Text(
              label,
              style: TextStyle(
                color: color,
                fontSize: 12,
                fontWeight: active ? FontWeight.w600 : FontWeight.w500,
              ),
            ),
          ],
        ),
      ),
    );
  }
}
