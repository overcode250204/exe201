import '../models/models.dart';

class MockData {
  // ── NURSES ──────────────────────────────────────────────
  static final List<Nurse> nurses = [
    const Nurse(
      id: 1, name: 'Nguyễn Thị Lan Anh', title: 'Điều dưỡng trưởng', exp: 8,
      rating: 4.97, reviews: 124,
      skills: ['Hậu sản', 'Tắm bé sơ sinh', 'Hỗ trợ cho con bú', 'Massage sau sinh', 'Dinh dưỡng'],
      distance: 1.2, price: 350000, available: true, avatar: 'LA', verified: true,
      cancelRate: '2%',
      bio: '8 năm kinh nghiệm tại BV Từ Dũ, chuyên sâu phục hồi sau sinh và hỗ trợ cho con bú. Luôn tận tâm và chu đáo với từng gia đình.',
      location: 'Quận 7, TP.HCM', completedCases: 312, responseTime: '< 15 phút',
    ),
    const Nurse(
      id: 2, name: 'Trần Minh Châu', title: 'Nữ hộ sinh cao cấp', exp: 12,
      rating: 4.95, reviews: 89,
      skills: ['Phục hồi sau sinh', 'Massage', 'Dinh dưỡng mẹ bỉm', 'Sơ sinh', 'Tắm bé sơ sinh'],
      distance: 2.1, price: 420000, available: true, avatar: 'MC', verified: true,
      cancelRate: '1%',
      bio: '12 năm là nữ hộ sinh tại BV Hùng Vương. Chuyên xử lý tắc tia sữa, phục hồi thể chất và tư vấn dinh dưỡng mẹ sau sinh.',
      location: 'Quận 5, TP.HCM', completedCases: 247, responseTime: '< 10 phút',
    ),
    const Nurse(
      id: 3, name: 'Lê Thị Hồng Nhung', title: 'Điều dưỡng chuyên khoa', exp: 5,
      rating: 4.90, reviews: 67,
      skills: ['Chăm sóc vết thương', 'Theo dõi sức khỏe mẹ', 'Bé non tháng', 'Sơ sinh'],
      distance: 0.8, price: 300000, available: false, avatar: 'HN', verified: true,
      cancelRate: '3%',
      bio: '5 năm tại BV Nhi Đồng 1, chuyên chăm sóc trẻ non tháng và theo dõi chỉ số sức khoẻ mẹ & bé.',
      location: 'Quận 1, TP.HCM', completedCases: 143, responseTime: '< 30 phút',
    ),
    const Nurse(
      id: 4, name: 'Phạm Thị Thu Hương', title: 'Điều dưỡng', exp: 6,
      rating: 4.88, reviews: 52,
      skills: ['Hậu sản', 'Massage', 'Hỗ trợ cho con bú'],
      distance: 3.2, price: 280000, available: true, avatar: 'TH', verified: false,
      cancelRate: '5%',
      bio: '6 năm kinh nghiệm tại phòng khám sản. Nhiệt tình, chu đáo.',
      location: 'Bình Thạnh, TP.HCM', completedCases: 98, responseTime: '< 45 phút',
    ),
    const Nurse(
      id: 5, name: 'Võ Thị Mỹ Linh', title: 'Chuyên gia hậu sản', exp: 15,
      rating: 4.99, reviews: 201,
      skills: ['Hậu sản', 'Phục hồi sinh mổ', 'Sơ sinh', 'Dinh dưỡng', 'Massage', 'Hỗ trợ cho con bú'],
      distance: 4.1, price: 520000, available: true, avatar: 'ML', verified: true,
      cancelRate: '0.5%',
      bio: '15 năm kinh nghiệm, từng công tác tại Singapore. Chuyên gia phục hồi tổng thể sau sinh mổ và sinh thường.',
      location: 'Quận 3, TP.HCM', completedCases: 580, responseTime: '< 10 phút',
    ),
    const Nurse(
      id: 6, name: 'Bùi Thị Ngọc Mai', title: 'Điều dưỡng nhi khoa', exp: 4,
      rating: 4.82, reviews: 38,
      skills: ['Tắm bé sơ sinh', 'Chăm rốn', 'Theo dõi bé'],
      distance: 1.8, price: 260000, available: true, avatar: 'NM', verified: true,
      cancelRate: '4%',
      bio: '4 năm chuyên chăm sóc trẻ sơ sinh tại BV Từ Dũ. Nhẹ nhàng, kiên nhẫn.',
      location: 'Quận 10, TP.HCM', completedCases: 87, responseTime: '< 20 phút',
    ),
  ];

