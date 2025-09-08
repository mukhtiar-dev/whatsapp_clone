// ignore_for_file: public_member_api_docs, sort_constructors_first
import 'dart:convert';

class Usermodel {
  String? name;
  String? email;
  String? password;
  String? uid;
  String? userProfileImg;
  Usermodel({
    this.name,
    this.email,
    this.password,
    this.uid,
    this.userProfileImg,
  });

  Usermodel copyWith({
    String? name,
    String? email,
    String? password,
    String? uid,
    String? userProfileImg,
  }) {
    return Usermodel(
      name: name ?? this.name,
      email: email ?? this.email,
      password: password ?? this.password,
      uid: uid ?? this.uid,
      userProfileImg: userProfileImg ?? this.userProfileImg,
    );
  }

  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'name': name,
      'email': email,
      'password': password,
      'uid': uid,
      'userProfileImg': userProfileImg,
    };
  }

  factory Usermodel.fromMap(Map<String, dynamic> map) {
    return Usermodel(
      name: map['name'] != null ? map['name'] as String : null,
      email: map['email'] != null ? map['email'] as String : null,
      password: map['password'] != null ? map['password'] as String : null,
      uid: map['uid'] != null ? map['uid'] as String : null,
      userProfileImg: map['userProfileImg'] != null ? map['userProfileImg'] as String : null,
    );
  }

  String toJson() => json.encode(toMap());

  factory Usermodel.fromJson(String source) => Usermodel.fromMap(json.decode(source) as Map<String, dynamic>);

  @override
  String toString() {
    return 'Usermodel(name: $name, email: $email, password: $password, uid: $uid, userProfileImg: $userProfileImg)';
  }

  @override
  bool operator ==(covariant Usermodel other) {
    if (identical(this, other)) return true;
  
    return 
      other.name == name &&
      other.email == email &&
      other.password == password &&
      other.uid == uid &&
      other.userProfileImg == userProfileImg;
  }

  @override
  int get hashCode {
    return name.hashCode ^
      email.hashCode ^
      password.hashCode ^
      uid.hashCode ^
      userProfileImg.hashCode;
  }
}
