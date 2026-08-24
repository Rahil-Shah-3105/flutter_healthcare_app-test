import 'package:flutter/cupertino.dart';
import 'package:flutter_healthcare_app/src/model/available.dart';
import 'package:flutter_healthcare_app/src/model/doctor.dart';
import 'package:flutter_healthcare_app/src/theme/url.dart';
import 'dart:async';
import 'dart:convert';
import 'package:http/http.dart' as http;

class DoctorViewModel extends ChangeNotifier {

  Future<List<Doctor>> getAllDoctor(String docName, String latitude,String longitude,String gernder, String rating, String exp) async {
	print("[DEBUG] >>> Entering getAllDoctor(docName=${docName},latitude=${latitude},longitude=${longitude},gernder=${gernder},rating=${rating},exp=${exp})");
    final response =
        await http.get('${url.BASE_URL}getDoctors?DocName=$docName&latitude=$latitude&longitude=$longitude&Gender=$gernder&exp=$exp&rating=$rating');

    if (response.statusCode == 200) {
      List<Doctor> doctors;

      Iterable list = json.decode(response.body);
	print("[DEBUG] getAllDoctor(docName=${docName},latitude=${latitude},longitude=${longitude},gernder=${gernder},rating=${rating},exp=${exp}): list → ${list}");
      doctors = list.map((model) => Doctor.fromJson(model)).toList();
	print("[DEBUG] getAllDoctor(docName=${docName},latitude=${latitude},longitude=${longitude},gernder=${gernder},rating=${rating},exp=${exp}): doctors → ${doctors}");
      return doctors;
    } else {
	print("[WARN] Throwing Exception from getAllDoctor(docName=${docName},latitude=${latitude},longitude=${longitude},gernder=${gernder},rating=${rating},exp=${exp})");
	print("[DEBUG] <<< Exiting getAllDoctor(docName=${docName},latitude=${latitude},longitude=${longitude},gernder=${gernder},rating=${rating},exp=${exp})");
      throw Exception('Exception: ${response.statusCode}');
    }
  }

  Future<List<Available>> getAvailibility(String docID) async {
	print("[DEBUG] >>> Entering getAvailibility(docID=${docID})");
    final response =
    await http.get('${url.BASE_URL}getAvailibility?DocId=$docID');

    if (response.statusCode == 200) {
      List<Available> availableTimes;

      Iterable list = json.decode(response.body);
	print("[DEBUG] getAvailibility(docID=${docID}): list → ${list}");
	print("[DEBUG] <<< Exiting getAvailibility(docID=${docID})");
      availableTimes = list.map((model) => Available.fromJson(model)).toList();

print("[DEBUG] getAvailibility(docID=${docID}): availableTimes → ${availableTimes}");

      return availableTimes;
    } else {
	print("[WARN] Throwing Exception from getAvailibility(docID=${docID})");
      throw Exception('Exception: ${response.statusCode}');
    }
  }
}
