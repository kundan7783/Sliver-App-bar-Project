import 'package:flutter/material.dart';

class ProfileScreen extends StatelessWidget {
  const ProfileScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return CustomScrollView(

      /// 🔥 Smooth Scroll
      physics: const BouncingScrollPhysics(
        parent: AlwaysScrollableScrollPhysics(),
      ),

      slivers: [
        /// 🔥 APP BAR
        SliverAppBar(
          floating: true,
          snap: true,
          pinned: false,
          backgroundColor: const Color(0xff334155),
          title: const Text(
            "Profile",
            style: TextStyle(color: Colors.white),
          ),
          centerTitle: true,
        ),

        /// 🔥 LIST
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
                  "Profile Item $index",
                  style: const TextStyle(color: Colors.white),
                ),
                leading: const Icon(Icons.person, color: Colors.white),
              ),
            );
          }, childCount: 30),
        ),
      ],
    );
  }
}