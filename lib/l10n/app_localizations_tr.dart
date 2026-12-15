// ignore: unused_import
import 'package:intl/intl.dart' as intl;
import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for Turkish (`tr`).
class AppLocalizationsTr extends AppLocalizations {
  AppLocalizationsTr([String locale = 'tr']) : super(locale);

  @override
  String welcomeUser(String username) {
    return 'Hoş geldin, $username !';
  }

  @override
  String get authLogin => 'Giriş Yap';

  @override
  String get authRegister => 'Kayıt Ol';

  @override
  String get authEmail => 'E-posta';

  @override
  String get authPassword => 'Şifre';

  @override
  String get authForgotPassword => 'Şifreni mi unuttun?';

  @override
  String get authResetPassword => 'Şifreyi Sıfırla';

  @override
  String get authResetPasswordSuccess => 'Şifre başarıyla sıfırlandı';

  @override
  String get authResetPasswordError => 'Şifre sıfırlama başarısız oldu';

  @override
  String get authSignInWith => 'Veya ile giriş yap';

  @override
  String get authLogout => 'Çıkış Yap';

  @override
  String get popular => 'POPÜLER';

  @override
  String get nowPlaying => 'ŞU ANDA GÖSTERİMDE';

  @override
  String get topRated => 'EN YÜKSEK PUANLI';

  @override
  String get upcoming => 'YAKINDA';

  @override
  String get trending => 'TREND';

  @override
  String get search => 'Ara';

  @override
  String get searchHint => 'Film veya dizi ara...';

  @override
  String get searchHistory => 'Arama Geçmişi';

  @override
  String get clearHistory => 'Geçmişi Temizle';

  @override
  String get about => 'Hakkında';

  @override
  String get cast => 'Oyuncular';

  @override
  String get similar => 'Benzer';

  @override
  String get recommended => 'Önerilen';

  @override
  String get reviews => 'Yorumlar';

  @override
  String get seasons => 'Sezonlar';

  @override
  String get episodes => 'Bölümler';

  @override
  String get network => 'Yayıncı';

  @override
  String get productionCompany => 'Yapım Şirketi';

  @override
  String get movieGenres => 'Film Türleri';

  @override
  String get tvGenres => 'Dizi Türleri';

  @override
  String get all => 'Tümü';

  @override
  String get movies => 'Filmler';

  @override
  String get tvShows => 'Diziler';

  @override
  String get originalTitle => 'Orijinal Başlık';

  @override
  String get releaseDate => 'Yayın Tarihi';

  @override
  String get runtime => 'Süre';

  @override
  String get status => 'Durum';

  @override
  String get language => 'Dil';

  @override
  String get budget => 'Bütçe';

  @override
  String get revenue => 'Gelir';

  @override
  String get overview => 'Özet';

  @override
  String get storyLine => 'Konu';

  @override
  String get noDescriptionAvailable => 'Açıklama mevcut değil';

  @override
  String get less => 'Daha Az';

  @override
  String get more => 'Daha Fazla';

  @override
  String get geners => 'Türler';

  @override
  String get countries => 'Ülkeler';

  @override
  String get informations => 'Bilgiler';

  @override
  String get trailers => 'Trailerler';

  @override
  String get profile => 'Profil';

  @override
  String get theme => 'Tema';

  @override
  String get system => 'Sistem';

  @override
  String get light => 'Açık';

  @override
  String get dark => 'Koyu';

  @override
  String get favorites => 'Favoriler';

  @override
  String get myProfile => 'Benim Profilim';

  @override
  String get noItemsFound => 'No items found';

  @override
  String get retry => 'Tekrar Dene';

  @override
  String get noInternetConnection => 'İnternet bağlantısı yok';

  @override
  String nofavorites(String type) {
    return 'Favorilerde $type yok';
  }

  @override
  String startAddingYourFavorite(String type) {
    return 'Favorilere $type eklemeye başla';
  }

  @override
  String get noTrailersAvailable => 'Trailerler mevcut değil';

