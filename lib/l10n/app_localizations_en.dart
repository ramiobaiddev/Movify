// ignore: unused_import
import 'package:intl/intl.dart' as intl;
import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for English (`en`).
class AppLocalizationsEn extends AppLocalizations {
  AppLocalizationsEn([String locale = 'en']) : super(locale);

  @override
  String welcomeUser(String username) {
    return 'Welcome, $username !';
  }

  @override
  String get authLogin => 'Login';

  @override
  String get authRegister => 'Register';

  @override
  String get authEmail => 'Email';

  @override
  String get authPassword => 'Password';

  @override
  String get authForgotPassword => 'Forgot password?';

  @override
  String get authResetPassword => 'Reset Password';

  @override
  String get authResetPasswordSuccess => 'Password reset successfully';

  @override
  String get authResetPasswordError => 'Failed to reset password';

  @override
  String get authSignInWith => 'Or sign in with';

  @override
  String get authLogout => 'Log out';

  @override
  String get popular => 'POPULAR';

  @override
  String get nowPlaying => 'NOW PLAYING';

  @override
  String get topRated => 'TOP RATED';

  @override
  String get upcoming => 'UPCOMING';

  @override
  String get trending => 'TRENDING';

  @override
  String get search => 'Search';

  @override
  String get searchHint => 'Search for a movie or TV show...';

  @override
  String get searchHistory => 'Search History';

  @override
  String get clearHistory => 'Clear History';

  @override
  String get about => 'About';

  @override
  String get cast => 'Cast';

  @override
  String get similar => 'Similar';

  @override
  String get recommended => 'Recommended';

  @override
  String get reviews => 'Reviews';

  @override
  String get seasons => 'Seasons';

  @override
  String get episodes => 'Episodes';

  @override
  String get network => 'Network';

  @override
  String get productionCompany => 'Production Company';

  @override
  String get movieGenres => 'Movie Genres';

  @override
  String get tvGenres => 'TV Genres';

  @override
  String get all => 'All';

  @override
  String get movies => 'Movies';

  @override
  String get tvShows => 'Series';

  @override
  String get originalTitle => 'Original Title';

  @override
  String get releaseDate => 'Release Date';

  @override
  String get runtime => 'Runtime';

  @override
  String get status => 'Status';

  @override
  String get language => 'Language';

  @override
  String get budget => 'Budget';

  @override
  String get revenue => 'Revenue';

  @override
  String get overview => 'Overview';

  @override
  String get storyLine => 'Storyline';

  @override
  String get noDescriptionAvailable => 'No description available';

  @override
  String get less => 'Less';

  @override
  String get more => 'More';

  @override
  String get geners => 'Geners';

  @override
  String get countries => 'Countries';

  @override
  String get informations => 'Informations';

  @override
  String get trailers => 'Trailers';

  @override
  String get profile => 'Profile';

  @override
  String get theme => 'Theme';

  @override
  String get system => 'System';

  @override
  String get light => 'Light';

  @override
  String get dark => 'Dark';

  @override
  String get favorites => 'Favorites';

  @override
  String get myProfile => 'My Profile';

  @override
  String get noItemsFound => 'No items found';

  @override
  String get retry => 'Retry';

  @override
  String get noInternetConnection => 'No internet connection';

  @override
  String nofavorites(String type) {
    return 'No $type in favorites';
  }

  @override
  String startAddingYourFavorite(String type) {
    return 'Start adding your favorite $type';
  }

  @override
  String get noTrailersAvailable => 'No trailers available';

  @override
  String get noSeasonsAvailable => 'No seasons available';

  @override
  String get noEpisodesAvailable => 'No episodes available';

  @override
  String get noReviewsAvailable => 'No reviews available';

  @override
  String get signInHint => 'Log In To Synchornize Your Favorite Movies And Tv Shows And To Use More Features';

  @override
  String get airingToday => 'Airing today';

  @override
  String get discover => 'Discover';

  @override
  String get genreAction => 'Action';

  @override
  String get genreAdventure => 'Adventure';

  @override
  String get genreAnimation => 'Animation';

  @override
  String get genreComedy => 'Comedy';

  @override
  String get genreCrime => 'Crime';

  @override
  String get genreDocumentary => 'Documentary';

  @override
  String get genreDrama => 'Drama';

  @override
  String get genreFamily => 'Family';

  @override
  String get genreFantasy => 'Fantasy';

  @override
  String get genreHistory => 'History';

  @override
  String get genreHorror => 'Horror';

