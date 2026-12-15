// ignore: unused_import
import 'package:intl/intl.dart' as intl;
import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for Spanish Castilian (`es`).
class AppLocalizationsEs extends AppLocalizations {
  AppLocalizationsEs([String locale = 'es']) : super(locale);

  @override
  String welcomeUser(String username) {
    return '¡Bienvenido, $username !';
  }

  @override
  String get authLogin => 'Iniciar sesión';

  @override
  String get authRegister => 'Crear cuenta';

  @override
  String get authEmail => 'Correo electrónico';

  @override
  String get authPassword => 'Contraseña';

  @override
  String get authForgotPassword => '¿Olvidaste tu contraseña?';

  @override
  String get authResetPassword => 'Restablecer contraseña';

  @override
  String get authResetPasswordSuccess => 'La contraseña se ha restablecido correctamente';

  @override
  String get authResetPasswordError => 'Error al restablecer la contraseña';

  @override
  String get authSignInWith => 'O iniciar sesión con';

  @override
  String get authLogout => 'Cerrar sesión';

  @override
  String get popular => 'POPULAR';

  @override
  String get nowPlaying => 'EN CARTELERA';

  @override
  String get topRated => 'MEJOR VALORADAS';

  @override
  String get upcoming => 'PRÓXIMAMENTE';

  @override
  String get trending => 'TEDENCIAS';

  @override
  String get search => 'Buscar';

  @override
  String get searchHint => 'Busca una película o serie...';

  @override
  String get searchHistory => 'Historial de búsqueda';

  @override
  String get clearHistory => 'Borrar historial';

  @override
  String get about => 'Acerca de';

  @override
  String get cast => 'Reparto';

  @override
  String get similar => 'Similar';

  @override
  String get recommended => 'Recomendado';

  @override
  String get reviews => 'Reseñas';

  @override
  String get seasons => 'Temporadas';

  @override
  String get episodes => 'Episodios';

  @override
  String get network => 'Cadena';

  @override
  String get productionCompany => 'Productora';

  @override
  String get movieGenres => 'Géneros de películas';

  @override
  String get tvGenres => 'Géneros de series';

  @override
  String get all => 'Todo';

  @override
  String get movies => 'Películas';

  @override
  String get tvShows => 'Series';

  @override
  String get originalTitle => 'Título original';

  @override
  String get releaseDate => 'Fecha de estreno';

  @override
  String get runtime => 'Duración';

  @override
  String get status => 'Estado';

  @override
  String get language => 'Idioma';

  @override
  String get budget => 'Presupuesto';

  @override
  String get revenue => 'Ingresos';

  @override
  String get overview => 'Descripción';

  @override
  String get storyLine => 'Historia';

  @override
  String get noDescriptionAvailable => 'No hay descripción disponible';

  @override
  String get less => 'Menos';

  @override
  String get more => 'Más';

  @override
  String get geners => 'Géneros';

  @override
  String get countries => 'Países';

  @override
  String get informations => 'Información';

  @override
  String get trailers => 'Trailers';

  @override
  String get profile => 'Perfil';

  @override
  String get theme => 'Tema';

  @override
  String get system => 'Sistema';

  @override
  String get light => 'Claro';

  @override
  String get dark => 'Oscuro';

  @override
  String get favorites => 'Favoritos';

  @override
  String get myProfile => 'Mi perfil';

  @override
  String get noItemsFound => 'No hay elementos disponibles';

  @override
  String get retry => 'Reintentar';

  @override
  String get noInternetConnection => 'No hay conexión a internet';

  @override
  String nofavorites(String type) {
    return 'No hay $type en favoritos';
  }

  @override
  String startAddingYourFavorite(String type) {
    return 'Comienza a agregar tu $type favorita';
  }

  @override
  String get noTrailersAvailable => 'No hay trailers disponibles';

  @override
  String get noSeasonsAvailable => 'No hay temporadas disponibles';

  @override
  String get noEpisodesAvailable => 'No hay episodios disponibles';

  @override
  String get noReviewsAvailable => 'No hay reseñas disponibles';

  @override
  String get signInHint => 'Inicia sesión para sincronizar tus películas y series favoritas y usar más características';

  @override
  String get airingToday => 'EN EMISIÓN HOY';

