// ignore: unused_import
import 'package:intl/intl.dart' as intl;
import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for French (`fr`).
class AppLocalizationsFr extends AppLocalizations {
  AppLocalizationsFr([String locale = 'fr']) : super(locale);

  @override
  String welcomeUser(String username) {
    return 'Bienvenue, $username !';
  }

  @override
  String get authLogin => 'Connexion';

  @override
  String get authRegister => 'S\'inscrire';

  @override
  String get authEmail => 'E-mail';

  @override
  String get authPassword => 'Mot de passe';

  @override
  String get authForgotPassword => 'Mot de passe oublié ?';

  @override
  String get authResetPassword => 'Réinitialiser le mot de passe';

  @override
  String get authResetPasswordSuccess => 'Mot de passe réinitialisé avec succès';

  @override
  String get authResetPasswordError => 'Échec de la réinitialisation du mot de passe';

  @override
  String get authSignInWith => 'Ou se connecter avec';

  @override
  String get authLogout => 'Déconnexion';

  @override
  String get popular => 'POPULAIRE';

  @override
  String get nowPlaying => 'EN COURS';

  @override
  String get topRated => 'LES MIEUX NOTÉS';

  @override
  String get upcoming => 'À VENIR';

  @override
  String get trending => 'TRENDING';

  @override
  String get search => 'Rechercher';

  @override
  String get searchHint => 'Rechercher un film ou une série...';

  @override
  String get searchHistory => 'Historique de recherche';

  @override
  String get clearHistory => 'Effacer l\'historique';

  @override
  String get about => 'À propos';

  @override
  String get cast => 'Distribution';

  @override
  String get similar => 'Similaire';

  @override
  String get recommended => 'Recommandé';

  @override
  String get reviews => 'Avis';

  @override
  String get seasons => 'Saisons';

  @override
  String get episodes => 'Épisodes';

  @override
  String get network => 'Réseau';

  @override
  String get productionCompany => 'Société de production';

  @override
  String get movieGenres => 'Genres de films';

  @override
  String get tvGenres => 'Genres de séries';

  @override
  String get all => 'Tout';

  @override
  String get movies => 'Films';

  @override
  String get tvShows => 'Séries TV';

  @override
  String get originalTitle => 'Titre original';

  @override
  String get releaseDate => 'Date de sortie';

  @override
  String get runtime => 'Durée';

  @override
  String get status => 'Statut';

  @override
  String get language => 'Langue';

  @override
  String get budget => 'Budget';

  @override
  String get revenue => 'Revenus';

  @override
  String get overview => 'Résumé';

  @override
  String get storyLine => 'Synopsis';

  @override
  String get noDescriptionAvailable => 'Aucune description disponible';

  @override
  String get less => 'Moins';

  @override
  String get more => 'Plus';

  @override
  String get geners => 'Genres';

  @override
  String get countries => 'Pays';

  @override
  String get informations => 'Informations';

  @override
  String get trailers => 'Trailers';

  @override
  String get profile => 'Profil';

  @override
  String get theme => 'Thème';

  @override
  String get system => 'Mode système';

  @override
  String get light => 'Mode clair';

  @override
  String get dark => 'Mode sombre';

  @override
  String get favorites => 'Favoris';

  @override
  String get myProfile => 'Mon profil';

  @override
  String get noItemsFound => 'Aucun élément disponible';

  @override
  String get retry => 'Réessayer';

  @override
  String get noInternetConnection => 'Aucune connexion internet';

  @override
  String nofavorites(String type) {
    return 'Aucun $type dans les favoris';
  }

  @override
  String startAddingYourFavorite(String type) {
    return 'Commencez à ajouter votre $type favori';
  }

  @override
  String get noTrailersAvailable => 'Aucun trailer disponible';

  @override
  String get noSeasonsAvailable => 'Aucune saison disponible';

  @override
  String get noEpisodesAvailable => 'Aucun épisode disponible';

  @override
  String get noReviewsAvailable => 'Aucune review disponible';

  @override
  String get signInHint => 'Connectez-vous pour synchroniser vos films et séries favorites et utiliser plus de fonctionnalités';

  @override
  String get airingToday => 'En cours de diffusion aujourd\'hui';

  @override
  String get discover => 'Découvrir';

