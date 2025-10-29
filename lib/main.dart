import 'dart:async';

import 'package:flutter/material.dart';
import 'package:mytravaly/core/utils/utils_library.dart';
import 'package:mytravaly/routes/app_routes.dart';
import 'package:provider/provider.dart';
import 'viewmodels/auth_viewmodel.dart';
import 'viewmodels/home_viewmodel.dart';
import 'viewmodels/search_results_viewmodel.dart';

void main() {
  runZonedGuarded(
    () {
      runApp(const MyTravalyApp());
    },

    (error, stackTrace) {
      // Handle uncaught errors here
      customLog('Uncaught Zone error: $error');
    },
  );
}

class MyTravalyApp extends StatelessWidget {
  const MyTravalyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MultiProvider(
      providers: [
        ChangeNotifierProvider(create: (_) => AuthViewModel()),
        ChangeNotifierProvider(create: (_) => HomeViewModel()),
        ChangeNotifierProvider(create: (_) => SearchResultsViewModel()),
      ],
      child: MaterialApp.router(
        title: 'MyTravaly',
        theme: ThemeData(
          useMaterial3: true,
          colorScheme: ColorScheme.fromSeed(seedColor: Colors.deepOrange),
        ),
        routerConfig: appRouter,
      ),
    );
  }
}
