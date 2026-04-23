import 'l10n/generated/app_localizations.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:firebase_crashlytics/firebase_crashlytics.dart';
import 'package:flutter/foundation.dart' show PlatformDispatcher;
import 'package:flutter/material.dart';
import 'package:flutter_localizations/flutter_localizations.dart';
import 'package:provider/provider.dart';
import 'package:workmanager/workmanager.dart';

import 'core/services/log_service.dart';
import 'navigation/app_router.dart';
import 'providers/locale_provider.dart';
import 'providers/prompt_provider.dart';
import 'providers/profile_stats_provider.dart';
import 'providers/snippet_provider.dart';
import 'services/auth_service_consolidated.dart';
import 'services/cloud_sync_service.dart';
import 'services/firebase_service.dart';
import 'services/local_storage_service.dart';
import 'theme/glass_theme.dart';
import 'providers/theme_provider.dart';
import 'package:firebase_core/firebase_core.dart';
import 'package:flutter_facebook_auth/flutter_facebook_auth.dart';
import 'package:flutter/foundation.dart' show kIsWeb;
import 'package:flutter_dotenv/flutter_dotenv.dart';

@pragma('vm:entry-point')
void callbackDispatcher() {
  Workmanager().executeTask((task, inputData) async {
    try {
      // On initialise Firebase en arrière-plan pour les tâches de fond
      await FirebaseService.initialize();
      
      // Obtenir l'utilisateur actuel via FirebaseAuth (qui a dû restaurer sa session)
      final user = FirebaseAuth.instance.currentUser;
      final uid = user?.uid ?? 'anonymous';
      
      if (task == 'sync_prompts' || task == 'background_sync') {
        debugPrint('[Workmanager] Synchronisation en arrière-plan démarrée pour $uid');
        await CloudSyncService.instance.syncAllToCloud(uid);
      }
      
      debugPrint('[Workmanager] Tâche de fond exécutée : $task');
      return Future.value(true);
    } catch (e) {
      debugPrint('[Workmanager] Erreur tâche de fond : $e');
      return Future.value(false);
    }
  });
}

void main() async {
  // Désactiver le check de validité Provider (AVANT toute initialisation)
  Provider.debugCheckInvalidValueType = null;

  WidgetsFlutterBinding.ensureInitialized();

  // Initialisation en parallèle des services indépendants
  final initResults = await Future.wait([
    dotenv.load(fileName: ".env").then((_) => true).catchError((e) {
      debugPrint('[Main] Erreur chargement .env: $e');
      return false;
    }),
    FirebaseService.initialize().then((_) => true).catchError((e) {
      debugPrint('[Main] Erreur critique lors de l\'initialisation Firebase: $e');
      return false;
    }),
  ]);

  final dotenvSuccess = initResults[0];
  final firebaseSuccess = initResults[1];

  // Initialisation Facebook pour le Web (dépend de dotenv)
  if (kIsWeb && dotenvSuccess) {
    try {
      await FacebookAuth.i.webAndDesktopInitialize(
        appId: dotenv.get('FACEBOOK_APP_ID', fallback: '963682749539485'),
        cookie: true,
        xfbml: true,
        version: "v15.0",
      );
    } catch (e) {
      debugPrint('[Main] Erreur initialisation Facebook Web: $e');
    }
  }

  // Initialisation de Workmanager (après Firebase)
  try {
    await Workmanager().initialize(callbackDispatcher);
  } catch (e) {
    debugPrint('[Main] Erreur initialisation Workmanager: $e');
  }

  // Firebase: Crashlytics capture les erreurs Flutter
  if (firebaseSuccess && Firebase.apps.isNotEmpty) {
    try {
      FlutterError.onError = FirebaseCrashlytics.instance.recordFlutterFatalError;

      // Firebase: ajouté — Erreurs async hors Flutter
      PlatformDispatcher.instance.onError = (error, stack) {
        FirebaseCrashlytics.instance.recordError(error, stack, fatal: true);
        return true;
      };
    } catch (e) {
      debugPrint('[Main] Erreur lors de la configuration Crashlytics: $e');
    }
  } else {
    debugPrint('[Main] Crashlytics non activé car Firebase n\'est pas prêt');
  }

  runApp(const PromptExpertApp());
}

class PromptExpertApp extends StatefulWidget {
  const PromptExpertApp({super.key});

  @override
  State<PromptExpertApp> createState() => _PromptExpertAppState();
}

class _PromptExpertAppState extends State<PromptExpertApp> {
  late Future<IAuthService> _initializationFuture;

  @override
  void initState() {
    super.initState();
    // Correction P01 : On stocke le future pour éviter les ré-initialisations au rebuild
    _initializationFuture = _initializeApp();
  }

  @override
  void didChangeDependencies() {
    super.didChangeDependencies();
    // Pre-cache du logo APK pour éviter le scintillement au premier affichage
    precacheImage(const AssetImage('assets/logo.jpg'), context);
  }

