import 'dart:convert';

import 'package:flutter/material.dart';
import 'package:intl/intl.dart';
import 'package:punnyam/models/activebooking_datamodel.dart';
import 'package:punnyam/models/dieties_response_model.dart';
import 'package:punnyam/models/payment_mode_response.dart';
import 'package:punnyam/models/pooja_response_model.dart';
import 'package:punnyam/models/prevactivebooking_datamodel.dart';
import 'package:punnyam/models/save_bill_body.dart';
import 'package:punnyam/models/save_bill_response.dart';
import 'package:punnyam/models/savequickbillresponse_datamodel.dart';
import 'package:punnyam/models/special_star_response.dart';
import 'package:punnyam/models/starts_response_model.dart';
import 'package:punnyam/screens/billing/preview_bill.dart';
import 'package:punnyam/services/network/app_config.dart';
import 'package:punnyam/services/network/helpers.dart';
import 'package:punnyam/services/provider_helper_class.dart';
import 'package:punnyam/services/validation_helper.dart';
import '../models/preview_bill_response.dart';
import '../screens/billing/widgets/preview_bill_btn.dart';
import 'package:punnyam/models/showaddresmodel.dart' as address_model;
import 'package:punnyam/models/postal_chargemodel.dart' as postal_model;
import 'package:punnyam/models/counterylist_model.dart' as country_model;

class BillingProvider extends ChangeNotifier with ProviderHelperClass {
// printer
  String printerErrorMessage = '';
  int? sunmiPrinter;
  bool isConnected = false;
  static bool ratefield = false;
// print close

  DeitiesResponse? deitiesResponse;

  List<DeitiesData> deitiesList = [];
  List<DeitiesData> allDeitiesList = [];
  StarsResponse? starsResponse;
  List<StartsData> starsList = [];
  List<StartsData> allStarsList = [];
  PoojaResponse? poojaResponse;
  List<PoojaDetails> poojaDetailsList = [];
  List<PoojaData> poojaDataList = [];
  List<PoojaData> allPoojaDataList = [];
  SaveBillResponse? saveBillResponse;
  SpecialStarResponse? specialStarResponse;
  List<SpecialStar> specialStarList = [];
  List<SpecialStar> allSpecialStarList = [];
  PaymentModeResponse? paymentModeResponse;
  List<PaymentModeDataList> paymentModeDataList = [];
  // List paymentModeDataList = ["COD", "Payment Gatewaty"];
  List<String> scheduleTypesList = const [
    "Daily",
    "Weekly",
    "Monthly",
    "Other"
  ];

  List<String> prasadamList = const [
    "Yes",
    "No",
  ];

  List<String> weekDayList = const [
    "Monday",
    "Tuesday",
    "Wednesday",
    "Thursday",
    "Friday",
    "Saturday",
    "Sunday"
  ];

  List<PoojaPersons> person = [];
  Temple? temple;
  Summary? summary;

  String deityId = '1';

  String poojaId = '';
  String? scheduleTypes;
  String starId = '';
  String starId1 = '';
  int? specialStarId;
  String? fromDate;
  String? date;
  String? scheduledType;
  String? weekDays;
  String? poojaName;
  String? deityname;
  String? starName = '';
  String? starName1 = '';
  String? specialStarName;
  String? nameErrorMessage;
  String? qtyErrorMessage;
  String? rateErrorMessage;
  String? paidAmountErrorMessage;
  String? totalRateErrorMessage;
  String? mobileErrorMessage;
  String? errorMessage;
  String? paymentMode;

  int? numberOfDays;
  int? numberOfMonths;
  int? numberOfWeeks;
  int? paymentModeId;
  int currentDropDownIndex = -1;
  double? poojaRate;
  double paidAmount = 0;
  double billAmount = 0;
  String? transid;
  SavequickbillDatamodel? savequickbills;
  bool isBillingFormValidated = false;
  bool isPreviewBillingFormValidated = false;
  bool? isPrasadhamIncluded;
  bool isDeityUpdated = false;
  bool isScheduled = false;
  bool isSearching = false;
  static bool address = false;

  TextEditingController mobileNumberController = TextEditingController();
  TextEditingController noOfMonthsController = TextEditingController();
  TextEditingController paidAmountController = TextEditingController();
  TextEditingController noOfWeeksController = TextEditingController();
  TextEditingController totalRateController = TextEditingController();
  TextEditingController noOfDaysController = TextEditingController();
  TextEditingController nameController = TextEditingController();
  TextEditingController nameController2 = TextEditingController();
  TextEditingController addressController = TextEditingController();
  TextEditingController rateController = TextEditingController();
  TextEditingController qtyController = TextEditingController();
  TextEditingController houseController = TextEditingController();
  TextEditingController streetController = TextEditingController();
  TextEditingController postController = TextEditingController();
  TextEditingController districtController = TextEditingController();
  TextEditingController stateController = TextEditingController();
  TextEditingController pincodeController = TextEditingController();
  bool isEditingAddress = false;
  address_model.Showaddresmodel? showAddress;
  int? poojacountrow;
  List<PoojaDetails> previewDetailsList = [];
  TextEditingController postalCountController =
      TextEditingController(text: '1');
  PreviewBillResponse? previewBillResponse;
  ActivebookingDatamodel? activebookings;
  PrevbookingDatamodel? prevbookings;
  double totalAmount = 0;
  postal_model.Postalchargesmodel? postalChargesResponse;
  country_model.Counterymodel? countriesResponse;
  String? selectedCountry;
  postal_model.Datum? selectedPostalType;
  getInitialDataList() async {
    await getDeities();
    await getStars();
    getSpecialStars();
    await getPoojas();
    updateFromDate(
      DateFormat('y-MM-dd').format(DateTime.now().add(const Duration(days: 2))),
    );
    mobileNumberController.text = AppConfig.customerNumber ?? '';
    nameController.text = AppConfig.customerName ?? '';
    await updateBillingFormState();
  }

