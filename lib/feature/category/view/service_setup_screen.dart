
// import 'package:flutter/material.dart';
// import 'package:get/get.dart';
// import 'package:d360captain/utils/core_export.dart';
// import 'package:d360captain/helper/gender_filter.dart';

// class ServiceSetupScreen extends StatefulWidget {
//   const ServiceSetupScreen({super.key});

//   @override
//   State<ServiceSetupScreen> createState() => _ServiceSetupScreenState();
// }

// class _ServiceSetupScreenState extends State<ServiceSetupScreen> {
//   bool _continuing = false;
//   bool _loadingCount = false;
//   bool _fixingCategory = false;

//   @override
//   void initState() {
//     super.initState();

//     Get.find<ServiceCategoryController>()
//         .getCategoryList(reloadSubcategory: true);

//     _refreshSubscriptions();
//   }

//   Future<bool> _refreshSubscriptions() async {
//     if (!Get.isRegistered<SubcategorySubscriptionController>()) {
//       return false;
//     }

//     final controller = Get.find<SubcategorySubscriptionController>();
//     return controller.getMySubscriptionData(1, false);
//   }

//   Future<void> _toggleService(
//     ServiceCategoryController controller,
//     ServiceSubCategoryModel sub,
//   ) async {
//     if (controller.isSubscriptionLoading || sub.id == null) return;

//     final index = controller.serviceSubCategoryList.indexOf(sub);
//     if (index < 0) return;

//     final result = await controller.changeSubscriptionStatus(
//       sub.id.toString(),
//       index,
//       fromPage: 'category',
//     );

//     if (!mounted) return;

//     if (result.isSuccess != true) {
//       showCustomSnackBar(
//         result.message,
//         type: ToasterMessageType.error,
//       );
//       return;
//     }

//     setState(() => _loadingCount = true);

//     final refreshed = await _refreshSubscriptions();

//     if (!mounted) return;

//     setState(() => _loadingCount = false);

//     if (!refreshed) {
//       showCustomSnackBar(
//         'Service updated, but the selected count could not be refreshed.',
//         type: ToasterMessageType.error,
//       );
//     }
//   }

//   Future<void> _continue() async {
//     if (_continuing) return;

//     setState(() => _continuing = true);

//     try {
//       final loaded = await _refreshSubscriptions();

//       if (!mounted) return;

//       if (!loaded) {
//         showCustomSnackBar(
//           'Could not verify your selected services. Please try again.',
//           type: ToasterMessageType.error,
//         );
//         return;
//       }

//       final subscriptions =
//           Get.find<SubcategorySubscriptionController>().subscriptionList;

//       if (subscriptions.isEmpty) {
//         showCustomSnackBar(
//           'Please select at least one service to continue.',
//           type: ToasterMessageType.error,
//         );
//         return;
//       }

//       Get.offAll(() => const BottomNavScreen(pageIndex: 0));
//     } finally {
//       if (mounted) setState(() => _continuing = false);
//     }
//   }

//   @override
//   Widget build(BuildContext context) {
//     final dark = Get.isDarkMode;

//     final background = dark
//         ? const Color(0xFF101521)
//         : const Color(0xFFF5F7FB);

//     final textColor = dark ? Colors.white : const Color(0xFF172033);

//     return PopScope(
//       canPop: false,
//       child: Scaffold(
//         backgroundColor: background,
//         body: SafeArea(
//           child: GetBuilder<ServiceCategoryController>(
//             builder: (controller) {
//               final categories = controller.serviceCategoryList;

//               if (categories == null) {
//                 return const Center(
//                   child: CircularProgressIndicator(),
//                 );
//               }

//               if (categories.isEmpty) {
//                 return const Center(
//                   child: Text('No services available right now.'),
//                 );
//               }

//               final selectedIndex = controller.selectedCategory;
//               final safeIndex =
//                   selectedIndex < categories.length ? selectedIndex : 0;

//               final selectedCategory = categories[safeIndex];
//               // final subcategories = controller.serviceSubCategoryList;
//               final providerGender = Get.find<UserProfileController>()
//     .providerModel
//     ?.content
//     ?.providerInfo
//     ?.owner
//     ?.gender;

// final subcategories = controller.serviceSubCategoryList
//     .where((s) => genderAllowsService(s.name, providerGender))
//     .toList();

