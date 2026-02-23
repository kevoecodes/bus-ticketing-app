import 'package:flutter/material.dart';
import 'package:intl/intl.dart';
import '../models/bus_model.dart';
import '../models/booking_model.dart';
import '../widgets/paper_components.dart';
import '../widgets/paper_button.dart';
import '../widgets/paper_input.dart';
import '../utils/responsive_wrapper.dart';
import 'payment_success_screen.dart';

class PaymentScreen extends StatefulWidget {
  final BusRoute bus;
  final List<String> selectedSeats;
  final double totalAmount;

  const PaymentScreen({
    Key? key,
    required this.bus,
    required this.selectedSeats,
    required this.totalAmount,
  }) : super(key: key);

  @override
  State<PaymentScreen> createState() => _PaymentScreenState();
}

class _PaymentScreenState extends State<PaymentScreen> {
  PaymentMethod _selectedPaymentMethod = PaymentMethod.creditCard;
  final _formKey = GlobalKey<FormState>();
  final _nameController = TextEditingController(text: 'John Doe');
  final _emailController = TextEditingController(text: 'john@example.com');
  final _phoneController = TextEditingController(text: '+1 234 567 8900');
  final _cardNumberController = TextEditingController();
  final _expiryController = TextEditingController();
  final _cvvController = TextEditingController();
  bool _isProcessing = false;

  @override
  void dispose() {
    _nameController.dispose();
    _emailController.dispose();
    _phoneController.dispose();
    _cardNumberController.dispose();
    _expiryController.dispose();
    _cvvController.dispose();
    super.dispose();
  }

  Future<void> _processPayment() async {
    if (!_formKey.currentState!.validate()) return;

    setState(() => _isProcessing = true);

    // Simulate payment processing
    await Future.delayed(const Duration(seconds: 2));

    if (mounted) {
      setState(() => _isProcessing = false);

      // Create booking
      final booking = Booking(
        id: DateTime.now().millisecondsSinceEpoch.toString(),
        busRoute: widget.bus,
        seatNumbers: widget.selectedSeats,
        bookingDate: DateTime.now(),
        totalAmount: widget.totalAmount,
        status: BookingStatus.confirmed,
        paymentMethod: _selectedPaymentMethod,
        passengerName: _nameController.text,
        passengerEmail: _emailController.text,
        passengerPhone: _phoneController.text,
        pnr: _generatePNR(),
      );

      // Navigate to success screen
      Navigator.of(context).pushReplacement(
        MaterialPageRoute(
          builder: (context) => PaymentSuccessScreen(booking: booking),
        ),
      );
    }
  }

  String _generatePNR() {
    return 'PNR${DateTime.now().millisecondsSinceEpoch.toString().substring(7)}';
  }

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final mediaQuery = MediaQuery.of(context);
    final timeFormat = DateFormat('HH:mm');