  @override
  String get genreMusic => 'Music';

  @override
  String get genreMystery => 'Mystery';

  @override
  String get genreRomance => 'Romance';

  @override
  String get genreSciFi => 'Science Fiction';

  @override
  String get genreTvMovie => 'TV Movie';

  @override
  String get genreThriller => 'Thriller';

  @override
  String get genreWar => 'War';

  @override
  String get genreWestern => 'Western';

  @override
  String get genreActionAdventure => 'Action & Adventure';

  @override
  String get genreKids => 'Kids';

  @override
  String get genreNews => 'News';

  @override
  String get genreReality => 'Reality';

  @override
  String get genreSciFiFantasy => 'Sci-Fi & Fantasy';

  @override
  String get genreSoap => 'Soap';

  @override
  String get genreTalk => 'Talk';

  @override
  String get genreWarPolitics => 'War & Politics';

  @override
  String get parts => 'Parts';

  @override
  String get seeAll => 'See All';

  @override
  String get sortBy => 'Sort By';

  @override
  String get sortPopularityDesc => 'Most Popular';

  @override
  String get sortPopularityAsc => 'Least Popular';

  @override
  String get sortRatingDesc => 'Highest Rated';

  @override
  String get sortRatingAsc => 'Lowest Rated';

  @override
  String get sortReleaseDateDesc => 'Newest';

  @override
  String get sortReleaseDateAsc => 'Oldest';

  @override
  String get sortRevenueDesc => 'Highest Revenue';

  @override
  String get sortRevenueAsc => 'Lowest Revenue';

  @override
  String get sortVoteCountDesc => 'Most Voted';

  @override
  String get sortVoteCountAsc => 'Least Voted';

  @override
  String get sortFirstAirDateDesc => 'Newest';

  @override
  String get sortFirstAirDateAsc => 'Oldest';

  @override
  String get sortVoteAverageDesc => 'Highest Rated';

  @override
  String get sortVoteAverageAsc => 'Lowest Rated';

  @override
  String get home => 'Home';

  @override
  String get applyFilters => 'Apply';

  @override
  String get clearFilters => 'Clear';

  @override
  String get collections => 'Collections';

  @override
  String get cartoons => 'Cartoons';

  @override
  String get anime => 'Anime';

  @override
  String get maifa => 'Mafia';

  @override
  String get marvel => 'Marvel';

  @override
  String get year => 'Year';

  @override
  String get rating => 'Rating';

  @override
  String get min => 'min';

  @override
  String get cartoonDescreption => 'Colorful fun, cozy laughs, and pure good vibes';

  @override
  String get mafiaDescreption => 'Power, loyalty, betrayal — the underworld stories.';

  @override
  String get animeDescreption => 'Epic worlds, deep emotions, unforgettable battles.';

  @override
  String get marvelDescreption => 'Heroes, villains, and multiverse madness — all in one place.';

  @override
  String get logoutSuccessfully => 'Logout successfully';

  @override
  String get backOnline => 'Back Online';

  @override
  String durationFormat(int hours, int minutes) {
    return '${hours}h ${minutes}m';
  }

  @override
  String get duration => 'Duration';

  @override
  String noFavoritesContentType(String type) {
    return 'No $type in favorites';
  }

  @override
  String get statusReleased => 'Released';

  @override
  String get statusEnded => 'Ended';

  @override
  String get statusReturningSeries => 'Returning Series';

  @override
  String get statusInProduction => 'In Production';

  @override
  String get statusCanceled => 'Canceled';

  @override
  String get statusUnknown => 'Unknown';

  @override
  String numberFormat(int number) {
    final intl.NumberFormat numberNumberFormat = intl.NumberFormat.currency(
      locale: localeName,
      decimalDigits: 0,
      symbol: '\$'
    );
    final String numberString = numberNumberFormat.format(number);

    return '$numberString';
  }

  @override
  String get onboardingTitle1 => 'Discover Your Next Obsession';

  @override
  String get onboardingDesc1 => 'Find trending movies and must-watch series in seconds.';

  @override
  String get onboardingTitle2 => 'Keep Favorites Close';

  @override
  String get onboardingDesc2 => 'Save movies and shows you love into your personal watchlist.';

  @override
  String get onboardingTitle3 => 'Watch Before You Commit';

  @override
  String get onboardingDesc3 => 'Check trailers, ratings, and reviews before hitting play.';

  @override
  String get onboardingTitle0 => 'Your Next Cinematic Obsession Starts Here';

