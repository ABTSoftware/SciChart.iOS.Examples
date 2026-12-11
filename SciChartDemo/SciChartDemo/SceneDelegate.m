//******************************************************************************
// SCICHART® Copyright SciChart Ltd. 2011-2020. All rights reserved.
//
// Web: http://www.scichart.com
// Support: support@scichart.com
// Sales:   sales@scichart.com
//
// SceneDelegate.m is part of the SCICHART® Examples. Permission is hereby granted
// to modify, create derivative works, distribute and publish any part of this source
// code whether for commercial, private or personal use.
//
// The SCICHART® examples are distributed in the hope that they will be useful, but
// without any warranty. It is provided "AS IS" without warranty of any kind, either
// expressed or implied.
//******************************************************************************

#import "SceneDelegate.h"
#import "SCDAppLaunchCoordinator.h"

@implementation SceneDelegate {
    SCDAppLaunchCoordinator *_coordinator;
}

- (void)scene:(UIScene *)scene willConnectToSession:(UISceneSession *)session options:(UISceneConnectionOptions *)connectionOptions {
    if (![scene isKindOfClass:UIWindowScene.class]) return;

    _window = [[UIWindow alloc] initWithWindowScene:(UIWindowScene *)scene];

    _coordinator = [[SCDAppLaunchCoordinator alloc] initWithWindow:_window];
    [_coordinator start];

    [_window makeKeyAndVisible];
}

@end
