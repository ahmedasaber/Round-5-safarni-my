
import 'dart:developer';

import 'package:dio/dio.dart';
import 'package:safarni/features/home/data/datasources/favorite_local_data_source.dart';
import 'package:safarni/features/home/data/models/available_tours_model.dart';
import 'package:safarni/features/search/data/datasource/search_remote_data_source.dart';

import '../../../../core/helpers/dummy_data.dart';

class SearchRemoteDataSourceImpl extends SearchRemoteDataSource {
  final Dio dio;
  final FavoriteLocalDataSource favoriteLocalDataSource;

  SearchRemoteDataSourceImpl({
    required this.dio,
    required this.favoriteLocalDataSource,
  });

  /*
  @override
  Future<List<TourModel>> fetchSearchedTours({
    required String query,
    required String location,
    required String minPrice,
    required String maxPrice,
    required String minRate,
    required String sortedBy,
  }) async {
    try {
      Response response = await dio.get(
        'http://round5-safarnia.huma-volve.com/api/tours?search=$query&location=$location&sort_by=$sortedBy&min_price=$minPrice&max_price=$maxPrice&min_rating=$minRate',
      );
      if (response.statusCode == 200) {
        final List data = response.data['data'];
        List<TourModel> toursList = data
            .map((searchedTour) => TourModel.fromJson(searchedTour))
            .toList();
        final Set favIds = favoriteLocalDataSource.favIds;
        for (var tour in toursList) {
          if (favIds.contains(tour.id)) {
            tour.isFav = true;
          }
        }
        return toursList;
      } else {
        throw Exception('Failed to load the Searched Tours');
      }
    } on Exception {
      throw Exception('Response Failed');
    }
  }*/

  @override
  Future<List<TourModel>> fetchSearchedTours({
    required String query,
    required String location,
    required String minPrice,
    required String maxPrice,
    required String minRate,
    required String sortedBy,
  }) async {
    try {
      // 👇 1. خُد نسخة من الداتا
      List<TourModel> results = List.from(toursDummyData);

      // 👇 2. Search by title
      if (query.isNotEmpty) {
        results = results
            .where((tour) =>
              tour.title.toLowerCase().contains(query.toLowerCase()) ||
              tour.location.toLowerCase().contains(query.toLowerCase())
            ).toList();
      }

      // 👇 3. Filter by location
      if (location.isNotEmpty) {
        results = results
            .where((tour) =>
                tour.location.toLowerCase().contains(location.toLowerCase()))
            .toList();
      }

      // 👇 4. Filter by price
      final double minP = double.tryParse(minPrice) ?? 0;
      final double maxP = double.tryParse(maxPrice) ?? 8500;

      results = results
          .where((tour) =>
              tour.price >= minP && tour.price <= maxP)
          .toList();

      // 👇 5. Filter by rating
      final double minR = double.tryParse(minRate) ?? 0;

      results =
          results.where((tour) => tour.rating >= minR).toList();

      log('sortedBy $sortedBy');

      // 👇 6. Sorting
      switch (sortedBy) {
        case 'price low':
          results.sort((a, b) => a.price.compareTo(b.price));
          break;
        case 'price high':
          results.sort((a, b) => b.price.compareTo(a.price));
          break;
        case 'biggest':
          results.sort((a, b) {
            final ratingCompare = b.rating.compareTo(a.rating);
            if (ratingCompare != 0) {
              return ratingCompare;
            }
            return a.price.compareTo(b.price);
          });
          break;
        case 'MostReviewed':
          results.sort((a, b) => b.views.compareTo(a.views));
          break;
      }

      // 👇 7. Favorite handling
      final favIds = favoriteLocalDataSource.favIds;
      for (var tour in results) {
        tour.isFav = favIds.contains(tour.id);
      }

      return results;
    } catch (e) {
      throw Exception('Search using dummy data failed');
    }
  }
}

