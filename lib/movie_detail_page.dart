import 'package:flutter/material.dart';
import 'movie_service.dart';

class MovieDetailPage extends StatefulWidget {
  final Map<String, dynamic> movie;
  final String movieId;

  MovieDetailPage({required this.movie, required this.movieId});

  @override
  _MovieDetailPageState createState() => _MovieDetailPageState();
}

class _MovieDetailPageState extends State<MovieDetailPage> {
  Map<String, dynamic>? movieDetails;
  bool isLoading = true;
  String errorMessage = '';

  @override
  void initState() {
    super.initState();
    _loadMovieDetails();
  }

  void _loadMovieDetails() async {
    try {
      final movieService = MovieService();
      final details = await movieService.getMovieDetails(widget.movieId);
      setState(() {
        movieDetails = details;
        isLoading = false;
      });
    } catch (e) {
      setState(() {
        errorMessage = e.toString();
        isLoading = false;
      });
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text(widget.movie['Title'] ?? 'Movie Detail')),
      body: isLoading
          ? Center(child: CircularProgressIndicator())
          : errorMessage.isNotEmpty
              ? Center(child: Text('Error: $errorMessage'))
              : Padding(
                  padding: EdgeInsets.all(16.0),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      if (movieDetails?['Poster'] != null && movieDetails!['Poster'] != 'N/A')
                        Image.network(movieDetails!['Poster'], height: 200, fit: BoxFit.cover),
                      SizedBox(height: 16),
                      Text(movieDetails?['Title'] ?? 'Unknown Title', style: TextStyle(fontSize: 24, fontWeight: FontWeight.bold)),
                      SizedBox(height: 8),
                      Text('Year: ${movieDetails?['Year'] ?? 'Unknown'}', style: TextStyle(fontSize: 16)),
                      SizedBox(height: 8),
                      Text('Genre: ${movieDetails?['Genre'] ?? 'Unknown'}', style: TextStyle(fontSize: 16)),
                      SizedBox(height: 16),
                      Text('Plot: ${movieDetails?['Plot'] ?? 'No plot available'}', style: TextStyle(fontSize: 16)),
                      SizedBox(height: 16),
                      ElevatedButton(
                        onPressed: () {}, // Placeholder for trailer
                        child: Text('Trailer'),
                      ),
                    ],
                  ),
                ),
    );
  }
}
