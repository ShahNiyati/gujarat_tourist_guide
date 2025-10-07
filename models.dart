import 'dart:math';

class User {
  int? id;
  String name;
  String email;
  String password;
  String phone;
  DateTime createdAt;

  User({
    this.id,
    required this.name,
    required this.email,
    required this.password,
    required this.phone,
    DateTime? createdAt,
  }) : createdAt = createdAt ?? DateTime.now();

  Map<String, dynamic> toMap() {
    return {
      'id': id,
      'name': name,
      'email': email,
      'password': password,
      'phone': phone,
      'created_at': createdAt.millisecondsSinceEpoch,
    };
  }

  factory User.fromMap(Map<String, dynamic> map) {
    return User(
      id: map['id'],
      name: map['name'],
      email: map['email'],
      password: map['password'],
      phone: map['phone'],
      createdAt: DateTime.fromMillisecondsSinceEpoch(map['created_at']),
    );
  }
}

class TouristPlace {
  int? id;
  String name;
  String description;
  String location;
  String imagePath;
  double price;
  String category;

  TouristPlace({
    this.id,
    required this.name,
    required this.description,
    required this.location,
    required this.imagePath,
    required this.price,
    required this.category,
  });

  Map<String, dynamic> toMap() {
    return {
      'id': id,
      'name': name,
      'description': description,
      'location': location,
      'image_path': imagePath,
      'price': price,
      'category': category,
    };
  }

  factory TouristPlace.fromMap(Map<String, dynamic> map) {
    return TouristPlace(
      id: map['id'],
      name: map['name'],
      description: map['description'],
      location: map['location'],
      imagePath: map['image_path'],
      price: map['price'].toDouble(),
      category: map['category'],
    );
  }

  static List<TouristPlace> getDefaultPlaces() {
    return [
      TouristPlace(
        name: "Rani Ki Vav",
        description: "UNESCO World Heritage stepwell in Patan with intricate architecture",
        location: "Patan, Gujarat",
        imagePath: "assets/images/rani_ki_vav.jpg",
        price: 25.0,
        category: "Historical",
      ),
      TouristPlace(
        name: "Gir National Park",
        description: "Home to Asiatic lions and wildlife safari experiences",
        location: "Gir, Gujarat",
        imagePath: "assets/images/gir.jpg",
        price: 750.0,
        category: "Wildlife",
      ),
      TouristPlace(
        name: "Somnath Temple",
        description: "Sacred Jyotirlinga shrine on Arabian Sea shore",
        location: "Somnath, Gujarat",
        imagePath: "assets/images/somnath.jpg",
        price: 0.0,
        category: "Religious",
      ),
      TouristPlace(
        name: "Dwarka",
        description: "Ancient pilgrimage city associated with Lord Krishna",
        location: "Dwarka, Gujarat",
        imagePath: "assets/images/dwarka.jpg",
        price: 50.0,
        category: "Religious",
      ),
      TouristPlace(
        name: "Statue of Unity",
        description: "World's tallest statue with scenic views and activities",
        location: "Kevadia, Gujarat",
        imagePath: "assets/images/statue_of_unity.jpg",
        price: 150.0,
        category: "Monument",
      ),
    ];
  }
}

class Ticket {
  int? id;
  int userId;
  int placeId;
  String ticketNumber;
  String placeName;
  String visitorName;
  int numberOfVisitors;
  double totalPrice;
  DateTime visitDate;
  DateTime bookingDate;
  String status;

  Ticket({
    this.id,
    required this.userId,
    required this.placeId,
    String? ticketNumber,
    required this.placeName,
    required this.visitorName,
    required this.numberOfVisitors,
    required this.totalPrice,
    required this.visitDate,
    DateTime? bookingDate,
    this.status = 'booked',
  }) : 
    ticketNumber = ticketNumber ?? _generateTicketNumber(),
    bookingDate = bookingDate ?? DateTime.now();

  static String _generateTicketNumber() {
    final random = Random();
    final timestamp = DateTime.now().millisecondsSinceEpoch;
    final randomNum = random.nextInt(9999);
    return 'GT${timestamp.toString().substring(8)}$randomNum';
  }

  Map<String, dynamic> toMap() {
    return {
      'id': id,
      'user_id': userId,
      'place_id': placeId,
      'ticket_number': ticketNumber,
      'place_name': placeName,
      'visitor_name': visitorName,
      'number_of_visitors': numberOfVisitors,
      'total_price': totalPrice,
      'visit_date': visitDate.millisecondsSinceEpoch,
      'booking_date': bookingDate.millisecondsSinceEpoch,
      'status': status,
    };
  }

  factory Ticket.fromMap(Map<String, dynamic> map) {
    return Ticket(
      id: map['id'],
      userId: map['user_id'],
      placeId: map['place_id'],
      ticketNumber: map['ticket_number'],
      placeName: map['place_name'],
      visitorName: map['visitor_name'],
      numberOfVisitors: map['number_of_visitors'],
      totalPrice: map['total_price'].toDouble(),
      visitDate: DateTime.fromMillisecondsSinceEpoch(map['visit_date']),
      bookingDate: DateTime.fromMillisecondsSinceEpoch(map['booking_date']),
      status: map['status'],
    );
  }
}
