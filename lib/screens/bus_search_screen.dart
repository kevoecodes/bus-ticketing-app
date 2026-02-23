import 'package:flutter/material.dart';
import 'package:intl/intl.dart';
import '../models/bus_model.dart';
import '../widgets/paper_components.dart';
import '../widgets/skeleton_loader.dart';
import '../utils/responsive_wrapper.dart';
import 'bus_details_screen.dart';

class BusSearchScreen extends StatefulWidget {
  final String from;
  final String to;
  final DateTime date;

  const BusSearchScreen({
    Key? key,
    required this.from,
    required this.to,
    required this.date,
  }) : super(key: key);

  @override
  State<BusSearchScreen> createState() => _BusSearchScreenState();
}

class _BusSearchScreenState extends State<BusSearchScreen> {
  bool _isLoading = true;
  List<BusRoute> _busRoutes = [];
  String _selectedFilter = 'All';

  @override
  void initState() {
    super.initState();
    _loadBusResults();
  }

  Future<void> _loadBusResults() async {
    setState(() => _isLoading = true);
    
    // Simulate API call
    await Future.delayed(const Duration(seconds: 2));
    
    if (mounted) {
      setState(() {
        _busRoutes = BusRoute.getMockResults();
        _isLoading = false;
      });
    }
  }

  List<BusRoute> get _filteredRoutes {
    if (_selectedFilter == 'All') return _busRoutes;
    if (_selectedFilter == 'Cheapest') {
      return List.from(_busRoutes)..sort((a, b) => a.price.compareTo(b.price));
    }
    if (_selectedFilter == 'Fastest') {
      return List.from(_busRoutes)
        ..sort((a, b) => a.departureTime.compareTo(b.departureTime));
    }
    if (_selectedFilter == 'Highest Rated') {
      return List.from(_busRoutes)..sort((a, b) => b.rating.compareTo(a.rating));
    }
    return _busRoutes;
  }

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final mediaQuery = MediaQuery.of(context);

