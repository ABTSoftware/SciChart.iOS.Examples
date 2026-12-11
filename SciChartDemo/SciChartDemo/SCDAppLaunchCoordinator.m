//******************************************************************************
// SCICHART® Copyright SciChart Ltd. 2011-2020. All rights reserved.
//
// Web: http://www.scichart.com
// Support: support@scichart.com
// Sales:   sales@scichart.com
//
// SCDAppLaunchCoordinator.m is part of the SCICHART® Examples. Permission is hereby granted
// to modify, create derivative works, distribute and publish any part of this source
// code whether for commercial, private or personal use.
//
// The SCICHART® examples are distributed in the hope that they will be useful, but
// without any warranty. It is provided "AS IS" without warranty of any kind, either
// expressed or implied.
//******************************************************************************

#import "SCDAppLaunchCoordinator.h"
#import "SCDExamplesListViewController.h"
#import "SCDMainMenuViewController.h"
#import <SciChart/UIColor+Util.h>
#import <SciChart.Examples/SCDConstants.h>
#import <SciChart.Examples/SCDMenuItem.h>
#import <SciChart.Examples/SCDExamplesDataSource.h>
//#import <SciChart.Examples/SciChart_Examples-Swift.h>

static NSString *kFirstTimeLaunching = @"kFirstTimeLaunching";

// Slides the examples list in from the right when it is presented, and back out to the right when it is dismissed.
// Run by UIKit as the presentation's transition, so it starts only once the presented view is in the container.
@interface SCDSlideTransitionAnimator : NSObject <UIViewControllerAnimatedTransitioning>
@property (nonatomic) BOOL presenting;
@end

@implementation SCDSlideTransitionAnimator

- (NSTimeInterval)transitionDuration:(id<UIViewControllerContextTransitioning>)transitionContext {
    return 0.25;
}

- (void)animateTransition:(id<UIViewControllerContextTransitioning>)transitionContext {
    UIView *containerView = transitionContext.containerView;
    UIViewController *toViewController = [transitionContext viewControllerForKey:UITransitionContextToViewControllerKey];
    UIView *fromView = [transitionContext viewForKey:UITransitionContextFromViewKey];
    UIView *toView = [transitionContext viewForKey:UITransitionContextToViewKey];

    // Sized from the container, not the screen, so it follows a resized scene (iPad, iPhone Duo, iOS 27 windows).
    CGFloat width = CGRectGetWidth(containerView.bounds);
    CGFloat direction = self.presenting ? 1 : -1;

    CGRect toFinalFrame = [transitionContext finalFrameForViewController:toViewController];
    CGRect fromStartFrame = fromView.frame;
    if (self.presenting) {
        [containerView addSubview:toView];
    } else {
        [containerView insertSubview:toView belowSubview:fromView];
    }
    toView.frame = CGRectOffset(toFinalFrame, direction * width, 0);

    UIViewAnimationOptions curve = self.presenting ? UIViewAnimationOptionCurveEaseIn : UIViewAnimationOptionCurveEaseOut;
    [UIView animateWithDuration:[self transitionDuration:transitionContext] delay:0 options:curve animations:^{
        toView.frame = toFinalFrame;
        fromView.frame = CGRectOffset(fromStartFrame, -direction * width, 0);
    } completion:^(BOOL finished) {
        BOOL cancelled = transitionContext.transitionWasCancelled;
        if (cancelled) {
            fromView.frame = fromStartFrame;
            [toView removeFromSuperview];
        }
        [transitionContext completeTransition:!cancelled];
    }];
}

@end

@interface SCDAppLaunchCoordinator () <UINavigationControllerDelegate, UIViewControllerTransitioningDelegate>
@end

@implementation SCDAppLaunchCoordinator {
    UIWindow *_keyWindow;
    SCDMainMenuViewController *_mainMenuViewController;
    SCDExamplesDataSource *_examples2DDataSource;
    SCDExamplesDataSource *_examples3DDataSource;
    SCDExamplesDataSource *_featuredAppsDataSource;
    SCDExamplesDataSource *_sandboxDataSource;
    BOOL _showSandbox;
    
}

- (SCDExamplesDataSource *)examples3DDataSource {
    if (_examples3DDataSource == nil) {
        _examples3DDataSource = [[SCDExamplesDataSource alloc] initWithPlistFileName:Examples3DPlistFileName];
    }
    return _examples3DDataSource;
}

- (SCDExamplesDataSource *)examples2DDataSource {
    if (_examples2DDataSource == nil) {
        _examples2DDataSource = [[SCDExamplesDataSource alloc] initWithPlistFileName:Examples2DPlistFileName];
    }
    return _examples2DDataSource;
}

- (SCDExamplesDataSource *)featuredAppsDataSource {
    if (_featuredAppsDataSource == nil) {
        _featuredAppsDataSource = [[SCDExamplesDataSource alloc] initWithPlistFileName:FeaturedAppsPlistName];
    }
    return _featuredAppsDataSource;
}

- (SCDExamplesDataSource *)sandboxDataSource {
    if (_sandboxDataSource == nil) {
        _sandboxDataSource = [[SCDExamplesDataSource alloc] initWithPlistFileName:SandboxPlistNameName];
    }
    return _sandboxDataSource;
}

- (instancetype)initWithWindow:(UIWindow *)window {
    self = [super init];
    if (self) {
        _keyWindow = window;
        
        _showSandbox = NO;
    }
    return self;
}

- (void)start {
    if ([NSUserDefaults.standardUserDefaults objectForKey:kFirstTimeLaunching]) {
        _keyWindow.rootViewController = self.mainMenuViewController;
    } else {
        _keyWindow.rootViewController = self.mainMenuViewController;
        // TODO: Onbording logic might be implemented here
        [NSUserDefaults.standardUserDefaults setObject:@(YES) forKey:kFirstTimeLaunching];
        [NSUserDefaults.standardUserDefaults synchronize];
    }
}

