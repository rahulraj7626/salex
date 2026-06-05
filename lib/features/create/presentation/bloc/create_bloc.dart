import 'dart:convert';

import 'package:equatable/equatable.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:salex/core/constants/listing/create_form_fields.dart';
import 'package:salex/core/data/models/listing_model.dart';
import 'package:shared_preferences/shared_preferences.dart';

part 'create_event.dart';
part 'create_state.dart';

class CreateBloc extends Bloc<CreateEvent, CreateState> {
  CreateBloc() : super(const CreateState()) {
    on<SelectCategoryEvent>(_onSelectCategory);
    on<SelectSubCategoryEvent>(_onSelectSubCategory);
    on<UpdateFieldValueEvent>(_onUpdateFieldValue);
    on<SubmitFormEvent>(_onSubmitForm);
    on<GoBackEvent>(_onGoBack);
    on<ResetCreateFormEvent>(_onResetCreateForm);
  }

  void _onSelectCategory(SelectCategoryEvent event, Emitter<CreateState> emit) {
    emit(
      state.copyWith(
        step: 2,
        selectedCategory: () => event.categoryId,
        selectedSubCategory: () => null,
        selections: const {},
        errors: const {},
        saveSuccess: false,
      ),
    );
  }

  void _onSelectSubCategory(
    SelectSubCategoryEvent event,
    Emitter<CreateState> emit,
  ) {
    emit(
      state.copyWith(
        step: 3,
        selectedSubCategory: () => event.subCategoryId,
        selections: const {},
        errors: const {},
        saveSuccess: false,
      ),
    );
  }

  void _onUpdateFieldValue(
    UpdateFieldValueEvent event,
    Emitter<CreateState> emit,
  ) {
    final updatedSelections = Map<String, dynamic>.from(state.selections);
    updatedSelections[event.fieldId] = event.value;

    // Cascading clearance logic:
    // If brand changes, clear the model since model depends on brand.
    if (event.fieldId == 'brand') {
      updatedSelections.remove('model');
    }

    final updatedErrors = Map<String, String>.from(state.errors);
    updatedErrors.remove(event.fieldId);

    emit(state.copyWith(selections: updatedSelections, errors: updatedErrors));
  }

  void _onGoBack(GoBackEvent event, Emitter<CreateState> emit) {
    if (state.step == 3) {
      emit(
        state.copyWith(
          step: 2,
          selectedSubCategory: () => null,
          selections: const {},
          errors: const {},
        ),
      );
    } else if (state.step == 2) {
      emit(
        state.copyWith(
          step: 1,
          selectedCategory: () => null,
          selections: const {},
          errors: const {},
        ),
      );
    }
  }

  void _onResetCreateForm(
    ResetCreateFormEvent event,
    Emitter<CreateState> emit,
  ) {
    emit(const CreateState());
  }

  Future<void> _onSubmitForm(
    SubmitFormEvent event,
    Emitter<CreateState> emit,
  ) async {
    if (state.selectedCategory == null || state.selectedSubCategory == null) {
      return;
    }

    final categoryData = createFormFields[state.selectedCategory!];
    if (categoryData == null) return;

    final subs = categoryData['sub'] as List;
    final matches = subs.where((s) => s['id'] == state.selectedSubCategory);
    if (matches.isEmpty) return;
    final subData = matches.first;

    final fields = subData['fields'] as List;
    final Map<String, String> errors = {};

    // Validate visible fields
    for (final field in fields) {
      final id = field['id'] as String;
      final name = field['name'] as String;
      final type = field['type'] as String;

      // Model is only validated if a brand has been selected.
      if (id == 'model' &&
          (state.selections['brand'] == null ||
              state.selections['brand'].toString().isEmpty)) {
        continue;
      }

      final val = state.selections[id];
      if (val == null || val.toString().trim().isEmpty) {
        errors[id] = '$name is required';
        continue;
      }

      if (type == 'number') {
        final strVal = val.toString().trim();
        final numVal = num.tryParse(strVal);
        if (numVal == null) {
          errors[id] = 'Enter a valid number';
        } else if (numVal < 0) {
          errors[id] = 'Value cannot be negative';
        }
      }
    }

    if (errors.isNotEmpty) {
      emit(state.copyWith(errors: errors));
      return;
    }

    emit(state.copyWith(isSaving: true));

    try {
      final prefs = await SharedPreferences.getInstance();
      final String? listingsJson = prefs.getString('listings');
      List<dynamic> listingsList = [];

      if (listingsJson != null && listingsJson.isNotEmpty) {
        try {
          listingsList = json.decode(listingsJson) as List;
        } catch (_) {
          listingsList = [];
        }
      }

      final newListing = ListingModel(
        id: DateTime.now().millisecondsSinceEpoch.toString(),
        title: state.selections['title']?.toString() ?? '',
        description: state.selections['description']?.toString() ?? '',
        category: state.selectedCategory!,
        subCategory: state.selectedSubCategory!,
        price: double.tryParse(state.selections['price']?.toString() ?? ''),
        createdAt: DateTime.now(),
        brand: state.selections['brand']?.toString(),
        model: state.selections['model']?.toString(),
        year: state.selections['year']?.toString(),
        fuel: state.selections['fuel']?.toString(),
        kms: int.tryParse(state.selections['kms']?.toString() ?? ''),
        transmission: state.selections['transmission']?.toString(),
        purpose: state.selections['purpose']?.toString(),
        bhk: state.selections['bhk']?.toString(),
        cent: double.tryParse(state.selections['cent']?.toString() ?? ''),
        sqft: double.tryParse(state.selections['sqft']?.toString() ?? ''),
        meals: state.selections['meals']?.toString(),
        size: state.selections['size']?.toString(),
      );

      listingsList.add(newListing.toJson());
      await prefs.setString('listings', json.encode(listingsList));

      emit(state.copyWith(isSaving: false, saveSuccess: true));
    } catch (_) {
      emit(state.copyWith(isSaving: false, saveSuccess: false));
    }
  }
}
