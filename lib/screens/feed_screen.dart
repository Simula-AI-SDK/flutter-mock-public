import 'package:flutter/material.dart';
import '../data/content_items.dart';
import '../widgets/content_card.dart';
import '../widgets/feed_post_card.dart';

class FeedScreen extends StatefulWidget {
  const FeedScreen({super.key});

  @override
  State<FeedScreen> createState() => _FeedScreenState();
}

class _FeedScreenState extends State<FeedScreen>
    with SingleTickerProviderStateMixin {
  late TabController _tabController;

  @override
  void initState() {
    super.initState();
    _tabController = TabController(length: 2, vsync: this);
  }

  @override
  void dispose() {
    _tabController.dispose();
    super.dispose();
  }

  // Build feed section (vertical list of posts)
  List<Widget> _buildFeedSection(BuildContext context) {
    final List<Widget> items = [];
    for (int i = 0; i < contentItems.length; i++) {
      items.add(
        FeedPostCard(
          item: contentItems[i],
          onTap: () {
            debugPrint('Tapped feed post: ${contentItems[i].title}');
          },
        ),
      );
    }
    return items;
  }

  // Build explore section (grid layout)
  List<Widget> _buildExploreItems(BuildContext context) {
    final List<Widget> items = [];
    for (int i = 0; i < contentItems.length; i++) {
      items.add(
        ContentCard(
          item: contentItems[i],
          onTap: () {
            debugPrint('Tapped explore: ${contentItems[i].title}');
          },
        ),
      );
    }
    return items;
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.black,
      appBar: AppBar(
        backgroundColor: Colors.black,
        elevation: 0,
        title: const Row(
          children: [
            Icon(
              Icons.music_note,
              color: Colors.white,
              size: 24,
            ),
            SizedBox(width: 8),
            Text(
              'CHAI',
              style: TextStyle(
                color: Colors.white,
                fontSize: 20,
                fontWeight: FontWeight.bold,
              ),
            ),
          ],
        ),
        bottom: TabBar(
          controller: _tabController,
          indicatorColor: Colors.white,
          labelColor: Colors.white,
          unselectedLabelColor: Colors.grey[600],
          tabs: const [
            Tab(text: 'Feed'),
            Tab(text: 'Explore'),
          ],
        ),
      ),
      body: TabBarView(
        controller: _tabController,
        physics: const NeverScrollableScrollPhysics(),
        children: [
          SafeArea(
            child: ListView(
              children: _buildFeedSection(context),
            ),
          ),
          SafeArea(
            child: _buildExploreMasonryGrid(_buildExploreItems(context)),
          ),
        ],
      ),
      bottomNavigationBar: Container(
        color: Colors.black,
        padding: const EdgeInsets.symmetric(vertical: 8),
        child: Row(
          mainAxisAlignment: MainAxisAlignment.spaceAround,
          children: [
            _buildNavIcon(Icons.home, isSelected: true),
            _buildNavIcon(Icons.search),
            _buildNavIcon(Icons.add_circle_outline),
            _buildNavIcon(
              Icons.chat_bubble_outline,
            ),
            _buildNavIcon(Icons.videocam_outlined),
          ],
        ),
      ),
    );
  }

  Widget _buildNavIcon(IconData icon,
      {bool isSelected = false, VoidCallback? onTap}) {
    final widget = Icon(
      icon,
      color: isSelected ? Colors.white : Colors.grey[600],
      size: 24,
    );

    if (onTap != null) {
      return GestureDetector(
        onTap: onTap,
        child: widget,
      );
    }

    return widget;
  }

  /// Build a masonry-style grid for explore tab with varying cell sizes
  Widget _buildExploreMasonryGrid(List<Widget> items) {
    const crossAxisCount = 2;
    const spacing = 0.0;

    return LayoutBuilder(
      builder: (context, constraints) {
        final screenWidth = constraints.maxWidth;
        final itemWidth =
            (screenWidth - spacing * (crossAxisCount + 1)) / crossAxisCount;

        final columns = List.generate(crossAxisCount, (_) => <Widget>[]);
        final columnHeights = List.generate(crossAxisCount, (_) => 0.0);
        int contentItemIndex = 0;

        for (int i = 0; i < items.length; i++) {
          final item = items[i];

          int shortestColumn = 0;
          for (int j = 1; j < crossAxisCount; j++) {
            if (columnHeights[j] < columnHeights[shortestColumn]) {
              shortestColumn = j;
            }
          }

          final baseHeight = itemWidth * 1.4;
          final isLarge =
              contentItemIndex % 5 == 0 || contentItemIndex % 5 == 2;
          final itemHeight = isLarge ? baseHeight * 1.6 : baseHeight * 1.2;

          final sizedItem = SizedBox(
            width: itemWidth,
            height: itemHeight,
            child: ClipRect(
              child: item,
            ),
          );

          columns[shortestColumn].add(sizedItem);
          columnHeights[shortestColumn] += itemHeight;
          contentItemIndex++;
        }

        return SingleChildScrollView(
          child: Row(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: columns.map((columnItems) {
              return Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.stretch,
                  children: columnItems,
                ),
              );
            }).toList(),
          ),
        );
      },
    );
  }
}
