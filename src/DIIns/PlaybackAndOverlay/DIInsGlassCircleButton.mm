// ============================================================================
//  DIInsGlassCircleButton.mm
//  Subsystem : DIIns / PlaybackAndOverlay
//  Hierarchy : DIInsGlassCircleButton : UIView <UIGestureRecognizerDelegate>
//  Layout    : Binary Class @ 0x888298 | Instance Size: 64 bytes
//  Members   : 7 ivars, 11 properties, 24 methods, 41 helper/hook funcs
//  Class Refs: AWELongPressPanelSegmentView, CAKeyframeAnimation, CAMediaTimingFunction, DIInsMotionHeartView, DUXVisualEffectView, NSNull, UIApplication, UIBezierPath (+11 more)
// ============================================================================

#import "DYinsHeaders.h"
#import "HostAppHeaders.h"

#pragma mark - Associated Static Helpers, Block Callbacks & Hook Replacements

// [0x421800..0x421870]
DYVal hook_or_fn_0x421800(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5;
    DYVal local_0x0;
    DYVal v29;
    r1 = hook_or_fn_0x45ed8c(arg0, arg1, arg2, arg3);
    if (!r1) goto label_0x421864;
    r2 = DYMsg(arg0, @selector(isViewLoaded));
    if (!r2) goto label_0x421864;
    r3 = DYMsg(arg0, @selector(view));
    r4 = hook_or_fn_0x421870(r3, 0, arg2, arg3);
    *(v29 - 0x18) = /* weak */ arg0;
    r5 = DYCallSDK(dispatch_async, dispatch_main_q, &local_0x0, arg2, arg3);
    return arg0;

label_0x421864: ;
    return (DYVal)DYVal();
}

// [0x421870..0x421a0c] // Refs: DIInsMotionHeartView
DYVal hook_or_fn_0x421870(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12, r13, r14, r15, r16;
    DYVal r17, r18, r19, r20, r21;
    DYVal local_0x10, local_0x50;
    DYVal stack_chk_guard, v30, v8;
    double d0 = 0.0;
    if (!arg0) goto label_0x4219f4;
    if (arg1 > 4) goto label_0x4219f4;
    r1 = hook_or_fn_0x45ed8c(arg0, arg1, v30, arg3);
    if (!r1) goto label_0x4219f4;
    r2 = DYMsg(arg0, @selector(subviews));
    r3 = DYMsg(r2, @selector(countByEnumeratingWithState:objects:count:), &local_0x10, &local_0x50, 16);
    if (!r3) goto label_0x4219ec;

label_0x4218dc: ;
    if ((*DYVal(v8)) == (*DYVal(arg1))) goto label_0x4218ec;
    r4 = DYCallSDK(objc_enumerationMutation, r2);

label_0x4218ec: ;
    r5 = DYMsg(objc_getClass("DIInsMotionHeartView"), @selector(class));
    r6 = DYCallSDK(objc_opt_isKindOfClass, v8[0], r5);
    if ((r6 & 1)) goto label_0x421958;
    r7 = DYMsg(v8[0], @selector(class));
    r8 = DYCallSDK(NSStringFromClass, r7, r5);
    r9 = DYMsg(r8, @selector(containsString:), @"Digg");
    if ((r9 & 1)) goto label_0x421948;
    r10 = DYMsg(r8, @selector(containsString:), @"Heart");
    if ((r10 & 1)) goto label_0x421948;
    r11 = DYMsg(r8, @selector(containsString:), @"LikeAnimation");
    if (!(r11 & 1)) goto label_0x421964;
    r12 = DYMsg(v8[0], @selector(setAlpha:), 0.0);
    r13 = DYMsg(v8[0], @selector(setHidden:), 1);
    if ((0 + 1) < r3) goto label_0x4218e0;
    goto label_0x4219e0;

label_0x421964: ;
    r14 = DYMsg(r8, @selector(containsString:), @"LOTAnimation");
    if (!r14) goto label_0x421988;
    r15 = DYMsg(v8[0], @selector(bounds));
    r16 = DYCallSDK(CGRectGetWidth, r15, @"LOTAnimation");
    if (d0 >= 60) goto label_0x421948;

label_0x421988: ;
    if (arg1 > 1) goto label_0x421954;
    r17 = DYMsg(v8[0], @selector(subviews));
    r18 = DYMsg(r17, @selector(count));
    if (!r18) goto label_0x4219d4;
    r19 = DYMsg(r8, @selector(containsString:), @"ElementStack");
    if ((r19 & 1)) goto label_0x421954;
    r20 = hook_or_fn_0x421870(v8[0], (arg1 + 1), @"ElementStack");
    goto label_0x421954;
    goto label_0x421954;
    r21 = DYMsg(r2, @selector(countByEnumeratingWithState:objects:count:), &local_0x10, &local_0x50, 16);
    if (r21) goto label_0x4218dc;
    if (stack_chk_guard != v8) goto label_0x421a08;
    return arg0;

label_0x421a08: ;

label_0x4218e0: ;
label_0x421948: ;
label_0x421954: ;
label_0x421958: ;
label_0x4219d4: ;
label_0x4219e0: ;
label_0x4219ec: ;
label_0x4219f4: ;
    return (DYVal)DYVal();
}

// [0x421a0c..0x421a5c]
DYVal hook_or_fn_0x421a0c(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3;
    DYVal v0;
    r1 = DYMsg(*(arg0 + 0x20), @selector(isViewLoaded));
    if (!r1) goto label_0x421a54;
    r2 = DYMsg(*(arg0 + 0x20), @selector(view));
    r3 = hook_or_fn_0x421870(r2, 0, arg2, arg3);
    return *(arg0 + 0x20);

label_0x421a54: ;
    return v0;
}

// [0x421a5c..0x421b18]
DYVal hook_or_fn_0x421a5c(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5;
    double d0 = 0.0, d8 = 0.0, d9 = 0.0;
    r1 = DYCallSDK(CACurrentMediaTime, arg0, arg1, arg2, arg3);
    if ((d8 - d0) <= 0.95) goto label_0x421aa0;
    goto label_0x421b08;

label_0x421aa0: ;
    if (!arg0) goto label_0x421b04;
    r2 = DYCallSDK(objc_getAssociatedObject, arg0, 0x88bef1);
    if (!r2) goto label_0x421adc;
    r3 = DYMsg(r2, @selector(doubleValue));
    if ((d8 - d0) <= d9) goto label_0x421adc;
    goto label_0x421afc;

label_0x421adc: ;
    r4 = DYCallSDK(objc_getAssociatedObject, arg0, 0x88bef2);
    r5 = DYMsg(r4, @selector(boolValue));
    goto label_0x421b08;

label_0x421b04: ;
    return 0;

label_0x421afc: ;
label_0x421b08: ;
    return (DYVal)DYVal();
}

// [0x421b18..0x421b5c]
DYVal hook_or_fn_0x421b18(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6;
    DYVal local_0x30;
    DYVal v29;
    r1 = DYMsg(arg0[0x20], @selector(setAlpha:), 1);
    r2 = DYMsg(arg0[0x20], @selector(setCenter:), arg2);
    r3 = DYCallSDK(CGAffineTransformMakeScale, r2, arg1, arg2, arg3);
    r4 = DYCallSDK(CGAffineTransformMakeRotation, r3, arg1, arg2, arg3);
    r5 = DYCallSDK(CGAffineTransformConcat, (v29 - 0x40), &local_0x30, arg2, arg3);
    r6 = DYMsg(arg0[0x20], @selector(setTransform:), (v29 - 0x40));
    return r6;
}

// [0x421b5c..0x421c60] // Refs: UIView
DYVal hook_or_fn_0x421b5c(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5;
    DYVal local_0x48, local_0x8;
    DYVal v5, v6;
    r1 = DYMsg(arg0[0x20], @selector(window));
    if (!r1) goto label_0x421bb4;
    r2 = DYMsg(arg0[0x20], @selector(superview));
    r3 = DYMsg(arg0[0x20], @selector(center));
    r4 = DYMsg(r2, @selector(convertPoint:toView:), arg0[0x28], arg3);
    goto label_0x421bb8;

label_0x421bb4: ;
    r5 = DYMsg(objc_getClass("UIView"), @selector(animateWithDuration:delay:options:animations:completion:), 0x10000, &local_0x48, &local_0x8, v5, v6);
    return arg0[0x30];

label_0x421bb8: ;
    return (DYVal)DYVal();
}

