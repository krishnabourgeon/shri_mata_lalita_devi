import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:provider/provider.dart';
import 'package:punnyam/common/custom_drop_down_search.dart';
import 'package:punnyam/common/date_picker.dart';
import 'package:punnyam/providers/billing_provider.dart';
import 'package:punnyam/screens/billing/widgets/loading_dropdown.dart';
import 'package:punnyam/services/provider_helper_class.dart';
import 'package:punnyam/services/validation_helper.dart';
import '../../../models/dieties_response_model.dart';
import '../../../widgets/punnyam_textfiled.dart';

class NormalBillingWidget extends StatefulWidget {
  const NormalBillingWidget({Key? key, required this.billingProvider})
      : super(key: key);
  final BillingProvider billingProvider;
  @override
  State<NormalBillingWidget> createState() => _NormalBillingWidgetState();
}

class _NormalBillingWidgetState extends State<NormalBillingWidget> {
  FocusNode focus = FocusNode();
  @override
  Widget build(BuildContext context) {
    return Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
      SizedBox(
        height: 20.h,
      ),
      SizedBox(
        height: 50.h,
        child: TextField(
          focusNode: focus,
          onChanged: (value) {
            widget.billingProvider.updateBillingFormState();
          },
          controller: widget.billingProvider.nameController,
          inputFormatters: [
            FilteringTextInputFormatter.allow(RegExp("[a-z A-Z]"))
          ],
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
            labelStyle: TextStyle(color: Colors.grey, fontSize: 14.sp),
            border: OutlineInputBorder(
              borderRadius: BorderRadius.circular(30.r),
            ),
          ),
        ),
      ),
      // SizedBox(
      //   height: 50.h,
      //   child: PunnyamTextField(
      //       hintText: "Name",

