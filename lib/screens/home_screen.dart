import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import '../theme/app_colors.dart';
import 'add_meeting_screen.dart';
import 'clients_screen.dart';
import 'more_screen.dart';

// ── Colour aliases (keep widget code concise) ───────────────────────────────

const _darkBg       = AppColors.darkNavy;
const _primaryBlue  = AppColors.primaryBlue;
const _gradientEnd  = AppColors.accentBlue;
const _lightBg      = AppColors.backgroundLight;
const _textDark1    = AppColors.textPrimary;
const _textDark2    = AppColors.textSecondary;
const _textGray     = AppColors.textTertiary;
const _textLightGray = AppColors.textMuted;
const _borderColor  = AppColors.border;
const _blueLight    = AppColors.blueLight;
const _redColor     = AppColors.error;
const _navGray      = AppColors.textInactiveNav;
const _subtitleGray = Color(0xFF8F9BB3);
const _badgeBg      = Color(0xFFE9EAEF);
const _badgeText    = Color(0xFF41414E);

// ── Calendar palette ─────────────────────────────────────────────────────────

const _calDayHeaderBg = Color(0xFF1C3275);
const _calSelectedBg  = Color(0xFF4D6CC7);

// ── Calendar helpers ─────────────────────────────────────────────────────────

const _monthNames = [
  '',
  'January', 'February', 'March',     'April',   'May',      'June',
  'July',    'August',   'September', 'October', 'November', 'December',
];

bool _sameDay(DateTime a, DateTime b) =>
    a.year == b.year && a.month == b.month && a.day == b.day;

// ── Screen ─────────────────────────────────────────────────────────────────

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  bool _calendarExpanded = false;
  late DateTime _selectedDate;
  late DateTime _displayedMonth;
  late final ScrollController _scrollController;
  late final List<_DayData> _feedData;
  late final Map<DateTime, GlobalKey> _dayKeys;
  bool _suppressScrollListener = false;
  final Set<String> _completedTasks = {};

  // Unique key for each task: date + name
  String _taskKey(DateTime date, String taskName) =>
      '${date.millisecondsSinceEpoch}_$taskName';

  void _toggleTask(String key) => setState(() {
        _completedTasks.contains(key)
            ? _completedTasks.remove(key)
            : _completedTasks.add(key);
      });

  @override
  void initState() {
    super.initState();
    final now = DateTime.now();
    _selectedDate    = DateTime(now.year, now.month, now.day);
    _displayedMonth  = DateTime(now.year, now.month);
    _feedData        = _buildFeedData();
    _dayKeys         = { for (final d in _feedData) d.date: GlobalKey() };
    _scrollController = ScrollController()..addListener(_onScroll);
  }

  @override
  void dispose() {
    _scrollController.dispose();
    super.dispose();
  }

  // Scroll → calendar: find the last day section whose top is above the
  // approximate midpoint of the visible content area (≈ 300 dp from screen top).
  void _onScroll() {
    if (_suppressScrollListener) return;
    DateTime? candidate;
    const threshold = 300.0;
    for (final entry in _dayKeys.entries) {
      final ctx = entry.value.currentContext;
      if (ctx == null) continue;
      final box = ctx.findRenderObject() as RenderBox?;
      if (box == null || !box.attached) continue;
      final dy = box.localToGlobal(Offset.zero).dy;
      if (dy <= threshold) candidate = entry.key;
    }
    if (candidate != null && !_sameDay(candidate, _selectedDate)) {
      setState(() {
        _selectedDate   = candidate!;
        _displayedMonth = DateTime(candidate.year, candidate.month);
      });
    }
  }

  // Calendar → scroll: animate to the nearest feed section >= tapped date.
  void _scrollToDate(DateTime date) {
    DateTime? target;
    for (final d in _feedData) {
      if (!d.date.isBefore(date)) { target = d.date; break; }
    }
    target ??= _feedData.last.date;
    final key = _dayKeys[target];
    if (key?.currentContext == null) return;
    _suppressScrollListener = true;
    Scrollable.ensureVisible(
      key!.currentContext!,
      duration: const Duration(milliseconds: 400),
      curve: Curves.easeInOut,
    ).then((_) {
      Future.delayed(const Duration(milliseconds: 100), () {
        _suppressScrollListener = false;
      });
    });
  }

  void _toggleCalendar() =>
      setState(() => _calendarExpanded = !_calendarExpanded);

  void _prevMonth() => setState(() {
        _displayedMonth =
            DateTime(_displayedMonth.year, _displayedMonth.month - 1);
      });

  void _nextMonth() => setState(() {
        _displayedMonth =
            DateTime(_displayedMonth.year, _displayedMonth.month + 1);
      });

  void _selectDate(DateTime date) {
    final normalised = DateTime(date.year, date.month, date.day);
    setState(() {
      _selectedDate   = normalised;
      _displayedMonth = DateTime(date.year, date.month);
    });
    _scrollToDate(normalised);
  }

  @override
  Widget build(BuildContext context) {
    return AnnotatedRegion<SystemUiOverlayStyle>(
      value: SystemUiOverlayStyle.light,
      child: Scaffold(
        backgroundColor: _darkBg,
        body: Stack(
          children: [
            Column(
              children: [
                _AppBarRow(
                  calendarExpanded: _calendarExpanded,
                  displayedMonth: _displayedMonth,
                  onToggleCalendar: _toggleCalendar,
                ),
                AnimatedCrossFade(
                  firstChild: _WeekSelector(
                    selectedDate: _selectedDate,
                    onSelect: _selectDate,
                    onExpandCalendar: _toggleCalendar,
                  ),
                  secondChild: _MonthCalendar(
                    displayedMonth: _displayedMonth,
                    selectedDate: _selectedDate,
                    onSelect: _selectDate,
                    onPrev: _prevMonth,
                    onNext: _nextMonth,
                  ),
                  crossFadeState: _calendarExpanded
                      ? CrossFadeState.showSecond
                      : CrossFadeState.showFirst,
                  duration: const Duration(milliseconds: 350),
                  sizeCurve: Curves.easeInOut,
                  firstCurve: Curves.easeOut,
                  secondCurve: Curves.easeIn,
                ),
                Expanded(
                  child: _ContentCard(
                    onToggle: _toggleCalendar,
                    scrollController: _scrollController,
                    feedData: _feedData,
                    dayKeys: _dayKeys,
                    completedTasks: _completedTasks,
                    toggleTask: _toggleTask,
                    taskKey: _taskKey,
                    isCalendarExpanded: _calendarExpanded,
                  ),
                ),
              ],
            ),
            // Bottom nav + home indicator
            Positioned(
              left: 0,
              right: 0,
              bottom: 0,
              child: _BottomNav(),
            ),
            // FAB
            Positioned(
              right: 20,
              bottom: 80,
              child: _FAB(),
            ),
          ],
        ),
      ),
    );
  }
}

