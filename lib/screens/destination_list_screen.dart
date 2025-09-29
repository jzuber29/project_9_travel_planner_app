import 'package:flutter/material.dart';
import '../models/destination.dart';
import 'destination_detail_screen.dart';

class DestinationListScreen extends StatefulWidget {
  const DestinationListScreen({super.key});

  @override
  State<DestinationListScreen> createState() => _DestinationListScreenState();
}

class _DestinationListScreenState extends State<DestinationListScreen> {
  String selectedContinent = 'All';

  @override
  Widget build(BuildContext context) {
    final filteredDestinations = selectedContinent == 'All'
        ? dummyDestinations
        : dummyDestinations
            .where((d) => d.continent == selectedContinent)
            .toList();

    return Scaffold(
      appBar: AppBar(title: const Text("Destinations")),
      body: Column(
        children: [
          Padding(
            padding: const EdgeInsets.all(12.0),
            child: DropdownButton<String>(
              value: selectedContinent,
              items: ['All', 'Asia', 'Europe', 'North America']
                  .map((continent) => DropdownMenuItem(
                        value: continent,
                        child: Text(continent),
                      ))
                  .toList(),
              onChanged: (value) {
                setState(() {
                  selectedContinent = value!;
                });
              },
            ),
          ),
          Expanded(
            child: ListView.builder(
              itemCount: filteredDestinations.length,
              itemBuilder: (ctx, index) {
                final dest = filteredDestinations[index];
                return ListTile(
                  title: Text(dest.name),
                  subtitle: Text(dest.continent),
                  trailing: const Icon(Icons.arrow_forward),
                  onTap: () {
                    Navigator.of(context).push(
                      MaterialPageRoute(
                        builder: (ctx) => DestinationDetailScreen(destination: dest),
                      ),
                    );
                  },
                );
              },
            ),
          ),
        ],
      ),
    );
  }
}
