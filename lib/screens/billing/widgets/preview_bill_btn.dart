// import 'package:bluetooth_print/bluetooth_print.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:provider/provider.dart';
import 'package:punnyam/providers/billing_provider.dart';
import 'package:punnyam/providers/home_provider.dart';
import 'package:punnyam/screens/home/home.dart';
import 'package:punnyam/screens/home/successpayment.dart';
import 'package:punnyam/services/network/helpers.dart';
import 'package:razorpay_flutter/razorpay_flutter.dart';
import '../../../common/common_button.dart';

import '../../../models/save_bill_response.dart';

class PreviewBillButton extends StatefulWidget {
  const PreviewBillButton(
      {Key? key,
      required this.previewBillProvider,
      required this.buildContext,
      required this.trans})
      : super(key: key);
  final BillingProvider previewBillProvider;
  final BuildContext buildContext;
  final TextEditingController trans;
  @override
  State<PreviewBillButton> createState() => _PreviewBillButtonState();
}

class _PreviewBillButtonState extends State<PreviewBillButton> {
  // BluetoothPrint bluetoothPrint = BluetoothPrint.instance;
  List<PoojaPersons> person = [];
  List<Details> details = [];
  Temple? temple;
  Summary? summary;
  final ValueNotifier<bool> isLoading = ValueNotifier(false);

  @override
  void initState() {
    Future.microtask(() {
      initAll();
    });
    super.initState();
  }

  routeTo(BuildContext buildContext) {
    Navigator.pushAndRemoveUntil(
      buildContext,
      MaterialPageRoute(builder: (buildContext) => const Home()),
      (route) => false,
    ).then((value) {
      widget.previewBillProvider.previewDetailsList.clear();

      widget.previewBillProvider.poojaDetailsList.clear();
    });
  }

  Future<void> initAll() async {
    Future.microtask(() {
      final provider = widget.previewBillProvider;
      widget.previewBillProvider.updatetransid(widget.trans.text);
      details = provider.saveBillResponse?.details ?? [];
      temple = provider.saveBillResponse?.temple;
      summary = provider.saveBillResponse?.summary;
      widget.previewBillProvider
          .updateTemple(provider.saveBillResponse?.temple);
      widget.previewBillProvider
          .updateSummary(provider.saveBillResponse?.summary);
      for (int i = 0; i < details.length; i++) {
        person.add(PoojaPersons(
            id: (i + 1).toString(),
            date: details[i].date.toString(),
            dietyName: details[i].deity.toString(),
            name: details[i].name ?? 'Customer'.toString(),
            address: details[i].address.toString(),
            poojaName: details[i].pooja.toString(),
            rate: "${details[i].qty}/${details[i].rate}",
            star: details[i].star.toString()));
      }
    });
  }

