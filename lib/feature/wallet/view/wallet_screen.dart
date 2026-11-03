import 'package:get/get.dart';
import 'package:d360captain/utils/core_export.dart';
import 'package:d360captain/utils/d360_colors.dart';
import 'package:d360captain/common/widgets/uc_section_header.dart';
import 'package:d360captain/common/widgets/uc_status_chip.dart';
import 'package:d360captain/helper/extension_helper.dart';

// ═══════════════════════════════════════════════════════════════════════════════
// D360 Wallet Screen — Financial Operational Hub
// ═══════════════════════════════════════════════════════════════════════════════
// Implements D360_UIUX_Master_Specification.md § P3.1
// Displays withdrawable balance, accounts receivable/payable, quick financial
// actions (Withdraw, Payment Methods, History), and recent transactions list.
// ═══════════════════════════════════════════════════════════════════════════════

class WalletScreen extends StatefulWidget {
  const WalletScreen({super.key});

  @override
  State<WalletScreen> createState() => _WalletScreenState();
}

class _WalletScreenState extends State<WalletScreen> {
  @override
  void initState() {
    super.initState();
    Get.find<UserProfileController>().getProviderInfo(reload: true);
    Get.find<TransactionController>().getWithdrawRequestList(1, false);
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: D360Colors.backgroundGray,
      appBar: const _WalletAppBar(),
      body: RefreshIndicator(
        color: D360Colors.brandBlue,
        backgroundColor: Colors.white,
        onRefresh: () async {
          await Get.find<UserProfileController>().getProviderInfo(reload: true);
          await Get.find<TransactionController>().getWithdrawRequestList(1, false);
        },
        child: SingleChildScrollView(
          physics: const AlwaysScrollableScrollPhysics(),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              const SizedBox(height: 16),
              // Balance Hero Card
              const _WalletHeroCard(),
              const SizedBox(height: 16),

              // Quick Actions Bar
              const _QuickActionsBar(),
              const SizedBox(height: 24),

              // Recent Transactions Header
              Padding(
                padding: const EdgeInsets.symmetric(horizontal: 16),
                child: UcSectionHeader(
                  title: 'transactions',
                  actionLabel: 'view_all',
                  onAction: () =>
                      Get.toNamed(RouteHelper.getTransactionListRoute()),
                ),
              ),
              const SizedBox(height: 12),

              // Transactions List
              const _TransactionListView(),
              const SizedBox(height: 32),
            ],
          ),
        ),
      ),
    );
  }
}

// ─── Wallet App Bar ────────────────────────────────────────────────────────────
class _WalletAppBar extends StatelessWidget implements PreferredSizeWidget {
  const _WalletAppBar();

  @override
  Widget build(BuildContext context) {
    return AppBar(
      elevation: 0,
      backgroundColor: Colors.white,
      surfaceTintColor: Colors.transparent,
      titleSpacing: 16,
      bottom: PreferredSize(
        preferredSize: const Size.fromHeight(1),
        child: Container(
          height: 1,
          color: D360Colors.dividerLight,
        ),
      ),
      title: Text(
        'wallet'.trTitle,
        style: d360H2.copyWith(
          fontSize: 18,
          color: D360Colors.textPrimaryLight,
          fontWeight: FontWeight.w700,
        ),
      ),
    );
  }

  @override
  Size get preferredSize => const Size.fromHeight(57);
}

// ─── Hero Balance Card ────────────────────────────────────────────────────────
class _WalletHeroCard extends StatelessWidget {
  const _WalletHeroCard();

