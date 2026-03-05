import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import '../theme/app_colors.dart';
import 'home_screen.dart';

// ── Colour aliases ────────────────────────────────────────────────────────────

const _headerBg     = Color(0xFF0F1E4A);   // --blue/800
const _searchBarBg  = Color(0xFF1C3275);   // --blue/650
const _activePill   = AppColors.primaryBlue;
const _cardBg       = Colors.white;
const _cardBorder   = AppColors.border;    // #E9EAEF
const _badgeHBg     = AppColors.blueLight; // #DBEAFE
const _badgeHText   = AppColors.primaryBlue;
const _textPrimary  = AppColors.textPrimary;   // #0A1629
const _textSec      = AppColors.textSecondary; // #41414E
const _textMuted5   = Color(0xFF7D8592);       // --text/5
const _navGray      = AppColors.textInactiveNav;
const _actionBtnBg  = AppColors.background3;   // #FAF6FA
const _lightBg      = AppColors.backgroundLight;

// ── Data models ───────────────────────────────────────────────────────────────

enum _ActivityIcon { phone, calendar, sms }

class _ClientData {
  final String name;
  final String? badge; // e.g. 'H'
  final int taskCount;
  final String pan;
  final _ActivityIcon activityIcon;
  final String lastActivity;
  final String since;
  const _ClientData({
    required this.name,
    this.badge,
    required this.taskCount,
    required this.pan,
    required this.activityIcon,
    required this.lastActivity,
    required this.since,
  });
}

const _clients = {
  'A': [
    _ClientData(name: 'Aarav Rai',    badge: 'H', taskCount: 1, pan: '4232ABGH', activityIcon: _ActivityIcon.phone,    lastActivity: '2 days ago', since: 'Since 6.5 years'),
    _ClientData(name: 'Abhinav Sinha',            taskCount: 2, pan: '4232ABGH', activityIcon: _ActivityIcon.calendar, lastActivity: '3 days ago', since: 'Since 6 months'),
    _ClientData(name: 'Akriti Gupta',             taskCount: 0, pan: '4232ABGH', activityIcon: _ActivityIcon.calendar, lastActivity: '5 days ago', since: 'Since 1.5 years'),
  ],
  'B': [
    _ClientData(name: 'Bhargav Sen',              taskCount: 3, pan: '4232ABGH', activityIcon: _ActivityIcon.phone,    lastActivity: '2 days ago', since: 'Since 3 years'),
    _ClientData(name: 'Biren Singh',  badge: 'H', taskCount: 5, pan: '4232ABGH', activityIcon: _ActivityIcon.phone,    lastActivity: '2 days ago', since: 'Since 2.4 years'),
  ],
  'C': [
    _ClientData(name: 'Chetan Mehta',             taskCount: 1, pan: '5631CDEF', activityIcon: _ActivityIcon.sms,      lastActivity: '1 day ago',  since: 'Since 8 months'),
  ],
  'D': [
    _ClientData(name: 'Deepak Nair',  badge: 'H', taskCount: 4, pan: '7821DGHJ', activityIcon: _ActivityIcon.phone,    lastActivity: '4 days ago', since: 'Since 2 years'),
  ],
  'R': [
    _ClientData(name: 'Rahul Verma',              taskCount: 2, pan: '3344RSTU', activityIcon: _ActivityIcon.calendar, lastActivity: '6 days ago', since: 'Since 4 years'),
    _ClientData(name: 'Riya Kapoor',  badge: 'H', taskCount: 0, pan: '8812RXYZ', activityIcon: _ActivityIcon.phone,    lastActivity: '1 day ago',  since: 'Since 1 year'),
  ],
  'S': [
    _ClientData(name: 'Sanjay Patel',             taskCount: 3, pan: '9921SABC', activityIcon: _ActivityIcon.sms,      lastActivity: '2 days ago', since: 'Since 5 years'),
  ],
};

const _filterLabels = ['Direct', 'Souvik', 'Richa', 'Govindn'];

const _quickActions = [
  _QuickAction(Icons.phone_outlined,        'Call'),
  _QuickAction(Icons.email_outlined,        'Email'),
  _QuickAction(Icons.chat_outlined,         'Whatsapp'),
  _QuickAction(Icons.note_add_outlined,     'Add Note'),
  _QuickAction(Icons.event_note_outlined,   'Schedule\nMeeting'),
];

