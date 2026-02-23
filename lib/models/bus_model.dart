class BusRoute {
  final String id;
  final String operatorName;
  final String busNumber;
  final String from;
  final String to;
  final DateTime departureTime;
  final DateTime arrivalTime;
  final String duration;
  final double price;
  final int availableSeats;
  final double rating;
  final List<String> amenities;
  final String busType;
  final List<String> images;
  final String description;
  final int totalSeats;
  final List<String> policies;

  BusRoute({
    required this.id,
    required this.operatorName,
    required this.busNumber,
    required this.from,
    required this.to,
    required this.departureTime,
    required this.arrivalTime,
    required this.duration,
    required this.price,
    required this.availableSeats,
    required this.rating,
    required this.amenities,
    required this.busType,
    this.images = const [],
    this.description = '',
    this.totalSeats = 40,
    this.policies = const [],
  });

  // Mock data for demonstration
  static List<BusRoute> getMockResults() {
    final now = DateTime.now();
    return [
      BusRoute(
        id: '1',
        operatorName: 'Express Lines',
        busNumber: 'EX-2301',
        from: 'New York',
        to: 'Boston',
        departureTime: now.add(const Duration(hours: 2)),
        arrivalTime: now.add(const Duration(hours: 6, minutes: 30)),
        duration: '4h 30m',
        price: 25.00,
        availableSeats: 12,
        rating: 4.5,
        amenities: ['WiFi', 'AC', 'USB Charging', 'Reclining Seats'],
        busType: 'Sleeper',
        images: [
          'https://images.unsplash.com/photo-1544620347-c4fd4a3d5957?w=800',
          'https://images.unsplash.com/photo-1570125909232-eb263c188f7e?w=800',
          'https://images.unsplash.com/photo-1583255233560-e6761ab19825?w=800',
        ],
        description: 'Premium sleeper bus with comfortable berths and excellent amenities for a relaxing journey.',
        totalSeats: 40,
        policies: [
          'Passengers must carry valid ID proof',
          'Check-in 30 minutes before departure',
          'No refund for no-show',
          'Partial refund available 24 hours before departure',
        ],
      ),
      BusRoute(
        id: '2',
        operatorName: 'Comfort Travel',
        busNumber: 'CT-1205',
        from: 'New York',
        to: 'Boston',
        departureTime: now.add(const Duration(hours: 4)),
        arrivalTime: now.add(const Duration(hours: 9)),
        duration: '5h 00m',
        price: 20.00,
        availableSeats: 8,
        rating: 4.2,
        amenities: ['WiFi', 'AC', 'Water Bottle'],
        busType: 'Semi-Sleeper',
        images: [
          'https://images.unsplash.com/photo-1544620347-c4fd4a3d5957?w=800',
        ],
        description: 'Comfortable semi-sleeper bus perfect for medium distance travel.',
        totalSeats: 35,
        policies: [
          'Valid ID required',
          'Check-in 20 minutes before',
        ],
      ),
      BusRoute(
        id: '3',
        operatorName: 'Budget Bus Co.',
        busNumber: 'BB-5678',
        from: 'New York',
        to: 'Boston',
        departureTime: now.add(const Duration(hours: 6)),
        arrivalTime: now.add(const Duration(hours: 11, minutes: 15)),
        duration: '5h 15m',
        price: 18.00,
        availableSeats: 20,
        rating: 3.8,
        amenities: ['AC', 'Reading Light'],
        busType: 'Seater',
        images: [
          'https://images.unsplash.com/photo-1570125909232-eb263c188f7e?w=800',
        ],
        description: 'Budget-friendly seater bus with basic amenities.',
        totalSeats: 45,
        policies: [
          'ID proof required',
          'Check-in 15 minutes before',
        ],
      ),
      BusRoute(
        id: '4',
        operatorName: 'Luxury Express',
        busNumber: 'LX-9012',
        from: 'New York',
        to: 'Boston',
        departureTime: now.add(const Duration(hours: 8)),
        arrivalTime: now.add(const Duration(hours: 12)),
        duration: '4h 00m',
        price: 35.00,
        availableSeats: 6,
        rating: 4.8,
        amenities: ['WiFi', 'AC', 'USB Charging', 'Reclining Seats', 'Snacks', 'Blanket'],
        busType: 'Luxury Sleeper',
        images: [
          'https://images.unsplash.com/photo-1583255233560-e6761ab19825?w=800',
          'https://images.unsplash.com/photo-1544620347-c4fd4a3d5957?w=800',
        ],
        description: 'Luxury sleeper bus with premium amenities and extra comfort for long journeys.',
        totalSeats: 32,
        policies: [
          'Government ID mandatory',
          'Check-in 45 minutes before departure',
          'Premium refund policy available',
        ],
      ),
    ];
  }
}