  @override
  String get discover => 'Descubrir';

  @override
  String get genreAction => 'Acción';

  @override
  String get genreAdventure => 'Aventura';

  @override
  String get genreAnimation => 'Animación';

  @override
  String get genreComedy => 'Comedia';

  @override
  String get genreCrime => 'Crimen';

  @override
  String get genreDocumentary => 'Documental';

  @override
  String get genreDrama => 'Drama';

  @override
  String get genreFamily => 'Familiar';

  @override
  String get genreFantasy => 'Fantasía';

  @override
  String get genreHistory => 'Historia';

  @override
  String get genreHorror => 'Horroría';

  @override
  String get genreMusic => 'Música';

  @override
  String get genreMystery => 'Misterio';

  @override
  String get genreRomance => 'Romántico';

  @override
  String get genreSciFi => 'Ciencia Ficción';

  @override
  String get genreTvMovie => 'Película de TV';

  @override
  String get genreThriller => 'Suspense';

  @override
  String get genreWar => 'Guerra';

  @override
  String get genreWestern => 'Western';

  @override
  String get genreActionAdventure => 'Acción y Aventura';

  @override
  String get genreKids => 'Niños';

  @override
  String get genreNews => 'Noticias';

  @override
  String get genreReality => 'Realidad';

  @override
  String get genreSciFiFantasy => 'Ciencia Ficción y Fantasía';

  @override
  String get genreSoap => 'Soap Opera';

  @override
  String get genreTalk => 'Conversación';

  @override
  String get genreWarPolitics => 'Guerra y Política';

  @override
  String get parts => 'Partes';

  @override
  String get seeAll => 'Ver todo';

  @override
  String get sortBy => 'Ordenar por';

  @override
  String get sortPopularityDesc => 'Más popular';

  @override
  String get sortPopularityAsc => 'Menos popular';

  @override
  String get sortRatingDesc => 'Mejor valorado';

  @override
  String get sortRatingAsc => 'Menos valorado';

  @override
  String get sortReleaseDateDesc => 'Más reciente';

  @override
  String get sortReleaseDateAsc => 'Más antiguo';

  @override
  String get sortRevenueDesc => 'Mayor ingreso';

  @override
  String get sortRevenueAsc => 'Menor ingreso';

  @override
  String get sortVoteCountDesc => 'Más votos';

  @override
  String get sortVoteCountAsc => 'Menos votos';

  @override
  String get sortFirstAirDateDesc => 'Más reciente';

  @override
  String get sortFirstAirDateAsc => 'Más antiguo';

  @override
  String get sortVoteAverageDesc => 'Mejor valorado';

  @override
  String get sortVoteAverageAsc => 'Menos valorado';

  @override
  String get home => 'Inicio';

  @override
  String get applyFilters => 'Aplicar';

  @override
  String get clearFilters => 'Limpiar';

  @override
  String get collections => 'Colecciones';

  @override
  String get cartoons => 'Dibujos animados';

  @override
  String get anime => 'Anime';

  @override
  String get maifa => 'Mafia';

  @override
  String get marvel => 'Marvel';

  @override
  String get year => 'Año';

  @override
  String get rating => 'Valoración';

  @override
  String get min => 'min';

  @override
  String get cartoonDescreption => 'Diversión colorida, risas acogedoras y vibraciones puras.';

  @override
  String get mafiaDescreption => 'Poder, lealtad, traición: historias del inframundo.';

  @override
  String get animeDescreption => 'Mundos épicos, emociones profundas y batallas inolvidables.';

  @override
  String get marvelDescreption => 'Héroes, villanos y locura multiversal: todo en un solo lugar.';

  @override
  String get logoutSuccessfully => 'Se cerró la sesión correctamente';

  @override
  String get backOnline => 'Conectado a internet';

  @override
  String durationFormat(int hours, int minutes) {
    return '${hours}h ${minutes}m';
  }

  @override
  String get duration => 'Duración';

  @override
  String noFavoritesContentType(String type) {
    return 'No hay $type en favoritos';
  }

  @override
  String get statusReleased => 'Estrenada';

  @override
  String get statusEnded => 'Finalizada';

  @override
  String get statusReturningSeries => 'En emisión';

  @override
  String get statusInProduction => 'En producción';