  @override
  String get noSeasonsAvailable => 'Sezonlar mevcut değil';

  @override
  String get noEpisodesAvailable => 'Bölümler mevcut değil';

  @override
  String get noReviewsAvailable => 'Yorumlar mevcut değil';

  @override
  String get signInHint => 'Giriş yapınızın Favori Filmlerinizi ve Dizilerinizi Senkronize Edin ve Daha Fazla Özellik Kullanın';

  @override
  String get airingToday => 'BUGÜN GÖSTERİMDE';

  @override
  String get discover => 'Keşfet';

  @override
  String get genreAction => 'Eylem';

  @override
  String get genreAdventure => 'Macera';

  @override
  String get genreAnimation => 'Animasyon';

  @override
  String get genreComedy => 'Komedi';

  @override
  String get genreCrime => 'Suç';

  @override
  String get genreDocumentary => 'Belgesel';

  @override
  String get genreDrama => 'Drama';

  @override
  String get genreFamily => 'Aile';

  @override
  String get genreFantasy => 'Fantasy';

  @override
  String get genreHistory => 'Tarih';

  @override
  String get genreHorror => 'Korku';

  @override
  String get genreMusic => 'Müzik';

  @override
  String get genreMystery => 'Gizem';

  @override
  String get genreRomance => 'Romantik';

  @override
  String get genreSciFi => 'Bilim Kurgu';

  @override
  String get genreTvMovie => 'TV Dizi';

  @override
  String get genreThriller => 'Suspans';

  @override
  String get genreWar => 'War';

  @override
  String get genreWestern => 'Batı';

  @override
  String get genreActionAdventure => 'Eylem ve Macera';

  @override
  String get genreKids => 'Çocuk';

  @override
  String get genreNews => 'Haber';

  @override
  String get genreReality => 'Gerçeklik';

  @override
  String get genreSciFiFantasy => 'Bilim Kurgu ve Fantastik';

  @override
  String get genreSoap => 'Soap Opera';

  @override
  String get genreTalk => 'Konuşma';

  @override
  String get genreWarPolitics => 'Savaş ve Politika';

  @override
  String get parts => 'Bölümler';

  @override
  String get seeAll => 'Tümünü Gör';

  @override
  String get sortBy => 'Sırala';

  @override
  String get sortPopularityDesc => 'En Popüler';

  @override
  String get sortPopularityAsc => 'En Az Popüler';

  @override
  String get sortRatingDesc => 'En Yüksek Puanlı';

  @override
  String get sortRatingAsc => 'En Düşük Puanlı';

  @override
  String get sortReleaseDateDesc => 'En Yeni';

  @override
  String get sortReleaseDateAsc => 'En Eski';

  @override
  String get sortRevenueDesc => 'En Yüksek Gelir';

  @override
  String get sortRevenueAsc => 'En Düşük Gelir';

  @override
  String get sortVoteCountDesc => 'En Çok Oy';

  @override
  String get sortVoteCountAsc => 'En Az Oy';

  @override
  String get sortFirstAirDateDesc => 'En Yeni';

  @override
  String get sortFirstAirDateAsc => 'En Eski';

  @override
  String get sortVoteAverageDesc => 'En Yüksek Puanlı';

  @override
  String get sortVoteAverageAsc => 'En Düşük Puanlı';

  @override
  String get home => 'Ana Sayfa';

  @override
  String get applyFilters => 'Uygula';

  @override
  String get clearFilters => 'Temizle';

  @override
  String get collections => 'Koleksiyonlar';

  @override
  String get cartoons => 'Çizgi Filmler';

  @override
  String get anime => 'Anime';

  @override
  String get maifa => 'Mafya';

  @override
  String get marvel => 'Marvel';

  @override
  String get year => 'Yıl';

  @override
  String get rating => 'Puan';

  @override
  String get min => 'dk';

  @override
  String get cartoonDescreption => 'Renkli eğlence, rahat kahkahalar ve saf iyi hisler';

