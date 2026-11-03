import 'package:d360captain/common/widgets/custom_date_picker.dart';
import 'package:d360captain/utils/core_export.dart';
import 'package:d360captain/utils/d360_colors.dart';
import 'package:d360captain/utils/styles.dart';
import 'package:d360captain/helper/extension_helper.dart';
import 'package:get/get.dart';

/// D360 Premium Analytics & Report Filter Bottom Sheet / Screen
/// Completely rebuilt with SingleChildScrollView to guarantee zero RenderFlex overflow
/// in portrait or landscape orientations.
class ReportSearchFilter extends StatelessWidget {
  final String fromPage;
  const ReportSearchFilter({super.key, required this.fromPage});

  @override
  Widget build(BuildContext context) {
    final isDark = Get.isDarkMode;

    return Scaffold(
      backgroundColor: isDark ? D360Colors.blackBase : D360Colors.backgroundGray,
      appBar: AppBar(
        elevation: 0,
        backgroundColor: isDark ? D360Colors.blackBase : Colors.white,
        surfaceTintColor: Colors.transparent,
        leading: IconButton(
          icon: Icon(
            Icons.close_rounded,
            size: 22,
            color: isDark ? Colors.white : D360Colors.ucBlack,
          ),
          onPressed: () => Get.back(),
        ),
        title: Text(
          'filter_reports'.trTitle,
          style: d360H2.copyWith(
            color: isDark ? D360Colors.textPrimaryDark : D360Colors.textPrimaryLight,
          ),
        ),
        bottom: PreferredSize(
          preferredSize: const Size.fromHeight(1),
          child: Container(
            height: 1,
            color: isDark ? D360Colors.dividerDark : D360Colors.dividerLight,
          ),
        ),
      ),
      body: SafeArea(
        child: SingleChildScrollView(
          physics: const BouncingScrollPhysics(),
          padding: const EdgeInsets.all(16),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              if (fromPage == "transaction")
                _TransactionFilterBody(isDark: isDark)
              else if (fromPage == 'booking')
                _BookingFilterBody(isDark: isDark)
              else
                _BusinessFilterBody(isDark: isDark),
            ],
          ),
        ),
      ),
    );
  }
}

// ── Transaction Filter Form ───────────────────────────────────────────────────
class _TransactionFilterBody extends StatelessWidget {
  final bool isDark;
  const _TransactionFilterBody({required this.isDark});

