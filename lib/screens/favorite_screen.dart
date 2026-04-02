import 'package:flutter/material.dart';

class FavoriteScreen extends StatelessWidget {
  const FavoriteScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return CustomScrollView(

      /// 🔥 Smooth Scroll
      physics: const BouncingScrollPhysics(
        parent: AlwaysScrollableScrollPhysics(),
      ),

      slivers: [
        SliverAppBar(
          floating: true,
          snap: true,
          backgroundColor: const Color(0xff334155),
          title: const Text("Favorite", style: TextStyle(color: Colors.white)),
          centerTitle: true,
        ),

        SliverList(
          delegate: SliverChildBuilderDelegate((context, index) {
            return Container(
              margin: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
              decoration: BoxDecoration(
                color: const Color(0xff1e293b),
                borderRadius: BorderRadius.circular(12),
              ),
              child: ListTile(
                title: Text(
                  "Favorite Item $index",
                  style: const TextStyle(color: Colors.white),
                ),
                leading: const Icon(Icons.favorite, color: Colors.white),
              ),
            );
          }, childCount: 30),
        ),
      ],
    );
  }
}