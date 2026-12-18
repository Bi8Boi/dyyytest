// ============================================================================
//  DIDuoDockLiveAdjustVC.mm
//  Subsystem : DI / Features
//  Hierarchy : DIDuoDockLiveAdjustVC : UIViewController <UIGestureRecognizerDelegate>
//  Layout    : Binary Class @ 0x889030 | Instance Size: 72 bytes
//  Members   : 8 ivars, 12 properties, 25 methods, 1 helper/hook funcs
//  Pref Keys : DYInsDuoDockOffsetX, DYInsDuoDockOffsetY, DYInsDuoDockScale, DYInsDuoDockSide
//  Class Refs: DIXPassthroughWindow, NSString, NSUserDefaults, UIButton, UIColor, UIFont, UILabel, UIPanGestureRecognizer (+4 more)
// ============================================================================

#import "DYinsHeaders.h"
#import "HostAppHeaders.h"

#pragma mark - Associated Static Helpers, Block Callbacks & Hook Replacements

// [0x4a5d6c..0x4a5ea8]
DYVal hook_or_fn_0x4a5d6c(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12, r13, r14;
    DYVal v0, v30;
    if (!arg0) goto label_0x4a5ea0;
    if (!arg1) goto label_0x4a5ea0;
    r1 = DYMsg(arg2, @selector(translationInView:), arg1);
    r2 = DYMsg(arg0, @selector(center));
    r3 = DYMsg(arg0, @selector(center));
    r4 = DYMsg(arg0, @selector(bounds));
    r5 = DYCallSDK(CGRectGetWidth, r4, arg1, arg1, v30);
    r6 = DYMsg(arg0, @selector(bounds));
    r7 = DYCallSDK(CGRectGetHeight, r6, arg1, arg1, v30);
    r8 = DYMsg(arg1, @selector(safeAreaInsets));
    r9 = DYMsg(arg1, @selector(bounds));
    r10 = DYCallSDK(CGRectGetWidth, r9, arg1, arg1, v30);
    r11 = DYMsg(arg1, @selector(bounds));
    r12 = DYCallSDK(CGRectGetHeight, r11, arg1, arg1, v30);
    r13 = DYMsg(arg0, @selector(setCenter:), arg1);
    r14 = DYMsg(arg2, @selector(setTranslation:inView:), arg1, v30);
    return arg1;

label_0x4a5ea0: ;
    return v0;
}

#pragma mark - @implementation DIDuoDockLiveAdjustVC

@implementation DIDuoDockLiveAdjustVC

