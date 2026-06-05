part of 'create_bloc.dart';

abstract class CreateEvent extends Equatable {
  const CreateEvent();

  @override
  List<Object?> get props => [];
}

class SelectCategoryEvent extends CreateEvent {
  final String categoryId;
  const SelectCategoryEvent(this.categoryId);

  @override
  List<Object?> get props => [categoryId];
}

class SelectSubCategoryEvent extends CreateEvent {
  final String subCategoryId;
  const SelectSubCategoryEvent(this.subCategoryId);

  @override
  List<Object?> get props => [subCategoryId];
}

class UpdateFieldValueEvent extends CreateEvent {
  final String fieldId;
  final dynamic value;
  const UpdateFieldValueEvent({required this.fieldId, required this.value});

  @override
  List<Object?> get props => [fieldId, value];
}

class SubmitFormEvent extends CreateEvent {
  const SubmitFormEvent();
}

class GoBackEvent extends CreateEvent {
  const GoBackEvent();
}

class ResetCreateFormEvent extends CreateEvent {
  const ResetCreateFormEvent();
}
