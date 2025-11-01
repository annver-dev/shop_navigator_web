import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:yashopping/main.dart';
import 'package:yashopping/pages/profile_details.dart';
import 'package:yashopping/pages/profile_page.dart';
import 'package:yashopping/router/delegate.dart';
import 'package:yashopping/router/parser.dart';

import '../controllers/nested_navigation_controller.dart';
import 'categories.dart';

class NestedNavigationProfilePage extends StatelessWidget {
  NestedNavigationProfilePage();

  @override
  Widget build(BuildContext context) {
    return SafeArea(
      child: Router(
          routeInformationParser: context.read<MainRouteParser>(),
          backButtonDispatcher: ChildBackButtonDispatcher(
              context.read<RootBackButtonDispatcher>()),
          routerDelegate:
              ProfileRouterDelegate(context.read<NavigationState>())),
    );
  }
}