  @override
  String get genreAction => 'Action';

  @override
  String get genreAdventure => 'Aventure';

  @override
  String get genreAnimation => 'Animation';

  @override
  String get genreComedy => 'Comédie';

  @override
  String get genreCrime => 'Criminalité';

  @override
  String get genreDocumentary => 'Documentaire';

  @override
  String get genreDrama => 'Drama';

  @override
  String get genreFamily => 'Famille';

  @override
  String get genreFantasy => 'Fantasy';

  @override
  String get genreHistory => 'Histoire';

  @override
  String get genreHorror => 'Horreur';

  @override
  String get genreMusic => 'Musique';

  @override
  String get genreMystery => 'Mystère';

  @override
  String get genreRomance => 'Romantique';

  @override
  String get genreSciFi => 'Science-fiction';

  @override
  String get genreTvMovie => 'Film de télévision';

  @override
  String get genreThriller => 'Suspense';

  @override
  String get genreWar => 'Guerre';

  @override
  String get genreWestern => 'Western';

  @override
  String get genreActionAdventure => 'Action et Aventure';

  @override
  String get genreKids => 'Enfants';

  @override
  String get genreNews => 'Actualités';

  @override
  String get genreReality => 'Réalité';

  @override
  String get genreSciFiFantasy => 'Science-fiction et Fantastique';

  @override
  String get genreSoap => 'Soap Opera';

  @override
  String get genreTalk => 'Conversation';

  @override
  String get genreWarPolitics => 'Guerre et Politique';

  @override
  String get parts => 'Parts';

  @override
  String get seeAll => 'Voir tout';

  @override
  String get sortBy => 'Trier par';

  @override
  String get sortPopularityDesc => 'Le plus populaire';

  @override
  String get sortPopularityAsc => 'Le moins populaire';

  @override
  String get sortRatingDesc => 'Le mieux noté';

  @override
  String get sortRatingAsc => 'Le moins bien noté';

  @override
  String get sortReleaseDateDesc => 'Le plus récent';

  @override
  String get sortReleaseDateAsc => 'Le plus ancien';

  @override
  String get sortRevenueDesc => 'Le plus rentable';

  @override
  String get sortRevenueAsc => 'Le moins rentable';

  @override
  String get sortVoteCountDesc => 'Le plus voté';

  @override
  String get sortVoteCountAsc => 'Le moins voté';

  @override
  String get sortFirstAirDateDesc => 'Le plus récent';

  @override
  String get sortFirstAirDateAsc => 'Le plus ancien';

  @override
  String get sortVoteAverageDesc => 'Le mieux noté';

  @override
  String get sortVoteAverageAsc => 'Le moins bien noté';

  @override
  String get home => 'Accueil';

  @override
  String get applyFilters => 'Appliquer';

  @override
  String get clearFilters => 'Effacer';

  @override
  String get collections => 'Collections';

  @override
  String get cartoons => 'Dessins animés';

  @override
  String get anime => 'Anime';

  @override
  String get maifa => 'Mafia';

  @override
  String get marvel => 'Marvel';

  @override
  String get year => 'Année';

  @override
  String get rating => 'Note';

  @override
  String get min => 'min';

  @override
  String get cartoonDescreption => 'Des rires colorés et des moments chaleureux';

  @override
  String get mafiaDescreption => 'Pouvoir, loyauté, trahison - les histoires du monde souterrain.';

  @override
  String get animeDescreption => 'Des mondes épiques, des émotions profondes et des batailles inoubliables.';

  @override
  String get marvelDescreption => 'Héros, méchants et folie multiverselle - tout en un seul endroit.';

  @override
  String get logoutSuccessfully => 'Déconnexion réussie';

  @override
  String get backOnline => 'Retour en ligne';

  @override
  String durationFormat(int hours, int minutes) {
    return '${hours}h ${minutes}m';
  }

  @override
  String get duration => 'Durée';

  @override
  String noFavoritesContentType(String type) {
    return 'Aucun $type dans les favoris';
  }

  @override
  String get statusReleased => 'Sorti';

  @override
  String get statusEnded => 'Terminé';

  @override
  String get statusReturningSeries => 'En cours';

  @override
  String get statusInProduction => 'En production';

  @override
  String get statusCanceled => 'Annulé';

