// ============================================================================
//  DIInsLiveRightSpacingHUD.mm
//  Subsystem : DIIns / PlaybackAndOverlay
//  Hierarchy : DIInsLiveRightSpacingHUD : UIView <UIGestureRecognizerDelegate>
//  Layout    : Binary Class @ 0x888978 | Instance Size: 56 bytes
//  Members   : 6 ivars, 10 properties, 22 methods, 8 helper/hook funcs
//  Pref Keys : DYInsDYskinHomeRailVerticalOffset, DYInsXStyleEnabled
//  Class Refs: NSNotificationCenter, NSString, NSUserDefaults, TKKSConfig, UIBlurEffect, UIButton, UIColor, UIControl (+7 more)
// ============================================================================

#import "DYinsHeaders.h"
#import "HostAppHeaders.h"

#pragma mark - Associated Static Helpers, Block Callbacks & Hook Replacements

// [0x44ce84..0x44cf74] // Keys: DYInsDYskinHomeRailVerticalOffset | Refs: NSNotificationCenter, NSUserDefaults, TKKSConfig
DYVal hook_or_fn_0x44ce84(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11;
    DYVal w1;
    g_data_0x88bf0a = 1;
    r1 = DYMsg(objc_getClass("NSUserDefaults"), @selector(standardUserDefaults));
    r2 = DYMsg(r1, @selector(setInteger:forKey:), 0, @"DYInsDYskinHomeRailVerticalOffset");
    if (!DYCallSDK(NSClassFromString, @"TKKSConfig")) goto label_0x44cf2c;
    r3 = DYCallSDK(objc_opt_respondsToSelector, DYCallSDK(NSClassFromString, @"TKKSConfig"), @selector(shared), 0, @"DYInsDYskinHomeRailVerticalOffset");
    if (!(r3 & 1)) goto label_0x44cf2c;
    r4 = DYMsg(DYCallSDK(NSClassFromString, @"TKKSConfig"), @selector(performSelector:), @selector(shared));
    r5 = DYMsg(r4, @selector(setValue:forKey:), 0x802590, @"homeRailVerticalOffset");

label_0x44cf2c: ;
    r6 = hook_or_fn_0x44cbd8();
    r7 = DYMsg(objc_getClass("NSNotificationCenter"), @selector(defaultCenter));
    r8 = DYMsg(r7, @selector(postNotificationName:object:), @"DIInsRightStackLiveDidChangeNotification", 0);
    return r1;
    if (w1 != 1) goto label_0x44cf70;
    r9 = DYCallSDK(objc_begin_catch, r1, @"DIInsRightStackLiveDidChangeNotification", 0);
    r10 = DYCallSDK(objc_end_catch, r9, @"DIInsRightStackLiveDidChangeNotification", 0);
    goto label_0x44cf28;

label_0x44cf70: ;
    r11 = __Unwind_Resume();

label_0x44cf28: ;
    return (DYVal)DYVal();
}

// [0x44cf74..0x44d008] // Refs: UIControl, UIScrollView
DYVal hook_or_fn_0x44cf74(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6;
    r1 = DYMsg(arg0, @selector(view));
    if (!r1) goto label_0x44cff0;

label_0x44cfac: ;
    r2 = DYMsg(objc_getClass("UIControl"), @selector(class));
    r3 = DYCallSDK(objc_opt_isKindOfClass, r1, r2);
    if ((r3 & 1)) goto label_0x44cfec;
    r4 = DYMsg(objc_getClass("UIScrollView"), @selector(class));
    r5 = DYCallSDK(objc_opt_isKindOfClass, r1, r4);
    if ((r5 & 1)) goto label_0x44cfec;
    r6 = DYMsg(r1, @selector(superview));
    if (!r6) goto label_0x44cff0;
    goto label_0x44cfac;

label_0x44cff0: ;
    return (r6 != 0);

label_0x44cfec: ;
    return (DYVal)DYVal();
}

