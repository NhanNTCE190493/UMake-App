import 'package:flutter/material.dart';
import '../models/app_models.dart';

class UMakeAppState extends ChangeNotifier {
  // -------------------------------------------------------------
  // Role & Global Navigation State
  // -------------------------------------------------------------
  bool _isPartnerView = false;
  bool get isPartnerView => _isPartnerView;

  int _customerTabIndex = 0;
  int get customerTabIndex => _customerTabIndex;

  int _partnerTabIndex = 0;
  int get partnerTabIndex => _partnerTabIndex;

  void toggleRole() {
    _isPartnerView = !_isPartnerView;
    notifyListeners();
  }

  void setRole(bool isPartner) {
    _isPartnerView = isPartner;
    notifyListeners();
  }

  void setCustomerTabIndex(int index) {
    _customerTabIndex = index;
    notifyListeners();
  }

  void setPartnerTabIndex(int index) {
    _partnerTabIndex = index;
    notifyListeners();
  }

  // -------------------------------------------------------------
  // Customer Profile & Loyalty State
  // -------------------------------------------------------------
  String customerName = 'Nguyễn Thuỳ Tiên';
  String customerPhone = '0908 123 456';
  String customerAvatar =
      'https://images.unsplash.com/photo-1534528741775-53994a69daeb?w=300&auto=format&fit=crop&q=80';
  String customerBio =
      'Nail & Makeup addict. Yêu thích phong cách làm đẹp tối giản và tinh tế.';

  // Initial UPoints: exactly 80
  int _uPoints = 80;
  int get uPoints => _uPoints;

  void addUPoints(int points) {
    _uPoints += points;
    notifyListeners();
  }

  // Set of saved post IDs
  final Set<String> _savedPostIds = {'post_1', 'post_3'};
  Set<String> get savedPostIds => _savedPostIds;

  bool isPostSaved(String postId) => _savedPostIds.contains(postId);

  void toggleSavePost(String postId) {
    if (_savedPostIds.contains(postId)) {
      _savedPostIds.remove(postId);
    } else {
      _savedPostIds.add(postId);
    }
    notifyListeners();
  }

  // Set of liked post IDs
  final Set<String> _likedPostIds = {'post_2'};
  Set<String> get likedPostIds => _likedPostIds;

  bool isPostLiked(String postId) => _likedPostIds.contains(postId);

  void toggleLikePost(String postId) {
    final postIndex = _posts.indexWhere((p) => p.id == postId);
    if (postIndex != -1) {
      if (_likedPostIds.contains(postId)) {
        _likedPostIds.remove(postId);
        _posts[postIndex].likesCount--;
      } else {
        _likedPostIds.add(postId);
        _posts[postIndex].likesCount++;
      }
      notifyListeners();
    }
  }

  void addComment(String postId, String text) {
    if (text.trim().isEmpty) return;
    final postIndex = _posts.indexWhere((p) => p.id == postId);
    if (postIndex != -1) {
      final newComment = CommentModel(
        id: 'cmt_${DateTime.now().millisecondsSinceEpoch}',
        authorName: customerName,
        authorAvatar: customerAvatar,
        content: text.trim(),
        timeAgo: 'Vừa xong',
      );
      _posts[postIndex].comments.insert(0, newComment);
      _posts[postIndex].commentsCount++;
      notifyListeners();
    }
  }

  // -------------------------------------------------------------
  // Feed Filter & Search
  // -------------------------------------------------------------
  String _selectedCategory = 'Tất cả';
  String get selectedCategory => _selectedCategory;

  void setCategory(String category) {
    _selectedCategory = category;
    notifyListeners();
  }

  List<PostModel> get filteredPosts {
    if (_selectedCategory == 'Tất cả') {
      return _posts;
    }
    return _posts.where((p) => p.category == _selectedCategory).toList();
  }

  List<PostModel> get savedPosts {
    return _posts.where((p) => _savedPostIds.contains(p.id)).toList();
  }

