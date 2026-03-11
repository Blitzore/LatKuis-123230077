import 'package:flutter/material.dart';
import 'package:url_launcher/url_launcher.dart'; 
import '../models/movie_model.dart';

class MovieDetailPage extends StatelessWidget {
  final MovieModel movieData;

  const MovieDetailPage({super.key, required this.movieData});

  Future<void> _launchURL(BuildContext context) async {
    final Uri url = Uri.parse(movieData.movieUrl); 
    if (await canLaunchUrl(url)) {
      await launchUrl(url); 
    } else {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text('Gagal membuka Wikipedia')),
      );
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Movie Details'), 
        centerTitle: true, 
      ),
      body: SingleChildScrollView(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const SizedBox(height: 16), 

            Image.network(
              movieData.imgUrl,
              width: double.infinity,
              height: 500,
              fit: BoxFit.fill, 
              errorBuilder: (context, error, stackTrace) => const SizedBox(
                height: 500, child: Center(child: Icon(Icons.movie, size: 100)),
              ),
            ),
            
            Padding(
              padding: const EdgeInsets.all(16.0),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    '${movieData.title} (${movieData.year})',
                    style: const TextStyle(fontSize: 22, fontWeight: FontWeight.bold),
                  ),
                  const SizedBox(height: 4),

                  Text(
                    'Directed by ${movieData.director}',
                    style: const TextStyle(fontSize: 14, color: Colors.grey),
                  ),
                  const SizedBox(height: 16),

                  Text(
                    movieData.synopsis,
                    textAlign: TextAlign.justify,
                    style: const TextStyle(fontSize: 14),
                  ),
                  const SizedBox(height: 16),

                  Text(
                    'Genre: ${movieData.genre}',
                    style: const TextStyle(fontSize: 14, fontWeight: FontWeight.bold),
                  ),
                  const SizedBox(height: 4),
                  Text(
                    'Casts: ${movieData.casts.join(', ')}',
                    style: const TextStyle(fontSize: 14, fontWeight: FontWeight.bold),
                  ),
                  const SizedBox(height: 24),

                  Row(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      const Icon(Icons.star, color: Colors.amber, size: 28),
                      const SizedBox(width: 8),
                      Text(
                        'Rated ${movieData.rating}/10',
                        style: const TextStyle(fontSize: 16, fontWeight: FontWeight.bold),
                      ),
                    ],
                  ),
                  const SizedBox(height: 24),

                  SizedBox(
                    width: double.infinity,
                    height: 50,
                    child: ElevatedButton(
                      onPressed: () => _launchURL(context),
                      style: ElevatedButton.styleFrom(
                        backgroundColor: Colors.grey[300], 
                        foregroundColor: Colors.black87, 
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(4), 
                        ),
                      ),
                      child: const Text('Go to Wikipedia', style: TextStyle(fontWeight: FontWeight.bold)),
                    ),
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}