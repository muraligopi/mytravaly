class SearchCriteria {
  final String checkIn;
  final String checkOut;
  final int rooms;
  final int adults;
  final int children;
  final String searchType;
  final List<String> searchQuery;
  final List<String> accommodation;
  final List<String> arrayOfExcludedSearchType;
  final String highPrice;
  final String lowPrice;
  final int limit;
  final List<String> preloaderList;
  final String currency;
  final int rid;

  SearchCriteria({
    required this.checkIn,
    required this.checkOut,
    required this.rooms,
    required this.adults,
    required this.children,
    this.searchType = 'hotelIdSearch',
    required this.searchQuery,
    this.accommodation = const ['all', 'hotel'],
    this.arrayOfExcludedSearchType = const ['street', 'city', 'state', 'country'],
    this.highPrice = '3000000',
    this.lowPrice = '0',
    this.limit = 10,
    this.preloaderList = const [],
    this.currency = 'INR',
    this.rid = 0,
  });

  Map<String, dynamic> toJson() => {
        'checkIn': checkIn,
        'checkOut': checkOut,
        'rooms': rooms,
        'adults': adults,
        'children': children,
        'searchType': searchType,
        'searchQuery': searchQuery,
        'accommodation': accommodation,
        'arrayOfExcludedSearchType': arrayOfExcludedSearchType,
        'highPrice': highPrice,
        'lowPrice': lowPrice,
        'limit': limit,
        'preloaderList': preloaderList,
        'currency': currency,
        'rid': rid,
      };
}