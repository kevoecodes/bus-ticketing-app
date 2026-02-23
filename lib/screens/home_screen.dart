import 'package:flutter/material.dart';
import '../themes/app_theme.dart';
import '../widgets/paper_input.dart';
import '../widgets/paper_button.dart';
import '../widgets/paper_components.dart';
import '../utils/responsive_wrapper.dart';
import 'bus_search_screen.dart';

class HomeScreen extends StatefulWidget {
  const HomeScreen({Key? key}) : super(key: key);

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  final _fromController = TextEditingController();
  final _toController = TextEditingController();
  final _searchController = TextEditingController();
  DateTime _selectedDate = DateTime.now();

  @override
  void dispose() {
    _fromController.dispose();
    _toController.dispose();
    _searchController.dispose();
    super.dispose();
  }

  void _selectDate() async {
    final DateTime? picked = await showDatePicker(
      context: context,
      initialDate: _selectedDate,
      firstDate: DateTime.now(),
      lastDate: DateTime.now().add(const Duration(days: 365)),
      builder: (context, child) {
        return Theme(
          data: Theme.of(context).copyWith(
            colorScheme: const ColorScheme.light(
              primary: AppTheme.inkBlack,
              onPrimary: AppTheme.paperWhite,
              surface: AppTheme.paperWhite,
              onSurface: AppTheme.inkBlack,
            ),
          ),
          child: child!,
        );
      },
    );

    if (picked != null && picked != _selectedDate) {
      setState(() {
        _selectedDate = picked;
      });
    }
  }

  void _swapLocations() {
    final temp = _fromController.text;
    _fromController.text = _toController.text;
    _toController.text = temp;
  }