//               return Column(
//                 children: [
//                   Expanded(
//                     child: CustomScrollView(
//                       physics: const BouncingScrollPhysics(),
//                       slivers: [
//                         SliverToBoxAdapter(
//                           child: Container(
//                             width: double.infinity,
//                             padding: const EdgeInsets.fromLTRB(
//                                 22, 24, 22, 26),
//                             decoration: const BoxDecoration(
//                               gradient: LinearGradient(
//                                 colors: [
//                                   Color(0xFF1769E0),
//                                   Color(0xFF5736C8),
//                                 ],
//                                 begin: Alignment.topLeft,
//                                 end: Alignment.bottomRight,
//                               ),
//                               borderRadius: BorderRadius.vertical(
//                                 bottom: Radius.circular(30),
//                               ),
//                             ),
//                             child: Column(
//                               crossAxisAlignment: CrossAxisAlignment.start,
//                               children: [
//                                 Container(
//                                   padding: const EdgeInsets.all(12),
//                                   decoration: BoxDecoration(
//                                     color: Colors.white.withValues(
//                                       alpha: 0.15,
//                                     ),
//                                     borderRadius:
//                                         BorderRadius.circular(16),
//                                   ),
//                                   child: const Icon(
//                                     Icons.handyman_rounded,
//                                     color: Colors.white,
//                                     size: 28,
//                                   ),
//                                 ),
//                                 const SizedBox(height: 22),
//                                 const Text(
//                                   'Build your service profile',
//                                   style: TextStyle(
//                                     color: Colors.white,
//                                     fontSize: 27,
//                                     height: 1.15,
//                                     fontWeight: FontWeight.w800,
//                                   ),
//                                 ),
//                                 const SizedBox(height: 9),
//                                 Text(
//                                   'Choose the services you want to provide. '
//                                   'You can manage your selections later.',
//                                   style: TextStyle(
//                                     color: Colors.white.withValues(
//                                       alpha: 0.85,
//                                     ),
//                                     fontSize: 14,
//                                     height: 1.5,
//                                   ),
//                                 ),
//                                 const SizedBox(height: 20),
//                                 GetBuilder<SubcategorySubscriptionController>(
//                                   builder: (subscriptionsController) {
//                                     final count = subscriptionsController
//                                         .subscriptionList.length;

//                                     return Container(
//                                       padding: const EdgeInsets.symmetric(
//                                         horizontal: 14,
//                                         vertical: 11,
//                                       ),
//                                       decoration: BoxDecoration(
//                                         color: Colors.white.withValues(
//                                           alpha: 0.15,
//                                         ),
//                                         borderRadius:
//                                             BorderRadius.circular(14),
//                                         border: Border.all(
//                                           color: Colors.white24,
//                                         ),
//                                       ),
//                                       child: Row(
//                                         children: [
//                                           const Icon(
//                                             Icons.check_circle_rounded,
//                                             color: Colors.white,
//                                             size: 21,
//                                           ),
//                                           const SizedBox(width: 10),
//                                           Expanded(
//                                             child: Text(
//                                               '$count service${count == 1 ? '' : 's'} selected',
//                                               style: const TextStyle(
//                                                 color: Colors.white,
//                                                 fontSize: 14,
//                                                 fontWeight: FontWeight.w700,
//                                               ),
//                                             ),
//                                           ),
//                                           if (_loadingCount)
//                                             const SizedBox(
//                                               height: 16,
//                                               width: 16,
//                                               child:
//                                                   CircularProgressIndicator(
//                                                 strokeWidth: 2,
//                                                 color: Colors.white,
//                                               ),
//                                             ),
//                                         ],
//                                       ),
//                                     );
//                                   },
//                                 ),
//                               ],
//                             ),
//                           ),
//                         ),

//                         SliverToBoxAdapter(
//                           child: Padding(
//                             padding: const EdgeInsets.fromLTRB(
//                                 20, 24, 20, 12),
//                             child: Text(
//                               'Choose a category',
//                               style: TextStyle(
//                                 color: textColor,
//                                 fontSize: 19,
//                                 fontWeight: FontWeight.w800,
//                               ),
//                             ),
//                           ),
//                         ),

//                         SliverToBoxAdapter(
//                           child: SizedBox(
//                             height: 104,
//                             child: ListView.separated(
//                               padding: const EdgeInsets.symmetric(
//                                 horizontal: 20,
//                               ),
//                               scrollDirection: Axis.horizontal,
//                               itemCount: categories.length,
//                               separatorBuilder: (_, __) =>
//                                   const SizedBox(width: 12),
//                               itemBuilder: (context, index) {
//                                 final category = categories[index];
//                                 final selected = index == safeIndex;

