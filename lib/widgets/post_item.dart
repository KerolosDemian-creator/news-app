import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';

class PostItem extends StatelessWidget {
  const PostItem({
    super.key,
    required this.sourceName,
    required this.title,
    required this.imageUrl,
    required this.author,
    required this.description,
  });
  final String sourceName;
  final String title;
  final String imageUrl;
  final String author;
  final String description;

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: () {
        Navigator.pushNamed(
          context,
          'details_screen',
          arguments: {
            'imageUrl': imageUrl,
            'title': title,
            'sourceName': sourceName,
            'description': description,
            'author': author,
          },
        );
      },
      child: Padding(
        padding: const EdgeInsets.only(bottom: 16),
        child: Container(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                sourceName,
                style: GoogleFonts.lato(
                  fontSize: 25,
                  fontWeight: FontWeight.w700,
                  color: const Color(0xffE5E7EB),
                ),
              ),
              Card(
                elevation: 10,
                shadowColor: Colors.grey.shade300,
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(9),
                ),
                child: Image.network(
                  imageUrl ?? '',
                  errorBuilder: (context, error, stackTrace) {
                    return Image.asset(
                      'assets/images/pexels-brotin-biswas-158640-518543.jpg',
                    );
                  },
                ),
              ),
              const SizedBox(height: 8),
              Text(
                title,
                style: GoogleFonts.lato(
                  fontSize: 14,
                  letterSpacing: 1,
                  color: const Color(0xff94A3B8),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
