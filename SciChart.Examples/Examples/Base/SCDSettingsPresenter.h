//******************************************************************************
// SCICHART® Copyright SciChart Ltd. 2011-2020. All rights reserved.
//
// Web: http://www.scichart.com
// Support: support@scichart.com
// Sales:   sales@scichart.com
//
// SCDSettingsPresenter.h is part of the SCICHART® Examples. Permission is hereby granted
// to modify, create derivative works, distribute and publish any part of this source
// code whether for commercial, private or personal use.
//
// The SCICHART® examples are distributed in the hope that they will be useful, but
// without any warranty. It is provided "AS IS" without warranty of any kind, either
// expressed or implied.
//******************************************************************************

#import "ISCDToolbarItem.h"
#import "SCIViewController.h"

NS_ASSUME_NONNULL_BEGIN

@interface SCDSettingsPresenter : NSObject

/// Shows the settings from the window of `presentingViewController` (the example), so they open in the scene the example is shown in.
/// Falls back to the top view controller of the active scene when it's `nil` or not in a window.
- (instancetype)initWithSettingsItems:(NSArray<id<ISCDToolbarItem>> *)settingsItems identifier:(NSString *)identifier presentingViewController:(nullable SCIViewController *)presentingViewController;

- (instancetype)initWithSettingsItems:(NSArray<id<ISCDToolbarItem>> *)settingsItems andIdentifier:(NSString *)identifier;

@end

NS_ASSUME_NONNULL_END