// [0x421c60..0x421cb8]
DYVal hook_or_fn_0x421c60(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4;
    DYVal local_0x0;
    r1 = DYMsg(arg0[0x20], @selector(setAlpha:), 0.92);
    r2 = DYMsg(arg0[0x20], @selector(setCenter:), arg2);
    r3 = DYCallSDK(CGAffineTransformMakeScale, r2, arg1, arg2, arg3);
    r4 = DYMsg(arg0[0x20], @selector(setTransform:), &local_0x0);
    return r4;
}

// [0x421cb8..0x421d38] // Refs: UIView
DYVal hook_or_fn_0x421cb8(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1;
    DYVal local_0x0, local_0x28;
    DYVal v4;
    r1 = DYMsg(objc_getClass("UIView"), @selector(animateWithDuration:animations:completion:), &local_0x28, &local_0x0, v4);
    return arg0[0x20];
}

// [0x421d38..0x421d64]
DYVal hook_or_fn_0x421d38(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3;
    DYVal local_0x0;
    r1 = DYMsg(arg0[0x20], @selector(setAlpha:), 0.0);
    r2 = DYCallSDK(CGAffineTransformMakeScale, r1, arg1, arg2, arg3);
    r3 = DYMsg(arg0[0x20], @selector(setTransform:), &local_0x0);
    return r3;
}

// [0x421d64..0x421d68]
DYVal hook_or_fn_0x421d64(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    return DYMsg(arg0[0x20], @selector(removeFromSuperview));
}

// [0x421d68..0x421d94]
DYVal hook_or_fn_0x421d68(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3;
    DYVal local_0x0;
    r1 = DYMsg(arg0[0x20], @selector(setCenter:), arg2);
    r2 = DYCallSDK(CGAffineTransformMakeScale, r1, arg1, arg2, arg3);
    r3 = DYMsg(arg0[0x20], @selector(setTransform:), &local_0x0);
    return r3;
}

// [0x421d94..0x421dc0]
DYVal hook_or_fn_0x421d94(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1;
    r1 = DYMsg(arg0[0x20], @selector(removeFromSuperview));
    if (!arg0[0x30]) goto label_0x421db4;
    return (arg0[0x30][0x10])(arg0[0x30], arg0[0x38], arg2, arg3);

label_0x421db4: ;
    return hook_or_fn_0x4215bc(arg0[0x28]);
}

// [0x421dc0..0x42218c] // Refs: DIInsMotionHeartView, UIApplication, UIView, UIWindowScene
DYVal hook_or_fn_0x421dc0(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12, r13, r14, r15, r16;
    DYVal r17, r18, r19, r20, r21, r22, r23, r24, r25, r26, r27, r28, r29, r30, r31, r32;
    DYVal r33, r34;
    DYVal local_0x120, local_0x150, local_0x18, local_0x190, local_0x1d8, local_0x258, local_0x80, local_0xc0, local_0xf0;
    DYVal stack_chk_guard, v3, v30, v5, v6, v7, v8;
    double d0 = 0.0, d8 = 0.0;
    r1 = hook_or_fn_0x41b4ac(arg1, arg1, v30, arg3);
    r2 = DYMsg(arg0, @selector(window));
    if (r2) goto label_0x421f68;
    r3 = DYMsg(objc_getClass("UIApplication"), @selector(sharedApplication));
    r4 = DYMsg(r3, @selector(connectedScenes));
    r5 = DYMsg(r4, @selector(countByEnumeratingWithState:objects:count:), &local_0x190, &local_0x258, 16);
    if (!r5) goto label_0x421f44;

label_0x421e64: ;

label_0x421e68: ;
    if ((*DYVal(v8)) == @selector(iconOnlyMode)) goto label_0x421e78;
    r6 = DYCallSDK(objc_enumerationMutation, r4);

label_0x421e78: ;
    r7 = DYMsg(objc_getClass("UIWindowScene"), @selector(class));
    r8 = DYCallSDK(objc_opt_isKindOfClass, v8[0], r7);
    if (!(r8 & 1)) goto label_0x421f28;
    r9 = DYMsg(v8[0], @selector(windows));
    r10 = DYMsg(r9, @selector(countByEnumeratingWithState:objects:count:), &local_0x150, &local_0x1d8, 16);
    if (!r10) goto label_0x421f14;

label_0x421ecc: ;

label_0x421ed0: ;
    if ((*DYVal(v8)) == (*&local_0xc0)) goto label_0x421ee0;
    r11 = DYCallSDK(objc_enumerationMutation, r9);

label_0x421ee0: ;
    r12 = DYMsg(v8[0], @selector(isKeyWindow));
    if (!r12) goto label_0x421ef8;
    r13 = DYMsg(v8[0], @selector(isHidden));
    if (!r13) goto label_0x421f1c;
    if ((0 + 1) < r10) goto label_0x421ed0;
    r14 = DYMsg(r9, @selector(countByEnumeratingWithState:objects:count:), &local_0x150, &local_0x1d8, 16);
    if (r14) goto label_0x421ecc;
    goto label_0x421f28;
    if (v8[0]) goto label_0x421f5c;
    if ((0 + 1) < r5) goto label_0x421e68;
    r15 = DYMsg(r4, @selector(countByEnumeratingWithState:objects:count:), &local_0x190, &local_0x258, 16);
    if (r15) goto label_0x421e64;
    r16 = (DYVal(@selector(setPoiAnchorBtn:)))(@selector(iconOnlyMode), &local_0x190, &local_0x258);
    goto label_0x422168;
    if (d8 != d0) goto label_0x421f8c;
    r17 = DYMsg(v8[0], @selector(bounds));
    r18 = DYCallSDK(CGRectGetMidX, r17, &local_0x190, &local_0x258);
    r19 = DYMsg(v8[0], @selector(bounds));
    r20 = DYCallSDK(CGRectGetMidY, r19, &local_0x190, &local_0x258);

label_0x421f8c: ;
    if (!arg0) goto label_0x421fd4;
    r21 = DYMsg(arg0, @selector(window));
    if (!r21) goto label_0x421fe8;
    r22 = DYMsg(arg0, @selector(superview));
    r23 = DYMsg(arg0, @selector(center));
    r24 = DYMsg(r22, @selector(convertPoint:toView:), v8[0], v3);
    goto label_0x421ff8;

label_0x421fd4: ;
    goto label_0x421ffc;

label_0x421fe8: ;
    r25 = DYMsg(DYMsg(objc_getClass("DIInsMotionHeartView"), @selector(alloc)), @selector(initWithFrame:presetIndex:), r9, v3);
    r26 = DYMsg(r25, @selector(setCenter:), r9);
    r27 = DYCallSDK(arc4random_uniform, 2, r9);
    r28 = DYCallSDK(arc4random_uniform, 6, r9);
    r29 = DYCallSDK(CGAffineTransformMakeScale, r28, r9);
    r30 = DYCallSDK(CGAffineTransformMakeRotation, r29, r9);
    r31 = DYCallSDK(CGAffineTransformConcat, &local_0x120, &local_0xf0, r9);
    r32 = DYMsg(r25, @selector(setTransform:), &local_0x120);
    r33 = DYMsg(v8[0], @selector(addSubview:), r25);
    r34 = DYMsg(objc_getClass("UIView"), @selector(animateWithDuration:delay:usingSpringWithDamping:initialSpringVelocity:options:animations:completion:), 0x20000, &local_0x80, &local_0x18, v5, v6, v7, 0x5c0000);
    if (stack_chk_guard != 0x5c0000) goto label_0x422188;
    return arg0;

label_0x422188: ;

label_0x421ef8: ;
label_0x421f14: ;
label_0x421f1c: ;
label_0x421f28: ;
label_0x421f44: ;
label_0x421f5c: ;
label_0x421f68: ;
label_0x421ff8: ;
label_0x421ffc: ;
label_0x422168: ;
    return (DYVal)DYVal();
}

