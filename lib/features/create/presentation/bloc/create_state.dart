part of 'create_bloc.dart';

class CreateState extends Equatable {
  final int step; // 1, 2, 3
  final String? selectedCategory;
  final String? selectedSubCategory;
  final Map<String, dynamic> selections;
  final Map<String, String> errors;
  final bool isSaving;
  final bool saveSuccess;

  const CreateState({
    this.step = 1,
    this.selectedCategory,
    this.selectedSubCategory,
    this.selections = const {},
    this.errors = const {},
    this.isSaving = false,
    this.saveSuccess = false,
  });

  CreateState copyWith({
    int? step,
    String? Function()? selectedCategory,
    String? Function()? selectedSubCategory,
    Map<String, dynamic>? selections,
    Map<String, String>? errors,
    bool? isSaving,
    bool? saveSuccess,
  }) {
    return CreateState(
      step: step ?? this.step,
      selectedCategory: selectedCategory != null
          ? selectedCategory()
          : this.selectedCategory,
      selectedSubCategory: selectedSubCategory != null
          ? selectedSubCategory()
          : this.selectedSubCategory,
      selections: selections ?? this.selections,
      errors: errors ?? this.errors,
      isSaving: isSaving ?? this.isSaving,
      saveSuccess: saveSuccess ?? this.saveSuccess,
    );
  }

  @override
  List<Object?> get props => [
    step,
    selectedCategory,
    selectedSubCategory,
    selections,
    errors,
    isSaving,
    saveSuccess,
  ];
}