// [0x44d008..0x44d038]
DYVal hook_or_fn_0x44d008(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2;
    DYVal v0;
    r1 = hook_or_fn_0x44d0c8(arg0, arg1, arg2, arg3);
    if ((r1 & 1)) goto label_0x44d02c;
    r2 = hook_or_fn_0x44cce8(r1, arg1, arg2, arg3);

label_0x44d02c: ;
    return v0;
}

// [0x44d038..0x44d068]
DYVal hook_or_fn_0x44d038(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2;
    DYVal v0;
    r1 = hook_or_fn_0x44d0c8(arg0, arg1, arg2, arg3);
    if ((r1 & 1)) goto label_0x44d05c;
    r2 = hook_or_fn_0x44cce8(r1, arg1, arg2, arg3);

label_0x44d05c: ;
    return v0;
}

// [0x44d068..0x44d098]
DYVal hook_or_fn_0x44d068(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2;
    DYVal v0;
    r1 = hook_or_fn_0x44d0c8(arg0, arg1, arg2, arg3);
    if ((r1 & 1)) goto label_0x44d08c;
    r2 = hook_or_fn_0x44cce8(r1, arg1, arg2, arg3);

label_0x44d08c: ;
    return v0;
}

// [0x44d098..0x44d0c8]
DYVal hook_or_fn_0x44d098(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2;
    DYVal v0;
    r1 = hook_or_fn_0x44d0c8(arg0, arg1, arg2, arg3);
    if ((r1 & 1)) goto label_0x44d0bc;
    r2 = hook_or_fn_0x44cce8(r1, arg1, arg2, arg3);

label_0x44d0bc: ;
    return v0;
}

// [0x44d0c8..0x44d104] // Keys: DYInsXStyleEnabled | Refs: NSUserDefaults
DYVal hook_or_fn_0x44d0c8(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2;
    r1 = DYMsg(objc_getClass("NSUserDefaults"), @selector(standardUserDefaults));
    r2 = DYMsg(r1, @selector(boolForKey:), @"DYInsXStyleEnabled");
    return r2;
}

// [0x44dc14..0x44dc40]
DYVal hook_or_fn_0x44dc14(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3;
    DYVal local_0x0;
    r1 = DYMsg(arg0[0x20], @selector(setAlpha:), 0.0);
    r2 = DYCallSDK(CGAffineTransformMakeScale, r1, arg1, arg2, arg3);
    r3 = DYMsg(arg0[0x20], @selector(setTransform:), &local_0x0);
    return r3;
}

#pragma mark - @implementation DIInsLiveRightSpacingHUD

@implementation DIInsLiveRightSpacingHUD

