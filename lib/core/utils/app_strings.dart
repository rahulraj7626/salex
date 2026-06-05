import 'package:salex/core/constants/listing/create_form_fields.dart';

class AppStrings {
  AppStrings._();

  // App Level
  static const String appTitle = 'Dynamic Form Engine';

  // Home Screen
  static const String homeTitle = 'Salex Listings Hub';
  static const String sellYourItems = 'Sell Your Items';
  static const String sellYourItemsSubtitle =
      'List your cars, electronics, properties, fashion and more in seconds.';

  // Home Empty State
  static const String noListingsYet = 'No Listings Yet';
  static const String noListingsSubtitle =
      'Your active classified ads will appear here.\nTap the Create tab to publish your first ad.';

  // Create Listing Page Titles & Headers
  static const String createListing = 'Create Listing';
  static const String createListingTitle = 'Create Listing';
  static const String selectCategoryTitle = 'Select Category';
  static const String selectCategorySubtitle =
      'What kind of item are you listing today?';
  static const String selectSubcategoryTitle = 'Select Subcategory';
  static const String selectSubcategorySubtitle =
      'Choose the specific subcategory for your listing.';
  static const String fillDetailsTitle = 'Fill Details';
  static const String listingDetailsTitle = 'Listing Details';

  // Form Field Actions & Feedback
  static const String publishing = 'Publishing...';
  static const String publishListing = 'Publish Listing';
  static const String listingPublishedSuccess =
      'Listing published successfully!';
  static const String listingDeletedSuccess = 'Listing deleted successfully';

  // Dialog Actions
  static const String cancel = 'Cancel';
  static const String delete = 'Delete';
  static const String close = 'Close';

  // Detail / Specs Headers
  static const String description = 'Description';
  static const String specifications = 'Specifications';
  static const String categoryLabel = 'Category: ';

  // Spec Labels
  static const String subCategory = 'Sub Category';
  static const String brand = 'Brand';
  static const String model = 'Model';
  static const String transmission = 'Transmission';
  static const String fuelType = 'Fuel Type';
  static const String purpose = 'Purpose';
  static const String bhk = 'BHK';
  static const String areaCents = 'Area (Cents)';
  static const String areaSqFt = 'Area (Sq Ft)';
  static const String mealsIncluded = 'Meals Included';
  static const String size = 'Size';
  static const String kmsDriven = 'KMs Driven';
  static const String year = 'Year';
  static const String storageRam = 'Storage / RAM';
  static const String condition = 'Condition';
  static const String productLegacy = 'Product (Legacy)';

  // Dialog Texts
  static const String deleteListing = 'Delete Listing';
  static String deleteListingConfirm(String title) =>
      'Are you sure you want to delete "$title"? This action cannot be undone.';

  // Dynamic Helpers for placeholders
  static String enterField(String label) => 'Enter $label';
  static String selectField(String label) => 'Select $label';
  static String sizeLabel(String size) => 'Size: $size';
  static String bhkLabel(String val) => '$val BHK';
  static String centLabel(String val) => '$val Cents';
  static String sqftLabel(String val) => '$val Sq Ft';
  static String kmsLabel(String val) => '$val km';

  static String getFieldHint({
    required String categoryId,
    required String subCategoryId,
    required String fieldId,
    required String label,
  }) {
    final categoryMap = categoryHints[categoryId];
    if (categoryMap != null) {
      final subMap = categoryMap["sub"];
      if (subMap is Map) {
        final subFieldMap = subMap[subCategoryId];
        if (subFieldMap is Map) {
          final hint = subFieldMap[fieldId];
          if (hint is String) {
            return hint;
          }
        }
      }
      final hint = categoryMap[fieldId];
      if (hint is String) {
        return hint;
      }
    }
    return enterField(label);
  }
}