  @override
  String get loginSuccessfully => 'Login successfully';

  @override
  String get loginFailed => 'Login failed';

  @override
  String get loginTagline => 'Login to keep your favorite list';

  @override
  String get signWithGoogle => 'Sign in with Google';

  @override
  String get noResultsFound => 'No results found';

  @override
  String get somethingWentWrong => 'Something went wrong';

  @override
  String get removeFromFavorites => 'Remove From Favorites';

  @override
  String get share => 'Share';

  @override
  String get unknown => 'Unknown';

  @override
  String get guestStars => 'Guest Stars';

  @override
  String get lastEpisode => 'Last Episode';

  @override
  String get nextEpisode => 'Next Episode';

  @override
  String get firstAirDate => 'First Air Date';

  @override
  String get lastAirDate => 'Last Air Date';

  @override
  String get totalTime => 'Total Time';

  @override
  String get noHistoryFound => 'No History Found';

  @override
  String get noActors => 'No Actors';

  @override
  String get noEpisodes => 'No Episodes';

  @override
  String get noSeasons => 'No Seasons';

  @override
  String get episode => 'Episode';

  @override
  String get pushNotifications => 'Push Notifications';

  @override
  String get getStarted => 'Get Started';

  @override
  String get startExplore => 'Start Explore';

  @override
  String get continueButton => 'Continue';

  @override
  String get deleteAccount => 'Delete Account';

  @override
  String get areYouSureYouWantToDelete => 'Delete Your Account ?';

  @override
  String get thisActionCannotBeUndone => 'Your Favorites Will Be Deleted Permanently';

  @override
  String get loginAgainToContinue => 'Please login again to continue';

  @override
  String get cancel => 'Cancel';

  @override
  String get accountDeleted => 'Account deleted successfully';

  @override
  String get delete => 'Delete';

  @override
  String get privacySettings => 'Privacy Settings';

  @override
  String get byContinue => 'By continuing, you agree to our ';

  @override
  String get terms => 'Terms';

  @override
  String get and => 'And';

  @override
  String get privacyPolicy => 'Privacy Policy';

  @override
  String get lightOut => 'Light Out';

  @override
  String get dim => 'Dim';

  @override
  String get genres => 'Genres';

  @override
  String get discoverSearchHint => 'Search for a movie or series';

  @override
  String get exploreCollections => 'Explore worlds, stories, and franchises.';

  @override
  String get pickAMood => 'Pick a mood';

  @override
  String get moodEscapeReality => 'Escape Reality';

  @override
  String get moodLaughOutLoud => 'Laugh Out Loud';

  @override
  String get moodSolveTheMystery => 'Solve the Mystery';

  @override
  String get moodThoughtProvoking => 'Thought Provoking';

  @override
  String get moodAdrenalineRush => 'Adrenaline Rush';

  @override
  String get moodFamilyTime => 'Family Time';

  @override
  String get collectionCartoons => 'Cartoons';

  @override
  String get collectionMafia => 'Mafia';

  @override
  String get collectionAnime => 'Anime';

  @override
  String get collectionMarvel => 'Marvel';

  @override
  String get collectionCartoonsDescription => 'Colorful fun, cozy laughs, and pure good vibes';

  @override
  String get collectionMafiaDescription => 'Power, loyalty, betrayal: the underworld stories.';

  @override
  String get collectionAnimeDescription => 'Epic worlds, deep emotions, unforgettable battles.';

  @override
  String get collectionMarvelDescription => 'Heroes, villains, and multiverse madness, all in one place.';

  @override
  String get country => 'Country';

  @override
  String get company => 'Company';

  @override
  String get anonymous => 'Anonymous';

  @override
  String get video => 'Video';

  @override
  String get movie => 'Movie';

  @override
  String get series => 'Series';

  @override
  String get sortRecentlyAdded => 'Recently added';

  @override
  String get sortTitleAZ => 'Title A to Z';

  @override
  String get sortHighestRated => 'Highest rated';

  @override
  String get sortNewestRelease => 'Newest release';

  @override
  String get information => 'Information';

  @override
  String get homeForYou => 'For you';

  @override
  String get upcomingMovies => 'Upcoming movies';

  @override
  String get onTheAir => 'On the air';

  @override
  String get inTheatersNow => 'In theaters now';

  @override
  String get allTimeFavorites => 'All-time favorites';

  @override
  String get popularActors => 'Popular actors';

  @override
  String get acting => 'Acting';

