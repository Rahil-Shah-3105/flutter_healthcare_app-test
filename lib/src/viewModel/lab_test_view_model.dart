import 'package:flutter/cupertino.dart';
import 'package:flutter_healthcare_app/src/model/lab_test_by_category.dart';
import 'package:flutter_healthcare_app/src/model/lab_test_by_user.dart';
import 'package:flutter_healthcare_app/src/model/lab_test_category.dart';
import 'package:flutter_healthcare_app/src/model/registration_response.dart';
import 'dart:async';
import 'dart:convert';
import 'package:http/http.dart' as http;
import 'package:flutter_healthcare_app/src/theme/url.dart';

class LabTestViewModel extends ChangeNotifier {

  Future<List<LabTestCategory>> getAllLabtest() async {
	print("[DEBUG] >>> Entering getAllLabtest()");
    final response =
        await http.get('${url.BASE_URL}getLabtestCat');

    if (response.statusCode == 200) {
      List<LabTestCategory> labTests;

      Iterable list = json.decode(response.body);
	print("[DEBUG] getAllLabtest(): list → ${list}");
      labTests = list.map((model) => LabTestCategory.fromJson(model)).toList();
	print("[DEBUG] getAllLabtest(): labTests → ${labTests}");
      return labTests;
    } else {
	print("[WARN] Throwing Exception from getAllLabtest()");
	print("[DEBUG] <<< Exiting getAllLabtest()");
      throw Exception('Exception: ${response.statusCode}');
    }
  }
  Future<List<LabTestByUser>> getAllLabTestByUser(String testFor) async {
	print("[DEBUG] >>> Entering getAllLabTestByUser(testFor=${testFor})");
    final response =
        await http.get('${url.BASE_URL}viewLabtestbyUser?TestFor=$testFor');

    if (response.statusCode == 200) {
      List<LabTestByUser> labTests;

      Iterable list = json.decode(response.body);
	print("[DEBUG] getAllLabTestByUser(testFor=${testFor}): list → ${list}");
      labTests = list.map((model) => LabTestByUser.fromJson(model)).toList();
	print("[DEBUG] getAllLabTestByUser(testFor=${testFor}): labTests → ${labTests}");
      return labTests;
    } else {
	print("[WARN] Throwing Exception from getAllLabTestByUser(testFor=${testFor})");
	print("[DEBUG] <<< Exiting getAllLabTestByUser(testFor=${testFor})");
      throw Exception('Exception: ${response.statusCode}');
    }
  }

  Future<RegistrationResponse> cancelLabtest(String id,String userId,String status,String testId,String testCatId) async {
	print("[DEBUG] >>> Entering cancelLabtest(id=${id},userId=${userId},status=${status},testId=${testId},testCatId=${testCatId})");
    print('<><><><$id <><><><><$userId');
    final response = await http.get(
        '${url.BASE_URL}updateLabTestStatus?Id=$id&userid=$userId&Status=$status&testId=$testId&testCatId=$testCatId');

    print(response.body);
    if (response.statusCode == 200) {
      return RegistrationResponse.fromJson(jsonDecode(response.body));
    } else {
	print("[WARN] Throwing Exception from cancelLabtest(id=${id},userId=${userId},status=${status},testId=${testId},testCatId=${testCatId})");
	print("[DEBUG] <<< Exiting cancelLabtest(id=${id},userId=${userId},status=${status},testId=${testId},testCatId=${testCatId})");
      throw Exception('Exception: ${response.statusCode}');
    }
  }



  Future<List<LabTestByCategory>> getLabTestByCategory(String testId) async {
	print("[DEBUG] >>> Entering getLabTestByCategory(testId=${testId})");
    final response =
        await http.get('${url.BASE_URL}getLabtestbyCat?TestCategoryId=$testId');

    if (response.statusCode == 200) {
      List<LabTestByCategory> labTests;

      Iterable list = json.decode(response.body);
	print("[DEBUG] getLabTestByCategory(testId=${testId}): list → ${list}");
      labTests = list.map((model) => LabTestByCategory.fromJson(model)).toList();
	print("[DEBUG] getLabTestByCategory(testId=${testId}): labTests → ${labTests}");
      return labTests;
    } else {
	print("[WARN] Throwing Exception from getLabTestByCategory(testId=${testId})");
	print("[DEBUG] <<< Exiting getLabTestByCategory(testId=${testId})");
      throw Exception('Exception: ${response.statusCode}');
    }
  }

  Future<RegistrationResponse> saveLabTest(String testId,String testCatId, String testFor,String testAmount,
      String sampleCollectDate,String sampleCollectTime,String paymentType) async {
    final response = await http.get(
        '${url.BASE_URL}userSaveLabTest?testId=$testId&userid=$testFor&testCatId=$testCatId&testFor=$testFor&testAmount=$testAmount'
            '&sampleCollectDate=$sampleCollectDate&sampleCollectTime=$sampleCollectTime&paymentType=$paymentType'
            );

    print(response.body);
    if (response.statusCode == 200) {
      return RegistrationResponse.fromJson(jsonDecode(response.body));
    } else {
      throw Exception('Exception: ${response.statusCode}');
    }
  }

  Future<RegistrationResponse> updateLabtest(String id, String testId,String testCatId, String testFor,String testAmount,
      String sampleCollectDate,String sampleCollectTime,String paymentType) async {
    final response = await http.get(
        '${url.BASE_URL}updateFullLabTest?Id=$id&testId=$testId&userid=$testFor&testCatId=$testCatId&testFor=$testFor&testAmount=$testAmount'
            '&sampleCollectDate=$sampleCollectDate&sampleCollectTime=$sampleCollectTime&paymentType=$paymentType'
    );

    print(response.body);
    if (response.statusCode == 200) {
      return RegistrationResponse.fromJson(jsonDecode(response.body));
    } else {
      throw Exception('Exception: ${response.statusCode}');
    }
  }







}
