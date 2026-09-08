import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:punnyam/providers/billing_provider.dart';
import '../../../common/date_picker.dart';
import '../../../services/validation_helper.dart';
import '../../../widgets/punnyam_textfiled.dart';
import '../../../common/custom_drop_down_search.dart';

class DailyScheduleWidget extends StatelessWidget {
  const DailyScheduleWidget({Key? key, required this.billingProvider})
      : super(key: key);
  final BillingProvider billingProvider;
  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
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
                hintText: "Days",
                inputFormatter: [FilteringTextInputFormatter.digitsOnly],
                textInputAction: TextInputAction.next,
                keyboardType: TextInputType.number,
                textEditingController: billingProvider.noOfDaysController,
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
            )
          ],
        ),
        10.verticalSpace,
        // Row(
        //   mainAxisAlignment: MainAxisAlignment.spaceBetween,
        //   children: [
        //     const Text(
        //       "Do You Need Prasadam ?",
        //       style: TextStyle(fontWeight: FontWeight.w600),
        //     ),
        //     Checkbox(
        //       activeColor: const Color.fromRGBO(253, 95, 0, 1),
        //       value: billingProvider.prasadam,
        //       onChanged: (bool? val) async {
        //         await billingProvider.chnageprasadm(val ?? false);
        //         billingProvider.updateIsPrasadhamIncluded(val ?? false);
        //         if (val == true) {
        //           billingProvider.getShowAddress();
        //         }
        //         billingProvider.updateBillingFormState();
        //       },
        //     )
        //   ],
        // ),
        // if (billingProvider.prasadam)
        //   AddressManagementWidget(billingProvider: billingProvider),
      ],
    );
  }
}

class AddressManagementWidget extends StatelessWidget {
  final BillingProvider billingProvider;

  const AddressManagementWidget({Key? key, required this.billingProvider})
      : super(key: key);