//                                 return InkWell(
//                                   borderRadius:
//                                       BorderRadius.circular(18),
//                                   onTap: () {
//                                     controller.changeCategory(index);
//                                     controller.getSubCategoryList(
//                                       offset: 1,
//                                       isFromPagination: false,
//                                     );
//                                   },
//                                   child: AnimatedContainer(
//                                     duration:
//                                         const Duration(milliseconds: 180),
//                                     width: 94,
//                                     padding: const EdgeInsets.all(10),
//                                     decoration: BoxDecoration(
//                                       color: selected
//                                           ? const Color(0xFFE7EFFF)
//                                           : (dark
//                                               ? const Color(0xFF1D2637)
//                                               : Colors.white),
//                                       borderRadius:
//                                           BorderRadius.circular(18),
//                                       border: Border.all(
//                                         color: selected
//                                             ? const Color(0xFF246BEB)
//                                             : (dark
//                                                 ? Colors.white12
//                                                 : const Color(0xFFE5E9F2)),
//                                         width: selected ? 1.8 : 1,
//                                       ),
//                                     ),
//                                     child: Column(
//                                       mainAxisAlignment:
//                                           MainAxisAlignment.center,
//                                       children: [
//                                         if (category.imageFullPath != null)
//                                           CustomImage(
//                                             image: category.imageFullPath!,
//                                             height: 32,
//                                             width: 32,
//                                           )
//                                         else
//                                           const Icon(
//                                             Icons.category_rounded,
//                                             size: 30,
//                                           ),
//                                         const SizedBox(height: 7),
//                                         Text(
//                                           category.name ?? 'Category',
//                                           maxLines: 1,
//                                           overflow: TextOverflow.ellipsis,
//                                           style: TextStyle(
//                                             fontSize: 11,
//                                             fontWeight: FontWeight.w700,
//                                             color: selected
//                                                 ? const Color(0xFF1758C5)
//                                                 : textColor,
//                                           ),
//                                         ),
//                                       ],
//                                     ),
//                                   ),
//                                 );
//                               },
//                             ),
//                           ),
//                         ),

//                         SliverToBoxAdapter(
//                           child: Padding(
//                             padding: const EdgeInsets.fromLTRB(
//                                 20, 24, 20, 12),
//                             child: Row(
//                               children: [
//                                 Expanded(
//                                   child: Text(
//                                     selectedCategory.name ?? 'Services',
//                                     style: TextStyle(
//                                       color: textColor,
//                                       fontSize: 19,
//                                       fontWeight: FontWeight.w800,
//                                     ),
//                                   ),
//                                 ),
//                                 Text(
//                                   '${subcategories.length} options',
//                                   style: TextStyle(
//                                     color: dark
//                                         ? Colors.white60
//                                         : const Color(0xFF7C879B),
//                                     fontSize: 12,
//                                   ),
//                                 ),
//                               ],
//                             ),
//                           ),
//                         ),

//                         if (controller.isSubCategoryLoading)
//                           const SliverFillRemaining(
//                             hasScrollBody: false,
//                             child: Center(
//                               child: CircularProgressIndicator(),
//                             ),
//                           )
//                         else if (subcategories.isEmpty)
//                           SliverFillRemaining(
//                             hasScrollBody: false,
//                             child: Center(
//                               child: Text(
//                                 'No services in this category yet.',
//                                 style: TextStyle(color: textColor),
//                               ),
//                             ),
//                           )
//                         else
//                           SliverPadding(
//                             padding: const EdgeInsets.fromLTRB(
//                                 20, 0, 20, 24),
//                             sliver: SliverList(
//                               delegate: SliverChildBuilderDelegate(
//                                 (context, index) {
//                                   final sub = subcategories[index];
//                                   final checked = sub.isSubscribed == 1;