    return Scaffold(
      appBar: AppBar(
        title: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text('${widget.from} → ${widget.to}'),
            Text(
              DateFormat('EEE, MMM d').format(widget.date),
              style: theme.textTheme.bodySmall,
            ),
          ],
        ),
        actions: [
          IconButton(
            icon: const Icon(Icons.filter_list),
            onPressed: () => _showFilterSheet(),
          ),
        ],
      ),
      body: SafeArea(
        child: ResponsiveWrapper(
          maxWidth: 800,
          child: Column(
            children: [
              // Filter chips
              if (!_isLoading)
                Container(
                  padding: ResponsiveBreakpoints.getScreenPadding(context)
                      .copyWith(bottom: 8, top: 16),
                  child: SingleChildScrollView(
                    scrollDirection: Axis.horizontal,
                    child: Row(
                      children: [
                        _buildFilterChip('All'),
                        const SizedBox(width: 8),
                        _buildFilterChip('Cheapest'),
                        const SizedBox(width: 8),
                        _buildFilterChip('Fastest'),
                        const SizedBox(width: 8),
                        _buildFilterChip('Highest Rated'),
                      ],
                    ),
                  ),
                ),

              // Results count
              if (!_isLoading)
                Padding(
                  padding: ResponsiveBreakpoints.getScreenPadding(context)
                      .copyWith(top: 8, bottom: 8),
                  child: Row(
                    children: [
                      Text(
                        '${_filteredRoutes.length} buses found',
                        style: theme.textTheme.bodyMedium,
                      ),
                    ],
                  ),
                ),

              // Bus list
              Expanded(
                child: _isLoading
                    ? ListView.builder(
                        padding: ResponsiveBreakpoints.getScreenPadding(context),
                        itemCount: 4,
                        itemBuilder: (context, index) => const BusCardSkeleton(),
                      )
                    : _filteredRoutes.isEmpty
                        ? _buildEmptyState()
                        : ListView.builder(
                            padding: ResponsiveBreakpoints.getScreenPadding(context)
                                .copyWith(bottom: mediaQuery.padding.bottom + 16),
                            itemCount: _filteredRoutes.length,
                            itemBuilder: (context, index) {
                              final route = _filteredRoutes[index];
                              return _buildBusCard(route);
                            },
                          ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildFilterChip(String label) {
    final isSelected = _selectedFilter == label;
    return PaperChip(
      label: label,
      selected: isSelected,
      onTap: () {
        setState(() => _selectedFilter = label);
      },
    );
  }

  Widget _buildBusCard(BusRoute route) {
    final theme = Theme.of(context);
    final timeFormat = DateFormat('HH:mm');

    return PaperCard(
      margin: const EdgeInsets.only(bottom: 12),
      padding: const EdgeInsets.all(16),
      onTap: () {
        Navigator.of(context).push(
          MaterialPageRoute(
            builder: (context) => BusDetailsScreen(bus: route),
          ),
        );
      },
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          // Operator name, bus icon, and rating
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              // Bus icon and operator name
              Expanded(
                child: Row(
                  children: [
                    Container(
                      padding: const EdgeInsets.all(8),
                      decoration: BoxDecoration(
                        color: theme.colorScheme.primary.withValues(alpha: 0.1),
                        borderRadius: BorderRadius.circular(8),
                      ),
                      child: Icon(
                        Icons.directions_bus,
                        color: theme.colorScheme.primary,
                        size: 24,
                      ),
                    ),
                    const SizedBox(width: 12),
                    Expanded(
                      child: Text(
                        route.operatorName,
                        style: theme.textTheme.headlineSmall,
                        overflow: TextOverflow.ellipsis,
                      ),
                    ),
                  ],
                ),
              ),
              Container(
                padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
                decoration: BoxDecoration(
                  color: _getRatingColor(route.rating).withValues(alpha: 0.1),
                  borderRadius: BorderRadius.circular(4),
                ),
                child: Row(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    Icon(
                      Icons.star,
                      size: 14,
                      color: _getRatingColor(route.rating),
                    ),
                    const SizedBox(width: 4),
                    Text(
                      route.rating.toString(),
                      style: theme.textTheme.bodySmall?.copyWith(
                        color: _getRatingColor(route.rating),
                        fontWeight: FontWeight.w600,
                      ),
                    ),
                  ],
                ),
              ),
            ],
          ),
          const SizedBox(height: 4),
          Text(
            '${route.busType} • ${route.busNumber}',
            style: theme.textTheme.bodySmall,
          ),

          const SizedBox(height: 16),

          // Time and route info
          Row(
            children: [
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      timeFormat.format(route.departureTime),
                      style: theme.textTheme.headlineMedium,
                    ),
                    const SizedBox(height: 4),
                    Text(
                      route.from,
                      style: theme.textTheme.bodySmall,
                      overflow: TextOverflow.ellipsis,
                    ),
                  ],
                ),
              ),
              Column(
                children: [
                  Text(
                    route.duration,
                    style: theme.textTheme.bodySmall,
                  ),
                  const SizedBox(height: 4),
                  Container(
                    width: 40,
                    height: 2,
                    color: theme.dividerTheme.color,
                  ),
                ],
              ),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.end,
                  children: [
                    Text(
                      timeFormat.format(route.arrivalTime),
                      style: theme.textTheme.headlineMedium,
                    ),
                    const SizedBox(height: 4),
                    Text(
                      route.to,
                      style: theme.textTheme.bodySmall,
                      overflow: TextOverflow.ellipsis,
                    ),
                  ],
                ),
              ),
            ],
          ),

          const SizedBox(height: 16),
          const PaperDivider(),
          const SizedBox(height: 12),

          // Amenities and price
          Row(
            crossAxisAlignment: CrossAxisAlignment.end,
            children: [
              Expanded(
                child: Wrap(
                  spacing: 8,
                  runSpacing: 8,
                  children: route.amenities.take(3).map((amenity) {
                    return Container(
                      padding: const EdgeInsets.symmetric(
                        horizontal: 8,
                        vertical: 4,
                      ),
                      decoration: BoxDecoration(
                        color: theme.colorScheme.primary.withValues(alpha: 0.1),
                        borderRadius: BorderRadius.circular(12),
                      ),
                      child: Text(
                        amenity,
                        style: theme.textTheme.labelSmall?.copyWith(
                          color: theme.colorScheme.onSurface,
                        ),
                      ),
                    );
                  }).toList(),
                ),
              ),
              const SizedBox(width: 16),
              Column(
                crossAxisAlignment: CrossAxisAlignment.end,
                children: [
                  Text(
                    '\$${route.price.toStringAsFixed(2)}',
                    style: theme.textTheme.headlineSmall?.copyWith(
                      fontWeight: FontWeight.w700,
                      color: theme.colorScheme.primary,
                    ),
                  ),
                  const SizedBox(height: 4),
                  Text(
                    '${route.availableSeats} seats left',
                    style: theme.textTheme.bodySmall?.copyWith(
                      color: route.availableSeats < 10
                          ? Colors.orange
                          : theme.textTheme.bodySmall?.color,
                    ),
                  ),
                ],
              ),
            ],
          ),
        ],
      ),
    );
  }

  Widget _buildEmptyState() {
    final theme = Theme.of(context);
    
    return Center(
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Icon(
            Icons.search_off,
            size: 64,
            color: theme.colorScheme.onSurface.withValues(alpha: 0.3),
          ),
          const SizedBox(height: 16),
          Text(
            'No buses found',
            style: theme.textTheme.headlineSmall,
          ),
          const SizedBox(height: 8),
          Text(
            'Try adjusting your search criteria',
            style: theme.textTheme.bodyMedium,
          ),
        ],
      ),
    );
  }

  Color _getRatingColor(double rating) {
    if (rating >= 4.5) return Colors.green;
    if (rating >= 4.0) return Colors.lightGreen;
    if (rating >= 3.5) return Colors.orange;
    return Colors.deepOrange;
  }

  void _showFilterSheet() {
    showModalBottomSheet(
      context: context,
      backgroundColor: Theme.of(context).cardTheme.color,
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
            padding: const EdgeInsets.all(20),
            child: Column(
              mainAxisSize: MainAxisSize.min,
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  'Filter & Sort',
                  style: Theme.of(context).textTheme.headlineSmall,
                ),
                const SizedBox(height: 16),
                PaperListTile(
                  title: const Text('Sort by Price'),
                  trailing: const Icon(Icons.arrow_forward_ios, size: 16),
                  onTap: () {
                    Navigator.pop(context);
                    setState(() => _selectedFilter = 'Cheapest');
                  },
                ),
                PaperListTile(
                  title: const Text('Sort by Rating'),
                  trailing: const Icon(Icons.arrow_forward_ios, size: 16),
                  onTap: () {
                    Navigator.pop(context);
                    setState(() => _selectedFilter = 'Highest Rated');
                  },
                ),
                PaperListTile(
                  title: const Text('Sort by Departure Time'),
                  trailing: const Icon(Icons.arrow_forward_ios, size: 16),
                  onTap: () {
                    Navigator.pop(context);
                    setState(() => _selectedFilter = 'Fastest');
                  },
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}

