import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:provider/provider.dart';
import 'package:punnyam/common/common_functions.dart';
import 'package:punnyam/providers/billing_provider.dart';
import 'package:punnyam/screens/billing/billing.dart';
import 'package:punnyam/screens/billing/widgets/preview_bill_btn.dart';
import 'package:punnyam/screens/billing/widgets/preview_bill_tile.dart';
import 'package:punnyam/screens/home/home.dart';
import 'package:punnyam/services/network/helpers.dart';

import '../../services/provider_helper_class.dart';

class PreviewBillScreen extends StatefulWidget {
  const PreviewBillScreen({Key? key}) : super(key: key);

  @override
  State<PreviewBillScreen> createState() => _PreviewBillScreenState();
}

class _PreviewBillScreenState extends State<PreviewBillScreen> {
  final TextEditingController trans = TextEditingController();
  IconData? share;
  @override
  void initState() {
    share = const IconData(0xe593, fontFamily: 'MaterialIcons');
    CommonFunctions.afterInit(() => context.read<BillingProvider>()
      ..getPaymentModes(context,
          onFailure: () => Helpers.successToast(
              'Error occurred while fetching payment modes ....!'))
      ..updatePreviewBillingFormValidated());
    super.initState();
  }

  @override
  Widget build(BuildContext context) {
    return PopScope(
      canPop: true,
      // onPopInvoked: (didPop) {
      //   Navigator.pushAndRemoveUntil(
      //     context,
      //     MaterialPageRoute(builder: (buildContext) => const Home()),
      //     (route) => false,
      //   );
      //   context.read<BillingProvider>().previewDetailsList.clear();
      //   context.read<BillingProvider>().poojaDetailsList.clear();
      //   context.read<BillingProvider>().updateBillingFormState();
      // },
      onPopInvokedWithResult: (didPop, result) {
        final previewBillProvider = context.read<BillingProvider>();
        previewBillProvider.nameController = TextEditingController(
            text: previewBillProvider.previewDetailsList[0].name);
        previewBillProvider.getStarIdFromName1(
            previewBillProvider.previewDetailsList[0].star.toString());
        previewBillProvider.getStarIdFromName(
            previewBillProvider.previewDetailsList[0].star.toString());
        previewBillProvider.qtyController = TextEditingController(
            text: previewBillProvider.previewDetailsList[0].qty.toString());
        previewBillProvider.rateController = TextEditingController(
            text: previewBillProvider.previewDetailsList[0].rate.toString());
        DateTime date = DateTime.parse(
            previewBillProvider.previewDetailsList[0].date.toString());
        previewBillProvider.getDeities();
        previewBillProvider.getStars();

        previewBillProvider.getPoojas();
        previewBillProvider.previewDetailsList[0].isScheduled == 1
            ? Navigator.pushAndRemoveUntil(
                context,
                MaterialPageRoute(builder: (context) => const Home()),
                (route) => false)
            : Navigator.pushReplacement(
                context,
                MaterialPageRoute(builder: (buildContext) => const Billing()),
              );
        previewBillProvider.previewDetailsList.clear();
        previewBillProvider.poojaDataList.clear();
        previewBillProvider.poojaDetailsList.clear();
        previewBillProvider
            .updateFromDate("${date.year}-${date.month}-${date.day}");
        previewBillProvider.updateBillingFormState();
      },
      child: Scaffold(
          appBar: AppBar(
            surfaceTintColor: Colors.white,
            backgroundColor: Colors.white,
            elevation: 0,
            // actions: [
            //   Consumer<BillingProvider>(
            //     builder: (context, billingProvider, child) {
            //       if (billingProvider.btnLoader) {
            //         return Container(
            //           alignment: Alignment.center,
            //           margin: EdgeInsets.symmetric(horizontal: 20.w),
            //           child: CircularProgressIndicator(
            //             strokeWidth: 2.r,
            //           ),
            //         );
            //       } else {
            //         return InkWell(
            //           onTap: billingProvider.paidAmountErrorMessage == null &&
            //                   billingProvider.paidAmountController.text
            //                       .trim()
            //                       .isNotEmpty
            //               ? () {
            //                   billingProvider.saveBill(
            //                       enableLoaderState: true,
            //                       onSuccess: () {
            //                         billingProvider.updateTemple(context
            //                             .read<BillingProvider>()
            //                             .saveBillResponse
            //                             ?.temple);
            //                         billingProvider.updateSummary(context
            //                             .read<BillingProvider>()
            //                             .saveBillResponse
            //                             ?.summary);
            //                         showPopUp();
            //                       });
            //                 }
            //               : null,
            //           child: Padding(
            //             padding: EdgeInsets.symmetric(horizontal: 20.w),
            //             child: Icon(
            //               share,
            //               color:
            //                   billingProvider.paidAmountErrorMessage == null &&
            //                           billingProvider.paidAmountController.text
            //                               .trim()
            //                               .isNotEmpty
            //                       ? Colors.black
            //                       : Colors.black.withOpacity(.5),
            //             ),
            //           ),
            //         );
            //       }
            //     },
            //   )
            // ],
            leading: Center(
              child: InkWell(
                onTap: (() {
                  final previewBillProvider = context.read<BillingProvider>();

                  previewBillProvider.nameController = TextEditingController(
                      text: previewBillProvider.previewDetailsList[0].name);

                  previewBillProvider.getStarIdFromName1(previewBillProvider
                      .previewDetailsList[0].star
                      .toString());
                  previewBillProvider.getStarIdFromName(previewBillProvider
                      .previewDetailsList[0].star
                      .toString());
                  previewBillProvider.qtyController = TextEditingController(
                      text: previewBillProvider.previewDetailsList[0].qty
                          .toString());
                  previewBillProvider.rateController = TextEditingController(
                      text: previewBillProvider.previewDetailsList[0].rate
                          .toString());
                  DateTime date = DateTime.parse(previewBillProvider
                      .previewDetailsList[0].date
                      .toString());
                  previewBillProvider.getDeities();
                  previewBillProvider.getStars();

                  previewBillProvider.getPoojas();
                  previewBillProvider.previewDetailsList[0].isScheduled == 1
                      ? Navigator.pushAndRemoveUntil(
                          context,
                          MaterialPageRoute(builder: (context) => const Home()),
                          (route) => false)
                      : Navigator.pushReplacement(
                          context,
                          MaterialPageRoute(
                              builder: (buildContext) => const Billing()),
                        );
                  previewBillProvider.previewDetailsList.clear();
                  previewBillProvider.poojaDataList.clear();
                  previewBillProvider.poojaDetailsList.clear();
                  previewBillProvider
                      .updateFromDate("${date.year}-${date.month}-${date.day}");
                  previewBillProvider.updateBillingFormState();
                }),
                child: Padding(
                  padding: EdgeInsets.all(5.w),
                  child: SizedBox(
                      height: 25.h,
                      width: 25.h,
                      child: const Icon(Icons.arrow_back)),
                ),
              ),
            ),
            systemOverlayStyle: const SystemUiOverlayStyle(
              statusBarColor: Colors.white,
              statusBarIconBrightness: Brightness.dark,
              statusBarBrightness: Brightness.light,
            ),
            title: const Text(
              "Preview BIll",
              style: TextStyle(color: Colors.black),
            ),
          ),
          body: Consumer<BillingProvider>(
            builder: (context, previewBillProvider, child) {
              return _switchView(previewBillProvider);
            },
          )),
    );
  }