class _QuickAction {
  final IconData icon;
  final String label;
  const _QuickAction(this.icon, this.label);
}

// ── Screen ────────────────────────────────────────────────────────────────────

class ClientsScreen extends StatefulWidget {
  const ClientsScreen({super.key});

  @override
  State<ClientsScreen> createState() => _ClientsScreenState();
}

class _ClientsScreenState extends State<ClientsScreen> {
  int _activeFilter = 0;

  void _showQuickActions(BuildContext ctx, _ClientData client) {
    showModalBottomSheet(
      context: ctx,
      backgroundColor: Colors.transparent,
      isScrollControlled: true,
      builder: (_) => _QuickActionsSheet(client: client),
    );
  }

  @override
  Widget build(BuildContext context) {
    return AnnotatedRegion<SystemUiOverlayStyle>(
      value: SystemUiOverlayStyle.light,
      child: Scaffold(
        backgroundColor: _lightBg,
        body: Stack(
          children: [
            Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                const _ClientHeader(),
                _FilterPillsRow(
                  activeFilter: _activeFilter,
                  onFilterTap: (i) => setState(() => _activeFilter = i),
                ),
                Expanded(
                  child: Stack(
                    children: [
                      _ClientList(
                        onClientTap: (c) => _showQuickActions(context, c),
                      ),
                      const _AlphabetSidebar(),
                    ],
                  ),
                ),
              ],
            ),
            Positioned(
              left: 0,
              right: 0,
              bottom: 0,
              child: _ClientsBottomNav(),
            ),
          ],
        ),
      ),
    );
  }
}

// ── Header ────────────────────────────────────────────────────────────────────

class _ClientHeader extends StatelessWidget {
  const _ClientHeader();

  @override
  Widget build(BuildContext context) {
    final top = MediaQuery.of(context).padding.top;
    return Container(
      color: _headerBg,
      padding: EdgeInsets.fromLTRB(16, top + 16, 16, 16),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          // Title: "Client List"
          Text.rich(
            TextSpan(
              children: [
                TextSpan(
                  text: 'Client ',
                  style: const TextStyle(
                    color: Colors.white,
                    fontSize: 23,
                    fontWeight: FontWeight.w700,
                    letterSpacing: -0.46,
                  ),
                ),
                TextSpan(
                  text: 'List',
                  style: TextStyle(
                    color: Colors.white.withValues(alpha: 0.8),
                    fontSize: 23,
                    fontWeight: FontWeight.w300,
                    letterSpacing: -0.46,
                  ),
                ),
              ],
            ),
          ),
          const SizedBox(height: 16),
          // Search + filter button
          Row(
            children: [
              Expanded(
                child: Container(
                  height: 53,
                  decoration: BoxDecoration(
                    color: _searchBarBg,
                    borderRadius: BorderRadius.circular(100),
                  ),
                  padding: const EdgeInsets.symmetric(horizontal: 15),
                  child: Row(
                    children: [
                      Icon(Icons.search,
                          color: Colors.white.withValues(alpha: 0.7), size: 24),
                      const SizedBox(width: 10),
                      Text(
                        'Search by name, PAN, mobile...',
                        style: TextStyle(
                          color: Colors.white.withValues(alpha: 0.7),
                          fontSize: 14,
                        ),
                      ),
                    ],
                  ),
                ),
              ),
              const SizedBox(width: 6),
              Container(
                width: 54,
                height: 54,
                decoration: const BoxDecoration(
                  color: _searchBarBg,
                  shape: BoxShape.circle,
                ),
                child: const Icon(Icons.tune_rounded,
                    color: Colors.white, size: 20),
              ),
            ],
          ),
        ],
      ),
    );
  }
}

// ── Filter Pills Row ───────────────────────────────────────────────────────────

class _FilterPillsRow extends StatelessWidget {
  final int activeFilter;
  final ValueChanged<int> onFilterTap;
  const _FilterPillsRow({required this.activeFilter, required this.onFilterTap});

