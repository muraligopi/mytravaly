import 'package:flutter/material.dart';
import 'package:mytravaly/viewmodels/search_results_viewmodel.dart';
import 'package:provider/provider.dart';

class LoadMoreButton extends StatelessWidget {
  const LoadMoreButton({super.key});

  @override
  Widget build(BuildContext context) {
    final isLoadMoreClicked = context.select<SearchResultsViewModel, bool>(
      (searchResultsViewModel) => searchResultsViewModel.isLoadMoreClicked,
    );
    if (isLoadMoreClicked) {
      return const SizedBox.shrink();
    } else {
      return InkWell(
        onTap: () {
          final searchResultsViewModel = context.read<SearchResultsViewModel>();
          searchResultsViewModel.loadMore();
          searchResultsViewModel.setIsLoadMoreClicked(value: true);
        },
        child: Chip(
          label: Text('Load More'),
          avatar: Icon(Icons.refresh_sharp, size: 22),
        ),
      );
    }
  }
}