// [0x42218c..0x4221c4]
DYVal hook_or_fn_0x42218c(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5;
    DYVal local_0x30;
    DYVal v29;
    r1 = DYMsg(arg0[0x20], @selector(setCenter:), arg2);
    r2 = DYCallSDK(CGAffineTransformMakeScale, r1, arg1, arg2, arg3);
    r3 = DYCallSDK(CGAffineTransformMakeRotation, r2, arg1, arg2, arg3);
    r4 = DYCallSDK(CGAffineTransformConcat, (v29 - 0x40), &local_0x30, arg2, arg3);
    r5 = DYMsg(arg0[0x20], @selector(setTransform:), (v29 - 0x40));
    return r5;
}

// [0x4221c4..0x4223b4] // Refs: CAKeyframeAnimation, CAMediaTimingFunction, UIBezierPath, UIView
DYVal hook_or_fn_0x4221c4(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12, r13, r14, r15, r16;
    DYVal r17, r18;
    DYVal local_0x48, local_0x8;
    DYVal v2, v3, v30, v4, v5, v6;
    if (!arg0[0x20]) goto label_0x422218;
    r1 = DYMsg(arg0[0x20], @selector(window));
    if (!r1) goto label_0x422220;
    r2 = DYMsg(arg0[0x20], @selector(superview));
    r3 = DYMsg(arg0[0x20], @selector(center));
    r4 = DYMsg(r2, @selector(convertPoint:toView:), arg0[0x28], arg3);
    goto label_0x422224;

label_0x422218: ;
    goto label_0x422228;

label_0x422220: ;

label_0x422228: ;
    r5 = DYMsg(objc_getClass("UIBezierPath"), @selector(bezierPath));
    r6 = DYMsg(r5, @selector(moveToPoint:), v2);
    r7 = DYMsg(r5, @selector(addQuadCurveToPoint:controlPoint:), v2, v3);
    r8 = DYMsg(objc_getClass("CAKeyframeAnimation"), @selector(animationWithKeyPath:), @"position");
    r9 = DYMsg(r5, @selector(CGPath));
    r10 = DYMsg(r8, @selector(setPath:), r9);
    r11 = DYMsg(r8, @selector(setDuration:), r9);
    r12 = DYMsg(objc_getClass("CAMediaTimingFunction"), @selector(functionWithControlPoints:), r9 :v3 :v4 :v5);
    r13 = DYMsg(r8, @selector(setTimingFunction:), r12);
    r14 = DYMsg(r8, @selector(setFillMode:), DYVal(kCAFillModeForwards));
    r15 = DYMsg(r8, @selector(setRemovedOnCompletion:), 0);
    r16 = DYMsg(arg0[0x30], @selector(layer));
    r17 = DYMsg(r16, @selector(addAnimation:forKey:), r8, @"di_home_fly_pos");
    r18 = DYMsg(objc_getClass("UIView"), @selector(animateWithDuration:delay:options:animations:completion:), 0, &local_0x48, &local_0x8, v5, v6);
    return v30;

label_0x422224: ;
    return (DYVal)DYVal();
}

// [0x4223b4..0x4223e0]
DYVal hook_or_fn_0x4223b4(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2;
    DYVal local_0x0;
    r1 = DYCallSDK(CGAffineTransformMakeScale, arg0, arg1, arg2, arg3);
    r2 = DYMsg(arg0[0x20], @selector(setTransform:), &local_0x0);
    return r2;
}

// [0x4223e0..0x42240c]
DYVal hook_or_fn_0x4223e0(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1;
    r1 = DYMsg(arg0[0x20], @selector(removeFromSuperview));
    if (!arg0[0x30]) goto label_0x422400;
    return (arg0[0x30][0x10])(arg0[0x30], arg0[0x38], arg2, arg3);

label_0x422400: ;
    return hook_or_fn_0x4215bc(arg0[0x28]);
}

// [0x42240c..0x4227b4] // Refs: DIInsMotionHeartView, UIView
DYVal hook_or_fn_0x42240c(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12, r13, r14, r15, r16;
    DYVal r17, r18, r19, r20, r21, r22, r23, r24, r25, r26, r27, r28;
    DYVal local_0x100, local_0x170, local_0x40, local_0x98, local_0xd8;
    DYVal stack_chk_guard, v29, v30, v5, v6, v7;
    double d2 = 0.0, d3 = 0.0;
    r1 = hook_or_fn_0x41b4ac(arg1, arg1, v30, arg3);
    if (!arg0) goto label_0x4226c0;
    r2 = DYMsg(arg0, @selector(window));
    if (!r2) goto label_0x4226c0;
    r3 = DYMsg(arg0, @selector(window));
    r4 = DYMsg(arg0, @selector(superview));
    r5 = DYMsg(arg0, @selector(center));
    r6 = DYMsg(r4, @selector(convertPoint:toView:), r3, arg3);
    r7 = DYMsg(DYMsg(objc_getClass("DIInsMotionHeartView"), @selector(alloc)), @selector(initWithFrame:presetIndex:), r1, arg3);
    r8 = DYCallSDK(arc4random_uniform, 2, arg1, r1, arg3);
    r9 = DYCallSDK(arc4random_uniform, 8, arg1, r1, arg3);
    r10 = DYMsg(r7, @selector(setCenter:), r1);
    r11 = DYMsg(r7, @selector(setAlpha:), 0.0);
    r12 = DYCallSDK(CGAffineTransformMakeScale, r11, arg1, r1, arg3);
    r13 = DYCallSDK(CGAffineTransformMakeRotation, r12, arg1, r1, arg3);
    r14 = DYCallSDK(CGAffineTransformConcat, (v29 - 0xe0), &local_0x170, r1, arg3);
    r15 = DYMsg(r7, @selector(setTransform:), (v29 - 0xe0));
    r16 = DYMsg(r3, @selector(addSubview:), r7);

label_0x4225e8: ;
    if (0 == 4) goto label_0x4226d0;
    r17 = DYMsg(DYMsg(objc_getClass("UIView"), @selector(alloc)), @selector(initWithFrame:), CGRectMake(0.0, 0.0, d2, d3));
    r18 = hook_or_fn_0x41f910((v29 - 0xe0)[0]);
    r19 = DYMsg(r17, @selector(setBackgroundColor:), r18);
    r20 = DYMsg(r17, @selector(layer));
    r21 = DYMsg(r20, @selector(setCornerRadius:), 0.0);
    r22 = DYMsg(r17, @selector(setUserInteractionEnabled:), 0);
    r23 = DYMsg(r17, @selector(setCenter:), 0);
    r24 = DYMsg(r17, @selector(setAlpha:), 0.0);
    r25 = DYMsg(r3, @selector(addSubview:), r17);
    r26 = DYMsg(objc_getClass("UIView"), @selector(animateWithDuration:delay:options:animations:completion:), 0x20000, &local_0x100, &local_0xd8, v5, v6);
    goto label_0x4225e8;

label_0x4226c0: ;
    r27 = (g_data_0x42290c)(&hook_or_fn_0x4228fc, @selector(iconOnlyMode));
    goto label_0x422794;

label_0x4226d0: ;
    r28 = DYMsg(r17, @selector(animateWithDuration:delay:usingSpringWithDamping:initialSpringVelocity:options:animations:completion:), 0x20000, &local_0x98, &local_0x40, v5, v6, v7, 0x5c0000);
    if (stack_chk_guard != 0x5c0000) goto label_0x4227b0;
    return arg0;

label_0x4227b0: ;

label_0x422794: ;
    return (DYVal)DYVal();
}

