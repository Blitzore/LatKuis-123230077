import 'package:flutter/material.dart';
import '../models/movie_model.dart';
import 'movie_detail_page.dart';

class MovieListPage extends StatefulWidget {
  final String username;
  
  const MovieListPage({super.key, required this.username});

  @override
  State<MovieListPage> createState() => _MovieListPageState();
}

class _MovieListPageState extends State<MovieListPage> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text('Welcome, ${widget.username}!'), 
        automaticallyImplyLeading: false,
      ),

      body: ListView.builder(
        itemCount: movieList.length,
        itemBuilder: (context, index) {
          final movie = movieList[index];

          return Card(
            margin: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
            elevation: 2,
            child: InkWell(
              onTap: () {
                Navigator.push(
                  context,
                  MaterialPageRoute(
                    builder: (context) => MovieDetailPage(movieData: movie),
                  ),
                );
              },
              child: Padding(
                padding: const EdgeInsets.all(12.0), 
                child: Row(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    ClipRRect(
                      borderRadius: BorderRadius.circular(4),
                      child: Image.network(
                        movie.imgUrl,
                        width: 80,
                        height: 80, 
                        fit: BoxFit.fill,
                        errorBuilder: (context, error, stackTrace) => const SizedBox(
                          width: 80, height: 80, child: Icon(Icons.movie, size: 40),
                        ),
                      ),
                    ),
                    const SizedBox(width: 16), // Memberi jarak antara gambar dan teks
                    
                    // --- BAGIAN TENGAH: Teks ---
                    Expanded(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(
                            '${movie.title} (${movie.year})',
                            style: const TextStyle(fontSize: 16, fontWeight: FontWeight.bold),
                          ),
                          const SizedBox(height: 8),
                          Text(movie.genre, style: const TextStyle(color: Colors.grey)),
                          const SizedBox(height: 8),
                          Row(
                            children: [
                              const Icon(Icons.star, color: Colors.amber, size: 20),
                              const SizedBox(width: 4),
                              Text(
                                '${movie.rating}/10', 
                                style: const TextStyle(fontWeight: FontWeight.w500)
                              ),
                            ],
                          ),
                        ],
                      ),
                    ),

                    IconButton(
                      icon: Icon(
                        movie.isSaved ? Icons.bookmark : Icons.bookmark_border,
                        color: movie.isSaved ? Colors.blue : Colors.grey,
                      ),
                      onPressed: () {
                        setState(() {
                          movie.isSaved = !movie.isSaved;
                        });
                      },
                    ),
                  ],
                ),
              ),
            ),
          );
        }
      ),
    );
  }
}
