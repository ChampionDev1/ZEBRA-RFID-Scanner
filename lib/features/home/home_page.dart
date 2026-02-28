import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:scalex_rfid_scanner/core/theme/app_colors.dart';
import 'package:scalex_rfid_scanner/features/home/audit/presentation/audit_page.dart';
import 'package:scalex_rfid_scanner/features/home/move/presentation/move_page.dart';
import 'package:scalex_rfid_scanner/features/home/locate/presentation/locate_page.dart';
import 'package:scalex_rfid_scanner/features/home/lookup/presentation/lookup_page.dart';

class HomePage extends StatefulWidget {
  const HomePage({super.key});

  @override
  State<HomePage> createState() => _HomePageState();
}

class _HomePageState extends State<HomePage> with SingleTickerProviderStateMixin {
  late TabController _tabController;
  int _currentIndex = 0;

  @override
  void initState() {
    super.initState();
    _tabController = TabController(length: 4, vsync: this, initialIndex: 0);
  }

  @override
  void dispose() {
    _tabController.dispose();
    super.dispose();
  }

  void _onTabChanged(int index) {
    setState(() => _currentIndex = index);
    _tabController.index = index;
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Column(
        children: [
          // Logo header with status bar padding
          SafeArea(
            child: Padding(
              padding: const EdgeInsets.only(top: 16.0, left: 16.0, right: 16.0),
              child: Align(
                alignment: Alignment.centerLeft,
                child: SvgPicture.asset(
                  'assets/logo.svg',
                  height: 24,
                ),
              ),
            ),
          ),
          // Tab bar content
          Expanded(
            child: TabBarView(
              controller: _tabController,
              children: const [
                AuditPage(),
                MovePage(),
                LocatePage(),
                LookupPage(),
              ],
            ),
          ),
        ],
      ),
      bottomNavigationBar: Container(
        color: AppColors.mainBlack,
        child: BottomNavigationBar(
          currentIndex: _currentIndex,
          onTap: _onTabChanged,
          backgroundColor: AppColors.mainBlack,
          selectedItemColor: AppColors.mainWhite,
          unselectedItemColor: AppColors.secondaryGreyLight,
          type: BottomNavigationBarType.fixed,
          items: const [
            BottomNavigationBarItem(
              icon: Icon(Icons.find_in_page),
              label: 'Audit',
            ),
            BottomNavigationBarItem(
              icon: Icon(Icons.swap_vert),
              label: 'Move',
            ),
            BottomNavigationBarItem(
              icon: Icon(Icons.location_searching),
              label: 'Locate',
            ),
            BottomNavigationBarItem(
              icon: Icon(Icons.view_in_ar),
              label: 'Lookup',
            )
          ],
        ),
      ),
    );
  }
}
