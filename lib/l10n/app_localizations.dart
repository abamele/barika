import 'dart:async';

import 'package:flutter/foundation.dart';
import 'package:flutter/widgets.dart';
import 'package:flutter_localizations/flutter_localizations.dart';
import 'package:intl/intl.dart' as intl;

import 'app_localizations_ar.dart';
import 'app_localizations_en.dart';
import 'app_localizations_fr.dart';
import 'app_localizations_tr.dart';

// ignore_for_file: type=lint

/// Callers can lookup localized strings with an instance of AppLocalizations
/// returned by `AppLocalizations.of(context)`.
///
/// Applications need to include `AppLocalizations.delegate()` in their app's
/// `localizationDelegates` list, and the locales they support in the app's
/// `supportedLocales` list. For example:
///
/// ```dart
/// import 'l10n/app_localizations.dart';
///
/// return MaterialApp(
///   localizationsDelegates: AppLocalizations.localizationsDelegates,
///   supportedLocales: AppLocalizations.supportedLocales,
///   home: MyApplicationHome(),
/// );
/// ```
///
/// ## Update pubspec.yaml
///
/// Please make sure to update your pubspec.yaml to include the following
/// packages:
///
/// ```yaml
/// dependencies:
///   # Internationalization support.
///   flutter_localizations:
///     sdk: flutter
///   intl: any # Use the pinned version from flutter_localizations
///
///   # Rest of dependencies
/// ```
///
/// ## iOS Applications
///
/// iOS applications define key application metadata, including supported
/// locales, in an Info.plist file that is built into the application bundle.
/// To configure the locales supported by your app, you’ll need to edit this
/// file.
///
/// First, open your project’s ios/Runner.xcworkspace Xcode workspace file.
/// Then, in the Project Navigator, open the Info.plist file under the Runner
/// project’s Runner folder.
///
/// Next, select the Information Property List item, select Add Item from the
/// Editor menu, then select Localizations from the pop-up menu.
///
/// Select and expand the newly-created Localizations item then, for each
/// locale your application supports, add a new item and select the locale
/// you wish to add from the pop-up menu in the Value field. This list should
/// be consistent with the languages listed in the AppLocalizations.supportedLocales
/// property.
abstract class AppLocalizations {
  AppLocalizations(String locale)
      : localeName = intl.Intl.canonicalizedLocale(locale.toString());

  final String localeName;

  static AppLocalizations? of(BuildContext context) {
    return Localizations.of<AppLocalizations>(context, AppLocalizations);
  }

  static const LocalizationsDelegate<AppLocalizations> delegate =
      _AppLocalizationsDelegate();

  /// A list of this localizations delegate along with the default localizations
  /// delegates.
  ///
  /// Returns a list of localizations delegates containing this delegate along with
  /// GlobalMaterialLocalizations.delegate, GlobalCupertinoLocalizations.delegate,
  /// and GlobalWidgetsLocalizations.delegate.
  ///
  /// Additional delegates can be added by appending to this list in
  /// MaterialApp. This list does not have to be used at all if a custom list
  /// of delegates is preferred or required.
  static const List<LocalizationsDelegate<dynamic>> localizationsDelegates =
      <LocalizationsDelegate<dynamic>>[
    delegate,
    GlobalMaterialLocalizations.delegate,
    GlobalCupertinoLocalizations.delegate,
    GlobalWidgetsLocalizations.delegate,
  ];

  /// A list of this localizations delegate's supported locales.
  static const List<Locale> supportedLocales = <Locale>[
    Locale('ar'),
    Locale('en'),
    Locale('fr'),
    Locale('tr')
  ];

  /// No description provided for @login.
  ///
  /// In en, this message translates to:
  /// **'LOGIN'**
  String get login;

  /// No description provided for @registerHere.
  ///
  /// In en, this message translates to:
  /// **'Register here'**
  String get registerHere;