// [0x4a50e0..0x4a5650]
- (void)viewDidLoad {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12, r13, r14, r15, r16;
    DYVal r17, r18, r19, r20, r21, r22, r23, r24, r25, r26, r27, r28, r29, r30, r31, r32;
    DYVal r33, r34, r35, r36, r37, r38, r39, r40, r41, r42, r43, r44, r45, r46, r47, r48;
    DYVal r49, r50, r51, r52, r53, r54, r55, r56, r57, r58, r59, r60, r61, r62, r63, r64;
    DYVal r65, r66, r67, r68, r69, r70, r71, r72, r73, r74, r75, r76, r77;
    DYVal local_0x8;
    DYVal v5, v6, v7;
    double d10 = 0.0, d8 = 0.0, d9 = 0.0;
    r1 = DYMsgSuper(self, class_getSuperclass(objc_getClass("DIDuoDockLiveAdjustVC")), @selector(viewDidLoad));
    r2 = DYMsg(objc_getClass("UIColor"), @selector(clearColor));
    r3 = DYMsg(self, @selector(view));
    r4 = DYMsg(r3, @selector(setBackgroundColor:), r2);
    g_data_0x88bf39 = 1;
    r5 = hook_or_fn_0x4886a4(r2, @selector(viewDidLoad), r2);
    r6 = DYMsg(self, @selector(view));
    r7 = DYMsg(r6, @selector(bounds));
    r8 = DYCallSDK(CGRectGetWidth, r7, @selector(viewDidLoad), r2);
    r9 = DYMsg(self, @selector(view));
    r10 = DYMsg(r9, @selector(bounds));
    r11 = DYCallSDK(CGRectGetHeight, r10, @selector(viewDidLoad), r2);
    r12 = DYMsg(DYMsg(objc_getClass("UIVisualEffectView"), @selector(alloc)), @selector(initWithEffect:), 0);
    self->_panelGlass = r12;
    r13 = DYMsg(self->_panelGlass, @selector(setFrame:), CGRectMake(((d9 - d8) * 0.5), ((d10 + -282) + -36), -36, 282));
    r14 = DYMsg(self->_panelGlass, @selector(layer));
    r15 = DYMsg(r14, @selector(setCornerRadius:), 26);
    r16 = DYMsg(self->_panelGlass, @selector(setClipsToBounds:), 1);
    r17 = DYMsg(self, @selector(view));
    r18 = DYMsg(r17, @selector(addSubview:), self->_panelGlass);
    r19 = DYMsg(objc_getClass("DIXPassthroughWindow"), @selector(class));
    r20 = DYCallSDK(objc_opt_isKindOfClass, g_data_0x890ed8, r19, self->_panelGlass);
    if (!(r20 & 1)) goto label_0x4a5234;
    r21 = DYMsg(g_data_0x890ed8, @selector(setInteractiveCardView:), self->_panelGlass);
    r22 = DYMsg(DYMsg(objc_getClass("UIPanGestureRecognizer"), @selector(alloc)), @selector(initWithTarget:action:), self, @selector(handlePanelPan:));
    r23 = DYMsg(r22, @selector(setDelegate:), self);
    r24 = DYMsg(self->_panelGlass, @selector(addGestureRecognizer:), r22);
    r25 = DYCallSDK(dispatch_async, dispatch_main_q, &local_0x8, r22, @selector(handlePanelPan:));
    r26 = DYMsg(self->_panelGlass, @selector(contentView));
    r27 = DYMsg(DYMsg(objc_getClass("UIView"), @selector(alloc)), @selector(initWithFrame:), CGRectMake(((d8 + -36) * 0.5), 7, 36, 4));
    r28 = DYMsg(objc_getClass("UIColor"), @selector(colorWithWhite:alpha:), r22, @selector(handlePanelPan:));
    r29 = DYMsg(r27, @selector(setBackgroundColor:), r28);
    r30 = DYMsg(r27, @selector(layer));
    r31 = DYMsg(r30, @selector(setCornerRadius:), 2);
    r32 = DYMsg(r27, @selector(setUserInteractionEnabled:), 0);
    r33 = DYMsg(r26, @selector(addSubview:), r27);
    r34 = DYMsg(DYMsg(objc_getClass("UILabel"), @selector(alloc)), @selector(initWithFrame:), CGRectMake(18, 18, 190, 22));
    r35 = DYMsg(r34, @selector(setText:), @"Duo 侧边栏实时调节");
    r36 = DYMsg(objc_getClass("UIFont"), @selector(systemFontOfSize:weight:), @"Duo 侧边栏实时调节", @selector(handlePanelPan:));
    r37 = DYMsg(r34, @selector(setFont:), r36);
    r38 = DYMsg(objc_getClass("UIColor"), @selector(whiteColor));
    r39 = DYMsg(r34, @selector(setTextColor:), r38);
    r40 = DYMsg(r26, @selector(addSubview:), r34);
    r41 = DYMsg(objc_getClass("UIButton"), @selector(buttonWithType:), 1);
    r42 = DYMsg(r41, @selector(setFrame:), CGRectMake((d8 + -114), 16, 190, 26));
    r43 = DYMsg(r41, @selector(setTitle:forState:), @"重置", 0);
    r44 = DYMsg(objc_getClass("UIColor"), @selector(colorWithWhite:alpha:), @"重置", 0);
    r45 = DYMsg(r41, @selector(setTitleColor:forState:), r44, 0);
    r46 = DYMsg(objc_getClass("UIFont"), @selector(systemFontOfSize:weight:), r44, 0);
    r47 = DYMsg(r41, @selector(titleLabel));
    r48 = DYMsg(r47, @selector(setFont:), r46);
    r49 = DYMsg(r41, @selector(addTarget:action:forControlEvents:), self, @selector(handleReset), 64);
    r50 = DYMsg(r26, @selector(addSubview:), r41);
    r51 = DYMsg(objc_getClass("UIButton"), @selector(buttonWithType:), 1);
    r52 = DYMsg(r51, @selector(setFrame:), CGRectMake((d8 + -62), 16, 190, 26));
    r53 = DYMsg(objc_getClass("UIColor"), @selector(colorWithWhite:alpha:), 1, @selector(handleReset));
    r54 = DYMsg(r51, @selector(setBackgroundColor:), r53);
    r55 = DYMsg(r51, @selector(layer));
    r56 = DYMsg(r55, @selector(setCornerRadius:), 13);
    r57 = DYMsg(r51, @selector(setTitle:forState:), @"完成", 0);
    r58 = DYMsg(objc_getClass("UIColor"), @selector(whiteColor));
    r59 = DYMsg(r51, @selector(setTitleColor:forState:), r58, 0);
    r60 = DYMsg(objc_getClass("UIFont"), @selector(systemFontOfSize:weight:), r58, 0);
    r61 = DYMsg(r51, @selector(titleLabel));
    r62 = DYMsg(r61, @selector(setFont:), r60);
    r63 = DYMsg(r51, @selector(addTarget:action:forControlEvents:), self, @selector(handleDone), 64);
    r64 = DYMsg(r26, @selector(addSubview:), r51);
    r65 = DYMsg(DYMsg(objc_getClass("UISegmentedControl"), @selector(alloc)), @selector(initWithItems:), @[@"右侧", @"左侧", @"陀螺仪正", @"陀螺仪反"]);
    self->_sideSeg = r65;
    r66 = DYMsg(self->_sideSeg, @selector(setFrame:), CGRectMake(18, 52, 190, 30));
    r67 = hook_or_fn_0x45bdcc(r66, &local_0x8, @[@"右侧", @"左侧", @"陀螺仪正", @"陀螺仪反"], @selector(handleDone));
    r68 = DYMsg(self->_sideSeg, @selector(setSelectedSegmentIndex:), r67);
    r69 = DYMsg(self->_sideSeg, @selector(addTarget:action:forControlEvents:), self, @selector(handleChanged), 0x1000);
    r70 = DYMsg(r26, @selector(addSubview:), self->_sideSeg);
    r71 = hook_or_fn_0x45be44(r70, &local_0x8, self->_sideSeg, @selector(handleChanged));
    r72 = DYMsg(self, @selector(addSliderRowTitle:y:min:max:val:outValLabel:width:), @"整体缩放", &(self->_scaleValLbl), 0x1000, v5, v6, v7, 0);
    self->_scaleSlider = r72;
    r73 = hook_or_fn_0x45bec4(self->_scaleSlider, &local_0x8, @"整体缩放", &(self->_scaleValLbl));
    r74 = DYMsg(self, @selector(addSliderRowTitle:y:min:max:val:outValLabel:width:), @"左右偏移 X", &(self->_xValLbl), 0x1000, v5, v6, v7, 0);
    self->_xSlider = r74;
    r75 = hook_or_fn_0x45bf40(self->_xSlider, &local_0x8, @"左右偏移 X", &(self->_xValLbl));
    r76 = DYMsg(self, @selector(addSliderRowTitle:y:min:max:val:outValLabel:width:), @"上下偏移 Y", &(self->_yValLbl), 0x1000, v5, v6, v7, 0);
    self->_ySlider = r76;
    r77 = DYMsg(self, @selector(syncLabels));
    return;

label_0x4a5234: ;
    return;
}