  @override
  String get mafiaDescreption => 'Güç, sadakat, ihanet - yeraltı dünyasının hikayeleri.';

  @override
  String get animeDescreption => 'Epik dünyalar, derin duygular ve unutulmaz savaşlar.';

  @override
  String get marvelDescreption => 'Kahramanlar, kötüler ve çoklu evren çılgınlığı - hepsi tek yerde.';

  @override
  String get logoutSuccessfully => 'Başarıyla çıkış yapıldı';

  @override
  String get backOnline => 'İnternete geri dönüldü';

  @override
  String durationFormat(int hours, int minutes) {
    return '${hours}sa ${minutes}dk';
  }

  @override
  String get duration => 'Süre';

  @override
  String noFavoritesContentType(String type) {
    return 'Favorilerde $type yok';
  }

  @override
  String get statusReleased => 'Yayınlandı';

  @override
  String get statusEnded => 'Bitti';

  @override
  String get statusReturningSeries => 'Devam Ediyor';

  @override
  String get statusInProduction => 'Yapım Aşamasında';

  @override
  String get statusCanceled => 'İptal Edildi';

  @override
  String get statusUnknown => 'Bilinmiyor';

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
  String get onboardingTitle1 => 'Bir Sonraki Tutkunu Keşfet';

  @override
  String get onboardingDesc1 => 'Trend filmleri ve bağımlılık yapan dizileri saniyeler içinde keşfet.';

  @override
  String get onboardingTitle2 => 'Favorilerini Yakınında Tut';

  @override
  String get onboardingDesc2 => 'Sevdiğin film ve dizileri kişisel izleme listene kaydet.';

  @override
  String get onboardingTitle3 => 'Karar Vermeden Önce İzle';

  @override
  String get onboardingDesc3 => 'Oynatmadan önce fragmanları, puanları ve yorumları kontrol et.';

  @override
  String get onboardingTitle0 => 'Bir Sonraki Tutkunu Keşfet';

  @override
  String get loginSuccessfully => 'Başarıyla giriş yapıldı';

  @override
  String get loginFailed => 'Giriş başarısız';

  @override
  String get loginTagline => 'Favori listenizi korumak için giriş yapın';

  @override
  String get signWithGoogle => 'Google ile giriş yap';

  @override
  String get noResultsFound => 'Sonuc bulunamadi';

  @override
  String get somethingWentWrong => 'Birseyler ters gitti';

  @override
  String get removeFromFavorites => 'Favorilerden Çıkar';

  @override
  String get share => 'Paylaş';

  @override
  String get unknown => 'Bilinmeyen';

  @override
  String get guestStars => 'Konuk Oyuncular';

  @override
  String get lastEpisode => 'Son Bölüm';

  @override
  String get nextEpisode => 'Sonraki Bölüm';

  @override
  String get firstAirDate => 'İlk Yayın Tarihi';

  @override
  String get lastAirDate => 'Son Yayın Tarihi';

  @override
  String get totalTime => 'Toplam Süre';

  @override
  String get noHistoryFound => 'Hiçbir tarih bulunamadı';

  @override
  String get noActors => 'Hiçbir aktör bulunamadı';

  @override
  String get noEpisodes => 'Hiçbir bölüm bulunamadı';

  @override
  String get noSeasons => 'Hiçbir sezon bulunamadı';

  @override
  String get episode => 'Bölüm';

  @override
  String get pushNotifications => 'Push Bildirimleri';

  @override
  String get getStarted => 'Başla';

  @override
  String get startExplore => 'Keşfetmeye Başla';

  @override
  String get continueButton => 'Devam Et';

  @override
  String get deleteAccount => 'Hesabı Sil';

  @override
  String get areYouSureYouWantToDelete => 'Hesabınızı Silmek istiyorsunuz?';

  @override
  String get thisActionCannotBeUndone => 'Sileceksiniz! Tüm favori film ve dizilerinizi kalıcı olarak sileceksiniz.';

