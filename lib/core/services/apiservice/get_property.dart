import 'package:mytravaly/core/services/apiservice/api_service_library.dart';
import 'package:mytravaly/core/utils/utils_library.dart';
import 'package:mytravaly/models/hotel.dart';

// Future<List<Hotel>> getPropertyList({
//   int limit = 10,
//   String entityType = 'Any',
//   String searchType = 'byRandom',
//   Map<String, dynamic>? searchTypeInfo,
//   String currency = 'INR',
// }) async {
//   if (_visitorToken == null) {
//     await registerDevice();
//   }

//   final body = {
//     'action': 'popularStay',
//     'popularStay': {
//       'limit': limit,
//       'entityType': entityType,
//       'filter': {
//         'searchType': searchType,
//         'searchTypeInfo': searchTypeInfo ?? {},
//       },
//       'currency': currency,
//     },
//   };

//   try {
//     final response = await http.post(
//       Uri.parse(baseUrl),
//       headers: headers,
//       body: jsonEncode(body),
//     );

//     if (response.statusCode == 200) {
//       final data = jsonDecode(response.body);
//       final list =
//           (data['data'] as List? ?? []).map((item) {
//             final m = Map<String, dynamic>.from(item as Map);

//             // Normalize propertyImage: in Hotel model it's a string URL
//             if (m['propertyImage'] is Map) {
//               m['propertyImage'] = m['propertyImage']['fullUrl'] ?? '';
//             }

//             return Hotel.fromJson(m);
//           }).toList();
//       print("hotle: ${list.first.propertyCode}");

//       return list.cast<Hotel>();
//     }

//     throw Exception('Failed to get property list: ${response.statusCode}');
//   } catch (e) {
//     // Demo/sample fallback
//     return List.generate(
//       limit,
//       (i) => Hotel(
//         propertyName: 'Sample Hotel ${i + 1}',
//         propertyStar: (i % 5) + 1,
//         propertyImage:
//             'https://dwq3yv87q1b43.cloudfront.net/public/property/sample.jpg',
//         propertyCode: 'SAMPLE${i + 1}',
//         propertyType: 'hotel',
//         address: PropertyAddress(
//           street: 'Sample Street',
//           city: 'Mumbai',
//           state: 'Maharashtra',
//           country: 'India',
//           zipcode: '400001',
//           latitude: 19.0760 + (i * 0.01),
//           longitude: 72.8777 + (i * 0.01),
//         ),
//         review: GoogleReview(
//           overallRating: 4.0 + (i % 10) * 0.1,
//           totalUserRating: 100 + i * 10,
//           withoutDecimal: 4,
//         ),
//         markedPrice: Price(
//           amount: 2000.0 + i * 100,
//           displayAmount: '₹${2000 + i * 100}',
//           currencyAmount: '${2000 + i * 100}',
//           currencySymbol: '₹',
//         ),
//         staticPrice: Price(
//           amount: 1800.0 + i * 100,
//           displayAmount: '₹${1800 + i * 100}',
//           currencyAmount: '${1800 + i * 100}',
//           currencySymbol: '₹',
//         ),
//         policies: PropertyPolicies(
//           cancelPolicy: 'Free cancellation before check-in',
//           refundPolicy: '100% refund on cancellation',
//           childPolicy: 'Children welcome',
//           petsAllowed: false,
//           coupleFriendly: true,
//           suitableForChildren: true,
//           freeWifi: true,
//           freeCancellation: true,
//           payAtHotel: i % 2 == 0,
//           payNow: i % 2 == 1,
//         ),
//         propertyUrl:
//             'https://mytravaly.com/hotels/hotel-details/?hotelid=SAMPLE${i + 1}',
//       ),
//     );
//   }
// }

Future<List<Hotel>> getPropertyList({
  int limit = 10,
  String entityType = 'Any',
  String searchType = 'byRandom',
  Map<String, dynamic>? searchTypeInfo,
  String currency = 'INR',
}) async {

  if (ApiConfig.visitorToken == "") {
    await registerDevice();
  }

  final body = {
    'action': 'popularStay',
    'popularStay': {
      'limit': limit,
      'entityType': entityType,
      'filter': {
        'searchType': searchType,
        'searchTypeInfo': searchTypeInfo ?? {},
      },
      'currency': currency,
    },
  };
  List<Hotel> hotels = [];

  dynamic response;

  await BaseApiService.postRequest(
    isNeedToShowIOLog: true,
    postApiHeader: ApiConfig.headers,
    postApiReuestBody: body,
    json: (v) => response = v,
    successState: () async {
      // await dynamicSendSuccess(response: response, isShare: isShare);
      hotels = await getPropertyListSuccessState(response: response);
    },
    timeOutState: () async {},
    noInternetState: () async {
      hotels = await getPropertyListUnknownState(
        response: response,
        limit: limit,
      );
    },
    unAuthorisedState: () async {},
    unknownState: () async {
      hotels = await getPropertyListUnknownState(
        response: response,
        limit: limit,
      );
    },
  );
  return hotels;
}

Future<List<Hotel>> getPropertyListSuccessState({
  required Map<String, dynamic> response,
}) async {
  // // Function implementation goes here

  final data = response;

  final list =
      (data['data'] as List? ?? []).map((item) {
        final m = Map<String, dynamic>.from(item as Map);

        // Normalize propertyImage: in Hotel model it's a string URL
        if (m['propertyImage'] is Map) {
          m['propertyImage'] = m['propertyImage']['fullUrl'] ?? '';
        }

        return Hotel.fromJson(m);
      }).toList();

  return list.cast<Hotel>();
}

Future<List<Hotel>> getPropertyListUnknownState({
  required Map<String, dynamic> response,
  int limit = 10,
}) async {
  // // Function implementation goes here

  return List.generate(
    limit,
    (i) => Hotel(
      propertyName: 'Sample Hotel ${i + 1}',
      propertyStar: (i % 5) + 1,
      propertyImage:
          'https://dwq3yv87q1b43.cloudfront.net/public/property/sample.jpg',
      propertyCode: 'SAMPLE${i + 1}',
      propertyType: 'hotel',
      address: PropertyAddress(
        street: 'Sample Street',
        city: 'Mumbai',
        state: 'Maharashtra',
        country: 'India',
        zipcode: '400001',
        latitude: 19.0760 + (i * 0.01),
        longitude: 72.8777 + (i * 0.01),
      ),
      review: GoogleReview(
        overallRating: 4.0 + (i % 10) * 0.1,
        totalUserRating: 100 + i * 10,
        withoutDecimal: 4,
      ),
      markedPrice: Price(
        amount: 2000.0 + i * 100,
        displayAmount: '₹${2000 + i * 100}',
        currencyAmount: '${2000 + i * 100}',
        currencySymbol: '₹',
      ),
      staticPrice: Price(
        amount: 1800.0 + i * 100,
        displayAmount: '₹${1800 + i * 100}',
        currencyAmount: '${1800 + i * 100}',
        currencySymbol: '₹',
      ),
      policies: PropertyPolicies(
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
      propertyUrl:
          'https://mytravaly.com/hotels/hotel-details/?hotelid=SAMPLE${i + 1}',
    ),
  );
}
