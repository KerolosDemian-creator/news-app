import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:news/models/category_model.dart';

class Categoryitem extends StatelessWidget {
  Categoryitem({super.key, required this.category});

  final CategoryModel category;

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        GestureDetector(
          onTap: () {
            Navigator.pushNamed(
              context,
              'category_screen',
              arguments: category.categoryId,
            );
          },
          child: Card(
            clipBehavior: Clip.antiAlias,
            shape: RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(4),
            ),
            shadowColor: Colors.grey.shade100,
            elevation: 7,
            child: Container(
              alignment: Alignment.bottomCenter,
              width: 200,
              height: 200,
              decoration: BoxDecoration(
                image: DecorationImage(
                  image: AssetImage(category.imageUrl),
                  fit: BoxFit.cover,
                ),
              ),
              child: Container(
                width: double.infinity,
                height: 30,
                decoration: BoxDecoration(color: Colors.white.withOpacity(.5)),
                child: Text(
                  category.categoryName,
                  textAlign: TextAlign.center,
                  style: GoogleFonts.inter(
                    fontSize: 16,
                    fontWeight: FontWeight.w600,
                    color: const Color(0xff212529),
                  ),
                ),
              ),
            ),
          ),
        ),
      ],
    );
  }
}