// [0x44d104..0x44d560]
- (id)initWithFrame:(CGRect)frame {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12, r13, r14, r15, r16;
    DYVal r17, r18, r19, r20, r21, r22, r23, r24, r25, r26, r27, r28, r29, r30, r31, r32;
    DYVal r33, r34, r35, r36, r37, r38, r39, r40, r41, r42, r43, r44, r45, r46, r47, r48;
    DYVal r49, r50, r51, r52, r53, r54, r55, r56, r57, r58, r59, r60, r61, r62, r63, r64;
    DYVal r65, r66, r67;
    DYVal v3, v5, v6, v7;
    double d1 = 0.0, d10 = 0.0, d2 = 0.0, d3 = 0.0;
    r1 = DYMsgSuper(self, class_getSuperclass(objc_getClass("DIInsLiveRightSpacingHUD")), @selector(initWithFrame:), CGRectMake(frame, d1, d2, d3));
    if (!r1) goto label_0x44d548;
    r2 = DYMsg(r1, @selector(layer));
    r3 = DYMsg(r2, @selector(setCornerRadius:), 22);
    r4 = DYMsg(r1, @selector(layer));
    r5 = DYMsg(r4, @selector(setCornerCurve:), DYVal(kCACornerCurveContinuous));
    r6 = DYMsg(r1, @selector(setClipsToBounds:), 1);
    r7 = DYMsg(r1, @selector(layer));
    r8 = DYMsg(r7, @selector(setBorderWidth:), 0.6);
    r9 = DYMsg(objc_getClass("UIColor"), @selector(colorWithWhite:alpha:), 1, v3);
    r10 = DYMsg(r9, @selector(CGColor));
    r11 = DYMsg(r1, @selector(layer));
    r12 = DYMsg(r11, @selector(setBorderColor:), r10);
    r13 = DYMsg(r1, @selector(layer));
    r14 = DYMsg(r13, @selector(setZPosition:), r10);
    r15 = DYMsg(objc_getClass("UIBlurEffect"), @selector(effectWithStyle:), 20);
    r16 = DYMsg(DYMsg(objc_getClass("UIVisualEffectView"), @selector(alloc)), @selector(initWithEffect:), r15);
    r17 = DYMsg(r1, @selector(bounds));
    r18 = DYMsg(r16, @selector(setFrame:), CGRectMake(9999, 0.22, d2, d3));
    r19 = DYMsg(r16, @selector(setAutoresizingMask:), 18);
    r20 = DYMsg(r1, @selector(addSubview:), r16);
    r21 = DYCallSDK(CGRectGetWidth, r20, @selector(initWithFrame:), r16);
    r22 = DYMsg(DYMsg(objc_getClass("UILabel"), @selector(alloc)), @selector(initWithFrame:), CGRectMake(16, 12, (d10 + -124), 22));
    r23 = DYMsg(r22, @selector(setText:), @"Ins 右侧控件调节");
    r24 = DYMsg(objc_getClass("UIFont"), @selector(systemFontOfSize:weight:), @"Ins 右侧控件调节", v3);
    r25 = DYMsg(r22, @selector(setFont:), r24);
    r26 = DYMsg(objc_getClass("UIColor"), @selector(whiteColor));
    r27 = DYMsg(r22, @selector(setTextColor:), r26);
    r28 = DYMsg(r1, @selector(addSubview:), r22);
    r29 = DYMsg(objc_getClass("UIButton"), @selector(buttonWithType:), 1);
    r30 = DYMsg(r29, @selector(setFrame:), CGRectMake((d10 + -108), 10, (d10 + -124), 26));
    r31 = DYMsg(r29, @selector(setTitle:forState:), @"重置", 0);
    r32 = DYMsg(objc_getClass("UIColor"), @selector(colorWithWhite:alpha:), @"重置", 0);
    r33 = DYMsg(r29, @selector(setTitleColor:forState:), r32, 0);
    r34 = DYMsg(objc_getClass("UIFont"), @selector(systemFontOfSize:weight:), r32, 0);
    r35 = DYMsg(r29, @selector(titleLabel));
    r36 = DYMsg(r35, @selector(setFont:), r34);
    r37 = DYMsg(objc_getClass("UIColor"), @selector(colorWithWhite:alpha:), r34, 0);
    r38 = DYMsg(r29, @selector(setBackgroundColor:), r37);
    r39 = DYMsg(r29, @selector(layer));
    r40 = DYMsg(r39, @selector(setCornerRadius:), 13);
    r41 = DYMsg(r29, @selector(addTarget:action:forControlEvents:), r1, @selector(handleReset), 64);
    r42 = DYMsg(r1, @selector(addSubview:), r29);
    r43 = DYMsg(objc_getClass("UIButton"), @selector(buttonWithType:), 1);
    r44 = DYMsg(r43, @selector(setFrame:), CGRectMake((d10 + -56), 10, 44, 26));
    r45 = DYMsg(r43, @selector(setTitle:forState:), @"完成", 0);
    r46 = DYMsg(objc_getClass("UIColor"), @selector(blackColor));
    r47 = DYMsg(r43, @selector(setTitleColor:forState:), r46, 0);
    r48 = DYMsg(objc_getClass("UIFont"), @selector(systemFontOfSize:weight:), r46, 0);
    r49 = DYMsg(r43, @selector(titleLabel));
    r50 = DYMsg(r49, @selector(setFont:), r48);
    r51 = DYMsg(objc_getClass("UIColor"), @selector(whiteColor));
    r52 = DYMsg(r43, @selector(setBackgroundColor:), r51);
    r53 = DYMsg(r43, @selector(layer));
    r54 = DYMsg(r53, @selector(setCornerRadius:), 13);
    r55 = DYMsg(r43, @selector(addTarget:action:forControlEvents:), r1, @selector(handleDone), 64);
    r56 = DYMsg(r1, @selector(addSubview:), r43);
    r57 = hook_or_fn_0x44dc74(r56, @selector(initWithFrame:), r43, @selector(handleDone));
    r58 = DYMsg(r1, @selector(makeRow:y:slider:min:max:val:), @"控件间距", &(((DIInsLiveRightSpacingHUD *)(id)DYVal(r1))->_slSpacing), 64, v5, v6, v7);
    ((DIInsLiveRightSpacingHUD *)(id)DYVal(r1))->_lblSpacing = r58;
    r59 = hook_or_fn_0x44d008(((DIInsLiveRightSpacingHUD *)(id)DYVal(r1))->_lblSpacing, @selector(initWithFrame:), @"控件间距", &(((DIInsLiveRightSpacingHUD *)(id)DYVal(r1))->_slSpacing));
    r60 = DYMsg(r1, @selector(makeRow:y:slider:min:max:val:), @"左右偏移 X", &(((DIInsLiveRightSpacingHUD *)(id)DYVal(r1))->_slX), 64, v5, v6, v7);
    ((DIInsLiveRightSpacingHUD *)(id)DYVal(r1))->_lblX = r60;
    r61 = hook_or_fn_0x44d038(((DIInsLiveRightSpacingHUD *)(id)DYVal(r1))->_lblX, @selector(initWithFrame:), @"左右偏移 X", &(((DIInsLiveRightSpacingHUD *)(id)DYVal(r1))->_slX));
    r62 = DYMsg(r1, @selector(makeRow:y:slider:min:max:val:), @"上下偏移 Y", &(((DIInsLiveRightSpacingHUD *)(id)DYVal(r1))->_slY), 64, v5, v6, v7);
    ((DIInsLiveRightSpacingHUD *)(id)DYVal(r1))->_lblY = r62;
    r63 = DYMsg(r1, @selector(refreshLabels));
    r64 = DYMsg(DYMsg(objc_getClass("UIPanGestureRecognizer"), @selector(alloc)), @selector(initWithTarget:action:), r1, @selector(handlePan:));
    r65 = DYMsg(r64, @selector(setDelegate:), r1);
    r66 = DYMsg(r64, @selector(setCancelsTouchesInView:), 0);
    r67 = DYMsg(r1, @selector(addGestureRecognizer:), r64);

label_0x44d548: ;
    return r1;
}