  Future<void> getPaymentModes(BuildContext context,
      {Function? onFailure}) async {
    updateLoadState(LoaderState.loading);
    try {
      var res = await serviceConfig.getPaymentModes();
      if (res.isValue) {
        paymentModeResponse = res.asValue!.value;
        updatePaymentModeList(paymentModeResponse);
      } else {
        updateLoadState(LoaderState.loaded);
        if (onFailure != null) onFailure();
      }
    } catch (e) {
      debugPrint('exception in deities: $e');
      updateLoadState(LoaderState.loaded);
    }
    notifyListeners();
  }

  Future<void> getactivebookings(BuildContext context,
      {Function? onFailure}) async {
    updateLoadState(LoaderState.loading);
    try {
      var res = await serviceConfig.getactivebookings();
      if (res.isValue) {
        activebookings = res.asValue!.value;
      } else {
        updateLoadState(LoaderState.loaded);
        if (onFailure != null) onFailure();
      }
    } catch (e) {
      debugPrint('exception in active bookings: $e');
      updateLoadState(LoaderState.loaded);
    }
    notifyListeners();
  }

  Future<void> getprevbookings(BuildContext context,
      {Function? onFailure}) async {
    updateLoadState(LoaderState.loading);
    try {
      var res = await serviceConfig.getprevbookings();
      if (res.isValue) {
        prevbookings = res.asValue!.value;
      } else {
        updateLoadState(LoaderState.loaded);
        if (onFailure != null) onFailure();
      }
    } catch (e) {
      debugPrint('exception in deities: $e');
      updateLoadState(LoaderState.loaded);
    }
    notifyListeners();
  }

  Future<void> getPreviewBill(BuildContext context,
      {Function? onSuccess, Function? onFailure}) async {
    updateLoadState(LoaderState.loading);
    SaveBillBody previewBillBody = SaveBillBody(
      // counterId: int.parse(AppConfig.counterID ?? '0'),

      customerId: AppConfig.id ?? 0,
      poojaDetails: poojaDetailsList,
    );
    debugPrint('preview body: ${jsonEncode(previewBillBody.toJson())}');
    try {
      var res = await serviceConfig.getPreviewBill(previewBillBody);
      if (res.isValue) {
        previewBillResponse = res.asValue!.value;
        updatePoojaDetailsLength(previewBillResponse);
        if (onSuccess != null) onSuccess();
      } else {
        if (onFailure != null) onFailure();
        updateLoadState(LoaderState.loaded);
      }
    } catch (e) {
      debugPrint('exception in preview bill: $e');
      updateLoadState(LoaderState.loaded);
    }
    notifyListeners();
  }

  updatePoojaDetailsLength(PreviewBillResponse? previewBillResponse) {
    poojaDetailsList.clear();
    previewDetailsList = previewBillResponse?.data?.poojaDetails ?? [];
    poojaDetailsList = [...previewDetailsList];

    updatePreviewRate();
    if (previewDetailsList.isNotEmpty) {
      updateLoadState(LoaderState.loaded);
    } else {
      updateLoadState(LoaderState.noData);
    }
    notifyListeners();
  }

  removeFromPoojaList(int index, {Function? onSuccess}) {
    previewDetailsList.removeAt(index);

    if (previewDetailsList.isEmpty) {
      updateLoadState(LoaderState.noData);
    } else {
      updatePreviewRate();
    }
    if (onSuccess != null) onSuccess();
    notifyListeners();
  }

  updatePreviewRate() {
    totalAmount = 0;
    if (previewDetailsList.isNotEmpty) {
      for (var element in previewDetailsList) {
        totalAmount = totalAmount + element.rate;
      }
    }

    int postalCount = int.tryParse(postalCountController.text.trim()) ?? 1;
    if (prasadam && selectedPostalType != null) {
      totalAmount = totalAmount + (selectedPostalType!.charge * postalCount);
    }

    totalRateController.text = totalAmount.toStringAsFixed(0);

    paidAmountController.text = totalAmount.toStringAsFixed(0);
    notifyListeners();
  }