  @override
  Widget build(BuildContext context) {
    return GetBuilder<TransactionReportController>(
        builder: (transactionReportController) {
      return Container(
        padding: const EdgeInsets.all(16),
        decoration: BoxDecoration(
          color: isDark ? D360Colors.darkCard : Colors.white,
          borderRadius: BorderRadius.circular(16),
          border: Border.all(
            color: isDark ? D360Colors.cardBorderDark : D360Colors.cardBorder,
          ),
          boxShadow: isDark ? null : ucCardShadow,
        ),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            if (transactionReportController.zoneNameList.length > 1) ...[
              ReportCustomDropdownButton(
                label: 'select_zone'.trTitle,
                value: transactionReportController.selectedZoneName,
                items: transactionReportController.zoneNameList,
                onChanged: (newValue) {
                  transactionReportController.setSelectedDropdownValue(
                      newValue!,
                      type: "zone");
                },
              ),
              const SizedBox(height: 14),
            ],

            ReportCustomDropdownButton(
              label: 'select_date'.trTitle,
              value: transactionReportController.dateRange ?? "all_time",
              items: transactionReportController.dateRangeDropdownValue,
              onChanged: (newValue) {
                transactionReportController.setSelectedDropdownValue(newValue!,
                    type: 'date_range');
              },
            ),

            if (transactionReportController.dateRange == "custom_date") ...[
              const SizedBox(height: 14),
              LayoutBuilder(builder: (context, constraints) {
                final isNarrow = constraints.maxWidth < 340;
                if (isNarrow) {
                  return Column(
                    children: [
                      CustomDatePicker(
                        title: 'from'.trTitle,
                        text: transactionReportController.startDate != null
                            ? transactionReportController.dateFormat
                                .format(transactionReportController.startDate!)
                            : 'from_date'.trTitle,
                        image: Images.calender,
                        requiredField: false,
                        selectDate: () => transactionReportController
                            .selectDate("start", context),
                      ),
                      const SizedBox(height: 10),
                      CustomDatePicker(
                        title: 'to'.trTitle,
                        text: transactionReportController.endDate != null
                            ? transactionReportController.dateFormat
                                .format(transactionReportController.endDate!)
                            : 'to_date'.trTitle,
                        image: Images.calender,
                        requiredField: false,
                        selectDate: () => transactionReportController
                            .selectDate("end", context),
                      ),
                    ],
                  );
                }
                return Row(
                  children: [
                    Expanded(
                      child: CustomDatePicker(
                        title: 'from'.trTitle,
                        text: transactionReportController.startDate != null
                            ? transactionReportController.dateFormat
                                .format(transactionReportController.startDate!)
                            : 'from_date'.trTitle,
                        image: Images.calender,
                        requiredField: false,
                        selectDate: () => transactionReportController
                            .selectDate("start", context),
                      ),
                    ),
                    const SizedBox(width: 12),
                    Expanded(
                      child: CustomDatePicker(
                        title: 'to'.trTitle,
                        text: transactionReportController.endDate != null
                            ? transactionReportController.dateFormat
                                .format(transactionReportController.endDate!)
                            : 'to_date'.trTitle,
                        image: Images.calender,
                        requiredField: false,
                        selectDate: () => transactionReportController
                            .selectDate("end", context),
                      ),
                    ),
                  ],
                );
              }),
            ],

            const SizedBox(height: 24),

            // Action Buttons
            Row(
              children: [
                Expanded(
                  child: OutlinedButton(
                    onPressed: () async {
                      transactionReportController.resetFilterValue();
                      transactionReportController.updatedIsFilteredValue();
                      int tabIndex =
                          transactionReportController.tabController?.index ?? 0;
                      if (tabIndex == 0) {
                        await transactionReportController
                            .getAllTransactionReportData(1);
                      } else if (tabIndex == 1) {
                        await transactionReportController
                            .getDebitTransactionReportData(1);
                      } else {
                        await transactionReportController
                            .getCreditTransactionReportData(1);
                      }
                      Get.back();
                    },
                    style: OutlinedButton.styleFrom(
                      padding: const EdgeInsets.symmetric(vertical: 14),
                      side: BorderSide(
                        color: isDark
                            ? D360Colors.cardBorderDark
                            : D360Colors.cardBorder,
                      ),
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(12),
                      ),
                    ),
                    child: Text(
                      'clear'.trTitle,
                      style: d360Button.copyWith(
                        color: isDark
                            ? D360Colors.textSecondaryDark
                            : D360Colors.textSecondaryLight,
                      ),
                    ),
                  ),
                ),
                const SizedBox(width: 12),
                Expanded(
                  child: ElevatedButton(
                    onPressed: () async {
                      int tabIndex =
                          transactionReportController.tabController?.index ?? 0;
                      if (tabIndex == 0) {
                        await transactionReportController
                            .getAllTransactionReportData(1, reload: true);
                      } else if (tabIndex == 1) {
                        await transactionReportController
                            .getDebitTransactionReportData(1, reload: true);
                      } else {
                        await transactionReportController
                            .getCreditTransactionReportData(1, reload: true);
                      }
                      transactionReportController.updatedIsFilteredValue();
                      Get.back();
                    },
                    style: ElevatedButton.styleFrom(
                      backgroundColor: D360Colors.brandBlue,
                      padding: const EdgeInsets.symmetric(vertical: 14),
                      elevation: 0,
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(12),
                      ),
                    ),
                    child: transactionReportController.isLoading
                        ? const SizedBox(
                            width: 18,
                            height: 18,
                            child: CircularProgressIndicator(
                              color: Colors.white,
                              strokeWidth: 2,
                            ),
                          )
                        : Text(
                            'apply_filter'.trTitle,
                            style: d360Button.copyWith(color: Colors.white),
                          ),
                  ),
                ),
              ],
            ),
          ],
        ),
      );
    });
  }
}

