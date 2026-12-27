// Why: Stores structured customer delivery address fields including optional geo-coordinates.
class AddressModel {
  final String addressId;
  final String userId;
  final String fullName;
  final String phone;
  final String houseNumber;
  final String street;
  final String city;
  final String state;
  final String pincode;
  final double latitude;
  final double longitude;

  const AddressModel({
    required this.addressId,
    required this.userId,
    required this.fullName,
    required this.phone,
    required this.houseNumber,
    required this.street,
    required this.city,
    required this.state,
    required this.pincode,
    required this.latitude,
    required this.longitude,
  });

  // Why: Convenience getter formats the address consistently on cards and checkout.
  String get formattedAddress =>
      '$houseNumber, $street, $city, $state - $pincode';

  // Why: copyWith makes editing saved addresses clean without mutating state directly.
  AddressModel copyWith({
    String? addressId,
    String? userId,
    String? fullName,
    String? phone,
    String? houseNumber,
    String? street,
    String? city,
    String? state,
    String? pincode,
    double? latitude,
    double? longitude,
  }) {
    return AddressModel(
      addressId: addressId ?? this.addressId,
      userId: userId ?? this.userId,
      fullName: fullName ?? this.fullName,
      phone: phone ?? this.phone,
      houseNumber: houseNumber ?? this.houseNumber,
      street: street ?? this.street,
      city: city ?? this.city,
      state: state ?? this.state,
      pincode: pincode ?? this.pincode,
      latitude: latitude ?? this.latitude,
      longitude: longitude ?? this.longitude,
    );
  }

  // Why: JSON helpers prepare the model for REST API persistence.
  factory AddressModel.fromJson(Map<String, dynamic> json) {
    return AddressModel(
      addressId: json['addressId'] as String,
      userId: json['userId'] as String,
      fullName: json['fullName'] as String,
      phone: json['phone'] as String,
      houseNumber: json['houseNumber'] as String,
      street: json['street'] as String,
      city: json['city'] as String,
      state: json['state'] as String,
      pincode: json['pincode'] as String,
      latitude: (json['latitude'] as num?)?.toDouble() ?? 0.0,
      longitude: (json['longitude'] as num?)?.toDouble() ?? 0.0,
    );
  }

  Map<String, dynamic> toJson() => {
        'addressId': addressId,
        'userId': userId,
        'fullName': fullName,
        'phone': phone,
        'houseNumber': houseNumber,
        'street': street,
        'city': city,
        'state': state,
        'pincode': pincode,
        'latitude': latitude,
        'longitude': longitude,
      };
}