  @override
  String get statusCanceled => 'Cancelada';

  @override
  String get statusUnknown => 'Desconocido';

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
  String get onboardingTitle1 => 'Encuentra Tu Próxima Obsesión';

  @override
  String get onboardingDesc1 => 'Descubre películas en tendencia y series adictivas en segundos.';

  @override
  String get onboardingTitle2 => 'Mantén Tus Favoritos Cerca';

  @override
  String get onboardingDesc2 => 'Guarda las películas y series que amas en tu lista personal.';

  @override
  String get onboardingTitle3 => 'Mira Antes de Decidir';

  @override
  String get onboardingDesc3 => 'Consulta tráilers, calificaciones y reseñas antes de darle play.';

  @override
  String get onboardingTitle0 => 'Tu próxima obsesión cinematográfica comienza aquí.';

  @override
  String get loginSuccessfully => 'Se cerró la sesión correctamente';

  @override
  String get loginFailed => 'Fallo al iniciar sesión';

  @override
  String get loginTagline => 'Inicia sesión para mantener tu lista de favoritos';

  @override
  String get signWithGoogle => 'Inicia sesión con Google';

  @override
  String get noResultsFound => 'No se encontraron resultados';

  @override
  String get somethingWentWrong => 'Algo salió mal';

  @override
  String get removeFromFavorites => 'Eliminar de favoritos';

  @override
  String get share => 'Compartir';

  @override
  String get unknown => 'Desconocido';

  @override
  String get guestStars => 'Estrellas Invitadas';

  @override
  String get lastEpisode => 'Último Episodio';

  @override
  String get nextEpisode => 'Próximo Episodio';

  @override
  String get firstAirDate => 'Fecha de Emisión';

  @override
  String get lastAirDate => 'Fecha de Emisión';

  @override
  String get totalTime => 'Tiempo Total';

  @override
  String get noHistoryFound => 'No hay Historial';

  @override
  String get noActors => 'No hay Actores';

  @override
  String get noEpisodes => 'No hay Episodios';

  @override
  String get noSeasons => 'No hay Temporadas';

  @override
  String get episode => 'Episodio';

  @override
  String get pushNotifications => 'Push Notifications';

  @override
  String get getStarted => 'Comenzar';

  @override
  String get startExplore => 'Explorar';

  @override
  String get continueButton => 'Continuar';

  @override
  String get deleteAccount => 'Eliminar Cuenta';

  @override
  String get areYouSureYouWantToDelete => '¿Eliminar tu cuenta?';

  @override
  String get thisActionCannotBeUndone => 'Tus favoritos se eliminarán permanentemente';

  @override
  String get loginAgainToContinue => 'Por favor, inicia sesión de nuevo para continuar';

  @override
  String get cancel => 'Cancelar';

  @override
  String get accountDeleted => 'Cuenta eliminada exitosamente';

  @override
  String get delete => 'Eliminar';

  @override
  String get privacySettings => 'Ajustes de privacidad';

  @override
  String get byContinue => 'Al continuar, aceptas nuestros ';

  @override
  String get terms => 'Términos';

  @override
  String get and => 'y';

  @override
  String get privacyPolicy => 'Política de Privacidad';

  @override
  String get lightOut => 'Light Out';

  @override
  String get dim => 'Dim';

  @override
  String get genres => 'Géneros';

  @override
  String get discoverSearchHint => 'Buscar una película o serie';

  @override
  String get exploreCollections => 'Explora mundos, historias y franquicias.';

  @override
  String get pickAMood => 'Elige un estado de ánimo';

  @override
  String get moodEscapeReality => 'Escapar de la realidad';

  @override
  String get moodLaughOutLoud => 'Reír a carcajadas';

  @override
  String get moodSolveTheMystery => 'Resolver el misterio';

  @override
  String get moodThoughtProvoking => 'Para reflexionar';

  @override
  String get moodAdrenalineRush => 'Subidón de adrenalina';

  @override
  String get moodFamilyTime => 'Tiempo en familia';

  @override
  String get collectionCartoons => 'Dibujos animados';

  @override
  String get collectionMafia => 'Mafia';

  @override
  String get collectionAnime => 'Anime';

  @override
  String get collectionMarvel => 'Marvel';

