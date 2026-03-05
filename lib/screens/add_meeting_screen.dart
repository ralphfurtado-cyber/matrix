import 'package:flutter/material.dart';
import '../theme/app_colors.dart';

// ── Colour aliases ────────────────────────────────────────────────────────────
const _primaryBlue  = AppColors.primaryBlue;   // #1F317F
const _textDark     = Color(0xFF41414E);
const _borderColor  = Color(0xFFE9EAEF);
const _errorRed     = Color(0xFFDA251D);
const _labelGray    = Color(0xFF989898);
const _bgLight      = Color(0xFFF5F6FA);

// ── Add Meeting Screen ────────────────────────────────────────────────────────

class AddMeetingScreen extends StatefulWidget {
  const AddMeetingScreen({super.key});

  @override
  State<AddMeetingScreen> createState() => _AddMeetingScreenState();
}

class _AddMeetingScreenState extends State<AddMeetingScreen> {
  final _formKey = GlobalKey<FormState>();

  final _titleCtrl     = TextEditingController();
  final _clientCtrl    = TextEditingController();
  final _attendeeCtrl  = TextEditingController();
  final _notesCtrl     = TextEditingController();

  DateTime?   _selectedDate;
  TimeOfDay?  _startTime;
  TimeOfDay?  _endTime;
  int         _meetingWith  = 0; // 0=Client, 1=Prospect, 2=Others
  int         _meetingType  = 0; // 0=Video Conference, 1=Phone, 2=In-Person
  String?     _generatedLink;

  @override
  void dispose() {
    _titleCtrl.dispose();
    _clientCtrl.dispose();
    _attendeeCtrl.dispose();
    _notesCtrl.dispose();
    super.dispose();
  }

  // ─── Helpers ────────────────────────────────────────────────────────────────

  Future<void> _pickDate() async {
    final d = await showDatePicker(
      context: context,
      initialDate: _selectedDate ?? DateTime.now(),
      firstDate: DateTime(2024),
      lastDate: DateTime(2030),
      builder: (ctx, child) => Theme(
        data: Theme.of(ctx).copyWith(
          colorScheme: const ColorScheme.light(primary: _primaryBlue),
        ),
        child: child!,
      ),
    );
    if (d != null) setState(() => _selectedDate = d);
  }

  Future<void> _pickTime({required bool isStart}) async {
    final t = await showTimePicker(
      context: context,
      initialTime: (isStart ? _startTime : _endTime) ?? TimeOfDay.now(),
      builder: (ctx, child) => Theme(
        data: Theme.of(ctx).copyWith(
          colorScheme: const ColorScheme.light(primary: _primaryBlue),
        ),
        child: child!,
      ),
    );
    if (t != null) setState(() => isStart ? _startTime = t : _endTime = t);
  }

  String _formatDate(DateTime d) {
    const months = ['Jan','Feb','Mar','Apr','May','Jun',
                    'Jul','Aug','Sep','Oct','Nov','Dec'];
    return '${d.day} ${months[d.month - 1]} ${d.year}';
  }

  String _formatTime(TimeOfDay t) {
    final hour = t.hourOfPeriod == 0 ? 12 : t.hourOfPeriod;
    final min  = t.minute.toString().padLeft(2, '0');
    final ampm = t.period == DayPeriod.am ? 'AM' : 'PM';
    return '$hour:$min $ampm';
  }

  void _generateLink() {
    setState(() {
      _generatedLink = 'teamslink${DateTime.now().millisecondsSinceEpoch % 99999}'
          '/73y738.com1i2930';
    });
  }