// [0x44d560..0x44d704]
- (id)makeRow:(id)makeRow y:(double)y slider:(id *)slider min:(float)min max:(float)max val:(float)val {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12, r13, r14, r15, r16;
    DYVal r17, r18, r19, r20, r21, r22, r23, r24, r25, r26, r27;
    DYVal v30;
    double d11 = 0.0, d12 = 0.0;
    r1 = DYMsg(self, @selector(bounds));
    r2 = DYCallSDK(CGRectGetWidth, r1, v30, makeRow, y);
    r3 = DYMsg(DYMsg(objc_getClass("UILabel"), @selector(alloc)), @selector(initWithFrame:), CGRectMake(16, y, 88, 16));
    r4 = DYMsg(r3, @selector(setText:), makeRow);
    r5 = DYMsg(objc_getClass("UIFont"), @selector(systemFontOfSize:weight:), makeRow, y);
    r6 = DYMsg(r3, @selector(setFont:), r5);
    r7 = DYMsg(objc_getClass("UIColor"), @selector(colorWithWhite:alpha:), r5, y);
    r8 = DYMsg(r3, @selector(setTextColor:), r7);
    r9 = DYMsg(self, @selector(addSubview:), r3);
    r10 = DYMsg(DYMsg(objc_getClass("UILabel"), @selector(alloc)), @selector(initWithFrame:), CGRectMake((d12 + -76), 1, 60, 16));
    r11 = DYMsg(r10, @selector(setTextAlignment:), 2);
    r12 = DYMsg(objc_getClass("UIFont"), @selector(monospacedDigitSystemFontOfSize:weight:), 2, y);
    r13 = DYMsg(r10, @selector(setFont:), r12);
    r14 = DYMsg(objc_getClass("UIColor"), @selector(whiteColor));
    r15 = DYMsg(r10, @selector(setTextColor:), r14);
    r16 = DYMsg(self, @selector(addSubview:), r10);
    r17 = DYMsg(DYMsg(objc_getClass("UISlider"), @selector(alloc)), @selector(initWithFrame:), CGRectMake(16, (d11 + 16), (d12 + -32), 26));
    r18 = DYMsg(r17, @selector(setMinimumValue:), r10);
    r19 = DYMsg(r17, @selector(setMaximumValue:), r10);
    r20 = DYMsg(r17, @selector(setValue:), r10);
    r21 = DYMsg(objc_getClass("UIColor"), @selector(whiteColor));
    r22 = DYMsg(r17, @selector(setMinimumTrackTintColor:), r21);
    r23 = DYMsg(objc_getClass("UIColor"), @selector(colorWithWhite:alpha:), r21, y);
    r24 = DYMsg(r17, @selector(setMaximumTrackTintColor:), r23);
    r25 = DYMsg(r17, @selector(addTarget:action:forControlEvents:), self, @selector(handleChanged), 0x1000);
    r26 = DYMsg(r17, @selector(addTarget:action:forControlEvents:), self, @selector(handleCommit), 448);
    r27 = DYMsg(self, @selector(addSubview:), r17);
    if (!y) goto label_0x44d6f0;
    *y = r17;
    return r10;

label_0x44d6f0: ;
    return (id)DYVal();
}