      //       // height: 40.h,
      //       textEditingController: widget.billingProvider.nameController,
      //       inputFormatter: [
      //         FilteringTextInputFormatter.allow(RegExp("[a-z A-Z]"))
      //       ],
      //       keyboardType: TextInputType.name,
      //       hintStyle: TextStyle(
      //         fontSize: 13.5.sp,
      //         fontWeight: FontWeight.normal,
      //         color: Colors.grey.shade600,
      //       ),
      //       onChanged: (value) {
      //         widget.billingProvider.updateBillingFormState();
      //       }
      //       // => widget.billingProvider.updateValidationMessage(
      //       //     validationTypes: ValidationTypes.name,
      //       //     validationMessage:
      //       //         ValidationHelperClass.validateName(value.trim()) ?? ''),
      //       ),
      // ),
      10.verticalSpace,
      if (widget.billingProvider.nameErrorMessage != null) 10.verticalSpace,
      widget.billingProvider.loaderState == LoaderState.loading
          ? const LoadingDropDown(
              title: 'Select Star',
            )
          : CustomDropDownSearch(
              labelText: 'Select Star',
              selected: widget.billingProvider.starName,
              isShowSearch: true,
              onChanged: (value) {
                focus.unfocus();
                FocusScope.of(context).unfocus();
                widget.billingProvider
                  ..getStarIdFromName(value)
                  ..updateBillingFormState();
              },
              items: List.generate(
                  widget.billingProvider.starsList.length,
                  (index) =>
                      widget.billingProvider.starsList[index].nameEng ?? ''),
            ),
      10.verticalSpace,
      widget.billingProvider.loaderState == LoaderState.loading
          ? const LoadingDropDown(
              title: 'Select Deity',
            )
          : Selector<BillingProvider, List<DeitiesData>>(
              selector: (context, billingProvider) =>
                  billingProvider.deitiesList,
              builder: (context, value, child) {
                debugPrint('value ${value.length}');
                return CustomDropDownSearch(
                  labelText: 'Select Deity',
                  selected: widget.billingProvider.deityname,
                  isShowSearch: true,
                  onChanged: (value) {
                    focus.unfocus();
                    widget.billingProvider
                      ..poojaName = null
                      ..getDeityIdFromName(value)
                      ..getPoojas(isEnableBtnLoader: true)
                      // ..ayyapanpooja(value)
                      ..updateBillingFormState();
                  },
                  // items: List.generate(value.length, (index) {
                  //   return value[index].name ?? '';
                  // }),
                  items: value
                      .where(
                          (deity) => (deity.name ?? '').toLowerCase() != 'donation')
                      .map((deity) => deity.name ?? '')
                      .toList(),
                );
              }),
      10.verticalSpace,
      widget.billingProvider.btnLoader
          ? Container(
              height: 45.h,
              width: double.maxFinite,
              padding: EdgeInsets.symmetric(horizontal: 15.w),
              decoration: BoxDecoration(
                borderRadius: BorderRadius.circular(40.r),
                color: Colors.grey.shade200,
              ),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Text(
                    'Select Pooja',
                    style: TextStyle(
                      color: Colors.grey.shade600,
                    ),
                  ),
                  SizedBox(
                    height: 15.h,
                    width: 15.w,
                    child: CircularProgressIndicator(
                      strokeWidth: 2.r,
                    ),
                  ),
                ],
              ),
            )
          : CustomDropDownSearch(
              labelText: 'Select Pooja',
              selected: widget.billingProvider.poojaName,
              isShowSearch: true,
              onChanged: (value) {
                focus.unfocus();
                widget.billingProvider
                  ..getPoojaIdFromName(value)
                  ..updateBillingFormState();
              },
              items: List.generate(
                  widget.billingProvider.poojaDataList.length,
                  (index) =>
                      widget.billingProvider.poojaDataList[index].name ?? ''),
            ),
      10.verticalSpace,
      widget.billingProvider.poojacountrow == 2
          ? Column(children: [
              PunnyamTextField(
                  hintText: "Customer",
                  height: 45.h,
                  textEditingController: widget.billingProvider.nameController2,
                  inputFormatter: [
                    FilteringTextInputFormatter.allow(RegExp("[a-zA-Z]"))
                  ],
                  keyboardType: TextInputType.name,
                  hintStyle: TextStyle(
                    fontSize: 13.5.sp,
                    fontWeight: FontWeight.normal,
                    color: Colors.black,
                  ),
                  onChanged: (value) {
                    focus.unfocus();
                    widget.billingProvider.updateBillingFormState();
                  }),
              if (widget.billingProvider.nameErrorMessage != null)
                // ValidationWidget(
                //     validationMessage:
                //         widget.billingProvider.nameErrorMessage ?? ''),
                10.verticalSpace,
              widget.billingProvider.loaderState == LoaderState.loading
                  ? const LoadingDropDown(
                      title: 'Select Star',
                    )
                  : CustomDropDownSearch(
                      labelText: 'Nodata',
                      labelColor: Colors.black,
                      isShowSearch: true,
                      onChanged: (value) {
                        focus.unfocus();
                        // FocusScopeNode currentFocus = FocusScope.of(context);

                        widget.billingProvider
                          ..getStarIdFromName1(value)
                          ..updateBillingFormState();
                      },
                      items: List.generate(
                          widget.billingProvider.starsList.length,
                          (index) =>
                              widget.billingProvider.starsList[index].nameEng ??
                              ''),
                    ),
              10.verticalSpace,
            ])
          : const SizedBox(),
      !widget.billingProvider.isScheduled
          ? PunnyamDatePicker(
              title: widget.billingProvider.fromDate
                  ?.split('-')
                  .reversed
                  .join('-'),
              isFromDate: false,
              onChanged: (date) {
                focus.unfocus();
                debugPrint('date $date');
                widget.billingProvider
                  ..updateFromDate(date)
                  ..updateBillingFormState();

                // debugPrint(DateFormat.yMMMMd().format(DateTime.now()));
              },
            )
          : const SizedBox.shrink(),
      !widget.billingProvider.isScheduled ? 10.verticalSpace : 0.verticalSpace,
      Row(
        children: [
          Flexible(
              child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              SizedBox(
                height: 50.h,
                child: TextField(
                  onChanged: (value) {
                    widget.billingProvider.updateValidationMessage(
                        validationTypes: ValidationTypes.qty,
                        validationMessage:
                            ValidationHelperClass.validateQty(value.trim()) ??
                                '');
                    widget.billingProvider
                      ..updateRate()
                      ..updateBillingFormState();
                  },
                  keyboardType: TextInputType.number,
                  controller: widget.billingProvider.qtyController,
                  inputFormatters: [FilteringTextInputFormatter.digitsOnly],
                  decoration: InputDecoration(
                    enabledBorder: OutlineInputBorder(
                      borderRadius: BorderRadius.circular(30),
                      borderSide: const BorderSide(color: Colors.grey),
                    ),
                    focusedBorder: OutlineInputBorder(
                      borderRadius: BorderRadius.circular(30),
                      borderSide: const BorderSide(color: Colors.grey),
                    ),
                    labelText: 'Qty',
                    labelStyle: TextStyle(color: Colors.grey, fontSize: 14.sp),
                    border: OutlineInputBorder(
                      borderRadius: BorderRadius.circular(30.r),
                    ),
                  ),
                ),
              ),
              // PunnyamTextField(
              //   hintText: "Qty",
              //   height: 45.h,
              //   inputFormatter: [FilteringTextInputFormatter.digitsOnly],
              //   textInputAction: TextInputAction.next,
              //   keyboardType: TextInputType.number,
              //   isEnabled: BillingProvider.ratefield == true ? false : true,
              //   textEditingController: widget.billingProvider.qtyController,
              //   hintStyle: TextStyle(
              //     fontSize: 14.sp,
              //     color: Colors.grey.shade600,
              //   ),
              //   onChanged: (value) {
              //     widget.billingProvider.updateValidationMessage(
              //         validationTypes: ValidationTypes.qty,
              //         validationMessage:
              //             ValidationHelperClass.validateQty(value.trim()) ??
              //                 '');
              //     widget.billingProvider
              //       ..updateRate()
              //       ..updateBillingFormState();
              //   },
              // ),
            ],
          )),
          10.horizontalSpace,
          Flexible(
              child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              SizedBox(
                height: 50.h,
                child: TextField(
                  enabled: BillingProvider.ratefield == true ? true : false,
                  onChanged: (value) => widget.billingProvider
                      .updateValidationMessage(
                          validationTypes: ValidationTypes.rate,
                          validationMessage: ValidationHelperClass.validateRate(
                                  value.trim()) ??
                              ''),
                  controller: widget.billingProvider.rateController,
                  textInputAction: TextInputAction.done,
                  keyboardType: TextInputType.number,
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
                    labelText: 'Rate',
                    labelStyle: TextStyle(color: Colors.grey, fontSize: 14.sp),
                    border: OutlineInputBorder(
                      borderRadius: BorderRadius.circular(30.r),
                    ),
                  ),
                ),
              ),
              // PunnyamTextField(
              //   hintText: "Rate",
              //   height: 45.h,
              //   textEditingController: widget.billingProvider.rateController,
              //   textInputAction: TextInputAction.done,
              //   keyboardType: TextInputType.number,
              //   isEnabled: BillingProvider.ratefield == true ? true : false,
              //   hintStyle: TextStyle(
              //     fontSize: 14.sp,
              //     color: Colors.grey.shade600,
              //   ),
              //   onChanged: (value) => widget.billingProvider
              //       .updateValidationMessage(
              //           validationTypes: ValidationTypes.rate,
              //           validationMessage:
              //               ValidationHelperClass.validateRate(value.trim()) ??
              //                   ''),
              // ),
            ],
          )),
        ],
      ),
      10.verticalSpace,
      // BillingProvider.address
      //     ? const SizedBox()
      //     : Row(
      //         mainAxisAlignment: MainAxisAlignment.end,
      //         children: [
      //           InkWell(
      //             onTap: () {
      //               setState(() {
      //                 BillingProvider.address = true;
      //               });
      //             },
      //             child: Container(
      //               height: 40.h,
      //               width: 100.w,
      //               decoration: BoxDecoration(
      //                   borderRadius: BorderRadius.circular(10),
      //                   color: Colors.grey),
      //               child: const Center(child: Text("Add address")),
      //             ),
      //           ),
      //         ],
      //       ),
      // BillingProvider.address
      //     ? PunnyamTextField(
      //         hintText: "Address",
      //         height: 45.h,
      //         textEditingController: widget.billingProvider.addressController,
      //         keyboardType: TextInputType.text,
      //         hintStyle: TextStyle(
      //           fontSize: 14.sp,
      //           color: Colors.grey.shade600,
      //         ),
      //         // onChanged: (value) => widget.billingProvider
      //         //     .updateValidationMessage(
      //         //         validationTypes: ValidationTypes.name,
      //         //         validationMessage:
      //         //             ValidationHelperClass.validateName(value.trim()) ??
      //         //                 ''),
      //       )
      //     : const SizedBox(),
    ]);
  }
}
