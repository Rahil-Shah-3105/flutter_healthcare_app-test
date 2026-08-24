import 'dart:ui';

import 'package:cached_network_image/cached_network_image.dart';
import 'package:flutter/material.dart';
import 'package:flutter_healthcare_app/src/model/cart.dart';
import 'package:flutter_healthcare_app/src/model/medicine.dart';
import 'package:flutter_healthcare_app/src/model/medicine_type.dart';
import 'package:flutter_healthcare_app/src/pages/eshop/eshop_detail_page.dart';
import 'package:flutter_healthcare_app/src/pages/eshop/eshop_cart_screen.dart';
import 'package:flutter_healthcare_app/src/theme/light_color.dart';
import 'package:flutter_healthcare_app/src/viewModel/eshop_view_model.dart';
import 'package:provider/provider.dart';
import 'package:shared_preferences/shared_preferences.dart';

class EshopHomePage extends StatefulWidget {
  @override
  _EshopHomePageState createState() => _EshopHomePageState();
}

class _EshopHomePageState extends State<EshopHomePage> {
  TextEditingController _problemController = TextEditingController();
  static GlobalKey<ScaffoldState> homePageScaffoldKey = new GlobalKey<ScaffoldState>();
  EShopViewModel eShopViewModel;

  var fileName = 'File';
  List<Medicine> medicineListdata;
  List<MedicineType> medicineTypeList;
  List<Cart> cartList = new List();

  var isFirst = true;
  var isLoading = true;
  var notFound = false;
  var userId;

  @override
  void initState() {
	print("[DEBUG] >>> Entering initState()");
    // TODO: implement initState
    super.initState();
	print("[DEBUG] <<< Exiting initState()");
    getCustomerInfo(context);
    medicineListdata = new List();
    medicineTypeList = new List();

print("[DEBUG] initState(): medicineListdata → ${medicineListdata}");
  }

  @override
  Widget build(BuildContext context) {
	print("[DEBUG] >>> Entering build(context=${context})");
    eShopViewModel = Provider.of<EShopViewModel>(context);
    if(isFirst){
	print("[DEBUG] build(context=${context}): eShopViewModel → ${eShopViewModel}");
      getAllMedicine(context,'','','','');
      getAllMedicineType(context);
      setState(() {
        isFirst = false;
		print("[DEBUG] >>> Entering setState(isFirst=${isFirst})");
      });
    }
	print("[DEBUG] <<< Exiting build(context=${context})");
    return Scaffold(
      key: homePageScaffoldKey,
      appBar: AppBar(
        centerTitle: true,
        backgroundColor: ColorResources.themered,
        elevation: 0,
        title: Text('E-shop',
        style: TextStyle(
          fontSize: 18,
          color: ColorResources.white
        ),),
        actions: [
          Padding(
            padding: const EdgeInsets.all(8.0),
            child: GestureDetector(
              onTap: (){
                if(cartList != null && cartList.length >0) {
                  Navigator.push(context,
                      MaterialPageRoute(builder: (_) => EshopCartScreen()));
                }else{
                  showSnakbar(context, 'Cart is empty');
                }

              },
              child: SizedBox(
                width: 40,
                child: Stack(
                  children: [
                    Container(
                      height: 30,
                      width: 30,
                      decoration: BoxDecoration(
                        color: ColorResources.white,
                        borderRadius: BorderRadius.all(Radius.circular(100)),
                        boxShadow: [
                          BoxShadow(
                            color: ColorResources.lightblack.withOpacity(0.3),
                            spreadRadius: 1,
                            blurRadius: 15,
                            offset: Offset(0, 1), // changes position of shadow
                          ),
                        ],
                      ),
                      child: Center(
                        child: Icon(
                          Icons.add_shopping_cart,
                          color: ColorResources.themered,
                          size: 20,
                        ),
                      ),
                    ),
                    Positioned(
                      right: 0,
                      child:cartList != null  && cartList.length >0? Container(
                        height: 20,
                        width: 20,
                        decoration: BoxDecoration(
                            color: ColorResources.themered,
                            borderRadius: BorderRadius.all(Radius.circular(30))
                        ),
                        child: Center(
                            child: Text('${cartList != null ? cartList.length :0}',
                              style: TextStyle(
                                  color: ColorResources.white
                              ),)),
                      ):Text(''),
                    )
                  ],
                ),
              ),
            ),
          )
        ],
      ),
      body:Stack(
        children: [
          Column(
            children: [
              headerpart(context),
              medicineTitle(context),
              Expanded(child: _medicineList(context))
            ],
          ),
          notFoundWidget(context),
          loading(context),
        ],
      ),
    );
  }

