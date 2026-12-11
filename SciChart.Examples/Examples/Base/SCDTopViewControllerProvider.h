//******************************************************************************
// SCICHART® Copyright SciChart Ltd. 2011-2020. All rights reserved.
//
// Web: http://www.scichart.com
// Support: support@scichart.com
// Sales:   sales@scichart.com
//
// SCDTopViewControllerProvider.h is part of the SCICHART® Examples. Permission is hereby granted
// to modify, create derivative works, distribute and publish any part of this source
// code whether for commercial, private or personal use.
//
// The SCICHART® examples are distributed in the hope that they will be useful, but
// without any warranty. It is provided "AS IS" without warranty of any kind, either
// expressed or implied.
//******************************************************************************

#import "SCIViewController.h"

#if TARGET_OS_IOS

@class UIWindow;

NS_ASSUME_NONNULL_BEGIN

@interface SCDTopViewControllerProvider : NSObject

+ (SCIViewController *)topViewController;

/// View controller to present from: `viewController` itself when it's in a window - so the presentation stays in the scene
/// the example is shown in - otherwise the top view controller of the active scene.
+ (nullable SCIViewController *)presentingViewControllerFor:(nullable SCIViewController *)viewController;

/// Key window of the foreground-active window scene (falls back to the first available window).
+ (nullable UIWindow *)keyWindow;

/// Whether the key window is taller than it is wide. Based on the window's size rather than interface orientation,
/// which isn't meaningful for layout in resizable scenes (iPhone Duo, iPad, iPhone Mirroring).
/// Prefer the view's own size once it's laid out - use this only as an initial value.
+ (BOOL)isWindowPortrait;

@end

NS_ASSUME_NONNULL_END

#endif