  Future<void> saveBill(
      {Function? onSuccess,
      Function? onFailure,
      String? paymentid,
      bool enableLoaderState = false,
      String? orderid}) async {
    if (enableLoaderState) updateBtnLoader(true);
    if (!enableLoaderState) updateLoadState(LoaderState.loading);
    SaveBillBody saveBillBody = SaveBillBody(
        paymentid: paymentid ?? "",
        // orderid: orderid,
        billAmount: double.parse(totalRateController.text.trim()),
        // counterId: int.parse(AppConfig.counterID ?? '0'),
        customerId: AppConfig.id ?? 1,
        paidAmount: double.parse(paidAmountController.text.trim()),
        paymentMode: 6 ?? 0,
        postalcount: int.tryParse(postalCountController.text.trim()) ?? 0,
        // transactionid: transid == null || transid == '' ? null : transid,
        poojaDetails: previewBillResponse?.data?.poojaDetails);
    try {
      var res = await serviceConfig.saveBill(saveBillBody);
      if (res.isValue) {
        saveBillResponse = res.asValue!.value;

        List<Details> details = saveBillResponse?.details ?? [];
        person.clear();
        for (int i = 0; i < details.length; i++) {
          person.add(PoojaPersons(
              id: (i + 1).toString(),
              date: details[i].date.toString(),
              dietyName: details[i].deity.toString(),
              name: details[i].name ?? 'Customer'.toString(),
              address: details[i].address ?? ''.toString(),
              poojaName: details[i].pooja.toString(),
              rate: "${details[i].qty}/${details[i].rate}",
              star: details[i].star.toString()));
        }

        if (onSuccess != null) onSuccess();
        if (enableLoaderState) updateBtnLoader(false);
        if (!enableLoaderState) updateLoadState(LoaderState.loaded);
      } else {
        errorMessage = 'Oops...! Something went wrong';
        if (onFailure != null) onFailure();
        if (enableLoaderState) updateBtnLoader(false);
        if (!enableLoaderState) updateLoadState(LoaderState.loaded);
      }
    } catch (e) {
      debugPrint('exception in save bill: $e');
      if (enableLoaderState) updateBtnLoader(false);
      if (!enableLoaderState) updateLoadState(LoaderState.loaded);
      Helpers.successToast('Internal Server Error...');
    }
  }

  Future<void> savequickbill(
      {Function? onSuccess,
      Function? onFailure,
      bool enableLoaderState = false,
      int? modeid,
      String? amt,
      List? poojalist}) async {
    if (enableLoaderState) updateBtnLoader(true);
    if (!enableLoaderState) updateLoadState(LoaderState.loading);

    try {
      var res = await serviceConfig.savequickbill(
          amt: amt, modeid: modeid, poojalist: poojalist);
      if (res.isValue) {
        savequickbills = res.asValue!.value;

        if (onSuccess != null) onSuccess();
        if (enableLoaderState) updateBtnLoader(false);
        if (!enableLoaderState) updateLoadState(LoaderState.loaded);
      } else {
        errorMessage = 'Oops...! Something went wrong';
        if (onFailure != null) onFailure();
        if (enableLoaderState) updateBtnLoader(false);
        if (!enableLoaderState) updateLoadState(LoaderState.loaded);
      }
    } catch (e) {
      debugPrint('exception in save quick bill: $e');
      if (enableLoaderState) updateBtnLoader(false);
      if (!enableLoaderState) updateLoadState(LoaderState.loaded);
      Helpers.successToast('Internal Server Error...');
    }
    updateStarId('');
  }

  Future<void> getDeities() async {
    updateLoadState(LoaderState.loading);
    try {
      var res = await serviceConfig.getDeities();
      if (res.isValue) {
        deitiesResponse = res.asValue!.value;
        if (deitiesResponse != null) {
          updateDeitiesList(deitiesResponse);
        }
      } else {
        updateLoadState(LoaderState.loaded);
      }
    } catch (e) {
      debugPrint('exception in deities: $e');
      updateLoadState(LoaderState.loaded);
    }
  }

  Future<void> getStars() async {
    try {
      var res = await serviceConfig.getStarts();
      if (res.isValue) {
        starsResponse = res.asValue!.value;
        if (starsResponse != null) {
          updateStarsList(starsResponse);
        }
      } else {
        updateLoadState(LoaderState.loaded);
      }
    } catch (e) {
      debugPrint('exception in stars: $e');
      updateLoadState(LoaderState.loaded);
    }
  }

  Future<void> getSpecialStars() async {
    try {
      var res = await serviceConfig.getSpecialStars();
      if (res.isValue) {
        specialStarResponse = res.asValue!.value;
        if (specialStarResponse != null) {
          updateSpecialStarsList(specialStarResponse);
        } else {
          updateLoadState(LoaderState.loaded);
        }
      }
    } catch (e) {
      debugPrint('exception in special stars: $e');
      updateLoadState(LoaderState.loaded);
    }
  }

  Future<void> getShowAddress() async {
    updateLoadState(LoaderState.loading);

    // Call getShowAddress
    try {
      debugPrint('Calling getShowAddress API...');
      var res = await serviceConfig.getShowAddress();
      if (res.isValue) {
        showAddress = res.asValue!.value;
        debugPrint('getShowAddress success: ${showAddress?.status}');
        if (showAddress != null && showAddress!.status) {
          populateAddressControllers(showAddress!.data);
          isEditingAddress = false;
        } else {
          debugPrint('getShowAddress returned status false or null');
          isEditingAddress = true; // Default to editing if no address
        }
      } else {
        debugPrint('getShowAddress returned error result');
        isEditingAddress = true;
      }
    } catch (e) {
      debugPrint('exception in getShowAddress fetch: $e');
      isEditingAddress = true; // Fallback to manual entry on error
    }

    // Call getPostalCharges independently
    await getPostalCharges();

    // Call getCountries independently
    await getCountries();

    updateLoadState(LoaderState.loaded);
    notifyListeners();
  }