  /// No description provided for @dontHaveAnAccount.
  ///
  /// In en, this message translates to:
  /// **'Don\'t have an account?'**
  String get dontHaveAnAccount;

  /// No description provided for @forgotPassword.
  ///
  /// In en, this message translates to:
  /// **'Forgot password?'**
  String get forgotPassword;

  /// No description provided for @loginToYourAccount.
  ///
  /// In en, this message translates to:
  /// **'Login to your account'**
  String get loginToYourAccount;

  /// No description provided for @createNewAccount.
  ///
  /// In en, this message translates to:
  /// **'Create New Account'**
  String get createNewAccount;

  /// No description provided for @thisFieldIsRequired.
  ///
  /// In en, this message translates to:
  /// **'This field is required'**
  String get thisFieldIsRequired;

  /// No description provided for @addressFieldIsRequired.
  ///
  /// In en, this message translates to:
  /// **'Addresse field is required'**
  String get addressFieldIsRequired;

  /// No description provided for @checkboxIsRequired.
  ///
  /// In en, this message translates to:
  /// **'Checkbox is required'**
  String get checkboxIsRequired;

  /// No description provided for @home.
  ///
  /// In en, this message translates to:
  /// **'Home'**
  String get home;

  /// No description provided for @cart.
  ///
  /// In en, this message translates to:
  /// **'Cart'**
  String get cart;

  /// No description provided for @category.
  ///
  /// In en, this message translates to:
  /// **'Category'**
  String get category;

  /// No description provided for @profile.
  ///
  /// In en, this message translates to:
  /// **'Profile'**
  String get profile;

  /// No description provided for @categories.
  ///
  /// In en, this message translates to:
  /// **'Categories'**
  String get categories;

  /// No description provided for @mostSales.
  ///
  /// In en, this message translates to:
  /// **'Most Sales'**
  String get mostSales;

  /// No description provided for @newProduct.
  ///
  /// In en, this message translates to:
  /// **'New Product'**
  String get newProduct;

  /// No description provided for @opportunity.
  ///
  /// In en, this message translates to:
  /// **'Opportunity'**
  String get opportunity;

  /// No description provided for @beverages.
  ///
  /// In en, this message translates to:
  /// **'Beverages'**
  String get beverages;

  /// No description provided for @foods.
  ///
  /// In en, this message translates to:
  /// **'Boods'**
  String get foods;

  /// No description provided for @homeAndAppliances.
  ///
  /// In en, this message translates to:
  /// **'Home and Appliances'**
  String get homeAndAppliances;

  /// No description provided for @myProfile.
  ///
  /// In en, this message translates to:
  /// **'My Profile'**
  String get myProfile;

  /// No description provided for @accountInformation.
  ///
  /// In en, this message translates to:
  /// **'Account Information'**
  String get accountInformation;

  /// No description provided for @myOrder.
  ///
  /// In en, this message translates to:
  /// **'My Order'**
  String get myOrder;

  /// No description provided for @myFavourites.
  ///
  /// In en, this message translates to:
  /// **'My Favourites'**
  String get myFavourites;

  /// No description provided for @myCart.
  ///
  /// In en, this message translates to:
  /// **'My Cart'**
  String get myCart;

  /// No description provided for @lightMode.
  ///
  /// In en, this message translates to:
  /// **'Light Mode'**
  String get lightMode;

  /// No description provided for @darkMode.
  ///
  /// In en, this message translates to:
  /// **'Dark Mode'**
  String get darkMode;

  /// No description provided for @logout.
  ///
  /// In en, this message translates to:
  /// **'Logout'**
  String get logout;

  /// No description provided for @quantity.
  ///
  /// In en, this message translates to:
  /// **'Quantity'**
  String get quantity;

  /// No description provided for @detailedRequirement.
  ///
  /// In en, this message translates to:
  /// **'Detailed requirement'**
  String get detailedRequirement;

  /// No description provided for @specifyYourPurshage.
  ///
  /// In en, this message translates to:
  /// **'Specify your purchase details and let the supplier know you requirements.'**
  String get specifyYourPurshage;

