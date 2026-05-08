import 'package:flutter/material.dart';
import '../../core/app_colors.dart';
import 'auth/login.dart';
import 'home_screen.dart';
import 'offers_screen.dart';
import 'order_screen.dart';
import 'cart_screen.dart';

class ProfileScreen extends StatefulWidget {
  const ProfileScreen({super.key});

  @override
  State<ProfileScreen> createState() =>
      _ProfileScreenState();
}

class _ProfileScreenState
    extends State<ProfileScreen> {
  // ================= EDIT CONTROLLERS =================

  final TextEditingController nameController =
      TextEditingController(
    text: "Gourmet Explorer",
  );

  final TextEditingController emailController =
      TextEditingController(
    text: "foodie@example.com",
  );

  final TextEditingController passwordController =
      TextEditingController(
    text: "••••••••••••",
  );

  final TextEditingController phoneController =
      TextEditingController(
    text: "+1 (555) 123-4567",
  );

  // ================= CLICK ACTION =================

  void _showMessage(String text) {
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        backgroundColor: AppColors.primary,
        content: Text(text),
      ),
    );
  }

  // ================= BUILD =================

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFF6F1EF),

      drawer: _buildDrawer(),

      body: SafeArea(
        child: SingleChildScrollView(
          child: Column(
            children: [
              _buildHeader(),

              const SizedBox(height: 10),

              _buildProfileTop(),

              const SizedBox(height: 22),

              _buildSectionTitle(
                  "Personal Details"),

              const SizedBox(height: 10),

              _editableTile(
                title: "Name",
                controller: nameController,
              ),

              _editableTile(
                title: "Email",
                controller: emailController,
              ),

              _editableTile(
                title: "Password",
                controller:
                    passwordController,
              ),

              _editableTile(
                title: "Phone",
                controller: phoneController,
              ),

              const SizedBox(height: 22),

              _buildSectionTitle(
                  "Connected Accounts"),

              const SizedBox(height: 12),

              _connectedTile(
                icon: Icons.g_mobiledata,
                title: "Google / Mail",
                color: Colors.orange,
              ),

              _connectedTile(
                icon: Icons.apple,
                title: "Apple ID",
                color: Colors.black,
              ),

              const SizedBox(height: 24),

              _buildSectionTitle(
                  "Account Settings"),

              const SizedBox(height: 12),

              _settingsTile(
                icon:
                    Icons.location_on_outlined,
                title: "Address Book",
                onTap: () {
                  _showMessage(
                    "Address Book clicked",
                  );
                },
              ),

              _settingsTile(
                icon: Icons.card_giftcard,
                title: "Foodies Rewards",
                badge: "HOT",
                onTap: () {
                  _showMessage(
                    "Rewards clicked",
                  );
                },
              ),

              _settingsTile(
                icon:
                    Icons.headphones_outlined,
                title: "Help Center",
                onTap: () {
                  _showMessage(
                    "Help Center clicked",
                  );
                },
              ),

              _settingsTile(
                icon:
                    Icons.description_outlined,
                title: "Terms & Policies",
                onTap: () {
                  _showMessage(
                    "Terms clicked",
                  );
                },
              ),

              const SizedBox(height: 28),

              _logoutButton(),

              const SizedBox(height: 25),
            ],
          ),
        ),
      ),

      bottomNavigationBar: _bottomNav(),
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

                  Container(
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
                          Icons.person_outline,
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
                          ),
                        ),
                      ],
                    ),
                  ),
                ],
              ),
            ),

            Expanded(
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
                        _showMessage(
                          "Address Book clicked",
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
                      Icons.favorite_border,
                      "Favorites",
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
                        _showMessage(
                          "Settings clicked",
                        );
                      },
                    ),

                    const Spacer(),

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

  // ================= PROFILE TOP =================

  Widget _buildProfileTop() {
    return Padding(
      padding: const EdgeInsets.symmetric(
        horizontal: 18,
      ),
      child: Row(
        children: [
          const CircleAvatar(
            radius: 34,
            backgroundImage: AssetImage(
              "assets/images/profile.jpg",
            ),
          ),

          const SizedBox(width: 14),

          Expanded(
            child: Column(
              crossAxisAlignment:
                  CrossAxisAlignment.start,
              children: const [
                Text(
                  "Personal Details",
                  style: TextStyle(
                    fontWeight:
                        FontWeight.bold,
                    fontSize: 18,
                  ),
                ),

                SizedBox(height: 5),

                Text(
                  "Member since 2023",
                  style: TextStyle(
                    color: AppColors.primary,
                    fontSize: 12,
                    fontWeight:
                        FontWeight.w600,
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  // ================= SECTION TITLE =================

  Widget _buildSectionTitle(
      String title) {
    return Padding(
      padding: const EdgeInsets.symmetric(
        horizontal: 18,
      ),
      child: Align(
        alignment: Alignment.centerLeft,
        child: Text(
          title,
          style: const TextStyle(
            fontWeight: FontWeight.bold,
            fontSize: 17,
          ),
        ),
      ),
    );
  }

  // ================= EDITABLE TILE =================

  Widget _editableTile({
    required String title,
    required TextEditingController
        controller,
  }) {
    return Container(
      margin: const EdgeInsets.only(
        left: 18,
        right: 18,
        top: 10,
      ),
      padding: const EdgeInsets.symmetric(
        horizontal: 14,
        vertical: 14,
      ),
      decoration: BoxDecoration(
        color: const Color(0xFFF3DFD8),
        borderRadius:
            BorderRadius.circular(14),
      ),
      child: Row(
        children: [
          Expanded(
            child: TextField(
              controller: controller,
              decoration: InputDecoration(
                border: InputBorder.none,
                labelText: title,
              ),
            ),
          ),

          GestureDetector(
            onTap: () {
              _showMessage(
                "$title saved successfully",
              );
            },
            child: const Icon(
              Icons.save,
              size: 22,
              color: AppColors.primary,
            ),
          ),
        ],
      ),
    );
  }

  // ================= CONNECTED TILE =================

  Widget _connectedTile({
    required IconData icon,
    required String title,
    required Color color,
  }) {
    return GestureDetector(
      onTap: () {
        _showMessage("$title clicked");
      },
      child: Container(
        margin: const EdgeInsets.symmetric(
          horizontal: 18,
          vertical: 6,
        ),
        padding: const EdgeInsets.symmetric(
          horizontal: 14,
          vertical: 15,
        ),
        decoration: BoxDecoration(
          color: const Color(0xFFF3DFD8),
          borderRadius:
              BorderRadius.circular(12),
        ),
        child: Row(
          children: [
            Icon(icon, color: color),

            const SizedBox(width: 12),

            Text(
              title,
              style: const TextStyle(
                fontWeight: FontWeight.w600,
              ),
            ),
          ],
        ),
      ),
    );
  }

  // ================= SETTINGS TILE =================

  Widget _settingsTile({
    required IconData icon,
    required String title,
    required VoidCallback onTap,
    String? badge,
  }) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        margin: const EdgeInsets.symmetric(
          horizontal: 18,
          vertical: 6,
        ),
        padding: const EdgeInsets.symmetric(
          horizontal: 14,
          vertical: 15,
        ),
        decoration: BoxDecoration(
          color: Colors.white,
          borderRadius:
              BorderRadius.circular(14),
        ),
        child: Row(
          children: [
            Icon(
              icon,
              size: 20,
              color: AppColors.primary,
            ),

            const SizedBox(width: 12),

            Expanded(
              child: Text(
                title,
                style: const TextStyle(
                  fontWeight:
                      FontWeight.w600,
                ),
              ),
            ),

            if (badge != null)
              Container(
                padding:
                    const EdgeInsets.symmetric(
                  horizontal: 8,
                  vertical: 3,
                ),
                decoration: BoxDecoration(
                  color: Colors.red,
                  borderRadius:
                      BorderRadius.circular(
                          20),
                ),
                child: Text(
                  badge,
                  style: const TextStyle(
                    color: Colors.white,
                    fontSize: 10,
                    fontWeight:
                        FontWeight.bold,
                  ),
                ),
              ),

            const SizedBox(width: 8),

            const Icon(
              Icons.chevron_right,
              color: Colors.grey,
            ),
          ],
        ),
      ),
    );
  }

  // ================= LOGOUT BUTTON =================

  Widget _logoutButton() {
    return Padding(
      padding: const EdgeInsets.symmetric(
        horizontal: 18,
      ),
      child: GestureDetector(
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
        child: Container(
          height: 54,
          decoration: BoxDecoration(
            borderRadius:
                BorderRadius.circular(14),
            border: Border.all(
              color: AppColors.secondary,
            ),
          ),
          child: const Center(
            child: Text(
              "Logout",
              style: TextStyle(
                color: AppColors.secondary,
                fontWeight:
                    FontWeight.bold,
              ),
            ),
          ),
        ),
      ),
    );
  }

  // ================= BOTTOM NAV =================

  Widget _bottomNav() {
    return BottomNavigationBar(
      currentIndex: 3,
      backgroundColor: Colors.white,
      selectedItemColor:
          AppColors.primary,
      unselectedItemColor:
          Colors.grey,
      type:
          BottomNavigationBarType.fixed,
      onTap: (index) {
        switch (index) {
          case 3:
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