  @override
  String get collectionCartoonsDescription => 'Diversión colorida, risas acogedoras y buen ambiente';

  @override
  String get collectionMafiaDescription => 'Poder, lealtad y traición: historias del mundo criminal.';

  @override
  String get collectionAnimeDescription => 'Mundos épicos, emociones profundas y batallas inolvidables.';

  @override
  String get collectionMarvelDescription => 'Héroes, villanos y caos multiversal en un solo lugar.';

  @override
  String get country => 'País';

  @override
  String get company => 'Compañía';

  @override
  String get anonymous => 'Anónimo';

  @override
  String get video => 'Vídeo';

  @override
  String get movie => 'Película';

  @override
  String get series => 'Serie';

  @override
  String get sortRecentlyAdded => 'Añadido recientemente';

  @override
  String get sortTitleAZ => 'Título de A a Z';

  @override
  String get sortHighestRated => 'Mejor valorados';

  @override
  String get sortNewestRelease => 'Estreno más reciente';

  @override
  String get information => 'Información';

  @override
  String get homeForYou => 'Para ti';

  @override
  String get upcomingMovies => 'Próximas películas';

  @override
  String get onTheAir => 'En emisión';

  @override
  String get inTheatersNow => 'Ahora en cines';

  @override
  String get allTimeFavorites => 'Favoritos de todos los tiempos';

  @override
  String get popularActors => 'Actores populares';

  @override
  String get acting => 'Interpretación';

  @override
  String get updateDownloadedSuccessfully => '¡Actualización descargada correctamente!';

  @override
  String get restart => 'Reiniciar';

  @override
  String get searchEmptyMessage => 'No encontramos nada que coincida con tu búsqueda. Prueba otro título o revisa la ortografía.';

  @override
  String get searchHistoryEmptyTitle => 'Encuentra tu próximo favorito';

  @override
  String get searchHistoryEmptyMessage => 'Busca películas y series para descubrir algo que merezca la pena ver.';

  @override
  String get searchAllHint => 'Buscar películas, series y actores...';

  @override
  String get history => 'Historial';

  @override
  String get clearAll => 'Borrar todo';

  @override
  String get clear => 'Borrar';

  @override
  String get back => 'Atrás';

  @override
  String get welcomeTagline => 'Encuentra qué ver y no te pierdas ningún estreno';

  @override
  String get welcomeDescription => 'Películas y series de tendencia, con un recordatorio el día del estreno.';

  @override
  String get profileAccount => 'Cuenta';

  @override
  String get yourData => 'Tus datos';

  @override
  String get preferences => 'Preferencias';

  @override
  String get supportLegal => 'Ayuda y legal';

  @override
  String get clearRecentHistory => 'Borrar historial reciente';

  @override
  String get notifications => 'Notificaciones';

  @override
  String get rateMovify => 'Valorar Movify';

  @override
  String get sendFeedback => 'Enviar comentarios';

  @override
  String get systemDefault => 'Predeterminado del sistema';

  @override
  String get guestMode => 'Modo invitado';

  @override
  String get guestSyncDescription => 'Inicia sesión para sincronizar tus favoritos y datos';

  @override
  String get signIn => 'Iniciar sesión';

  @override
  String get movieFan => 'Amante del cine';

  @override
  String get clearViewingHistoryTitle => '¿Borrar el historial de visualización?';

  @override
  String get clearViewingHistoryDescription => 'Esto eliminará de este dispositivo los títulos que has visto recientemente. Tus favoritos y el historial de búsqueda no se verán afectados.';

  @override
  String get viewingHistoryCleared => 'Historial de visualización borrado';

  @override
  String get clearViewingHistoryFailed => 'No se pudo borrar el historial de visualización';

  @override
  String get deleteAccountTitle => '¿Eliminar tu cuenta?';

  @override
  String get deleteAccountDescription => 'Tu cuenta y tus favoritos sincronizados se eliminarán permanentemente. Esta acción no se puede deshacer.';

  @override
  String get signOutTitle => '¿Cerrar sesión en Movify?';

  @override
  String get signOutDescription => 'Tus favoritos seguirán guardados en tu cuenta. Vuelve a iniciar sesión cuando quieras para verlos en este dispositivo o en otro.';

  @override
  String get version => 'Versión';

  @override
  String get developedBy => 'Desarrollado por';

