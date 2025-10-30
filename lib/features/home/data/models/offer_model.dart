class OfferModel {
  final String key;
  final String message;
  final OfferData data;

  OfferModel({required this.key, required this.message, required this.data});

  factory OfferModel.fromJson(Map<String, dynamic> json) {
    return OfferModel(
      key: json['key'],
      message: json['message'],
      data: OfferData.fromJson(json['data']),
    );
  }
}

class OfferData {
  final int id;
  final String currentLocation;
  final String space;
  final String newLocation;
  final String currentHousingType;
  final String newHousingType;
  final bool hasBalcony;
  final bool hasRooftop;
  final bool hasBasement;
  final String peopleCount;
  final String relocationPaidBy;
  final String relocationDate;
  final String email;
  final String name;
  final String phone;
  final String createdAt;

  OfferData({
    required this.id,
    required this.currentLocation,
    required this.space,
    required this.newLocation,
    required this.currentHousingType,
    required this.newHousingType,
    required this.hasBalcony,
    required this.hasRooftop,
    required this.hasBasement,
    required this.peopleCount,
    required this.relocationPaidBy,
    required this.relocationDate,
    required this.email,
    required this.name,
    required this.phone,
    required this.createdAt,
  });

  factory OfferData.fromJson(Map<String, dynamic> json) {
    return OfferData(
      id: json['id'],
      currentLocation: json['current_location'],
      space: json['space'],
      newLocation: json['new_location'],
      currentHousingType: json['current_housing_type'],
      newHousingType: json['new_housing_type'],
      hasBalcony: json['has_balcony'],
      hasRooftop: json['has_rooftop'],
      hasBasement: json['has_basement'],
      peopleCount: json['people_count'],
      relocationPaidBy: json['relocation_paid_by'],
      relocationDate: json['relocation_date'],
      email: json['email'],
      name: json['name'],
      phone: json['phone'],
      createdAt: json['created_at'],
    );
  }
}
