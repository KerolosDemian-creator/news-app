import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';

class DetailsScreen extends StatelessWidget {
  const DetailsScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final Map<String, dynamic> postDetails =
        ModalRoute.of(context)!.settings.arguments as Map<String, dynamic>;
    return Stack(
      children: [
        Scaffold(
          backgroundColor: Color(0xff1E293B),
          body: Column(
            children: [
              Image.network(
                postDetails['imageUrl'] ?? '',
                errorBuilder: (context, error, stackTrace) {
                  return Image.asset(
                    'assets/images/pexels-brotin-biswas-158640-518543.jpg',
                  );
                },
              ),

              Padding(
                padding: const EdgeInsets.symmetric(
                  horizontal: 16,
                  vertical: 16,
                ),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      maxLines: 2,
                      postDetails['title'] ?? '',
                      style: GoogleFonts.inter(
                        fontSize: 20,
                        fontWeight: FontWeight.w600,
                        color: const Color(0xffE5E7EB),
                      ),
                    ),
                    const SizedBox(height: 8),

                    Text(
                      maxLines: 2,
                      postDetails['description'] ?? '',
                      style: GoogleFonts.inter(
                        fontSize: 15,
                        color: const Color(0xff94A3B8),
                        fontWeight: FontWeight.w400,
                      ),
                    ),
                    const SizedBox(height: 8),

                    Text(
                      'Source: ${postDetails['sourceName']}' ?? '',
                      style: GoogleFonts.inter(
                        fontSize: 12,
                        fontWeight: FontWeight.w300,
                        color: Colors.grey,
                      ),
                    ),
                    const SizedBox(height: 4),

                    Text(
                      'Written by: ${postDetails['author']}' ?? '',
                      style: GoogleFonts.inter(
                        fontSize: 12,
                        fontWeight: FontWeight.w300,
                        color: Colors.grey,
                      ),
                    ),
                  ],
                ),
              ),
            ],
          ),
        ),
        IconButton(
          onPressed: () {
            Navigator.pop(context);
          },
          icon: const Icon(Icons.close, color: Color(0xff0F172A), size: 30),
        ),
      ],
    );
  }
}
//  appBar: AppBar(
//         title: Text(
//           postDetails['sourceName'] ?? '',
//           style: GoogleFonts.lato(fontSize: 25, fontWeight: FontWeight.w600),
//         ),
//         centerTitle: true,
//       ),
//       body: Padding(
//         padding: const EdgeInsets.all(8.0),
//         child: Column(
//           children: [
//             SizedBox(height: 8),
//             Card(
//               elevation: 20,
//               shadowColor: Colors.grey.shade400,
//               child: Image.network(
//                 postDetails['imageUrl'] ?? '',
//                 errorBuilder: (context, error, stackTrace) {
//                   return Image.asset(
//                     'assets/images/pexels-brotin-biswas-158640-518543.jpg',
//                   );
//                 },
//               ),
//             ),
//             SizedBox(height: 8),

//             Text(postDetails['title'] ?? ''),
//             SizedBox(height: 8),

//             Text(postDetails['description'] ?? ''),
//             SizedBox(height: 8),

//             Text(postDetails['author'] ?? ''),
//           ],
//         ),
//       ),
