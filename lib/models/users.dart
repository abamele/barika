import 'package:firebase_auth/firebase_auth.dart';

class Users {
  String? firstName;
  String? lastName;
  String? email;
  String? password;
  String? phoneNumber;
  String? address;
  String? role;
  String? uuid;

  Users(
      { this.firstName,
       this.lastName,
        this.email,
        this.password,
        this.address,
        this.role,
        this.uuid});

  Users.fromMap(Map<String, dynamic>? data) {
    firstName = data!['firstName'];
    firstName = data['lastName'];
    email = data['email'];
    password = data['password'];
    phoneNumber = data['phoneNumber'];
    address = data['address'];
    role = data['role'] ;
    uuid = data['uuid'];
  }

  Map<String, dynamic> toMap() {
    return {
      'firstName': firstName,
      'lastName': lastName,
      'email': email,
      'password': password,
      'phoneNumber': phoneNumber,
      'address': address,
      'role': role,
      'uuid': uuid,
    };
  }
}