//                                   return AnimatedContainer(
//                                     duration: const Duration(
//                                       milliseconds: 180,
//                                     ),
//                                     margin:
//                                         const EdgeInsets.only(bottom: 12),
//                                     decoration: BoxDecoration(
//                                       color: dark
//                                           ? const Color(0xFF1D2637)
//                                           : Colors.white,
//                                       borderRadius:
//                                           BorderRadius.circular(18),
//                                       border: Border.all(
//                                         color: checked
//                                             ? const Color(0xFF246BEB)
//                                             : (dark
//                                                 ? Colors.white12
//                                                 : const Color(0xFFE5E9F2)),
//                                         width: checked ? 1.7 : 1,
//                                       ),
//                                       boxShadow: [
//                                         if (!dark)
//                                           BoxShadow(
//                                             color: Colors.black.withValues(
//                                               alpha: 0.025,
//                                             ),
//                                             blurRadius: 12,
//                                             offset: const Offset(0, 4),
//                                           ),
//                                       ],
//                                     ),
//                                     child: CheckboxListTile(
//                                       value: checked,
//                                       onChanged: controller
//                                               .isSubscriptionLoading
//                                           ? null
//                                           : (_) => _toggleService(
//                                                 controller,
//                                                 sub,
//                                               ),
//                                       activeColor:
//                                           const Color(0xFF246BEB),
//                                       controlAffinity:
//                                           ListTileControlAffinity.trailing,
//                                       contentPadding:
//                                           const EdgeInsets.symmetric(
//                                         horizontal: 14,
//                                         vertical: 6,
//                                       ),
//                                       title: Text(
//                                         sub.name ?? 'Service',
//                                         style: TextStyle(
//                                           color: textColor,
//                                           fontWeight: FontWeight.w700,
//                                           fontSize: 14,
//                                         ),
//                                       ),
//                                       subtitle: Padding(
//                                         padding:
//                                             const EdgeInsets.only(top: 5),
//                                         child: Text(
//                                           '${sub.servicesCount ?? 0} service options'
//                                           '${(sub.description ?? '').isNotEmpty ? '\n${sub.description}' : ''}',
//                                           maxLines: 3,
//                                           overflow: TextOverflow.ellipsis,
//                                           style: TextStyle(
//                                             height: 1.4,
//                                             fontSize: 12,
//                                             color: dark
//                                                 ? Colors.white60
//                                                 : const Color(0xFF7C879B),
//                                           ),
//                                         ),
//                                       ),
//                                       secondary: Container(
//                                         height: 46,
//                                         width: 46,
//                                         decoration: BoxDecoration(
//                                           color: checked
//                                               ? const Color(0xFFE7EFFF)
//                                               : (dark
//                                                   ? const Color(0xFF293448)
//                                                   : const Color(0xFFF1F4F9)),
//                                           borderRadius:
//                                               BorderRadius.circular(14),
//                                         ),
//                                         child: ClipRRect(
//                                           borderRadius:
//                                               BorderRadius.circular(14),
//                                           child: CustomImage(
//                                             image: sub.imageFullPath ?? '',
//                                             height: 46,
//                                             width: 46,
//                                           ),
//                                         ),
//                                       ),
//                                     ),
//                                   );
//                                 },
//                                 childCount: subcategories.length,
//                               ),
//                             ),
//                           ),
//                       ],
//                     ),
//                   ),

//                   Container(
//                     padding: const EdgeInsets.fromLTRB(20, 14, 20, 18),
//                     decoration: BoxDecoration(
//                       color: dark
//                           ? const Color(0xFF151D2B)
//                           : Colors.white,
//                       border: Border(
//                         top: BorderSide(
//                           color: dark
//                               ? Colors.white12
//                               : const Color(0xFFE8ECF3),
//                         ),
//                       ),
//                     ),
//                     child: SafeArea(
//                       top: false,
//                       child: SizedBox(
//                         width: double.infinity,
//                         height: 54,
//                         child: ElevatedButton(
//                           onPressed: _continuing ? null : _continue,
//                           style: ElevatedButton.styleFrom(
//                             backgroundColor:
//                                 const Color(0xFF246BEB),
//                             foregroundColor: Colors.white,
//                             shape: RoundedRectangleBorder(
//                               borderRadius: BorderRadius.circular(16),
//                             ),
//                             elevation: 0,
//                           ),
//                           child: _continuing
//                               ? const SizedBox(
//                                   height: 22,
//                                   width: 22,
//                                   child: CircularProgressIndicator(
//                                     strokeWidth: 2,
//                                     color: Colors.white,
//                                   ),
//                                 )
//                               : const Row(
//                                   mainAxisAlignment:
//                                       MainAxisAlignment.center,
//                                   children: [
//                                     Text(
//                                       'Continue to dashboard',
//                                       style: TextStyle(
//                                         fontSize: 15,
//                                         fontWeight: FontWeight.w800,
//                                       ),
//                                     ),
//                                     SizedBox(width: 10),
//                                     Icon(
//                                       Icons.arrow_forward_rounded,
//                                       size: 20,
//                                     ),
//                                   ],
//                                 ),
//                         ),
//                       ),
//                     ),
//                   ),
//                 ],
//               );
//             },
//           ),
//         ),
//       ),
//     );
//   }
// }

