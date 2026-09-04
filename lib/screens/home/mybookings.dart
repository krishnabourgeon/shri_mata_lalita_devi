// ignore_for_file: deprecated_member_use

// import 'package:bluetooth_print/bluetooth_print.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:intl/intl.dart';
import 'package:provider/provider.dart';
import 'package:punnyam/common/Helper/extension.dart';
import 'package:punnyam/common/appbar.dart';
import 'package:punnyam/common/common_functions.dart';
import 'package:punnyam/providers/bill_list_provider.dart';
import 'package:punnyam/providers/billing_provider.dart';
import 'package:punnyam/screens/home/viewbooking.dart';

class Mybookings extends StatefulWidget {
  const Mybookings({Key? key}) : super(key: key);

  @override
  State<Mybookings> createState() => _MybookingsState();
}

class _MybookingsState extends State<Mybookings> {
  // BluetoothPrint bluetoothPrint = BluetoothPrint.instance;
  BillListProvider? billListProvider;

  @override
  void initState() {
    final billListProvider = context.read<BillingProvider>();
    // billDetailsProvider = BillDetailsProvider();
    // final DateFormat formatter = DateFormat('y-MM-dd');
    // billListProvider?.updateFromDate(formatter.format(DateTime.now()));
    CommonFunctions.afterInit(
        () => billListProvider.getactivebookings(context));
    super.initState();
  }