  void populateAddressControllers(address_model.Data addressData) {
    houseController.text = addressData.house;
    streetController.text = addressData.street;
    postController.text = addressData.post;
    districtController.text = addressData.district;
    stateController.text = addressData.state;
    pincodeController.text = addressData.pincode;
    updateAddressFromControllers();
  }

  void updateAddressFromControllers() {
    addressController.text = [
      houseController.text,
      streetController.text,
      postController.text,
      districtController.text,
      stateController.text,
      pincodeController.text,
      selectedCountry ?? '',
      mobileNumberController.text
    ].where((e) => e.isNotEmpty).join(', ');
    notifyListeners();
  }

  void toggleEditingAddress(bool value) {
    isEditingAddress = value;
    notifyListeners();
  }

  Future<void> getPostalCharges() async {
    try {
      debugPrint('Fetching postal charges...');
      var res = await serviceConfig.getPostalCharges();
      if (res.isValue) {
        postalChargesResponse = res.asValue!.value;
        debugPrint(
            'Postal charges fetched successfully: ${postalChargesResponse?.data.length} items');
        if (postalChargesResponse != null &&
            postalChargesResponse!.data.isNotEmpty) {
          selectedPostalType = postalChargesResponse!.data[0];
          debugPrint('Default postal type set to: ${selectedPostalType?.name}');
        }
      } else {
        debugPrint('Failed to fetch postal charges');
      }
    } catch (e) {
      debugPrint('exception in getPostalCharges: $e');
    }
    notifyListeners();
  }

  Future<void> getCountries() async {
    try {
      debugPrint('Fetching countries...');
      var res = await serviceConfig.getcounterylist();
      if (res.isValue) {
        countriesResponse = res.asValue!.value;
        debugPrint(
            'Countries fetched successfully: ${countriesResponse?.data.length} items');
        if (countriesResponse != null && countriesResponse!.data.isNotEmpty) {
          selectedCountry = "India"; // Default
          debugPrint('Default country set to: $selectedCountry');
        }
      } else {
        debugPrint('Failed to fetch countries');
      }
    } catch (e) {
      debugPrint('exception in getCountries: $e');
    }
    notifyListeners();
  }

  void updateSelectedCountry(String? country) {
    selectedCountry = country;
    if (country != null && country.toLowerCase() != 'india') {
      if (postalChargesResponse != null) {
        var airmail = postalChargesResponse!.data
            .where((e) => e.name.toLowerCase().contains('airmail'))
            .toList();
        if (airmail.isNotEmpty) {
          selectedPostalType = airmail.first;
        }
      }
    } else {
      if (postalChargesResponse != null &&
          postalChargesResponse!.data.isNotEmpty) {
        var inIndia = postalChargesResponse!.data
            .where((e) =>
                e.name.toLowerCase().contains('normal') ||
                e.name.toLowerCase().contains('speed'))
            .toList();
        if (inIndia.isNotEmpty) {
          selectedPostalType = inIndia.first;
        } else {
          selectedPostalType = postalChargesResponse!.data.first;
        }
      }
    }
    updatePreviewRate();
    updateAddressFromControllers();
    notifyListeners();
  }

  void updateSelectedPostalType(postal_model.Datum? type) {
    selectedPostalType = type;
    updatePreviewRate();
    notifyListeners();
  }

  Future<void> getPoojas({bool isEnableBtnLoader = false}) async {
    if (isEnableBtnLoader) updateBtnLoader(true);
    try {
      var res = await serviceConfig.getPoojas(deityId);
      if (res.isValue) {
        poojaResponse = res.asValue!.value;
        if (poojaResponse != null) {
          updatePoojasList(poojaResponse);
        }
        updateBtnLoader(false);
        updateLoadState(LoaderState.loaded);
      } else {
        updateBtnLoader(false);
        updateLoadState(LoaderState.loaded);
      }
    } catch (e) {
      debugPrint('exception in poojas: $e');
      updateLoadState(LoaderState.loaded);
    }
  }

  updateDeitiesList(DeitiesResponse? deitiesResponse) {
    deitiesList = deitiesResponse?.data ?? [];
    allDeitiesList = deitiesResponse?.data ?? [];
    notifyListeners();
  }

  searchDeity(String value) {
    isSearching = true;

    deitiesList = allDeitiesList
        .where((element) =>
            (element.name ?? '').toLowerCase().contains(value.toLowerCase()))
        .toList();

    isSearching = false;
    debugPrint('length ${deitiesList.length}');
    notifyListeners();
  }

  updateStarsList(StarsResponse? starsResponse) {
    starsList = starsResponse?.data ?? [];
    allStarsList = starsList;
    notifyListeners();
  }

  searchStar(String value) {
    starsList = allStarsList
        .where((element) =>
            (element.nameEng ?? '').toLowerCase().contains(value.toLowerCase()))
        .toList();

    notifyListeners();
  }

  updateSpecialStarsList(SpecialStarResponse? specialStarResponse) {
    specialStarList = specialStarResponse?.data ?? [];
    allSpecialStarList = specialStarList;
    notifyListeners();
  }

