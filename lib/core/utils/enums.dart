import 'package:salex/core/constants/dropdowns/properties.dart';
import 'package:salex/core/constants/dropdowns/vehicles.dart';
import 'package:salex/core/constants/listing/catogories/cars.dart';
import 'package:salex/core/constants/listing/catogories/laptops.dart';
import 'package:salex/core/constants/listing/catogories/mobiles.dart';
import 'package:salex/core/constants/listing/catogories/motorcycles.dart';
import 'package:salex/core/domain/entities/dropdown_option.dart';

/// Represents the type of form input field.
enum FieldType {
  text,
  textarea,
  number,
  dropdown;

  /// Parses a string into a [FieldType].
  static FieldType fromString(String type) {
    switch (type.toLowerCase()) {
      case 'text':
        return FieldType.text;
      case 'textarea':
        return FieldType.textarea;
      case 'number':
        return FieldType.number;
      case 'dropdown':
        return FieldType.dropdown;
      default:
        throw ArgumentError('Unknown FieldType: $type');
    }
  }
}

/// Represents the dropdown field identifiers and maps them to their static/dynamic option lists.
enum DropdownType {
  cars,
  evCars,
  motorcycles,
  scooters,
  evTwoWheelers,
  laptops,
  cameras,
  mobiles,
  kmRanges,
  bikePriceRanges,
  carPriceRanges,
  transmissions,
  fuelTypes,
  years,
  sellTypes,
  sqftRanges,
  centRanges,
  fashionSizes;

  /// Returns the options (list of value-label pairs) for this dropdown type.
  /// Mapped using the category constants.
  List<DropdownOption> getOptions() {
    switch (this) {
      case DropdownType.cars:
        return carsList
            .map(
              (c) => DropdownOption(
                value: c['id'] as String,
                label: c['name'] as String,
              ),
            )
            .toList();
      case DropdownType.evCars:
        return electricCars
            .map(
              (c) => DropdownOption(
                value: c['id'] as String,
                label: c['name'] as String,
              ),
            )
            .toList();
      case DropdownType.motorcycles:
        return motorcyclesList
            .map(
              (m) => DropdownOption(
                value: m['id'] as String,
                label: m['name'] as String,
              ),
            )
            .toList();
      case DropdownType.scooters:
        return scootersList
            .map(
              (s) => DropdownOption(
                value: s['id'] as String,
                label: s['name'] as String,
              ),
            )
            .toList();
      case DropdownType.evTwoWheelers:
        return electricScooterList
            .map(
              (e) => DropdownOption(
                value: e['id'] as String,
                label: e['name'] as String,
              ),
            )
            .toList();
      case DropdownType.laptops:
        return laptopsList
            .map(
              (l) => DropdownOption(
                value: l['id'] as String,
                label: l['name'] as String,
              ),
            )
            .toList();
      case DropdownType.cameras:
        return camerasList
            .map(
              (c) => DropdownOption(
                value: c['id'] as String,
                label: c['name'] as String,
              ),
            )
            .toList();
      case DropdownType.mobiles:
        return mobilesList
            .map(
              (m) => DropdownOption(
                value: m['id'] as String,
                label: m['name'] as String,
              ),
            )
            .toList();
      case DropdownType.kmRanges:
        return kmRangesList
            .map(
              (k) => DropdownOption(
                value: k['label']!.toString(),
                label: k['label']!.toString(),
              ),
            )
            .toList();
      case DropdownType.bikePriceRanges:
        return bikePriceRangesList
            .map(
              (b) => DropdownOption(
                value: b['label']!.toString(),
                label: b['label']!.toString(),
              ),
            )
            .toList();
      case DropdownType.carPriceRanges:
        return carPriceRangesList
            .map(
              (c) => DropdownOption(
                value: c['label']!.toString(),
                label: c['label']!.toString(),
              ),
            )
            .toList();
      case DropdownType.transmissions:
        return transmissionsList
            .map((t) => DropdownOption(value: t['id']!, label: t['label']!))
            .toList();
      case DropdownType.fuelTypes:
        return fuelTypesList
            .map((f) => DropdownOption(value: f['id']!, label: f['label']!))
            .toList();
      case DropdownType.years:
        return yearsList
            .map((y) => DropdownOption(value: y['id']!, label: y['label']!))
            .toList();
      case DropdownType.sellTypes:
        return sellTypesList
            .map((s) => DropdownOption(value: s['id']!, label: s['label']!))
            .toList();
      case DropdownType.sqftRanges:
        return sqftRangesList
            .map(
              (s) => DropdownOption(
                value: s['label']!.toString(),
                label: s['label']!.toString(),
              ),
            )
            .toList();
      case DropdownType.centRanges:
        return centRangesList
            .map(
              (c) => DropdownOption(
                value: c['label']!.toString(),
                label: c['label']!.toString(),
              ),
            )
            .toList();
      case DropdownType.fashionSizes:
        return fashionSizesList
            .map((f) => DropdownOption(value: f['id']!, label: f['label']!))
            .toList();
    }
  }

