  import 'package:flutter/material.dart';
import 'package:mytravaly/models/hotel.dart';
import 'package:mytravaly/view/search_result/search_results_view.dart';
import 'package:url_launcher/url_launcher.dart';

void showHotelDetails(Hotel hotel, BuildContext context) {
    showModalBottomSheet(
      context: context,
      isScrollControlled: true,
      builder: (_) => DraggableScrollableSheet(
        // backgroundColor: Colors.white,
        expand: false,
        initialChildSize: 0.6,
        maxChildSize: 0.9,
        minChildSize: 0.4,
        builder: (_, controller) => Container(
          padding: const EdgeInsets.all(16),
          decoration: const BoxDecoration(
            color: Colors.white,
            borderRadius: BorderRadius.vertical(top: Radius.circular(16)),
          ),
          child: ListView(
            controller: controller,
            children: [
              if (hotel.propertyImage.isNotEmpty)
                Image.network(
                  hotel.propertyImage,
                  height: 200,
                  width: double.infinity,
                  fit: BoxFit.cover,
                ),
              const SizedBox(height: 16),
              Text(
                hotel.propertyName,
                style: Theme.of(context).textTheme.titleLarge,
              ),
              const SizedBox(height: 8),
              Text(
                '${hotel.address.street}\n${hotel.address.city}, ${hotel.address.state} ${hotel.address.zipcode}\n${hotel.address.country}',
              ),
              if (hotel.review != null) ...[
                const SizedBox(height: 16),
                Row(
                  children: [
                    const Icon(Icons.star, color: Colors.amber),
                    const SizedBox(width: 8),
                    Text(
                      '${hotel.review!.overallRating} (${hotel.review!.totalUserRating} reviews)',
                    ),
                  ],
                ),
              ],
              const SizedBox(height: 16),
              const Text('Policies', style: TextStyle(fontWeight: FontWeight.bold)),
              const SizedBox(height: 8),
              Text(hotel.policies.cancelPolicy),
              Text(hotel.policies.refundPolicy),
              Text(hotel.policies.childPolicy),
              const SizedBox(height: 16),
              ElevatedButton(
                onPressed: () => Navigator.of(context)
                    .pushNamed(SearchResultsView.routeName, arguments: hotel.propertyName),
                child: const Text('View Similar Hotels'),
              ),
              TextButton(
                onPressed: () => launchUrl(Uri.parse(hotel.propertyUrl)),
                child: const Text('View on MyTravaly'),
              ),
            ],
          ),
        ),
      ),
    );
  }