  /// No description provided for @textFiledExplication.
  ///
  /// In en, this message translates to:
  /// **'Enter product details such as color, size, materials etc. and other specification requirements to receive an accurate quote.'**
  String get textFiledExplication;

  /// No description provided for @recommendMatching.
  ///
  /// In en, this message translates to:
  /// **'Recommend matching suppliers if this supplier doesn\'t contact me on Message Center within 24 hours.'**
  String get recommendMatching;

  /// No description provided for @agreeToShare.
  ///
  /// In en, this message translates to:
  /// **'Agree to share Business Card with supplier'**
  String get agreeToShare;

  /// No description provided for @makeSureText.
  ///
  /// In en, this message translates to:
  /// **'Please make sure your contact information is correct. Your message will be sent directly to the recipient(s) and will not be publicly displayed. Note that if the recipient is a Gold Supplier, they can view your contact information, including your registered email address. Barika will never distribute or sell your personal information to third parties without your express permission.'**
  String get makeSureText;

  /// No description provided for @firstName.
  ///
  /// In en, this message translates to:
  /// **'FirstName'**
  String get firstName;

  /// No description provided for @lastName.
  ///
  /// In en, this message translates to:
  /// **'LastName'**
  String get lastName;

  /// No description provided for @email.
  ///
  /// In en, this message translates to:
  /// **'Email'**
  String get email;

  /// No description provided for @password.
  ///
  /// In en, this message translates to:
  /// **'Password'**
  String get password;

  /// No description provided for @passwordConfirm.
  ///
  /// In en, this message translates to:
  /// **'Password Confirm'**
  String get passwordConfirm;

  /// No description provided for @phoneNumber.
  ///
  /// In en, this message translates to:
  /// **'PhoneNumber'**
  String get phoneNumber;

  /// No description provided for @address.
  ///
  /// In en, this message translates to:
  /// **'Address'**
  String get address;

  /// No description provided for @alreadyHaveAnAccount.
  ///
  /// In en, this message translates to:
  /// **'Already have an account?'**
  String get alreadyHaveAnAccount;

  /// No description provided for @register.
  ///
  /// In en, this message translates to:
  /// **'REGISTER'**
  String get register;

  /// No description provided for @loginHere.
  ///
  /// In en, this message translates to:
  /// **'Login here'**
  String get loginHere;

  /// No description provided for @sendUsYourEmail.
  ///
  /// In en, this message translates to:
  /// **'Send us your email'**
  String get sendUsYourEmail;

  /// No description provided for @weWillSendLink.
  ///
  /// In en, this message translates to:
  /// **'we will send link to reset your password'**
  String get weWillSendLink;

  /// No description provided for @update.
  ///
  /// In en, this message translates to:
  /// **'Update'**
  String get update;

  /// No description provided for @resetNow.
  ///
  /// In en, this message translates to:
  /// **'Reset Now'**
  String get resetNow;

  /// No description provided for @totalAount.
  ///
  /// In en, this message translates to:
  /// **'Total Aount'**
  String get totalAount;

  /// No description provided for @submit.
  ///
  /// In en, this message translates to:
  /// **'Submit'**
  String get submit;

  /// No description provided for @search.
  ///
  /// In en, this message translates to:
  /// **'Search'**
  String get search;

  /// No description provided for @addToCart.
  ///
  /// In en, this message translates to:
  /// **'Add to Cart'**
  String get addToCart;

  /// No description provided for @sendOrderInquiry.
  ///
  /// In en, this message translates to:
  /// **'Start Order'**
  String get sendOrderInquiry;

  /// No description provided for @startOrder.
  ///
  /// In en, this message translates to:
  /// **'Start Order'**
  String get startOrder;

  /// No description provided for @sendInquiryNow.
  ///
  /// In en, this message translates to:
  /// **'Send Inquiry Now'**
  String get sendInquiryNow;

