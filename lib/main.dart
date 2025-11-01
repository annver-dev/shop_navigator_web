import 'package:flag/flag_widget.dart';
import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';
import 'package:flutter_localizations/flutter_localizations.dart';
import 'package:flutter_web_plugins/flutter_web_plugins.dart';
import 'package:provider/provider.dart';
import 'package:yashopping/controllers/nested_navigation_controller.dart';
import 'package:yashopping/controllers/root_navigation_controller.dart';
import 'package:yashopping/l10n/app_localizations.dart';
import 'package:yashopping/pages/landing.dart';
import 'package:yashopping/router/delegate.dart';
import 'package:yashopping/router/parser.dart';

import 'data/cart.dart';
import 'data/language.dart';
import 'mocks/authorized_user.dart';
import 'pages/cart.dart';
import 'pages/nested_navigation.dart';
import 'pages/profile_nested_navigation.dart';
import 'theme/theme.dart';

//структура адреса /locale/path, например /ru/profile

class NavigationState {
  bool isLanding = true;

  SupportedLanguages _language = SupportedLanguages.en;

  SupportedLanguages get language => _language;

  String get flag => language == SupportedLanguages.en ? 'us' : language.name;
  bool get isShop => tabIndex == 0;
  bool get isCard => tabIndex == 1;
  bool get isProfile => tabIndex == 2;

  set language(SupportedLanguages language) {
    _language = language;
  }

  void switchLanguage() {
    int nextIndex = (_language.index + 1) % SupportedLanguages.values.length;
    _language = SupportedLanguages.values[nextIndex];
  }

  int tabIndex = 0; //0 - список товаров, 1 - корзина, 2 - профиль
  int? category; //если null - в списке категорий
  int? product; //если null - в списке товаров (при category!=null)
  bool profileDetails = false; //false - профиль, true - подробности

  void gotoLanding() {
    isLanding = true;
  }

  void gotoCart() {
    isLanding = false;
    tabIndex = 1;
  }

  void gotoCategories() {
    isLanding = false;
    tabIndex = 0;
    this.category = null;
  }

  void gotoProducts(int category) {
    isLanding = false;
    tabIndex = 0;
    this.category = category;
    this.product = null;
  }

  void gotoProduct(int category, int product) {
    isLanding = false;
    tabIndex = 0;
    this.category = category;
    this.product = product;
  }

  void gotoProfile() {
    isLanding = false;
    tabIndex = 2;
    profileDetails = false;
  }

  void gotoProfileDetails() {
    isLanding = false;
    tabIndex = 2;
    profileDetails = true;
  }
}

void main() {
  //переопределяем стратегию парсинга URL, чтобы она работала на веб-странице
  if (kIsWeb) {
    usePathUrlStrategy();
  }

  runApp(const ShoppingApp());
}

class ShoppingApp extends StatefulWidget {
  const ShoppingApp({super.key});

  @override
  State<ShoppingApp> createState() => _ShoppingAppState();
}

class _ShoppingAppState extends State<ShoppingApp> {
  @override
  Widget build(BuildContext context) => MultiProvider(
        providers: [
          ChangeNotifierProvider(create: (_) => Cart()),
          Provider(create: (_) => NavigationState()),
          Provider(create: (_) => authorizedUser),
          // создаем экземпляр RootBackButtonDispatcher, который будет обрабатывать нажатия на кнопку назад
          Provider(create: (_) => RootBackButtonDispatcher()),
          Provider(create: (_) => NestedShopNavigationController()),
          Provider(create: (_) => NestedProfileNavigationController()),
          Provider(create: (_) => RootNavigationController()),
          // создаем экземпляр MainRouteParser который будет общий для делегатов
          Provider(create: (_) => MainRouteParser()),
        ],
        child: Builder(
          builder: (context) {
            final navigationState = context.read<NavigationState>();
            return MaterialApp.router(
              backButtonDispatcher: context.read<RootBackButtonDispatcher>(),
              routerDelegate: ProfileRouterDelegate(navigationState),
              routeInformationParser: context.read<MainRouteParser>(),
              title: 'Ya Shopping',
              localizationsDelegates: [
                GlobalMaterialLocalizations.delegate,
                GlobalWidgetsLocalizations.delegate,
                GlobalCupertinoLocalizations.delegate,
                AppLocalizations.delegate,
              ],
              locale: Locale.fromSubtags(
                languageCode: navigationState.language.name,
              ),
              supportedLocales: [
                Locale('ru'),
                Locale('en'),
              ],
              theme: ThemeData(
                extensions: [
                  YaShoppingTheme(),
                ],
                textTheme: TextTheme(
                  titleLarge: TextStyle(fontSize: 32),
                  titleMedium: TextStyle(fontSize: 24),
                  bodyLarge: TextStyle(fontSize: 24),
                  bodyMedium: TextStyle(fontSize: 22),
                  displaySmall: TextStyle(fontSize: 24),
                  displayMedium: TextStyle(
                    fontSize: 48,
                    color: Colors.white,
                    shadows: [
                      Shadow(
                        offset: Offset(3, 3),
                        color: Colors.black26,
                      )
                    ],
                  ),
                ),
                primarySwatch: Colors.blue,
              ),
            );
          },
        ),
      );
}
