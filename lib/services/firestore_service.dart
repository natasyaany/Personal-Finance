import 'package:cloud_firestore/cloud_firestore.dart';
import '../models/booking.dart';

class FirestoreService {
  final FirebaseFirestore _db = FirebaseFirestore.instance;

  // Add a booking
  Future<String> addBooking(Booking booking) async {
    final docRef = await _db.collection('bookings').add(booking.toMap());
    return docRef.id; // Return the auto-generated ID
  }

  // Get bookings for a user
  Stream<List<Booking>> getBookings(String userId) {
    return _db
        .collection('bookings')
        .where('userId', isEqualTo: userId)
        .snapshots()
        .map((snapshot) => snapshot.docs
            .map((doc) => Booking.fromMap({...doc.data(), 'id': doc.id}))
            .toList());
  }

  // Update a booking
  Future<void> updateBooking(Booking booking) async {
    await _db.collection('bookings').doc(booking.id).update(booking.toMap());
  }

  // Delete a booking
  Future<void> deleteBooking(String bookingId) async {
    await _db.collection('bookings').doc(bookingId).delete();
  }

  // Save user profile data
  Future<void> saveUserProfile(String userId, Map<String, dynamic> userData) async {
    await _db.collection('users').doc(userId).set({
      ...userData,
      'createdAt': FieldValue.serverTimestamp(),
    });
  }

  // Get user profile data
  Future<Map<String, dynamic>?> getUserProfile(String userId) async {
    final doc = await _db.collection('users').doc(userId).get();
    return doc.data();
  }
}
