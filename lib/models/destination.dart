class Destination {
  final String id;
  final String name;
  final String continent;
  final String description;

  Destination({
    required this.id,
    required this.name,
    required this.continent,
    required this.description,
  });
}

final dummyDestinations = [
  Destination(
    id: 'd1',
    name: 'Paris',
    continent: 'Europe',
    description: 'The city of lights and romance.',
  ),
  Destination(
    id: 'd2',
    name: 'Tokyo',
    continent: 'Asia',
    description: 'Modern city with tradition and culture.',
  ),
  Destination(
    id: 'd3',
    name: 'New York',
    continent: 'North America',
    description: 'The city that never sleeps.',
  ),
  Destination(
    id: 'd4',
    name: 'Rome',
    continent: 'Europe',
    description: 'The Eternal City with ancient history.',
  ),
];
