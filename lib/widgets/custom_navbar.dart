import 'package:flutter/material.dart';
import 'package:curved_navigation_bar/curved_navigation_bar.dart';

class CustomNavbar extends StatefulWidget {
  final int currentIndex;
  final Function(int) onTap;

  const CustomNavbar({
    super.key,
    required this.currentIndex,
    required this.onTap,
  });

  @override
  State<CustomNavbar> createState() => _CustomNavbarState();
}

class _CustomNavbarState extends State<CustomNavbar> {
  late int _currentIndex;

  @override
  void initState() {
    super.initState();
    _currentIndex = widget.currentIndex;
  }

  void _onTap(int index) {
    setState(() {
      _currentIndex = index;
    });
    widget.onTap(index);
  }

  @override
  Widget build(BuildContext context) {
    return CurvedNavigationBar(
      backgroundColor: Colors.transparent,
      color: Colors.white,
      buttonBackgroundColor: const Color.fromARGB(255, 0, 110, 255),
      height: 60.0,
      index: _currentIndex,
      animationDuration: const Duration(milliseconds: 300),
      animationCurve: Curves.easeInOut,
      onTap: _onTap,
      items: <Widget>[
        Icon(
          _currentIndex == 0 ? Icons.home : Icons.home_outlined,
          size: 30,
          color: _currentIndex == 0 ? Colors.white : Colors.grey,
        ),
        Icon(
          _currentIndex == 1 ? Icons.bookmark : Icons.bookmark_outline,
          size: 30,
          color: _currentIndex == 1 ? Colors.white : Colors.grey,
        ),
        Icon(
          _currentIndex == 2 ? Icons.people : Icons.people_outline,
          size: 30,
          color: _currentIndex == 2 ? Colors.white : Colors.grey,
        ),
        Icon(
          _currentIndex == 3 ? Icons.person : Icons.person_outline,
          size: 30,
          color: _currentIndex == 3 ? Colors.white : Colors.grey,
        ),
      ],
    );
  }
}