  /// No description provided for @to.
  ///
  /// In en, this message translates to:
  /// **'To'**
  String get to;

  /// No description provided for @sendOrder.
  ///
  /// In en, this message translates to:
  /// **'Send Order'**
  String get sendOrder;

  /// No description provided for @ex.
  ///
  /// In en, this message translates to:
  /// **'ex'**
  String get ex;

  /// No description provided for @quickDetails.
  ///
  /// In en, this message translates to:
  /// **'Quick Details'**
  String get quickDetails;

  /// No description provided for @port.
  ///
  /// In en, this message translates to:
  /// **'Port'**
  String get port;

  /// No description provided for @paymentTerms.
  ///
  /// In en, this message translates to:
  /// **'Payment Terms'**
  String get paymentTerms;

  /// No description provided for @weight.
  ///
  /// In en, this message translates to:
  /// **'Weight(Kg)'**
  String get weight;

  /// No description provided for @bandName.
  ///
  /// In en, this message translates to:
  /// **'Band Name'**
  String get bandName;

  /// No description provided for @productName.
  ///
  /// In en, this message translates to:
  /// **'Product Name'**
  String get productName;

  /// No description provided for @productDetails.
  ///
  /// In en, this message translates to:
  /// **'Product Details'**
  String get productDetails;

  /// No description provided for @supplyAbility.
  ///
  /// In en, this message translates to:
  /// **'Supply Ability'**
  String get supplyAbility;

  /// No description provided for @placeOfOrigin.
  ///
  /// In en, this message translates to:
  /// **'Place of Origin'**
  String get placeOfOrigin;

  /// No description provided for @customerOrder.
  ///
  /// In en, this message translates to:
  /// **'Customer Order'**
  String get customerOrder;

  /// No description provided for @instructionForUs.
  ///
  /// In en, this message translates to:
  /// **'Instruction for us'**
  String get instructionForUs;

  /// No description provided for @ingredient.
  ///
  /// In en, this message translates to:
  /// **'Ingredient'**
  String get ingredient;

  /// No description provided for @certificat.
  ///
  /// In en, this message translates to:
  /// **'Certificat'**
  String get certificat;

  /// No description provided for @modelNo.
  ///
  /// In en, this message translates to:
  /// **'Model Number'**
  String get modelNo;

  /// No description provided for @moq.
  ///
  /// In en, this message translates to:
  /// **'MOQ'**
  String get moq;

  /// No description provided for @industrialUse.
  ///
  /// In en, this message translates to:
  /// **'Industrial use'**
  String get industrialUse;

  /// No description provided for @packaging.
  ///
  /// In en, this message translates to:
  /// **'Packaging'**
  String get packaging;

  /// No description provided for @packagingDetails.
  ///
  /// In en, this message translates to:
  /// **'Packaging Details'**
  String get packagingDetails;

  /// No description provided for @leadTime.
  ///
  /// In en, this message translates to:
  /// **'lead Time'**
  String get leadTime;

  /// No description provided for @days.
  ///
  /// In en, this message translates to:
  /// **'days'**
  String get days;

  /// No description provided for @toBeNegotiated.
  ///
  /// In en, this message translates to:
  /// **'to be Negotiated'**
  String get toBeNegotiated;

  /// No description provided for @enterAValidEmailID.
  ///
  /// In en, this message translates to:
  /// **'Enter a valid Email ID'**
  String get enterAValidEmailID;

  /// No description provided for @passwordMustHave.
  ///
  /// In en, this message translates to:
  /// **'Password must have atleast 8 characters'**
  String get passwordMustHave;

  /// No description provided for @yourReachMinimumLimit.
  ///
  /// In en, this message translates to:
  /// **'You reach minimum limit'**
  String get yourReachMinimumLimit;

  /// No description provided for @thisProductAlreadyExist.
  ///
  /// In en, this message translates to:
  /// **'This Product already exist'**
  String get thisProductAlreadyExist;

