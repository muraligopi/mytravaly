import 'package:flutter/material.dart';
import 'package:mytravaly/core/services/apiservice/api_service_library.dart';
import '../models/search_response.dart';

class SearchResultsViewModel extends ChangeNotifier {
  final List<SearchResultHotel> _hotels = [];
  bool _isLoading = false;
  bool _hasMore = true;
  String? _error;
  String _query = '';
  DateTime? _checkIn;
  DateTime? _checkOut;
  int _rooms = 1;
  int _adults = 2;
  int _children = 0;
  bool isLoadMoreClicked = false;
  String lastQuery = '';

  List<SearchResultHotel> get hotels => _hotels;
  bool get isLoading => _isLoading;
  bool get hasMore => _hasMore;
  String? get error => _error;
  String get query => _query;

  void setSearchParameters({
    required String query,
    DateTime? checkIn,
    DateTime? checkOut,
    int rooms = 1,
    int adults = 2,
    int children = 0,
  }) {
    _query = query;
    _checkIn = checkIn;
    _checkOut = checkOut;
    _rooms = rooms;
    _adults = adults;
    _children = children;
    _hotels.clear();
    _hasMore = true;
    _error = null;
    notifyListeners();

    loadMore(); // Start initial load
  }

  void startSearch(String query,) {
     final value = query.trim();
           
    if (value.isEmpty) return;
    lastQuery = value;

    setSearchParameters(query: value);
  }

  void setIsLoadMoreClicked({required bool value}) {
    isLoadMoreClicked = value;
    notifyListeners();
  }

  Future<void> loadMore() async {
    if (_isLoading || !_hasMore) return;

    _isLoading = true;
    notifyListeners();

    try {
      final now = DateTime.now();
      final tomorrow = now.add(const Duration(days: 1));

      final result = await searchHotels(
        checkIn: (_checkIn ?? now).toIso8601String().split('T')[0],
        checkOut: (_checkOut ?? tomorrow).toIso8601String().split('T')[0],
        rooms: _rooms,
        adults: _adults,
        children: _children,
        searchQuery: [_query],
        limit: 10,
      );

      if (result.hotels.isEmpty) {
        _hasMore = false;
      } else {
        _hotels.addAll(result.hotels);
      }
      _error = null;
    } catch (e) {
      _error = e.toString();
      _hasMore = false;
    } finally {
      _isLoading = false;
      notifyListeners();
    }
  }

  void reset() {
    setIsLoadMoreClicked(value: false);
    _hotels.clear();
    _hasMore = true;
    _isLoading = false;
    _error = null;
    _query = '';
    notifyListeners();
  }
}