  _switchView(BillingProvider previewBillProvider) {
    Widget child = const SizedBox.shrink();
    switch (previewBillProvider.loaderState) {
      case LoaderState.initial:
        break;
      case LoaderState.loaded:
        child = Stack(children: [
          PreviewBillTile(
            previewBillProvider: previewBillProvider,
            trans: trans,
          ),
          PreviewBillButton(
              previewBillProvider: previewBillProvider,
              buildContext: context,
              trans: trans)
        ]);
        break;
      case LoaderState.loading:
        child = const LinearProgressIndicator(
          color: Colors.brown,
        );
        break;
      case LoaderState.error:
        break;
      case LoaderState.networkErr:
        break;
      case LoaderState.noData:
        child = const Center(
          child: Text('No Preview Bill Found !'),
        );
        break;
    }
    return child;
  }

//share option in whatsapp

  // showPopUp() {
  //   showDialog<void>(
  //     context: context,
  //     builder: (BuildContext context) {
  //       return AlertDialog(
  //         title: Text(
  //           "Please enter a mobile number",
  //           style: TextStyle(fontSize: 13.sp),
  //         ),
  //         actions: <Widget>[
  //           Column(
  //             crossAxisAlignment: CrossAxisAlignment.start,
  //             children: [
  //               Padding(
  //                 padding: EdgeInsets.symmetric(horizontal: 10.w),
  //                 child: PunnyamTextField(
  //                   hintText: 'Mobile Number',
  //                   maxLength: 10,
  //                   height: 35.h,
  //                   textEditingController:
  //                       context.read<BillingProvider>().mobileNumberController,
  //                   inputFormatter: [FilteringTextInputFormatter.digitsOnly],
  //                   textInputAction: TextInputAction.next,
  //                   keyboardType: TextInputType.number,
  //                   onChanged: (value) => context.read<BillingProvider>()
  //                     ..updateValidationMessage(
  //                         validationTypes: ValidationTypes.mobileNumber,
  //                         validationMessage:
  //                             ValidationHelperClass.validateMobileNumber(
  //                                     value.trim()) ??
  //                                 '')
  //                     ..updatePreviewBillingFormValidated(),
  //                 ),
  //               ),
  //               Row(
  //                 mainAxisAlignment: MainAxisAlignment.center,
  //                 children: [
  //                   TextButton(
  //                     child: const Text("Cancel"),
  //                     onPressed: () {
  //                       Navigator.of(context).pop(false);
  //                     },
  //                   ),
  //                   TextButton(
  //                     onPressed: () {
  //                       if (context
  //                               .read<BillingProvider>()
  //                               .mobileErrorMessage !=
  //                           null) {
  //                         Helpers.successToast(
  //                             'Please provide a valid mobile number');
  //                       } else {
  //                         Navigator.pop(context);
  //                         FocusScope.of(context).unfocus();
  //                         List<String> poojaString = [];
  //                         for (int i = 0;
  //                             i < context.read<BillingProvider>().person.length;
  //                             i++) {
  //                           poojaString.add(
  //                               "\n*${context.read<BillingProvider>().person[i].id?.trim()})*\nPooja Date: *${context.read<BillingProvider>().person[i].date?.trim()}*,\nDeity Name: *${context.read<BillingProvider>().person[i].dietyName?.trim()}*\nPooja: *${context.read<BillingProvider>().person[i].poojaName?.trim()}* - *${context.read<BillingProvider>().person[i].rate}*\nName: *${context.read<BillingProvider>().person[i].name?.trim()}*\nStar Name: *${context.read<BillingProvider>().person[i].star?.trim()}*");
  //                         }

  //                         String text =
  //                             'Date: *${context.read<BillingProvider>().summary?.billDate?.trim()}*\n\nBill No: *${context.read<BillingProvider>().summary?.id}*\n\nTemple Name: *${context.read<BillingProvider>().temple?.name?.trim()}*\n\nTemple Email: *${context.read<BillingProvider>().temple?.email?.trim()}*\n\nCounter: *${context.read<BillingProvider>().summary?.counter?.trim()}*\n\nPooja Details:\n${poojaString.toString().substring(1, poojaString.toString().length - 1)}\n\nPayment Mode: *${context.read<BillingProvider>().summary?.mode}*\n\nTotal Amount: *${context.read<BillingProvider>().totalRateController.text.toString().trim()}*\n\nAmount Paid: *${context.read<BillingProvider>().paidAmountController.text.trim()}*\n\nBook Online: *${context.read<BillingProvider>().temple?.website}*';

  //                         // context
  //                         //     .read<BillingProvider>()
  //                         //     .launchWhatsAppUri(text);
  //                       }
  //                     },
  //                     child: const Text("OK"),
  //                   ),
  //                 ],
  //               ),
  //             ],
  //           )
  //         ],
  //       );
  //     },
  //   );
  // }
}