  @override
  Widget build(BuildContext context) {
    return Container(
      color: _lightBg,
      padding: const EdgeInsets.fromLTRB(16, 12, 16, 12),
      child: SingleChildScrollView(
        scrollDirection: Axis.horizontal,
        child: Row(
          children: [
            ..._filterLabels.asMap().entries.map((e) {
              final active = e.key == activeFilter;
              return GestureDetector(
                onTap: () => onFilterTap(e.key),
                child: Container(
                  height: 36,
                  margin: const EdgeInsets.only(right: 5),
                  padding: const EdgeInsets.symmetric(
                      horizontal: 19, vertical: 10),
                  decoration: BoxDecoration(
                    color: active
                        ? _activePill
                        : const Color(0xFFDDE3EE), // light neutral on white bg
                    borderRadius: BorderRadius.circular(100),
                  ),
                  child: Text(
                    e.value,
                    style: TextStyle(
                      color: active
                          ? Colors.white
                          : const Color(0xFF272F40),
                      fontSize: 14,
                      fontWeight: active
                          ? FontWeight.w600
                          : FontWeight.w400,
                    ),
                  ),
                ),
              );
            }),
            // Add button
            Container(
              width: 36,
              height: 36,
              decoration: const BoxDecoration(
                color: _activePill,
                shape: BoxShape.circle,
              ),
              child: const Icon(Icons.add, color: Colors.white, size: 20),
            ),
          ],
        ),
      ),
    );
  }
}

// ── Client List ───────────────────────────────────────────────────────────────

class _ClientList extends StatelessWidget {
  final ValueChanged<_ClientData> onClientTap;
  const _ClientList({required this.onClientTap});

  @override
  Widget build(BuildContext context) {
    return ListView(
      padding: const EdgeInsets.fromLTRB(16, 12, 28, 100),
      children: _clients.entries.map((entry) {
        return _ClientSection(
          letter: entry.key,
          clients: entry.value,
          onClientTap: onClientTap,
        );
      }).toList(),
    );
  }
}

class _ClientSection extends StatelessWidget {
  final String letter;
  final List<_ClientData> clients;
  final ValueChanged<_ClientData> onClientTap;
  const _ClientSection({
    required this.letter,
    required this.clients,
    required this.onClientTap,
  });

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        // Section letter + divider
        Padding(
          padding: const EdgeInsets.only(top: 12, bottom: 8),
          child: Row(
            children: [
              Text(
                letter,
                style: const TextStyle(
                  fontSize: 10,
                  color: Color(0xFF0E1628),
                ),
              ),
              const SizedBox(width: 8),
              Expanded(
                child: Container(height: 1, color: _cardBorder),
              ),
            ],
          ),
        ),
        // Cards
        Container(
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
            children: clients.asMap().entries.map((e) {
              return _ClientRow(
                client: e.value,
                isLast: e.key == clients.length - 1,
                onTap: () => onClientTap(e.value),
              );
            }).toList(),
          ),
        ),
      ],
    );
  }
}

// ── Client Row ────────────────────────────────────────────────────────────────

class _ClientRow extends StatelessWidget {
  final _ClientData client;
  final bool isLast;
  final VoidCallback onTap;
  const _ClientRow({
    required this.client,
    required this.isLast,
    required this.onTap,
  });