// ── App Bar Row ─────────────────────────────────────────────────────────────

class _AppBarRow extends StatelessWidget {
  final bool calendarExpanded;
  final DateTime displayedMonth;
  final VoidCallback onToggleCalendar;
  const _AppBarRow({
    required this.calendarExpanded,
    required this.displayedMonth,
    required this.onToggleCalendar,
  });

  @override
  Widget build(BuildContext context) {
    final top = MediaQuery.of(context).padding.top;
    return Padding(
      padding: EdgeInsets.fromLTRB(16, top + 12, 16, 12),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              // Avatar + name + subtitle
              Row(
                children: [
                  Container(
                    width: 40,
                    height: 40,
                    decoration: const BoxDecoration(
                      color: _blueLight,
                      shape: BoxShape.circle,
                    ),
                    child: const Center(
                      child: Text(
                        'RS',
                        style: TextStyle(
                          color: _primaryBlue,
                          fontSize: 14,
                          fontWeight: FontWeight.w600,
                        ),
                      ),
                    ),
                  ),
                  const SizedBox(width: 12),
                  Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      const Text(
                        'Rishi Singh',
                        style: TextStyle(
                          color: Colors.white,
                          fontSize: 17,
                          fontWeight: FontWeight.w600,
                          height: 1.2,
                        ),
                      ),
                      const SizedBox(height: 2),
                      const Text(
                        'Private Wealth, BKC',
                        style: TextStyle(
                          color: _subtitleGray,
                          fontSize: 12,
                          fontWeight: FontWeight.w400,
                          height: 1.3,
                        ),
                      ),
                    ],
                  ),
                ],
              ),
              // Notification bell with dot badge
              Stack(
                clipBehavior: Clip.none,
                children: [
                  const Icon(
                    Icons.notifications_outlined,
                    color: Colors.white,
                    size: 24,
                  ),
                  Positioned(
                    right: -2,
                    top: -2,
                    child: Container(
                      width: 9,
                      height: 9,
                      decoration: BoxDecoration(
                        color: _redColor,
                        shape: BoxShape.circle,
                        border: Border.all(color: _darkBg, width: 1.5),
                      ),
                    ),
                  ),
                ],
              ),
            ],
          ),
          const SizedBox(height: 14),
          // Month label — tapping toggles full calendar
          GestureDetector(
            onTap: onToggleCalendar,
            behavior: HitTestBehavior.opaque,
            child: Row(
              mainAxisSize: MainAxisSize.min,
              children: [
                Text(
                  '${_monthNames[displayedMonth.month]} ${displayedMonth.year}',
                  style: const TextStyle(
                    color: Colors.white,
                    fontSize: 20,
                    fontWeight: FontWeight.w700,
                  ),
                ),
                const SizedBox(width: 4),
                Icon(
                  calendarExpanded
                      ? Icons.keyboard_arrow_down
                      : Icons.chevron_right,
                  color: Colors.white,
                  size: 22,
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}

// ── Week Selector ───────────────────────────────────────────────────────────

const _weekDayLabels = ['Sun', 'Mon', 'Tue', 'Wed', 'Thu', 'Fri', 'Sat'];

class _WeekSelector extends StatelessWidget {
  final DateTime selectedDate;
  final ValueChanged<DateTime> onSelect;
  final VoidCallback onExpandCalendar;
  const _WeekSelector({
    required this.selectedDate,
    required this.onSelect,
    required this.onExpandCalendar,
  });

  @override
  Widget build(BuildContext context) {
    // Sunday of the week containing selectedDate
    // weekday: 1=Mon…7=Sun → subtract (weekday % 7) days to get Sunday
    final sunday =
        selectedDate.subtract(Duration(days: selectedDate.weekday % 7));
    final today = DateTime.now();

    return Column(
      children: [
        Padding(
          padding: const EdgeInsets.fromLTRB(16, 0, 16, 8),
          child: Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: List.generate(7, (i) {
              final date = sunday.add(Duration(days: i));
              return _DayCell(
                day:        _weekDayLabels[i],
                date:       date.day.toString(),
                isSelected: _sameDay(date, selectedDate),
                isToday:    _sameDay(date, today),
                onTap:      () => onSelect(date),
              );
            }),
          ),
        ),
        // "View Full Calendar" toggle
        GestureDetector(
          onTap: onExpandCalendar,
          behavior: HitTestBehavior.opaque,
          child: Padding(
            padding: const EdgeInsets.only(bottom: 16),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: const [
                Text(
                  'View Full Calendar',
                  style: TextStyle(
                    color: Colors.white70,
                    fontSize: 12,
                    fontWeight: FontWeight.w500,
                  ),
                ),
                SizedBox(width: 4),
                Icon(Icons.keyboard_arrow_down, color: Colors.white70, size: 16),
              ],
            ),
          ),
        ),
      ],
    );
  }
}

class _DayCell extends StatelessWidget {
  final String day, date;
  final bool isSelected;
  final bool isToday;
  final VoidCallback? onTap;
  const _DayCell({
    required this.day,
    required this.date,
    required this.isSelected,
    this.isToday = false,
    this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    final alpha  = isSelected ? 1.0 : 0.6;
    final weight = isSelected ? FontWeight.w600 : FontWeight.w400;
    final color  = Colors.white.withValues(alpha: alpha);

    return GestureDetector(
      onTap: onTap,
      child: Column(
        children: [
          Text(day,  style: TextStyle(color: color, fontSize: 14, fontWeight: weight)),
          const SizedBox(height: 8),
          Text(date, style: TextStyle(color: color, fontSize: 14, fontWeight: weight)),
          const SizedBox(height: 6),
          // Reserve dot space always so alignment is stable
          isToday
              ? Container(
                  width: 6,
                  height: 6,
                  decoration: const BoxDecoration(
                    color: Colors.white,
                    shape: BoxShape.circle,
                  ),
                )
              : const SizedBox(width: 6, height: 6),
        ],
      ),
    );
  }
}

// ── Month Calendar ──────────────────────────────────────────────────────────

class _MonthCalendar extends StatelessWidget {
  final DateTime displayedMonth;
  final DateTime selectedDate;
  final ValueChanged<DateTime> onSelect;
  final VoidCallback onPrev;
  final VoidCallback onNext;

  const _MonthCalendar({
    required this.displayedMonth,
    required this.selectedDate,
    required this.onSelect,
    required this.onPrev,
    required this.onNext,
  });

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        _MonthNav(month: displayedMonth, onPrev: onPrev, onNext: onNext),
        const _CalDayHeaderRow(),
        _CalGrid(
          displayedMonth: displayedMonth,
          selectedDate: selectedDate,
          onSelect: onSelect,
        ),
        const SizedBox(height: 8),
      ],
    );
  }
}

