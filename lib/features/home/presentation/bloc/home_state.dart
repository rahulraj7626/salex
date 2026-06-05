import 'package:equatable/equatable.dart';
import 'package:salex/core/domain/entities/listing.dart';

abstract class HomeState extends Equatable {
  const HomeState();

  @override
  List<Object?> get props => [];
}

class HomeLoading extends HomeState {}

class HomeLoaded extends HomeState {
  final List<Listing> listings;

  const HomeLoaded({required this.listings});

  @override
  List<Object?> get props => [listings];
}

class HomeError extends HomeState {
  final String message;

  const HomeError(this.message);

  @override
  List<Object?> get props => [message];
}
