import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:provider/provider.dart';
import 'package:punnyam/common/appbar.dart';
import 'package:punnyam/common/common_button.dart';
import 'package:punnyam/common/common_functions.dart';
import 'package:punnyam/providers/billing_provider.dart';
import 'package:punnyam/screens/billing/widgets/daily_schedule_widget.dart';
import 'package:punnyam/screens/billing/widgets/loading_dropdown.dart';
import 'package:punnyam/screens/billing/widgets/monthly_schedule_widget.dart';
import 'package:punnyam/screens/billing/widgets/normal_billing_widget.dart';
import 'package:punnyam/screens/billing/widgets/other_schedule_widget.dart';
import 'package:punnyam/screens/billing/widgets/weekly_schedule_widget.dart';
import 'package:punnyam/services/network/helpers.dart';
import 'package:punnyam/services/provider_helper_class.dart';
import 'package:punnyam/widgets/punnyam_switch.dart';
import 'package:punnyam/widgets/stack_loader.dart';
import '../../common/custom_drop_down_search.dart';

class Billing extends StatefulWidget {
  const Billing({super.key});

  @override
  State<Billing> createState() => _BillingState();
}

class _BillingState extends State<Billing> {
  // final DateFormat formatter = DateFormat('dd-MM-yyyy');
  // DateTime selectedDate = DateTime.now();
  @override
  void initState() {
    CommonFunctions.afterInit(() {
      // context.read<BillingProvider>().getInitialDataList();
    });

    super.initState();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      resizeToAvoidBottomInset: true,
      appBar: Customappbar(
        text: "Book Pooja",
        ontap: () => Navigator.of(context).pop(),
      ),
      body: Consumer<BillingProvider>(builder: (__, billingProvider, _) {
        return StackLoader(
          inAsyncCall:
              billingProvider.loaderState == LoaderState.loading ? true : false,
          child: SingleChildScrollView(
            child: Container(
              // color: const Color.fromARGB(255, 240, 229, 198),
              margin: EdgeInsets.symmetric(horizontal: 20.w),
              child: Column(
                children: [
                  10.verticalSpace,
                  NormalBillingWidget(billingProvider: billingProvider),
                  Padding(
                    padding: EdgeInsets.symmetric(horizontal: 5.w),
                    child: Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        const Text(
                          "Do you want to schedule?",
                          style: TextStyle(color: Colors.black),
                        ),
                        PunnyamSwitch(
                          isOn: billingProvider.isScheduled,
                          onTap: (value) => billingProvider
                            ..updateSwitch(value)
                            ..updateBillingFormState(),
                        ),
                      ],
                    ),
                  ),
                  if (billingProvider.isScheduled)
                    Column(
                      children: [
                        10.verticalSpace,
                        billingProvider.loaderState == LoaderState.loading
                            ? const LoadingDropDown(
                                title: 'Schedule Type',
                              )
                            : CustomDropDownSearch(
                                labelText: 'Schedule Type',
                                // fill: true,
                                maxHeight: 220.h,
                                onChanged: (value) => billingProvider
                                  ..updateSheduleType(value)
                                  ..updateBillingFormState(),
                                items: List.generate(
                                    billingProvider.scheduleTypesList.length,
                                    (index) => billingProvider
                                        .scheduleTypesList[index]),
                              ),
                        10.verticalSpace,
                        if (billingProvider.scheduleTypes == "Daily")
                          DailyScheduleWidget(billingProvider: billingProvider),
                        if (billingProvider.scheduleTypes == "Weekly")
                          WeeklyScheduleWidget(
                              billingProvider: billingProvider),
                        if (billingProvider.scheduleTypes == "Monthly")
                          MonthlyScheduleWidget(
                              billingProvider: billingProvider),
                        if (billingProvider.scheduleTypes == "Other")
                          OtherScheduleWidget(billingProvider: billingProvider),
                        20.verticalSpace,
                      ],
                    ),
                  if (billingProvider.rateController.text.isNotEmpty)
                    Padding(
                      padding:
                          EdgeInsets.only(bottom: 20.h, left: 5.w, right: 5.w),
                      child: Container(
                        padding: EdgeInsets.all(15.w),
                        decoration: BoxDecoration(
                          color: Colors.orange.shade50,
                          borderRadius: BorderRadius.circular(10.r),
                          border: Border.all(
                              color: Colors.orange.shade300, width: 1.5),
                        ),
                        child: Column(
                          children: [
                            Row(
                              mainAxisAlignment: MainAxisAlignment.spaceBetween,
                              children: [
                                Text("Pooja Rate:",
                                    style: TextStyle(
                                        fontSize: 14.sp,
                                        color: Colors.grey.shade700)),
                                Text("₹${billingProvider.rateController.text}",
                                    style: TextStyle(
                                        fontSize: 14.sp,
                                        fontWeight: FontWeight.w600)),
                              ],
                            ),
                            if (billingProvider.prasadam &&
                                billingProvider.selectedPostalType != null) ...[
                              5.verticalSpace,
                              Row(
                                mainAxisAlignment:
                                    MainAxisAlignment.spaceBetween,
                                children: [
                                  Text("Postal Charge:",
                                      style: TextStyle(
                                          fontSize: 14.sp,
                                          color: Colors.grey.shade700)),
                                  Text(
                                      "₹${(billingProvider.selectedPostalType?.charge ?? 0) * (int.tryParse(billingProvider.postalCountController.text.trim()) ?? 1)}",
                                      style: TextStyle(
                                          fontSize: 14.sp,
                                          fontWeight: FontWeight.w600)),
                                ],
                              ),
                            ],
                            Divider(
                                height: 20.h,
                                thickness: 1,
                                color: Colors.orange.shade200),
                            Row(
                              mainAxisAlignment: MainAxisAlignment.spaceBetween,
                              children: [
                                Text("Total Amount:",
                                    style: TextStyle(
                                        fontSize: 16.sp,
                                        fontWeight: FontWeight.bold)),
                                Text(
                                  "₹${(double.tryParse(billingProvider.rateController.text) ?? 0) + (billingProvider.prasadam ? ((billingProvider.selectedPostalType?.charge ?? 0) * (int.tryParse(billingProvider.postalCountController.text.trim()) ?? 1)) : 0)}",
                                  style: TextStyle(
                                      fontSize: 18.sp,
                                      fontWeight: FontWeight.bold,
                                      color: Colors.orange.shade900),
                                ),
                              ],
                            ),
                          ],
                        ),
                      ),
                    ),
                  CommonButton(
                    title: "Save and Add Next",
                    gradient: const LinearGradient(colors: [
                      Color.fromARGB(255, 172, 144, 84),
                      Color.fromARGB(255, 172, 144, 84),
                      Color.fromARGB(255, 199, 165, 93)
                    ]),
                    colors: billingProvider.isBillingFormValidated
                        ? const Color.fromRGBO(216, 214, 195, 1)
                        : const Color.fromARGB(255, 237, 235, 235),
                    onPressed: billingProvider.isBillingFormValidated
                        ? () async {
                            FocusScope.of(context).unfocus();
                            BillingProvider.address = false;
                            await billingProvider.saveAndNextFunction();
                            // billingProvider.getStarIdFromName('Nodata');
                          }
                        : () {
                            Helpers.successToast("Field is Empty");
                          },
                  ),
                  // 10.verticalSpace,
                  CommonButton(
                      title: "Save and Preview",
                      colors: billingProvider.poojaDetailsList.isEmpty
                          ? billingProvider.isBillingFormValidated
                              ? const Color.fromRGBO(255, 229, 0, 1)
                              : const Color.fromARGB(255, 242, 233, 157)
                          : const Color.fromRGBO(255, 229, 0, 1),
                      onPressed: billingProvider.poojaDetailsList.isEmpty
                          ? billingProvider.isBillingFormValidated
                              ? () {
                                  FocusScope.of(context).unfocus();
                                  BillingProvider.address = false;
                                  billingProvider
                                      .saveAndPreviewFunction(context);
                                }
                              : () {
                                  Helpers.successToast("Field is Empty");
                                }
                          : () {
                              billingProvider.navigateToPreviewBill(context);
                            }),
                  30.verticalSpace,
                  Padding(
                      padding: EdgeInsets.only(
                          bottom: MediaQuery.of(context).viewInsets.bottom))
                ],
              ),
            ),
          ),
        );
      }),
    );
  }
}
