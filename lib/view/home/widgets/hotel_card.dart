 import 'package:flutter/material.dart';
import 'package:mytravaly/models/hotel.dart';
import 'package:mytravaly/view/home/widgets/show_hotel_details.dart';

Widget buildHotelCard(Hotel hotel, BuildContext context) {
    return Card(
      margin: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
      child: InkWell(
        onTap: () => showHotelDetails(hotel, context),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            if (hotel.propertyImage.isNotEmpty)
              Image.network(
                hotel.propertyImage,
                height: 200,
                width: double.infinity,
                fit: BoxFit.cover,
                errorBuilder: (_, __, ___) => const SizedBox(
                  height: 200,
                  child: Center(child: Icon(Icons.hotel, size: 64)),
                ),
              ),
            Padding(
              padding: const EdgeInsets.all(12),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Row(
                    children: [
                      Expanded(
                        child: Text(
                          hotel.propertyName,
                          style: const TextStyle(
                            fontSize: 18,
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                      ),
                      if (hotel.review != null) ...[
                        const Icon(Icons.star, size: 20, color: Colors.amber),
                        const SizedBox(width: 4),
                        Text(
                          hotel.review!.overallRating.toStringAsFixed(1),
                          style: const TextStyle(fontSize: 16),
                        ),
                      ],
                    ],
                  ),
                  const SizedBox(height: 8),
                  Text(
                    '${hotel.address.city}, ${hotel.address.state}',
                    style: const TextStyle(fontSize: 14),
                  ),
                  const SizedBox(height: 8),
                  Row(
                    children: [
                      Text(
                        hotel.staticPrice.displayAmount,
                        style: const TextStyle(
                          fontSize: 20,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                      const SizedBox(width: 8),
                      if (hotel.staticPrice.amount < hotel.markedPrice.amount)
                        Text(
                          hotel.markedPrice.displayAmount,
                          style: const TextStyle(
                            decoration: TextDecoration.lineThrough,
                            color: Colors.grey,
                          ),
                        ),
                    ],
                  ),
                  const SizedBox(height: 8),
                  Wrap(
                    spacing: 8,
                    children: [
                      if (hotel.policies.freeWifi)
                        const Chip(
                          label: Text('Free WiFi'),
                          avatar: Icon(Icons.wifi, size: 16),
                        ),
                      if (hotel.policies.freeCancellation)
                        const Chip(
                          label: Text('Free Cancellation'),
                          avatar: Icon(Icons.event_busy, size: 16),
                        ),
                    ],
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }

