// ============================================================================
//  DY778LAOverlay.mm
//  Subsystem : DY778 / LiveAssistant
//  Hierarchy : DY778LAOverlay : UIViewController <UINavigationControllerDelegate>
//  Layout    : Binary Class @ 0x8853e0 | Instance Size: 72 bytes
//  Members   : 10 ivars, 14 properties, 38 methods, 0 helper/hook funcs
//  Pref Keys : DYInsSparkPreferencesChangedNotification
//  Class Refs: DAITheme, DY778LAJumpPrompt, DY778LAPage, DY778LAPanelCanvas, NSDictionary, NSNotificationCenter, NSNumber, NSThread (+4 more)
// ============================================================================

#import "DYinsHeaders.h"
#import "HostAppHeaders.h"

#pragma mark - @implementation DY778LAOverlay

@implementation DY778LAOverlay

// [0x2c07a4..0x2c083c]
- (id)initWithPage:(id)page {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8;
    r1 = DYMsgSuper(self, class_getSuperclass(objc_getClass("DY778LAOverlay")), @selector(init));
    if (!r1) goto label_0x2c082c;
    r2 = DYMsg(DYMsg(objc_getClass("UINavigationController"), @selector(alloc)), @selector(initWithRootViewController:), page);
    ((DY778LAOverlay *)(id)DYVal(r1))->_pages = r2;
    r3 = DYMsg(((DY778LAOverlay *)(id)DYVal(r1))->_pages, @selector(setNavigationBarHidden:), 1);
    r4 = DYMsg(((DY778LAOverlay *)(id)DYVal(r1))->_pages, @selector(setDelegate:), r1);
    r5 = DYMsg(r1, @selector(setModalPresentationStyle:), 5);
    r6 = DYMsg(r1, @selector(setModalTransitionStyle:), 2);
    r7 = hook_or_fn_0x192208(r6, @selector(init), 2);
    r8 = DYMsg(r1, @selector(setOverrideUserInterfaceStyle:), r7);
    return r1;

label_0x2c082c: ;
    return (id)DYVal();
}

// [0x2c083c..0x2c08b4]
- (void)navigationController:(id)navigationController willShowViewController:(id)willShowViewController animated:(BOOL)animated {
    DYVal r1, r2, r3, r4, r5, r6;
    r1 = DYMsg(objc_getClass("DY778LAPage"), @selector(class));
    r2 = DYCallSDK(objc_opt_isKindOfClass, willShowViewController, r1, navigationController, willShowViewController);
    r3 = DYMsg(navigationController, @selector(setNavigationBarHidden:animated:), navigationController, animated);
    r4 = DYMsg(objc_getClass("DAITheme"), @selector(monoAccentBg));
    r5 = DYMsg(navigationController, @selector(navigationBar));
    r6 = DYMsg(r5, @selector(setTintColor:), r4);
    return;
}

