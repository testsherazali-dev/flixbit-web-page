import 'package:flixbit/src/helpers/format_helper.dart';
import 'package:flixbit/src/models/reward_model.dart';
import 'package:flixbit/src/models/wallet_models.dart';
import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:provider/provider.dart';

import '../../l10n/app_localizations.dart';
import '../config/points_config.dart';
import '../models/reward_redemption_model.dart';
import '../providers/reward_provider.dart';
import '../res/app_colors.dart';
import '../res/apptextstyles.dart';
import '../routes/router_enum.dart';

class DisplayMessageHelper {
  static void showSnackbarMessage(BuildContext context, {required String title, IconData? icon, Color? backgroundColor, Color textIconColor = Colors.white}){
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: Row(
          spacing: 8,
          children: [
            if(icon != null)
              Icon(icon, color: textIconColor),
            Text(title),
          ],
        ),
        backgroundColor: backgroundColor,
      ),
    );
  }

  static Future<void> showOfferRedemptionSuccess(BuildContext context, {required String offerId, required int pointsEarned}) async {
    return showDialog(
      context: context,
      barrierDismissible: false,
      builder: (context) => AlertDialog(
        backgroundColor: AppColors.cardBgColor,
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16),),
        content: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Icon(Icons.check_circle, color: Colors.green, size: 80,),
            const SizedBox(height: 16),
            Text('Offer Redeemed!', style: AppTextStyles.headingTextStyle3.copyWith(color: Colors.green,),),
            const SizedBox(height: 12),
            Text('You earned $pointsEarned Flixbit points', style: AppTextStyles.bodyTextStyle.copyWith(color: AppColors.primaryColor,), textAlign: TextAlign.center,),
            const SizedBox(height: 8),
            Text(
              'This offer has been added to your redemptions',
              style: AppTextStyles.bodyTextStyle.copyWith(color: AppColors.unSelectedGreyColor,),
              textAlign: TextAlign.center,
            ),
          ],
        ),
        actions: [
          TextButton(
            onPressed: ()=> context.pop(),
            child: Text('View Details', style: AppTextStyles.buttonTextStyle.copyWith(color: AppColors.primaryColor,),),
          ),
          ElevatedButton(
            onPressed: () {
              Navigator.pop(context);
              context.push('${RouterEnum.offerDetailView.routeName}?offerId=$offerId');
            },
            style: ElevatedButton.styleFrom(backgroundColor: AppColors.primaryColor,),
            child: const Text('View Offer'),
          ),
        ],
      ),
    );
  }

  static void showQRScannerInfoDialog(BuildContext context,) {
    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        backgroundColor: AppColors.cardBgColor,
        title: Text('QR Code Points', style: AppTextStyles.subHeadingTextStyle,),
        content: Column(
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.start,
          spacing: 16,
          children: [
            Text('Earn points by scanning seller QR codes:', style: AppTextStyles.bodyTextStyle,),
            Column(
              spacing: 8,
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                _buildInfoRow(icon: Icons.qr_code, text: '${PointsConfig.getPoints("qr_scan")} points per scan',),
                _buildInfoRow(icon: Icons.timer, text: '${PointsConfig.cooldowns["qr_scan"]} min cooldown',),
                _buildInfoRow(icon: Icons.calendar_today, text: 'Up to ${PointsConfig.dailyLimits["qr_scan"]} points daily',),
              ],
            ),
            Container(
              padding: const EdgeInsets.all(12),
              decoration: BoxDecoration(color: AppColors.primaryColor.withValues(alpha: 0.1), borderRadius: BorderRadius.circular(8),),
              child: Row(
                spacing: 8,
                children: [
                  Icon(Icons.info_outline, color: AppColors.primaryColor, size: 20),
                  Expanded(child: Text('Points are awarded instantly after scanning', style: AppTextStyles.smallTextStyle.copyWith(color: AppColors.primaryColor,),),),
                ],
              ),
            ),
          ],
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context),
            child: Text('Got it', style: AppTextStyles.buttonTextStyle.copyWith(color: AppColors.primaryColor,),),
          ),
        ],
      ),
    );
  }

  static Widget _buildInfoRow({required IconData icon, required String text}) {
    return Row(
      spacing: 12,
      children: [
        Icon(icon, color: AppColors.primaryColor, size: 20),
        Expanded(child: Text(text, style: AppTextStyles.bodyTextStyle,),),
      ],
    );
  }


  //Tournament messages helper
  static void showTournamentPointsInfo(BuildContext context) {
    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        backgroundColor: AppColors.darkBgColor,
        title: Row(
          spacing: 8,
          children: [
            Icon(Icons.emoji_events, color: AppColors.greenColor),
            Text('Tournament Earnings', style: AppTextStyles.headingTextStyle3,),
          ],
        ),
        content: Column(
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.start,
          spacing: 12,
          children: [
            Text('Tournament Points are Flixbit Points!', style: AppTextStyles.bodyTextStyle.copyWith(fontWeight: FontWeight.bold,),),
            Text(
              'The number shown here represents the total Flixbit points you\'ve earned specifically from tournament activities (predictions, qualifications, wins).',
              style: AppTextStyles.bodyTextStyle.copyWith(color: AppColors.lightGreyColor,),
            ),
            Container(
              padding: const EdgeInsets.all(12),
              decoration: BoxDecoration(
                color: AppColors.greenColor.withValues(alpha: 0.1),
                borderRadius: BorderRadius.circular(8),
                border: Border.all(color: AppColors.greenColor.withValues(alpha: 0.3)),
              ),
              child: Row(
                spacing: 8,
                children: [
                  Icon(Icons.info_outline, color: AppColors.greenColor, size: 20),
                  Expanded(
                    child: Text(
                      'These points are already included in your main Flixbit balance. No conversion needed!',
                      style: AppTextStyles.smallTextStyle.copyWith(color: AppColors.greenColor,),
                    ),
                  ),
                ],
              ),
            ),
          ],
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context),
            child: Text('Got it',style: TextStyle(color: AppColors.primaryColor),),
          ),
        ],
      ),
    );
  }

  //Wallet dialog
  static void showFilterDialog(
      BuildContext context, {
        TransactionType? selectedType,
        required Function(bool, TransactionType ) onTransactionTypeSelected,
        TransactionSource? selectedSource,
        required Function(bool, TransactionSource ) onTransactionSourceSelected,
        required VoidCallback onClearTap
      }) {
    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        backgroundColor: AppColors.darkBgColor,
        title: Text(AppLocalizations.of(context)!.filterTransactions, style: AppTextStyles.headingTextStyle3,),
        content: SingleChildScrollView(
          child: Column(
            mainAxisSize: MainAxisSize.min,
            crossAxisAlignment: CrossAxisAlignment.start,
            spacing: 16,
            children: [
              Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                spacing: 8,
                children: [
                  Text(AppLocalizations.of(context)!.transactionType, style: AppTextStyles.bodyTextStyle,),
                  Wrap(
                    spacing: 8,
                    children: TransactionType.values.map((type) {
                      return ChoiceChip(
                          label: Text(type.toString().split('.').last),
                          selected: selectedType == type,
                          onSelected: (val){
                            onTransactionTypeSelected(val, type);
                            Navigator.pop(context);
                          }
                      );
                    }).toList(),
                  ),
                ],
              ),
          
              Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                spacing: 8,
                children: [
                  Text(AppLocalizations.of(context)!.source, style: AppTextStyles.bodyTextStyle,),
                  Wrap(
                    spacing: 8,
                    children: TransactionSource.values.map((source) {
                      return ChoiceChip(
                        label: Text(source.toString().split('.').last),
                        selected: selectedSource == source,
                        onSelected: (selected) {
                          onTransactionSourceSelected(selected, source);
                          Navigator.pop(context);
                        },
                      );
                    }).toList(),
                  ),
                ],
              ),
          
            ],
          ),
        ),
        actions: [
          TextButton(
            onPressed: () {
              onClearTap();
              Navigator.pop(context);
            },
            child: Text(AppLocalizations.of(context)!.clearAll),
          ),
          TextButton(
            onPressed: () => Navigator.pop(context),
            child: Text(AppLocalizations.of(context)!.close),
          ),
        ],
      ),
    );
  }
  
  //Reward page dialogs
  static void showRedemptionDialog(BuildContext context, {required Reward reward, required VoidCallback onRedeemRewardConfirmed}) {
    final rewardProvider = context.read<RewardProvider>();
    final newBalance = rewardProvider.userBalance - reward.pointsCost;

    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        backgroundColor: AppColors.cardBgColor,
        title: Text(
          'Confirm Redemption',
          style: AppTextStyles.subHeadingTextStyle,
        ),
        content: Column(
          mainAxisSize: MainAxisSize.min,
          spacing: 16,
          children: [
            Text(
              'Are you sure you want to redeem "${reward.title}"?',
              style: AppTextStyles.smallTextStyle,
              textAlign: TextAlign.center,
            ),

            Container(
              padding: const EdgeInsets.all(12),
              decoration: BoxDecoration(
                color: AppColors.darkBgColor.withValues(alpha: 0.5),
                borderRadius: BorderRadius.circular(8),
              ),
              child: Column(
                spacing: 8,
                children: [
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Text('Current Balance:', style: AppTextStyles.smallTextStyle),
                      Text('${rewardProvider.userBalance} points', style: AppTextStyles.smallTextStyle),
                    ],
                  ),
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Text('Cost:', style: AppTextStyles.smallTextStyle),
                      Text('-${reward.pointsCost} points', style: AppTextStyles.smallTextStyle.copyWith(color: AppColors.errorColor)),
                    ],
                  ),
                  const Divider(color: AppColors.darkGreyColor),
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Text('New Balance:', style: AppTextStyles.smallBoldTextStyle),
                      Text('$newBalance points', style: AppTextStyles.smallBoldTextStyle.copyWith(color: AppColors.primaryColor)),
                    ],
                  ),
                ],
              ),
            ),
          ],
        ),
        actions: [
          TextButton(
            onPressed: () => context.pop(),
            child: Text(
              'Cancel',
              style: AppTextStyles.smallTextStyle.copyWith(color: AppColors.lightGreyColor),
            ),
          ),
          ElevatedButton(
            onPressed: onRedeemRewardConfirmed,
            style: ElevatedButton.styleFrom(
              backgroundColor: AppColors.primaryColor,
              foregroundColor: AppColors.whiteColor,
            ),
            child: const Text('Confirm'),
          ),
        ],
      ),
    );
  }
  
  static void showRedemptionSuccess(BuildContext context, {required RewardRedemption redemption,required Reward reward}) {
    showDialog(
      context: context,
      barrierDismissible: false,
      builder: (context) => AlertDialog(
        backgroundColor: AppColors.cardBgColor,
        title: Row(
          spacing: 8,
          children: [
            Icon(Icons.check_circle, color: AppColors.successColor, size: 24,),
            Text('Redemption Successful!', style: AppTextStyles.subHeadingTextStyle,),
          ],
        ),
        content: Column(
          mainAxisSize: MainAxisSize.min,
          spacing: 16,
          children: [
            Text(
              'You have successfully redeemed "${reward.title}"!',
              style: AppTextStyles.smallTextStyle,
              textAlign: TextAlign.center,
            ),

            Container(
              padding: const EdgeInsets.all(16),
              decoration: BoxDecoration(
                color: AppColors.primaryColor.withValues(alpha: 0.1),
                borderRadius: BorderRadius.circular(8),
                border: Border.all(
                  color: AppColors.primaryColor.withValues(alpha: 0.3),
                ),
              ),
              child: Column(
                spacing: 8,
                children: [
                  Text(
                    'Your Redemption Code',
                    style: AppTextStyles.smallBoldTextStyle.copyWith(
                      color: AppColors.primaryColor,
                    ),
                  ),
                  Text(
                    redemption.redemptionCode,
                    style: AppTextStyles.headingTextStyle.copyWith(
                      color: AppColors.primaryColor,
                      letterSpacing: 2,
                    ),
                  ),
                  if (redemption.expiresAt != null)
                    Text('Expires: ${FormattingHelper.getRewardFormattedDate(redemption.expiresAt!)}', style: AppTextStyles.smallTextStyle.copyWith(color: AppColors.lightGreyColor,),),
                ],
              ),
            ),

            if (reward.rewardType == RewardType.digital)
              Text('Show this code to the merchant to redeem your reward.', style: AppTextStyles.smallTextStyle.copyWith(color: AppColors.lightGreyColor,), textAlign: TextAlign.center,),
          ],
        ),
        actions: [
          ElevatedButton(
            onPressed: () {
              context.pop();
              context.pop(); // Go back to rewards page
            },
            style: ElevatedButton.styleFrom(
              backgroundColor: AppColors.primaryColor,
              foregroundColor: AppColors.whiteColor,
            ),
            child: const Text('View My Rewards'),
          ),
        ],
      ),
    );
  }
}