// [0x4227b4..0x4227f8]
DYVal hook_or_fn_0x4227b4(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6;
    DYVal local_0x30;
    DYVal v29;
    r1 = DYMsg(arg0[0x20], @selector(setAlpha:), 1);
    r2 = DYMsg(arg0[0x20], @selector(setCenter:), arg2);
    r3 = DYCallSDK(CGAffineTransformMakeScale, r2, arg1, arg2, arg3);
    r4 = DYCallSDK(CGAffineTransformMakeRotation, r3, arg1, arg2, arg3);
    r5 = DYCallSDK(CGAffineTransformConcat, (v29 - 0x40), &local_0x30, arg2, arg3);
    r6 = DYMsg(arg0[0x20], @selector(setTransform:), (v29 - 0x40));
    return r6;
}

// [0x4227f8..0x4228fc] // Refs: UIView
DYVal hook_or_fn_0x4227f8(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5;
    DYVal local_0x48, local_0x8;
    DYVal v5, v6;
    r1 = DYMsg(arg0[0x20], @selector(window));
    if (!r1) goto label_0x422850;
    r2 = DYMsg(arg0[0x20], @selector(superview));
    r3 = DYMsg(arg0[0x20], @selector(center));
    r4 = DYMsg(r2, @selector(convertPoint:toView:), arg0[0x28], arg3);
    goto label_0x422854;

label_0x422850: ;
    r5 = DYMsg(objc_getClass("UIView"), @selector(animateWithDuration:delay:options:animations:completion:), 0x10000, &local_0x48, &local_0x8, v5, v6);
    return arg0[0x30];

label_0x422854: ;
    return (DYVal)DYVal();
}

// [0x4228fc..0x422954]
DYVal hook_or_fn_0x4228fc(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4;
    DYVal local_0x0;
    r1 = DYMsg(arg0[0x20], @selector(setAlpha:), 0.92);
    r2 = DYMsg(arg0[0x20], @selector(setCenter:), arg2);
    r3 = DYCallSDK(CGAffineTransformMakeScale, r2, arg1, arg2, arg3);
    r4 = DYMsg(arg0[0x20], @selector(setTransform:), &local_0x0);
    return r4;
}

// [0x422954..0x4229d4] // Refs: UIView
DYVal hook_or_fn_0x422954(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1;
    DYVal local_0x0, local_0x28;
    DYVal v4;
    r1 = DYMsg(objc_getClass("UIView"), @selector(animateWithDuration:animations:completion:), &local_0x28, &local_0x0, v4);
    return arg0[0x20];
}

// [0x4229d4..0x422a00]
DYVal hook_or_fn_0x4229d4(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3;
    DYVal local_0x0;
    r1 = DYMsg(arg0[0x20], @selector(setAlpha:), 0.0);
    r2 = DYCallSDK(CGAffineTransformMakeScale, r1, arg1, arg2, arg3);
    r3 = DYMsg(arg0[0x20], @selector(setTransform:), &local_0x0);
    return r3;
}

// [0x422a00..0x422a04]
DYVal hook_or_fn_0x422a00(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    return DYMsg(arg0[0x20], @selector(removeFromSuperview));
}

// [0x422a04..0x422a30]
DYVal hook_or_fn_0x422a04(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3;
    DYVal local_0x0;
    r1 = DYMsg(arg0[0x20], @selector(setCenter:), arg2);
    r2 = DYCallSDK(CGAffineTransformMakeScale, r1, arg1, arg2, arg3);
    r3 = DYMsg(arg0[0x20], @selector(setTransform:), &local_0x0);
    return r3;
}

// [0x422a30..0x422a5c]
DYVal hook_or_fn_0x422a30(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1;
    r1 = DYMsg(arg0[0x20], @selector(removeFromSuperview));
    if (!arg0[0x30]) goto label_0x422a50;
    return (arg0[0x30][0x10])(arg0[0x30], arg0[0x38], arg2, arg3);

label_0x422a50: ;
    return hook_or_fn_0x4215bc(arg0[0x28]);
}

// [0x422b6c..0x422b94]
DYVal hook_or_fn_0x422b6c(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1;
    r1 = (g_data_0x88fd70)(arg0, arg1, arg2, arg3);
    return hook_or_fn_0x42352c(arg0, arg1, arg2, arg3);
}

// [0x422b94..0x422bbc]
DYVal hook_or_fn_0x422b94(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1;
    r1 = (g_data_0x88fd78)(arg0, arg1, arg2, arg3);
    return hook_or_fn_0x42352c(arg0, arg1, arg2, arg3);
}

// [0x422bbc..0x422be4]
DYVal hook_or_fn_0x422bbc(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1;
    r1 = (g_data_0x88fd88)(arg0, arg1, arg2, arg3);
    return hook_or_fn_0x42352c(arg0, arg1, arg2, arg3);
}

// [0x422be4..0x422c0c]
DYVal hook_or_fn_0x422be4(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1;
    r1 = (g_data_0x88fd90)(arg0, arg1, arg2, arg3);
    return hook_or_fn_0x42352c(arg0, arg1, arg2, arg3);
}

// [0x422c0c..0x422c34]
DYVal hook_or_fn_0x422c0c(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1;
    r1 = (g_data_0x88fda0)(arg0, arg1, arg2, arg3);
    return hook_or_fn_0x422d20(arg0, arg1, arg2, arg3);
}

// [0x422c34..0x422cd0] // Refs: UIColor
DYVal hook_or_fn_0x422c34(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5;
    DYVal v2, v3;
    r1 = (g_data_0x88fda8)(arg0, arg1, arg2, arg3);
    r2 = hook_or_fn_0x4509b4(r1, arg1, arg2, arg3);
    if ((r2 & 1)) goto label_0x422c74;
    r3 = hook_or_fn_0x44d0c8(r2, arg1, arg2, arg3);
    if (!r3) goto label_0x422cb8;

label_0x422c74: ;
    r4 = hook_or_fn_0x4232d8(arg0);
    if (!r4) goto label_0x422cb8;
    r5 = DYMsg(objc_getClass("UIColor"), @selector(colorWithWhite:alpha:), v2, v3);
    goto label_0x422cc0;
    return r1;

label_0x422cb8: ;
label_0x422cc0: ;
    return (DYVal)DYVal();
}

// [0x422cd0..0x422cf8]
DYVal hook_or_fn_0x422cd0(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1;
    r1 = (g_data_0x88fdb0)(arg0, arg1, arg2, arg3);
    return hook_or_fn_0x422d20(arg0, arg1, arg2, arg3);
}

// [0x422cf8..0x422d20]
DYVal hook_or_fn_0x422cf8(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1;
    r1 = (g_data_0x88fdb8)(arg0, arg1, arg2, arg3);
    return hook_or_fn_0x422d20(arg0, arg1, arg2, arg3);
}

