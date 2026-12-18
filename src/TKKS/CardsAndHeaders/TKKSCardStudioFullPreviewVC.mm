// ============================================================================
//  TKKSCardStudioFullPreviewVC.mm
//  Subsystem : TKKS / CardsAndHeaders
//  Hierarchy : TKKSCardStudioFullPreviewVC : UIViewController
//  Layout    : Binary Class @ 0x8818a8 | Instance Size: 24 bytes
//  Members   : 2 ivars, 2 properties, 11 methods, 1 helper/hook funcs
//  Class Refs: DAITheme, TKKSMessageOverlayView, UIButton, UIColor, UIFont
// ============================================================================

#import "DYinsHeaders.h"
#import "HostAppHeaders.h"

#pragma mark - Associated Static Helpers, Block Callbacks & Hook Replacements

// [0x11f7ec..0x11f88c]
DYVal hook_or_fn_0x11f7ec(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10;
    if (!arg0) goto label_0x11f880;
    r1 = DYMsg(arg0, @selector(setDelegate:), 0);
    r2 = DYMsg(arg0, @selector(store));
    r3 = DYMsg(r2, @selector(loadCachedSnapshotIfEmpty));
    r4 = DYMsg(arg0, @selector(store));
    r5 = DYMsg(r4, @selector(allItems));
    r6 = DYMsg(r5, @selector(count));
    if (r6) goto label_0x11f874;
    r7 = DYMsg(arg0, @selector(store));
    r8 = DYMsg(r7, @selector(loadDemoPreviewDataIfEmpty));

label_0x11f874: ;
    r9 = DYMsg(arg0, @selector(applyConfigChanges));
    r10 = DYMsg(arg0, @selector(reloadAllData));

label_0x11f880: ;
    return arg0;
}

#pragma mark - @implementation TKKSCardStudioFullPreviewVC

@implementation TKKSCardStudioFullPreviewVC

// [0x11f37c..0x11f5b0]
- (void)viewDidLoad {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12, r13, r14, r15, r16;
    DYVal r17, r18, r19, r20, r21, r22, r23, r24, r25, r26, r27, r28, r29, r30, r31, r32;
    DYVal r33, r34, r35, r36, r37;
    double d0 = 0.0, d1 = 0.0, d2 = 0.0, d3 = 0.0;
    r1 = DYMsgSuper(self, class_getSuperclass(objc_getClass("TKKSCardStudioFullPreviewVC")), @selector(viewDidLoad));
    r2 = DYMsg(objc_getClass("DAITheme"), @selector(canvasBg));
    r3 = DYMsg(self, @selector(view));
    r4 = DYMsg(r3, @selector(setBackgroundColor:), r2);
    r5 = DYMsg(self, @selector(view));
    r6 = DYMsg(r5, @selector(bounds));
    r7 = DYMsg(DYMsg(objc_getClass("TKKSMessageOverlayView"), @selector(alloc)), @selector(initWithFrame:), CGRectMake(d0, d1, d2, d3));
    self->_overlayView = r7;
    r8 = DYMsg(self->_overlayView, @selector(setAutoresizingMask:), 18);
    r9 = DYMsg(self, @selector(view));
    r10 = DYMsg(r9, @selector(addSubview:), self->_overlayView);
    r11 = hook_or_fn_0x11f7ec(self->_overlayView, @selector(viewDidLoad), self->_overlayView);
    r12 = DYMsg(objc_getClass("UIButton"), @selector(buttonWithType:), 0);
    self->_closePill = r12;
    r13 = DYMsg(self->_closePill, @selector(setTitle:forState:), @"返回卡片工坊", 0);
    r14 = DYMsg(objc_getClass("DAITheme"), @selector(monoAccentFg));
    r15 = DYMsg(self->_closePill, @selector(setTitleColor:forState:), r14, 0);
    r16 = DYMsg(objc_getClass("DAITheme"), @selector(monoAccentBg));
    r17 = DYMsg(self->_closePill, @selector(setBackgroundColor:), r16);
    r18 = DYMsg(objc_getClass("UIFont"), @selector(systemFontOfSize:weight:), r16, 0);
    r19 = DYMsg(self->_closePill, @selector(titleLabel));
    r20 = DYMsg(r19, @selector(setFont:), r18);
    r21 = DYMsg(self->_closePill, @selector(layer));
    r22 = DYMsg(r21, @selector(setCornerRadius:), 21);
    r23 = DYMsg(self->_closePill, @selector(layer));
    r24 = DYMsg(r23, @selector(setCornerCurve:), DYVal(kCACornerCurveContinuous));
    r25 = DYMsg(objc_getClass("UIColor"), @selector(blackColor));
    r26 = DYMsg(r25, @selector(CGColor));
    r27 = DYMsg(self->_closePill, @selector(layer));
    r28 = DYMsg(r27, @selector(setShadowColor:), r26);
    r29 = DYMsg(self->_closePill, @selector(layer));
    r30 = DYMsg(r29, @selector(setShadowOpacity:), r26);
    r31 = DYMsg(self->_closePill, @selector(layer));
    r32 = DYMsg(r31, @selector(setShadowRadius:), r26);
    r33 = DYMsg(self->_closePill, @selector(layer));
    r34 = DYMsg(r33, @selector(setShadowOffset:), r26);
    r35 = DYMsg(self->_closePill, @selector(addTarget:action:forControlEvents:), self, @selector(handleClose), 64);
    r36 = DYMsg(self, @selector(view));
    r37 = DYMsg(r36, @selector(addSubview:), self->_closePill);
    return;
}