  refresh() async {
    context.read<BillingProvider>().getactivebookings(context);
    context.read<BillingProvider>().getprevbookings(context);
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      appBar: Customappbar(
        ontap: () => Navigator.of(context).pop(),
        text: "My Bookings",
      ),
      body: ChangeNotifierProvider.value(
        value: billListProvider,
        child: Consumer<BillingProvider>(builder: (context, bill, child) {
          int? activelen = bill.activebookings?.data?.length;
          int? prevlen = bill.prevbookings?.data?.length;
          return RefreshIndicator(
            onRefresh: () => refresh(),
            child: SingleChildScrollView(
              physics: const AlwaysScrollableScrollPhysics(),
              child: Column(
                children: [
                  20.verticalSpace,
                  activelen == 0 && prevlen == 0
                      ? Column(
                          children: [
                            100.verticalSpace,
                            Row(
                              mainAxisAlignment: MainAxisAlignment.center,
                              children: [
                                Text(
                                  "No bookings found",
                                  style: TextStyle(
                                      fontSize: 14.sp,
                                      fontWeight: FontWeight.w500),
                                ),
                              ],
                            ),
                            50.verticalSpace
                          ],
                        )
                      : ListView.separated(
                          separatorBuilder: (context, index) =>
                              20.verticalSpace,
                          itemCount: bill.activebookings?.data?.length ?? 0,
                          shrinkWrap: true,
                          physics: const NeverScrollableScrollPhysics(),
                          itemBuilder: (context, index) {
                            final data = bill.activebookings?.data![index];

                            DateTime parsedDate =
                                DateTime.parse("${data?.date}");
                            // Define the desired output format
                            DateFormat outputFormat = DateFormat('dd MMM yyyy');
                            String date = outputFormat.format(parsedDate);

                            return InkWell(
                              onTap: () =>
                                  Navigator.of(context).push(MaterialPageRoute(
                                builder: (context) => ViewbookingScreen(
                                  check: true,
                                  cusname: data?.customerName,
                                  date: date,
                                  diety: data?.dietyName,
                                  pooja: data?.poojaName,
                                  qty: int.tryParse(
                                      data?.poojaCount.toString() ?? ''),
                                  rate: data?.totalRate.toString(),
                                  star: data?.starName,
                                ),
                              )),
                              child: Container(
                                decoration: BoxDecoration(
                                    borderRadius: BorderRadius.circular(10.r),
                                    border: Border.all()
                                    // color: const Color.fromRGBO(255, 229, 0, 1),
                                    ),
                                width: 339.w,
                                // height: 150.h,
                                child: Column(
                                  children: [
                                    // 15.verticalSpace,
                                    Row(
                                      children: [
                                        Text(
                                          "${data?.poojaName}",
                                          style: GoogleFonts.inter(
                                              fontWeight: FontWeight.w500,
                                              fontSize: 12.sp,
                                              color: const Color.fromRGBO(
                                                  108, 84, 84, 1)),
                                        ),
                                      ],
                                    ),

                                    Row(
                                      mainAxisAlignment:
                                          MainAxisAlignment.spaceBetween,
                                      children: [
                                        Text(
                                          date,
                                          style: GoogleFonts.inter(
                                              fontWeight: FontWeight.w500,
                                              fontSize: 12.sp,
                                              color: const Color.fromRGBO(
                                                  108, 84, 84, 1)),
                                        ),
                                        InkWell(
                                          onTap: () => Navigator.of(context)
                                              .push(MaterialPageRoute(
                                            builder: (context) =>
                                                ViewbookingScreen(
                                              check: true,
                                              cusname: data?.customerName,
                                              date: date,
                                              diety: data?.dietyName,
                                              pooja: data?.poojaName,
                                              qty: int.tryParse(
                                                  data?.poojaCount.toString() ??
                                                      ''),
                                              rate: data?.totalRate.toString(),
                                              star: data?.starName,
                                            ),
                                          )),
                                          child: Container(
                                              height: 20.h,
                                              decoration: BoxDecoration(
                                                borderRadius:
                                                    BorderRadius.circular(7.r),
                                                color: const Color.fromRGBO(
                                                    255, 229, 0, 1),
                                              ),
                                              child: Center(
                                                  child: Text(
                                                "View Details",
                                                style:
                                                    TextStyle(fontSize: 12.sp),
                                              ).horizontalPadding(10.w))),
                                        ),
                                      ],
                                    ),
                                  ],
                                ).horizontalPadding(13.w).verticalPadding(12.h),
                              ).horizontalPadding(0.w),
                            );
                          },
                        ),
                  20.verticalSpace,
                  prevlen == 0 || bill.prevbookings?.data?.length == null
                      ? const SizedBox()
                      : Row(
                          children: [
                            Text(
                              "Previous Bookings",
                              style: GoogleFonts.inter(
                                  fontWeight: FontWeight.w600,
                                  fontSize: 21.sp,
                                  color: const Color.fromRGBO(0, 0, 0, 1)),
                            ),
                          ],
                        ),
                  15.verticalSpace,
                  prevlen == 0 || bill.prevbookings?.data?.length == null
                      ? const SizedBox()
                      : ListView.separated(
                          physics: const NeverScrollableScrollPhysics(),
                          shrinkWrap: true,
                          itemCount: bill.prevbookings?.data?.length ?? 0,
                          separatorBuilder: (context, index) =>
                              15.verticalSpace,
                          itemBuilder: (context, index) {
                            final dat = bill.prevbookings?.data![index];
                            DateTime parsedDate =
                                DateTime.parse("${dat?.date}");

                            // Define the desired output format
                            DateFormat outputFormat = DateFormat('dd MMM yyyy');
                            String date = outputFormat.format(parsedDate);

                            return InkWell(
                              onTap: () =>
                                  Navigator.of(context).push(MaterialPageRoute(
                                builder: (context) => ViewbookingScreen(
                                  cusname: dat?.customerName,
                                  date: date,
                                  diety: dat?.dietyName,
                                  pooja: dat?.poojaName,
                                  qty: dat?.poojaCount,
                                  check: false,
                                  rate: dat?.totalRate.toString(),
                                  star: dat?.starName,
                                ),
                              )),
                              child: Container(
                                decoration: BoxDecoration(
                                  border: Border.all(),
                                  borderRadius: BorderRadius.circular(10.r),
                                  // color: const Color.fromRGBO(202, 200, 191, 1),
                                ),
                                width: 339.w,
                                // height: 190.h,
                                child: Column(
                                  children: [
                                    // 12.verticalSpace,
                                    // Container(
                                    //   decoration: BoxDecoration(
                                    //       borderRadius:
                                    //           BorderRadius.circular(7.r),
                                    //       color: const Color.fromRGBO(
                                    //           255, 255, 255, 1)
                                    //           ),
                                    //   width: 313.w,
                                    //   // height: 34.h,
                                    //   child: Text(
                                    //     "${dat?.customerName}",
                                    //     style: GoogleFonts.inter(
                                    //         fontWeight: FontWeight.w500,
                                    //         fontSize: 12.sp,
                                    //         color: const Color.fromRGBO(
                                    //             108, 84, 84, 1)),
                                    //   ).leftPadding(12.w).verticalPadding(10.h),
                                    // ),
                                    // 10.verticalSpace,
                                    // Row(
                                    //   children: [
                                    //     Expanded(
                                    //       child: Container(
                                    //         decoration: BoxDecoration(
                                    //             borderRadius:
                                    //                 BorderRadius.circular(7.r),
                                    //             color: const Color.fromRGBO(
                                    //                 255, 255, 255, 1)),
                                    //         width: 135.w,
                                    //         // height: 34.h,
                                    //         child: Text(
                                    //           "${dat?.starName}",
                                    //           style: GoogleFonts.inter(
                                    //               fontWeight: FontWeight.w500,
                                    //               fontSize: 12.sp,
                                    //               color: const Color.fromRGBO(
                                    //                   108, 84, 84, 1)),
                                    //         )
                                    //             .leftPadding(12.w)
                                    //             .verticalPadding(10.h),
                                    //       ),
                                    //     ),
                                    //     10.horizontalSpace,
                                    //     Expanded(
                                    //       child: Container(
                                    //         decoration: BoxDecoration(
                                    //             borderRadius:
                                    //                 BorderRadius.circular(7.r),
                                    //             color: const Color.fromRGBO(
                                    //                 255, 255, 255, 1)),
                                    //         width: 135.w,
                                    //         // height: 34.h,
                                    //         child: Text(
                                    //           "${dat?.dietyName}",
                                    //           style: GoogleFonts.inter(
                                    //               fontWeight: FontWeight.w500,
                                    //               fontSize: 12.sp,
                                    //               color: const Color.fromRGBO(
                                    //                   108, 84, 84, 1)),
                                    //         )
                                    //             .leftPadding(12.w)
                                    //             .verticalPadding(10.h),
                                    //       ),
                                    //     ),
                                    //   ],
                                    // ),
                                    // 10.verticalSpace,
                                    // Row(
                                    //   children: [
                                    //     Expanded(
                                    //       child: Container(
                                    //         decoration: BoxDecoration(
                                    //             borderRadius:
                                    //                 BorderRadius.circular(7.r),
                                    //             color: const Color.fromRGBO(
                                    //                 255, 255, 255, 1)),
                                    //         width: 135.w,
                                    //         // height: 34.h,
                                    //         child: Text(
                                    //           "${dat?.poojaName}",
                                    //           style: GoogleFonts.inter(
                                    //               fontWeight: FontWeight.w500,
                                    //               fontSize: 12.sp,
                                    //               color: const Color.fromRGBO(
                                    //                   108, 84, 84, 1)),
                                    //         )
                                    //             .leftPadding(12.w)
                                    //             .verticalPadding(10.h),
                                    //       ),
                                    //     ),
                                    //     10.horizontalSpace,
                                    //     Expanded(
                                    //       child: Container(
                                    //         decoration: BoxDecoration(
                                    //             borderRadius:
                                    //                 BorderRadius.circular(7.r),
                                    //             color: const Color.fromRGBO(
                                    //                 255, 255, 255, 1)),
                                    //         width: 135.w,
                                    //         // height: 34.h,
                                    //         child: Text(
                                    //           "${dat?.poojaCount}",
                                    //           style: GoogleFonts.inter(
                                    //               fontWeight: FontWeight.w500,
                                    //               fontSize: 12.sp,
                                    //               color: const Color.fromRGBO(
                                    //                   108, 84, 84, 1)),
                                    //         )
                                    //             .leftPadding(12.w)
                                    //             .verticalPadding(10.h),
                                    //       ),
                                    //     ),
                                    //   ],
                                    // ),
                                    // 10.verticalSpace,
                                    // Row(
                                    //   children: [
                                    //     Expanded(
                                    //       child: Container(
                                    //         decoration: BoxDecoration(
                                    //             borderRadius:
                                    //                 BorderRadius.circular(7.r),
                                    //             color: const Color.fromRGBO(
                                    //                 255, 255, 255, 1)),
                                    //         width: 135.w,
                                    //         // height: 34.h,
                                    //         child: Text(
                                    //           date,
                                    //           style: GoogleFonts.inter(
                                    //               fontWeight: FontWeight.w500,
                                    //               fontSize: 12.sp,
                                    //               color: const Color.fromRGBO(
                                    //                   108, 84, 84, 1)),
                                    //         )
                                    //             .leftPadding(12.w)
                                    //             .verticalPadding(10.h),
                                    //       ),
                                    //     ),
                                    //     10.horizontalSpace,
                                    //     Expanded(
                                    //       child: Container(
                                    //         decoration: BoxDecoration(
                                    //             borderRadius:
                                    //                 BorderRadius.circular(7.r),
                                    //             color: const Color.fromRGBO(
                                    //                 255, 255, 255, 1)),
                                    //         width: 135.w,
                                    //         // height: 34.h,
                                    //         child: Text(
                                    //           "${dat?.totalRate}",
                                    //           style: GoogleFonts.inter(
                                    //               fontWeight: FontWeight.w500,
                                    //               fontSize: 12.sp,
                                    //               color: const Color.fromRGBO(
                                    //                   108, 84, 84, 1)),
                                    //         )
                                    //             .leftPadding(12.w)
                                    //             .verticalPadding(10.h),
                                    //       ),
                                    //     ),
                                    //   ],
                                    // ),
                                    Row(
                                      children: [
                                        Text(
                                          "${dat?.poojaName}",
                                          style: GoogleFonts.inter(
                                              fontWeight: FontWeight.w500,
                                              fontSize: 12.sp,
                                              color: const Color.fromRGBO(
                                                  108, 84, 84, 1)),
                                        ),
                                      ],
                                    ),

                                    Row(
                                      mainAxisAlignment:
                                          MainAxisAlignment.spaceBetween,
                                      children: [
                                        Text(
                                          date,
                                          style: GoogleFonts.inter(
                                              fontWeight: FontWeight.w500,
                                              fontSize: 12.sp,
                                              color: const Color.fromRGBO(
                                                  108, 84, 84, 1)),
                                        ),
                                        InkWell(
                                          onTap: () => Navigator.of(context)
                                              .push(MaterialPageRoute(
                                            builder: (context) =>
                                                ViewbookingScreen(
                                              check: true,
                                              cusname: dat?.customerName,
                                              date: date,
                                              diety: dat?.dietyName,
                                              pooja: dat?.poojaName,
                                              qty: dat?.poojaCount,
                                              rate: dat?.totalRate.toString(),
                                              star: dat?.starName,
                                            ),
                                          )),
                                          child: Container(
                                              height: 20.h,
                                              decoration: BoxDecoration(
                                                borderRadius:
                                                    BorderRadius.circular(7.r),
                                                color: Colors.grey,
                                              ),
                                              child: Center(
                                                  child: Text(
                                                "View Details",
                                                style: TextStyle(
                                                    fontSize: 12.sp,
                                                    color: Colors.white),
                                              ).horizontalPadding(10.w))),
                                        ),
                                      ],
                                    ),
                                  ],
                                ).horizontalPadding(10.w).verticalPadding(14.h),
                              ),
                            );
                          },
                        )
                ],
              ).horizontalPadding(20.w).bottomPadding(20.h),
            ),
          );
        }),
      ),
    );
  }

  // _switchView(BillListProvider? billListProvider) {
  //   Widget child = const SizedBox();
  //   switch (billListProvider?.loaderState) {
  //     case LoaderState.initial:
  //       break;
  //     case LoaderState.loaded:
  //       child = PageView.builder(
  //           itemCount: billListProvider?.tempBillListDataList.length,
  //           onPageChanged: (value) =>
  //               billListProvider?.updateCurrentIndex(value),
  //           physics: const NeverScrollableScrollPhysics(),
  //           controller: billListProvider?.pageController,
  //           itemBuilder: (context, index) {
  //             return _pageView(billListProvider);
  //           });
  //       break;
  //     case LoaderState.loading:
  //       child = const LinearProgressIndicator();
  //       break;
  //     case LoaderState.error:
  //       break;
  //     case LoaderState.networkErr:
  //       child = const Center(
  //         child: Text('Network Error !'),
  //       );
  //       break;
  //     case LoaderState.noData:
  //       child = Padding(
  //         padding: EdgeInsets.symmetric(horizontal: 20.w),
  //         child: Column(
  //           crossAxisAlignment: CrossAxisAlignment.start,
  //           children: [
  //             SizedBox(
  //               width: double.maxFinite,
  //               child: PunnyamDatePicker(
  //                 isEndDate: true,
  //                 isFirstDate: true,
  //                 title:
  //                     billListProvider?.date?.split('-').reversed.join('-') ??
  //                         "Date",
  //                 onChanged: (date) => billListProvider
  //                   ?..updateFromDate(date)
  //                   ..updateCurrentIndex(0)
  //                   ..clearPageLoader()
  //                   ..getBillList(),
  //               ),
  //             ),
  //             const Expanded(
  //               child: Align(
  //                 alignment: Alignment.center,
  //                 child: Center(
  //                   child: Text('No Data Found !'),
  //                 ),
  //               ),
  //             )
  //           ],
  //         ),
  //       );
  //       break;
  //   }
  //   return child;
  // }

  // _pageView(BillListProvider? billListProvider) {
  //   return Stack(
  //     children: [
  //       Align(
  //         alignment: Alignment.topLeft,
  //         child: Padding(
  //           padding: EdgeInsets.symmetric(horizontal: 20.w),
  //           child: SizedBox(
  //             width: double.maxFinite,
  //             child: PunnyamDatePicker(
  //               isEndDate: true,
  //               isFirstDate: true,
  //               title: billListProvider?.date?.split('-').reversed.join('-') ??
  //                   "Date",
  //               onChanged: (date) => billListProvider
  //                 ?..updateFromDate(date)
  //                 // ..updateCurrentIndex(0)
  //                 // ..clearPageLoader()
  //                 ..getBillList(),
  //             ),
  //           ),
  //         ),
  //       ),
  //       Padding(
  //         padding: EdgeInsets.symmetric(horizontal: 20.w, vertical: 60.h),
  //         child: SingleChildScrollView(
  //             scrollDirection: Axis.horizontal,
  //             physics: const BouncingScrollPhysics(),
  //             child: SingleChildScrollView(
  //               scrollDirection: Axis.vertical,
  //               physics: const BouncingScrollPhysics(),
  //               child: DataTable(
  //                 headingRowHeight: 45.h,
  //                 dataRowHeight: 52.h,
  //                 decoration: BoxDecoration(color: ColorPalette.primaryColor),
  //                 border: TableBorder.symmetric(
  //                   outside: BorderSide(color: Colors.grey, width: .5.w),
  //                 ),
  //                 columns: const [
  //                   DataColumn(
  //                       label: Text(
  //                     'Id',
  //                     style: TextStyle(color: Colors.white),
  //                   )),
  //                   DataColumn(
  //                       label: Text(
  //                     'Bill Date',
  //                     style: TextStyle(color: Colors.white),
  //                   )),
  //                   DataColumn(
  //                       label: Text(
  //                     'Counter',
  //                     style: TextStyle(color: Colors.white),
  //                   )),
  //                   DataColumn(
  //                       label: Text(
  //                     'Devotee',
  //                     style: TextStyle(color: Colors.white),
  //                   )),
  //                   DataColumn(
  //                       label: Text(
  //                     'Payment Mode',
  //                     style: TextStyle(color: Colors.white),
  //                   )),
  //                   DataColumn(
  //                       label: Text(
  //                     'Total',
  //                     style: TextStyle(color: Colors.white),
  //                   )),
  //                 ],
  //                 rows: List.generate(
  //                     billListProvider?.billListResponseModel?.list?.length ??
  //                         0, (index) {
  //                   // print(
  //                   //     "len................${billListProvider?.billListResponseModel?.list?.length} ${billListProvider?.billListResponseModel?.list![0].paymentMode}");
  //                   // List<Bills>? element = billListProvider?.tempBillListDataList[
  //                   //     billListProvider.currentPageIndex ?? 0];
  //                   return DataRow(
  //                       color: index % 2 == 0
  //                           ? MaterialStateProperty.all<Color>(Colors.white)
  //                           : MaterialStateProperty.all<Color>(
  //                               Colors.grey.shade100),
  //                       cells: [
  //                         DataCell(SizedBox(
  //                             //width: 20.w,
  //                             child: Text(billListProvider
  //                                     ?.billListResponseModel
  //                                     ?.list?[index]
  //                                     .billId
  //                                     .toString() ??
  //                                 ''))),
  //                         DataCell(SizedBox(
  //                             child: Text(billListProvider
  //                                     ?.billListResponseModel
  //                                     ?.list?[index]
  //                                     .billDate
  //                                     .toString()
  //                                     .split('-')
  //                                     .reversed
  //                                     .join('-') ??
  //                                 ''))),
  //                         DataCell(Text(billListProvider
  //                                 ?.billListResponseModel?.list?[index].counter
  //                                 .toString() ??
  //                             '')),
  //                         DataCell(Text(billListProvider
  //                                 ?.billListResponseModel?.list?[index].devotee
  //                                 .toString() ??
  //                             '')),
  //                         DataCell(Center(
  //                             child: Text(billListProvider
  //                                     ?.billListResponseModel
  //                                     ?.list?[index]
  //                                     .paymentMode
  //                                     .toString() ??
  //                                 ''))),
  //                         DataCell(Center(
  //                             child: Text(billListProvider
  //                                     ?.billListResponseModel
  //                                     ?.list?[index]
  //                                     .total
  //                                     .toString() ??
  //                                 ''))),

  //                         // initBluetooth();
  //                         // if (CommonFunctions.connect) {
  //                         //   Map<String, dynamic> config = {};

  //                         //   List<LineText> list = [];

  //                         //   DateTime time = DateTime.now();
  //                         //   String? today =
  //                         //       "${time.day}/${time.month}/${time.year}";
  //                         //   list.add(LineText(
  //                         //       type: LineText.TYPE_TEXT,
  //                         //       content: '${datass?.temple?.name}',
  //                         //       size: 33,
  //                         //       align: LineText.ALIGN_CENTER,
  //                         //       linefeed: 1));
  //                         //   list.add(LineText(
  //                         //       type: LineText.TYPE_TEXT,
  //                         //       content:
  //                         //           '${datass?.temple?.addressLine1}',
  //                         //       size: 22,
  //                         //       align: LineText.ALIGN_CENTER,
  //                         //       linefeed: 1));
  //                         //   list.add(LineText(
  //                         //       type: LineText.TYPE_TEXT,
  //                         //       content:
  //                         //           '${datass?.temple?.addressLine1}',
  //                         //       size: 22,
  //                         //       align: LineText.ALIGN_CENTER,
  //                         //       linefeed: 1));
  //                         //   list.add(LineText(
  //                         //       type: LineText.TYPE_TEXT,
  //                         //       content: '${datass?.temple?.phone}',
  //                         //       size: 22,
  //                         //       align: LineText.ALIGN_CENTER,
  //                         //       linefeed: 1));
  //                         //   list.add(LineText(linefeed: 1));
  //                         //   list.add(LineText(
  //                         //       type: LineText.TYPE_TEXT,
  //                         //       content:
  //                         //           'Bill No:${datass?.billSummary?.billId} ',
  //                         //       size: 25,
  //                         //       align: LineText.ALIGN_LEFT,
  //                         //       linefeed: 0));
  //                         //   list.add(LineText(
  //                         //     type: LineText.TYPE_TEXT,
  //                         //     content: today,
  //                         //     size: 25,
  //                         //     align: LineText.ALIGN_RIGHT,
  //                         //   ));
  //                         //   list.add(LineText(linefeed: 1));
  //                         //   int? len = datass?.billDetails?.length;
  //                         //   for (int i = 0; i < len!; i++) {
  //                         //     String? pooja = DateFormat('dd-MM-yyyy')
  //                         //         .format(DateTime.parse(
  //                         //             "${datass?.billDetails![i].poojaDate}"));
  //                         //     list.add(LineText(
  //                         //       type: LineText.TYPE_TEXT,
  //                         //       content: '${i + 1}) ',
  //                         //       size: 22,
  //                         //       align: LineText.ALIGN_LEFT,
  //                         //     ));
  //                         //     list.add(LineText(
  //                         //       type: LineText.TYPE_TEXT,
  //                         //       content: '$pooja ',
  //                         //       size: 22,
  //                         //       align: LineText.ALIGN_LEFT,
  //                         //     ));
  //                         //     list.add(LineText(
  //                         //         type: LineText.TYPE_TEXT,
  //                         //         content:
  //                         //             '${datass?.billDetails![i].dietyname}',
  //                         //         size: 22,
  //                         //         align: LineText.ALIGN_LEFT,
  //                         //         linefeed: 1));
  //                         //     list.add(LineText(
  //                         //       type: LineText.TYPE_TEXT,
  //                         //       content:
  //                         //           '${datass?.billDetails![i].name} ',
  //                         //       size: 22,
  //                         //       align: LineText.ALIGN_LEFT,
  //                         //     ));
  //                         //     list.add(LineText(
  //                         //         type: LineText.TYPE_TEXT,
  //                         //         content:
  //                         //             '${datass?.billDetails![i].starname}',
  //                         //         size: 22,
  //                         //         align: LineText.ALIGN_LEFT,
  //                         //         linefeed: 1));
  //                         //     list.add(LineText(
  //                         //       type: LineText.TYPE_TEXT,
  //                         //       content:
  //                         //           '${datass?.billDetails![i].poojaname} ',
  //                         //       size: 22,
  //                         //       align: LineText.ALIGN_LEFT,
  //                         //     ));
  //                         //     list.add(LineText(
  //                         //         type: LineText.TYPE_TEXT,
  //                         //         content:
  //                         //             '${datass?.billDetails![i].quantity}/${datass?.billDetails![i].rate}',
  //                         //         size: 22,
  //                         //         align: LineText.ALIGN_LEFT,
  //                         //         linefeed: 1));
  //                         //   }
  //                         //   list.add(LineText(linefeed: 1));
  //                         //   list.add(LineText(
  //                         //       type: LineText.TYPE_TEXT,
  //                         //       content:
  //                         //           'Mode:${datass?.billSummary?.paymentMode}        ',
  //                         //       size: 24,
  //                         //       align: LineText.ALIGN_LEFT,
  //                         //       linefeed: 0));
  //                         //   list.add(LineText(
  //                         //       type: LineText.TYPE_TEXT,
  //                         //       content:
  //                         //           '    Total${datass?.billSummary?.total}',
  //                         //       size: 24,
  //                         //       align: LineText.ALIGN_RIGHT,
  //                         //       linefeed: 1));
  //                         //   list.add(LineText(
  //                         //       type: LineText.TYPE_TEXT,
  //                         //       content:
  //                         //           'Book online ${datass?.temple?.email}',
  //                         //       weight: 1,
  //                         //       align: LineText.ALIGN_CENTER,
  //                         //       linefeed: 1));
  //                         //   list.add(LineText(linefeed: 1));
  //                         //   await bluetoothPrint.printReceipt(
  //                         //       config, list);
  //                         // } else {
  //                         //   Helpers.successToast("printer disconnected");
  //                         // }

  //                         // InkWell(onTap: () async {
  //                         //   BillDetailprovider.id =
  //                         //       "${billListProvider?.billListResponseModel?.list?[index].billId}";

  //                         //   Navigator.of(context).push(MaterialPageRoute(
  //                         //     builder: (context) => PrintPage(),
  //                         //   ));
  //                         // }),
  //                       ]);
  //                 }),
  //               ),
  //             )),
  //       ),
  //       // Padding(
  //       //   padding: EdgeInsets.only(bottom: 55.h, right: 10.w),
  //       //   child: Align(
  //       //     alignment: Alignment.bottomRight,
  //       //     child: Row(
  //       //       mainAxisAlignment: MainAxisAlignment.end,
  //       //       children: [
  //       //         FloatingActionButton(
  //       //           heroTag: 1,
  //       //           onPressed: () {
  //       //             // print(
  //       //             //     "currentpageindex.....${billListProvider?.currentPageIndex}");
  //       //             if (billListProvider?.currentPageIndex != 0 &&
  //       //                 (!billListProvider!.paginationLoader)) {
  //       //               billListProvider.loadless().then((value) {
  //       //                 billListProvider.pageController.animateToPage(
  //       //                     (billListProvider.currentPageIndex) - 1,
  //       //                     duration: const Duration(milliseconds: 200),
  //       //                     curve: Curves.easeIn);
  //       //               });
  //       //               if ((billListProvider.tempBillListDataList.length ?? 0) >
  //       //                   1) {
  //       //                 // print(
  //       //                 //     "count left .....${billListProvider.currentPageIndex}");
  //       //               }
  //       //             } else {
  //       //               Helpers.successToast('There is no previous page');
  //       //             }
  //       //           },
  //       //           child: (billListProvider?.left ?? false)
  //       //               ? SizedBox(
  //       //                   height: 20.h,
  //       //                   width: 20.w,
  //       //                   child: CircularProgressIndicator(
  //       //                     strokeWidth: 2.w,
  //       //                     color: Colors.white,
  //       //                   ),
  //       //                 )
  //       //               : Icon(
  //       //                   Icons.arrow_left_outlined,
  //       //                   size: 45.h,
  //       //                 ),
  //       //         ),
  //       //         20.horizontalSpace,
  //       //         FloatingActionButton(
  //       //             heroTag: 2,
  //       //             onPressed: () async {
  //       //               // print(
  //       //               //     "currentpageindex.....${billListProvider?.currentPageIndex}");
  //       //               // if ((billListProvider?.currentPageIndex ?? 0) + 1 !=
  //       //               //         billListProvider?.totalPageLength &&
  //       //               //     !(billListProvider?.paginationLoader ?? false)) {
  //       //               //   print(
  //       //               //       "frst.....................${billListProvider?.totalPageLength}!=${(billListProvider?.currentPageIndex)! + 1}");
  //       //               //   // print(
  //       //               //   //     "ontap count...right........${billListProvider?.pageCount}");

  //       //               //   billListProvider?.loadMoreBills().then((value) {
  //       //               //     print("2nd");
  //       //               //     print(
  //       //               //         "......${(billListProvider.currentPageIndex) + 1}");
  //       //               //     print(
  //       //               //         "....data..${billListProvider.tempBillListDataList.length}");
  //       //               //     billListProvider.pageController.animateToPage(
  //       //               //         (billListProvider.currentPageIndex) + 1,
  //       //               //         duration: const Duration(milliseconds: 200),
  //       //               //         curve: Curves.easeIn);
  //       //               //   });
  //       //               //   print("object");
  //       //               if ((billListProvider?.currentPageIndex ?? 0) + 1 !=
  //       //                       billListProvider?.totalPageLength &&
  //       //                   !(billListProvider?.paginationLoader ?? false)) {
  //       //                 // print("object");
  //       //                 // print("frst");
  //       //                 billListProvider?.loadMoreBills().then((value) {
  //       //                   billListProvider.pageController.animateToPage(
  //       //                       (billListProvider.currentPageIndex) + 1,
  //       //                       duration: const Duration(milliseconds: 200),
  //       //                       curve: Curves.easeIn);
  //       //                   // print(
  //       //                   //     ".........${billListProvider.tempBillListDataList.length}");
  //       //                   // print(
  //       //                   //     "data in click.......${billListProvider.currentPageIndex}");
  //       //                 });
  //       //               } else {
  //       //                 Helpers.successToast('There is no next page');
  //       //               }
  //       //             },
  //       //             child: (billListProvider?.right ?? false)
  //       //                 ? SizedBox(
  //       //                     height: 20.h,
  //       //                     width: 20.w,
  //       //                     child: CircularProgressIndicator(
  //       //                       strokeWidth: 2.w,
  //       //                       color: Colors.white,
  //       //                     ),
  //       //                   )
  //       //                 : Icon(
  //       //                     Icons.arrow_right_outlined,
  //       //                     size: 45.h,
  //       //                   ))
  //       //       ],
  //       //     ),
  //       //   ),
  //       // ),
  //       Align(
  //         alignment: Alignment.bottomCenter,
  //         child: Container(
  //           color: Colors.green,
  //           width: double.infinity,
  //           height: 50.h,
  //           padding: EdgeInsets.symmetric(horizontal: 20.w),
  //           child: Column(
  //             mainAxisAlignment: MainAxisAlignment.center,
  //             children: [
  //               Row(
  //                 crossAxisAlignment: CrossAxisAlignment.center,
  //                 children: [
  //                   Text(
  //                     'Gross Total :',
  //                     style: TextStyle(
  //                         color: Colors.white,
  //                         fontWeight: FontWeight.bold,
  //                         fontSize: 14.sp),
  //                   ),
  //                   10.horizontalSpace,
  //                   Text(
  //                       billListProvider?.billListResponseModel?.grossTotal
  //                               .toString() ??
  //                           '0',
  //                       style: TextStyle(
  //                           color: Colors.white,
  //                           fontWeight: FontWeight.bold,
  //                           fontSize: 14.sp)),
  //                 ],
  //               )
  //             ],
  //           ),
  //         ),
  //       )
  //     ],
  //   );
  // }
}
