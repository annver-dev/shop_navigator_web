// ignore: unused_import
import 'package:intl/intl.dart' as intl;
import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for English (`en`).
class AppLocalizationsEn extends AppLocalizations {
  AppLocalizationsEn([String locale = 'en']) : super(locale);

  @override
  String get products => 'Products';

  @override
  String get cart => 'Cart';

  @override
  String get profile => 'Profile';

  @override
  String get no_products => 'No products';

  @override
  String get shop => 'Shop';

  @override
  String get ok => 'Ok';

  @override
  String get cancel => 'Cancel';

  @override
  String get delete_from_cart => 'Delete from cart';

  @override
  String get delete_from_cart_confirmation =>
      'Do you want to delete product from the cart';

  @override
  String get cart_empty => 'Cart is empty';

  @override
  String get app_title => 'Joy Shop';

  @override
  String get start_button => 'Start';
}