  /// Helper to return options for a specific field based on the selected category & sub-category.
  static List<DropdownOption> getOptionsForField({
    required String categoryId,
    required String subCategoryId,
    required String fieldId,
    String? selectedBrandId,
  }) {
    final normalizedFieldId = fieldId.toLowerCase();
    final normalizedCategoryId = categoryId.toLowerCase();
    final normalizedSubCategoryId = subCategoryId.toLowerCase();

    switch (normalizedFieldId) {
      case 'brand':
        switch (normalizedCategoryId) {
          case 'cars':
            final allCars = [...carsList, ...electricCars];
            final seen = <String>{};
            final result = <DropdownOption>[];
            for (final c in allCars) {
              final id = c['id'] as String;
              if (!seen.contains(id)) {
                seen.add(id);
                result.add(
                  DropdownOption(value: id, label: c['name'] as String),
                );
              }
            }
            return result;
          case 'two_wheelers':
            if (normalizedSubCategoryId == 'scooters') {
              return scootersList
                  .map(
                    (s) => DropdownOption(
                      value: s['id'] as String,
                      label: s['name'] as String,
                    ),
                  )
                  .toList();
            } else if (normalizedSubCategoryId == 'spare_parts') {
              return motorcyclesList
                  .map(
                    (m) => DropdownOption(
                      value: m['id'] as String,
                      label: m['name'] as String,
                    ),
                  )
                  .toList();
            } else {
              return motorcyclesList
                  .map(
                    (m) => DropdownOption(
                      value: m['id'] as String,
                      label: m['name'] as String,
                    ),
                  )
                  .toList();
            }
          case 'mobiles':
            return mobilesList
                .map(
                  (m) => DropdownOption(
                    value: m['id'] as String,
                    label: m['name'] as String,
                  ),
                )
                .toList();
          case 'laptops':
            return laptopsList
                .map(
                  (l) => DropdownOption(
                    value: l['id'] as String,
                    label: l['name'] as String,
                  ),
                )
                .toList();
          case 'cameras':
            return camerasList
                .map(
                  (c) => DropdownOption(
                    value: c['id'] as String,
                    label: c['name'] as String,
                  ),
                )
                .toList();
          default:
            return const [];
        }

      case 'model':
        if (selectedBrandId == null) return const [];
        final normalizedBrandId = selectedBrandId.toLowerCase();
        if (normalizedCategoryId == 'cars') {
          final allCars = [...carsList, ...electricCars];
          final brand = allCars.firstWhere(
            (c) => (c['id'] as String).toLowerCase() == normalizedBrandId,
            orElse: () => const {},
          );
          if (brand.isNotEmpty) {
            final models = brand['model'] as List<String>;
            return models
                .map(
                  (m) => DropdownOption(
                    value: m.toLowerCase().replaceAll(' ', '_'),
                    label: m,
                  ),
                )
                .toList();
          }
        } else if (normalizedCategoryId == 'two_wheelers') {
          final allTwoWheelers = [
            ...motorcyclesList,
            ...scootersList,
            ...electricScooterList,
          ];
          final brand = allTwoWheelers.firstWhere(
            (c) => (c['id'] as String).toLowerCase() == normalizedBrandId,
            orElse: () => const {},
          );
          if (brand.isNotEmpty) {
            final models = brand['model'] as List<String>;
            return models
                .map(
                  (m) => DropdownOption(
                    value: m.toLowerCase().replaceAll(' ', '_'),
                    label: m,
                  ),
                )
                .toList();
          }
        }
        return const [];

      case 'year':
        return yearsList
            .map((y) => DropdownOption(value: y['id']!, label: y['label']!))
            .toList();

      case 'fuel':
        return fuelTypesList
            .map((f) => DropdownOption(value: f['id']!, label: f['label']!))
            .toList();

      case 'transmission':
        return transmissionsList
            .map((t) => DropdownOption(value: t['id']!, label: t['label']!))
            .toList();

      case 'purpose':
        return sellTypesList
            .map((s) => DropdownOption(value: s['id']!, label: s['label']!))
            .toList();

      case 'bhk':
        return const [
          DropdownOption(value: '1', label: '1 BHK'),
          DropdownOption(value: '2', label: '2 BHK'),
          DropdownOption(value: '3', label: '3 BHK'),
          DropdownOption(value: '4', label: '4 BHK'),
          DropdownOption(value: '4_plus', label: '4+ BHK'),
        ];

      case 'meals':
        return const [
          DropdownOption(value: 'yes', label: 'Yes'),
          DropdownOption(value: 'no', label: 'No'),
        ];

      case 'size':
        return fashionSizesList
            .map((f) => DropdownOption(value: f['id']!, label: f['label']!))
            .toList();

      default:
        return const [];
    }
  }
}
