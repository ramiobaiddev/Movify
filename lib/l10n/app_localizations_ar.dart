// ignore: unused_import
import 'package:intl/intl.dart' as intl;
import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for Arabic (`ar`).
class AppLocalizationsAr extends AppLocalizations {
  AppLocalizationsAr([String locale = 'ar']) : super(locale);

  @override
  String welcomeUser(String username) {
    return 'مرحباً، $username !';
  }

  @override
  String get authLogin => 'تسجيل الدخول';

  @override
  String get authRegister => 'إنشاء حساب';

  @override
  String get authEmail => 'البريد الإلكتروني';

  @override
  String get authPassword => 'كلمة المرور';

  @override
  String get authForgotPassword => 'هل نسيت كلمة المرور؟';

  @override
  String get authResetPassword => 'إعادة تعيين كلمة المرور';

  @override
  String get authResetPasswordSuccess => 'تمت إعادة تعيين كلمة المرور بنجاح';

  @override
  String get authResetPasswordError => 'فشل في إعادة تعيين كلمة المرور';

  @override
  String get authSignInWith => 'أو تسجيل الدخول بواسطة';

  @override
  String get authLogout => 'تسجيل الخروج';

  @override
  String get popular => 'الأكثر شهرة';

  @override
  String get nowPlaying => 'قيد العرض';

  @override
  String get topRated => 'الأعلى تقييماً';

  @override
  String get upcoming => 'قريباً';

  @override
  String get trending => 'الشائع';

  @override
  String get search => 'بحث';

  @override
  String get searchHint => 'ابحث عن فيلم أو مسلسل...';

  @override
  String get searchHistory => 'سجل البحث';

  @override
  String get clearHistory => 'مسح السجل';

  @override
  String get about => 'حول';

  @override
  String get cast => 'طاقم التمثيل';

  @override
  String get similar => 'مماثل';

  @override
  String get recommended => 'موصى به';

  @override
  String get reviews => 'المراجعات';

  @override
  String get seasons => 'المواسم';

  @override
  String get episodes => 'الحلقات';

  @override
  String get network => 'الشبكة';

  @override
  String get productionCompany => 'شركة الإنتاج';

  @override
  String get movieGenres => 'أنواع الأفلام';

  @override
  String get tvGenres => 'أنواع المسلسلات';

  @override
  String get all => 'الكل';

  @override
  String get movies => 'الأفلام';

  @override
  String get tvShows => 'المسلسلات';

  @override
  String get originalTitle => 'العنوان الأصلي';

  @override
  String get releaseDate => 'تاريخ الإصدار';

  @override
  String get runtime => 'المدة الزمنية';

  @override
  String get status => 'الحالة';

  @override
  String get language => 'اللغة';

  @override
  String get budget => 'الميزانية';

  @override
  String get revenue => 'الإيرادات';

  @override
  String get overview => 'الوصف';

  @override
  String get storyLine => 'القصة';

  @override
  String get noDescriptionAvailable => 'لا يوجد وصف متاح';

  @override
  String get less => 'أقل';

  @override
  String get more => 'أكثر';

  @override
  String get geners => 'الفئات';

  @override
  String get countries => 'الدول المنتجة';

  @override
  String get informations => 'المعلومات';

  @override
  String get trailers => 'المقاطع الترويجية';

  @override
  String get profile => 'الحساب';

  @override
  String get theme => 'السمة';

  @override
  String get system => 'النظام';

  @override
  String get light => 'الوضع النهاري';

  @override
  String get dark => 'الوضع الليلي';

  @override
  String get favorites => 'المفضلة';

  @override
  String get myProfile => 'حسابي';

  @override
  String get noItemsFound => 'لا يوجد عناصر متاحة';

  @override
  String get retry => 'إعادة المحاولة';

  @override
  String get noInternetConnection => 'لا يوجد اتصال بالإنترنت';

  @override
  String nofavorites(String type) {
    return 'لا يوجد $type في المفضلة';
  }

  @override
  String startAddingYourFavorite(String type) {
    return 'ابدأ بإضافة $type المفضلة';
  }

