import 'package:firebase_auth/firebase_auth.dart';
import 'package:flixbit/src/features/authentication/login_page.dart';
import 'package:flixbit/src/features/authentication/signup_page.dart';
import 'package:flixbit/src/features/language_settings_page.dart';
import 'package:flixbit/src/features/linked_accounts_page.dart';
import 'package:flixbit/src/features/main_menu/qr_scanner_page.dart';
import 'package:flixbit/src/features/main_menu/wallet_page/buy_flixbit_points_page.dart';
import 'package:flixbit/src/features/referral_page.dart';
import 'package:flixbit/src/features/rewards_page.dart';
import 'package:flixbit/src/features/reward_detail_page.dart';
import 'package:flixbit/src/features/my_rewards_page.dart';
import 'package:flixbit/src/features/notification_center_page.dart';
import 'package:flixbit/src/features/notification_permission_page.dart';
import 'package:flixbit/src/features/admin/admin_rewards_page.dart';
import 'package:flixbit/src/features/seller/seller_main_menu/seller_video_ads_page.dart';
import 'package:flixbit/src/features/seller/seller_profile_page.dart';
import 'package:flixbit/src/features/seller/seller_push_notification_page.dart';
import 'package:flixbit/src/features/seller/seller_qr_code_tracking_page.dart';
import 'package:flixbit/src/features/seller/seller_referral_management.dart';
import 'package:flixbit/src/features/seller/seller_followers_page.dart';
import 'package:flixbit/src/features/main_menu/qr_scan_history_page.dart';
import 'package:flixbit/src/features/seller/notification_campaign_list_page.dart';
import 'package:flixbit/src/features/seller/notification_campaign_detail_page.dart';
import 'package:flixbit/src/features/main_menu/profile_page/notification_preferences_page.dart';
import 'package:flixbit/src/features/subscription_plans_page.dart';
import 'package:flixbit/src/features/video_ads/upload_video_ad_page.dart';
import 'package:flixbit/src/features/wheel_of_fortune_page.dart';
import 'package:flixbit/src/features/video_ads/video_ads_list_page.dart';
import 'package:flixbit/src/models/video_ad.dart';
import 'package:flixbit/src/providers/linked_accounts_provider.dart';
import 'package:flixbit/src/routes/router_enum.dart';
import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:flixbit/src/features/main_menu_page.dart';
import 'package:flixbit/src/features/seller/seller_main_menu_page.dart';
import 'package:flixbit/src/features/main_menu/dashboard_flow/dashboard_page.dart';
import 'package:flixbit/src/features/offers_page.dart';
import 'package:flixbit/src/features/offer_detail_page.dart';
import 'package:flixbit/src/features/user_offers_history_page.dart';
import 'package:flixbit/src/features/main_menu/wallet_page/wallet_page.dart';
import 'package:flixbit/src/features/main_menu/profile_page/profile_page.dart';
import 'package:flixbit/src/features/welcome_page.dart';
import 'package:flixbit/src/features/seller/seller_main_menu/seller_dashboard_page.dart';
import 'package:flixbit/src/features/seller/seller_main_menu/seller_offers_page.dart';
import 'package:flixbit/src/features/seller/create_edit_offer_page.dart';
import 'package:flixbit/src/features/seller/seller_main_menu/enhanced_seller_tournaments_page.dart';
// import 'package:flixbit/src/features/seller/seller_main_menu/seller_profile_page.dart' as seller_main;
import 'package:provider/provider.dart';

import '../features/game_prediction/game_prediction_page.dart';
import '../features/game_prediction/tournament_matches_page.dart';
import '../features/game_prediction/make_prediction_page.dart';
import '../features/reviews/seller_profile_page.dart';
import '../features/reviews/write_review_page.dart';
import '../features/video_ads/video_ad_detail_page.dart';
import '../features/video_contests/contest_list_page.dart';
import '../features/video_contests/contest_detail_page.dart';
import '../features/video_contests/contest_results_page.dart';
import '../models/match_model.dart';
import '../models/tournament_model.dart';
import '../models/review_model.dart';

final GlobalKey<NavigatorState> _rootNavigatorKey = GlobalKey<NavigatorState>(debugLabel: 'root');

