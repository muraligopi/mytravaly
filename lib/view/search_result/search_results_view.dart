import 'package:flutter/material.dart';
import 'package:mytravaly/view/home/widgets/search_bar.dart';
import 'package:mytravaly/view/search_result/widgets/load_more_button.dart';
import 'package:mytravaly/view/search_result/widgets/search_card.dart';
import 'package:mytravaly/viewmodels/search_results_viewmodel.dart';
import 'package:provider/provider.dart';

class SearchResultsView extends StatefulWidget {
  static const routeName = '/search-results';
  const SearchResultsView({super.key});

  @override
  State<SearchResultsView> createState() => _SearchResultsViewState();
}

class _SearchResultsViewState extends State<SearchResultsView> {
  final ScrollController _scrollController = ScrollController();

  @override
  void initState() {
    super.initState();
    _scrollController.addListener(_onScroll);
  }

  @override
  void dispose() {
    _scrollController.dispose();
    super.dispose();
  }

  void _onScroll() {
    if (_scrollController.position.pixels >
        _scrollController.position.maxScrollExtent - 200) {
      final vm = Provider.of<SearchResultsViewModel>(context, listen: false);
      if (!vm.isLoading && vm.hasMore) {
        vm.loadMore();
      }
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      appBar: AppBar(
        title: Row(
          children: [
            Image.asset(
              'assets/images/logo_mt.png',
              height: 40,
              fit: BoxFit.contain,
            ),
            const SizedBox(width: 8),
            const Text('Search Results', style: TextStyle(fontSize: 24)),
          ],
        ),
        toolbarHeight: 80,
      ),
      body: Consumer<SearchResultsViewModel>(
        builder:
            (context, vm, _) => Column(
              children: [
                Padding(
                  padding: const EdgeInsets.all(18.0),
                  child: CustomSearchBar(isFormSearchView: true),
                  // child: TextField(
                  //   controller: TextEditingController(text: vm.query),
                  //   decoration: const InputDecoration(
                  //     hintText: 'Search hotels...',
                  //     prefixIcon: Icon(Icons.search),
                  //   ),
                  //   onSubmitted: (v) => {vm.startSearch(v)},
                  // ),
                ),
                if (vm.error != null)
                  Padding(
                    padding: const EdgeInsets.all(8.0),
                    child: Text(
                      vm.error!,
                      style: const TextStyle(color: Colors.red),
                    ),
                  ),
                Expanded(
                  child: Padding(
                    padding: const EdgeInsets.all(10.0),
                    child:
                        vm.hotels.isEmpty && !vm.isLoading
                            ? const Center(
                              child: Text(
                                'No hotels found. Try a different search.',
                              ),
                            )
                            : Column(
                              children: [
                                Flexible(
                                  child: ListView.builder(
                                    controller: _scrollController,
                                    itemCount:
                                        vm.hotels.length +
                                        (vm.isLoading ? 1 : 0),
                                    itemBuilder: (c, i) {
                                      if (i >= vm.hotels.length) {
                                        return const Padding(
                                          padding: EdgeInsets.all(12.0),
                                          child: Center(
                                            child: CircularProgressIndicator(),
                                          ),
                                        );
                                      }
                                      final hotel = vm.hotels[i];

                                      if (vm.hotels.length - 1 == i) {
                                        return Column(
                                          children: [
                                            SearchCard(hotel: hotel),
                                            LoadMoreButton(),
                                          ],
                                        );
                                      } else {
                                        return SearchCard(hotel: hotel);
                                      }
                                    },
                                  ),
                                ),
                              ],
                            ),
                  ),
                ),
              ],
            ),
      ),
    );
  }
}
