class Booking {
  final String id;
  final String name;
  final DateTime date;
  final String time;
  final String description;
  final String userId;
  final String namaLengkap;
  final String nomorTelepon;
  final String email;
  final DateTime createdAt;

  Booking({
    required this.id,
    required this.name,
    required this.date,
    required this.time,
    required this.description,
    required this.userId,
    this.namaLengkap = '',
    this.nomorTelepon = '',
    this.email = '',
    DateTime? createdAt,
  }) : createdAt = createdAt ?? DateTime.now();

  Map<String, dynamic> toMap() {
    return {
      'id': id,
      'bookingName': name,
      'date': date.toIso8601String(),
      'time': time,
      'description': description,
      'userId': userId,
      'namaLengkap': namaLengkap,
      'nomorTelepon': nomorTelepon,
      'email': email,
      'createdAt': createdAt.toIso8601String(),
    };
  }

  factory Booking.fromMap(Map<String, dynamic> map) {
    return Booking(
      id: map['id'] ?? '',
      name: map['bookingName'] ?? map['name'] ?? '',
      date: DateTime.parse(map['date']),
      time: map['time'],
      description: map['description'],
      userId: map['userId'],
      namaLengkap: map['namaLengkap'] ?? '',
      nomorTelepon: map['nomorTelepon'] ?? '',
      email: map['email'] ?? '',
      createdAt: map['createdAt'] != null ? DateTime.parse(map['createdAt']) : DateTime.now(),
    );
  }
}