  @override
  String get legal => 'LEGAL';

  @override
  String get credits => 'CRÉDITOS';

  @override
  String get tmdbAttribution => 'Este producto utiliza la API de TMDB, pero no está respaldado ni certificado por TMDB.';

  @override
  String get darkMode => 'Modo oscuro';

  @override
  String get lightMode => 'Modo claro';

  @override
  String get appearance => 'Apariencia';

  @override
  String get comingUpForYou => 'Tus próximos recordatorios';

  @override
  String get notificationSettings => 'Ajustes de notificaciones';

  @override
  String get reminderRemoved => 'Recordatorio eliminado';

  @override
  String get undo => 'Deshacer';

  @override
  String get announcements => 'Anuncios';

  @override
  String get releases => 'Estrenos';

  @override
  String get announcementsDescription => 'Novedades y noticias importantes. Como mucho, unas pocas al mes.';

  @override
  String get reminders => 'Recordatorios';

  @override
  String get remindersDescription => 'Estrenos sobre los que quieres recibir un recordatorio.';

  @override
  String get favoritedTitles => 'Títulos favoritos';

  @override
  String get favoritesDescription => 'Próximas películas y nuevos episodios de tus favoritos.';

  @override
  String get noRemindersYet => 'Aún no hay recordatorios';

  @override
  String get noRemindersDescription => 'Pulsa «Recordármelo» en una próxima película o episodio y aparecerá aquí.';

  @override
  String get couldNotLoadAnnouncements => 'No se pudieron cargar los anuncios';

  @override
  String get noAnnouncementsYet => 'Aún no hay anuncios';

  @override
  String get noReleasesYet => 'Aún no hay estrenos';

  @override
  String get today => 'Hoy';

  @override
  String get tomorrow => 'Mañana';

  @override
  String get thisWeek => 'Esta semana';

  @override
  String get later => 'Más adelante';

  @override
  String get alreadyOut => 'Ya estrenados';

  @override
  String get notificationsOff => 'Las notificaciones están desactivadas';

  @override
  String get turnOn => 'Activar';

  @override
  String get notificationsBlocked => 'Las notificaciones están bloqueadas';

  @override
  String get dismiss => 'Descartar';

  @override
  String get notificationsBlockedDescription => 'No recibirás recordatorios hasta que los permitas en los ajustes del teléfono.';

  @override
  String get openPhoneSettings => 'Abrir ajustes del teléfono';

  @override
  String get getRemindedWhenReleased => 'Recibe un aviso cuando se estrene';

  @override
  String get notificationPermissionDescription => 'Activa las notificaciones para avisarte cuando se estrene el próximo episodio o una película. Nada más.';

  @override
  String get openSettings => 'Abrir ajustes';

  @override
  String get allowNotifications => 'Permitir notificaciones';

  @override
  String get notNow => 'Ahora no';

  @override
  String get at => 'A las';

  @override
  String get reminderTimeDescription => 'Hora de todos los recordatorios.';

  @override
  String get remindMe => 'Recordármelo';

  @override
  String get reminderTimingDescription => 'Cuándo avisarte antes de un estreno.';

  @override
  String get onTheDay => 'El día del estreno';

  @override
  String get oneDayBefore => '1 día antes';

  @override
  String get notificationsAreOff => 'Las notificaciones están desactivadas';

  @override
  String get remindersAreOff => 'Los recordatorios están desactivados';

  @override
  String notifyOnDateAtTime(String date, String time) {
    return 'Te avisaremos el $date a las $time';
  }

  @override
  String reminderTimePassed(String time) {
    return 'La hora del recordatorio ya pasó ($time)';
  }

  @override
  String get change => 'Cambiar';

  @override
  String outOnDate(String date) {
    return 'Estrenado el $date';
  }

  @override
  String get outToday => 'Estrenado hoy';

  @override
  String get movieType => 'Película';

  @override
  String get seriesType => 'Serie';

  @override
  String episodeType(String season, String episode) {
    return 'Serie · Episodio T$season E$episode';
  }

  @override
  String get following => 'Siguiendo';

  @override
  String nextEpisodeLabel(String season, String episode) {
    return 'Siguiente: T$season E$episode';
  }

