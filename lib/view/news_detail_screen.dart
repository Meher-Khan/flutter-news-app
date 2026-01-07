import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';



class NewsDetailScreen extends StatefulWidget {
  final String newImage, newsTitle, newsDate, author, description, content, source;
  const NewsDetailScreen({super.key,
  required this.newImage,
    required this.newsTitle,
    required this.newsDate,
    required this.author,
    required this.description,
    required this.content,
    required this.source,
  });

  @override
  State<NewsDetailScreen> createState() => _NewsDetailScreenState();
}

class _NewsDetailScreenState extends State<NewsDetailScreen> {


  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text(
          widget.source,
          style: GoogleFonts.poppins(
            fontSize: 16,
            fontWeight: FontWeight.bold
          ),
        ),
        centerTitle: true,
      ),
      body: SingleChildScrollView(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [

            /// News Image
            SizedBox(
              width: double.infinity,
              height: 250,
              child: Image.network(
                widget.newImage,
                fit: BoxFit.cover,
                errorBuilder: (context, error, stackTrace) {
                  return const Center(
                      child: Icon(Icons.broken_image, size: 60));
                },
              ),
            ),

            Padding(
              padding: const EdgeInsets.all(16.0),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [

                  /// Title
                  Text(
                    widget.newsTitle,
                    style: GoogleFonts.poppins(
                      fontSize: 20,
                      fontWeight: FontWeight.bold,
                    ),
                  ),

                  const SizedBox(height: 10),

                  /// Author & Date
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Text(
                        widget.author.isNotEmpty ? widget.author : "Unknown",
                        style: GoogleFonts.poppins(color: Colors.grey),
                      ),
                      Text(
                        widget.newsDate,
                        style: GoogleFonts.poppins(color: Colors.grey),
                      ),
                    ],
                  ),

                  const SizedBox(height: 15),

                  /// Description
                  Text(
                    widget.description,
                    style: GoogleFonts.poppins(
                      fontSize: 16,
                      height: 1.4,
                    ),
                  ),

                  const SizedBox(height: 15),

                  /// Content
                  Text(
                    widget.content,
                    style: GoogleFonts.poppins(
                      fontSize: 15,
                      height: 1.5,
                    ),
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}
