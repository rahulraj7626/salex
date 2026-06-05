import 'package:equatable/equatable.dart';

abstract class HomeEvent extends Equatable {
  const HomeEvent();

  @override
  List<Object> get props => [];
}

class LoadListingsEvent extends HomeEvent {
  const LoadListingsEvent();
}

class DeleteListingEvent extends HomeEvent {
  final String id;

  const DeleteListingEvent(this.id);

  @override
  List<Object> get props => [id];
}
