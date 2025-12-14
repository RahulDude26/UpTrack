import 'dart:math';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:provider/provider.dart';
import 'package:UpTrack/providers/data_provider.dart';

class CouponProduct {
  final String title;
  final String subtitle;
  final String discount;
  final int cost;
  final String category;
  final String imageUrl;

  CouponProduct({
    required this.title,
    required this.subtitle,
    required this.discount,
    required this.cost,
    required this.category,
    required this.imageUrl,
  });
}

class CouponPage extends StatefulWidget {
  const CouponPage({super.key});

  @override
  State<CouponPage> createState() => _CouponPageState();
}

class _CouponPageState extends State<CouponPage> {
  String selectedCategory = "All";

  final categories = [
    "All",
    "Protein",
    "Creatine",
    "Accessories",
    "Vitamins",
  ];

  final List<CouponProduct> products = [
    CouponProduct(
      title: "Optimum Nutrition",
      subtitle: "Gold Standard 100% Whey Protein",
      discount: "20% OFF",
      cost: 500,
      category: "Protein",
      imageUrl: "https://via.placeholder.com/150x150.png?text=Protein+Powder",
    ),
    CouponProduct(
      title: "MuscleTech Creatine",
      subtitle: "Creatine Monohydrate",
      discount: "25% OFF",
      cost: 400,
      category: "Creatine",
      imageUrl: "https://via.placeholder.com/150x150.png?text=Creatine",
    ),
    CouponProduct(
      title: "Protein Bar",
      subtitle: "High Protein Snack",
      discount: "15% OFF",
      cost: 200,
      category: "Protein",
      imageUrl: "https://via.placeholder.com/150x150.png?text=Protein+Bar",
    ),
    CouponProduct(
      title: "Shaker Bottle",
      subtitle: "Mix your protein easily",
      discount: "10% OFF",
      cost: 150,
      category: "Accessories",
      imageUrl: "https://via.placeholder.com/150x150.png?text=Shaker",
    ),
    CouponProduct(
      title: "Yoga Mat",
      subtitle: "Non-slip premium mat",
      discount: "20% OFF",
      cost: 300,
      category: "Accessories",
      imageUrl: "https://via.placeholder.com/150x150.png?text=Yoga+Mat",
    ),
  ];

  // ---------------------------------------------------------------------------
  // RANDOM CODE GENERATOR
  String generateCode(int length) {
    const chars = 'ABCDEFGHIJKLMNOPQRSTUVWXYZabcdefghijklmnopqrstuvwxyz0123456789';
    final rand = Random.secure();
    return List.generate(length, (_) => chars[rand.nextInt(chars.length)]).join();
  }

