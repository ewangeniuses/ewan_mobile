// booking_repository.dart
import 'package:ewan_mobile_app/data/models/booking_model.dart';

class BookingRepository {
  Future<List<BookingModel>> getBookings() async {
    // Example: API call
    await Future.delayed(const Duration(seconds: 1));
    return [
      BookingModel(id: 1, teacherId: 10, timeSlotId: 20, lessonType: 1),
    ];
  }

  Future<BookingModel> addBooking(BookingModel booking) async {
    
    print("Adding booking: ${booking.toJson()}");
    await Future.delayed(const Duration(seconds: 3));

    return booking; // Replace with response from API
  }

  Future<BookingModel> editBooking(BookingModel booking) async {
    await Future.delayed(const Duration(seconds: 1));
    return booking;
  }

  Future<void> cancelBooking(int bookingId) async {
    await Future.delayed(const Duration(seconds: 1));
  }
}
