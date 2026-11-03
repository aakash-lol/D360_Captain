import 'package:get/get.dart';
import 'package:d360captain/utils/core_export.dart';
import 'package:d360captain/utils/d360_colors.dart';
import 'package:d360captain/utils/styles.dart';
import 'package:flutter/material.dart';

class ConversationListScreen extends StatefulWidget {
  final String? fromNotification;
  const ConversationListScreen({super.key, this.fromNotification});

  @override
  State<ConversationListScreen> createState() =>
      _ConversationListScreenState();
}

class _ConversationListScreenState extends State<ConversationListScreen>
    with SingleTickerProviderStateMixin {
  @override
  void initState() {
    super.initState();
    Get.find<ConversationController>()
        .clearSearchController(shouldUpdate: false);
    _loadData();
  }

  Future<void> _loadData() async {
    await Get.find<ConversationController>()
        .getChannelList(1, type: 'serviceman');
    Get.find<ConversationController>().getChannelList(1, type: 'customer');
  }

  @override
  Widget build(BuildContext context) {
    final isDark = Get.isDarkMode;

    return Scaffold(
      backgroundColor: isDark ? D360Colors.blackBase : D360Colors.backgroundGray,
      appBar: _ChatAppBar(
        isDark: isDark,
        onBack: () {
          if (widget.fromNotification == 'fromNotification') {
            Get.offNamed(RouteHelper.getInitialRoute());
          } else {
            final ctrl = Get.find<ConversationController>();
            if (ctrl.isActiveSuffixIcon && ctrl.isSearchComplete) {
              ctrl.clearSearchController();
            } else {
              Get.back();
            }
          }
        },
      ),
      body: SafeArea(
        child: GetBuilder<ConversationController>(
          builder: (ctrl) {
            if (ctrl.customerChannelList == null) {
              return const ConversationListShimmer();
            }

            final isLandscape = MediaQuery.sizeOf(context).height < 500;

            return Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                // ── Search Bar ──────────────────────────────────────
                Padding(
                  padding: EdgeInsets.fromLTRB(16, isLandscape ? 4 : 12, 16, 0),
                  child: const ConversationSearchWidget(),
                ),
                SizedBox(height: isLandscape ? 4 : 10),

                // ── Admin Channel (if any) ──────────────────────────
                if (ctrl.adminConversationModel != null)
                  Padding(
                    padding: EdgeInsets.fromLTRB(16, 0, 16, isLandscape ? 2 : 4),
                    child: ChannelItem(
                      channelData: ctrl.adminConversationModel!,
                      isAdmin: true,
                    ),
                  ),

                // ── Tab Bar ─────────────────────────────────────────
                Padding(
                  padding: const EdgeInsets.symmetric(horizontal: 16),
                  child: ConversationListTabview(
                      tabController: ctrl.tabController),
                ),
                SizedBox(height: isLandscape ? 2 : 4),

                // ── Tab Content ─────────────────────────────────────
                Expanded(
                  child: TabBarView(
                    controller: ctrl.tabController,
                    children: [
                      // Customer channels
                      ctrl.searchedChannelList == null &&
                              !ctrl.isSearchComplete
                          ? const ConversationSearchShimmer()
                          : ConversationListView(
                              channelList: ctrl.isSearchComplete
                                  ? ctrl.searchedCustomerChannelList
                                  : ctrl.customerChannelList!,
                              tabIndex: 0,
                            ),

                      // Serviceman channels
                      ctrl.searchedChannelList == null &&
                              !ctrl.isSearchComplete
                          ? const ConversationSearchShimmer()
                          : ConversationListView(
                              channelList: ctrl.isSearchComplete
                                  ? ctrl.searchedServicemanChannelList
                                  : ctrl.servicemanChannelList ?? [],
                              tabIndex: 1,
                            ),
                    ],
                  ),
                ),
              ],
            );
          },
        ),
      ),
    );
  }
}

// ─── Chat AppBar ──────────────────────────────────────────────────────────────
class _ChatAppBar extends StatelessWidget implements PreferredSizeWidget {
  final bool isDark;
  final VoidCallback onBack;

  const _ChatAppBar({required this.isDark, required this.onBack});

  @override
  Widget build(BuildContext context) {
    return AppBar(
      elevation: 0,
      backgroundColor: isDark ? D360Colors.blackBase : Colors.white,
      surfaceTintColor: Colors.transparent,
      leading: IconButton(
        icon: Icon(
          Icons.arrow_back_ios_new_rounded,
          size: 18,
          color: isDark ? Colors.white : D360Colors.ucBlack,
        ),
        onPressed: onBack,
      ),
      title: Text(
        'inbox'.tr,
        style: robotoBold.copyWith(
          fontSize: 18,
          color: isDark ? D360Colors.textPrimaryDark : D360Colors.textPrimaryLight,
          fontWeight: FontWeight.w700,
        ),
      ),
      bottom: PreferredSize(
        preferredSize: const Size.fromHeight(1),
        child: Container(
          height: 1,
          color: isDark ? D360Colors.dividerDark : D360Colors.dividerLight,
        ),
      ),
    );
  }

  @override
  Size get preferredSize => const Size.fromHeight(57);
}
