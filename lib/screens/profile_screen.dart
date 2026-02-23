import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../themes/app_theme.dart';
import '../providers/theme_provider.dart';
import '../widgets/paper_components.dart';
import '../utils/responsive_wrapper.dart';

class ProfileScreen extends StatefulWidget {
  const ProfileScreen({Key? key}) : super(key: key);

  @override
  State<ProfileScreen> createState() => _ProfileScreenState();
}

class _ProfileScreenState extends State<ProfileScreen> {
  // Milestone 3 UI-only local state
  String _selectedLanguage = 'English';
  String _selectedCurrency = 'USD (\$)';
  String _selectedTimeFormat = '12-hour';
  String _selectedSeatPreference = 'No preference';

  int _loyaltyPoints = 1240; // mock points
  String _loyaltyTier = 'Silver'; // mock tier

  // Mock documents with statuses
  final Map<String, String> _documents = {
    'Government ID': 'Pending',
    'Passport': 'Verified',
    'Driver License': 'Rejected',
  };

  @override
  Widget build(BuildContext context) {
    final mediaQuery = MediaQuery.of(context);
    
    return Scaffold(
      appBar: AppBar(
        title: const Text('Profile'),
      ),
      body: SafeArea(
        child: ResponsiveWrapper(
          maxWidth: 800,
          child: SingleChildScrollView(
            padding: ResponsiveBreakpoints.getScreenPadding(context),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            // Profile Header
            PaperContainer(
              padding: const EdgeInsets.all(20),
              child: Column(
                children: [
                  CircleAvatar(
                    radius: 40,
                    backgroundColor: AppTheme.inkBlack,
                    child: const Icon(
                      Icons.person,
                      size: 40,
                      color: AppTheme.paperWhite,
                    ),
                  ),
                  const SizedBox(height: 16),
                  Text(
                    'Guest User',
                    style: Theme.of(context).textTheme.headlineSmall,
                  ),
                  const SizedBox(height: 4),
                  Text(
                    'guest@example.com',
                    style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                      color: AppTheme.charcoalGray,
                    ),
                  ),
                ],
              ),
            ),
            
            const SizedBox(height: 16),

            // Loyalty (UI-only)
            PaperContainer(
              padding: const EdgeInsets.all(16),
              child: Row(
                children: [
                  Container(
                    padding: const EdgeInsets.all(12),
                    decoration: BoxDecoration(
                      color: Theme.of(context).colorScheme.primary.withValues(alpha: 0.1),
                      borderRadius: BorderRadius.circular(12),
                    ),
                    child: Icon(
                      Icons.card_membership,
                      color: Theme.of(context).colorScheme.primary,
                    ),
                  ),
                  const SizedBox(width: 16),
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Row(
                          mainAxisAlignment: MainAxisAlignment.spaceBetween,
                          children: [
                            Text(
                              'Loyalty',
                              style: Theme.of(context).textTheme.bodyLarge?.copyWith(fontWeight: FontWeight.w600),
                            ),
                            Text(
                              _loyaltyTier,
                              style: Theme.of(context).textTheme.bodyMedium,
                            ),
                          ],
                        ),
                        const SizedBox(height: 8),
                        TweenAnimationBuilder<double>(
                          tween: Tween<double>(
                            begin: 0,
                            end: (_loyaltyPoints % 1000) / 1000,
                          ),
                          duration: const Duration(milliseconds: 600),
                          curve: Curves.easeOutCubic,
                          builder: (context, value, _) {
                            return LinearProgressIndicator(
                              value: value,
                              backgroundColor: Theme.of(context).dividerTheme.color,
                            );
                          },
                        ),
                        const SizedBox(height: 8),
                        TweenAnimationBuilder<int>(
                          tween: IntTween(begin: 0, end: _loyaltyPoints),
                          duration: const Duration(milliseconds: 600),
                          curve: Curves.easeOutCubic,
                          builder: (context, value, _) {
                            return Text(
                              'Points: $value · Next tier at 2000',
                              style: Theme.of(context).textTheme.bodySmall,
                            );
                          },
                        ),
                      ],
                    ),
                  ),
                ],
              ),
            ),
            
            const SizedBox(height: 16),

            // Profile Options
            PaperContainer(
              padding: EdgeInsets.zero,
              child: Column(
                children: [
                  PaperListTile(
                    leading: const Icon(Icons.edit),
                    title: const Text('Edit Profile'),
                    trailing: const Icon(Icons.arrow_forward_ios, size: 16),
                    onTap: () {
                      ScaffoldMessenger.of(context).showSnackBar(
                        const SnackBar(content: Text('Edit profile feature coming soon!')),
                      );
                    },
                  ),
                  const PaperDivider(),
                  PaperListTile(
                    leading: const Icon(Icons.history),
                    title: const Text('Travel History'),
                    trailing: const Icon(Icons.arrow_forward_ios, size: 16),
                    onTap: () {
                      ScaffoldMessenger.of(context).showSnackBar(
                        const SnackBar(content: Text('Travel history feature coming soon!')),
                      );
                    },
                  ),
                  const PaperDivider(),
                  PaperListTile(
                    leading: const Icon(Icons.favorite_border),
                    title: const Text('Saved Routes'),
                    trailing: const Icon(Icons.arrow_forward_ios, size: 16),
                    onTap: () {
                      ScaffoldMessenger.of(context).showSnackBar(
                        const SnackBar(content: Text('Saved routes feature coming soon!')),
                      );
                    },
                  ),
                  const PaperDivider(),
                  PaperListTile(
                    leading: const Icon(Icons.payment),
                    title: const Text('Payment Methods'),
                    trailing: const Icon(Icons.arrow_forward_ios, size: 16),
                    onTap: () {
                      ScaffoldMessenger.of(context).showSnackBar(
                        const SnackBar(content: Text('Payment methods feature coming soon!')),
                      );
                    },
                  ),
                ],
              ),
            ),

            const SizedBox(height: 16),

            // Settings Section
            const SizedBox(height: 16),
            PaperContainer(
              padding: const EdgeInsets.all(16),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    'Settings',
                    style: Theme.of(context).textTheme.headlineSmall,
                  ),
                  const SizedBox(height: 16),
                  
                  // Dark Mode Toggle
                  Consumer<ThemeProvider>(
                    builder: (context, themeProvider, _) {
                      return Row(
                        children: [
                          const Icon(Icons.dark_mode_outlined),
                          const SizedBox(width: 16),
                          Expanded(
                            child: Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                Text(
                                  'Dark Mode',
                                  style: Theme.of(context).textTheme.bodyLarge,
                                ),
                                Text(
                                  'Switch between light and dark theme',
                                  style: Theme.of(context).textTheme.bodySmall,
                                ),
                              ],
                            ),
                          ),
                          Switch(
                            value: themeProvider.isDarkMode,
                            onChanged: (_) => themeProvider.toggleTheme(),
                            activeTrackColor: Theme.of(context).colorScheme.primary,
                          ),
                        ],
                      );
                    },
                  ),
                  
                  const SizedBox(height: 20),
                  const PaperDivider(),
                  const SizedBox(height: 20),
                  
                  // Notifications Toggle
                  Row(
                    children: [
                      const Icon(Icons.notifications_outlined),
                      const SizedBox(width: 16),
                      Expanded(
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text(
                              'Notifications',
                              style: Theme.of(context).textTheme.bodyLarge,
                            ),
                            Text(
                              'Get alerts for bookings and updates',
                              style: Theme.of(context).textTheme.bodySmall,
                            ),
                          ],
                        ),
                      ),
                      Switch(
                        value: true,
                        onChanged: (value) {},
                        activeTrackColor: Theme.of(context).colorScheme.primary,
                      ),
                    ],
                  ),
                ],
              ),
            ),

            const SizedBox(height: 16),

            // Preferences
            PaperContainer(
              padding: EdgeInsets.zero,
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Padding(
                    padding: const EdgeInsets.all(16),
                    child: Text(
                      'Preferences',
                      style: Theme.of(context).textTheme.headlineSmall,
                    ),
                  ),
                  
                  PaperListTile(
                    leading: const Icon(Icons.language),
                    title: const Text('Language'),
                    subtitle: Text(_selectedLanguage),
                    trailing: const Icon(Icons.arrow_forward_ios, size: 16),
                    onTap: () {
                      _showSelectionSheet(
                        title: 'Select Language',
                        options: const ['English', 'French', 'Spanish', 'German'],
                        currentValue: _selectedLanguage,
                        onSelected: (val) => setState(() => _selectedLanguage = val),
                      );
                    },
                  ),
                  
                  const PaperDivider(),
                  
                  PaperListTile(
                    leading: const Icon(Icons.monetization_on_outlined),
                    title: const Text('Currency'),
                    subtitle: Text(_selectedCurrency),
                    trailing: const Icon(Icons.arrow_forward_ios, size: 16),
                    onTap: () {
                      _showSelectionSheet(
                        title: 'Select Currency',
                        options: const ['USD (\$)', 'EUR (€)', 'GBP (£)', 'KES (KSh)'],
                        currentValue: _selectedCurrency,
                        onSelected: (val) => setState(() => _selectedCurrency = val),
                      );
                    },
                  ),

                  const PaperDivider(),

                  PaperListTile(
                    leading: const Icon(Icons.access_time),
                    title: const Text('Time Format'),
                    subtitle: Text(_selectedTimeFormat),
                    trailing: const Icon(Icons.arrow_forward_ios, size: 16),
                    onTap: () {
                      _showSelectionSheet(
                        title: 'Select Time Format',
                        options: const ['12-hour', '24-hour'],
                        currentValue: _selectedTimeFormat,
                        onSelected: (val) => setState(() => _selectedTimeFormat = val),
                      );
                    },
                  ),

                  const PaperDivider(),

                  PaperListTile(
                    leading: const Icon(Icons.event_seat),
                    title: const Text('Seat Preference'),
                    subtitle: Text(_selectedSeatPreference),
                    trailing: const Icon(Icons.arrow_forward_ios, size: 16),
                    onTap: () {
                      _showSelectionSheet(
                        title: 'Seat Preference',
                        options: const ['Window', 'Aisle', 'Front', 'Back', 'No preference'],
                        currentValue: _selectedSeatPreference,
                        onSelected: (val) => setState(() => _selectedSeatPreference = val),
                      );
                    },
                  ),
                ],
              ),
            ),

            const SizedBox(height: 16),

            // Documents (UI-only)
            PaperContainer(
              padding: EdgeInsets.zero,
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Padding(
                    padding: const EdgeInsets.all(16),
                    child: Text(
                      'Documents',
                      style: Theme.of(context).textTheme.headlineSmall,
                    ),
                  ),
                  ..._documents.entries.map((e) {
                    final status = e.value;
                    Color badgeColor;
                    switch (status) {
                      case 'Verified':
                        badgeColor = Colors.green;
                        break;
                      case 'Pending':
                        badgeColor = Colors.orange;
                        break;
                      case 'Rejected':
                        badgeColor = Colors.red;
                        break;
                      default:
                        badgeColor = Theme.of(context).colorScheme.onSurface;
                    }
                    return Column(
                      children: [
                        PaperListTile(
                          leading: const Icon(Icons.description_outlined),
                          title: Text(e.key),
                          trailing: Container(
                            padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 6),
                            decoration: BoxDecoration(
                              color: badgeColor.withValues(alpha: 0.12),
                              borderRadius: BorderRadius.circular(12),
                            ),
                            child: Text(
                              status,
                              style: TextStyle(
                                color: badgeColor,
                                fontWeight: FontWeight.w600,
                                fontSize: 12,
                              ),
                            ),
                          ),
                          onTap: () {
                            ScaffoldMessenger.of(context).showSnackBar(
                              SnackBar(content: Text('"${e.key}" upload coming soon!')),
                            );
                          },
                        ),
                        const PaperDivider(),
                      ],
                    );
                  }).toList(),
                ],
              ),
            ),

            const SizedBox(height: 16),

            // About & Support
            PaperContainer(
              padding: EdgeInsets.zero,
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Padding(
                    padding: const EdgeInsets.all(16),
                    child: Text(
                      'About & Support',
                      style: Theme.of(context).textTheme.headlineSmall,
                    ),
                  ),
                  
                  PaperListTile(
                    leading: const Icon(Icons.help_outline),
                    title: const Text('Help & Support'),
                    trailing: const Icon(Icons.arrow_forward_ios, size: 16),
                    onTap: () {
                      ScaffoldMessenger.of(context).showSnackBar(
                        const SnackBar(content: Text('Help & support feature coming soon!')),
                      );
                    },
                  ),
                  
                  const PaperDivider(),
                  
                  PaperListTile(
                    leading: const Icon(Icons.info_outline),
                    title: const Text('About'),
                    subtitle: const Text('Version 1.0.0'),
                    trailing: const Icon(Icons.arrow_forward_ios, size: 16),
                    onTap: () {
                      ScaffoldMessenger.of(context).showSnackBar(
                        const SnackBar(content: Text('About page coming soon!')),
                      );
                    },
                  ),
                  
                  const PaperDivider(),
                  
                  PaperListTile(
                    leading: const Icon(Icons.privacy_tip_outlined),
                    title: const Text('Privacy Policy'),
                    trailing: const Icon(Icons.arrow_forward_ios, size: 16),
                    onTap: () {
                      ScaffoldMessenger.of(context).showSnackBar(
                        const SnackBar(content: Text('Privacy policy coming soon!')),
                      );
                    },
                  ),
                  
                  const PaperDivider(),
                  
                  PaperListTile(
                    leading: const Icon(Icons.logout),
                    title: const Text('Logout'),
                    trailing: const Icon(Icons.arrow_forward_ios, size: 16),
                    onTap: () {
                      ScaffoldMessenger.of(context).showSnackBar(
                        const SnackBar(content: Text('Logout feature coming soon!')),
                      );
                    },
                  ),
                ],
              ),
            ),

            SizedBox(height: mediaQuery.padding.bottom + 16), // Bottom padding for navigation bar
          ],
            ),
          ),
        ),
      ),
    );
  }

  void _showSelectionSheet({
    required String title,
    required List<String> options,
    required String currentValue,
    required ValueChanged<String> onSelected,
  }) {
    showModalBottomSheet(
      context: context,
      backgroundColor: Theme.of(context).cardTheme.color,
      shape: const RoundedRectangleBorder(
        borderRadius: BorderRadius.vertical(top: Radius.circular(16)),
      ),
      builder: (context) {
        return SafeArea(
          child: Padding(
            padding: const EdgeInsets.only(bottom: 12),
            child: Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                Container(
                  width: 36,
                  height: 4,
                  margin: const EdgeInsets.only(top: 8, bottom: 8),
                  decoration: BoxDecoration(
                    color: Theme.of(context).dividerTheme.color,
                    borderRadius: BorderRadius.circular(2),
                  ),
                ),
                Padding(
                  padding: const EdgeInsets.symmetric(horizontal: 16),
                  child: Align(
                    alignment: Alignment.centerLeft,
                    child: Text(
                      title,
                      style: Theme.of(context).textTheme.headlineSmall,
                    ),
                  ),
                ),
                const SizedBox(height: 4),
                ...options.map((opt) => ListTile(
                      contentPadding: const EdgeInsets.symmetric(horizontal: 16),
                      leading: Icon(
                        opt == currentValue ? Icons.radio_button_checked : Icons.radio_button_off,
                        color: opt == currentValue
                            ? Theme.of(context).colorScheme.primary
                            : Theme.of(context).colorScheme.onSurface.withValues(alpha: 0.6),
                      ),
                      title: Text(opt),
                      onTap: () {
                        Navigator.pop(context);
                        onSelected(opt);
                      },
                    )),
              ],
            ),
          ),
        );
      },
    );
  }
}