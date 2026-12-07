import 'package:flutter/material.dart';

void main() => runApp(const SweetSwapApp());

class SweetSwapApp extends StatelessWidget {
  const SweetSwapApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Sweet Swap',
      debugShowCheckedModeBanner: false,
      theme: ThemeData(scaffoldBackgroundColor: Colors.white),
      home: const ArticlePage(),
    );
  }
}

/// One block of text under a heading (e.g. "Ingredients", "SUMMARY").
class Section {
  final String heading;
  final String body;
  const Section(this.heading, this.body);
}

/// Everything the page layout needs, so one layout can show a recipe
/// or a news-style story.
class Article {
  final String appBarTitle;
  final String title;
  final String? subtitle;
  final String imageUrl;
  final String? imageAsset; // used if the network image fails
  final Color primary; // app bar + title colour
  final Color accent; // headings
  final Color bodyColor;
  final List<Section> sections;
  final String nextLabel;

  const Article({
    required this.appBarTitle,
    required this.title,
    this.subtitle,
    required this.imageUrl,
    this.imageAsset,
    required this.primary,
    required this.accent,
    required this.bodyColor,
    required this.sections,
    required this.nextLabel,
  });
}

const articles = <Article>[
  Article(
    appBarTitle: 'Sweet Swap',
    title: 'Blackberry Popsicle',
    imageUrl: 'https://i.imgur.com/L3lYEBh.jpeg',
    imageAsset: 'assets/popcicle.jpg',
    primary: Color(0xFFEDBFFF),
    accent: Color(0xFF002060),
    bodyColor: Colors.black,
    nextLabel: '\u2192 Next Recipe',
    sections: [
      Section(
        'Ingredients',
        '\u2022 2 cups fresh or frozen blackberries\n'
            '\u2022 0.5 cups plain Greek yogurt\n'
            '\u2022 2 tablespoons honey or maple syrup\n'
            '\u2022 1 tablespoon fresh lemon juice\n'
            '\u2022 0.25 cups water',
      ),
      Section(
        'Recipe',
        'a. Rinse blackberries under cold water and pat dry.\n\n'
            'b. Blend blackberries, yogurt, honey, lemon juice and water until smooth.\n\n'
            'c. Strain through a mesh strainer to remove seeds (optional).\n\n'
            'd. Taste and adjust. More honey for sweet, more lemon for tang.\n\n'
            'e. Pour into popsicle moulds, leave a small gap at the top.\n\n'
            'f. Insert sticks. If too liquidy, freeze 45 mins first then insert.\n\n'
            'g. Freeze for at least 4\u20136 hours or overnight.\n\n'
            'h. Run warm water over mould for 10\u201315 seconds to release. Enjoy!',
      ),
    ],
  ),
  Article(
    appBarTitle: 'Daily News',
    title: 'Mount Fuji',
    subtitle: 'Day 1: 9 a.m. - 1:30 p.m.',
    imageUrl: 'https://images.unsplash.com/photo-1570459027562-4a916cc6113f',
    primary: Color(0xFF0A2647),
    accent: Color(0xFF0A2647),
    bodyColor: Color(0xFF6B6B6B),
    nextLabel: '\u2192 Back to Recipes',
    sections: [
      Section(
        'SUMMARY',
        "It's considered one of Japan's 3 sacred mountains, and summit hikes "
            'remain a popular activity. Its iconic profile is the subject of '
            'numerous works of art, notably Edo Period prints by Hokusai and '
            'Hiroshige.',
      ),
      Section(
        'DID YOU KNOW',
        'There are three cities that surround Mount Fuji: Gotemba, '
            'Fujiyoshida and Fujinomiya.',
      ),
    ],
  ),
];

class ArticlePage extends StatefulWidget {
  const ArticlePage({super.key});

  @override
  State<ArticlePage> createState() => _ArticlePageState();
}

class _ArticlePageState extends State<ArticlePage> {
  final _scroll = ScrollController();
  int _index = 0;

  @override
  void dispose() {
    _scroll.dispose();
    super.dispose();
  }

  void _next() {
    setState(() => _index = (_index + 1) % articles.length);
    if (_scroll.hasClients) _scroll.jumpTo(0);
  }

  Widget _imageFallbackIcon() => const Center(
        child: Icon(Icons.landscape, color: Colors.grey, size: 64),
      );

  Widget _buildImage(Article a) {
    return Image.network(
      a.imageUrl,
      fit: BoxFit.cover,
      errorBuilder: (context, error, stackTrace) {
        if (a.imageAsset == null) return _imageFallbackIcon();
        return Image.asset(
          a.imageAsset!,
          fit: BoxFit.cover,
          errorBuilder: (context, error, stackTrace) => _imageFallbackIcon(),
        );
      },
    );
  }

  @override
  Widget build(BuildContext context) {
    final a = articles[_index];
    return Scaffold(
      appBar: AppBar(
        backgroundColor: a.primary,
        foregroundColor: Colors.white,
        centerTitle: true,
        title: Text(a.appBarTitle),
      ),
      body: SingleChildScrollView(
        controller: _scroll,
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            SizedBox(
              height: 220,
              width: double.infinity,
              child: _buildImage(a),
            ),
            Padding(
              padding: const EdgeInsets.all(20),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    a.title,
                    style: TextStyle(
                      fontSize: 30,
                      fontWeight: FontWeight.bold,
                      color: a.primary,
                      height: 1.1,
                    ),
                  ),
                  if (a.subtitle != null) ...[
                    const SizedBox(height: 6),
                    Text(
                      a.subtitle!,
                      style: const TextStyle(
                        fontSize: 15,
                        fontWeight: FontWeight.bold,
                        color: Color(0xFFFFA500),
                      ),
                    ),
                  ],
                  for (final s in a.sections) ...[
                    const SizedBox(height: 22),
                    Text(
                      s.heading,
                      style: TextStyle(
                        fontSize: 20,
                        fontWeight: FontWeight.bold,
                        color: a.accent,
                      ),
                    ),
                    const SizedBox(height: 8),
                    Text(
                      s.body,
                      style: TextStyle(
                        fontSize: 15,
                        color: a.bodyColor,
                        height: 1.6,
                      ),
                    ),
                  ],
                ],
              ),
            ),
            const SizedBox(height: 12),
            Center(
              child: ElevatedButton(
                onPressed: _next,
                style: ElevatedButton.styleFrom(
                  backgroundColor: a.primary,
                  foregroundColor: Colors.white,
                  padding:
                      const EdgeInsets.symmetric(horizontal: 32, vertical: 14),
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(30),
                  ),
                ),
                child: Text(
                  a.nextLabel,
                  style: const TextStyle(
                    fontSize: 16,
                    fontWeight: FontWeight.bold,
                  ),
                ),
              ),
            ),
            const SizedBox(height: 32),
          ],
        ),
      ),
    );
  }
}
