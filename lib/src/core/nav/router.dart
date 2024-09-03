import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:legal_referral_admin/src/core/nav/nav.dart';
import 'package:legal_referral_admin/src/features/admin_users/presentation/presentation.dart';
import 'package:legal_referral_admin/src/features/attorney/presentation/presentation.dart';
import 'package:legal_referral_admin/src/features/auth/presentation/presentation.dart';
import 'package:legal_referral_admin/src/features/faq/presentation/presentation.dart';
import 'package:legal_referral_admin/src/features/license_verification/presentation/presentation.dart';
import 'package:legal_referral_admin/src/features/referrals/presentation/presentation.dart';

final _rootNavigatorKey = GlobalKey<NavigatorState>(debugLabel: 'parent');

const _routeAnimationDuration = 1;

class AppRouter {
  GoRouter router = GoRouter(
    navigatorKey: _rootNavigatorKey,
    initialLocation: '/',
    routes: [
      GoRoute(
        path: '/',
        name: SplashPage.name,
        parentNavigatorKey: _rootNavigatorKey,
        pageBuilder: (context, state) => CustomTransitionPage(
          child: const SplashPage(),
          transitionDuration: const Duration(
            seconds: _routeAnimationDuration,
          ),
          transitionsBuilder: (_, a, __, c) =>
              FadeTransition(opacity: a, child: c),
        ),
      ),
      GoRoute(
        path: '/signin',
        name: SignInPage.name,
        parentNavigatorKey: _rootNavigatorKey,
        pageBuilder: (context, state) => CustomTransitionPage(
          child: const SignInPage(),
          transitionDuration: const Duration(
            seconds: _routeAnimationDuration,
          ),
          transitionsBuilder: (_, a, __, c) =>
              FadeTransition(opacity: a, child: c),
        ),
      ),
      GoRoute(
        path: RouteConstants.verification,
        name: LicenseVerificationPage.name,
        parentNavigatorKey: _rootNavigatorKey,
        pageBuilder: (context, state) => CustomTransitionPage(
          child: const RootLayout(
            currentIndex: 0,
            child: LicenseVerificationPage(
              currentIndex: 0,
            ),
          ),
          transitionDuration: const Duration(
            seconds: _routeAnimationDuration,
          ),
          transitionsBuilder: (_, a, __, c) =>
              FadeTransition(opacity: a, child: c),
        ),
      ),
      GoRoute(
        path: RouteConstants.attorneys,
        name: AttorneyPage.name,
        parentNavigatorKey: _rootNavigatorKey,
        pageBuilder: (context, state) => CustomTransitionPage(
          child: const RootLayout(
            currentIndex: 1,
            child: AttorneyPage(),
          ),
          transitionDuration: const Duration(
            seconds: _routeAnimationDuration,
          ),
          transitionsBuilder: (_, a, __, c) =>
              FadeTransition(opacity: a, child: c),
        ),
      ),
      GoRoute(
        path: RouteConstants.referrals,
        name: ReferralsPage.name,
        parentNavigatorKey: _rootNavigatorKey,
        pageBuilder: (context, state) => CustomTransitionPage(
          child: const RootLayout(
            currentIndex: 2,
            child: ReferralsPage(
              currentIndex: 2,
            ),
          ),
          transitionDuration: const Duration(
            seconds: _routeAnimationDuration,
          ),
          transitionsBuilder: (_, a, __, c) =>
              FadeTransition(opacity: a, child: c),
        ),
      ),
      GoRoute(
        path: RouteConstants.ads,
        name: AdsPage.name,
        parentNavigatorKey: _rootNavigatorKey,
        pageBuilder: (context, state) => CustomTransitionPage(
          child: const RootLayout(
            currentIndex: 3,
            child: AdsPage(),
          ),
          transitionDuration: const Duration(
            seconds: _routeAnimationDuration,
          ),
          transitionsBuilder: (_, a, __, c) =>
              FadeTransition(opacity: a, child: c),
        ),
      ),
      GoRoute(
        path: RouteConstants.faq,
        name: FAQPage.name,
        parentNavigatorKey: _rootNavigatorKey,
        pageBuilder: (context, state) => CustomTransitionPage(
          child: const RootLayout(
            currentIndex: 4,
            child: FAQPage(),
          ),
          transitionDuration: const Duration(
            seconds: _routeAnimationDuration,
          ),
          transitionsBuilder: (_, a, __, c) =>
              FadeTransition(opacity: a, child: c),
        ),
        routes: [
          GoRoute(
            path: 'add-faq',
            name: AddFAQpage.name,
            parentNavigatorKey: _rootNavigatorKey,
            pageBuilder: (context, state) => CustomTransitionPage(
              child: RootLayout(
                currentIndex: 4,
                child: AddFAQpage(
                  args: state.extra as AddFaqPageArgs,
                ),
              ),
              transitionDuration: const Duration(
                seconds: _routeAnimationDuration,
              ),
              transitionsBuilder: (_, a, __, c) =>
                  FadeTransition(opacity: a, child: c),
            ),
          ),
        ],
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
