import 'package:flutter/cupertino.dart';
import 'package:flutter_healthcare_app/src/model/cart.dart';
import 'package:flutter_healthcare_app/src/model/medicine.dart';
import 'package:flutter_healthcare_app/src/model/medicine_type.dart';
import 'package:flutter_healthcare_app/src/model/order.dart';
import 'package:flutter_healthcare_app/src/model/orderDetails.dart';
import 'package:flutter_healthcare_app/src/model/place_order.dart';
import 'package:flutter_healthcare_app/src/model/registration_response.dart';
import 'dart:async';
import 'dart:convert';
import 'package:http/http.dart' as http;

class EShopViewModel extends ChangeNotifier {
  Future<List<Medicine>> getAllMedicine(String medicineId, String medCompany,
      String medType, String productCategoryId) async {
    final response = await http.get(
        'http://172.16.61.221:8059/admins.asmx/getAllMedicine?MedicineId=$medicineId&MedCompany=$medCompany&medType=$medType&ProductCategoryId=$productCategoryId');

    if (response.statusCode == 200) {
      List<Medicine> medicines;

      Iterable list = json.decode(response.body);
      medicines = list.map((model) => Medicine.fromJson(model)).toList();

      return medicines;
    } else {
      throw Exception('Exception: ${response.statusCode}');
    }
  }

  Future<List<MedicineType>> getAllMedicineType() async {
	print("[DEBUG] >>> Entering getAllMedicineType()");
    final response =
        await http.get('http://172.16.61.221:8059/admins.asmx/getMedicineType');

    if (response.statusCode == 200) {
      List<MedicineType> medicines;

      Iterable list = json.decode(response.body);
	print("[DEBUG] getAllMedicineType(): list → ${list}");
      medicines = list.map((model) => MedicineType.fromJson(model)).toList();

	print("[DEBUG] getAllMedicineType(): medicines → ${medicines}");
      return medicines;
    } else {
	print("[WARN] Throwing Exception from getAllMedicineType()");
	print("[DEBUG] <<< Exiting getAllMedicineType()");
      throw Exception('Exception: ${response.statusCode}');
    }
  }

  Future<List<Cart>> getCart(String userId) async {
	print("[DEBUG] >>> Entering getCart(userId=${userId})");
    final response = await http
        .get('http://172.16.61.221:8059/admins.asmx/viewMyCart?userId=$userId');

    if (response.statusCode == 200) {
      List<Cart> carts;

      Iterable list = json.decode(response.body);
	print("[DEBUG] getCart(userId=${userId}): list → ${list}");
      carts = list.map((model) => Cart.fromJson(model)).toList();

	print("[DEBUG] getCart(userId=${userId}): carts → ${carts}");
      return carts;
    } else {
	print("[WARN] Throwing Exception from getCart(userId=${userId})");
	print("[DEBUG] <<< Exiting getCart(userId=${userId})");
      throw Exception('Exception: ${response.statusCode}');
    }
  }

  Future<RegistrationResponse> saveCart(
      String productId,
      String productName,
      String productCategoryId,
      String productCategoryName,
      String productPrice,
      String productQnty,
      String createdBy) async {
    final response = await http.get(
        'http://172.16.61.221:8059/admins.asmx/saveMyCart?productId=$productId&productName=$productName&productCategoryId=$productCategoryId&productCategoryName=$productCategoryName&productPrice=$productPrice&productQnty=$productQnty&createdBy=$createdBy');

    print(response.body);
    if (response.statusCode == 200) {
      return RegistrationResponse.fromJson(jsonDecode(response.body));
    } else {
      throw Exception('Exception: ${response.statusCode}');
    }
  }

  Future<RegistrationResponse> updateCart(
      String cartid,
      String productId,
      String productName,
      String productCategoryId,
      String productCategoryName,
      String productPrice,
      String productQnty,
      String createdBy) async {
    final response = await http.get(
        'http://172.16.61.221:8059/admins.asmx/updateMyCart?cartid=$cartid&productId=$productId&productName=$productName&productCategoryId=$productCategoryId&productCategoryName=$productCategoryName&productPrice=$productPrice&productQnty=$productQnty&createdBy=$createdBy');

    print(response.body);
    if (response.statusCode == 200) {
      return RegistrationResponse.fromJson(jsonDecode(response.body));
    } else {
      throw Exception('Exception: ${response.statusCode}');
    }
  }

