// Pure helper: maps a thrown error string to the nProducts ARB key that
// should be used for the user-facing error message.
//
// Keeping this logic as a standalone function makes it trivially testable
// without needing GetX, Supabase, or a real BuildContext.
String mapProductErrorToKey(String error, {bool isEdit = false}) {
  if (error.contains('Select Brand')) return 'selectBrand';
  if (error.contains('Select Category')) return 'selectCategory';
  if (error.contains('Thumbnail') || error.contains('thumbnail')) {
    return 'selectThumbnail';
  }
  if (error.contains('no variations')) return 'noVariations';
  if (error.startsWith('Variation data error:')) return 'variationDataError';
  return isEdit ? 'updateItemError' : 'createItemError';
}

/// For the variation row case the caller also needs the row indices.
/// Returns the list of 1-based indices extracted from the error string,
/// or an empty list if the error is not a variation-data error.
List<String> extractVariationRowIndices(String error) {
  if (!error.startsWith('Variation data error:')) return [];
  final payload = error.substring('Variation data error:'.length);
  return payload.split(',').where((s) => s.isNotEmpty).toList();
}