// Month navigation: < February, 2026 >
class _MonthNav extends StatelessWidget {
  final DateTime month;
  final VoidCallback onPrev;
  final VoidCallback onNext;
  const _MonthNav({
    required this.month,
    required this.onPrev,
    required this.onNext,
  });

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          GestureDetector(
            onTap: onPrev,
            behavior: HitTestBehavior.opaque,
            child: const Padding(
              padding: EdgeInsets.all(4),
              child: Icon(Icons.chevron_left, color: Colors.white, size: 24),
            ),
          ),
          Text(
            '${_monthNames[month.month]}, ${month.year}',
            style: const TextStyle(
              color: Colors.white,
              fontSize: 18,
              fontWeight: FontWeight.w700,
            ),
          ),
          GestureDetector(
            onTap: onNext,
            behavior: HitTestBehavior.opaque,
            child: const Padding(
              padding: EdgeInsets.all(4),
              child: Icon(Icons.chevron_right, color: Colors.white, size: 24),
            ),
          ),
        ],
      ),
    );
  }
}

// Day header row: Sun Mon Tue Wed Thu Fri Sat
class _CalDayHeaderRow extends StatelessWidget {
  const _CalDayHeaderRow();

  static const _headers = ['Sun', 'Mon', 'Tue', 'Wed', 'Thu', 'Fri', 'Sat'];

  @override
  Widget build(BuildContext context) {
    return Container(
      color: _calDayHeaderBg,
      height: 44,
      child: Row(
        children: _headers
            .map(
              (h) => Expanded(
                child: Center(
                  child: Text(
                    h,
                    style: const TextStyle(
                      color: Colors.white,
                      fontSize: 14,
                      fontWeight: FontWeight.w600,
                    ),
                  ),
                ),
              ),
            )
            .toList(),
      ),
    );
  }
}

// Dynamic calendar grid
class _CalGrid extends StatelessWidget {
  final DateTime displayedMonth;
  final DateTime selectedDate;
  final ValueChanged<DateTime> onSelect;
  const _CalGrid({
    required this.displayedMonth,
    required this.selectedDate,
    required this.onSelect,
  });

  /// Build a Sun-based grid covering the displayed month.
  /// Returns rows of 7 DateTime values. Overflow days from adjacent months
  /// are included so every row is complete.
  List<List<DateTime>> _buildGrid() {
    final firstDay = DateTime(displayedMonth.year, displayedMonth.month, 1);
    // DateTime.weekday: 1=Mon … 7=Sun  →  Sun-based index: Sun=0, Mon=1 … Sat=6
    final startOffset = firstDay.weekday % 7; // Sun=7%7=0 ✓
    final start = firstDay.subtract(Duration(days: startOffset));

    final lastDay =
        DateTime(displayedMonth.year, displayedMonth.month + 1, 0);
    final endOffset = (6 - lastDay.weekday % 7) % 7;
    final end = lastDay.add(Duration(days: endOffset));

    final rows = <List<DateTime>>[];
    var current = start;
    while (!current.isAfter(end)) {
      rows.add(List.generate(7, (i) => current.add(Duration(days: i))));
      current = current.add(const Duration(days: 7));
    }
    return rows;
  }

  @override
  Widget build(BuildContext context) {
    final today = DateTime.now();
    final rows  = _buildGrid();
    return Column(
      children: rows
          .map(
            (row) => Row(
              children: row
                  .map(
                    (date) => Expanded(
                      child: _CalDayCell(
                        date:           date,
                        isCurrentMonth: date.month == displayedMonth.month,
                        isSelected:     _sameDay(date, selectedDate),
                        isToday:        _sameDay(date, today),
                        onTap:          () => onSelect(date),
                      ),
                    ),
                  )
                  .toList(),
            ),
          )
          .toList(),
    );
  }
}

class _CalDayCell extends StatelessWidget {
  final DateTime date;
  final bool isCurrentMonth;
  final bool isSelected;
  final bool isToday;
  final VoidCallback? onTap;
  const _CalDayCell({
    required this.date,
    required this.isCurrentMonth,
    required this.isSelected,
    required this.isToday,
    this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    final textColor = isCurrentMonth
        ? Colors.white
        : Colors.white.withValues(alpha: 0.3);

    return GestureDetector(
      onTap: onTap,
      child: SizedBox(
        height: 50,
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Container(
              width: 34,
              height: 34,
              decoration: isSelected
                  ? BoxDecoration(
                      color: _calSelectedBg,
                      borderRadius: BorderRadius.circular(8),
                    )
                  : null,
              child: Center(
                child: Text(
                  '${date.day}',
                  style: TextStyle(
                    color: textColor,
                    fontSize: 15,
                    fontWeight:
                        isSelected ? FontWeight.w600 : FontWeight.w400,
                  ),
                ),
              ),
            ),
            const SizedBox(height: 3),
            // Today dot — shown for current-month today whether selected or not
            (isToday && isCurrentMonth)
                ? Container(
                    width: 5,
                    height: 5,
                    decoration: const BoxDecoration(
                      color: Colors.white,
                      shape: BoxShape.circle,
                    ),
                  )
                : const SizedBox(height: 5),
          ],
        ),
      ),
    );
  }
}