// [0x11f5b0..0x11f5ec]
- (void)viewDidAppear:(BOOL)viewDidAppear {
    DYVal r1, r2;
    r1 = DYMsgSuper(self, class_getSuperclass(objc_getClass("TKKSCardStudioFullPreviewVC")), @selector(viewDidAppear:), viewDidAppear);
    r2 = DYMsg(self->_overlayView, @selector(setOverlayVisibleOnScreen:), 1);
    return;
}

// [0x11f5ec..0x11f628]
- (void)viewWillDisappear:(BOOL)viewWillDisappear {
    DYVal r1, r2;
    r1 = DYMsgSuper(self, class_getSuperclass(objc_getClass("TKKSCardStudioFullPreviewVC")), @selector(viewWillDisappear:), viewWillDisappear);
    r2 = DYMsg(self->_overlayView, @selector(setOverlayVisibleOnScreen:), 0);
    return;
}

// [0x11f628..0x11f670]
- (void)dealloc {
    DYVal r1, r2;
    r1 = DYMsg(self->_overlayView, @selector(setOverlayVisibleOnScreen:), 0);
    r2 = DYMsgSuper(self, class_getSuperclass(objc_getClass("TKKSCardStudioFullPreviewVC")), @selector(dealloc));
    return;
}

// [0x11f670..0x11f750]
- (void)viewDidLayoutSubviews {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12, r13;
    double d0 = 0.0, d1 = 0.0, d10 = 0.0, d2 = 0.0, d3 = 0.0, d8 = 0.0, d9 = 0.0;
    r1 = DYMsgSuper(self, class_getSuperclass(objc_getClass("TKKSCardStudioFullPreviewVC")), @selector(viewDidLayoutSubviews));
    r2 = DYMsg(self, @selector(view));
    r3 = DYMsg(r2, @selector(bounds));
    r4 = DYMsg(self->_overlayView, @selector(setFrame:), CGRectMake(d0, d1, d2, d3));
    r5 = DYMsg(self, @selector(view));
    r6 = DYMsg(r5, @selector(bounds));
    r7 = DYCallSDK(CGRectGetWidth, r6, @selector(viewDidLayoutSubviews));
    r8 = DYMsg(self, @selector(view));
    r9 = DYMsg(r8, @selector(bounds));
    r10 = DYCallSDK(CGRectGetHeight, r9, @selector(viewDidLayoutSubviews));
    r11 = DYMsg(self, @selector(view));
    r12 = DYMsg(r11, @selector(safeAreaInsets));
    r13 = DYMsg(self->_closePill, @selector(setFrame:), CGRectMake(((d8 + -148) * 0.5), (((d9 - d10) + -42) + -18), 148, 42));
    return;
}

// [0x11f750..0x11f754]
- (void)handleClose {
    DYMsg(self, @selector(dismissViewControllerAnimated:completion:), 1, 0);
    return;
}

// [0x11f754..0x11f760]
- (id)overlayView {
    return self->_overlayView;
}

// [0x11f760..0x11f78c]
- (void)setOverlayView:(id)overlayView {
    self->_overlayView = overlayView;
    return;
}

// [0x11f78c..0x11f798]
- (id)closePill {
    return self->_closePill;
}

// [0x11f798..0x11f7c4]
- (void)setClosePill:(id)closePill {
    self->_closePill = closePill;
    return;
}


@end
