import 'package:flutter/material.dart';
import '../../core/app_colors.dart';
import 'orderplaced.dart';

class CheckoutScreen extends StatefulWidget {
  const CheckoutScreen({super.key});

  @override
  State<CheckoutScreen> createState() =>
      _CheckoutScreenState();
}

class _CheckoutScreenState
    extends State<CheckoutScreen> {
  String selectedAddress = "Home";

  int selectedPayment = 2;

  final TextEditingController cardController =
      TextEditingController();

  final TextEditingController expiryController =
      TextEditingController();

  final TextEditingController cvvController =
      TextEditingController();

  // ================= PLACE ORDER =================

  void placeOrder() {
    Navigator.push(
      context,
      MaterialPageRoute(
        builder: (_) =>
            const OrderSuccessScreen(),
      ),
    );
  }

  // ================= BUILD =================

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFF7EFEC),

      appBar: AppBar(
        elevation: 0,
        backgroundColor:
            const Color(0xFFF7EFEC),
        centerTitle: true,
        leading: IconButton(
          icon: const Icon(
            Icons.arrow_back_ios,
            color: AppColors.primary,
            size: 18,
          ),
          onPressed: () {
            Navigator.pop(context);
          },
        ),
        title: const Text(
          "Checkout",
          style: TextStyle(
            color: AppColors.primary,
            fontSize: 16,
            fontWeight: FontWeight.bold,
          ),
        ),
      ),

      body: SafeArea(
        child: Column(
          children: [
            Expanded(
              child: SingleChildScrollView(
                padding:
                    const EdgeInsets.symmetric(
                  horizontal: 14,
                ),
                child: Column(
                  crossAxisAlignment:
                      CrossAxisAlignment.start,
                  children: [
                    // ================= SHIPPING =================

                    Row(
                      mainAxisAlignment:
                          MainAxisAlignment
                              .spaceBetween,
                      children: [
                        const Text(
                          "Shipping Address",
                          style: TextStyle(
                            fontWeight:
                                FontWeight.bold,
                            fontSize: 15,
                          ),
                        ),

                        GestureDetector(
                          onTap: () {},
                          child: const Text(
                            "Change",
                            style: TextStyle(
                              color: AppColors
                                  .secondary,
                              fontSize: 11,
                              fontWeight:
                                  FontWeight
                                      .w600,
                            ),
                          ),
                        ),
                      ],
                    ),

                    const SizedBox(height: 14),

                    _addressCard(
                      title: "Home",
                      address:
                          "492 West 16th St, New York, NY",
                      selected:
                          selectedAddress ==
                              "Home",
                      onTap: () {
                        setState(() {
                          selectedAddress =
                              "Home";
                        });
                      },
                    ),

                    const SizedBox(height: 10),

                    _addressCard(
                      title: "Work",
                      address:
                          "88 Avenue Park Tech Towers",
                      selected:
                          selectedAddress ==
                              "Work",
                      onTap: () {
                        setState(() {
                          selectedAddress =
                              "Work";
                        });
                      },
                    ),

                    const SizedBox(height: 10),

                    GestureDetector(
                      onTap: () {
                        setState(() {
                          selectedAddress =
                              "Map";
                        });
                      },
                      child: Container(
                        width: double.infinity,
                        padding:
                            const EdgeInsets.symmetric(
                          vertical: 18,
                        ),
                        decoration: BoxDecoration(
                          borderRadius:
                              BorderRadius
                                  .circular(10),
                          border: Border.all(
                            color: selectedAddress ==
                                    "Map"
                                ? AppColors
                                    .secondary
                                : Colors
                                    .grey.shade300,
                          ),
                          color: Colors.white,
                        ),
                        child: Column(
                          children: [
                            const Icon(
                              Icons
                                  .location_on_outlined,
                              color: AppColors
                                  .secondary,
                              size: 20,
                            ),

                            const SizedBox(
                                height: 4),

                            Text(
                              "Choose From Map",
                              style: TextStyle(
                                color: Colors
                                    .brown
                                    .shade600,
                                fontSize: 12,
                                fontWeight:
                                    FontWeight
                                        .w500,
                              ),
                            ),
                          ],
                        ),
                      ),
                    ),

                    const SizedBox(height: 12),

                    ClipRRect(
                      borderRadius:
                          BorderRadius.circular(
                              12),
                      child: Image.asset(
                        "assets/images/uploaded_image.png",
                        height: 95,
                        width: double.infinity,
                        fit: BoxFit.cover,
                      ),
                    ),

                    const SizedBox(height: 24),

                    // ================= PAYMENT =================

                    const Text(
                      "Payment Methods",
                      style: TextStyle(
                        fontWeight:
                            FontWeight.bold,
                        fontSize: 15,
                      ),
                    ),

                    const SizedBox(height: 14),

                    _paymentTile(
                      index: 0,
                      title: "Cash on Delivery",
                      icon:
                          Icons.payments_outlined,
                    ),

                    const SizedBox(height: 10),

                    _paymentTile(
                      index: 1,
                      title:
                          "JazzCash / EasyPaisa",
                      icon:
                          Icons.account_balance_wallet_outlined,
                    ),

                    const SizedBox(height: 10),

                    _cardPaymentTile(),

                    const SizedBox(height: 24),

                    // ================= SUMMARY =================

                    Container(
                      padding:
                          const EdgeInsets.all(
                              16),
                      decoration: BoxDecoration(
                        color: const Color(
                            0xFFF6DFD7),
                        borderRadius:
                            BorderRadius
                                .circular(14),
                      ),
                      child: Column(
                        children: [
                          _summaryRow(
                            "Subtotal",
                            "\$42.50",
                          ),

                          const SizedBox(
                              height: 8),

                          _summaryRow(
                            "Delivery Fee",
                            "\$2.00",
                          ),

                          const SizedBox(
                              height: 8),

                          _summaryRow(
                            "Service Tax",
                            "\$1.25",
                          ),

                          const Divider(
                            height: 22,
                          ),

                          Row(
                            mainAxisAlignment:
                                MainAxisAlignment
                                    .spaceBetween,
                            children: const [
                              Text(
                                "Total Amount",
                                style: TextStyle(
                                  fontWeight:
                                      FontWeight
                                          .bold,
                                ),
                              ),

                              Text(
                                "\$45.75",
                                style: TextStyle(
                                  color: AppColors
                                      .secondary,
                                  fontSize: 24,
                                  fontWeight:
                                      FontWeight
                                          .bold,
                                ),
                              ),
                            ],
                          ),
                        ],
                      ),
                    ),

                    const SizedBox(height: 25),
                  ],
                ),
              ),
            ),

            // ================= BUTTON =================

            Padding(
              padding:
                  const EdgeInsets.fromLTRB(
                14,
                0,
                14,
                18,
              ),
              child: SizedBox(
                width: double.infinity,
                height: 52,
                child: ElevatedButton(
                  onPressed: placeOrder,
                  style:
                      ElevatedButton.styleFrom(
                    backgroundColor:
                        AppColors.primary,
                    elevation: 0,
                    shape:
                        RoundedRectangleBorder(
                      borderRadius:
                          BorderRadius
                              .circular(14),
                    ),
                  ),
                  child: Row(
                    mainAxisAlignment:
                        MainAxisAlignment
                            .center,
                    children: const [
                      Text(
                        "Place Order",
                        style: TextStyle(
                          color: Colors.white,
                          fontWeight:
                              FontWeight.bold,
                        ),
                      ),

                      SizedBox(width: 8),

                      Icon(
                        Icons.arrow_forward,
                        color: Colors.white,
                        size: 18,
                      ),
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

  // ================= ADDRESS CARD =================

  Widget _addressCard({
    required String title,
    required String address,
    required bool selected,
    required VoidCallback onTap,
  }) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        width: double.infinity,
        padding: const EdgeInsets.all(14),
        decoration: BoxDecoration(
          color: selected
              ? const Color(0xFFF4B7A3)
              : Colors.white,
          borderRadius:
              BorderRadius.circular(12),
          border: Border.all(
            color: selected
                ? AppColors.secondary
                : Colors.grey.shade300,
          ),
        ),
        child: Column(
          crossAxisAlignment:
              CrossAxisAlignment.start,
          children: [
            Row(
              children: [
                Icon(
                  Icons.home_outlined,
                  size: 15,
                  color: Colors.brown.shade700,
                ),

                const SizedBox(width: 5),

                Text(
                  title,
                  style: TextStyle(
                    fontWeight:
                        FontWeight.w700,
                    color:
                        Colors.brown.shade800,
                  ),
                ),
              ],
            ),

            const SizedBox(height: 5),

            Text(
              address,
              style: TextStyle(
                fontSize: 11,
                color: Colors.brown.shade600,
              ),
            ),
          ],
        ),
      ),
    );
  }

  // ================= PAYMENT TILE =================

  Widget _paymentTile({
    required int index,
    required String title,
    required IconData icon,
  }) {
    return GestureDetector(
      onTap: () {
        setState(() {
          selectedPayment = index;
        });
      },
      child: Container(
        padding: const EdgeInsets.symmetric(
          horizontal: 14,
          vertical: 16,
        ),
        decoration: BoxDecoration(
          color: Colors.white,
          borderRadius:
              BorderRadius.circular(12),
          border: Border.all(
            color: selectedPayment == index
                ? AppColors.secondary
                : Colors.grey.shade300,
          ),
        ),
        child: Row(
          children: [
            Radio<int>(
              value: index,
              groupValue: selectedPayment,
              activeColor:
                  AppColors.secondary,
              onChanged: (value) {
                setState(() {
                  selectedPayment = value!;
                });
              },
            ),

            Icon(
              icon,
              size: 18,
              color: AppColors.primary,
            ),

            const SizedBox(width: 10),

            Text(
              title,
              style: const TextStyle(
                fontSize: 13,
                fontWeight: FontWeight.w500,
              ),
            ),
          ],
        ),
      ),
    );
  }

  // ================= CARD TILE =================

  Widget _cardPaymentTile() {
    return GestureDetector(
      onTap: () {
        setState(() {
          selectedPayment = 2;
        });
      },
      child: Container(
        padding: const EdgeInsets.all(14),
        decoration: BoxDecoration(
          color: Colors.white,
          borderRadius:
              BorderRadius.circular(12),
          border: Border.all(
            color: selectedPayment == 2
                ? AppColors.secondary
                : Colors.grey.shade300,
            width: 1.5,
          ),
        ),
        child: Column(
          children: [
            Row(
              children: [
                Radio<int>(
                  value: 2,
                  groupValue:
                      selectedPayment,
                  activeColor:
                      AppColors.secondary,
                  onChanged: (value) {
                    setState(() {
                      selectedPayment =
                          value!;
                    });
                  },
                ),

                const Icon(
                  Icons.credit_card,
                  color: AppColors.primary,
                  size: 18,
                ),

                const SizedBox(width: 10),

                const Text(
                  "Credit/Debit Card",
                  style: TextStyle(
                    fontSize: 13,
                    fontWeight:
                        FontWeight.w500,
                  ),
                ),
              ],
            ),

            const SizedBox(height: 10),

            TextField(
              controller: cardController,
              enabled:
                  selectedPayment == 2,
              decoration: InputDecoration(
                hintText:
                    "Card Number",
                filled: true,
                fillColor:
                    const Color(0xFFF8F2EF),
                contentPadding:
                    const EdgeInsets.symmetric(
                  horizontal: 12,
                ),
                border:
                    OutlineInputBorder(
                  borderRadius:
                      BorderRadius.circular(
                          6),
                ),
              ),
            ),

            const SizedBox(height: 10),

            Row(
              children: [
                Expanded(
                  child: TextField(
                    controller:
                        expiryController,
                    enabled:
                        selectedPayment ==
                            2,
                    decoration:
                        InputDecoration(
                      hintText: "MM/YY",
                      filled: true,
                      fillColor:
                          const Color(
                              0xFFF8F2EF),
                      contentPadding:
                          const EdgeInsets
                              .symmetric(
                        horizontal: 12,
                      ),
                      border:
                          OutlineInputBorder(
                        borderRadius:
                            BorderRadius
                                .circular(
                                    6),
                      ),
                    ),
                  ),
                ),

                const SizedBox(width: 10),

                Expanded(
                  child: TextField(
                    controller:
                        cvvController,
                    enabled:
                        selectedPayment ==
                            2,
                    decoration:
                        InputDecoration(
                      hintText: "CVV",
                      filled: true,
                      fillColor:
                          const Color(
                              0xFFF8F2EF),
                      contentPadding:
                          const EdgeInsets
                              .symmetric(
                        horizontal: 12,
                      ),
                      border:
                          OutlineInputBorder(
                        borderRadius:
                            BorderRadius
                                .circular(
                                    6),
                      ),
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

  // ================= SUMMARY ROW =================

  Widget _summaryRow(
    String title,
    String value,
  ) {
    return Row(
      mainAxisAlignment:
          MainAxisAlignment.spaceBetween,
      children: [
        Text(
          title,
          style: TextStyle(
            fontSize: 12,
            color: Colors.brown.shade600,
          ),
        ),

        Text(
          value,
          style: const TextStyle(
            fontSize: 12,
            fontWeight: FontWeight.w600,
          ),
        ),
      ],
    );
  }
}
