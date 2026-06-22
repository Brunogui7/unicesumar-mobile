import 'package:auto_route/auto_route.dart';
import 'package:flutter/material.dart';

import '../models/filme_item.dart';
import '../screens/catalogo_page.dart';
import '../screens/detalhes_page.dart';

part 'app_router.gr.dart';

@AutoRouterConfig()
class AppRouter extends RootStackRouter {
  @override
  List<AutoRoute> get routes => [
        AutoRoute(page: CatalogoRoute.page, initial: true),
        AutoRoute(page: DetalhesRoute.page),
      ];
}