//******************************************************************************
// SCICHART® Copyright SciChart Ltd. 2011-2020. All rights reserved.
//
// Web: http://www.scichart.com
// Support: support@scichart.com
// Sales:   sales@scichart.com
//
// AppDelegate.m is part of the SCICHART® Examples. Permission is hereby granted
// to modify, create derivative works, distribute and publish any part of this source
// code whether for commercial, private or personal use.
//
// The SCICHART® examples are distributed in the hope that they will be useful, but
// without any warranty. It is provided "AS IS" without warranty of any kind, either
// expressed or implied.
//******************************************************************************

#import "AppDelegate.h"

@implementation AppDelegate

- (BOOL)application:(UIApplication *)application didFinishLaunchingWithOptions:(NSDictionary *)launchOptions {
    // SKIP_ANIMATIONS is provided by Fastlane, and used only while preparing screenshots to speed-up the process
    if ([NSProcessInfo.processInfo.arguments containsObject:@"SKIP_ANIMATIONS"]) {
        [UIView setAnimationsEnabled:NO];
    }

    // Window creation and root view controller setup happen in SceneDelegate.
    return YES;
}

@end