  @override
  String get signInBenefitTitle => 'Mantén tus favoritos a salvo';

  @override
  String get signInBenefitDescription => 'Inicia sesión para respaldar tus películas y series y usarlas en todos tus dispositivos.';

  @override
  String get signInBenefitBackup => 'Respalda tus favoritos';

  @override
  String get signInBenefitDevices => 'Úsalos en cada dispositivo';

  @override
  String get signInBenefitReminders => 'Tus recordatorios se quedan en este teléfono';

  @override
  String get noKeywordsFound => 'No se encontraron palabras clave';

  @override
  String get noKeywordsMessage => 'Prueba buscar temas generales como \"space\", \"zombie\" o \"heist\".';

  @override
  String get noPeopleFound => 'No se encontraron personas';

  @override
  String get noPeopleMessage => 'Revisa la ortografía del nombre del actor o director.';

  @override
  String get recentlyViewed => 'Vistos recientemente';

  @override
  String get nothingViewedYet => 'Nada visto aún';

  @override
  String get nothingViewedDescription => 'Las películas y series que abras aparecerán aquí.';

  @override
  String get view => 'Ver';

  @override
  String get signInToBackThemUp => 'Inicia sesión para respaldarlos';

  @override
  String get originalLanguage => 'Idioma original';

  @override
  String get popularity => 'Popularidad';

  @override
  String get totalRuntime => 'Duración total';

  @override
  String get castAndCrew => 'Reparto y equipo';

  @override
  String get episodeNotAvailable => 'Episodio no disponible';

  @override
  String get playTrailer => 'Reproducir tráiler';

  @override
  String get close => 'Cerrar';

  @override
  String get lastAired => 'Última emisión';

  @override
  String lastAiredEpisode(String code, String name) {
    return 'Última emisión: $code $name';
  }

  @override
  String get allEpisodes => 'Todos los episodios';

  @override
  String get showAllEpisodes => 'Mostrar todos los episodios';

  @override
  String episodeNumber(int number) {
    return 'Episodio $number';
  }

  @override
  String get oldest => 'Más antiguos';

  @override
  String get newest => 'Más recientes';

  @override
  String get savedOnPhone => 'Guardado en el teléfono';

  @override
  String get synced => 'Sincronizado';

  @override
  String get mediaType => 'Tipo';

  @override
  String get studios => 'Estudios';

  @override
  String get networks => 'Cadenas';

  @override
  String get selected => 'Seleccionado';

  @override
  String get moviesAndSeries => 'Películas y series';

  @override
  String get people => 'Personas';

  @override
  String get keywords => 'Palabras clave';

  @override
  String get reset => 'Restablecer';

  @override
  String get favoritesEmptyTitle => 'Tu colección empieza aquí';

  @override
  String get favoritesEmptyDescription => 'Guarda tus películas y series favoritas y encuéntralas todas en un solo lugar';

  @override
  String get browseMovies => 'Explorar películas';

  @override
  String get browseSeries => 'Explorar series';

  @override
  String get sortAscending => 'De menor a mayor (Ascendente)';

  @override
  String get sortDescending => 'De mayor a menor (Descendente)';

  @override
  String get sortByPopularity => 'Ordenar por popularidad';

  @override
  String get sortByUserRating => 'Ordenar por calificación';

  @override
  String get oldestFirst => 'Más antiguos primero';

  @override
  String get newestFirst => 'Más recientes primero';

  @override
  String get sortByReleaseDate => 'Ordenar por fecha de estreno';

  @override
  String get lowestBoxOfficeFirst => 'Menor recaudación primero (↑)';

  @override
  String get highestBoxOfficeFirst => 'Mayor recaudación primero (↓)';

  @override
  String get sortByBoxOffice => 'Ordenar por taquilla';

