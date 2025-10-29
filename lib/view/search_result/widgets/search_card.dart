import 'package:flutter/material.dart';
import 'package:mytravaly/models/search_response.dart';
import 'package:url_launcher/url_launcher.dart';

class SearchCard extends StatelessWidget {
  const SearchCard({super.key, required this.hotel});

  final SearchResultHotel hotel;

  @override
  Widget build(BuildContext context) {
    return Card(
      margin: const EdgeInsets.symmetric(vertical: 4, horizontal: 8),
      child: InkWell(
        onTap: () {
          if (hotel.propertyUrl.isNotEmpty) {
            launchUrl(Uri.parse(hotel.propertyUrl));
          }
        },
        child: Padding(
          padding: const EdgeInsets.all(8.0),
          child: Row(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              // Hotel image
              hotel.propertyImage.fullUrl.isNotEmpty
                  ? ClipRRect(
                    borderRadius: BorderRadius.circular(4),
                    child: Image.network(
                      hotel.propertyImage.fullUrl,
                      width: 80,
                      height: 80,
                      fit: BoxFit.cover,
                      loadingBuilder: (context, child, loadingProgress) {
                        if (loadingProgress == null) return child;
                        return Container(
                          width: 80,
                          height: 80,
                          color: Colors.grey[200],
                          child: const Center(
                            child: CircularProgressIndicator(),
                          ),
                        );
                      },
                      errorBuilder: (context, error, stackTrace) {
                        return Container(
                          width: 80,
                          height: 80,
                          color: Colors.grey[100],
                          child: const Icon(Icons.hotel, size: 40),
                        );
                      },
                    ),
                  )
                  : Container(
                    width: 80,
                    height: 80,
                    color: Colors.grey[100],
                    child: const Icon(Icons.hotel, size: 40),
                  ),
              const SizedBox(width: 12),
              // Hotel details
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      hotel.propertyName,
                      style: const TextStyle(
                        fontWeight: FontWeight.bold,
                        fontSize: 16,
                      ),
                    ),
                    const SizedBox(height: 4),
                    Text(
                      '${hotel.propertyAddress.city}, ${hotel.propertyAddress.state}',
                      style: TextStyle(color: Colors.grey[700], fontSize: 14),
                    ),
                    const SizedBox(height: 8),
                    Row(
                      children: [
                        Text(
                          hotel.propertyMinPrice.displayAmount,
                          style: const TextStyle(
                            fontWeight: FontWeight.bold,
                            color: Colors.green,
                            fontSize: 16,
                          ),
                        ),
                        if (hotel.markedPrice.amount >
                            hotel.propertyMinPrice.amount) ...[
                          const SizedBox(width: 8),
                          Text(
                            hotel.markedPrice.displayAmount,
                            style: TextStyle(
                              decoration: TextDecoration.lineThrough,
                              color: Colors.grey[600],
                              fontSize: 14,
                            ),
                          ),
                        ],
                        if (hotel.googleReview != null) ...[
                          const Spacer(),
                          Row(
                            mainAxisSize: MainAxisSize.min,
                            children: [
                              const Icon(
                                Icons.star,
                                color: Colors.amber,
                                size: 16,
                              ),
                              const SizedBox(width: 2),
                              Text(
                                hotel.googleReview!.overallRating.toString(),
                                style: const TextStyle(
                                  fontWeight: FontWeight.bold,
                                  fontSize: 14,
                                ),
                              ),
                              const SizedBox(width: 4),
                              Text(
                                '(${hotel.googleReview!.totalUserRating})',
                                style: TextStyle(
                                  color: Colors.grey[600],
                                  fontSize: 12,
                                ),
                              ),
                            ],
                          ),
                        ],
                      ],
                    ),
                  ],
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
