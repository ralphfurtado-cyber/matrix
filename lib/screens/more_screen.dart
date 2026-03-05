import 'package:flutter/material.dart';
import '../theme/app_colors.dart';
import 'dra_screen.dart';

class MoreScreen extends StatelessWidget {
  const MoreScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.backgroundLight,
      appBar: AppBar(
        backgroundColor: AppColors.darkNavy,
        elevation: 0,
        title: const Text(
          'More',
          style: TextStyle(
            color: Colors.white,
            fontSize: 20,
            fontWeight: FontWeight.w600,
          ),
        ),
        centerTitle: false,
      ),
      body: ListView(
        padding: const EdgeInsets.all(16),
        children: [
          _MoreSection(
            title: 'Modules',
            items: [
              _MoreItem(
                icon: Icons.grid_view_outlined,
                label: 'Dashboard',
                onTap: () {
                  // TODO: Navigate to Dashboard
                },
              ),
              _MoreItem(
                icon: Icons.person_add_alt_outlined,
                label: 'Leads',
                onTap: () {
                  // TODO: Navigate to Leads
                },
              ),
              _MoreItem(
                icon: Icons.assignment_outlined,
                label: 'Analytics',
                onTap: () {
                  // TODO: Navigate to Analytics
                },
              ),
              _MoreItem(
                icon: Icons.article_outlined,
                label: 'News',
                onTap: () {
                  // TODO: Navigate to News
                },
              ),
              _MoreItem(
                icon: Icons.storefront_outlined,
                label: 'DRA',
                onTap: () {
                  Navigator.of(context).push(
                    MaterialPageRoute(builder: (_) => const DraScreen()),
                  );
                },
              ),
            ],
          ),
          const SizedBox(height: 24),
          _MoreSection(
            title: 'Utilities',
            items: [
              _MoreItem(
                icon: Icons.settings_outlined,
                label: 'Settings',
                onTap: () {
                  // TODO: Navigate to Settings
                },
              ),
              _MoreItem(
                icon: Icons.help_outline,
                label: 'Help & Support',
                onTap: () {
                  // TODO: Navigate to Help
                },
              ),
              _MoreItem(
                icon: Icons.info_outline,
                label: 'About',
                onTap: () {
                  // TODO: Navigate to About
                },
              ),
            ],
          ),
        ],
      ),
    );
  }
}

class _MoreSection extends StatelessWidget {
  final String title;
  final List<_MoreItem> items;
  const _MoreSection({required this.title, required this.items});

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Padding(
          padding: const EdgeInsets.only(left: 4, bottom: 12),
          child: Text(
            title.toUpperCase(),
            style: TextStyle(
              color: AppColors.textTertiary,
              fontSize: 11,
              fontWeight: FontWeight.w600,
              letterSpacing: 0.8,
            ),
          ),
        ),
        Container(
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
            children: items.asMap().entries.map((entry) {
              final idx = entry.key;
              final item = entry.value;
              return _MoreItemTile(
                item: item,
                isLast: idx == items.length - 1,
              );
            }).toList(),
          ),
        ),
      ],
    );
  }
}

class _MoreItem {
  final IconData icon;
  final String label;
  final VoidCallback onTap;
  const _MoreItem({
    required this.icon,
    required this.label,
    required this.onTap,
  });
}

class _MoreItemTile extends StatelessWidget {
  final _MoreItem item;
  final bool isLast;
  const _MoreItemTile({required this.item, required this.isLast});

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: item.onTap,
      child: Container(
        padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 16),
        decoration: BoxDecoration(
          border: isLast
              ? null
              : Border(
                  bottom: BorderSide(color: AppColors.border),
                ),
        ),
        child: Row(
          children: [
            Container(
              width: 40,
              height: 40,
              decoration: BoxDecoration(
                color: AppColors.blueLight.withValues(alpha: 0.5),
                borderRadius: BorderRadius.circular(10),
              ),
              child: Icon(
                item.icon,
                size: 22,
                color: AppColors.primaryBlue,
              ),
            ),
            const SizedBox(width: 14),
            Expanded(
              child: Text(
                item.label,
                style: TextStyle(
                  color: AppColors.textPrimary,
                  fontSize: 16,
                  fontWeight: FontWeight.w500,
                ),
              ),
            ),
            Icon(
              Icons.chevron_right,
              size: 20,
              color: AppColors.textSecondary,
            ),
          ],
        ),
      ),
    );
  }
}
