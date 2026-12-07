// ignore_for_file: implementation_imports

// ignore_for_file: no_leading_underscores_for_library_prefixes
import 'package:flutter/src/widget_previews/widget_previews.dart' as _i1;
import 'dart:ui' as _i2;
import 'widget_preview.dart' as _i3;
import 'utils.dart' as _i4;
import 'package:movify/core/design_system/components/carousel_preview.dart'
    as _i5;
import 'package:movify/core/design_system/components/poster_preview.dart'
    as _i6;

List<_i3.WidgetPreview> previews() => [
  _i4.buildWidgetPreview(
    packageName: 'movify',
    scriptUri:
        'file:///C:/FLutter/cinemax_app/lib/core/design_system/components/carousel_preview.dart',
    line: 10,
    column: 1,
    previewFunction: () => _i5.heroCarouselPreview(),
    transformedPreview:
        _i1.Preview(name: 'Hero 3D Carousel Preview').transform(),
  ),
  _i4.buildWidgetPreview(
    packageName: 'movify',
    scriptUri:
        'file:///C:/FLutter/cinemax_app/lib/core/design_system/components/poster_preview.dart',
    line: 9,
    column: 1,
    previewFunction: () => _i6.posterCardComparisonPreview(),
    transformedPreview:
        _i1.Preview(name: 'Comparison: 150px vs 104px').transform(),
  ),
  _i4.buildWidgetPreview(
    packageName: 'movify',
    scriptUri:
        'file:///C:/FLutter/cinemax_app/lib/core/design_system/components/poster_preview.dart',
    line: 12,
    column: 1,
    previewFunction: () => _i6.single150pxCardPreview(),
    transformedPreview:
        _i1.Preview(
          name: 'Standard 150px Card',
          size: _i2.Size(200.0, 320.0),
        ).transform(),
  ),
  _i4.buildWidgetPreview(
    packageName: 'movify',
    scriptUri:
        'file:///C:/FLutter/cinemax_app/lib/core/design_system/components/poster_preview.dart',
    line: 37,
    column: 1,
    previewFunction: () => _i6.compact104pxCardPreview(),
    transformedPreview:
        _i1.Preview(
          name: 'Compact 104px Feed Card',
          size: _i2.Size(160.0, 260.0),
        ).transform(),
  ),
];