  @override
  String get loginAgainToContinue => 'İşleme devam etmek için lütfen tekrar giriş yapın';

  @override
  String get cancel => 'İptal';

  @override
  String get accountDeleted => 'Hesap başarıyla silindi';

  @override
  String get delete => 'Sil';

  @override
  String get privacySettings => 'Gizlilik Ayarları';

  @override
  String get byContinue => 'Devam ederek, kabul etmiş olursunuz ';

  @override
  String get terms => 'Şartlar';

  @override
  String get and => 've';

  @override
  String get privacyPolicy => 'Gizlilik Politikası';

  @override
  String get lightOut => 'Karanlık';

  @override
  String get dim => 'Loş';

  @override
  String get genres => 'Türler';

  @override
  String get discoverSearchHint => 'Film veya dizi ara';

  @override
  String get exploreCollections => 'Dünyaları, hikâyeleri ve serileri keşfet.';

  @override
  String get pickAMood => 'Bir ruh hâli seç';

  @override
  String get moodEscapeReality => 'Gerçeklikten Kaç';

  @override
  String get moodLaughOutLoud => 'Kahkahalara Boğul';

  @override
  String get moodSolveTheMystery => 'Gizemi Çöz';

  @override
  String get moodThoughtProvoking => 'Düşündüren';

  @override
  String get moodAdrenalineRush => 'Adrenalin Patlaması';

  @override
  String get moodFamilyTime => 'Aile Zamanı';

  @override
  String get collectionCartoons => 'Çizgi Filmler';

  @override
  String get collectionMafia => 'Mafya';

  @override
  String get collectionAnime => 'Anime';

  @override
  String get collectionMarvel => 'Marvel';

  @override
  String get collectionCartoonsDescription => 'Renkli eğlence, samimi kahkahalar ve güzel hisler';

  @override
  String get collectionMafiaDescription => 'Güç, sadakat ve ihanet: yeraltı dünyasının hikâyeleri.';

  @override
  String get collectionAnimeDescription => 'Destansı dünyalar, derin duygular ve unutulmaz savaşlar.';

  @override
  String get collectionMarvelDescription => 'Kahramanlar, kötü karakterler ve çoklu evren karmaşası bir arada.';

  @override
  String get country => 'Ülke';

  @override
  String get company => 'Şirket';

  @override
  String get anonymous => 'Anonim';

  @override
  String get video => 'Video';

  @override
  String get movie => 'Film';

  @override
  String get series => 'Dizi';

  @override
  String get sortRecentlyAdded => 'Son eklenenler';

  @override
  String get sortTitleAZ => 'A\'dan Z\'ye başlık';

  @override
  String get sortHighestRated => 'En yüksek puanlı';

  @override
  String get sortNewestRelease => 'En yeni yayın';

  @override
  String get information => 'Bilgiler';

  @override
  String get homeForYou => 'Senin için';

  @override
  String get upcomingMovies => 'Yaklaşan filmler';

  @override
  String get onTheAir => 'Yayında';

  @override
  String get inTheatersNow => 'Şu anda sinemalarda';

  @override
  String get allTimeFavorites => 'Tüm zamanların favorileri';

  @override
  String get popularActors => 'Popüler oyuncular';

  @override
  String get acting => 'Oyunculuk';

  @override
  String get updateDownloadedSuccessfully => 'Güncelleme başarıyla indirildi!';

  @override
  String get restart => 'Yeniden başlat';

  @override
  String get searchEmptyMessage => 'Aramanızla eşleşen bir şey bulamadık. Başka bir başlık deneyin veya yazımı kontrol edin.';

  @override
  String get searchHistoryEmptyTitle => 'Bir sonraki favorini keşfet';

  @override
  String get searchHistoryEmptyMessage => 'İzlemeye değer bir şey bulmak için film ve dizileri ara.';

  @override
  String get searchAllHint => 'Film, dizi ve oyuncu ara...';

  @override
  String get history => 'Geçmiş';

  @override
  String get clearAll => 'Tümünü temizle';

