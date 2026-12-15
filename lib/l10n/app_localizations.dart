import 'dart:async';

import 'package:flutter/foundation.dart';
import 'package:flutter/widgets.dart';
import 'package:material_ui/material_ui.dart' show GlobalMaterialLocalizations;
import 'package:intl/intl.dart' as intl;

import 'app_localizations_ar.dart';
import 'app_localizations_de.dart';
import 'app_localizations_en.dart';
import 'app_localizations_es.dart';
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
  AppLocalizations(String locale) : localeName = intl.Intl.canonicalizedLocale(locale.toString());

  final String localeName;

  static AppLocalizations? of(BuildContext context) {
    return Localizations.of<AppLocalizations>(context, AppLocalizations);
  }

  static const LocalizationsDelegate<AppLocalizations> delegate = _AppLocalizationsDelegate();

  /// A list of this localizations delegate along with the default localizations
  /// delegates.
  ///
  /// Returns a list of localizations delegates containing this delegate along with
  /// GlobalMaterialLocalizations.delegates.
  ///
  /// Additional delegates can be added by appending to this list in
  /// MaterialApp. This list does not have to be used at all if a custom list
  /// of delegates is preferred or required.
  static const List<LocalizationsDelegate<dynamic>> localizationsDelegates = <LocalizationsDelegate<dynamic>>[
    delegate,
    ...GlobalMaterialLocalizations.delegates,
  ];

  /// A list of this localizations delegate's supported locales.
  static const List<Locale> supportedLocales = <Locale>[
    Locale('ar'),
    Locale('de'),
    Locale('en'),
    Locale('es'),
    Locale('fr'),
    Locale('tr')
  ];

  /// Welcome message shown to the user after login
  ///
  /// In en, this message translates to:
  /// **'Welcome, {username} !'**
  String welcomeUser(String username);

  /// Login button text
  ///
  /// In en, this message translates to:
  /// **'Login'**
  String get authLogin;

  /// Button to create a new account
  ///
  /// In en, this message translates to:
  /// **'Register'**
  String get authRegister;

  /// Email input field label
  ///
  /// In en, this message translates to:
  /// **'Email'**
  String get authEmail;

  /// Password input field label
  ///
  /// In en, this message translates to:
  /// **'Password'**
  String get authPassword;

  /// Link to reset the password
  ///
  /// In en, this message translates to:
  /// **'Forgot password?'**
  String get authForgotPassword;

  /// Button to confirm password reset
  ///
  /// In en, this message translates to:
  /// **'Reset Password'**
  String get authResetPassword;

  /// Message shown when password reset succeeds
  ///
  /// In en, this message translates to:
  /// **'Password reset successfully'**
  String get authResetPasswordSuccess;

  /// Error message shown when password reset fails
  ///
  /// In en, this message translates to:
  /// **'Failed to reset password'**
  String get authResetPasswordError;

  /// Text for other sign-in options
  ///
  /// In en, this message translates to:
  /// **'Or sign in with'**
  String get authSignInWith;

  /// Logout button text
  ///
  /// In en, this message translates to:
  /// **'Log out'**
  String get authLogout;

  /// Section for popular movies or TV shows
  ///
  /// In en, this message translates to:
  /// **'POPULAR'**
  String get popular;

  /// Section for currently playing movies or shows
  ///
  /// In en, this message translates to:
  /// **'NOW PLAYING'**
  String get nowPlaying;

  /// Section for top-rated content
  ///
  /// In en, this message translates to:
  /// **'TOP RATED'**
  String get topRated;

  /// Section for upcoming movies or shows
  ///
  /// In en, this message translates to:
  /// **'UPCOMING'**
  String get upcoming;

  /// Section for trending content
  ///
  /// In en, this message translates to:
  /// **'TRENDING'**
  String get trending;

  /// Search button or title
  ///
  /// In en, this message translates to:
  /// **'Search'**
  String get search;

  /// Hint text inside the search field
  ///
  /// In en, this message translates to:
  /// **'Search for a movie or TV show...'**
  String get searchHint;

  /// Title for previous search history
  ///
  /// In en, this message translates to:
  /// **'Search History'**
  String get searchHistory;

  /// Button to clear search history
  ///
  /// In en, this message translates to:
  /// **'Clear History'**
  String get clearHistory;

  /// About page title
  ///
  /// In en, this message translates to:
  /// **'About'**
  String get about;

  /// List of cast members
  ///
  /// In en, this message translates to:
  /// **'Cast'**
  String get cast;

  /// Section for similar or suggested content
  ///
  /// In en, this message translates to:
  /// **'Similar'**
  String get similar;

  /// Section for recommended content
  ///
  /// In en, this message translates to:
  /// **'Recommended'**
  String get recommended;

  /// Section showing user reviews
  ///
  /// In en, this message translates to:
  /// **'Reviews'**
  String get reviews;

  /// Number of seasons in a series
  ///
  /// In en, this message translates to:
  /// **'Seasons'**
  String get seasons;

  /// Number of episodes in a season
  ///
  /// In en, this message translates to:
  /// **'Episodes'**
  String get episodes;

  /// Broadcast or production network
  ///
  /// In en, this message translates to:
  /// **'Network'**
  String get network;

  /// Company that produced the content
  ///
  /// In en, this message translates to:
  /// **'Production Company'**
  String get productionCompany;

  /// Categories of movies
  ///
  /// In en, this message translates to:
  /// **'Movie Genres'**
  String get movieGenres;

  /// Categories of TV shows
  ///
  /// In en, this message translates to:
  /// **'TV Genres'**
  String get tvGenres;

  /// Generic label meaning all items
  ///
  /// In en, this message translates to:
  /// **'All'**
  String get all;

  /// Section for movies
  ///
  /// In en, this message translates to:
  /// **'Movies'**
  String get movies;

  /// Section for TV shows
  ///
  /// In en, this message translates to:
  /// **'Series'**
  String get tvShows;

  /// Original title of the content
  ///
  /// In en, this message translates to:
  /// **'Original Title'**
  String get originalTitle;

  /// Release date of the content
  ///
  /// In en, this message translates to:
  /// **'Release Date'**
  String get releaseDate;

  /// Duration of the movie or episode
  ///
  /// In en, this message translates to:
  /// **'Runtime'**
  String get runtime;

  /// Status of the content (ongoing, completed, etc.)
  ///
  /// In en, this message translates to:
  /// **'Status'**
  String get status;

  /// Language of the content
  ///
  /// In en, this message translates to:
  /// **'Language'**
  String get language;

  /// Production budget
  ///
  /// In en, this message translates to:
  /// **'Budget'**
  String get budget;

  /// Earnings or revenue of the content
  ///
  /// In en, this message translates to:
  /// **'Revenue'**
  String get revenue;

  /// Summary of the content
  ///
  /// In en, this message translates to:
  /// **'Overview'**
  String get overview;

  /// Main plot of the content
  ///
  /// In en, this message translates to:
  /// **'Storyline'**
  String get storyLine;

  /// Text shown when no description exists
  ///
  /// In en, this message translates to:
  /// **'No description available'**
  String get noDescriptionAvailable;

  /// Button to show less text
  ///
  /// In en, this message translates to:
  /// **'Less'**
  String get less;

  /// Button to show more text
  ///
  /// In en, this message translates to:
  /// **'More'**
  String get more;

  /// Geners of the content
  ///
  /// In en, this message translates to:
  /// **'Geners'**
  String get geners;

  /// Countries of the content
  ///
  /// In en, this message translates to:
  /// **'Countries'**
  String get countries;

  /// Informations of the content
  ///
  /// In en, this message translates to:
  /// **'Informations'**
  String get informations;

  /// Trailers of the content
  ///
  /// In en, this message translates to:
  /// **'Trailers'**
  String get trailers;

  /// Profile page title
  ///
  /// In en, this message translates to:
  /// **'Profile'**
  String get profile;

  /// Theme of the app
  ///
  /// In en, this message translates to:
  /// **'Theme'**
  String get theme;

  /// System of the app
  ///
  /// In en, this message translates to:
  /// **'System'**
  String get system;

  /// Light mode of the app
  ///
  /// In en, this message translates to:
  /// **'Light'**
  String get light;

  /// Dark mode of the app
  ///
  /// In en, this message translates to:
  /// **'Dark'**
  String get dark;

  /// Favorites of the app
  ///
  /// In en, this message translates to:
  /// **'Favorites'**
  String get favorites;

  /// My profile of the app
  ///
  /// In en, this message translates to:
  /// **'My Profile'**
  String get myProfile;

  /// Text shown when no items are found
  ///
  /// In en, this message translates to:
  /// **'No items found'**
  String get noItemsFound;

  /// Retry button text
  ///
  /// In en, this message translates to:
  /// **'Retry'**
  String get retry;

  /// Text shown when no internet connection is found
  ///
  /// In en, this message translates to:
  /// **'No internet connection'**
  String get noInternetConnection;

  /// Text shown when no {type} in favorites is found
  ///
  /// In en, this message translates to:
  /// **'No {type} in favorites'**
  String nofavorites(String type);

  /// Text shown when no {type} in favorites is found
  ///
  /// In en, this message translates to:
  /// **'Start adding your favorite {type}'**
  String startAddingYourFavorite(String type);

  /// Text shown when no trailers are found
  ///
  /// In en, this message translates to:
  /// **'No trailers available'**
  String get noTrailersAvailable;

  /// Text shown when no seasons are found
  ///
  /// In en, this message translates to:
  /// **'No seasons available'**
  String get noSeasonsAvailable;

  /// Text shown when no episodes are found
  ///
  /// In en, this message translates to:
  /// **'No episodes available'**
  String get noEpisodesAvailable;

  /// Text shown when no reviews are found
  ///
  /// In en, this message translates to:
  /// **'No reviews available'**
  String get noReviewsAvailable;

  /// Text shown when no sign in is found
  ///
  /// In en, this message translates to:
  /// **'Log In To Synchornize Your Favorite Movies And Tv Shows And To Use More Features'**
  String get signInHint;

  /// Text shown when no airing today is found
  ///
  /// In en, this message translates to:
  /// **'Airing today'**
  String get airingToday;

  /// Text shown when no discover is found
  ///
  /// In en, this message translates to:
  /// **'Discover'**
  String get discover;

  /// No description provided for @genreAction.
  ///
  /// In en, this message translates to:
  /// **'Action'**
  String get genreAction;

  /// No description provided for @genreAdventure.
  ///
  /// In en, this message translates to:
  /// **'Adventure'**
  String get genreAdventure;

  /// No description provided for @genreAnimation.
  ///
  /// In en, this message translates to:
  /// **'Animation'**
  String get genreAnimation;

  /// No description provided for @genreComedy.
  ///
  /// In en, this message translates to:
  /// **'Comedy'**
  String get genreComedy;

  /// No description provided for @genreCrime.
  ///
  /// In en, this message translates to:
  /// **'Crime'**
  String get genreCrime;

  /// No description provided for @genreDocumentary.
  ///
  /// In en, this message translates to:
  /// **'Documentary'**
  String get genreDocumentary;

  /// No description provided for @genreDrama.
  ///
  /// In en, this message translates to:
  /// **'Drama'**
  String get genreDrama;

  /// No description provided for @genreFamily.
  ///
  /// In en, this message translates to:
  /// **'Family'**
  String get genreFamily;

  /// No description provided for @genreFantasy.
  ///
  /// In en, this message translates to:
  /// **'Fantasy'**
  String get genreFantasy;

  /// No description provided for @genreHistory.
  ///
  /// In en, this message translates to:
  /// **'History'**
  String get genreHistory;

  /// No description provided for @genreHorror.
  ///
  /// In en, this message translates to:
  /// **'Horror'**
  String get genreHorror;

  /// No description provided for @genreMusic.
  ///
  /// In en, this message translates to:
  /// **'Music'**
  String get genreMusic;

  /// No description provided for @genreMystery.
  ///
  /// In en, this message translates to:
  /// **'Mystery'**
  String get genreMystery;

  /// No description provided for @genreRomance.
  ///
  /// In en, this message translates to:
  /// **'Romance'**
  String get genreRomance;

  /// No description provided for @genreSciFi.
  ///
  /// In en, this message translates to:
  /// **'Science Fiction'**
  String get genreSciFi;

  /// No description provided for @genreTvMovie.
  ///
  /// In en, this message translates to:
  /// **'TV Movie'**
  String get genreTvMovie;

  /// No description provided for @genreThriller.
  ///
  /// In en, this message translates to:
  /// **'Thriller'**
  String get genreThriller;

  /// No description provided for @genreWar.
  ///
  /// In en, this message translates to:
  /// **'War'**
  String get genreWar;

  /// No description provided for @genreWestern.
  ///
  /// In en, this message translates to:
  /// **'Western'**
  String get genreWestern;

  /// No description provided for @genreActionAdventure.
  ///
  /// In en, this message translates to:
  /// **'Action & Adventure'**
  String get genreActionAdventure;

  /// No description provided for @genreKids.
  ///
  /// In en, this message translates to:
  /// **'Kids'**
  String get genreKids;

  /// No description provided for @genreNews.
  ///
  /// In en, this message translates to:
  /// **'News'**
  String get genreNews;

  /// No description provided for @genreReality.
  ///
  /// In en, this message translates to:
  /// **'Reality'**
  String get genreReality;

  /// No description provided for @genreSciFiFantasy.
  ///
  /// In en, this message translates to:
  /// **'Sci-Fi & Fantasy'**
  String get genreSciFiFantasy;

  /// No description provided for @genreSoap.
  ///
  /// In en, this message translates to:
  /// **'Soap'**
  String get genreSoap;

  /// No description provided for @genreTalk.
  ///
  /// In en, this message translates to:
  /// **'Talk'**
  String get genreTalk;

  /// No description provided for @genreWarPolitics.
  ///
  /// In en, this message translates to:
  /// **'War & Politics'**
  String get genreWarPolitics;

  /// Parts of the content
  ///
  /// In en, this message translates to:
  /// **'Parts'**
  String get parts;

  /// Button to see all content
  ///
  /// In en, this message translates to:
  /// **'See All'**
  String get seeAll;

  /// Button to sort content
  ///
  /// In en, this message translates to:
  /// **'Sort By'**
  String get sortBy;

  /// Sort by most popular
  ///
  /// In en, this message translates to:
  /// **'Most Popular'**
  String get sortPopularityDesc;

  /// Sort by least popular
  ///
  /// In en, this message translates to:
  /// **'Least Popular'**
  String get sortPopularityAsc;

  /// Sort by highest rated
  ///
  /// In en, this message translates to:
  /// **'Highest Rated'**
  String get sortRatingDesc;

  /// Sort by lowest rated
  ///
  /// In en, this message translates to:
  /// **'Lowest Rated'**
  String get sortRatingAsc;

  /// Sort by newest
  ///
  /// In en, this message translates to:
  /// **'Newest'**
  String get sortReleaseDateDesc;

  /// Sort by oldest
  ///
  /// In en, this message translates to:
  /// **'Oldest'**
  String get sortReleaseDateAsc;

  /// Sort by highest revenue
  ///
  /// In en, this message translates to:
  /// **'Highest Revenue'**
  String get sortRevenueDesc;

  /// Sort by lowest revenue
  ///
  /// In en, this message translates to:
  /// **'Lowest Revenue'**
  String get sortRevenueAsc;

  /// Sort by most voted
  ///
  /// In en, this message translates to:
  /// **'Most Voted'**
  String get sortVoteCountDesc;

  /// Sort by least voted
  ///
  /// In en, this message translates to:
  /// **'Least Voted'**
  String get sortVoteCountAsc;

  /// Sort by newest
  ///
  /// In en, this message translates to:
  /// **'Newest'**
  String get sortFirstAirDateDesc;

  /// Sort by oldest
  ///
  /// In en, this message translates to:
  /// **'Oldest'**
  String get sortFirstAirDateAsc;

  /// Sort by highest rated
  ///
  /// In en, this message translates to:
  /// **'Highest Rated'**
  String get sortVoteAverageDesc;

  /// Sort by lowest rated
  ///
  /// In en, this message translates to:
  /// **'Lowest Rated'**
  String get sortVoteAverageAsc;

  /// Home
  ///
  /// In en, this message translates to:
  /// **'Home'**
  String get home;

  /// Apply Filters
  ///
  /// In en, this message translates to:
  /// **'Apply'**
  String get applyFilters;

  /// Clear Filters
  ///
  /// In en, this message translates to:
  /// **'Clear'**
  String get clearFilters;

  /// Collections
  ///
  /// In en, this message translates to:
  /// **'Collections'**
  String get collections;

  /// Cartoons
  ///
  /// In en, this message translates to:
  /// **'Cartoons'**
  String get cartoons;

  /// Anime
  ///
  /// In en, this message translates to:
  /// **'Anime'**
  String get anime;

  /// Mafia
  ///
  /// In en, this message translates to:
  /// **'Mafia'**
  String get maifa;

  /// Marvel
  ///
  /// In en, this message translates to:
  /// **'Marvel'**
  String get marvel;

  /// Year
  ///
  /// In en, this message translates to:
  /// **'Year'**
  String get year;

  /// Rating
  ///
  /// In en, this message translates to:
  /// **'Rating'**
  String get rating;

  /// min
  ///
  /// In en, this message translates to:
  /// **'min'**
  String get min;

  /// Cartoon description
  ///
  /// In en, this message translates to:
  /// **'Colorful fun, cozy laughs, and pure good vibes'**
  String get cartoonDescreption;

  /// Mafia description
  ///
  /// In en, this message translates to:
  /// **'Power, loyalty, betrayal — the underworld stories.'**
  String get mafiaDescreption;

  /// Anime description
  ///
  /// In en, this message translates to:
  /// **'Epic worlds, deep emotions, unforgettable battles.'**
  String get animeDescreption;

  /// Marvel description
  ///
  /// In en, this message translates to:
  /// **'Heroes, villains, and multiverse madness — all in one place.'**
  String get marvelDescreption;

  /// Logout successfully
  ///
  /// In en, this message translates to:
  /// **'Logout successfully'**
  String get logoutSuccessfully;

  /// Back Online
  ///
  /// In en, this message translates to:
  /// **'Back Online'**
  String get backOnline;

  /// No description provided for @durationFormat.
  ///
  /// In en, this message translates to:
  /// **'{hours}h {minutes}m'**
  String durationFormat(int hours, int minutes);

  /// Duration
  ///
  /// In en, this message translates to:
  /// **'Duration'**
  String get duration;

  /// No description provided for @noFavoritesContentType.
  ///
  /// In en, this message translates to:
  /// **'No {type} in favorites'**
  String noFavoritesContentType(String type);

  /// No description provided for @statusReleased.
  ///
  /// In en, this message translates to:
  /// **'Released'**
  String get statusReleased;

  /// No description provided for @statusEnded.
  ///
  /// In en, this message translates to:
  /// **'Ended'**
  String get statusEnded;

  /// No description provided for @statusReturningSeries.
  ///
  /// In en, this message translates to:
  /// **'Returning Series'**
  String get statusReturningSeries;

  /// No description provided for @statusInProduction.
  ///
  /// In en, this message translates to:
  /// **'In Production'**
  String get statusInProduction;

  /// No description provided for @statusCanceled.
  ///
  /// In en, this message translates to:
  /// **'Canceled'**
  String get statusCanceled;

  /// No description provided for @statusUnknown.
  ///
  /// In en, this message translates to:
  /// **'Unknown'**
  String get statusUnknown;

  /// No description provided for @numberFormat.
  ///
  /// In en, this message translates to:
  /// **'{number}'**
  String numberFormat(int number);

  /// No description provided for @onboardingTitle1.
  ///
  /// In en, this message translates to:
  /// **'Discover Your Next Obsession'**
  String get onboardingTitle1;

  /// No description provided for @onboardingDesc1.
  ///
  /// In en, this message translates to:
  /// **'Find trending movies and must-watch series in seconds.'**
  String get onboardingDesc1;

  /// No description provided for @onboardingTitle2.
  ///
  /// In en, this message translates to:
  /// **'Keep Favorites Close'**
  String get onboardingTitle2;

  /// No description provided for @onboardingDesc2.
  ///
  /// In en, this message translates to:
  /// **'Save movies and shows you love into your personal watchlist.'**
  String get onboardingDesc2;

  /// No description provided for @onboardingTitle3.
  ///
  /// In en, this message translates to:
  /// **'Watch Before You Commit'**
  String get onboardingTitle3;

  /// No description provided for @onboardingDesc3.
  ///
  /// In en, this message translates to:
  /// **'Check trailers, ratings, and reviews before hitting play.'**
  String get onboardingDesc3;

  /// No description provided for @onboardingTitle0.
  ///
  /// In en, this message translates to:
  /// **'Your Next Cinematic Obsession Starts Here'**
  String get onboardingTitle0;

  /// No description provided for @loginSuccessfully.
  ///
  /// In en, this message translates to:
  /// **'Login successfully'**
  String get loginSuccessfully;

  /// No description provided for @loginFailed.
  ///
  /// In en, this message translates to:
  /// **'Login failed'**
  String get loginFailed;

  /// No description provided for @loginTagline.
  ///
  /// In en, this message translates to:
  /// **'Login to keep your favorite list'**
  String get loginTagline;

  /// No description provided for @signWithGoogle.
  ///
  /// In en, this message translates to:
  /// **'Sign in with Google'**
  String get signWithGoogle;

  /// No description provided for @noResultsFound.
  ///
  /// In en, this message translates to:
  /// **'No results found'**
  String get noResultsFound;

  /// No description provided for @somethingWentWrong.
  ///
  /// In en, this message translates to:
  /// **'Something went wrong'**
  String get somethingWentWrong;

  /// No description provided for @removeFromFavorites.
  ///
  /// In en, this message translates to:
  /// **'Remove From Favorites'**
  String get removeFromFavorites;

  /// No description provided for @share.
  ///
  /// In en, this message translates to:
  /// **'Share'**
  String get share;

  /// No description provided for @unknown.
  ///
  /// In en, this message translates to:
  /// **'Unknown'**
  String get unknown;

  /// No description provided for @guestStars.
  ///
  /// In en, this message translates to:
  /// **'Guest Stars'**
  String get guestStars;

  /// No description provided for @lastEpisode.
  ///
  /// In en, this message translates to:
  /// **'Last Episode'**
  String get lastEpisode;

  /// No description provided for @nextEpisode.
  ///
  /// In en, this message translates to:
  /// **'Next Episode'**
  String get nextEpisode;

  /// No description provided for @firstAirDate.
  ///
  /// In en, this message translates to:
  /// **'First Air Date'**
  String get firstAirDate;

  /// No description provided for @lastAirDate.
  ///
  /// In en, this message translates to:
  /// **'Last Air Date'**
  String get lastAirDate;

  /// No description provided for @totalTime.
  ///
  /// In en, this message translates to:
  /// **'Total Time'**
  String get totalTime;

  /// No description provided for @noHistoryFound.
  ///
  /// In en, this message translates to:
  /// **'No History Found'**
  String get noHistoryFound;

  /// No description provided for @noActors.
  ///
  /// In en, this message translates to:
  /// **'No Actors'**
  String get noActors;

  /// No description provided for @noEpisodes.
  ///
  /// In en, this message translates to:
  /// **'No Episodes'**
  String get noEpisodes;

  /// No description provided for @noSeasons.
  ///
  /// In en, this message translates to:
  /// **'No Seasons'**
  String get noSeasons;

  /// No description provided for @episode.
  ///
  /// In en, this message translates to:
  /// **'Episode'**
  String get episode;

  /// No description provided for @pushNotifications.
  ///
  /// In en, this message translates to:
  /// **'Push Notifications'**
  String get pushNotifications;

  /// No description provided for @getStarted.
  ///
  /// In en, this message translates to:
  /// **'Get Started'**
  String get getStarted;

  /// No description provided for @startExplore.
  ///
  /// In en, this message translates to:
  /// **'Start Explore'**
  String get startExplore;

  /// No description provided for @continueButton.
  ///
  /// In en, this message translates to:
  /// **'Continue'**
  String get continueButton;

  /// No description provided for @deleteAccount.
  ///
  /// In en, this message translates to:
  /// **'Delete Account'**
  String get deleteAccount;

  /// No description provided for @areYouSureYouWantToDelete.
  ///
  /// In en, this message translates to:
  /// **'Delete Your Account ?'**
  String get areYouSureYouWantToDelete;

  /// No description provided for @thisActionCannotBeUndone.
  ///
  /// In en, this message translates to:
  /// **'Your Favorites Will Be Deleted Permanently'**
  String get thisActionCannotBeUndone;

  /// No description provided for @loginAgainToContinue.
  ///
  /// In en, this message translates to:
  /// **'Please login again to continue'**
  String get loginAgainToContinue;

  /// No description provided for @cancel.
  ///
  /// In en, this message translates to:
  /// **'Cancel'**
  String get cancel;

  /// No description provided for @accountDeleted.
  ///
  /// In en, this message translates to:
  /// **'Account deleted successfully'**
  String get accountDeleted;

  /// No description provided for @delete.
  ///
  /// In en, this message translates to:
  /// **'Delete'**
  String get delete;

  /// No description provided for @privacySettings.
  ///
  /// In en, this message translates to:
  /// **'Privacy Settings'**
  String get privacySettings;

  /// No description provided for @byContinue.
  ///
  /// In en, this message translates to:
  /// **'By continuing, you agree to our '**
  String get byContinue;

  /// No description provided for @terms.
  ///
  /// In en, this message translates to:
  /// **'Terms'**
  String get terms;

  /// No description provided for @and.
  ///
  /// In en, this message translates to:
  /// **'And'**
  String get and;

  /// No description provided for @privacyPolicy.
  ///
  /// In en, this message translates to:
  /// **'Privacy Policy'**
  String get privacyPolicy;

  /// No description provided for @lightOut.
  ///
  /// In en, this message translates to:
  /// **'Light Out'**
  String get lightOut;

  /// No description provided for @dim.
  ///
  /// In en, this message translates to:
  /// **'Dim'**
  String get dim;

  /// Localized label used in the app
  ///
  /// In en, this message translates to:
  /// **'Genres'**
  String get genres;

  /// Localized label used in the app
  ///
  /// In en, this message translates to:
  /// **'Search for a movie or series'**
  String get discoverSearchHint;

  /// Localized label used in the app
  ///
  /// In en, this message translates to:
  /// **'Explore worlds, stories, and franchises.'**
  String get exploreCollections;

  /// Localized label used in the app
  ///
  /// In en, this message translates to:
  /// **'Pick a mood'**
  String get pickAMood;

  /// Localized label used in the app
  ///
  /// In en, this message translates to:
  /// **'Escape Reality'**
  String get moodEscapeReality;

  /// Localized label used in the app
  ///
  /// In en, this message translates to:
  /// **'Laugh Out Loud'**
  String get moodLaughOutLoud;

  /// Localized label used in the app
  ///
  /// In en, this message translates to:
  /// **'Solve the Mystery'**
  String get moodSolveTheMystery;

  /// Localized label used in the app
  ///
  /// In en, this message translates to:
  /// **'Thought Provoking'**
  String get moodThoughtProvoking;

  /// Localized label used in the app
  ///
  /// In en, this message translates to:
  /// **'Adrenaline Rush'**
  String get moodAdrenalineRush;

  /// Localized label used in the app
  ///
  /// In en, this message translates to:
  /// **'Family Time'**
  String get moodFamilyTime;

  /// Localized label used in the app
  ///
  /// In en, this message translates to:
  /// **'Cartoons'**
  String get collectionCartoons;

  /// Localized label used in the app
  ///
  /// In en, this message translates to:
  /// **'Mafia'**
  String get collectionMafia;

  /// Localized label used in the app
  ///
  /// In en, this message translates to:
  /// **'Anime'**
  String get collectionAnime;

  /// Localized label used in the app
  ///
  /// In en, this message translates to:
  /// **'Marvel'**
  String get collectionMarvel;

  /// Localized label used in the app
  ///
  /// In en, this message translates to:
  /// **'Colorful fun, cozy laughs, and pure good vibes'**
  String get collectionCartoonsDescription;

  /// Localized label used in the app
  ///
  /// In en, this message translates to:
  /// **'Power, loyalty, betrayal: the underworld stories.'**
  String get collectionMafiaDescription;

  /// Localized label used in the app
  ///
  /// In en, this message translates to:
  /// **'Epic worlds, deep emotions, unforgettable battles.'**
  String get collectionAnimeDescription;

  /// Localized label used in the app
  ///
  /// In en, this message translates to:
  /// **'Heroes, villains, and multiverse madness, all in one place.'**
  String get collectionMarvelDescription;

  /// Localized label used in the app
  ///
  /// In en, this message translates to:
  /// **'Country'**
  String get country;

  /// Localized label used in the app
  ///
  /// In en, this message translates to:
  /// **'Company'**
  String get company;

  /// Localized label used in the app
  ///
  /// In en, this message translates to:
  /// **'Anonymous'**
  String get anonymous;

  /// Localized label used in the app
  ///
  /// In en, this message translates to:
  /// **'Video'**
  String get video;

  /// Localized label used in the app
  ///
  /// In en, this message translates to:
  /// **'Movie'**
  String get movie;

  /// Localized label used in the app
  ///
  /// In en, this message translates to:
  /// **'Series'**
  String get series;

  /// Localized label used in the app
  ///
  /// In en, this message translates to:
  /// **'Recently added'**
  String get sortRecentlyAdded;

  /// Localized label used in the app
  ///
  /// In en, this message translates to:
  /// **'Title A to Z'**
  String get sortTitleAZ;

  /// Localized label used in the app
  ///
  /// In en, this message translates to:
  /// **'Highest rated'**
  String get sortHighestRated;

  /// Localized label used in the app
  ///
  /// In en, this message translates to:
  /// **'Newest release'**
  String get sortNewestRelease;

  /// Localized label used in the app
  ///
  /// In en, this message translates to:
  /// **'Information'**
  String get information;

  /// Localized text shown in the app
  ///
  /// In en, this message translates to:
  /// **'For you'**
  String get homeForYou;

  /// Localized text shown in the app
  ///
  /// In en, this message translates to:
  /// **'Upcoming movies'**
  String get upcomingMovies;

  /// Localized text shown in the app
  ///
  /// In en, this message translates to:
  /// **'On the air'**
  String get onTheAir;

  /// Localized text shown in the app
  ///
  /// In en, this message translates to:
  /// **'In theaters now'**
  String get inTheatersNow;

  /// Localized text shown in the app
  ///
  /// In en, this message translates to:
  /// **'All-time favorites'**
  String get allTimeFavorites;

  /// Localized text shown in the app
  ///
  /// In en, this message translates to:
  /// **'Popular actors'**
  String get popularActors;

  /// Localized text shown in the app
  ///
  /// In en, this message translates to:
  /// **'Acting'**
  String get acting;

  /// Localized text shown in the app
  ///
  /// In en, this message translates to:
  /// **'Update downloaded successfully!'**
  String get updateDownloadedSuccessfully;

  /// Localized text shown in the app
  ///
  /// In en, this message translates to:
  /// **'Restart'**
  String get restart;

  /// Localized text shown in the app
  ///
  /// In en, this message translates to:
  /// **'We couldn\'t find anything matching your search. Try another title or check your spelling.'**
  String get searchEmptyMessage;

  /// Localized text shown in the app
  ///
  /// In en, this message translates to:
  /// **'Find your next favorite'**
  String get searchHistoryEmptyTitle;

  /// Localized text shown in the app
  ///
  /// In en, this message translates to:
  /// **'Search movies and series to discover something worth watching.'**
  String get searchHistoryEmptyMessage;

  /// Localized text shown in the app
  ///
  /// In en, this message translates to:
  /// **'Search movies, series, actors...'**
  String get searchAllHint;

  /// Localized text shown in the app
  ///
  /// In en, this message translates to:
  /// **'History'**
  String get history;

  /// Localized text shown in the app
  ///
  /// In en, this message translates to:
  /// **'Clear all'**
  String get clearAll;

  /// Localized text shown in the app
  ///
  /// In en, this message translates to:
  /// **'Clear'**
  String get clear;

  /// Localized text shown in the app
  ///
  /// In en, this message translates to:
  /// **'Back'**
  String get back;

  /// Localized text shown in the app
  ///
  /// In en, this message translates to:
  /// **'Find what to watch and never miss a release'**
  String get welcomeTagline;

  /// Localized text shown in the app
  ///
  /// In en, this message translates to:
  /// **'Trending movies and series, plus a reminder on release day.'**
  String get welcomeDescription;

  /// Localized profile and account UI text
  ///
  /// In en, this message translates to:
  /// **'Account'**
  String get profileAccount;

  /// Localized profile and account UI text
  ///
  /// In en, this message translates to:
  /// **'Your data'**
  String get yourData;

  /// Localized profile and account UI text
  ///
  /// In en, this message translates to:
  /// **'Preferences'**
  String get preferences;

  /// Localized profile and account UI text
  ///
  /// In en, this message translates to:
  /// **'Support & legal'**
  String get supportLegal;

  /// Localized profile and account UI text
  ///
  /// In en, this message translates to:
  /// **'Clear recent history'**
  String get clearRecentHistory;

  /// Localized profile and account UI text
  ///
  /// In en, this message translates to:
  /// **'Notifications'**
  String get notifications;

  /// Localized profile and account UI text
  ///
  /// In en, this message translates to:
  /// **'Rate Movify'**
  String get rateMovify;

  /// Localized profile and account UI text
  ///
  /// In en, this message translates to:
  /// **'Send feedback'**
  String get sendFeedback;

  /// Localized profile and account UI text
  ///
  /// In en, this message translates to:
  /// **'System default'**
  String get systemDefault;

  /// Localized profile and account UI text
  ///
  /// In en, this message translates to:
  /// **'Guest Mode'**
  String get guestMode;

  /// Localized profile and account UI text
  ///
  /// In en, this message translates to:
  /// **'Sign in to sync your favorites and data'**
  String get guestSyncDescription;

  /// Localized profile and account UI text
  ///
  /// In en, this message translates to:
  /// **'Sign in'**
  String get signIn;

  /// Localized profile and account UI text
  ///
  /// In en, this message translates to:
  /// **'Movie Fan'**
  String get movieFan;

  /// Localized profile and account UI text
  ///
  /// In en, this message translates to:
  /// **'Clear viewing history?'**
  String get clearViewingHistoryTitle;

  /// Localized profile and account UI text
  ///
  /// In en, this message translates to:
  /// **'This removes the titles you recently viewed from this device. Your favorites and search history aren\'t affected.'**
  String get clearViewingHistoryDescription;

  /// Localized profile and account UI text
  ///
  /// In en, this message translates to:
  /// **'Viewing history cleared'**
  String get viewingHistoryCleared;

  /// Localized profile and account UI text
  ///
  /// In en, this message translates to:
  /// **'Could not clear viewing history'**
  String get clearViewingHistoryFailed;

  /// Localized profile and account UI text
  ///
  /// In en, this message translates to:
  /// **'Delete your account?'**
  String get deleteAccountTitle;

  /// Localized profile and account UI text
  ///
  /// In en, this message translates to:
  /// **'Your account and your synced favorites will be permanently deleted. This can\'t be undone.'**
  String get deleteAccountDescription;

  /// Localized profile and account UI text
  ///
  /// In en, this message translates to:
  /// **'Sign out of Movify?'**
  String get signOutTitle;

  /// Localized profile and account UI text
  ///
  /// In en, this message translates to:
  /// **'Your favorites stay saved in your account. Sign back in any time to see them on this or another device.'**
  String get signOutDescription;

  /// Localized About and appearance settings text
  ///
  /// In en, this message translates to:
  /// **'Version'**
  String get version;

  /// Localized About and appearance settings text
  ///
  /// In en, this message translates to:
  /// **'Developed by'**
  String get developedBy;

  /// Localized About and appearance settings text
  ///
  /// In en, this message translates to:
  /// **'LEGAL'**
  String get legal;

  /// Localized About and appearance settings text
  ///
  /// In en, this message translates to:
  /// **'CREDITS'**
  String get credits;

  /// Localized About and appearance settings text
  ///
  /// In en, this message translates to:
  /// **'This product uses the TMDB API but is not endorsed or certified by TMDB.'**
  String get tmdbAttribution;

  /// Localized About and appearance settings text
  ///
  /// In en, this message translates to:
  /// **'Dark mode'**
  String get darkMode;

  /// Localized About and appearance settings text
  ///
  /// In en, this message translates to:
  /// **'Light mode'**
  String get lightMode;

  /// Localized About and appearance settings text
  ///
  /// In en, this message translates to:
  /// **'Appearance'**
  String get appearance;

  /// Localized reminders and notifications UI text
  ///
  /// In en, this message translates to:
  /// **'Coming Up for You'**
  String get comingUpForYou;

  /// Localized reminders and notifications UI text
  ///
  /// In en, this message translates to:
  /// **'Notification settings'**
  String get notificationSettings;

  /// Localized reminders and notifications UI text
  ///
  /// In en, this message translates to:
  /// **'Reminder removed'**
  String get reminderRemoved;

  /// Localized reminders and notifications UI text
  ///
  /// In en, this message translates to:
  /// **'Undo'**
  String get undo;

  /// Localized reminders and notifications UI text
  ///
  /// In en, this message translates to:
  /// **'Announcements'**
  String get announcements;

  /// Localized reminders and notifications UI text
  ///
  /// In en, this message translates to:
  /// **'Releases'**
  String get releases;

  /// Localized reminders and notifications UI text
  ///
  /// In en, this message translates to:
  /// **'New features and important news. A few per month at most.'**
  String get announcementsDescription;

  /// Localized reminders and notifications UI text
  ///
  /// In en, this message translates to:
  /// **'Reminders'**
  String get reminders;

  /// Localized reminders and notifications UI text
  ///
  /// In en, this message translates to:
  /// **'Releases you asked to be reminded about.'**
  String get remindersDescription;

  /// Localized reminders and notifications UI text
  ///
  /// In en, this message translates to:
  /// **'Favorited titles'**
  String get favoritedTitles;

  /// Localized reminders and notifications UI text
  ///
  /// In en, this message translates to:
  /// **'Upcoming movies and new episodes in your favorites.'**
  String get favoritesDescription;

  /// Localized reminders and notifications UI text
  ///
  /// In en, this message translates to:
  /// **'No reminders yet'**
  String get noRemindersYet;

  /// Localized reminders and notifications UI text
  ///
  /// In en, this message translates to:
  /// **'Tap Remind me on an upcoming movie or episode and it will show up here.'**
  String get noRemindersDescription;

  /// Localized reminders and notifications UI text
  ///
  /// In en, this message translates to:
  /// **'Could not load announcements'**
  String get couldNotLoadAnnouncements;

  /// Localized reminders and notifications UI text
  ///
  /// In en, this message translates to:
  /// **'No announcements yet'**
  String get noAnnouncementsYet;

  /// Localized reminders and notifications UI text
  ///
  /// In en, this message translates to:
  /// **'No releases yet'**
  String get noReleasesYet;

  /// Localized reminder and notification UI text
  ///
  /// In en, this message translates to:
  /// **'Today'**
  String get today;

  /// Localized reminder and notification UI text
  ///
  /// In en, this message translates to:
  /// **'Tomorrow'**
  String get tomorrow;

  /// Localized reminder and notification UI text
  ///
  /// In en, this message translates to:
  /// **'This week'**
  String get thisWeek;

  /// Localized reminder and notification UI text
  ///
  /// In en, this message translates to:
  /// **'Later'**
  String get later;

  /// Localized reminder and notification UI text
  ///
  /// In en, this message translates to:
  /// **'Already out'**
  String get alreadyOut;

  /// Localized reminder and notification UI text
  ///
  /// In en, this message translates to:
  /// **'Notifications are off'**
  String get notificationsOff;

  /// Localized reminder and notification UI text
  ///
  /// In en, this message translates to:
  /// **'Turn on'**
  String get turnOn;

  /// Localized reminder and notification UI text
  ///
  /// In en, this message translates to:
  /// **'Notifications are blocked'**
  String get notificationsBlocked;

  /// Localized reminder and notification UI text
  ///
  /// In en, this message translates to:
  /// **'Dismiss'**
  String get dismiss;

  /// Localized reminder and notification UI text
  ///
  /// In en, this message translates to:
  /// **'Reminders can\'t reach you until you allow them in phone settings.'**
  String get notificationsBlockedDescription;

  /// Localized reminder and notification UI text
  ///
  /// In en, this message translates to:
  /// **'Open phone settings'**
  String get openPhoneSettings;

  /// Localized reminder and notification UI text
  ///
  /// In en, this message translates to:
  /// **'Get reminded when it\'s out'**
  String get getRemindedWhenReleased;

  /// Localized reminder and notification UI text
  ///
  /// In en, this message translates to:
  /// **'Turn on notifications so we can tell you when the next episode or an upcoming movie is released. Nothing else.'**
  String get notificationPermissionDescription;

  /// Localized reminder and notification UI text
  ///
  /// In en, this message translates to:
  /// **'Open settings'**
  String get openSettings;

  /// Localized reminder and notification UI text
  ///
  /// In en, this message translates to:
  /// **'Allow notifications'**
  String get allowNotifications;

  /// Localized reminder and notification UI text
  ///
  /// In en, this message translates to:
  /// **'Not now'**
  String get notNow;

  /// Localized reminder and notification UI text
  ///
  /// In en, this message translates to:
  /// **'At'**
  String get at;

  /// Localized reminder and notification UI text
  ///
  /// In en, this message translates to:
  /// **'Time of day for all reminders.'**
  String get reminderTimeDescription;

  /// Localized reminder and notification UI text
  ///
  /// In en, this message translates to:
  /// **'Remind me'**
  String get remindMe;

  /// Localized reminder and notification UI text
  ///
  /// In en, this message translates to:
  /// **'When to notify before a release.'**
  String get reminderTimingDescription;

  /// Localized reminder and notification UI text
  ///
  /// In en, this message translates to:
  /// **'On the day'**
  String get onTheDay;

  /// Localized reminder and notification UI text
  ///
  /// In en, this message translates to:
  /// **'1 day before'**
  String get oneDayBefore;

  /// Localized reminder details
  ///
  /// In en, this message translates to:
  /// **'Notifications are off'**
  String get notificationsAreOff;

  /// Localized reminder details
  ///
  /// In en, this message translates to:
  /// **'Reminders are off'**
  String get remindersAreOff;

  /// Localized reminder details
  ///
  /// In en, this message translates to:
  /// **'We\'ll notify you on {date} at {time}'**
  String notifyOnDateAtTime(String date, String time);

  /// Localized reminder details
  ///
  /// In en, this message translates to:
  /// **'Reminder time passed ({time})'**
  String reminderTimePassed(String time);

  /// Localized reminder details
  ///
  /// In en, this message translates to:
  /// **'Change'**
  String get change;

  /// Localized reminder details
  ///
  /// In en, this message translates to:
  /// **'Out {date}'**
  String outOnDate(String date);

  /// Localized reminder details
  ///
  /// In en, this message translates to:
  /// **'Out today'**
  String get outToday;

  /// Localized reminder details
  ///
  /// In en, this message translates to:
  /// **'Movie'**
  String get movieType;

  /// Localized reminder details
  ///
  /// In en, this message translates to:
  /// **'Series'**
  String get seriesType;

  /// Localized reminder details
  ///
  /// In en, this message translates to:
  /// **'Series · Episode S{season} E{episode}'**
  String episodeType(String season, String episode);

  /// Localized reminder details
  ///
  /// In en, this message translates to:
  /// **'Following'**
  String get following;

  /// Localized reminder details
  ///
  /// In en, this message translates to:
  /// **'Next: S{season} E{episode}'**
  String nextEpisodeLabel(String season, String episode);

  /// Title on the sign-in screen
  ///
  /// In en, this message translates to:
  /// **'Keep your favorites safe'**
  String get signInBenefitTitle;

  /// Subtitle on the sign-in screen
  ///
  /// In en, this message translates to:
  /// **'Sign in to back up your movies and series and use them on all your devices.'**
  String get signInBenefitDescription;

  /// First benefit item on the sign-in screen
  ///
  /// In en, this message translates to:
  /// **'Back up your favorites'**
  String get signInBenefitBackup;

  /// Second benefit item on the sign-in screen
  ///
  /// In en, this message translates to:
  /// **'Use them on every device'**
  String get signInBenefitDevices;

  /// Third benefit item on the sign-in screen
  ///
  /// In en, this message translates to:
  /// **'Your reminders stay on this phone'**
  String get signInBenefitReminders;

  /// Empty state title when keyword search returns no results
  ///
  /// In en, this message translates to:
  /// **'No keywords found'**
  String get noKeywordsFound;

  /// Empty state message when keyword search returns no results
  ///
  /// In en, this message translates to:
  /// **'Try searching for generic topics like \"space\", \"zombie\", or \"heist\".'**
  String get noKeywordsMessage;

  /// Empty state title when people search returns no results
  ///
  /// In en, this message translates to:
  /// **'No people found'**
  String get noPeopleFound;

  /// Empty state message when people search returns no results
  ///
  /// In en, this message translates to:
  /// **'Try checking your spelling for the actor or director name.'**
  String get noPeopleMessage;

  /// Section and screen title for recently viewed titles
  ///
  /// In en, this message translates to:
  /// **'Recently viewed'**
  String get recentlyViewed;

  /// Empty state title for recently viewed screen
  ///
  /// In en, this message translates to:
  /// **'Nothing viewed yet'**
  String get nothingViewedYet;

  /// Empty state description for recently viewed screen
  ///
  /// In en, this message translates to:
  /// **'Movies and shows you open will show up here.'**
  String get nothingViewedDescription;

  /// Action label to open item details
  ///
  /// In en, this message translates to:
  /// **'View'**
  String get view;

  /// Subtitle on the favorites sign-in prompt card
  ///
  /// In en, this message translates to:
  /// **'Sign in to back them up'**
  String get signInToBackThemUp;

  /// Filter sheet title for original language
  ///
  /// In en, this message translates to:
  /// **'Original Language'**
  String get originalLanguage;

  /// Sort option label for popularity
  ///
  /// In en, this message translates to:
  /// **'Popularity'**
  String get popularity;

  /// Info row label for total runtime of a season
  ///
  /// In en, this message translates to:
  /// **'Total runtime'**
  String get totalRuntime;

  /// Title for cast and crew screen
  ///
  /// In en, this message translates to:
  /// **'Cast & crew'**
  String get castAndCrew;

  /// Fallback text when an episode cannot be loaded
  ///
  /// In en, this message translates to:
  /// **'Episode not available'**
  String get episodeNotAvailable;

  /// Accessibility label for play trailer button
  ///
  /// In en, this message translates to:
  /// **'Play trailer'**
  String get playTrailer;

  /// Close button label
  ///
  /// In en, this message translates to:
  /// **'Close'**
  String get close;

  /// Label for last aired episode card
  ///
  /// In en, this message translates to:
  /// **'Last aired'**
  String get lastAired;

  /// Semantic label for last aired episode card
  ///
  /// In en, this message translates to:
  /// **'Last aired: {code} {name}'**
  String lastAiredEpisode(String code, String name);

  /// Title and button label for all episodes sheet
  ///
  /// In en, this message translates to:
  /// **'All episodes'**
  String get allEpisodes;

  /// Button label to show all episodes
  ///
  /// In en, this message translates to:
  /// **'Show all episodes'**
  String get showAllEpisodes;

  /// Episode title with number
  ///
  /// In en, this message translates to:
  /// **'Episode {number}'**
  String episodeNumber(int number);

  /// Sort toggle label for oldest first
  ///
  /// In en, this message translates to:
  /// **'Oldest'**
  String get oldest;

  /// Sort toggle label for newest first
  ///
  /// In en, this message translates to:
  /// **'Newest'**
  String get newest;

  /// Status badge for locally saved favorites
  ///
  /// In en, this message translates to:
  /// **'Saved on phone'**
  String get savedOnPhone;

  /// Status badge for cloud-synced favorites
  ///
  /// In en, this message translates to:
  /// **'Synced'**
  String get synced;

  /// Title for the media type selection bottom sheet
  ///
  /// In en, this message translates to:
  /// **'Type'**
  String get mediaType;

  /// Filter chip label for movie studios
  ///
  /// In en, this message translates to:
  /// **'Studios'**
  String get studios;

  /// Filter chip label for TV networks
  ///
  /// In en, this message translates to:
  /// **'Networks'**
  String get networks;

  /// Fallback label when a filter item is selected
  ///
  /// In en, this message translates to:
  /// **'Selected'**
  String get selected;

  /// Search tab label for combined movies and series
  ///
  /// In en, this message translates to:
  /// **'Movies & series'**
  String get moviesAndSeries;

  /// Search tab label for people
  ///
  /// In en, this message translates to:
  /// **'People'**
  String get people;

  /// Search tab label for keywords
  ///
  /// In en, this message translates to:
  /// **'Keywords'**
  String get keywords;

  /// No description provided for @reset.
  ///
  /// In en, this message translates to:
  /// **'Reset'**
  String get reset;

  /// No description provided for @favoritesEmptyTitle.
  ///
  /// In en, this message translates to:
  /// **'Your collection starts here'**
  String get favoritesEmptyTitle;

  /// No description provided for @favoritesEmptyDescription.
  ///
  /// In en, this message translates to:
  /// **'Save the movies and series you love, and find them all in one place'**
  String get favoritesEmptyDescription;

  /// No description provided for @browseMovies.
  ///
  /// In en, this message translates to:
  /// **'Browse movies'**
  String get browseMovies;

  /// No description provided for @browseSeries.
  ///
  /// In en, this message translates to:
  /// **'Browse series'**
  String get browseSeries;

  /// Sort direction label for ascending order
  ///
  /// In en, this message translates to:
  /// **'Lowest to Highest (Ascending)'**
  String get sortAscending;

  /// Sort direction label for descending order
  ///
  /// In en, this message translates to:
  /// **'Highest to Lowest (Descending)'**
  String get sortDescending;

  /// Subtitle for popularity sort option
  ///
  /// In en, this message translates to:
  /// **'Sort by popularity'**
  String get sortByPopularity;

  /// Subtitle for rating sort option
  ///
  /// In en, this message translates to:
  /// **'Sort by user rating'**
  String get sortByUserRating;

  /// Sort direction label for oldest first
  ///
  /// In en, this message translates to:
  /// **'Oldest First'**
  String get oldestFirst;

  /// Sort direction label for newest first
  ///
  /// In en, this message translates to:
  /// **'Newest First'**
  String get newestFirst;

  /// Subtitle for release date sort option
  ///
  /// In en, this message translates to:
  /// **'Sort by release date'**
  String get sortByReleaseDate;

  /// Sort direction label for ascending revenue
  ///
  /// In en, this message translates to:
  /// **'Lowest Box Office First (↑)'**
  String get lowestBoxOfficeFirst;

  /// Sort direction label for descending revenue
  ///
  /// In en, this message translates to:
  /// **'Highest Box Office First (↓)'**
  String get highestBoxOfficeFirst;

  /// Subtitle for revenue sort option
  ///
  /// In en, this message translates to:
  /// **'Sort by box office gross'**
  String get sortByBoxOffice;

  /// Title on the guest favorites sign-in card
  ///
  /// In en, this message translates to:
  /// **'{count, plural, =1{1 favorite is only on this phone} other{{count} favorites are only on this phone}}'**
  String favoritesOnlyOnPhone(int count);

  /// No description provided for @reminderOn.
  ///
  /// In en, this message translates to:
  /// **'Reminder on'**
  String get reminderOn;

  /// Badge shown for upcoming titles
  ///
  /// In en, this message translates to:
  /// **'Coming soon'**
  String get comingSoon;

  /// Relative countdown in days
  ///
  /// In en, this message translates to:
  /// **'{count, plural, =1{in 1 day} other{in {count} days}}'**
  String inDays(int count);

  /// Release date and countdown line
  ///
  /// In en, this message translates to:
  /// **'Releases {date} · {countdown}'**
  String releasesCountdown(String date, String countdown);

  /// Season title with number
  ///
  /// In en, this message translates to:
  /// **'Season {number}'**
  String seasonNumber(int number);

  /// Number of seasons label
  ///
  /// In en, this message translates to:
  /// **'{count, plural, =1{1 Season} other{{count} Seasons}}'**
  String seasonsCount(int count);

  /// Number of episodes label
  ///
  /// In en, this message translates to:
  /// **'{count, plural, =1{1 Episode} other{{count} Episodes}}'**
  String episodesCount(int count);

  /// No description provided for @errorRequestCancelled.
  ///
  /// In en, this message translates to:
  /// **'The request was cancelled. Please try again.'**
  String get errorRequestCancelled;

  /// No description provided for @errorConnectionTimeout.
  ///
  /// In en, this message translates to:
  /// **'Connection timed out. Please try again.'**
  String get errorConnectionTimeout;

  /// No description provided for @errorSendTimeout.
  ///
  /// In en, this message translates to:
  /// **'Request timed out while sending. Please try again.'**
  String get errorSendTimeout;

  /// No description provided for @errorReceiveTimeout.
  ///
  /// In en, this message translates to:
  /// **'Server took too long to respond. Please try again.'**
  String get errorReceiveTimeout;

  /// No description provided for @errorBadCertificate.
  ///
  /// In en, this message translates to:
  /// **'Could not verify secure connection. Please try again.'**
  String get errorBadCertificate;

  /// No description provided for @errorNoInternet.
  ///
  /// In en, this message translates to:
  /// **'No internet connection. Please try again.'**
  String get errorNoInternet;

  /// No description provided for @errorSomethingWentWrong.
  ///
  /// In en, this message translates to:
  /// **'Something went wrong. Please try again.'**
  String get errorSomethingWentWrong;

  /// No description provided for @errorServer.
  ///
  /// In en, this message translates to:
  /// **'Server error. Please try again later.'**
  String get errorServer;

  /// No description provided for @errorContentNotFound.
  ///
  /// In en, this message translates to:
  /// **'Content not found. Please try again.'**
  String get errorContentNotFound;

  /// No description provided for @errorAuthMethodRequired.
  ///
  /// In en, this message translates to:
  /// **'Please use a sign-in method to continue.'**
  String get errorAuthMethodRequired;

  /// No description provided for @errorWeakPassword.
  ///
  /// In en, this message translates to:
  /// **'Password is too weak.'**
  String get errorWeakPassword;

  /// No description provided for @errorEmailInUse.
  ///
  /// In en, this message translates to:
  /// **'An account already exists for that email.'**
  String get errorEmailInUse;

  /// No description provided for @errorUserNotFound.
  ///
  /// In en, this message translates to:
  /// **'No user found for that email.'**
  String get errorUserNotFound;

  /// No description provided for @errorWrongPassword.
  ///
  /// In en, this message translates to:
  /// **'Wrong password provided for that user.'**
  String get errorWrongPassword;

  /// No description provided for @errorAuthFailed.
  ///
  /// In en, this message translates to:
  /// **'Authentication failed. Please try again.'**
  String get errorAuthFailed;

  /// No description provided for @forceUpdateTitle.
  ///
  /// In en, this message translates to:
  /// **'Update to keep discovering.'**
  String get forceUpdateTitle;

  /// No description provided for @forceUpdateBody.
  ///
  /// In en, this message translates to:
  /// **'This version is no longer supported. Update to keep your lists, reminders and favorites in sync.'**
  String get forceUpdateBody;

  /// No description provided for @forceUpdateButton.
  ///
  /// In en, this message translates to:
  /// **'Update now'**
  String get forceUpdateButton;

  /// No description provided for @maintenanceTitle.
  ///
  /// In en, this message translates to:
  /// **'Under maintenance.'**
  String get maintenanceTitle;

  /// No description provided for @maintenanceDefaultBody.
  ///
  /// In en, this message translates to:
  /// **'We are currently undergoing maintenance. Please check back soon.'**
  String get maintenanceDefaultBody;

  /// No description provided for @tryAgain.
  ///
  /// In en, this message translates to:
  /// **'Try again'**
  String get tryAgain;

  /// No description provided for @whatsNewTitle.
  ///
  /// In en, this message translates to:
  /// **'Fresh in Movify'**
  String get whatsNewTitle;

  /// No description provided for @whatsNewNotificationsTitle.
  ///
  /// In en, this message translates to:
  /// **'Notifications inbox'**
  String get whatsNewNotificationsTitle;

  /// No description provided for @whatsNewNotificationsSubtitle.
  ///
  /// In en, this message translates to:
  /// **'Announcements and release alerts in one place, with a live count on the bell.'**
  String get whatsNewNotificationsSubtitle;

  /// No description provided for @whatsNewBarTitle.
  ///
  /// In en, this message translates to:
  /// **'A fresh new look'**
  String get whatsNewBarTitle;

  /// No description provided for @whatsNewBarSubtitle.
  ///
  /// In en, this message translates to:
  /// **'Redesigned screens, smoother navigation, and a cleaner experience throughout.'**
  String get whatsNewBarSubtitle;

  /// No description provided for @whatsNewRemindersTitle.
  ///
  /// In en, this message translates to:
  /// **'Release reminders'**
  String get whatsNewRemindersTitle;

  /// No description provided for @whatsNewRemindersSubtitle.
  ///
  /// In en, this message translates to:
  /// **'Set reminders for upcoming movies and episodes—we\'ll alert you the moment they drop.'**
  String get whatsNewRemindersSubtitle;

  /// No description provided for @whatsNewGotIt.
  ///
  /// In en, this message translates to:
  /// **'Got it'**
  String get whatsNewGotIt;

  /// No description provided for @whatsNewMenuTitle.
  ///
  /// In en, this message translates to:
  /// **'What\'s new'**
  String get whatsNewMenuTitle;

  /// No description provided for @maintenanceOfflineTitle.
  ///
  /// In en, this message translates to:
  /// **'You\'re offline.'**
  String get maintenanceOfflineTitle;

  /// No description provided for @maintenanceOfflineBody.
  ///
  /// In en, this message translates to:
  /// **'Check your connection, then try again. Nothing has been lost.'**
  String get maintenanceOfflineBody;

  /// Label showing the currently selected season in the seasons sheet
  ///
  /// In en, this message translates to:
  /// **'Watching Season {number}'**
  String watchingSeason(int number);

  /// Accessibility label for minimizing the trailer into picture-in-picture
  ///
  /// In en, this message translates to:
  /// **'Minimize trailer'**
  String get minimizeTrailer;

  /// Accessibility label for expanding the mini-player trailer
  ///
  /// In en, this message translates to:
  /// **'Expand trailer'**
  String get expandTrailer;

  /// Accessibility label for the play button on the trailer player
  ///
  /// In en, this message translates to:
  /// **'Play trailer'**
  String get playTrailer;

  /// Accessibility label for the pause button on the trailer player
  ///
  /// In en, this message translates to:
  /// **'Pause trailer'**
  String get pauseTrailer;

  /// Accessibility label for entering fullscreen on the trailer player
  ///
  /// In en, this message translates to:
  /// **'Enter full screen'**
  String get enterFullscreen;

  /// Accessibility label for leaving fullscreen on the trailer player
  ///
  /// In en, this message translates to:
  /// **'Exit full screen'**
  String get exitFullscreen;
}

class _AppLocalizationsDelegate extends LocalizationsDelegate<AppLocalizations> {
  const _AppLocalizationsDelegate();

  @override
  Future<AppLocalizations> load(Locale locale) {
    return SynchronousFuture<AppLocalizations>(lookupAppLocalizations(locale));
  }

  @override
  bool isSupported(Locale locale) => <String>['ar', 'de', 'en', 'es', 'fr', 'tr'].contains(locale.languageCode);

  @override
  bool shouldReload(_AppLocalizationsDelegate old) => false;
}

AppLocalizations lookupAppLocalizations(Locale locale) {


  // Lookup logic when only language code is specified.
  switch (locale.languageCode) {
    case 'ar': return AppLocalizationsAr();
    case 'de': return AppLocalizationsDe();
    case 'en': return AppLocalizationsEn();
    case 'es': return AppLocalizationsEs();
    case 'fr': return AppLocalizationsFr();
    case 'tr': return AppLocalizationsTr();
  }

  throw FlutterError(
    'AppLocalizations.delegate failed to load unsupported locale "$locale". This is likely '
    'an issue with the localizations generation tool. Please file an issue '
    'on GitHub with a reproducible sample app and the gen-l10n configuration '
    'that was used.'
  );
}
