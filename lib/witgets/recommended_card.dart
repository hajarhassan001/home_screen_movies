import 'package:flutter/material.dart';
import 'package:flutter/material.dart';
import 'package:home_screen_movies/witgets/recommended_card.dart';

class RecommendedList extends StatelessWidget {
  final String title;

  const RecommendedList({super.key, required this.title});

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Padding(
          padding: const EdgeInsets.symmetric(horizontal: 12),
          child: Text(
            title,
            style: const TextStyle(
              color: Colors.white,
              fontSize: 18,
              fontWeight: FontWeight.bold,
            ),
          ),
        ),
        const SizedBox(height: 8),
        SizedBox(
          height: 210,
          child: ListView.builder(
            scrollDirection: Axis.horizontal,
            padding: const EdgeInsets.symmetric(horizontal: 12),
            itemCount: 6,
            itemBuilder: (context, index) => const RecommendedCard(),
          ),
        ),
      ],
    );
  }
}

class RecommendedCard extends StatelessWidget {
  const RecommendedCard({super.key});

  @override
  Widget build(BuildContext context) {
    return Container(
      width: 120,
      margin: const EdgeInsets.only(right: 12),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Stack(
            children: [
              ClipRRect(
                borderRadius: BorderRadius.circular(8),
                child: Image.asset(
                  'assets/images/d09cbedd39d8c74b576632e50de5c3d3.png',
                  height: 150,
                  width: 120,
                  fit: BoxFit.cover,
                ),
              ),
              Positioned(
                top: 1,
                left: 1,
                child: Image.asset("assets/images/Icon awesome-bookmark.png"),
              ),
              const Positioned(
                top: -6,
                left: 5,
                child: Text(
                  "+",
                  style: TextStyle(fontSize: 36, color: Colors.white),
                ),
              ),
            ],
          ),
          const SizedBox(height: 4),
          Row(
            children: [
              Icon(Icons.star, size: 16, color: Color(0xffFFBB3B)),
              const Text(
                "7.7",
                style: TextStyle(color: Colors.white, fontSize: 10),
              ),
            ],
          ),
          const Text(
            "Deadpool 2",
            style: TextStyle(color: Colors.white, fontSize: 10),
          ),
          const Text(
            "2018  R  1h 59m",
            style: TextStyle(color: Colors.white, fontSize: 10),
          ),
        ],
      ),
    );
  }
}
