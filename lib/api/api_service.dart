import 'dart:async';
import 'dart:convert';
 
import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/foundation.dart';
import 'package:http/http.dart' as http;
import 'package:_firebase/api/api_config.dart';
import 'package:login_firebase/models/app_notification.dart';
import 'package:login_firebase/models/user_profile.dart';
 
/// Error dari API, berisi pesan yang siap ditampilkan ke user.
class ApiException implements Exception {
  final String message;
