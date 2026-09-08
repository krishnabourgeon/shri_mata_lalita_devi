import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:intl/intl.dart';
import 'package:provider/provider.dart';
import 'package:punnyam/common/appbar.dart';
import 'package:punnyam/common/common_button.dart';
import 'package:punnyam/common/custom_drop_down_search.dart';
import 'package:punnyam/providers/billing_provider.dart';
import 'package:punnyam/screens/billing/widgets/loading_dropdown.dart';
import 'package:punnyam/services/network/helpers.dart';
import 'package:punnyam/services/provider_helper_class.dart';
import 'package:punnyam/services/validation_helper.dart';
import 'package:punnyam/widgets/stack_loader.dart';

/// A donation is just a regular booking under the special "DONATION" deity
/// — BillingProvider.getDeityIdFromName already special-cases that name to
/// free up the rate field (see `ratefield`) — so this screen drives
/// BillingProvider into that state and rides the exact same save-bill /
/// Razorpay pipeline as pooja billing instead of needing its own backend.
/// "Purpose" below is the pooja list under the DONATION deity; "Amount" is
/// the rate field.
class DonationScreen extends StatefulWidget {
  const DonationScreen({super.key});

  @override
  State<DonationScreen> createState() => _DonationScreenState();
}

class _DonationScreenState extends State<DonationScreen> {
  final FocusNode _focus = FocusNode();

  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addPostFrameCallback((_) async {
      final billingProvider = context.read<BillingProvider>();

      // Start from a clean slate — BillingProvider is shared app-wide, so
      // without this any values left over from a previous booking would
      // show up here too.
      billingProvider.clearValues();
      billingProvider.poojaDetailsList.clear();
      billingProvider.previewDetailsList.clear();

      if (billingProvider.starsList.isEmpty) {
        await billingProvider.getStars();
      }
      if (billingProvider.deitiesList.isEmpty) {
        await billingProvider.getDeities();
      }
      await billingProvider.getDeityIdFromName('DONATION');
      await billingProvider.getPoojas();
      billingProvider
          .updateFromDate(DateFormat('y-MM-dd').format(DateTime.now()));
      billingProvider.updateBillingFormState();
    });
  }

  @override
  void dispose() {
    _focus.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      resizeToAvoidBottomInset: true,
      appBar: Customappbar(
        text: "Donation",
        ontap: () => Navigator.of(context).pop(),
      ),
      body: Consumer<BillingProvider>(builder: (context, billingProvider, _) {
        return StackLoader(
          inAsyncCall:
              billingProvider.loaderState == LoaderState.loading ? true : false,
          child: SingleChildScrollView(
            padding: EdgeInsets.only(
              left: 20.w,
              right: 20.w,
              bottom: MediaQuery.of(context).viewInsets.bottom,
            ),
            child: Column(
              children: [
                20.verticalSpace,
                SizedBox(
                  height: 50.h,
                  child: TextField(
                    focusNode: _focus,
                    controller: billingProvider.nameController,
                    inputFormatters: [
                      FilteringTextInputFormatter.allow(RegExp("[a-z A-Z]"))
                    ],
                    onChanged: (value) =>
                        billingProvider.updateBillingFormState(),
                    decoration: InputDecoration(
                      enabledBorder: OutlineInputBorder(
                        borderRadius: BorderRadius.circular(30),
                        borderSide: const BorderSide(color: Colors.grey),
                      ),
                      focusedBorder: OutlineInputBorder(
                        borderRadius: BorderRadius.circular(30),
                        borderSide: const BorderSide(color: Colors.grey),
                      ),
                      labelText: 'Name',
                      labelStyle:
                          TextStyle(color: Colors.grey, fontSize: 14.sp),
                      border: OutlineInputBorder(
                        borderRadius: BorderRadius.circular(30.r),
                      ),
                    ),
                  ),
                ),
                10.verticalSpace,
                billingProvider.loaderState == LoaderState.loading
                    ? const LoadingDropDown(title: 'Select Star')
                    : CustomDropDownSearch(
                        labelText: 'Select Star',
                        selected: billingProvider.starName,
                        isShowSearch: true,
                        onChanged: (value) {
                          _focus.unfocus();
                          billingProvider
                            ..getStarIdFromName(value)
                            ..updateBillingFormState();
                        },
                        items: List.generate(
                            billingProvider.starsList.length,
                            (index) =>
                                billingProvider.starsList[index].nameEng ??
                                ''),
                      ),
                10.verticalSpace,
                billingProvider.btnLoader
                    ? const LoadingDropDown(title: 'Purpose')
                    : CustomDropDownSearch(
                        labelText: 'Purpose',
                        selected: billingProvider.poojaName,
                        isShowSearch: true,
                        onChanged: (value) {
                          _focus.unfocus();
                          // getPoojaIdFromName pulls that purpose's
                          // configured rate into the amount field via
                          // updateRate() — donation amount is always
                          // manually typed, not tied to the purpose, so
                          // clear it back out right after.
                          final typedAmount = billingProvider.rateController.text;
                          billingProvider.getPoojaIdFromName(value);
                          billingProvider.rateController.text = typedAmount;
                          billingProvider.updateBillingFormState();
                        },
                        items: List.generate(
                            billingProvider.poojaDataList.length,
                            (index) =>
                                billingProvider.poojaDataList[index].name ??
                                ''),
                      ),
                10.verticalSpace,
                SizedBox(
                  height: 50.h,
                  child: TextField(
                    enabled: BillingProvider.ratefield,
                    controller: billingProvider.rateController,
                    keyboardType: TextInputType.number,
                    textInputAction: TextInputAction.done,
                    onChanged: (value) => billingProvider
                      ..updateValidationMessage(
                          validationTypes: ValidationTypes.rate,
                          validationMessage:
                              ValidationHelperClass.validateRate(
                                      value.trim()) ??
                                  '')
                      ..updateBillingFormState(),
                    decoration: InputDecoration(
                      enabledBorder: OutlineInputBorder(
                        borderRadius: BorderRadius.circular(30),
                        borderSide: const BorderSide(color: Colors.grey),
                      ),
                      disabledBorder: OutlineInputBorder(
                        borderRadius: BorderRadius.circular(30),
                        borderSide: const BorderSide(color: Colors.grey),
                      ),
                      focusedBorder: OutlineInputBorder(
                        borderRadius: BorderRadius.circular(30.r),
                        borderSide: const BorderSide(color: Colors.grey),
                      ),
                      labelText: 'Amount',
                      labelStyle:
                          TextStyle(color: Colors.grey, fontSize: 14.sp),
                      border: OutlineInputBorder(
                        borderRadius: BorderRadius.circular(30.r),
                      ),
                    ),
                  ),
                ),
                if (!BillingProvider.ratefield)
                  Padding(
                    padding: EdgeInsets.only(top: 6.h),
                    child: Align(
                      alignment: Alignment.centerLeft,
                      child: Text(
                        'Select a purpose to enter an amount',
                        style: TextStyle(
                            fontSize: 12.sp, color: Colors.grey.shade600),
                      ),
                    ),
                  ),
                30.verticalSpace,
                CommonButton(
                  title: "Donate",
                  colors: billingProvider.isBillingFormValidated
                      ? const Color.fromRGBO(255, 229, 0, 1)
                      : const Color.fromARGB(255, 242, 233, 157),
                  onPressed: billingProvider.isBillingFormValidated
                      ? () {
                          FocusScope.of(context).unfocus();
                          BillingProvider.address = false;
                          billingProvider.saveAndPreviewFunction(context);
                        }
                      : () {
                          Helpers.successToast("Please fill all fields");
                        },
                ),
                20.verticalSpace,
              ],
            ),
          ),
        );
      }),
    );
  }
}
