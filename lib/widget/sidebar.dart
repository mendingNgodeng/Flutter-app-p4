import 'package:flutter/material.dart';

class Sidebar extends StatefulWidget {
  const Sidebar({super.key});

  @override
  State<Sidebar> createState() => _SidebarState();
}

class _SidebarState extends State<Sidebar> {
  String _currentPage = 'home';

  void _sideTap(String page) {
    setState(() {
      _currentPage = page;
    });

    // Tutup drawer setelah memilih menu
    Navigator.of(context).pop();

    switch (page) {
      case 'home':
        // home
        break;
      case 'ambil krs':
        //  ambi; krs
        break;
      case 'revisi KRS':
        //  Revisi KRS
        break;
      case 'presensi':
        // presensi
        break;
      case 'jadwal kuliah':
        //  jadwal kuliah
        break;
      default:
        break;
    }
  }

  @override
  Widget build(BuildContext context) {
    return Drawer(
      child: ListView(
        padding: EdgeInsets.zero,
        children: [
          UserAccountsDrawerHeader(
            accountName: const Text("Muhammad Helmi"),
            accountEmail: const Text("Meweng212@gmail.com"),
            currentAccountPicture: CircleAvatar(
              backgroundColor: Colors.white,
              child: Icon(Icons.person, color: Colors.blue, size: 40),
            ),
            decoration: const BoxDecoration(color: Colors.blue),
          ),
          // ListView children, sidebar Item
          _buildSideItem(
            icon: Icons.home,
            title: "Home",
            onTap: () => _sideTap('home'),
          ),
          _buildSideItem(
            icon: Icons.assignment,
            title: "Ambil KRS",
            onTap: () => _sideTap('ambil krs'),
          ),
          _buildSideItem(
            icon: Icons.edit,
            title: "Revisi KRS",
            onTap: () => _sideTap('revisi KRS'),
          ),
          _buildSideItem(
            icon: Icons.check_circle,
            title: "Presensi",
            onTap: () => _sideTap('presensi'),
          ),
          _buildSideItem(
            icon: Icons.schedule,
            title: "Jadwal Kuliah",
            onTap: () => _sideTap('jadwal kuliah'),
          ),
          const Divider(),
          _buildSideItem(
            icon: Icons.settings,
            title: "Settings",
            onTap: () => _sideTap('settings'),
          ),
          _buildSideItem(
            icon: Icons.logout,
            title: "Logout",
            onTap: () => _sideTap('logout'),
          ),
        ],
      ),
    );
  }

  Widget _buildSideItem({
    required IconData icon,
    required String title,
    required VoidCallback onTap,
  }) {
    return ListTile(leading: Icon(icon), title: Text(title), onTap: onTap);
  }
}