  @override
  String get noTrailersAvailable => 'لا يوجد مقاطع ترويجية متاحة';

  @override
  String get noSeasonsAvailable => 'لا يوجد مواسم متاحة';

  @override
  String get noEpisodesAvailable => 'لا يوجد حلقات متاحة';

  @override
  String get noReviewsAvailable => 'لا يوجد مراجعات متاحة';

  @override
  String get signInHint => 'سجل الدخول لمزامنة المفضلة والمسلسلات والاستخدام المزيد من الميزات';

  @override
  String get airingToday => 'يعرض اليوم';

  @override
  String get discover => 'اكتشف';

  @override
  String get genreAction => 'حركة';

  @override
  String get genreAdventure => 'مغامرة';

  @override
  String get genreAnimation => 'رسوم متحركة';

  @override
  String get genreComedy => 'كوميديا';

  @override
  String get genreCrime => 'جريمة';

  @override
  String get genreDocumentary => 'وثائقي';

  @override
  String get genreDrama => 'دراما';

  @override
  String get genreFamily => 'عائلي';

  @override
  String get genreFantasy => 'خيالي';

  @override
  String get genreHistory => 'تاريخي';

  @override
  String get genreHorror => 'رعب';

  @override
  String get genreMusic => 'موسيقي';

  @override
  String get genreMystery => 'غموض';

  @override
  String get genreRomance => 'رومانسي';

  @override
  String get genreSciFi => 'خيال علمي';

  @override
  String get genreTvMovie => 'فيلم تلفزيوني';

  @override
  String get genreThriller => 'اثارة';

  @override
  String get genreWar => 'حربي';

  @override
  String get genreWestern => 'غربي';

  @override
  String get genreActionAdventure => 'اكشن و مغامرة';

  @override
  String get genreKids => 'أطفال';

  @override
  String get genreNews => 'أخبار';

  @override
  String get genreReality => 'واقعي';

  @override
  String get genreSciFiFantasy => 'خيال علمي و فانتازيا';

  @override
  String get genreSoap => 'سوب';

  @override
  String get genreTalk => 'حوار';

  @override
  String get genreWarPolitics => 'حرب و سياسة';

  @override
  String get parts => 'الأجزاء';

  @override
  String get seeAll => 'عرض الكل';

  @override
  String get sortBy => 'ترتيب حسب';

  @override
  String get sortPopularityDesc => 'الأكثر شهرة';

  @override
  String get sortPopularityAsc => 'الأقل شهرة';

  @override
  String get sortRatingDesc => 'الأعلى تقييماً';

  @override
  String get sortRatingAsc => 'الأقل تقييماً';

  @override
  String get sortReleaseDateDesc => 'الأحدث';

  @override
  String get sortReleaseDateAsc => 'الأقدم';

  @override
  String get sortRevenueDesc => 'الأعلى إيراداً';

  @override
  String get sortRevenueAsc => 'الأقل إيراداً';

  @override
  String get sortVoteCountDesc => 'الأكثر تصويتاً';

  @override
  String get sortVoteCountAsc => 'الأقل تصويتاً';

  @override
  String get sortFirstAirDateDesc => 'الأحدث';

  @override
  String get sortFirstAirDateAsc => 'الأقدم';

  @override
  String get sortVoteAverageDesc => 'الأعلى تقييماً';

  @override
  String get sortVoteAverageAsc => 'الأقل تقييماً';

  @override
  String get home => 'الرئيسية';

  @override
  String get applyFilters => 'تطبيق';

  @override
  String get clearFilters => 'مسح';

  @override
  String get collections => 'المجموعات';

  @override
  String get cartoons => 'رسوم متحركة';

  @override
  String get anime => 'أنمي';

  @override
  String get maifa => 'مافيا';

  @override
  String get marvel => 'مارفل';

  @override
  String get year => 'سنة';

  @override
  String get rating => 'تقييم';

  @override
  String get min => 'دقيقة';

  @override
  String get cartoonDescreption => 'مرح ملون وضحكات مريحة وأجواء مبهجة';

