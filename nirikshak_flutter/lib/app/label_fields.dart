/// Display metadata for one of the 15 Legal Metrology label fields.
final class LabelFieldMeta {
  const LabelFieldMeta({
    required this.key,
    required this.label,
  });

  final String key;
  final String label;
}

/// Ordered list of the 15 label fields shown during officer review.
const List<LabelFieldMeta> kLabelFields = [
  LabelFieldMeta(key: 'brand', label: 'Brand'),
  LabelFieldMeta(key: 'generic_name', label: 'Generic name'),
  LabelFieldMeta(key: 'net_quantity', label: 'Net quantity'),
  LabelFieldMeta(key: 'qty_qualifier', label: 'Quantity qualifier'),
  LabelFieldMeta(key: 'mrp', label: 'MRP (₹)'),
  LabelFieldMeta(key: 'unit_sale_price', label: 'Unit sale price'),
  LabelFieldMeta(key: 'mfg_date', label: 'Month/year of manufacture'),
  LabelFieldMeta(key: 'best_before', label: 'Best before'),
  LabelFieldMeta(
    key: 'manufacturer_name_address',
    label: 'Manufacturer name & address',
  ),
  LabelFieldMeta(
    key: 'importer_name_address',
    label: 'Importer name & address',
  ),
  LabelFieldMeta(key: 'country_of_origin', label: 'Country of origin'),
  LabelFieldMeta(key: 'consumer_care_phone', label: 'Consumer care phone'),
  LabelFieldMeta(key: 'consumer_care_email', label: 'Consumer care email'),
  LabelFieldMeta(key: 'consumer_care_address', label: 'Consumer care address'),
  LabelFieldMeta(key: 'gtin', label: 'Barcode (GTIN)'),
];

/// Lookup map from field key to English label.
final Map<String, String> _labelByKey = {
  for (final meta in kLabelFields) meta.key: meta.label,
};

/// Returns the English label for [key], falling back to [key] if unknown.
String labelForFieldKey(String key) => _labelByKey[key] ?? key;
