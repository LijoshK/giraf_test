import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:get_storage/get_storage.dart';

import '../components/constants.dart';
import 'JobsPage.dart';

class dashboard extends StatefulWidget {
  const dashboard({super.key});

  @override
  State<dashboard> createState() => _dashboardState();
}

class _dashboardState extends State<dashboard> {
  int tmp = 0;
  int _selectedIndex = 0;

  base() async {
    setState(() {
      tmp = GetStorage().read('home_index').toString() == 'null' ? 0 : int.parse(GetStorage().read('home_index').toString());
    });
    setState(() {
      _selectedIndex = tmp;
    });
    }

  Future<void> _onItemTapped(int index) async {
    setState(() {
      _selectedIndex = index;
      GetStorage().write('home_index', _selectedIndex);
    });
  }

  empty() {}

  final tabs = [
    const JobsPage(),
  ];

  @override
  void initState() {
    base();
    super.initState();
  }

  @override
  Widget build(BuildContext context) {
    SystemChrome.setPreferredOrientations([DeviceOrientation.portraitUp]);
    return Scaffold(
      backgroundColor: Colors.white,
      body: tabs[_selectedIndex],
    );
  }
}