  @override
  String get mafiaDescreption => 'قوة وولاء وخيانة - قصص العالم السفلي.';

  @override
  String get animeDescreption => 'عوالم ملحمية ومشاعر عميقة ومعارك لا تُنسى.';

  @override
  String get marvelDescreption => 'أبطال وأشرار وجنون الأكوان المتعددة - كل شيء في مكان واحد.';

  @override
  String get logoutSuccessfully => 'تم تسجيل الخروج بنجاح';

  @override
  String get backOnline => 'متصل بالإنترنت';

  @override
  String durationFormat(int hours, int minutes) {
    return '$hoursس $minutesد';
  }

  @override
  String get duration => 'المدة';

  @override
  String noFavoritesContentType(String type) {
    return 'لا يوجد في المفضلة $type';
  }

  @override
  String get statusReleased => 'تم الاصدار';

  @override
  String get statusEnded => 'تم الانتهاء';

  @override
  String get statusReturningSeries => 'يعرض حاليا';

  @override
  String get statusInProduction => 'قيد الانتاج';

  @override
  String get statusCanceled => 'تم الالغاء';

  @override
  String get statusUnknown => 'غير معروف';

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
  String get onboardingTitle1 => 'اكتشف هوسك القادم';

  @override
  String get onboardingDesc1 => 'اكتشف الأفلام الرائجة والمسلسلات التي تستحق المشاهدة في ثوانٍ.';

  @override
  String get onboardingTitle2 => 'احتفظ بمفضلاتك قريبًا';

  @override
  String get onboardingDesc2 => 'احفظ الأفلام والمسلسلات التي تحبها في قائمة المشاهدة الخاصة بك.';

  @override
  String get onboardingTitle3 => 'شاهد قبل أن تقرر';

  @override
  String get onboardingDesc3 => 'تحقق من الإعلانات الترويجية والتقييمات والمراجعات قبل البدء بالمشاهدة.';

  @override
  String get onboardingTitle0 => 'هوسك السينمائي القادم يبدأ من هنا';

  @override
  String get loginSuccessfully => 'تم تسجيل الدخول بنجاح';

  @override
  String get loginFailed => 'فشل تسجيل الدخول';

  @override
  String get loginTagline => 'سجل دخولك للحفاظ على قائمتك المفضلة';

  @override
  String get signWithGoogle => 'تسجيل الدخول باستخدام جوجل';

  @override
  String get noResultsFound => 'لا يوجد نتائج';

  @override
  String get somethingWentWrong => 'حدث خطأ ما';

  @override
  String get removeFromFavorites => 'إزالة من المفضلة';

  @override
  String get share => 'مشاركة';

  @override
  String get unknown => 'غير معروف';

  @override
  String get guestStars => 'ضيوف';

  @override
  String get lastEpisode => 'اخر حلقة';

  @override
  String get nextEpisode => 'الحلقة القادمة';

  @override
  String get firstAirDate => 'اول حلقة';

  @override
  String get lastAirDate => 'اخر حلقة';

  @override
  String get totalTime => 'الوقت الاجمالي';

  @override
  String get noHistoryFound => 'لا يوجد سجل';

  @override
  String get noActors => 'لا يوجد ممثلين';

  @override
  String get noEpisodes => 'لا يوجد حلقات';

  @override
  String get noSeasons => 'لا يوجد مواسم';

  @override
  String get episode => 'الحلقة';

  @override
  String get pushNotifications => 'تفعيل الاشعارات';

  @override
  String get getStarted => 'ابدأ';

  @override
  String get startExplore => 'ابدأ الاستكشاف';

  @override
  String get continueButton => 'التالي';

  @override
  String get deleteAccount => 'حذف الحساب';

  @override
  String get areYouSureYouWantToDelete => 'حذف الحساب ؟';

  @override
  String get thisActionCannotBeUndone => 'سوف يتم فقد كل مفضلاتك';

  @override
  String get loginAgainToContinue => 'يرجى تسجيل الدخول مرة أخرى لمتابعة العملية';

  @override
  String get cancel => 'إلغاء';

  @override
  String get accountDeleted => 'تم حذف الحساب بنجاح';

