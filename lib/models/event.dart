class AstronomyEvent {
  final String title;
  final String date;
  final String description;
  final String type; // e.g., Eclipse, Meteor Shower, Conjunction

  const AstronomyEvent({
    required this.title,
    required this.date,
    required this.description,
    required this.type,
  });
}

final List<AstronomyEvent> dummyEvents = [
  const AstronomyEvent(
    title: 'Geminids Meteor Shower',
    date: '2023-12-13',
    description:
        'The Geminids are considered to be one of the best meteor showers every year, with up to 120 multicolored meteors per hour at its peak.',
    type: 'Meteor Shower',
  ),
  const AstronomyEvent(
    title: 'Winter Solstice',
    date: '2023-12-21',
    description:
        'The December solstice occurs at 03:27 UTC. The South Pole of the earth will be tilted toward the Sun, which will have reached its northernmost position in the sky.',
    type: 'Solstice',
  ),
  const AstronomyEvent(
    title: 'Full Wolf Moon',
    date: '2024-01-25',
    description:
        'The Moon will be located on the opposite side of the Earth as the Sun and its face will be will be fully illuminated.',
    type: 'Moon Phase',
  ),
  const AstronomyEvent(
    title: 'Total Solar Eclipse',
    date: '2024-04-08',
    description:
        'A total solar eclipse will occur when the Moon passes between the Sun and Earth, completely blocking the face of the Sun.',
    type: 'Eclipse',
  ),
];