// ── Content Card ────────────────────────────────────────────────────────────

class _ContentCard extends StatelessWidget {
  final VoidCallback onToggle;
  final ScrollController scrollController;
  final List<_DayData> feedData;
  final Map<DateTime, GlobalKey> dayKeys;
  final Set<String> completedTasks;
  final ValueChanged<String> toggleTask;
  final String Function(DateTime, String) taskKey;
  final bool isCalendarExpanded;
  const _ContentCard({
    required this.onToggle,
    required this.scrollController,
    required this.feedData,
    required this.dayKeys,
    required this.completedTasks,
    required this.toggleTask,
    required this.taskKey,
    required this.isCalendarExpanded,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      clipBehavior: Clip.antiAlias,
      decoration: const BoxDecoration(
        color: _lightBg,
        borderRadius: BorderRadius.vertical(top: Radius.circular(30)),
        boxShadow: [
          BoxShadow(
            color: Color(0x05000000),
            blurRadius: 5.3,
            offset: Offset(1, -2),
          ),
        ],
      ),
      child: SingleChildScrollView(
        controller: scrollController,
        physics: const ClampingScrollPhysics(),
        padding: const EdgeInsets.only(bottom: 120),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            _DragHandle(onToggle: onToggle, isExpanded: isCalendarExpanded),
            const SizedBox(height: 24),
            _DateFeed(
              feedData: feedData,
              dayKeys: dayKeys,
              completedTasks: completedTasks,
              toggleTask: toggleTask,
              taskKey: taskKey,
            ),
          ],
        ),
      ),
    );
  }
}

// ── Drag Handle ─────────────────────────────────────────────────────────────

class _DragHandle extends StatelessWidget {
  final VoidCallback onToggle;
  final bool isExpanded;
  const _DragHandle({required this.onToggle, required this.isExpanded});

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      behavior: HitTestBehavior.opaque,
      onTap: onToggle,
      onVerticalDragEnd: (details) {
        // Drag down → expand calendar; drag up → collapse
        if (details.primaryVelocity != null) {
          if (details.primaryVelocity! > 100) {
            final state = context.findAncestorStateOfType<_HomeScreenState>();
            if (state != null && !state._calendarExpanded) {
              state._toggleCalendar();
            }
          } else if (details.primaryVelocity! < -100) {
            final state = context.findAncestorStateOfType<_HomeScreenState>();
            if (state != null && state._calendarExpanded) {
              state._toggleCalendar();
            }
          }
        }
      },
      child: Center(
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Container(
              margin: const EdgeInsets.only(top: 12, bottom: 4),
              width: 48,
              height: 4,
              decoration: BoxDecoration(
                color: _textDark2,
                borderRadius: BorderRadius.circular(5),
              ),
            ),
            Icon(
              isExpanded ? Icons.keyboard_arrow_up : Icons.keyboard_arrow_down,
              size: 16,
              color: _textGray,
            ),
            const SizedBox(height: 4),
          ],
        ),
      ),
    );
  }
}

// ── Feed data models ────────────────────────────────────────────────────────

enum _Priority { high, medium, low }
enum _MeetingVenue { videoConference, inPerson, phone }

class _FeedTask {
  final String name, count;
  final _Priority priority;
  const _FeedTask(this.name, this.count, this.priority);
}

class _FeedMeeting {
  final String name;
  final String time;
  final String? clientName;
  final _MeetingVenue venue;
  final String? attendeeType; // 'Client', 'Prospect', 'Other'
  final String? organizedBy;  // 'By You', 'Invited'
  const _FeedMeeting({
    required this.name,
    required this.time,
    this.clientName,
    required this.venue,
    this.attendeeType,
    this.organizedBy,
  });
}

class _DayData {
  final DateTime date;
  final List<_FeedTask> tasks;
  final List<_FeedMeeting> meetings;
  const _DayData({
    required this.date,
    required this.tasks,
    required this.meetings,
  });
}

