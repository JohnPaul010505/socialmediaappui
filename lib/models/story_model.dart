class StoryModel {
  final String username;
  final String imageUrl;
  final bool isYourStory;

  StoryModel({
    required this.username,
    required this.imageUrl,
    this.isYourStory = false,
  });
}

final List<StoryModel> dummyStories = [
  StoryModel(
    username: 'Your Story',
    imageUrl:
    'https://images.unsplash.com/photo-1534528741775-53994a69daeb?w=150',
    isYourStory: true,
  ),
  StoryModel(
    username: 'jhnr.ei',
    imageUrl:
    'https://images.unsplash.com/photo-1507003211169-0a1dd7228f2d?w=150',
  ),
  StoryModel(
    username: 'shly.clr',
    imageUrl:
    'https://images.unsplash.com/photo-1494790108377-be9c29b29330?w=150',
  ),
  StoryModel(
    username: 'lallaina',
    imageUrl:
    'https://images.unsplash.com/photo-1524504388940-b1c1722653e1?w=150',
  ),
  StoryModel(
    username: 'kyle.xx',
    imageUrl:
    'https://images.unsplash.com/photo-1500648767791-00dcc994a43e?w=150',
  ),
];