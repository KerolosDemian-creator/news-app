import 'package:flutter/material.dart';
import 'package:news/data/data.dart';
import 'package:news/widgets/post_item.dart';
import 'package:google_fonts/google_fonts.dart';

class CategoryScreen extends StatelessWidget {
  const CategoryScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final String query = ModalRoute.of(context)!.settings.arguments as String;
    return Scaffold(
      backgroundColor: Color(0xff1E293B),
      appBar: AppBar(
        backgroundColor: Color(0xff0F172A),
        title: Text(
          query,
          textAlign: TextAlign.center,
          style: GoogleFonts.lato(
            fontSize: 25,
            fontWeight: FontWeight.w600,
            color: Colors.white,
          ),
        ),
        leading: IconButton(
          onPressed: () {
            Navigator.pop(context);
          },
          icon: const Icon(Icons.arrow_back, color: Color(0xff94A3B8)),
        ),
      ),
      body: FutureBuilder(
        future: fetchNews(query),
        builder: (context, snapshot) {
          if (snapshot.connectionState == ConnectionState.waiting) {
            return const Center(child: CircularProgressIndicator());
          }
          if (snapshot.hasError) {
            return Center(child: Text('Error : ${snapshot.error}'));
          }
          if (!snapshot.hasData) {
            return const Center(child: Text('No posts found'));
          }
          final post = snapshot.data;

          return Padding(
            padding: const EdgeInsets.all(8.0),
            child: Expanded(
              child: ListView.builder(
                itemBuilder: (context, index) {
                  return PostItem(
                    sourceName: post[index]['source']['name'] ?? '',
                    title: post[index]['title'] ?? '',
                    imageUrl: post[index]['urlToImage'] ?? '',
                    author: post[index]['author'] ?? '',
                    description: post[index]['description'] ?? '',
                  );
                },
                itemCount: post.length,
              ),
            ),
          );
        },
      ),
    );
  }
}