  // ── BOOKINGS ─────────────────────────────────────────────
  static final List<Booking> bookings = [
    const Booking(id: 'B001', nurseId: 1, nurseName: 'Nguyễn Thị Lan Anh', nurseAvatar: 'LA',
      service: 'Chăm sóc sau sinh', date: '28/01/2025', time: '08:00',
      status: 'completed', price: 350000, rating: 5,
      review: 'Chị Lan Anh rất chuyên nghiệp và nhẹ nhàng!',
      address: '123 Nguyễn Văn Linh, Q7'),
    const Booking(id: 'B002', nurseId: 2, nurseName: 'Trần Minh Châu', nurseAvatar: 'MC',
      service: 'Hỗ trợ cho con bú', date: '14/02/2025', time: '10:00',
      status: 'upcoming', price: 420000, address: '123 Nguyễn Văn Linh, Q7'),
    const Booking(id: 'B003', nurseId: 5, nurseName: 'Võ Thị Mỹ Linh', nurseAvatar: 'ML',
      service: 'Phục hồi toàn diện', date: '20/02/2025', time: '09:00',
      status: 'upcoming', price: 520000, address: '123 Nguyễn Văn Linh, Q7'),
    const Booking(id: 'B004', nurseId: 1, nurseName: 'Nguyễn Thị Lan Anh', nurseAvatar: 'LA',
      service: 'Tắm bé & chăm rốn', date: '15/01/2025', time: '07:30',
      status: 'completed', price: 350000, rating: 5,
      review: 'Bé được chăm sóc rất kỹ, mình yên tâm lắm',
      address: '123 Nguyễn Văn Linh, Q7'),
    const Booking(id: 'B005', nurseId: 3, nurseName: 'Lê Thị Hồng Nhung', nurseAvatar: 'HN',
      service: 'Theo dõi sức khoẻ mẹ', date: '10/01/2025', time: '09:00',
      status: 'cancelled', price: 300000, address: '123 Nguyễn Văn Linh, Q7'),
  ];

  // ── NURSE SCHEDULE ────────────────────────────────────────
  static final List<NurseSchedule> nurseSchedule = [
    const NurseSchedule(id: 'S001', clientName: 'Chị Ngọc Hà', babyAge: '15 ngày',
      service: 'Chăm sóc hậu sản', date: '14/02/2025', time: '08:00',
      status: 'upcoming', address: '123 Nguyễn Văn Linh, Q7',
      note: 'Sinh mổ, bé trai 3.2kg, lần đầu làm mẹ', phone: '0901 234 567'),
    const NurseSchedule(id: 'S002', clientName: 'Chị Thu Hà', babyAge: '22 ngày',
      service: 'Tắm bé & chăm rốn', date: '14/02/2025', time: '14:00',
      status: 'upcoming', address: '45 Lê Văn Sỹ, Q3',
      note: 'Bé gái, rốn chưa rụng', phone: '0912 345 678'),
    const NurseSchedule(id: 'S003', clientName: 'Anh Minh Tuấn (vợ)', babyAge: '30 ngày',
      service: 'Hỗ trợ cho con bú', date: '13/02/2025', time: '10:00',
      status: 'completed', address: '88 Đinh Tiên Hoàng, Q1',
      note: 'Tắc tia sữa bên phải', phone: '0923 456 789'),
    const NurseSchedule(id: 'S004', clientName: 'Chị Kim Oanh', babyAge: '8 ngày',
      service: 'Phục hồi sau sinh', date: '12/02/2025', time: '08:30',
      status: 'completed', address: '56 Phan Xích Long, PN',
      note: 'Sinh thường, lần thứ 2', phone: '0934 567 890'),
  ];