  @override
  String get statusUnknown => 'Inconnu';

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
  String get onboardingTitle1 => 'Trouvez Votre Prochaine Obsession';

  @override
  String get onboardingDesc1 => 'Découvrez les films tendance et les séries captivantes en quelques secondes.';

  @override
  String get onboardingTitle2 => 'Gardez Vos Favoris Près De Vous';

  @override
  String get onboardingDesc2 => 'Enregistrez les films et séries que vous aimez dans votre liste personnelle.';

  @override
  String get onboardingTitle3 => 'Regardez Avant De Choisir';

  @override
  String get onboardingDesc3 => 'Consultez les bandes-annonces, notes et avis avant de lancer la lecture.';

  @override
  String get onboardingTitle0 => 'Votre prochaine obsession cinématographique commence ici';

  @override
  String get loginSuccessfully => 'Connexion réussie';

  @override
  String get loginFailed => 'Échec de la connexion';

  @override
  String get loginTagline => 'Connectez-vous pour conserver votre liste de favoris';

  @override
  String get signWithGoogle => 'Se connecter avec Google';

  @override
  String get noResultsFound => 'Aucun résultat trouvé';

  @override
  String get somethingWentWrong => 'Une erreur s\'est produite';

  @override
  String get removeFromFavorites => 'Supprimer des favoris';

  @override
  String get share => 'Partager';

  @override
  String get unknown => 'Inconnu';

  @override
  String get guestStars => 'Invités';

  @override
  String get lastEpisode => 'Dernier épisode';

  @override
  String get nextEpisode => 'Prochain épisode';

  @override
  String get firstAirDate => 'Date de Première Diffusion';

  @override
  String get lastAirDate => 'Date de Dernière Diffusion';

  @override
  String get totalTime => 'Durée Totale';

  @override
  String get noHistoryFound => 'Aucun historique trouvé';

  @override
  String get noActors => 'Aucun acteur';

  @override
  String get noEpisodes => 'Aucun épisode';

  @override
  String get noSeasons => 'Aucune saison';

  @override
  String get episode => 'Épisode';

  @override
  String get pushNotifications => 'Notifications Push';

  @override
  String get getStarted => 'Commencer';

  @override
  String get startExplore => 'Explorer';

  @override
  String get continueButton => 'Continuer';

  @override
  String get deleteAccount => 'Supprimer le compte';

  @override
  String get areYouSureYouWantToDelete => 'Supprimer le compte?';

  @override
  String get thisActionCannotBeUndone => 'Vos favoris seront supprimés définitivement';

  @override
  String get loginAgainToContinue => 'Veuillez vous reconnecter pour continuer';

  @override
  String get cancel => 'Annuler';

  @override
  String get accountDeleted => 'Compte supprimé avec succès';

  @override
  String get delete => 'Supprimer';

  @override
  String get privacySettings => 'Paramètres de confidentialité';

  @override
  String get byContinue => 'En continuant, vous acceptez nos ';

  @override
  String get terms => 'Conditions';

  @override
  String get and => 'et';

  @override
  String get privacyPolicy => 'Politique de Privacité';

  @override
  String get lightOut => 'Light Out';

  @override
  String get dim => 'Dim';

  @override
  String get genres => 'Genres';

  @override
  String get discoverSearchHint => 'Rechercher un film ou une série';

  @override
  String get exploreCollections => 'Explorez des univers, des histoires et des franchises.';

  @override
  String get pickAMood => 'Choisissez une ambiance';

  @override
  String get moodEscapeReality => 'Évasion';

  @override
  String get moodLaughOutLoud => 'Fou rire';

  @override
  String get moodSolveTheMystery => 'Résoudre le mystère';

  @override
  String get moodThoughtProvoking => 'Faire réfléchir';

  @override
  String get moodAdrenalineRush => 'Montée d’adrénaline';

  @override
  String get moodFamilyTime => 'En famille';

  @override
  String get collectionCartoons => 'Dessins animés';

  @override
  String get collectionMafia => 'Mafia';

  @override
  String get collectionAnime => 'Anime';

  @override
  String get collectionMarvel => 'Marvel';

  @override
  String get collectionCartoonsDescription => 'De la couleur, des rires chaleureux et de bonnes ondes';