  @override
  Widget build(BuildContext context) {
    return AnimatedContainer(
      duration: const Duration(milliseconds: 300),
      curve: Curves.easeInOut,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          10.verticalSpace,
          Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              // 1. Postal Count
              _buildAddressField(
                controller: billingProvider.postalCountController,
                hintText: "Postal Count",
                keyboardType: TextInputType.number,
                inputFormatters: [
                  FilteringTextInputFormatter.digitsOnly,
                ],
                billingProvider: billingProvider,
              ),
              10.verticalSpace,
              // 2. Select Your Country
              if (billingProvider.countriesResponse != null)
                Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Padding(
                      padding: EdgeInsets.only(bottom: 8.h),
                      child: Text(
                        "Select Your Country",
                        style: TextStyle(
                          fontWeight: FontWeight.w600,
                          fontSize: 14.sp,
                          color: Colors.grey.shade800,
                        ),
                      ),
                    ),
                    CustomDropDownSearch(
                      labelText: 'Country',
                      items: billingProvider.countriesResponse!.data,
                      selected: billingProvider.selectedCountry,
                      onChanged: (value) {
                        billingProvider.updateSelectedCountry(value);
                        billingProvider.updateBillingFormState();
                      },
                      isShowSearch: true,
                    ),
                    10.verticalSpace,
                  ],
                ),
              // 3. Select Type of Delivery
              if (billingProvider.postalChargesResponse != null)
                Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Padding(
                      padding: EdgeInsets.only(bottom: 8.h),
                      child: Text(
                        "Select Type of Delivery",
                        style: TextStyle(
                          fontWeight: FontWeight.w600,
                          fontSize: 14.sp,
                          color: Colors.grey.shade800,
                        ),
                      ),
                    ),
                    CustomDropDownSearch(
                      labelText: 'Mode of Delivery',
                      items: billingProvider.postalChargesResponse!.data
                          .where((e) {
                            if (billingProvider.selectedCountry != null) {
                              if (billingProvider.selectedCountry!
                                      .toLowerCase() !=
                                  'india') {
                                return e.name.toLowerCase().contains('airmail');
                              } else {
                                return e.name
                                        .toLowerCase()
                                        .contains('normal') ||
                                    e.name.toLowerCase().contains('speed');
                              }
                            }
                            return true;
                          })
                          .map((e) => e.name)
                          .toList(),
                      selected: billingProvider.selectedPostalType?.name,
                      onChanged: (value) {
                        final selected = billingProvider
                            .postalChargesResponse!.data
                            .firstWhere((e) => e.name == value);
                        billingProvider.updateSelectedPostalType(selected);
                        billingProvider.updateBillingFormState();
                      },
                    ),
                    if (billingProvider.selectedPostalType != null)
                      Padding(
                        padding: EdgeInsets.only(top: 4.h, left: 12.w),
                        child: Text(
                          "Delivery Charge: ₹${billingProvider.selectedPostalType!.charge}",
                          style: TextStyle(
                            fontSize: 12.sp,
                            fontWeight: FontWeight.w600,
                            color: Colors.orange.shade800,
                          ),
                        ),
                      ),
                    10.verticalSpace,
                  ],
                ),
            ],
          ),
          if (billingProvider.showAddress != null &&
              !billingProvider.isEditingAddress)
            Container(
              width: double.infinity,
              padding: EdgeInsets.all(12.w),
              decoration: BoxDecoration(
                color: Colors.orange.shade50,
                borderRadius: BorderRadius.circular(12.r),
                border: Border.all(color: Colors.orange.shade200),
              ),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Text(
                        "Previous Delivery Address",
                        style: TextStyle(
                          fontWeight: FontWeight.bold,
                          fontSize: 13.sp,
                          color: Colors.orange.shade900,
                        ),
                      ),
                      TextButton.icon(
                        onPressed: () =>
                            billingProvider.toggleEditingAddress(true),
                        icon: Icon(Icons.edit, size: 14.sp),
                        label: Text(
                          "Edit",
                          style: TextStyle(fontSize: 12.sp),
                        ),
                        style: TextButton.styleFrom(
                          foregroundColor: Colors.orange.shade800,
                          padding: EdgeInsets.zero,
                          minimumSize: Size.zero,
                          tapTargetSize: MaterialTapTargetSize.shrinkWrap,
                        ),
                      ),
                    ],
                  ),
                  6.verticalSpace,
                  Text(
                    billingProvider.addressController.text,
                    style: TextStyle(
                      fontSize: 14.sp,
                      color: Colors.grey.shade800,
                      height: 1.4,
                    ),
                  ),
                ],
              ),
            )
          else
            Column(
              children: [
                Padding(
                  padding: EdgeInsets.only(bottom: 8.h),
                  child: Text(
                    "Enter Delivery Address",
                    style: TextStyle(
                      fontWeight: FontWeight.w600,
                      fontSize: 14.sp,
                      color: Colors.grey.shade800,
                    ),
                  ),
                ),
                _buildAddressField(
                  controller: billingProvider.nameController,
                  hintText: "Name",
                  billingProvider: billingProvider,
                ),
                10.verticalSpace,
                _buildAddressField(
                  controller: billingProvider.mobileNumberController,
                  hintText: "Phone",
                  billingProvider: billingProvider,
                ),
                10.verticalSpace,
                _buildAddressField(
                  controller: billingProvider.houseController,
                  hintText: "House Name / No.",
                  billingProvider: billingProvider,
                ),
                10.verticalSpace,
                _buildAddressField(
                  controller: billingProvider.streetController,
                  hintText: "Street / Locality",
                  billingProvider: billingProvider,
                ),
                10.verticalSpace,
                _buildAddressField(
                  controller: billingProvider.postController,
                  hintText: "Post Office",
                  billingProvider: billingProvider,
                ),
                10.verticalSpace,
                Row(
                  children: [
                    Expanded(
                      child: _buildAddressField(
                        controller: billingProvider.districtController,
                        hintText: "District",
                        billingProvider: billingProvider,
                      ),
                    ),
                    10.horizontalSpace,
                    Expanded(
                      child: _buildAddressField(
                        controller: billingProvider.stateController,
                        hintText: "State",
                        billingProvider: billingProvider,
                      ),
                    ),
                  ],
                ),
                10.verticalSpace,
                _buildAddressField(
                  controller: billingProvider.pincodeController,
                  hintText: "PIN Code",
                  keyboardType: TextInputType.number,
                  inputFormatters: [
                    FilteringTextInputFormatter.digitsOnly,
                    LengthLimitingTextInputFormatter(6),
                  ],
                  billingProvider: billingProvider,
                ),
                10.verticalSpace,
                if (billingProvider.showAddress != null)
                  TextButton(
                    onPressed: () =>
                        billingProvider.toggleEditingAddress(false),
                    child: const Text("Use Previous Address"),
                  ),
                10.verticalSpace,
              ],
            ),
          10.verticalSpace,
        ],
      ),
    );
  }

  Widget _buildAddressField({
    required TextEditingController controller,
    required String hintText,
    required BillingProvider billingProvider,
    TextInputType keyboardType = TextInputType.text,
    List<TextInputFormatter>? inputFormatters,
  }) {
    return PunnyamTextField(
      fill: true,
      hintText: hintText,
      textEditingController: controller,
      keyboardType: keyboardType,
      inputFormatter: inputFormatters,
      onChanged: (value) {
        billingProvider.updateAddressFromControllers();
        billingProvider.updatePreviewRate();
        billingProvider.updateBillingFormState();
      },
    );
  }
}
