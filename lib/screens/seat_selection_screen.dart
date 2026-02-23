import 'package:flutter/material.dart';
import 'package:intl/intl.dart';
import '../models/bus_model.dart';
import '../widgets/paper_components.dart';
import '../widgets/paper_button.dart';
import '../utils/responsive_wrapper.dart';
import 'payment_screen.dart';

enum SeatStatus { available, selected, booked }

class Seat {
  final String number;
  final SeatStatus status;
  final bool isWindow;
  final bool isAisle;

  Seat({
    required this.number,
    required this.status,
    this.isWindow = false,
    this.isAisle = false,
  });

  Seat copyWith({SeatStatus? status}) {
    return Seat(
      number: number,
      status: status ?? this.status,
      isWindow: isWindow,
      isAisle: isAisle,
    );
  }
}

class SeatSelectionScreen extends StatefulWidget {
  final BusRoute bus;

  const SeatSelectionScreen({
    Key? key,
    required this.bus,
  }) : super(key: key);

  @override
  State<SeatSelectionScreen> createState() => _SeatSelectionScreenState();
}

class _SeatSelectionScreenState extends State<SeatSelectionScreen> {
  List<Seat> _seats = [];
  int _selectedCount = 0;

  @override
  void initState() {
    super.initState();
    _initializeSeats();
  }

  void _initializeSeats() {
    final totalSeats = widget.bus.totalSeats;
    final bookedSeats = totalSeats - widget.bus.availableSeats;
    
    _seats = List.generate(totalSeats, (index) {
      final seatNumber = (index + 1).toString().padLeft(2, '0');
      final isBooked = index < bookedSeats;
      final column = index % 4;
      
      return Seat(
        number: seatNumber,
        status: isBooked ? SeatStatus.booked : SeatStatus.available,
        isWindow: column == 0 || column == 3,
        isAisle: column == 1 || column == 2,
      );
    });
  }

  void _toggleSeat(int index) {
    if (_seats[index].status == SeatStatus.booked) return;

    setState(() {
      if (_seats[index].status == SeatStatus.selected) {
        _seats[index] = _seats[index].copyWith(status: SeatStatus.available);
        _selectedCount--;
      } else {
        _seats[index] = _seats[index].copyWith(status: SeatStatus.selected);
        _selectedCount++;
      }
    });
  }

  double get _totalPrice => _selectedCount * widget.bus.price;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final mediaQuery = MediaQuery.of(context);

