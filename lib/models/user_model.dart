// lib/models/user_model.dart

class UserModel {
  final String uid;
  final String email;
  final String? displayName;
  final String? bio;
  final String? photoUrl;

  UserModel({
    required this.uid,
    required this.email,
    this.displayName,
    this.bio,
    this.photoUrl,
  });

  // Factory constructor untuk membuat UserModel dari Map (Firestore)
  factory UserModel.fromMap(Map<String, dynamic> map, String uid) {
    return UserModel(
      uid: uid,
      email: map['email'] ?? '',
      displayName: map['displayName'],
      bio: map['bio'],
      photoUrl: map['photoUrl'],
    );
  }

  // Method untuk convert UserModel ke Map (untuk Firestore)
  Map<String, dynamic> toMap() {
    return {
      'email': email,
      'displayName': displayName,
      'bio': bio,
      'photoUrl': photoUrl,
    };
  }

  // Method untuk membuat copy UserModel dengan perubahan tertentu
  UserModel copyWith({
    String? uid,
    String? email,
    String? displayName,
    String? bio,
    String? photoUrl,
  }) {
    return UserModel(
      uid: uid ?? this.uid,
      email: email ?? this.email,
      displayName: displayName ?? this.displayName,
      bio: bio ?? this.bio,
      photoUrl: photoUrl ?? this.photoUrl,
    );
  }

  // Method untuk mendapatkan initial dari nama (untuk avatar)
  String getInitials() {
    if (displayName != null && displayName!.isNotEmpty) {
      List<String> names = displayName!.trim().split(' ');
      if (names.length >= 2) {
        return '${names[0][0]}${names[1][0]}'.toUpperCase();
      } else {
        return displayName![0].toUpperCase();
      }
    } else if (email.isNotEmpty) {
      return email[0].toUpperCase();
    }
    return 'U';
  }

  // Method untuk mendapatkan nama tampilan atau email sebagai fallback
  String getDisplayNameOrEmail() {
    return displayName ?? email;
  }

  // Override toString untuk debugging
  @override
  String toString() {
    return 'UserModel(uid: $uid, email: $email, displayName: $displayName, bio: $bio, photoUrl: $photoUrl)';
  }

  // Override operator == untuk membandingkan UserModel
  @override
  bool operator ==(Object other) {
    if (identical(this, other)) return true;
    
    return other is UserModel &&
        other.uid == uid &&
        other.email == email &&
        other.displayName == displayName &&
        other.bio == bio &&
        other.photoUrl == photoUrl;
  }

  // Override hashCode
  @override
  int get hashCode {
    return uid.hashCode ^
        email.hashCode ^
        displayName.hashCode ^
        bio.hashCode ^
        photoUrl.hashCode;
  }
}