  void _submit() {
    if (_formKey.currentState!.validate()) {
      // TODO: submit to API
      Navigator.of(context).pop();
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(
          content: Text('Meeting created successfully'),
          backgroundColor: _primaryBlue,
        ),
      );
    }
  }

  // ─── Build ────────────────────────────────────────────────────────────────

  @override
  Widget build(BuildContext context) {
    final top = MediaQuery.of(context).padding.top;
    return Scaffold(
      backgroundColor: Colors.white,
      body: Column(
        children: [
          // Header
          _Header(top: top, onClose: () => Navigator.of(context).pop()),
          // Scrollable form
          Expanded(
            child: Form(
              key: _formKey,
              child: ListView(
                padding: const EdgeInsets.fromLTRB(16, 24, 16, 120),
                children: [
                  _FormField(
                    label: 'Title',
                    required: true,
                    child: _InputBox(
                      controller: _titleCtrl,
                      hint: 'Enter meeting title',
                      validator: (v) =>
                          (v == null || v.trim().isEmpty) ? 'Title is required' : null,
                    ),
                  ),
                  const SizedBox(height: 24),
                  _FormField(
                    label: 'Select Date',
                    required: true,
                    child: _TapField(
                      value: _selectedDate != null ? _formatDate(_selectedDate!) : null,
                      hint: 'Select date',
                      trailingIcon: Icons.calendar_today_outlined,
                      onTap: _pickDate,
                      validator: () => _selectedDate == null ? 'Date is required' : null,
                    ),
                  ),
                  const SizedBox(height: 24),
                  Row(
                    children: [
                      Expanded(
                        child: _FormField(
                          label: 'Start Time',
                          required: true,
                          child: _TapField(
                            value: _startTime != null ? _formatTime(_startTime!) : null,
                            hint: 'Start time',
                            trailingIcon: Icons.keyboard_arrow_down,
                            onTap: () => _pickTime(isStart: true),
                            validator: () => _startTime == null ? 'Required' : null,
                          ),
                        ),
                      ),
                      const SizedBox(width: 16),
                      Expanded(
                        child: _FormField(
                          label: 'End Time',
                          required: true,
                          child: _TapField(
                            value: _endTime != null ? _formatTime(_endTime!) : null,
                            hint: 'End time',
                            trailingIcon: Icons.keyboard_arrow_down,
                            onTap: () => _pickTime(isStart: false),
                            validator: () => _endTime == null ? 'Required' : null,
                          ),
                        ),
                      ),
                    ],
                  ),
                  const SizedBox(height: 24),
                  _FormField(
                    label: 'Meeting With',
                    required: true,
                    child: _SegmentedControl(
                      options: const ['Client', 'Prospect', 'Others'],
                      selected: _meetingWith,
                      onChanged: (i) => setState(() => _meetingWith = i),
                    ),
                  ),
                  if (_meetingWith != 2) ...[
                    const SizedBox(height: 24),
                    _FormField(
                      label: _meetingWith == 0 ? 'Select Client' : 'Select Prospect',
                      required: true,
                      child: _InputBox(
                        controller: _clientCtrl,
                        hint: _meetingWith == 0 ? 'Enter client name' : 'Enter prospect name',
                        validator: (v) =>
                            (v == null || v.trim().isEmpty) ? 'This field is required' : null,
                      ),
                    ),
                  ],
                  const SizedBox(height: 24),
                  _FormField(
                    label: 'Add Attendees',
                    required: false,
                    child: _InputBox(
                      controller: _attendeeCtrl,
                      hint: 'Add Name, Email',
                    ),
                  ),
                  const SizedBox(height: 24),
                  _FormField(
                    label: 'Meeting Type',
                    required: true,
                    child: _SegmentedControl(
                      options: const ['Video Conference', 'Phone', 'In-Person'],
                      selected: _meetingType,
                      onChanged: (i) => setState(() => _meetingType = i),
                    ),
                  ),
                  if (_meetingType == 0) ...[
                    const SizedBox(height: 24),
                    _MeetingLinkSection(
                      generatedLink: _generatedLink,
                      onGenerate: _generateLink,
                    ),
                  ],
                  const SizedBox(height: 24),
                  _FormField(
                    label: 'Notes',
                    required: false,
                    child: _InputBox(
                      controller: _notesCtrl,
                      hint: 'Add notes about the meeting',
                      maxLines: 4,
                    ),
                  ),
                ],
              ),
            ),
          ),
        ],
      ),
      // Submit button pinned at bottom
      bottomNavigationBar: _SubmitBar(onSubmit: _submit),
    );
  }
}

// ── Header ───────────────────────────────────────────────────────────────────

class _Header extends StatelessWidget {
  final double top;
  final VoidCallback onClose;
  const _Header({required this.top, required this.onClose});

  @override
  Widget build(BuildContext context) {
    return Container(
      color: Colors.white,
      padding: EdgeInsets.fromLTRB(16, top + 16, 16, 16),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          const Text(
            'New Meeting',
            style: TextStyle(
              color: _primaryBlue,
              fontSize: 22,
              fontWeight: FontWeight.w700,
            ),
          ),
          GestureDetector(
            onTap: onClose,
            child: const Icon(Icons.close, color: _textDark, size: 24),
          ),
        ],
      ),
    );
  }
}

