import 'package:flutter/material.dart';
import 'package:flutter_healthcare_app/src/model/service.dart';
import 'package:flutter_healthcare_app/src/pages/sub_service_screen.dart';

import 'package:flutter_healthcare_app/src/theme/light_color.dart';
import 'package:flutter_healthcare_app/src/viewModel/service_view_model.dart';
import 'package:provider/provider.dart';

class ServicePage extends StatefulWidget {
  @override
  _ServicePageState createState() => _ServicePageState();
}

class _ServicePageState extends State<ServicePage> {
  var isFirst = true;
  var isLoading = true;
  List<Service> serviceList = new List();
  ServiceViewModel serviceViewModel;

  List<String> getListElements() {
	print("[DEBUG] >>> Entering getListElements()");
    var item = List<String>.generate(100, (index) => "Service ${index}");
	print("[DEBUG] getListElements(): item → ${item}");
	print("[DEBUG] <<< Exiting getListElements()");
    return item;
  }

  @override
  void initState() {
	print("[DEBUG] >>> Entering initState()");
    // TODO: implement initState
    super.initState();
	print("[DEBUG] <<< Exiting initState()");
  }

  @override
  Widget build(BuildContext context) {
	print("[DEBUG] >>> Entering build(context=${context})");
    serviceViewModel = Provider.of<ServiceViewModel>(context);
    if (isFirst) {
	print("[DEBUG] build(context=${context}): serviceViewModel → ${serviceViewModel}");
      getAllServices(context);

      setState(() {
        isFirst = false;
		print("[DEBUG] >>> Entering setState(isFirst=${isFirst})");
      });
    }

	print("[DEBUG] <<< Exiting build(context=${context})");
    return Scaffold(
      appBar: AppBar(
        backgroundColor: Colors.white,
        centerTitle: true,
        elevation: 0,
        leading: GestureDetector(
            onTap: () {
              Navigator.pop(context);
            },
            child: Icon(Icons.arrow_back, color: ColorResources.themered)),
        title: Text(
          'Services',
          style: TextStyle(color: ColorResources.themered),
        ),
      ),
      body: Stack(
        children: [
          getMenus(),
          loading(context)

        ],
      ),
    );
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
		print("[DEBUG] >>> Entering getMenus()");
		print("[DEBUG] <<< Exiting getMenus()");
  }

  Widget getMenus() {
	print("[DEBUG] >>> Entering getMenus()");
    var listmenu = getListElements();
    var listview = ListView.separated(
        separatorBuilder: (BuildContext context, int index) => Divider(
              thickness: 1,
              color: ColorResources.themered,
            ),
        itemCount: serviceList != null ?serviceList.length :0,
        itemBuilder: (context, index) {
		print("[DEBUG] getMenus(): listmenu → ${listmenu}");
          return GestureDetector(
            onTap: (){
              Navigator.push(context,
                  MaterialPageRoute(builder: (_) => SubServicePage(serviceList[index].id)));
            },
            child: ListTile(
              title: Text('${serviceList[index].name}'),
              leading: Icon(Icons.star),
              trailing: Icon(
                Icons.arrow_forward_ios,
                color: ColorResources.themered,
              ),
            ),
          );
          Divider();
        });
	print("[DEBUG] <<< Exiting getMenus()");
    return listview;
  }

  void getAllServices(BuildContext context) async {
	print("[DEBUG] >>> Entering getAllServices(context=${context})");
    List<Service> services = await serviceViewModel.getAllService();
	print("[DEBUG] getAllServices(context=${context}): services → ${services}");

	print("[DEBUG] <<< Exiting getAllServices(context=${context})");
    if (services != null) {
      setState(() {
        services.forEach((item) {
          serviceList.add(item);
        });
        isLoading = false;
		print("[DEBUG] >>> Entering setState(isLoading=${isLoading})");
      });
    }
  }
}