List<_DayData> _buildFeedData() {
  final now = DateTime.now();
  DateTime d(int offset) {
    final t = now.add(Duration(days: offset));
    return DateTime(t.year, t.month, t.day);
  }

  return [
    _DayData(
      date: d(0),
      tasks: const [
        _FeedTask('Liquidation', '12', _Priority.high),
        _FeedTask('Shortfall', '09', _Priority.high),
        _FeedTask('Trading Activity Reduced', '15', _Priority.medium),
        _FeedTask('Trading Volume Reduced', '04', _Priority.low),
        _FeedTask('Birthdays', '03', _Priority.low),
      ],
      meetings: [
        _FeedMeeting(name: 'Team Standup', time: '10:00 - 11:00 AM', venue: _MeetingVenue.videoConference, attendeeType: 'Other', organizedBy: 'Invited'),
        _FeedMeeting(name: 'Portfolio Review', time: '11:00 - 12:00 PM', clientName: 'Priya Sharma', venue: _MeetingVenue.inPerson, attendeeType: 'Client', organizedBy: 'By You'),
        _FeedMeeting(name: 'Selling Product to Amit', time: '2:00 - 3:00 PM', clientName: 'Amit Patel', venue: _MeetingVenue.phone, attendeeType: 'Prospect', organizedBy: 'By You'),
        _FeedMeeting(name: 'Business Catchup', time: '3:30 - 4:00 PM', venue: _MeetingVenue.phone, attendeeType: 'Other', organizedBy: 'Invited'),
        _FeedMeeting(name: 'Send PMS Proposal', time: '4:00 - 5:30 PM', clientName: 'Rekha Agarwal', venue: _MeetingVenue.inPerson, attendeeType: 'Client', organizedBy: 'Invited'),
      ],
    ),
    _DayData(
      date: d(1),
      tasks: const [
        _FeedTask('Portfolio Review', '06', _Priority.medium),
        _FeedTask('KYC Pending', '03', _Priority.high),
      ],
      meetings: [
        _FeedMeeting(name: 'Weekly Sync', time: '11:00 - 11:30 AM', venue: _MeetingVenue.videoConference, attendeeType: 'Other', organizedBy: 'Invited'),
      ],
    ),
    _DayData(
      date: d(2),
      tasks: const [],
      meetings: [
        _FeedMeeting(name: 'Investment Review', time: '10:00 - 11:00 AM', clientName: 'Sunita Mehta', venue: _MeetingVenue.inPerson, attendeeType: 'Client', organizedBy: 'By You'),
        _FeedMeeting(name: 'Portfolio Discussion', time: '3:00 - 3:45 PM', clientName: 'Vijay Sharma', venue: _MeetingVenue.videoConference, attendeeType: 'Prospect', organizedBy: 'By You'),
        _FeedMeeting(name: 'Account Onboarding', time: '5:30 - 6:00 PM', clientName: 'Neha Joshi', venue: _MeetingVenue.videoConference, attendeeType: 'Client', organizedBy: 'By You'),
      ],
    ),
    _DayData(
      date: d(3),
      tasks: const [
        _FeedTask('Portfolio Alert', '02', _Priority.high),
      ],
      meetings: const [],
    ),
    _DayData(
      date: d(5),
      tasks: const [
        _FeedTask('Risk Assessment', '08', _Priority.high),
        _FeedTask('SIP Renewal', '11', _Priority.medium),
        _FeedTask('Account Dormant', '04', _Priority.low),
        _FeedTask('Compliance Check', '07', _Priority.medium),
      ],
      meetings: [
        _FeedMeeting(name: 'Branch Review', time: '9:30 - 10:30 AM', clientName: 'Arun Kapoor', venue: _MeetingVenue.inPerson, attendeeType: 'Client', organizedBy: 'By You'),
        _FeedMeeting(name: 'Strategy Call', time: '2:00 - 3:00 PM', clientName: 'Deepa Nair', venue: _MeetingVenue.videoConference, attendeeType: 'Prospect', organizedBy: 'Invited'),
      ],
    ),
    _DayData(
      date: d(7),
      tasks: const [
        _FeedTask('Follow-up Required', '05', _Priority.low),
        _FeedTask('Quarterly Review', '13', _Priority.high),
      ],
      meetings: [
        _FeedMeeting(name: 'Client Catchup', time: '11:30 AM - 12:30 PM', clientName: 'Kiran Rao', venue: _MeetingVenue.inPerson, attendeeType: 'Client', organizedBy: 'By You'),
        _FeedMeeting(name: 'Product Walkthrough', time: '3:15 - 3:45 PM', clientName: 'Meena Iyer', venue: _MeetingVenue.videoConference, attendeeType: 'Prospect', organizedBy: 'By You'),
        _FeedMeeting(name: 'Portfolio Rebalance', time: '5:00 - 6:00 PM', clientName: 'Sanjay Dubey', venue: _MeetingVenue.videoConference, attendeeType: 'Client', organizedBy: 'Invited'),
      ],
    ),
    _DayData(
      date: d(14),
      tasks: const [
        _FeedTask('Goal Planning', '10', _Priority.high),
        _FeedTask('Portfolio Rebalance', '08', _Priority.medium),
        _FeedTask('Account Activation', '03', _Priority.low),
      ],
      meetings: [
        _FeedMeeting(name: 'Wealth Review', time: '2:30 - 3:30 PM', clientName: 'Tanvir Sheikh', venue: _MeetingVenue.videoConference, attendeeType: 'Client', organizedBy: 'By You'),
      ],
    ),
    _DayData(
      date: d(21),
      tasks: const [
        _FeedTask('Asset Allocation', '07', _Priority.high),
      ],
      meetings: [
        _FeedMeeting(name: 'Annual Review', time: '10:30 - 11:30 AM', clientName: 'Anita Bose', venue: _MeetingVenue.inPerson, attendeeType: 'Client', organizedBy: 'By You'),
        _FeedMeeting(name: 'SIP Discussion', time: '3:00 - 3:30 PM', clientName: 'Vikram Singh', venue: _MeetingVenue.phone, attendeeType: 'Prospect', organizedBy: 'Invited'),
      ],
    ),
    _DayData(
      date: d(28),
      tasks: const [
        _FeedTask('Tax Planning Review', '09', _Priority.medium),
        _FeedTask('KYC Pending', '02', _Priority.high),
      ],
      meetings: const [],
    ),
  ];
}

// ── Date Feed ────────────────────────────────────────────────────────────────

const _shortMonths = ['', 'Jan', 'Feb', 'Mar', 'Apr', 'May', 'Jun', 'Jul', 'Aug', 'Sep', 'Oct', 'Nov', 'Dec'];
const _shortDays   = ['Mon', 'Tue', 'Wed', 'Thu', 'Fri', 'Sat', 'Sun'];

class _DateFeed extends StatelessWidget {
  final List<_DayData> feedData;
  final Map<DateTime, GlobalKey> dayKeys;
  final Set<String> completedTasks;
  final ValueChanged<String> toggleTask;
  final String Function(DateTime, String) taskKey;
  const _DateFeed({
    required this.feedData,
    required this.dayKeys,
    required this.completedTasks,
    required this.toggleTask,
    required this.taskKey,
  });

  @override
  Widget build(BuildContext context) {
    final today  = DateTime.now();
    final todayD = DateTime(today.year, today.month, today.day);

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: feedData.map((day) => _DaySection(
            key: dayKeys[day.date],
            data: day,
            isToday: _sameDay(day.date, todayD),
            completedTasks: completedTasks,
            toggleTask: toggleTask,
            taskKey: taskKey,
          )).toList(),
    );
  }
}

class _DaySection extends StatelessWidget {
  final _DayData data;
  final bool isToday;
  final Set<String> completedTasks;
  final ValueChanged<String> toggleTask;
  final String Function(DateTime, String) taskKey;
  const _DaySection({
    super.key,
    required this.data,
    required this.isToday,
    required this.completedTasks,
    required this.toggleTask,
    required this.taskKey,
  });

