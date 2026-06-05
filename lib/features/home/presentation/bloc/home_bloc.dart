import 'dart:convert';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:salex/core/data/models/listing_model.dart';

import 'home_event.dart';
import 'home_state.dart';

class HomeBloc extends Bloc<HomeEvent, HomeState> {
  HomeBloc() : super(HomeLoading()) {
    on<LoadListingsEvent>(_onLoadListings);
    on<DeleteListingEvent>(_onDeleteListing);
  }

  Future<void> _onLoadListings(
    LoadListingsEvent event,
    Emitter<HomeState> emit,
  ) async {
    emit(HomeLoading());
    try {
      final prefs = await SharedPreferences.getInstance();
      final jsonStr = prefs.getString('listings');
      if (jsonStr == null || jsonStr.isEmpty) {
        emit(const HomeLoaded(listings: []));
        return;
      }

      final decodedList = json.decode(jsonStr) as List;
      final listings = decodedList
          .map((item) => ListingModel.fromJson(item as Map<String, dynamic>))
          .toList();

      // Sort by newest first
      listings.sort((a, b) => b.createdAt.compareTo(a.createdAt));

      emit(HomeLoaded(listings: listings));
    } catch (e) {
      emit(HomeError('Failed to load listings: ${e.toString()}'));
    }
  }

  Future<void> _onDeleteListing(
    DeleteListingEvent event,
    Emitter<HomeState> emit,
  ) async {
    if (state is! HomeLoaded) return;

    try {
      final prefs = await SharedPreferences.getInstance();
      final jsonStr = prefs.getString('listings');
      if (jsonStr == null || jsonStr.isEmpty) return;

      final decodedList = json.decode(jsonStr) as List;
      final listings = decodedList
          .map((item) => ListingModel.fromJson(item as Map<String, dynamic>))
          .toList();

      final updatedList = listings.where((l) => l.id != event.id).toList();
      final encodedList = updatedList.map((l) => l.toJson()).toList();

      await prefs.setString('listings', json.encode(encodedList));

      add(const LoadListingsEvent());
    } catch (e) {
      // Could emit an error state here, but for simplicity we'll just reload
      add(const LoadListingsEvent());
    }
  }
}
