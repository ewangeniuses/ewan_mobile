
// booking_provider.dart
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:ewan_mobile_app/data/models/booking_model.dart';
import 'package:ewan_mobile_app/data/repositories/booking_repository.dart';

// Repository Provider
final bookingRepositoryProvider = Provider((ref) => BookingRepository());

// StateNotifier Provider
final bookingProvider =
    StateNotifierProvider<BookingNotifier, AsyncValue<List<BookingModel>>>(
  (ref) => BookingNotifier(ref.watch(bookingRepositoryProvider)),
);

class BookingNotifier extends StateNotifier<AsyncValue<List<BookingModel>>> {
  final BookingRepository _repository;

  BookingNotifier(this._repository) : super(const AsyncValue.data([])) {
    getBookings();
  }

  Future<void> getBookings() async {
    try {
      state = const AsyncValue.loading();
      final bookings = await _repository.getBookings();
      state = AsyncValue.data(bookings);
    } catch (e, st) {
      state = AsyncValue.error(e, st);
    }
  }

Future<void> addBooking(BookingModel booking) async {
  final previous = state; // store before loading

  // Set loading with previous
  state = const AsyncValue<List<BookingModel>>.loading().copyWithPrevious(previous);

  try {
    // get previous data safely
    final oldBookings = previous.value ?? [];

    // simulate API call (optional)
    await _repository.addBooking(booking);

    // add new booking
    final List<BookingModel> bookings = [...oldBookings, booking];

    // update state with data
    state = AsyncValue.data(bookings);
  } catch (error, st) {
    state = AsyncValue.error(error, st);
  }
}



  Future<void> editBooking(BookingModel booking) async {
    try {
      final previous = state.value ?? [];
      state = AsyncValue.loading();

      final updatedBooking = await _repository.editBooking(booking);
      final updatedList = previous
          .map((b) => b.id == booking.id ? updatedBooking : b)
          .toList();

      state = AsyncValue.data(updatedList);
    } catch (e, st) {
      state = AsyncValue.error(e, st);
    }
  }

  Future<void> cancelBooking(int bookingId) async {
    try {
      final previous = state.value ?? [];
      state = AsyncValue.loading();

      await _repository.cancelBooking(bookingId);
      final updatedList = previous.where((b) => b.id != bookingId).toList();

      state = AsyncValue.data(updatedList);
    } catch (e, st) {
      state = AsyncValue.error(e, st);
    }
  }
}