  @override
  String get delete => 'حذف';

  @override
  String get privacySettings => 'إعدادات الخصوصية';

  @override
  String get byContinue => 'بالاستمرار، أنت توافق على ';

  @override
  String get terms => 'الشروط';

  @override
  String get and => 'و';

  @override
  String get privacyPolicy => 'سياسة الخصوصية';

  @override
  String get lightOut => 'تفتيح';

  @override
  String get dim => 'تعتيم';

  @override
  String get genres => 'الأنواع';

  @override
  String get discoverSearchHint => 'ابحث عن فيلم أو مسلسل';

  @override
  String get exploreCollections => 'استكشف عوالم وحكايات وسلاسل مميزة.';

  @override
  String get pickAMood => 'اختر مزاجك';

  @override
  String get moodEscapeReality => 'اهرب من الواقع';

  @override
  String get moodLaughOutLoud => 'اضحك من قلبك';

  @override
  String get moodSolveTheMystery => 'حل اللغز';

  @override
  String get moodThoughtProvoking => 'أعمال تثير التفكير';

  @override
  String get moodAdrenalineRush => 'جرعة أدرينالين';

  @override
  String get moodFamilyTime => 'وقت العائلة';

  @override
  String get collectionCartoons => 'رسوم متحركة';

  @override
  String get collectionMafia => 'المافيا';

  @override
  String get collectionAnime => 'أنمي';

  @override
  String get collectionMarvel => 'مارفل';

  @override
  String get collectionCartoonsDescription => 'مرح ملوّن وضحكات دافئة وأجواء مبهجة';

  @override
  String get collectionMafiaDescription => 'القوة والولاء والخيانة: حكايات العالم السفلي.';

  @override
  String get collectionAnimeDescription => 'عوالم ملحمية ومشاعر عميقة ومعارك لا تُنسى.';

  @override
  String get collectionMarvelDescription => 'أبطال وأشرار وفوضى الأكوان المتعددة في مكان واحد.';

  @override
  String get country => 'الدولة';

  @override
  String get company => 'الشركة';

  @override
  String get anonymous => 'مجهول';

  @override
  String get video => 'فيديوهات';

  @override
  String get movie => 'فيلم';

  @override
  String get series => 'مسلسلات';

  @override
  String get sortRecentlyAdded => 'أُضيفت مؤخرًا';

  @override
  String get sortTitleAZ => 'ترتيب من ا الى ي';

  @override
  String get sortHighestRated => 'الأعلى تقييمًا';

  @override
  String get sortNewestRelease => 'أحدث إصدار';

  @override
  String get information => 'المعلومات';

  @override
  String get homeForYou => 'لك';

  @override
  String get upcomingMovies => 'الأفلام القادمة';

  @override
  String get onTheAir => 'يعرض حاليًا';

  @override
  String get inTheatersNow => 'في دور العرض الآن';

  @override
  String get allTimeFavorites => 'المفضلة على مرّ الزمن';

  @override
  String get popularActors => 'ممثلون مشهورون';

  @override
  String get acting => 'تمثيل';

  @override
  String get updateDownloadedSuccessfully => 'تم تنزيل التحديث بنجاح!';

  @override
  String get restart => 'إعادة التشغيل';

  @override
  String get searchEmptyMessage => 'لم نعثر على نتائج تطابق بحثك. جرّب عنوانًا آخر أو تحقق من الإملاء.';

  @override
  String get searchHistoryEmptyTitle => 'اكتشف عملك المفضل القادم';

  @override
  String get searchHistoryEmptyMessage => 'ابحث عن الأفلام والمسلسلات لاكتشاف ما يستحق المشاهدة.';

  @override
  String get searchAllHint => 'ابحث عن أفلام ومسلسلات وممثلين...';

  @override
  String get history => 'السجل';

  @override
  String get clearAll => 'مسح الكل';

  @override
  String get clear => 'مسح';

  @override
  String get back => 'رجوع';

  @override
  String get welcomeTagline => 'اعثر على ما تشاهده ولا تفوّت أي إصدار';

