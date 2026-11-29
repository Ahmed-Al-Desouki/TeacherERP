import 'dart:typed_data';

import 'package:dio/dio.dart';

class RegisterStudentRequestModel {
  final String fullName;
  final String email;
  final String password;
  final Uint8List? profileImageBytes;
  final String? profileImageName;

  RegisterStudentRequestModel({
    required this.fullName,
    required this.email,
    required this.password,
    this.profileImageBytes,
    this.profileImageName,
  });

  FormData toFormData() => FormData.fromMap({
    'fullName': fullName,
    'email': email,
    'password': password,
    if (profileImageBytes != null && profileImageName != null)
      'profileImage': MultipartFile.fromBytes(
        profileImageBytes!,
        filename: profileImageName,
      ),
  });
}
