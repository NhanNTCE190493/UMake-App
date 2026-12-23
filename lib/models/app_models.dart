class CommentModel {
  final String id;
  final String authorName;
  final String authorAvatar;
  final String content;
  final String timeAgo;
  int likesCount;
  bool isLiked;

  CommentModel({
    required this.id,
    required this.authorName,
    required this.authorAvatar,
    required this.content,
    required this.timeAgo,
    this.likesCount = 0,
    this.isLiked = false,
  });
}

class ServiceModel {
  final String id;
  final String salonId;
  String name;
  double price;
  int durationMinutes;
  String category;
  String description;

  ServiceModel({
    required this.id,
    required this.salonId,
    required this.name,
    required this.price,
    required this.durationMinutes,
    required this.category,
    this.description = '',
  });

  String get formattedPrice {
    final formatted = price.toInt().toString().replaceAllMapped(
      RegExp(r'(\d{1,3})(?=(\d{3})+(?!\d))'),
      (Match m) => '${m[1]}.',
    );
    return '$formattedđ';
  }

  ServiceModel copyWith({
    String? id,
    String? salonId,
    String? name,
    double? price,
    int? durationMinutes,
    String? category,
    String? description,
  }) {
    return ServiceModel(
      id: id ?? this.id,
      salonId: salonId ?? this.salonId,
      name: name ?? this.name,
      price: price ?? this.price,
      durationMinutes: durationMinutes ?? this.durationMinutes,
      category: category ?? this.category,
      description: description ?? this.description,
    );
  }
}

class SalonModel {
  final String id;
  final String name;
  final String address;
  final double rating;
  final int reviewCount;
  final String avatarUrl;
  final String coverUrl;
  final String phone;
  List<ServiceModel> services;

  SalonModel({
    required this.id,
    required this.name,
    required this.address,
    required this.rating,
    required this.reviewCount,
    required this.avatarUrl,
    required this.coverUrl,
    required this.phone,
    required this.services,
  });
}

class PostModel {
  final String id;
  final String authorName;
  final String authorAvatar;
  final String authorRole;
  bool isFollowed;
  final String category;
  final String imageUrl;
  final String caption;
  int likesCount;
  int commentsCount;
  int sharesCount;
  final String timeAgo;
  final ServiceModel? taggedService;
  final String? salonName;
  List<CommentModel> comments;

  PostModel({
    required this.id,
    required this.authorName,
    required this.authorAvatar,
    required this.authorRole,
    this.isFollowed = false,
    required this.category,
    required this.imageUrl,
    required this.caption,
    required this.likesCount,
    required this.commentsCount,
    required this.sharesCount,
    required this.timeAgo,
    this.taggedService,
    this.salonName,
    required this.comments,
  });
}

class BookingModel {
  final String id;
  final String salonId;
  final String salonName;
  final String salonAddress;
  final ServiceModel service;
  DateTime bookingDate;
  String bookingTime;
  final String customerName;
  final String customerPhone;
  String status; // 'Chờ xác nhận' | 'Đã xác nhận' | 'Hoàn thành'
  final String paymentMethod;
  final String note;
  final DateTime createdAt;

  BookingModel({
    required this.id,
    required this.salonId,
    required this.salonName,
    required this.salonAddress,
    required this.service,
    required this.bookingDate,
    required this.bookingTime,
    required this.customerName,
    required this.customerPhone,
    required this.status,
    required this.paymentMethod,
    this.note = '',
    required this.createdAt,
  });

  String get formattedDate {
    return '${bookingDate.day.toString().padLeft(2, '0')}/${bookingDate.month.toString().padLeft(2, '0')}/${bookingDate.year}';
  }
}
