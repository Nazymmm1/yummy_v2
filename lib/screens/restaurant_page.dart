import 'package:flutter/material.dart';
import '../models/restaurant.dart';
import '../components/restaurant_item.dart';

class RestaurantPage extends StatefulWidget {
  final Restaurant restaurant;

  const RestaurantPage({
    super.key,
    required this.restaurant,
  });

  @override
  State<RestaurantPage> createState() => _RestaurantPageState();
}

class _RestaurantPageState extends State<RestaurantPage> {
  static const desktopThreshold = 700;
  static const double largeScreenPercentage = 0.9;
  static const double maxWidth = 1000;
  double _calculateConstrainedWidth(double screenWidth) {
  return (screenWidth > desktopThreshold
          ? screenWidth * largeScreenPercentage
          : screenWidth)
      .clamp(0.0, maxWidth);
}
  int calculateColumnCount(double screenWidth) {
    return screenWidth > desktopThreshold ? 2 : 1;
  }

  // 1
  SliverToBoxAdapter _buildGridViewSection(String title) {
    // 2
    final columns = calculateColumnCount(MediaQuery.of(context).size.width);
    // 3
    return SliverToBoxAdapter(
      // 4
      child: Container(
        padding: const EdgeInsets.all(16.0),
        // 5
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // 6
            _sectionTitle(title),
            // 7
            _buildGridView(columns),
          ],
        ),
      ),
    );
  }

  SliverAppBar _buildSliverAppBar() {
    return SliverAppBar(
      pinned: true,
      expandedHeight: 300.0,
      flexibleSpace: FlexibleSpaceBar(
        background: Center(
          child: Padding(
            padding: const EdgeInsets.only(
              left: 16.0,
              right: 16.0,
              top: 64.0,
            ),
            child: Stack(
              children: [
                Container(
                  margin: const EdgeInsets.only(bottom: 30.0),
                  decoration: BoxDecoration(
                    color: Colors.grey,
                    borderRadius: BorderRadius.circular(16.0),
                    image: DecorationImage(
                      image: AssetImage(widget.restaurant.imageUrl),
                      fit: BoxFit.cover,
                    ),
                  ),
                ),
                const Positioned(
                  bottom: 0.0,
                  left: 16.0,
                  child: CircleAvatar(
                    radius: 30,
                    child: Icon(Icons.store, color: Colors.white),
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }

  
  SliverToBoxAdapter _buildInfoSection() {
    final textTheme = Theme.of(context).textTheme;
    final restaurant = widget.restaurant;

    return SliverToBoxAdapter(
      child: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              restaurant.name,
              style: textTheme.headlineLarge,
            ),
            Text(
              restaurant.address,
              style: textTheme.bodySmall,
            ),
            Text(
              restaurant.getRatingAndDistance(),
              style: textTheme.bodySmall,
            ),
            Text(
              restaurant.attributes,
              style: textTheme.labelSmall,
            ),
          ],
        ),
      ),
    );
  }

// 1
  GridView _buildGridView(int columns) {
    // 2
    return GridView.builder(
      padding: const EdgeInsets.all(0),
      // 3
      gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
        mainAxisSpacing: 16,
        crossAxisSpacing: 16,
        childAspectRatio: 3.5,
        crossAxisCount: columns,
      ),
      // 4
      itemBuilder: (context, index) => _buildGridItem(index),
      // 5
      itemCount: widget.restaurant.items.length,
      // 6
      shrinkWrap: true,
      // 7
      physics: const NeverScrollableScrollPhysics(),
    );
  }
  // 1
  Widget _buildGridItem(int index) {
    // 2
    final item = widget.restaurant.items[index];
    // 3
    return InkWell(
      onTap: () {
        // TODO: Present Bottom Sheet in the future.
      },
      // 4
      child: RestaurantItem(item: item),
    );
  }
  Widget _sectionTitle(String title) {
  return Padding(
    padding: const EdgeInsets.all(8.0),
    child: Text(
      title,
      style: const TextStyle(
        fontSize: 24,
        fontWeight: FontWeight.bold,
      ),
    ),
  );
}

  // 3. Function to build the Custom Scroll View
  CustomScrollView _buildCustomScrollView() {
    return CustomScrollView(
      slivers: [
        // TODO: Build Sliver App Bar
        _buildSliverAppBar(),

        // TODO: Build Info Section
        _buildInfoSection(),

        // TODO: Build Grid View Section
        _buildGridViewSection('Menu'),
      ],
    );
  }

  @override
  Widget build(BuildContext context) {
    // 1
    final screenWidth = MediaQuery.of(context).size.width;
    // 2
    final constrainedWidth = _calculateConstrainedWidth(screenWidth);

    return Scaffold(
      body: Center(
        // 3
        child: SizedBox(
          width: constrainedWidth,
          child: _buildCustomScrollView(),
        ),
      ),
    );
  }
}