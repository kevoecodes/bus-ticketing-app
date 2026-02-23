import 'bus_model.dart';

enum BookingStatus {
  confirmed,
  pending,
  cancelled,
  completed,
}

enum PaymentMethod {
  creditCard,
  debitCard,
  paypal,
  applePay,
  googlePay,
}

class Booking {
  final String id;
  final BusRoute busRoute;
  final List<String> seatNumbers;
  final DateTime bookingDate;
  final double totalAmount;
  final BookingStatus status;
  final PaymentMethod paymentMethod;
  final String passengerName;
  final String passengerEmail;
  final String? passengerPhone;
  final String pnr; // Passenger Name Record

  Booking({
    required this.id,
    required this.busRoute,
    required this.seatNumbers,
    required this.bookingDate,
    required this.totalAmount,
    required this.status,
    required this.paymentMethod,
    required this.passengerName,
    required this.passengerEmail,
    this.passengerPhone,
    required this.pnr,
  });

  String get statusText {
    switch (status) {
      case BookingStatus.confirmed:
        return 'Confirmed';
      case BookingStatus.pending:
        return 'Pending';
      case BookingStatus.cancelled:
        return 'Cancelled';
      case BookingStatus.completed:
        return 'Completed';
    }
  }

  String get paymentMethodText {
    switch (paymentMethod) {
      case PaymentMethod.creditCard:
        return 'Credit Card';
      case PaymentMethod.debitCard:
        return 'Debit Card';
      case PaymentMethod.paypal:
        return 'PayPal';
      case PaymentMethod.applePay:
        return 'Apple Pay';
      case PaymentMethod.googlePay:
        return 'Google Pay';
    }
  }

  bool get isUpcoming {
    return busRoute.departureTime.isAfter(DateTime.now()) &&
        (status == BookingStatus.confirmed || status == BookingStatus.pending);
  }

  bool get isPast {
    return busRoute.departureTime.isBefore(DateTime.now()) ||
        status == BookingStatus.completed;
  }

  bool get isCancelled {
    return status == BookingStatus.cancelled;
  }
}




