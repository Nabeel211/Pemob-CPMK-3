import 'package:get/get.dart';
import '../pages/splash_page.dart';
import '../pages/login_page.dart';
import '../pages/home_page.dart';
import '../pages/product_detail_page.dart';
import '../pages/profile_page.dart';
import 'app_routes.dart';


class AppPages {
static final pages = [
GetPage(name: Routes.SPLASH, page: () => const SplashPage()),
GetPage(name: Routes.LOGIN, page: () => const LoginPage()),
GetPage(name: Routes.HOME, page: () => const HomePage()),
GetPage(name: Routes.PRODUCT, page: () => const ProductDetailPage()),
GetPage(name: Routes.PROFILE, page: () => const ProfilePage()),
];
}