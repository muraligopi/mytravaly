import 'package:mytravaly/core/services/apiservice/api_service_library.dart';
import 'package:mytravaly/core/utils/utils_library.dart';

// Future<void> registerDevice() async {
//   try {
//     final deviceInfo = await _getDeviceInfo();
//     final response = await http.post(
//       Uri.parse(baseUrl),
//       headers: {'authtoken': authToken},
//       body: jsonEncode({
//         'action': 'deviceRegister',
//         'deviceRegister': deviceInfo,
//       }),
//     );

//     if (response.statusCode == 201) {
//       final data = jsonDecode(response.body);
//       _visitorToken = data['data']['visitorToken'];
//     }
//   } catch (e) {
//     // Ignore registration errors in demo mode
//     _visitorToken = 'demo-visitor-token';
//   }
// }


Future<void> registerDevice() async {
  final deviceInfo = await GetDeviceInfo.getDeviceInfo();

  dynamic response;

  await BaseApiService.postRequest(
    isNeedToShowIOLog: true,
    postApiHeader: {'authtoken': ApiConfig.authToken},
    successState: () async {
      ApiConfig.visitorToken = response['data']['visitorToken'];
    },
    unAuthorisedState: () async {},
    unknownState: () async {
      customLog(response['message'] ?? 'Error occured');
    },
    json: (v) => response = v,
    postApiReuestBody: {
      'action': 'deviceRegister',
      'deviceRegister': deviceInfo,
    },
  );
}