  Future<IAuthService> _initializeApp() async {
    LogService.info('Démarrage de l\'initialisation applicative...');
    
    // Initialisation du stockage local
    await LocalStorageService.instance.initialize();
    LogService.debug('Stockage local initialisé');

    // Initialisation du service d'authentification
    final authService = AuthServiceConsolidated();
    await authService.initialize();
    LogService.info('Utilisation du service d\'authentification Firebase');

    LogService.info('Initialisation réussie.');
    return authService;
  }

  @override
  Widget build(BuildContext context) {
    return FutureBuilder<IAuthService>(
      future: _initializationFuture,
      builder: (context, snapshot) {
        if (snapshot.connectionState == ConnectionState.waiting) {
          return _buildLoadingScreen();
        }

        if (snapshot.hasError) {
          LogService.error('Erreur lors de l\'initialisation', error: snapshot.error);
          return _buildErrorScreen(snapshot.error.toString());
        }

        // Succès ou Erreur (avec fallback demo dans le data)
        final authService =
            snapshot.data ?? AuthServiceConsolidated();
        return _buildApp(authService);
      },
    );
  }

  Widget _buildLoadingScreen() {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      home: Scaffold(
        backgroundColor: const Color(0xFF0A0A1A),
        body: Center(
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              _buildLogo(),
              const SizedBox(height: 32),
              const SizedBox(
                width: 40,
                height: 40,
                child: CircularProgressIndicator(
                  color: Color(0xFF00D2FF),
                  strokeWidth: 3,
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildLogo() {
    return Container(
      width: 100,
      height: 100,
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(24),
        boxShadow: [
          BoxShadow(
            color: const Color(0xFF00D2FF).withValues(alpha: 0.3),
            blurRadius: 20,
            offset: const Offset(0, 8),
          ),
        ],
      ),
      child: ClipRRect(
        borderRadius: BorderRadius.circular(24),
        child: Image.asset(
          'assets/logo.jpg',
          fit: BoxFit.cover,
          errorBuilder: (context, error, stackTrace) => Container(
            color: const Color(0xFF00D2FF),
            child: const Icon(Icons.auto_awesome, color: Colors.white, size: 40),
          ),
        ),
      ),
    );
  }

  Widget _buildErrorScreen(String error) {
    return MaterialApp(
      home: Scaffold(
        backgroundColor: const Color(0xFF0A0A1A),
        body: Padding(
          padding: const EdgeInsets.all(40),
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              const Icon(Icons.error_outline, color: Colors.redAccent, size: 60),
              const SizedBox(height: 24),
              const Text(
                'Échec de l\'initialisation',
                style: TextStyle(color: Colors.white, fontSize: 20, fontWeight: FontWeight.bold),
              ),
              const SizedBox(height: 12),
              Text(error, textAlign: TextAlign.center, style: const TextStyle(color: Colors.white54)),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildApp(IAuthService authService) {
    return MultiProvider(
      providers: [
        ChangeNotifierProvider<IAuthService>.value(value: authService),
        ChangeNotifierProvider(create: (_) => LocaleProvider()),
        ChangeNotifierProxyProvider<IAuthService, PromptProvider>(
          create: (_) => PromptProvider(),
          update: (_, auth, promptProvider) {
            final uid = auth.currentUser?.uid ?? 'anonymous';
            promptProvider!.loadStats(uid);
            return promptProvider;
          },
        ),
        ChangeNotifierProxyProvider<IAuthService, ProfileStatsProvider>(
          create: (_) => ProfileStatsProvider(),
          update: (_, auth, statsProvider) {
            final uid = auth.currentUser?.uid ?? 'anonymous';
            statsProvider!.syncProfileStats(uid);
            return statsProvider;
          },
        ),
        ChangeNotifierProvider(create: (_) => SnippetProvider()),
        ChangeNotifierProvider(create: (_) => ThemeProvider()),
      ],
      child: Consumer2<LocaleProvider, ThemeProvider>(
        builder: (context, localeProvider, themeProvider, child) {
          return MaterialApp.router(
            title: 'Prompt Expert',
            debugShowCheckedModeBanner: false,
            // Clé nécessaire pour forcer Flutter à reconstruire le thème globalement
            key: ValueKey(themeProvider.currentStyle),
            theme: GlassTheme.lightGlassTheme,
            routerConfig: createAppRouter(authService),
            locale: localeProvider.currentLocale,
            supportedLocales: const [
              Locale('fr'),
              Locale('en'),
              Locale('es'),
              Locale('ar'),
              Locale('de'),
              Locale('it'),
              Locale('pt'),
              Locale('zh'),
            ],
            localizationsDelegates: const [
              AppLocalizations.delegate,
              GlobalMaterialLocalizations.delegate,
              GlobalWidgetsLocalizations.delegate,
              GlobalCupertinoLocalizations.delegate,
            ],
          );
        },
      ),
    );
  }
}