  @override
  Widget build(BuildContext context) {
    final mediaQuery = MediaQuery.of(context);
    
    return Scaffold(
      appBar: AppBar(
        title: const Text('BusTicket'),
        actions: [
          IconButton(
            icon: const Icon(Icons.notifications_outlined),
            onPressed: () {
              ScaffoldMessenger.of(context).showSnackBar(
                const SnackBar(content: Text('Notifications feature coming soon!')),
              );
            },
          ),
        ],
      ),
      body: SafeArea(
        child: ResponsiveWrapper(
          maxWidth: 800,
          child: SingleChildScrollView(
            padding: ResponsiveBreakpoints.getScreenPadding(context),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: [
            // Welcome Section
            PaperContainer(
              padding: const EdgeInsets.all(20),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    'Good ${_getGreeting()}!',
                    style: Theme.of(context).textTheme.headlineMedium,
                  ),
                  const SizedBox(height: 8),
                  Text(
                    'Where would you like to go today?',
                    style: Theme.of(context).textTheme.bodyLarge?.copyWith(
                      color: AppTheme.charcoalGray,
                    ),
                  ),
                ],
              ),
            ),

            const SizedBox(height: 20),

            // Search Form
            PaperContainer(
              padding: const EdgeInsets.all(20),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.stretch,
                children: [
                  Text(
                    'Search Buses',
                    style: Theme.of(context).textTheme.headlineSmall,
                  ),
                  const SizedBox(height: 20),

                  // From Location
                  PaperInput(
                    label: 'From',
                    hint: 'Select departure city',
                    controller: _fromController,
                    prefixIcon: Icons.my_location,
                    readOnly: true,
                    onTap: () => _showLocationPicker('from'),
                  ),
                  const SizedBox(height: 8),

                  // Swap Button
                  Center(
                    child: Container(
                      decoration: BoxDecoration(
                        color: AppTheme.paperWhite,
                        shape: BoxShape.circle,
                        border: Border.all(color: AppTheme.mediumGray),
                        boxShadow: [
                          BoxShadow(
                            color: AppTheme.shadowGray.withValues(alpha: 0.2),
                            blurRadius: 4,
                            offset: const Offset(0, 2),
                          ),
                        ],
                      ),
                      child: IconButton(
                        icon: const Icon(Icons.swap_vert),
                        color: AppTheme.inkBlack,
                        onPressed: _swapLocations,
                      ),
                    ),
                  ),
                  const SizedBox(height: 8),

                  // To Location
                  PaperInput(
                    label: 'To',
                    hint: 'Select destination city',
                    controller: _toController,
                    prefixIcon: Icons.location_on,
                    readOnly: true,
                    onTap: () => _showLocationPicker('to'),
                  ),
                  const SizedBox(height: 20),

                  // Date Selection
                  PaperInput(
                    label: 'Travel Date',
                    hint: 'Select travel date',
                    controller: TextEditingController(
                      text: '${_selectedDate.day}/${_selectedDate.month}/${_selectedDate.year}',
                    ),
                    prefixIcon: Icons.calendar_today,
                    readOnly: true,
                    onTap: _selectDate,
                  ),
                  const SizedBox(height: 24),

                  // Search Button
                  PaperButton(
                    text: 'Search Buses',
                    type: PaperButtonType.primary,
                    icon: Icons.search,
                    onPressed: () => _searchBuses(),
                    width: double.infinity,
                  ),
                ],
              ),
            ),

            const SizedBox(height: 20),

            // Quick Actions
            PaperContainer(
              padding: const EdgeInsets.all(20),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    'Quick Actions',
                    style: Theme.of(context).textTheme.headlineSmall,
                  ),
                  const SizedBox(height: 16),
                  Row(
                    children: [
                      Expanded(
                        child: _QuickActionCard(
                          icon: Icons.history,
                          title: 'Recent\nSearch',
                          onTap: () => _showComingSoon(),
                        ),
                      ),
                      const SizedBox(width: 12),
                      Expanded(
                        child: _QuickActionCard(
                          icon: Icons.confirmation_number,
                          title: 'My\nTickets',
                          onTap: () => _showComingSoon(),
                        ),
                      ),
                      const SizedBox(width: 12),
                      Expanded(
                        child: _QuickActionCard(
                          icon: Icons.schedule,
                          title: 'Bus\nSchedule',
                          onTap: () => _showComingSoon(),
                        ),
                      ),
                    ],
                  ),
                ],
              ),
            ),

            const SizedBox(height: 20),

            // Popular Routes
            PaperContainer(
              padding: const EdgeInsets.all(20),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    'Popular Routes',
                    style: Theme.of(context).textTheme.headlineSmall,
                  ),
                  const SizedBox(height: 16),
                  _PopularRouteCard(
                    from: 'New York',
                    to: 'Boston',
                    price: '\$25',
                    duration: '4h 30m',
                  ),
                  const SizedBox(height: 12),
                  _PopularRouteCard(
                    from: 'Los Angeles',
                    to: 'San Francisco',
                    price: '\$35',
                    duration: '6h 15m',
                  ),
                  const SizedBox(height: 12),
                  _PopularRouteCard(
                    from: 'Chicago',
                    to: 'Detroit',
                    price: '\$28',
                    duration: '5h 45m',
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

  String _getGreeting() {
    final hour = DateTime.now().hour;
    if (hour < 12) return 'Morning';
    if (hour < 17) return 'Afternoon';
    return 'Evening';
  }

  void _showLocationPicker(String type) {
    showModalBottomSheet(
      context: context,
      backgroundColor: AppTheme.paperWhite,
      isScrollControlled: true,
      shape: const RoundedRectangleBorder(
        borderRadius: BorderRadius.vertical(top: Radius.circular(16)),
      ),
      builder: (context) => SafeArea(
        child: Padding(
          padding: EdgeInsets.only(
            bottom: MediaQuery.of(context).viewInsets.bottom,
          ),
          child: Container(
            constraints: BoxConstraints(
              maxHeight: MediaQuery.of(context).size.height * 0.75,
            ),
            padding: const EdgeInsets.all(20),
            child: Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                Text(
                  'Select ${type == 'from' ? 'Departure' : 'Destination'} City',
                  style: Theme.of(context).textTheme.headlineSmall,
                ),
                const SizedBox(height: 16),
                PaperSearchInput(
                  controller: _searchController,
                  hint: 'Search cities...',
                ),
                const SizedBox(height: 16),
                Flexible(
                  child: SingleChildScrollView(
                    child: Column(
                      children: ['New York', 'Boston', 'Los Angeles', 'San Francisco', 'Chicago', 'Detroit']
                          .map((city) => PaperListTile(
                                title: Text(city),
                                leading: const Icon(Icons.location_city),
                                onTap: () {
                                  if (type == 'from') {
                                    _fromController.text = city;
                                  } else {
                                    _toController.text = city;
                                  }
                                  Navigator.pop(context);
                                },
                              ))
                          .toList(),
                    ),
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }

  void _searchBuses() {
    if (_fromController.text.isEmpty || _toController.text.isEmpty) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text('Please select both departure and destination cities')),
      );
      return;
    }
    
    Navigator.of(context).push(
      MaterialPageRoute(
        builder: (context) => BusSearchScreen(
          from: _fromController.text,
          to: _toController.text,
          date: _selectedDate,
        ),
      ),
    );
  }

  void _showComingSoon() {
    ScaffoldMessenger.of(context).showSnackBar(
      const SnackBar(content: Text('Feature coming soon!')),
    );
  }
}

class _QuickActionCard extends StatelessWidget {
  final IconData icon;
  final String title;
  final VoidCallback onTap;

  const _QuickActionCard({
    required this.icon,
    required this.title,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return PaperCard(
      onTap: onTap,
      padding: const EdgeInsets.all(16),
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          Icon(
            icon,
            size: 32,
            color: AppTheme.inkBlack,
          ),
          const SizedBox(height: 8),
          Text(
            title,
            textAlign: TextAlign.center,
            style: Theme.of(context).textTheme.labelMedium?.copyWith(
              fontWeight: FontWeight.w600,
            ),
            overflow: TextOverflow.ellipsis,
            maxLines: 2,
          ),
        ],
      ),
    );
  }
}

class _PopularRouteCard extends StatelessWidget {
  final String from;
  final String to;
  final String price;
  final String duration;

  const _PopularRouteCard({
    required this.from,
    required this.to,
    required this.price,
    required this.duration,
  });

  @override
  Widget build(BuildContext context) {
    return PaperCard(
      padding: const EdgeInsets.all(16),
      onTap: () {
        // Navigate to search with pre-filled data
        Navigator.of(context).push(
          MaterialPageRoute(
            builder: (context) => BusSearchScreen(
              from: from,
              to: to,
              date: DateTime.now(),
            ),
          ),
        );
      },
      child: Row(
        children: [
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              mainAxisSize: MainAxisSize.min,
              children: [
                Row(
                  children: [
                    Flexible(
                      child: Text(
                        from,
                        style: Theme.of(context).textTheme.bodyLarge,
                        overflow: TextOverflow.ellipsis,
                        maxLines: 1,
                      ),
                    ),
                    const SizedBox(width: 8),
                    const Icon(Icons.arrow_forward, size: 16),
                    const SizedBox(width: 8),
                    Flexible(
                      child: Text(
                        to,
                        style: Theme.of(context).textTheme.bodyLarge,
                        overflow: TextOverflow.ellipsis,
                        maxLines: 1,
                      ),
                    ),
                  ],
                ),
                const SizedBox(height: 4),
                Text(
                  duration,
                  style: Theme.of(context).textTheme.bodySmall,
                  overflow: TextOverflow.ellipsis,
                  maxLines: 1,
                ),
              ],
            ),
          ),
          const SizedBox(width: 12),
          Text(
            price,
            style: Theme.of(context).textTheme.headlineSmall?.copyWith(
              fontWeight: FontWeight.w700,
            ),
            overflow: TextOverflow.ellipsis,
            maxLines: 1,
          ),
        ],
      ),
    );
  }
}