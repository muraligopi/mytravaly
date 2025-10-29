import 'dart:convert';
import 'package:http/http.dart' as http;
import 'package:mytravaly/core/utils/utils_library.dart';

// class ApiService {
//   // Make ApiService a singleton so the visitor token persists across the app
//   static final ApiService _instance = ApiService._internal();
//   factory ApiService() => _instance;
//   ApiService._internal();

//   String? _visitorToken;

//   /// Search hotels with detailed criteria

//   /// Get popular property list (used on home view)
// }

class BaseApiService {
  static final BaseApiService _instance = BaseApiService._internal();
  factory BaseApiService() => _instance;
  BaseApiService._internal();

  static String baseUrl = 'https://api.mytravaly.com/public/v1/';

  Future<http.Response> getRequest({
    required Map<String, String> getApiHeader,
    required Future<void> Function() successState,
    Future<void> Function()? unAuthorisedState,
    Future<void> Function()? timeOutState,
    Future<void> Function()? noInternetState,
    Future<void> Function()? unknownState,
    required void Function(dynamic) json,
    Duration requestTimeout = const Duration(seconds: 60),
  }) async {
    http.Response response;

    try {
      response = await http
          .get(Uri.parse(baseUrl), headers: getApiHeader)
          .timeout(
            requestTimeout,
            onTimeout:
                () => http.Response(jsonEncode({"message": "timeout"}), 408),
          );
    } catch (e, stackTrace) {
      // Return a fallback response for error cases
      customLog( "GET API call exception: $e $stackTrace");
      response = http.Response(
        jsonEncode({"message": "unknownError", "error": e.toString()}),
        502,
      );
    }

    // Handling response state
    try {
      printApiRequestLog(
        apiHeader: getApiHeader,
        apiUri: Uri.parse(baseUrl).toString(),
        apiRequestBody: "",
        requestTime: DateTime.now(),
        responseTime: DateTime.now(),
        responseBody: response.body,
        responseCode: response.statusCode.toString(),
      );
      dynamic jsonResponse = jsonDecode(response.body);
      json.call(jsonResponse);

      if (response.statusCode == 200) {
        await successState();
      } else if (response.statusCode == 401) {
        if (unAuthorisedState != null) {
          await unAuthorisedState();
        }
      } else if (response.statusCode == 408) {
        if (timeOutState != null) {
          await timeOutState();
        }
      } else if (response.statusCode == 502) {
        if (noInternetState != null) {
          await noInternetState();
        }
      } else {
        if (unknownState != null) {
          await unknownState();
        }
      }
    } catch (exception, stackTrace) {
      // Log error while handling the response
      customLog(
       "Error while handling GET response: $exception $stackTrace",
      );
      if (unknownState != null) {
        await unknownState();
      }
    }

    // Returning the HTTP response after handling all scenarios
    return response;
  }

  static Future<http.Response> postRequest({
    String? postApiUri,
    required Map<String, String> postApiHeader,
    required dynamic postApiReuestBody,
    required Future<void> Function() successState,
    Future<void> Function()? unAuthorisedState,
    Future<void> Function()? timeOutState,
    Future<void> Function()? noInternetState,
    Future<void> Function()? unknownState,
    Future<void> Function()? notFoundState,
    required void Function(dynamic) json,
    Duration requestTimeout = const Duration(seconds: 60),
    bool showLoader = true,
    bool isNeedToShowIOLog = false,
  }) async {
    http.Response response;

    DateTime requestTime = DateTime.now();

    try {
      // Make the POST request with timeout
      response = await http
          .post(
            Uri.parse(baseUrl),
            headers: postApiHeader,
            body: jsonEncode(postApiReuestBody),
          )
          .timeout(
            requestTimeout,
            onTimeout:
                () => http.Response(jsonEncode({"message": "timeout"}), 408),
          );
    } on Exception catch (e, stackTrace) {
      customLog( "POST API call exception: $e $stackTrace");
      response = http.Response(
        jsonEncode({"message": "unknownError", "error": e.toString()}),
        502,
      );
    }

    try {
      dynamic jsonResponse = jsonDecode(response.body);
      json.call(jsonResponse);

      if (isNeedToShowIOLog) {
        printApiRequestLog(
          apiHeader: postApiHeader,
          apiUri: Uri.parse(baseUrl).toString(),
          apiRequestBody: postApiReuestBody,
          requestTime: requestTime,
          responseTime: DateTime.now(),
          responseBody: response.body,
          responseCode: response.statusCode.toString(),
        );
      }

      if (response.statusCode == 200 || response.statusCode == 201) {
        await successState();
      } else if (response.statusCode == 401) {
        if (unAuthorisedState != null) {
          await unAuthorisedState();
        }
      } else if (response.statusCode == 408) {
        if (timeOutState != null) {
          await timeOutState();
        }
      } else if (response.statusCode == 404) {
        if (notFoundState != null) {
          await notFoundState();
        }
      } else if (response.statusCode == 502) {
        if (noInternetState != null) {
          await noInternetState();
        }
      } else {
        if (unknownState != null) {
          await unknownState();
        }
      }
    } catch (exception, stackTrace) {
      customLog( "Error while handling response: $exception $stackTrace");
      if (unknownState != null &&
          (response.statusCode != 200 || response.statusCode != 201)) {
        await unknownState();
      }
    }

    return response;
  }
}
