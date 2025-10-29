class Hotel {
  final String propertyName;
  final int propertyStar;
  final String propertyImage;
  final String propertyCode;
  final String propertyType;
  final PropertyAddress address;
  final GoogleReview? review;
  final Price markedPrice;
  final Price staticPrice;
  final PropertyPolicies policies;
  final String propertyUrl;

  Hotel({
    required this.propertyName,
    required this.propertyStar,
    required this.propertyImage,
    required this.propertyCode,
    required this.propertyType,
    required this.address,
    required this.review,
    required this.markedPrice,
    required this.staticPrice,
    required this.policies,
    required this.propertyUrl,
  });

  factory Hotel.fromJson(Map<String, dynamic> json) {
    return Hotel(
      propertyName: json['propertyName'] ?? 'Unknown Hotel',
      propertyStar: json['propertyStar'] ?? 0,
      propertyImage: json['propertyImage'] ?? '',
      propertyCode: json['propertyCode'] ?? '',
      propertyType: json['propertyType'] ?? 'hotel',
      address: PropertyAddress.fromJson(json['propertyAddress'] ?? {}),
      review: json['googleReview']?['reviewPresent'] == true
          ? GoogleReview.fromJson(json['googleReview']['data'])
          : null,
      markedPrice: Price.fromJson(json['markedPrice'] ?? {}),
      staticPrice: Price.fromJson(json['staticPrice'] ?? {}),
      policies: PropertyPolicies.fromJson(json['propertyPoliciesAndAmmenities']?['data'] ?? {}),
      propertyUrl: json['propertyUrl'] ?? '',
    );
  }
}

class PropertyAddress {
  final String street;
  final String city;
  final String state;
  final String country;
  final String zipcode;
  final double latitude;
  final double longitude;

  PropertyAddress({
    required this.street,
    required this.city,
    required this.state,
    required this.country,
    required this.zipcode,
    required this.latitude,
    required this.longitude,
  });

  factory PropertyAddress.fromJson(Map<String, dynamic> json) {
    return PropertyAddress(
      street: json['street'] ?? '',
      city: json['city'] ?? '',
      state: json['state'] ?? '',
      country: json['country'] ?? '',
      zipcode: json['zipcode'] ?? '',
      latitude: (json['latitude'] ?? 0.0).toDouble(),
      longitude: (json['longitude'] ?? 0.0).toDouble(),
    );
  }
}

class GoogleReview {
  final double overallRating;
  final int totalUserRating;
  final int withoutDecimal;

  GoogleReview({
    required this.overallRating,
    required this.totalUserRating,
    required this.withoutDecimal,
  });

  factory GoogleReview.fromJson(Map<String, dynamic> json) {
    return GoogleReview(
      overallRating: (json['overallRating'] ?? 0.0).toDouble(),
      totalUserRating: json['totalUserRating'] ?? 0,
      withoutDecimal: json['withoutDecimal'] ?? 0,
    );
  }
}

class Price {
  final double amount;
  final String displayAmount;
  final String currencyAmount;
  final String currencySymbol;

  Price({
    required this.amount,
    required this.displayAmount,
    required this.currencyAmount,
    required this.currencySymbol,
  });

  factory Price.fromJson(Map<String, dynamic> json) {
    return Price(
      amount: (json['amount'] ?? 0.0).toDouble(),
      displayAmount: json['displayAmount'] ?? '₹0',
      currencyAmount: json['currencyAmount'] ?? '0',
      currencySymbol: json['currencySymbol'] ?? '₹',
    );
  }
}

class PropertyPolicies {
  final String cancelPolicy;
  final String refundPolicy;
  final String childPolicy;
  final bool petsAllowed;
  final bool coupleFriendly;
  final bool suitableForChildren;
  final bool freeWifi;
  final bool freeCancellation;
  final bool payAtHotel;
  final bool payNow;

  PropertyPolicies({
    required this.cancelPolicy,
    required this.refundPolicy,
    required this.childPolicy,
    required this.petsAllowed,
    required this.coupleFriendly,
    required this.suitableForChildren,
    required this.freeWifi,
    required this.freeCancellation,
    required this.payAtHotel,
    required this.payNow,
  });

  factory PropertyPolicies.fromJson(Map<String, dynamic> json) {
    return PropertyPolicies(
      cancelPolicy: json['cancelPolicy'] ?? '',
      refundPolicy: json['refundPolicy'] ?? '',
      childPolicy: json['childPolicy'] ?? '',
      petsAllowed: json['petsAllowed'] ?? false,
      coupleFriendly: json['coupleFriendly'] ?? false,
      suitableForChildren: json['suitableForChildren'] ?? false,
      freeWifi: json['freeWifi'] ?? false,
      freeCancellation: json['freeCancellation'] ?? false,
      payAtHotel: json['payAtHotel'] ?? false,
      payNow: json['payNow'] ?? true,
    );
  }
}