  @override
  String get clear => 'Temizle';

  @override
  String get back => 'Geri';

  @override
  String get welcomeTagline => 'Ne izleyeceğini bul, hiçbir yeni yayını kaçırma';

  @override
  String get welcomeDescription => 'Trend filmler ve diziler, yayın gününde hatırlatmayla.';

  @override
  String get profileAccount => 'Hesap';

  @override
  String get yourData => 'Verilerin';

  @override
  String get preferences => 'Tercihler';

  @override
  String get supportLegal => 'Destek ve yasal bilgiler';

  @override
  String get clearRecentHistory => 'Son görüntüleme geçmişini temizle';

  @override
  String get notifications => 'Bildirimler';

  @override
  String get rateMovify => 'Movify\'ı değerlendir';

  @override
  String get sendFeedback => 'Geri bildirim gönder';

  @override
  String get systemDefault => 'Sistem varsayılanı';

  @override
  String get guestMode => 'Misafir modu';

  @override
  String get guestSyncDescription => 'Favorilerini ve verilerini eşitlemek için giriş yap';

  @override
  String get signIn => 'Giriş yap';

  @override
  String get movieFan => 'Film tutkunu';

  @override
  String get clearViewingHistoryTitle => 'İzleme geçmişi temizlensin mi?';

  @override
  String get clearViewingHistoryDescription => 'Bu işlem, yakın zamanda izlediğin içerikleri bu cihazdan kaldırır. Favorilerin ve arama geçmişin etkilenmez.';

  @override
  String get viewingHistoryCleared => 'İzleme geçmişi temizlendi';

  @override
  String get clearViewingHistoryFailed => 'İzleme geçmişi temizlenemedi';

  @override
  String get deleteAccountTitle => 'Hesabını silmek istiyor musun?';

  @override
  String get deleteAccountDescription => 'Hesabın ve eşitlenen favorilerin kalıcı olarak silinecek. Bu işlem geri alınamaz.';

  @override
  String get signOutTitle => 'Movify oturumunu kapat?';

  @override
  String get signOutDescription => 'Favorilerin hesabında kayıtlı kalır. Bunları bu veya başka bir cihazda görmek için istediğin zaman tekrar giriş yapabilirsin.';

  @override
  String get version => 'Sürüm';

  @override
  String get developedBy => 'Geliştiren';

  @override
  String get legal => 'YASAL BİLGİLER';

  @override
  String get credits => 'KATKIDA BULUNANLAR';

  @override
  String get tmdbAttribution => 'Bu ürün TMDB API\'sini kullanır ancak TMDB tarafından desteklenmez veya onaylanmaz.';

  @override
  String get darkMode => 'Koyu mod';

  @override
  String get lightMode => 'Açık mod';

  @override
  String get appearance => 'Görünüm';

  @override
  String get comingUpForYou => 'Yaklaşan hatırlatmaların';

  @override
  String get notificationSettings => 'Bildirim ayarları';

  @override
  String get reminderRemoved => 'Hatırlatıcı kaldırıldı';

  @override
  String get undo => 'Geri al';

  @override
  String get announcements => 'Duyurular';

  @override
  String get releases => 'Yayınlar';

  @override
  String get announcementsDescription => 'Yeni özellikler ve önemli haberler. Ayda en fazla birkaç kez.';

  @override
  String get reminders => 'Hatırlatıcılar';

  @override
  String get remindersDescription => 'Hatırlatılmasını istediğin yayınlar.';

  @override
  String get favoritedTitles => 'Favorilere eklenenler';

  @override
  String get favoritesDescription => 'Favorilerindeki yaklaşan filmler ve yeni bölümler.';

  @override
  String get noRemindersYet => 'Henüz hatırlatıcı yok';

  @override
  String get noRemindersDescription => 'Yaklaşan bir film veya bölümde Beni hatırlat\'a dokun; burada görünsün.';

  @override
  String get couldNotLoadAnnouncements => 'Duyurular yüklenemedi';