// ── Booking Filter Form ───────────────────────────────────────────────────────
class _BookingFilterBody extends StatelessWidget {
  final bool isDark;
  const _BookingFilterBody({required this.isDark});

  @override
  Widget build(BuildContext context) {
    return GetBuilder<BookingReportController>(
        builder: (bookingReportController) {
      return Container(
        padding: const EdgeInsets.all(16),
        decoration: BoxDecoration(
          color: isDark ? D360Colors.darkCard : Colors.white,
          borderRadius: BorderRadius.circular(16),
          border: Border.all(
            color: isDark ? D360Colors.cardBorderDark : D360Colors.cardBorder,
          ),
          boxShadow: isDark ? null : ucCardShadow,
        ),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            if (bookingReportController.zoneNameList.length > 1) ...[
              ReportCustomDropdownButton(
                label: 'select_zone'.trTitle,
                value: bookingReportController.selectedZoneName,
                items: bookingReportController.zoneNameList,
                onChanged: (newValue) {
                  bookingReportController.setSelectedDropdownValue(newValue!,
                      type: 'zone');
                },
              ),
              const SizedBox(height: 14),
            ],

            ReportCustomDropdownButton(
              label: 'category'.trTitle,
              value: bookingReportController.selectedCategoryName,
              items: bookingReportController.categoryNameList,
              onChanged: (newValue) {
                bookingReportController.setSelectedDropdownValue(newValue!,
                    type: 'category');
              },
            ),
            const SizedBox(height: 14),

            ReportCustomDropdownButton(
              label: 'sub_category'.trTitle,
              value: bookingReportController.selectedSubcategoryName,
              items: bookingReportController.subcategoryNameList,
              onChanged: (newValue) {
                bookingReportController.setSelectedDropdownValue(newValue!,
                    type: 'subcategory');
              },
            ),
            const SizedBox(height: 14),

            ReportCustomDropdownButton(
              label: 'select_date'.trTitle,
              value: bookingReportController.dateRange ?? "all_time",
              items: bookingReportController.dateRangeDropdownValue,
              onChanged: (newValue) {
                bookingReportController.setSelectedDropdownValue(newValue!,
                    type: 'date_range');
              },
            ),

            if (bookingReportController.dateRange == "custom_date") ...[
              const SizedBox(height: 14),
              Row(
                children: [
                  Expanded(
                    child: CustomDatePicker(
                      title: 'from'.trTitle,
                      text: bookingReportController.startDate != null
                          ? bookingReportController.dateFormat
                              .format(bookingReportController.startDate!)
                          : 'from_date'.trTitle,
                      image: Images.calender,
                      requiredField: false,
                      selectDate: () => bookingReportController.selectDate(
                          "start", context),
                    ),
                  ),
                  const SizedBox(width: 12),
                  Expanded(
                    child: CustomDatePicker(
                      title: 'to'.trTitle,
                      text: bookingReportController.endDate != null
                          ? bookingReportController.dateFormat
                              .format(bookingReportController.endDate!)
                          : 'to_date'.trTitle,
                      image: Images.calender,
                      requiredField: false,
                      selectDate: () =>
                          bookingReportController.selectDate("end", context),
                    ),
                  ),
                ],
              ),
            ],

            const SizedBox(height: 24),

            Row(
              children: [
                Expanded(
                  child: OutlinedButton(
                    onPressed: () {
                      bookingReportController.resetValue();
                      bookingReportController.updatedIsFilteredValue();
                      bookingReportController.getBookingReportData(1);
                      Get.back();
                    },
                    style: OutlinedButton.styleFrom(
                      padding: const EdgeInsets.symmetric(vertical: 14),
                      side: BorderSide(
                        color: isDark
                            ? D360Colors.cardBorderDark
                            : D360Colors.cardBorder,
                      ),
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(12),
                      ),
                    ),
                    child: Text(
                      'clear'.trTitle,
                      style: d360Button.copyWith(
                        color: isDark
                            ? D360Colors.textSecondaryDark
                            : D360Colors.textSecondaryLight,
                      ),
                    ),
                  ),
                ),
                const SizedBox(width: 12),
                Expanded(
                  child: ElevatedButton(
                    onPressed: () async {
                      if (bookingReportController.dateRange == "custom_date" &&
                          bookingReportController.startDate == null) {
                        showCustomSnackBar("enter_from_date".tr,
                            type: ToasterMessageType.info);
                      } else if (bookingReportController.dateRange ==
                              "custom_date" &&
                          bookingReportController.endDate == null) {
                        showCustomSnackBar("enter_to_date".tr,
                            type: ToasterMessageType.info);
                      } else {
                        await bookingReportController.getBookingReportData(1,
                            reload: true);
                        bookingReportController.updatedIsFilteredValue();
                        Get.back();
                      }
                    },
                    style: ElevatedButton.styleFrom(
                      backgroundColor: D360Colors.brandBlue,
                      padding: const EdgeInsets.symmetric(vertical: 14),
                      elevation: 0,
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(12),
                      ),
                    ),
                    child: bookingReportController.isLoading
                        ? const SizedBox(
                            width: 18,
                            height: 18,
                            child: CircularProgressIndicator(
                              color: Colors.white,
                              strokeWidth: 2,
                            ),
                          )
                        : Text(
                            'apply_filter'.trTitle,
                            style: d360Button.copyWith(color: Colors.white),
                          ),
                  ),
                ),
              ],
            ),
          ],
        ),
      );
    });
  }
}

