import 'package:flutter/material.dart';

class AppDrawer extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return Drawer(
      child: ListView(
        children: [
          DrawerHeader(child: Text('Recipe Planner', style: TextStyle(fontSize: 24))),
          ListTile(title: Text('Home'), onTap: () => Navigator.pushReplacementNamed(context, '/home')),
          ListTile(title: Text('Shopping List'), onTap: () => Navigator.pushNamed(context, '/shopping')),
          ListTile(title: Text('Meal Planner'), onTap: () => Navigator.pushNamed(context, '/planner')),
          ListTile(title: Text('Favorites'), onTap: () => Navigator.pushNamed(context, '/favorites')),
          ListTile(title: Text('Profile'), onTap: () => Navigator.pushNamed(context, '/profile')),
        ],
      ),
    );
  }
}
