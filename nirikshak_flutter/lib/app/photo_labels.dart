// Serverpod's Flutter packages still build on package:flutter/material.dart.
// ignore: deprecated_member_use
import 'package:flutter/material.dart';
import 'package:nirikshak_client/nirikshak_client.dart';

String photoSurfaceLabel(PhotoSurface surface) => switch (surface) {
  PhotoSurface.front => 'Front',
  PhotoSurface.back => 'Back',
  PhotoSurface.left => 'Left',
  PhotoSurface.right => 'Right',
  PhotoSurface.top => 'Top',
  PhotoSurface.bottom => 'Bottom',
  PhotoSurface.custom => 'Custom',
};

IconData photoSurfaceIcon(PhotoSurface surface) => switch (surface) {
  PhotoSurface.front => Icons.crop_portrait_rounded,
  PhotoSurface.back => Icons.flip_to_back_rounded,
  PhotoSurface.left => Icons.arrow_back_rounded,
  PhotoSurface.right => Icons.arrow_forward_rounded,
  PhotoSurface.top => Icons.arrow_upward_rounded,
  PhotoSurface.bottom => Icons.arrow_downward_rounded,
  PhotoSurface.custom => Icons.add_a_photo_outlined,
};

String photoKindLabel(PhotoKind kind) => switch (kind) {
  PhotoKind.wholePanel => 'Whole panel',
  PhotoKind.closeUp => 'Close-up',
};

String commodityLabel(CommodityType c) => switch (c) {
  CommodityType.foodAndBeverages => 'Food & beverages',
  CommodityType.personalCare => 'Personal care',
  CommodityType.household => 'Household',
  CommodityType.other => 'Other',
};

String premisesLabel(PremisesType p) => switch (p) {
  PremisesType.retailStore => 'Retail store',
  PremisesType.supermarket => 'Supermarket',
  PremisesType.warehouse => 'Warehouse',
};

String importStatusLabel(ImportStatus s) => switch (s) {
  ImportStatus.domestic => 'Domestic',
  ImportStatus.imported => 'Imported',
  ImportStatus.unknown => 'Unknown',
};

String triStateLabel(TriState t) => switch (t) {
  TriState.yes => 'Yes',
  TriState.no => 'No',
  TriState.unknown => 'Unknown',
};

String mfgPackerLabel(TriState t) => switch (t) {
  TriState.yes => 'Same',
  TriState.no => 'Different',
  TriState.unknown => 'Unknown',
};

String coverageLabel(CoverageStatus c) => switch (c) {
  CoverageStatus.pass => 'Pass',
  CoverageStatus.fail => 'Fail',
  CoverageStatus.notYetObserved => 'Not yet observed',
  CoverageStatus.needsContext => 'Needs context (?)',
};
