class UserModel {
  String name;
  String email;
  String dob;
  String gender;
  String address;
  String phoneNumber;
  String createdAt;
  String uid;

  UserModel(
      {required this.name,
      required this.email,
      required this.dob,
      required this.gender,
      required this.address,
      required this.phoneNumber,
      required this.createdAt,
      required this.uid});
//from map
  factory UserModel.fromMap(Map<String, dynamic> map) {
    return UserModel(
        name: map['name'] ?? '',
        email: map['email'] ?? '',
        dob: map['dob'] ?? '',
        gender: map['gender'] ?? '',
        address: map['address'] ?? '',
        phoneNumber: map['phoneNumber'] ?? '',
        createdAt: map['createdAt'] ?? '',
        uid: map['uid'] ?? '');
  }
  //to map
  Map<String, dynamic> tomap() {
    return {
      "name": name,
      "email": email,
      "dob": dob,
      "gender": gender,
      "address": address,
      "phoneNumber": phoneNumber,
      "createdAt": createdAt,
      "uid": uid,
    };
  }
}