  @override
  String get updateDownloadedSuccessfully => 'Update downloaded successfully!';

  @override
  String get restart => 'Restart';

  @override
  String get searchEmptyMessage => 'We couldn\'t find anything matching your search. Try another title or check your spelling.';

  @override
  String get searchHistoryEmptyTitle => 'Find your next favorite';

  @override
  String get searchHistoryEmptyMessage => 'Search movies and series to discover something worth watching.';

  @override
  String get searchAllHint => 'Search movies, series, actors...';

  @override
  String get history => 'History';

  @override
  String get clearAll => 'Clear all';

  @override
  String get clear => 'Clear';

  @override
  String get back => 'Back';

  @override
  String get welcomeTagline => 'Find what to watch and never miss a release';

  @override
  String get welcomeDescription => 'Trending movies and series, plus a reminder on release day.';

  @override
  String get profileAccount => 'Account';

  @override
  String get yourData => 'Your data';

  @override
  String get preferences => 'Preferences';

  @override
  String get supportLegal => 'Support & legal';

  @override
  String get clearRecentHistory => 'Clear recent history';

  @override
  String get notifications => 'Notifications';

  @override
  String get rateMovify => 'Rate Movify';

  @override
  String get sendFeedback => 'Send feedback';

  @override
  String get systemDefault => 'System default';

  @override
  String get guestMode => 'Guest Mode';

  @override
  String get guestSyncDescription => 'Sign in to sync your favorites and data';

  @override
  String get signIn => 'Sign in';

  @override
  String get movieFan => 'Movie Fan';

  @override
  String get clearViewingHistoryTitle => 'Clear viewing history?';

  @override
  String get clearViewingHistoryDescription => 'This removes the titles you recently viewed from this device. Your favorites and search history aren\'t affected.';

  @override
  String get viewingHistoryCleared => 'Viewing history cleared';

  @override
  String get clearViewingHistoryFailed => 'Could not clear viewing history';

  @override
  String get deleteAccountTitle => 'Delete your account?';

  @override
  String get deleteAccountDescription => 'Your account and your synced favorites will be permanently deleted. This can\'t be undone.';

  @override
  String get signOutTitle => 'Sign out of Movify?';

  @override
  String get signOutDescription => 'Your favorites stay saved in your account. Sign back in any time to see them on this or another device.';

  @override
  String get version => 'Version';

  @override
  String get developedBy => 'Developed by';

  @override
  String get legal => 'LEGAL';

  @override
  String get credits => 'CREDITS';

  @override
  String get tmdbAttribution => 'This product uses the TMDB API but is not endorsed or certified by TMDB.';

  @override
  String get darkMode => 'Dark mode';

  @override
  String get lightMode => 'Light mode';

  @override
  String get appearance => 'Appearance';

  @override
  String get comingUpForYou => 'Coming Up for You';

  @override
  String get notificationSettings => 'Notification settings';

  @override
  String get reminderRemoved => 'Reminder removed';

  @override
  String get undo => 'Undo';

  @override
  String get announcements => 'Announcements';

  @override
  String get releases => 'Releases';

  @override
  String get announcementsDescription => 'New features and important news. A few per month at most.';

  @override
  String get reminders => 'Reminders';

  @override
  String get remindersDescription => 'Releases you asked to be reminded about.';

  @override
  String get favoritedTitles => 'Favorited titles';

  @override
  String get favoritesDescription => 'Upcoming movies and new episodes in your favorites.';

  @override
  String get noRemindersYet => 'No reminders yet';

  @override
  String get noRemindersDescription => 'Tap Remind me on an upcoming movie or episode and it will show up here.';

  @override
  String get couldNotLoadAnnouncements => 'Could not load announcements';

  @override
  String get noAnnouncementsYet => 'No announcements yet';

  @override
  String get noReleasesYet => 'No releases yet';

  @override
  String get today => 'Today';

  @override
  String get tomorrow => 'Tomorrow';

  @override
  String get thisWeek => 'This week';

  @override
  String get later => 'Later';

  @override
  String get alreadyOut => 'Already out';

  @override
  String get notificationsOff => 'Notifications are off';

  @override
  String get turnOn => 'Turn on';

  @override
  String get notificationsBlocked => 'Notifications are blocked';

  @override
  String get dismiss => 'Dismiss';

  @override
  String get notificationsBlockedDescription => 'Reminders can\'t reach you until you allow them in phone settings.';

  @override
  String get openPhoneSettings => 'Open phone settings';

