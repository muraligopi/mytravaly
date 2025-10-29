import 'package:flutter/material.dart';
import 'package:mytravaly/core/services/apiservice/api_service_library.dart';
import '../models/hotel.dart';


class HomeViewModel extends ChangeNotifier {

  bool _isLoading = false;
  List<Hotel> _hotels = [];
  String? _error;
  bool _initialized = false;

  bool get isLoading => _isLoading;
  List<Hotel> get hotels => _hotels;
  String? get error => _error;

  /// Load initial hotels
  Future<void> loadInitialHotels({int limit = 10}) async {
    if (_initialized) return;
    _initialized = true;
    _isLoading = true;
    _error = null;
    notifyListeners();

    try {
      // Use popularStay / Get Property List for the home view
      final result = await getPropertyList(
        limit: limit,
        entityType: 'Any',
        searchType: 'byRandom',
        searchTypeInfo: {},
      );
      _hotels = result;
    } catch (e) {
      _error = e.toString();
    } finally {
      _isLoading = false;
      notifyListeners();
    }
  }
}