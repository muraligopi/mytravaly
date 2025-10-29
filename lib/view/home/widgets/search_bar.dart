import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:mytravaly/view/search_result/search_results_view.dart';
import 'package:mytravaly/viewmodels/search_results_viewmodel.dart';
import 'package:provider/provider.dart';

class CustomSearchBar extends StatelessWidget {
  CustomSearchBar({super.key, required this.isFormSearchView});

  final bool isFormSearchView;
  final _searchController = TextEditingController();

  @override
  Widget build(BuildContext context) {
    final searchresultViewModel = Provider.of<SearchResultsViewModel>(
      context,
      listen: false,
    );
    searchresultViewModel.lastQuery;
    return TextField(
      controller: TextEditingController(text: searchresultViewModel.query),

      decoration: InputDecoration(
        hintText: "Search by country",

        prefixIcon: Icon(Icons.search),
      ),
      onSubmitted: (value) {
        searchresultViewModel.startSearch(value.trim());
        if (!isFormSearchView) {
          context.push(SearchResultsView.routeName);
        }
      },
    );
  }
}