  @override
  String get welcomeDescription => 'أفلام ومسلسلات رائجة، مع تذكير في يوم الإصدار.';

  @override
  String get profileAccount => 'الحساب';

  @override
  String get yourData => 'بياناتك';

  @override
  String get preferences => 'التفضيلات';

  @override
  String get supportLegal => 'الدعم والشؤون القانونية';

  @override
  String get clearRecentHistory => 'مسح سجل المشاهدة';

  @override
  String get notifications => 'الإشعارات';

  @override
  String get rateMovify => 'قيّم Movify';

  @override
  String get sendFeedback => 'إرسال ملاحظات';

  @override
  String get systemDefault => 'إعدادات النظام الافتراضية';

  @override
  String get guestMode => 'وضع الزائر';

  @override
  String get guestSyncDescription => 'سجّل الدخول لمزامنة المفضلة والبيانات';

  @override
  String get signIn => 'تسجيل الدخول';

  @override
  String get movieFan => 'محب للأفلام';

  @override
  String get clearViewingHistoryTitle => 'هل تريد مسح سجل المشاهدة؟';

  @override
  String get clearViewingHistoryDescription => 'سيؤدي هذا إلى إزالة العناوين التي شاهدتها مؤخرًا من هذا الجهاز. لن تتأثر المفضلة أو سجل البحث.';

  @override
  String get viewingHistoryCleared => 'تم مسح سجل المشاهدة';

  @override
  String get clearViewingHistoryFailed => 'تعذّر مسح سجل المشاهدة';

  @override
  String get deleteAccountTitle => 'هل تريد حذف حسابك؟';

  @override
  String get deleteAccountDescription => 'سيتم حذف حسابك ومفضلاتك المتزامنة نهائيًا. لا يمكن التراجع عن هذا الإجراء.';

  @override
  String get signOutTitle => 'هل تريد تسجيل الخروج من Movify؟';

  @override
  String get signOutDescription => 'ستظل مفضلاتك محفوظة في حسابك. يمكنك تسجيل الدخول مجددًا في أي وقت لعرضها على هذا الجهاز أو جهاز آخر.';

  @override
  String get version => 'الإصدار';

  @override
  String get developedBy => 'تم التطوير بواسطة';

  @override
  String get legal => 'الشؤون القانونية';

  @override
  String get credits => 'اعتمادات';

  @override
  String get tmdbAttribution => 'يستخدم هذا المنتج واجهة TMDB البرمجية، لكنه غير معتمد أو مصدّق من TMDB.';

  @override
  String get darkMode => 'الوضع الداكن';

  @override
  String get lightMode => 'الوضع الفاتح';

  @override
  String get appearance => 'المظهر';

  @override
  String get comingUpForYou => 'تذكيراتك القادمة';

  @override
  String get notificationSettings => 'إعدادات الإشعارات';

  @override
  String get reminderRemoved => 'تمت إزالة التذكير';

  @override
  String get undo => 'تراجع';

  @override
  String get announcements => 'الإعلانات';

  @override
  String get releases => 'الإصدارات';

  @override
  String get announcementsDescription => 'ميزات جديدة وأخبار مهمة. بضع مرات شهريًا على الأكثر.';

  @override
  String get reminders => 'التذكيرات';

  @override
  String get remindersDescription => 'الإصدارات التي طلبت تذكيرك بها.';

  @override
  String get favoritedTitles => 'العناوين المفضلة';

  @override
  String get favoritesDescription => 'الأفلام القادمة والحلقات الجديدة ضمن مفضلاتك.';

  @override
  String get noRemindersYet => 'لا توجد تذكيرات بعد';

  @override
  String get noRemindersDescription => 'اضغط على «ذكّرني» في فيلم أو حلقة قادمة وستظهر هنا.';

  @override
  String get couldNotLoadAnnouncements => 'تعذّر تحميل الإعلانات';

  @override
  String get noAnnouncementsYet => 'لا توجد إعلانات بعد';

  @override
  String get noReleasesYet => 'لا توجد إصدارات بعد';

  @override
  String get today => 'اليوم';