// [0x4a5650..0x4a566c]
- (BOOL)gestureRecognizer:(id)gestureRecognizer shouldReceiveTouch:(id)shouldReceiveTouch {
    DYVal r1;
    r1 = hook_or_fn_0x4a5ea8(shouldReceiveTouch, gestureRecognizer, shouldReceiveTouch);
    return r1;
}

// [0x4a566c..0x4a56c0]
- (void)handlePanelPan:(id)handlePanelPan {
    DYVal r1, r2, r3;
    r1 = DYMsg(self, @selector(panelGlass));
    r2 = DYMsg(self, @selector(view));
    r3 = hook_or_fn_0x4a5d6c(r1, r2, handlePanelPan);
    return;
}

// [0x4a56c0..0x4a58a0]
- (id)addSliderRowTitle:(id)addSliderRowTitle y:(double)y min:(float)min max:(float)max val:(float)val outValLabel:(id *)outValLabel width:(double)width {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12, r13, r14, r15, r16;
    DYVal r17, r18, r19, r20, r21, r22, r23, r24, r25, r26;
    double d11 = 0.0, d12 = 0.0;
    r1 = DYMsg(self, @selector(panelGlass));
    r2 = DYMsg(r1, @selector(contentView));
    r3 = DYMsg(DYMsg(objc_getClass("UILabel"), @selector(alloc)), @selector(initWithFrame:), CGRectMake(18, y, 120, 18));
    r4 = DYMsg(r3, @selector(setText:), addSliderRowTitle);
    r5 = DYMsg(objc_getClass("UIFont"), @selector(systemFontOfSize:weight:), addSliderRowTitle, y);
    r6 = DYMsg(r3, @selector(setFont:), r5);
    r7 = DYMsg(objc_getClass("UIColor"), @selector(colorWithWhite:alpha:), r5, y);
    r8 = DYMsg(r3, @selector(setTextColor:), r7);
    r9 = DYMsg(r2, @selector(addSubview:), r3);
    r10 = DYMsg(DYMsg(objc_getClass("UILabel"), @selector(alloc)), @selector(initWithFrame:), CGRectMake((d11 + -86), 0.86, 68, 18));
    r11 = DYMsg(r10, @selector(setTextAlignment:), 2);
    r12 = DYMsg(objc_getClass("UIFont"), @selector(monospacedDigitSystemFontOfSize:weight:), 2, y);
    r13 = DYMsg(r10, @selector(setFont:), r12);
    r14 = DYMsg(objc_getClass("UIColor"), @selector(whiteColor));
    r15 = DYMsg(r10, @selector(setTextColor:), r14);
    r16 = DYMsg(r2, @selector(addSubview:), r10);
    *y = r10;
    r17 = DYMsg(DYMsg(objc_getClass("UISlider"), @selector(alloc)), @selector(initWithFrame:), CGRectMake(18, (d12 + 18), (d11 + -36), 28));
    r18 = DYMsg(r17, @selector(setMinimumValue:), r10);
    r19 = DYMsg(r17, @selector(setMaximumValue:), r10);
    r20 = DYMsg(r17, @selector(setValue:), r10);
    r21 = DYMsg(objc_getClass("UIColor"), @selector(whiteColor));
    r22 = DYMsg(r17, @selector(setMinimumTrackTintColor:), r21);
    r23 = DYMsg(objc_getClass("UIColor"), @selector(colorWithWhite:alpha:), r21, y);
    r24 = DYMsg(r17, @selector(setMaximumTrackTintColor:), r23);
    r25 = DYMsg(r17, @selector(addTarget:action:forControlEvents:), self, @selector(handleChanged), 0x1000);
    r26 = DYMsg(r2, @selector(addSubview:), r17);
    return r17;
}

