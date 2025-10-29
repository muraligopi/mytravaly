import 'hotel.dart';

class PropertyImage {
  final String fullUrl;
  final String location;
  final String imageName;

  PropertyImage({
    required this.fullUrl,
    required this.location,
    required this.imageName,
  });

  factory PropertyImage.fromJson(Map<String, dynamic> json) => PropertyImage(
        fullUrl: json['fullUrl'] ?? '',
        location: json['location'] ?? '',
        imageName: json['imageName'] ?? '',
      );
}

class SimplPrice {
  final Price simplPrice;
  final double originalPrice;

  SimplPrice({
    required this.simplPrice,
    required this.originalPrice,
  });

  factory SimplPrice.fromJson(Map<String, dynamic> json) => SimplPrice(
        simplPrice: Price.fromJson(json['simplPrice']),
        originalPrice: (json['originalPrice'] ?? 0.0).toDouble(),
      );
}

class Deal {
  final String headerName;
  final String websiteUrl;
  final String dealType;
  final Price price;

  Deal({
    required this.headerName,
    required this.websiteUrl,
    required this.dealType,
    required this.price,
  });

  factory Deal.fromJson(Map<String, dynamic> json) => Deal(
        headerName: json['headerName'] ?? '',
        websiteUrl: json['websiteUrl'] ?? '',
        dealType: json['dealType'] ?? '',
        price: Price.fromJson(json['price']),
      );
}

class SearchResultHotel {
  final String propertyCode;
  final String propertyName;
  final PropertyImage propertyImage;
  final String propertytype;
  final int propertyStar;
  final PropertyPolicies propertyPoliciesAndAmmenities;
  final PropertyAddress propertyAddress;
  final String propertyUrl;
  final String roomName;
  final int numberOfAdults;
  final Price markedPrice;
  final Price propertyMaxPrice;
  final Price propertyMinPrice;
  final List<Deal> availableDeals;
  final bool subscriptionStatus;
  final int propertyView;
  final bool isFavorite;
  final SimplPrice? simplPriceList;
  final GoogleReview? googleReview;

  SearchResultHotel({
    required this.propertyCode,
    required this.propertyName,
    required this.propertyImage,
    required this.propertytype,
    required this.propertyStar,
    required this.propertyPoliciesAndAmmenities,
    required this.propertyAddress,
    required this.propertyUrl,
    required this.roomName,
    required this.numberOfAdults,
    required this.markedPrice,
    required this.propertyMaxPrice,
    required this.propertyMinPrice,
    required this.availableDeals,
    required this.subscriptionStatus,
    required this.propertyView,
    required this.isFavorite,
    this.simplPriceList,
    this.googleReview,
  });

  factory SearchResultHotel.fromJson(Map<String, dynamic> json) =>
      SearchResultHotel(
        propertyCode: json['propertyCode'] ?? '',
        propertyName: json['propertyName'] ?? '',
        propertyImage: PropertyImage.fromJson(json['propertyImage']),
        propertytype: json['propertytype'] ?? '',
        propertyStar: json['propertyStar'] ?? 0,
        propertyPoliciesAndAmmenities: PropertyPolicies.fromJson(
            json['propertyPoliciesAndAmmenities']['data']),
        propertyAddress: PropertyAddress.fromJson(json['propertyAddress']),
        propertyUrl: json['propertyUrl'] ?? '',
        roomName: json['roomName'] ?? '',
        numberOfAdults: json['numberOfAdults'] ?? 2,
        markedPrice: Price.fromJson(json['markedPrice']),
        propertyMaxPrice: Price.fromJson(json['propertyMaxPrice']),
        propertyMinPrice: Price.fromJson(json['propertyMinPrice']),
        availableDeals: (json['availableDeals'] as List)
            .map((deal) => Deal.fromJson(deal))
            .toList(),
        subscriptionStatus: json['subscriptionStatus']?['status'] ?? false,
        propertyView: json['propertyView'] ?? 0,
        isFavorite: json['isFavorite'] ?? false,
        simplPriceList: json['simplPriceList'] != null
            ? SimplPrice.fromJson(json['simplPriceList'])
            : null,
        googleReview: json['googleReview']?['reviewPresent'] == true
            ? GoogleReview.fromJson(json['googleReview']['data'])
            : null,
      );
}

class SearchResponse {
  final bool status;
  final String message;
  final int responseCode;
  final List<SearchResultHotel> hotels;
  final List<String> excludedHotels;
  final List<String> excludedSearchType;

  SearchResponse({
    required this.status,
    required this.message,
    required this.responseCode,
    required this.hotels,
    required this.excludedHotels,
    required this.excludedSearchType,
  });

  factory SearchResponse.fromJson(Map<String, dynamic> json) => SearchResponse(
        status: json['status'] ?? false,
        message: json['message'] ?? '',
        responseCode: json['responseCode'] ?? 0,
        hotels: ((json['data']?['arrayOfHotelList'] ?? []) as List)
            .map((hotel) => SearchResultHotel.fromJson(hotel))
            .toList(),
        excludedHotels:
            (json['data']?['arrayOfExcludedHotels'] as List? ?? []).cast<String>(),
        excludedSearchType:
            (json['data']?['arrayOfExcludedSearchType'] as List? ?? [])
                .cast<String>(),
      );
}