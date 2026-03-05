import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import '../theme/app_colors.dart';

// ── Colour aliases ─────────────────────────────────────────────────────────

const _headerBg      = AppColors.darkNavy;
const _primaryBlue   = AppColors.primaryBlue;
const _lightBg       = AppColors.backgroundLight;
const _cardBg        = AppColors.surface;
const _divider       = AppColors.border;
const _textPrimary   = AppColors.textPrimary;
const _textSecondary = AppColors.textSecondary;
const _textMuted     = AppColors.textMuted;
const _blueLight     = AppColors.blueLight;

// ── Shared client model (imported by dra_screen.dart) ─────────────────────

class DraClient {
  final String name;
  final String createdOn;
  final bool opened;
  final bool firstTrade;
  final bool active;
  final String brokerage;
  final String draName;
  const DraClient({
    required this.name,
    required this.createdOn,
    required this.opened,
    required this.firstTrade,
    required this.active,
    required this.brokerage,
    this.draName = '',
  });
}

// ── Internal detail model ─────────────────────────────────────────────────

class _ClientDetail {
  final String name;
  final String email;
  final String mobile;
  final String dCode;
  final String accountOpened;
  final String firstTrade;
  final int totalTrades;
  final String turnover;
  final String totalBrokerage;

  const _ClientDetail({
    required this.name,
    required this.email,
    required this.mobile,
    required this.dCode,
    required this.accountOpened,
    required this.firstTrade,
    required this.totalTrades,
    required this.turnover,
    required this.totalBrokerage,
  });
}

// ── Screen entry-point ─────────────────────────────────────────────────────

class DraClientDetailScreen extends StatelessWidget {
  final DraClient client;

  const DraClientDetailScreen({super.key, required this.client});

  _ClientDetail _buildDetail() {
    return _ClientDetail(
      name: client.name,
      email: '${client.name.split(' ').first.toLowerCase()}@gmail.com',
      mobile: '98xxxxxx45',
      dCode: 'D12345',
      accountOpened: client.createdOn,
      firstTrade: client.firstTrade ? '05 Jan 2024' : '—',
      totalTrades: client.active ? 45 : 0,
      turnover: client.active ? '₹ 32,50,000' : '₹ 0',
      totalBrokerage: client.brokerage,
    );
  }

  @override
  Widget build(BuildContext context) {
    final detail = _buildDetail();

    return AnnotatedRegion<SystemUiOverlayStyle>(
      value: SystemUiOverlayStyle.light,
      child: Scaffold(
        backgroundColor: _lightBg,
        body: Column(
          children: [
            _DetailHeader(name: detail.name),
            Expanded(
              child: SingleChildScrollView(
                padding: const EdgeInsets.fromLTRB(16, 24, 16, 40),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    _BasicDetailsCard(detail: detail),
                    const SizedBox(height: 16),
                    _TradingSummaryCard(detail: detail),
                  ],
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}

// ── Header ─────────────────────────────────────────────────────────────────

class _DetailHeader extends StatelessWidget {
  final String name;
  const _DetailHeader({required this.name});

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
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text.rich(
                  TextSpan(children: [
                    const TextSpan(
                      text: 'Client: ',
                      style: TextStyle(
                        color: Colors.white,
                        fontSize: 20,
                        fontWeight: FontWeight.w700,
                        letterSpacing: -0.4,
                      ),
                    ),
                    TextSpan(
                      text: name,
                      style: TextStyle(
                        color: Colors.white.withValues(alpha: 0.85),
                        fontSize: 20,
                        fontWeight: FontWeight.w400,
                        letterSpacing: -0.4,
                      ),
                    ),
                  ]),
                ),
                const SizedBox(height: 2),
                Text(
                  'BlinkX — View Only',
                  style: TextStyle(
                    color: Colors.white.withValues(alpha: 0.6),
                    fontSize: 12,
                    fontWeight: FontWeight.w400,
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}

// ── Basic Details Card ─────────────────────────────────────────────────────

class _BasicDetailsCard extends StatelessWidget {
  final _ClientDetail detail;
  const _BasicDetailsCard({required this.detail});

  @override
  Widget build(BuildContext context) {
    return _SectionCard(
      title: 'Basic Details',
      icon: Icons.person_outline_rounded,
      children: [
        _DetailRow('Email', detail.email),
        _DetailRow('Mobile', detail.mobile),
        _DetailRow('D-Code', detail.dCode, highlight: true),
        _DetailRow('Account Opened', detail.accountOpened),
        _DetailRow('First Trade', detail.firstTrade, isLast: true),
      ],
    );
  }
}

// ── Trading Summary Card ───────────────────────────────────────────────────

class _TradingSummaryCard extends StatelessWidget {
  final _ClientDetail detail;
  const _TradingSummaryCard({required this.detail});

  @override
  Widget build(BuildContext context) {
    return _SectionCard(
      title: 'Trading Summary',
      icon: Icons.show_chart_rounded,
      children: [
        _DetailRow('Total Trades', '${detail.totalTrades}'),
        _DetailRow('Turnover', detail.turnover),
        _DetailRow('Total Brokerage', detail.totalBrokerage,
            isLast: true, highlight: true),
      ],
    );
  }
}

// ── Reusable card wrapper ──────────────────────────────────────────────────

class _SectionCard extends StatelessWidget {
  final String title;
  final IconData icon;
  final List<Widget> children;
  const _SectionCard({
    required this.title,
    required this.icon,
    required this.children,
  });

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        // Section title row
        Row(
          children: [
            Container(
              width: 32,
              height: 32,
              decoration: BoxDecoration(
                color: _blueLight,
                borderRadius: BorderRadius.circular(8),
              ),
              child: Icon(icon, size: 16, color: _primaryBlue),
            ),
            const SizedBox(width: 10),
            Text(
              title,
              style: const TextStyle(
                fontSize: 16,
                fontWeight: FontWeight.w700,
                color: _textSecondary,
              ),
            ),
          ],
        ),
        const SizedBox(height: 12),
        Container(
          decoration: BoxDecoration(
            color: _cardBg,
            borderRadius: BorderRadius.circular(12),
            boxShadow: const [
              BoxShadow(
                  color: Color(0x0A000000),
                  blurRadius: 8,
                  offset: Offset(0, 1)),
            ],
          ),
          child: Column(children: children),
        ),
      ],
    );
  }
}

class _DetailRow extends StatelessWidget {
  final String label;
  final String value;
  final bool isLast;
  final bool highlight;
  const _DetailRow(
    this.label,
    this.value, {
    this.isLast = false,
    this.highlight = false,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 14),
      decoration: BoxDecoration(
        border: isLast
            ? null
            : const Border(bottom: BorderSide(color: _divider)),
      ),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Text(
            label,
            style: const TextStyle(
                fontSize: 14,
                fontWeight: FontWeight.w400,
                color: _textMuted),
          ),
          Text(
            value,
            style: TextStyle(
              fontSize: 14,
              fontWeight: highlight ? FontWeight.w700 : FontWeight.w500,
              color: highlight ? _primaryBlue : _textPrimary,
            ),
          ),
        ],
      ),
    );
  }
}