  searchSpecialStar(String value) {
    specialStarList = allSpecialStarList
        .where((element) => (element.otherDetail ?? '')
            .toLowerCase()
            .contains(value.toLowerCase()))
        .toList();

    notifyListeners();
  }

  updatePoojasList(PoojaResponse? poojaResponse) {
    poojaDataList.clear();
    poojaDataList = poojaResponse?.data ?? [];
    // print(poojaResponse?.data![0].name);
    allPoojaDataList = poojaDataList;
    notifyListeners();
  }

  searchPooja(String value) {
    poojaDataList = allPoojaDataList
        .where((element) =>
            (element.name ?? '').toLowerCase().contains(value.toLowerCase()))
        .toList();

    notifyListeners();
  }

  removeElementFromPoojaList(int index, {Function? onSuccess}) {
    poojaDetailsList.removeAt(index);
    if (onSuccess != null) onSuccess();

    notifyListeners();
  }

  updateDeityId(String id) {
    deityId = id;
    notifyListeners();
  }

  ayyapanpooja(String? name) {
    if (deityname == name) {
      getPoojaIdFromName('ARI PARA');
    }
    notifyListeners();
  }

  getDeityIdFromName(String name) async {
    deityname = name;
    updateIsDeityUpdated(true);
    for (var element in deitiesList) {
      if (name == element.name) {
        deityId = '${element.id}';
      }
      if (name == "DONATION") {
        ratefield = true;
      } else {
        ratefield = false;
      }
    }
    // ayyapanpooja(deityname); for default pooja selection
    notifyListeners();
  }

  updatePoojaId(String id) {
    poojaId = id;
    notifyListeners();
  }

  getPoojaIdFromName(String name) {
    poojaName = name;
    updateIsDeityUpdated(true);
    for (var element in poojaDataList) {
      if (name == element.name) {
        poojaId = '${element.poojaId}';

        poojacountrow = element.rowcount;
        qtyController.text = '1';
        // print(rateController.text);
        poojaRate = double.parse(element.rate ?? '0');
        updateRate();
      }
    }

    notifyListeners();
  }

  updateRate() {
    if (qtyController.text.isNotEmpty) {
      var totalRate = (poojaRate ?? 0) * (int.parse(qtyController.text));
      // print(totalRate);
      rateController.text = totalRate == 0 ? '' : totalRate.toStringAsFixed(0);
    } else {
      rateController.text = '';
    }

    notifyListeners();
  }

  updateStarId(String id) {
    starId = id;
    notifyListeners();
  }

  getStarIdFromName(String name) {
    starName = name;
    updateIsDeityUpdated(true);
    for (var element in starsList) {
      if (name == element.nameEng) {
        starId = '${element.id}';
      }
    }
    notifyListeners();
  }

  getStarIdFromName1(String name) {
    starName1 = name;
    updateIsDeityUpdated(true);
    for (var element in starsList) {
      if (name == element.nameEng) {
        starId1 = '${element.id}';
      }
    }
    notifyListeners();
  }

  getSpecialStarIdFromName(String name) {
    specialStarName = name;
    for (var element in specialStarList) {
      if (name == element.otherDetail) {
        specialStarId = int.parse(element.otherCode ?? '0');
      }
    }
    notifyListeners();
  }

  updateIsDeityUpdated(bool value) {
    isDeityUpdated = value;
    notifyListeners();
  }

  updateSheduleType(String type) {
    scheduleTypes = type;
    updateScheduledType(type);
    notifyListeners();
  }

  updateSwitch(bool val) {
    isScheduled = val;
    notifyListeners();
  }

  updateFromDate(String date) {
    fromDate = date;
    notifyListeners();
  }

  updateDate(String value) {
    date = value;
    notifyListeners();
  }

  updateNumberOfDays(int days) {
    numberOfDays = days;
    notifyListeners();
  }

  updateNumberOfWeeks(int weeks) {
    numberOfWeeks = weeks;
    notifyListeners();
  }

  updateNumberOfMonths(int months) {
    numberOfMonths = months;
    notifyListeners();
  }

  bool prasadam = false;
  chnageprasadm(bool val) async {
    prasadam = val;
    updatePreviewRate();
    notifyListeners();
  }

  updateIsPrasadhamIncluded(bool value) {
    if (value == true) {
      isPrasadhamIncluded = true;
    } else {
      isPrasadhamIncluded = false;
    }

    notifyListeners();
  }

  updateScheduledType(String value) {
    switch (value) {
      case 'Daily':
        scheduledType = 'D';
        break;
      case 'Weekly':
        scheduledType = 'W';
        break;
      case 'Monthly':
        scheduledType = 'M';
        break;
      case 'Other':
        scheduledType = 'O';
        break;
    }
    notifyListeners();
  }

  updateWeekDays(String value) {
    weekDays = value;
    notifyListeners();
  }

  updateSpecialStarId(int id) {
    specialStarId = id;
    notifyListeners();
  }

  updatePaymentModeList(PaymentModeResponse? paymentModeResponse) {
    paymentModeDataList = paymentModeResponse?.data ?? [];
    paymentMode = paymentModeDataList[0].name ?? '';
    paymentModeId = 6;

    updateLoadState(LoaderState.loaded);
    notifyListeners();
  }

  updatePaymentMode(String value) {
    paymentMode = value;
    notifyListeners();
  }