  /// No description provided for @orderDetails.
  ///
  /// In en, this message translates to:
  /// **'Order Details'**
  String get orderDetails;

  /// No description provided for @updatedSuccess.
  ///
  /// In en, this message translates to:
  /// **'updated successfully'**
  String get updatedSuccess;

  /// No description provided for @orderNumber.
  ///
  /// In en, this message translates to:
  /// **'Order Number'**
  String get orderNumber;

  /// No description provided for @orderDate.
  ///
  /// In en, this message translates to:
  /// **'Order Date'**
  String get orderDate;

  /// No description provided for @total.
  ///
  /// In en, this message translates to:
  /// **'Total'**
  String get total;

  /// No description provided for @sellerName.
  ///
  /// In en, this message translates to:
  /// **'Seller Name'**
  String get sellerName;

  /// No description provided for @estimatedDelivery.
  ///
  /// In en, this message translates to:
  /// **'Estimated delivery'**
  String get estimatedDelivery;

  /// No description provided for @weSentDigit.
  ///
  /// In en, this message translates to:
  /// **'We sent 6-digit code to'**
  String get weSentDigit;

  /// No description provided for @welcomeBack.
  ///
  /// In en, this message translates to:
  /// **'Welcome Back'**
  String get welcomeBack;

  /// No description provided for @enterYourPhone.
  ///
  /// In en, this message translates to:
  /// **'Enter your phone Number'**
  String get enterYourPhone;

  /// No description provided for @weWillSendSonfirmation.
  ///
  /// In en, this message translates to:
  /// **'We will send confirmation code to your phone'**
  String get weWillSendSonfirmation;

  /// No description provided for @number.
  ///
  /// In en, this message translates to:
  /// **'Number'**
  String get number;

  /// No description provided for @next.
  ///
  /// In en, this message translates to:
  /// **'Next'**
  String get next;

  /// No description provided for @minimumOrder.
  ///
  /// In en, this message translates to:
  /// **'Minimum order request is 2000'**
  String get minimumOrder;

  /// No description provided for @submissionSuccessful.
  ///
  /// In en, this message translates to:
  /// **'Submission successful!'**
  String get submissionSuccessful;

  /// No description provided for @checkSupplierQuotesViaEmail.
  ///
  /// In en, this message translates to:
  /// **'Check supplier quotes via Email.'**
  String get checkSupplierQuotesViaEmail;

  /// No description provided for @close.
  ///
  /// In en, this message translates to:
  /// **'close'**
  String get close;

  /// No description provided for @pleaseWait.
  ///
  /// In en, this message translates to:
  /// **'Please wait...'**
  String get pleaseWait;

  /// No description provided for @yourOrderAlreadySubmited.
  ///
  /// In en, this message translates to:
  /// **'Your order already submited'**
  String get yourOrderAlreadySubmited;
}

class _AppLocalizationsDelegate
    extends LocalizationsDelegate<AppLocalizations> {
  const _AppLocalizationsDelegate();

  @override
  Future<AppLocalizations> load(Locale locale) {
    return SynchronousFuture<AppLocalizations>(lookupAppLocalizations(locale));
  }

  @override
  bool isSupported(Locale locale) =>
      <String>['ar', 'en', 'fr', 'tr'].contains(locale.languageCode);

  @override
  bool shouldReload(_AppLocalizationsDelegate old) => false;
}

AppLocalizations lookupAppLocalizations(Locale locale) {
  // Lookup logic when only language code is specified.
  switch (locale.languageCode) {
    case 'ar':
      return AppLocalizationsAr();
    case 'en':
      return AppLocalizationsEn();
    case 'fr':
      return AppLocalizationsFr();
    case 'tr':
      return AppLocalizationsTr();
  }

  throw FlutterError(
      'AppLocalizations.delegate failed to load unsupported locale "$locale". This is likely '
      'an issue with the localizations generation tool. Please file an issue '
      'on GitHub with a reproducible sample app and the gen-l10n configuration '
      'that was used.');
}