  @override
  String get collectionMafiaDescription => 'Pouvoir, loyauté, trahison : les histoires du monde souterrain.';

  @override
  String get collectionAnimeDescription => 'Des mondes épiques, des émotions profondes et des combats inoubliables.';

  @override
  String get collectionMarvelDescription => 'Héros, vilains et chaos du multivers réunis au même endroit.';

  @override
  String get country => 'Pays';

  @override
  String get company => 'Société';

  @override
  String get anonymous => 'Anonyme';

  @override
  String get video => 'Vidéo';

  @override
  String get movie => 'Film';

  @override
  String get series => 'Série';

  @override
  String get sortRecentlyAdded => 'Ajoutés récemment';

  @override
  String get sortTitleAZ => 'Titre de A à Z';

  @override
  String get sortHighestRated => 'Les mieux notés';

  @override
  String get sortNewestRelease => 'Sortie la plus récente';

  @override
  String get information => 'Informations';

  @override
  String get homeForYou => 'Pour vous';

  @override
  String get upcomingMovies => 'Films à venir';

  @override
  String get onTheAir => 'En cours de diffusion';

  @override
  String get inTheatersNow => 'Actuellement au cinéma';

  @override
  String get allTimeFavorites => 'Favoris de tous les temps';

  @override
  String get popularActors => 'Acteurs populaires';

  @override
  String get acting => 'Interprétation';

  @override
  String get updateDownloadedSuccessfully => 'Mise à jour téléchargée avec succès !';

  @override
  String get restart => 'Redémarrer';

  @override
  String get searchEmptyMessage => 'Aucun résultat ne correspond à votre recherche. Essayez un autre titre ou vérifiez l’orthographe.';

  @override
  String get searchHistoryEmptyTitle => 'Trouvez votre prochain coup de cœur';

  @override
  String get searchHistoryEmptyMessage => 'Recherchez des films et des séries pour découvrir votre prochain programme.';

  @override
  String get searchAllHint => 'Rechercher des films, séries et acteurs...';

  @override
  String get history => 'Historique';

  @override
  String get clearAll => 'Tout effacer';

  @override
  String get clear => 'Effacer';

  @override
  String get back => 'Retour';

  @override
  String get welcomeTagline => 'Trouvez quoi regarder et ne manquez aucune sortie';

  @override
  String get welcomeDescription => 'Films et séries tendance, avec un rappel le jour de leur sortie.';

  @override
  String get profileAccount => 'Compte';

  @override
  String get yourData => 'Vos données';

  @override
  String get preferences => 'Préférences';

  @override
  String get supportLegal => 'Assistance et mentions légales';

  @override
  String get clearRecentHistory => 'Effacer l’historique récent';

  @override
  String get notifications => 'Notifications';

  @override
  String get rateMovify => 'Noter Movify';

  @override
  String get sendFeedback => 'Envoyer un commentaire';

  @override
  String get systemDefault => 'Par défaut du système';

  @override
  String get guestMode => 'Mode invité';

  @override
  String get guestSyncDescription => 'Connectez-vous pour synchroniser vos favoris et vos données';

  @override
  String get signIn => 'Se connecter';

  @override
  String get movieFan => 'Cinéphile';

  @override
  String get clearViewingHistoryTitle => 'Effacer l’historique de visionnage ?';

  @override
  String get clearViewingHistoryDescription => 'Cela supprimera de cet appareil les titres consultés récemment. Vos favoris et votre historique de recherche ne seront pas affectés.';

  @override
  String get viewingHistoryCleared => 'Historique de visionnage effacé';

  @override
  String get clearViewingHistoryFailed => 'Impossible d’effacer l’historique de visionnage';

  @override
  String get deleteAccountTitle => 'Supprimer votre compte ?';

  @override
  String get deleteAccountDescription => 'Votre compte et vos favoris synchronisés seront définitivement supprimés. Cette action est irréversible.';

  @override
  String get signOutTitle => 'Se déconnecter de Movify ?';

  @override
  String get signOutDescription => 'Vos favoris resteront enregistrés dans votre compte. Reconnectez-vous à tout moment pour les retrouver sur cet appareil ou un autre.';

  @override
  String get version => 'Version';

  @override
  String get developedBy => 'Développé par';

  @override
  String get legal => 'MENTIONS LÉGALES';

