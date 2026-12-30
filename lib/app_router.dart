import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:super_clean/home_page.dart';
import 'package:super_clean/login_page.dart';
import 'package:super_clean/main_scaffold.dart';
import 'package:super_clean/nav_tab.dart';
import 'package:super_clean/pricing_plan_page.dart';
import 'package:super_clean/settings_page.dart';
import 'package:super_clean/sign_up.dart';

final appRouter = GoRouter(
  initialLocation: NavTabs.home.path,

  routes: [
    GoRoute(name: '/login', path: 'login', builder: (_, _) => LoginPage()),

    GoRoute(name: '/signUp', path: 'SignUp', builder: (_, _) => SignUpPage()),

    ShellRoute(
      builder: (context, state, child) => MainScaffold(state:state ,child: child),
      routes: [
        GoRoute(
          name: NavTabs.home.name,
          path: NavTabs.home.path,
          builder: (_, _) => HomePage(),
        ),
        GoRoute(
          name: NavTabs.history.name,
          path: NavTabs.history.path,
          builder: (_, _) => HomePage(),
        ),
        GoRoute(
          name: NavTabs.pricePlan.name,
          path: NavTabs.pricePlan.path,
          builder: (_, _) => PricingPlanPage(),
        ),
        GoRoute(
          name: NavTabs.profile.name,
          path: NavTabs.profile.path,
          builder: (_, _) => SettingsPage(),
        ),
      ],
    ),
  ],
);