  // -------------------------------------------------------------
  // Pre-populated Data: Salons & Services
  // -------------------------------------------------------------
  late final List<SalonModel> _salons = [
    SalonModel(
      id: 'salon_1',
      name: 'Aura Nails & Beauty Lab',
      address: '142 Huỳnh Thúc Kháng, P. Bến Nghé, Quận 1, TP.HCM',
      rating: 4.9,
      reviewCount: 186,
      avatarUrl:
          'https://images.unsplash.com/photo-1522337360788-8b13dee7a37e?w=200&auto=format&fit=crop&q=80',
      coverUrl:
          'https://images.unsplash.com/photo-1560066984-138dadb4c035?w=600&auto=format&fit=crop&q=80',
      phone: '0938 888 999',
      services: [
        ServiceModel(
          id: 'srv_1',
          salonId: 'salon_1',
          name: 'Đắp gel Ombre đính đá Swarovski',
          price: 200000,
          durationMinutes: 60,
          category: 'Nail',
          description:
              'Kỹ thuật ombre thạch Hàn Quốc phối đá cao cấp Swarovski chuẩn sáng lấp lánh.',
        ),
        ServiceModel(
          id: 'srv_2',
          salonId: 'salon_1',
          name: 'Sơn gel thạch phong cách Hàn Quốc',
          price: 150000,
          durationMinutes: 45,
          category: 'Nail',
          description:
              'Lớp sơn gel thạch tự nhiên bóng mịn kèm dưỡng móng collagen chuyên sâu.',
        ),
        ServiceModel(
          id: 'srv_3',
          salonId: 'salon_1',
          name: 'Nối móng úp Form nhọn phong cách Y2K',
          price: 280000,
          durationMinutes: 75,
          category: 'Nail',
          description:
              'Móng úp nhẹ bền 4-6 tuần, vẽ hoạ tiết metallic chrome và đính charm Y2K hot trend.',
        ),
      ],
    ),
    SalonModel(
      id: 'salon_2',
      name: "L'Amour Beauty & Makeup Studio",
      address: '88 Nguyễn Trãi, Phường 3, Quận 5, TP.HCM',
      rating: 4.8,
      reviewCount: 245,
      avatarUrl:
          'https://images.unsplash.com/photo-1512496015851-a90fb38ba796?w=200&auto=format&fit=crop&q=80',
      coverUrl:
          'https://images.unsplash.com/photo-1521590832167-7bcbfaa6381f?w=600&auto=format&fit=crop&q=80',
      phone: '0977 123 789',
      services: [
        ServiceModel(
          id: 'srv_4',
          salonId: 'salon_2',
          name: 'Makeup Douyin trong trẻo dự tiệc',
          price: 350000,
          durationMinutes: 60,
          category: 'Makeup',
          description:
              'Điểm nhấn mắt nhũ long lanh, má hồng kem baby và lớp nền mỏng nhẹ giữ màu 12h.',
        ),
        ServiceModel(
          id: 'srv_5',
          salonId: 'salon_2',
          name: 'Gội đầu dưỡng sinh thảo mộc 12 bước',
          price: 180000,
          durationMinutes: 50,
          category: 'Chăm sóc',
          description:
              'Thư giãn với nước gội bồ kết cô đặc, massage cổ vai gáy và đắp mặt nạ ngọc trai.',
        ),
        ServiceModel(
          id: 'srv_6',
          salonId: 'salon_2',
          name: 'Makeup cô dâu phong cách Clean Girl',
          price: 850000,
          durationMinutes: 90,
          category: 'Makeup',
          description:
              'Tôn vinh vẻ đẹp tự nhiên, mỹ phẩm high-end chống nước và xịt khoá nền cao cấp.',
        ),
      ],
    ),
  ];

  List<SalonModel> get salons => _salons;

  SalonModel get activePartnerSalon => _salons[0]; // Aura Nails & Beauty Lab

  // Partner Service CRUD
  void addService(ServiceModel service) {
    activePartnerSalon.services.add(service);
    notifyListeners();
  }

  void updateService(ServiceModel service) {
    final index =
        activePartnerSalon.services.indexWhere((s) => s.id == service.id);
    if (index != -1) {
      activePartnerSalon.services[index] = service;
      notifyListeners();
    }
  }

  void deleteService(String serviceId) {
    activePartnerSalon.services.removeWhere((s) => s.id == serviceId);
    notifyListeners();
  }

