import 'dart:convert';
import 'package:http/http.dart' as http;
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:punnyam/common/Helper/helper.dart';
import 'package:punnyam/models/counterylist_model.dart';
import 'package:punnyam/models/getprofile_datamodel.dart';
import 'package:punnyam/models/postal_chargemodel.dart';
import 'package:punnyam/models/quickbill_datamodel.dart';
import 'package:punnyam/models/razorpay_datamodel.dart';
import 'package:punnyam/models/showaddresmodel.dart';
import 'package:punnyam/models/version_datamodel.dart';
import 'package:punnyam/screens/home/home.dart';
import 'package:punnyam/screens/home/mybookings.dart';
import 'package:punnyam/services/provider_helper_class.dart';

import 'billing_provider.dart';

class HomeProvider extends ChangeNotifier with ProviderHelperClass {
  List<Item> data = [];
  Showaddresmodel? showAddress;
  Razorpayorderiddatamodel? orderid;
  VersionDataModel? versiondata;
  LoaderState sampleLoaderState = LoaderState.loaded;

  void updatesampleLoaderState(LoaderState state) {
    sampleLoaderState = state;
    notifyListeners();
  }

  Future<void> getversion() async {
    debugPrint("========== GET VERSION API CALLED ==========");

    updatesampleLoaderState(LoaderState.loading);
    debugPrint("Loader State → LOADING");

    try {
      bool isInternet = await Helper.isInternetAvailable();
      debugPrint("Internet Available: $isInternet");

      if (!isInternet) {
        Helper.showToast("No Internet Connection");
        debugPrint("❌ No internet connection");
        updatesampleLoaderState(LoaderState.error);
        return;
      }

      debugPrint("Calling version API...");

      var res = await serviceConfig.getversion();

      debugPrint("Raw API Response: $res");

      if (res.isError) {
        debugPrint("❌ VERSION API ERROR:");
        debugPrint("Error Details: ${res.asError?.error}");

        Helper.showToast("Failed to fetch version info");
        updatesampleLoaderState(LoaderState.error);
        return;
      }

      // ✅ Success Case
      versiondata = res.asValue?.value;

      debugPrint("✅ VERSION API SUCCESS");
      debugPrint("Full Version Data: $versiondata");

      if (versiondata == null) {
        debugPrint("⚠️ Version data is NULL");
        updatesampleLoaderState(LoaderState.error);
        return;
      }

      debugPrint("Android Version from API: ${versiondata?.androidVersion}");
      debugPrint("iOS Version from API: ${versiondata?.iosVersion}");

      updatesampleLoaderState(LoaderState.loaded);
      debugPrint("Loader State → LOADED");
    } catch (e, stackTrace) {
      debugPrint("🔥 EXCEPTION IN getversion()");
      debugPrint("Exception: $e");
      debugPrint("StackTrace: $stackTrace");

      updatesampleLoaderState(LoaderState.error);
    }

    debugPrint("========== GET VERSION API FINISHED ==========");
  }

  Future<void> razorpayorderid({String? amt, required String? payment}) async {
    try {
      const url = 'https://api.razorpay.com/v1/orders';
      const String username = 'rzp_live_NGgmtciA7z56d4';
      const String password = 'V2IOOzpVOnQSYIsiPSWgFD1p';
      String basicAuth =
          'Basic ${base64Encode(utf8.encode('$username:$password'))}';
      final response = await http.post(Uri.parse(url),
          headers: {'Authorization': basicAuth},
          body: json.encode({
            "amount": double.parse(amt.toString()),
            "currency": "INR",
            "notes": {"notes_key_1": payment}
          }));
      if (response.statusCode == 200) {
        final data = jsonDecode(response.body);
        orderid = Razorpayorderiddatamodel.fromJson(data);
      } else {
        // If the server did not return a 200 OK response,
        // then throw an exception.
      }
    } catch (e) {
      return;
    }
  }

  addtolist(
      {int? id, int? qty, String? name, String? rs, String? basefare}) async {
    final newItem =
        Item(id: id!, name: name!, qty: qty!, rs: rs!, basefare: basefare!);

    // Add the new item to the list
    data.add(newItem);
    getTotalAmount();
    notifyListeners();
    int? len = data.length;
    for (int i = 0; i < len; i++) {}
  }

  updateQtyamt({int? id}) async {
    int index = data.indexWhere((item) => item.id == id);
    data[index].qty = data[index].qty + 1;
    double base = double.parse(data[index].basefare);
    double rs = base * data[index].qty;
    data[index].rs = rs.toString();
    getTotalAmount();
    notifyListeners();
    int? len = data.length;
    for (int i = 0; i < len; i++) {}
  }

  removelist({int? id}) async {
    int index = data.indexWhere((item) => item.id == id);
    data.removeAt(index);
    getTotalAmount();
    notifyListeners();
    int? len = data.length;
    for (int i = 0; i < len; i++) {}
  }

  double getTotalAmount() {
    double totalAmount = 0;
    for (var item in data) {
      totalAmount += double.parse(item.rs);
    }
    return totalAmount;
  }

  removeQtyamt({int? id}) async {
    int index = data.indexWhere((item) => item.id == id);
    if (data[index].qty <= 1) {
      data.removeAt(index);
    } else {
      data[index].qty = data[index].qty - 1;
      double base = double.parse(data[index].basefare);
      double rs = base * data[index].qty;
      data[index].rs = rs.toString();

      int? len = data.length;
      for (int i = 0; i < len; i++) {}
    }
    getTotalAmount();
    notifyListeners();
  }

