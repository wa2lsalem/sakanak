class OfferRequestModel {
  String? currentLocation;
  String? space;
  String? newLocation;
  String? currentHousingType;
  String? newHousingType;
  bool? hasBalcony;
  bool? hasRooftop;
  bool? hasBasement;
  String? peopleCount;
  String? relocationPaidBy;
  String? relocationDate;
  String? email;
  String? name;
  String? phone;

  OfferRequestModel({
    this.currentLocation,
    this.space,
    this.newLocation,
    this.currentHousingType,
    this.newHousingType,
    this.hasBalcony,
    this.hasRooftop,
    this.hasBasement,
    this.peopleCount,
    this.relocationPaidBy,
    this.relocationDate,
    this.email,
    this.name,
    this.phone,
  });

  factory OfferRequestModel.fromJson(Map<String, dynamic> json) {
    return OfferRequestModel(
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
    );
  }
  Map<String, dynamic> toJson() {
    return {
      "current_location": currentLocation,
      "space": space,
      "new_location": newLocation,
      "current_housing_type": currentHousingType,
      "new_housing_type": newHousingType,
      "has_balcony": hasBalcony,
      "has_rooftop": hasRooftop,
      "has_basement": hasBasement,
      "people_count": peopleCount,
      "relocation_paid_by": relocationPaidBy,
      "relocation_date": relocationDate,
      "email": email,
      "name": name,
      "phone": phone,
    };
  }

  // OfferRequestModel copyWith({
  //   final String? currentLocation,
  //   final String? space,
  //   final String? newLocation,
  //   final String? currentHousingType,
  //   final String? newHousingType,
  //   final bool? hasBalcony,
  //   final bool? hasRooftop,
  //   final bool? hasBasement,
  //   final String? peopleCount,
  //   final String? relocationPaidBy,
  //   final String? relocationDate,
  //   final String? email,
  //   final String? name,
  //   final String? phone,
  // }) {
  //   return OfferRequestModel(
  //     currentLocation: currentLocation ?? this.currentLocation,
  //     space: space ?? this.space,
  //     newLocation: newLocation ?? this.newLocation,
  //     currentHousingType: currentHousingType ?? this.currentHousingType,
  //     newHousingType: newHousingType ?? this.newHousingType,
  //     hasBalcony: hasBalcony ?? this.hasBalcony,
  //     hasRooftop: hasRooftop ?? this.hasRooftop,
  //     hasBasement: hasBasement ?? this.hasBasement,
  //     peopleCount: peopleCount ?? this.peopleCount,
  //     relocationPaidBy: relocationPaidBy ?? this.relocationPaidBy,
  //     relocationDate: relocationDate ?? this.relocationDate,
  //     email: email ?? this.email,
  //     name: name ?? this.name,
  //     phone: phone ?? this.phone,
  //   );
  // }
}