  // -------------------------------------------------------------
  // Pre-populated Data: 5 Feed Posts
  // -------------------------------------------------------------
  late final List<PostModel> _posts = [
    PostModel(
      id: 'post_1',
      authorName: 'Linh Trang Nailist',
      authorAvatar:
          'https://images.unsplash.com/photo-1544005313-94ddf0286df2?w=200&auto=format&fit=crop&q=80',
      authorRole: 'Top Artist',
      category: 'Nail',
      imageUrl:
          'https://images.unsplash.com/photo-1632345031435-8727f6897d53?w=800&auto=format&fit=crop&q=80',
      caption:
          'Set móng Ombre đào đính đá Swarovski cho bạn khách đi tiệc tối nay. Tone hồng đào tôn da, bắt sáng tự nhiên dưới ánh đèn. #AuraNails #NailArt #OmbreNails',
      likesCount: 248,
      commentsCount: 3,
      sharesCount: 19,
      timeAgo: '1 giờ trước',
      taggedService: _salons[0].services[0], // Đắp gel Ombre đính đá Swarovski
      salonName: 'Aura Nails & Beauty Lab',
      comments: [
        CommentModel(
          id: 'c1',
          authorName: 'Hà My',
          authorAvatar:
              'https://images.unsplash.com/photo-1494790108377-be9c29b29330?w=150&auto=format&fit=crop&q=80',
          content: 'Xinh xỉu luôn chị ơi! Cho em hỏi làm bộ này mất bao lâu ạ?',
          timeAgo: '45 phút trước',
          likesCount: 2,
        ),
        CommentModel(
          id: 'c2',
          authorName: 'Linh Trang Nailist',
          authorAvatar:
              'https://images.unsplash.com/photo-1544005313-94ddf0286df2?w=150&auto=format&fit=crop&q=80',
          content: 'Tầm 60 phút nha em, em bấm nút "Đặt lịch ngay" bên dưới để chọn giờ làm nha!',
          timeAgo: '30 phút trước',
          likesCount: 4,
        ),
        CommentModel(
          id: 'c3',
          authorName: 'Bảo Ngọc',
          authorAvatar:
              'https://images.unsplash.com/photo-1517841905240-472988babdf9?w=150&auto=format&fit=crop&q=80',
          content: 'Màu thạch đào tôn da rất sáng, đã lưu vào mục yêu thích.',
          timeAgo: '15 phút trước',
          likesCount: 1,
        ),
      ],
    ),
    PostModel(
      id: 'post_2',
      authorName: 'Mina Makeup Artist',
      authorAvatar:
          'https://images.unsplash.com/photo-1517841905240-472988babdf9?w=200&auto=format&fit=crop&q=80',
      authorRole: 'Master Stylist',
      category: 'Makeup',
      imageUrl:
          'https://images.unsplash.com/photo-1522337360788-8b13dee7a37e?w=800&auto=format&fit=crop&q=80',
      caption:
          'Tone makeup Douyin mắt nhũ mịn và má hồng kem nhẹ nhàng. Lớp nền mỏng nhẹ như sương, giữ độ rạng rỡ suốt 12 tiếng. Phù hợp cho tiệc tối và dạ hội. #DouyinMakeup #CleanGirl #BeautyInspo',
      likesCount: 413,
      commentsCount: 2,
      sharesCount: 38,
      timeAgo: '3 giờ trước',
      taggedService: _salons[1].services[0], // Makeup Douyin trong trẻo dự tiệc
      salonName: "L'Amour Beauty & Makeup Studio",
      comments: [
        CommentModel(
          id: 'c4',
          authorName: 'Phương Linh',
          authorAvatar:
              'https://images.unsplash.com/photo-1534528741775-53994a69daeb?w=150&auto=format&fit=crop&q=80',
          content: 'Makeup mắt hút hồn quá chị ơi, có nhận làm tại nhà không ạ?',
          timeAgo: '2 giờ trước',
          likesCount: 5,
        ),
        CommentModel(
          id: 'c5',
          authorName: 'Mina Makeup Artist',
          authorAvatar:
              'https://images.unsplash.com/photo-1517841905240-472988babdf9?w=150&auto=format&fit=crop&q=80',
          content: 'Tiệm có nhận tại studio Quận 5 hoặc tận nơi, em đặt lịch qua app UMake để giữ chỗ nhé!',
          timeAgo: '1 giờ trước',
          likesCount: 2,
        ),
      ],
    ),
    PostModel(
      id: 'post_3',
      authorName: 'Aura Nails & Beauty Lab',
      authorAvatar:
          'https://images.unsplash.com/photo-1522337360788-8b13dee7a37e?w=200&auto=format&fit=crop&q=80',
      authorRole: 'Salon Tiêu Biểu',
      category: 'Nail',
      imageUrl:
          'https://images.unsplash.com/photo-1604654894610-df63bc536371?w=800&auto=format&fit=crop&q=80',
      caption:
          'French tip biến tấu với viền chrome bạc metallic cá tính. Đơn giản, thanh lịch và hiện đại. Mẫu này phối với trang phục công sở hay dạo phố đều phù hợp. #AuraNails #FrenchTip #ChromeNail',
      likesCount: 189,
      commentsCount: 1,
      sharesCount: 14,
      timeAgo: 'Hôm qua',
      taggedService: _salons[0].services[1], // Sơn gel thạch Hàn Quốc
      salonName: 'Aura Nails & Beauty Lab',
      comments: [
        CommentModel(
          id: 'c6',
          authorName: 'Quỳnh Nga',
          authorAvatar:
              'https://images.unsplash.com/photo-1494790108377-be9c29b29330?w=150&auto=format&fit=crop&q=80',
          content: 'Nhìn sang chảnh ghê, cuối tuần này em ghé Huỳnh Thúc Kháng làm nhé tiệm ơi.',
          timeAgo: 'Hôm qua',
          likesCount: 1,
        ),
      ],
    ),
    PostModel(
      id: 'post_4',
      authorName: 'Elena Nguyễn',
      authorAvatar:
          'https://images.unsplash.com/photo-1534528741775-53994a69daeb?w=200&auto=format&fit=crop&q=80',
      authorRole: 'Top Artist',
      category: 'Makeup',
      imageUrl:
          'https://images.unsplash.com/photo-1487412720507-e7ab37603c6f?w=800&auto=format&fit=crop&q=80',
      caption:
          'Phong cách makeup cô dâu tối giản thanh lịch. Điểm nhấn tập trung vào đôi mắt có chiều sâu và bờ môi cam đào tự nhiên. #BridalMakeup #MakeupArtist',
      likesCount: 520,
      commentsCount: 2,
      sharesCount: 52,
      timeAgo: '2 ngày trước',
      taggedService: _salons[1].services[2], // Makeup cô dâu phong cách Clean Girl
      salonName: "L'Amour Beauty & Makeup Studio",
      comments: [
        CommentModel(
          id: 'c7',
          authorName: 'Thanh Tâm',
          authorAvatar:
              'https://images.unsplash.com/photo-1544005313-94ddf0286df2?w=150&auto=format&fit=crop&q=80',
          content: 'Nét makeup trong veo tự nhiên mà vẫn rạng rỡ quá!',
          timeAgo: '2 ngày trước',
          likesCount: 3,
        ),
      ],
    ),
    PostModel(
      id: 'post_5',
      authorName: 'Vy Vy Nailroom',
      authorAvatar:
          'https://images.unsplash.com/photo-1494790108377-be9c29b29330?w=200&auto=format&fit=crop&q=80',
      authorRole: 'Nail Artist',
      category: 'Nail',
      imageUrl:
          'https://images.unsplash.com/photo-1519014816548-bf5fe059798b?w=800&auto=format&fit=crop&q=80',
      caption:
          'Móng vân đá thạch anh tím kết hợp điểm xuyết lá vàng 24k. Sự hòa sắc mềm mại tạo nên chiều sâu tự nhiên cho từng đầu ngón tay. #MarbleNails #PurpleAesthetic',
      likesCount: 315,
      commentsCount: 1,
      sharesCount: 27,
      timeAgo: '3 ngày trước',
      taggedService: _salons[0].services[2], // Nối móng úp Form nhọn phong cách Y2K
      salonName: 'Aura Nails & Beauty Lab',
      comments: [
        CommentModel(
          id: 'c8',
          authorName: 'Khánh Vy',
          authorAvatar:
              'https://images.unsplash.com/photo-1517841905240-472988babdf9?w=150&auto=format&fit=crop&q=80',
          content: 'Màu tím thạch này độc lạ quá, lên form nhọn nhìn thon tay dã man.',
          timeAgo: '3 ngày trước',
          likesCount: 2,
        ),
      ],
    ),
  ];