  @override
  String get getRemindedWhenReleased => 'Get reminded when it\'s out';

  @override
  String get notificationPermissionDescription => 'Turn on notifications so we can tell you when the next episode or an upcoming movie is released. Nothing else.';

  @override
  String get openSettings => 'Open settings';

  @override
  String get allowNotifications => 'Allow notifications';

  @override
  String get notNow => 'Not now';

  @override
  String get at => 'At';

  @override
  String get reminderTimeDescription => 'Time of day for all reminders.';

  @override
  String get remindMe => 'Remind me';

  @override
  String get reminderTimingDescription => 'When to notify before a release.';

  @override
  String get onTheDay => 'On the day';

  @override
  String get oneDayBefore => '1 day before';

  @override
  String get notificationsAreOff => 'Notifications are off';

  @override
  String get remindersAreOff => 'Reminders are off';

  @override
  String notifyOnDateAtTime(String date, String time) {
    return 'We\'ll notify you on $date at $time';
  }

  @override
  String reminderTimePassed(String time) {
    return 'Reminder time passed ($time)';
  }

  @override
  String get change => 'Change';

  @override
  String outOnDate(String date) {
    return 'Out $date';
  }

  @override
  String get outToday => 'Out today';

  @override
  String get movieType => 'Movie';

  @override
  String get seriesType => 'Series';

  @override
  String episodeType(String season, String episode) {
    return 'Series · Episode S$season E$episode';
  }

  @override
  String get following => 'Following';

  @override
  String nextEpisodeLabel(String season, String episode) {
    return 'Next: S$season E$episode';
  }

  @override
  String get signInBenefitTitle => 'Keep your favorites safe';

  @override
  String get signInBenefitDescription => 'Sign in to back up your movies and series and use them on all your devices.';

  @override
  String get signInBenefitBackup => 'Back up your favorites';

  @override
  String get signInBenefitDevices => 'Use them on every device';

  @override
  String get signInBenefitReminders => 'Your reminders stay on this phone';

  @override
  String get noKeywordsFound => 'No keywords found';

  @override
  String get noKeywordsMessage => 'Try searching for generic topics like \"space\", \"zombie\", or \"heist\".';

  @override
  String get noPeopleFound => 'No people found';

  @override
  String get noPeopleMessage => 'Try checking your spelling for the actor or director name.';

  @override
  String get recentlyViewed => 'Recently viewed';

  @override
  String get nothingViewedYet => 'Nothing viewed yet';

  @override
  String get nothingViewedDescription => 'Movies and shows you open will show up here.';

  @override
  String get view => 'View';

  @override
  String get signInToBackThemUp => 'Sign in to back them up';

  @override
  String get originalLanguage => 'Original Language';

  @override
  String get popularity => 'Popularity';

  @override
  String get totalRuntime => 'Total runtime';

  @override
  String get castAndCrew => 'Cast & crew';

  @override
  String get episodeNotAvailable => 'Episode not available';

  @override
  String get playTrailer => 'Play trailer';

  @override
  String get close => 'Close';

  @override
  String get lastAired => 'Last aired';

  @override
  String lastAiredEpisode(String code, String name) {
    return 'Last aired: $code $name';
  }

  @override
  String get allEpisodes => 'All episodes';

  @override
  String get showAllEpisodes => 'Show all episodes';

  @override
  String episodeNumber(int number) {
    return 'Episode $number';
  }

  @override
  String get oldest => 'Oldest';

  @override
  String get newest => 'Newest';

  @override
  String get savedOnPhone => 'Saved on phone';

  @override
  String get synced => 'Synced';

  @override
  String get mediaType => 'Type';

  @override
  String get studios => 'Studios';

  @override
  String get networks => 'Networks';

  @override
  String get selected => 'Selected';

  @override
  String get moviesAndSeries => 'Movies & series';

  @override
  String get people => 'People';

  @override
  String get keywords => 'Keywords';

  @override
  String get reset => 'Reset';

  @override
  String get favoritesEmptyTitle => 'Your collection starts here';

  @override
  String get favoritesEmptyDescription => 'Save the movies and series you love, and find them all in one place';

  @override
  String get browseMovies => 'Browse movies';

  @override
  String get browseSeries => 'Browse series';

  @override
  String get sortAscending => 'Lowest to Highest (Ascending)';

  @override
  String get sortDescending => 'Highest to Lowest (Descending)';

  @override
  String get sortByPopularity => 'Sort by popularity';