  // ── CHECKLIST ─────────────────────────────────────────────
  static List<ChecklistItem> get checklistTemplate => [
    ChecklistItem(id: 1, text: 'Chào hỏi, giới thiệu bản thân với gia đình', done: true, cat: 'chuẩn bị', priority: 'normal'),
    ChecklistItem(id: 2, text: 'Rửa tay đúng quy trình 6 bước trước khi chăm sóc', done: true, cat: 'chuẩn bị', priority: 'high'),
    ChecklistItem(id: 3, text: 'Đo nhiệt độ cơ thể mẹ — bình thường 36.5–37.5°C', done: true, cat: 'mẹ', priority: 'high'),
    ChecklistItem(id: 4, text: 'Kiểm tra huyết áp mẹ (bình thường 90–140/60–90 mmHg)', done: false, cat: 'mẹ', priority: 'high'),
    ChecklistItem(id: 5, text: 'Quan sát vết mổ/vết may — không đỏ, sưng, mưng mủ', done: false, cat: 'mẹ', priority: 'high'),
    ChecklistItem(id: 6, text: 'Theo dõi sản dịch (màu, mùi, lượng — bình thường nâu nhạt)', done: false, cat: 'mẹ', priority: 'normal'),
    ChecklistItem(id: 7, text: 'Hỗ trợ tư thế cho con bú đúng cách, kiểm tra khớp ngậm', done: true, cat: 'mẹ', priority: 'normal'),
    ChecklistItem(id: 8, text: 'Massage vú nhẹ nếu có dấu hiệu căng tức, tắc tia', done: false, cat: 'mẹ', priority: 'normal'),
    ChecklistItem(id: 9, text: 'Massage bụng nhẹ nhàng giúp co hồi tử cung', done: false, cat: 'mẹ', priority: 'normal'),
    ChecklistItem(id: 10, text: 'Hỗ trợ mẹ vệ sinh cá nhân', done: false, cat: 'mẹ', priority: 'normal'),
    ChecklistItem(id: 11, text: 'Đo nhiệt độ bé — bình thường 36.5–37.4°C', done: true, cat: 'bé', priority: 'high'),
    ChecklistItem(id: 12, text: 'Vệ sinh rốn bằng cồn 70° — quan sát tình trạng rốn', done: true, cat: 'bé', priority: 'high'),
    ChecklistItem(id: 13, text: 'Tắm bé đúng kỹ thuật — nước 37°C, thời gian <10 phút', done: false, cat: 'bé', priority: 'normal'),
    ChecklistItem(id: 14, text: 'Quan sát màu da bé — không tím tái, vàng da lan rộng', done: false, cat: 'bé', priority: 'high'),
    ChecklistItem(id: 15, text: 'Ghi nhận số lần bú, thời gian, tã ướt trong ca', done: true, cat: 'bé', priority: 'normal'),
    ChecklistItem(id: 16, text: 'Kiểm tra phản xạ bé (bú mút, nắm tay, giật mình)', done: false, cat: 'bé', priority: 'normal'),
    ChecklistItem(id: 17, text: 'Ghi chép đầy đủ nhật ký ca vào app', done: false, cat: 'kết thúc', priority: 'high'),
    ChecklistItem(id: 18, text: 'Hướng dẫn gia đình các dấu hiệu cần gọi bác sĩ', done: false, cat: 'kết thúc', priority: 'high'),
    ChecklistItem(id: 19, text: 'Chụp ảnh minh chứng hoàn thành ca (nếu gia đình đồng ý)', done: false, cat: 'kết thúc', priority: 'normal'),
    ChecklistItem(id: 20, text: 'Báo cáo ca gửi cho gia đình và Happabi', done: false, cat: 'kết thúc', priority: 'high'),
  ];

  // ── REVIEWS ───────────────────────────────────────────────
  static const List<NurseReview> nurseReviews = [
    NurseReview(client: 'Chị Ngọc Hà', stars: 5, date: '28/01', text: 'Chị Lan Anh rất tận tâm, hướng dẫn mình từng bước. Con mình bú được ngay sau khi chị hỗ trợ!'),
    NurseReview(client: 'Chị Thu Hà', stars: 5, date: '20/01', text: 'Chuyên nghiệp, đúng giờ, nhẹ nhàng. Mình và bé rất thoải mái trong suốt ca.'),
    NurseReview(client: 'Anh Minh Tuấn', stars: 4, date: '15/01', text: 'Vợ mình rất hài lòng với dịch vụ. Chị xử lý tắc tia sữa rất hiệu quả.'),
    NurseReview(client: 'Chị Kim Oanh', stars: 5, date: '10/01', text: 'Lần thứ 2 đặt chị Lan Anh rồi, vẫn tuyệt vời như lần đầu. Sẽ tiếp tục ủng hộ!'),
  ];

  // ── EARNINGS ──────────────────────────────────────────────
  static const List<int> earningsWeekly = [280000, 420000, 350000, 350000, 700000, 420000, 280000];
  static const List<int> earningsMonthly = [3800000, 4200000, 3600000, 5100000, 4800000, 5600000];
  static const List<String> weekLabels = ['T2', 'T3', 'T4', 'T5', 'T6', 'T7', 'CN'];
  static const List<String> monthLabels = ['T8', 'T9', 'T10', 'T11', 'T12', 'T1'];