  @override
  String get noAnnouncementsYet => 'Henüz duyuru yok';

  @override
  String get noReleasesYet => 'Henüz yayın yok';

  @override
  String get today => 'Bugün';

  @override
  String get tomorrow => 'Yarın';

  @override
  String get thisWeek => 'Bu hafta';

  @override
  String get later => 'Daha sonra';

  @override
  String get alreadyOut => 'Yayınlandı';

  @override
  String get notificationsOff => 'Bildirimler kapalı';

  @override
  String get turnOn => 'Aç';

  @override
  String get notificationsBlocked => 'Bildirimler engellendi';

  @override
  String get dismiss => 'Kapat';

  @override
  String get notificationsBlockedDescription => 'Telefon ayarlarından izin verene kadar hatırlatıcılar sana ulaşamaz.';

  @override
  String get openPhoneSettings => 'Telefon ayarlarını aç';

  @override
  String get getRemindedWhenReleased => 'Yayınlandığında hatırlat';

  @override
  String get notificationPermissionDescription => 'Yeni bölüm veya yaklaşan bir film yayınlandığında haber verebilmemiz için bildirimleri aç. Başka bir şey göndermeyiz.';

  @override
  String get openSettings => 'Ayarları aç';

  @override
  String get allowNotifications => 'Bildirimlere izin ver';

  @override
  String get notNow => 'Şimdi değil';

  @override
  String get at => 'Saat';

  @override
  String get reminderTimeDescription => 'Tüm hatırlatıcıların saati.';

  @override
  String get remindMe => 'Beni hatırlat';

  @override
  String get reminderTimingDescription => 'Yayın öncesinde ne zaman bildirim alacağın.';

  @override
  String get onTheDay => 'Yayınlandığı gün';

  @override
  String get oneDayBefore => '1 gün önce';

  @override
  String get notificationsAreOff => 'Bildirimler kapalı';

  @override
  String get remindersAreOff => 'Hatırlatıcılar kapalı';

  @override
  String notifyOnDateAtTime(String date, String time) {
    return 'Sana $date tarihinde saat $time için bildirim göndereceğiz';
  }

  @override
  String reminderTimePassed(String time) {
    return 'Hatırlatma zamanı geçti ($time)';
  }

  @override
  String get change => 'Değiştir';

  @override
  String outOnDate(String date) {
    return 'Yayınlandı: $date';
  }

  @override
  String get outToday => 'Bugün yayınlandı';

  @override
  String get movieType => 'Film';

  @override
  String get seriesType => 'Dizi';

  @override
  String episodeType(String season, String episode) {
    return 'Dizi · Bölüm S$season B$episode';
  }

  @override
  String get following => 'Takip ediliyor';

  @override
  String nextEpisodeLabel(String season, String episode) {
    return 'Sıradaki: S$season B$episode';
  }

  @override
  String get signInBenefitTitle => 'Favorilerinizi güvende tutun';

  @override
  String get signInBenefitDescription => 'Filmlerinizi ve dizilerinizi yedeklemek ve tüm cihazlarınızda kullanmak için giriş yapın.';

  @override
  String get signInBenefitBackup => 'Favorilerinizi yedekleyin';

  @override
  String get signInBenefitDevices => 'Her cihazda kullanın';

  @override
  String get signInBenefitReminders => 'Hatırlatıcılarınız bu telefonda kalır';

  @override
  String get noKeywordsFound => 'Anahtar kelime bulunamadı';

  @override
  String get noKeywordsMessage => '\"space\", \"zombie\" veya \"heist\" gibi genel konuları aramayı deneyin.';

  @override
  String get noPeopleFound => 'Kişi bulunamadı';

  @override
  String get noPeopleMessage => 'Oyuncu veya yönetmen adının yazımını kontrol edin.';

  @override
  String get recentlyViewed => 'Son görüntülenenler';

  @override
  String get nothingViewedYet => 'Henüz bir şey görüntülenmedi';

  @override
  String get nothingViewedDescription => 'Açtığınız filmler ve diziler burada görünecektir.';

