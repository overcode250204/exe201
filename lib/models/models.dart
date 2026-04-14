class Nurse {
  final int id;
  final String name;
  final String title;
  final int exp;
  final double rating;
  final int reviews;
  final List<String> skills;
  final double distance;
  final int price;
  final bool available;
  final String avatar;
  final bool verified;
  final String cancelRate;
  final String bio;
  final String location;
  final int completedCases;
  final String responseTime;

  const Nurse({
    required this.id,
    required this.name,
    required this.title,
    required this.exp,
    required this.rating,
    required this.reviews,
    required this.skills,
    required this.distance,
    required this.price,
    required this.available,
    required this.avatar,
    required this.verified,
    required this.cancelRate,
    required this.bio,
    required this.location,
    required this.completedCases,
    required this.responseTime,
  });
}

class Booking {
  final String id;
  final int nurseId;
  final String nurseName;
  final String nurseAvatar;
  final String service;
  final String date;
  final String time;
  final String status;
  final int price;
  final int? rating;
  final String? review;
  final String address;

  const Booking({
    required this.id,
    required this.nurseId,
    required this.nurseName,
    required this.nurseAvatar,
    required this.service,
    required this.date,
    required this.time,
    required this.status,
    required this.price,
    this.rating,
    this.review,
    required this.address,
  });
}

class NurseSchedule {
  final String id;
  final String clientName;
  final String babyAge;
  final String service;
  final String date;
  final String time;
  final String status;
  final String address;
  final String note;
  final String phone;

  const NurseSchedule({
    required this.id,
    required this.clientName,
    required this.babyAge,
    required this.service,
    required this.date,
    required this.time,
    required this.status,
    required this.address,
    required this.note,
    required this.phone,
  });
}

class ChecklistItem {
  final int id;
  final String text;
  bool done;
  final String cat;
  final String priority;

  ChecklistItem({
    required this.id,
    required this.text,
    required this.done,
    required this.cat,
    required this.priority,
  });

  ChecklistItem copyWith({bool? done}) {
    return ChecklistItem(
      id: id,
      text: text,
      done: done ?? this.done,
      cat: cat,
      priority: priority,
    );
  }
}

class NurseReview {
  final String client;
  final int stars;
  final String date;
  final String text;

  const NurseReview({
    required this.client,
    required this.stars,
    required this.date,
    required this.text,
  });
}

class AppUser {
  final String id;
  final String name;
  final String email;
  final String phone;
  final String joinDate;
  final int bookings;
  final int totalSpent;
  String status;
  final String avatar;

  AppUser({
    required this.id,
    required this.name,
    required this.email,
    required this.phone,
    required this.joinDate,
    required this.bookings,
    required this.totalSpent,
    required this.status,
    required this.avatar,
  });
}

class AdminBooking {
  final String id;
  final String momName;
  final String nurseName;
  final String nurseAvatar;
  final String service;
  final String date;
  final String time;
  final String status;
  final int price;
  final String district;

  const AdminBooking({
    required this.id,
    required this.momName,
    required this.nurseName,
    required this.nurseAvatar,
    required this.service,
    required this.date,
    required this.time,
    required this.status,
    required this.price,
    required this.district,
  });
}