// [0x2c08b4..0x2c0a1c]
- (BOOL)showFromController:(id)showFromController {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12, r13, r14, r15, r16;
    DYVal r17, r18, r19, r20, r21, r22, r23;
    DYVal v0, v2;
    double d0 = 0.0, d1 = 0.0, d2 = 0.0, d3 = 0.0;
    r1 = DYMsg(showFromController, @selector(viewIfLoaded));
    r2 = DYMsg(r1, @selector(window));
    if (!r2) goto label_0x2c0908;
    r3 = DYMsg(self, @selector(assistantWindow));
    if (!r3) goto label_0x2c0910;

label_0x2c0908: ;
    goto label_0x2c0a0c;

label_0x2c0910: ;
    r4 = DYMsg(r2, @selector(windowScene));
    if (!r4) goto label_0x2c0954;
    r5 = DYMsg(r2, @selector(windowScene));
    r6 = DYMsg(DYMsg(objc_getClass("UIWindow"), @selector(alloc)), @selector(initWithWindowScene:), r5);
    goto label_0x2c0960;

label_0x2c0954: ;
    r7 = DYMsg(v0, @selector(bounds));
    r8 = DYMsg(r6, @selector(initWithFrame:), CGRectMake(d0, d1, d2, d3));
    r9 = DYMsg(r2, @selector(bounds));
    r10 = DYMsg(r8, @selector(setFrame:), CGRectMake(d0, d1, d2, d3));
    r11 = DYMsg(r2, @selector(windowLevel));
    r12 = DYMsg(r8, @selector(setWindowLevel:), v2);
    r13 = DYMsg(objc_getClass("UIColor"), @selector(clearColor));
    r14 = DYMsg(r8, @selector(setBackgroundColor:), r13);
    r15 = DYMsg(0, @selector(setAssistantWindow:), r8);
    r16 = DYMsg(r8, @selector(setRootViewController:), 0);
    r17 = DYMsg(r8, @selector(setHidden:), 0);
    r18 = DYMsg(0, @selector(view));
    r19 = DYMsg(r18, @selector(setNeedsLayout));
    r20 = DYMsg(0, @selector(view));
    r21 = DYMsg(r20, @selector(layoutIfNeeded));
    r22 = DYMsg(0, @selector(view));
    r23 = DYMsg(r22, @selector(window));
    return (r23 == r8);

label_0x2c0960: ;
label_0x2c0a0c: ;
    return (BOOL)DYVal();
}

// [0x2c0a1c..0x2c0c44] // Keys: DYInsSparkPreferencesChangedNotification
- (void)viewDidLoad {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12, r13, r14, r15, r16;
    DYVal r17, r18, r19, r20, r21, r22, r23, r24, r25;
    DYVal local_0x30, local_0x8;
    DYVal v29;
    r1 = DYMsgSuper(self, class_getSuperclass(objc_getClass("DY778LAOverlay")), @selector(viewDidLoad));
    r2 = DYMsg(objc_getClass("UIColor"), @selector(clearColor));
    r3 = DYMsg(self, @selector(view));
    r4 = DYMsg(r3, @selector(setBackgroundColor:), r2);
    r5 = DYMsg(self, @selector(view));
    r6 = DYMsg(r5, @selector(setAccessibilityViewIsModal:), 1);
    r7 = DYMsg(self, @selector(pages));
    r8 = DYMsg(self, @selector(addChildViewController:), r7);
    r9 = DYMsg(self, @selector(pages));
    r10 = DYMsg(r9, @selector(view));
    r11 = DYMsg(DYMsg(objc_getClass("DY778LAPanelCanvas"), @selector(alloc)), @selector(initWithContent:), r10);
    r12 = DYMsg(self, @selector(setCanvas:), r11);
    r13 = DYMsg(self, @selector(canvas));
    r14 = DYMsg(self, @selector(view));
    r15 = hook_or_fn_0x2c021c(r13, r14, r11);
    r16 = DYMsg(self, @selector(pages));
    r17 = DYMsg(r16, @selector(didMoveToParentViewController:), self);
    *(v29 - 0x48) = /* weak */ self;
    r18 = DYMsg(self, @selector(canvas));
    r19 = DYMsg(r18, @selector(setOutsideAction:), &local_0x30);
    r20 = DYMsg(self, @selector(canvas));
    r21 = DYMsg(r20, @selector(setPositionChanged:), &local_0x8);
    r22 = DYMsg(objc_getClass("NSNotificationCenter"), @selector(defaultCenter));
    r23 = DYMsg(r22, @selector(addObserver:selector:name:object:), self, @selector(panelPreferencesChanged:), @"DYInsSparkPreferencesChangedNotification", 0);
    r24 = DYMsg(self, @selector(panelPreferencesChanged:), 0);
    return;
    goto label_0x2c0c34;
    goto label_0x2c0c38;
    r25 = __Unwind_Resume((v29 - 0x48), (v29 - 0x48), 0, @selector(panelPreferencesChanged:));

label_0x2c0c34: ;
label_0x2c0c38: ;
    return;
}