    return Scaffold(
      appBar: AppBar(
        title: const Text('Payment'),
      ),
      body: SafeArea(
        child: Column(
          children: [
            Expanded(
              child: ResponsiveWrapper(
                maxWidth: 600,
                child: SingleChildScrollView(
                  padding: ResponsiveBreakpoints.getScreenPadding(context),
                  child: Form(
                    key: _formKey,
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        // Booking Summary
                        PaperContainer(
                          padding: const EdgeInsets.all(16),
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Text(
                                'Booking Summary',
                                style: theme.textTheme.headlineSmall,
                              ),
                              const SizedBox(height: 16),
                              _buildSummaryRow(
                                'Route',
                                '${widget.bus.from} → ${widget.bus.to}',
                              ),
                              const SizedBox(height: 8),
                              _buildSummaryRow(
                                'Departure',
                                timeFormat.format(widget.bus.departureTime),
                              ),
                              const SizedBox(height: 8),
                              _buildSummaryRow(
                                'Bus',
                                '${widget.bus.operatorName} (${widget.bus.busNumber})',
                              ),
                              const SizedBox(height: 8),
                              _buildSummaryRow(
                                'Seats',
                                widget.selectedSeats.join(', '),
                              ),
                              const SizedBox(height: 12),
                              const PaperDivider(),
                              const SizedBox(height: 12),
                              _buildSummaryRow(
                                'Total Amount',
                                '\$${widget.totalAmount.toStringAsFixed(2)}',
                                isBold: true,
                              ),
                            ],
                          ),
                        ),

                        const SizedBox(height: 24),

                        // Passenger Details
                        Text(
                          'Passenger Details',
                          style: theme.textTheme.headlineSmall,
                        ),
                        const SizedBox(height: 12),
                        PaperContainer(
                          padding: const EdgeInsets.all(16),
                          child: Column(
                            children: [
                              PaperInput(
                                label: 'Full Name',
                                hint: 'Enter your full name',
                                controller: _nameController,
                                prefixIcon: Icons.person_outline,
                                validator: (value) {
                                  if (value?.isEmpty ?? true) {
                                    return 'Please enter your name';
                                  }
                                  return null;
                                },
                              ),
                              const SizedBox(height: 16),
                              PaperInput(
                                label: 'Email',
                                hint: 'Enter your email',
                                type: PaperInputType.email,
                                controller: _emailController,
                                prefixIcon: Icons.email_outlined,
                                validator: (value) {
                                  if (value?.isEmpty ?? true) {
                                    return 'Please enter your email';
                                  }
                                  return null;
                                },
                              ),
                              const SizedBox(height: 16),
                              PaperInput(
                                label: 'Phone Number',
                                hint: 'Enter your phone number',
                                type: PaperInputType.phone,
                                controller: _phoneController,
                                prefixIcon: Icons.phone_outlined,
                                validator: (value) {
                                  if (value?.isEmpty ?? true) {
                                    return 'Please enter your phone number';
                                  }
                                  return null;
                                },
                              ),
                            ],
                          ),
                        ),

                        const SizedBox(height: 24),

                        // Payment Method
                        Text(
                          'Payment Method',
                          style: theme.textTheme.headlineSmall,
                        ),
                        const SizedBox(height: 12),
                        PaperContainer(
                          padding: const EdgeInsets.all(16),
                          child: Column(
                            children: [
                              _buildPaymentOption(
                                PaymentMethod.creditCard,
                                Icons.credit_card,
                                'Credit Card',
                              ),
                              const SizedBox(height: 12),
                              _buildPaymentOption(
                                PaymentMethod.debitCard,
                                Icons.payment,
                                'Debit Card',
                              ),
                              const SizedBox(height: 12),
                              _buildPaymentOption(
                                PaymentMethod.paypal,
                                Icons.account_balance_wallet,
                                'PayPal',
                              ),
                              const SizedBox(height: 12),
                              _buildPaymentOption(
                                PaymentMethod.applePay,
                                Icons.apple,
                                'Apple Pay',
                              ),
                              const SizedBox(height: 12),
                              _buildPaymentOption(
                                PaymentMethod.googlePay,
                                Icons.account_balance,
                                'Google Pay',
                              ),
                            ],
                          ),
                        ),

                        const SizedBox(height: 24),

                        // Card Details (if card payment selected)
                        if (_selectedPaymentMethod == PaymentMethod.creditCard ||
                            _selectedPaymentMethod == PaymentMethod.debitCard) ...[
                          Text(
                            'Card Details',
                            style: theme.textTheme.headlineSmall,
                          ),
                          const SizedBox(height: 12),
                          PaperContainer(
                            padding: const EdgeInsets.all(16),
                            child: Column(
                              children: [
                                PaperInput(
                                  label: 'Card Number',
                                  hint: '1234 5678 9012 3456',
                                  controller: _cardNumberController,
                                  prefixIcon: Icons.credit_card,
                                  type: PaperInputType.number,
                                  maxLength: 16,
                                  validator: (value) {
                                    if (value?.isEmpty ?? true) {
                                      return 'Please enter card number';
                                    }
                                    if (value!.length < 16) {
                                      return 'Card number must be 16 digits';
                                    }
                                    return null;
                                  },
                                ),
                                const SizedBox(height: 16),
                                Row(
                                  children: [
                                    Expanded(
                                      child: PaperInput(
                                        label: 'Expiry (MM/YY)',
                                        hint: 'MM/YY',
                                        controller: _expiryController,
                                        prefixIcon: Icons.calendar_today,
                                        maxLength: 5,
                                        validator: (value) {
                                          if (value?.isEmpty ?? true) {
                                            return 'Required';
                                          }
                                          return null;
                                        },
                                      ),
                                    ),
                                    const SizedBox(width: 16),
                                    Expanded(
                                      child: PaperInput(
                                        label: 'CVV',
                                        hint: '123',
                                        controller: _cvvController,
                                        prefixIcon: Icons.lock_outline,
                                        type: PaperInputType.number,
                                        maxLength: 3,
                                        validator: (value) {
                                          if (value?.isEmpty ?? true) {
                                            return 'Required';
                                          }
                                          return null;
                                        },
                                      ),
                                    ),
                                  ],
                                ),
                              ],
                            ),
                          ),
                          const SizedBox(height: 24),
                        ],

                        SizedBox(height: mediaQuery.padding.bottom + 100),
                      ],
                    ),
                  ),
                ),
              ),
            ),