// ── Business Filter Form ──────────────────────────────────────────────────────
class _BusinessFilterBody extends StatelessWidget {
  final bool isDark;
  const _BusinessFilterBody({required this.isDark});

  @override
  Widget build(BuildContext context) {
    return GetBuilder<BusinessReportController>(
        builder: (businessReportController) {
      return Container(
        padding: const EdgeInsets.all(16),
        decoration: BoxDecoration(
          color: isDark ? D360Colors.darkCard : Colors.white,
          borderRadius: BorderRadius.circular(16),
          border: Border.all(
            color: isDark ? D360Colors.cardBorderDark : D360Colors.cardBorder,
          ),
          boxShadow: isDark ? null : ucCardShadow,
        ),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            if (businessReportController.zoneNameList.length > 1) ...[
              ReportCustomDropdownButton(
                label: 'select_zone'.trTitle,
                value: businessReportController.selectedZoneName,
                items: businessReportController.zoneNameList,
                onChanged: (newValue) {
                  businessReportController.setSelectedDropdownValue(newValue!,
                      type: 'zone');
                },
              ),
              const SizedBox(height: 14),
            ],

            ReportCustomDropdownButton(
              label: 'category'.trTitle,
              value: businessReportController.selectedCategoryName,
              items: businessReportController.categoryNameList,
              onChanged: (newValue) {
                businessReportController.setSelectedDropdownValue(newValue!,
                    type: 'category');
              },
            ),
            const SizedBox(height: 14),

            ReportCustomDropdownButton(
              label: 'sub_category'.trTitle,
              value: businessReportController.selectedSubcategoryName,
              items: businessReportController.subcategoryNameList,
              onChanged: (newValue) {
                businessReportController.setSelectedDropdownValue(newValue!,
                    type: 'subcategory');
              },
            ),
            const SizedBox(height: 14),

            ReportCustomDropdownButton(
              label: 'select_date'.trTitle,
              value: businessReportController.dateRange ?? "all_time",
              items: businessReportController.dateRangeDropdownValue,
              onChanged: (newValue) {
                businessReportController.setSelectedDropdownValue(newValue!,
                    type: 'date_range');
              },
            ),

            if (businessReportController.dateRange == "custom_date") ...[
              const SizedBox(height: 14),
              Row(
                children: [
                  Expanded(
                    child: CustomDatePicker(
                      title: 'from'.trTitle,
                      text: businessReportController.startDate != null
                          ? businessReportController.dateFormat
                              .format(businessReportController.startDate!)
                          : 'from_date'.trTitle,
                      image: Images.calender,
                      requiredField: false,
                      selectDate: () => businessReportController.selectDate(
                          "start", context),
                    ),
                  ),
                  const SizedBox(width: 12),
                  Expanded(
                    child: CustomDatePicker(
                      title: 'to'.trTitle,
                      text: businessReportController.endDate != null
                          ? businessReportController.dateFormat
                              .format(businessReportController.endDate!)
                          : 'to_date'.trTitle,
                      image: Images.calender,
                      requiredField: false,
                      selectDate: () =>
                          businessReportController.selectDate("end", context),
                    ),
                  ),
                ],
              ),
            ],

            const SizedBox(height: 24),

            Row(
              children: [
                Expanded(
                  child: OutlinedButton(
                    onPressed: () async {
                      businessReportController.resetValue();
                      int tabIndex = businessReportController
                              .businessReportTabController?.index ??
                          0;

                      if (tabIndex == 1) {
                        await businessReportController
                            .getBusinessReportEarningData(1, reload: false);
                      } else if (tabIndex == 2) {
                        await businessReportController
                            .getBusinessReportExpenseData(1, reload: false);
                      } else {
                        await businessReportController
                            .getBusinessReportOverviewData(1, reload: false);
                      }
                      businessReportController.updatedIsFilteredValue();
                      Get.back();
                    },
                    style: OutlinedButton.styleFrom(
                      padding: const EdgeInsets.symmetric(vertical: 14),
                      side: BorderSide(
                        color: isDark
                            ? D360Colors.cardBorderDark
                            : D360Colors.cardBorder,
                      ),
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(12),
                      ),
                    ),
                    child: Text(
                      'clear'.trTitle,
                      style: d360Button.copyWith(
                        color: isDark
                            ? D360Colors.textSecondaryDark
                            : D360Colors.textSecondaryLight,
                      ),
                    ),
                  ),
                ),
                const SizedBox(width: 12),
                Expanded(
                  child: ElevatedButton(
                    onPressed: () async {
                      int tabIndex = businessReportController
                              .businessReportTabController?.index ??
                          0;

                      if (tabIndex == 1) {
                        await businessReportController
                            .getBusinessReportEarningData(1, reload: true);
                      } else if (tabIndex == 2) {
                        await businessReportController
                            .getBusinessReportExpenseData(1, reload: true);
                      } else {
                        await businessReportController
                            .getBusinessReportOverviewData(1, reload: true);
                      }
                      businessReportController.updatedIsFilteredValue();
                      Get.back();
                    },
                    style: ElevatedButton.styleFrom(
                      backgroundColor: D360Colors.brandBlue,
                      padding: const EdgeInsets.symmetric(vertical: 14),
                      elevation: 0,
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(12),
                      ),
                    ),
                    child: businessReportController.isLoading
                        ? const SizedBox(
                            width: 18,
                            height: 18,
                            child: CircularProgressIndicator(
                              color: Colors.white,
                              strokeWidth: 2,
                            ),
                          )
                        : Text(
                            'apply_filter'.trTitle,
                            style: d360Button.copyWith(color: Colors.white),
                          ),
                  ),
                ),
              ],
            ),
          ],
        ),
      );
    });
  }
}
