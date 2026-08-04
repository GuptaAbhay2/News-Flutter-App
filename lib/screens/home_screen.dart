import 'package:flutter/material.dart';
import 'category_screen.dart';
import 'bookmarks_screen.dart';
import 'search_screen.dart'; 

class HomeScreen extends StatelessWidget {
  const HomeScreen({super.key});

  final List<String> categories = const [
    'General', 'Business', 'Technology', 
    'Health', 'Science', 'Sports', 'Entertainment'
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('News Categories'),
        actions: [

          IconButton(
            icon: const Icon(Icons.search),
            tooltip: 'Search News',
            onPressed: () {
              Navigator.push(
                context,
                MaterialPageRoute(
                  builder: (context) => const SearchScreen(),
                ),
              );
            },
          ),

          IconButton(
            icon: const Icon(Icons.bookmark),
            tooltip: 'Saved Articles',
            onPressed: () {
              Navigator.push(
                context,
                MaterialPageRoute(
                  builder: (context) => const BookmarksScreen(),
                ),
              );
            },
          ),
        ],
      ),
      body: ListView.builder(
        itemCount: categories.length,
        itemBuilder: (context, index) {
          return Card(
            margin: const EdgeInsets.all(8.0),
            child: ListTile(
              title: Text(categories[index], style: const TextStyle(fontSize: 18)),
              trailing: const Icon(Icons.arrow_forward_ios),
              onTap: () {
                Navigator.push(
                  context,
                  MaterialPageRoute(
                    builder: (context) => CategoryScreen(category: categories[index].toLowerCase()),
                  ),
                );
              },
            ),
          );
        },
      ),
    );
  }
}