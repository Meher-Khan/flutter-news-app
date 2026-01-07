import 'package:flutter/material.dart';
import 'package:flutter_spinkit/flutter_spinkit.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:cached_network_image/cached_network_image.dart';
import 'package:intl/intl.dart';
import 'package:news_app/models/news_channels_headlines_model.dart';
import 'package:news_app/view/categories_screen.dart';
import 'package:news_app/view/news_detail_screen.dart';
import 'package:news_app/view_model/news_view_model.dart';

const spinKit2 = SpinKitFadingCircle(color: Colors.amber, size: 50);

enum FilterList { bbcNews, aryNews, independent, reuters, cnn, alJazeera }

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  NewsViewModel newsViewModel = NewsViewModel();
  FilterList? selectedMenu;
  final format = DateFormat('MMMM dd, yyyy');
  String name = 'bbc-news';

  @override
  Widget build(BuildContext context) {
    final width = MediaQuery.sizeOf(context).width;
    final height = MediaQuery.sizeOf(context).height;

    return Scaffold(
      appBar: AppBar(
        leading: IconButton(
          onPressed: () {
            Navigator.push(
              context,
              MaterialPageRoute(builder: (_) => const CategoriesScreen()),
            );
          },
          icon: Image.asset('images/category_icon.png', height: 30),
        ),
        title: Text(
          'News',
          style: GoogleFonts.poppins(
              fontSize: 22, fontWeight: FontWeight.w700),
        ),
        actions: [
          PopupMenuButton<FilterList>(
            onSelected: (item) {
              setState(() {
                selectedMenu = item;
                switch (item) {
                  case FilterList.bbcNews:
                    name = 'bbc-news';
                    break;
                  case FilterList.aryNews:
                    name = 'ary-news';
                    break;
                  case FilterList.cnn:
                    name = 'cnn';
                    break;
                  case FilterList.reuters:
                    name = 'reuters';
                    break;
                  case FilterList.independent:
                    name = 'independent';
                    break;
                  case FilterList.alJazeera:
                    name = 'al-jazeera-english';
                    break;
                }
              });
            },
            itemBuilder: (_) => const [
              PopupMenuItem(value: FilterList.bbcNews, child: Text('BBC News')),
              PopupMenuItem(value: FilterList.aryNews, child: Text('Ary News')),
              PopupMenuItem(value: FilterList.independent, child: Text('Independent')),
              PopupMenuItem(value: FilterList.reuters, child: Text('Reuters')),
              PopupMenuItem(value: FilterList.cnn, child: Text('CNN')),
              PopupMenuItem(value: FilterList.alJazeera, child: Text('Al Jazeera')),
            ],
          )
        ],
      ),

      body: SizedBox(
        height: height * 0.55,
        child: FutureBuilder<NewsChannelsHeadlinesModel>(
          key: ValueKey(name),
          future: newsViewModel.fetchNewChannelHeadlinesApi(name),
          builder: (context, snapshot) {
            if (snapshot.connectionState == ConnectionState.waiting) {
              return const Center(
                child: SpinKitCircle(size: 40, color: Colors.blue),
              );
            }

            if (!snapshot.hasData || snapshot.data!.articles!.isEmpty) {
              return const Center(child: Text('No news found'));
            }

            return ListView.builder(
              scrollDirection: Axis.horizontal,
              itemCount: snapshot.data!.articles!.length,
              itemBuilder: (context, index) {
                final article = snapshot.data!.articles![index];
                final dateTime =
                DateTime.tryParse(article.publishedAt ?? '');

                return InkWell(
                  onTap: () {
                    Navigator.push(
                      context,
                      MaterialPageRoute(
                        builder: (_) => NewsDetailScreen(
                          newImage: article.urlToImage ?? '',
                          newsTitle: article.title ?? '',
                          newsDate: dateTime != null
                              ? format.format(dateTime)
                              : '',
                          author: article.author ?? 'Unknown',
                          description: article.description ?? '',
                          content: article.content ?? '',
                          source: article.source?.name ?? '',
                        ),
                      ),
                    );
                  },
                  child: Container(
                    width: width * 0.9,
                    margin: const EdgeInsets.symmetric(horizontal: 10),
                    child: Stack(
                      alignment: Alignment.bottomCenter,
                      children: [
                        ClipRRect(
                          borderRadius: BorderRadius.circular(15),
                          child: CachedNetworkImage(
                            imageUrl: article.urlToImage ?? '',
                            height: height * 0.45,
                            width: width,
                            fit: BoxFit.cover,
                            placeholder: (_, __) => spinKit2,
                            errorWidget: (_, __, ___) =>
                            const Icon(Icons.broken_image),
                          ),
                        ),

                        Card(
                          elevation: 6,
                          margin: const EdgeInsets.all(15),
                          shape: RoundedRectangleBorder(
                              borderRadius: BorderRadius.circular(12)),
                          child: Padding(
                            padding: const EdgeInsets.all(12),
                            child: Column(
                              mainAxisSize: MainAxisSize.min,
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                Text(
                                  article.title ?? '',
                                  maxLines: 3,
                                  overflow: TextOverflow.ellipsis,
                                  style: GoogleFonts.poppins(
                                    fontSize: 16,
                                    fontWeight: FontWeight.w700,
                                  ),
                                ),
                                const SizedBox(height: 10),
                                Row(
                                  mainAxisAlignment:
                                  MainAxisAlignment.spaceBetween,
                                  children: [
                                    Expanded(
                                      child: Text(
                                        article.source?.name ?? '',
                                        maxLines: 1,
                                        overflow: TextOverflow.ellipsis,
                                        style: GoogleFonts.poppins(
                                          fontSize: 12,
                                          fontWeight: FontWeight.w600,
                                        ),
                                      ),
                                    ),
                                    if (dateTime != null)
                                      Text(
                                        format.format(dateTime),
                                        style: GoogleFonts.poppins(
                                          fontSize: 12,
                                        ),
                                      ),
                                  ],
                                ),
                              ],
                            ),
                          ),
                        ),
                      ],
                    ),
                  ),
                );
              },
            );
          },
        ),
      ),
    );
  }
}
