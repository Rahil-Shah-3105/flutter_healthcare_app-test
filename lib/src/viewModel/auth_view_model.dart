import 'package:flutter/cupertino.dart';
import 'package:flutter_healthcare_app/src/model/contact_details.dart';
import 'package:flutter_healthcare_app/src/model/emergency_contact.dart';
import 'package:flutter_healthcare_app/src/model/login_response.dart';
import 'package:flutter_healthcare_app/src/model/registration.dart';
import 'package:flutter_healthcare_app/src/model/registration_response.dart';
import 'package:flutter_healthcare_app/src/theme/url.dart';
import 'dart:async';
import 'dart:convert';
import 'package:http/http.dart' as http;

class AuthViewModel extends ChangeNotifier {


  Future<RegistrationResponse> saveRegistration(Registration registration) async {
	print("[DEBUG] >>> Entering saveRegistration(registration=${registration})");
    final response =
        await http.get('${url.BASE_URL}userRegistraion?username=${registration.firstname}${registration.lastname}&firstname=${registration.firstname}&lastname=${registration.lastname}&useremail=${registration.useremail}&userphone=${registration.userphone}&userpass=${registration.userpass}&address=${registration.address}&gender=${registration.gender}&dob=${registration.dob}');


    if (response.statusCode == 200) {
      return RegistrationResponse.fromJson(jsonDecode(response.body));
    } else {
      print(response.body);
	print("[DEBUG] <<< Exiting saveRegistration(registration=${registration})");
      throw Exception('Exception: ${response.statusCode}');
    }
  }


  Future<List<LoginResponse>> getlogin(String email, String password) async {
	print("[DEBUG] >>> Entering getlogin(email=${email},password=<redacted>)");
    final response =
    await http.get('${url.BASE_URL}userLogin?email=$email&pass=$password');

    if (response.statusCode == 200) {
      List<LoginResponse> loginResponseList;

      Iterable list = json.decode(response.body);
	print("[DEBUG] getlogin(email=${email},password=<redacted>): list → ${list}");
      loginResponseList = list.map((model) => LoginResponse.fromJson(model)).toList();
	print("[DEBUG] getlogin(email=${email},password=<redacted>): loginResponseList → ${loginResponseList}");
      return loginResponseList;
    } else {
	print("[WARN] Throwing Exception from getlogin(email=${email},password=<redacted>)");
	print("[DEBUG] <<< Exiting getlogin(email=${email},password=<redacted>)");
      throw Exception('Exception: ${response.statusCode}');
    }
  }

  Future<RegistrationResponse> saveEmergencyContact(Emergency emergency) async {
	print("[DEBUG] >>> Entering saveEmergencyContact(emergency=${emergency})");
    var cartObj = jsonEncode(emergency);
    final response =
    await http.get('${url.BASE_URL}saveToContact?cartobj=$cartObj');
	print("[DEBUG] saveEmergencyContact(emergency=${emergency}): cartObj → ${cartObj}");

    if (response.statusCode == 200) {
      return RegistrationResponse.fromJson(jsonDecode(response.body));
    } else {
      print(response.body);
	print("[DEBUG] <<< Exiting saveEmergencyContact(emergency=${emergency})");
      throw Exception('Exception: ${response.statusCode}');
    }
  }

  Future<ContactDetails> getContactDetails(String userId) async {
	print("[DEBUG] >>> Entering getContactDetails(userId=${userId})");
    final response = await http.get(
        '${url.BASE_URL}getContactDetails?userId=$userId');

    if (response.statusCode == 200) {
      return ContactDetails.fromJson(jsonDecode(response.body));
    } else {
	print("[WARN] Throwing Exception from getContactDetails(userId=${userId})");
	print("[DEBUG] <<< Exiting getContactDetails(userId=${userId})");
      throw Exception('Exception: ${response.statusCode}');
    }
  }



}
