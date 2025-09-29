import 'package:flutter/material.dart';
import 'destination_list_screen.dart';

class HomeScreen extends StatelessWidget {
  const HomeScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text("Travel Planner")),
      drawer: Drawer(
        child: ListView(
          children: [
            const DrawerHeader(
              decoration: BoxDecoration(color: Colors.blue),
              child: Text("Travel Menu",
                  style: TextStyle(color: Colors.white, fontSize: 20)),
            ),
            ListTile(
              title: const Text("Destinations"),
              onTap: () {
                Navigator.of(context).push(
                  MaterialPageRoute(builder: (ctx) => const DestinationListScreen()),
                );
              },
            ),
            const ListTile(
              title: Text("Favorites"),
            ),
            const ListTile(
              title: Text("Completed Trips"),
            ),
          ],
        ),
      ),
      body: const Center(
        child: Text(
          "Welcome to Travel Planner!",
          style: TextStyle(fontSize: 22, fontWeight: FontWeight.bold),
        ),
      ),
    );
  }
}