  ProfileDatamodel? profile;
  Postalchargesmodel? postalcharges;
  QuickbillDatamodel? quickbills;
  Counterymodel? counterylist;
  List<String> counterName = [];
  List<String> counterId = [];
// vadakkunnathanpos@temple.com

  // Future<void> getCounter() async {
  //   clearCounters();
  //   updateLoadState(LoaderState.loading);
  //   try {
  //     var res = await serviceConfig.getCounters();
  //     if (res.isValue) {
  //       CounterModel? counters = res.asValue!.value;
  //       if (counters?.data != null) {
  //         data = counters?.data;

  //         data?.forEach(
  //           (element) {
  //             counterName.add(element.name ?? "");
  //             counterId.add('${element.id}');
  //           },
  //         );
  //         log(counterName.toString());
  //         log(counterId.toString());
  //         notifyListeners();
  //       }
  //       updateLoadState(LoaderState.loaded);
  //     } else {
  //       updateLoadState(LoaderState.loaded);
  //     }
  //   } catch (e) {
  //     debugPrint('exception in counters: $e');
  //     updateLoadState(LoaderState.loaded);
  //   }
  // }
  Future<void> getprofile() async {
    updateLoadState(LoaderState.loading);
    try {
      var res = await serviceConfig.getprofile();
      if (res.isValue) {
        profile = res.asValue!.value;
        notifyListeners();
        updateLoadState(LoaderState.loaded);
      } else {
        updateLoadState(LoaderState.loaded);
      }
    } catch (e) {
      debugPrint('exception in getprofile: $e');
      updateLoadState(LoaderState.loaded);
    }
  }
   Future<void> getPostalCharges() async {
    updateLoadState(LoaderState.loading);
    try {
      var res = await serviceConfig.getPostalCharges();
      if (res.isValue) {
        postalcharges = res.asValue!.value;
        notifyListeners();
        updateLoadState(LoaderState.loaded);
      } else {
        updateLoadState(LoaderState.loaded);
      }
    } catch (e) {
      debugPrint('exception in postalcharges: $e');
      updateLoadState(LoaderState.loaded);
    }
  }

  Future<void> getquickbill() async {
    updateLoadState(LoaderState.loading);
    try {
      var res = await serviceConfig.getquickbill();
      if (res.isValue) {
        quickbills = res.asValue!.value;
        notifyListeners();
        updateLoadState(LoaderState.loaded);
      } else {
        updateLoadState(LoaderState.loaded);
      }
    } catch (e) {
      debugPrint('exception in quickbills: $e');
      updateLoadState(LoaderState.loaded);
    }
  }
  Future<void> getcounterylist() async {
    updateLoadState(LoaderState.loading);
    try {
      var res = await serviceConfig.getcounterylist();
      if (res.isValue) {
        counterylist = res.asValue!.value;
        notifyListeners();
        updateLoadState(LoaderState.loaded);
      } else {
        updateLoadState(LoaderState.loaded);
      }
    } catch (e) {
      debugPrint('exception in counterylist: $e');
      updateLoadState(LoaderState.loaded);
    }
  }
  Future<void> getShowAddress() async {
    updateLoadState(LoaderState.loading);
    try {
      var res = await serviceConfig.getShowAddress();
      if (res.isValue) {
        showAddress = res.asValue!.value;
        notifyListeners();
        updateLoadState(LoaderState.loaded);
      } else {
        updateLoadState(LoaderState.loaded);
      }
    } catch (e) {
      debugPrint('exception in showAddress: $e');
      updateLoadState(LoaderState.loaded);
    }
  }

  Future<void> updateprofile(
      {String? name,
      String? house,
      String? street,
      String? post,
      String? district,
      String? pincode,
      String? email,
      String? state}) async {
    updateLoadState(LoaderState.loading);

    try {
      profile = null;
      var res = await serviceConfig.updateprofile(
          district: district,
          email: email,
          house: house,
          name: name,
          pincode: pincode,
          post: post,
          state: state,
          street: street);
      if (res.isValue) {
        profile = res.asValue!.value;
        notifyListeners();
        updateLoadState(LoaderState.loaded);
      } else {
        updateLoadState(LoaderState.loaded);
      }
    } catch (e) {
      debugPrint('exception in update profile: $e');
      updateLoadState(LoaderState.loaded);
    }
  }

  navigationSwitch(
    BuildContext context,
    int index,
  ) {
    switch (index) {
      case 0:
        Navigator.push(
            context,
            MaterialPageRoute(
              builder: (context) => const Home(),
            )).then((value) {
          // ignore: use_build_context_synchronously
          context.read<BillingProvider>()
            ..clearValues()
            ..clearPaymentValues()
            ..poojaDetailsList.clear();
        });
        break;
      // case 1:
      //   Navigator.push(
      //       context,
      //       MaterialPageRoute(
      //         builder: (context) => const DailyReport(),
      //       ));
      //   break;
      case 1:
        Navigator.push(
            context,
            MaterialPageRoute(
              builder: (context) => const Mybookings(),
            ));
        break;
      // case 2:
      //   Navigator.push(
      //       context,
      //       MaterialPageRoute(
      //         builder: (context) => const PoojaListTable(),
      //       ));
      //   break;
      // case 3:
      //   Navigator.push(
      //       context,
      //       MaterialPageRoute(
      //         builder: (context) => const CounterSummaryTable(),
      //       ));
      //   break;
    }
  }

  @override
  void updateLoadState(LoaderState state) {
    loaderState = state;
    notifyListeners();
  }
}

class Item {
  int id;
  String name;
  int qty;
  String rs;
  final String basefare;

  Item(
      {required this.id,
      required this.name,
      required this.basefare,
      required this.qty,
      required this.rs});
}
