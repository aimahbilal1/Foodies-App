import 'package:flutter/material.dart';
import '../../core/app_colors.dart';
import 'detailsScreen.dart';

class CategoriesScreen extends StatefulWidget {
  const CategoriesScreen({super.key});

  @override
  State<CategoriesScreen> createState() =>
      _CategoriesScreenState();
}

class _CategoriesScreenState
    extends State<CategoriesScreen> {
  final Set<int> likedItems = {};

  final List<Map<String, String>> categories = [
    {
      "title": "Pizza",
      "image": "assets/images/pizzas.png",
    },
    {
      "title": "Burgers",
      "image": "assets/images/burgers.png",
    },
    {
      "title": "Salads",
      "image": "assets/images/salads.png",
    },
    {
      "title": "Desserts",
      "image": "assets/images/desserts.png",
    },
    {
      "title": "Mexican",
      "image": "assets/images/mexican.png",
    },
    {
      "title": "Handi",
      "image": "assets/images/handi.png",
    },
    {
      "title": "Italian",
      "image": "assets/images/italian.png",
    },
  ];

  void _toggleLike(int index) {
    setState(() {
      if (likedItems.contains(index)) {
        likedItems.remove(index);
      } else {
        likedItems.add(index);
      }
    });
  }

  void _openCategory(
  String title,
  String image,
  String description,
  String price,
) {
  Navigator.push(
    context,
    MaterialPageRoute(
      builder: (_) => ProductDetailScreen(
        title: title,
        image: image,
        description: description,
        price: price,
      ),
    ),
  );
}
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFF8F4F1),

      bottomNavigationBar: _buildBottomNav(),

      body: SafeArea(
        child: Column(
          children: [
            // ================= TOP BAR =================

            Padding(
              padding: const EdgeInsets.symmetric(
                horizontal: 16,
                vertical: 14,
              ),
              child: Row(
                children: [
                  GestureDetector(
                    onTap: () {
                      Navigator.pop(context);
                    },
                    child: const Icon(
                      Icons.arrow_back_ios_new,
                      color: AppColors.primary,
                      size: 20,
                    ),
                  ),

                  const Spacer(),

                  const Text(
                    "Categories",
                    style: TextStyle(
                      color: AppColors.primary,
                      fontWeight: FontWeight.w700,
                      fontSize: 16,
                    ),
                  ),

                  const Spacer(),

                  const Icon(
                    Icons.notifications_none,
                    color: AppColors.primary,
                    size: 22,
                  ),
                ],
              ),
            ),

            Divider(
              height: 1,
              color: Colors.grey.shade300,
            ),

            // ================= TITLE =================

            Expanded(
              child: SingleChildScrollView(
                padding: const EdgeInsets.all(18),
                child: Column(
                  crossAxisAlignment:
                      CrossAxisAlignment.start,
                  children: [
                    Row(
                      children: [
                        const Text(
                          "Tastes of the World",
                          style: TextStyle(
                            fontSize: 30,
                            fontWeight:
                                FontWeight.bold,
                            color:
                                AppColors.primary,
                          ),
                        ),

                        const SizedBox(width: 10),

                        Expanded(
                          child: Container(
                            height: 2,
                            color:
                                AppColors.secondary,
                          ),
                        ),
                      ],
                    ),

                    const SizedBox(height: 10),

                    Text(
                      "Explore curated cuisines, from street food favorites to gourmet experiences, delivered fresh to your door.",
                      style: TextStyle(
                        fontSize: 13,
                        height: 1.5,
                        color:
                            Colors.grey.shade700,
                      ),
                    ),

                    const SizedBox(height: 24),

                    // ================= GRID =================

                    GridView.builder(
                      shrinkWrap: true,
                      physics:
                          const NeverScrollableScrollPhysics(),
                      itemCount: categories.length,
                      gridDelegate:
                          const SliverGridDelegateWithFixedCrossAxisCount(
                        crossAxisCount: 3,
                        crossAxisSpacing: 14,
                        mainAxisSpacing: 14,
                        childAspectRatio: 0.65,
                      ),
                      itemBuilder: (context, index) {
                        final item =
                            categories[index];

                        final isLiked =
                            likedItems
                                .contains(index);

                        return _categoryCard(
                          index,
                          item["title"]!,
                          item["image"]!,
                          isLiked,
                        );
                      },
                    ),
                  ],
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }

  // ================= CATEGORY CARD =================

  Widget _categoryCard(
    int index,
    String title,
    String image,
    bool isLiked,
  ) {
    return GestureDetector(
      onTap: () {
        _openCategory(title, image, "Delicious $title made with fresh ingredients and authentic flavors. Perfect for any occasion, from quick lunches to family dinners.", "\$9.99");
      },
      child: Container(
        decoration: BoxDecoration(
          borderRadius:
              BorderRadius.circular(18),
          boxShadow: [
            BoxShadow(
              color: Colors.black.withOpacity(0.08),
              blurRadius: 10,
              offset: const Offset(0, 5),
            ),
          ],
        ),
        child: Stack(
          children: [
            // IMAGE

            Container(
              decoration: BoxDecoration(
                borderRadius:
                    BorderRadius.circular(18),
                image: DecorationImage(
                  image: AssetImage(image),
                  fit: BoxFit.cover,
                ),
              ),
            ),

            // OVERLAY

            Container(
              decoration: BoxDecoration(
                borderRadius:
                    BorderRadius.circular(18),
                gradient: LinearGradient(
                  begin: Alignment.topCenter,
                  end: Alignment.bottomCenter,
                  colors: [
                    Colors.black.withOpacity(0.1),
                    Colors.black.withOpacity(0.65),
                  ],
                ),
              ),
            ),

            // LIKE BUTTON

            Positioned(
              top: 8,
              right: 8,
              child: GestureDetector(
                onTap: () {
                  _toggleLike(index);
                },
                child: Container(
                  width: 28,
                  height: 28,
                  decoration: const BoxDecoration(
                    color: Colors.white,
                    shape: BoxShape.circle,
                  ),
                  child: Icon(
                    isLiked
                        ? Icons.favorite
                        : Icons.favorite_border,
                    color: AppColors.secondary,
                    size: 16,
                  ),
                ),
              ),
            ),

            // TITLE

            Positioned(
              left: 10,
              bottom: 10,
              right: 10,
              child: Row(
                children: [
                  Expanded(
                    child: Text(
                      title,
                      style: const TextStyle(
                        color: Colors.white,
                        fontWeight:
                            FontWeight.bold,
                        fontSize: 13,
                      ),
                    ),
                  ),

                  const SizedBox(width: 6),

                  Container(
                    width: 26,
                    height: 26,
                    decoration:
                        const BoxDecoration(
                      color: AppColors.primary,
                      shape: BoxShape.circle,
                    ),
                    child: const Icon(
                      Icons.arrow_forward_ios,
                      color: Colors.white,
                      size: 14,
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

  // ================= BOTTOM NAV =================

  Widget _buildBottomNav() {
    return BottomNavigationBar(
      currentIndex: 0,
      selectedItemColor: AppColors.primary,
      unselectedItemColor: Colors.grey,
      type: BottomNavigationBarType.fixed,
      backgroundColor: Colors.white,
      items: const [
        BottomNavigationBarItem(
          icon: Icon(Icons.explore),
          label: "Discover",
        ),
        BottomNavigationBarItem(
          icon: Icon(Icons.shopping_bag_outlined),
          label: "Orders",
        ),
        BottomNavigationBarItem(
          icon: Icon(Icons.local_offer_outlined),
          label: "Offers",
        ),
        BottomNavigationBarItem(
          icon: Icon(Icons.person_outline),
          label: "Profile",
        ),
      ],
    );
  }
}

// ================= CATEGORY DETAIL SCREEN =================

class CategoryDetailScreen extends StatelessWidget {
  final String title;

  const CategoryDetailScreen({
    super.key,
    required this.title,
  });

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.tertiary,
      appBar: AppBar(
        backgroundColor: AppColors.primary,
        elevation: 0,
        title: Text(title),
      ),
      body: Center(
        child: Text(
          "$title Screen",
          style: const TextStyle(
            fontSize: 24,
            fontWeight: FontWeight.bold,
          ),
        ),
      ),
    );
  }
}