import 'package:flag/flag_widget.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:yashopping/data/cart.dart';
import 'package:yashopping/l10n/app_localizations.dart';
import 'package:yashopping/main.dart';
import 'package:yashopping/pages/cart.dart';
import 'package:yashopping/pages/landing.dart';
import 'package:yashopping/pages/nested_navigation.dart';
import 'package:yashopping/pages/profile_details.dart';
import 'package:yashopping/pages/profile_nested_navigation.dart';
import 'package:yashopping/pages/profile_page.dart';
import 'package:yashopping/theme/theme.dart';

class ProfileRouterDelegate extends RouterDelegate<NavigationState>
    with PopNavigatorRouterDelegateMixin, ChangeNotifier {
  final NavigationState state;

  ProfileRouterDelegate(this.state);
  GlobalKey<NavigatorState> key = GlobalKey<NavigatorState>();

  void gotoProfileDetails() {
    state.gotoProfileDetails();
    notifyListeners();
  }

  @override
  Widget build(BuildContext context) {
    return Navigator(
      key: key,
      initialRoute: '/profile',
      pages: [
        //стек состоит из 2х страниц если мы в ProfileDetailsPage
        MaterialPage(child: ProfilePage()),
        if (state.profileDetails) MaterialPage(child: ProfileDetailsPage()),
      ],
      onPopPage: (route, result) {
        if (state.profileDetails) {
          state.gotoProfile();
          notifyListeners();
        }
        return false;
      },
    );
  }

  @override
  GlobalKey<NavigatorState>? get navigatorKey => key;

  @override
  NavigationState get currentConfiguration => state;

  @override
  Future<void> setNewRoutePath(NavigationState configuration) async {
    state.profileDetails = configuration.profileDetails;
    notifyListeners();
  }
}

class MainRouterDelegate extends RouterDelegate<NavigationState>
    with PopNavigatorRouterDelegateMixin, ChangeNotifier {
  NavigationState state;

  MainRouterDelegate(this.state);
  GlobalKey<NavigatorState> key = GlobalKey<NavigatorState>();

  void gotoCategories() {
    state.gotoCategories();
    notifyListeners();
  }

  @override
  GlobalKey<NavigatorState> get navigatorKey => key;
  //url -> state
  @override
  Future<void> setNewRoutePath(NavigationState configuration) async {
    state.isLanding = configuration.isLanding;
  }

  //state -> url
  @override
  NavigationState? get currentConfiguration => state;

  @override
  Widget build(BuildContext context) {
    return Navigator(
      key: key,
      pages: [
        if (state.isLanding) MaterialPage(child: LandingPage()),
        if (!state.isLanding)
          MaterialPage(
            child: Scaffold(
              appBar: AppBar(
                title: Text(AppLocalizations.of(context)!.shop),
              ),
              floatingActionButtonLocation: FloatingActionButtonLocation.endTop,
              floatingActionButton: IconButton(
                icon: Flag.fromString(
                  state.flag,
                  width:
                      Theme.of(context).extension<YaShoppingTheme>()!.flagSize,
                  height:
                      Theme.of(context).extension<YaShoppingTheme>()!.flagSize,
                ),
                onPressed: state.switchLanguage,
              ),
              bottomNavigationBar: Consumer<Cart>(
                builder: (context, cart, _) => BottomNavigationBar(
                  items: [
                    BottomNavigationBarItem(
                      icon: Icon(Icons.shopping_bag),
                      label: AppLocalizations.of(context)!.products,
                    ),
                    BottomNavigationBarItem(
                      icon: Badge(
                        label: Text(
                          cart.count.toString(),
                        ),
                        child: Icon(Icons.shopping_cart),
                      ),
                      label: AppLocalizations.of(context)!.cart,
                    ),
                    BottomNavigationBarItem(
                      icon: Icon(Icons.account_box_outlined),
                      label: AppLocalizations.of(context)!.profile,
                    )
                  ],
                  currentIndex: state.tabIndex,
                  onTap: (_newIndex) {
                    switch (_newIndex) {
                      case 0:
                        state.gotoCategories();
                        notifyListeners();
                      case 1:
                        state.gotoCart();
                        notifyListeners();
                      case 2:
                        state.gotoProfile();
                        notifyListeners();
                    }
                  },
                ),
              ),
              body: IndexedStack(
                index: state.tabIndex,
                children: [
                  NestedNavigationShopPage(),
                  CartPage(),
                  NestedNavigationProfilePage(),
                ],
              ),
            ),
          ),
      ],
    );
  }
}
