import 'package:flutter/material.dart';
import '../models/story_model.dart';
import '../models/post_model.dart';
import '../widgets/story_widget.dart';
import '../widgets/post_widget.dart';

class HomeScreen extends StatelessWidget {
  const HomeScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final isDark = Theme.of(context).brightness == Brightness.dark;
    final iconColor = isDark ? Colors.white : Colors.black;

    return Scaffold(
      appBar: AppBar(
        backgroundColor: isDark ? Colors.black : Colors.white,
        elevation: 0.5,
        leading: IconButton(
          icon: Icon(Icons.add_box_outlined, color: iconColor, size: 26),
          onPressed: () {},
        ),
        title: Text(
          'Instant',
          style: TextStyle(
            fontFamily: 'Billabong',
            fontSize: 34,
            color: iconColor,
            letterSpacing: 1.2,
          ),
        ),
        centerTitle: true,
        actions: [
          IconButton(
            icon: Icon(Icons.favorite_border, color: iconColor, size: 26),
            onPressed: () {},
          ),
        ],
      ),

      body: ListView(
        children: [
          // Stories
          Container(
            height: 110,
            decoration: BoxDecoration(
              border: Border(
                bottom: BorderSide(
                  color: isDark ? Colors.grey[850]! : Colors.grey[200]!,
                  width: 0.5,
                ),
              ),
            ),
            child: ListView.builder(
              scrollDirection: Axis.horizontal,
              padding: const EdgeInsets.symmetric(vertical: 10, horizontal: 6),
              itemCount: dummyStories.length,
              itemBuilder: (context, index) {
                return StoryWidget(story: dummyStories[index]);
              },
            ),
          ),

          // Suggested / Sponsored style post (like your screenshot)
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 10),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Text(
                  "Suggested for you",
                  style: TextStyle(
                    fontWeight: FontWeight.w600,
                    fontSize: 15,
                    color: isDark ? Colors.white : Colors.black87,
                  ),
                ),
                Text(
                  "See all",
                  style: TextStyle(color: Colors.blue[600], fontSize: 14),
                ),
              ],
            ),
          ),

          // Posts
          ...dummyPosts.map((post) => PostWidget(post: post)),
        ],
      ),
    );
  }
}