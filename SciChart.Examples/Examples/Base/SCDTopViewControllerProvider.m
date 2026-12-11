//******************************************************************************
// SCICHART® Copyright SciChart Ltd. 2011-2020. All rights reserved.
//
// Web: http://www.scichart.com
// Support: support@scichart.com
// Sales:   sales@scichart.com
//
// SCDTopViewControllerProvider.m is part of the SCICHART® Examples. Permission is hereby granted
// to modify, create derivative works, distribute and publish any part of this source
// code whether for commercial, private or personal use.
//
// The SCICHART® examples are distributed in the hope that they will be useful, but
// without any warranty. It is provided "AS IS" without warranty of any kind, either
// expressed or implied.
//******************************************************************************

#import "SCDTopViewControllerProvider.h"

#if TARGET_OS_IOS

#import <UIKit/UIKit.h>

@implementation SCDTopViewControllerProvider

+ (SCIViewController *)topViewController {
    return ((UINavigationController *)self.keyWindow.rootViewController.presentedViewController).visibleViewController;
}

+ (SCIViewController *)presentingViewControllerFor:(SCIViewController *)viewController {
    if (viewController.viewIfLoaded.window != nil) {
        return viewController;
    }
    return self.topViewController;
}

+ (UIWindow *)keyWindow {
    UIWindowScene *fallbackScene = nil;
    for (UIScene *scene in UIApplication.sharedApplication.connectedScenes) {
        if (![scene isKindOfClass:UIWindowScene.class]) continue;
        UIWindowScene *windowScene = (UIWindowScene *)scene;
        if (scene.activationState == UISceneActivationStateForegroundActive) {
            UIWindow *window = [self p_SCD_keyWindowInScene:windowScene];
            if (window) return window;
        }
        if (fallbackScene == nil) fallbackScene = windowScene;
    }
    return fallbackScene ? [self p_SCD_keyWindowInScene:fallbackScene] : nil;
}

+ (BOOL)isWindowPortrait {
    // Interface orientation isn't meaningful for layout in resizable scenes (iPhone Mirroring always reports portrait),
    // so decide from the shape of the window instead.
    UIWindow *window = self.keyWindow;
    if (window) {
        return CGRectGetHeight(window.bounds) >= CGRectGetWidth(window.bounds);
    }
    return YES;
}

+ (UIWindow *)p_SCD_keyWindowInScene:(UIWindowScene *)scene {
    return scene.keyWindow ?: scene.windows.firstObject;
}

@end

#endif