    return Scaffold(
      appBar: AppBar(
        title: const Text('Select Seats'),
      ),
      body: SafeArea(
        child: Column(
          children: [
            Expanded(
              child: ResponsiveWrapper(
                maxWidth: 600,
                child: SingleChildScrollView(
                  padding: ResponsiveBreakpoints.getScreenPadding(context),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      // Trip info
                      PaperContainer(
                        padding: const EdgeInsets.all(16),
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Row(
                              mainAxisAlignment: MainAxisAlignment.spaceBetween,
                              children: [
                                Column(
                                  crossAxisAlignment: CrossAxisAlignment.start,
                                  children: [
                                    Text(
                                      widget.bus.operatorName,
                                      style: theme.textTheme.headlineSmall,
                                    ),
                                    Text(
                                      widget.bus.busType,
                                      style: theme.textTheme.bodySmall,
                                    ),
                                  ],
                                ),
                                Column(
                                  crossAxisAlignment: CrossAxisAlignment.end,
                                  children: [
                                    Text(
                                      '\$${widget.bus.price.toStringAsFixed(2)}',
                                      style: theme.textTheme.headlineSmall?.copyWith(
                                        fontWeight: FontWeight.w700,
                                        color: theme.colorScheme.primary,
                                      ),
                                    ),
                                    Text(
                                      'per seat',
                                      style: theme.textTheme.bodySmall,
                                    ),
                                  ],
                                ),
                              ],
                            ),
                            const SizedBox(height: 12),
                            const PaperDivider(),
                            const SizedBox(height: 12),
                            Row(
                              children: [
                                Expanded(
                                  child: _buildInfoItem(
                                    icon: Icons.location_on,
                                    label: '${widget.bus.from} → ${widget.bus.to}',
                                  ),
                                ),
                              ],
                            ),
                            const SizedBox(height: 8),
                            Row(
                              children: [
                                Expanded(
                                  child: _buildInfoItem(
                                    icon: Icons.access_time,
                                    label: DateFormat('HH:mm').format(widget.bus.departureTime),
                                  ),
                                ),
                                Expanded(
                                  child: _buildInfoItem(
                                    icon: Icons.timer_outlined,
                                    label: widget.bus.duration,
                                  ),
                                ),
                              ],
                            ),
                          ],
                        ),
                      ),

                      const SizedBox(height: 24),

                      // Legend
                      Text(
                        'Select Your Seats',
                        style: theme.textTheme.headlineSmall,
                      ),
                      const SizedBox(height: 12),
                      Row(
                        mainAxisAlignment: MainAxisAlignment.spaceAround,
                        children: [
                          _buildLegendItem('Available', SeatStatus.available),
                          _buildLegendItem('Selected', SeatStatus.selected),
                          _buildLegendItem('Booked', SeatStatus.booked),
                        ],
                      ),

                      const SizedBox(height: 24),

                      // Seat layout
                      PaperContainer(
                        padding: const EdgeInsets.all(16),
                        child: Column(
                          children: [
                            // Driver section
                            Row(
                              children: [
                                const Spacer(),
                                Container(
                                  padding: const EdgeInsets.symmetric(
                                    horizontal: 12,
                                    vertical: 6,
                                  ),
                                  decoration: BoxDecoration(
                                    color: theme.colorScheme.primary.withValues(alpha: 0.1),
                                    borderRadius: BorderRadius.circular(4),
                                  ),
                                  child: Row(
                                    mainAxisSize: MainAxisSize.min,
                                    children: [
                                      Icon(
                                        Icons.airline_seat_recline_extra,
                                        size: 16,
                                        color: theme.colorScheme.primary,
                                      ),
                                      const SizedBox(width: 4),
                                      Text(
                                        'Driver',
                                        style: theme.textTheme.bodySmall,
                                      ),
                                    ],
                                  ),
                                ),
                              ],
                            ),
                            const SizedBox(height: 16),

                            // Seat grid
                            _buildSeatGrid(),

                            const SizedBox(height: 16),
                          ],
                        ),
                      ),

                      SizedBox(height: mediaQuery.padding.bottom + 100),
                    ],
                  ),
                ),
              ),
            ),

