import 'package:flutter/material.dart';
import 'package:google_nav_bar/google_nav_bar.dart';
import 'package:tumako/constants/app_colors.dart';
import 'package:tumako/screens/home/homepage.dart';
import 'package:tumako/screens/orders/orderspage.dart';
import 'package:tumako/screens/profile/profilepage.dart';
import 'package:tumako/screens/walletpage.dart';
import './auth/register.dart';

/// Holds the bottom navigation bar and switches the page above it,
/// so the GNav stays at the bottom on every tab.
class MainContainer extends StatefulWidget {
  const MainContainer({super.key});

  @override
  State<MainContainer> createState() => _MainContainerState();
}

class _MainContainerState extends State<MainContainer> {
  int _selectedIndex = 0;

  final List<Widget> _pages = [
    Homepage(),
    const Orderspage(),
    const Profilepage(),
    const Walletpage(),
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.backgroundColor,
      // IndexedStack keeps each tab alive, so scroll position etc. is kept.
      body: IndexedStack(index: _selectedIndex, children: _pages),
      bottomNavigationBar: SafeArea(
        child: Container(
          padding: const EdgeInsets.symmetric(horizontal: 10.0),
          color: AppColors.backgroundColor,
          child: GNav(
            gap: 3.0,
            tabBackgroundColor: Colors.grey.shade200,
            textStyle: const TextStyle(fontSize: 18.0),
            selectedIndex: _selectedIndex,
            onTabChange: (index) => setState(() => _selectedIndex = index),
            tabs: const [
              GButton(icon: Icons.home, text: "Home"),
              GButton(icon: Icons.list_alt, text: "Orders"),
              GButton(icon: Icons.person, text: "Profile"),
              GButton(icon: Icons.wallet, text: "Wallet"),
            ],
          ),
        ),
      ),
    );
  }
}