  IconData get _activityIconData {
    switch (client.activityIcon) {
      case _ActivityIcon.phone:
        return Icons.phone_outlined;
      case _ActivityIcon.calendar:
        return Icons.event_outlined;
      case _ActivityIcon.sms:
        return Icons.sms_outlined;
    }
  }

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      behavior: HitTestBehavior.opaque,
      child: Container(
        decoration: BoxDecoration(
          border: isLast
              ? null
              : const Border(bottom: BorderSide(color: _cardBorder)),
        ),
        child: Column(
          children: [
            // Name row  (pt=16, no bottom — gap: 12 handles the spacing)
            Padding(
              padding: const EdgeInsets.fromLTRB(16, 16, 16, 0),
              child: Row(
                children: [
                  Text(
                    client.name,
                    style: const TextStyle(
                      fontSize: 14,
                      fontWeight: FontWeight.w500,
                      color: _textPrimary,
                      height: 1.16,
                    ),
                  ),
                  if (client.badge != null) ...[
                    const SizedBox(width: 8),
                    Container(
                      padding: const EdgeInsets.symmetric(
                          horizontal: 7, vertical: 3),
                      decoration: BoxDecoration(
                        color: _badgeHBg,
                        borderRadius: BorderRadius.circular(4),
                      ),
                      child: Text(
                        client.badge!,
                        style: const TextStyle(
                          fontSize: 12,
                          fontWeight: FontWeight.w500,
                          color: _badgeHText,
                        ),
                      ),
                    ),
                  ],
                  const Spacer(),
                  if (client.taskCount > 0)
                    Container(
                      padding: const EdgeInsets.symmetric(
                          horizontal: 7, vertical: 3),
                      decoration: BoxDecoration(
                        border: Border.all(color: _cardBorder),
                        borderRadius: BorderRadius.circular(16),
                      ),
                      child: Text(
                        '${client.taskCount} ${client.taskCount == 1 ? 'task' : 'tasks'}',
                        style: const TextStyle(
                          fontSize: 12,
                          fontWeight: FontWeight.w500,
                          color: _textSec,
                        ),
                      ),
                    ),
                ],
              ),
            ),
            const SizedBox(height: 12),
            // Detail row  (py=11 top, pb=8 at card level)
            Padding(
              padding: const EdgeInsets.fromLTRB(16, 11, 16, 8),
              child: Row(
                children: [
                  Text(
                    client.pan,
                    style: const TextStyle(
                      fontSize: 12,
                      color: _textMuted5,
                    ),
                  ),
                  const Spacer(),
                  Icon(_activityIconData, size: 14, color: _textMuted5),
                  const SizedBox(width: 4),
                  Text(
                    client.lastActivity,
                    style: const TextStyle(
                      fontSize: 12,
                      color: _textMuted5,
                      height: 2.0,
                    ),
                  ),
                  const SizedBox(width: 16),
                  Text(
                    client.since,
                    style: const TextStyle(
                      fontSize: 12,
                      color: _textMuted5,
                      height: 2.0,
                    ),
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}

// ── Alphabetical Sidebar ──────────────────────────────────────────────────────

class _AlphabetSidebar extends StatelessWidget {
  const _AlphabetSidebar();

  static const _letters = 'ABCDEFGHIJKLMNOPQRSTUVWXYZ';

  @override
  Widget build(BuildContext context) {
    return Positioned(
      right: 4,
      top: 0,
      bottom: 0,
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: _letters
            .split('')
            .map(
              (l) => Text(
                l,
                style: TextStyle(
                  fontSize: 10,
                  fontWeight: FontWeight.w500,
                  color: Colors.black.withValues(alpha: 0.5),
                  height: 2.0,
                ),
              ),
            )
            .toList(),
      ),
    );
  }
}

// ── Quick Actions Sheet ───────────────────────────────────────────────────────

class _QuickActionsSheet extends StatelessWidget {
  final _ClientData client;
  const _QuickActionsSheet({required this.client});

  @override
  Widget build(BuildContext context) {
    return Container(
      decoration: const BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.vertical(top: Radius.circular(16)),
      ),
      padding: const EdgeInsets.fromLTRB(16, 24, 16, 0),
      child: Column(
        mainAxisSize: MainAxisSize.min,
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          // Title row
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              const Text(
                'Quick Actions',
                style: TextStyle(
                  fontSize: 16,
                  fontWeight: FontWeight.w600,
                  color: _textPrimary,
                  height: 1.03,
                ),
              ),
              GestureDetector(
                onTap: () => Navigator.pop(context),
                child: const Icon(Icons.close, size: 20, color: _textSec),
              ),
            ],
          ),
          const SizedBox(height: 24),
          // Client mini-card — mirrors standalone "Client Card" component spec
          Container(
            decoration: BoxDecoration(
              color: Colors.white,
              border: Border.all(color: _cardBorder),
              borderRadius: BorderRadius.circular(10),
            ),
            padding: const EdgeInsets.fromLTRB(16, 16, 16, 0),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                // Name row
                Row(
                  children: [
                    Text(
                      client.name,
                      style: const TextStyle(
                        fontSize: 14,
                        fontWeight: FontWeight.w500,
                        color: _textPrimary,
                        height: 1.16,
                      ),
                    ),
                    if (client.badge != null) ...[
                      const SizedBox(width: 8),
                      Container(
                        padding: const EdgeInsets.symmetric(
                            horizontal: 7, vertical: 3),
                        decoration: BoxDecoration(
                          color: _badgeHBg,
                          borderRadius: BorderRadius.circular(4),
                        ),
                        child: Text(
                          client.badge!,
                          style: const TextStyle(
                            fontSize: 12,
                            fontWeight: FontWeight.w500,
                            color: _badgeHText,
                          ),
                        ),
                      ),
                    ],
                    const Spacer(),
                    if (client.taskCount > 0)
                      Container(
                        padding: const EdgeInsets.symmetric(
                            horizontal: 7, vertical: 3),
                        decoration: BoxDecoration(
                          border: Border.all(color: _cardBorder),
                          borderRadius: BorderRadius.circular(16),
                        ),
                        child: Text(
                          '${client.taskCount} ${client.taskCount == 1 ? 'task' : 'tasks'}',
                          style: const TextStyle(
                            fontSize: 12,
                            fontWeight: FontWeight.w500,
                            color: _textSec,
                          ),
                        ),
                      ),
                  ],
                ),
                const SizedBox(height: 12),
                // Detail row — py: 11px, justify-between
                Padding(
                  padding: const EdgeInsets.symmetric(vertical: 11),
                  child: Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Text(client.pan,
                          style: const TextStyle(
                              fontSize: 12, color: _textMuted5)),
                      Row(
                        children: [
                          Icon(
                            client.activityIcon == _ActivityIcon.phone
                                ? Icons.phone_outlined
                                : client.activityIcon == _ActivityIcon.sms
                                    ? Icons.sms_outlined
                                    : Icons.event_outlined,
                            size: 14,
                            color: _textMuted5,
                          ),
                          const SizedBox(width: 4),
                          Text(client.lastActivity,
                              style: const TextStyle(
                                  fontSize: 12, color: _textMuted5)),
                          const SizedBox(width: 16),
                          Text(client.since,
                              style: const TextStyle(
                                  fontSize: 12, color: _textMuted5)),
                        ],
                      ),
                    ],
                  ),
                ),
              ],
            ),
          ),
          const SizedBox(height: 24),
          // Action buttons row
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: _quickActions
                .map((a) => _ActionButton(action: a))
                .toList(),
          ),
          const SizedBox(height: 24),
        ],
      ),
    );
  }
}

