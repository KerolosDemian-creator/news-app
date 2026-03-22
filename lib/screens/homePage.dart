import 'package:flutter/material.dart';
import 'package:news/models/category_model.dart';

import 'package:news/widgets/categoryItem.dart';
import 'package:google_fonts/google_fonts.dart';

class Homepage extends StatelessWidget {
  Homepage({super.key});

  List<CategoryModel> categories = [
    CategoryModel(
      categoryName: 'Tesla',
      categoryId: 'tesla',
      imageUrl: 'assets/images/pexels-tesla.jpg',
    ),
    CategoryModel(
      categoryName: 'Apple',
      categoryId: 'apple',
      imageUrl: 'assets/images/pexels-apple.jpg',
    ),
    CategoryModel(
      categoryName: 'Technology',
      categoryId: 'technology',
      imageUrl: 'assets/images/pexels-teck.jpg',
    ),
    CategoryModel(
      categoryName: 'Sports',
      categoryId: 'sports',
      imageUrl: 'assets/images/pexels-sports.jpg',
    ),
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Color(0xff1E293B),

      body: Column(
        children: [
          Expanded(
            child: Container(
              padding: EdgeInsets.symmetric(horizontal: 26),
              width: double.infinity,
              decoration: BoxDecoration(color: Color(0xff0F172A)),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  const SizedBox(height: 100),

                  Center(
                    child: Text(
                      'DailyScope',
                      style: GoogleFonts.kaushanScript(
                        fontSize: 50,
                        fontWeight: FontWeight.w500,
                        color: Colors.white,
                        letterSpacing: 2,
                      ),
                    ),
                  ),
                  const SizedBox(height: 50),

                  const Text(
                    'Hello',
                    style: TextStyle(
                      fontSize: 35,
                      color: Color(0xffE5E7EB),
                      letterSpacing: .5,
                    ),
                  ),
                  const SizedBox(height: 8),
                  const Text(
                    'Welcome to the world of news!',
                    style: TextStyle(
                      fontSize: 25,
                      color: Color(0xff94A3B8),
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                  const SizedBox(height: 120),
                ],
              ),
            ),
          ),
          Container(
            width: double.infinity,
            height: 400,
            padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 36),
            decoration: const BoxDecoration(
              color: Colors.white,
              borderRadius: BorderRadius.only(
                topLeft: Radius.circular(30),
                topRight: Radius.circular(30),
              ),
            ),
            child: Column(
              children: [
                Align(
                  alignment: Alignment.topLeft,
                  child: Text(
                    'Trending Topics today',
                    style: GoogleFonts.lato(
                      fontSize: 20,
                      fontWeight: FontWeight.w700,
                      color: Color(0xff0F172A),
                    ),
                  ),
                ),
                const SizedBox(height: 12),
                Container(
                  height: 210,
                  child: ListView.builder(
                    itemBuilder: (context, index) {
                      return Padding(
                        padding: const EdgeInsets.symmetric(horizontal: 4),
                        child: Categoryitem(category: categories[index]),
                      );
                    },
                    itemCount: categories.length,
                    scrollDirection: Axis.horizontal,
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
