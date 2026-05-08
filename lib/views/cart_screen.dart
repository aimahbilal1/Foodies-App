import 'package:flutter/material.dart';
import '../../core/app_colors.dart';
import 'home_screen.dart';
import'checkout_screen.dart';

class MyCartScreen extends StatefulWidget {
  const MyCartScreen({super.key});

  @override
  State<MyCartScreen> createState() => _MyCartScreenState();
}

class _MyCartScreenState extends State<MyCartScreen> {
  int quantity = 1;

  final TextEditingController promoController =
      TextEditingController();

  bool promoApplied = false;

  double itemPrice = 42.00;
  double friesPrice = 4.50;
  double saucePrice = 1.50;
  double tax = 2.38;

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

  void applyPromo() {
    if (promoController.text.trim().isNotEmpty) {
      setState(() {
        promoApplied = true;
      });

      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(
          content: Text("Promo code applied"),
        ),
      );
    }
  }

  double get subtotal {
    return (itemPrice * quantity) +
        friesPrice +
        saucePrice;
  }

  double get total {
    double result = subtotal + tax;

    if (promoApplied) {
      result -= 5;
    }

    return result;
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFF8F1EE),

      body: SafeArea(
        child: SingleChildScrollView(
          child: Padding(
            padding: const EdgeInsets.symmetric(
              horizontal: 14,
              vertical: 10,
            ),
            child: Column(
              crossAxisAlignment:
                  CrossAxisAlignment.start,
              children: [
                // ================= HEADER =================

                Row(
                  children: [
                    GestureDetector(
                      onTap: () {
                        Navigator.pop(context);
                      },
                      child: Container(
                        width: 28,
                        height: 28,
                        decoration: BoxDecoration(
                          color:
                              const Color(0xFFF2DDD6),
                          shape: BoxShape.circle,
                        ),
                        child: const Icon(
                          Icons.arrow_back_ios_new,
                          size: 14,
                          color:
                              AppColors.secondary,
                        ),
                      ),
                    ),

                    const Expanded(
                      child: Center(
                        child: Text(
                          "My Cart",
                          style: TextStyle(
                            fontSize: 15,
                            fontWeight:
                                FontWeight.bold,
                            color:
                                AppColors.secondary,
                          ),
                        ),
                      ),
                    ),

                    const SizedBox(width: 28),
                  ],
                ),

                const SizedBox(height: 18),

                // ================= TITLE =================

                const Text(
                  "REVIEW ORDER",
                  style: TextStyle(
                    fontSize: 9,
                    letterSpacing: 1,
                    color: Colors.redAccent,
                    fontWeight: FontWeight.bold,
                  ),
                ),

                const SizedBox(height: 2),

                const Text(
                  "Family Feast",
                  style: TextStyle(
                    fontSize: 28,
                    fontWeight: FontWeight.w800,
                    color: Color(0xFF2B1B16),
                  ),
                ),

                const SizedBox(height: 18),

                // ================= ITEM CARD =================

                Container(
                  padding: const EdgeInsets.all(12),
                  decoration: BoxDecoration(
                    color: Colors.white,
                    borderRadius:
                        BorderRadius.circular(22),
                  ),
                  child: Row(
                    crossAxisAlignment:
                        CrossAxisAlignment.start,
                    children: [
                      Container(
                        width: 82,
                        height: 82,
                        decoration: BoxDecoration(
                          borderRadius:
                              BorderRadius.circular(
                                  18),
                          image:
                              const DecorationImage(
                            image: AssetImage(
                              "assets/images/pizza.png",
                            ),
                            fit: BoxFit.cover,
                          ),
                        ),
                      ),

                      const SizedBox(width: 10),

                      Expanded(
                        child: Column(
                          crossAxisAlignment:
                              CrossAxisAlignment
                                  .start,
                          children: [
                            Row(
                              crossAxisAlignment:
                                  CrossAxisAlignment
                                      .start,
                              children: [
                                const Expanded(
                                  child: Text(
                                    "Family Feast Deal",
                                    style:
                                        TextStyle(
                                      fontWeight:
                                          FontWeight
                                              .bold,
                                      fontSize:
                                          13,
                                    ),
                                  ),
                                ),

                                Text(
                                  "\$${(itemPrice * quantity).toStringAsFixed(2)}",
                                  style:
                                      const TextStyle(
                                    color:
                                        AppColors
                                            .secondary,
                                    fontWeight:
                                        FontWeight
                                            .bold,
                                    fontSize:
                                        12,
                                  ),
                                ),
                              ],
                            ),

                            const SizedBox(height: 3),

                            const Text(
                              "Large signature pizza, sides, and all\nbeverages of your choice.",
                              style: TextStyle(
                                fontSize: 10,
                                color: Colors.grey,
                                height: 1.4,
                              ),
                            ),

                            const SizedBox(height: 8),

                            _addonRow(
                              "Extra Mozzarella x2",
                              "4.00",
                            ),

                            _addonRow(
                              "Garlic Mayo x1",
                              "1.50",
                            ),

                            _addonRow(
                              "Coca Cola 2L x1",
                              "0",
                            ),
                          ],
                        ),
                      ),

                      const SizedBox(width: 6),

                      Container(
                        decoration: BoxDecoration(
                          color:
                              const Color(0xFFF7E6E0),
                          borderRadius:
                              BorderRadius.circular(
                                  20),
                        ),
                        child: Row(
                          children: [
                            GestureDetector(
                              onTap: decreaseQty,
                              child: const Padding(
                                padding:
                                    EdgeInsets.all(6),
                                child: Icon(
                                  Icons.remove,
                                  size: 15,
                                  color: AppColors
                                      .secondary,
                                ),
                              ),
                            ),

                            Text(
                              quantity.toString(),
                              style:
                                  const TextStyle(
                                fontWeight:
                                    FontWeight.bold,
                              ),
                            ),

                            GestureDetector(
                              onTap: increaseQty,
                              child: const Padding(
                                padding:
                                    EdgeInsets.all(6),
                                child: Icon(
                                  Icons.add,
                                  size: 15,
                                  color: AppColors
                                      .secondary,
                                ),
                              ),
                            ),
                          ],
                        ),
                      ),
                    ],
                  ),
                ),

                const SizedBox(height: 22),

                // ================= PROMO =================

                const Text(
                  "HAVE A VOUCHER?",
                  style: TextStyle(
                    fontSize: 9,
                    fontWeight: FontWeight.bold,
                    color: AppColors.secondary,
                  ),
                ),

                const SizedBox(height: 10),

                Row(
                  children: [
                    Expanded(
                      child: Container(
                        height: 44,
                        decoration: BoxDecoration(
                          color:
                              const Color(0xFFF1E4DF),
                          borderRadius:
                              BorderRadius.circular(
                                  14),
                        ),
                        child: TextField(
                          controller:
                              promoController,
                          style: const TextStyle(
                            fontSize: 12,
                          ),
                          decoration:
                              const InputDecoration(
                            border:
                                InputBorder.none,
                            hintText:
                                "Enter promo code",
                            hintStyle:
                                TextStyle(
                              color:
                                  Colors.grey,
                              fontSize: 12,
                            ),
                            contentPadding:
                                EdgeInsets
                                    .symmetric(
                              horizontal: 14,
                              vertical: 12,
                            ),
                          ),
                        ),
                      ),
                    ),

                    const SizedBox(width: 10),

                    GestureDetector(
                      onTap: applyPromo,
                      child: Container(
                        height: 44,
                        padding:
                            const EdgeInsets.symmetric(
                          horizontal: 20,
                        ),
                        decoration: BoxDecoration(
                          color:
                              AppColors.secondary,
                          borderRadius:
                              BorderRadius.circular(
                                  14),
                        ),
                        child: const Center(
                          child: Text(
                            "Apply",
                            style: TextStyle(
                              color: Colors.white,
                              fontWeight:
                                  FontWeight.bold,
                              fontSize: 12,
                            ),
                          ),
                        ),
                      ),
                    ),
                  ],
                ),

                const SizedBox(height: 22),

                // ================= BILL =================

                Container(
                  padding: const EdgeInsets.all(18),
                  decoration: BoxDecoration(
                    color: const Color(0xFFF1E2DD),
                    borderRadius:
                        BorderRadius.circular(22),
                  ),
                  child: Column(
                    children: [
                      _billRow(
                        "Subtotal",
                        "\$${subtotal.toStringAsFixed(2)}",
                      ),

                      const SizedBox(height: 10),

                      const _StaticBillRow(
                        title: "Delivery Fee",
                        value: "FREE",
                        green: true,
                      ),

                      const SizedBox(height: 10),

                      _billRow(
                        "Tax (5%)",
                        "\$${tax.toStringAsFixed(2)}",
                      ),

                      const Padding(
                        padding:
                            EdgeInsets.symmetric(
                          vertical: 14,
                        ),
                        child: Divider(),
                      ),

                      Row(
                        children: [
                          const Text(
                            "Total",
                            style: TextStyle(
                              fontWeight:
                                  FontWeight.bold,
                              fontSize: 16,
                            ),
                          ),

                          const Spacer(),

                          Text(
                            "\$${total.toStringAsFixed(2)}",
                            style: const TextStyle(
                              color:
                                  AppColors.secondary,
                              fontWeight:
                                  FontWeight.bold,
                              fontSize: 18,
                            ),
                          ),
                        ],
                      ),
                    ],
                  ),
                ),

                const SizedBox(height: 22),

                // ================= RECOMMEND =================

                const Text(
                  "YOU MIGHT ALSO LOVE",
                  style: TextStyle(
                    fontSize: 9,
                    fontWeight: FontWeight.bold,
                    color: AppColors.secondary,
                  ),
                ),

                const SizedBox(height: 12),

                Row(
                  children: [
                    Expanded(
                      child: _recommendCard(
                        "Garlic Sticks",
                        "3.50",
                        "assets/images/desserts.png",
                      ),
                    ),

                    const SizedBox(width: 10),

                    Expanded(
                      child: _recommendCard(
                        "Fries XL",
                        "4.50",
                        "assets/images/burgers.png",
                      ),
                    ),

                    const SizedBox(width: 10),

                    Expanded(
                      child: Container(
                        height: 120,
                        decoration: BoxDecoration(
                          color:
                              const Color(0xFFF2E7E3),
                          borderRadius:
                              BorderRadius.circular(
                                  18),
                        ),
                      ),
                    ),
                  ],
                ),

                const SizedBox(height: 24),
              ],
            ),
          ),
        ),
      ),

      // ================= CHECKOUT BUTTON =================

      bottomNavigationBar: Container(
        padding: const EdgeInsets.fromLTRB(
          14,
          10,
          14,
          16,
        ),
        color: Colors.white,
        child: GestureDetector(
          onTap: () {
            Navigator.push(
              context,
              MaterialPageRoute(
                builder: (_) =>
                    const CheckoutScreen(),
              ),
            );
          },
          child: Container(
            height: 56,
            decoration: BoxDecoration(
              borderRadius:
                  BorderRadius.circular(18),
              gradient: const LinearGradient(
                colors: [
                  Color(0xFFFF8748),
                  Color(0xFFFF5B37),
                ],
              ),
            ),
            child: Padding(
              padding:
                  const EdgeInsets.symmetric(
                horizontal: 18,
              ),
              child: Row(
                children: [
                  const Icon(
                    Icons.shopping_cart_outlined,
                    color: Colors.white,
                    size: 18,
                  ),

                  const SizedBox(width: 10),

                  const Text(
                    "PROCEED TO CHECKOUT",
                    style: TextStyle(
                      color: Colors.white,
                      fontWeight:
                          FontWeight.bold,
                      fontSize: 12,
                    ),
                  ),

                  const Spacer(),

                  Text(
                    "\$${total.toStringAsFixed(2)}",
                    style: const TextStyle(
                      color: Colors.white,
                      fontWeight:
                          FontWeight.bold,
                      fontSize: 15,
                    ),
                  ),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }

  Widget _addonRow(
    String title,
    String price,
  ) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 4),
      child: Row(
        children: [
          Expanded(
            child: Text(
              title,
              style: const TextStyle(
                fontSize: 10,
                color: Colors.black87,
              ),
            ),
          ),

          Text(
            price == "0"
                ? "FREE"
                : "+\$$price",
            style: TextStyle(
              fontSize: 10,
              fontWeight: FontWeight.w600,
              color: price == "0"
                  ? Colors.green
                  : Colors.black87,
            ),
          ),
        ],
      ),
    );
  }

  Widget _billRow(
    String title,
    String value,
  ) {
    return Row(
      children: [
        Text(
          title,
          style: const TextStyle(
            color: Colors.black87,
            fontSize: 13,
          ),
        ),

        const Spacer(),

        Text(
          value,
          style: const TextStyle(
            fontWeight: FontWeight.w600,
            fontSize: 13,
          ),
        ),
      ],
    );
  }

  Widget _recommendCard(
    String title,
    String price,
    String image,
  ) {
    return Container(
      height: 120,
      padding: const EdgeInsets.all(8),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius:
            BorderRadius.circular(18),
      ),
      child: Column(
        crossAxisAlignment:
            CrossAxisAlignment.start,
        children: [
          Container(
            height: 58,
            decoration: BoxDecoration(
              borderRadius:
                  BorderRadius.circular(14),
              image: DecorationImage(
                image: AssetImage(image),
                fit: BoxFit.cover,
              ),
            ),
          ),

          const SizedBox(height: 8),

          Text(
            title,
            maxLines: 1,
            overflow: TextOverflow.ellipsis,
            style: const TextStyle(
              fontSize: 10,
              fontWeight: FontWeight.bold,
            ),
          ),

          const Spacer(),

          Row(
            children: [
              Text(
                "\$$price",
                style: const TextStyle(
                  color: AppColors.secondary,
                  fontWeight: FontWeight.bold,
                  fontSize: 10,
                ),
              ),

              const Spacer(),

              GestureDetector(
                onTap: () {
                  ScaffoldMessenger.of(context)
                      .showSnackBar(
                    SnackBar(
                      content: Text(
                        "$title added",
                      ),
                    ),
                  );
                },
                child: Container(
                  width: 18,
                  height: 18,
                  decoration: BoxDecoration(
                    shape: BoxShape.circle,
                    border: Border.all(
                      color:
                          AppColors.secondary,
                    ),
                  ),
                  child: const Icon(
                    Icons.add,
                    size: 12,
                    color:
                        AppColors.secondary,
                  ),
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }
}

class _StaticBillRow extends StatelessWidget {
  final String title;
  final String value;
  final bool green;

  const _StaticBillRow({
    required this.title,
    required this.value,
    this.green = false,
  });

  @override
  Widget build(BuildContext context) {
    return Row(
      children: [
        Text(
          title,
          style: const TextStyle(
            fontSize: 13,
          ),
        ),

        const Spacer(),

        Text(
          value,
          style: TextStyle(
            color:
                green ? Colors.green : Colors.black,
            fontWeight: FontWeight.bold,
            fontSize: 13,
          ),
        ),
      ],
    );
  }
}