class _ActionButton extends StatelessWidget {
  final _QuickAction action;
  const _ActionButton({required this.action});

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        Container(
          width: 56,
          height: 56,
          decoration: BoxDecoration(
            color: _actionBtnBg,
            border: Border.all(color: _cardBorder),
            borderRadius: BorderRadius.circular(12),
          ),
          child: Icon(action.icon, size: 24, color: _textSec),
        ),
        const SizedBox(height: 8),
        Text(
          action.label,
          textAlign: TextAlign.center,
          style: const TextStyle(
            fontSize: 12,
            color: _textSec,
          ),
        ),
      ],
    );
  }
}

// ── Bottom Navigation Bar ─────────────────────────────────────────────────────

class _ClientsBottomNav extends StatelessWidget {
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
      ),
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          Container(
            height: 60,
            padding: const EdgeInsets.symmetric(horizontal: 20),
            decoration: const BoxDecoration(
              border: Border(top: BorderSide(color: Color(0x1A969BA1))),
            ),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                _NavItem(
                  icon: Icons.home_rounded,
                  label: 'Home',
                  active: false,
                  onTap: () => Navigator.of(context).pushAndRemoveUntil(
                    MaterialPageRoute(builder: (_) => const HomeScreen()),
                    (route) => false,
                  ),
                ),
                _NavItem(
                  icon: Icons.people_outlined,
                  label: 'Clients',
                  active: true,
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
    final color = active ? AppColors.primaryBlue : _navGray;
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
                fontWeight:
                    active ? FontWeight.w600 : FontWeight.w500,
              ),
            ),
          ],
        ),
      ),
    );
  }
}