  @override
  String get view => 'Görüntüle';

  @override
  String get signInToBackThemUp => 'Yedeklemek için giriş yapın';

  @override
  String get originalLanguage => 'Orijinal Dil';

  @override
  String get popularity => 'Popülerlik';

  @override
  String get totalRuntime => 'Toplam süre';

  @override
  String get castAndCrew => 'Oyuncular ve ekip';

  @override
  String get episodeNotAvailable => 'Bölüm mevcut değil';

  @override
  String get playTrailer => 'Fragmanı oynat';

  @override
  String get close => 'Kapat';

  @override
  String get lastAired => 'Son yayın';

  @override
  String lastAiredEpisode(String code, String name) {
    return 'Son yayın: $code $name';
  }

  @override
  String get allEpisodes => 'Tüm bölümler';

  @override
  String get showAllEpisodes => 'Tüm bölümleri göster';

  @override
  String episodeNumber(int number) {
    return 'Bölüm $number';
  }

  @override
  String get oldest => 'En eski';

  @override
  String get newest => 'En yeni';

  @override
  String get savedOnPhone => 'Telefona kaydedildi';

  @override
  String get synced => 'Senkronize edildi';

  @override
  String get mediaType => 'Tür';

  @override
  String get studios => 'Stüdyolar';

  @override
  String get networks => 'Kanallar';

  @override
  String get selected => 'Seçili';

  @override
  String get moviesAndSeries => 'Filmler ve diziler';

  @override
  String get people => 'Kişiler';

  @override
  String get keywords => 'Anahtar kelimeler';

  @override
  String get reset => 'Sıfırla';

  @override
  String get favoritesEmptyTitle => 'Koleksiyonun burada başlıyor';

  @override
  String get favoritesEmptyDescription => 'Sevdiğin film ve dizileri kaydet, hepsini tek bir yerde bul';

  @override
  String get browseMovies => 'Filmleri keşfet';

  @override
  String get browseSeries => 'Keşfet Serisi';

  @override
  String get sortAscending => 'Düşükten Yükseğe (Artan)';

  @override
  String get sortDescending => 'Yüksekten Düşüğe (Azalan)';

  @override
  String get sortByPopularity => 'Popülerliğe göre sırala';

  @override
  String get sortByUserRating => 'Kullanıcı puanına göre sırala';

  @override
  String get oldestFirst => 'Önce En Eski';

  @override
  String get newestFirst => 'Önce En Yeni';

  @override
  String get sortByReleaseDate => 'Yayın tarihine göre sırala';

  @override
  String get lowestBoxOfficeFirst => 'Önce En Düşük Gişe (↑)';

  @override
  String get highestBoxOfficeFirst => 'Önce En Yüksek Gişe (↓)';

  @override
  String get sortByBoxOffice => 'Gişe hasılatına göre sırala';

