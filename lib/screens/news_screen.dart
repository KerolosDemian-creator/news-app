import 'package:flutter/material.dart';
import 'package:news/data/data.dart';
import 'package:news/widgets/post_item.dart';

class NewsScreen extends StatelessWidget {
  const NewsScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Color(0xff1E293B),

      body: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 32),
        child: Column(
          children: [
            TextFormField(
              decoration: InputDecoration(
                hint: Text(
                  'Search',
                  style: TextStyle(color: Color(0xff1E293B), fontSize: 20),
                ),
                enabledBorder: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(15),
                ),
                focusedBorder: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(15),
                ),
                fillColor: Color(0xff94A3B8),
                filled: true,
              ),
            ),
            const SizedBox(height: 15),
            Expanded(
              child: FutureBuilder(
                future: fetchNews('a'),
                builder: (context, snapshot) {
                  if (snapshot.connectionState == ConnectionState.waiting) {
                    return const Center(child: CircularProgressIndicator());
                  }
                  if (snapshot.hasError) {
                    return Center(child: Text('Error : ${snapshot.error}'));
                  }
                  if (!snapshot.hasData) {
                    return const Center(child: Text('No Posts found'));
                  }
                  final articles = snapshot.data;

                  return Container(
                    child: ListView.builder(
                      physics: const ClampingScrollPhysics(),
                      itemBuilder: (context, index) {
                        return PostItem(
                          sourceName: articles[index]['source']['name'] ?? '',
                          title: articles[index]['title'] ?? '',
                          imageUrl: articles[index]['urlToImage'] ?? '',
                          author: articles[index]['author'] ?? '',
                          description: articles[index]['description'] ?? '',
                        );
                      },
                      itemCount: articles.length,
                    ),
                  );
                },
              ),
            ),
          ],
        ),
      ),
    );
  }
}
