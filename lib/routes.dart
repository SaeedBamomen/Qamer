import 'package:e_commerc_marckt/core/constant/name_routes.dart';
import 'package:e_commerc_marckt/view/screen/auth/forgetpassword/forget_password.dart';
import 'package:e_commerc_marckt/view/screen/auth/login_page.dart';
import 'package:e_commerc_marckt/view/screen/auth/forgetpassword/resetpassword.dart';
import 'package:e_commerc_marckt/view/screen/auth/signup_page.dart';
import 'package:e_commerc_marckt/view/screen/auth/success_signup.dart';
import 'package:e_commerc_marckt/view/screen/auth/forgetpassword/successeresetpassword.dart';
import 'package:e_commerc_marckt/view/screen/auth/forgetpassword/verfiycode.dart';
import 'package:e_commerc_marckt/view/screen/auth/verfiycode_signup.dart';
import 'package:e_commerc_marckt/view/screen/homescreen.dart';
import 'package:e_commerc_marckt/view/screen/language.dart';
import 'package:e_commerc_marckt/view/screen/onboard.dart';
import 'package:e_commerc_marckt/view/screen/onborading/onborad_screen.dart';
import 'package:e_commerc_marckt/view/screen/stapkamar/homepagepay.dart';
import 'package:e_commerc_marckt/view/screen/stapkamar/homepageqabad.dart';
import 'package:e_commerc_marckt/view/screen/stapkamar/qr_code/qr_genaret.dart';
import 'package:e_commerc_marckt/view/screen/stapkamar/qr_code/success_qr.dart';
import 'package:get/get.dart';

List<GetPage<dynamic>>? routesGet = [
  //auth
  GetPage(name: "/", page: () => const Language(), middlewares: []),
  //MyMiddleware()
  GetPage(name: AppRoutesName.login, page: () => const LoginPage()),
  GetPage(name: AppRoutesName.signUp, page: () => const SignupPage()),
  GetPage(
      name: AppRoutesName.forgetPassword, page: () => const ForgetPassword()),
  GetPage(name: AppRoutesName.verfiyCode, page: () => const VerfiyCode()),
  GetPage(name: AppRoutesName.resetPassword, page: () => const ResetPassword()),
  GetPage(
      name: AppRoutesName.successeSignUp, page: () => const SuccessSignUp()),
  GetPage(
      name: AppRoutesName.successeResetPassword,
      page: () => const SuccessResetPassword()),
  GetPage(
      name: AppRoutesName.verfiyCodeSignUp,
      page: () => const VerfiyCodeSignUp()),
  //onBoarding
  GetPage(name: AppRoutesName.onBoarding, page: () => const Onboarding()),

  // Home
  GetPage(name: AppRoutesName.homePage, page: () => const HomeScreen()),

  //Kamar
  GetPage(name: AppRoutesName.dafaWayPage, page: () => const HomePagePay()),
  GetPage(name: AppRoutesName.qabadWayPage, page: () => const HomePageQabad()),
  GetPage(name: AppRoutesName.qrGenerator, page: () => const QrGenerator()),
  GetPage(name: AppRoutesName.successQr, page: () => const SuccessQr()),
  GetPage(name: AppRoutesName.onBoradScreen, page: () => const OnBoradScreen()),
  // GetPage(
  //     name: AppRoutesName.productDetails, page: () => const ProductDetails())
];

//Map<String, Widget Function(BuildContext)> routes = {
  //auth
//   AppRoutesName.login: (Context) => const LoginPage(),
//   AppRoutesName.signUp: (Context) => const SignupPage(),
//   AppRoutesName.forgetPassword: (Context) => const ForgetPassword(),
//   AppRoutesName.verfiyCode: (Context) => const VerfiyCode(),
//   AppRoutesName.resetPassword: (Context) => const ResetPassword(),
//   AppRoutesName.successeSignUp: (Context) => const SuccessSignUp(),
//   AppRoutesName.successeResetPassword: (Context) =>
//       const SuccessResetPassword(),
//   AppRoutesName.verfiyCodeSignUp: (Context) => const VerfiyCodeSignUp(),

//   //onBoarding
//   AppRoutesName.onBoarding: (Context) => const Onboarding(),
// };
