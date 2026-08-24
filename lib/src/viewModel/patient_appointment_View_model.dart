import 'package:flutter/cupertino.dart';
import 'package:flutter_healthcare_app/src/model/available.dart';
import 'package:flutter_healthcare_app/src/model/doctor.dart';
import 'package:flutter_healthcare_app/src/model/patient_appointment.dart';
import 'package:flutter_healthcare_app/src/theme/url.dart';
import 'dart:async';
import 'dart:convert';
import 'package:http/http.dart' as http;

class PatientAppointmentViewModel extends ChangeNotifier {

  Future<List<PatientAppointment>> getAllPatientAppointment(String userId) async {
	print("[DEBUG] >>> Entering getAllPatientAppointment(userId=${userId})");
    final response =
    await http.get('${url.BASE_URL}getAppointment?userId=$userId&userType=Doctor');

    if (response.statusCode == 200) {
      List<PatientAppointment> patientAppointments;

      Iterable list = json.decode(response.body);
	print("[DEBUG] getAllPatientAppointment(userId=${userId}): list → ${list}");
      patientAppointments = list.map((model) => PatientAppointment.fromJson(model)).toList();
	print("[DEBUG] getAllPatientAppointment(userId=${userId}): patientAppointments → ${patientAppointments}");
      return patientAppointments;
    } else {
	print("[WARN] Throwing Exception from getAllPatientAppointment(userId=${userId})");
	print("[DEBUG] <<< Exiting getAllPatientAppointment(userId=${userId})");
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
