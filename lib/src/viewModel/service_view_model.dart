import 'package:flutter/cupertino.dart';
import 'package:flutter_healthcare_app/src/model/service.dart';
import 'package:flutter_healthcare_app/src/model/sub_service.dart';
import 'package:flutter_healthcare_app/src/theme/url.dart';
import 'dart:async';
import 'dart:convert';
import 'package:http/http.dart' as http;

class ServiceViewModel extends ChangeNotifier {

  Future<List<Service>> getAllService() async {
	print("[DEBUG] >>> Entering getAllService()");
    final response =
        await http.get('${url.BASE_URL}getServices');

    if (response.statusCode == 200) {
      List<Service> services;

      Iterable list = json.decode(response.body);
	print("[DEBUG] getAllService(): list → ${list}");
      services = list.map((model) => Service.fromJson(model)).toList();

	print("[DEBUG] getAllService(): services → ${services}");
      return services;
    } else {
	print("[WARN] Throwing Exception from getAllService()");
	print("[DEBUG] <<< Exiting getAllService()");
      throw Exception('Exception: ${response.statusCode}');
    }
  }

  Future<List<SubService>> getSubService(String serviceId) async {
	print("[DEBUG] >>> Entering getSubService(serviceId=${serviceId})");
    final response =
    await http.get('${url.BASE_URL}viewServiceCenter?serviceId=$serviceId');

    if (response.statusCode == 200) {
      List<SubService> services;

      Iterable list = json.decode(response.body);
	print("[DEBUG] getSubService(serviceId=${serviceId}): list → ${list}");
      services = list.map((model) => SubService.fromJson(model)).toList();

	print("[DEBUG] getSubService(serviceId=${serviceId}): services → ${services}");
      return services;
    } else {
	print("[WARN] Throwing Exception from getSubService(serviceId=${serviceId})");
	print("[DEBUG] <<< Exiting getSubService(serviceId=${serviceId})");
      throw Exception('Exception: ${response.statusCode}');
    }
  }


}