  @override
  String favoritesOnlyOnPhone(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count favori yalnızca bu telefonda',
      one: '1 favori yalnızca bu telefonda',
    );
    return '$_temp0';
  }

  @override
  String get reminderOn => 'Hatırlatıcı etkinleştirildi';

  @override
  String get comingSoon => 'Yakında';

  @override
  String inDays(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count gün içinde',
      one: '1 gün içinde',
    );
    return '$_temp0';
  }

  @override
  String releasesCountdown(String date, String countdown) {
    return 'Yayın: $date · $countdown';
  }

  @override
  String seasonNumber(int number) {
    return 'Sezon $number';
  }

  @override
  String seasonsCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count Sezon',
      one: '1 Sezon',
    );
    return '$_temp0';
  }

  @override
  String episodesCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count Bölüm',
      one: '1 Bölüm',
    );
    return '$_temp0';
  }

  @override
  String get errorRequestCancelled => 'İstek iptal edildi. Lütfen tekrar deneyin.';

  @override
  String get errorConnectionTimeout => 'Bağlantı zaman aşımına uğradı. Lütfen tekrar deneyin.';

  @override
  String get errorSendTimeout => 'İstek gönderilirken zaman aşımına uğradı. Lütfen tekrar deneyin.';

  @override
  String get errorReceiveTimeout => 'Sunucu yanıt vermekte çok gecikti. Lütfen tekrar deneyin.';

  @override
  String get errorBadCertificate => 'Güvenli bağlantı doğrulanamadı. Lütfen tekrar deneyin.';

  @override
  String get errorNoInternet => 'İnternet bağlantısı yok. Lütfen tekrar deneyin.';

  @override
  String get errorSomethingWentWrong => 'Bir şeyler ters gitti. Lütfen tekrar deneyin.';

  @override
  String get errorServer => 'Sunucu hatası. Lütfen daha sonra tekrar deneyin.';

  @override
  String get errorContentNotFound => 'İçerik bulunamadı. Lütfen tekrar deneyin.';

  @override
  String get errorAuthMethodRequired => 'Devam etmek için lütfen bir giriş yöntemi kullanın.';

  @override
  String get errorWeakPassword => 'Şifre çok zayıf.';

  @override
  String get errorEmailInUse => 'Bu e-posta adresi için zaten bir hesap var.';

  @override
  String get errorUserNotFound => 'Bu e-posta adresiyle eşleşen kullanıcı bulunamadı.';

  @override
  String get errorWrongPassword => 'Bu kullanıcı için yanlış şifre girildi.';

  @override
  String get errorAuthFailed => 'Kimlik doğrulama başarısız oldu. Lütfen tekrar deneyin.';

  @override
  String get forceUpdateTitle => 'Keşfetmeye devam etmek için güncelle.';

  @override
  String get forceUpdateBody => 'Bu sürüm artık desteklenmiyor. Listelerini, hatırlatıcılarını ve favorilerini senkronize tutmak için güncelle.';

  @override
  String get forceUpdateButton => 'Şimdi güncelle';

  @override
  String get maintenanceTitle => 'Bakım çalışması.';

  @override
  String get maintenanceDefaultBody => 'Şu anda bakım çalışması yapıyoruz. Lütfen yakında tekrar kontrol edin.';

  @override
  String get tryAgain => 'Tekrar dene';

  @override
  String get whatsNewTitle => 'Movify\'da Yenilikler';

  @override
  String get whatsNewNotificationsTitle => 'Bildirim kutusu';

  @override
  String get whatsNewNotificationsSubtitle => 'Duyurular ve yayın bildirimleri tek yerde, zil üzerinde canlı sayaç ile.';

  @override
  String get whatsNewBarTitle => 'Yepyeni bir görünüm';

  @override
  String get whatsNewBarSubtitle => 'Yeniden tasarlanan ekranlar, daha akıcı gezinme ve baştan sona daha temiz bir deneyim.';

  @override
  String get whatsNewRemindersTitle => 'Yayın hatırlatıcıları';

  @override
  String get whatsNewRemindersSubtitle => 'Yaklaşan film ve bölümler için hatırlatıcı kur, yayınlandığı anda seni uyaralım.';

  @override
  String get whatsNewGotIt => 'Anladım';

  @override
  String get whatsNewMenuTitle => 'Yenilikler';

  @override
  String get maintenanceOfflineTitle => 'Çevrimdışısınız.';

  @override
  String get maintenanceOfflineBody => 'Bağlantınızı kontrol edip tekrar deneyin. Hiçbir şey kaybolmadı.';

  @override
  String watchingSeason(int number) {
    return 'Sezon $number izleniyor';
  }

  @override
  String get minimizeTrailer => 'Fragmanı küçült';

  @override
  String get expandTrailer => 'Fragmanı büyüt';

  @override
  String get playTrailer => 'Fragmanı oynat';

  @override
  String get pauseTrailer => 'Fragmanı duraklat';

  @override
  String get enterFullscreen => 'Tam ekran';

  @override
  String get exitFullscreen => 'Tam ekrandan çık';
}