  updatePaymentModeId() {
    for (var element in paymentModeDataList) {
      if (element.name == paymentMode) {
        paymentModeId = element.id ?? 0;
      }
    }

    notifyListeners();
  }

  updatetransid(String? val) {
    transid = val;
    notifyListeners();
  }

  updateValidationMessage(
      {required ValidationTypes validationTypes,
      required String validationMessage}) {
    switch (validationTypes) {
      case ValidationTypes.name:
        if (validationMessage.isNotEmpty) {
          nameErrorMessage = validationMessage;
        } else {
          nameErrorMessage = null;
        }
        break;
      case ValidationTypes.rate:
        if (validationMessage.isNotEmpty) {
          rateErrorMessage = validationMessage;
        } else {
          rateErrorMessage = null;
        }
        break;
      case ValidationTypes.totalRate:
        if (validationMessage.isNotEmpty) {
          totalRateErrorMessage = validationMessage;
        } else {
          totalRateErrorMessage = null;
        }
        break;
      case ValidationTypes.paidAmount:
        if (validationMessage.isNotEmpty) {
          paidAmountErrorMessage = validationMessage;
        } else {
          paidAmountErrorMessage = null;
        }
        break;
      case ValidationTypes.qty:
        if (validationMessage.isNotEmpty) {
          qtyErrorMessage = validationMessage;
        } else {
          qtyErrorMessage = null;
        }
        break;
      case ValidationTypes.mobileNumber:
        if (validationMessage.isNotEmpty) {
          mobileErrorMessage = validationMessage;
        } else {
          mobileErrorMessage = null;
        }
        break;
      case ValidationTypes.email:
        break;
      case ValidationTypes.punnyamCode:
        break;
      case ValidationTypes.password:
        break;
      case ValidationTypes.confirmPassword:
        break;
      case ValidationTypes.userName:
        break;
    }
    updateBillingFormState();
  }

  updateBillingFormState() {
    if (!isScheduled) {
      if (deityId.isNotEmpty &&
          poojaId.isNotEmpty &&
          starId.isNotEmpty &&
          nameController.text.isNotEmpty &&
          qtyController.text.isNotEmpty &&
          rateController.text.isNotEmpty &&
          fromDate != null &&
          nameErrorMessage == null &&
          qtyErrorMessage == null &&
          rateErrorMessage == null) {
        isBillingFormValidated = true;
      } else {
        isBillingFormValidated = false;
      }
    } else {
      if (deityId.isNotEmpty &&
          poojaId.isNotEmpty &&
          starId.isNotEmpty &&
          nameController.text.isNotEmpty &&
          qtyController.text.isNotEmpty &&
          rateController.text.isNotEmpty &&
          // totalRateController.text.isNotEmpty &&
          nameErrorMessage == null &&
          qtyErrorMessage == null &&
          rateErrorMessage == null &&
          paidAmountErrorMessage == null &&
          totalRateErrorMessage == null &&
          scheduledType != null &&
          fromDate != null &&
          (noOfDaysController.text.isNotEmpty ||
              noOfWeeksController.text.isNotEmpty ||
              noOfMonthsController.text.isNotEmpty)) {
        bool isAddressValid = true;
        if (prasadam) {
          if (addressController.text.trim().isEmpty) {
            isAddressValid = false;
          }
        }

        if (isAddressValid) {
          if (scheduledType == 'O') {
            if (specialStarId != null) {
              isBillingFormValidated = true;
            }
          } else {
            isBillingFormValidated = true;
          }
        } else {
          isBillingFormValidated = false;
        }
      } else {
        isBillingFormValidated = false;
      }
    }
    notifyListeners();
  }

  updatePreviewBillingFormValidated() {
    // if ((AppConfig.customerNumber ?? '').isEmpty) {
    //   if (mobileNumberController.text.isNotEmpty &&
    //       mobileErrorMessage == null) {
    //     print("true...3");

    //     isPreviewBillingFormValidated = true;
    //   } else {
    //     print("false...3");

    //     isPreviewBillingFormValidated = false;
    //   }
    // } else {
    if (paidAmountErrorMessage == null &&
        paidAmountController.text.trim().isNotEmpty) {
      isPreviewBillingFormValidated = true;
    } else {
      isPreviewBillingFormValidated = false;
    }
    // }
    notifyListeners();
  }

  updateTemple(Temple? value) {
    temple = value;
    notifyListeners();
  }

  updateSummary(Summary? value) {
    summary = value;
    notifyListeners();
  }

  updatePersonList(List<PoojaPersons> poojaPersons) {
    person = poojaPersons;
    notifyListeners();
  }