  Widget headerpart(BuildContext context) {
	print("[DEBUG] >>> Entering headerpart(context=${context})");
    return Container(
      width: MediaQuery.of(context).size.width,
      color: ColorResources.themered,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            crossAxisAlignment: CrossAxisAlignment.center,
            children: [
              Padding(
                padding: const EdgeInsets.only(left: 15, bottom: 5),
                child: Text(
                  'Categories',
                  style: TextStyle(
                    color: ColorResources.white,
                    fontSize: 20,
                  ),
                ),
              ),
            ],
          ),
          SizedBox(
            height: 70,
            child: Padding(
              padding: const EdgeInsets.only(left:15.0),
              child: ListView.builder(
                  scrollDirection: Axis.horizontal,
                  itemCount: medicineTypeList != null ? medicineTypeList.length :0,
                  itemBuilder:(context,index){
                    return Padding(
                      padding: const EdgeInsets.all(4.0),
                      child: GestureDetector(
                        onTap: ()=>getAllMedicine(context,'','',medicineTypeList[index].id,''),
                        child: Container(
                          width: 70,
                          child: Center(child: Column(
                            children: [
                              CachedNetworkImage(
                                imageUrl: "http://172.16.61.221:8059${medicineTypeList[index].imageUrl}",
                                height: 24,
                                width: 24,
                                fit: BoxFit.fill,
                                // placeholder: (context, url) => CircularProgressIndicator(),
                                errorWidget: (context, url, error) => Icon(Icons.error),
                              ),
                              Padding(
                                padding: const EdgeInsets.only(top:6.0),
                                child: Text('${medicineTypeList[index].medicinetypename}',
                                style: TextStyle(
                                  fontSize: 14,
                                  color: ColorResources.white

                                ),),
                              ),
                            ],
                          )),
                        ),
                      ),
                    );

              }),
            ),
          ),
          SizedBox(
            height: 15,
          )
        ],
      ),
    );
	print("[DEBUG] <<< Exiting headerpart(context=${context})");
  }

  Widget medicineTitle(BuildContext context) {
	print("[DEBUG] >>> Entering medicineTitle(context=${context})");
	print("[DEBUG] <<< Exiting medicineTitle(context=${context})");
    return Padding(
      padding:
          const EdgeInsets.only(left: 15.0, right: 15, top: 15, bottom: 10),
      child: Align(
        alignment: Alignment.topLeft,
        child: Text(
          'Top medicine',
          style: TextStyle(
            color: ColorResources.lightblack.withOpacity(0.7),
            fontSize: 18,
          ),
        ),
      ),
    );
  }

  void showSnakbar(BuildContext context, String message) {
	print("[DEBUG] >>> Entering showSnakbar(context=${context},message=${message})");
    homePageScaffoldKey.currentState.showSnackBar(new SnackBar(
        backgroundColor: ColorResources.themered,
        content: new Text(
          message,
          style: TextStyle(color: ColorResources.white),
        )));
		print("[DEBUG] <<< Exiting showSnakbar(context=${context},message=${message})");
  }

  Widget _medicineList(BuildContext context) {
	print("[DEBUG] >>> Entering _medicineList(context=${context})");
    return GridView.builder(
        shrinkWrap: true,
        itemCount: medicineListdata != null ? medicineListdata.length:0,
        gridDelegate:
            SliverGridDelegateWithFixedCrossAxisCount(crossAxisCount: 2),
        itemBuilder: (context, index) {
          return Padding(
            padding: const EdgeInsets.all(5.0),
            child: GestureDetector(
              onTap: (){
                Navigator.pushReplacement(
                    context, MaterialPageRoute(builder: (_) => EshopDetailPage(medicineListdata[index])));
              },
              child: Container(
                decoration: BoxDecoration(
                  color: ColorResources.white,
                  borderRadius: BorderRadius.all(Radius.circular(10)),
                  boxShadow: [
                    BoxShadow(
                      color: ColorResources.black.withOpacity(0.2),
                      spreadRadius: 1,
                      blurRadius: 5,
                      offset: Offset(0, 1), // changes position of shadow
                    ),
                  ],
                ),
                child: Stack(
                  children: [
                    ClipRRect(
                      borderRadius: BorderRadius.all(Radius.circular(10)),
                      child: CachedNetworkImage(
                        imageUrl: "http://172.16.61.221:8059${medicineListdata[index].imageUrl}",
                        height: MediaQuery.of(context).size.height,
                        width: MediaQuery.of(context).size.width,
                        fit: BoxFit.fill,
                        // placeholder: (context, url) => CircularProgressIndicator(),
                        errorWidget: (context, url, error) => Icon(Icons.error),
                      ),
                    ),
                    Positioned(
                      bottom: 0,
                      child: Container(
                        width: MediaQuery.of(context).size.width / 2,
                        decoration: BoxDecoration(
                            borderRadius: BorderRadius.only(
                                bottomLeft: Radius.circular(10),
                                bottomRight: Radius.circular(10)),
                            color: ColorResources.white.withOpacity(0.9)),
                        child: Column(
                          children: [
                            Padding(
                              padding: const EdgeInsets.only(top:5.0),
                              child: Text(
                                '${medicineListdata[index].medicinename}',
                                style: TextStyle(
                                    color: ColorResources.black, fontSize: 16,fontWeight: FontWeight.bold),
                              ),
                            ),
                            Text(
                              '${medicineListdata[index].medicinecompany}',
                              style: TextStyle(
                                  color: ColorResources.black, fontSize: 16),
                            ),
                            Text(
                              '${medicineListdata[index].medicinetypename}',
                              style: TextStyle(
                                  color: ColorResources.black, fontSize: 16),
                            ),
                            Divider(
                              thickness: 1,
                              color: ColorResources.black,
                            ),
                            Row(
                              mainAxisAlignment: MainAxisAlignment.spaceBetween,
                              children: [
                                Padding(
                                  padding: const EdgeInsets.only(left: 10,bottom:5.0),
                                  child: Text(
                                    '${medicineListdata[index].uom}',
                                    style: TextStyle(
                                        color: ColorResources.black, fontSize: 16),
                                  ),
                                ),
                                Padding(
                                  padding: const EdgeInsets.only(right:15.0,bottom: 5),
                                  child: Text(
                                    '\$${medicineListdata[index].medicineprice}',
                                    style: TextStyle(
                                        color: ColorResources.black, fontSize: 16),
                                  ),
                                ),
                              ],
                            ),
                          ],
                        ),
                      ),
                    ),
                  ],
                ),
              ),
            ),
          );
        });
		print("[DEBUG] <<< Exiting _medicineList(context=${context})");
  }

  Widget loading(BuildContext context) {
	print("[DEBUG] >>> Entering loading(context=${context})");
    return isLoading
        ? Container(
      width: MediaQuery.of(context).size.width,
      height: MediaQuery.of(context).size.height,
      child: Container(
        color: ColorResources.white.withOpacity(0.3),
        child: Center(
          child: SizedBox(
            width: 120,
            height: 120,
            child: Container(
              decoration: BoxDecoration(
                  color: ColorResources.white,
                  borderRadius: BorderRadius.all(Radius.circular(15)),
                  boxShadow: [
                    BoxShadow(
                      color: ColorResources.lightBlue.withOpacity(0.2),
                      spreadRadius: 1,
                      blurRadius: 15,
                      offset: Offset(0, 1), // changes position of shadow
                    ),
                  ]),
              child: Center(
                child: ClipRRect(
                  borderRadius: BorderRadius.all(Radius.circular(10)),
                  child: Image.asset(
                    'assets/loading.gif',
                    height: 300,
                    width: 300,
                    fit: BoxFit.fill,
                  ),
                ),
              ),
            ),
          ),
        ),
      ),
    )
        : Text('');
  }

  Widget notFoundWidget(BuildContext context) {
	print("[DEBUG] >>> Entering notFoundWidget(context=${context})");
    return notFound
        ? Container(
      width: MediaQuery.of(context).size.width,
      height: MediaQuery.of(context).size.height,
      child: Container(
        child: Center(
          child: SizedBox(
            width: 120,
            height: 120,
            child: Container(
              child: Center(
                child: Image.asset(
                  'assets/not_found.png',
                  height: 300,
                  width: 300,
                  fit: BoxFit.fill,
                ),
              ),
            ),
          ),
        ),
      ),
    )
        : Text('');
  }

  void getAllMedicine(BuildContext context,String medicineId, String medCompany,
      String medType, String productCategoryId)async {
    setState(() {
      isLoading = true;
    });

    List<Medicine> medicines = await eShopViewModel.getAllMedicine(medicineId,medCompany,medType,productCategoryId);

    if(medicines != null){
      medicineListdata.clear();
      if(medicines.length >0) {
        medicineListdata.clear();
        setState(() {
          isLoading = false;
          notFound =false;
		print("[DEBUG] >>> Entering setState(isLoading=${isLoading})");
        });
        medicines.forEach((medicine) {
          setState(() {
            medicineListdata.add(medicine);
			print("[DEBUG] >>> Entering setState()");
          });
        });
      }else{
        setState(() {
          isLoading = false;
          notFound = true;
        });
      }
    }


  }

  void getAllMedicineType(BuildContext context) async{
	print("[DEBUG] >>> Entering getAllMedicineType(context=${context})");
    List<MedicineType> medicineTypes = await eShopViewModel.getAllMedicineType();

	print("[DEBUG] getAllMedicineType(context=${context}): medicineTypes → ${medicineTypes}");
    if(medicineTypes != null){
	print("[DEBUG] <<< Exiting getAllMedicineType(context=${context})");
      medicineTypeList.clear();
      setState(() {
        isLoading = false;
      });
      medicineTypes.forEach((type) {
        setState(() {
          medicineTypeList.add(type);
        });

      });
    }
  }
  void getCartProduct(BuildContext context) async{
	print("[DEBUG] >>> Entering getCartProduct(context=${context})");
    List<Cart> carts = await eShopViewModel.getCart(userId);

	print("[DEBUG] getCartProduct(context=${context}): carts → ${carts}");
    if(carts != null){

      cartList.clear();
	print("[DEBUG] <<< Exiting getCartProduct(context=${context})");
      carts.forEach((cart) {
        setState(() {
          cartList.add(cart);
        });
      });
    }

  }
  void getCustomerInfo(BuildContext context) async {
	print("[DEBUG] >>> Entering getCustomerInfo(context=${context})");
    SharedPreferences customerInfo = await SharedPreferences.getInstance();
    userId = customerInfo.getString('id');
    if(userId != null){
	print("[DEBUG] getCustomerInfo(context=${context}): userId → ${userId}");
	print("[DEBUG] getCustomerInfo(context=${context}): customerInfo → ${customerInfo}");
      getCartProduct(context);
	print("[DEBUG] <<< Exiting getCustomerInfo(context=${context})");
    }

  }

}