// [0x2c0c44..0x2c0c94]
- (void)dealloc {
    DYVal r1, r2, r3;
    r1 = DYMsg(objc_getClass("NSNotificationCenter"), @selector(defaultCenter));
    r2 = DYMsg(r1, @selector(removeObserver:), self);
    r3 = DYMsgSuper(self, class_getSuperclass(objc_getClass("DY778LAOverlay")), @selector(dealloc));
    return;
}

// [0x2c0c94..0x2c0df0]
- (void)panelPreferencesChanged:(id)panelPreferencesChanged {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12, r13, r14, r15;
    DYVal local_0x0, local_0x30;
    r1 = DYMsg(panelPreferencesChanged, @selector(userInfo));
    r2 = DYMsg(r1, @selector(objectForKeyedSubscript:), @"key");
    r3 = DYMsg(r2, @selector(length));
    if (!r3) goto label_0x2c0cec;
    r4 = DYMsg(r2, @selector(isEqual:), @"liveAnalysis.appearance");
    if (!r4) goto label_0x2c0de0;

label_0x2c0cec: ;
    r5 = DYMsg(objc_getClass("NSThread"), @selector(isMainThread));
    if (!(r5 & 1)) goto label_0x2c0d8c;
    r6 = DYMsg(self, @selector(closing));
    if ((r6 & 1)) goto label_0x2c0de0;
    r7 = DYMsg(objc_getClass("NSUserDefaults"), @selector(standardUserDefaults));
    r8 = DYMsg(r7, @selector(objectForKey:), @"liveAnalysis.appearance");
    r9 = hook_or_fn_0x27c904(&local_0x0, r8, @"liveAnalysis.appearance");
    r10 = DYMsg(self, @selector(canvas));
    r11 = DYMsg(r10, @selector(setStyle:), &local_0x0);
    r12 = DYMsg(self, @selector(setPanelPositionKey:), 0);
    r13 = DYMsg(self, @selector(view));
    r14 = DYMsg(r13, @selector(setNeedsLayout));
    goto label_0x2c0de0;

label_0x2c0d8c: ;
    *&local_0x0 = /* weak */ r13;
    r15 = DYCallSDK(dispatch_async, dispatch_main_q, &local_0x30);
    return;

label_0x2c0de0: ;
    return;
}

// [0x2c0df0..0x2c0f90]
- (void)viewDidLayoutSubviews {
    DYVal r1, r2, r3, r4, r5, r7, r8, r9, r10, r11, r12, r13, r14, r15, r16, r17;
    DYVal r18, r19, r20, r21, r22, r23, r24, r25, tmp6;
    DYVal v2;
    double d3 = 0.0, d8 = 0.0;
    r1 = DYMsgSuper(self, class_getSuperclass(objc_getClass("DY778LAOverlay")), @selector(viewDidLayoutSubviews));
    r2 = DYMsg(self, @selector(view));
    r3 = DYMsg(r2, @selector(bounds));
    r4 = DYMsg(self, @selector(view));
    r5 = DYMsg(r4, @selector(bounds));
    tmp6 = ((d8 > d3) ? DYVal(@"liveAnalysis.panelPosition.landscape" ) : DYVal(@"liveAnalysis.panelPosition.portrait"));
    r7 = DYMsg(self, @selector(panelPositionKey));
    r8 = DYMsg(r7, @selector(isEqual:), tmp6);
    if ((r8 & 1)) goto label_0x2c0f84;
    r9 = DYMsg(self, @selector(setPanelPositionKey:), tmp6);
    r10 = DYMsg(objc_getClass("NSUserDefaults"), @selector(standardUserDefaults));
    r11 = DYMsg(r10, @selector(objectForKey:), tmp6);
    r12 = DYMsg(objc_getClass("NSDictionary"), @selector(class));
    r13 = DYCallSDK(objc_opt_isKindOfClass, r11, r12, tmp6);
    if (!(r13 & 1)) goto label_0x2c0f64;
    r14 = DYMsg(r11, @selector(objectForKeyedSubscript:), @"x");
    r15 = DYMsg(objc_getClass("NSNumber"), @selector(class));
    r16 = DYCallSDK(objc_opt_isKindOfClass, r14, r15, @"x");
    if (!(r16 & 1)) goto label_0x2c0f14;
    r17 = DYMsg(r11, @selector(objectForKeyedSubscript:), @"x");
    r18 = DYMsg(r17, @selector(doubleValue));

label_0x2c0f14: ;
    r19 = DYMsg(r11, @selector(objectForKeyedSubscript:), @"y");
    r20 = DYMsg(objc_getClass("NSNumber"), @selector(class));
    r21 = DYCallSDK(objc_opt_isKindOfClass, r19, r20, @"y");
    if (!(r21 & 1)) goto label_0x2c0f64;
    r22 = DYMsg(r11, @selector(objectForKeyedSubscript:), @"y");
    r23 = DYMsg(r22, @selector(doubleValue));

label_0x2c0f64: ;
    r24 = DYMsg(self, @selector(canvas));
    r25 = DYMsg(r24, @selector(setNormalizedPosition:), v2);
    return;

label_0x2c0f84: ;
    return;
}