// [0x422d20..0x4232d8] // Refs: AWELongPressPanelSegmentView, UIColor, UIFont, UIImageView
DYVal hook_or_fn_0x422d20(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12, r13, r14, r15, r16;
    DYVal r17, r18, r19, r20, r21, r22, r23, r24, r25, r26, r27, r28, r29, r30, r31, r32;
    DYVal r33, r34, r35, r36, r37, r38, r39, r40, r41, r42, r43, r44, r45, r46, r47, r48;
    DYVal r49, r50, r51, r52, r53, r54, r55, r56, r57, r58, r59, r60, r61, r62, r63, r64;
    DYVal r65, r66, r67, r68, r69, r70, r71, r72, r73, r74, r75;
    DYVal local_0x100, local_0x180, local_0x40, local_0x80, local_0xc0;
    DYVal stack_chk_guard, v2, v29, v3, v30, v4, v5, v8, v9;
    double d8 = 0.0;
    if (!arg0) goto label_0x4232bc;
    r1 = hook_or_fn_0x4509b4(arg0, v30, arg2, arg3);
    if ((r1 & 1)) goto label_0x422d50;
    r2 = hook_or_fn_0x44d0c8(r1, v30, arg2, arg3);
    if (!r2) goto label_0x4232bc;

label_0x422d50: ;
    r3 = hook_or_fn_0x4232d8(arg0);
    if (!r3) goto label_0x4232bc;
    r4 = DYMsg(objc_getClass("UIColor"), @selector(clearColor));
    r5 = DYMsg(arg0, @selector(setBackgroundColor:), r4);
    r6 = DYMsg(objc_getClass("UIColor"), @selector(clearColor));
    r7 = DYMsg(arg0, @selector(contentView));
    r8 = DYMsg(r7, @selector(setBackgroundColor:), r6);
    r9 = DYCallSDK(objc_opt_respondsToSelector, arg0, @selector(sectionBackgroundView), r6);
    if (!(r9 & 1)) goto label_0x422dcc;
    r10 = DYMsg(arg0, @selector(sectionBackgroundView));
    goto label_0x422dd0;

label_0x422dcc: ;

label_0x422dd0: ;
    r11 = DYMsg(objc_getClass("UIView"), @selector(class));
    r12 = DYCallSDK(objc_opt_isKindOfClass, 0, r11);
    if (!(r12 & 1)) goto label_0x422e98;
    r13 = DYMsg(arg0, @selector(isHighlighted));
    r14 = DYMsg(objc_getClass("UIColor"), @selector(colorWithWhite:alpha:), v2, v3);
    r15 = DYMsg(0, @selector(setBackgroundColor:), r14);
    r16 = DYMsg(0, @selector(layer));
    r17 = DYMsg(r16, @selector(cornerRadius));
    if (1 <= 0.0) goto label_0x422e94;
    r18 = DYMsg(0, @selector(layer));
    r19 = DYMsg(r18, @selector(cornerRadius));
    if (d8 <= 16) goto label_0x422e98;
    r20 = DYMsg(0, @selector(layer));
    r21 = DYMsg(r20, @selector(setCornerRadius:), 16);
    r22 = DYMsg(0, @selector(layer));
    r23 = DYMsg(r22, @selector(setCornerCurve:), DYVal(kCACornerCurveContinuous));

label_0x422e98: ;
    r24 = DYCallSDK(objc_opt_respondsToSelector, arg0, @selector(sectionSeparatorView));
    if (!(r24 & 1)) goto label_0x422ec0;
    r25 = DYMsg(arg0, @selector(sectionSeparatorView));
    goto label_0x422ec4;

label_0x422ec0: ;

label_0x422ec4: ;
    r26 = DYMsg(objc_getClass("UIView"), @selector(class));
    r27 = DYCallSDK(objc_opt_isKindOfClass, 0, r26);
    if (!(r27 & 1)) goto label_0x422ef8;
    r28 = DYMsg(objc_getClass("UIColor"), @selector(colorWithWhite:alpha:), v2, v3);
    r29 = DYMsg(0, @selector(setBackgroundColor:), r28);

label_0x422ef8: ;
    r30 = DYCallSDK(objc_opt_respondsToSelector, arg0, @selector(titleLable));
    if (!(r30 & 1)) goto label_0x422f20;
    r31 = DYMsg(arg0, @selector(titleLable));
    goto label_0x422f24;

label_0x422f20: ;

label_0x422f24: ;
    r32 = DYMsg(objc_getClass("UILabel"), @selector(class));
    r33 = DYCallSDK(objc_opt_isKindOfClass, 0, r32);
    if (!(r33 & 1)) goto label_0x422f58;
    r34 = DYMsg(0, @selector(text));

label_0x422f58: ;
    r35 = DYMsg(((r34 == 0) ? DYVal(@"" ) : DYVal(r34)), @selector(containsString:), @"举报");
    r36 = DYMsg(objc_getClass("UIColor"), @selector(colorWithRed:green:blue:alpha:), @"举报", v3, v4, v5);
    r37 = DYMsg(objc_getClass("UIColor"), @selector(colorWithRed:green:blue:alpha:), @"举报", v3, v4, v5);
    r38 = DYMsg(objc_getClass("UILabel"), @selector(class));
    r39 = DYCallSDK(objc_opt_isKindOfClass, 0, r38, @"举报");
    if (!(r39 & 1)) goto label_0x423004;
    r40 = DYMsg(objc_getClass("UIFont"), @selector(systemFontOfSize:weight:), @"举报", v3);
    r41 = DYMsg(0, @selector(setFont:), r40);
    r42 = DYMsg(0, @selector(setTextColor:), ((r35 != 0) ? DYVal(r36 ) : DYVal(r37)));

label_0x423004: ;
    r43 = DYCallSDK(objc_opt_respondsToSelector, arg0, @selector(iconImageView));
    if (!(r43 & 1)) goto label_0x423030;
    r44 = DYMsg(arg0, @selector(iconImageView));
    goto label_0x423034;

label_0x423030: ;

label_0x423034: ;
    r45 = DYMsg(objc_getClass("UIImageView"), @selector(class));
    r46 = DYCallSDK(objc_opt_isKindOfClass, 0, r45);
    if (!(r46 & 1)) goto label_0x4230f4;
    r47 = DYMsg(0, @selector(image));
    if (!r47) goto label_0x4230f4;
    r48 = DYMsg(((r34 == 0) ? DYVal(@"" ) : DYVal(r34)), @selector(containsString:), @"转发到日常");
    if ((r48 & 1)) goto label_0x4230f4;
    r49 = DYMsg(((r34 == 0) ? DYVal(@"" ) : DYVal(r34)), @selector(containsString:), @"推荐");
    if ((r49 & 1)) goto label_0x4230f4;
    r50 = DYMsg(0, @selector(image));
    r51 = DYMsg(r50, @selector(renderingMode));
    if (r51 == 2) goto label_0x4230e8;
    r52 = DYMsg(0, @selector(image));
    r53 = DYMsg(r52, @selector(imageWithRenderingMode:), 2);
    r54 = DYMsg(0, @selector(setImage:), r53);
    r55 = DYMsg(0, @selector(setTintColor:), ((r35 != 0) ? @selector(iconOnlyMode) : v9));

label_0x4230f4: ;
    r56 = DYMsg(arg0, @selector(contentView));
    r57 = DYMsg(r56, @selector(subviews));
    r58 = DYMsg(r57, @selector(countByEnumeratingWithState:objects:count:), &local_0xc0, (v29 - 0xf0), 16);
    if (!r58) goto label_0x4231ac;

label_0x423140: ;

label_0x423144: ;
    if ((*DYVal(v8)) == (*DYVal(v8))) goto label_0x423154;
    r59 = DYCallSDK(objc_enumerationMutation, r57);

label_0x423154: ;
    r60 = DYMsg(objc_getClass("UILabel"), @selector(class));
    r61 = DYCallSDK(objc_opt_isKindOfClass, v8[0], r60);
    if (!(r61 & 1)) goto label_0x423190;
    if (v8[0] == 0) goto label_0x423190;
    r62 = DYMsg(objc_getClass("UIColor"), @selector(colorWithWhite:alpha:), v2, v3);
    r63 = DYMsg(v8[0], @selector(setTextColor:), r62);
    if ((0 + 1) < r58) goto label_0x423144;
    r64 = DYMsg(r57, @selector(countByEnumeratingWithState:objects:count:), &local_0xc0, (v29 - 0xf0), 16);
    if (r64) goto label_0x423140;
    if (!DYCallSDK(NSClassFromString, @"AWELongPressPanelSegmentView")) goto label_0x4232a0;
    r65 = DYMsg(arg0, @selector(contentView));
    r66 = DYMsg(r65, @selector(subviews));
    r67 = DYMsg(r66, @selector(countByEnumeratingWithState:objects:count:), &local_0x80, &local_0x180, 16);
    if (!r67) goto label_0x423298;

label_0x423200: ;
    if ((*DYVal(v8)) == (*DYVal(v8))) goto label_0x423210;
    r68 = DYCallSDK(objc_enumerationMutation, r66);

label_0x423210: ;
    r69 = DYMsg(v8[0], @selector(subviews));
    r70 = DYMsg(r69, @selector(countByEnumeratingWithState:objects:count:), &local_0x40, &local_0x100, 16);
    if (!r70) goto label_0x423280;

label_0x42323c: ;
    if ((*DYVal(v8)) == (*DYVal(v8))) goto label_0x42324c;
    r71 = DYCallSDK(objc_enumerationMutation, r69);

label_0x42324c: ;
    r72 = DYCallSDK(objc_opt_isKindOfClass, v8[0], DYCallSDK(NSClassFromString, @"AWELongPressPanelSegmentView"));
    if (!(r72 & 1)) goto label_0x423268;
    r73 = hook_or_fn_0x42332c(v8[0], DYCallSDK(NSClassFromString, @"AWELongPressPanelSegmentView"));
    if ((0 + 1) < r70) goto label_0x423240;
    r74 = DYMsg(r69, @selector(countByEnumeratingWithState:objects:count:), &local_0x40, &local_0x100, 16);
    if (r74) goto label_0x42323c;
    if ((0 + 1) < r67) goto label_0x423204;
    r75 = DYMsg(r66, @selector(countByEnumeratingWithState:objects:count:), &local_0x80, &local_0x180, 16);
    if (r75) goto label_0x423200;
    if (stack_chk_guard != v8) goto label_0x4232d4;
    return (*DYVal(v8));

label_0x4232d4: ;

label_0x422e94: ;
label_0x4230e8: ;
label_0x423190: ;
label_0x4231ac: ;
label_0x423204: ;
label_0x423240: ;
label_0x423268: ;
label_0x423280: ;
label_0x423298: ;
label_0x4232a0: ;
label_0x4232bc: ;
    return (DYVal)DYVal();
}

