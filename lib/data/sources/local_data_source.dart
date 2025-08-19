class LocalDataSource {
  Future<List<Map<String, dynamic>>> getEpisodes() async {
    // Simulate fetching from local JSON
    await Future.delayed(const Duration(seconds: 1));

    return [
      {
        'id': '1',
        'title': 'Episode 1',
        'description': 'In this episode, we discuss the basics of Flutter development.',
        'audioUrl': 'http://commondatastorage.googleapis.com/codeskulptor-demos/DDR_assets/Kangaroo_MusiQue_-_The_Neverwritten_Role_Playing_Game.mp3',
        'imageUrl': 'https://images.pexels.com/photos/213780/pexels-photo-213780.jpeg?auto=compress&cs=tinysrgb&dpr=1&w=500',
        'duration': 1800,
        'publishDate': '2023-01-01',
      },
      {
        'id': '2',
        'title': 'Episode 2',
        'description': 'Exploring different state management solutions in Flutter.',
        'audioUrl': 'http://commondatastorage.googleapis.com/codeskulptor-demos/DDR_assets/Kangaroo_MusiQue_-_The_Neverwritten_Role_Playing_Game.mp3',
        'imageUrl': 'https://images.pexels.com/photos/2899097/pexels-photo-2899097.jpeg?auto=compress&cs=tinysrgb&dpr=1&w=500',
        'duration': 2400,
        'publishDate': '2023-01-08',
      },
      // Add more episodes as needed
    ];
  }
}