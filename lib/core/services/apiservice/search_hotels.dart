import 'package:mytravaly/core/services/apiservice/api_service_library.dart';
import 'package:mytravaly/core/utils/api_config.dart';
import 'package:mytravaly/models/hotel.dart';
import 'package:mytravaly/models/search_request.dart';
import 'package:mytravaly/models/search_response.dart';


Future<SearchResponse> searchHotels({
  required String checkIn,
  required String checkOut,
  required int rooms,
  required int adults,
  required int children,
  required List<String> searchQuery,
  String searchType = "countrySearch",
  List<String> accommodation = const ['all', 'hotel'],
  List<String> arrayOfExcludedSearchType = const [],
  String? highPrice,
  String? lowPrice,
  int limit = 10,
  String currency = 'INR',
}) async {
  if (ApiConfig.visitorToken == "") {
    await registerDevice();
  }
  dynamic response;
  dynamic searchResponse;

  final criteria = SearchCriteria(
    checkIn: checkIn,
    checkOut: checkOut,
    rooms: rooms,
    adults: adults,
    children: children,
    searchType: searchType,
    searchQuery: searchQuery,
    accommodation: accommodation,
    arrayOfExcludedSearchType: arrayOfExcludedSearchType,
    highPrice: highPrice ?? '3000000',
    lowPrice: lowPrice ?? '0',
    limit: 5,
    currency: currency,
  );

  Map<String, dynamic> body = {
    'action': 'getSearchResultListOfHotels',
    'getSearchResultListOfHotels': {'searchCriteria': criteria.toJson()},
  };

  await BaseApiService.postRequest(
    isNeedToShowIOLog: true,
    postApiHeader: ApiConfig.headers,
    postApiReuestBody: body,
    successState: () async {
      searchResponse = await searchHotelsSuccessState(response);
    },
    unknownState: () async {
      searchResponse = await searchHotelsUnknownState(response, adults, limit);
    },
    json: (responseData) => response = responseData,
  );

  return searchResponse;
}

Future<SearchResponse> searchHotelsSuccessState(dynamic response) async {
  return SearchResponse.fromJson(response);
}

Future<SearchResponse> searchHotelsUnknownState(
  dynamic response,
  int adults,
  int limit,
) async {
  return SearchResponse(
    status: true,
    message: "Sample data in demo mode",
    responseCode: 200,
    hotels: List.generate(
      limit,
      (i) => SearchResultHotel(
        propertyCode: 'SAMPLE${i + 1}',
        propertyName: 'Sample Hotel ${i + 1}',
        propertyImage: PropertyImage(
          fullUrl:
              'https://dwq3yv87q1b43.cloudfront.net/public/property/sample.jpg',
          location: 'https://dwq3yv87q1b43.cloudfront.net/public/property/',
          imageName: 'sample.jpg',
        ),
        propertytype: 'Hotel',
        propertyStar: (i % 5) + 1,
        propertyPoliciesAndAmmenities: PropertyPolicies(
          cancelPolicy: 'Free cancellation before check-in',
          refundPolicy: '100% refund on cancellation',
          childPolicy: 'Children welcome',
          petsAllowed: false,
          coupleFriendly: true,
          suitableForChildren: true,
          freeWifi: true,
          freeCancellation: true,
          payAtHotel: i % 2 == 0,
          payNow: i % 2 == 1,
        ),
        propertyAddress: PropertyAddress(
          street: 'Sample Street',
          city: 'Mumbai',
          state: 'Maharashtra',
          country: 'India',
          zipcode: '400001',
          latitude: 19.0760 + (i * 0.01),
          longitude: 72.8777 + (i * 0.01),
        ),
        propertyUrl:
            'https://mytravaly.com/hotels/hotel-details/?hotelid=SAMPLE${i + 1}',
        roomName: 'Deluxe Room',
        numberOfAdults: adults,
        markedPrice: Price(
          amount: 2000.0 + i * 100,
          displayAmount: '₹${2000 + i * 100}',
          currencyAmount: '${2000 + i * 100}',
          currencySymbol: '₹',
        ),
        propertyMaxPrice: Price(
          amount: 2000.0 + i * 100,
          displayAmount: '₹${2000 + i * 100}',
          currencyAmount: '${2000 + i * 100}',
          currencySymbol: '₹',
        ),
        propertyMinPrice: Price(
          amount: 1800.0 + i * 100,
          displayAmount: '₹${1800 + i * 100}',
          currencyAmount: '${1800 + i * 100}',
          currencySymbol: '₹',
        ),
        availableDeals: [
          Deal(
            headerName: 'Direct Booking',
            websiteUrl:
                'https://mytravaly.com/hotels/hotel-details/?hotelid=SAMPLE${i + 1}',
            dealType: 'direct',
            price: Price(
              amount: 1800.0 + i * 100,
              displayAmount: '₹${1800 + i * 100}',
              currencyAmount: '${1800 + i * 100}',
              currencySymbol: '₹',
            ),
          ),
        ],
        subscriptionStatus: false,
        propertyView: 0,
        isFavorite: false,
        googleReview: GoogleReview(
          overallRating: 4.0 + (i % 10) * 0.1,
          totalUserRating: 100 + i * 10,
          withoutDecimal: 4,
        ),
      ),
    ),
    excludedHotels: [],
    excludedSearchType: ['street'],
  );
}