  saveAndNextFunction() {
    updateLoadState(LoaderState.loading);
    Future.delayed(const Duration(seconds: 1), () {
      PoojaDetails poojaDetails = PoojaDetails(
          name:
              // nameController.text.isEmpty
              //     ? 'Customer'
              //     :
              nameController.text.trim(),
          address: prasadam ? addressController.text.trim() : "",
          date: isScheduled ? date : fromDate,
          deityId: int.parse(deityId),
          dwmo: scheduledType,
          fromDate: fromDate,
          isScheduled: isScheduled ? 1 : 0,
          noOfDays: noOfDaysController.text.isNotEmpty
              ? int.parse(noOfDaysController.text.trim())
              : null,
          noOfMonths: noOfMonthsController.text.isNotEmpty
              ? int.parse(noOfMonthsController.text.trim())
              : null,
          noOfWeeks: noOfWeeksController.text.isNotEmpty
              ? int.parse(noOfWeeksController.text.trim())
              : null,
          poojaId: int.parse(poojaId),
          prasadamStatus: (isPrasadhamIncluded ?? false) ? 1 : 0,
          postalAmount: (isPrasadhamIncluded ?? false)
              ? (selectedPostalType?.charge ?? 0) *
                  (int.tryParse(postalCountController.text.trim()) ?? 1)
              : null,
          deliveryMode:
              (isPrasadhamIncluded ?? false) ? selectedPostalType?.name : null,
          country: (isPrasadhamIncluded ?? false) ? selectedCountry : null,
          qty: int.parse(qtyController.text.trim()),
          rate: double.parse(rateController.text.trim()),
          // starId: starName == null ? 28 : int.parse(starId),
          starId: int.parse(starId),
          specialStarId: specialStarId,
          monthStar: starName,
          weekDays: weekDays);
      if (paidAmountController.text.isNotEmpty) {
        paidAmount = paidAmount + int.parse(paidAmountController.text.trim());
      }
      if (totalRateController.text.isNotEmpty) {
        billAmount = billAmount + int.parse(totalRateController.text.trim());
      }
      poojaDetailsList.add(poojaDetails);
      if (poojacountrow == 2) {
        PoojaDetails poojaDetails1 = PoojaDetails(
            name: nameController2.text.isEmpty
                ? 'Customer'
                : nameController2.text.trim(),
            address: prasadam ? addressController.text.trim() : "",
            date: isScheduled ? date : fromDate,
            deityId: int.parse(deityId),
            dwmo: scheduledType,
            fromDate: fromDate,
            isScheduled: 0,
            noOfDays: noOfDaysController.text.isNotEmpty
                ? int.parse(noOfDaysController.text.trim())
                : null,
            noOfMonths: noOfMonthsController.text.isNotEmpty
                ? int.parse(noOfMonthsController.text.trim())
                : null,
            noOfWeeks: noOfWeeksController.text.isNotEmpty
                ? int.parse(noOfWeeksController.text.trim())
                : null,
            poojaId: int.parse(poojaId),
            prasadamStatus: (isPrasadhamIncluded ?? false) ? 1 : 0,
            postalAmount: (isPrasadhamIncluded ?? false)
                ? (selectedPostalType?.charge ?? 0) *
                    (int.tryParse(postalCountController.text.trim()) ?? 1)
                : null,
            deliveryMode: (isPrasadhamIncluded ?? false)
                ? selectedPostalType?.name
                : null,
            country: (isPrasadhamIncluded ?? false) ? selectedCountry : null,
            qty: 0,
            rate: 0,
            // starId: starName1 == null ? 28 : int.parse(starId1),
            starId: int.parse(starId1),
            specialStarId: specialStarId,
            monthStar: starName1,
            weekDays: weekDays);
        poojaDetailsList.add(poojaDetails1);
      }
      clearValues(isClearDate: false);
      final DateTime minDate = DateTime.now().add(const Duration(days: 2));
      updateFromDate(DateFormat('y-MM-dd').format(minDate));
      getDeityIdFromName(deityname!);
      getPoojaIdFromName(poojaName!);
      updateBillingFormState();
      updateLoadState(LoaderState.loaded);
    });
  }