  @override
  Widget build(BuildContext context) {
    // Compute completion count for tasks
    final completedCount = data.tasks
        .where((t) => completedTasks.contains(taskKey(data.date, t.name)))
        .length;

    final hasContent = data.tasks.isNotEmpty || data.meetings.isNotEmpty;

    return Padding(
      padding: const EdgeInsets.only(bottom: 32),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          _DateDivider(
            date: data.date,
            isToday: isToday,
            completedTaskCount: completedCount,
            totalTaskCount: data.tasks.length,
          ),
          if (!hasContent) ...[
            // Empty state — no tasks or meetings
            const SizedBox(height: 16),
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 16),
              child: Center(
                child: Column(
                  children: [
                    Icon(
                      Icons.event_available_outlined,
                      size: 32,
                      color: _textGray.withValues(alpha: 0.5),
                    ),
                    const SizedBox(height: 8),
                    Text(
                      'No items scheduled',
                      style: TextStyle(
                        color: _textGray.withValues(alpha: 0.7),
                        fontSize: 14,
                        fontWeight: FontWeight.w500,
                      ),
                    ),
                  ],
                ),
              ),
            ),
          ],
          if (data.tasks.isNotEmpty) ...[
            const SizedBox(height: 16),
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 16),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  _SubSectionLabel(title: 'Tasks', count: data.tasks.length, icon: Icons.task_alt_outlined),
                  const SizedBox(height: 14),
                  Container(
                    clipBehavior: Clip.antiAlias,
                    decoration: BoxDecoration(
                      color: Colors.white,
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
                      children: data.tasks.asMap().entries.map((e) {
                        final key = taskKey(data.date, e.value.name);
                        return _TaskRow(
                          task: e.value,
                          isLast: e.key == data.tasks.length - 1,
                          isCompleted: completedTasks.contains(key),
                          onToggle: () => toggleTask(key),
                        );
                      }).toList(),
                    ),
                  ),
                ],
              ),
            ),
          ],
          if (data.meetings.isNotEmpty) ...[
            const SizedBox(height: 16),
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 16),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  _SubSectionLabel(title: 'Meetings', count: data.meetings.length, icon: Icons.calendar_today_outlined),
                  const SizedBox(height: 14),
                  Container(
                    clipBehavior: Clip.antiAlias,
                    decoration: BoxDecoration(
                      color: Colors.white,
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
                      children: data.meetings.asMap().entries.map((e) {
                        return _FeedMeetingCard(
                          meeting: e.value,
                          isFirst: e.key == 0,
                          isLast: e.key == data.meetings.length - 1,
                          isToday: isToday,
                        );
                      }).toList(),
                    ),
                  ),
                ],
              ),
            ),
          ],
        ],
      ),
    );
  }
}

class _DateDivider extends StatelessWidget {
  final DateTime date;
  final bool isToday;
  final int completedTaskCount;
  final int totalTaskCount;
  const _DateDivider({
    required this.date,
    required this.isToday,
    required this.completedTaskCount,
    required this.totalTaskCount,
  });

  @override
  Widget build(BuildContext context) {
    final label = '${_shortDays[date.weekday - 1]}, ${date.day} ${_shortMonths[date.month]}';
    final labelColor = isToday ? _primaryBlue : _textDark2;

    return Padding(
      padding: const EdgeInsets.fromLTRB(16, 4, 16, 4),
      child: Row(
        children: [
          Text(
            label,
            style: TextStyle(
              color: labelColor,
              fontSize: 14,
              fontWeight: FontWeight.w700,
            ),
          ),
          if (isToday) ...[
            const SizedBox(width: 8),
            Container(
              padding: const EdgeInsets.symmetric(horizontal: 7, vertical: 2),
              decoration: BoxDecoration(
                color: _primaryBlue,
                borderRadius: BorderRadius.circular(4),
              ),
              child: const Text(
                'TODAY',
                style: TextStyle(
                  color: Colors.white,
                  fontSize: 10,
                  fontWeight: FontWeight.w700,
                  letterSpacing: 0.6,
                ),
              ),
            ),
          ],
          if (totalTaskCount > 0) ...[
            const SizedBox(width: 8),
            Text(
              '$completedTaskCount/$totalTaskCount',
              style: TextStyle(
                color: _textGray.withValues(alpha: 0.8),
                fontSize: 11,
                fontWeight: FontWeight.w600,
              ),
            ),
          ],
          const SizedBox(width: 12),
          const Expanded(
            child: Divider(color: _borderColor, thickness: 1, height: 1),
          ),
        ],
      ),
    );
  }
}

class _SubSectionLabel extends StatelessWidget {
  final String title;
  final int count;
  final IconData? icon;
  const _SubSectionLabel({required this.title, required this.count, this.icon});

  @override
  Widget build(BuildContext context) {
    return Row(
      children: [
        if (icon != null) ...[
          Icon(icon, size: 18, color: _primaryBlue),
          const SizedBox(width: 6),
        ],
        Text(
          title,
          style: const TextStyle(
            color: _textDark1,
            fontSize: 16,
            fontWeight: FontWeight.w600,
          ),
        ),
        const SizedBox(width: 8),
        Container(
          padding: const EdgeInsets.symmetric(horizontal: 7, vertical: 2),
          decoration: BoxDecoration(
            color: _blueLight,
            borderRadius: BorderRadius.circular(4),
          ),
          child: Text(
            count.toString().padLeft(2, '0'),
            style: const TextStyle(
              color: _primaryBlue,
              fontSize: 11,
              fontWeight: FontWeight.w600,
            ),
          ),
        ),
        const Spacer(),
        GestureDetector(
          onTap: () {},
          child: const Row(
            mainAxisSize: MainAxisSize.min,
            children: [
              Text(
                'Show all',
                style: TextStyle(
                  color: _primaryBlue,
                  fontSize: 13,
                  fontWeight: FontWeight.w500,
                ),
              ),
              Icon(Icons.chevron_right, size: 16, color: _primaryBlue),
            ],
          ),
        ),
      ],
    );
  }
}