            // Bottom payment button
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
                child: PaperButton(
                  text: 'Pay \$${widget.totalAmount.toStringAsFixed(2)}',
                  type: PaperButtonType.primary,
                  icon: Icons.payment,
                  width: double.infinity,
                  onPressed: _isProcessing ? null : _processPayment,
                  isLoading: _isProcessing,
                ),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildSummaryRow(String label, String value, {bool isBold = false}) {
    final theme = Theme.of(context);
    
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        Text(
          label,
          style: theme.textTheme.bodyMedium,
        ),
        Flexible(
          child: Text(
            value,
            style: isBold
                ? theme.textTheme.bodyLarge?.copyWith(
                    fontWeight: FontWeight.w700,
                    color: theme.colorScheme.primary,
                  )
                : theme.textTheme.bodyMedium?.copyWith(
                    fontWeight: FontWeight.w600,
                  ),
            textAlign: TextAlign.right,
            overflow: TextOverflow.ellipsis,
          ),
        ),
      ],
    );
  }

  Widget _buildPaymentOption(PaymentMethod method, IconData icon, String label) {
    final theme = Theme.of(context);
    final isSelected = _selectedPaymentMethod == method;

    return GestureDetector(
      onTap: () {
        setState(() => _selectedPaymentMethod = method);
      },
      child: Container(
        padding: const EdgeInsets.all(16),
        decoration: BoxDecoration(
          color: isSelected
              ? theme.colorScheme.primary.withValues(alpha: 0.1)
              : Colors.transparent,
          border: Border.all(
            color: isSelected
                ? theme.colorScheme.primary
                : theme.dividerTheme.color ?? Colors.grey,
            width: isSelected ? 2 : 1,
          ),
          borderRadius: BorderRadius.circular(8),
        ),
        child: Row(
          children: [
            Icon(
              icon,
              color: isSelected
                  ? theme.colorScheme.primary
                  : theme.colorScheme.onSurface.withValues(alpha: 0.6),
            ),
            const SizedBox(width: 16),
            Expanded(
              child: Text(
                label,
                style: theme.textTheme.bodyLarge?.copyWith(
                  fontWeight: isSelected ? FontWeight.w600 : FontWeight.w400,
                ),
              ),
            ),
            if (isSelected)
              Icon(
                Icons.check_circle,
                color: theme.colorScheme.primary,
              ),
          ],
        ),
      ),
    );
  }
}


