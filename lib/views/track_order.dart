import 'package:flutter/material.dart';
import '../../core/app_colors.dart';
import 'auth/login.dart';
import 'cart_screen.dart';
import 'checkout_screen.dart';
import 'home_screen.dart';
import 'offers_screen.dart';
import 'order_screen.dart';
import 'profile_screen.dart';

class TrackOrderScreen extends StatefulWidget {
  const TrackOrderScreen({super.key});

  @override
  State<TrackOrderScreen> createState() =>
      _TrackOrderScreenState();
}

class _TrackOrderScreenState
    extends State<TrackOrderScreen> {
  // ================= DRAWER ITEM =================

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
          fontWeight: FontWeight.w500,
        ),
      ),
      onTap: () {
        Navigator.pop(context);
        onTap();
      },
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
                        () {
                          Navigator.push(
                            context,
                            MaterialPageRoute(
                              builder: (_) =>
                                  const CheckoutScreen(),
                            ),
                          );
                        },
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
                        "My Favorites",
                        () {
                          Navigator.push(
                            context,
                            MaterialPageRoute(
                              builder: (_) =>
                                  const OffersScreen(),
                            ),
                          );
                        },
                      ),

                      _drawerItem(
                        Icons.settings,
                        "Settings",
                        () {
                          Navigator.push(
                            context,
                            MaterialPageRoute(
                              builder: (_) =>
                                  const ProfileScreen(),
                            ),
                          );
                        },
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
                    const EdgeInsets.all(
                        8),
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
                  size: 18,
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
                size: 18,
              ),
            ),
          ),
        ],
      ),
    );
  }

  // ================= MAP CARD =================

  Widget _mapCard() {
    return Container(
      margin:
          const EdgeInsets.symmetric(
        horizontal: 14,
      ),
      height: 190,
      decoration: BoxDecoration(
        borderRadius:
            BorderRadius.circular(18),
        image: const DecorationImage(
          image: AssetImage(
            "assets/images/map.png",
          ),
          fit: BoxFit.cover,
        ),
      ),
      child: Stack(
        children: [
          Positioned(
            top: 12,
            left: 12,
            child: Container(
              padding:
                  const EdgeInsets.symmetric(
                horizontal: 12,
                vertical: 8,
              ),
              decoration: BoxDecoration(
                color: Colors.black87,
                borderRadius:
                    BorderRadius.circular(
                        20),
              ),
              child: const Text(
                "Kitchen Central",
                style: TextStyle(
                  color: Colors.white,
                  fontSize: 11,
                ),
              ),
            ),
          ),

          Positioned(
            top: 12,
            right: 12,
            child: Container(
              padding:
                  const EdgeInsets.symmetric(
                horizontal: 12,
                vertical: 8,
              ),
              decoration: BoxDecoration(
                color: AppColors.primary,
                borderRadius:
                    BorderRadius.circular(
                        20),
              ),
              child: Row(
                children: const [
                  Icon(
                    Icons.location_on,
                    color: Colors.white,
                    size: 14,
                  ),
                  SizedBox(width: 4),
                  Text(
                    "Home",
                    style: TextStyle(
                      color: Colors.white,
                      fontSize: 11,
                    ),
                  ),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }

  // ================= ETA CARD =================

  Widget _etaCard() {
    return Container(
      margin:
          const EdgeInsets.symmetric(
        horizontal: 14,
        vertical: 14,
      ),
      padding: const EdgeInsets.all(18),
      decoration: BoxDecoration(
        color: const Color(0xFFF7ECE7),
        borderRadius:
            BorderRadius.circular(18),
      ),
      child: Column(
        children: [
          Row(
            mainAxisAlignment:
                MainAxisAlignment.center,
            children: const [
              Icon(
                Icons.access_time_filled,
                color: AppColors.primary,
                size: 18,
              ),
              SizedBox(width: 8),
              Text(
                "Estimated Arrival",
                style: TextStyle(
                  fontWeight:
                      FontWeight.w600,
                ),
              ),
            ],
          ),

          const SizedBox(height: 5),

          const Text(
            "12-15 Min",
            style: TextStyle(
              color: AppColors.secondary,
              fontWeight:
                  FontWeight.bold,
            ),
          ),

          const SizedBox(height: 14),

          Divider(
            color:
                Colors.brown.shade100,
          ),

          const SizedBox(height: 10),

          const Text(
            "Order #FD-98421",
            style: TextStyle(
              fontWeight:
                  FontWeight.bold,
            ),
          ),

          const SizedBox(height: 4),

          const Text(
            "Family Feast",
            style: TextStyle(
              color: Colors.black54,
            ),
          ),
        ],
      ),
    );
  }

  // ================= STATUS CARD =================

  Widget _statusCard() {
    return Container(
      margin:
          const EdgeInsets.symmetric(
        horizontal: 14,
      ),
      padding: const EdgeInsets.all(18),
      decoration: BoxDecoration(
        color: const Color(0xFFF7ECE7),
        borderRadius:
            BorderRadius.circular(18),
      ),
      child: Column(
        crossAxisAlignment:
            CrossAxisAlignment.start,
        children: [
          const Text(
            "Delivery Status",
            style: TextStyle(
              fontWeight:
                  FontWeight.bold,
              fontSize: 16,
            ),
          ),

          const SizedBox(height: 18),

          _statusItem(
            title: "Order Confirmed",
            time: "7:10 PM",
            active: true,
          ),

          _statusItem(
            title: "Preparing your meal",
            time: "7:12 PM",
            active: true,
          ),

          _statusItem(
            title:
                "Rider is at the restaurant",
            time: "7:22 PM",
            active: true,
          ),

          _statusItem(
            title: "Out for Delivery",
            time:
                "Estimated 15 mins away",
            active: true,
            isLast: true,
          ),
        ],
      ),
    );
  }

  Widget _statusItem({
    required String title,
    required String time,
    required bool active,
    bool isLast = false,
  }) {
    return IntrinsicHeight(
      child: Row(
        children: [
          Column(
            children: [
              Container(
                width: 12,
                height: 12,
                decoration: BoxDecoration(
                  shape: BoxShape.circle,
                  color: active
                      ? AppColors.primary
                      : Colors.grey,
                ),
              ),

              if (!isLast)
                Expanded(
                  child: Container(
                    width: 2,
                    color:
                        AppColors.primary,
                  ),
                ),
            ],
          ),

          const SizedBox(width: 14),

          Padding(
            padding:
                const EdgeInsets.only(
              bottom: 24,
            ),
            child: Column(
              crossAxisAlignment:
                  CrossAxisAlignment
                      .start,
              children: [
                Text(
                  title,
                  style: const TextStyle(
                    fontWeight:
                        FontWeight.w600,
                  ),
                ),

                const SizedBox(height: 4),

                Text(
                  time,
                  style: TextStyle(
                    color:
                        Colors.grey.shade600,
                    fontSize: 12,
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  // ================= DRIVER CARD =================

  Widget _driverCard() {
    return Container(
      margin:
          const EdgeInsets.all(14),
      padding: const EdgeInsets.all(18),
      decoration: BoxDecoration(
        color: const Color(0xFF3A2722),
        borderRadius:
            BorderRadius.circular(18),
      ),
      child: Column(
        children: [
          const CircleAvatar(
            radius: 28,
            backgroundImage: AssetImage(
              "assets/images/rider.png",
            ),
          ),

          const SizedBox(height: 10),

          const Text(
            "Alex J.",
            style: TextStyle(
              color: Colors.white,
              fontWeight:
                  FontWeight.bold,
              fontSize: 16,
            ),
          ),

          const SizedBox(height: 4),

          const Text(
            "Your Delivery Hero",
            style: TextStyle(
              color: Colors.white70,
              fontSize: 12,
            ),
          ),

          const SizedBox(height: 18),

          Row(
            children: [
              Expanded(
                child: GestureDetector(
                  onTap: () {
                    ScaffoldMessenger.of(
                            context)
                        .showSnackBar(
                      const SnackBar(
                        content: Text(
                          "Opening Messages...",
                        ),
                      ),
                    );
                  },
                  child: Container(
                    height: 48,
                    decoration: BoxDecoration(
                      color:
                          Colors.white12,
                      borderRadius:
                          BorderRadius
                              .circular(
                                  12),
                    ),
                    child: Row(
                      mainAxisAlignment:
                          MainAxisAlignment
                              .center,
                      children: const [
                        Icon(
                          Icons.message,
                          color:
                              Colors.white,
                          size: 18,
                        ),
                        SizedBox(width: 8),
                        Text(
                          "Message",
                          style: TextStyle(
                            color: Colors
                                .white,
                          ),
                        ),
                      ],
                    ),
                  ),
                ),
              ),

              const SizedBox(width: 12),

              Expanded(
                child: GestureDetector(
                  onTap: () {
                    ScaffoldMessenger.of(
                            context)
                        .showSnackBar(
                      const SnackBar(
                        content: Text(
                          "Calling Rider...",
                        ),
                      ),
                    );
                  },
                  child: Container(
                    height: 48,
                    decoration: BoxDecoration(
                      color:
                          AppColors.primary,
                      borderRadius:
                          BorderRadius
                              .circular(
                                  12),
                    ),
                    child: Row(
                      mainAxisAlignment:
                          MainAxisAlignment
                              .center,
                      children: const [
                        Icon(
                          Icons.call,
                          color:
                              Colors.white,
                          size: 18,
                        ),
                        SizedBox(width: 8),
                        Text(
                          "Call",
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
              ),
            ],
          ),
        ],
      ),
    );
  }

  // ================= BOTTOM NAV =================

  Widget _bottomNav() {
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
          case 0:
            Navigator.push(
              context,
              MaterialPageRoute(
                builder: (_) =>
                    const HomeScreen(),
              ),
            );
            break;

          case 1:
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

  // ================= BUILD =================

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor:
          const Color(0xFFF6F1EE),

      drawer: _buildDrawer(),

      body: SafeArea(
        child: SingleChildScrollView(
          child: Column(
            children: [
              _buildHeader(),

              const SizedBox(height: 10),

              _mapCard(),

              _etaCard(),

              _statusCard(),

              _driverCard(),

              const SizedBox(height: 10),
            ],
          ),
        ),
      ),

      bottomNavigationBar:
          _bottomNav(),
    );
  }
}