// [0x4232d8..0x42332c]
DYVal hook_or_fn_0x4232d8(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2;
    r1 = hook_or_fn_0x4234ac(arg0, arg1, arg2, arg3);
    if (!r1) goto label_0x423318;
    r2 = DYCallSDK(objc_getAssociatedObject, r1, 0x88bef4, arg2, arg3);
    goto label_0x42331c;

label_0x423318: ;
    return 0;

label_0x42331c: ;
    return (DYVal)DYVal();
}

// [0x42332c..0x4234ac] // Refs: UIButton, UIColor, UIFont
DYVal hook_or_fn_0x42332c(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12, r13, r14, r15, r16;
    DYVal r17, r18, r19;
    DYVal local_0x0, local_0x40;
    DYVal stack_chk_guard, v2, v3, v8;
    if (!arg0) goto label_0x423498;
    r1 = DYMsg(arg0, @selector(subviews));
    r2 = DYMsg(r1, @selector(countByEnumeratingWithState:objects:count:), &local_0x0, &local_0x40, 16);
    if (!r2) goto label_0x423494;

label_0x423388: ;
    if ((*DYVal(v8)) == (*stack_chk_guard)) goto label_0x423398;
    r3 = DYCallSDK(objc_enumerationMutation, r1);

label_0x423398: ;
    r4 = DYMsg(objc_getClass("UIButton"), @selector(class));
    r5 = DYCallSDK(objc_opt_isKindOfClass, v8[0], r4);
    if (!(r5 & 1)) goto label_0x4233d4;
    r6 = DYMsg(v8[0], @selector(isSelected));
    if (!(r6 & 1)) goto label_0x4233fc;
    r7 = DYMsg(objc_getClass("UIColor"), @selector(whiteColor));
    goto label_0x42340c;

label_0x4233d4: ;
    r8 = DYMsg(v8[0], @selector(subviews));
    r9 = DYMsg(r8, @selector(count));
    if (!r9) goto label_0x423480;
    r10 = hook_or_fn_0x42332c(v8[0]);
    goto label_0x423480;
    r11 = DYMsg(r10, @selector(colorWithWhite:alpha:), v2, v3);
    r12 = DYMsg(v8[0], @selector(setTitleColor:forState:), r11, 0);
    r13 = DYMsg(objc_getClass("UIColor"), @selector(whiteColor));
    r14 = DYMsg(v8[0], @selector(setTitleColor:forState:), r13, 4);
    r15 = DYMsg(v8[0], @selector(isSelected));
    r16 = DYMsg(objc_getClass("UIFont"), @selector(systemFontOfSize:weight:), r13, 4);
    r17 = DYMsg(v8[0], @selector(titleLabel));
    r18 = DYMsg(r17, @selector(setFont:), r16);
    if ((0 + 1) < r2) goto label_0x42338c;
    r19 = DYMsg(r1, @selector(countByEnumeratingWithState:objects:count:), &local_0x0, &local_0x40, 16);
    if (r19) goto label_0x423388;
    if (stack_chk_guard != @selector(iconOnlyMode)) goto label_0x4234a8;
    return r1;

label_0x4234a8: ;

label_0x42338c: ;
label_0x4233fc: ;
label_0x42340c: ;
label_0x423480: ;
label_0x423494: ;
label_0x423498: ;
    return (DYVal)DYVal();
}

// [0x4234ac..0x42352c] // Refs: DUXVisualEffectView
DYVal hook_or_fn_0x4234ac(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3;
    r1 = DYMsg(arg0, @selector(superview));

label_0x4234e0: ;
    if (!DYCallSDK(NSClassFromString, @"DUXVisualEffectView")) goto label_0x423518;
    if (!r1) goto label_0x423518;
    r2 = DYCallSDK(objc_opt_isKindOfClass, r1, DYCallSDK(NSClassFromString, @"DUXVisualEffectView"));
    if ((r2 & 1)) goto label_0x423510;
    r3 = DYMsg(r1, @selector(superview));
    goto label_0x4234e0;
    return r3;

label_0x423510: ;
label_0x423518: ;
    return (DYVal)DYVal();
}

// [0x42352c..0x423650] // Refs: NSNull
DYVal hook_or_fn_0x42352c(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12, r13;
    if (!arg0) goto label_0x423640;
    r1 = DYMsg(arg0, @selector(isViewLoaded));
    if (!r1) goto label_0x423640;
    r2 = DYMsg(arg0, @selector(view));
    r3 = hook_or_fn_0x4234ac(r2, arg1, arg2, arg3);
    if (!r3) goto label_0x42363c;
    r4 = DYCallSDK(objc_getAssociatedObject, r3, 0x88bef4, arg2, arg3);
    if (!r4) goto label_0x4235ac;
    r5 = DYMsg(r4, @selector(removeFromSuperview));
    r6 = DYCallSDK(objc_setAssociatedObject, r3, 0x88bef4, 0, 1);

label_0x4235ac: ;
    r7 = DYCallSDK(objc_getAssociatedObject, r3, 0x88bef5);
    if (!r7) goto label_0x423600;
    r8 = DYMsg(objc_getClass("NSNull"), @selector(null));
    r9 = DYMsg(r3, @selector(setEffect:), ((r7 == r8) ? DYVal(0 ) : DYVal(r7)));
    r10 = DYCallSDK(objc_setAssociatedObject, r3, 0x88bef5, 0, 1);

label_0x423600: ;
    r11 = DYCallSDK(objc_getAssociatedObject, r3, 0x88bef6);
    if (!r11) goto label_0x423630;
    r12 = DYMsg(r11, @selector(setHidden:), 0);
    r13 = DYCallSDK(objc_setAssociatedObject, r3, 0x88bef6, 0, 1);
    return arg0;

label_0x423630: ;
label_0x42363c: ;
label_0x423640: ;
    return (DYVal)DYVal();
}

// [0x423f00..0x423f30]
DYVal hook_or_fn_0x423f00(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2;
    DYVal local_0x0;
    r1 = DYMsg(arg0[0x20], @selector(glassView));
    r2 = DYMsg(r1, @selector(setTransform:), &local_0x0);
    return r1;
}

// [0x423f30..0x423f60]
DYVal hook_or_fn_0x423f30(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2;
    DYVal local_0x0;
    r1 = DYMsg(arg0[0x20], @selector(glassView));
    r2 = DYMsg(r1, @selector(setTransform:), &local_0x0);
    return r1;
}

#pragma mark - @implementation DIInsGlassCircleButton