  @override
  String get tomorrow => 'غدًا';

  @override
  String get thisWeek => 'هذا الأسبوع';

  @override
  String get later => 'لاحقًا';

  @override
  String get alreadyOut => 'تم اطلاقه';

  @override
  String get notificationsOff => 'الإشعارات متوقفة';

  @override
  String get turnOn => 'تشغيل';

  @override
  String get notificationsBlocked => 'تم حظر الإشعارات';

  @override
  String get dismiss => 'إغلاق';

  @override
  String get notificationsBlockedDescription => 'لن تصلك التذكيرات حتى تسمح بالإشعارات من إعدادات الهاتف.';

  @override
  String get openPhoneSettings => 'فتح إعدادات الهاتف';

  @override
  String get getRemindedWhenReleased => 'ذكّرني عند صدوره';

  @override
  String get notificationPermissionDescription => 'فعّل الإشعارات لنخبرك بصدور الحلقة التالية أو الفيلم القادم فقط.';

  @override
  String get openSettings => 'فتح الإعدادات';

  @override
  String get allowNotifications => 'السماح بالإشعارات';

  @override
  String get notNow => 'ليس الآن';

  @override
  String get at => 'في';

  @override
  String get reminderTimeDescription => 'وقت إرسال جميع التذكيرات.';

  @override
  String get remindMe => 'ذكّرني';

  @override
  String get reminderTimingDescription => 'متى يتم الإشعار قبل الإصدار.';

  @override
  String get onTheDay => 'في يوم الإصدار';

  @override
  String get oneDayBefore => 'قبل يوم واحد';

  @override
  String get notificationsAreOff => 'الإشعارات متوقفة';

  @override
  String get remindersAreOff => 'التذكيرات متوقفة';

  @override
  String notifyOnDateAtTime(String date, String time) {
    return 'سنرسل إليك إشعارًا في $date الساعة $time';
  }

  @override
  String reminderTimePassed(String time) {
    return 'مرّ وقت التذكير ($time)';
  }

  @override
  String get change => 'تغيير';

  @override
  String outOnDate(String date) {
    return 'صدر في $date';
  }

  @override
  String get outToday => 'صدر اليوم';

  @override
  String get movieType => 'فيلم';

  @override
  String get seriesType => 'مسلسل';

  @override
  String episodeType(String season, String episode) {
    return 'مسلسل · الحلقة م$season ح$episode';
  }

  @override
  String get following => 'تتابعه';

  @override
  String nextEpisodeLabel(String season, String episode) {
    return 'التالي: م$season ح$episode';
  }

  @override
  String get signInBenefitTitle => 'احفظ مفضلاتك بأمان';

  @override
  String get signInBenefitDescription => 'سجّل الدخول لنسخ أفلامك ومسلسلاتك احتياطيًا واستخدامها على جميع أجهزتك.';

  @override
  String get signInBenefitBackup => 'انسخ مفضلاتك احتياطيًا';

  @override
  String get signInBenefitDevices => 'استخدمها على كل جهاز';

  @override
  String get signInBenefitReminders => 'تبقى تذكيراتك على هذا الهاتف';

  @override
  String get noKeywordsFound => 'لم يتم العثور على كلمات مفتاحية';

  @override
  String get noKeywordsMessage => 'جرّب البحث عن مواضيع عامة مثل \"space\" أو \"zombie\" أو \"heist\".';

  @override
  String get noPeopleFound => 'لم يتم العثور على أشخاص';

  @override
  String get noPeopleMessage => 'تحقق من تهجئة اسم الممثل أو المخرج.';

  @override
  String get recentlyViewed => 'تمت مشاهدتها مؤخرًا';

  @override
  String get nothingViewedYet => 'لم تشاهد شيئًا بعد';

  @override
  String get nothingViewedDescription => 'الأفلام والمسلسلات التي تفتحها ستظهر هنا.';

  @override
  String get view => 'عرض';

  @override
  String get signInToBackThemUp => 'سجّل الدخول لنسخها احتياطيًا';

  @override
  String get originalLanguage => 'اللغة الأصلية';