  @override
  String get credits => 'CRÉDITS';

  @override
  String get tmdbAttribution => 'Ce produit utilise l’API TMDB, mais n’est ni approuvé ni certifié par TMDB.';

  @override
  String get darkMode => 'Mode sombre';

  @override
  String get lightMode => 'Mode clair';

  @override
  String get appearance => 'Apparence';

  @override
  String get comingUpForYou => 'Vos prochains rappels';

  @override
  String get notificationSettings => 'Paramètres des notifications';

  @override
  String get reminderRemoved => 'Rappel supprimé';

  @override
  String get undo => 'Annuler';

  @override
  String get announcements => 'Annonces';

  @override
  String get releases => 'Sorties';

  @override
  String get announcementsDescription => 'Nouvelles fonctionnalités et actualités importantes. Quelques-unes par mois au maximum.';

  @override
  String get reminders => 'Rappels';

  @override
  String get remindersDescription => 'Sorties pour lesquelles vous souhaitez un rappel.';

  @override
  String get favoritedTitles => 'Titres favoris';

  @override
  String get favoritesDescription => 'Films à venir et nouveaux épisodes de vos favoris.';

  @override
  String get noRemindersYet => 'Aucun rappel pour le moment';

  @override
  String get noRemindersDescription => 'Appuyez sur « Me rappeler » sur un film ou un épisode à venir pour le retrouver ici.';

  @override
  String get couldNotLoadAnnouncements => 'Impossible de charger les annonces';

  @override
  String get noAnnouncementsYet => 'Aucune annonce pour le moment';

  @override
  String get noReleasesYet => 'Aucune sortie pour le moment';

  @override
  String get today => 'Aujourd’hui';

  @override
  String get tomorrow => 'Demain';

  @override
  String get thisWeek => 'Cette semaine';

  @override
  String get later => 'Plus tard';

  @override
  String get alreadyOut => 'Déjà sortis';

  @override
  String get notificationsOff => 'Les notifications sont désactivées';

  @override
  String get turnOn => 'Activer';

  @override
  String get notificationsBlocked => 'Les notifications sont bloquées';

  @override
  String get dismiss => 'Ignorer';

  @override
  String get notificationsBlockedDescription => 'Vous ne recevrez aucun rappel tant que vous ne les autoriserez pas dans les réglages du téléphone.';

  @override
  String get openPhoneSettings => 'Ouvrir les réglages du téléphone';

  @override
  String get getRemindedWhenReleased => 'Soyez averti à sa sortie';

  @override
  String get notificationPermissionDescription => 'Activez les notifications pour être averti de la sortie du prochain épisode ou d’un film à venir. Rien d’autre.';

  @override
  String get openSettings => 'Ouvrir les réglages';

  @override
  String get allowNotifications => 'Autoriser les notifications';

  @override
  String get notNow => 'Pas maintenant';

  @override
  String get at => 'À';

  @override
  String get reminderTimeDescription => 'Heure de tous les rappels.';

  @override
  String get remindMe => 'Me rappeler';

  @override
  String get reminderTimingDescription => 'Quand être averti avant une sortie.';

  @override
  String get onTheDay => 'Le jour de la sortie';

  @override
  String get oneDayBefore => '1 jour avant';

  @override
  String get notificationsAreOff => 'Les notifications sont désactivées';

  @override
  String get remindersAreOff => 'Les rappels sont désactivés';

  @override
  String notifyOnDateAtTime(String date, String time) {
    return 'Nous vous avertirons le $date à $time';
  }

  @override
  String reminderTimePassed(String time) {
    return 'L’heure du rappel est passée ($time)';
  }

  @override
  String get change => 'Modifier';

  @override
  String outOnDate(String date) {
    return 'Sorti le $date';
  }

  @override
  String get outToday => 'Sorti aujourd’hui';

  @override
  String get movieType => 'Film';

  @override
  String get seriesType => 'Série';

  @override
  String episodeType(String season, String episode) {
    return 'Série · Épisode S$season E$episode';
  }

  @override
  String get following => 'Suivi';

  @override
  String nextEpisodeLabel(String season, String episode) {
    return 'Suivant : S$season E$episode';
  }

  @override
  String get signInBenefitTitle => 'Gardez vos favoris en sécurité';