  saveAndPreviewFunction(BuildContext context) {
    PoojaDetails poojaDetails = PoojaDetails(
        name:
            // nameController.text.isEmpty
            //     ? 'Customer'
            //     :
            nameController.text.trim(),
        address: prasadam ? addressController.text.trim() : "",
        date: isScheduled ? date : fromDate,
        deityId: int.parse(deityId),
        dwmo: scheduledType,
        fromDate: fromDate,
        isScheduled: isScheduled == true ? 1 : 0,
        noOfDays: noOfDaysController.text.isNotEmpty
            ? int.parse(noOfDaysController.text.trim())
            : null,
        noOfMonths: noOfMonthsController.text.isNotEmpty
            ? int.parse(noOfMonthsController.text.trim())
            : null,
        noOfWeeks: noOfWeeksController.text.isNotEmpty
            ? int.parse(noOfWeeksController.text.trim())
            : null,
        poojaId: int.parse(poojaId),
        prasadamStatus: (isPrasadhamIncluded ?? false) ? 1 : 0,
        postalAmount: (isPrasadhamIncluded ?? false)
            ? (selectedPostalType?.charge ?? 0) *
                (int.tryParse(postalCountController.text.trim()) ?? 1)
            : null,
        deliveryMode:
            (isPrasadhamIncluded ?? false) ? selectedPostalType?.name : null,
        country: (isPrasadhamIncluded ?? false) ? selectedCountry : null,
        qty: int.parse(qtyController.text.trim()),
        rate: double.parse(rateController.text.trim()),
        starId: int.parse(starId),
        specialStarId: specialStarId,
        monthStar: starName,
        weekDays: weekDays);
    if (paidAmountController.text.isNotEmpty) {
      paidAmount = paidAmount + int.parse(paidAmountController.text.trim());
    }
    if (totalRateController.text.isNotEmpty) {
      billAmount = billAmount + int.parse(totalRateController.text.trim());
    }
    poojaDetailsList.add(poojaDetails);
    if (poojacountrow == 2) {
      PoojaDetails poojaDetails1 = PoojaDetails(
          name: nameController2.text.isEmpty
              ? 'Customer'
              : nameController2.text.trim(),
          address: prasadam ? addressController.text.trim() : "",
          date: isScheduled ? date : fromDate,
          deityId: int.parse(deityId),
          dwmo: scheduledType,
          fromDate: fromDate,
          isScheduled: 0,
          noOfDays: noOfDaysController.text.isNotEmpty
              ? int.parse(noOfDaysController.text.trim())
              : null,
          noOfMonths: noOfMonthsController.text.isNotEmpty
              ? int.parse(noOfMonthsController.text.trim())
              : null,
          noOfWeeks: noOfWeeksController.text.isNotEmpty
              ? int.parse(noOfWeeksController.text.trim())
              : null,
          poojaId: int.parse(poojaId),
          prasadamStatus: (isPrasadhamIncluded ?? false) ? 1 : 0,
          postalAmount: (isPrasadhamIncluded ?? false)
              ? (selectedPostalType?.charge ?? 0) *
                  (int.tryParse(postalCountController.text.trim()) ?? 1)
              : null,
          qty: 0,
          rate: 0,
          // starId: starName1 == null ? 28 : int.parse(starId1),
          starId: int.parse(starId1),
          specialStarId: specialStarId,
          monthStar: starName1,
          weekDays: weekDays);
      poojaDetailsList.add(poojaDetails1);
    }
    clearValues(isClearPaymentMode: false, isClearDate: false);

    updateRate();
    getPreviewBill(context,
        onSuccess: () => Navigator.pushReplacement(
                context,
                MaterialPageRoute(
                  builder: (context) => const PreviewBillScreen(),
                )).then((value) {
              totalAmount = 0;
              mobileNumberController.clear();
              // updateFromDate(DateFormat('y-MM-dd').format(DateTime.now()));
            }),
        onFailure: () => Helpers.successToast(errorMessage ?? ''));
  }

  navigateToPreviewBill(BuildContext context) {
    if (isBillingFormValidated) {
      saveAndPreviewFunction(context);
    } else {
      getPreviewBill(context,
          onSuccess: () => Navigator.pushReplacement(
                  context,
                  MaterialPageRoute(
                    builder: (context) => const PreviewBillScreen(),
                  )).then((value) {
                totalAmount = 0;
                mobileNumberController.clear();
              }),
          onFailure: () => Helpers.successToast(errorMessage ?? ''));
    }
  }

  // launchWhatsAppUri(String text) async {
  //   String mobileNumber =
  //       AppConfig.customerNumber ?? mobileNumberController.text.trim();
  //   final link = WhatsAppUnilink(
  //     phoneNumber: '91$mobileNumber}',
  //     text: text,
  //   );
  //   // Convert the WhatsAppUnilink instance to a Uri.
  //   // The "launch" method is part of "url_launcher".
  //   try {
  //     await launchUrl(
  //       link.asUri(),
  //       mode: LaunchMode.externalApplication,
  //     );
  //   } catch (e) {
  //     debugPrint('Exception in whatsapp url $e');
  //   }
  // }

  logoutclear() {
    rateController.clear();
    qtyController.clear();
    deityname = null;
    poojaName = null;
    notifyListeners();
  }

  clearValues({bool isClearPaymentMode = true, bool isClearDate = true}) {
    addressController.clear();
    nameController.clear();
    nameController2.clear();
    postalCountController.text = '1';
    // rateController.clear();
    qtyController = TextEditingController(text: '1');

    // totalRateController.clear();
    // paidAmountController.clear();
    noOfDaysController.clear();
    noOfWeeksController.clear();
    noOfMonthsController.clear();
    houseController.clear();
    streetController.clear();
    postController.clear();
    districtController.clear();
    stateController.clear();
    pincodeController.clear();
    isEditingAddress = false;
    showAddress = null;
    selectedCountry = null;
    selectedPostalType = null;
    postalChargesResponse = null;
    countriesResponse = null;
    isBillingFormValidated = false;
    transid = null;
    if (isClearDate) fromDate = null;
    starName = null;
    starName1 = null;
    starId = '';
    specialStarName = null;
    // deityname = null;
    // poojaName = null;
    if (isClearPaymentMode) paymentMode = 'UPI';
    numberOfDays = null;
    numberOfWeeks = null;
    numberOfMonths = null;
    isPrasadhamIncluded = null;
    scheduleTypes = null;
    scheduledType = null;
    isScheduled = false;
    prasadam = false;
    nameErrorMessage = null;
    qtyErrorMessage == null;
    rateErrorMessage = null;
    notifyListeners();
  }

  clearschedule() {
    isScheduled = false;
    notifyListeners();
  }

  clearPaymentValues() {
    billAmount = 0;
    paidAmount = 0;
    notifyListeners();
  }

  @override
  void updateLoadState(LoaderState state) {
    loaderState = state;
    notifyListeners();
  }

  @override
  void updateBtnLoader(bool value) {
    btnLoader = value;
    notifyListeners();
  }
}
