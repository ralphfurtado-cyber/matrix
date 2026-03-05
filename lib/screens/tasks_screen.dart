import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import '../theme/app_colors.dart';
import 'home_screen.dart';

// ── Colour aliases ─────────────────────────────────────────────────────────────

const _headerBg    = Color(0xFF0F1E4A);
const _lightBg     = AppColors.backgroundLight;
const _cardBg      = Colors.white;
const _divider     = Color(0xFFE9EAEF);
const _textPrimary = AppColors.textPrimary;    // #0A1629
const _textMuted   = Color(0xFF7D8592);
const _navGray     = AppColors.textInactiveNav;

const _highColor   = Color(0xFFE53935); // red
const _medColor    = Color(0xFFF59E0B); // amber/orange
const _lowColor    = Color(0xFF1F317F); // blue (same as primary)

// ── Data models ────────────────────────────────────────────────────────────────

enum _Priority { high, medium, low }

class _TaskItem {
  final String title;
  final int count;
  final _Priority priority;
  const _TaskItem(this.title, this.count, this.priority);
}

const _tasks = [
  _TaskItem('Liquidation',              12, _Priority.high),
  _TaskItem('Shortfall',                 9, _Priority.high),
  _TaskItem('Trading Activity Reduced', 15, _Priority.medium),
  _TaskItem('Trading Volume Reduced',    4, _Priority.low),
  _TaskItem('Trading Volume Reduced',    4, _Priority.low),
  _TaskItem('Trading Volume Reduced',    4, _Priority.low),
  _TaskItem('Trading Volume Reduced',    4, _Priority.low),
  _TaskItem('Birthdays',                 3, _Priority.low),
];

// ── Screen ─────────────────────────────────────────────────────────────────────

class TasksScreen extends StatelessWidget {
  const TasksScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return AnnotatedRegion<SystemUiOverlayStyle>(
      value: SystemUiOverlayStyle.light,
      child: Scaffold(
        backgroundColor: _lightBg,
        body: Column(
          children: [
            _TaskHeader(),
            Expanded(
              child: _TaskBody(),
            ),
          ],
        ),
        bottomNavigationBar: const _TasksBottomNav(),
      ),
    );
  }
}

// ── Header ─────────────────────────────────────────────────────────────────────

class _TaskHeader extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    final top = MediaQuery.of(context).padding.top;
    return Container(
      color: _headerBg,
      padding: EdgeInsets.fromLTRB(16, top + 12, 16, 16),
      child: Row(
        children: [
          // Back arrow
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
          Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              // "Task List" — same bold+light treatment as Client screen
              Text.rich(
                TextSpan(
                  children: [
                    const TextSpan(
                      text: 'Task ',
                      style: TextStyle(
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
              const SizedBox(height: 2),
              Text(
                'for 03 Apr 2026',
                style: TextStyle(
                  color: Colors.white.withValues(alpha: 0.7),
                  fontSize: 12,
                  fontWeight: FontWeight.w400,
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }
}

// ── Body ───────────────────────────────────────────────────────────────────────

class _TaskBody extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return SingleChildScrollView(
      padding: const EdgeInsets.fromLTRB(16, 24, 16, 24),
      child: Container(
        clipBehavior: Clip.antiAlias,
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
          children: _tasks.asMap().entries.map((e) {
            return _TaskRow(
              task: e.value,
              isLast: e.key == _tasks.length - 1,
            );
          }).toList(),
        ),
      ),
    );
  }
}

// ── Task Row ───────────────────────────────────────────────────────────────────

class _TaskRow extends StatelessWidget {
  final _TaskItem task;
  final bool isLast;
  const _TaskRow({required this.task, required this.isLast});

  Widget _priorityIcon() {
    switch (task.priority) {
      case _Priority.high:
        return Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Icon(Icons.keyboard_double_arrow_up_rounded,
                color: _highColor, size: 20),
          ],
        );
      case _Priority.medium:
        return Icon(Icons.drag_handle_rounded, color: _medColor, size: 20);
      case _Priority.low:
        return Icon(Icons.keyboard_double_arrow_down_rounded,
            color: _lowColor, size: 20);
    }
  }

  @override
  Widget build(BuildContext context) {
    return Container(
      height: 62,
      decoration: BoxDecoration(
        border: isLast
            ? null
            : const Border(bottom: BorderSide(color: _divider)),
      ),
      padding: const EdgeInsets.symmetric(horizontal: 16),
      child: Row(
        children: [
          // Task name
          Expanded(
            child: Text(
              task.title,
              style: const TextStyle(
                fontSize: 14,
                fontWeight: FontWeight.w600,
                color: _textPrimary,
                letterSpacing: -0.1,
              ),
            ),
          ),
          // Count
          Text(
            task.count.toString().padLeft(2, '0'),
            style: const TextStyle(
              fontSize: 14,
              fontWeight: FontWeight.w500,
              color: _textMuted,
            ),
          ),
          const SizedBox(width: 12),
          // Priority icon
          SizedBox(width: 24, child: _priorityIcon()),
        ],
      ),
    );
  }
}

// ── Bottom Nav ─────────────────────────────────────────────────────────────────

class _TasksBottomNav extends StatelessWidget {
  const _TasksBottomNav();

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
                fontWeight: active ? FontWeight.w600 : FontWeight.w500,
              ),
            ),
          ],
        ),
      ),
    );
  }
}
