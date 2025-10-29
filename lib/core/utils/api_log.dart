import 'package:mytravaly/core/utils/custom_log.dart';

void printApiRequestLog({
  required String apiUri,
  required dynamic apiHeader,
  dynamic apiRequestBody = "",
  required DateTime requestTime,
  required DateTime responseTime,
  required dynamic responseBody,
  required String responseCode,
}) {
  final log = '''
🔹 Api Request Log
Url: $apiUri

Header:
$apiHeader

Body:
$apiRequestBody

Request Received Time: ${requestTime.toString()}
Response Received Time: ${responseTime.toString()}

Response:
$responseBody

Response Code: ${responseCode.toString()}
''';

  customLog( log);
}