  @override
  String get signInBenefitDescription => 'Connectez-vous pour sauvegarder vos films et séries et les utiliser sur tous vos appareils.';

  @override
  String get signInBenefitBackup => 'Sauvegardez vos favoris';

  @override
  String get signInBenefitDevices => 'Utilisez-les sur chaque appareil';

  @override
  String get signInBenefitReminders => 'Vos rappels restent sur ce téléphone';

  @override
  String get noKeywordsFound => 'Aucun mot-clé trouvé';

  @override
  String get noKeywordsMessage => 'Essayez des termes généraux comme « space », « zombie » ou « heist ».';

  @override
  String get noPeopleFound => 'Aucune personne trouvée';

  @override
  String get noPeopleMessage => 'Vérifiez l\'orthographe du nom de l\'acteur ou du réalisateur.';

  @override
  String get recentlyViewed => 'Vus récemment';

  @override
  String get nothingViewedYet => 'Rien de consulté pour l\'instant';

  @override
  String get nothingViewedDescription => 'Les films et séries que vous ouvrez apparaîtront ici.';

  @override
  String get view => 'Voir';

  @override
  String get signInToBackThemUp => 'Connectez-vous pour les sauvegarder';

  @override
  String get originalLanguage => 'Langue originale';

  @override
  String get popularity => 'Popularité';

  @override
  String get totalRuntime => 'Durée totale';

  @override
  String get castAndCrew => 'Distribution et équipe';

  @override
  String get episodeNotAvailable => 'Épisode indisponible';

  @override
  String get playTrailer => 'Lire la bande-annonce';

  @override
  String get close => 'Fermer';

  @override
  String get lastAired => 'Dernière diffusion';

  @override
  String lastAiredEpisode(String code, String name) {
    return 'Dernière diffusion : $code $name';
  }

  @override
  String get allEpisodes => 'Tous les épisodes';

  @override
  String get showAllEpisodes => 'Afficher tous les épisodes';

  @override
  String episodeNumber(int number) {
    return 'Épisode $number';
  }

  @override
  String get oldest => 'Plus anciens';

  @override
  String get newest => 'Plus récents';

  @override
  String get savedOnPhone => 'Enregistré sur l\'appareil';

  @override
  String get synced => 'Synchronisé';

  @override
  String get mediaType => 'Type';

  @override
  String get studios => 'Studios';

  @override
  String get networks => 'Chaînes';

  @override
  String get selected => 'Sélectionné';

  @override
  String get moviesAndSeries => 'Films et séries';

  @override
  String get people => 'Personnes';

  @override
  String get keywords => 'Mots-clés';

  @override
  String get reset => 'Réinitialiser';

  @override
  String get favoritesEmptyTitle => 'Votre collection commence ici';

  @override
  String get favoritesEmptyDescription => 'Enregistrez vos films et séries préférés et retrouvez-les tous au même endroit';

  @override
  String get browseMovies => 'Découvrir des films';

  @override
  String get browseSeries => 'Découvrir des séries';

  @override
  String get sortAscending => 'Du plus bas au plus élevé (Croissant)';

  @override
  String get sortDescending => 'Du plus élevé au plus bas (Décroissant)';

  @override
  String get sortByPopularity => 'Trier par popularité';

  @override
  String get sortByUserRating => 'Trier par note';

  @override
  String get oldestFirst => 'Plus anciens d\'abord';

  @override
  String get newestFirst => 'Plus récents d\'abord';

  @override
  String get sortByReleaseDate => 'Trier par date de sortie';

  @override
  String get lowestBoxOfficeFirst => 'Recettes les plus basses d\'abord (↑)';

  @override
  String get highestBoxOfficeFirst => 'Recettes les plus élevées d\'abord (↓)';

  @override
  String get sortByBoxOffice => 'Trier par recettes au box-office';