// [0x2c0f90..0x2c0fb0]
- (void)exitCard {
    DYVal r1;
    DYVal v2;
    r1 = DYCallSDK(UIAccessibilityIsReduceMotionEnabled, self);
    DYMsg(self, @selector(closeAnimated:), v2);
    return;
}

// [0x2c0fb0..0x2c10d0]
- (BOOL)accessibilityPerformEscape {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12, r13, r14, r15, r16;
    DYVal v0, v2;
    r1 = DYMsg(self, @selector(view));
    r2 = DYMsg(r1, @selector(subviews));
    r3 = DYMsg(r2, @selector(lastObject));
    r4 = DYMsg(objc_getClass("DY778LAJumpPrompt"), @selector(class));
    r5 = DYCallSDK(objc_opt_isKindOfClass, r3, r4);
    if (!(r5 & 1)) goto label_0x2c1064;
    r6 = DYMsg(self, @selector(view));
    r7 = DYMsg(r6, @selector(subviews));
    r8 = DYMsg(r7, @selector(lastObject));
    r9 = DYMsg(r8, @selector(accessibilityPerformEscape));
    goto label_0x2c10c8;

label_0x2c1064: ;
    r10 = DYMsg(r6, @selector(pages));
    r11 = DYMsg(r10, @selector(viewControllers));
    r12 = DYMsg(r11, @selector(count));
    if (r12 < 2) goto label_0x2c10c0;
    r13 = DYMsg(r6, @selector(pages));
    r14 = DYCallSDK(UIAccessibilityIsReduceMotionEnabled, r13);
    r15 = DYMsg(r13, @selector(popViewControllerAnimated:), v2);
    goto label_0x2c10c4;

label_0x2c10c0: ;
    r16 = DYMsg(v0, @selector(exitCard));

label_0x2c10c4: ;

label_0x2c10c8: ;
    return v0;
}

// [0x2c10d0..0x2c112c]
- (void)endWork {
    DYVal r1, r2, r3, r4;
    r1 = DYMsg(self, @selector(closing));
    if ((r1 & 1)) goto label_0x2c1124;
    r2 = DYMsg(self, @selector(setClosing:), 1);
    r3 = DYMsg(self, @selector(willClose));
    if (!r3) goto label_0x2c1124;
    r4 = DYMsg(self, @selector(willClose));
    (r4[0x10])(r4, _cmd, 1);
    return;
    return;

label_0x2c1124: ;
    return;
}

// [0x2c112c..0x2c1134]
- (void)closeAnimated:(BOOL)closeAnimated {
    DYMsg(self, @selector(closeAnimated:completion:), closeAnimated, 0);
    return;
}

