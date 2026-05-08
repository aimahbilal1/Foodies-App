import 'package:flutter/material.dart';
import '../../core/app_colors.dart';
import 'categoriesScreen.dart';
import 'order_screen.dart';
import 'offers_screen.dart';
import 'profile_screen.dart';
import 'detailsScreen.dart';
import 'cart_screen.dart';
import 'auth/login.dart';
import 'checkout_screen.dart';

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() =>
      _HomeScreenState();
}

class _HomeScreenState
    extends State<HomeScreen> {
  final TextEditingController
      _searchController =
      TextEditingController();

  int selectedCategory = 0;

  Set<int> likedItems = {};

  void _onSearch(String value) {
    print("Searching: $value");
  }

  void _onTap(String label) {
    print("$label clicked");
  }

  void _toggleLike(int index) {
    setState(() {
      if (likedItems.contains(index)) {
        likedItems.remove(index);
      } else {
        likedItems.add(index);
      }
    });
  }

  void _openProduct({
    required String title,
    required String image,
    required String description,
    required String price,
  }) {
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
      backgroundColor:
          AppColors.tertiary,

      drawer: _buildDrawer(),

      body: SafeArea(
        child: SingleChildScrollView(
          child: Column(
            children: [
              _buildHeader(),

              _buildSearchBar(),

              _buildSectionTitle(
                "Trending Now",
                onTap: () {
                  Navigator.push(
                    context,
                    MaterialPageRoute(
                      builder: (_) =>
                          const OrderScreen(),
                    ),
                  );
                },
              ),

              _buildTrending(),

              _buildSectionTitle(
                "Browse Categories",
                onTap: () {
                  Navigator.push(
                    context,
                    MaterialPageRoute(
                      builder: (_) =>
                          const CategoriesScreen(),
                    ),
                  );
                },
              ),

              _buildCategories(),

              _buildSectionTitle(
                "Popular Near You",
                onTap: () {
                  Navigator.push(
                    context,
                    MaterialPageRoute(
                      builder: (_) =>
                          const OrderScreen(),
                    ),
                  );
                },
              ),

              _buildPopular(),

              const SizedBox(height: 20),
            ],
          ),
        ),
      ),

      bottomNavigationBar:
          _buildBottomNav(),
    );
  }

  // ================= DRAWER =================

  Widget _buildDrawer() {
    return Drawer(
      width:
          MediaQuery.of(context)
                  .size
                  .width *
              0.78,
      shape:
          const RoundedRectangleBorder(
        borderRadius:
            BorderRadius.only(
          topRight: Radius.circular(30),
          bottomRight:
              Radius.circular(30),
        ),
      ),
      child: Container(
        color: const Color(0xFFF8F3F1),
        child: Column(
          children: [
            Container(
              width: double.infinity,
              padding:
                  const EdgeInsets.fromLTRB(
                18,
                50,
                18,
                24,
              ),
              decoration:
                  const BoxDecoration(
                color:
                    AppColors.secondary,
                borderRadius:
                    BorderRadius.only(
                  topRight:
                      Radius.circular(30),
                  bottomRight:
                      Radius.circular(30),
                ),
              ),
              child: Column(
                children: [
                  Row(
                    mainAxisAlignment:
                        MainAxisAlignment
                            .end,
                    children: [
                      GestureDetector(
                        onTap: () {
                          Navigator.pop(
                              context);
                        },
                        child: Container(
                          padding:
                              const EdgeInsets
                                  .all(6),
                          decoration:
                              BoxDecoration(
                            color: Colors
                                .white
                                .withOpacity(
                                    0.15),
                            shape:
                                BoxShape.circle,
                          ),
                          child: const Icon(
                            Icons.close,
                            color:
                                Colors.white,
                            size: 20,
                          ),
                        ),
                      ),
                    ],
                  ),

                  const SizedBox(
                      height: 10),

                  Container(
                    padding:
                        const EdgeInsets.all(
                            3),
                    decoration:
                        BoxDecoration(
                      shape:
                          BoxShape.circle,
                      border: Border.all(
                        color:
                            Colors.white,
                        width: 2,
                      ),
                    ),
                    child:
                        const CircleAvatar(
                      radius: 38,
                      backgroundImage:
                          AssetImage(
                        "assets/images/profile.jpg",
                      ),
                    ),
                  ),

                  const SizedBox(
                      height: 14),

                  const Text(
                    "Hungry Explorer",
                    style: TextStyle(
                      fontSize: 22,
                      fontWeight:
                          FontWeight.bold,
                      color: Colors.white,
                    ),
                  ),

                  const SizedBox(
                      height: 5),

                  Text(
                    "explorer@foodies.com",
                    style: TextStyle(
                      fontSize: 13,
                      color: Colors.white
                          .withOpacity(0.85),
                    ),
                  ),

                  const SizedBox(
                      height: 18),

                  GestureDetector(
                    onTap: () {
                      Navigator.pop(
                          context);

                      Navigator.push(
                        context,
                        MaterialPageRoute(
                          builder: (_) =>
                              const ProfileScreen(),
                        ),
                      );
                    },
                    child: Container(
                      padding:
                          const EdgeInsets
                              .symmetric(
                        horizontal: 28,
                        vertical: 12,
                      ),
                      decoration:
                          BoxDecoration(
                        borderRadius:
                            BorderRadius
                                .circular(
                                    30),
                        gradient:
                            const LinearGradient(
                          colors: [
                            Color(
                                0xFFFFD166),
                            Color(
                                0xFFFF8C42),
                          ],
                        ),
                      ),
                      child: Row(
                        mainAxisSize:
                            MainAxisSize.min,
                        children: const [
                          Icon(
                            Icons
                                .person_outline,
                            color:
                                Colors.white,
                            size: 18,
                          ),
                          SizedBox(width: 8),
                          Text(
                            "View Profile",
                            style: TextStyle(
                              color:
                                  Colors.white,
                              fontWeight:
                                  FontWeight
                                      .bold,
                              fontSize: 14,
                            ),
                          ),
                        ],
                      ),
                    ),
                  ),
                ],
              ),
            ),

            Expanded(
  child: SingleChildScrollView(
    child: Padding(
      padding: const EdgeInsets.symmetric(
        horizontal: 16,
      ),
      child: Column(
        crossAxisAlignment:
            CrossAxisAlignment.start,
        children: [
          const SizedBox(height: 24),

          // ADDRESS BOOK
          _drawerMenuItem(
            icon:
                Icons.location_on_outlined,
            title: "Address Book",
            onTap: () {
              Navigator.pop(context);

              Navigator.push(
                context,
                MaterialPageRoute(
                  builder: (_) =>
                      const CheckoutScreen(),
                ),
              );
            },
          ),

          // PREVIOUS ORDERS
          _drawerMenuItem(
            icon: Icons.access_time,
            title: "Previous Orders",
            onTap: () {
              Navigator.pop(context);

              Navigator.push(
                context,
                MaterialPageRoute(
                  builder: (_) =>
                      const OrderScreen(),
                ),
              );
            },
          ),

          // PAYMENT
          _drawerMenuItem(
            icon:
                Icons.credit_card_outlined,
            title: "Payment Methods",
            onTap: () {
              Navigator.pop(context);

              ScaffoldMessenger.of(context)
                  .showSnackBar(
                const SnackBar(
                  content: Text(
                    "Payment Methods Clicked",
                  ),
                ),
              );
            },
          ),

          // FAVORITES
          _drawerMenuItem(
            icon:
                Icons.favorite_border,
            title: "My Favorites",
            onTap: () {
              Navigator.pop(context);

              Navigator.push(
                context,
                MaterialPageRoute(
                  builder: (_) =>
                      const OffersScreen(),
                ),
              );
            },
          ),

          // HELP CENTER
          _drawerMenuItem(
            icon:
                Icons.headset_mic_outlined,
            title: "Help Center",
            onTap: () {
              Navigator.pop(context);

              ScaffoldMessenger.of(context)
                  .showSnackBar(
                const SnackBar(
                  content: Text(
                    "Help Center Clicked",
                  ),
                ),
              );
            },
          ),

          const SizedBox(height: 35),

          // LOGOUT
          GestureDetector(
            onTap: () {
              Navigator.pushAndRemoveUntil(
                context,
                MaterialPageRoute(
                  builder: (_) =>
                      const LoginScreen(),
                ),
                (route) => false,
              );
            },
            child: Row(
              children: const [
                Icon(
                  Icons.logout,
                  color:
                      AppColors.secondary,
                ),
                SizedBox(width: 10),
                Text(
                  "Logout",
                  style: TextStyle(
                    color:
                        AppColors.secondary,
                    fontWeight:
                        FontWeight.bold,
                  ),
                ),
              ],
            ),
          ),

          const SizedBox(height: 30),
        ],
      ),
    ),
  ),
),
          ],
        ),
      ),
    );
  }

  Widget _drawerMenuItem({
  required IconData icon,
  required String title,
  required VoidCallback onTap,
}) {
  return Padding(
    padding: const EdgeInsets.only(
      bottom: 6,
    ),
    child: InkWell(
      borderRadius:
          BorderRadius.circular(14),
      splashColor:
          AppColors.secondary
              .withOpacity(0.15),
      highlightColor:
          AppColors.secondary
              .withOpacity(0.08),
      onTap: onTap,
      child: Container(
        padding:
            const EdgeInsets.symmetric(
          horizontal: 10,
          vertical: 12,
        ),
        child: Row(
          children: [
            Icon(
              icon,
              color: Colors.black54,
              size: 21,
            ),

            const SizedBox(width: 14),

            Text(
              title,
              style: const TextStyle(
                fontSize: 15,
                fontWeight:
                    FontWeight.w500,
                color: Colors.black87,
              ),
            ),
          ],
        ),
      ),
    ),
  );
}

  // ================= HEADER =================

  Widget _buildHeader() {
    return Padding(
      padding:
          const EdgeInsets.symmetric(
        horizontal: 16,
        vertical: 10,
      ),
      child: Row(
        children: [
          Builder(
            builder: (context) =>
                GestureDetector(
              onTap: () {
                Scaffold.of(context)
                    .openDrawer();
              },
              child: Container(
                padding:
                    const EdgeInsets.all(
                        8),
                decoration: BoxDecoration(
                  color: Colors.white,
                  borderRadius:
                      BorderRadius
                          .circular(12),
                ),
                child: const Icon(
                  Icons.menu,
                  color:
                      AppColors.primary,
                ),
              ),
            ),
          ),

          const SizedBox(width: 14),

          const Text(
            "Foodies",
            style: TextStyle(
              fontSize: 24,
              fontWeight:
                  FontWeight.bold,
              color: AppColors.primary,
            ),
          ),

          const Spacer(),

          // FIXED CART NAVIGATION
          GestureDetector(
            onTap: () {
              Navigator.push(
                context,
                MaterialPageRoute(
                  builder: (_) =>
                      const MyCartScreen(),
                ),
              );
            },
            child: Container(
              padding:
                  const EdgeInsets.all(8),
              decoration: BoxDecoration(
                color: Colors.white,
                borderRadius:
                    BorderRadius.circular(
                        12),
              ),
              child: const Icon(
                Icons.shopping_basket_outlined,
                color: AppColors.primary,
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildSearchBar() {
    return Padding(
      padding:
          const EdgeInsets.symmetric(
        horizontal: 16,
      ),
      child: TextField(
        controller: _searchController,
        onChanged: _onSearch,
        decoration: InputDecoration(
          hintText:
              "What are you craving?",
          prefixIcon:
              const Icon(Icons.search),
          filled: true,
          fillColor: Colors.white,
          contentPadding:
              const EdgeInsets.symmetric(
            vertical: 0,
          ),
          border: OutlineInputBorder(
            borderRadius:
                BorderRadius.circular(30),
            borderSide:
                BorderSide.none,
          ),
        ),
      ),
    );
  }

  Widget _buildSectionTitle(
    String title, {
    required VoidCallback onTap,
  }) {
    return Padding(
      padding:
          const EdgeInsets.fromLTRB(
        16,
        20,
        16,
        10,
      ),
      child: Row(
        children: [
          Text(
            title,
            style: const TextStyle(
              fontSize: 18,
              fontWeight:
                  FontWeight.bold,
            ),
          ),

          const Spacer(),

          GestureDetector(
            onTap: onTap,
            child: const Text(
              "See All",
              style: TextStyle(
                color:
                    AppColors.primary,
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildTrending() {
    return SizedBox(
      height: 180,
      child: ListView(
        scrollDirection:
            Axis.horizontal,
        padding:
            const EdgeInsets.only(
          left: 16,
        ),
        children: [
          _trendingCard(
            "Midnight Sushi Art",
            "assets/images/salads.png",
            hot: true,
          ),

          _trendingCard(
            "Fiesta Taco",
            "assets/images/screen.png",
            fast: true,
          ),
        ],
      ),
    );
  }

  Widget _trendingCard(
    String title,
    String image, {
    bool hot = false,
    bool fast = false,
  }) {
    return GestureDetector(
      onTap: () {
        _openProduct(
          title: title,
          image: image,
          description:
              "Delicious chef special made with premium ingredients.",
          price: "24.99",
        );
      },
      child: Container(
        width: 250,
        margin:
            const EdgeInsets.only(
          right: 12,
        ),
        decoration: BoxDecoration(
          borderRadius:
              BorderRadius.circular(16),
          image: DecorationImage(
            image: AssetImage(image),
            fit: BoxFit.cover,
          ),
        ),
        child: Stack(
          children: [
            Container(
              decoration: BoxDecoration(
                borderRadius:
                    BorderRadius
                        .circular(16),
                gradient:
                    LinearGradient(
                  colors: [
                    Colors.black
                        .withOpacity(0.1),
                    Colors.black
                        .withOpacity(0.6),
                  ],
                  begin:
                      Alignment.topCenter,
                  end: Alignment
                      .bottomCenter,
                ),
              ),
            ),

            if (hot) _badge("HOT"),

            if (fast) _badge("FAST"),

            Positioned(
              bottom: 10,
              left: 10,
              child: Text(
                title,
                style:
                    const TextStyle(
                  color:
                      AppColors.primary,
                  fontWeight:
                      FontWeight.bold,
                  fontSize: 16,
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _badge(String text) {
    return Positioned(
      top: 10,
      left: 10,
      child: Container(
        padding:
            const EdgeInsets.symmetric(
          horizontal: 8,
          vertical: 4,
        ),
        decoration: BoxDecoration(
          color: AppColors.secondary,
          borderRadius:
              BorderRadius.circular(
                  10),
        ),
        child: Text(
          text,
          style: const TextStyle(
            color: Colors.white,
            fontSize: 12,
          ),
        ),
      ),
    );
  }

  // FIXED CATEGORY NAVIGATION
  Widget _buildCategories() {
    final categories = [
      {
        "title": "Pizza",
        "image":
            "assets/images/pizzas.png",
        "description":
            "Freshly baked cheesy pizza with premium toppings.",
        "price": "16.99",
      },
      {
        "title": "Burgers",
        "image":
            "assets/images/burgers.png",
        "description":
            "Juicy grilled burgers loaded with flavor.",
        "price": "12.99",
      },
      {
        "title": "Healthy",
        "image":
            "assets/images/salads.png",
        "description":
            "Healthy fresh bowls packed with nutrition.",
        "price": "10.99",
      },
    ];

    return SizedBox(
      height: 115,
      child: ListView.builder(
        scrollDirection:
            Axis.horizontal,
        itemCount: categories.length,
        padding:
            const EdgeInsets.only(
          left: 16,
        ),
        itemBuilder:
            (context, index) {
          final item =
              categories[index];

          return GestureDetector(
            onTap: () {
              setState(() {
                selectedCategory =
                    index;
              });

              _openProduct(
                title:
                    item["title"]
                        as String,
                image:
                    item["image"]
                        as String,
                description:
                    item["description"]
                        as String,
                price:
                    item["price"]
                        as String,
              );
            },
            child: AnimatedContainer(
              duration:
                  const Duration(
                milliseconds: 250,
              ),
              margin:
                  const EdgeInsets.only(
                right: 14,
              ),
              width: 90,
              decoration:
                  BoxDecoration(
                color:
                    selectedCategory ==
                            index
                        ? AppColors
                            .primary
                        : Colors.white,
                borderRadius:
                    BorderRadius
                        .circular(18),
              ),
              child: Column(
                mainAxisAlignment:
                    MainAxisAlignment
                        .center,
                children: [
                  Container(
                    width: 52,
                    height: 52,
                    decoration:
                        BoxDecoration(
                      shape:
                          BoxShape.circle,
                      image:
                          DecorationImage(
                        image:
                            AssetImage(
                          item["image"]
                              as String,
                        ),
                        fit: BoxFit.cover,
                      ),
                    ),
                  ),

                  const SizedBox(
                      height: 10),

                  Text(
                    item["title"]
                        as String,
                    style:
                        TextStyle(
                      color:
                          selectedCategory ==
                                  index
                              ? Colors
                                  .white
                              : Colors
                                  .black,
                    ),
                  ),
                ],
              ),
            ),
          );
        },
      ),
    );
  }

  Widget _buildPopular() {
    return Column(
      children: [
        _popularCard(
          0,
          "Double Truffle Burger",
          "assets/images/browse_phone.png",
          "Caramelized onions...",
          "18.50",
        ),

        _popularCard(
          1,
          "Gourmet Pepperoni",
          "assets/images/welcome_dishes.png",
          "Stone baked sourdough...",
          "22.00",
        ),
      ],
    );
  }

  Widget _popularCard(
    int index,
    String title,
    String image,
    String desc,
    String price,
  ) {
    final isLiked =
        likedItems.contains(index);

    return GestureDetector(
      onTap: () {
        _openProduct(
          title: title,
          image: image,
          description: desc,
          price: price,
        );
      },
      child: Container(
        margin:
            const EdgeInsets.symmetric(
          horizontal: 16,
          vertical: 10,
        ),
        padding:
            const EdgeInsets.all(12),
        decoration: BoxDecoration(
          color: Colors.white,
          borderRadius:
              BorderRadius.circular(16),
        ),
        child: Row(
          children: [
            Image.asset(
              image,
              width: 70,
              height: 70,
              fit: BoxFit.cover,
            ),

            const SizedBox(width: 10),

            Expanded(
              child: Column(
                crossAxisAlignment:
                    CrossAxisAlignment
                        .start,
                children: [
                  Text(
                    title,
                    style:
                        const TextStyle(
                      fontWeight:
                          FontWeight.bold,
                    ),
                  ),

                  Text(
                    desc,
                    style:
                        const TextStyle(
                      color: AppColors.darkGray,
                    ),
                  ),

                  const SizedBox(
                      height: 5),

                  Text(
                    "\$$price",
                    style:
                        const TextStyle(
                      color:
                          AppColors.primary,
                      fontWeight:
                          FontWeight.bold,
                    ),
                  ),
                ],
              ),
            ),

            Column(
              children: [
                GestureDetector(
                  onTap: () =>
                      _toggleLike(index),
                  child: Icon(
                    isLiked
                        ? Icons.favorite
                        : Icons
                            .favorite_border,
                    color:
                        AppColors.secondary,
                  ),
                ),

                const SizedBox(
                    height: 10),

                ElevatedButton(
                  onPressed: () {
                    _openProduct(
                      title: title,
                      image: image,
                      description: desc,
                      price: price,
                    );
                  },
                  style:
                      ElevatedButton.styleFrom(
                    backgroundColor:
                        AppColors.primary,
                  ),
                  child: Text(
                    "Add",
                    style:
                        const TextStyle(
                      color: AppColors.white,
                    ),
                  ),
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildBottomNav() {
    return BottomNavigationBar(
      currentIndex: 0,
      backgroundColor: Colors.white,
      selectedItemColor:
          AppColors.primary,
      unselectedItemColor:
          Colors.grey,
      type:
          BottomNavigationBarType.fixed,
      onTap: (index) {
        switch (index) {
          case 0:
            break;

          case 1:
            Navigator.push(
              context,
              MaterialPageRoute(
                builder: (_) =>
                    const OrderScreen(),
              ),
            );
            break;

          case 2:
            Navigator.push(
              context,
              MaterialPageRoute(
                builder: (_) =>
                    const OffersScreen(),
              ),
            );
            break;

          case 3:
            Navigator.push(
              context,
              MaterialPageRoute(
                builder: (_) =>
                    const ProfileScreen(),
              ),
            );
            break;
        }
      },
      items: const [
        BottomNavigationBarItem(
          icon: Icon(Icons.home),
          label: "Discover",
        ),

        BottomNavigationBarItem(
          icon:
              Icon(Icons.shopping_cart),
          label: "Orders",
        ),

        BottomNavigationBarItem(
          icon:
              Icon(Icons.local_offer),
          label: "Offers",
        ),

        BottomNavigationBarItem(
          icon: Icon(Icons.person),
          label: "Profile",
        ),
      ],
    );
  }
}