  @override
  Widget build(BuildContext context) {
    return Align(
        alignment: Alignment.bottomCenter,
        child: SafeArea(
          child: Container(
            decoration: BoxDecoration(color: Colors.white, boxShadow: [
              BoxShadow(
                  // ignore: deprecated_member_use
                  color: Colors.black.withOpacity(.2),
                  spreadRadius: 5.r,
                  blurRadius: 10.r),
              BoxShadow(
                  // ignore: deprecated_member_use
                  color: Colors.black.withOpacity(.2),
                  spreadRadius: 5.r,
                  blurRadius: 10.r)
            ]),
            child: Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                CommonButton(
                  gradient: const LinearGradient(colors: [
                    Color.fromARGB(255, 244, 124, 54),
                    Colors.red,
                    Color.fromARGB(255, 244, 124, 54),
                  ]),
                  onPressed: () {
                    widget.previewBillProvider.previewDetailsList.clear();
                    widget.previewBillProvider.poojaDetailsList.clear();
                    Navigator.pushAndRemoveUntil(
                      widget.buildContext,
                      MaterialPageRoute(builder: (context) => const Home()),
                      (route) => route.isFirst,
                    );
                  },
                  margin:
                      EdgeInsets.symmetric(horizontal: 20.w, vertical: 10.h),
                  title: 'Discard',
                  colors: Colors.grey.shade300,
                ),
                ValueListenableBuilder<bool>(
                  valueListenable: isLoading,
                  builder: (context, value, child) => CommonButton(
                      isLoading: isLoading.value,
                      onPressed: widget.previewBillProvider
                                      .paidAmountErrorMessage ==
                                  null &&
                              widget
                                  .previewBillProvider.paidAmountController.text
                                  .trim()
                                  .isNotEmpty
                          ? () async {
                              isLoading.value = true;

                              // if (widget.previewBillProvider.paymentModeId == 1) {
                              // widget.previewBillProvider.saveBill(
                              //     paymentid: "payment",
                              //     onSuccess: () {
                              //       initAll().then((value) async {
                              //         widget.trans.clear();
                              //       }).then((value) {
                              //         widget.previewBillProvider
                              //             .getactivebookings(context);
                              //         routeTo(widget.buildContext);
                              //         widget
                              //             .previewBillProvider.previewDetailsList
                              //             .clear();
                              //         widget.previewBillProvider.poojaDetailsList
                              //             .clear();

                              //         isLoading.value = false;
                              //       });
                              //     },
                              //     onFailure: () => Helpers.successToast(
                              //         'Oops...! Something went wrong...'));

                              await fetchMerchantEncryptedData();
                              // }
                            }
                          : null,
                      margin: EdgeInsets.symmetric(
                          horizontal: 20.w, vertical: 10.h),
                      title: 'Save Bill',
                      colors:
                          widget.previewBillProvider.paidAmountErrorMessage ==
                                      null &&
                                  widget.previewBillProvider
                                      .paidAmountController.text
                                      .trim()
                                      .isNotEmpty
                              ? const Color.fromRGBO(255, 229, 0, 1)
                              : const Color.fromARGB(255, 242, 233, 157)),
                ),
              ],
            ),
          ),
        ));
  }

  Razorpay razorpay = Razorpay();

  fetchMerchantEncryptedData() async {
    final home = context.read<HomeProvider>();

    double amt =
        double.parse(widget.previewBillProvider.paidAmountController.text);
    await home
        .razorpayorderid(amt: (amt * 100).toString(), payment: "Paymen")
        .catchError((error) {
      // Helpers.showToast(eroor);
    });
    // isLoading.value = false;
    if (home.orderid?.status == "created") {
      var options = {
        'key': 'rzp_live_NGgmtciA7z56d4',
        // 'key': 'rzp_test_r8VNWeYR6UwvyT',

        'amount': (amt * 100).toString(),
        'name': 'Kadampuzha',
        'description': 'Pooja Booking',
        'retry': {'enabled': true, 'max_count': 1},
        'send_sms_hash': true,
        'order_id': home.orderid?.id,
        'prefill': {
          'contact': home.profile?.data?.mobile,
          'email': home.profile?.data?.email ?? 'Kadampuzha.com',
          'notes': "payment note"
        },
        'method': {
          'upi': true, // Ensure UPI is enabled
          'upi_intent':
              true, // Enable UPI intent for apps like Google Pay, Paytm
        },
        'external': {
          'wallets': ['paytm']
        }
      };
      razorpay.on(Razorpay.EVENT_PAYMENT_ERROR, handlePaymentErrorResponse);
      razorpay.on(Razorpay.EVENT_PAYMENT_SUCCESS, handlePaymentSuccessResponse);
      razorpay.on(Razorpay.EVENT_EXTERNAL_WALLET, handleExternalWalletSelected);
      try {
        razorpay.open(options);
      } catch (e) {
        debugPrint(e.toString());
      }
    }
  }

  void handleExternalWalletSelected(ExternalWalletResponse response) {
    isLoading.value = false;
    showAlertDialog(
        context, "External Wallet Selected", "${response.walletName}");
  }

  void handlePaymentErrorResponse(PaymentFailureResponse response) async {
    isLoading.value = false;

    Helpers.successToast("Transaction Failed");
    widget.previewBillProvider.previewDetailsList.clear();
    widget.previewBillProvider.poojaDetailsList.clear();
    widget.previewBillProvider.clearPaymentValues();
    Navigator.pushAndRemoveUntil(
        widget.buildContext,
        MaterialPageRoute(builder: (context) => const Home()),
        (route) => false);
    FocusManager.instance.primaryFocus?.unfocus();
  }

  void showAlertDialog(BuildContext context, String title, String message) {
    // set up the buttons

    AlertDialog alert = AlertDialog(
      title: Text(title),
      content: Text(message),
      actions: [
        ElevatedButton(
          child: const Text("OK"),
          onPressed: () {
            Navigator.of(context).pop(false);
          },
        )
      ],
    );
    // show the dialog
    showDialog(
      context: context,
      builder: (BuildContext context) {
        return alert;
      },
    );
  }

  void handlePaymentSuccessResponse(PaymentSuccessResponse response) async {
    // // isLoading.value=false;
    // print("..response.....${response.data}");
    // print(response.paymentId);
    // print(response.orderId);
    // razorpay.clear();

    await widget.previewBillProvider.saveBill(
        paymentid: response.paymentId,
        onSuccess: () {
          widget.previewBillProvider.previewDetailsList.clear();
          widget.previewBillProvider.poojaDetailsList.clear();
          widget.previewBillProvider.clearPaymentValues();
          initAll().then((value) async {
            widget.trans.clear();
          }).then((value) {
            // ignore: use_build_context_synchronously
            widget.previewBillProvider.getactivebookings(widget.buildContext);
            Navigator.pushAndRemoveUntil(
                // ignore: use_build_context_synchronously
                widget.buildContext,
                MaterialPageRoute(
                    builder: (context) => PaymentSuccessScreen(
                          amount: widget
                              .previewBillProvider.paidAmountController.text,
                          orderId: response.orderId.toString(),
                          paymentId: response.paymentId.toString(),
                        )),
                (route) => false); // routeTo(widget.buildContext);
            isLoading.value = false;
          });
        },
        onFailure: () =>
            Helpers.successToast('Oops...! Something went wrong...'));
  }
}

class PoojaPersons {
  String? name = 'Customer';
  String? address;
  String? id;
  String? date;
  String? rate;
  String? qty;
  String? poojaName;
  String? star;
  String? dietyName;
  PoojaPersons({
    this.id,
    this.name,
    this.address,
    this.rate,
    this.qty,
    this.poojaName,
    this.star,
    this.dietyName,
    this.date,
  });
}