  @override
  String favoritesOnlyOnPhone(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count favoris sont uniquement sur ce téléphone',
      one: '1 favori est uniquement sur ce téléphone',
    );
    return '$_temp0';
  }

  @override
  String get reminderOn => 'Rappel activé';

  @override
  String get comingSoon => 'Bientôt disponible';

  @override
  String inDays(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'dans $count jours',
      one: 'dans 1 jour',
    );
    return '$_temp0';
  }

  @override
  String releasesCountdown(String date, String countdown) {
    return 'Sortie le $date · $countdown';
  }

  @override
  String seasonNumber(int number) {
    return 'Saison $number';
  }

  @override
  String seasonsCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count Saisons',
      one: '1 Saison',
    );
    return '$_temp0';
  }

  @override
  String episodesCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count Épisodes',
      one: '1 Épisode',
    );
    return '$_temp0';
  }

  @override
  String get errorRequestCancelled => 'La requête a été annulée. Veuillez réessayer.';

  @override
  String get errorConnectionTimeout => 'Délai de connexion dépassé. Veuillez réessayer.';

  @override
  String get errorSendTimeout => 'Délai d\'envoi dépassé. Veuillez réessayer.';

  @override
  String get errorReceiveTimeout => 'Le serveur a mis trop de temps à répondre. Veuillez réessayer.';

  @override
  String get errorBadCertificate => 'Impossible de vérifier la connexion sécurisée. Veuillez réessayer.';

  @override
  String get errorNoInternet => 'Aucune connexion Internet. Veuillez réessayer.';

  @override
  String get errorSomethingWentWrong => 'Une erreur s\'est produite. Veuillez réessayer.';

  @override
  String get errorServer => 'Erreur du serveur. Veuillez réessayer plus tard.';

  @override
  String get errorContentNotFound => 'Contenu introuvable. Veuillez réessayer.';

  @override
  String get errorAuthMethodRequired => 'Veuillez utiliser une méthode de connexion pour continuer.';

  @override
  String get errorWeakPassword => 'Le mot de passe est trop faible.';

  @override
  String get errorEmailInUse => 'Un compte existe déjà pour cet e-mail.';

  @override
  String get errorUserNotFound => 'Aucun utilisateur trouvé pour cet e-mail.';

  @override
  String get errorWrongPassword => 'Mot de passe incorrect pour cet utilisateur.';

  @override
  String get errorAuthFailed => 'Échec de l\'authentification. Veuillez réessayer.';

  @override
  String get forceUpdateTitle => 'Mettez à jour pour continuer à découvrir.';

  @override
  String get forceUpdateBody => 'Cette version n\'est plus prise en charge. Mettez à jour pour garder vos listes, rappels et favoris synchronisés.';

  @override
  String get forceUpdateButton => 'Mettre à jour';

  @override
  String get maintenanceTitle => 'En maintenance.';

  @override
  String get maintenanceDefaultBody => 'Nous effectuons actuellement une maintenance. Veuillez revenir bientôt.';

  @override
  String get tryAgain => 'Réessayer';

  @override
  String get whatsNewTitle => 'Nouveautés dans Movify';

  @override
  String get whatsNewNotificationsTitle => 'Boîte de notifications';

  @override
  String get whatsNewNotificationsSubtitle => 'Annonces et alertes de sortie au même endroit, avec un compteur en direct sur la cloche.';

  @override
  String get whatsNewBarTitle => 'Un tout nouveau look';

  @override
  String get whatsNewBarSubtitle => 'Écrans repensés, navigation plus fluide et une expérience plus épurée partout.';

  @override
  String get whatsNewRemindersTitle => 'Rappels de sortie';

  @override
  String get whatsNewRemindersSubtitle => 'Programmez des rappels pour les films et épisodes à venir : nous vous prévenons dès leur sortie.';

  @override
  String get whatsNewGotIt => 'Compris';

  @override
  String get whatsNewMenuTitle => 'Nouveautés';

  @override
  String get maintenanceOfflineTitle => 'Vous êtes hors ligne.';

  @override
  String get maintenanceOfflineBody => 'Vérifiez votre connexion, puis réessayez. Rien n\'a été perdu.';

  @override
  String watchingSeason(int number) {
    return 'Vous regardez la saison $number';
  }

  @override
  String get minimizeTrailer => 'Réduire la bande-annonce';

  @override
  String get expandTrailer => 'Agrandir la bande-annonce';

  @override
  String get playTrailer => 'Lire la bande-annonce';

  @override
  String get pauseTrailer => 'Mettre la bande-annonce en pause';

  @override
  String get enterFullscreen => 'Plein écran';

  @override
  String get exitFullscreen => 'Quitter le plein écran';
}