@implementation DIInsGlassCircleButton

// [0x423650..0x423a84]
- (id)initWithDiameter:(double)diameter iconSide:(double)iconSide isPrimary:(BOOL)isPrimary {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12, r13, r14, r15, r16;
    DYVal r17, r18, r19, r20, r21, r22, r23, r24, r25, r26, r27, r28, r29, r30, r31, r32;
    DYVal r33, r34, r35, r36, r37, r38, r39, r40, r41, r42, r43, r44, r45, r46, r47, r48;
    DYVal r49, r50, r51, r52, r53, r54, r55, r56, r57, r58, r59;
    DYVal v2, v3, v4, v5, w1;
    double d0 = 0.0, d1 = 0.0, d2 = 0.0, d3 = 0.0, d9 = 0.0;
    r1 = DYMsgSuper(self, class_getSuperclass(objc_getClass("DIInsGlassCircleButton")), @selector(initWithFrame:), CGRectMake(0.0, 0.0, isPrimary, d3));
    if (!r1) goto label_0x423a68;
    ((DIInsGlassCircleButton *)(id)DYVal(r1))->_iconSide = d9;
    ((DIInsGlassCircleButton *)(id)DYVal(r1))->_iconOffsetX = 1.5;
    ((DIInsGlassCircleButton *)(id)DYVal(r1))->_hitExpand = 9;
    r2 = DYMsg(objc_getClass("UIColor"), @selector(clearColor));
    r3 = DYMsg(r1, @selector(setBackgroundColor:), r2);
    r4 = DYMsg(r1, @selector(setClipsToBounds:), 0);
    r5 = DYMsg(r1, @selector(setUserInteractionEnabled:), 1);
    r6 = DYCallSDK(NSSelectorFromString, @"effectWithStyle:", @selector(initWithFrame:), 1, iconSide);
    if (!DYCallSDK(NSClassFromString, @"UIGlassEffect")) goto label_0x423824;
    r7 = DYCallSDK(objc_opt_respondsToSelector, DYCallSDK(NSClassFromString, @"UIGlassEffect"), r6, 1, iconSide);
    if (!(r7 & 1)) goto label_0x423824;
    r8 = DYMsg(DYCallSDK(NSClassFromString, @"UIGlassEffect"), r6, 1);
    if (r8) goto label_0x423770;
    r9 = DYMsg(DYCallSDK(NSClassFromString, @"UIGlassEffect"), r6, 0);
    if (!r9) goto label_0x423824;

label_0x423770: ;
    r10 = DYCallSDK(NSSelectorFromString, @"setInteractive:");
    r11 = DYCallSDK(objc_opt_respondsToSelector, r9, r10);
    if (!(r11 & 1)) goto label_0x42378c;
    r12 = DYMsg(r9, r10, 1);

label_0x42378c: ;
    r13 = DYCallSDK(NSSelectorFromString, @"setTintColor:");
    r14 = DYCallSDK(objc_opt_respondsToSelector, r9, r13);
    if (!(r14 & 1)) goto label_0x423840;
    r15 = DYMsg(objc_getClass("UIColor"), @selector(colorWithRed:green:blue:alpha:), v2, v3, v4, v5);
    r16 = DYMsg(r9, r13, r15);
    goto label_0x423840;
    goto label_0x423814;
    goto label_0x423814;
    goto label_0x423814;

label_0x423814: ;
    if (w1 != 1) goto label_0x423a80;
    r17 = DYCallSDK(objc_begin_catch);
    r18 = DYCallSDK(objc_end_catch, r17);

label_0x423824: ;
    r19 = DYMsg(objc_getClass("UIBlurEffect"), @selector(effectWithStyle:), 17);
    r20 = DYMsg(DYMsg(objc_getClass("UIVisualEffectView"), @selector(alloc)), @selector(initWithEffect:), r19);
    ((DIInsGlassCircleButton *)(id)DYVal(r1))->_glassView = r20;
    r21 = DYMsg(r1, @selector(bounds));
    r22 = DYMsg(((DIInsGlassCircleButton *)(id)DYVal(r1))->_glassView, @selector(setFrame:), CGRectMake(d0, d1, d2, d3));
    r23 = DYMsg(((DIInsGlassCircleButton *)(id)DYVal(r1))->_glassView, @selector(setAutoresizingMask:), 18);
    r24 = DYMsg(((DIInsGlassCircleButton *)(id)DYVal(r1))->_glassView, @selector(setUserInteractionEnabled:), 0);
    r25 = DYMsg(((DIInsGlassCircleButton *)(id)DYVal(r1))->_glassView, @selector(layer));
    r26 = DYMsg(r25, @selector(setCornerRadius:), 0.5);
    r27 = DYMsg(((DIInsGlassCircleButton *)(id)DYVal(r1))->_glassView, @selector(layer));
    r28 = DYMsg(r27, @selector(setCornerCurve:), DYVal(kCACornerCurveCircular));
    r29 = DYMsg(((DIInsGlassCircleButton *)(id)DYVal(r1))->_glassView, @selector(layer));
    r30 = DYMsg(r29, @selector(setMasksToBounds:), 1);
    r31 = hook_or_fn_0x45a5f0(r29, 1);
    r32 = DYMsg(((DIInsGlassCircleButton *)(id)DYVal(r1))->_glassView, @selector(layer));
    r33 = DYMsg(r32, @selector(setBorderWidth:), 0.6);
    r34 = DYMsg(objc_getClass("UIColor"), @selector(colorWithWhite:alpha:), 1, v3);
    r35 = DYMsg(r34, @selector(CGColor));
    r36 = DYMsg(((DIInsGlassCircleButton *)(id)DYVal(r1))->_glassView, @selector(layer));
    r37 = DYMsg(r36, @selector(setBorderColor:), r35);
    r38 = hook_or_fn_0x45f55c(((DIInsGlassCircleButton *)(id)DYVal(r1))->_glassView, 1, 1);
    r39 = DYMsg(r1, @selector(addSubview:), ((DIInsGlassCircleButton *)(id)DYVal(r1))->_glassView);
    r40 = DYMsg(DYMsg(objc_getClass("UIImageView"), @selector(alloc)), @selector(initWithFrame:), CGRectMake(1, 0.34, 12, d3));
    ((DIInsGlassCircleButton *)(id)DYVal(r1))->_iconView = r40;
    r41 = DYMsg(((DIInsGlassCircleButton *)(id)DYVal(r1))->_iconView, @selector(setContentMode:), 1);
    r42 = DYMsg(((DIInsGlassCircleButton *)(id)DYVal(r1))->_iconView, @selector(setUserInteractionEnabled:), 0);
    r43 = DYMsg(r1, @selector(addSubview:), ((DIInsGlassCircleButton *)(id)DYVal(r1))->_iconView);
    r44 = DYMsg(objc_getClass("UIColor"), @selector(blackColor));
    r45 = DYMsg(r44, @selector(CGColor));
    r46 = DYMsg(r1, @selector(layer));
    r47 = DYMsg(r46, @selector(setShadowColor:), r45);
    r48 = DYMsg(r1, @selector(layer));
    r49 = DYMsg(r48, @selector(setShadowOpacity:), r45);
    r50 = DYMsg(r1, @selector(layer));
    r51 = DYMsg(r50, @selector(setShadowRadius:), r45);
    r52 = DYMsg(r1, @selector(layer));
    r53 = DYMsg(r52, @selector(setShadowOffset:), r45);
    r54 = DYMsg(DYMsg(objc_getClass("UITapGestureRecognizer"), @selector(alloc)), @selector(initWithTarget:action:), r1, @selector(handleTapGR:));
    ((DIInsGlassCircleButton *)(id)DYVal(r1))->_tapGR = r54;
    r55 = DYMsg(((DIInsGlassCircleButton *)(id)DYVal(r1))->_tapGR, @selector(setNumberOfTapsRequired:), 1);
    r56 = DYMsg(((DIInsGlassCircleButton *)(id)DYVal(r1))->_tapGR, @selector(setCancelsTouchesInView:), 1);
    r57 = DYMsg(((DIInsGlassCircleButton *)(id)DYVal(r1))->_tapGR, @selector(setDelegate:), r1);
    r58 = DYMsg(r1, @selector(addGestureRecognizer:), ((DIInsGlassCircleButton *)(id)DYVal(r1))->_tapGR);

label_0x423a68: ;
    return r1;

label_0x423a80: ;
    r59 = __Unwind_Resume();

label_0x423840: ;
    return (id)DYVal();
}

