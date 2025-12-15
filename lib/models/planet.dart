class Planet {
  final String name;
  final String description;
  final String imageUrl;
  final String distanceFromSun;
  final String radius;

  const Planet({
    required this.name,
    required this.description,
    required this.imageUrl,
    required this.distanceFromSun,
    required this.radius,
  });
}

final List<Planet> solarSystemPlanets = [
  const Planet(
    name: 'Mercury',
    description:
        'Mercury is the smallest planet in the Solar System and the closest to the Sun.',
    imageUrl:
        'https://upload.wikimedia.org/wikipedia/commons/thumb/4/4a/Mercury_in_true_color.jpg/600px-Mercury_in_true_color.jpg',
    distanceFromSun: '57.9 million km',
    radius: '2,439.7 km',
  ),
  const Planet(
    name: 'Venus',
    description:
        'Venus is the second planet from the Sun. It is named after the Roman goddess of love and beauty.',
    imageUrl:
        'https://upload.wikimedia.org/wikipedia/commons/thumb/e/e5/Venus-real_color.jpg/600px-Venus-real_color.jpg',
    distanceFromSun: '108.2 million km',
    radius: '6,051.8 km',
  ),
  const Planet(
    name: 'Earth',
    description:
        'Earth is the third planet from the Sun and the only astronomical object known to harbor life.',
    imageUrl:
        'https://upload.wikimedia.org/wikipedia/commons/thumb/9/97/The_Earth_seen_from_Apollo_17.jpg/600px-The_Earth_seen_from_Apollo_17.jpg',
    distanceFromSun: '149.6 million km',
    radius: '6,371 km',
  ),
  const Planet(
    name: 'Mars',
    description:
        'Mars is the fourth planet from the Sun and the second-smallest planet in the Solar System.',
    imageUrl:
        'https://upload.wikimedia.org/wikipedia/commons/thumb/0/02/OSIRIS_Mars_true_color.jpg/600px-OSIRIS_Mars_true_color.jpg',
    distanceFromSun: '227.9 million km',
    radius: '3,389.5 km',
  ),
  const Planet(
    name: 'Jupiter',
    description:
        'Jupiter is the fifth planet from the Sun and the largest in the Solar System.',
    imageUrl:
        'https://upload.wikimedia.org/wikipedia/commons/thumb/2/2b/Jupiter_and_its_shrunken_Great_Red_Spot.jpg/600px-Jupiter_and_its_shrunken_Great_Red_Spot.jpg',
    distanceFromSun: '778.5 million km',
    radius: '69,911 km',
  ),
  const Planet(
    name: 'Saturn',
    description:
        'Saturn is the sixth planet from the Sun and the second-largest in the Solar System, after Jupiter.',
    imageUrl:
        'https://upload.wikimedia.org/wikipedia/commons/thumb/c/c7/Saturn_during_Equinox.jpg/600px-Saturn_during_Equinox.jpg',
    distanceFromSun: '1.434 billion km',
    radius: '58,232 km',
  ),
  const Planet(
    name: 'Uranus',
    description:
        'Uranus is the seventh planet from the Sun. Its name is a reference to the Greek god of the sky.',
    imageUrl:
        'https://upload.wikimedia.org/wikipedia/commons/thumb/3/3d/Uranus2.jpg/600px-Uranus2.jpg',
    distanceFromSun: '2.871 billion km',
    radius: '25,362 km',
  ),
  const Planet(
    name: 'Neptune',
    description:
        'Neptune is the eighth and farthest-known Solar planet from the Sun.',
    imageUrl:
        'https://upload.wikimedia.org/wikipedia/commons/thumb/6/63/Neptune_-_Voyager_2_%2829347980845%29_flatten_crop.jpg/600px-Neptune_-_Voyager_2_%2829347980845%29_flatten_crop.jpg',
    distanceFromSun: '4.495 billion km',
    radius: '24,622 km',
  ),
];
