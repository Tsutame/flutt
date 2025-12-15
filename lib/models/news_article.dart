class NewsArticle {
  final String title;
  final String summary;
  final String date;
  final String imageUrl;
  final String source;
  final String url;

  const NewsArticle({
    required this.title,
    required this.summary,
    required this.date,
    required this.imageUrl,
    required this.source,
    required this.url,
  });
}

final List<NewsArticle> dummyNews = [
  const NewsArticle(
    title: 'James Webb Telescope Discovers New Galaxy',
    summary:
        'The James Webb Space Telescope has captured images of a galaxy that formed just 300 million years after the Big Bang.',
    date: '2025-01-25',
    imageUrl:
        'https://upload.wikimedia.org/wikipedia/commons/thumb/0/0d/Hubble_ultra_deep_field_high_rez_edit1.jpg/800px-Hubble_ultra_deep_field_high_rez_edit1.jpg',
    source: 'NASA',
    url:
        'https://www.nasa.gov/missions/webb/nasa-webb-takes-deepest-sharpest-infrared-image-of-universe-yet/',
  ),
  const NewsArticle(
    title: 'Mars Rover Perseverance Collects New Samples',
    summary:
        'NASA\'s Perseverance rover has successfully collected its 45th rock sample from the Martian surface.',
    date: '2025-01-20',
    imageUrl:
        'https://upload.wikimedia.org/wikipedia/commons/thumb/d/dd/Mars_Perseverance_Rover_Portrait_%28PIA24429%29.jpg/800px-Mars_Perseverance_Rover_Portrait_%28PIA24429%29.jpg',
    source: 'JPL',
    url: 'https://mars.nasa.gov/mars2020/',
  ),
  const NewsArticle(
    title: 'Upcoming Solar Eclipse Visible in South America',
    summary:
        'Astronomers predict a partial solar eclipse will be visible across parts of South America next month.',
    date: '2025-02-15',
    imageUrl:
        'https://upload.wikimedia.org/wikipedia/commons/thumb/c/c5/Total_Solar_Eclipse_8-21-17.jpg/800px-Total_Solar_Eclipse_8-21-17.jpg',
    source: 'Space.com',
    url: 'https://science.nasa.gov/eclipses/future-eclipses/',
  ),
  const NewsArticle(
    title: 'SpaceX Launches Starlink Satellites',
    summary:
        'SpaceX has successfully launched another batch of 60 Starlink satellites into low Earth orbit.',
    date: '2025-01-10',
    imageUrl:
        'https://upload.wikimedia.org/wikipedia/commons/thumb/d/d6/Falcon_9_Launch_-_Starlink-24_%2851160636659%29.jpg/600px-Falcon_9_Launch_-_Starlink-24_%2851160636659%29.jpg',
    source: 'SpaceX',
    url: 'https://www.spacex.com/launches/',
  ),
];