// [0x2c1134..0x2c11b0]
- (void)finishClose {
    DYVal r1, r2, r3, r4, r5, r6;
    r1 = DYMsg(self, @selector(notified));
    if ((r1 & 1)) goto label_0x2c1184;
    r2 = DYMsg(self, @selector(setNotified:), 1);
    r3 = DYMsg(self, @selector(didClose));
    if (!r3) goto label_0x2c1184;
    r4 = DYMsg(self, @selector(didClose));
    (r4[0x10])(r4, _cmd, 1);
    return;

label_0x2c1184: ;
    r5 = DYMsg(self, @selector(closeCompletion));
    r6 = DYMsg(self, @selector(setCloseCompletion:), 0);
    if (!r5) goto label_0x2c11a4;
    (r5[0x10])(r5, 0);
    return;

label_0x2c11a4: ;
    return;
}

// [0x2c11b0..0x2c12e0]
- (void)performClose {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12, r13, r14, r15;
    DYVal local_0x0, local_0x28;
    DYVal v0;
    r1 = DYMsg(self, @selector(dismissalRequested));
    if (!r1) goto label_0x2c12b4;
    r2 = DYMsg(self, @selector(assistantWindow));
    if (!r2) goto label_0x2c1234;
    r3 = DYMsg(self, @selector(assistantWindow));
    r4 = DYMsg(self, @selector(beginAppearanceTransition:animated:), 0, 0);
    r5 = DYMsg(r3, @selector(setHidden:), 1);
    r6 = DYMsg(r3, @selector(setRootViewController:), 0);
    r7 = DYMsg(self, @selector(setAssistantWindow:), 0);
    r8 = DYMsg(self, @selector(endAppearanceTransition));
    r9 = DYMsg(self, @selector(finishClose));
    return;

label_0x2c1234: ;
    r10 = DYMsg(v0, @selector(isBeingPresented));
    if ((r10 & 1)) goto label_0x2c12b4;
    r11 = DYMsg(self, @selector(presentingViewController));
    if (!r11) goto label_0x2c1258;
    goto label_0x2c1284;

label_0x2c1258: ;
    r12 = DYMsg(self, @selector(viewIfLoaded));
    r13 = DYMsg(r12, @selector(window));
    if (!r13) goto label_0x2c12bc;
    *&local_0x28 = /* weak */ self;
    r14 = DYMsg(self, @selector(dismissViewControllerAnimated:completion:), 0, &local_0x0);

label_0x2c12b4: ;
    return;

label_0x2c12bc: ;
    DYMsg(self, @selector(finishClose));
    return;
    r15 = __Unwind_Resume(self);

label_0x2c1284: ;
    return;
}

// [0x2c12e0..0x2c1368]
- (void)closeAnimated:(BOOL)closeAnimated completion:(id /* block */)completion {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8;
    r1 = DYMsg(self, @selector(notified));
    if (!r1) goto label_0x2c130c;
    if (!completion) goto label_0x2c135c;
    (completion[0x10])(completion, _cmd, closeAnimated, completion);
    return;
    goto label_0x2c135c;

label_0x2c130c: ;
    if (!completion) goto label_0x2c1338;
    r2 = DYMsg(self, @selector(closeCompletion));
    if (r2) goto label_0x2c1338;
    r3 = DYMsg(completion, @selector(copy));
    r4 = DYMsg(self, @selector(setCloseCompletion:), r3);

label_0x2c1338: ;
    r5 = DYMsg(self, @selector(endWork));
    r6 = DYMsg(self, @selector(dismissalRequested));
    if ((r6 & 1)) goto label_0x2c135c;
    r7 = DYMsg(self, @selector(setDismissalRequested:), 1);
    r8 = DYMsg(self, @selector(performClose));

label_0x2c135c: ;
    return;
}

// [0x2c1368..0x2c13a4]
- (void)viewDidAppear:(BOOL)viewDidAppear {
    DYVal r1, r2, r3;
    r1 = DYMsgSuper(self, class_getSuperclass(objc_getClass("DY778LAOverlay")), @selector(viewDidAppear:), viewDidAppear);
    r2 = DYMsg(self, @selector(dismissalRequested));
    if (!r2) goto label_0x2c139c;
    r3 = DYMsg(self, @selector(performClose));

label_0x2c139c: ;
    return;
}

