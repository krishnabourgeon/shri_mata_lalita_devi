import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:provider/provider.dart';
import 'package:punnyam/providers/billing_provider.dart';

import 'package:punnyam/screens/billing/widgets/preview_bill_row_widget.dart';
import 'package:punnyam/screens/home/home.dart';
import 'package:punnyam/services/network/helpers.dart';
import 'package:punnyam/services/validation_helper.dart';
import 'package:punnyam/widgets/punnyam_textfiled.dart';

import '../../../models/save_bill_body.dart';

class PreviewBillTile extends StatelessWidget {
  const PreviewBillTile(
      {Key? key, required this.previewBillProvider, required this.trans})
      : super(key: key);
  final BillingProvider previewBillProvider;
  final TextEditingController trans;

  @override
  Widget build(BuildContext context) {
    return SingleChildScrollView(
      child: Container(
        padding: EdgeInsets.symmetric(horizontal: 20.w),
        child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
          const Row(
            children: [
              Text(
                "Total Amount",
                style: TextStyle(fontWeight: FontWeight.w500),
              )
            ],
          ),
          SizedBox(
            height: 5.h,
          ),
          PunnyamTextField(
            hintText: "Total Rate",
            fill: true,
            isEnabled: false,
            textEditingController:
                context.read<BillingProvider>().totalRateController,
            textInputAction: TextInputAction.next,
            keyboardType: TextInputType.number,
            onChanged: (value) => context
                .read<BillingProvider>()
                .updateValidationMessage(
                    validationTypes: ValidationTypes.totalRate,
                    validationMessage:
                        ValidationHelperClass.validateRate(value.trim()) ?? ''),
          ),
          // 10.verticalSpace,
          // PunnyamTextField(
          //   hintText: "paid Amount",
          //   textInputAction: TextInputAction.done,
          //   keyboardType: TextInputType.number,
          //   textEditingController:
          //       context.read<BillingProvider>().paidAmountController,
          //   hintStyle: TextStyle(
          //     fontSize: 14.sp,
          //     // fontWeight: FontWeight.bold,
          //     color: Colors.grey.shade600,
          //   ),
          //   onChanged: (value) => context.read<BillingProvider>()
          //     ..updateValidationMessage(
          //         validationTypes: ValidationTypes.paidAmount,
          //         validationMessage: ValidationHelperClass.validatePaidAmount(
          //                 value.trim(),
          //                 int.parse(
          //                     previewBillProvider.totalRateController.text)) ??
          //             '')
          //     ..updatePreviewBillingFormValidated(),
          // ),
          10.verticalSpace,
          // if (context.read<BillingProvider>().paidAmountErrorMessage != null)

          //   10.verticalSpace,
          // CustomDropDownSearch(
          //   labelText: previewBillProvider.paymentMode ?? "Select Payment Mode",
          //   maxHeight: 170.h,
          //   labelColor: Colors.black,
          //   onChanged: (value) => previewBillProvider
          //     ..updatePaymentMode(value)
          //     ..updatePaymentModeId()
          //     ..updateBillingFormState(),
          //   items: List.generate(
          //       previewBillProvider.paymentModeDataList.length,
          //       (index) =>
          //           previewBillProvider.paymentModeDataList[index].name ?? ''),
          // ),
          // 10.verticalSpace,
          // previewBillProvider.paymentModeId == 6 ||
          //         previewBillProvider.paymentMode == 'QR Code'
          //     ? PunnyamTextField(
          //         hintText: "Transaction Id",
          //         textEditingController: trans,
          //         textInputAction: TextInputAction.done,
          //         keyboardType: TextInputType.text,
          //         isEnabled: true,
          //         hintStyle: TextStyle(
          //           fontSize: 14.sp,
          //           // fontWeight: FontWeight.bold,
          //           color: Colors.grey.shade600,
          //         ),
          //       )
          //     : const SizedBox(),
          ListView.builder(
            physics: const NeverScrollableScrollPhysics(),
            padding: EdgeInsets.only(bottom: 150.h),
            itemCount: previewBillProvider.previewDetailsList.length,
            shrinkWrap: true,
            itemBuilder: (context, index) {
              PoojaDetails poojaDetails =
                  previewBillProvider.previewDetailsList[index];
              return Container(
                width: double.maxFinite,
                margin: EdgeInsets.symmetric(vertical: 10.h),
                padding: EdgeInsets.symmetric(vertical: 20.h, horizontal: 20.w),
                decoration: BoxDecoration(
                    // color: ColorPalette.orange,
                    border: Border.all(),
                    borderRadius: BorderRadius.circular(20.r)),
                child: Column(
                  children: [
                    _PreviewBillButton(onTap: () async {
                      previewBillProvider
                        ..removeFromPoojaList(index,
                            onSuccess: () => Helpers.successToast(
                                'Item removed successfully...!'))
                        ..updateRate();

                      if (previewBillProvider.previewDetailsList.isEmpty) {
                        previewBillProvider.previewDetailsList.clear();
                        previewBillProvider.poojaDetailsList.clear();
                        Navigator.pushAndRemoveUntil(
                          context,
                          MaterialPageRoute(builder: (context) => const Home()),
                          (route) => route.isFirst,
                        );
                      }
                    }),
                    PreviewBillRowWidget(
                      labelText: 'Name',
                      valueText: poojaDetails.name ?? 'Customer',
                    ),

                    5.verticalSpace,
                    poojaDetails.address == null
                        ? const SizedBox()
                        : Column(
                            children: [
                              PreviewBillRowWidget(
                                labelText: 'Address',
                                valueText: poojaDetails.address ?? '',
                              ),
                              5.verticalSpace,
                              if (poojaDetails.deliveryMode != null)
                                PreviewBillRowWidget(
                                  labelText: 'Delivery Mode',
                                  valueText: poojaDetails.deliveryMode!,
                                ),
                              if (poojaDetails.deliveryMode != null)
                                5.verticalSpace,
                              if (poojaDetails.postalAmount != null)
                                PreviewBillRowWidget(
                                  labelText: 'Delivery Charge',
                                  valueText: "₹${poojaDetails.postalAmount}",
                                ),
                              if (poojaDetails.postalAmount != null)
                                5.verticalSpace,
                              if (poojaDetails.country != null)
                                PreviewBillRowWidget(
                                  labelText: 'Country',
                                  valueText: poojaDetails.country!,
                                ),
                              if (poojaDetails.country != null) 5.verticalSpace,
                            ],
                          ),

                    5.verticalSpace,
                    PreviewBillRowWidget(
                      labelText: 'Star',
                      valueText: poojaDetails.star ?? '',
                    ),
                    5.verticalSpace,
                    PreviewBillRowWidget(
                      labelText: 'Deity',
                      valueText: poojaDetails.deity ?? '',
                    ),
                    5.verticalSpace,
                    // if (poojaDetails.specialStarId != null)
                    //   PreviewBillRowWidget(
                    //     labelText: 'Special Star',
                    //     valueText: poojaDetails.specialStar ?? '',
                    //   ),
                    // if (poojaDetails.specialStarId != null) 5.verticalSpace,
                    PreviewBillRowWidget(
                      labelText: 'Pooja',
                      valueText: poojaDetails.pooja ?? '',
                    ),
                    5.verticalSpace,
                    PreviewBillRowWidget(
                      labelText: 'Qty',
                      valueText: poojaDetails.qty.toString(),
                    ),
                    5.verticalSpace,
                    PreviewBillRowWidget(
                      labelText: 'Rate',
                      valueText: poojaDetails.rate.toString(),
                    ),
                    5.verticalSpace,
                    PreviewBillRowWidget(
                      labelText: 'Date',
                      valueText: poojaDetails.fromDate
                              ?.split('-')
                              .reversed
                              .join('-') ??
                          'N/A',
                    )
                  ],
                ),
              );
            },
          ),
        ]),
      ),
    );
  }
}

