import 'package:ecommerce/features/authentication/screens/login/login.dart';
import 'package:ecommerce/features/authentication/screens/onboarding/onboarding_page.dart';
import 'package:ecommerce/features/authentication/screens/password_configuration/forget_password.dart';
import 'package:ecommerce/features/authentication/screens/signup/signup.dart';
import 'package:ecommerce/features/authentication/screens/signup/widgets/verify_email.dart';
import 'package:ecommerce/features/personalization/screens/profile/profile.dart';
import 'package:ecommerce/features/personalization/screens/settings/settings.dart';
import 'package:ecommerce/features/shop/screens/cart/cart.dart';
import 'package:ecommerce/features/shop/screens/checkout/checkout.dart';
import 'package:ecommerce/features/shop/screens/home/home.dart';
import 'package:ecommerce/features/shop/screens/order/order.dart';
import 'package:ecommerce/features/shop/screens/product_reviews/product_reviews.dart';
import 'package:ecommerce/features/shop/screens/store/store.dart';
import 'package:ecommerce/features/shop/screens/wishlist/wishlist.dart';
import 'package:ecommerce/routes/routes.dart';
import 'package:get/get.dart';

class AppRoutes {
  static final pages = [
    GetPage(name: CustomRoutes.home, page: () => HomeScreen()),
    GetPage(name: CustomRoutes.store, page: () => StoreScreen()),
    GetPage(name: CustomRoutes.favourites, page: () => WishlistScreen()),
    GetPage(name: CustomRoutes.settings, page: () => SettingsScreen()),
    GetPage(name: CustomRoutes.productReviews, page: () => ProductReviews()),
    GetPage(name: CustomRoutes.order, page: () => OrderScreen()),
    GetPage(name: CustomRoutes.checkout, page: () => CheckoutScreen()),
    GetPage(name: CustomRoutes.cart, page: () => CartScreen()),
    GetPage(name: CustomRoutes.userProfile, page: () => ProfileScreen()),
    // GetPage(name: CustomRoutes.userAddress, page: () => UserAddressScreen()),
    GetPage(name: CustomRoutes.signup, page: () => SignUpScreen()),
    GetPage(name: CustomRoutes.verifyEmail, page: () => VerifyEmail()),
    GetPage(name: CustomRoutes.signin, page: () => LoginScreen()),
    GetPage(name: CustomRoutes.forgetPassword, page: () => ForgetPassword()),
    GetPage(name: CustomRoutes.onBoarding, page: () => OnBoardingPage(image: '', title: '', subTitle: '',)),
  ];
}