  @override
  String get sortByUserRating => 'Sort by user rating';

  @override
  String get oldestFirst => 'Oldest First';

  @override
  String get newestFirst => 'Newest First';

  @override
  String get sortByReleaseDate => 'Sort by release date';

  @override
  String get lowestBoxOfficeFirst => 'Lowest Box Office First (↑)';

  @override
  String get highestBoxOfficeFirst => 'Highest Box Office First (↓)';

  @override
  String get sortByBoxOffice => 'Sort by box office gross';

  @override
  String favoritesOnlyOnPhone(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count favorites are only on this phone',
      one: '1 favorite is only on this phone',
    );
    return '$_temp0';
  }

  @override
  String get reminderOn => 'Reminder on';

  @override
  String get comingSoon => 'Coming soon';

  @override
  String inDays(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'in $count days',
      one: 'in 1 day',
    );
    return '$_temp0';
  }

  @override
  String releasesCountdown(String date, String countdown) {
    return 'Releases $date · $countdown';
  }

  @override
  String seasonNumber(int number) {
    return 'Season $number';
  }

  @override
  String seasonsCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count Seasons',
      one: '1 Season',
    );
    return '$_temp0';
  }

  @override
  String episodesCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count Episodes',
      one: '1 Episode',
    );
    return '$_temp0';
  }

  @override
  String get errorRequestCancelled => 'The request was cancelled. Please try again.';

  @override
  String get errorConnectionTimeout => 'Connection timed out. Please try again.';

  @override
  String get errorSendTimeout => 'Request timed out while sending. Please try again.';

  @override
  String get errorReceiveTimeout => 'Server took too long to respond. Please try again.';

  @override
  String get errorBadCertificate => 'Could not verify secure connection. Please try again.';

  @override
  String get errorNoInternet => 'No internet connection. Please try again.';

  @override
  String get errorSomethingWentWrong => 'Something went wrong. Please try again.';

  @override
  String get errorServer => 'Server error. Please try again later.';

  @override
  String get errorContentNotFound => 'Content not found. Please try again.';

  @override
  String get errorAuthMethodRequired => 'Please use a sign-in method to continue.';

  @override
  String get errorWeakPassword => 'Password is too weak.';

  @override
  String get errorEmailInUse => 'An account already exists for that email.';

  @override
  String get errorUserNotFound => 'No user found for that email.';

  @override
  String get errorWrongPassword => 'Wrong password provided for that user.';

  @override
  String get errorAuthFailed => 'Authentication failed. Please try again.';

  @override
  String get forceUpdateTitle => 'Update to keep discovering.';

  @override
  String get forceUpdateBody => 'This version is no longer supported. Update to keep your lists, reminders and favorites in sync.';

  @override
  String get forceUpdateButton => 'Update now';

  @override
  String get maintenanceTitle => 'Under maintenance.';

  @override
  String get maintenanceDefaultBody => 'We are currently undergoing maintenance. Please check back soon.';

  @override
  String get tryAgain => 'Try again';

  @override
  String get whatsNewTitle => 'Fresh in Movify';

  @override
  String get whatsNewNotificationsTitle => 'Notifications inbox';

  @override
  String get whatsNewNotificationsSubtitle => 'Announcements and release alerts in one place, with a live count on the bell.';

  @override
  String get whatsNewBarTitle => 'A fresh new look';

  @override
  String get whatsNewBarSubtitle => 'Redesigned screens, smoother navigation, and a cleaner experience throughout.';

  @override
  String get whatsNewRemindersTitle => 'Release reminders';

  @override
  String get whatsNewRemindersSubtitle => 'Set reminders for upcoming movies and episodes—we\'ll alert you the moment they drop.';

  @override
  String get whatsNewGotIt => 'Got it';

  @override
  String get whatsNewMenuTitle => 'What\'s new';

  @override
  String get maintenanceOfflineTitle => 'You\'re offline.';

  @override
  String get maintenanceOfflineBody => 'Check your connection, then try again. Nothing has been lost.';

  @override
  String watchingSeason(int number) {
    return 'Watching Season $number';
  }

  @override
  String get minimizeTrailer => 'Minimize trailer';

  @override
  String get expandTrailer => 'Expand trailer';

  @override
  String get playTrailer => 'Play trailer';

  @override
  String get pauseTrailer => 'Pause trailer';

  @override
  String get enterFullscreen => 'Enter full screen';

  @override
  String get exitFullscreen => 'Exit full screen';
}
