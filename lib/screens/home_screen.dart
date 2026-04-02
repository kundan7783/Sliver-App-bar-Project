import 'package:flutter/material.dart';

class HomeScreen extends StatelessWidget {
  const HomeScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return CustomScrollView(

      /// 🔥 Ultra Smooth Scroll
      physics: const BouncingScrollPhysics(
        parent: AlwaysScrollableScrollPhysics(),
      ),

      slivers: [
        SliverAppBar(
          floating: true,
          snap: true,
          pinned: false,
          surfaceTintColor: Colors.transparent,
          scrolledUnderElevation: 0,
          backgroundColor: const Color(0xff334155),
          elevation: 0,
          title: const Text(
            "Home",
            style: TextStyle(color: Colors.white),
          ),
          centerTitle: true,
        ),

        SliverList(
          delegate: SliverChildBuilderDelegate(
                (context, index) {
              return Container(
                margin: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
                decoration: BoxDecoration(
                  color: const Color(0xff1e293b),
                  borderRadius: BorderRadius.circular(12),
                ),
                child: ListTile(
                  title: Text(
                    "Item $index",
                    style: const TextStyle(color: Colors.white),
                  ),
                  leading: const CircleAvatar(
                    backgroundColor: Color(0xff3b82f6),
                    child: Icon(Icons.person, color: Colors.white),
                  ),
                ),
              );
            },
            childCount: 40,
          ),
        ),
      ],
    );
  }
}