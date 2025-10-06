import 'package:flutter/material.dart';
import 'story_list_screen.dart';

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  int currentIndex = 0;
  final pages = const [
    StoryListScreen(category: 'topstories', title: 'Top Stories'),
    StoryListScreen(category: 'beststories', title: 'Best Stories'),
    StoryListScreen(category: 'newstories', title: 'New Stories'),
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: pages[currentIndex],
      bottomNavigationBar: BottomNavigationBar(
        currentIndex: currentIndex,
        onTap: (index) => setState(() => currentIndex = index),
        items: [
  BottomNavigationBarItem(
    icon: Icon(
      Icons.trending_up,
      color: currentIndex == 0
          ? const Color.fromARGB(255, 194, 5, 77)
          : const Color.fromARGB(255, 15, 15, 15),
    ),
    label: 'Top',
  ),
  BottomNavigationBarItem(
    icon: Icon(
      Icons.star,
      color: currentIndex == 1
          ? const Color.fromARGB(255, 14, 180, 97)
          : const Color.fromARGB(255, 17, 16, 16),
    ),
    label: 'Best',
  ),
  BottomNavigationBarItem(
    icon: Icon(
      Icons.fiber_new,
      color: currentIndex == 2
          ? const Color.fromARGB(255, 31, 103, 128)
          : const Color.fromARGB(255, 17, 17, 17),
    ),
    label: 'New',
  ),
],

      ),
    );
  }
}