// ── Task Row ─────────────────────────────────────────────────────────────────

class _TaskRow extends StatelessWidget {
  final _FeedTask task;
  final bool isLast;
  // kept for API compat but not shown in this design
  final bool isCompleted;
  final VoidCallback onToggle;
  const _TaskRow({
    required this.task,
    required this.isLast,
    required this.isCompleted,
    required this.onToggle,
  });

  Widget _priorityIcon() {
    switch (task.priority) {
      case _Priority.high:
        return const Icon(Icons.keyboard_double_arrow_up,
            color: _redColor, size: 20);
      case _Priority.medium:
        return const Icon(Icons.drag_handle,
            color: Color(0xFFE8822B), size: 20);
      case _Priority.low:
        return const Icon(Icons.keyboard_double_arrow_down,
            color: _primaryBlue, size: 20);
    }
  }

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 16),
      decoration: BoxDecoration(
        border: isLast
            ? null
            : const Border(bottom: BorderSide(color: _borderColor)),
      ),
      child: Row(
        children: [
          Expanded(
            child: Text(
              task.name,
              style: const TextStyle(
                color: _textDark1,
                fontSize: 16,
                fontWeight: FontWeight.w500,
                height: 1.25,
              ),
              overflow: TextOverflow.ellipsis,
            ),
          ),
          const SizedBox(width: 12),
          Text(
            task.count,
            style: const TextStyle(
              color: _textDark2,
              fontSize: 15,
              fontWeight: FontWeight.w500,
            ),
          ),
          const SizedBox(width: 8),
          _priorityIcon(),
        ],
      ),
    );
  }
}

// ── Meeting Badge ─────────────────────────────────────────────────────────────

class _MeetingBadge extends StatelessWidget {
  final IconData? icon;
  final String label;
  const _MeetingBadge({this.icon, required this.label});

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 7, vertical: 3),
      decoration: BoxDecoration(
        color: _badgeBg,
        borderRadius: BorderRadius.circular(4),
      ),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          if (icon != null) ...[
            Icon(icon, size: 11, color: _badgeText),
            const SizedBox(width: 3),
          ],
          Text(
            label,
            style: const TextStyle(
              color: _badgeText,
              fontSize: 10,
              fontWeight: FontWeight.w500,
              height: 1.5,
            ),
          ),
        ],
      ),
    );
  }
}

// ── Feed Meeting Card ─────────────────────────────────────────────────────────

class _FeedMeetingCard extends StatelessWidget {
  final _FeedMeeting meeting;
  final bool isFirst, isLast, isToday;
  const _FeedMeetingCard({
    required this.meeting,
    required this.isFirst,
    required this.isLast,
    required this.isToday,
  });

  BorderRadius? get _radius {
    if (isFirst && isLast) return BorderRadius.circular(12);
    if (isFirst) return const BorderRadius.vertical(top: Radius.circular(12));
    if (isLast)  return const BorderRadius.vertical(bottom: Radius.circular(12));
    return null;
  }

  IconData get _venueIcon {
    switch (meeting.venue) {
      case _MeetingVenue.videoConference: return Icons.videocam_outlined;
      case _MeetingVenue.inPerson:        return Icons.location_on_outlined;
      case _MeetingVenue.phone:           return Icons.phone_outlined;
    }
  }

  String get _venueLabel {
    switch (meeting.venue) {
      case _MeetingVenue.videoConference: return 'Video Conference';
      case _MeetingVenue.inPerson:        return 'In-Person';
      case _MeetingVenue.phone:           return 'Phone';
    }
  }

  @override
  Widget build(BuildContext context) {
    final isVideo = meeting.venue == _MeetingVenue.videoConference;
    return Container(
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: _radius,
        border: isLast
            ? null
            : const Border(bottom: BorderSide(color: _borderColor)),
      ),
      padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 20),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                // Meeting name
                Text(
                  meeting.name,
                  style: const TextStyle(
                    color: _textDark1,
                    fontSize: 16,
                    fontWeight: FontWeight.w500,
                    height: 1.25,
                  ),
                ),
                const SizedBox(height: 8),
                // Time + client name
                Row(
                  children: [
                    Text(
                      meeting.time,
                      style: const TextStyle(
                        color: _textLightGray,
                        fontSize: 12,
                        fontWeight: FontWeight.w400,
                      ),
                    ),
                    if (meeting.clientName != null) ...[
                      Container(
                        margin: const EdgeInsets.symmetric(horizontal: 6),
                        width: 2,
                        height: 2,
                        decoration: BoxDecoration(
                          color: _textLightGray,
                          shape: BoxShape.circle,
                        ),
                      ),
                      Text(
                        meeting.clientName!,
                        style: const TextStyle(
                          color: _textLightGray,
                          fontSize: 12,
                          fontWeight: FontWeight.w400,
                        ),
                      ),
                    ],
                  ],
                ),
                const SizedBox(height: 12),
                // Badges row
                Wrap(
                  spacing: 6,
                  runSpacing: 4,
                  children: [
                    _MeetingBadge(icon: _venueIcon, label: _venueLabel),
                    if (meeting.attendeeType != null)
                      _MeetingBadge(label: meeting.attendeeType!),
                    if (meeting.organizedBy != null)
                      _MeetingBadge(label: meeting.organizedBy!),
                  ],
                ),
              ],
            ),
          ),
          // Join button only for video conference
          if (isVideo) ...[
            const SizedBox(width: 12),
            Container(
              padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 8),
              decoration: BoxDecoration(
                border: Border.all(color: const Color(0xFFD1D2D9)),
                borderRadius: BorderRadius.circular(6),
              ),
              child: const Text(
                'Join',
                style: TextStyle(
                  color: _textDark2,
                  fontSize: 12,
                  fontWeight: FontWeight.w500,
                ),
              ),
            ),
          ],
        ],
      ),
    );
  }
}

// ── Bottom Navigation Bar ───────────────────────────────────────────────────