- (SCDMainMenuViewController *)mainMenuViewController {
    if (_mainMenuViewController == nil) {
        NSMutableArray *items = [[NSMutableArray alloc] initWithArray:@[
            [[SCDMenuItem alloc] initWithTitle:@"2D CHARTS" subtitle:@"SELECTION OF 2D CHARTS" iconImageName:@"2DChart" andAction:^{
                [self p_SCD_navigateToExamplesWithDataSource:self.examples2DDataSource andTitle:@"2D CHARTS"];
            }],
            [[SCDMenuItem alloc] initWithTitle:@"3D CHARTS" subtitle:@"SELECTION OF 3D CHARTS" iconImageName:@"3DCharts" andAction:^{
                [self p_SCD_navigateToExamplesWithDataSource:self.examples3DDataSource andTitle:@"3D CHARTS"];
            }],
            [[SCDMenuItem alloc] initWithTitle:@"FEATURED APPS" subtitle:@"SELECTION OF FEATURED APPS" iconImageName:@"featureChart" andAction:^{
                [self p_SCD_navigateToExamplesWithDataSource:self.featuredAppsDataSource andTitle:@"FEATURED APPS"];
            }]
        ]];
        
        if (_showSandbox) {
            [items insertObject:[[SCDMenuItem alloc] initWithTitle:@"SANDBOX" subtitle:@"SELECTION OF SANDBOX" iconImageName:@"chart.2d" andAction:^{
                [self p_SCD_navigateToExamplesWithDataSource:self.sandboxDataSource andTitle:@"SANDBOX"];
            }] atIndex:0];
        }
        
        _mainMenuViewController = [[SCDMainMenuViewController alloc] initWitItems:items];
    }
    return _mainMenuViewController;
}

- (void)p_SCD_navigateToExamplesWithDataSource:(SCDExamplesDataSource *)source andTitle:(NSString *)title {
    SCDExamplesListViewController *examplesList = [SCDExamplesListViewController new];
    examplesList.dataSource = source;
    examplesList.title = title;
    
    
    UINavigationController *navigationController = [[UINavigationController alloc] initWithRootViewController:examplesList];
    // Full screen, so the menu is never visible behind the list, with UIKit running the slide.
    // A window CATransition plus a non-animated present slid the menu over itself when the present landed a commit late.
    navigationController.modalPresentationStyle = UIModalPresentationFullScreen;
    navigationController.transitioningDelegate = self;
    navigationController.view.backgroundColor = [UIColor colorWithRed:(28/255.f) green:(37/255.f) blue:(47/255.f) alpha:1.0];
    navigationController.delegate = self;

    // Same opaque bar in every state. Set explicitly (opaque background, compact scroll edge too) rather than relying on
    // the default scroll edge look, which changed in iOS 27, and on this navigation bar only instead of the app-wide appearance proxy.
    UINavigationBarAppearance *appearance = [UINavigationBarAppearance new];
    [appearance configureWithOpaqueBackground];
    appearance.backgroundColor = [UIColor colorWithRed:(28/255.f) green:(37/255.f) blue:(47/255.f) alpha:1.0];
    appearance.titleTextAttributes = @{NSForegroundColorAttributeName: UIColor.whiteColor};

    UINavigationBar *navigationBar = navigationController.navigationBar;
    navigationBar.tintColor = UIColor.whiteColor;

    // The app runs in Light mode (UIUserInterfaceStyle), but the example screens are dark. From iOS 27 the Liquid Glass of
    // bar buttons and of the bottom search field follows the interface style instead of adapting to the dark content behind it,
    // so it turns light grey. The search field's glass is hosted by the navigation controller's own view, so set Dark there.
    // iOS 26 still adapts to the content, so it's left as it was.
    if (@available(iOS 27.0, *)) {
        navigationController.overrideUserInterfaceStyle = UIUserInterfaceStyleDark;
    }
    navigationBar.standardAppearance = appearance;
    navigationBar.compactAppearance = appearance;
    navigationBar.scrollEdgeAppearance = appearance;
    navigationBar.compactScrollEdgeAppearance = appearance;

    [_mainMenuViewController presentViewController:navigationController animated:YES completion:nil];
}

// MARK: - UIViewControllerTransitioningDelegate

- (id<UIViewControllerAnimatedTransitioning>)animationControllerForPresentedController:(UIViewController *)presented presentingController:(UIViewController *)presenting sourceController:(UIViewController *)source {
    SCDSlideTransitionAnimator *animator = [SCDSlideTransitionAnimator new];
    animator.presenting = YES;
    return animator;
}

- (id<UIViewControllerAnimatedTransitioning>)animationControllerForDismissedController:(UIViewController *)dismissed {
    return [SCDSlideTransitionAnimator new];
}

// MARK: - UINavigationControllerDelegate

- (void)navigationController:(UINavigationController *)navigationController willShowViewController:(UIViewController *)viewController animated:(BOOL)animated {
#if __IPHONE_OS_VERSION_MAX_ALLOWED >= 270000
    if (@available(iOS 27.0, *)) {
        // Examples lay out their toolbars and charts against a fixed navigation bar,
        // so opt out of the iOS 27 navigation bar minimization while scrolling.
        UINavigationItem *navigationItem = viewController.navigationItem;
        UIBarMinimization *minimization = [navigationItem.navigationBarMinimization copy];
        if (minimization.minimizationBehavior != UIBarMinimizationBehaviorNever) {
            minimization.minimizationBehavior = UIBarMinimizationBehaviorNever;
            navigationItem.navigationBarMinimization = minimization;
        }
    }
#endif
}

@end