  List<PostModel> get posts => _posts;

  // -------------------------------------------------------------
  // Pre-populated Data: Bookings (1 Pending, 1 Confirmed)
  // -------------------------------------------------------------
  late final List<BookingModel> _bookings = [
    BookingModel(
      id: 'UM-BK-001',
      salonId: 'salon_1',
      salonName: 'Aura Nails & Beauty Lab',
      salonAddress: '142 Huỳnh Thúc Kháng, P. Bến Nghé, Quận 1, TP.HCM',
      service: _salons[0].services[0], // Đắp gel Ombre đính đá Swarovski
      bookingDate: DateTime.now().add(const Duration(days: 1)),
      bookingTime: '10:00',
      customerName: 'Nguyễn Thuỳ Tiên',
      customerPhone: '0908 123 456',
      status: 'Chờ xác nhận', // PENDING
      paymentMethod: 'Thanh toán tại tiệm (Tiền mặt)',
      note: 'Móng tay em hơi ngắn, nhờ salon tư vấn thêm độ dài vừa phải ạ.',
      createdAt: DateTime.now().subtract(const Duration(hours: 2)),
    ),
    BookingModel(
      id: 'UM-BK-002',
      salonId: 'salon_2',
      salonName: "L'Amour Beauty & Makeup Studio",
      salonAddress: '88 Nguyễn Trãi, Phường 3, Quận 5, TP.HCM',
      service: _salons[1].services[0], // Makeup Douyin trong trẻo dự tiệc
      bookingDate: DateTime.now().add(const Duration(days: 2)),
      bookingTime: '14:30',
      customerName: 'Nguyễn Thuỳ Tiên',
      customerPhone: '0908 123 456',
      status: 'Đã xác nhận', // CONFIRMED
      paymentMethod: 'Thanh toán tại tiệm (Tiền mặt)',
      note: 'Em đi tiệc cưới bạn thân, làm tone nhẹ nhàng trong trẻo giúp em.',
      createdAt: DateTime.now().subtract(const Duration(days: 1)),
    ),
  ];

