import 'package:flutter/material.dart';
import '../../core/app_colors.dart';
import 'detailsScreen.dart';
import 'offers_screen.dart';
import 'profile_screen.dart';
import 'home_screen.dart';
import 'cart_screen.dart';
import 'auth/login.dart';

class OrderScreen extends StatefulWidget {
  const OrderScreen({super.key});

  @override
  State<OrderScreen> createState() => _OrderScreenState();
}

class _OrderScreenState extends State<OrderScreen> {
  int currentIndex = 1;

  final List<Map<String, dynamic>> offers = [
    {
      "title": "Family Feast",
      "subtitle": "2 Large Pizzas, 1 side, and 2L Drink",
      "price": "24.99",
      "image": "assets/images/screen.png",
    },
    {
      "title": "Midweek Special",
      "subtitle":
          "Gourmet Burger + Truffle Fries + Shake",
      "price": "15.50",
      "image": "assets/images/burgers.png",
    },
  ];

  final List<Map<String, dynamic>> specials = [
    {
      "title": "Power Poke Bowl",
      "subtitle":
          "Salmon, Avocado, Edamame, Rice",
      "price": "12.00",
      "image": "assets/images/salads.png",
    },
    {
      "title": "Midnight Pasta",
      "subtitle":
          "Traditional Carbonara + Glass of Wine",
      "price": "18.99",
      "image": "assets/images/italian.png",
    },
    {
      "title": "Brunch Box",
      "subtitle":
          "3 Pancakes, Fruit Salad, Coffee",
      "price": "14.00",
      "image": "assets/images/desserts.png",
    },
  ];