class _PreviewBillButton extends StatefulWidget {
  const _PreviewBillButton({Key? key, required this.onTap}) : super(key: key);

  final Future<void> Function() onTap;
  @override
  _PreviewBillButtonState createState() => _PreviewBillButtonState();
}

class _PreviewBillButtonState extends State<_PreviewBillButton> {
  bool isLoading = false;
  @override
  Widget build(BuildContext context) {
    return InkWell(
      splashColor: Colors.white,
      onTap: onTap,
      child: Align(
        alignment: Alignment.topRight,
        child: Container(
          height: 50.h,
          width: 90.w,
          alignment: Alignment.center,
          decoration: BoxDecoration(
              border: Border.all(color: Colors.red),
              color: Colors.white,
              borderRadius: BorderRadius.circular(15.r)),
          child: isLoading
              ? Center(
                  child: SizedBox(
                    height: 17,
                    width: 17,
                    child: CircularProgressIndicator(
                      strokeWidth: 3.r,
                    ),
                  ),
                )
              : const Text('Remove'),
        ),
      ),
    );
  }

  onTap() async {
    if (!isLoading) {
      setState(() {
        isLoading = true;
      });
      Future.delayed(
        const Duration(seconds: 1),
        () async => await widget.onTap().then((value) => isLoading = false),
      );
    }
  }
}