// ── Form Field wrapper ───────────────────────────────────────────────────────

class _FormField extends StatelessWidget {
  final String label;
  final bool required;
  final Widget child;
  const _FormField({required this.label, required this.required, required this.child});

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        RichText(
          text: TextSpan(
            children: [
              TextSpan(
                text: label,
                style: const TextStyle(
                  color: _textDark,
                  fontSize: 14,
                  fontWeight: FontWeight.w500,
                ),
              ),
              if (required)
                const TextSpan(
                  text: ' *',
                  style: TextStyle(color: _errorRed, fontSize: 14),
                ),
            ],
          ),
        ),
        const SizedBox(height: 10),
        child,
      ],
    );
  }
}

// ── Text input ────────────────────────────────────────────────────────────────

class _InputBox extends StatelessWidget {
  final TextEditingController controller;
  final String hint;
  final int maxLines;
  final String? Function(String?)? validator;

  const _InputBox({
    required this.controller,
    required this.hint,
    this.maxLines = 1,
    this.validator,
  });

  @override
  Widget build(BuildContext context) {
    return TextFormField(
      controller: controller,
      maxLines: maxLines,
      validator: validator,
      style: const TextStyle(
        color: _textDark,
        fontSize: 16,
        fontWeight: FontWeight.w400,
      ),
      decoration: InputDecoration(
        hintText: hint,
        hintStyle: const TextStyle(
          color: _labelGray,
          fontSize: 16,
          fontWeight: FontWeight.w400,
        ),
        contentPadding: const EdgeInsets.symmetric(horizontal: 16, vertical: 14),
        filled: true,
        fillColor: Colors.white,
        enabledBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(8),
          borderSide: const BorderSide(color: _borderColor),
        ),
        focusedBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(8),
          borderSide: const BorderSide(color: _primaryBlue, width: 1.5),
        ),
        errorBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(8),
          borderSide: const BorderSide(color: _errorRed),
        ),
        focusedErrorBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(8),
          borderSide: const BorderSide(color: _errorRed, width: 1.5),
        ),
      ),
    );
  }
}

// ── Tap-to-select field (date / time) ─────────────────────────────────────────

class _TapField extends StatefulWidget {
  final String? value;
  final String hint;
  final IconData trailingIcon;
  final VoidCallback onTap;
  final String? Function()? validator;
  const _TapField({
    required this.value,
    required this.hint,
    required this.trailingIcon,
    required this.onTap,
    this.validator,
  });

  @override
  State<_TapField> createState() => _TapFieldState();
}

class _TapFieldState extends State<_TapField> {
  String? _error;

  @override
  Widget build(BuildContext context) {
    return FormField<String>(
      validator: (_) {
        final err = widget.validator?.call();
        setState(() => _error = err);
        return err;
      },
      builder: (_) {
        final hasError = _error != null;
        return Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            GestureDetector(
              onTap: widget.onTap,
              child: Container(
                height: 48,
                padding: const EdgeInsets.symmetric(horizontal: 16),
                decoration: BoxDecoration(
                  color: Colors.white,
                  border: Border.all(
                    color: hasError ? _errorRed : _borderColor,
                    width: hasError ? 1.5 : 1,
                  ),
                  borderRadius: BorderRadius.circular(8),
                ),
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Text(
                      widget.value ?? widget.hint,
                      style: TextStyle(
                        color: widget.value != null ? _textDark : _labelGray,
                        fontSize: 16,
                        fontWeight: FontWeight.w400,
                      ),
                    ),
                    Icon(widget.trailingIcon, size: 20, color: _labelGray),
                  ],
                ),
              ),
            ),
            if (hasError) ...[
              const SizedBox(height: 4),
              Text(
                _error!,
                style: const TextStyle(color: _errorRed, fontSize: 12),
              ),
            ],
          ],
        );
      },
    );
  }
}

// ── Segmented control ─────────────────────────────────────────────────────────

class _SegmentedControl extends StatelessWidget {
  final List<String> options;
  final int selected;
  final ValueChanged<int> onChanged;
  const _SegmentedControl({
    required this.options,
    required this.selected,
    required this.onChanged,
  });