  @override
  Widget build(BuildContext context) {
    return GetBuilder<UserProfileController>(builder: (profileCtrl) {
      final double receivable = double.tryParse(profileCtrl.providerModel
                  ?.content
                  ?.providerInfo
                  ?.owner
                  ?.account
                  ?.accountReceivable ??
              '0') ??
          0;
      final double payable = double.tryParse(profileCtrl.providerModel
                  ?.content
                  ?.providerInfo
                  ?.owner
                  ?.account
                  ?.accountPayable ??
              '0') ??
          0;

      final double withdrawable =
          (receivable > payable) ? (receivable - payable) : 0;

      return Container(
        margin: const EdgeInsets.symmetric(horizontal: 16),
        padding: const EdgeInsets.all(20),
        decoration: BoxDecoration(
          borderRadius: BorderRadius.circular(20),
          gradient: D360Colors.brandGradient,
          boxShadow: ucHeroShadow,
        ),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Text(
                  'withdrawable_balance'.trTitle,
                  style: ucCaption.copyWith(
                    fontSize: 12,
                    color: Colors.white.withValues(alpha: 0.8),
                    letterSpacing: 0.5,
                  ),
                ),
                Container(
                  padding:
                      const EdgeInsets.symmetric(horizontal: 10, vertical: 4),
                  decoration: BoxDecoration(
                    color: Colors.white.withValues(alpha: 0.15),
                    borderRadius: BorderRadius.circular(20),
                  ),
                  child: Row(
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      const Icon(Icons.account_balance_wallet_outlined,
                          size: 12, color: Colors.white),
                      const SizedBox(width: 4),
                      Text(
                        'wallet'.trTitle,
                        style: ucCaption.copyWith(
                          fontSize: 11,
                          color: Colors.white,
                          fontWeight: FontWeight.w600,
                        ),
                      ),
                    ],
                  ),
                ),
              ],
            ),
            const SizedBox(height: 8),
            Text(
              PriceConverter.convertPrice(withdrawable),
              style: d360Display.copyWith(
                fontSize: 30,
                color: Colors.white,
                fontWeight: FontWeight.w700,
                letterSpacing: -0.5,
              ),
            ),
            const SizedBox(height: 20),
            Divider(color: Colors.white.withValues(alpha: 0.2), height: 1),
            const SizedBox(height: 16),
            Row(
              children: [
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        'account_receivable'.trTitle,
                        style: ucCaption.copyWith(
                          fontSize: 11,
                          color: Colors.white.withValues(alpha: 0.7),
                        ),
                      ),
                      const SizedBox(height: 2),
                      Text(
                        PriceConverter.convertPrice(receivable),
                        style: d360H3.copyWith(
                          fontSize: 14,
                          color: Colors.white,
                          fontWeight: FontWeight.w600,
                        ),
                      ),
                    ],
                  ),
                ),
                Container(
                  height: 28,
                  width: 1,
                  color: Colors.white.withValues(alpha: 0.2),
                ),
                const SizedBox(width: 16),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        'account_payable'.trTitle,
                        style: ucCaption.copyWith(
                          fontSize: 11,
                          color: Colors.white.withValues(alpha: 0.7),
                        ),
                      ),
                      const SizedBox(height: 2),
                      Text(
                        PriceConverter.convertPrice(payable),
                        style: d360H3.copyWith(
                          fontSize: 14,
                          color: Colors.white,
                          fontWeight: FontWeight.w600,
                        ),
                      ),
                    ],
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

// ─── Quick Actions Bar ────────────────────────────────────────────────────────
class _QuickActionsBar extends StatelessWidget {
  const _QuickActionsBar();

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 16),
      child: GetBuilder<UserProfileController>(builder: (profileCtrl) {
        final double receivable = double.tryParse(profileCtrl.providerModel
                    ?.content
                    ?.providerInfo
                    ?.owner
                    ?.account
                    ?.accountReceivable ??
                '0') ??
            0;
        final double payable = double.tryParse(profileCtrl.providerModel
                    ?.content
                    ?.providerInfo
                    ?.owner
                    ?.account
                    ?.accountPayable ??
                '0') ??
            0;
        final double withdrawable =
            (receivable > payable) ? (receivable - payable) : 0;

        return Row(
          children: [
            Expanded(
              child: _ActionButton(
                icon: Icons.south_west_rounded,
                label: 'withdraw'.trTitle,
                onTap: () => Get.to(
                    () => WithdrawRequestScreen(amount: withdrawable)),
              ),
            ),
            const SizedBox(width: 12),
            Expanded(
              child: _ActionButton(
                icon: Icons.payment_rounded,
                label: 'payment_methods'.trTitle,
                onTap: () =>
                    Get.toNamed(RouteHelper.getPaymentInformationRoute()),
              ),
            ),
            const SizedBox(width: 12),
            Expanded(
              child: _ActionButton(
                icon: Icons.receipt_long_rounded,
                label: 'history'.trTitle,
                onTap: () =>
                    Get.toNamed(RouteHelper.getTransactionListRoute()),
              ),
            ),
          ],
        );
      }),
    );
  }
}

class _ActionButton extends StatelessWidget {
  final IconData icon;
  final String label;
  final VoidCallback onTap;

