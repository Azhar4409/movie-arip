import 'package:flutter/material.dart';
import 'movie_detail_page.dart';
import 'movie_service.dart';
import 'account_page.dart';
import 'search_page.dart';

class MovieSearchDelegate extends SearchDelegate<String> {
  final Function(String) onSearch;

  MovieSearchDelegate({required this.onSearch});

  @override
  List<Widget> buildActions(BuildContext context) {
    return [
      IconButton(
        icon: Icon(Icons.clear),
        onPressed: () {
          query = '';
        },
      ),
    ];
  }

  @override
  Widget buildLeading(BuildContext context) {
    return IconButton(
      icon: Icon(Icons.arrow_back),
      onPressed: () {
        close(context, '');
      },
    );
  }

  @override
  Widget buildResults(BuildContext context) {
    if (query.isNotEmpty) {
      onSearch(query);
      close(context, query);
    }
    return Container();
  }

  @override
  Widget buildSuggestions(BuildContext context) {
    return Container();
  }
}

class HomePage extends StatefulWidget {
  @override
  _HomePageState createState() => _HomePageState();
}

class _HomePageState extends State<HomePage> {
  int _selectedIndex = 0;
  final List<String> _tabs = ['FAVORITE', 'UP COMING', 'SEDANG TAYANG'];
  List<Map<String, dynamic>> movies = [];
  bool isLoading = true;
  String errorMessage = '';
  String searchQuery = '';

  @override
  void initState() {
    super.initState();
    _loadMovies();
  }

  void _loadMovies() async {
    try {
      final movieService = MovieService();
      String query;
      switch (_selectedIndex) {
        case 0: // FAVORITE
          query = 'avengers'; // Popular movies
          break;
        case 1: // UP COMING
          query = '2024'; // Recent movies
          break;
        case 2: // SEDANG TAYANG
          query = '2023'; // Current movies
          break;
        default:
          query = 'batman';
      }
      final fetchedMovies = await movieService.searchMovies(query);
      setState(() {
        movies = fetchedMovies;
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
      appBar: AppBar(
        title: Text('eXBen Movie'),
        actions: [
          IconButton(icon: Icon(Icons.search), onPressed: () {
            Navigator.push(
              context,
              MaterialPageRoute(builder: (context) => SearchPage()),
            );
          }),
          IconButton(icon: Icon(Icons.account_circle), onPressed: () {
            Navigator.push(context, MaterialPageRoute(builder: (context) => AccountPage()));
          }),
        ],
      ),
      body: Column(
        children: [
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceEvenly,
            children: _tabs.asMap().entries.map((entry) {
              int index = entry.key;
              String tab = entry.value;
              return ElevatedButton(
                onPressed: () {
                  setState(() {
                    _selectedIndex = index;
                    isLoading = true;
                    errorMessage = '';
                  });
                  _loadMovies();
                },
                style: ElevatedButton.styleFrom(
                  backgroundColor: _selectedIndex == index ? Colors.blue : Colors.grey,
                ),
                child: Text(tab),
              );
            }).toList(),
          ),
          Expanded(
            child: isLoading
                ? Center(child: CircularProgressIndicator())
                : errorMessage.isNotEmpty
                    ? Center(child: Text('Error: $errorMessage'))
                    : ListView.builder(
                        itemCount: movies.length,
                        itemBuilder: (context, index) {
                          final movie = movies[index];
                          return ListTile(
                            leading: movie['Poster'] != null && movie['Poster'] != 'N/A'
                                ? Image.network(movie['Poster'], width: 50, height: 75, fit: BoxFit.cover, errorBuilder: (context, error, stackTrace) => Icon(Icons.movie, size: 50))
                                : Icon(Icons.movie, size: 50),
                            title: Text(movie['Title'] ?? 'Unknown Title'),
                            subtitle: Text(movie['Year'] ?? 'Unknown Year'),
                            onTap: () {
                              Navigator.push(context, MaterialPageRoute(builder: (context) => MovieDetailPage(movie: movie, movieId: movie['imdbID'] ?? '')));
                            },
                          );
                        },
                      ),
          ),
        ],
      ),
    );
  }
}