  // ── ADMIN DATA ────────────────────────────────────────────
  static List<AppUser> users = [
    AppUser(id: 'U001', name: 'Nguyễn Ngọc Hà', email: 'ngocHa@gmail.com', phone: '0901 111 222', joinDate: '10/01/2025', bookings: 5, totalSpent: 1750000, status: 'active', avatar: 'NH'),
    AppUser(id: 'U002', name: 'Trần Minh Tuấn', email: 'tuanTran@gmail.com', phone: '0912 222 333', joinDate: '15/01/2025', bookings: 2, totalSpent: 840000, status: 'active', avatar: 'MT'),
    AppUser(id: 'U003', name: 'Lê Kim Oanh', email: 'kimOanh@gmail.com', phone: '0923 333 444', joinDate: '20/01/2025', bookings: 3, totalSpent: 1560000, status: 'active', avatar: 'KO'),
    AppUser(id: 'U004', name: 'Phạm Thanh Thảo', email: 'thanhThao@gmail.com', phone: '0934 444 555', joinDate: '22/01/2025', bookings: 1, totalSpent: 300000, status: 'active', avatar: 'TT'),
    AppUser(id: 'U005', name: 'Vũ Thu Hà', email: 'thuHa@gmail.com', phone: '0945 555 666', joinDate: '28/01/2025', bookings: 4, totalSpent: 1680000, status: 'inactive', avatar: 'TH'),
    AppUser(id: 'U006', name: 'Đinh Hương Giang', email: 'huongGiang@gmail.com', phone: '0956 666 777', joinDate: '01/02/2025', bookings: 2, totalSpent: 700000, status: 'active', avatar: 'HG'),
  ];

  static const List<AdminBooking> adminBookings = [
    AdminBooking(id: 'B001', momName: 'Chị Ngọc Hà', nurseName: 'Nguyễn Thị Lan Anh', nurseAvatar: 'LA', service: 'Chăm sóc sau sinh', date: '14/02/2025', time: '08:00', status: 'upcoming', price: 350000, district: 'Quận 7'),
    AdminBooking(id: 'B002', momName: 'Anh Minh Tuấn (vợ)', nurseName: 'Trần Minh Châu', nurseAvatar: 'MC', service: 'Hỗ trợ cho con bú', date: '14/02/2025', time: '10:00', status: 'upcoming', price: 420000, district: 'Quận 3'),
    AdminBooking(id: 'B003', momName: 'Chị Kim Oanh', nurseName: 'Võ Thị Mỹ Linh', nurseAvatar: 'ML', service: 'Phục hồi toàn diện', date: '13/02/2025', time: '09:00', status: 'completed', price: 520000, district: 'Quận 1'),
    AdminBooking(id: 'B004', momName: 'Chị Thanh Thảo', nurseName: 'Lê Thị Hồng Nhung', nurseAvatar: 'HN', service: 'Chăm sóc sơ sinh', date: '12/02/2025', time: '14:00', status: 'completed', price: 300000, district: 'Bình Thạnh'),
    AdminBooking(id: 'B005', momName: 'Chị Thu Hà', nurseName: 'Bùi Thị Ngọc Mai', nurseAvatar: 'NM', service: 'Tắm bé & chăm rốn', date: '11/02/2025', time: '08:00', status: 'cancelled', price: 260000, district: 'Quận 10'),
    AdminBooking(id: 'B006', momName: 'Chị Hương Giang', nurseName: 'Nguyễn Thị Lan Anh', nurseAvatar: 'LA', service: 'Hậu sản', date: '10/02/2025', time: '09:00', status: 'completed', price: 350000, district: 'Quận 7'),
  ];

  static const List<int> monthlyRevenue = [980000000, 1120000000, 1350000000, 1580000000, 1720000000, 1847500000];
  static const List<int> monthlyBookings = [280, 310, 365, 420, 490, 512];
  static const List<String> monthlyLabels = ['T8', 'T9', 'T10', 'T11', 'T12', 'T1/25'];

  // ── SKILLS ────────────────────────────────────────────────
  static const List<String> allSkills = [
    'Tất cả', 'Hậu sản', 'Tắm bé sơ sinh', 'Hỗ trợ cho con bú',
    'Massage', 'Sơ sinh', 'Dinh dưỡng',
  ];
}