final GoRouter appRouter = GoRouter(
  navigatorKey: _rootNavigatorKey,
  initialLocation: RouterEnum.homeView.routeName,
  routes: <RouteBase>[
    GoRoute(
      path: RouterEnum.welcomeView.routeName,
      builder: (BuildContext context, GoRouterState state) => const WelcomePage(),
    ),
    GoRoute(
      path: RouterEnum.loginView.routeName,
      builder: (BuildContext context, GoRouterState state) => const LoginPage(),
    ),
    GoRoute(
      path: RouterEnum.signupView.routeName,
      builder: (BuildContext context, GoRouterState state) => const SignupPage(),
    ),
    GoRoute(
      path: RouterEnum.subscriptionView.routeName,
      builder: (BuildContext context, GoRouterState state) => const SubscriptionPlansPage(),
    ),
    GoRoute(
      path: RouterEnum.rewardsView.routeName,
      builder: (BuildContext context, GoRouterState state) => const RewardsPage(),
    ),
    GoRoute(
      path: RouterEnum.rewardDetailView.routeName,
      builder: (BuildContext context, GoRouterState state) {
        final rewardId = state.uri.queryParameters['rewardId'] ?? '';
        return RewardDetailPage(rewardId: rewardId);
      },
    ),
    GoRoute(
      path: RouterEnum.myRewardsView.routeName,
      builder: (BuildContext context, GoRouterState state) => const MyRewardsPage(),
    ),
    GoRoute(
      path: RouterEnum.notificationCenterView.routeName,
      builder: (BuildContext context, GoRouterState state) => const NotificationCenterPage(),
    ),
    GoRoute(
      path: RouterEnum.notificationPermissionView.routeName,
      builder: (BuildContext context, GoRouterState state) => const NotificationPermissionPage(),
    ),
    GoRoute(
      path: RouterEnum.adminRewardsView.routeName,
      builder: (BuildContext context, GoRouterState state) => const AdminRewardsPage(),
    ),
    GoRoute(
      path: RouterEnum.offersView.routeName,
      builder: (BuildContext context, GoRouterState state) => const OffersPage(),
    ),
    GoRoute(
      path: RouterEnum.offerDetailView.routeName,
      builder: (BuildContext context, GoRouterState state) {
        final offerId = state.uri.queryParameters['offerId'] ?? '';
        return OfferDetailPage(offerId: offerId);
      },
    ),
    GoRoute(
      path: RouterEnum.userOffersHistoryView.routeName,
      builder: (BuildContext context, GoRouterState state) => const UserOffersHistoryPage(),
    ),
    GoRoute(
      path: RouterEnum.createOfferView.routeName,
      builder: (BuildContext context, GoRouterState state) => const CreateEditOfferPage(),
    ),
    GoRoute(
      path: RouterEnum.editOfferView.routeName,
      builder: (BuildContext context, GoRouterState state) {
        final offerId = state.uri.queryParameters['offerId'];
        return CreateEditOfferPage(offerId: offerId);
      },
    ),
    GoRoute(
      path: RouterEnum.videoAdsView.routeName,
      builder: (BuildContext context, GoRouterState state) => const VideoAdsListPage(),
    ),
    GoRoute(
      path: RouterEnum.uploadVideoAdView.routeName,
      builder: (BuildContext context, GoRouterState state) => const UploadVideoAdPage(),
    ),
    GoRoute(
      path: RouterEnum.videoDetailsView.routeName,
      builder: (BuildContext context, GoRouterState state) {
        final extra = state.extra as Map<String, dynamic>;
        return VideoAdDetailPage(
          ad: extra['ad'] as VideoAd,
          sellerId: extra['sellerId'] as String?,
        );
      },
    ),
    GoRoute(
      path: RouterEnum.contestListView.routeName,
      builder: (BuildContext context, GoRouterState state) => const ContestListPage(),
    ),
    GoRoute(
      path: RouterEnum.contestDetailView.routeName,
      builder: (BuildContext context, GoRouterState state) {
        final extra = state.extra as Map<String, dynamic>;
        return ContestDetailPage(
          contestId: extra['contestId'] as String,
        );
      },
    ),
    GoRoute(
      path: RouterEnum.contestResultsView.routeName,
      builder: (BuildContext context, GoRouterState state) {
        final extra = state.extra as Map<String, dynamic>;
        return ContestResultsPage(
          contestId: extra['contestId'] as String,
          contestTitle: extra['contestTitle'] as String,
        );
      },
    ),
    GoRoute(
      path: RouterEnum.referralView.routeName,
      builder: (BuildContext context, GoRouterState state) => const ReferralPage(),
    ),
    GoRoute(
      path: RouterEnum.wheelOfFortuneView.routeName,
      builder: (BuildContext context, GoRouterState state) => const WheelOfFortunePage(),
    ),
    GoRoute(
      path: RouterEnum.gamePredictionView.routeName,
      builder: (BuildContext context, GoRouterState state) => const GamePredicationPage(),
    ),GoRoute(
      path: RouterEnum.buyFlixbitPointsView.routeName,
      builder: (BuildContext context, GoRouterState state) => const BuyFlixbitPointsPage(),
    ),
    GoRoute(
      path: RouterEnum.tournamentMatchesView.routeName,
      builder: (BuildContext context, GoRouterState state) {
        final tournamentId = state.uri.queryParameters['tournamentId'] ?? '';
        return TournamentMatchesPage(tournamentId: tournamentId);
      },
    ),
    GoRoute(
      path: RouterEnum.makePredictionView.routeName,
      builder: (BuildContext context, GoRouterState state) {
        final extra = state.extra as Map<String, dynamic>;
        return MakePredictionPage(
          match: extra['match'] as Match,
          tournament: extra['tournament'] as Tournament,
        );
      },
    ),
    GoRoute(
      path: RouterEnum.sellerProfileView.routeName,
      builder: (BuildContext context, GoRouterState state) {
        final sellerId = state.uri.queryParameters['sellerId'] ?? '';
        final verificationMethod = state.uri.queryParameters['verificationMethod'];
        return SellerProfilePage(
          sellerId: sellerId,
          verificationMethod: verificationMethod,
        );
      },
    ),
    GoRoute(
      path: RouterEnum.writeReviewView.routeName,
      builder: (BuildContext context, GoRouterState state) {
        final extra = state.extra as Map<String, dynamic>;
        return WriteReviewPage(
          sellerId: extra['sellerId'] as String,
          sellerName: extra['sellerName'] as String,
          verificationMethod: extra['verificationMethod'] as String?,
          offerId: extra['offerId'] as String?,
          reviewType: extra['reviewType'] as ReviewType? ?? ReviewType.seller,
        );
      },
    ),
    GoRoute(
      path: RouterEnum.linkedAccountsView.routeName,
      builder: (BuildContext context, GoRouterState state) => const LinkedAccountsPage(),
    ),
    GoRoute(
      path: RouterEnum.languageSettingsView.routeName,
      builder: (BuildContext context, GoRouterState state) => const LanguageSettingsPage(),
    ),
    GoRoute(
      path: RouterEnum.sellerQRCodeTrackingView.routeName,
      builder: (BuildContext context, GoRouterState state) => const SellerQRCodeTrackingPage(),
    ),
    GoRoute(
      path: RouterEnum.sellerPushNotificationsView.routeName,
      builder: (BuildContext context, GoRouterState state) => const SellerPushNotificationPage(),
    ),
    GoRoute(
      path: RouterEnum.sellerReferralManagementView.routeName,
      builder: (BuildContext context, GoRouterState state) => const SellerReferralManagement(),
    ),
    GoRoute(
      path: RouterEnum.sellerFollowersView.routeName,
      builder: (BuildContext context, GoRouterState state) => const SellerFollowersPage(),
    ),
    GoRoute(
      path: RouterEnum.qrScanHistoryView.routeName,
      builder: (BuildContext context, GoRouterState state) => const QRScanHistoryPage(),
    ),
    /*GoRoute(
      path: RouterEnum.notificationAnalyticsView.routeName,
      builder: (BuildContext context, GoRouterState state) => const NotificationAnalyticsPage(),
    ),*/
    GoRoute(
      path: RouterEnum.notificationCampaignListView.routeName,
      builder: (BuildContext context, GoRouterState state) => const NotificationCampaignListPage(),
    ),
    GoRoute(
      path: RouterEnum.notificationCampaignDetailView.routeName,
      builder: (BuildContext context, GoRouterState state) {
        final campaignId = state.extra as String? ?? '';
        return NotificationCampaignDetailPage(campaignId: campaignId);
      },
    ),
    GoRoute(
      path: RouterEnum.notificationPreferencesView.routeName,
      builder: (BuildContext context, GoRouterState state) => const NotificationPreferencesPage(),
    ),
    // USER SHELL
    StatefulShellRoute.indexedStack(
      builder: (BuildContext context, GoRouterState state, StatefulNavigationShell navigationShell) {
        return MainMenuPage(navigationShell: navigationShell);
      },
      branches: <StatefulShellBranch>[
        StatefulShellBranch(
          routes: <RouteBase>[
            GoRoute(
              path: RouterEnum.homeView.routeName,
              builder: (BuildContext context, GoRouterState state) => const DashboardPage(),
            ),
          ],
        ),
        StatefulShellBranch(
          routes: <RouteBase>[
            GoRoute(
              path: RouterEnum.qrScannerView.routeName,
              builder: (BuildContext context, GoRouterState state) => const ScannerPage(),
            ),
          ],
        ),
        StatefulShellBranch(
          routes: <RouteBase>[
            GoRoute(
              path: RouterEnum.walletView.routeName,
              builder: (BuildContext context, GoRouterState state) => const WalletPage(),
            ),
          ],
        ),
        StatefulShellBranch(
          routes: <RouteBase>[
            GoRoute(
              path: RouterEnum.profileView.routeName,
              builder: (BuildContext context, GoRouterState state) => const ProfilePage(),
            ),
          ],
        ),
      ],
    ),
    // SELLER SHELL
    StatefulShellRoute.indexedStack(
      builder: (BuildContext context, GoRouterState state, StatefulNavigationShell navigationShell) {
        return SellerMainMenuPage(navigationShell: navigationShell);
      },
      branches: <StatefulShellBranch>[
        StatefulShellBranch(
          routes: <RouteBase>[
            GoRoute(
              path: RouterEnum.sellerHomeView.routeName,
              builder: (BuildContext context, GoRouterState state) => const SellerDashboardPage(),
            ),
          ],
        ),
        StatefulShellBranch(
          routes: <RouteBase>[
            GoRoute(
              path: RouterEnum.sellerOffersView.routeName,
              builder: (BuildContext context, GoRouterState state) => const SellerOffersPage(),
            ),
          ],
        ),

        StatefulShellBranch(
          routes: <RouteBase>[
            GoRoute(
              path: RouterEnum.sellerVideoAdsView.routeName,
              builder: (BuildContext context, GoRouterState state) => const SellerVideoAdsPage(),
            ),
          ],
        ),
        StatefulShellBranch(
          routes: <RouteBase>[
            GoRoute(
              path: RouterEnum.sellerTournamentsView.routeName,
              builder: (BuildContext context, GoRouterState state) => const EnhancedSellerTournamentsPage(),
            ),
          ],
        ),
        StatefulShellBranch(
          routes: <RouteBase>[
            GoRoute(
              path: RouterEnum.sellerMainProfileView.routeName,
              builder: (BuildContext context, GoRouterState state) => SellerProfileSettingsPage(),

              // builder: (BuildContext context, GoRouterState state) => const seller_main.SellerProfilePage(),
            ),
          ],
        ),
      ],
    ),
  ],
  redirect: (context, state) {
    final loggedIn = FirebaseAuth.instance.currentUser != null;
    final goingTo = state.matchedLocation;

    // Routes that don't require auth
    final publicPaths = [
      RouterEnum.loginView.routeName,
      RouterEnum.welcomeView.routeName,
      RouterEnum.signupView.routeName,
    ];

    if (!loggedIn && !publicPaths.contains(goingTo)) {
      // Not logged in and trying to access a private route

      return RouterEnum.loginView.routeName;
    }

    final provider = Provider.of<LinkedAccountsProvider>(context,listen: false);

    if (loggedIn && publicPaths.contains(goingTo)) {
      // Logged in and trying to access public route (e.g., login or welcome)
      return provider.isSellerAccount
          ? RouterEnum.sellerHomeView.routeName
          : RouterEnum.homeView.routeName;
    }

    // Ensure main menu matches selected account at startup and navigation
    if (loggedIn && provider.isSellerAccount && goingTo == RouterEnum.homeView.routeName) {
      return RouterEnum.sellerHomeView.routeName;
    }
    if (loggedIn && !provider.isSellerAccount && goingTo == RouterEnum.sellerHomeView.routeName) {
      return RouterEnum.homeView.routeName;
    }

    return null;
  },
  errorBuilder: (BuildContext context, GoRouterState state) {
    return Scaffold(
      appBar: AppBar(title: const Text('Not found')),
      body: Center(child: Text(state.error?.toString() ?? 'Page not found')),
    );
  },
);