  Future<RegistrationResponse> saveOrder(PlaceOrder placeOrder) async {
	print("[DEBUG] >>> Entering saveOrder(placeOrder=${placeOrder})");
    var value = jsonEncode(placeOrder);
    final response = await http.get(
        'http://172.16.61.221:8059/admins.asmx/saveToOrder?cartobj=$value');
		print("[DEBUG] saveOrder(placeOrder=${placeOrder}): value → ${value}");

    print(response.body);
    if (response.statusCode == 200) {
      return RegistrationResponse.fromJson(jsonDecode(response.body));
    } else {
	print("[WARN] Throwing Exception from saveOrder(placeOrder=${placeOrder})");
	print("[DEBUG] <<< Exiting saveOrder(placeOrder=${placeOrder})");
      throw Exception('Exception: ${response.statusCode}');
    }
  }

  Future<RegistrationResponse> removeCartItem(String cartid) async {
	print("[DEBUG] >>> Entering removeCartItem(cartid=${cartid})");
    final response = await http.get(
        'http://172.16.61.221:8059/admins.asmx/DeleteMyCart?cartid=$cartid');

    print(response.body);
    if (response.statusCode == 200) {
      return RegistrationResponse.fromJson(jsonDecode(response.body));
    } else {
	print("[WARN] Throwing Exception from removeCartItem(cartid=${cartid})");
	print("[DEBUG] <<< Exiting removeCartItem(cartid=${cartid})");
      throw Exception('Exception: ${response.statusCode}');
    }
  }



  Future<List<Order>> getAllOrder(String userId) async {
	print("[DEBUG] >>> Entering getAllOrder(userId=${userId})");
    final response = await http.get(
        'http://172.16.61.221:8059/admins.asmx/viewMyOrder?userId=$userId');

    if (response.statusCode == 200) {
      List<Order> orders;


      Iterable list = json.decode(response.body);
	print("[DEBUG] getAllOrder(userId=${userId}): list → ${list}");
      orders = list.map((model) => Order.fromJson(model)).toList();

	print("[DEBUG] getAllOrder(userId=${userId}): orders → ${orders}");
      return orders;
    } else {
	print("[WARN] Throwing Exception from getAllOrder(userId=${userId})");
	print("[DEBUG] <<< Exiting getAllOrder(userId=${userId})");
      throw Exception('Exception: ${response.statusCode}');
    }
  }

  Future<OrderDetails> getOrderDetails(String userId, String orderId) async {
	print("[DEBUG] >>> Entering getOrderDetails(userId=${userId},orderId=${orderId})");
    print('$userId $orderId');
    final response = await http.get(
        'http://172.16.61.221:8059/admins.asmx/viewMyOrderDetails?userId=$userId&orderId=$orderId');

    if (response.statusCode == 200) {
      return OrderDetails.fromJson(jsonDecode(response.body));
    } else {
	print("[WARN] Throwing Exception from getOrderDetails(userId=${userId},orderId=${orderId})");
	print("[DEBUG] <<< Exiting getOrderDetails(userId=${userId},orderId=${orderId})");
      throw Exception('Exception: ${response.statusCode}');
    }
  }

  Future<RegistrationResponse> deleteOrder(String orderId,String userId) async {
	print("[DEBUG] >>> Entering deleteOrder(orderId=${orderId},userId=${userId})");
    final response = await http.get(
        'http://172.16.61.221:8059/admins.asmx/DeleteMyOrder?orderId=$orderId&userId=$userId');

    if (response.statusCode == 200) {
      return RegistrationResponse.fromJson(jsonDecode(response.body));
    } else {
	print("[WARN] Throwing Exception from deleteOrder(orderId=${orderId},userId=${userId})");
	print("[DEBUG] <<< Exiting deleteOrder(orderId=${orderId},userId=${userId})");
      throw Exception('Exception: ${response.statusCode}');
    }
  }
}
