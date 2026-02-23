import 'package:flutter/material.dart';
import '../models/booking_model.dart';

class BookingProvider with ChangeNotifier {
  final List<Booking> _bookings = [];

  List<Booking> get bookings => List.unmodifiable(_bookings);

  List<Booking> get upcomingBookings =>
      _bookings.where((b) => b.isUpcoming).toList()
        ..sort((a, b) => a.busRoute.departureTime.compareTo(b.busRoute.departureTime));

  List<Booking> get pastBookings =>
      _bookings.where((b) => b.isPast).toList()
        ..sort((a, b) => b.busRoute.departureTime.compareTo(a.busRoute.departureTime));

  List<Booking> get cancelledBookings =>
      _bookings.where((b) => b.isCancelled).toList()
        ..sort((a, b) => b.bookingDate.compareTo(a.bookingDate));

  void addBooking(Booking booking) {
    _bookings.add(booking);
    notifyListeners();
  }

  void cancelBooking(String bookingId) {
    final index = _bookings.indexWhere((b) => b.id == bookingId);
    if (index != -1) {
      final booking = _bookings[index];
      final updatedBooking = Booking(
        id: booking.id,
        busRoute: booking.busRoute,
        seatNumbers: booking.seatNumbers,
        bookingDate: booking.bookingDate,
        totalAmount: booking.totalAmount,
        status: BookingStatus.cancelled,
        paymentMethod: booking.paymentMethod,
        passengerName: booking.passengerName,
        passengerEmail: booking.passengerEmail,
        passengerPhone: booking.passengerPhone,
        pnr: booking.pnr,
      );
      _bookings[index] = updatedBooking;
      notifyListeners();
    }
  }

  Booking? getBookingById(String id) {
    try {
      return _bookings.firstWhere((b) => b.id == id);
    } catch (e) {
      return null;
    }
  }
}




