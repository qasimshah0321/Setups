import 'package:flutter/material.dart';

import '../data/mock_data.dart';
import '../screens/account/edit_profile_screen.dart';
import '../screens/account/my_reviews_screen.dart';
import '../screens/account/notifications_screen.dart';
import '../screens/account/payout_setup_screen.dart';
import '../screens/account/settings_screen.dart';
import '../screens/auth/account_type_screen.dart';
import '../screens/auth/onboarding_screen.dart';
import '../screens/auth/register_screen.dart';
import '../screens/auth/sign_in_screen.dart';
import '../screens/auth/splash_screen.dart';
import '../screens/auth/verify_otp_screen.dart';
import '../screens/chat/chat_select_screen.dart';
import '../screens/chat/chat_thread_screen.dart';
import '../screens/discovery/listing_detail_screen.dart';
import '../screens/main_shell.dart';
import '../screens/orders/checkout_screen.dart';
import '../screens/orders/escrow_status_screen.dart';
import '../screens/orders/order_detail_screen.dart';
import '../screens/orders/payment_success_screen.dart';
import '../screens/post_ad/post_ad_category_screen.dart';
import '../screens/post_ad/post_ad_details_screen.dart';
import '../screens/post_ad/post_ad_pricing_screen.dart';
import '../screens/post_ad/post_ad_review_screen.dart';

/// Route names. The flow mirrors the links between screens in the Stitch project.
abstract final class Routes {
  // 1. Onboarding & Auth
  static const splash = '/';
  static const onboarding = '/onboarding';
  static const signIn = '/sign-in';
  static const accountType = '/register/type';
  static const verifyOtp = '/register/otp';
  static const register = '/register';

  // 2. Home & Discovery (tabs live in the shell)
  static const main = '/main';
  static const listingDetail = '/listing';

  // 3. Post Ad
  static const postAdCategory = '/post-ad/category';
  static const postAdDetails = '/post-ad/details';
  static const postAdPricing = '/post-ad/pricing';
  static const postAdReview = '/post-ad/review';

  // 4. Orders & Payments
  static const orderDetail = '/order';
  static const checkout = '/checkout';
  static const paymentSuccess = '/payment-success';
  static const escrowStatus = '/escrow';
  static const payoutSetup = '/payout-setup';

  // 5. Chat & Account
  static const chatThread = '/chat';
  static const chatSelect = '/chat/select';
  static const editProfile = '/edit-profile';
  static const settings = '/settings';
  static const reviews = '/reviews';
  static const notifications = '/notifications';

  static Route<dynamic> onGenerateRoute(RouteSettings s) {
    final Widget page = switch (s.name) {
      splash => const SplashScreen(),
      onboarding => const OnboardingScreen(),
      signIn => const SignInScreen(),
      accountType => const AccountTypeScreen(),
      verifyOtp => const VerifyOtpScreen(),
      register => const RegisterScreen(),
      main => MainShell(initial: s.arguments as ShellTab? ?? ShellTab.home),
      listingDetail => ListingDetailScreen(listing: s.arguments as Listing? ?? MockData.vespa),
      postAdCategory => const PostAdCategoryScreen(),
      postAdDetails => const PostAdDetailsScreen(),
      postAdPricing => const PostAdPricingScreen(),
      postAdReview => const PostAdReviewScreen(),
      orderDetail => const OrderDetailScreen(),
      checkout => const CheckoutScreen(),
      paymentSuccess => const PaymentSuccessScreen(),
      escrowStatus => const EscrowStatusScreen(),
      payoutSetup => const PayoutSetupScreen(),
      chatThread => ChatThreadScreen(chat: s.arguments as ChatPreview? ?? ActivityData.chats.first),
      chatSelect => const ChatSelectScreen(),
      editProfile => const EditProfileScreen(),
      settings => const SettingsScreen(),
      reviews => const MyReviewsScreen(),
      notifications => const NotificationsScreen(),
      _ => const SplashScreen(),
    };
    return MaterialPageRoute(builder: (_) => page, settings: s);
  }
}