// [0x44d704..0x44d71c]
- (BOOL)gestureRecognizer:(id)gestureRecognizer shouldReceiveTouch:(id)shouldReceiveTouch {
    DYVal r1;
    r1 = hook_or_fn_0x44cf74(shouldReceiveTouch, gestureRecognizer, shouldReceiveTouch);
    return r1;
}

// [0x44d71c..0x44d824]
- (void)refreshLabels {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12, r13, r14, r15;
    r1 = DYMsg(self, @selector(slSpacing));
    r2 = DYMsg(r1, @selector(value));
    r3 = DYMsg(objc_getClass("NSString"), @selector(stringWithFormat:), @"%ldpt");
    r4 = DYMsg(self, @selector(lblSpacing));
    r5 = DYMsg(r4, @selector(setText:), r3);
    r6 = DYMsg(self, @selector(slX));
    r7 = DYMsg(r6, @selector(value));
    r8 = DYMsg(objc_getClass("NSString"), @selector(stringWithFormat:), @"%+.0fpt");
    r9 = DYMsg(self, @selector(lblX));
    r10 = DYMsg(r9, @selector(setText:), r8);
    r11 = DYMsg(self, @selector(slY));
    r12 = DYMsg(r11, @selector(value));
    r13 = DYMsg(objc_getClass("NSString"), @selector(stringWithFormat:), @"%+.0fpt");
    r14 = DYMsg(self, @selector(lblY));
    r15 = DYMsg(r14, @selector(setText:), r13);
    return;
}

// [0x44d824..0x44d8c0]
- (void)handleChanged {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9;
    double d0 = 0.0;
    r1 = DYMsg(self, @selector(refreshLabels));
    g_data_0x88bf0a = 1;
    r2 = DYMsg(self, @selector(slSpacing));
    r3 = DYMsg(r2, @selector(value));
    g_data_0x88b3f8 = d0;
    r4 = DYMsg(self, @selector(slX));
    r5 = DYMsg(r4, @selector(value));
    g_data_0x8904d0 = d0;
    r6 = DYMsg(self, @selector(slY));
    r7 = DYMsg(r6, @selector(value));
    g_data_0x8904d8 = d0;
    r8 = DYMsg(objc_getClass("NSNotificationCenter"), @selector(defaultCenter));
    r9 = DYMsg(r8, @selector(postNotificationName:object:), @"DIInsRightStackLiveDidChangeNotification", 0);
    return;
}

