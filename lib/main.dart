import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:google_fonts/google_fonts.dart';

import 'pages/home.dart';
import 'pages/searchexplore.dart';
import 'pages/businessdetail.dart';
import 'pages/favorites.dart';
import 'pages/featuredcarrouselmarquee.dart';
import 'pages/aboutbetim.dart';
import 'pages/privacypolicy.dart';
import 'pages/umkmregistration.dart';
import 'pages/map_view.dart';
import 'components/main_screen.dart';

import 'package:provider/provider.dart';
import 'providers/app_provider.dart';

void main() {
  runApp(
    MultiProvider(
      providers: [
        ChangeNotifierProvider(create: (_) => AppProvider()),
      ],
      child: const BeTim(),
    ),
  );
}

class BeTim extends StatefulWidget {
  const BeTim({super.key});

  static final ValueNotifier<ThemeMode> themeNotifier =
      ValueNotifier(ThemeMode.light);

  @override
  State<BeTim> createState() => _BeTimState();
}

class _BeTimState extends State<BeTim> {
  @override
  Widget build(BuildContext context) {
    final router = GoRouter(
      initialLocation: HomeWidget.routePath,
      routes: [
        ShellRoute(
          builder: (context, state, child) {
            return MainScreen(child: child);
          },
          routes: [
            GoRoute(
              name: HomeWidget.routeName,
              path: HomeWidget.routePath,
              builder: (context, state) => const HomeWidget(),
            ),
            GoRoute(
              name: SearchExploreWidget.routeName,
              path: SearchExploreWidget.routePath,
              builder: (context, state) => const SearchExploreWidget(),
            ),
            GoRoute(
              name: FavoritesWidget.routeName,
              path: FavoritesWidget.routePath,
              builder: (context, state) => const FavoritesWidget(),
            ),
            GoRoute(
              name: AboutBeTimWidget.routeName,
              path: AboutBeTimWidget.routePath,
              builder: (context, state) => const AboutBeTimWidget(),
            ),
          ],
        ),
        GoRoute(
          name: BusinessDetailWidget.routeName,
          path: BusinessDetailWidget.routePath,
          builder: (context, state) => BusinessDetailWidget(
            id: state.uri.queryParameters['id'],
          ),
        ),
        GoRoute(
          name: 'MapView',
          path: '/mapView',
          builder: (context, state) => const MapViewWidget(),
        ),
        GoRoute(
          name: FeaturedCarouselMarqueeWidget.routeName,
          path: FeaturedCarouselMarqueeWidget.routePath,
          builder: (context, state) => const FeaturedCarouselMarqueeWidget(),
        ),
        GoRoute(
          name: PrivacyPolicyWidget.routeName,
          path: PrivacyPolicyWidget.routePath,
          builder: (context, state) => const PrivacyPolicyWidget(),
        ),
        GoRoute(
          name: UMKMRegistrationWidget.routeName,
          path: UMKMRegistrationWidget.routePath,
          builder: (context, state) => const UMKMRegistrationWidget(),
        ),
      ],
    );

    return ValueListenableBuilder<ThemeMode>(
      valueListenable: BeTim.themeNotifier,
      builder: (_, ThemeMode currentMode, __) {
        return MaterialApp.router(
          title: 'BeTim',
          debugShowCheckedModeBanner: false,
          themeMode: currentMode,
          theme: ThemeData(
            colorScheme: ColorScheme.fromSeed(
              seedColor: const Color(0xFF0D9488),
              brightness: Brightness.light,
            ),
            useMaterial3: true,
            textTheme: GoogleFonts.poppinsTextTheme(),
          ),
          darkTheme: ThemeData(
            colorScheme: ColorScheme.fromSeed(
              seedColor: const Color(0xFF0D9488),
              brightness: Brightness.dark,
            ),
            useMaterial3: true,
            textTheme: GoogleFonts.poppinsTextTheme(),
          ),
          routerConfig: router,
        );
      },
    );
  }
}
