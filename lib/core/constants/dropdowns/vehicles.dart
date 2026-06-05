final kmRangesList = [
  {"min": 0, "max": 10000, "label": "0 - 10K"},
  {"min": 10000, "max": 20000, "label": "10K - 20K"},
  {"min": 20000, "max": 30000, "label": "20K - 30K"},
  {"min": 30000, "max": 40000, "label": "30K - 40K"},
  {"min": 40000, "max": 50000, "label": "40K - 50K"},
  {"min": 50000, "max": 70000, "label": "50K - 70K"},
  {"min": 70000, "max": 100000, "label": "70K - 1L"},
  {"min": 100000, "max": 200000, "label": "1L - 2L"},
  {"min": 2000000, "max": null, "label": "20L+"},
];
final bikePriceRangesList = [
  {"min": 0, "max": 10000, "label": "0 - 10K"},
  {"min": 10000, "max": 20000, "label": "10K - 20K"},
  {"min": 20000, "max": 30000, "label": "20K - 30K"},
  {"min": 30000, "max": 40000, "label": "30K - 40K"},
  {"min": 40000, "max": 50000, "label": "40K - 50K"},
  {"min": 50000, "max": 70000, "label": "50K - 70K"},
  {"min": 70000, "max": 100000, "label": "70K - 1L"},
  {"min": 100000, "max": 200000, "label": "1L - 2L"},
  {"min": 200000, "max": 500000, "label": "2L - 5L"},
  {"min": 500000, "max": null, "label": "5L+"},
];
final carPriceRangesList = [
  {"min": 0, "max": 50000, "label": "0 - 50K"},
  {"min": 50000, "max": 100000, "label": "50K - 1L"},
  {"min": 100000, "max": 200000, "label": "1L - 2L"},
  {"min": 200000, "max": 300000, "label": "2L - 3L"},
  {"min": 300000, "max": 500000, "label": "3L - 5L"},
  {"min": 500000, "max": 700000, "label": "5L - 7L"},
  {"min": 700000, "max": 1000000, "label": "7L - 10L"},
  {"min": 1000000, "max": 1500000, "label": "10L - 15L"},
  {"min": 1500000, "max": 2000000, "label": "15L - 20L"},
  {"min": 2000000, "max": 5000000, "label": "20L - 50L"},
  {"min": 5000000, "max": null, "label": "50L+"},
];

const transmissionsList = [
  {"id": "manual", "label": "Manual"},
  {"id": "automatic", "label": "Automatic"},
  {"id": "semi_automatic", "label": "Semi Automatic"},
];
const fuelTypesList = [
  {"id": "petrol", "label": "Petrol"},
  {"id": "diesel", "label": "Diesel"},
  {"id": "cng", "label": "CNG"},
  {"id": "lpg", "label": "LPG"},
  {"id": "electric", "label": "Electric"},
  {"id": "hybrid", "label": "Hybrid"},
];
final currentYear = DateTime.now().year;

final yearsList = List.generate(currentYear - 1980 + 1, (index) {
  final year = currentYear - index;
  return {"id": year.toString(), "label": year.toString()};
});
