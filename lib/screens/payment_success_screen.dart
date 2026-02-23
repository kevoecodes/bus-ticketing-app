import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:intl/intl.dart';
import '../models/booking_model.dart';
import '../providers/booking_provider.dart';
import '../widgets/paper_components.dart';
import '../widgets/paper_button.dart';
import '../utils/responsive_wrapper.dart';
import 'main_screen.dart';

class PaymentSuccessScreen extends StatefulWidget {
  final Booking booking;

  const PaymentSuccessScreen({
    Key? key,
    required this.booking,
  }) : super(key: key);

  @override
  State<PaymentSuccessScreen> createState() => _PaymentSuccessScreenState();
}

class _PaymentSuccessScreenState extends State<PaymentSuccessScreen>
    with SingleTickerProviderStateMixin {
  late AnimationController _controller;
  late Animation<double> _scaleAnimation;

  @override
  void initState() {
    super.initState();
    
    // Add booking to provider
    WidgetsBinding.instance.addPostFrameCallback((_) {
      context.read<BookingProvider>().addBooking(widget.booking);
    });

    _controller = AnimationController(
      duration: const Duration(milliseconds: 600),
      vsync: this,
    );

    _scaleAnimation = CurvedAnimation(
      parent: _controller,
      curve: Curves.elasticOut,
    );

    _controller.forward();
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final mediaQuery = MediaQuery.of(context);
    final dateFormat = DateFormat('EEE, MMM d, yyyy');
    final timeFormat = DateFormat('HH:mm');

    return Scaffold(
      appBar: AppBar(
        title: const Text('Booking Confirmed'),
        automaticallyImplyLeading: false,
      ),
      body: SafeArea(
        child: ResponsiveWrapper(
          maxWidth: 600,
          child: SingleChildScrollView(
            padding: ResponsiveBreakpoints.getScreenPadding(context),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: [
                const SizedBox(height: 24),

                // Success animation
                ScaleTransition(
                  scale: _scaleAnimation,
                  child: Container(
                    padding: const EdgeInsets.all(24),
                    decoration: BoxDecoration(
                      color: Colors.green.withValues(alpha: 0.1),
                      shape: BoxShape.circle,
                    ),
                    child: Icon(
                      Icons.check_circle,
                      size: 80,
                      color: Colors.green,
                    ),
                  ),
                ),

                const SizedBox(height: 24),

                Text(
                  'Booking Successful!',
                  style: theme.textTheme.headlineLarge?.copyWith(
                    fontWeight: FontWeight.w700,
                  ),
                  textAlign: TextAlign.center,
                ),

                const SizedBox(height: 8),

                Text(
                  'Your ticket has been booked successfully',
                  style: theme.textTheme.bodyMedium,
                  textAlign: TextAlign.center,
                ),

                const SizedBox(height: 32),

                // Booking Details
                PaperContainer(
                  padding: const EdgeInsets.all(20),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      // PNR
                      Center(
                        child: Column(
                          children: [
                            Text(
                              'PNR Number',
                              style: theme.textTheme.bodySmall,
                            ),
                            const SizedBox(height: 4),
                            Text(
                              widget.booking.pnr,
                              style: theme.textTheme.headlineMedium?.copyWith(
                                fontWeight: FontWeight.w700,
                                fontFamily: 'Courier',
                                letterSpacing: 2,
                              ),
                            ),
                          ],
                        ),
                      ),

                      const SizedBox(height: 20),
                      const PaperDivider(),
                      const SizedBox(height: 20),

                      // Journey details
                      _buildDetailRow(
                        icon: Icons.person,
                        label: 'Passenger',
                        value: widget.booking.passengerName,
                      ),
                      const SizedBox(height: 12),
                      _buildDetailRow(
                        icon: Icons.directions_bus,
                        label: 'Bus Operator',
                        value: widget.booking.busRoute.operatorName,
                      ),
                      const SizedBox(height: 12),
                      _buildDetailRow(
                        icon: Icons.route,
                        label: 'Route',
                        value: '${widget.booking.busRoute.from} → ${widget.booking.busRoute.to}',
                      ),
                      const SizedBox(height: 12),
                      _buildDetailRow(
                        icon: Icons.calendar_today,
                        label: 'Date',
                        value: dateFormat.format(widget.booking.busRoute.departureTime),
                      ),
                      const SizedBox(height: 12),
                      _buildDetailRow(
                        icon: Icons.access_time,
                        label: 'Departure Time',
                        value: timeFormat.format(widget.booking.busRoute.departureTime),
                      ),
                      const SizedBox(height: 12),
                      _buildDetailRow(
                        icon: Icons.event_seat,
                        label: 'Seats',
                        value: widget.booking.seatNumbers.join(', '),
                      ),
                      const SizedBox(height: 12),
                      _buildDetailRow(
                        icon: Icons.payment,
                        label: 'Payment Method',
                        value: widget.booking.paymentMethodText,
                      ),

                      const SizedBox(height: 20),
                      const PaperDivider(),
                      const SizedBox(height: 20),

                      // Total amount
                      Row(
                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        children: [
                          Text(
                            'Total Paid',
                            style: theme.textTheme.headlineSmall,
                          ),
                          Text(
                            '\$${widget.booking.totalAmount.toStringAsFixed(2)}',
                            style: theme.textTheme.headlineMedium?.copyWith(
                              fontWeight: FontWeight.w700,
                              color: theme.colorScheme.primary,
                            ),
                          ),
                        ],
                      ),
                    ],
                  ),
                ),

                const SizedBox(height: 24),

                // Important info
                PaperContainer(
                  padding: const EdgeInsets.all(16),
                  backgroundColor: Colors.blue.withValues(alpha: 0.1),
                  child: Row(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Icon(
                        Icons.info_outline,
                        color: Colors.blue,
                        size: 20,
                      ),
                      const SizedBox(width: 12),
                      Expanded(
                        child: Text(
                          'A confirmation email has been sent to ${widget.booking.passengerEmail}. Please arrive 30 minutes before departure.',
                          style: theme.textTheme.bodySmall?.copyWith(
                            color: theme.colorScheme.onSurface,
                          ),
                        ),
                      ),
                    ],
                  ),
                ),

                const SizedBox(height: 24),

                // Action buttons
                PaperButton(
                  text: 'View My Tickets',
                  type: PaperButtonType.primary,
                  icon: Icons.confirmation_number,
                  width: double.infinity,
                  onPressed: () {
                    Navigator.of(context).pushAndRemoveUntil(
                      MaterialPageRoute(
                        builder: (context) => const MainScreen(initialTab: 1),
                      ),
                      (route) => false,
                    );
                  },
                ),

                const SizedBox(height: 12),

                PaperButton(
                  text: 'Back to Home',
                  type: PaperButtonType.outline,
                  icon: Icons.home,
                  width: double.infinity,
                  onPressed: () {
                    Navigator.of(context).pushAndRemoveUntil(
                      MaterialPageRoute(
                        builder: (context) => const MainScreen(),
                      ),
                      (route) => false,
                    );
                  },
                ),

                SizedBox(height: mediaQuery.padding.bottom + 16),
              ],
            ),
          ),
        ),
      ),
    );
  }

  Widget _buildDetailRow({
    required IconData icon,
    required String label,
    required String value,
  }) {
    final theme = Theme.of(context);
    
    return Row(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Icon(
          icon,
          size: 20,
          color: theme.colorScheme.onSurface.withValues(alpha: 0.6),
        ),
        const SizedBox(width: 12),
        Expanded(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                label,
                style: theme.textTheme.bodySmall,
              ),
              const SizedBox(height: 2),
              Text(
                value,
                style: theme.textTheme.bodyLarge?.copyWith(
                  fontWeight: FontWeight.w600,
                ),
              ),
            ],
          ),
        ),
      ],
    );
  }
}