// [0x423a84..0x423b78]
- (void)layoutSubviews {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12, r13, r14, r15, r16;
    DYVal r17;
    double d0 = 0.0, d1 = 0.0, d2 = 0.0, d3 = 0.0, d9 = 0.0;
    r1 = DYMsgSuper(self, class_getSuperclass(objc_getClass("DIInsGlassCircleButton")), @selector(layoutSubviews));
    r2 = DYMsg(self, @selector(bounds));
    r3 = DYCallSDK(CGRectGetWidth, r2, @selector(layoutSubviews));
    r4 = DYMsg(self, @selector(bounds));
    r5 = DYCallSDK(CGRectGetHeight, r4, @selector(layoutSubviews));
    r6 = DYMsg(self, @selector(bounds));
    r7 = DYMsg(self, @selector(glassView));
    r8 = DYMsg(r7, @selector(setFrame:), CGRectMake(d0, d1, d2, d3));
    r9 = DYMsg(self, @selector(glassView));
    r10 = DYMsg(r9, @selector(layer));
    r11 = DYMsg(r10, @selector(setCornerRadius:), d0);
    r12 = DYMsg(self, @selector(glassView));
    r13 = hook_or_fn_0x45f670(r12, @selector(layoutSubviews));
    r14 = DYMsg(self, @selector(iconSide));
    r15 = DYMsg(self, @selector(iconOffsetX));
    r16 = DYMsg(self, @selector(iconView));
    r17 = DYMsg(r16, @selector(setFrame:), CGRectMake((d9 - (d0 * 0.5)), d1, d2, d3));
    return;
}

// [0x423b78..0x423bd8]
- (BOOL)pointInside:(CGPoint)pointInside withEvent:(id)withEvent {
    DYVal r1, r2, r3, r4;
    DYVal v30;
    r1 = DYMsg(self, @selector(bounds));
    r2 = DYMsg(self, @selector(hitExpand));
    r3 = DYMsg(self, @selector(hitExpand));
    r4 = DYCallSDK(CGRectInset, r3, v30, pointInside, withEvent);
    return DYCallSDK(CGRectContainsPoint, r4, v30, pointInside, withEvent);
}

// [0x423bd8..0x423c50]
- (void)touchesBegan:(id)touchesBegan withEvent:(id)withEvent {
    DYVal r1, r2, r3, r4;
    DYVal local_0x8;
    DYVal v5, v6;
    r1 = DYMsgSuper(self, class_getSuperclass(objc_getClass("DIInsGlassCircleButton")), @selector(touchesBegan:withEvent:), touchesBegan, withEvent);
    r2 = DYMsg(self, @selector(glassView));
    r3 = hook_or_fn_0x45f6c0(r2, 1, touchesBegan, withEvent);
    r4 = DYMsg(objc_getClass("UIView"), @selector(animateWithDuration:delay:options:animations:completion:), 6, &local_0x8, 0, v5, v6);
    return;
}

// [0x423c50..0x423cc4]
- (void)touchesEnded:(id)touchesEnded withEvent:(id)withEvent {
    DYVal r1, r2, r3, r4;
    DYVal local_0x8;
    DYVal v5, v6;
    r1 = DYMsgSuper(self, class_getSuperclass(objc_getClass("DIInsGlassCircleButton")), @selector(touchesEnded:withEvent:), touchesEnded, withEvent);
    r2 = DYMsg(self, @selector(glassView));
    r3 = hook_or_fn_0x45f6c0(r2, 0, touchesEnded, withEvent);
    r4 = DYMsg(objc_getClass("UIView"), @selector(animateWithDuration:delay:options:animations:completion:), 6, &local_0x8, 0, v5, v6);
    return;
}

// [0x423cc4..0x423d38]
- (void)touchesCancelled:(id)touchesCancelled withEvent:(id)withEvent {
    DYVal r1, r2, r3, r4;
    DYVal local_0x8;
    DYVal v5, v6;
    r1 = DYMsgSuper(self, class_getSuperclass(objc_getClass("DIInsGlassCircleButton")), @selector(touchesCancelled:withEvent:), touchesCancelled, withEvent);
    r2 = DYMsg(self, @selector(glassView));
    r3 = hook_or_fn_0x45f6c0(r2, 0, touchesCancelled, withEvent);
    r4 = DYMsg(objc_getClass("UIView"), @selector(animateWithDuration:delay:options:animations:completion:), 6, &local_0x8, 0, v5, v6);
    return;
}

// [0x423d38..0x423d3c]
- (BOOL)gestureRecognizer:(id)gestureRecognizer shouldRecognizeSimultaneouslyWithGestureRecognizer:(id)shouldRecognizeSimultaneouslyWithGestureRecognizer {
    return 0;
}

// [0x423d3c..0x423d70]
- (BOOL)gestureRecognizer:(id)gestureRecognizer shouldBeRequiredToFailByGestureRecognizer:(id)shouldBeRequiredToFailByGestureRecognizer {
    DYVal r1, r2;
    r1 = DYMsg(objc_getClass("UITapGestureRecognizer"), @selector(class));
    r2 = DYCallSDK(objc_opt_isKindOfClass, shouldBeRequiredToFailByGestureRecognizer, r1, gestureRecognizer, shouldBeRequiredToFailByGestureRecognizer);
    return shouldBeRequiredToFailByGestureRecognizer;
}

// [0x423d70..0x423dc8]
- (void)handleTapGR:(id)handleTapGR {
    DYVal r1, r2, r3;
    r1 = DYMsg(handleTapGR, @selector(state));
    if (r1 != 3) goto label_0x423dc0;
    r2 = DYMsg(self, @selector(onTap));
    if (!r2) goto label_0x423dc0;
    r3 = DYMsg(self, @selector(onTap));
    (r3[0x10])(r3, _cmd, handleTapGR);
    return;
    return;

label_0x423dc0: ;
    return;
}

// [0x423dc8..0x423dd4]
- (id)glassView {
    return self->_glassView;
}

// [0x423dd4..0x423e00]
- (void)setGlassView:(id)glassView {
    self->_glassView = glassView;
    return;
}

// [0x423e00..0x423e0c]
- (id)iconView {
    return self->_iconView;
}

// [0x423e0c..0x423e38]
- (void)setIconView:(id)iconView {
    self->_iconView = iconView;
    return;
}

// [0x423e38..0x423e44]
- (id)tapGR {
    return self->_tapGR;
}

// [0x423e44..0x423e70]
- (void)setTapGR:(id)tapGR {
    self->_tapGR = tapGR;
    return;
}

// [0x423e70..0x423e7c]
- (double)iconSide {
    return self->_iconSide;
}

// [0x423e7c..0x423e88]
- (void)setIconSide:(double)iconSide {
    self->_iconSide = iconSide;
    return;
}

// [0x423e88..0x423e94]
- (double)iconOffsetX {
    return self->_iconOffsetX;
}

// [0x423e94..0x423ea0]
- (void)setIconOffsetX:(double)iconOffsetX {
    self->_iconOffsetX = iconOffsetX;
    return;
}

// [0x423ea0..0x423eac]
- (double)hitExpand {
    return self->_hitExpand;
}

// [0x423eac..0x423eb8]
- (void)setHitExpand:(double)hitExpand {
    self->_hitExpand = hitExpand;
    return;
}

// [0x423eb8..0x423ec4]
- (id /* block */)onTap {
    return self->_onTap;
}

// [0x423ec4..0x423ed0]
- (void)setOnTap:(id /* block */)onTap {
    self->_onTap = onTap;
    return;
}


@end