  @override
  String get popularity => 'الشعبية';

  @override
  String get totalRuntime => 'إجمالي مدة التشغيل';

  @override
  String get castAndCrew => 'طاقم التمثيل والعمل';

  @override
  String get episodeNotAvailable => 'الحلقة غير متوفرة';

  @override
  String get playTrailer => 'تشغيل الإعلان';

  @override
  String get close => 'إغلاق';

  @override
  String get lastAired => 'آخر عرض';

  @override
  String lastAiredEpisode(String code, String name) {
    return 'آخر عرض: $code $name';
  }

  @override
  String get allEpisodes => 'كل الحلقات';

  @override
  String get showAllEpisodes => 'عرض كل الحلقات';

  @override
  String episodeNumber(int number) {
    return 'الحلقة $number';
  }

  @override
  String get oldest => 'الأقدم';

  @override
  String get newest => 'الأحدث';

  @override
  String get savedOnPhone => 'محفوظ على الهاتف';

  @override
  String get synced => 'تمت المزامنة';

  @override
  String get mediaType => 'النوع';

  @override
  String get studios => 'الاستوديوهات';

  @override
  String get networks => 'الشبكات';

  @override
  String get selected => 'محدد';

  @override
  String get moviesAndSeries => 'أفلام ومسلسلات';

  @override
  String get people => 'الأشخاص';

  @override
  String get keywords => 'كلمات مفتاحية';

  @override
  String get reset => 'اعادة تعيين';

  @override
  String get favoritesEmptyTitle => 'مجموعتك تبدأ من هنا';

  @override
  String get favoritesEmptyDescription => 'احفظ الأفلام والمسلسلات التي تحبها,اعثر عليها جميعًا في مكان واحد';

  @override
  String get browseMovies => 'تصفح الأفلام';

  @override
  String get browseSeries => 'تصفح المسلسلات';

  @override
  String get sortAscending => 'من الأقل إلى الأعلى (تصاعدي)';

  @override
  String get sortDescending => 'من الأعلى إلى الأقل (تنازلي)';

  @override
  String get sortByPopularity => 'الترتيب حسب الشعبية';

  @override
  String get sortByUserRating => 'الترتيب حسب تقييم المستخدمين';

  @override
  String get oldestFirst => 'الأقدم أولاً';

  @override
  String get newestFirst => 'الأحدث أولاً';

  @override
  String get sortByReleaseDate => 'الترتيب حسب تاريخ الإصدار';

  @override
  String get lowestBoxOfficeFirst => 'الأقل إيرادات أولاً (↑)';

  @override
  String get highestBoxOfficeFirst => 'الأعلى إيرادات أولاً (↓)';

  @override
  String get sortByBoxOffice => 'الترتيب حسب إيرادات شباك التذاكر';