  @override
  Widget build(BuildContext context) {
    return Row(
      children: options.asMap().entries.map((e) {
        final i = e.key;
        final label = e.value;
        final isSelected = i == selected;
        return Expanded(
          child: GestureDetector(
            onTap: () => onChanged(i),
            child: Container(
              height: 44,
              margin: EdgeInsets.only(right: i < options.length - 1 ? 8 : 0),
              decoration: BoxDecoration(
                color: isSelected ? Colors.white : _bgLight,
                border: Border.all(
                  color: isSelected ? _primaryBlue : _borderColor,
                  width: isSelected ? 1.5 : 1,
                ),
                borderRadius: BorderRadius.circular(8),
              ),
              child: Center(
                child: Text(
                  label,
                  style: TextStyle(
                    color: isSelected ? _primaryBlue : _labelGray,
                    fontSize: 13,
                    fontWeight: isSelected ? FontWeight.w600 : FontWeight.w400,
                  ),
                ),
              ),
            ),
          ),
        );
      }).toList(),
    );
  }
}

// ── Meeting Link Section ──────────────────────────────────────────────────────

class _MeetingLinkSection extends StatelessWidget {
  final String? generatedLink;
  final VoidCallback onGenerate;
  const _MeetingLinkSection({required this.generatedLink, required this.onGenerate});

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        const Text(
          'Meeting Link',
          style: TextStyle(
            color: _textDark,
            fontSize: 14,
            fontWeight: FontWeight.w500,
          ),
        ),
        const SizedBox(height: 10),
        // Generate link row
        Container(
          padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 14),
          decoration: BoxDecoration(
            color: Colors.white,
            border: Border.all(color: _primaryBlue.withValues(alpha: 0.3), width: 1),
            borderRadius: BorderRadius.circular(8),
          ),
          child: Row(
            children: [
              // Teams icon placeholder
              Container(
                width: 24,
                height: 24,
                decoration: BoxDecoration(
                  color: const Color(0xFF4B53BC),
                  borderRadius: BorderRadius.circular(4),
                ),
                child: const Icon(Icons.video_call, color: Colors.white, size: 14),
              ),
              const SizedBox(width: 10),
              const Expanded(
                child: Text(
                  'Generate Teams shareable Link',
                  style: TextStyle(
                    color: _primaryBlue,
                    fontSize: 14,
                    fontWeight: FontWeight.w400,
                  ),
                ),
              ),
              GestureDetector(
                onTap: onGenerate,
                child: const Text(
                  'Generate',
                  style: TextStyle(
                    color: _primaryBlue,
                    fontSize: 14,
                    fontWeight: FontWeight.w600,
                  ),
                ),
              ),
            ],
          ),
        ),
        if (generatedLink != null) ...[
          const SizedBox(height: 8),
          Container(
            padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 14),
            decoration: BoxDecoration(
              color: const Color(0xFFF0F2FF),
              borderRadius: BorderRadius.circular(8),
            ),
            child: Row(
              children: [
                Expanded(
                  child: Text(
                    generatedLink!,
                    style: const TextStyle(
                      color: _primaryBlue,
                      fontSize: 14,
                      fontWeight: FontWeight.w400,
                      decoration: TextDecoration.underline,
                    ),
                  ),
                ),
                const SizedBox(width: 8),
                const Icon(Icons.open_in_new, size: 18, color: _primaryBlue),
              ],
            ),
          ),
        ],
      ],
    );
  }
}

// ── Submit bar ────────────────────────────────────────────────────────────────

class _SubmitBar extends StatelessWidget {
  final VoidCallback onSubmit;
  const _SubmitBar({required this.onSubmit});

  @override
  Widget build(BuildContext context) {
    final bottom = MediaQuery.of(context).padding.bottom;
    return Container(
      color: Colors.white,
      padding: EdgeInsets.fromLTRB(16, 12, 16, bottom + 12),
      child: GestureDetector(
        onTap: onSubmit,
        child: Container(
          height: 52,
          decoration: BoxDecoration(
            gradient: const LinearGradient(
              colors: [Color(0xFF1F317F), Color(0xFF3D55B0)],
              begin: Alignment.centerLeft,
              end: Alignment.centerRight,
            ),
            borderRadius: BorderRadius.circular(12),
          ),
          child: const Center(
            child: Text(
              'Submit',
              style: TextStyle(
                color: Colors.white,
                fontSize: 16,
                fontWeight: FontWeight.w600,
              ),
            ),
          ),
        ),
      ),
    );
  }
}
