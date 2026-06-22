import 'package:movies/data/database/models/database_models.dart';
import 'package:movies/data/database/database_interface.dart';
import 'package:movies/data/database/drift/movie_database.dart';

class DriftDatabase implements IDatabase {
  final MovieDatabase movieDatabase = MovieDatabase();

  DriftDatabase();

  @override
  Future deleteDatabase() async {}

  DBFavorite _mapFavorite(DriftFavoriteData favorite) {
    return DBFavorite(
      id: favorite.id,
      movieId: favorite.movieId,
      backdropPath: favorite.backdropPath,
      posterPath: favorite.posterPath,
      favorite: favorite.favorite,
      popularity: favorite.popularity,
      releaseDate: favorite.releaseDate,
      title: favorite.title,
      overview: favorite.overview,
    );
  }

  @override
  Future<List<DBFavorite>> getFavorites() async {
    final favorites =
        await movieDatabase.select(movieDatabase.driftFavorite).get();

    return favorites.map(_mapFavorite).toList();
  }

  @override
  Stream<List<DBFavorite>> streamFavorites() {
    return movieDatabase.select(movieDatabase.driftFavorite).watch().map(
          (favorites) => favorites.map(_mapFavorite).toList(),
        );
  }

  @override
  Future saveFavorite(DBFavorite favorite) async {
    await (movieDatabase.delete(movieDatabase.driftFavorite)
          ..where((tbl) => tbl.movieId.equals(favorite.movieId)))
        .go();

    await movieDatabase.into(movieDatabase.driftFavorite).insert(
          DriftFavoriteCompanion.insert(
            movieId: favorite.movieId,
            backdropPath: favorite.backdropPath,
            posterPath: favorite.posterPath,
            favorite: favorite.favorite,
            popularity: favorite.popularity,
            releaseDate: favorite.releaseDate,
            title: favorite.title,
            overview: favorite.overview,
          ),
        );
  }

  @override
  Future<bool> removeFavorite(int id) async {
    final deletedById = await (movieDatabase.delete(movieDatabase.driftFavorite)
          ..where((tbl) => tbl.id.equals(id)))
        .go();

    if (deletedById > 0) {
      return true;
    }

    final deletedByMovieId =
        await (movieDatabase.delete(movieDatabase.driftFavorite)
              ..where((tbl) => tbl.movieId.equals(id)))
            .go();

    return deletedByMovieId > 0;
  }

  @override
  Future<List<DBMovieGenre>> getGenres() async {
    final genres = await movieDatabase.managers.driftGenre.get();
    final dbGenres = <DBMovieGenre>[];

    for (final genre in genres) {
      dbGenres.add(
        DBMovieGenre(
          id: genre.id,
          remoteId: genre.remoteId,
          name: genre.name,
        ),
      );
    }

    return dbGenres;
  }

  @override
  Future saveGenres(List<DBMovieGenre> genres) async {
    for (final genre in genres) {
      movieDatabase.managers.driftGenre.create(
        (x) => DriftGenreData(
          id: genre.id,
          remoteId: genre.remoteId,
          name: genre.name,
        ),
      );
    }
  }

  @override
  Future<DBConfiguration?> getMovieConfiguration() async {
    final images = await movieDatabase.managers.driftConfigurationImages.get();
    final dbImages = <DBConfigurationImages>[];

    for (final image in images) {
      dbImages.add(
        DBConfigurationImages(
          baseUrl: image.baseUrl,
          secureBaseUrl: image.secureBaseUrl,
          backdropSizes: image.backdropSizes.split(','),
          logoSizes: image.logoSizes.split(','),
          posterSizes: image.posterSizes.split(','),
          profileSizes: image.profileSizes.split(','),
          stillSizes: image.stillSizes.split(','),
        ),
      );
    }

    if (dbImages.isEmpty) {
      return null;
    }

    return DBConfiguration(
      id: 1,
      images: dbImages[0],
      changeKeys: [],
    );
  }

  @override
  Future<DBConfiguration?> getMovieConfigurationById(int id) async {
    return getMovieConfiguration();
  }

  @override
  Future saveMovieConfiguration(DBConfiguration configuration) async {
    movieDatabase.managers.driftConfigurationImages.create(
      (x) => DriftConfigurationImagesCompanion.insert(
        baseUrl: configuration.images.baseUrl,
        secureBaseUrl: configuration.images.secureBaseUrl,
        backdropSizes: configuration.images.backdropSizes.join(','),
        logoSizes: configuration.images.logoSizes.join(','),
        posterSizes: configuration.images.posterSizes.join(','),
        profileSizes: configuration.images.profileSizes.join(','),
        stillSizes: configuration.images.stillSizes.join(','),
      ),
    );
  }
}