import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:d360captain/utils/core_export.dart';
import 'package:d360captain/helper/gender_filter.dart';

class ServiceSetupScreen extends StatefulWidget {
  const ServiceSetupScreen({super.key});

  @override
  State<ServiceSetupScreen> createState() => _ServiceSetupScreenState();
}

class _ServiceSetupScreenState extends State<ServiceSetupScreen> {
  bool _continuing = false;
  bool _loadingCount = false;
  bool _fixingCategory = false;

  @override
  void initState() {
    super.initState();

    Get.find<ServiceCategoryController>()
        .getCategoryList(reloadSubcategory: true);

    _refreshSubscriptions();
  }

  Future<bool> _refreshSubscriptions() async {
    if (!Get.isRegistered<SubcategorySubscriptionController>()) {
      return false;
    }

    final controller = Get.find<SubcategorySubscriptionController>();
    return controller.getMySubscriptionData(1, false);
  }

  Future<void> _toggleService(
    ServiceCategoryController controller,
    ServiceSubCategoryModel sub,
  ) async {
    if (controller.isSubscriptionLoading || sub.id == null) return;

    final index = controller.serviceSubCategoryList.indexOf(sub);
    if (index < 0) return;

    final result = await controller.changeSubscriptionStatus(
      sub.id.toString(),
      index,
      fromPage: 'category',
    );

    if (!mounted) return;

    if (result.isSuccess != true) {
      showCustomSnackBar(
        result.message,
        type: ToasterMessageType.error,
      );
      return;
    }

    setState(() => _loadingCount = true);

    final refreshed = await _refreshSubscriptions();

    if (!mounted) return;

    setState(() => _loadingCount = false);

    if (!refreshed) {
      showCustomSnackBar(
        'Service updated, but the selected count could not be refreshed.',
        type: ToasterMessageType.error,
      );
    }
  }

  Future<void> _continue() async {
    if (_continuing) return;

    setState(() => _continuing = true);

    try {
      final loaded = await _refreshSubscriptions();

      if (!mounted) return;

      if (!loaded) {
        showCustomSnackBar(
          'Could not verify your selected services. Please try again.',
          type: ToasterMessageType.error,
        );
        return;
      }

      final subscriptions =
          Get.find<SubcategorySubscriptionController>().subscriptionList;

      if (subscriptions.isEmpty) {
        showCustomSnackBar(
          'Please select at least one service to continue.',
          type: ToasterMessageType.error,
        );
        return;
      }

      Get.offAll(() => const BottomNavScreen(pageIndex: 0));
    } finally {
      if (mounted) setState(() => _continuing = false);
    }
  }

