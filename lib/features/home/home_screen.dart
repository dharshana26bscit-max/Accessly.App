import 'package:flutter/material.dart';
import '../../core/constants/app_constants.dart';
import '../../core/models/accessibility_category.dart';
import '../../core/theme/app_theme.dart';
import '../explore/categories_screen.dart';
import '../profile/profile_screen.dart';

class _CategoryItem {
  final String label;
  final IconData icon;

  const _CategoryItem({required this.label, required this.icon});
}

class _UpdateItem {
  final String tag;
  final String title;
  final String description;
  final String time;
  final IconData icon;

  const _UpdateItem({
    required this.tag,
    required this.title,
    required this.description,
    required this.time,
    required this.icon,
  });
}

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  int _selectedIndex = 0;
  int _selectedCategory = 0;

  static const List<_CategoryItem> _categories = [
    _CategoryItem(label: 'All', icon: Icons.grid_view_rounded),
    _CategoryItem(label: 'Wheelchair Access', icon: Icons.accessible_rounded),
    _CategoryItem(label: 'Ramps', icon: Icons.trending_up_rounded),
    _CategoryItem(label: 'Footpaths', icon: Icons.directions_walk_rounded),
    _CategoryItem(label: 'Elevators', icon: Icons.elevator_rounded),
    _CategoryItem(label: 'Parking', icon: Icons.local_parking_rounded),
    _CategoryItem(label: 'Public Facilities', icon: Icons.wc_rounded),
  ];

  static const List<_UpdateItem> _updates = [
    _UpdateItem(
      tag: 'NEW PLACE',
      title: 'Central Library Ramp Verified',
      description:
          'Step-free entrance, elevator access, and tactile paving confirmed by the community.',
      time: '2h ago',
      icon: Icons.verified_rounded,
    ),
    _UpdateItem(
      tag: 'FEATURE',
      title: 'High-Contrast Reading Mode',
      description:
          'Enhanced text clarity and larger tap targets are now available across every screen.',
      time: 'Today',
      icon: Icons.auto_awesome_rounded,
    ),
    _UpdateItem(
      tag: 'COMMUNITY',
      title: 'Accessible Transit Alert',
      description:
          'Metro Station North elevator maintenance is complete and operating normally.',
      time: 'Yesterday',
      icon: Icons.directions_transit_rounded,
    ),
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: (_selectedIndex == 1 || _selectedIndex == 3)
          ? null
          : AppBar(
        title: Row(
          mainAxisSize: MainAxisSize.min,
          children: [
            Container(
              padding: const EdgeInsets.all(6),
              decoration: BoxDecoration(
                color: AppTheme.primaryBlue,
                borderRadius: BorderRadius.circular(10),
              ),
              child: const Icon(
                Icons.accessibility_new_rounded,
                color: AppTheme.pureWhite,
                size: 20,
              ),
            ),
            const SizedBox(width: 10),
            const Text(AppConstants.appName),
          ],
        ),
        actions: [
          IconButton(
            tooltip: 'Notifications',
            onPressed: () {},
            icon: const Icon(Icons.notifications_outlined),
          ),
          const SizedBox(width: 4),
        ],
      ),
      body: _selectedIndex == 1
          ? const CategoriesScreen()
          : _selectedIndex == 3
              ? const ProfileScreen()
              : SafeArea(
        child: ListView(
          padding: const EdgeInsets.all(16),
          children: [
            _buildGreetingAndSearch(),
            const SizedBox(height: 16),
            _buildHeroBanner(),
            const SizedBox(height: 22),
            _buildSectionHeader('Accessibility Categories', 'See all'),
            const SizedBox(height: 10),
            _buildCategoriesRow(),
            const SizedBox(height: 22),
            _buildSectionHeader('Quick Tools', 'Customize'),
            const SizedBox(height: 10),
            GridView.count(
              crossAxisCount: 2,
              crossAxisSpacing: 12,
              mainAxisSpacing: 12,
              shrinkWrap: true,
              physics: const NeverScrollableScrollPhysics(),
              childAspectRatio: 1.18,
              children: const [
                _FeatureCard(
                  icon: Icons.record_voice_over_rounded,
                  title: 'Voice Assist',
                  subtitle: 'Speech & narration',
                ),
                _FeatureCard(
                  icon: Icons.text_fields_rounded,
                  title: 'Readable Mode',
                  subtitle: 'Contrast & sizing',
                ),
                _FeatureCard(
                  icon: Icons.location_on_rounded,
                  title: 'Accessible Places',
                  subtitle: 'Nearby venues',
                ),
                _FeatureCard(
                  icon: Icons.support_agent_rounded,
                  title: 'Live Support',
                  subtitle: 'Instant assistance',
                ),
              ],
            ),
            const SizedBox(height: 22),
            _buildSectionHeader('Latest Updates', 'View all'),
            const SizedBox(height: 10),
            ..._updates.map(
              (item) => Padding(
                padding: const EdgeInsets.only(bottom: 12),
                child: _UpdateCard(item: item),
              ),
            ),
          ],
        ),
      ),
      bottomNavigationBar: Container(
        decoration: const BoxDecoration(
          border: Border(top: BorderSide(color: AppTheme.subtleBorder)),
        ),
        child: NavigationBar(
          selectedIndex: _selectedIndex,
          onDestinationSelected: (index) {
            setState(() => _selectedIndex = index);
          },
          destinations: const [
            NavigationDestination(
              icon: Icon(Icons.home_outlined),
              selectedIcon: Icon(Icons.home_rounded),
              label: 'Home',
            ),
            NavigationDestination(
              icon: Icon(Icons.explore_outlined),
              selectedIcon: Icon(Icons.explore_rounded),
              label: 'Explore',
            ),
            NavigationDestination(
              icon: Icon(Icons.accessibility_outlined),
              selectedIcon: Icon(Icons.accessibility_new_rounded),
              label: 'Tools',
            ),
            NavigationDestination(
              icon: Icon(Icons.person_outline_rounded),
              selectedIcon: Icon(Icons.person_rounded),
              label: 'Profile',
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildGreetingAndSearch() {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        const Text(
          'Good Day 👋',
          style: TextStyle(
            color: AppTheme.deepNavy,
            fontSize: 22,
            fontWeight: FontWeight.w800,
          ),
        ),
        const SizedBox(height: 4),
        const Text(
          'Explore inclusive tools, places, and live updates.',
          style: TextStyle(color: AppTheme.mutedText, fontSize: 13.5),
        ),
        const SizedBox(height: 14),
        TextField(
          decoration: InputDecoration(
            hintText: 'Search accessible places or tools...',
            hintStyle: const TextStyle(color: AppTheme.mutedText, fontSize: 14),
            prefixIcon: const Icon(
              Icons.search_rounded,
              color: AppTheme.primaryBlue,
            ),
            filled: true,
            fillColor: AppTheme.pureWhite,
            contentPadding: const EdgeInsets.symmetric(
              horizontal: 16,
              vertical: 12,
            ),
            border: OutlineInputBorder(
              borderRadius: BorderRadius.circular(14),
              borderSide: const BorderSide(color: AppTheme.subtleBorder),
            ),
            enabledBorder: OutlineInputBorder(
              borderRadius: BorderRadius.circular(14),
              borderSide: const BorderSide(color: AppTheme.subtleBorder),
            ),
            focusedBorder: OutlineInputBorder(
              borderRadius: BorderRadius.circular(14),
              borderSide: const BorderSide(
                color: AppTheme.primaryBlue,
                width: 1.5,
              ),
            ),
          ),
        ),
      ],
    );
  }

  Widget _buildHeroBanner() {
    return Container(
      padding: const EdgeInsets.all(20),
      decoration: BoxDecoration(
        gradient: const LinearGradient(
          colors: [AppTheme.primaryBlue, AppTheme.royalBlue],
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
        ),
        borderRadius: BorderRadius.circular(22),
        boxShadow: [
          BoxShadow(
            color: AppTheme.primaryBlue.withValues(alpha: 0.22),
            blurRadius: 16,
            offset: const Offset(0, 8),
          ),
        ],
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Container(
            padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 4),
            decoration: BoxDecoration(
              color: AppTheme.pureWhite.withValues(alpha: 0.18),
              borderRadius: BorderRadius.circular(20),
            ),
            child: const Text(
              'INCLUSIVE BY DESIGN',
              style: TextStyle(
                color: AppTheme.pureWhite,
                fontSize: 11,
                fontWeight: FontWeight.w700,
                letterSpacing: 0.8,
              ),
            ),
          ),
          const SizedBox(height: 12),
          const Text(
            'Your Accessibility Hub',
            style: TextStyle(
              color: AppTheme.pureWhite,
              fontSize: 21,
              fontWeight: FontWeight.w800,
            ),
          ),
          const SizedBox(height: 6),
          Text(
            AppConstants.appTagline,
            style: TextStyle(
              color: AppTheme.pureWhite.withValues(alpha: 0.9),
              fontSize: 13.5,
              height: 1.4,
            ),
          ),
          const SizedBox(height: 14),
          ElevatedButton.icon(
            onPressed: () {},
            style: ElevatedButton.styleFrom(
              backgroundColor: AppTheme.pureWhite,
              foregroundColor: AppTheme.primaryBlue,
              padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 10),
            ),
            icon: const Icon(Icons.explore_rounded, size: 18),
            label: const Text('Explore Nearby'),
          ),
        ],
      ),
    );
  }

  Widget _buildSectionHeader(String title, String actionLabel) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        Text(
          title,
          style: const TextStyle(
            color: AppTheme.deepNavy,
            fontSize: 17,
            fontWeight: FontWeight.w700,
          ),
        ),
        Text(
          actionLabel,
          style: const TextStyle(
            color: AppTheme.primaryBlue,
            fontSize: 13,
            fontWeight: FontWeight.w600,
          ),
        ),
      ],
    );
  }

  Widget _buildCategoriesRow() {
    return SizedBox(
      height: 44,
      child: ListView.separated(
        scrollDirection: Axis.horizontal,
        itemCount: _categories.length,
        separatorBuilder: (_, __) => const SizedBox(width: 8),
        itemBuilder: (context, index) {
          final item = _categories[index];
          final selected = index == _selectedCategory;
          return ChoiceChip(
            selected: selected,
            onSelected: (_) => setState(() => _selectedCategory = index),
            avatar: Icon(
              item.icon,
              size: 18,
              color: selected ? AppTheme.pureWhite : AppTheme.primaryBlue,
            ),
            label: Text(item.label),
            labelStyle: TextStyle(
              color: selected ? AppTheme.pureWhite : AppTheme.deepNavy,
              fontWeight: FontWeight.w600,
              fontSize: 13,
            ),
            selectedColor: AppTheme.primaryBlue,
            backgroundColor: AppTheme.pureWhite,
            side: BorderSide(
              color: selected ? AppTheme.primaryBlue : AppTheme.subtleBorder,
            ),
            shape: RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(22),
            ),
            showCheckmark: false,
          );
        },
      ),
    );
  }
}