// [0x44d8c0..0x44d8c4]
- (void)handleCommit {
    hook_or_fn_0x44cbd8(self);
    return;
}

// [0x44d8c4..0x44d934]
- (void)handleReset {
    DYVal r1, r2, r3, r4, r5, r6, r7;
    DYVal v2;
    r1 = DYMsg(self, @selector(slSpacing));
    r2 = DYMsg(r1, @selector(setValue:), v2);
    r3 = DYMsg(self, @selector(slX));
    r4 = DYMsg(r3, @selector(setValue:), v2);
    r5 = DYMsg(self, @selector(slY));
    r6 = DYMsg(r5, @selector(setValue:), v2);
    r7 = DYMsg(self, @selector(handleChanged));
    hook_or_fn_0x44cbd8(r7);
    return;
}

// [0x44d934..0x44d98c]
- (void)handleDone {
    DYVal r1, r2;
    DYVal local_0x0, local_0x28;
    DYVal v4;
    r1 = hook_or_fn_0x44cbd8(self);
    r2 = DYMsg(objc_getClass("UIView"), @selector(animateWithDuration:animations:completion:), &local_0x28, &local_0x0, v4);
    return;
}

// [0x44d98c..0x44da8c]
- (void)handlePan:(id)handlePan {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12, r13, r14, r15, r16;
    DYVal r17;
    DYVal v2, v3, v30;
    r1 = DYMsg(self, @selector(superview));
    r2 = DYMsg(handlePan, @selector(translationInView:), r1);
    r3 = DYMsg(self, @selector(center));
    r4 = DYMsg(self, @selector(superview));
    if (!r4) goto label_0x44da54;
    r5 = DYMsg(self, @selector(bounds));
    r6 = DYCallSDK(CGRectGetWidth, r5, v30, r1);
    r7 = DYMsg(self, @selector(bounds));
    r8 = DYCallSDK(CGRectGetHeight, r7, v30, r1);
    r9 = DYMsg(self, @selector(superview));
    r10 = DYMsg(r9, @selector(bounds));
    r11 = DYCallSDK(CGRectGetWidth, r10, v30, r1);
    r12 = DYMsg(self, @selector(superview));
    r13 = DYMsg(r12, @selector(bounds));
    r14 = DYCallSDK(CGRectGetHeight, r13, v30, r1);

label_0x44da54: ;
    r15 = DYMsg(self, @selector(setCenter:), v2);
    r16 = DYMsg(self, @selector(superview));
    r17 = DYMsg(handlePan, @selector(setTranslation:inView:), r16, v3);
    return;
}

// [0x44da8c..0x44da98]
- (id)slSpacing {
    return self->_slSpacing;
}

// [0x44da98..0x44dac4]
- (void)setSlSpacing:(id)slSpacing {
    self->_slSpacing = slSpacing;
    return;
}

// [0x44dac4..0x44dad0]
- (id)slX {
    return self->_slX;
}

// [0x44dad0..0x44dafc]
- (void)setSlX:(id)slX {
    self->_slX = slX;
    return;
}

// [0x44dafc..0x44db08]
- (id)slY {
    return self->_slY;
}

// [0x44db08..0x44db34]
- (void)setSlY:(id)slY {
    self->_slY = slY;
    return;
}

// [0x44db34..0x44db40]
- (id)lblSpacing {
    return self->_lblSpacing;
}

// [0x44db40..0x44db6c]
- (void)setLblSpacing:(id)lblSpacing {
    self->_lblSpacing = lblSpacing;
    return;
}

// [0x44db6c..0x44db78]
- (id)lblX {
    return self->_lblX;
}

// [0x44db78..0x44dba4]
- (void)setLblX:(id)lblX {
    self->_lblX = lblX;
    return;
}

// [0x44dba4..0x44dbb0]
- (id)lblY {
    return self->_lblY;
}

// [0x44dbb0..0x44dbdc]
- (void)setLblY:(id)lblY {
    self->_lblY = lblY;
    return;
}


@end