// [0x4a58a0..0x4a59b4]
- (void)syncLabels {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12, r13, r14, r15;
    r1 = DYMsg(self, @selector(scaleSlider));
    r2 = DYMsg(r1, @selector(value));
    r3 = DYMsg(objc_getClass("NSString"), @selector(stringWithFormat:), @"%ld%%");
    r4 = DYMsg(self, @selector(scaleValLbl));
    r5 = DYMsg(r4, @selector(setText:), r3);
    r6 = DYMsg(self, @selector(xSlider));
    r7 = DYMsg(r6, @selector(value));
    r8 = DYMsg(objc_getClass("NSString"), @selector(stringWithFormat:), @"%ld pt");
    r9 = DYMsg(self, @selector(xValLbl));
    r10 = DYMsg(r9, @selector(setText:), r8);
    r11 = DYMsg(self, @selector(ySlider));
    r12 = DYMsg(r11, @selector(value));
    r13 = DYMsg(objc_getClass("NSString"), @selector(stringWithFormat:), @"%ld pt");
    r14 = DYMsg(self, @selector(yValLbl));
    r15 = DYMsg(r14, @selector(setText:), r13);
    return;
}

// [0x4a59b4..0x4a5aa0] // Keys: DYInsDuoDockOffsetX, DYInsDuoDockOffsetY, DYInsDuoDockScale, DYInsDuoDockSide
- (void)handleChanged {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12, r13, r14, r15;
    r1 = DYMsg(objc_getClass("NSUserDefaults"), @selector(standardUserDefaults));
    r2 = DYMsg(self, @selector(sideSeg));
    r3 = DYMsg(r2, @selector(selectedSegmentIndex));
    r4 = DYMsg(r1, @selector(setInteger:forKey:), r3, @"DYInsDuoDockSide");
    r5 = DYMsg(self, @selector(scaleSlider));
    r6 = DYMsg(r5, @selector(value));
    r7 = DYMsg(r1, @selector(setDouble:forKey:), @"DYInsDuoDockScale", @"DYInsDuoDockSide");
    r8 = DYMsg(self, @selector(xSlider));
    r9 = DYMsg(r8, @selector(value));
    r10 = DYMsg(r1, @selector(setDouble:forKey:), @"DYInsDuoDockOffsetX", @"DYInsDuoDockSide");
    r11 = DYMsg(self, @selector(ySlider));
    r12 = DYMsg(r11, @selector(value));
    r13 = DYMsg(r1, @selector(setDouble:forKey:), @"DYInsDuoDockOffsetY", @"DYInsDuoDockSide");
    r14 = DYMsg(self, @selector(syncLabels));
    g_data_0x88b408 = (g_data_0x88b408 + 1);
    r15 = hook_or_fn_0x4886a4(r14, @"DYInsDuoDockOffsetY", @"DYInsDuoDockSide");
    return;
}

