// ignore_for_file: public_member_api_docs, sort_constructors_first
import 'dart:convert';

class FriendModel {
  String? fiendName;
  String? fiendId;
  String? userId;
  String? uid;
  FriendModel({
    this.fiendName,
    this.fiendId,
    this.userId,
    this.uid,
  });

  FriendModel copyWith({
    String? fiendName,
    String? fiendId,
    String? userId,
    String? uid,
  }) {
    return FriendModel(
      fiendName: fiendName ?? this.fiendName,
      fiendId: fiendId ?? this.fiendId,
      userId: userId ?? this.userId,
      uid: uid ?? this.uid,
    );
  }

  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'fiendName': fiendName,
      'fiendId': fiendId,
      'userId': userId,
      'uid': uid,
    };
  }

  factory FriendModel.fromMap(Map<String, dynamic> map) {
    return FriendModel(
      fiendName: map['fiendName'] != null ? map['fiendName'] as String : null,
      fiendId: map['fiendId'] != null ? map['fiendId'] as String : null,
      userId: map['userId'] != null ? map['userId'] as String : null,
      uid: map['uid'] != null ? map['uid'] as String : null,
    );
  }

  String toJson() => json.encode(toMap());

  factory FriendModel.fromJson(String source) => FriendModel.fromMap(json.decode(source) as Map<String, dynamic>);

  @override
  String toString() {
    return 'FriendModel(fiendName: $fiendName, fiendId: $fiendId, userId: $userId, uid: $uid)';
  }

  @override
  bool operator ==(covariant FriendModel other) {
    if (identical(this, other)) return true;
  
    return 
      other.fiendName == fiendName &&
      other.fiendId == fiendId &&
      other.userId == userId &&
      other.uid == uid;
  }

  @override
  int get hashCode {
    return fiendName.hashCode ^
      fiendId.hashCode ^
      userId.hashCode ^
      uid.hashCode;
  }
}