            // Bottom action bar
            Container(
              padding: const EdgeInsets.only(
                left: 16,
                right: 16,
                top: 16,
                bottom: 16,
              ),
              decoration: BoxDecoration(
                color: theme.cardTheme.color,
                border: Border(
                  top: BorderSide(
                    color: theme.dividerTheme.color ?? Colors.grey,
                    width: 1,
                  ),
                ),
                boxShadow: [
                  BoxShadow(
                    color: Colors.black.withValues(
                      alpha: theme.brightness == Brightness.dark ? 0.3 : 0.1,
                    ),
                    blurRadius: 8,
                    offset: const Offset(0, -2),
                  ),
                ],
              ),
              child: SafeArea(
                top: false,
                child: ResponsiveWrapper(
                maxWidth: 600,
                child: Row(
                  children: [
                    Expanded(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        mainAxisSize: MainAxisSize.min,
                        children: [
                          Text(
                            _selectedCount > 0
                                ? '$_selectedCount seat${_selectedCount > 1 ? 's' : ''} selected'
                                : 'No seats selected',
                            style: theme.textTheme.bodyMedium,
                          ),
                          if (_selectedCount > 0)
                            Text(
                              '\$${_totalPrice.toStringAsFixed(2)}',
                              style: theme.textTheme.headlineMedium?.copyWith(
                                fontWeight: FontWeight.w700,
                                color: theme.colorScheme.primary,
                              ),
                            ),
                        ],
                      ),
                    ),
                    const SizedBox(width: 16),
                    PaperButton(
                      text: 'Continue to Payment',
                      type: PaperButtonType.primary,
                      icon: Icons.arrow_forward,
                      onPressed: _selectedCount > 0
                          ? () {
                              final selectedSeats = _seats
                                  .where((seat) => seat.status == SeatStatus.selected)
                                  .map((seat) => seat.number)
                                  .toList();
                              
                              // Navigate to payment screen
                              Navigator.of(context).push(
                                MaterialPageRoute(
                                  builder: (context) => PaymentScreen(
                                    bus: widget.bus,
                                    selectedSeats: selectedSeats,
                                    totalAmount: _totalPrice,
                                  ),
                                ),
                              );
                            }
                          : null,
                    ),
                  ],
                ),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildSeatGrid() {
    final rows = (widget.bus.totalSeats / 4).ceil();

    return Column(
      children: List.generate(rows, (rowIndex) {
        final startIndex = rowIndex * 4;
        final endIndex = (startIndex + 4).clamp(0, widget.bus.totalSeats);
        
        return Padding(
          padding: const EdgeInsets.only(bottom: 12),
          child: Row(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              // Left seats (2 seats)
              _buildSeat(startIndex),
              const SizedBox(width: 8),
              if (startIndex + 1 < endIndex) _buildSeat(startIndex + 1),
              
              // Aisle
              const SizedBox(width: 24),
              
              // Right seats (2 seats)
              if (startIndex + 2 < endIndex) _buildSeat(startIndex + 2),
              const SizedBox(width: 8),
              if (startIndex + 3 < endIndex) _buildSeat(startIndex + 3),
            ],
          ),
        );
      }),
    );
  }

  Widget _buildSeat(int index) {
    if (index >= _seats.length) {
      return const SizedBox(width: 48, height: 48);
    }

    final seat = _seats[index];
    final theme = Theme.of(context);
    
    Color backgroundColor;
    Color borderColor;
    Color iconColor;

    switch (seat.status) {
      case SeatStatus.available:
        backgroundColor = theme.cardTheme.color ?? Colors.white;
        borderColor = theme.dividerTheme.color ?? Colors.grey;
        iconColor = theme.colorScheme.onSurface.withValues(alpha: 0.5);
        break;
      case SeatStatus.selected:
        backgroundColor = theme.colorScheme.primary;
        borderColor = theme.colorScheme.primary;
        iconColor = theme.colorScheme.onPrimary;
        break;
      case SeatStatus.booked:
        backgroundColor = theme.colorScheme.onSurface.withValues(alpha: 0.1);
        borderColor = theme.colorScheme.onSurface.withValues(alpha: 0.2);
        iconColor = theme.colorScheme.onSurface.withValues(alpha: 0.3);
        break;
    }

    return GestureDetector(
      onTap: () => _toggleSeat(index),
      child: Container(
        width: 48,
        height: 48,
        decoration: BoxDecoration(
          color: backgroundColor,
          border: Border.all(color: borderColor, width: 1.5),
          borderRadius: BorderRadius.circular(8),
        ),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Icon(
              Icons.event_seat,
              size: 20,
              color: iconColor,
            ),
            Text(
              seat.number,
              style: TextStyle(
                fontSize: 10,
                fontWeight: FontWeight.w600,
                color: iconColor,
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildLegendItem(String label, SeatStatus status) {
    final theme = Theme.of(context);
    
    Color color;
    switch (status) {
      case SeatStatus.available:
        color = theme.colorScheme.onSurface.withValues(alpha: 0.5);
        break;
      case SeatStatus.selected:
        color = theme.colorScheme.primary;
        break;
      case SeatStatus.booked:
        color = theme.colorScheme.onSurface.withValues(alpha: 0.3);
        break;
    }

    return Row(
      mainAxisSize: MainAxisSize.min,
      children: [
        Container(
          width: 16,
          height: 16,
          decoration: BoxDecoration(
            color: status == SeatStatus.available
                ? theme.cardTheme.color
                : (status == SeatStatus.selected
                    ? theme.colorScheme.primary
                    : theme.colorScheme.onSurface.withValues(alpha: 0.1)),
            border: Border.all(
              color: status == SeatStatus.available
                  ? theme.dividerTheme.color ?? Colors.grey
                  : color,
              width: 1.5,
            ),
            borderRadius: BorderRadius.circular(4),
          ),
        ),
        const SizedBox(width: 6),
        Text(
          label,
          style: theme.textTheme.bodySmall,
        ),
      ],
    );
  }

  Widget _buildInfoItem({required IconData icon, required String label}) {
    final theme = Theme.of(context);
    
    return Row(
      mainAxisSize: MainAxisSize.min,
      children: [
        Icon(
          icon,
          size: 16,
          color: theme.colorScheme.onSurface.withValues(alpha: 0.6),
        ),
        const SizedBox(width: 6),
        Expanded(
          child: Text(
            label,
            style: theme.textTheme.bodySmall,
            overflow: TextOverflow.ellipsis,
          ),
        ),
      ],
    );
  }
}