// [0x4a5aa0..0x4a5b24]
- (void)handleReset {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8;
    r1 = DYMsg(self, @selector(sideSeg));
    r2 = DYMsg(r1, @selector(setSelectedSegmentIndex:), 0);
    r3 = DYMsg(self, @selector(scaleSlider));
    r4 = DYMsg(r3, @selector(setValue:), 0);
    r5 = DYMsg(self, @selector(xSlider));
    r6 = DYMsg(r5, @selector(setValue:), 0);
    r7 = DYMsg(self, @selector(ySlider));
    r8 = DYMsg(r7, @selector(setValue:), 0);
    DYMsg(self, @selector(handleChanged));
    return;
}

// [0x4a5b24..0x4a5b6c]
- (void)handleDone {
    DYVal r1, r2, r3;
    r1 = hook_or_fn_0x4412bc(self);
    g_data_0x88bf39 = 0;
    if (!g_data_0x890ed8) goto label_0x4a5b60;
    r2 = DYMsg(g_data_0x890ed8, @selector(setHidden:), 1);
    r3 = DYMsg(g_data_0x890ed8, @selector(setRootViewController:), 0);
    g_data_0x890ed8 = 0;

label_0x4a5b60: ;
    hook_or_fn_0x4886a4();
    return;
}

// [0x4a5b6c..0x4a5b78]
- (id)panelGlass {
    return self->_panelGlass;
}

// [0x4a5b78..0x4a5ba4]
- (void)setPanelGlass:(id)panelGlass {
    self->_panelGlass = panelGlass;
    return;
}

// [0x4a5ba4..0x4a5bb0]
- (id)sideSeg {
    return self->_sideSeg;
}

// [0x4a5bb0..0x4a5bdc]
- (void)setSideSeg:(id)sideSeg {
    self->_sideSeg = sideSeg;
    return;
}

// [0x4a5bdc..0x4a5be8]
- (id)scaleSlider {
    return self->_scaleSlider;
}

// [0x4a5be8..0x4a5c14]
- (void)setScaleSlider:(id)scaleSlider {
    self->_scaleSlider = scaleSlider;
    return;
}

// [0x4a5c14..0x4a5c20]
- (id)xSlider {
    return self->_xSlider;
}

// [0x4a5c20..0x4a5c4c]
- (void)setXSlider:(id)xSlider {
    self->_xSlider = xSlider;
    return;
}

// [0x4a5c4c..0x4a5c58]
- (id)ySlider {
    return self->_ySlider;
}

// [0x4a5c58..0x4a5c84]
- (void)setYSlider:(id)ySlider {
    self->_ySlider = ySlider;
    return;
}

// [0x4a5c84..0x4a5c90]
- (id)scaleValLbl {
    return self->_scaleValLbl;
}

// [0x4a5c90..0x4a5cbc]
- (void)setScaleValLbl:(id)scaleValLbl {
    self->_scaleValLbl = scaleValLbl;
    return;
}

// [0x4a5cbc..0x4a5cc8]
- (id)xValLbl {
    return self->_xValLbl;
}

// [0x4a5cc8..0x4a5cf4]
- (void)setXValLbl:(id)xValLbl {
    self->_xValLbl = xValLbl;
    return;
}

// [0x4a5cf4..0x4a5d00]
- (id)yValLbl {
    return self->_yValLbl;
}

// [0x4a5d00..0x4a5d2c]
- (void)setYValLbl:(id)yValLbl {
    self->_yValLbl = yValLbl;
    return;
}


@end
