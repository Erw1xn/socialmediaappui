// lib/models.dart

class User {
  final String username;
  final String profileImageUrl;

  const User({
    required this.username,
    required this.profileImageUrl,
  });
}

// Enum to define the type of media in a post
enum PostType { text, image, video }

class Post {
  final User user;
  final PostType type; // Type of the post
  final String text;
  final String? imageUrl;
  final String? videoUrl; // URL for video content
  final int likes;
  final int comments;

  const Post({
    required this.user,
    required this.type,
    required this.text,
    this.imageUrl,
    this.videoUrl, // Make videoUrl available in the constructor
    required this.likes,
    required this.comments,
  });
}

// A simple model for suggested users
class SuggestedUser {
  final String username;
  final String fullName;
  final String profileImageUrl;
  bool isAdded;

  SuggestedUser({
    required this.username,
    required this.fullName,
    required this.profileImageUrl,
    this.isAdded = false,
  });
}