  List<BookingModel> get bookings => _bookings;

  // Customer bookings
  List<BookingModel> get customerBookings => _bookings;

  // Partner bookings for active salon
  List<BookingModel> get partnerBookings =>
      _bookings.where((b) => b.salonId == activePartnerSalon.id).toList();

  // Create new booking (from Customer View)
  void createBooking({
    required SalonModel salon,
    required ServiceModel service,
    required DateTime date,
    required String time,
    required String note,
  }) {
    final newBooking = BookingModel(
      id: 'UM-BK-${(100 + _bookings.length + 1)}',
      salonId: salon.id,
      salonName: salon.name,
      salonAddress: salon.address,
      service: service,
      bookingDate: date,
      bookingTime: time,
      customerName: customerName,
      customerPhone: customerPhone,
      status: 'Chờ xác nhận',
      paymentMethod: 'Thanh toán tại tiệm (Tiền mặt)',
      note: note,
      createdAt: DateTime.now(),
    );

    _bookings.insert(0, newBooking);
    notifyListeners();
  }

  // Update booking status (from Partner View)
  // When changing from 'Đã xác nhận' to 'Hoàn thành' -> automatically award +20 UPoints!
  bool updateBookingStatus(String bookingId, String newStatus) {
    final index = _bookings.indexWhere((b) => b.id == bookingId);
    if (index != -1) {
      final oldStatus = _bookings[index].status;
      _bookings[index].status = newStatus;

      bool pointsAwarded = false;
      if (oldStatus == 'Đã xác nhận' && newStatus == 'Hoàn thành') {
        addUPoints(20);
        pointsAwarded = true;
      }

      notifyListeners();
      return pointsAwarded;
    }
    return false;
  }
}