  @override
  Widget build(BuildContext context) {
    final dark = Get.isDarkMode;

    final background = dark
        ? const Color(0xFF101521)
        : const Color(0xFFF5F7FB);

    final textColor = dark ? Colors.white : const Color(0xFF172033);

    return PopScope(
      canPop: false,
      child: Scaffold(
        backgroundColor: background,
        body: SafeArea(
          child: GetBuilder<ServiceCategoryController>(
            builder: (controller) {
              final categories = controller.serviceCategoryList;

              if (categories == null) {
                return const Center(
                  child: CircularProgressIndicator(),
                );
              }

              if (categories.isEmpty) {
                return const Center(
                  child: Text('No services available right now.'),
                );
              }

              final providerGender = Get.find<UserProfileController>()
                  .providerModel
                  ?.content
                  ?.providerInfo
                  ?.owner
                  ?.gender;

              // Original indexes of categories this provider may see
              final visibleCategoryIndexes = <int>[
                for (int i = 0; i < categories.length; i++)
                  if (genderAllowsService(categories[i].name, providerGender))
                    i,
              ];

              if (visibleCategoryIndexes.isEmpty) {
                return const Center(
                  child: Text('No services available right now.'),
                );
              }

              final selectedIndex = controller.selectedCategory;
              final safeIndex = visibleCategoryIndexes.contains(selectedIndex)
                  ? selectedIndex
                  : visibleCategoryIndexes.first;

              // If the selected category is hidden for this gender,
              // jump to the first visible one.
              if (safeIndex != selectedIndex && !_fixingCategory) {
                _fixingCategory = true;
                WidgetsBinding.instance.addPostFrameCallback((_) {
                  controller.changeCategory(safeIndex);
                  controller.getSubCategoryList(
                    offset: 1,
                    isFromPagination: false,
                  );
                  _fixingCategory = false;
                });
              }

              final selectedCategory = categories[safeIndex];

              final subcategories = controller.serviceSubCategoryList
                  .where((s) => genderAllowsService(s.name, providerGender))
                  .toList();

              return Column(
                children: [
                  Expanded(
                    child: CustomScrollView(
                      physics: const BouncingScrollPhysics(),
                      slivers: [
                        SliverToBoxAdapter(
                          child: Container(
                            width: double.infinity,
                            padding: const EdgeInsets.fromLTRB(
                                22, 24, 22, 26),
                            decoration: const BoxDecoration(
                              gradient: LinearGradient(
                                colors: [
                                  Color(0xFF1769E0),
                                  Color(0xFF5736C8),
                                ],
                                begin: Alignment.topLeft,
                                end: Alignment.bottomRight,
                              ),
                              borderRadius: BorderRadius.vertical(
                                bottom: Radius.circular(30),
                              ),
                            ),
                            child: Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                Container(
                                  padding: const EdgeInsets.all(12),
                                  decoration: BoxDecoration(
                                    color: Colors.white.withValues(
                                      alpha: 0.15,
                                    ),
                                    borderRadius:
                                        BorderRadius.circular(16),
                                  ),
                                  child: const Icon(
                                    Icons.handyman_rounded,
                                    color: Colors.white,
                                    size: 28,
                                  ),
                                ),
                                const SizedBox(height: 22),
                                const Text(
                                  'Build your service profile',
                                  style: TextStyle(
                                    color: Colors.white,
                                    fontSize: 27,
                                    height: 1.15,
                                    fontWeight: FontWeight.w800,
                                  ),
                                ),
                                const SizedBox(height: 9),
                                Text(
                                  'Choose the services you want to provide. '
                                  'You can manage your selections later.',
                                  style: TextStyle(
                                    color: Colors.white.withValues(
                                      alpha: 0.85,
                                    ),
                                    fontSize: 14,
                                    height: 1.5,
                                  ),
                                ),
                                const SizedBox(height: 20),
                                GetBuilder<SubcategorySubscriptionController>(
                                  builder: (subscriptionsController) {
                                    final count = subscriptionsController
                                        .subscriptionList.length;

                                    return Container(
                                      padding: const EdgeInsets.symmetric(
                                        horizontal: 14,
                                        vertical: 11,
                                      ),
                                      decoration: BoxDecoration(
                                        color: Colors.white.withValues(
                                          alpha: 0.15,
                                        ),
                                        borderRadius:
                                            BorderRadius.circular(14),
                                        border: Border.all(
                                          color: Colors.white24,
                                        ),
                                      ),
                                      child: Row(
                                        children: [
                                          const Icon(
                                            Icons.check_circle_rounded,
                                            color: Colors.white,
                                            size: 21,
                                          ),
                                          const SizedBox(width: 10),
                                          Expanded(
                                            child: Text(
                                              '$count service${count == 1 ? '' : 's'} selected',
                                              style: const TextStyle(
                                                color: Colors.white,
                                                fontSize: 14,
                                                fontWeight: FontWeight.w700,
                                              ),
                                            ),
                                          ),
                                          if (_loadingCount)
                                            const SizedBox(
                                              height: 16,
                                              width: 16,
                                              child:
                                                  CircularProgressIndicator(
                                                strokeWidth: 2,
                                                color: Colors.white,
                                              ),
                                            ),
                                        ],
                                      ),
                                    );
                                  },
                                ),
                              ],
                            ),
                          ),
                        ),

                        SliverToBoxAdapter(
                          child: Padding(
                            padding: const EdgeInsets.fromLTRB(
                                20, 24, 20, 12),
                            child: Text(
                              'Choose a category',
                              style: TextStyle(
                                color: textColor,
                                fontSize: 19,
                                fontWeight: FontWeight.w800,
                              ),
                            ),
                          ),
                        ),

                        SliverToBoxAdapter(
                          child: SizedBox(
                            height: 104,
                            child: ListView.separated(
                              padding: const EdgeInsets.symmetric(
                                horizontal: 20,
                              ),
                              scrollDirection: Axis.horizontal,
                              itemCount: visibleCategoryIndexes.length,
                              separatorBuilder: (_, __) =>
                                  const SizedBox(width: 12),
                              itemBuilder: (context, index) {
                                final originalIndex =
                                    visibleCategoryIndexes[index];
                                final category = categories[originalIndex];
                                final selected = originalIndex == safeIndex;

                                return InkWell(
                                  borderRadius:
                                      BorderRadius.circular(18),
                                  onTap: () {
                                    controller.changeCategory(originalIndex);
                                    controller.getSubCategoryList(
                                      offset: 1,
                                      isFromPagination: false,
                                    );
                                  },
                                  child: AnimatedContainer(
                                    duration:
                                        const Duration(milliseconds: 180),
                                    width: 94,
                                    padding: const EdgeInsets.all(10),
                                    decoration: BoxDecoration(
                                      color: selected
                                          ? const Color(0xFFE7EFFF)
                                          : (dark
                                              ? const Color(0xFF1D2637)
                                              : Colors.white),
                                      borderRadius:
                                          BorderRadius.circular(18),
                                      border: Border.all(
                                        color: selected
                                            ? const Color(0xFF246BEB)
                                            : (dark
                                                ? Colors.white12
                                                : const Color(0xFFE5E9F2)),
                                        width: selected ? 1.8 : 1,
                                      ),
                                    ),
                                    child: Column(
                                      mainAxisAlignment:
                                          MainAxisAlignment.center,
                                      children: [
                                        if (category.imageFullPath != null)
                                          CustomImage(
                                            image: category.imageFullPath!,
                                            height: 32,
                                            width: 32,
                                          )
                                        else
                                          const Icon(
                                            Icons.category_rounded,
                                            size: 30,
                                          ),
                                        const SizedBox(height: 7),
                                        Text(
                                          category.name ?? 'Category',
                                          maxLines: 1,
                                          overflow: TextOverflow.ellipsis,
                                          style: TextStyle(
                                            fontSize: 11,
                                            fontWeight: FontWeight.w700,
                                            color: selected
                                                ? const Color(0xFF1758C5)
                                                : textColor,
                                          ),
                                        ),
                                      ],
                                    ),
                                  ),
                                );
                              },
                            ),
                          ),
                        ),

                        SliverToBoxAdapter(
                          child: Padding(
                            padding: const EdgeInsets.fromLTRB(
                                20, 24, 20, 12),
                            child: Row(
                              children: [
                                Expanded(
                                  child: Text(
                                    selectedCategory.name ?? 'Services',
                                    style: TextStyle(
                                      color: textColor,
                                      fontSize: 19,
                                      fontWeight: FontWeight.w800,
                                    ),
                                  ),
                                ),
                                Text(
                                  '${subcategories.length} options',
                                  style: TextStyle(
                                    color: dark
                                        ? Colors.white60
                                        : const Color(0xFF7C879B),
                                    fontSize: 12,
                                  ),
                                ),
                              ],
                            ),
                          ),
                        ),

                        if (controller.isSubCategoryLoading)
                          const SliverFillRemaining(
                            hasScrollBody: false,
                            child: Center(
                              child: CircularProgressIndicator(),
                            ),
                          )
                        else if (subcategories.isEmpty)
                          SliverFillRemaining(
                            hasScrollBody: false,
                            child: Center(
                              child: Text(
                                'No services in this category yet.',
                                style: TextStyle(color: textColor),
                              ),
                            ),
                          )
                        else
                          SliverPadding(
                            padding: const EdgeInsets.fromLTRB(
                                20, 0, 20, 24),
                            sliver: SliverList(
                              delegate: SliverChildBuilderDelegate(
                                (context, index) {
                                  final sub = subcategories[index];
                                  final checked = sub.isSubscribed == 1;

                                  return AnimatedContainer(
                                    duration: const Duration(
                                      milliseconds: 180,
                                    ),
                                    margin:
                                        const EdgeInsets.only(bottom: 12),
                                    decoration: BoxDecoration(
                                      color: dark
                                          ? const Color(0xFF1D2637)
                                          : Colors.white,
                                      borderRadius:
                                          BorderRadius.circular(18),
                                      border: Border.all(
                                        color: checked
                                            ? const Color(0xFF246BEB)
                                            : (dark
                                                ? Colors.white12
                                                : const Color(0xFFE5E9F2)),
                                        width: checked ? 1.7 : 1,
                                      ),
                                      boxShadow: [
                                        if (!dark)
                                          BoxShadow(
                                            color: Colors.black.withValues(
                                              alpha: 0.025,
                                            ),
                                            blurRadius: 12,
                                            offset: const Offset(0, 4),
                                          ),
                                      ],
                                    ),
                                    child: CheckboxListTile(
                                      value: checked,
                                      onChanged: controller
                                              .isSubscriptionLoading
                                          ? null
                                          : (_) => _toggleService(
                                                controller,
                                                sub,
                                              ),
                                      activeColor:
                                          const Color(0xFF246BEB),
                                      controlAffinity:
                                          ListTileControlAffinity.trailing,
                                      contentPadding:
                                          const EdgeInsets.symmetric(
                                        horizontal: 14,
                                        vertical: 6,
                                      ),
                                      title: Text(
                                        sub.name ?? 'Service',
                                        style: TextStyle(
                                          color: textColor,
                                          fontWeight: FontWeight.w700,
                                          fontSize: 14,
                                        ),
                                      ),
                                      subtitle: Padding(
                                        padding:
                                            const EdgeInsets.only(top: 5),
                                        child: Text(
                                          '${sub.servicesCount ?? 0} service options'
                                          '${(sub.description ?? '').isNotEmpty ? '\n${sub.description}' : ''}',
                                          maxLines: 3,
                                          overflow: TextOverflow.ellipsis,
                                          style: TextStyle(
                                            height: 1.4,
                                            fontSize: 12,
                                            color: dark
                                                ? Colors.white60
                                                : const Color(0xFF7C879B),
                                          ),
                                        ),
                                      ),
                                      secondary: Container(
                                        height: 46,
                                        width: 46,
                                        decoration: BoxDecoration(
                                          color: checked
                                              ? const Color(0xFFE7EFFF)
                                              : (dark
                                                  ? const Color(0xFF293448)
                                                  : const Color(0xFFF1F4F9)),
                                          borderRadius:
                                              BorderRadius.circular(14),
                                        ),
                                        child: ClipRRect(
                                          borderRadius:
                                              BorderRadius.circular(14),
                                          child: CustomImage(
                                            image: sub.imageFullPath ?? '',
                                            height: 46,
                                            width: 46,
                                          ),
                                        ),
                                      ),
                                    ),
                                  );
                                },
                                childCount: subcategories.length,
                              ),
                            ),
                          ),
                      ],
                    ),
                  ),

                  Container(
                    padding: const EdgeInsets.fromLTRB(20, 14, 20, 18),
                    decoration: BoxDecoration(
                      color: dark
                          ? const Color(0xFF151D2B)
                          : Colors.white,
                      border: Border(
                        top: BorderSide(
                          color: dark
                              ? Colors.white12
                              : const Color(0xFFE8ECF3),
                        ),
                      ),
                    ),
                    child: SafeArea(
                      top: false,
                      child: SizedBox(
                        width: double.infinity,
                        height: 54,
                        child: ElevatedButton(
                          onPressed: _continuing ? null : _continue,
                          style: ElevatedButton.styleFrom(
                            backgroundColor:
                                const Color(0xFF246BEB),
                            foregroundColor: Colors.white,
                            shape: RoundedRectangleBorder(
                              borderRadius: BorderRadius.circular(16),
                            ),
                            elevation: 0,
                          ),
                          child: _continuing
                              ? const SizedBox(
                                  height: 22,
                                  width: 22,
                                  child: CircularProgressIndicator(
                                    strokeWidth: 2,
                                    color: Colors.white,
                                  ),
                                )
                              : const Row(
                                  mainAxisAlignment:
                                      MainAxisAlignment.center,
                                  children: [
                                    Text(
                                      'Continue to dashboard',
                                      style: TextStyle(
                                        fontSize: 15,
                                        fontWeight: FontWeight.w800,
                                      ),
                                    ),
                                    SizedBox(width: 10),
                                    Icon(
                                      Icons.arrow_forward_rounded,
                                      size: 20,
                                    ),
                                  ],
                                ),
                        ),
                      ),
                    ),
                  ),
                ],
              );
            },
          ),
        ),
      ),
    );
  }
}