// [0x2c13a4..0x2c13dc]
- (void)viewWillDisappear:(BOOL)viewWillDisappear {
    DYVal r1, r2, r3;
    r1 = DYMsgSuper(self, class_getSuperclass(objc_getClass("DY778LAOverlay")), @selector(viewWillDisappear:), viewWillDisappear);
    r2 = DYMsg(self, @selector(isBeingDismissed));
    if (!r2) goto label_0x2c13d4;
    r3 = DYMsg(self, @selector(endWork));

label_0x2c13d4: ;
    return;
}

// [0x2c13dc..0x2c142c]
- (void)viewDidDisappear:(BOOL)viewDidDisappear {
    DYVal r1, r2, r3, r4;
    r1 = DYMsgSuper(self, class_getSuperclass(objc_getClass("DY778LAOverlay")), @selector(viewDidDisappear:), viewDidDisappear);
    r2 = DYMsg(self, @selector(closing));
    if (!r2) goto label_0x2c1424;
    r3 = DYMsg(self, @selector(presentingViewController));
    if (r3) goto label_0x2c1424;
    r4 = DYMsg(self, @selector(finishClose));

label_0x2c1424: ;
    return;
}

// [0x2c142c..0x2c1438]
- (id /* block */)willClose {
    return self->_willClose;
}

// [0x2c1438..0x2c1444]
- (void)setWillClose:(id /* block */)willClose {
    self->_willClose = willClose;
    return;
}

// [0x2c1444..0x2c1450]
- (id /* block */)didClose {
    return self->_didClose;
}

// [0x2c1450..0x2c145c]
- (void)setDidClose:(id /* block */)didClose {
    self->_didClose = didClose;
    return;
}

// [0x2c145c..0x2c1468]
- (id)pages {
    return self->_pages;
}

// [0x2c1468..0x2c1494]
- (void)setPages:(id)pages {
    self->_pages = pages;
    return;
}

// [0x2c1494..0x2c14a0]
- (id)assistantWindow {
    return self->_assistantWindow;
}

// [0x2c14a0..0x2c14cc]
- (void)setAssistantWindow:(id)assistantWindow {
    self->_assistantWindow = assistantWindow;
    return;
}

// [0x2c14cc..0x2c14d8]
- (id)canvas {
    return self->_canvas;
}

// [0x2c14d8..0x2c1504]
- (void)setCanvas:(id)canvas {
    self->_canvas = canvas;
    return;
}

// [0x2c1504..0x2c1510]
- (id)panelPositionKey {
    return self->_panelPositionKey;
}

// [0x2c1510..0x2c151c]
- (void)setPanelPositionKey:(id)panelPositionKey {
    self->_panelPositionKey = panelPositionKey;
    return;
}

// [0x2c151c..0x2c1528]
- (BOOL)closing {
    return self->_closing;
}

// [0x2c1528..0x2c1534]
- (void)setClosing:(BOOL)closing {
    self->_closing = closing;
    return;
}

// [0x2c1534..0x2c1540]
- (BOOL)notified {
    return self->_notified;
}

// [0x2c1540..0x2c154c]
- (void)setNotified:(BOOL)notified {
    self->_notified = notified;
    return;
}

// [0x2c154c..0x2c1558]
- (BOOL)dismissalRequested {
    return self->_dismissalRequested;
}

// [0x2c1558..0x2c1564]
- (void)setDismissalRequested:(BOOL)dismissalRequested {
    self->_dismissalRequested = dismissalRequested;
    return;
}

// [0x2c1564..0x2c1570]
- (id /* block */)closeCompletion {
    return self->_closeCompletion;
}

// [0x2c1570..0x2c157c]
- (void)setCloseCompletion:(id /* block */)closeCompletion {
    self->_closeCompletion = closeCompletion;
    return;
}


@end
