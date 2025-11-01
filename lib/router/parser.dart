import 'package:flutter/material.dart';
import 'package:yashopping/data/language.dart';
import 'package:yashopping/main.dart';

// собиает инфо о внешних сссылках (веб и диплинк)
class MainRouteParser extends RouteInformationParser<NavigationState> {
  //RouteInformation - обертка вокруг ссылки, которая содержит информацию о ссылке
  // uri - обьект разобранной ссылки

  // позволяет перейти на страницу изменяя ссылку
  @override
  Future<NavigationState> parseRouteInformation(
      RouteInformation routeInformation) async {
    if (routeInformation.uri.pathSegments.isEmpty) {
      return NavigationState(); //- возвращает состояние по умолчанию
    }

    if (routeInformation.uri.pathSegments.first == 'ru') {
      var state = NavigationState();
      state.language = SupportedLanguages.ru;
    }
    switch (routeInformation.uri.pathSegments.first) {
      case 'categories':
        return NavigationState()..gotoCategories();
      case 'profile':
        if (routeInformation.uri.pathSegments.length > 1) {
          NavigationState()..gotoProfileDetails();
        }
        return NavigationState()..gotoProfile();
      default:
        return NavigationState();
    }
  }

  // на основе состояния возвращает ссылку  - для того чтобы в вебе отображалась актуальная ссылка
  @override
  RouteInformation? restoreRouteInformation(NavigationState configuration) {
    if (configuration.isLanding) {
      return RouteInformation(uri: Uri.parse('/'));
    }
    if (configuration.category == null && configuration.isShop) {
      return RouteInformation(uri: Uri.parse('categories'));
    }
    if (configuration.isProfile) {
      if (configuration.profileDetails) {
        return RouteInformation(uri: Uri.parse('/profile/details'));
      } else {
        return RouteInformation(uri: Uri.parse('/profile'));
      }
    }

    return RouteInformation(uri: Uri.parse('/'));
  }
}
