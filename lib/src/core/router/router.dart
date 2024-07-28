import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:legal_referral_admin/src/features/attorney/presentation/pages/ads_page.dart';
import 'package:legal_referral_admin/src/features/attorney/presentation/pages/attorney_page.dart';
import 'package:legal_referral_admin/src/features/attorney/presentation/pages/faq_page.dart';
import 'package:legal_referral_admin/src/features/attorney/presentation/pages/referrals_page.dart';
import 'package:legal_referral_admin/src/features/authentication/presentation/pages/login_page.dart';
import 'package:legal_referral_admin/src/features/users/presentation/pages/users_page.dart';
import 'package:legal_referral_admin/src/features/verification/presentation/pages/verification_page.dart';

// import 'package:legal_referral_admin/src/features/authentication/presentation/pages/login_page.dart';

final _rootNavigatorKey = GlobalKey<NavigatorState>(debugLabel: 'parent');

const _routeAnimationDuration = 1;

class AppRouter {
  GoRouter router = GoRouter(
    navigatorKey: _rootNavigatorKey,
    initialLocation: '/verification',
    // initialLocation: '/login',
    routes: [
      GoRoute(
        path: '/login',
        name: LoginPage.name,
        parentNavigatorKey: _rootNavigatorKey,
        pageBuilder: (context, state) => CustomTransitionPage(
          child: const LoginPage(),
          transitionDuration: const Duration(
            seconds: _routeAnimationDuration,
          ),
          transitionsBuilder: (_, a, __, c) =>
              FadeTransition(opacity: a, child: c),
        ),
      ),
      GoRoute(
        path: '/verification',
        name: VerificationPage.name,
        parentNavigatorKey: _rootNavigatorKey,
        pageBuilder: (context, state) => CustomTransitionPage(
          child: const VerificationPage(currentIndex: 0),
          transitionDuration: const Duration(
            seconds: _routeAnimationDuration,
          ),
          transitionsBuilder: (_, a, __, c) =>
              FadeTransition(opacity: a, child: c),
        ),
      ),
      GoRoute(
        path: '/attorneys',
        name: AttorneyPage.name,
        parentNavigatorKey: _rootNavigatorKey,
        pageBuilder: (context, state) => CustomTransitionPage(
          child: const AttorneyPage(
            currentIndex: 1,
          ),
          transitionDuration: const Duration(
            seconds: _routeAnimationDuration,
          ),
          transitionsBuilder: (_, a, __, c) =>
              FadeTransition(opacity: a, child: c),
        ),
      ),
      GoRoute(
        path: '/referrals',
        name: ReferralsPage.name,
        parentNavigatorKey: _rootNavigatorKey,
        pageBuilder: (context, state) => CustomTransitionPage(
          child: const ReferralsPage(
            currentIndex: 2,
          ),
          transitionDuration: const Duration(
            seconds: _routeAnimationDuration,
          ),
          transitionsBuilder: (_, a, __, c) =>
              FadeTransition(opacity: a, child: c),
        ),
      ),
      GoRoute(
        path: '/ads',
        name: AdsPage.name,
        parentNavigatorKey: _rootNavigatorKey,
        pageBuilder: (context, state) => CustomTransitionPage(
          child: const AdsPage(
            currentIndex: 3,
          ),
          transitionDuration: const Duration(
            seconds: _routeAnimationDuration,
          ),
          transitionsBuilder: (_, a, __, c) =>
              FadeTransition(opacity: a, child: c),
        ),
      ),
      GoRoute(
        path: '/faq',
        name: FaqPage.name,
        parentNavigatorKey: _rootNavigatorKey,
        pageBuilder: (context, state) => CustomTransitionPage(
          child: const FaqPage(
            currentIndex: 4,
          ),
          transitionDuration: const Duration(
            seconds: _routeAnimationDuration,
          ),
          transitionsBuilder: (_, a, __, c) =>
              FadeTransition(opacity: a, child: c),
        ),
      ),
      GoRoute(
        path: '/users',
        name: UsersPage.name,
        parentNavigatorKey: _rootNavigatorKey,
        pageBuilder: (context, state) => CustomTransitionPage(
          child: const UsersPage(
            currentIndex: 5,
          ),
          transitionDuration: const Duration(
            seconds: _routeAnimationDuration,
          ),
          transitionsBuilder: (_, a, __, c) =>
              FadeTransition(opacity: a, child: c),
        ),
      ),
    ],
    debugLogDiagnostics: true,
  );
}