class _FeatureCard extends StatelessWidget {
  final IconData icon;
  final String title;
  final String subtitle;

  const _FeatureCard({
    required this.icon,
    required this.title,
    required this.subtitle,
  });

  @override
  Widget build(BuildContext context) {
    return Card(
      child: InkWell(
        onTap: () {},
        borderRadius: BorderRadius.circular(18),
        child: Padding(
          padding: const EdgeInsets.all(14),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Container(
                padding: const EdgeInsets.all(10),
                decoration: BoxDecoration(
                  color: AppTheme.skyTint,
                  borderRadius: BorderRadius.circular(12),
                ),
                child: Icon(icon, color: AppTheme.primaryBlue, size: 22),
              ),
              Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    title,
                    style: const TextStyle(
                      color: AppTheme.deepNavy,
                      fontWeight: FontWeight.w700,
                      fontSize: 14.5,
                    ),
                  ),
                  const SizedBox(height: 2),
                  Text(
                    subtitle,
                    style: const TextStyle(
                      color: AppTheme.mutedText,
                      fontSize: 12,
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

class _UpdateCard extends StatelessWidget {
  final _UpdateItem item;

  const _UpdateCard({required this.item});

  @override
  Widget build(BuildContext context) {
    return Card(
      child: InkWell(
        onTap: () {},
        borderRadius: BorderRadius.circular(18),
        child: Padding(
          padding: const EdgeInsets.all(14),
          child: Row(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Container(
                padding: const EdgeInsets.all(10),
                decoration: BoxDecoration(
                  color: AppTheme.skyTint,
                  borderRadius: BorderRadius.circular(12),
                ),
                child: Icon(item.icon, color: AppTheme.primaryBlue, size: 22),
              ),
              const SizedBox(width: 12),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        Container(
                          padding: const EdgeInsets.symmetric(
                            horizontal: 8,
                            vertical: 3,
                          ),
                          decoration: BoxDecoration(
                            color: AppTheme.skyTint,
                            borderRadius: BorderRadius.circular(10),
                          ),
                          child: Text(
                            item.tag,
                            style: const TextStyle(
                              color: AppTheme.primaryBlue,
                              fontSize: 10,
                              fontWeight: FontWeight.w800,
                              letterSpacing: 0.6,
                            ),
                          ),
                        ),
                        Text(
                          item.time,
                          style: const TextStyle(
                            color: AppTheme.mutedText,
                            fontSize: 11.5,
                          ),
                        ),
                      ],
                    ),
                    const SizedBox(height: 6),
                    Text(
                      item.title,
                      style: const TextStyle(
                        color: AppTheme.deepNavy,
                        fontWeight: FontWeight.w700,
                        fontSize: 14.5,
                      ),
                    ),
                    const SizedBox(height: 4),
                    Text(
                      item.description,
                      style: const TextStyle(
                        color: AppTheme.mutedText,
                        fontSize: 12.5,
                        height: 1.4,
                      ),
                    ),
                  ],
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
