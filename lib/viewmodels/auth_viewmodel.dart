import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:mytravaly/core/services/apiservice/api_service_library.dart';
import 'package:mytravaly/core/utils/utils_library.dart';
import 'package:mytravaly/view/home/home_view.dart';
import 'package:mytravaly/viewmodels/home_viewmodel.dart';
import 'package:provider/provider.dart';

class AuthViewModel extends ChangeNotifier {
  bool _isLoading = false;
  String? _error;

  bool get isLoading => _isLoading;
  String? get error => _error;

  /// Visitor token (if available)
  String? get visitorToken => ApiConfig.visitorToken;

  /// Simulate Google sign-in and register device
  Future<bool> signInAndRegister(BuildContext context) async {
    _isLoading = true;
    _error = null;
    notifyListeners();

    try {
      await registerDevice();
      _isLoading = false;
      notifyListeners();
      initalHomeViewLoad(context);
      return true;
    } catch (e) {
      _isLoading = false;
      _error = e.toString();
      notifyListeners();
      return false;
    }
  }

  void initalHomeViewLoad(BuildContext context) {
    context.go(HomeView.routeName);
    HomeViewModel homeViewModel = Provider.of<HomeViewModel>(
      context,
      listen: false,
    );
    homeViewModel.loadInitialHotels();
  }
}