  @override
  String favoritesOnlyOnPhone(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count favoritos están solo en este teléfono',
      one: '1 favorito está solo en este teléfono',
    );
    return '$_temp0';
  }

  @override
  String get reminderOn => 'Recordatorio activado';

  @override
  String get comingSoon => 'Próximamente';

  @override
  String inDays(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'en $count días',
      one: 'en 1 día',
    );
    return '$_temp0';
  }

  @override
  String releasesCountdown(String date, String countdown) {
    return 'Estreno $date · $countdown';
  }

  @override
  String seasonNumber(int number) {
    return 'Temporada $number';
  }

  @override
  String seasonsCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count Temporadas',
      one: '1 Temporada',
    );
    return '$_temp0';
  }

  @override
  String episodesCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count Episodios',
      one: '1 Episodio',
    );
    return '$_temp0';
  }

  @override
  String get errorRequestCancelled => 'La solicitud fue cancelada. Por favor, inténtalo de nuevo.';

  @override
  String get errorConnectionTimeout => 'Se agotó el tiempo de conexión. Por favor, inténtalo de nuevo.';

  @override
  String get errorSendTimeout => 'Se agotó el tiempo al enviar la solicitud. Por favor, inténtalo de nuevo.';

  @override
  String get errorReceiveTimeout => 'El servidor tardó demasiado en responder. Por favor, inténtalo de nuevo.';

  @override
  String get errorBadCertificate => 'No se pudo verificar la conexión segura. Por favor, inténtalo de nuevo.';

  @override
  String get errorNoInternet => 'Sin conexión a internet. Por favor, inténtalo de nuevo.';

  @override
  String get errorSomethingWentWrong => 'Algo salió mal. Por favor, inténtalo de nuevo.';

  @override
  String get errorServer => 'Error del servidor. Por favor, inténtalo más tarde.';

  @override
  String get errorContentNotFound => 'Contenido no encontrado. Por favor, inténtalo de nuevo.';

  @override
  String get errorAuthMethodRequired => 'Por favor, usa un método de inicio de sesión para continuar.';

  @override
  String get errorWeakPassword => 'La contraseña es demasiado débil.';

  @override
  String get errorEmailInUse => 'Ya existe una cuenta con ese correo electrónico.';

  @override
  String get errorUserNotFound => 'No se encontró ningún usuario con ese correo electrónico.';

  @override
  String get errorWrongPassword => 'Contraseña incorrecta para ese usuario.';

  @override
  String get errorAuthFailed => 'Error de autenticación. Por favor, inténtalo de nuevo.';

  @override
  String get forceUpdateTitle => 'Actualiza para seguir descubriendo.';

  @override
  String get forceUpdateBody => 'Esta versión ya no es compatible. Actualiza para mantener sincronizadas tus listas, recordatorios y favoritos.';

  @override
  String get forceUpdateButton => 'Actualizar ahora';

  @override
  String get maintenanceTitle => 'En mantenimiento.';

  @override
  String get maintenanceDefaultBody => 'Estamos realizando tareas de mantenimiento. Por favor, vuelve pronto.';

  @override
  String get tryAgain => 'Intentar de nuevo';

  @override
  String get whatsNewTitle => 'Novedades en Movify';

  @override
  String get whatsNewNotificationsTitle => 'Bandeja de notificaciones';

  @override
  String get whatsNewNotificationsSubtitle => 'Anuncios y alertas de estrenos en un solo lugar, con contador en vivo en la campana.';

  @override
  String get whatsNewBarTitle => 'Un nuevo diseño renovado';

  @override
  String get whatsNewBarSubtitle => 'Pantallas rediseñadas, navegación más fluida y una experiencia más limpia en toda la app.';

  @override
  String get whatsNewRemindersTitle => 'Recordatorios de estrenos';

  @override
  String get whatsNewRemindersSubtitle => 'Programa recordatorios para próximas películas y episodios; te avisaremos en cuanto se estrenen.';

  @override
  String get whatsNewGotIt => 'Entendido';

  @override
  String get whatsNewMenuTitle => 'Novedades';

  @override
  String get maintenanceOfflineTitle => 'Sin conexión.';

  @override
  String get maintenanceOfflineBody => 'Revisa tu conexión e inténtalo de nuevo. No se ha perdido nada.';

  @override
  String watchingSeason(int number) {
    return 'Viendo temporada $number';
  }

  @override
  String get minimizeTrailer => 'Minimizar tráiler';

  @override
  String get expandTrailer => 'Ampliar tráiler';

  @override
  String get playTrailer => 'Reproducir tráiler';

  @override
  String get pauseTrailer => 'Pausar tráiler';

  @override
  String get enterFullscreen => 'Pantalla completa';

  @override
  String get exitFullscreen => 'Salir de pantalla completa';
}
