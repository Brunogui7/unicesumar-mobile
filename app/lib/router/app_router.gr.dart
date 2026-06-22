// dart format width=80
// GENERATED CODE - DO NOT MODIFY BY HAND

// **************************************************************************
// AutoRouterGenerator
// **************************************************************************

// ignore_for_file: type=lint
// coverage:ignore-file

part of 'app_router.dart';

/// generated route for
/// [CatalogoPage]
class CatalogoRoute extends PageRouteInfo<void> {
  const CatalogoRoute({List<PageRouteInfo>? children})
    : super(CatalogoRoute.name, initialChildren: children);

  static const String name = 'CatalogoRoute';

  static PageInfo page = PageInfo(
    name,
    builder: (data) {
      return const CatalogoPage();
    },
  );
}

/// generated route for
/// [DetalhesPage]
class DetalhesRoute extends PageRouteInfo<DetalhesRouteArgs> {
  DetalhesRoute({
    Key? key,
    required FilmeItem filme,
    List<PageRouteInfo>? children,
  }) : super(
         DetalhesRoute.name,
         args: DetalhesRouteArgs(key: key, filme: filme),
         initialChildren: children,
       );

  static const String name = 'DetalhesRoute';

  static PageInfo page = PageInfo(
    name,
    builder: (data) {
      final args = data.argsAs<DetalhesRouteArgs>();
      return DetalhesPage(key: args.key, filme: args.filme);
    },
  );
}

class DetalhesRouteArgs {
  const DetalhesRouteArgs({this.key, required this.filme});

  final Key? key;

  final FilmeItem filme;

  @override
  String toString() {
    return 'DetalhesRouteArgs{key: $key, filme: $filme}';
  }
}