class _BottomNav extends StatelessWidget {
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
          // Tab row
          Container(
            height: 58,
            padding: const EdgeInsets.symmetric(horizontal: 12),
            decoration: const BoxDecoration(
              border: Border(
                top: BorderSide(color: Color(0x1A969BA1)),
              ),
            ),
            child: Row(
              children: [
                Expanded(child: _NavItem(icon: Icons.home_rounded, label: 'Home', active: true)),
                Expanded(child: _NavItem(icon: Icons.grid_view_outlined, label: 'Dashboard', active: false)),
                Expanded(
                  child: _NavItem(
                    icon: Icons.people_outlined,
                    label: 'Clients',
                    active: false,
                    onTap: () => Navigator.of(context).pushReplacement(
                      MaterialPageRoute(builder: (_) => const ClientsScreen()),
                    ),
                  ),
                ),
                Expanded(child: _NavItem(icon: Icons.bar_chart_outlined, label: 'Reports', active: false)),
                Expanded(
                  child: _NavItem(
                    icon: Icons.more_horiz,
                    label: 'More',
                    active: false,
                    onTap: () => Navigator.of(context).push(
                      MaterialPageRoute(builder: (_) => const MoreScreen()),
                    ),
                  ),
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
  final VoidCallback? onTap;
  const _NavItem({required this.icon, required this.label, required this.active, this.onTap});

  @override
  Widget build(BuildContext context) {
    final color = active ? _primaryBlue : _navGray;
    return GestureDetector(
      onTap: onTap,
      child: Column(
          mainAxisSize: MainAxisSize.min,
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Icon(icon, size: 20, color: color),
            const SizedBox(height: 4),
            Text(
              label,
              maxLines: 1,
              overflow: TextOverflow.ellipsis,
              style: TextStyle(
                color: color,
                fontSize: 11,
                fontWeight: FontWeight.w500,
                height: 1.2,
              ),
            ),
          ],
        ),
    );
  }
}

// ── FAB ─────────────────────────────────────────────────────────────────────

class _FAB extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: () => _showAddSheet(context),
      child: Container(
        width: 56,
        height: 56,
        decoration: BoxDecoration(
          gradient: const LinearGradient(
            begin: Alignment.topCenter,
            end: Alignment.bottomCenter,
            colors: [_primaryBlue, _gradientEnd],
          ),
          shape: BoxShape.circle,
          boxShadow: [
            BoxShadow(
              color: _primaryBlue.withValues(alpha: 0.30),
              blurRadius: 16,
              offset: const Offset(0, 6),
            ),
          ],
        ),
        child: const Icon(Icons.add, color: Colors.white, size: 28),
      ),
    );
  }

  void _showAddSheet(BuildContext context) {
    showModalBottomSheet(
      context: context,
      backgroundColor: Colors.transparent,
      builder: (_) => const _AddSheet(),
    );
  }
}

class _AddSheet extends StatelessWidget {
  const _AddSheet();

  static const _items = [
    _AddItem(Icons.task_alt_outlined,       'Task',     Color(0xFF1F7FBF), Color(0xFFE3F2FD)),
    _AddItem(Icons.person_search_outlined,  'Lead',     Color(0xFF00897B), Color(0xFFE0F2F1)),
    _AddItem(Icons.event_available_outlined,'Meeting',  Color(0xFF1F317F), Color(0xFFE8EAF6)),
    _AddItem(Icons.campaign_outlined,       'Campaign', Color(0xFF7B1FA2), Color(0xFFF3E5F5)),
    _AddItem(Icons.person_add_outlined,     'Client',   Color(0xFFEF6C00), Color(0xFFFFF3E0)),
    _AddItem(Icons.note_add_outlined,       'Note',     Color(0xFF2E7D32), Color(0xFFE8F5E9)),
  ];

  @override
  Widget build(BuildContext context) {
    final bottom = MediaQuery.of(context).padding.bottom;
    return Container(
      decoration: const BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.vertical(top: Radius.circular(20)),
      ),
      padding: EdgeInsets.fromLTRB(24, 16, 24, bottom + 24),
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          // Drag handle
          Container(
            width: 40, height: 4,
            decoration: BoxDecoration(
              color: _borderColor,
              borderRadius: BorderRadius.circular(2),
            ),
          ),
          const SizedBox(height: 20),
          // Title row
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              const Text(
                'Add',
                style: TextStyle(
                  color: Color(0xFF1A1A2E),
                  fontSize: 20,
                  fontWeight: FontWeight.w700,
                ),
              ),
              GestureDetector(
                onTap: () => Navigator.pop(context),
                child: const Icon(Icons.close, size: 22, color: Color(0xFF41414E)),
              ),
            ],
          ),
          const SizedBox(height: 24),
          // 3-column grid, 2 rows
          for (int row = 0; row < 2; row++) ...[
            if (row > 0) const SizedBox(height: 20),
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: List.generate(3, (col) {
                final idx = row * 3 + col;
                final item = _items[idx];
                return _AddSheetItem(
                  item: item,
                  onTap: () {
                    Navigator.pop(context);
                    if (item.label == 'Meeting') {
                      Navigator.of(context).push(
                        MaterialPageRoute(
                          builder: (_) => const AddMeetingScreen(),
                        ),
                      );
                    }
                  },
                );
              }),
            ),
          ],
        ],
      ),
    );
  }
}

class _AddItem {
  final IconData icon;
  final String label;
  final Color iconColor;
  final Color bgColor;
  const _AddItem(this.icon, this.label, this.iconColor, this.bgColor);
}

class _AddSheetItem extends StatelessWidget {
  final _AddItem item;
  final VoidCallback onTap;
  const _AddSheetItem({required this.item, required this.onTap});

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      child: SizedBox(
        width: 88,
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Container(
              width: 64,
              height: 64,
              decoration: BoxDecoration(
                color: item.bgColor,
                borderRadius: BorderRadius.circular(16),
              ),
              child: Icon(item.icon, color: item.iconColor, size: 28),
            ),
            const SizedBox(height: 8),
            Text(
              item.label,
              style: const TextStyle(
                color: Color(0xFF41414E),
                fontSize: 13,
                fontWeight: FontWeight.w500,
              ),
            ),
          ],
        ),
      ),
    );
  }
}
