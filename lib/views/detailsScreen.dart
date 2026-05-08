import 'package:flutter/material.dart';
import '../../core/app_colors.dart';
import 'cart_screen.dart';

class ProductDetailScreen extends StatefulWidget {
  final String title;
  final String image;
  final String description;
  final String price;

  const ProductDetailScreen({
    super.key,
    required this.title,
    required this.image,
    required this.description,
    required this.price,
  });

  @override
  State<ProductDetailScreen> createState() =>
      _ProductDetailScreenState();
}

class _ProductDetailScreenState
    extends State<ProductDetailScreen> {
  bool isLiked = false;

  int quantity = 1;

  final Map<String, bool> addOns = {
    "Extra Mozzarella": false,
    "Cheddar Cheese": false,
  };

  final Map<String, int> addOnQty = {
    "Extra Mozzarella": 1,
    "Cheddar Cheese": 1,
  };

  final Map<String, bool> sauces = {
    "Garlic Mayo": true,
    "BBQ Sauce": false,
    "Spicy Buffalo": false,
  };

  final Map<String, bool> drinks = {
    "Coca Cola (2L)": true,
    "Sprite (2L)": false,
  };
  final Map<String, int> sauceQty = {
  "Garlic Mayo": 1,
  "BBQ Sauce": 1,
  "Spicy Buffalo": 1,
};

final Map<String, int> drinkQty = {
  "Coca Cola (2L)": 1,
  "Sprite (2L)": 1,
};

  // ================= QUANTITY =================

  void increaseQty() {
    setState(() {
      quantity++;
    });
  }

  void decreaseQty() {
    if (quantity > 1) {
      setState(() {
        quantity--;
      });
    }
  }

  // ================= ADDONS =================

  void increaseAddon(String key) {
    setState(() {
      addOnQty[key] = addOnQty[key]! + 1;
    });
  }

  void decreaseAddon(String key) {
    if (addOnQty[key]! > 0) {
      setState(() {
        addOnQty[key] = addOnQty[key]! - 1;
      });
    }
  }

  void increaseSauceQty(String key) {
  setState(() {
    sauceQty[key] = sauceQty[key]! + 1;
  });
}

void decreaseSauceQty(String key) {
  if (sauceQty[key]! > 1) {
    setState(() {
      sauceQty[key] = sauceQty[key]! - 1;
    });
  }
}

void increaseDrinkQty(String key) {
  setState(() {
    drinkQty[key] = drinkQty[key]! + 1;
  });
}

void decreaseDrinkQty(String key) {
  if (drinkQty[key]! > 1) {
    setState(() {
      drinkQty[key] = drinkQty[key]! - 1;
    });
  }
}

  // ================= BUILD =================

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFF6F1EE),

      body: SafeArea(
        child: Column(
          children: [
            Expanded(
              child: SingleChildScrollView(
                child: Column(
                  children: [
                    _buildHeaderImage(),

                    _buildDetailsSection(),
                  ],
                ),
              ),
            ),

            _buildBottomBar(),
          ],
        ),
      ),
    );
  }

  // ================= HEADER IMAGE =================

  Widget _buildHeaderImage() {
    return SizedBox(
      height: 300,
      width: double.infinity,
      child: Stack(
        children: [
          Image.asset(
            widget.image,
            height: 300,
            width: double.infinity,
            fit: BoxFit.cover,
          ),

          // DARK OVERLAY

          Container(
            height: 300,
            decoration: BoxDecoration(
              gradient: LinearGradient(
                begin: Alignment.topCenter,
                end: Alignment.bottomCenter,
                colors: [
                  Colors.black.withOpacity(0.25),
                  Colors.transparent,
                  Colors.black.withOpacity(0.2),
                ],
              ),
            ),
          ),

          // BACK BUTTON

          Positioned(
            top: 16,
            left: 16,
            child: GestureDetector(
              onTap: () {
                Navigator.pop(context);
              },
              child: Container(
                width: 38,
                height: 38,
                decoration: BoxDecoration(
                  color: Colors.black.withOpacity(0.45),
                  shape: BoxShape.circle,
                ),
                child: const Icon(
                  Icons.arrow_back_ios_new,
                  color: Colors.white,
                  size: 18,
                ),
              ),
            ),
          ),

          // FAVORITE BUTTON

          Positioned(
            top: 16,
            right: 16,
            child: GestureDetector(
              onTap: () {
                setState(() {
                  isLiked = !isLiked;
                });
              },
              child: Container(
                width: 38,
                height: 38,
                decoration: BoxDecoration(
                  color: Colors.black.withOpacity(0.45),
                  shape: BoxShape.circle,
                ),
                child: Icon(
                  isLiked
                      ? Icons.favorite
                      : Icons.favorite_border,
                  color: Colors.white,
                  size: 20,
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }

  // ================= DETAILS =================

  Widget _buildDetailsSection() {
    return Container(
      width: double.infinity,
      transform: Matrix4.translationValues(
        0,
        -20,
        0,
      ),
      decoration: const BoxDecoration(
        color: Color(0xFFF6F1EE),
        borderRadius: BorderRadius.vertical(
          top: Radius.circular(28),
        ),
      ),
      child: Padding(
        padding: const EdgeInsets.fromLTRB(
          18,
          18,
          18,
          22,
        ),
        child: Column(
          crossAxisAlignment:
              CrossAxisAlignment.start,
          children: [
            // TITLE + QUANTITY

            Row(
              crossAxisAlignment:
                  CrossAxisAlignment.start,
              children: [
                Expanded(
                  child: Text(
                    widget.title,
                    style: const TextStyle(
                      fontSize: 30,
                      fontWeight: FontWeight.w800,
                      color: Color(0xFF2D1F1A),
                    ),
                  ),
                ),

                _quantitySelector(),
              ],
            ),

            const SizedBox(height: 10),

            Text(
              widget.description,
              style: TextStyle(
                color: Colors.brown.shade300,
                fontSize: 13,
                height: 1.6,
              ),
            ),

            const SizedBox(height: 16),

            Row(
              children: [
                _infoBadge(
                  Icons.local_fire_department,
                  "Trending Hot",
                  AppColors.secondary,
                ),

                const SizedBox(width: 8),

                _infoBadge(
                  Icons.access_time,
                  "25-35 min",
                  const Color(0xFFEAD7CF),
                  darkText: true,
                ),

                const SizedBox(width: 8),

                _infoBadge(
                  Icons.star,
                  "4.8 (2.4k+)",
                  const Color(0xFFEAD7CF),
                  darkText: true,
                ),
              ],
            ),

            const SizedBox(height: 26),

            _sectionTitle(
              "Add Cheese",
              "OPTIONAL",
            ),

            const SizedBox(height: 14),

            ...addOns.keys.map(
              (e) => _addonTile(e),
            ),

            const SizedBox(height: 26),

            _sectionTitle(
              "Choice of Sauce",
              "SELECT MULTIPLE",
            ),

            const SizedBox(height: 14),

            ...sauces.keys.map(
              (e) => _sauceTile(e),
            ),

            const SizedBox(height: 26),

            _sectionTitle(
              "Select Drink",
              "SELECT MULTIPLE",
            ),

            const SizedBox(height: 14),

            ...drinks.keys.map(
              (e) => _drinkTile(e),
            ),
          ],
        ),
      ),
    );
  }

  // ================= SECTION TITLE =================

  Widget _sectionTitle(
    String title,
    String action,
  ) {
    return Row(
      children: [
        Text(
          title,
          style: const TextStyle(
            fontSize: 18,
            fontWeight: FontWeight.w700,
          ),
        ),

        const Spacer(),

        Text(
          action,
          style: const TextStyle(
            color: AppColors.secondary,
            fontSize: 10,
            fontWeight: FontWeight.bold,
          ),
        ),
      ],
    );
  }

  // ================= QUANTITY =================

  Widget _quantitySelector() {
    return Container(
      width: 42,
      padding: const EdgeInsets.symmetric(
        vertical: 6,
      ),
      decoration: BoxDecoration(
        color: const Color(0xFFF1E3DD),
        borderRadius: BorderRadius.circular(18),
      ),
      child: Column(
        children: [
          GestureDetector(
            onTap: increaseQty,
            child: const Icon(
              Icons.add,
              color: AppColors.secondary,
            ),
          ),

          Padding(
            padding:
                const EdgeInsets.symmetric(
              vertical: 8,
            ),
            child: Text(
              quantity.toString(),
              style: const TextStyle(
                fontWeight: FontWeight.bold,
              ),
            ),
          ),

          GestureDetector(
            onTap: decreaseQty,
            child: const Icon(
              Icons.remove,
              color: AppColors.secondary,
            ),
          ),
        ],
      ),
    );
  }

  // ================= BADGE =================

  Widget _infoBadge(
    IconData icon,
    String text,
    Color color, {
    bool darkText = false,
  }) {
    return Container(
      padding: const EdgeInsets.symmetric(
        horizontal: 10,
        vertical: 6,
      ),
      decoration: BoxDecoration(
        color: color,
        borderRadius: BorderRadius.circular(20),
      ),
      child: Row(
        children: [
          Icon(
            icon,
            size: 14,
            color: darkText
                ? Colors.brown
                : Colors.white,
          ),

          const SizedBox(width: 5),

          Text(
            text,
            style: TextStyle(
              color: darkText
                  ? Colors.brown
                  : Colors.white,
              fontWeight: FontWeight.w600,
              fontSize: 11,
            ),
          ),
        ],
      ),
    );
  }

  // ================= ADDON TILE =================

  Widget _addonTile(String title) {
    return Container(
      margin: const EdgeInsets.only(
        bottom: 12,
      ),
      padding: const EdgeInsets.symmetric(
        horizontal: 14,
        vertical: 12,
      ),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(14),
      ),
      child: Row(
        children: [
          GestureDetector(
            onTap: () {
              setState(() {
                addOns[title] =
                    !addOns[title]!;
              });
            },
            child: Container(
              width: 18,
              height: 18,
              decoration: BoxDecoration(
                border: Border.all(
                  color: Colors.grey.shade400,
                ),
                borderRadius:
                    BorderRadius.circular(4),
                color: addOns[title]!
                    ? AppColors.secondary
                    : Colors.transparent,
              ),
              child: addOns[title]!
                  ? const Icon(
                      Icons.check,
                      color: Colors.white,
                      size: 13,
                    )
                  : null,
            ),
          ),

          const SizedBox(width: 12),

          Expanded(
            child: Text(
              title,
              style: const TextStyle(
                fontWeight: FontWeight.w500,
              ),
            ),
          ),

          const Text(
            "+\$1.50",
            style: TextStyle(
              color: Colors.grey,
              fontSize: 12,
            ),
          ),

          const SizedBox(width: 12),

          _miniQty(title),
        ],
      ),
    );
  }

  // ================= MINI QTY =================

  Widget _miniQty(String key) {
    return Container(
      decoration: BoxDecoration(
        color: const Color(0xFFF5EAE4),
        borderRadius: BorderRadius.circular(10),
      ),
      child: Row(
        children: [
          GestureDetector(
            onTap: () => decreaseAddon(key),
            child: const Padding(
              padding: EdgeInsets.all(6),
              child: Icon(
                Icons.remove,
                size: 14,
              ),
            ),
          ),

          Text(
            addOnQty[key].toString(),
            style: const TextStyle(
              fontWeight: FontWeight.bold,
            ),
          ),

          GestureDetector(
            onTap: () => increaseAddon(key),
            child: const Padding(
              padding: EdgeInsets.all(6),
              child: Icon(
                Icons.add,
                size: 14,
              ),
            ),
          ),
        ],
      ),
    );
  }

  // ================= SAUCE TILE =================

  Widget _sauceTile(String title) {
  return _selectionTile(
    title: title,
    selected: sauces[title]!,
    quantity: sauceQty[title]!,
    onAdd: () => increaseSauceQty(title),
    onRemove: () => decreaseSauceQty(title),
    onTap: () {
      setState(() {
        sauces[title] = !sauces[title]!;
      });
    },
  );
}

  // ================= DRINK TILE =================

  Widget _drinkTile(String title) {
  return _selectionTile(
    title: title,
    selected: drinks[title]!,
    quantity: drinkQty[title]!,
    onAdd: () => increaseDrinkQty(title),
    onRemove: () => decreaseDrinkQty(title),
    onTap: () {
      setState(() {
        drinks[title] = !drinks[title]!;
      });
    },
  );
}

  // ================= COMMON TILE =================

  Widget _selectionTile({
  required String title,
  required bool selected,
  required int quantity,
  required VoidCallback onTap,
  required VoidCallback onAdd,
  required VoidCallback onRemove,
}) {
  return Container(
    margin: const EdgeInsets.only(
      bottom: 12,
    ),
    padding: const EdgeInsets.symmetric(
      horizontal: 14,
      vertical: 14,
    ),
    decoration: BoxDecoration(
      color: Colors.white,
      borderRadius: BorderRadius.circular(14),
    ),
    child: Row(
      children: [
        GestureDetector(
          onTap: onTap,
          child: Container(
            width: 18,
            height: 18,
            decoration: BoxDecoration(
              border: Border.all(
                color: Colors.grey.shade400,
              ),
              borderRadius:
                  BorderRadius.circular(4),
              color: selected
                  ? AppColors.secondary
                  : Colors.transparent,
            ),
            child: selected
                ? const Icon(
                    Icons.check,
                    size: 13,
                    color: Colors.white,
                  )
                : null,
          ),
        ),

        const SizedBox(width: 12),

        Expanded(
          child: Text(
            title,
            style: const TextStyle(
              fontWeight: FontWeight.w500,
            ),
          ),
        ),

        Container(
          decoration: BoxDecoration(
            color: const Color(0xFFF5EAE4),
            borderRadius:
                BorderRadius.circular(10),
          ),
          child: Row(
            children: [
              GestureDetector(
                onTap: onRemove,
                child: const Padding(
                  padding: EdgeInsets.all(6),
                  child: Icon(
                    Icons.remove,
                    size: 14,
                  ),
                ),
              ),

              Text(
                quantity.toString(),
                style: const TextStyle(
                  fontWeight: FontWeight.bold,
                ),
              ),

              GestureDetector(
                onTap: onAdd,
                child: const Padding(
                  padding: EdgeInsets.all(6),
                  child: Icon(
                    Icons.add,
                    size: 14,
                  ),
                ),
              ),
            ],
          ),
        ),
      ],
    ),
  );
}

  // ================= BOTTOM BAR =================

  Widget _buildBottomBar() {
    return Container(
      padding: const EdgeInsets.fromLTRB(
        18,
        12,
        18,
        18,
      ),
      decoration: const BoxDecoration(
        color: Colors.white,
      ),
      child: Row(
        children: [
          Text(
            "\$${widget.price}",
            style: const TextStyle(
              fontSize: 28,
              fontWeight: FontWeight.w800,
            ),
          ),

          const SizedBox(width: 18),

          Expanded(
            child: ElevatedButton(
              onPressed: () {
                // NAVIGATE TO CART SCREEN

                Navigator.push(
                  context,
                  MaterialPageRoute(
                    builder: (_) =>
                        const MyCartScreen(),
                  ),
                );
              },
              style: ElevatedButton.styleFrom(
                backgroundColor:
                    AppColors.primary,
                elevation: 0,
                padding:
                    const EdgeInsets.symmetric(
                  vertical: 18,
                ),
                shape:
                    RoundedRectangleBorder(
                  borderRadius:
                      BorderRadius.circular(16),
                ),
              ),
              child: Row(
                mainAxisAlignment:
                    MainAxisAlignment.center,
                children: const [
                  Icon(
                    Icons.shopping_bag_outlined,
                    color: Colors.white,
                    size: 18,
                  ),

                  SizedBox(width: 8),

                  Text(
                    "Add to Cart",
                    style: TextStyle(
                      color: Colors.white,
                      fontWeight:
                          FontWeight.bold,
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
}
