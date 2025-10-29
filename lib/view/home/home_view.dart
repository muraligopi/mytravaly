import 'package:flutter/material.dart';
import 'package:mytravaly/view/home/widgets/hotel_card.dart';
import 'package:mytravaly/view/home/widgets/search_bar.dart';
import 'package:mytravaly/viewmodels/home_viewmodel.dart';
import 'package:provider/provider.dart';

class HomeView extends StatelessWidget {
  static const routeName = '/home';
  const HomeView({super.key});

  @override
  Widget build(BuildContext context) {
    final vm = Provider.of<HomeViewModel>(context);

    return Scaffold(
      backgroundColor: Colors.grey[100],
      appBar: AppBar(
        title: Row(
          children: [
            Image.asset(
              'assets/images/logo_mt.png',
              height: 40,
              fit: BoxFit.contain,
            ),
            const SizedBox(width: 8),
            const Text('MyTravaly', style: TextStyle(fontSize: 24)),
          ],
        ),
        toolbarHeight: 80,
        actions: [IconButton(onPressed: () {}, icon: const Icon(Icons.logout))],
      ),
      body: Column(
        children: [
          Padding(
            padding: const EdgeInsets.all(8.0),
            child: CustomSearchBar(isFormSearchView: false,),
          ),
          const SizedBox(height: 16),
          Expanded(
            child:
                vm.isLoading
                    ? const Center(child: CircularProgressIndicator())
                    : vm.hotels.isEmpty
                    ? const Center(child: Text('No hotels found'))
                    : ListView.builder(
                      itemCount: vm.hotels.length,
                      itemBuilder:
                          (context, index) =>
                              buildHotelCard(vm.hotels[index], context),
                    ),
          ),
        ],
      ),
    );
  }
}
