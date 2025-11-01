// ignore: unused_import
import 'package:intl/intl.dart' as intl;
import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for Russian (`ru`).
class AppLocalizationsRu extends AppLocalizations {
  AppLocalizationsRu([String locale = 'ru']) : super(locale);

  @override
  String get products => 'Товары';

  @override
  String get cart => 'Корзина';

  @override
  String get profile => 'Профиль';

  @override
  String get no_products => 'Ничего не найдено';

  @override
  String get shop => 'Магазин';

  @override
  String get ok => 'Да';

  @override
  String get cancel => 'Отмена';

  @override
  String get delete_from_cart => 'Удалить из корзины';

  @override
  String get delete_from_cart_confirmation =>
      'Вы уверены, что хотите удалить товар из корзины';

  @override
  String get cart_empty => 'Корзина пуста';

  @override
  String get app_title => 'Магазин радости';

  @override
  String get start_button => 'Начать';
}