  @override
  String favoritesOnlyOnPhone(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count مفضلات موجودة على هذا الهاتف فقط',
      one: 'مفضلة واحدة موجودة على هذا الهاتف فقط',
    );
    return '$_temp0';
  }

  @override
  String get reminderOn => 'تم تفعيل التذكير';

  @override
  String get comingSoon => 'قريبًا';

  @override
  String inDays(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'خلال $count يومًا',
      few: 'خلال $count أيام',
      two: 'خلال يومين',
      one: 'خلال يوم واحد',
    );
    return '$_temp0';
  }

  @override
  String releasesCountdown(String date, String countdown) {
    return 'يُعرض $date · $countdown';
  }

  @override
  String seasonNumber(int number) {
    return 'الموسم $number';
  }

  @override
  String seasonsCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count موسم',
      few: '$count مواسم',
      two: 'موسمان',
      one: 'موسم واحد',
    );
    return '$_temp0';
  }

  @override
  String episodesCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count حلقة',
      few: '$count حلقات',
      two: 'حلقتان',
      one: 'حلقة واحدة',
    );
    return '$_temp0';
  }

  @override
  String get errorRequestCancelled => 'تم إلغاء الطلب. يرجى المحاولة مرة أخرى.';

  @override
  String get errorConnectionTimeout => 'انتهت مهلة الاتصال. يرجى المحاولة مرة أخرى.';

  @override
  String get errorSendTimeout => 'انتهت مهلة إرسال الطلب. يرجى المحاولة مرة أخرى.';

  @override
  String get errorReceiveTimeout => 'استغرق الخادم وقتًا طويلاً للرد. يرجى المحاولة مرة أخرى.';

  @override
  String get errorBadCertificate => 'تعذر التحقق من الاتصال الآمن. يرجى المحاولة مرة أخرى.';

  @override
  String get errorNoInternet => 'لا يوجد اتصال بالإنترنت. يرجى المحاولة مرة أخرى.';

  @override
  String get errorSomethingWentWrong => 'حدث خطأ ما. يرجى المحاولة مرة أخرى.';

  @override
  String get errorServer => 'خطأ في الخادم. يرجى المحاولة لاحقًا.';

  @override
  String get errorContentNotFound => 'لم يتم العثور على المحتوى. يرجى المحاولة مرة أخرى.';

  @override
  String get errorAuthMethodRequired => 'يرجى استخدام طريقة تسجيل دخول للمتابعة.';

  @override
  String get errorWeakPassword => 'كلمة المرور ضعيفة جدًا.';

  @override
  String get errorEmailInUse => 'يوجد حساب بالفعل لهذا البريد الإلكتروني.';

  @override
  String get errorUserNotFound => 'لا يوجد مستخدم مسجل بهذا البريد الإلكتروني.';

  @override
  String get errorWrongPassword => 'كلمة المرور غير صحيحة.';

  @override
  String get errorAuthFailed => 'فشلت المصادقة. يرجى المحاولة مرة أخرى.';

  @override
  String get forceUpdateTitle => 'حدّث التطبيق لمواصلة الاكتشاف.';

  @override
  String get forceUpdateBody => 'لم يعد هذا الإصدار مدعوماً. حدّث التطبيق للحفاظ على مزامنة قوائمك وتذكيراتك ومفضلاتك.';

  @override
  String get forceUpdateButton => 'تحديث الآن';

  @override
  String get maintenanceTitle => 'تحت الصيانة.';

  @override
  String get maintenanceDefaultBody => 'نجري حالياً أعمال صيانة. يرجى التحقق مرة أخرى قريباً.';

  @override
  String get tryAgain => 'حاول مرة أخرى';

  @override
  String get whatsNewTitle => 'الجديد في Movify';

  @override
  String get whatsNewNotificationsTitle => 'صندوق الإشعارات';

  @override
  String get whatsNewNotificationsSubtitle => 'الإعلانات وتنبيهات الإصدارات في مكان واحد، مع عدّاد مباشر على الجرس.';

  @override
  String get whatsNewBarTitle => 'إطلالة جديدة كلياً';

  @override
  String get whatsNewBarSubtitle => 'شاشات معاد تصميمها، وتنقل أكثر سلاسة، وتجربة أنظف في كل مكان.';

  @override
  String get whatsNewRemindersTitle => 'تذكيرات الإصدارات';

  @override
  String get whatsNewRemindersSubtitle => 'اضبط تذكيرات للأفلام والحلقات القادمة، وسننبهك فور صدورها.';

  @override
  String get whatsNewGotIt => 'فهمت';

  @override
  String get whatsNewMenuTitle => 'الجديد';

  @override
  String get maintenanceOfflineTitle => 'أنت غير متصل.';

  @override
  String get maintenanceOfflineBody => 'تحقق من اتصالك ثم حاول مرة أخرى. لم يضع شيء.';

  @override
  String watchingSeason(int number) {
    return 'تشاهد الموسم $number';
  }

  @override
  String get minimizeTrailer => 'تصغير الإعلان';

  @override
  String get expandTrailer => 'توسيع الإعلان';

  @override
  String get playTrailer => 'تشغيل الإعلان';

  @override
  String get pauseTrailer => 'إيقاف الإعلان مؤقتًا';

  @override
  String get enterFullscreen => 'ملء الشاشة';

  @override
  String get exitFullscreen => 'الخروج من ملء الشاشة';
}
