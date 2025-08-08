import 'package:provider/provider.dart';
import 'package:flutter/gestures.dart';
import 'package:flutter/material.dart';

import 'package:flutter_localizations/flutter_localizations.dart';
import 'package:flutter_web_plugins/url_strategy.dart';
// FIREBASE COMPLETAMENTE REMOVIDO - APP SIN AUTENTICACIÓN
// import 'auth/firebase_auth/firebase_user_provider.dart';
import 'auth/firebase_auth/auth_util.dart';
// import 'backend/firebase/firebase_config.dart';

import 'flutter_flow/flutter_flow_util.dart';
import 'package:font_awesome_flutter/font_awesome_flutter.dart';
// import 'services/whisky_hybrid_service.dart';
import 'index.dart';

void main() async {
  WidgetsFlutterBinding.ensureInitialized();
  GoRouter.optionURLReflectsImperativeAPIs = true;
  usePathUrlStrategy();

  // await initFirebase(); // FIREBASE REMOVIDO

  // Inicializar servicio híbrido de whisky (base de datos + OpenAI)
  // FÁCIL ROLLBACK: Comentar esta línea para deshabilitar la base de datos
  // await WhiskyHybridService.initialize();

  final appState = FFAppState(); // Initialize FFAppState
  await appState.initializePersistedState();

  runApp(ChangeNotifierProvider(create: (context) => appState, child: MyApp()));
}

class MyApp extends StatefulWidget {
  // This widget is the root of your application.
  @override
  State<MyApp> createState() => _MyAppState();

  static _MyAppState of(BuildContext context) =>
      context.findAncestorStateOfType<_MyAppState>()!;
}

class MyAppScrollBehavior extends MaterialScrollBehavior {
  @override
  Set<PointerDeviceKind> get dragDevices => {
        PointerDeviceKind.touch,
        PointerDeviceKind.mouse,
      };
}

class _MyAppState extends State<MyApp> {
  ThemeMode _themeMode = ThemeMode.system;

  late AppStateNotifier _appStateNotifier;
  late GoRouter _router;
  String getRoute([RouteMatch? routeMatch]) {
    final RouteMatch lastMatch =
        routeMatch ?? _router.routerDelegate.currentConfiguration.last;
    final RouteMatchList matchList = lastMatch is ImperativeRouteMatch
        ? lastMatch.matches
        : _router.routerDelegate.currentConfiguration;
    return matchList.uri.toString();
  }

  List<String> getRouteStack() =>
      _router.routerDelegate.currentConfiguration.matches
          .map((e) => getRoute(e))
          .toList();

  // FIREBASE COMPLETAMENTE REMOVIDO - Sin autenticación

  @override
  void initState() {
    super.initState();

    _appStateNotifier = AppStateNotifier.instance;
    _router = createRouter(_appStateNotifier);

    // FIREBASE COMPLETAMENTE REMOVIDO - Sin autenticación
    // Inicializar usuario por defecto para que la app funcione sin autenticación
    _appStateNotifier.update(currentUser!);

    Future.delayed(
      Duration(milliseconds: 1000),
      () => _appStateNotifier.stopShowingSplashImage(),
    );
  }

  @override
  void dispose() {
    // FIREBASE COMPLETAMENTE REMOVIDO - Sin suscripciones que cancelar
    super.dispose();
  }

  void setThemeMode(ThemeMode mode) => safeSetState(() {
        _themeMode = mode;
      });

  @override
  Widget build(BuildContext context) {
    return MaterialApp.router(
      debugShowCheckedModeBanner: false,
      title: 'Whiskaner',
      scrollBehavior: MyAppScrollBehavior(),
      localizationsDelegates: [
        GlobalMaterialLocalizations.delegate,
        GlobalWidgetsLocalizations.delegate,
        GlobalCupertinoLocalizations.delegate,
      ],
      supportedLocales: const [Locale('en', '')],
      theme: ThemeData(brightness: Brightness.light, useMaterial3: false),
      themeMode: _themeMode,
      routerConfig: _router,
    );
  }
}

class NavBarPage extends StatefulWidget {
  NavBarPage({
    Key? key,
    this.initialPage,
    this.page,
    this.disableResizeToAvoidBottomInset = false,
  }) : super(key: key);

  final String? initialPage;
  final Widget? page;
  final bool disableResizeToAvoidBottomInset;

  @override
  _NavBarPageState createState() => _NavBarPageState();
}

/// This is the private State class that goes with NavBarPage.
class _NavBarPageState extends State<NavBarPage> {
  String _currentPageName = 'Whibot';
  late Widget? _currentPage;

  @override
  void initState() {
    super.initState();
    _currentPageName = widget.initialPage ?? _currentPageName;
    _currentPage = widget.page;
  }

  @override
  Widget build(BuildContext context) {
    final tabs = {
      'Landing': LandingWidget(),
      'PhotoScan': PhotoScanWidget(),
      'WriteName': WriteNameWidget(),
      'Whibot': WhibotWidget(),
      'Blog': BlogListPage(),
      // 'News': WhiskyNewsPage(), // Temporalmente deshabilitado
      'Cocktails': CocktailsPage(),
      'Cigars': CigarsPage(),
      // 'ImaScan': ImaScanWidget(),
    };
    final currentIndex = tabs.keys.toList().indexOf(_currentPageName);

    return Scaffold(
      resizeToAvoidBottomInset: !widget.disableResizeToAvoidBottomInset,
      body: _currentPage ?? tabs[_currentPageName],
      bottomNavigationBar: BottomNavigationBar(
        currentIndex: currentIndex,
        onTap: (i) => safeSetState(() {
          _currentPage = null;
          _currentPageName = tabs.keys.toList()[i];
        }),
        backgroundColor: Color(0xFFDA8320),
        selectedItemColor: Color(0xFFEDEE16),
        unselectedItemColor: Color(0x8A000000),
        showSelectedLabels: true,
        showUnselectedLabels: true,
        type: BottomNavigationBarType.fixed,
        items: <BottomNavigationBarItem>[
          BottomNavigationBarItem(
            icon: Icon(Icons.home_outlined, size: 18.0),
            label: 'HOME',
            tooltip: '',
          ),
          BottomNavigationBarItem(
            icon: Icon(Icons.camera_alt, size: 18.0),
            label: 'SCAN',
            tooltip: '',
          ),
          BottomNavigationBarItem(
            icon: FaIcon(FontAwesomeIcons.penAlt, size: 18.0),
            label: 'WRITE',
            tooltip: '',
          ),
          BottomNavigationBarItem(
            icon: FaIcon(FontAwesomeIcons.robot, size: 18.0),
            label: 'CHAT',
            tooltip: '',
          ),
          BottomNavigationBarItem(
            icon: FaIcon(FontAwesomeIcons.book, size: 18.0),
            label: 'BLOG',
            tooltip: '',
          ),
          // BottomNavigationBarItem(
          //   icon: Icon(Icons.article_outlined, size: 18.0),
          //   label: 'NEWS',
          //   tooltip: '',
          // ), // Temporalmente deshabilitado
          BottomNavigationBarItem(
            icon: Icon(Icons.local_bar, size: 18.0),
            label: 'COCKTAILS',
            tooltip: '',
          ),
          BottomNavigationBarItem(
            icon: Icon(Icons.smoking_rooms, size: 18.0),
            label: 'CIGARS',
            tooltip: '',
          ),
          // BottomNavigationBarItem(
          //   icon: Icon(
          //     Icons.image_search,
          //     size: 24.0,
          //   ),
          //   label: 'IMASCAN',
          //   tooltip: '',
          // )
        ],
      ),
    );
  }
}