  // ---------------------------------------------------------------------------
  // REDEEM POPUP
  void showRedeemPopup(BuildContext context, String productName) {
    final redeemCode = "UT-${generateCode(7)}";

    showDialog(
      context: context,
      barrierDismissible: false,
      builder: (_) => WillPopScope(
        onWillPop: () async {
          ScaffoldMessenger.of(context).showSnackBar(
            const SnackBar(content: Text("Copy the offer code before going back")),
          );
          return false;
        },
        child: AlertDialog(
          backgroundColor: const Color(0xff1E1E1E),
          shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
          titlePadding: const EdgeInsets.fromLTRB(20, 20, 10, 0),

          title: const Text(
            "Thank You !!",
            style: TextStyle(
              color: Colors.white,
              fontSize: 26,
              fontWeight: FontWeight.bold,
            ),
          ),

          content: Column(
            mainAxisSize: MainAxisSize.min,
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                "Here's your $productName's offer code:",
                style: const TextStyle(
                  color: Colors.white70,
                  fontSize: 14,
                ),
              ),
              const SizedBox(height: 20),

              Container(
                padding: const EdgeInsets.all(12),
                decoration: BoxDecoration(
                  color: const Color(0xff2A2A2A),
                  borderRadius: BorderRadius.circular(10),
                ),
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Text(
                      redeemCode,
                      style: const TextStyle(
                        color: Colors.white70,
                        fontSize: 18,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                    GestureDetector(
                      onTap: () {
                        Clipboard.setData(ClipboardData(text: redeemCode));

                        ScaffoldMessenger.of(context).showSnackBar(
                          const SnackBar(content: Text("Copied to Clipboard")),
                        );

                        Navigator.of(context).pop();
                      },
                      child: const Icon(Icons.copy, color: Colors.white70),
                    ),
                  ],
                ),
              ),

              const SizedBox(height: 30),

              Row(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: const [
                  Icon(Icons.warning_amber_rounded, color: Color(0xffcfa20f), size: 16),
                  SizedBox(width: 6),
                  Expanded(
                    child: Text(
                      "Make sure to copy the code before closing the app.",
                      style: TextStyle(color: Color(0xffcfa20f), fontSize: 12),
                    ),
                  ),
                ],
              ),
            ],
          ),
        ),
      ),
    );
  }

  // ---------------------------------------------------------------------------
  @override
  Widget build(BuildContext context) {
    return Consumer<StepTrackerProvider>(
      builder: (context, stepProvider, _) {
        final userPoints = stepProvider.utPoints;

        return Scaffold(
          backgroundColor: const Color(0xff0D0D0D),
          body: SafeArea(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                // ---------------- HEADER ----------------
                _buildHeader(userPoints),

                const SizedBox(height: 20),

                // ---------------- CATEGORY FILTER ----------------
                SizedBox(
                  height: 45,
                  child: ListView(
                    scrollDirection: Axis.horizontal,
                    padding: const EdgeInsets.symmetric(horizontal: 12),
                    children: categories.map((cat) {
                      final isActive = selectedCategory == cat;

                      return GestureDetector(
                        onTap: () => setState(() => selectedCategory = cat),
                        child: Container(
                          margin: const EdgeInsets.only(right: 12),
                          padding: const EdgeInsets.symmetric(horizontal: 18, vertical: 10),
                          decoration: BoxDecoration(
                            color: isActive ? const Color(0xFFFF8A00) : const Color(0xff1A1A1A),
                            borderRadius: BorderRadius.circular(25),
                          ),
                          child: Text(
                            cat,
                            style: TextStyle(
                              fontSize: 14,
                              fontWeight: FontWeight.w600,
                              color: isActive ? Colors.black : Colors.white,
                            ),
                          ),
                        ),
                      );
                    }).toList(),
                  ),
                ),

                const SizedBox(height: 15),

                // ---------------- PRODUCT LIST ----------------
                Expanded(
                  child: ListView.builder(
                    padding: const EdgeInsets.symmetric(horizontal: 16),
                    itemCount: products.length,
                    itemBuilder: (_, index) {
                      final p = products[index];

                      if (selectedCategory != "All" && p.category != selectedCategory) {
                        return const SizedBox.shrink();
                      }

                      return Padding(
                        padding: const EdgeInsets.only(bottom: 16),
                        child: couponCard(
                          context: context,
                          product: p,
                          userPoints: userPoints,
                          onRedeem: () {
                            if (userPoints >= p.cost) {
                              Provider.of<StepTrackerProvider>(context, listen: false)
                                  .deductPoints(p.cost);

                              showRedeemPopup(context, p.title);
                            } else {
                              ScaffoldMessenger.of(context).showSnackBar(
                                const SnackBar(content: Text("Not Enough UT Points")),
                              );
                            }
                          },
                        ),
                      );
                    },
                  ),
                ),
              ],
            ),
          ),
        );
      },
    );
  }

  Widget _buildHeader(int utPoints) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 10),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          const Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                "Rewards",
                style: TextStyle(
                  color: Colors.white,
                  fontSize: 26,
                  fontWeight: FontWeight.bold,
                ),
              ),
              SizedBox(height: 4),
              Text(
                "Redeem your UT Points",
                style: TextStyle(
                  color: Colors.white70,
                  fontSize: 14,
                ),
              ),
            ],
          ),
          Container(
            padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 8),
            decoration: BoxDecoration(
              color: const Color(0xFFFF8A00),
              borderRadius: BorderRadius.circular(20),
            ),
            child: Text(
              "$utPoints UTP",
              style: const TextStyle(
                color: Color(0xff0D0D0D),
                fontWeight: FontWeight.bold,
                fontSize: 14,
              ),
            ),
          ),
        ],
      ),
    );
  }

  // ---------------------------------------------------------------------------
  // COUPON CARD UI
  Widget couponCard({
    required BuildContext context,
    required CouponProduct product,
    required int userPoints,
    required VoidCallback onRedeem,
  }) {
    return Container(
      decoration: BoxDecoration(
        color: const Color(0xff1A1A1A),
        borderRadius: BorderRadius.circular(16),
      ),
      padding: const EdgeInsets.all(14),

      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              // IMAGE
              Container(
                height: 70,
                width: 70,
                decoration: BoxDecoration(
                  borderRadius: BorderRadius.circular(12),
                  image: DecorationImage(
                    image: NetworkImage(product.imageUrl),
                    fit: BoxFit.cover,
                  ),
                ),
              ),

              const SizedBox(width: 12),

              // DETAILS
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    // DISCOUNT LABEL
                    Container(
                      padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
                      decoration: BoxDecoration(
                        gradient: const LinearGradient(
                          colors: [
                            Color(0xFFFF8A00),
                            Color(0xFFFF6D00),
                            Color(0xFFFFAB40),
                          ],
                        ),
                        borderRadius: BorderRadius.circular(8),
                      ),
                      child: Text(
                        product.discount,
                        style: const TextStyle(color: Colors.white, fontSize: 11, fontWeight: FontWeight.bold),
                      ),
                    ),

                    const SizedBox(height: 6),

                    Text(
                      product.title,
                      style: const TextStyle(color: Colors.white, fontSize: 17, fontWeight: FontWeight.w600),
                    ),

                    const SizedBox(height: 2),

                    Text(
                      product.subtitle,
                      style: TextStyle(color: Colors.grey.shade400, fontSize: 13),
                    ),

                    const SizedBox(height: 8),

                    Row(
                      children: [
                        const Icon(Icons.monetization_on, size: 16, color: Color(0xFFFF8A00)),
                        const SizedBox(width: 5),
                        Text(
                          "${product.cost} UTP",
                          style: const TextStyle(color: Color(0xFFFF8A00), fontWeight: FontWeight.bold),
                        ),
                      ],
                    ),
                  ],
                ),
              ),
            ],
          ),

          const SizedBox(height: 16),

          GestureDetector(
            onTap: onRedeem,
            child: Container(
              width: double.infinity,
              padding: const EdgeInsets.symmetric(vertical: 12),
              decoration: BoxDecoration(
                color: userPoints >= product.cost ? const Color(0xFFFF8A00) : Colors.grey.shade700,
                borderRadius: BorderRadius.circular(10),
              ),
              child: Text(
                userPoints >= product.cost ? "Redeem Now" : "Not Enough UT Points",
                textAlign: TextAlign.center,
                style: TextStyle(
                  fontWeight: FontWeight.bold,
                  color: userPoints >= product.cost ? Colors.black : Colors.white54,
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }
}