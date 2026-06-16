import 'package:flutter/material.dart';
import 'package:shimmer/shimmer.dart';

class ShimmerCard extends StatelessWidget {
  const ShimmerCard({super.key});

  @override
  Widget build(BuildContext context) {
    return Shimmer.fromColors(
      baseColor: const Color(0xFF1E2A3A),
      highlightColor: const Color(0xFF2C3E50),
      child: Container(
        decoration: BoxDecoration(
          color: const Color(0xFF1E2A3A),
          borderRadius: BorderRadius.circular(16),
        ),
        child: Column(
          children: [
            Expanded(
              flex: 3,
              child: ClipRRect(
                borderRadius:
                    const BorderRadius.vertical(top: Radius.circular(16)),
                child: Container(color: const Color(0xFF1E2A3A)),
              ),
            ),
            Expanded(
              flex: 2,
              child: Padding(
                padding: const EdgeInsets.all(10),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                  children: [
                    Container(
                        height: 14,
                        width: double.infinity,
                        color: const Color(0xFF2C3E50)),
                    Container(
                        height: 10,
                        width: 80,
                        color: const Color(0xFF2C3E50)),
                    Container(
                        height: 10,
                        width: 50,
                        color: const Color(0xFF2C3E50)),
                  ],
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