  const _ActionButton({
    required this.icon,
    required this.label,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        padding: const EdgeInsets.symmetric(vertical: 14),
        decoration: BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.circular(14),
          border: Border.all(
            color: D360Colors.cardBorder,
          ),
          boxShadow: ucCardShadow,
        ),
        child: Column(
          children: [
            Icon(
              icon,
              size: 22,
              color: D360Colors.brandBlue,
            ),
            const SizedBox(height: 6),
            Text(
              label,
              style: ucCaption.copyWith(
                fontSize: 11,
                fontWeight: FontWeight.w600,
                color: D360Colors.textPrimaryLight,
              ),
              maxLines: 1,
              overflow: TextOverflow.ellipsis,
            ),
          ],
        ),
      ),
    );
  }
}

// ─── Recent Transactions List ─────────────────────────────────────────────────
class _TransactionListView extends StatelessWidget {
  const _TransactionListView();

  @override
  Widget build(BuildContext context) {
    return GetBuilder<TransactionController>(builder: (ctrl) {
      if (ctrl.isLoading) {
        return Padding(
          padding: const EdgeInsets.symmetric(horizontal: 16),
          child: Column(
            children: List.generate(
              3,
              (_) => Container(
                margin: const EdgeInsets.only(bottom: 10),
                height: 70,
                decoration: BoxDecoration(
                  color: Colors.white,
                  borderRadius: BorderRadius.circular(14),
                ),
              ),
            ),
          ),
        );
      }

      final list = ctrl.transactionsList ?? [];

      if (list.isEmpty) {
        return Container(
          margin: const EdgeInsets.symmetric(horizontal: 16),
          padding: const EdgeInsets.symmetric(vertical: 32),
          width: double.infinity,
          decoration: BoxDecoration(
            color: Colors.white,
            borderRadius: BorderRadius.circular(16),
            border: Border.all(
              color: D360Colors.cardBorder,
            ),
          ),
          child: Column(
            children: [
              const Icon(
                Icons.receipt_long_outlined,
                size: 44,
                color: D360Colors.textSecondaryLight,
              ),
              const SizedBox(height: 10),
              Text(
                'no_transaction_found'.trTitle,
                style: ucLabelSm.copyWith(
                  color: D360Colors.textSecondaryLight,
                ),
              ),
            ],
          ),
        );
      }

      return ListView.builder(
        shrinkWrap: true,
        physics: const NeverScrollableScrollPhysics(),
        itemCount: list.take(5).length,
        itemBuilder: (context, index) {
          final tx = list[index];
          final amount = PriceConverter.convertPrice(
              double.tryParse('${tx.amount ?? 0}') ?? 0);
          final date = DateConverter.dateMonthYearTime(
              DateConverter.isoUtcStringToLocalDate(tx.createdAt ?? ''));
          final status = tx.isPaid == 1 ? 'completed' : 'pending';

          return Container(
            margin: const EdgeInsets.fromLTRB(16, 0, 16, 10),
            padding: const EdgeInsets.all(14),
            decoration: BoxDecoration(
              color: Colors.white,
              borderRadius: BorderRadius.circular(16),
              border: Border.all(
                color: D360Colors.cardBorder,
              ),
              boxShadow: ucCardShadow,
            ),
            child: Row(
              children: [
                Container(
                  width: 40,
                  height: 40,
                  decoration: BoxDecoration(
                    color: D360Colors.blue50,
                    borderRadius: BorderRadius.circular(10),
                  ),
                  child: const Icon(
                    Icons.south_west_rounded,
                    size: 18,
                    color: D360Colors.brandBlue,
                  ),
                ),
                const SizedBox(width: 12),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        'withdraw_request'.trTitle,
                        style: d360H3.copyWith(
                          fontSize: 14,
                          color: D360Colors.textPrimaryLight,
                          fontWeight: FontWeight.w700,
                        ),
                      ),
                      const SizedBox(height: 3),
                      Text(
                        date,
                        style: ucCaption.copyWith(
                          fontSize: 11,
                          color: D360Colors.textSecondaryLight,
                        ),
                      ),
                    ],
                  ),
                ),
                Column(
                  crossAxisAlignment: CrossAxisAlignment.end,
                  children: [
                    Text(
                      amount,
                      style: d360H3.copyWith(
                        fontSize: 14,
                        color: D360Colors.textPrimaryLight,
                        fontWeight: FontWeight.w700,
                      ),
                    ),
                    const SizedBox(height: 3),
                    UcStatusChip(status: status),
                  ],
                ),
              ],
            ),
          );
        },
      );
    });
  }
}
