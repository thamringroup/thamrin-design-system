import 'package:flutter/widgets.dart';

import 'generated/tokens.g.dart';

/// Material 3 / ADR-0009 window size classes for adaptive and foldable layouts.
enum ThamrinWindowSizeClass {
  /// `< 600dp`: phones, folded cover screens, narrow split-screen panes.
  compact,

  /// `600dp – 839dp`: unfolded foldables, small tablets.
  medium,

  /// `>= 840dp`: large tablets, landscape split-screen, desktop windows.
  expanded;

  bool get isCompact => this == ThamrinWindowSizeClass.compact;
  bool get isMedium => this == ThamrinWindowSizeClass.medium;
  bool get isExpanded => this == ThamrinWindowSizeClass.expanded;
}

/// Adaptive layout breakpoints aligned with ADR-0009.
abstract final class ThamrinBreakpoints {
  static const double compactMax = ThamrinTokens.breakpointCompactMax;
  static const double mediumMin = ThamrinTokens.breakpointMediumMin;
  static const double mediumMax = ThamrinTokens.breakpointMediumMax;
  static const double expandedMin = ThamrinTokens.breakpointExpandedMin;

  /// Resolves [ThamrinWindowSizeClass] from an arbitrary logical pixel width.
  static ThamrinWindowSizeClass fromWidth(double width) {
    if (width < mediumMin) {
      return ThamrinWindowSizeClass.compact;
    }
    if (width < expandedMin) {
      return ThamrinWindowSizeClass.medium;
    }
    return ThamrinWindowSizeClass.expanded;
  }

  /// Resolves [ThamrinWindowSizeClass] from [LayoutBuilder] constraints.
  static ThamrinWindowSizeClass fromConstraints(BoxConstraints constraints) {
    return fromWidth(constraints.maxWidth);
  }

  /// Resolves [ThamrinWindowSizeClass] from the current [MediaQuery] width.
  static ThamrinWindowSizeClass of(BuildContext context) {
    return fromWidth(MediaQuery.sizeOf(context).width);
  }
}
