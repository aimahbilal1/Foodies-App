import 'package:flutter/material.dart';
import '../../core/app_colors.dart';
import 'home_screen.dart';
import 'order_screen.dart';
import 'profile_screen.dart';
import 'auth/login.dart';
import 'detailsScreen.dart';
import 'cart_screen.dart';

class OffersScreen extends StatefulWidget {
  const OffersScreen({super.key});

  @override
  State<OffersScreen> createState() =>
      _OffersScreenState();
}

class _OffersScreenState
    extends State<OffersScreen> {
  int currentIndex = 2;

  int selectedCategory = 0;

  final List<String> categories = [
    "All Offers",
    "Burgers",
    "Sushi",
    "Desserts",
    "Italian",
  ];

  Set<int> likedItems = {};

  final List<Map<String, dynamic>> offers = [
    {
      "title": "The Monster Burger",
      "image": "assets/images/burgers.png",
      "price": "11.99",
      "rating": "4.8",
      "tag": "Burger",
    },
    {
      "title": "Imperial Sushi Set",
      "image": "assets/images/italian.png",
      "price": "12.00",
      "rating": "4.9",
      "tag": "Sushi",
    },
    {
      "title": "Vitality Power Bowl",
      "image": "assets/images/salads.png",
      "price": "10.50",
      "rating": "4.7",
      "tag": "Healthy",
    },
    {
      "title": "Blueberry Stack",
      "image": "assets/images/desserts.png",
      "price": "9.00",
      "rating": "4.6",
      "tag": "Dessert",
    },
  ];

  final List<Map<String, dynamic>>
      moreOffers = [
    {
      "title": "Loaded Nachos",
      "image": "assets/images/italian.png",
      "price": "8.99",
      "rating": "4.5",
      "tag": "Mexican",
    },
    {
      "title": "Italian Gold",
      "image": "assets/images/screen.png",
      "price": "14.99",
      "rating": "4.9",
      "tag": "Italian",
    },
  ];

  final GlobalKey _bundleKey = GlobalKey();

  void _toggleLike(int index) {
    setState(() {
      if (likedItems.contains(index)) {
        likedItems.remove(index);
      } else {
        likedItems.add(index);
      }
    });
  }

  void addToCart(String item) {
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        backgroundColor: AppColors.primary,
        content: Text("$item added to cart"),
      ),
    );
  }

  // ================= PRODUCT DETAILS NAVIGATION =================

  void openDetails(Map<String, dynamic> item) {
    Navigator.push(
      context,
      MaterialPageRoute(
        builder: (_) => ProductDetailScreen(
          title: item["title"],
          image: item["image"],
          description:
              "Delicious premium meal prepared with fresh ingredients and rich flavors.",
          price: item["price"],
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor:
          const Color(0xFFFDF7F5),

      drawer: _buildDrawer(),

      body: SafeArea(
        child: SingleChildScrollView(
          child: Column(
            children: [
              _buildHeader(),

              const SizedBox(height: 8),

              _buildFlashBanner(),

              const SizedBox(height: 16),

              _buildCategories(),

              const SizedBox(height: 18),

              _buildOfferGrid(),

              const SizedBox(height: 14),

              GestureDetector(
                onTap: () {
                  Scrollable.ensureVisible(
                    _bundleKey.currentContext!,
                    duration:
                        const Duration(
                      milliseconds: 700,
                    ),
                  );
                },
                child: const Text(
                  "View All Offers →",
                  style: TextStyle(
                    color:
                        AppColors.primary,
                    fontWeight:
                        FontWeight.bold,
                  ),
                ),
              ),

              const SizedBox(height: 22),

              _buildBundleTitle(),

              const SizedBox(height: 10),

              _buildMoreOffers(),

              const SizedBox(height: 25),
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
          topRight:
              Radius.circular(30),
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
                      color:
                          Colors.white,
                    ),
                  ),

                  const SizedBox(height: 5),

                  Text(
                    "explorer@foodies.com",
                    style: TextStyle(
                      fontSize: 13,
                      color: Colors.white
                          .withOpacity(
                              0.85),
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
                              color: Colors
                                  .white,
                              fontWeight:
                                  FontWeight
                                      .bold,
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
              child:
                  SingleChildScrollView(
                child: Padding(
                  padding:
                      const EdgeInsets
                          .symmetric(
                    horizontal: 16,
                  ),
                  child: Column(
                    children: [
                      const SizedBox(
                          height: 24),

                      _drawerItem(
                        Icons
                            .location_on_outlined,
                        "Address Book",
                        () {},
                      ),

                      _drawerItem(
                        Icons.access_time,
                        "Previous Orders",
                        () {
                          Navigator.push(
                            context,
                            MaterialPageRoute(
                              builder: (_) =>
                                  const OrderScreen(),
                            ),
                          );
                        },
                      ),

                      _drawerItem(
                        Icons
                            .favorite_border,
                        "Favorites",
                        () {},
                      ),

                      _drawerItem(
                        Icons.settings,
                        "Settings",
                        () {},
                      ),

                      const SizedBox(
                          height: 40),

                      GestureDetector(
                        onTap: () {
                          Navigator
                              .pushAndRemoveUntil(
                            context,
                            MaterialPageRoute(
                              builder: (_) =>
                                  const LoginScreen(),
                            ),
                            (route) =>
                                false,
                          );
                        },
                        child: Row(
                          children: const [
                            Icon(
                              Icons.logout,
                              color:
                                  AppColors
                                      .secondary,
                            ),
                            SizedBox(width: 10),
                            Text(
                              "Logout",
                              style: TextStyle(
                                color:
                                    AppColors
                                        .secondary,
                                fontWeight:
                                    FontWeight
                                        .bold,
                              ),
                            ),
                          ],
                        ),
                      ),

                      const SizedBox(
                          height: 30),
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

  Widget _drawerItem(
    IconData icon,
    String title,
    VoidCallback onTap,
  ) {
    return ListTile(
      leading: Icon(
        icon,
        color: Colors.black54,
      ),
      title: Text(
        title,
        style: const TextStyle(
          fontWeight:
              FontWeight.w500,
        ),
      ),
      onTap: () {
        Navigator.pop(context);
        onTap();
      },
    );
  }

  // ================= HEADER =================

  Widget _buildHeader() {
    return Padding(
      padding:
          const EdgeInsets.symmetric(
        horizontal: 14,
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
                    const EdgeInsets.all(8),
                decoration:
                    BoxDecoration(
                  color: Colors.white,
                  borderRadius:
                      BorderRadius.circular(
                          10),
                ),
                child: const Icon(
                  Icons.menu,
                  color:
                      AppColors.primary,
                ),
              ),
            ),
          ),

          const Spacer(),

          const Text(
            "Foodies",
            style: TextStyle(
              color:
                  AppColors.primary,
              fontWeight:
                  FontWeight.bold,
              fontSize: 22,
            ),
          ),

          const Spacer(),

          // ================= FIXED CART NAVIGATION =================

          GestureDetector(
  onTap: () {
    Navigator.push(
      context,
      MaterialPageRoute(
        builder: (_) => const MyCartScreen(),
      ),
    );
  },
  child: Container(
    padding: const EdgeInsets.all(8),
    decoration: BoxDecoration(
      color: Colors.white,
      borderRadius: BorderRadius.circular(10),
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

  // ================= FLASH BANNER =================

  Widget _buildFlashBanner() {
    return Container(
      margin:
          const EdgeInsets.symmetric(
        horizontal: 14,
      ),
      padding: const EdgeInsets.all(18),
      decoration: BoxDecoration(
        borderRadius:
            BorderRadius.circular(20),
        gradient:
            const LinearGradient(
          colors: [
            Color(0xFFFF5F6D),
            Color(0xFFFF8E53),
          ],
        ),
      ),
      child: Row(
        children: [
          Expanded(
            child: Column(
              crossAxisAlignment:
                  CrossAxisAlignment
                      .start,
              children: [
                Container(
                  padding:
                      const EdgeInsets
                          .symmetric(
                    horizontal: 8,
                    vertical: 4,
                  ),
                  decoration:
                      BoxDecoration(
                    color: Colors.white24,
                    borderRadius:
                        BorderRadius
                            .circular(20),
                  ),
                  child: const Text(
                    "LIMITED TIME",
                    style: TextStyle(
                      color:
                          Colors.white,
                      fontSize: 10,
                    ),
                  ),
                ),

                const SizedBox(
                    height: 12),

                const Text(
                  "Flash Deals!\nUp to 60% OFF",
                  style: TextStyle(
                    color: Colors.white,
                    fontSize: 26,
                    fontWeight:
                        FontWeight.bold,
                  ),
                ),
              ],
            ),
          ),

          const SizedBox(width: 12),

          Container(
            width: 95,
            height: 95,
            decoration:
                const BoxDecoration(
              shape: BoxShape.circle,
              color: Colors.white24,
            ),
            child: ClipOval(
              child: Image.asset(
                "assets/images/pizzas.png",
                fit: BoxFit.cover,
              ),
            ),
          ),
        ],
      ),
    );
  }

  // ================= CATEGORIES =================

  Widget _buildCategories() {
    return SizedBox(
      height: 40,
      child: ListView.builder(
        scrollDirection:
            Axis.horizontal,
        padding:
            const EdgeInsets.symmetric(
          horizontal: 14,
        ),
        itemCount: categories.length,
        itemBuilder:
            (context, index) {
          final selected =
              selectedCategory ==
                  index;

          return GestureDetector(
            onTap: () {
              setState(() {
                selectedCategory =
                    index;
              });
            },
            child: Container(
              margin:
                  const EdgeInsets.only(
                right: 10,
              ),
              padding:
                  const EdgeInsets
                      .symmetric(
                horizontal: 16,
                vertical: 10,
              ),
              decoration:
                  BoxDecoration(
                color: selected
                    ? AppColors.primary
                    : Colors.white,
                borderRadius:
                    BorderRadius
                        .circular(25),
              ),
              child: Text(
                categories[index],
                style: TextStyle(
                  color: selected
                      ? Colors.white
                      : Colors.black87,
                  fontWeight:
                      FontWeight.w600,
                  fontSize: 12,
                ),
              ),
            ),
          );
        },
      ),
    );
  }

  // ================= OFFER GRID =================

  Widget _buildOfferGrid() {
    return Padding(
      padding:
          const EdgeInsets.symmetric(
        horizontal: 14,
      ),
      child: GridView.builder(
        shrinkWrap: true,
        physics:
            const NeverScrollableScrollPhysics(),
        itemCount: offers.length,
        gridDelegate:
            const SliverGridDelegateWithFixedCrossAxisCount(
          crossAxisCount: 2,
          childAspectRatio: 0.62,
          crossAxisSpacing: 12,
          mainAxisSpacing: 14,
        ),
        itemBuilder:
            (context, index) {
          final item = offers[index];

          return _offerCard(
            index: index,
            item: item,
          );
        },
      ),
    );
  }

  // ================= OFFER CARD =================

  Widget _offerCard({
    required int index,
    required Map<String, dynamic>
        item,
  }) {
    final isLiked =
        likedItems.contains(index);

    return GestureDetector(
      // ================= ENTIRE CARD NAVIGATION =================

      onTap: () => openDetails(item),

      child: Container(
        decoration: BoxDecoration(
          color: Colors.white,
          borderRadius:
              BorderRadius.circular(
                  18),
          boxShadow: [
            BoxShadow(
              color: Colors.black
                  .withOpacity(0.04),
              blurRadius: 10,
              offset:
                  const Offset(0, 5),
            ),
          ],
        ),
        child: Column(
          children: [
            SizedBox(
              height: 140,
              child: Stack(
                children: [
                  ClipRRect(
                    borderRadius:
                        const BorderRadius
                            .vertical(
                      top:
                          Radius.circular(
                              18),
                    ),
                    child: Image.asset(
                      item["image"],
                      width:
                          double.infinity,
                      height: 140,
                      fit: BoxFit.cover,
                    ),
                  ),

                  Positioned(
                    top: 10,
                    right: 10,
                    child:
                        GestureDetector(
                      onTap: () =>
                          _toggleLike(
                              index),
                      child: Container(
                        width: 30,
                        height: 30,
                        decoration:
                            const BoxDecoration(
                          color:
                              Colors.white,
                          shape: BoxShape
                              .circle,
                        ),
                        child: Icon(
                          isLiked
                              ? Icons
                                  .favorite
                              : Icons
                                  .favorite_border,
                          color: AppColors
                              .secondary,
                          size: 18,
                        ),
                      ),
                    ),
                  ),
                ],
              ),
            ),

            Expanded(
              child: Padding(
                padding:
                    const EdgeInsets.all(
                        10),
                child: Column(
                  crossAxisAlignment:
                      CrossAxisAlignment
                          .start,
                  children: [
                    Text(
                      item["title"],
                      maxLines: 2,
                      overflow:
                          TextOverflow
                              .ellipsis,
                      style:
                          const TextStyle(
                        fontWeight:
                            FontWeight
                                .bold,
                        fontSize: 13,
                      ),
                    ),

                    const SizedBox(
                        height: 4),

                    Row(
                      children: [
                        const Icon(
                          Icons.star,
                          color:
                              Colors.orange,
                          size: 14,
                        ),

                        const SizedBox(
                            width: 3),

                        Text(
                          item["rating"],
                          style:
                              const TextStyle(
                            fontSize: 11,
                          ),
                        ),

                        const Spacer(),

                        Text(
                          "\$${item["price"]}",
                          style:
                              const TextStyle(
                            color:
                                AppColors
                                    .primary,
                            fontWeight:
                                FontWeight
                                    .bold,
                          ),
                        ),
                      ],
                    ),

                    const Spacer(),

                    Row(
                      children: [
                        Expanded(
                          child:
                              ElevatedButton(
                            onPressed: () =>
                                addToCart(
                              item[
                                  "title"],
                            ),
                            style:
                                ElevatedButton.styleFrom(
                              backgroundColor:
                                  AppColors
                                      .primary,
                              elevation: 0,
                              minimumSize:
                                  const Size(
                                0,
                                36,
                              ),
                              shape:
                                  RoundedRectangleBorder(
                                borderRadius:
                                    BorderRadius.circular(
                                        10),
                              ),
                            ),
                            child:
                                const Text(
                              "Add",
                              style:
                                  TextStyle(
                                color: Colors
                                    .white,
                                fontSize:
                                    12,
                              ),
                            ),
                          ),
                        ),

                        const SizedBox(
                            width: 6),

                        // ================= FIXED ARROW NAVIGATION =================

                        GestureDetector(
                          onTap: () =>
                              openDetails(
                                  item),
                          child: Container(
                            padding:
                                const EdgeInsets
                                    .all(9),
                            decoration:
                                BoxDecoration(
                              color:
                                  AppColors
                                      .tertiary,
                              borderRadius:
                                  BorderRadius.circular(
                                      10),
                            ),
                            child:
                                const Icon(
                              Icons
                                  .arrow_forward,
                              color:
                                  AppColors
                                      .primary,
                              size: 18,
                            ),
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
  }

  // ================= BUNDLE TITLE =================

  Widget _buildBundleTitle() {
    return Padding(
      key: _bundleKey,
      padding:
          const EdgeInsets.symmetric(
        horizontal: 14,
      ),
      child: const Row(
        children: [
          Text(
            "Bundle & Save",
            style: TextStyle(
              fontSize: 20,
              fontWeight:
                  FontWeight.bold,
            ),
          ),
        ],
      ),
    );
  }

  // ================= MORE OFFERS =================

  Widget _buildMoreOffers() {
    return SizedBox(
      height: 180,
      child: ListView.builder(
        scrollDirection:
            Axis.horizontal,
        padding:
            const EdgeInsets.symmetric(
          horizontal: 14,
        ),
        itemCount:
            moreOffers.length,
        itemBuilder:
            (context, index) {
          final item =
              moreOffers[index];

          return GestureDetector(
            onTap: () =>
                openDetails(item),
            child: Container(
              width: 170,
              margin:
                  const EdgeInsets.only(
                right: 14,
              ),
              decoration:
                  BoxDecoration(
                color: Colors.white,
                borderRadius:
                    BorderRadius
                        .circular(18),
              ),
              child: Column(
                children: [
                  ClipRRect(
                    borderRadius:
                        const BorderRadius
                            .vertical(
                      top:
                          Radius.circular(
                              18),
                    ),
                    child: Image.asset(
                      item["image"],
                      height: 100,
                      width:
                          double.infinity,
                      fit: BoxFit.cover,
                    ),
                  ),

                  Padding(
                    padding:
                        const EdgeInsets
                            .all(10),
                    child: Column(
                      crossAxisAlignment:
                          CrossAxisAlignment
                              .start,
                      children: [
                        Text(
                          item["title"],
                          style:
                              const TextStyle(
                            fontWeight:
                                FontWeight
                                    .bold,
                          ),
                        ),

                        const SizedBox(
                            height: 5),

                        Text(
                          "\$${item["price"]}",
                          style:
                              const TextStyle(
                            color:
                                AppColors
                                    .primary,
                            fontWeight:
                                FontWeight
                                    .bold,
                          ),
                        ),
                      ],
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

  // ================= BOTTOM NAV =================

  Widget _buildBottomNav() {
    return BottomNavigationBar(
      currentIndex: currentIndex,
      selectedItemColor:
          AppColors.primary,
      unselectedItemColor:
          Colors.grey,
      backgroundColor:
          Colors.white,
      type:
          BottomNavigationBarType
              .fixed,
      onTap: (index) {
        if (index ==
            currentIndex) {
          return;
        }

        if (index == 0) {
          Navigator.push(
            context,
            MaterialPageRoute(
              builder: (_) =>
                  const HomeScreen(),
            ),
          );
        } else if (index == 1) {
          Navigator.push(
            context,
            MaterialPageRoute(
              builder: (_) =>
                  const OrderScreen(),
            ),
          );
        } else if (index == 3) {
          Navigator.push(
            context,
            MaterialPageRoute(
              builder: (_) =>
                  const ProfileScreen(),
            ),
          );
        }
      },
      items: const [
        BottomNavigationBarItem(
          icon:
              Icon(Icons.home_outlined),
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
          icon:
              Icon(Icons.person_outline),
          label: "Profile",
        ),
      ],
    );
  }
}