  void addToCart(String item) {
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        backgroundColor: AppColors.primary,
        content: Text("$item added to cart"),
      ),
    );
  }

  void openDetails({
    required String title,
    required String subtitle,
    required String price,
    required String image,
  }) {
    Navigator.push(
      context,
      MaterialPageRoute(
        builder: (_) => ProductDetailScreen(
          title: title,
          image: image,
          description: subtitle,
          price: price,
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

              const SizedBox(height: 10),

              _sectionTitle(),

              const SizedBox(height: 10),

              ...offers.map(
                (item) => _offerCard(
                  title: item["title"],
                  subtitle:
                      item["subtitle"],
                  price: item["price"],
                  image: item["image"],
                ),
              ),

              const SizedBox(height: 20),

              _dailySpecialTitle(),

              const SizedBox(height: 10),

              ...specials.map(
                (item) => _dailyCard(
                  title: item["title"],
                  subtitle:
                      item["subtitle"],
                  price: item["price"],
                  image: item["image"],
                ),
              ),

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
              fontSize: 24,
              fontWeight:
                  FontWeight.bold,
              color: AppColors.primary,
            ),
          ),

          const Spacer(),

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
                        10),
              ),
              child: const Icon(
                Icons
                    .shopping_basket_outlined,
                color: AppColors.primary,
                size: 20,
              ),
            ),
          ),
        ],
      ),
    );
  }

  // ================= SECTION TITLE =================

  Widget _sectionTitle() {
    return Padding(
      padding:
          const EdgeInsets.symmetric(
        horizontal: 14,
      ),
      child: Row(
        children: [
          Container(
            padding:
                const EdgeInsets.symmetric(
              horizontal: 8,
              vertical: 4,
            ),
            decoration: BoxDecoration(
              color: AppColors.secondary,
              borderRadius:
                  BorderRadius.circular(
                      8),
            ),
            child: const Text(
              "HOT DEALS",
              style: TextStyle(
                color: Colors.white,
                fontSize: 10,
                fontWeight:
                    FontWeight.bold,
              ),
            ),
          ),

          const SizedBox(width: 10),

          const Expanded(
            child: Text(
              "Limited Time Offers",
              style: TextStyle(
                fontSize: 26,
                fontWeight:
                    FontWeight.bold,
              ),
            ),
          ),

          GestureDetector(
            onTap: () {},
            child: const Text(
              "View All >",
              style: TextStyle(
                color:
                    AppColors.primary,
                fontWeight:
                    FontWeight.w600,
                fontSize: 13,
              ),
            ),
          ),
        ],
      ),
    );
  }

  // ================= OFFER CARD =================

  Widget _offerCard({
    required String title,
    required String subtitle,
    required String price,
    required String image,
  }) {
    return Container(
      margin:
          const EdgeInsets.symmetric(
        horizontal: 14,
        vertical: 10,
      ),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius:
            BorderRadius.circular(20),
      ),
      child: Column(
        children: [
          Stack(
            children: [
              ClipRRect(
                borderRadius:
                    const BorderRadius.vertical(
                  top: Radius.circular(20),
                ),
                child: Image.asset(
                  image,
                  height: 180,
                  width: double.infinity,
                  fit: BoxFit.cover,
                ),
              ),

              Positioned(
                bottom: 12,
                left: 12,
                child: Container(
                  padding:
                      const EdgeInsets.symmetric(
                    horizontal: 10,
                    vertical: 5,
                  ),
                  decoration: BoxDecoration(
                    color: AppColors.primary,
                    borderRadius:
                        BorderRadius.circular(
                            10),
                  ),
                  child: Text(
                    "\$$price",
                    style: const TextStyle(
                      color: Colors.white,
                      fontWeight:
                          FontWeight.bold,
                    ),
                  ),
                ),
              ),
            ],
          ),

          Padding(
            padding:
                const EdgeInsets.all(14),
            child: Column(
              crossAxisAlignment:
                  CrossAxisAlignment.start,
              children: [
                Text(
                  title,
                  style: const TextStyle(
                    fontWeight:
                        FontWeight.bold,
                    fontSize: 20,
                  ),
                ),

                const SizedBox(height: 4),

                Text(
                  subtitle,
                  style: TextStyle(
                    color:
                        Colors.grey.shade700,
                    fontSize: 12,
                  ),
                ),

                const SizedBox(height: 16),

                Row(
                  children: [
                    Expanded(
                      child:
                          ElevatedButton.icon(
                        onPressed: () =>
                            addToCart(title),
                        style:
                            ElevatedButton.styleFrom(
                          backgroundColor:
                              AppColors.primary,
                          padding:
                              const EdgeInsets.symmetric(
                            vertical: 14,
                          ),
                        ),
                        icon: const Icon(
                          Icons
                              .shopping_cart_outlined,
                          size: 18,
                          color: Colors.white,
                        ),
                        label: const Text(
                          "Add To Cart",
                          style: TextStyle(
                            color:
                                Colors.white,
                          ),
                        ),
                      ),
                    ),

                    const SizedBox(width: 10),

                    Expanded(
                      child: OutlinedButton(
                        onPressed: () =>
                            openDetails(
                          title: title,
                          subtitle:
                              subtitle,
                          price: price,
                          image: image,
                        ),
                        child: const Text(
                          "View Details",
                        ),
                      ),
                    ),
                  ],
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  // ================= DAILY TITLE =================

  Widget _dailySpecialTitle() {
    return const Padding(
      padding:
          EdgeInsets.symmetric(
        horizontal: 14,
      ),
      child: Align(
        alignment:
            Alignment.centerLeft,
        child: Text(
          "Daily Specials",
          style: TextStyle(
            fontSize: 28,
            fontWeight:
                FontWeight.bold,
          ),
        ),
      ),
    );
  }

  // ================= DAILY CARD =================

  Widget _dailyCard({
    required String title,
    required String subtitle,
    required String price,
    required String image,
  }) {
    return GestureDetector(
      onTap: () => openDetails(
        title: title,
        subtitle: subtitle,
        price: price,
        image: image,
      ),
      child: Container(
        margin:
            const EdgeInsets.symmetric(
          horizontal: 14,
          vertical: 7,
        ),
        padding:
            const EdgeInsets.all(10),
        decoration: BoxDecoration(
          color: Colors.white,
          borderRadius:
              BorderRadius.circular(18),
        ),
        child: Row(
          children: [
            Container(
              width: 58,
              height: 58,
              decoration: BoxDecoration(
                borderRadius:
                    BorderRadius.circular(
                        14),
                image: DecorationImage(
                  image:
                      AssetImage(image),
                  fit: BoxFit.cover,
                ),
              ),
            ),

            const SizedBox(width: 12),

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
                      fontSize: 14,
                    ),
                  ),

                  const SizedBox(height: 3),

                  Text(
                    subtitle,
                    style: TextStyle(
                      fontSize: 11,
                      color: Colors
                          .grey.shade600,
                    ),
                  ),

                  const SizedBox(height: 6),

                  Text(
                    "\$$price",
                    style:
                        const TextStyle(
                      color:
                          AppColors.primary,
                      fontWeight:
                          FontWeight.bold,
                      fontSize: 15,
                    ),
                  ),
                ],
              ),
            ),

            GestureDetector(
              onTap: () =>
                  addToCart(title),
              child: Container(
                width: 36,
                height: 36,
                decoration: BoxDecoration(
                  color:
                      AppColors.tertiary,
                  borderRadius:
                      BorderRadius.circular(
                          12),
                ),
                child: const Icon(
                  Icons.add_shopping_cart,
                  color:
                      AppColors.primary,
                  size: 18,
                ),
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
      currentIndex: 1,
      backgroundColor: Colors.white,
      selectedItemColor:
          AppColors.primary,
      unselectedItemColor:
          Colors.grey,
      type:
          BottomNavigationBarType.fixed,
      onTap: (index) {
        switch (index) {
          case 1:
            break;

          case 0:
            Navigator.push(
              context,
              MaterialPageRoute(
                builder: (_) =>
                    const HomeScreen(),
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