//******************************************************************************
// SCICHART® Copyright SciChart Ltd. 2011-2020. All rights reserved.
//
// Web: http://www.scichart.com
// Support: support@scichart.com
// Sales:   sales@scichart.com
//
// SCDMainMenuView.h is part of the SCICHART® Examples. Permission is hereby granted
// to modify, create derivative works, distribute and publish any part of this source
// code whether for commercial, private or personal use.
//
// The SCICHART® examples are distributed in the hope that they will be useful, but
// without any warranty. It is provided "AS IS" without warranty of any kind, either
// expressed or implied.
//******************************************************************************

#import "SCDGradientView.h"

@interface SCDMainMenuView : SCDGradientView

@property (strong, nonatomic, readonly) UICollectionView *collectionView;
@property (strong, nonatomic, readonly) UIImageView *backgroundImage;
@property (strong, nonatomic, readonly) UIImageView *topLogo;
@property (strong, nonatomic, readonly) UIButton *searchButton;
/// Portrait when the view is taller than it is wide. Used instead of the deprecated
/// `UIApplication.statusBarOrientation`, which does not report the real orientation in scene-based apps.
@property (nonatomic, readonly) BOOL isPortrait;

@end
