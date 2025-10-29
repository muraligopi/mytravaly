import 'dart:developer';

import 'package:flutter/foundation.dart';

customLog(dynamic value) {
  if (kDebugMode && value != null) {
    log(value.toString());
  }
}
