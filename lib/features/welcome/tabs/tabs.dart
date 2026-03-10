import 'package:flutter/material.dart';
import 'package:smartbuy/features/get_historial_list/display/screens/historial.dart';
import 'package:smartbuy/features/welcome/tabs/myLists.dart';

import '../../get_categories/display/screens/categories.dart';

class TabsView extends StatefulWidget {
  const TabsView({Key? key}) : super(key: key);

  @override
  State<TabsView> createState() => _TabsViewState();
}

class _TabsViewState extends State<TabsView> {
  late List<Widget> _widgetOptions;
  int _selectedItemIndex = 0;

  @override
  void initState() {
    super.initState();
    _widgetOptions = _getWidgetOptions();
  }

  List<Widget> _getWidgetOptions() {
    return [
      const CategoriesScreen(),
      const MyListTab(),
      const HistorialScreen()
    ];
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: _widgetOptions.elementAt(_selectedItemIndex),
      bottomNavigationBar: _buttonNavigationBar(context),
    );
  }

  Widget _buttonNavigationBar(BuildContext context) {
    return BottomNavigationBar(
      currentIndex: _selectedItemIndex,
      selectedItemColor: Colors.blueAccent,
      unselectedItemColor: Colors.grey,
      showUnselectedLabels: false,
      onTap: _changeTabs,
      items: const <BottomNavigationBarItem>[
        BottomNavigationBarItem(
          icon: Icon(
            Icons.explore,
            size: 28,
          ),
          label: 'Explora',
        ),
        BottomNavigationBarItem(
          icon: Icon(Icons.assignment, size: 28),
          label: 'Mi Lista',
        ),
        BottomNavigationBarItem(
          icon: Icon(Icons.history, size: 28),
          label: 'History',
        ),
      ],
    );
  }

  void _changeTabs(int index) {
    setState(() {
      _selectedItemIndex = index;
    });
  }
}
