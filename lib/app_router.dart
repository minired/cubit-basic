import 'package:auto_route/auto_route.dart';
import 'package:flutter/material.dart';
import 'presentation/tabs/tabs_page.dart';
import 'presentation/dashboard/dashboard_page.dart';
import 'presentation/search/search_page.dart';
import 'presentation/favorites/favorites_page.dart';
import 'presentation/scanner/scanner_page.dart';
import 'presentation/detail/detail_page.dart';
import 'presentation/books/books_page.dart';
import 'presentation/book_detail/book_detail_page.dart';

part 'app_router.gr.dart';

@AutoRouterConfig(replaceInRouteName: 'Page,Route')
class AppRouter extends RootStackRouter {
  @override
  RouteType get defaultRouteType => const RouteType.adaptive();

  @override
  List<AutoRoute> get routes => [
    AutoRoute(
      page: TabsRoute.page,
      initial: true,
      children: [
        AutoRoute(page: DashboardRoute.page, initial: true),
        AutoRoute(page: SearchRoute.page),
        AutoRoute(page: FavoritesRoute.page),
        AutoRoute(page: BooksRoute.page),
        AutoRoute(page: ScannerRoute.page),
      ],
    ),
    AutoRoute(page: DetailRoute.page),
    AutoRoute(page: BookDetailRoute.page),
  ];
}