import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:punnyam/providers/billing_provider.dart';
import '../../../common/custom_drop_down_search.dart';
import '../../../common/date_picker.dart';
import '../../../services/provider_helper_class.dart';
import '../../../services/validation_helper.dart';
import '../../../widgets/punnyam_textfiled.dart';
import 'package:punnyam/screens/billing/widgets/daily_schedule_widget.dart';
import 'loading_dropdown.dart';

class OtherScheduleWidget extends StatelessWidget {
  const OtherScheduleWidget({Key? key, required this.billingProvider})
      : super(key: key);
  final BillingProvider billingProvider;
  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        billingProvider.loaderState == LoaderState.loading
            ? const LoadingDropDown(
                title: 'Select Special Star',
              )
            : CustomDropDownSearch(
                // fill: true,
                labelText: 'Select Special Star',
                isShowSearch: true,
                onChanged: (value) => billingProvider
                  ..getSpecialStarIdFromName(value)
                  ..updateBillingFormState(),
                items: List.generate(
                    billingProvider.specialStarList.length,
                    (index) =>
                        billingProvider.specialStarList[index].otherDetail ??
                        ''),
              ),
        10.verticalSpace,
        Row(
          children: [
            Expanded(
              child: PunnyamDatePicker(
                fill: true,
                title: billingProvider.fromDate?.split('-').reversed.join('-'),
                onChanged: (date) {
                  debugPrint('date $date');
                  billingProvider
                    ..updateFromDate(date)
                    ..updateBillingFormState();
                  // debugPrint(DateFormat.yMMMMd().format(DateTime.now()));
                },
              ),
            ),
            10.horizontalSpace,
            Expanded(
              child: PunnyamTextField(
                fill: true,
                hintText: "Months",
                inputFormatter: [FilteringTextInputFormatter.digitsOnly],
                textInputAction: TextInputAction.next,
                keyboardType: TextInputType.number,
                textEditingController: billingProvider.noOfMonthsController,
                hintStyle: TextStyle(
                  fontSize: 14.sp,
                  color: Colors.grey.shade600,
                ),
                onChanged: (value) {
                  billingProvider.updateValidationMessage(
                      validationTypes: ValidationTypes.qty,
                      validationMessage:
                          ValidationHelperClass.validateQty(value.trim()) ??
                              '');
                  billingProvider.updateBillingFormState();
                },
              ),
            ),
          ],
        ),
        10.verticalSpace,
        // Row(
        //   mainAxisAlignment: MainAxisAlignment.spaceBetween,
        //   children: [
        //     const Text("Do You Need Prasadam ?"),
        //     Checkbox(
        //         activeColor: const Color.fromRGBO(253, 95, 0, 1),
        //         value: billingProvider.prasadam,
        //         onChanged: (bool? val) async {
        //           await billingProvider.chnageprasadm(val ?? false);
        //           billingProvider.updateIsPrasadhamIncluded(val ?? false);
        //           if (val == true) {
        //             billingProvider.getShowAddress();
        //           }
        //           billingProvider.updateBillingFormState();
        //         })
        //   ],
        // ),
        // if (billingProvider.prasadam)
        //   AddressManagementWidget(billingProvider: billingProvider),
        // billingProvider.loaderState == LoaderState.loading
        //     ? const LoadingDropDown(
        //         title: 'Prasadam',
        //       )
        //     : CustomDropDownSearch(
        //         labelText: 'Prasadam',
        //         maxHeight: 100.h,
        //         onChanged: (value) => billingProvider
        //           ..updateIsPrasadhamIncluded(value)
        //           ..updateBillingFormState(),
        //         items: List.generate(billingProvider.prasadamList.length,
        //             (index) => billingProvider.prasadamList[index] ?? ''),
        //       ),
      ],
    );
  }
}
