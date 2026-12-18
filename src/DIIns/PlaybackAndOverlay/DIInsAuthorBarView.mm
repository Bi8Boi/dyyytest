// ============================================================================
//  DIInsAuthorBarView.mm
//  Subsystem : DIIns / PlaybackAndOverlay
//  Hierarchy : DIInsAuthorBarView : UIView
//  Layout    : Binary Class @ 0x887a78 | Instance Size: 232 bytes
//  Members   : 30 ivars, 30 properties, 71 methods, 11 helper/hook funcs
//  Pref Keys : DYInsConfirmFollow
//  Class Refs: AWERouter, CAAnimationGroup, CABasicAnimation, CAGradientLayer, CAMediaTimingFunction, CAShapeLayer, CATransaction, NSArray (+18 more)
// ============================================================================

#import "DYinsHeaders.h"
#import "HostAppHeaders.h"

#pragma mark - Associated Static Helpers, Block Callbacks & Hook Replacements

// [0x3d0128..0x3d01f8]
DYVal hook_or_fn_0x3d0128(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6;
    DYVal local_0x0, local_0x48;
    DYVal stack_chk_guard, v30, v8;
    if (!arg0) goto label_0x3d01d8;
    if (arg2 > 12) goto label_0x3d01d8;
    r1 = hook_or_fn_0x3cd740(arg0, arg1, arg2, v30);
    if (!r1) goto label_0x3d0170;
    goto label_0x3d01d8;
    r2 = DYMsg(arg0, @selector(subviews));
    r3 = DYMsg(r2, @selector(countByEnumeratingWithState:objects:count:), &local_0x0, &local_0x48, 16);
    if (!r3) goto label_0x3d01c8;

label_0x3d018c: ;
    if ((*DYVal(v8)) == (*stack_chk_guard)) goto label_0x3d019c;
    r4 = DYCallSDK(objc_enumerationMutation, r2);
    r5 = hook_or_fn_0x3d0128((*DYVal(v8))[0], arg1, (arg2 + 1));
    if (r5) goto label_0x3d01d4;
    if ((0 + 1) < r3) goto label_0x3d0190;
    r6 = DYMsg(r2, @selector(countByEnumeratingWithState:objects:count:), &local_0x0, &local_0x48, 16);
    if (r6) goto label_0x3d018c;
    goto label_0x3d01d8;
    if (stack_chk_guard != (*DYVal(v8))) goto label_0x3d01f4;
    return r2;

label_0x3d01f4: ;

label_0x3d0170: ;
label_0x3d0190: ;
label_0x3d019c: ;
label_0x3d01c8: ;
label_0x3d01d4: ;
label_0x3d01d8: ;
    return (DYVal)DYVal();
}

// [0x3d01f8..0x3d027c] // Refs: UIImage
DYVal hook_or_fn_0x3d01f8(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3;
    DYVal local_0x8;
    r1 = DYMsg(arg1, @selector(length));
    if (!r1) goto label_0x3d0270;
    r2 = DYMsg(objc_getClass("UIImage"), @selector(imageWithData:), arg1);
    if (!r2) goto label_0x3d026c;
    r3 = DYCallSDK(dispatch_async, dispatch_main_q, &local_0x8, arg1, arg3);
    return arg1;

label_0x3d026c: ;
label_0x3d0270: ;
    return (DYVal)DYVal();
}

// [0x3d027c..0x3d02f8]
DYVal hook_or_fn_0x3d027c(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4;
    DYVal v0;
    if (!*(arg0 + 0x30)) goto label_0x3d02f0;
    r1 = DYMsg(*(arg0 + 0x30), @selector(loadedMusicCoverURL));
    r2 = DYMsg(r1, @selector(isEqualToString:), arg0[0x20]);
    if (!r2) goto label_0x3d02f0;
    r3 = DYMsg(*(arg0 + 0x30), @selector(musicCoverIV));
    r4 = DYMsg(r3, @selector(setImage:), arg0[0x28]);
    return *(arg0 + 0x30);

label_0x3d02f0: ;
    return v0;
}

// [0x3d02f8..0x3d04a0]
DYVal hook_or_fn_0x3d02f8(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12, r13, r14, r15, r16;
    DYVal local_0x30, local_0x70, local_0xd8;
    DYVal stack_chk_guard, v8;
    double d0 = 0.0;
    r1 = DYMsg(arg0[0x20], @selector(musicCoverIV));
    r2 = DYMsg(r1, @selector(setHidden:), 0);
    r3 = DYMsg(arg0[0x20], @selector(musicCoverIV));
    r4 = DYMsg(r3, @selector(setAlpha:), 0.0);
    if (arg0[0x28] != 1) goto label_0x3d0388;
    goto label_0x3d0394;

label_0x3d0388: ;
    r5 = DYCallSDK(CGAffineTransformMakeScale);

label_0x3d0394: ;
    r6 = DYMsg(arg0[0x20], @selector(musicCoverIV));
    r7 = DYMsg(r6, @selector(setTransform:), &local_0x70);
    r8 = DYMsg(arg0[0x20], @selector(hitView));
    r9 = DYMsg(r8, @selector(subviews));
    r10 = DYMsg(r9, @selector(countByEnumeratingWithState:objects:count:), &local_0x30, &local_0xd8, 16);
    if (!r10) goto label_0x3d0470;

label_0x3d0400: ;
    if ((*DYVal(v8)) == (*DYVal(v8))) goto label_0x3d0410;
    r11 = DYCallSDK(objc_enumerationMutation, r9);

label_0x3d0410: ;
    r12 = DYMsg(v8[0], @selector(setHidden:), 0);
    r13 = DYMsg(v8[0], @selector(setAlpha:), d0);
    if (arg0[0x28] != 1) goto label_0x3d043c;
    r14 = DYCallSDK(CGAffineTransformMakeScale, r13, 0);
    goto label_0x3d0440;

label_0x3d0440: ;
    r15 = DYMsg(v8[0], @selector(setTransform:), &local_0x70);
    if ((0 + 1) < r10) goto label_0x3d0404;
    r16 = DYMsg(r9, @selector(countByEnumeratingWithState:objects:count:), &local_0x30, &local_0xd8, 16);
    if (r16) goto label_0x3d0400;
    if (stack_chk_guard != v8) goto label_0x3d049c;
    return r9;

label_0x3d049c: ;

label_0x3d0404: ;
label_0x3d043c: ;
label_0x3d0470: ;
    return (DYVal)DYVal();
}

// [0x3d04a0..0x3d0560]
DYVal hook_or_fn_0x3d04a0(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10;
    DYVal local_0x0, local_0x48;
    DYVal stack_chk_guard, v8;
    r1 = DYMsg(arg0[0x20], @selector(altShowingMusic));
    r2 = DYMsg(arg0[0x20], @selector(musicCoverIV));
    r3 = DYMsg(r2, @selector(setHidden:), arg2);
    r4 = DYMsg(arg0[0x20], @selector(hitView));
    r5 = DYMsg(r4, @selector(subviews));
    r6 = DYMsg(r5, @selector(countByEnumeratingWithState:objects:count:), &local_0x0, &local_0x48, 16);
    if (!r6) goto label_0x3d0548;

label_0x3d0510: ;
    if ((*DYVal(v8)) == (*stack_chk_guard)) goto label_0x3d0520;
    r7 = DYCallSDK(objc_enumerationMutation, r5);
    r8 = DYMsg(arg0[0x20], @selector(altShowingMusic));
    r9 = DYMsg((*DYVal(v8))[0], @selector(setHidden:), r8);
    if ((0 + 1) < r6) goto label_0x3d0514;
    r10 = DYMsg(r5, @selector(countByEnumeratingWithState:objects:count:), &local_0x0, &local_0x48, 16);
    if (r10) goto label_0x3d0510;
    if (stack_chk_guard != (*DYVal(v8))) goto label_0x3d055c;
    return r5;

label_0x3d055c: ;

label_0x3d0514: ;
label_0x3d0520: ;
label_0x3d0548: ;
    return (DYVal)DYVal();
}

// [0x3d0560..0x3d061c]
DYVal hook_or_fn_0x3d0560(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6;
    DYVal v0, v2;
    if (!*(arg0 + 0x20)) goto label_0x3d0614;
    r1 = DYMsg(*(arg0 + 0x20), @selector(window));
    if (!r1) goto label_0x3d05a8;
    r2 = DYMsg(*(arg0 + 0x20), @selector(isHidden));
    if (!(r2 & 1)) goto label_0x3d05b8;

label_0x3d05ac: ;
    return *(arg0 + 0x20);
    r3 = DYMsg(*(arg0 + 0x20), @selector(appliedMusicMode));
    if (r3 != 3) goto label_0x3d0614;
    r4 = DYMsg(*(arg0 + 0x20), @selector(altShowingMusic));
    r5 = DYMsg(*(arg0 + 0x20), @selector(setAltShowingMusic:), v2);
    r6 = DYMsg(*(arg0 + 0x20), @selector(applyAltVisibilityAnimated:), 1);
    goto label_0x3d05ac;

label_0x3d0614: ;
    return v0;

label_0x3d05a8: ;
label_0x3d05b8: ;
    return (DYVal)DYVal();
}

// [0x3d061c..0x3d0640]
DYVal hook_or_fn_0x3d061c(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1;
    r1 = DYMsg(*(arg0 + 0x20), @selector(handleMoreTap));
    return *(arg0 + 0x20);
}

// [0x3d3e04..0x3d3e50]
DYVal hook_or_fn_0x3d3e04(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1;
    if (g_data_0x88f998 != -1) goto label_0x3d3e38;

label_0x3d3e20: ;
    return g_data_0x88f990;

label_0x3d3e38: ;
    r1 = DYCallSDK(dispatch_once, 0x88f998, __global_block_0x3d3e50);
    goto label_0x3d3e20;
    return (DYVal)DYVal();
}

// [0x3d3e50..0x3d3e80] // GlobalBlock struct @ 0x74a7f8 | Refs: NSMutableDictionary
DYVal __global_block_invoke_0x3d3e50(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1;
    r1 = DYMsg(objc_getClass("NSMutableDictionary"), @selector(dictionary));
    g_data_0x88f990 = r1;
    return g_data_0x88f990;
}

// [0x3d3e80..0x3d4020] // Refs: UIControl
DYVal hook_or_fn_0x3d3e80(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12, r13, r14, r15, r16;
    DYVal r17, r18, r19, r20;
    DYVal local_0x0, local_0x40, local_0x88;
    DYVal stack_chk_guard, v29, v8;
    if (!arg0) goto label_0x3d3eb8;
    r1 = DYMsg(objc_getClass("UIControl"), @selector(class));
    r2 = DYCallSDK(objc_opt_isKindOfClass, arg0, r1, arg2, arg3);
    if (!(r2 & 1)) goto label_0x3d3ec0;
    r3 = DYMsg(arg0, @selector(sendActionsForControlEvents:), 64);
    goto label_0x3d3ff4;

label_0x3d3eb8: ;
    goto label_0x3d3ff8;
    r4 = DYMsg(arg0, @selector(subviews));
    r5 = DYMsg(r4, @selector(countByEnumeratingWithState:objects:count:), &local_0x40, (v29 - 0xc8), 16);
    if (!r5) goto label_0x3d3f20;

label_0x3d3ee4: ;
    if ((*DYVal(v8)) == (*DYVal(v8))) goto label_0x3d3ef4;
    r6 = DYCallSDK(objc_enumerationMutation, r4);
    r7 = DYMsg(objc_getClass("UIControl"), @selector(class));
    r8 = DYCallSDK(objc_opt_isKindOfClass, (*DYVal(v8))[0], r7);
    if ((r8 & 1)) goto label_0x3d3fe8;
    if ((0 + 1) < r5) goto label_0x3d3ee8;
    r9 = DYMsg(r4, @selector(countByEnumeratingWithState:objects:count:), &local_0x40, (v29 - 0xc8), 16);
    if (r9) goto label_0x3d3ee4;
    r10 = hook_or_fn_0x3cd810(arg0, r7, &local_0x40, (v29 - 0xc8));
    if ((r10 & 1)) goto label_0x3d3ff4;
    r11 = DYMsg(arg0, @selector(subviews));
    r12 = DYMsg(r11, @selector(countByEnumeratingWithState:objects:count:), &local_0x0, &local_0x88, 16);
    if (!r12) goto label_0x3d3f80;

label_0x3d3f50: ;
    if ((*DYVal(v8)) == (*(*DYVal(v8)))) goto label_0x3d3f60;
    r13 = DYCallSDK(objc_enumerationMutation, r11);
    r14 = hook_or_fn_0x3cd810((*DYVal(v8))[0]);
    if ((r14 & 1)) goto label_0x3d3ff0;
    if ((0 + 1) < r12) goto label_0x3d3f54;
    r15 = DYMsg(r11, @selector(countByEnumeratingWithState:objects:count:), &local_0x0, &local_0x88, 16);
    if (r15) goto label_0x3d3f50;
    r16 = DYMsg(arg0, @selector(superview));
    if (!r16) goto label_0x3d3fe0;

label_0x3d3f9c: ;
    r17 = DYMsg(arg0, @selector(window));
    if (r16 == r17) goto label_0x3d3fe0;
    r18 = hook_or_fn_0x3cd810(r16);
    if ((r18 & 1)) goto label_0x3d4010;
    r19 = DYMsg(r16, @selector(superview));
    if (r19) goto label_0x3d3f9c;

label_0x3d3fe0: ;
    goto label_0x3d4014;

label_0x3d3fe8: ;
    r20 = DYMsg((*(*DYVal(v8))), @selector(sendActionsForControlEvents:), 64);

label_0x3d3ff4: ;
    if (stack_chk_guard != v8) goto label_0x3d401c;
    return 1;

label_0x3d4010: ;
    goto label_0x3d3ff8;

label_0x3d401c: ;

label_0x3d3ec0: ;
label_0x3d3ee8: ;
label_0x3d3ef4: ;
label_0x3d3f20: ;
label_0x3d3f54: ;
label_0x3d3f60: ;
label_0x3d3f80: ;
label_0x3d3ff0: ;
label_0x3d3ff8: ;
label_0x3d4014: ;
    return (DYVal)DYVal();
}

// [0x3d4020..0x3d40d8] // Refs: UIView
DYVal hook_or_fn_0x3d4020(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3;
    DYVal local_0x38, local_0x8;
    DYVal v5, v6;
    if (!*(arg0 + 0x20)) goto label_0x3d40cc;
    r1 = DYMsg(*(arg0 + 0x20), @selector(followFeedbackGen));
    if (r1 != arg0[0x28]) goto label_0x3d40cc;
    r2 = DYMsg(*(arg0 + 0x20), @selector(showingFollowedFeedback));
    if (!r2) goto label_0x3d40cc;
    r3 = DYMsg(objc_getClass("UIView"), @selector(animateWithDuration:delay:options:animations:completion:), arg2, &local_0x38, &local_0x8, v5, v6);
    return *(arg0 + 0x20);

label_0x3d40cc: ;
    return (DYVal)DYVal();
}

#pragma mark - @implementation DIInsAuthorBarView

@implementation DIInsAuthorBarView

// [0x3d0640..0x3d0d64]
- (id)initWithFrame:(CGRect)frame {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12, r13, r14, r15, r16;
    DYVal r17, r18, r19, r20, r21, r22, r23, r24, r25, r26, r27, r28, r29, r30, r31, r32;
    DYVal r33, r34, r35, r36, r37, r38, r39, r40, r41, r42, r43, r44, r45, r46, r47, r48;
    DYVal r49, r50, r51, r52, r53, r54, r55, r56, r57, r58, r59, r60, r61, r62, r63, r64;
    DYVal r65, r66, r67, r68, r69, r70, r71, r72, r73, r74, r75, r76, r77, r78, r79, r80;
    DYVal r81, r82, r83, r84, r85, r86, r87, r88, r89, r90, r91, r92, r93, r94, r95, r96;
    DYVal r97, r98, r99, r100, r101, r102, r103, r104, r105, r106, r107, r108, r109, r110, r111, r112;
    DYVal r113, r114, r115, r116, r117, r118, r119, r120, r121, r122, r123, r124, r125, r126, r127, r128;
    DYVal r129, r130, r131, r132, r133;
    DYVal local_0x18;
    DYVal stack_chk_guard, v5;
    double d1 = 0.0, d2 = 0.0, d3 = 0.0;
    r1 = DYMsgSuper(self, class_getSuperclass(objc_getClass("DIInsAuthorBarView")), @selector(initWithFrame:), CGRectMake(frame, d1, d2, d3));
    if (!r1) goto label_0x3d0d4c;
    r2 = DYMsg(objc_getClass("UIColor"), @selector(clearColor));
    r3 = DYMsg(r1, @selector(setBackgroundColor:), r2);
    r4 = DYMsg(r1, @selector(setClipsToBounds:), 0);
    r5 = DYMsg(objc_getClass("UIButton"), @selector(buttonWithType:), 0);
    ((DIInsAuthorBarView *)(id)DYVal(r1))->_avatarBtn = r5;
    r6 = DYMsg(((DIInsAuthorBarView *)(id)DYVal(r1))->_avatarBtn, @selector(setFrame:), CGRectMake(0.0, 0.0, 36, d3));
    r7 = DYMsg(((DIInsAuthorBarView *)(id)DYVal(r1))->_avatarBtn, @selector(setClipsToBounds:), 0);
    r8 = DYMsg(((DIInsAuthorBarView *)(id)DYVal(r1))->_avatarBtn, @selector(addTarget:action:forControlEvents:), r1, @selector(tapAvatar), 64);
    r9 = DYMsg(r1, @selector(addSubview:), ((DIInsAuthorBarView *)(id)DYVal(r1))->_avatarBtn);
    r10 = DYMsg(objc_getClass("CAGradientLayer"), @selector(layer));
    ((DIInsAuthorBarView *)(id)DYVal(r1))->_ringGradientLayer = r10;
    r11 = DYMsg(((DIInsAuthorBarView *)(id)DYVal(r1))->_ringGradientLayer, @selector(setStartPoint:), ((DIInsAuthorBarView *)(id)DYVal(r1))->_avatarBtn);
    r12 = DYMsg(((DIInsAuthorBarView *)(id)DYVal(r1))->_ringGradientLayer, @selector(setEndPoint:), ((DIInsAuthorBarView *)(id)DYVal(r1))->_avatarBtn);
    r13 = DYMsg(((DIInsAuthorBarView *)(id)DYVal(r1))->_ringGradientLayer, @selector(setHidden:), 1);
    r14 = DYMsg(objc_getClass("CAShapeLayer"), @selector(layer));
    ((DIInsAuthorBarView *)(id)DYVal(r1))->_ringMaskLayer = r14;
    r15 = DYMsg(objc_getClass("UIColor"), @selector(clearColor));
    r16 = DYMsg(r15, @selector(CGColor));
    r17 = DYMsg(((DIInsAuthorBarView *)(id)DYVal(r1))->_ringMaskLayer, @selector(setFillColor:), r16);
    r18 = DYMsg(objc_getClass("UIColor"), @selector(whiteColor));
    r19 = DYMsg(r18, @selector(CGColor));
    r20 = DYMsg(((DIInsAuthorBarView *)(id)DYVal(r1))->_ringMaskLayer, @selector(setStrokeColor:), r19);
    r21 = DYMsg(((DIInsAuthorBarView *)(id)DYVal(r1))->_ringMaskLayer, @selector(setLineWidth:), r19);
    r22 = DYMsg(((DIInsAuthorBarView *)(id)DYVal(r1))->_ringGradientLayer, @selector(setMask:), ((DIInsAuthorBarView *)(id)DYVal(r1))->_ringMaskLayer);
    r23 = DYMsg(((DIInsAuthorBarView *)(id)DYVal(r1))->_avatarBtn, @selector(layer));
    r24 = DYMsg(r23, @selector(addSublayer:), ((DIInsAuthorBarView *)(id)DYVal(r1))->_ringGradientLayer);
    r25 = DYMsg(objc_getClass("UIView"), @selector(new));
    ((DIInsAuthorBarView *)(id)DYVal(r1))->_livePulseRing = r25;
    r26 = DYMsg(objc_getClass("UIColor"), @selector(clearColor));
    r27 = DYMsg(((DIInsAuthorBarView *)(id)DYVal(r1))->_livePulseRing, @selector(setBackgroundColor:), r26);
    r28 = DYMsg(((DIInsAuthorBarView *)(id)DYVal(r1))->_livePulseRing, @selector(layer));
    r29 = DYMsg(r28, @selector(setBorderWidth:), 1.4);
    r30 = DYMsg(objc_getClass("UIColor"), @selector(colorWithRed:green:blue:alpha:), r26, @selector(tapAvatar), 64, v5);
    r31 = DYMsg(r30, @selector(CGColor));
    r32 = DYMsg(((DIInsAuthorBarView *)(id)DYVal(r1))->_livePulseRing, @selector(layer));
    r33 = DYMsg(r32, @selector(setBorderColor:), r31);
    r34 = DYMsg(((DIInsAuthorBarView *)(id)DYVal(r1))->_livePulseRing, @selector(setUserInteractionEnabled:), 0);
    r35 = DYMsg(((DIInsAuthorBarView *)(id)DYVal(r1))->_livePulseRing, @selector(setHidden:), 1);
    r36 = DYMsg(((DIInsAuthorBarView *)(id)DYVal(r1))->_avatarBtn, @selector(addSubview:), ((DIInsAuthorBarView *)(id)DYVal(r1))->_livePulseRing);
    r37 = DYMsg(((DIInsAuthorBarView *)(id)DYVal(r1))->_avatarBtn, @selector(bounds));
    r38 = DYMsg(DYMsg(objc_getClass("UIImageView"), @selector(alloc)), @selector(initWithFrame:), CGRectMake(1, 0.0, 36, 0.65));
    ((DIInsAuthorBarView *)(id)DYVal(r1))->_avatarView = r38;
    r39 = DYMsg(((DIInsAuthorBarView *)(id)DYVal(r1))->_avatarView, @selector(setContentMode:), 2);
    r40 = DYMsg(((DIInsAuthorBarView *)(id)DYVal(r1))->_avatarView, @selector(setClipsToBounds:), 1);
    r41 = DYMsg(((DIInsAuthorBarView *)(id)DYVal(r1))->_avatarView, @selector(layer));
    r42 = DYMsg(r41, @selector(setCornerRadius:), 18);
    r43 = DYMsg(((DIInsAuthorBarView *)(id)DYVal(r1))->_avatarView, @selector(layer));
    r44 = DYMsg(r43, @selector(setBorderWidth:), 0.5);
    r45 = DYMsg(objc_getClass("UIColor"), @selector(colorWithWhite:alpha:), 1, @selector(tapAvatar));
    r46 = DYMsg(r45, @selector(CGColor));
    r47 = DYMsg(((DIInsAuthorBarView *)(id)DYVal(r1))->_avatarView, @selector(layer));
    r48 = DYMsg(r47, @selector(setBorderColor:), r46);
    r49 = DYMsg(objc_getClass("UIColor"), @selector(colorWithWhite:alpha:), r46, @selector(tapAvatar));
    r50 = DYMsg(((DIInsAuthorBarView *)(id)DYVal(r1))->_avatarView, @selector(setBackgroundColor:), r49);
    r51 = DYMsg(((DIInsAuthorBarView *)(id)DYVal(r1))->_avatarView, @selector(setUserInteractionEnabled:), 0);
    r52 = DYMsg(((DIInsAuthorBarView *)(id)DYVal(r1))->_avatarBtn, @selector(addSubview:), ((DIInsAuthorBarView *)(id)DYVal(r1))->_avatarView);
    r53 = DYMsg(objc_getClass("UIView"), @selector(new));
    ((DIInsAuthorBarView *)(id)DYVal(r1))->_liveBadgeView = r53;
    r54 = DYMsg(((DIInsAuthorBarView *)(id)DYVal(r1))->_liveBadgeView, @selector(setClipsToBounds:), 1);
    r55 = DYMsg(((DIInsAuthorBarView *)(id)DYVal(r1))->_liveBadgeView, @selector(layer));
    r56 = DYMsg(r55, @selector(setCornerRadius:), 3.5);
    r57 = DYMsg(((DIInsAuthorBarView *)(id)DYVal(r1))->_liveBadgeView, @selector(layer));
    r58 = DYMsg(r57, @selector(setBorderWidth:), 1);
    r59 = DYMsg(objc_getClass("UIColor"), @selector(blackColor));
    r60 = DYMsg(r59, @selector(CGColor));
    r61 = DYMsg(((DIInsAuthorBarView *)(id)DYVal(r1))->_liveBadgeView, @selector(layer));
    r62 = DYMsg(r61, @selector(setBorderColor:), r60);
    r63 = DYMsg(((DIInsAuthorBarView *)(id)DYVal(r1))->_liveBadgeView, @selector(setUserInteractionEnabled:), 0);
    r64 = DYMsg(((DIInsAuthorBarView *)(id)DYVal(r1))->_liveBadgeView, @selector(setHidden:), 1);
    r65 = DYMsg(objc_getClass("CAGradientLayer"), @selector(layer));
    ((DIInsAuthorBarView *)(id)DYVal(r1))->_liveBadgeGrad = r65;
    r66 = DYMsg(((DIInsAuthorBarView *)(id)DYVal(r1))->_liveBadgeGrad, @selector(setStartPoint:), 1);
    r67 = DYMsg(((DIInsAuthorBarView *)(id)DYVal(r1))->_liveBadgeGrad, @selector(setEndPoint:), 1);
    r68 = DYMsg(objc_getClass("UIColor"), @selector(colorWithRed:green:blue:alpha:), 1, @selector(tapAvatar), 64, v5);
    r69 = DYMsg(r68, @selector(CGColor));
    r70 = DYMsg(objc_getClass("UIColor"), @selector(colorWithRed:green:blue:alpha:), 1, @selector(tapAvatar), 64, v5);
    r71 = DYMsg(r70, @selector(CGColor));
    r72 = DYMsg(objc_getClass("NSArray"), @selector(arrayWithObjects:count:), &local_0x18, 2);
    r73 = DYMsg(((DIInsAuthorBarView *)(id)DYVal(r1))->_liveBadgeGrad, @selector(setColors:), r72);
    r74 = DYMsg(((DIInsAuthorBarView *)(id)DYVal(r1))->_liveBadgeView, @selector(layer));
    r75 = DYMsg(r74, @selector(addSublayer:), ((DIInsAuthorBarView *)(id)DYVal(r1))->_liveBadgeGrad);
    r76 = DYMsg(objc_getClass("UILabel"), @selector(new));
    ((DIInsAuthorBarView *)(id)DYVal(r1))->_liveBadgeLabel = r76;
    r77 = DYMsg(((DIInsAuthorBarView *)(id)DYVal(r1))->_liveBadgeLabel, @selector(setText:), @"LIVE");
    r78 = DYMsg(objc_getClass("UIFont"), @selector(systemFontOfSize:weight:), @"LIVE", 2);
    r79 = DYMsg(((DIInsAuthorBarView *)(id)DYVal(r1))->_liveBadgeLabel, @selector(setFont:), r78);
    r80 = DYMsg(objc_getClass("UIColor"), @selector(whiteColor));
    r81 = DYMsg(((DIInsAuthorBarView *)(id)DYVal(r1))->_liveBadgeLabel, @selector(setTextColor:), r80);
    r82 = DYMsg(((DIInsAuthorBarView *)(id)DYVal(r1))->_liveBadgeLabel, @selector(setTextAlignment:), 1);
    r83 = DYMsg(((DIInsAuthorBarView *)(id)DYVal(r1))->_liveBadgeView, @selector(addSubview:), ((DIInsAuthorBarView *)(id)DYVal(r1))->_liveBadgeLabel);
    r84 = DYMsg(((DIInsAuthorBarView *)(id)DYVal(r1))->_avatarBtn, @selector(addSubview:), ((DIInsAuthorBarView *)(id)DYVal(r1))->_liveBadgeView);
    r85 = DYMsg(objc_getClass("UIButton"), @selector(buttonWithType:), 0);
    ((DIInsAuthorBarView *)(id)DYVal(r1))->_nameBtn = r85;
    r86 = DYMsg(objc_getClass("UIFont"), @selector(systemFontOfSize:weight:), 0, 2);
    r87 = DYMsg(((DIInsAuthorBarView *)(id)DYVal(r1))->_nameBtn, @selector(titleLabel));
    r88 = DYMsg(r87, @selector(setFont:), r86);
    r89 = DYMsg(((DIInsAuthorBarView *)(id)DYVal(r1))->_nameBtn, @selector(titleLabel));
    r90 = DYMsg(r89, @selector(setLineBreakMode:), 4);
    r91 = DYMsg(((DIInsAuthorBarView *)(id)DYVal(r1))->_nameBtn, @selector(setContentHorizontalAlignment:), 1);
    r92 = DYMsg(objc_getClass("UIColor"), @selector(whiteColor));
    r93 = DYMsg(((DIInsAuthorBarView *)(id)DYVal(r1))->_nameBtn, @selector(setTitleColor:forState:), r92, 0);
    r94 = DYMsg(((DIInsAuthorBarView *)(id)DYVal(r1))->_nameBtn, @selector(addTarget:action:forControlEvents:), r1, @selector(tapName), 64);
    r95 = DYMsg(r1, @selector(addSubview:), ((DIInsAuthorBarView *)(id)DYVal(r1))->_nameBtn);
    r96 = DYMsg(objc_getClass("UIButton"), @selector(buttonWithType:), 0);
    ((DIInsAuthorBarView *)(id)DYVal(r1))->_followPill = r96;
    r97 = DYMsg(objc_getClass("UIColor"), @selector(clearColor));
    r98 = DYMsg(((DIInsAuthorBarView *)(id)DYVal(r1))->_followPill, @selector(setBackgroundColor:), r97);
    r99 = DYMsg(((DIInsAuthorBarView *)(id)DYVal(r1))->_followPill, @selector(layer));
    r100 = DYMsg(r99, @selector(setCornerRadius:), 8);
    r101 = DYMsg(((DIInsAuthorBarView *)(id)DYVal(r1))->_followPill, @selector(layer));
    r102 = DYMsg(r101, @selector(setCornerCurve:), DYVal(kCACornerCurveContinuous));
    r103 = DYMsg(((DIInsAuthorBarView *)(id)DYVal(r1))->_followPill, @selector(layer));
    r104 = DYMsg(r103, @selector(setBorderWidth:), 1);
    r105 = DYMsg(objc_getClass("UIColor"), @selector(colorWithWhite:alpha:), DYVal(kCACornerCurveContinuous), @selector(tapName));
    r106 = DYMsg(r105, @selector(CGColor));
    r107 = DYMsg(((DIInsAuthorBarView *)(id)DYVal(r1))->_followPill, @selector(layer));
    r108 = DYMsg(r107, @selector(setBorderColor:), r106);
    r109 = DYMsg(objc_getClass("UIFont"), @selector(systemFontOfSize:weight:), r106, @selector(tapName));
    r110 = DYMsg(((DIInsAuthorBarView *)(id)DYVal(r1))->_followPill, @selector(titleLabel));
    r111 = DYMsg(r110, @selector(setFont:), r109);
    r112 = DYMsg(((DIInsAuthorBarView *)(id)DYVal(r1))->_followPill, @selector(setTitle:forState:), @"关注", 0);
    r113 = DYMsg(objc_getClass("UIColor"), @selector(whiteColor));
    r114 = DYMsg(((DIInsAuthorBarView *)(id)DYVal(r1))->_followPill, @selector(setTitleColor:forState:), r113, 0);
    r115 = DYMsg(((DIInsAuthorBarView *)(id)DYVal(r1))->_followPill, @selector(addTarget:action:forControlEvents:), r1, @selector(tapFollow), 64);
    r116 = DYMsg(r1, @selector(addSubview:), ((DIInsAuthorBarView *)(id)DYVal(r1))->_followPill);
    r117 = DYMsg(objc_getClass("UILabel"), @selector(new));
    ((DIInsAuthorBarView *)(id)DYVal(r1))->_dateLabel = r117;
    r118 = DYMsg(objc_getClass("UIFont"), @selector(systemFontOfSize:weight:), ((DIInsAuthorBarView *)(id)DYVal(r1))->_followPill, @selector(tapFollow));
    r119 = DYMsg(((DIInsAuthorBarView *)(id)DYVal(r1))->_dateLabel, @selector(setFont:), r118);
    r120 = DYMsg(objc_getClass("UIColor"), @selector(colorWithWhite:alpha:), r118, @selector(tapFollow));
    r121 = DYMsg(((DIInsAuthorBarView *)(id)DYVal(r1))->_dateLabel, @selector(setTextColor:), r120);
    r122 = DYMsg(((DIInsAuthorBarView *)(id)DYVal(r1))->_dateLabel, @selector(setHidden:), 1);
    r123 = DYMsg(((DIInsAuthorBarView *)(id)DYVal(r1))->_dateLabel, @selector(setUserInteractionEnabled:), 0);
    r124 = DYMsg(r1, @selector(addSubview:), ((DIInsAuthorBarView *)(id)DYVal(r1))->_dateLabel);
    r125 = DYMsg(objc_getClass("UILabel"), @selector(new));
    ((DIInsAuthorBarView *)(id)DYVal(r1))->_noticeLabel = r125;
    r126 = DYMsg(objc_getClass("UIFont"), @selector(systemFontOfSize:weight:), ((DIInsAuthorBarView *)(id)DYVal(r1))->_dateLabel, @selector(tapFollow));
    r127 = DYMsg(((DIInsAuthorBarView *)(id)DYVal(r1))->_noticeLabel, @selector(setFont:), r126);
    r128 = DYMsg(objc_getClass("UIColor"), @selector(colorWithWhite:alpha:), r126, @selector(tapFollow));
    r129 = DYMsg(((DIInsAuthorBarView *)(id)DYVal(r1))->_noticeLabel, @selector(setTextColor:), r128);
    r130 = DYMsg(((DIInsAuthorBarView *)(id)DYVal(r1))->_noticeLabel, @selector(setLineBreakMode:), 4);
    r131 = DYMsg(((DIInsAuthorBarView *)(id)DYVal(r1))->_noticeLabel, @selector(setHidden:), 1);
    r132 = DYMsg(((DIInsAuthorBarView *)(id)DYVal(r1))->_noticeLabel, @selector(setUserInteractionEnabled:), 0);
    r133 = DYMsg(r1, @selector(addSubview:), ((DIInsAuthorBarView *)(id)DYVal(r1))->_noticeLabel);
    if (stack_chk_guard != stack_chk_guard) goto label_0x3d0d60;
    return r1;

label_0x3d0d60: ;

label_0x3d0d4c: ;
    return (id)DYVal();
}

// [0x3d0d64..0x3d13e8]
- (void)applyRingMode:(NSInteger)applyRingMode {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12, r13, r14, r15, r16;
    DYVal r17, r18, r19, r20, r21, r22, r23, r24, r25, r26, r27, r28, r29, r30, r31, r32;
    DYVal r33, r34, r35, r36, r37, r38, r39, r40, r41, r42, r43, r44, r45, r46, r47, r48;
    DYVal r49, r50, r51, r52, r53, r54, r55, r56, r57, r58, r59, r60, r61, r62, r63, r64;
    DYVal r65, r66, r67, r68, r69, r70, r71, r72, r73, r74, r75, r76, r77, r78, r79, r80;
    DYVal r81, r82, r83, r84, r85, r86, r87, r88;
    DYVal local_0x0, local_0x10, local_0x28, local_0x38;
    DYVal stack_chk_guard, v2, v3, v30, v4, v5, v8;
    self->_ringMode = applyRingMode;
    if (!applyRingMode) goto label_0x3d0f6c;
    r1 = hook_or_fn_0x45ee4c(self, v30, applyRingMode);
    if (!(r1 & 1)) goto label_0x3d0f6c;
    r2 = DYMsg(self, @selector(avatarView));
    r3 = DYMsg(r2, @selector(layer));
    r4 = DYMsg(r3, @selector(setBorderWidth:), 0.0);
    r5 = DYMsg(self, @selector(ringGradientLayer));
    r6 = DYMsg(r5, @selector(setHidden:), 0);
    if (applyRingMode == 3) goto label_0x3d112c;
    if (applyRingMode == 2) goto label_0x3d102c;
    if (applyRingMode != 1) goto label_0x3d13d4;
    r7 = DYMsg(objc_getClass("UIColor"), @selector(colorWithRed:green:blue:alpha:), 0, v3, v4, v5);
    r8 = DYMsg(r7, @selector(CGColor));
    r9 = DYMsg(objc_getClass("UIColor"), @selector(colorWithRed:green:blue:alpha:), 0, v3, v4, v5);
    r10 = DYMsg(r9, @selector(CGColor));
    r11 = DYMsg(objc_getClass("UIColor"), @selector(colorWithRed:green:blue:alpha:), 0, v3, v4, v5);
    r12 = DYMsg(r11, @selector(CGColor));
    r13 = DYMsg(objc_getClass("UIColor"), @selector(colorWithRed:green:blue:alpha:), 0, v3, v4, v5);
    r14 = DYMsg(r13, @selector(CGColor));
    r15 = DYMsg(objc_getClass("NSArray"), @selector(arrayWithObjects:count:), &local_0x38, 4);
    r16 = DYMsg(self, @selector(ringGradientLayer));
    r17 = DYMsg(r16, @selector(setColors:), r15);
    r18 = DYMsg(self, @selector(ringGradientLayer));
    r19 = DYMsg(r18, @selector(setLocations:), @[@(0.14), @(0.38), @(0.61), @(0.83)]);
    r20 = DYMsg(self, @selector(livePulseRing));
    r21 = DYMsg(r20, @selector(setHidden:), 1);
    r22 = DYMsg(self, @selector(livePulseRing));
    r23 = DYMsg(r22, @selector(layer));
    r24 = DYMsg(r23, @selector(removeAllAnimations));
    r25 = DYMsg(self, @selector(liveBadgeView));
    r26 = DYMsg(r25, @selector(setHidden:), 1);
    goto label_0x3d13d0;

label_0x3d0f6c: ;
    r27 = DYMsg(r25, @selector(ringGradientLayer));
    r28 = DYMsg(r27, @selector(setHidden:), 1);
    r29 = DYMsg(r25, @selector(livePulseRing));
    r30 = DYMsg(r29, @selector(setHidden:), 1);
    r31 = DYMsg(r25, @selector(livePulseRing));
    r32 = DYMsg(r31, @selector(layer));
    r33 = DYMsg(r32, @selector(removeAllAnimations));
    r34 = DYMsg(r25, @selector(liveBadgeView));
    r35 = DYMsg(r34, @selector(setHidden:), 1);
    r36 = DYMsg(r25, @selector(avatarView));
    r37 = DYMsg(r36, @selector(layer));
    r38 = DYMsg(r37, @selector(setBorderWidth:), 0.5);
    if (stack_chk_guard != v8) goto label_0x3d13e4;
    return;
    r39 = DYMsg(objc_getClass("UIColor"), @selector(colorWithRed:green:blue:alpha:), 1, v3, v4, v5);
    r40 = DYMsg(r39, @selector(CGColor));
    r41 = DYMsg(r39, @selector(CGColor));
    r42 = DYMsg(objc_getClass("NSArray"), @selector(arrayWithObjects:count:), &local_0x28, 2);
    r43 = DYMsg(r36, @selector(ringGradientLayer));
    r44 = DYMsg(r43, @selector(setColors:), r42);
    r45 = DYMsg(r36, @selector(ringGradientLayer));
    r46 = DYMsg(r45, @selector(setLocations:), @[@(0.0), @(1.0)]);
    r47 = DYMsg(r36, @selector(livePulseRing));
    r48 = DYMsg(r47, @selector(setHidden:), 1);
    r49 = DYMsg(r36, @selector(livePulseRing));
    r50 = DYMsg(r49, @selector(layer));
    r51 = DYMsg(r50, @selector(removeAllAnimations));
    r52 = DYMsg(r36, @selector(liveBadgeView));
    r53 = DYMsg(r52, @selector(setHidden:), 1);
    goto label_0x3d13c8;

label_0x3d112c: ;
    r54 = DYMsg(objc_getClass("UIColor"), @selector(colorWithRed:green:blue:alpha:), v2, v3, v4, v5);
    r55 = DYMsg(r54, @selector(CGColor));
    r56 = DYMsg(objc_getClass("UIColor"), @selector(colorWithRed:green:blue:alpha:), v2, v3, v4, v5);
    r57 = DYMsg(r56, @selector(CGColor));
    r58 = DYMsg(objc_getClass("UIColor"), @selector(colorWithRed:green:blue:alpha:), v2, v3, v4, v5);
    r59 = DYMsg(r58, @selector(CGColor));
    r60 = DYMsg(objc_getClass("NSArray"), @selector(arrayWithObjects:count:), &local_0x10, 3);
    r61 = DYMsg(r52, @selector(ringGradientLayer));
    r62 = DYMsg(r61, @selector(setColors:), r60);
    r63 = DYMsg(r52, @selector(ringGradientLayer));
    r64 = DYMsg(r63, @selector(setLocations:), @[@(0.0), @(0.52), @(1.0)]);
    r65 = DYMsg(r52, @selector(liveBadgeView));
    r66 = DYMsg(r65, @selector(setHidden:), 0);
    r67 = DYMsg(r52, @selector(livePulseRing));
    r68 = DYMsg(r67, @selector(setHidden:), 0);
    r69 = DYMsg(r52, @selector(livePulseRing));
    r70 = DYMsg(r69, @selector(layer));
    r71 = DYMsg(r70, @selector(animationForKey:), @"di_live_pulse");
    if (r71) goto label_0x3d13d4;
    r72 = DYMsg(objc_getClass("CABasicAnimation"), @selector(animationWithKeyPath:), @"transform.scale");
    r73 = DYMsg(r72, @selector(setFromValue:), @(1.0));
    r74 = DYMsg(r72, @selector(setToValue:), @(1.2));
    r75 = DYMsg(objc_getClass("CABasicAnimation"), @selector(animationWithKeyPath:), @"opacity");
    r76 = DYMsg(r75, @selector(setFromValue:), @(0.75));
    r77 = DYMsg(r75, @selector(setToValue:), @(0.0));
    r78 = DYMsg(objc_getClass("CAAnimationGroup"), @selector(animation));
    r79 = DYMsg(objc_getClass("NSArray"), @selector(arrayWithObjects:count:), &local_0x0, 2);
    r80 = DYMsg(r78, @selector(setAnimations:), r79);
    r81 = DYMsg(r78, @selector(setDuration:), r79);
    r82 = DYMsg(r78, @selector(setRepeatCount:), r79);
    r83 = DYMsg(objc_getClass("CAMediaTimingFunction"), @selector(functionWithName:), DYVal(kCAMediaTimingFunctionEaseOut));
    r84 = DYMsg(r78, @selector(setTimingFunction:), r83);
    r85 = DYMsg(r78, @selector(setRemovedOnCompletion:), 0);
    r86 = DYMsg(r52, @selector(livePulseRing));
    r87 = DYMsg(r86, @selector(layer));
    r88 = DYMsg(r87, @selector(addAnimation:forKey:), r78, @"di_live_pulse");

label_0x3d13c8: ;

label_0x3d13d0: ;
    if (stack_chk_guard != v8) goto label_0x3d13e4;
    return;

label_0x3d13e4: ;

label_0x3d102c: ;
label_0x3d13d4: ;
    return;
}

// [0x3d13e8..0x3d1c14]
- (void)tapAvatar {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12, r13, r14, r15, r16;
    DYVal r17, r18, r19, r20, r21, r22, r23, r24, r25, r26, r27, r28, r29, r30, r31, r32;
    DYVal r33, r34, r35, r36, r37, r38, r39, r40, r41, r42, r43, r44, r45, r46, r47, r48;
    DYVal r49, r50, r51, r52, r53, r54, r55, r56, r57, r58, r59, r60, r61, r62, r63, r64;
    DYVal r65, r66, r67, r68, r69, r70, r71, r72, r73, r74, r75, r76, r77, r78, r79, r80;
    DYVal r81, r82, r83, r84, r85, r86, r87, r88, r89, r90, r91, r92, r93, r94, r95, r96;
    DYVal r97, r98, r99, r100, r101, r102, r103, r104, r105, r106, r107, r108, r109, r110, r111, r112;
    DYVal local_0x58, local_0x80, local_0xc0;
    DYVal stack_chk_guard, v2, v30, v8;
    r1 = DYMsg(self, @selector(nativeAvatarElement));
    r2 = DYMsg(self, @selector(boundAuthorID));
    r3 = DYMsg(r2, @selector(length));
    if (!r3) goto label_0x3d1454;
    r4 = hook_or_fn_0x3d3e04(r2, v30);
    r5 = DYMsg(self, @selector(boundAuthorID));
    r6 = DYMsg(r4, @selector(removeObjectForKey:), r5);
    r7 = DYMsg(self, @selector(boundHasStory));
    if (!r7) goto label_0x3d1b58;
    if (!r1) goto label_0x3d14cc;
    r8 = hook_or_fn_0x3cd778(r1, @"colorRingFacade", r5);
    if (!r8) goto label_0x3d14cc;
    r9 = DYMsg(self, @selector(boundAuthorID));
    r10 = DYMsg(r9, @selector(length));
    if (!r10) goto label_0x3d14c4;
    r11 = DYMsg(self, @selector(boundAuthorID));
    r12 = hook_or_fn_0x3d41cc(r8, r11, r5);

label_0x3d14c4: ;
    goto label_0x3d14d4;

label_0x3d14cc: ;

label_0x3d14d4: ;
    r13 = DYMsg(self, @selector(nativeRingTarget));
    if ((self & 1)) goto label_0x3d1514;
    if (r13) goto label_0x3d1514;
    r14 = hook_or_fn_0x3cd778(0, @"colorRingView");
    goto label_0x3d151c;
    r15 = DYMsg(self, @selector(boundAuthorID));
    r16 = hook_or_fn_0x44b418(r15, @"colorRingView");
    g_data_0x88bf09 = 1;
    if (!(1 & 1)) goto label_0x3d1564;
    if (!(1 & 1)) goto label_0x3d15c0;
    goto label_0x3d165c;

label_0x3d1564: ;
    r17 = DYMsg(self, @selector(boundAuthorModel));
    r18 = DYMsg(self, @selector(boundAuthorID));
    r19 = DYMsg(self, @selector(avatarBtn));
    r20 = hook_or_fn_0x44ba28(r17, r18, r19);
    if (!(v8 & 1)) goto label_0x3d15c0;
    if (!(r20 & 1)) goto label_0x3d165c;
    goto label_0x3d16dc;

label_0x3d15c0: ;
    r21 = DYCallSDK(NSSelectorFromString, @"colorRingViewDidTap:");
    r22 = DYCallSDK(objc_opt_respondsToSelector, 0, r21);
    if (!(r22 & 1)) goto label_0x3d1600;
    r23 = DYMsg(0, r21, r13);
    goto label_0x3d16dc;
    if (r21 != 1) goto label_0x3d1c10;
    r24 = DYCallSDK(objc_begin_catch, r23, r21, r13);
    r25 = DYCallSDK(objc_end_catch, r24, r21, r13);

label_0x3d1600: ;
    r26 = hook_or_fn_0x3cd778(0, @"transitionManager");
    r27 = DYCallSDK(NSSelectorFromString, @"transferToStory25Feed", @"transitionManager");
    if (!r26) goto label_0x3d1658;
    r28 = DYCallSDK(objc_opt_respondsToSelector, r26, r27);
    if (!(r28 & 1)) goto label_0x3d1658;
    r29 = DYMsg(r26, r27, v2);
    goto label_0x3d16dc;
    if (r27 != 1) goto label_0x3d1c10;
    r30 = DYCallSDK(objc_begin_catch, r26, r27);
    r31 = DYCallSDK(objc_end_catch, r30, r27);
    r32 = DYMsg(self, @selector(boundAuthorModel));
    r33 = DYMsg(self, @selector(boundAuthorID));
    r34 = DYMsg(self, @selector(avatarBtn));
    r35 = hook_or_fn_0x44ba28(r32, r33, r34);
    if ((r35 & 1)) goto label_0x3d16d8;
    if (!r13) goto label_0x3d16d8;
    r36 = DYCallSDK(NSSelectorFromString, @"p_handleTap:", r33, r34);
    r37 = DYCallSDK(objc_opt_respondsToSelector, r13, r36, r34);
    if (!(r37 & 1)) goto label_0x3d16d8;
    r38 = DYMsg(r13, r36, 0);
    goto label_0x3d16dc;

label_0x3d16d8: ;
    if (!(r35 & 1)) goto label_0x3d1798;
    g_data_0x88bf09 = 0;
    r39 = DYMsg(self, @selector(boundAuthorID));
    r40 = DYMsg(r39, @selector(length));
    if (((r40 == 0) & 1)) goto label_0x3d177c;
    r41 = DYMsg(self, @selector(boundAuthorID));
    r42 = hook_or_fn_0x44b5e4(r41);
    r43 = DYMsg(self, @selector(boundAuthorID));
    r44 = hook_or_fn_0x44b4e0(r43);
    r45 = hook_or_fn_0x45ee4c(r43);
    if (!r45) goto label_0x3d177c;
    r46 = DYCallSDK(dispatch_time, 0, 0x14dc9380);
    r47 = DYCallSDK(dispatch_after, r46, dispatch_main_q, &local_0x58);
    goto label_0x3d1bf8;
    if (dispatch_main_q != 1) goto label_0x3d1c10;
    r48 = DYCallSDK(objc_begin_catch, 0, dispatch_main_q, &local_0x58);
    r49 = DYCallSDK(objc_end_catch, r48, dispatch_main_q, &local_0x58);
    r50 = DYMsg(self, @selector(boundAuthorID));
    r51 = DYMsg(self, @selector(boundAuthorSecUID));
    r52 = DYMsg(r50, @selector(length));
    if (!r52) goto label_0x3d18f4;
    r53 = DYMsg(objc_getClass("NSMutableDictionary"), @selector(dictionary));
    r54 = hook_or_fn_0x3d4304(r53, dispatch_main_q, &local_0x58);
    r55 = DYMsg(r54, @selector(objectForKeyedSubscript:), r50);
    r56 = DYMsg(objc_getClass("NSDictionary"), @selector(class));
    r57 = DYCallSDK(objc_opt_isKindOfClass, r55, r56, r50);
    if (!(r57 & 1)) goto label_0x3d1830;
    r58 = DYMsg(r55, @selector(count));
    if (!r58) goto label_0x3d1830;
    r59 = DYMsg(r53, @selector(addEntriesFromDictionary:), r55);
    goto label_0x3d18b4;

label_0x3d1830: ;
    r60 = DYMsg(r53, @selector(setObject:forKeyedSubscript:), r50, @"author_id");
    r61 = DYMsg(r51, @selector(length));
    if (!r61) goto label_0x3d1860;
    r62 = DYMsg(r53, @selector(setObject:forKeyedSubscript:), r51, @"sec_uid");

label_0x3d1860: ;
    r63 = hook_or_fn_0x3d4350();
    r64 = DYMsg(r63, @selector(objectForKeyedSubscript:), r50);
    r65 = DYMsg(r64, @selector(length));
    if (!r65) goto label_0x3d189c;
    r66 = DYMsg(r53, @selector(setObject:forKeyedSubscript:), r64, @"item_id");

label_0x3d189c: ;
    r67 = DYMsg(r53, @selector(setObject:forKeyedSubscript:), @"homepage_hot", @"enter_from");

label_0x3d18b4: ;
    r68 = DYCallSDK(NSSelectorFromString, @"AWERouter_stringByAddingQueryDict:");
    r69 = DYCallSDK(objc_opt_respondsToSelector, @"aweme://story25/feed", r68);
    if (!(r69 & 1)) goto label_0x3d1918;
    r70 = DYMsg(@"aweme://story25/feed", r68, r53);
    goto label_0x3d191c;
    goto label_0x3d1b48;
    if (r68 != 1) goto label_0x3d1c10;
    r71 = DYCallSDK(objc_begin_catch, r50, r68, r53);
    r72 = DYCallSDK(objc_end_catch, r71, r68, r53);

label_0x3d1918: ;
    r73 = DYMsg(objc_getClass("NSString"), @selector(class));
    r74 = DYCallSDK(objc_opt_isKindOfClass, 0, r73);
    if (!(r74 & 1)) goto label_0x3d1930;
    r75 = DYMsg(0, @selector(length));
    if (r75) goto label_0x3d1ab0;

label_0x3d1930: ;
    r76 = DYMsg(objc_getClass("NSURLComponents"), @selector(componentsWithString:), @"aweme://story25/feed");
    r77 = DYMsg(r53, @selector(count));
    r78 = DYMsg(objc_getClass("NSMutableArray"), @selector(arrayWithCapacity:), r77);
    r79 = DYMsg(r53, @selector(countByEnumeratingWithState:objects:count:), &local_0x80, &local_0xc0, 16);
    if (!r79) goto label_0x3d1a6c;

label_0x3d1994: ;
    if ((*DYVal(v8)) == @selector(iconOnlyMode)) goto label_0x3d19a4;
    r80 = DYCallSDK(objc_enumerationMutation, r53);

label_0x3d19a4: ;
    r81 = DYMsg(r53, @selector(objectForKeyedSubscript:), v8[0]);
    r82 = DYMsg(objc_getClass("NSString"), @selector(class));
    r83 = DYCallSDK(objc_opt_isKindOfClass, v8[0], r82, v8[0]);
    if ((r81 != 0) != 1) goto label_0x3d1a50;
    r84 = DYMsg(objc_getClass("NSNull"), @selector(null));
    if (((r81 == r84) & 1)) goto label_0x3d1a50;
    r85 = DYMsg(objc_getClass("NSString"), @selector(stringWithFormat:), @"%@");
    r86 = DYMsg(objc_getClass("NSURLQueryItem"), @selector(queryItemWithName:value:), v8[0], r85);
    r87 = DYMsg(r78, @selector(addObject:), r86);
    if ((0 + 1) < r79) goto label_0x3d1998;
    r88 = DYMsg(r53, @selector(countByEnumeratingWithState:objects:count:), &local_0x80, &local_0xc0, 16);
    if (r88) goto label_0x3d1994;
    r89 = DYMsg(r76, @selector(setQueryItems:), r78);
    r90 = DYMsg(r76, @selector(URL));
    r91 = DYMsg(r90, @selector(absoluteString));

label_0x3d1ab0: ;
    r92 = DYMsg(r91, @selector(length));
    if (!r92) goto label_0x3d1b2c;
    r93 = DYCallSDK(NSSelectorFromString, @"transferToURLString:");
    if (!DYCallSDK(NSClassFromString, @"AWERouter")) goto label_0x3d1ad4;
    r94 = DYCallSDK(objc_opt_respondsToSelector, DYCallSDK(NSClassFromString, @"AWERouter"), r93);
    if ((r94 & 1)) goto label_0x3d1ae8;

label_0x3d1ad4: ;
    r95 = DYCallSDK(NSSelectorFromString, @"openURLString:");
    if (((DYCallSDK(NSClassFromString, @"AWERouter") == 0) & 1)) goto label_0x3d1b2c;
    r96 = DYCallSDK(objc_opt_respondsToSelector, DYCallSDK(NSClassFromString, @"AWERouter"), r95);
    if (!(r96 & 1)) goto label_0x3d1b2c;
    r97 = DYMsg(DYCallSDK(NSClassFromString, @"AWERouter"), r95, r91);
    goto label_0x3d16dc;
    if (r95 != 1) goto label_0x3d1c10;
    r98 = DYCallSDK(objc_begin_catch, r50, r95, r91);
    r99 = DYCallSDK(objc_end_catch, r98, r95, r91);
    g_data_0x88bf09 = 0;
    r100 = DYMsg(self, @selector(boundIsLive));
    if (((r1 == 0) ? DYVal(0 ) : DYVal(r100)) != 1) goto label_0x3d1bf0;
    r101 = hook_or_fn_0x3cd778(r1, @"viewModel", r91);
    r102 = DYCallSDK(NSSelectorFromString, @"onNewLiveMarkViewClicked", @"viewModel", r91);
    if (!r101) goto label_0x3d1bbc;
    r103 = DYCallSDK(objc_opt_respondsToSelector, r101, r102, r91);
    if (!(r103 & 1)) goto label_0x3d1bbc;
    r104 = DYMsg(r101, r102, r91);
    goto label_0x3d1bd4;
    if (r102 != 1) goto label_0x3d1c10;
    r105 = DYCallSDK(objc_begin_catch, r104, r102, r91);
    r106 = DYCallSDK(objc_end_catch, r105, r102, r91);

label_0x3d1bbc: ;
    r107 = DYCallSDK(objc_opt_respondsToSelector, r1, r102);
    if (!(r107 & 1)) goto label_0x3d1bec;
    r108 = DYMsg(r1, r102, v2);
    goto label_0x3d1bf8;
    if (r102 != 1) goto label_0x3d1c10;
    r109 = DYCallSDK(objc_begin_catch, r101, r102);
    r110 = DYCallSDK(objc_end_catch, r109, r102);

label_0x3d1bf0: ;
    r111 = DYMsg(self, @selector(tapName));
    if (stack_chk_guard != v8) goto label_0x3d1c0c;
    return;

label_0x3d1c0c: ;

label_0x3d1c10: ;
    r112 = __Unwind_Resume();

label_0x3d1454: ;
label_0x3d1514: ;
label_0x3d151c: ;
label_0x3d1658: ;
label_0x3d165c: ;
label_0x3d16dc: ;
label_0x3d177c: ;
label_0x3d1798: ;
label_0x3d18f4: ;
label_0x3d191c: ;
label_0x3d1998: ;
label_0x3d1a50: ;
label_0x3d1a6c: ;
label_0x3d1ae8: ;
label_0x3d1b2c: ;
label_0x3d1b48: ;
label_0x3d1b58: ;
label_0x3d1bd4: ;
label_0x3d1bec: ;
label_0x3d1bf8: ;
    return;
}

// [0x3d1c14..0x3d1ef8]
- (void)tapName {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12, r13, r14, r15, r16;
    DYVal r17, r18, r19, r20, r21, r22, r23, r24, r25, r26, r27, r28, r29, r30, r31, r32;
    DYVal r33, r34, r35, r36, r37, r38, r39, r40, r41, r42, r43, r44, r45, r46, r47, r48;
    DYVal v30;
    r1 = DYMsg(self, @selector(boundAuthorID));
    r2 = DYMsg(r1, @selector(length));
    if (!r2) goto label_0x3d1c70;
    r3 = hook_or_fn_0x3d3e04(r1, v30);
    r4 = DYMsg(self, @selector(boundAuthorID));
    r5 = DYMsg(r3, @selector(removeObjectForKey:), r4);

label_0x3d1c70: ;
    r6 = DYMsg(self, @selector(nativeAuthorElement));
    r7 = DYCallSDK(NSSelectorFromString, @"onAuthorLabelClicked:");
    if (!r6) goto label_0x3d1d28;
    r8 = hook_or_fn_0x3cd778(r6, @"viewModel");
    if (!r8) goto label_0x3d1ce8;
    r9 = DYCallSDK(objc_opt_respondsToSelector, r8, r7);
    if (!(r9 & 1)) goto label_0x3d1ce8;
    r10 = DYMsg(self, @selector(nativeAuthorButton));
    r11 = DYMsg(r8, r7, r10);
    goto label_0x3d1d0c;
    if (r7 != 1) goto label_0x3d1ef4;
    r12 = DYCallSDK(objc_begin_catch, r11, r7, r10);
    r13 = DYCallSDK(objc_end_catch, r12, r7, r10);
    r14 = DYCallSDK(objc_opt_respondsToSelector, r6, r7, r10);
    if (!(r14 & 1)) goto label_0x3d1d24;
    r15 = DYMsg(self, @selector(nativeAuthorButton));
    r16 = DYMsg(r6, r7, r15);
    goto label_0x3d1ee4;
    if (r7 != 1) goto label_0x3d1ef4;
    r17 = DYCallSDK(objc_begin_catch, r15, r7, r15);
    r18 = DYCallSDK(objc_end_catch, r17, r7, r15);

label_0x3d1d28: ;
    r19 = DYMsg(self, @selector(nativeAuthorButton));
    if (!r19) goto label_0x3d1d60;
    r20 = DYMsg(self, @selector(nativeAuthorButton));
    r21 = hook_or_fn_0x3d3e80(r20);
    if ((r21 & 1)) goto label_0x3d1ee8;
    r22 = DYMsg(self, @selector(boundHasStory));
    if ((r22 & 1)) goto label_0x3d1dcc;
    r23 = DYMsg(self, @selector(boundIsLive));
    if ((r23 & 1)) goto label_0x3d1dcc;
    r24 = DYMsg(self, @selector(nativeAvatarElement));
    r25 = DYCallSDK(NSSelectorFromString, @"onUserAvatarViewClicked:");
    if (!r24) goto label_0x3d1dc8;
    r26 = DYCallSDK(objc_opt_respondsToSelector, r24, r25);
    if (!(r26 & 1)) goto label_0x3d1dc8;
    r27 = DYMsg(self, @selector(nativeAvatarTarget));
    r28 = DYMsg(r24, r25, r27);
    goto label_0x3d1d0c;
    if (r25 != 1) goto label_0x3d1ef4;
    r29 = DYCallSDK(objc_begin_catch, r28, r25, r27);
    r30 = DYCallSDK(objc_end_catch, r29, r25, r27);

label_0x3d1dcc: ;
    r31 = DYMsg(self, @selector(boundAuthorID));
    r32 = DYMsg(r31, @selector(length));
    if (!r32) goto label_0x3d1ecc;
    r33 = DYCallSDK(NSSelectorFromString, @"transferToURLString:");
    if (!DYCallSDK(NSClassFromString, @"AWERouter")) goto label_0x3d1e00;
    r34 = DYCallSDK(objc_opt_respondsToSelector, DYCallSDK(NSClassFromString, @"AWERouter"), r33);
    if ((r34 & 1)) goto label_0x3d1e0c;
    r35 = DYCallSDK(NSSelectorFromString, @"openURLString:", r33);
    if (!DYCallSDK(NSClassFromString, @"AWERouter")) goto label_0x3d1ecc;
    r36 = DYCallSDK(objc_opt_respondsToSelector, DYCallSDK(NSClassFromString, @"AWERouter"), r35);
    if (!(r36 & 1)) goto label_0x3d1ecc;
    r37 = DYMsg(self, @selector(boundAuthorSecUID));
    r38 = DYMsg(r37, @selector(length));
    r39 = DYMsg(self, @selector(boundAuthorID));
    if (!r38) goto label_0x3d1e84;
    r40 = DYMsg(self, @selector(boundAuthorSecUID));
    r41 = DYMsg(objc_getClass("NSString"), @selector(stringWithFormat:), @"snssdk1128://user/profile/%@?sec_uid=%@");
    goto label_0x3d1ea4;

label_0x3d1e84: ;
    r42 = DYMsg(r41, @selector(stringWithFormat:), @"snssdk1128://user/profile/%@");
    r43 = DYMsg(DYCallSDK(NSClassFromString, @"AWERouter"), r35, r42);
    goto label_0x3d1ee4;
    if (r35 != 1) goto label_0x3d1ef4;
    r44 = DYCallSDK(objc_begin_catch, r43, r35, r42);
    r45 = DYCallSDK(objc_end_catch, r44, r35, r42);

label_0x3d1ecc: ;
    r46 = DYMsg(self, @selector(nativeAvatarTarget));
    r47 = hook_or_fn_0x3d3e80(r46);

label_0x3d1ee8: ;
    return;

label_0x3d1ef4: ;
    r48 = __Unwind_Resume();

label_0x3d1ce8: ;
label_0x3d1d0c: ;
label_0x3d1d24: ;
label_0x3d1d60: ;
label_0x3d1dc8: ;
label_0x3d1e00: ;
label_0x3d1e0c: ;
label_0x3d1ea4: ;
label_0x3d1ee4: ;
    return;
}

// [0x3d1ef8..0x3d1f78] // Keys: DYInsConfirmFollow
- (void)tapFollow {
    DYVal r1, r2, r3;
    DYVal local_0x0;
    DYVal v29;
    r1 = DYMsg(self, @selector(showingFollowedFeedback));
    *(v29 - 0x18) = /* weak */ self;
    r2 = hook_or_fn_0x45e8d4(@"DYInsConfirmFollow", ((r1 != 0) ? DYVal(@"确认取消关注？" ) : DYVal(@"确认关注该作者？")), &local_0x0);
    return;
    r3 = __Unwind_Resume((v29 - 0x18), ((r1 != 0) ? DYVal(@"确认取消关注？" ) : DYVal(@"确认关注该作者？")), &local_0x0);
    return;
}

// [0x3d1f78..0x3d2538]
- (void)performFollowAction {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12, r13, r14, r15, r16;
    DYVal r17, r18, r19, r20, r21, r22, r23, r24, r25, r26, r27, r28, r29, r30, r31, r32;
    DYVal r33, r34, r35, r36, r37, r38, r39, r40, r41, r42, r43, r44, r45, r46, r47, r48;
    DYVal r49, r50, r51, r52, r53, r54, r55, r56, r57, r58, r59, r60, r61, r62, r63, r64;
    DYVal r65, r66, r67, r68, r69, r70, r71, r72, r73, r74, r75, r76, r77, r78, r79, r80;
    DYVal r81, r82, r83, r84, r85, r86, r87, r88, r89, r90, r91, r92, r93, r94, r95, r96;
    DYVal r97, r98, r99;
    DYVal local_0x38, local_0x8;
    DYVal v0, v3, v30, v4, w0, w1;
    double d0 = 0.0;
    r1 = DYMsg(self, @selector(nativeAvatarElement));
    r2 = DYMsg(self, @selector(nativeFollowTarget));
    r3 = DYMsg(self, @selector(boundAuthorID));
    r4 = DYMsg(self, @selector(showingFollowedFeedback));
    r5 = hook_or_fn_0x45c5d0(r4, v30);
    if (!r4) goto label_0x3d2040;
    if (!r5) goto label_0x3d1fe4;
    r6 = DYMsg(DYMsg(objc_getClass("UIImpactFeedbackGenerator"), @selector(alloc)), @selector(initWithStyle:), 0);
    r7 = DYMsg(r6, @selector(impactOccurred));

label_0x3d1fe4: ;
    r8 = DYMsg(self, @selector(followFeedbackGen));
    r9 = DYMsg(self, @selector(setFollowFeedbackGen:), (r8 + 1));
    r10 = DYMsg(self, @selector(setShowingFollowedFeedback:), 0);
    r11 = DYMsg(r3, @selector(length));
    if (!r11) goto label_0x3d201c;
    r12 = hook_or_fn_0x3d3e04(r11, 0);
    r13 = DYMsg(r12, @selector(removeObjectForKey:), r3);

label_0x3d201c: ;
    r14 = DYCallSDK(NSSelectorFromString, @"onUnFollowViewClicked:");
    if (!r1) goto label_0x3d2078;
    r15 = DYCallSDK(objc_opt_respondsToSelector, r1, r14);
    if (!(r15 & 1)) goto label_0x3d232c;
    r16 = DYMsg(r1, r14, r2);
    goto label_0x3d2388;

label_0x3d2040: ;
    if (!w0) goto label_0x3d2054;
    r17 = DYMsg(DYMsg(objc_getClass("UIImpactFeedbackGenerator"), @selector(alloc)), @selector(initWithStyle:), 0);
    r18 = DYMsg(r17, @selector(impactOccurred));

label_0x3d2054: ;
    r19 = DYCallSDK(NSSelectorFromString, @"onFollowViewClicked:");
    if (!r1) goto label_0x3d2084;
    r20 = DYCallSDK(objc_opt_respondsToSelector, r1, r19);
    if (!(r20 & 1)) goto label_0x3d20a0;
    r21 = DYMsg(r1, r19, r2);
    goto label_0x3d20fc;

label_0x3d2078: ;
    if (!(0 & 1)) goto label_0x3d237c;
    goto label_0x3d2388;

label_0x3d2084: ;
    if (!(0 & 1)) goto label_0x3d20f0;
    goto label_0x3d20fc;
    if (w1 != 1) goto label_0x3d2534;
    r22 = DYCallSDK(objc_begin_catch);
    r23 = DYCallSDK(objc_end_catch, r22);
    r24 = hook_or_fn_0x3cd778(r1, @"viewModel");
    if (!r24) goto label_0x3d20e4;
    r25 = DYCallSDK(objc_opt_respondsToSelector, r24, 0);
    if (!(r25 & 1)) goto label_0x3d20e4;
    r26 = DYMsg(r24, 0, r2);
    goto label_0x3d20e8;
    if (0 != 1) goto label_0x3d2534;
    r27 = DYCallSDK(objc_begin_catch, r26, 0, r2);
    r28 = DYCallSDK(objc_end_catch, r27, 0, r2);

label_0x3d20e4: ;
    if ((0 & 1)) goto label_0x3d20fc;

label_0x3d20f0: ;
    if (!r2) goto label_0x3d20fc;
    r29 = hook_or_fn_0x3d3e80(r2);
    r30 = DYMsg(self, @selector(setShowingFollowedFeedback:), 1);
    r31 = DYMsg(r3, @selector(length));
    if (!r31) goto label_0x3d214c;
    r32 = DYCallSDK(CACurrentMediaTime, r31, 1);
    r33 = DYMsg(objc_getClass("NSNumber"), @selector(numberWithDouble:), (d0 + 4));
    r34 = hook_or_fn_0x3d3e04(r33, 1);
    r35 = DYMsg(r34, @selector(setObject:forKeyedSubscript:), r33, r3);

label_0x3d214c: ;
    r36 = DYMsg(self, @selector(followFeedbackGen));
    r37 = DYMsg(self, @selector(setFollowFeedbackGen:), (r36 + 1));
    r38 = DYMsg(self, @selector(followPill));
    r39 = DYMsg(r38, @selector(setUserInteractionEnabled:), 1);
    r40 = DYMsg(self, @selector(followPill));
    r41 = DYMsg(r40, @selector(setHidden:), 0);
    r42 = DYMsg(self, @selector(followPill));
    r43 = DYMsg(r42, @selector(setAlpha:), 1);
    r44 = DYMsg(self, @selector(followPill));
    r45 = DYMsg(r44, @selector(setTitle:forState:), @"已关注", 0);
    r46 = DYMsg(self, @selector(followPill));
    r47 = DYMsg(objc_getClass("UIColor"), @selector(colorWithWhite:alpha:), @"已关注", 0);
    r48 = DYMsg(r46, @selector(setTitleColor:forState:), r47, 0);
    r49 = DYMsg(objc_getClass("UIColor"), @selector(colorWithWhite:alpha:), r47, 0);
    r50 = DYMsg(r49, @selector(CGColor));
    r51 = DYMsg(self, @selector(followPill));
    r52 = DYMsg(r51, @selector(layer));
    r53 = DYMsg(r52, @selector(setBorderColor:), r50);
    r54 = DYMsg(objc_getClass("UIColor"), @selector(colorWithWhite:alpha:), r50, 0);
    r55 = DYMsg(self, @selector(followPill));
    r56 = DYMsg(r55, @selector(setBackgroundColor:), r54);
    r57 = DYMsg(self, @selector(lastMaxWidth));
    if (1 <= 100) goto label_0x3d22c4;
    r58 = DYMsg(self, @selector(lastMaxWidth));
    goto label_0x3d22cc;

label_0x3d22c4: ;
    r59 = DYMsg(v0, @selector(bounds));
    r60 = DYCallSDK(CGRectGetWidth, r59);

label_0x3d22cc: ;
    r61 = DYMsg(self, @selector(relayoutNameAndFollowWithShowFollow:followWidth:maxWidth:), 1, v3, v4);
    *&local_0x38 = /* weak */ self;
    r62 = DYCallSDK(dispatch_time, 0, 0x14dc9380, 1);
    r63 = DYCallSDK(dispatch_after, r62, dispatch_main_q, &local_0x8);
    goto label_0x3d2520;
    if (dispatch_main_q != 1) goto label_0x3d2534;
    r64 = DYCallSDK(objc_begin_catch, &local_0x38, dispatch_main_q, &local_0x8);
    r65 = DYCallSDK(objc_end_catch, r64, dispatch_main_q, &local_0x8);
    r66 = hook_or_fn_0x3cd778(r1, @"viewModel", &local_0x8);
    if (!r66) goto label_0x3d2370;
    r67 = DYCallSDK(objc_opt_respondsToSelector, r66, (r36 + 1), &local_0x8);
    if (!(r67 & 1)) goto label_0x3d2370;
    r68 = DYMsg(r66, (r36 + 1), r2);
    goto label_0x3d2374;
    if ((r36 + 1) != 1) goto label_0x3d2534;
    r69 = DYCallSDK(objc_begin_catch, r68, (r36 + 1), r2);
    r70 = DYCallSDK(objc_end_catch, r69, (r36 + 1), r2);

label_0x3d2370: ;
    if ((0 & 1)) goto label_0x3d2388;

label_0x3d237c: ;
    if (!r2) goto label_0x3d2388;
    r71 = hook_or_fn_0x3d3e80(r2);

label_0x3d2388: ;
    r72 = DYMsg(r62, @selector(followPill));
    r73 = DYMsg(r72, @selector(layer));
    r74 = DYMsg(r73, @selector(removeAllAnimations));
    r75 = DYMsg(r62, @selector(followPill));
    r76 = DYMsg(r75, @selector(setHidden:), 0);
    r77 = DYMsg(r62, @selector(followPill));
    r78 = DYMsg(r77, @selector(setAlpha:), 1);
    r79 = DYMsg(r62, @selector(followPill));
    r80 = DYMsg(r79, @selector(setUserInteractionEnabled:), 1);
    r81 = DYMsg(r62, @selector(followPill));
    r82 = DYMsg(r81, @selector(setTitle:forState:), @"关注", 0);
    r83 = DYMsg(r62, @selector(followPill));
    r84 = DYMsg(objc_getClass("UIColor"), @selector(whiteColor));
    r85 = DYMsg(r83, @selector(setTitleColor:forState:), r84, 0);
    r86 = DYMsg(objc_getClass("UIColor"), @selector(colorWithWhite:alpha:), r84, 0);
    r87 = DYMsg(r86, @selector(CGColor));
    r88 = DYMsg(r62, @selector(followPill));
    r89 = DYMsg(r88, @selector(layer));
    r90 = DYMsg(r89, @selector(setBorderColor:), r87);
    r91 = DYMsg(objc_getClass("UIColor"), @selector(clearColor));
    r92 = DYMsg(r62, @selector(followPill));
    r93 = DYMsg(r92, @selector(setBackgroundColor:), r91);
    r94 = DYMsg(r62, @selector(lastMaxWidth));
    if (1 <= 100) goto label_0x3d2508;
    r95 = DYMsg(r62, @selector(lastMaxWidth));
    goto label_0x3d2510;

label_0x3d2508: ;
    r96 = DYMsg(v0, @selector(bounds));
    r97 = DYCallSDK(CGRectGetWidth, r96);

label_0x3d2510: ;
    r98 = DYMsg(r62, @selector(relayoutNameAndFollowWithShowFollow:followWidth:maxWidth:), 1, v3, v4);
    return;

label_0x3d2534: ;
    r99 = __Unwind_Resume();

label_0x3d20a0: ;
label_0x3d20e8: ;
label_0x3d20fc: ;
label_0x3d232c: ;
label_0x3d2374: ;
label_0x3d2520: ;
    return;
}

// [0x3d2538..0x3d2748]
- (id)hitTest:(CGPoint)hitTest withEvent:(id)withEvent {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12, r13, r14, r15, r16;
    DYVal r17, r18, r19, r20, r21, r22, r23;
    DYVal local_0x10, local_0x50, local_0x68;
    DYVal stack_chk_guard, v3, v8;
    double d0 = 0.0, d12 = 0.0;
    r1 = DYMsg(self, @selector(isHidden));
    if ((r1 & 1)) goto label_0x3d2718;
    r2 = DYMsg(self, @selector(alpha));
    if (hitTest <= 0.01) goto label_0x3d2718;
    r3 = DYMsg(self, @selector(isUserInteractionEnabled));
    if (!r3) goto label_0x3d2718;
    r4 = DYMsg(self, @selector(followPill));
    if (r4) goto label_0x3d25b8;
    r5 = DYMsg(objc_getClass("NSNull"), @selector(null));

label_0x3d25b8: ;
    r6 = DYMsg(self, @selector(avatarBtn));
    if (r6) goto label_0x3d25e8;
    r7 = DYMsg(objc_getClass("NSNull"), @selector(null));

label_0x3d25e8: ;
    r8 = DYMsg(self, @selector(nameBtn));
    if (r8) goto label_0x3d2618;
    r9 = DYMsg(objc_getClass("NSNull"), @selector(null));

label_0x3d2618: ;
    r10 = DYMsg(objc_getClass("NSArray"), @selector(arrayWithObjects:count:), &local_0x50, 3);
    if (r8) goto label_0x3d263c;
    if (r6) goto label_0x3d2648;
    if (r4) goto label_0x3d2654;
    r11 = DYMsg(r10, @selector(countByEnumeratingWithState:objects:count:), &local_0x10, &local_0x68, 16);
    if (!r11) goto label_0x3d26e4;

label_0x3d2670: ;
    if ((*DYVal(v8)) == @selector(iconOnlyMode)) goto label_0x3d2680;
    r12 = DYCallSDK(objc_enumerationMutation, r10);

label_0x3d2680: ;
    r13 = DYMsg(objc_getClass("UIView"), @selector(class));
    r14 = DYCallSDK(objc_opt_isKindOfClass, v8[0], r13);
    if (!(r14 & 1)) goto label_0x3d26cc;
    r15 = DYMsg(v8[0], @selector(isHidden));
    if ((r15 & 1)) goto label_0x3d26cc;
    r16 = DYMsg(v8[0], @selector(alpha));
    if (d0 <= d12) goto label_0x3d26cc;
    r17 = DYMsg(v8[0], @selector(isUserInteractionEnabled));
    if (!r17) goto label_0x3d26cc;
    r18 = DYMsg(v8[0], @selector(convertPoint:fromView:), self, v3);
    r19 = DYMsg(v8[0], @selector(bounds));
    r20 = DYCallSDK(CGRectInset, r19, r13, self);
    r21 = DYCallSDK(CGRectContainsPoint, r20, r13, self);
    if ((r21 & 1)) goto label_0x3d2738;
    if ((0 + 1) < r11) goto label_0x3d2674;
    r22 = DYMsg(r10, @selector(countByEnumeratingWithState:objects:count:), &local_0x10, &local_0x68, 16);
    if (r22) goto label_0x3d2670;
    r23 = DYMsgSuper(self, class_getSuperclass(objc_getClass("DIInsAuthorBarView")), @selector(hitTest:withEvent:), hitTest, &local_0x68);
    goto label_0x3d271c;

label_0x3d2718: ;
    if (stack_chk_guard != v8) goto label_0x3d2744;
    return 0;
    goto label_0x3d271c;

label_0x3d2744: ;

label_0x3d263c: ;
label_0x3d2648: ;
label_0x3d2654: ;
label_0x3d2674: ;
label_0x3d26cc: ;
label_0x3d26e4: ;
label_0x3d271c: ;
label_0x3d2738: ;
    return (id)DYVal();
}

// [0x3d2748..0x3d2944]
- (BOOL)pointInside:(CGPoint)pointInside withEvent:(id)withEvent {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12, r13, r14, r15, r16;
    DYVal r17, r18, r19, r20;
    DYVal local_0x0, local_0x50, local_0x68;
    DYVal stack_chk_guard, v3, v8;
    double d0 = 0.0, d12 = 0.0;
    r1 = DYMsgSuper(self, class_getSuperclass(objc_getClass("DIInsAuthorBarView")), @selector(pointInside:withEvent:), pointInside, withEvent);
    if (!(r1 & 1)) goto label_0x3d2794;
    goto label_0x3d2910;
    r2 = DYMsg(1, @selector(followPill));
    if (r2) goto label_0x3d27c8;
    r3 = DYMsg(objc_getClass("NSNull"), @selector(null));

label_0x3d27c8: ;
    r4 = DYMsg(1, @selector(avatarBtn));
    if (r4) goto label_0x3d27f8;
    r5 = DYMsg(objc_getClass("NSNull"), @selector(null));

label_0x3d27f8: ;
    r6 = DYMsg(1, @selector(nameBtn));
    if (r6) goto label_0x3d2828;
    r7 = DYMsg(objc_getClass("NSNull"), @selector(null));

label_0x3d2828: ;
    r8 = DYMsg(objc_getClass("NSArray"), @selector(arrayWithObjects:count:), &local_0x50, 3);
    if (r6) goto label_0x3d284c;
    if (r4) goto label_0x3d2858;
    if (r2) goto label_0x3d2864;
    r9 = DYMsg(r8, @selector(countByEnumeratingWithState:objects:count:), &local_0x0, &local_0x68, 16);
    if (!r9) goto label_0x3d2900;

label_0x3d2884: ;
    if ((*DYVal(v8)) == @selector(iconOnlyMode)) goto label_0x3d2894;
    r10 = DYCallSDK(objc_enumerationMutation, r8);
    r11 = DYMsg(objc_getClass("UIView"), @selector(class));
    r12 = DYCallSDK(objc_opt_isKindOfClass, (*DYVal(v8))[0], r11);
    if (!(r12 & 1)) goto label_0x3d28e8;
    r13 = DYMsg((*DYVal(v8))[0], @selector(isHidden));
    if ((r13 & 1)) goto label_0x3d28e8;
    r14 = DYMsg((*DYVal(v8))[0], @selector(alpha));
    if (d0 <= d12) goto label_0x3d28e8;
    r15 = DYMsg((*DYVal(v8))[0], @selector(isUserInteractionEnabled));
    if (!r15) goto label_0x3d28e8;
    r16 = DYMsg((*DYVal(v8))[0], @selector(convertPoint:fromView:), 1, v3);
    r17 = DYMsg((*DYVal(v8))[0], @selector(bounds));
    r18 = DYCallSDK(CGRectInset, r17, r11, 1);
    r19 = DYCallSDK(CGRectContainsPoint, r18, r11, 1);
    if ((r19 & 1)) goto label_0x3d2908;
    if ((0 + 1) < r9) goto label_0x3d2888;
    r20 = DYMsg(r8, @selector(countByEnumeratingWithState:objects:count:), &local_0x0, &local_0x68, 16);
    if (r20) goto label_0x3d2884;

label_0x3d2900: ;
    goto label_0x3d290c;

label_0x3d2908: ;

label_0x3d2910: ;
    if (stack_chk_guard != v8) goto label_0x3d2940;
    return 1;

label_0x3d2940: ;

label_0x3d2794: ;
label_0x3d284c: ;
label_0x3d2858: ;
label_0x3d2864: ;
label_0x3d2888: ;
label_0x3d2894: ;
label_0x3d28e8: ;
label_0x3d290c: ;
    return (BOOL)DYVal();
}

// [0x3d2944..0x3d3494]
- (void)relayoutNameAndFollowWithShowFollow:(BOOL)showFollow followWidth:(double)followWidth maxWidth:(double)maxWidth {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12, r13, r14, r15, r16;
    DYVal r17, r18, r19, r20, r21, r23, r24, r25, r26, r27, r28, r29, r30, r31, r32, r33;
    DYVal r34, r35, r36, r37, r38, r39, r40, r41, r42, r43, r44, r45, r46, r47, r48, r49;
    DYVal r50, r51, r52, r53, r54, r55, r56, r57, r58, r59, r60, r61, r62, r63, r64, r65;
    DYVal r66, r67, r68, r69, r70, r71, r72, r73, r74, r75, r76, r77, r78, r79, r80, r81;
    DYVal r82, r83, r84, r85, r86, r87, r88, r89, r90, r91, r92, r93, r94, r95, r96, r97;
    DYVal r98, r99, r100, r101, r102, r103, r104, r105, r106, r107, r108, r109, r110, r111, r112, r113;
    DYVal r114, r115, r116, r117, r118, r119, r120, r121, r122, r123, r124, r125, r126, r127, r128, r129;
    DYVal r130, r131, r132, r133, r134, r135, r136, r137, r138, r139, r140, r141, r142, r143, r144, r145;
    DYVal r146, r147, r148, r149, r150, r151, r152, r153, r154, r155, r156, r157, r158, r159, r160, r161;
    DYVal r162;
    DYVal local_0x100, local_0x108, local_0x148, local_0x150, local_0x158, local_0x190, local_0x58, local_0x60, local_0x68, local_0xa8, local_0xb0, local_0xb8;
    DYVal local_0xf8;
    double ftmp22 = 0.0;
    DYVal v0, v2, v29, v3, v30;
    double d0 = 0.0, d1 = 0.0, d10 = 0.0, d11 = 0.0, d12 = 0.0, d2 = 0.0, d3 = 0.0, d8 = 0.0, d9 = 0.0;
    r1 = DYMsg(self, @selector(ringMode));
    if (!r1) goto label_0x3d2990;
    r2 = hook_or_fn_0x45ee4c(r1, v30, showFollow, followWidth);
    goto label_0x3d2998;

label_0x3d2990: ;

label_0x3d2998: ;
    r3 = hook_or_fn_0x45d250();
    if (!r3) goto label_0x3d29b8;
    r4 = hook_or_fn_0x45d294(r3);
    if (!r4) goto label_0x3d3118;

label_0x3d29b8: ;

label_0x3d29bc: ;
    r5 = hook_or_fn_0x45cce4();
    if (!r5) goto label_0x3d29e4;
    r6 = DYMsg(self, @selector(riskNoticeText));
    r7 = DYMsg(r6, @selector(length));
    goto label_0x3d29e8;

label_0x3d29e4: ;

label_0x3d29e8: ;
    r8 = DYMsg(self, @selector(noticeLabel));
    r9 = DYMsg(r8, @selector(setHidden:), r6);
    if ((r6 & 1)) goto label_0x3d2a34;
    r10 = DYMsg(self, @selector(riskNoticeText));
    r11 = DYMsg(self, @selector(noticeLabel));
    r12 = DYMsg(r11, @selector(setText:), r10);

label_0x3d2a34: ;
    r13 = DYMsg(self, @selector(nameBtn));
    r14 = DYMsg(r13, @selector(titleLabel));
    r15 = DYMsg(r14, @selector(sizeThatFits:), v2);
    if (!0) goto label_0x3d2c30;
    r16 = DYMsg(objc_getClass("UIFont"), @selector(systemFontOfSize:weight:), v2, v3);
    r17 = DYMsg(self, @selector(publishDateText));
    r18 = DYMsg(self, @selector(dateLabel));
    r19 = DYMsg(r18, @selector(textColor));
    r20 = hook_or_fn_0x45e488(r17, r16, r19);
    r21 = DYMsg(r20, @selector(size));
    if ((11.5 + 4) <= ((((((d9 - d8) + -8) - d11) - d8) - d12) + -8)) goto label_0x3d2b80;
    ftmp22 = ((((d9 - d8) + -8) - d11) - ((((((d9 - d8) + -8) - d10) - d12) + -8) - (11.5 + 4)));

label_0x3d2b80: ;
    r23 = DYMsg(self, @selector(dateLabel));
    r24 = DYMsg(r23, @selector(setFont:), r16);
    r25 = DYMsg(self, @selector(dateLabel));
    r26 = DYMsg(r25, @selector(setAttributedText:), r20);
    r27 = DYMsg(self, @selector(dateLabel));
    r28 = DYMsg(r27, @selector(setLineBreakMode:), 4);
    r29 = DYMsg(self, @selector(dateLabel));
    r30 = DYMsg(r29, @selector(setAdjustsFontSizeToFitWidth:), 0);
    r31 = DYMsg(self, @selector(dateLabel));
    r32 = DYMsg(r31, @selector(setMinimumScaleFactor:), 0);
    goto label_0x3d2c38;

label_0x3d2c30: ;
    r33 = DYMsg(self, @selector(avatarBtn));
    r34 = DYMsg(r33, @selector(setTransform:), (v29 - 0xd0));
    r35 = DYMsg(self, @selector(nameBtn));
    r36 = DYMsg(r35, @selector(setTransform:), (v29 - 0xd0));
    r37 = DYMsg(self, @selector(followPill));
    r38 = DYMsg(r37, @selector(setTransform:), (v29 - 0xd0));
    r39 = DYMsg(self, @selector(dateLabel));
    r40 = DYMsg(r39, @selector(setTransform:), (v29 - 0xd0));
    r41 = DYMsg(self, @selector(noticeLabel));
    r42 = DYMsg(r41, @selector(setTransform:), (v29 - 0xd0));
    r43 = DYMsg(self, @selector(avatarBtn));
    if (!(0 & 1)) goto label_0x3d2f2c;
    r44 = DYMsg(r43, @selector(setFrame:), CGRectMake(0.0, -3.8, 43.6, d3));
    r45 = DYMsg(self, @selector(avatarView));
    r46 = DYMsg(r45, @selector(setFrame:), CGRectMake(3.8, -3.8, 36, d3));
    r47 = DYMsg(objc_getClass("CATransaction"), @selector(begin));
    r48 = DYMsg(objc_getClass("CATransaction"), @selector(setDisableActions:), 1);
    r49 = DYMsg(self, @selector(avatarBtn));
    r50 = DYMsg(r49, @selector(bounds));
    r51 = DYMsg(self, @selector(ringGradientLayer));
    r52 = DYMsg(r51, @selector(setFrame:), CGRectMake(3.8, -3.8, 36, d3));
    r53 = DYMsg(self, @selector(avatarBtn));
    r54 = DYMsg(r53, @selector(bounds));
    r55 = DYMsg(self, @selector(ringMaskLayer));
    r56 = DYMsg(r55, @selector(setFrame:), CGRectMake(3.8, -3.8, 36, d3));
    r57 = DYMsg(self, @selector(avatarBtn));
    r58 = DYMsg(r57, @selector(bounds));
    r59 = DYCallSDK(CGRectInset, r58, 1);
    r60 = DYMsg(objc_getClass("UIBezierPath"), @selector(bezierPathWithOvalInRect:), 1);
    r61 = DYMsg(r60, @selector(CGPath));
    r62 = DYMsg(self, @selector(ringMaskLayer));
    r63 = DYMsg(r62, @selector(setPath:), r61);
    r64 = DYMsg(objc_getClass("CATransaction"), @selector(commit));
    r65 = DYMsg(self, @selector(avatarBtn));
    r66 = DYMsg(r65, @selector(bounds));
    r67 = DYMsg(self, @selector(livePulseRing));
    r68 = DYMsg(r67, @selector(setFrame:), CGRectMake(3.8, -3.8, 36, d3));
    r69 = DYMsg(self, @selector(livePulseRing));
    r70 = DYMsg(r69, @selector(layer));
    r71 = DYMsg(r70, @selector(setCornerRadius:), 21.8);
    r72 = DYMsg(self, @selector(liveBadgeView));
    r73 = DYMsg(r72, @selector(setFrame:), CGRectMake(7.8, 33.6, 28, 12));
    r74 = DYMsg(self, @selector(liveBadgeView));
    r75 = DYMsg(r74, @selector(bounds));
    r76 = DYMsg(self, @selector(liveBadgeGrad));
    r77 = DYMsg(r76, @selector(setFrame:), CGRectMake(7.8, 33.6, 28, 12));
    r78 = DYMsg(self, @selector(liveBadgeView));
    r79 = DYMsg(r78, @selector(bounds));
    r80 = DYMsg(self, @selector(liveBadgeLabel));
    goto label_0x3d2f68;

label_0x3d2f2c: ;
    r81 = DYMsg(r76, @selector(setFrame:), CGRectMake(0.0, 0.0, 36, d3));
    r82 = DYMsg(self, @selector(avatarBtn));
    r83 = DYMsg(r82, @selector(bounds));
    r84 = DYMsg(self, @selector(avatarView));

label_0x3d2f68: ;
    r85 = DYMsg(v0, @selector(setFrame:), CGRectMake(d0, d1, d2, d3));
    r86 = DYMsg(self, @selector(nameBtn));
    if (!0) goto label_0x3d3054;
    r87 = DYMsg(r86, @selector(setFrame:), CGRectMake(8, -2, d2, 19));
    r88 = DYMsg(self, @selector(followPill));
    r89 = DYMsg(r88, @selector(setHidden:), v2);
    if (!showFollow) goto label_0x3d3018;
    r90 = DYMsg(self, @selector(nameBtn));
    r91 = DYMsg(r90, @selector(frame));
    r92 = DYCallSDK(CGRectGetMaxX, r91);
    r93 = DYMsg(self, @selector(followPill));
    r94 = DYMsg(r93, @selector(setFrame:), CGRectMake(8, -3, d2, 21));

label_0x3d3018: ;
    r95 = DYMsg(self, @selector(dateLabel));
    r96 = DYMsg(r95, @selector(setHidden:), r90);
    if ((r90 & 1)) goto label_0x3d3178;
    if (!(showFollow & 1)) goto label_0x3d3138;
    r97 = DYMsg(self, @selector(followPill));
    goto label_0x3d3144;

label_0x3d3054: ;
    r98 = DYMsg(r90, @selector(setFrame:), CGRectMake(d0, 9.5, d2, 17));
    r99 = DYMsg(self, @selector(followPill));
    r100 = DYMsg(r99, @selector(setHidden:), v2);
    if (!showFollow) goto label_0x3d30d4;
    r101 = DYMsg(self, @selector(nameBtn));
    r102 = DYMsg(r101, @selector(frame));
    r103 = DYCallSDK(CGRectGetMaxX, r102);
    r104 = DYMsg(self, @selector(followPill));
    r105 = DYMsg(r104, @selector(setFrame:), CGRectMake(d0, 5.65, d2, 24.7));

label_0x3d30d4: ;
    r106 = DYMsg(self, @selector(dateLabel));
    r107 = DYMsg(r106, @selector(setHidden:), r101);
    if ((r101 & 1)) goto label_0x3d31f8;
    if (!(showFollow & 1)) goto label_0x3d31ac;
    r108 = DYMsg(self, @selector(followPill));
    goto label_0x3d31c0;

label_0x3d3118: ;
    r109 = DYMsg(self, @selector(publishDateText));
    r110 = DYMsg(r109, @selector(length));
    goto label_0x3d29bc;

label_0x3d3138: ;
    r111 = DYMsg(v0, @selector(nameBtn));
    r112 = DYMsg(r111, @selector(frame));
    r113 = DYCallSDK(CGRectGetMaxX, r112);
    r114 = DYMsg(self, @selector(dateLabel));
    r115 = DYMsg(r114, @selector(setFrame:), CGRectMake(d0, -0.5, d2, 16));

label_0x3d3178: ;
    r116 = DYMsg(self, @selector(noticeLabel));
    goto label_0x3d31f0;

label_0x3d31ac: ;
    r117 = DYMsg(v0, @selector(nameBtn));
    r118 = DYMsg(r117, @selector(frame));
    r119 = DYCallSDK(CGRectGetMaxX, r118);
    r120 = DYMsg(self, @selector(dateLabel));

label_0x3d31f0: ;
    r121 = DYMsg(v0, @selector(setFrame:), CGRectMake(d0, d1, d2, d3));

label_0x3d31f8: ;
    r122 = hook_or_fn_0x45073c(@"avatar", (v29 - 0xd8), (v29 - 0xe0), (v29 - 0xe8));
    r123 = DYCallSDK(CGAffineTransformMakeScale, r122, (v29 - 0xd8), (v29 - 0xe0), (v29 - 0xe8));
    r124 = DYCallSDK(CGAffineTransformMakeTranslation, r123, (v29 - 0xd8), (v29 - 0xe0), (v29 - 0xe8));
    r125 = DYCallSDK(CGAffineTransformConcat, (v29 - 0xd0), &local_0x190, (v29 - 0xe0), (v29 - 0xe8));
    r126 = DYMsg(self, @selector(avatarBtn));
    r127 = DYMsg(r126, @selector(setTransform:), (v29 - 0xd0));
    r128 = DYMsg(self, @selector(avatarBtn));
    r129 = DYMsg(r128, @selector(setAlpha:), d0);
    r130 = hook_or_fn_0x45073c(@"nickname", &local_0x158, &local_0x150, &local_0x148);
    r131 = DYCallSDK(CGAffineTransformMakeScale, r130, &local_0x158, &local_0x150, &local_0x148);
    r132 = DYCallSDK(CGAffineTransformMakeTranslation, r131, &local_0x158, &local_0x150, &local_0x148);
    r133 = DYCallSDK(CGAffineTransformConcat, (v29 - 0xd0), &local_0x190, &local_0x150, &local_0x148);
    r134 = DYMsg(self, @selector(nameBtn));
    r135 = DYMsg(r134, @selector(setTransform:), (v29 - 0xd0));
    r136 = DYMsg(self, @selector(nameBtn));
    r137 = DYMsg(r136, @selector(setAlpha:), d0);
    r138 = hook_or_fn_0x45073c(@"follow", &local_0x108, &local_0x100, &local_0xf8);
    r139 = DYCallSDK(CGAffineTransformMakeScale, r138, &local_0x108, &local_0x100, &local_0xf8);
    r140 = DYCallSDK(CGAffineTransformMakeTranslation, r139, &local_0x108, &local_0x100, &local_0xf8);
    r141 = DYCallSDK(CGAffineTransformConcat, (v29 - 0xd0), &local_0x190, &local_0x100, &local_0xf8);
    r142 = DYMsg(self, @selector(followPill));
    r143 = DYMsg(r142, @selector(setTransform:), (v29 - 0xd0));
    r144 = DYMsg(self, @selector(showingFollowedFeedback));
    if ((r144 & 1)) goto label_0x3d3384;
    r145 = DYMsg(self, @selector(followPill));
    r146 = DYMsg(r145, @selector(setAlpha:), d0);

label_0x3d3384: ;
    r147 = hook_or_fn_0x45073c(@"notice", &local_0xb8, &local_0xb0, &local_0xa8);
    r148 = DYCallSDK(CGAffineTransformMakeScale, r147, &local_0xb8, &local_0xb0, &local_0xa8);
    r149 = DYCallSDK(CGAffineTransformMakeTranslation, r148, &local_0xb8, &local_0xb0, &local_0xa8);
    r150 = DYCallSDK(CGAffineTransformConcat, (v29 - 0xd0), &local_0x190, &local_0xb0, &local_0xa8);
    r151 = DYMsg(self, @selector(noticeLabel));
    r152 = DYMsg(r151, @selector(setTransform:), (v29 - 0xd0));
    r153 = DYMsg(self, @selector(noticeLabel));
    r154 = DYMsg(r153, @selector(setAlpha:), d0);
    r155 = hook_or_fn_0x45073c(@"publishDate", &local_0x68, &local_0x60, &local_0x58);
    r156 = DYCallSDK(CGAffineTransformMakeScale, r155, &local_0x68, &local_0x60, &local_0x58);
    r157 = DYCallSDK(CGAffineTransformMakeTranslation, r156, &local_0x68, &local_0x60, &local_0x58);
    r158 = DYCallSDK(CGAffineTransformConcat, (v29 - 0xd0), &local_0x190, &local_0x60, &local_0x58);
    r159 = DYMsg(self, @selector(dateLabel));
    r160 = DYMsg(r159, @selector(setTransform:), (v29 - 0xd0));
    r161 = DYMsg(self, @selector(dateLabel));
    r162 = DYMsg(r161, @selector(setAlpha:), d0);
    return;

label_0x3d2c38: ;
label_0x3d3144: ;
label_0x3d31c0: ;
    return;
}

// [0x3d3494..0x3d3888]
- (void)layoutWithName:(id)name authorID:(id)authorID showFollow:(BOOL)showFollow maxWidth:(double)maxWidth {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12, r13, r14, r15, r16;
    DYVal r17, r18, r19, r20, r21, r22, r23, r24, r25, r26, r27, r28, r29, r30, r31, r32;
    DYVal r33, r34, r35, r36, r37, r38, r39, r40, r41, r42, r43, r44, r45, r46, r47, r48;
    DYVal r49, r50, r51, r52, r53;
    DYVal v0, v2, v3, v4;
    double d9 = 0.0;
    r1 = DYMsg(self, @selector(setLastMaxWidth:), name);
    r2 = DYMsg(((name == 0) ? DYVal(@"" ) : DYVal(name)), @selector(hasPrefix:), @"@");
    if (!r2) goto label_0x3d34f8;
    r3 = DYMsg(((name == 0) ? DYVal(@"" ) : DYVal(name)), @selector(length));
    if (r3 < 2) goto label_0x3d34f8;
    r4 = DYMsg(((name == 0) ? DYVal(@"" ) : DYVal(name)), @selector(substringFromIndex:), 1);

label_0x3d34f8: ;
    r5 = DYMsg(self, @selector(nameBtn));
    r6 = DYMsg(r5, @selector(setTitle:forState:), r4, 0);
    r7 = DYMsg(self, @selector(nameBtn));
    r8 = hook_or_fn_0x394ed4(r7, r4, 0);
    if (!r8) goto label_0x3d354c;
    goto label_0x3d3584;

label_0x3d354c: ;
    r9 = hook_or_fn_0x394ea0();
    if (!r9) goto label_0x3d356c;
    goto label_0x3d3584;

label_0x3d356c: ;
    r10 = DYMsg(DYVal(0)[0xbb0], @selector(whiteColor));

label_0x3d3584: ;
    r11 = DYMsg(r7, @selector(setTitleColor:forState:), r10, 0);
    if (!1) goto label_0x3d3594;

label_0x3d3594: ;
    if (r8) goto label_0x3d359c;
    r12 = DYMsg(authorID, @selector(length));
    if (!r12) goto label_0x3d35ec;
    r13 = DYMsg(self, @selector(boundAuthorID));
    r14 = DYMsg(r13, @selector(length));
    if (!r14) goto label_0x3d35f4;
    r15 = DYMsg(self, @selector(boundAuthorID));
    r16 = DYMsg(r15, @selector(isEqualToString:), authorID);
    if (!(r16 & 1)) goto label_0x3d3648;
    goto label_0x3d35f8;

label_0x3d35ec: ;
    goto label_0x3d35f8;

label_0x3d35f4: ;
    r17 = DYMsg(authorID, @selector(length));
    if (!r17) goto label_0x3d3634;
    r18 = DYMsg(self, @selector(boundAuthorID));
    r19 = DYMsg(r18, @selector(length));
    if (!0) goto label_0x3d3624;

label_0x3d3624: ;
    if (!r12) goto label_0x3d3640;
    if (((r19 == 0) & 1)) goto label_0x3d3650;
    goto label_0x3d36a8;

label_0x3d3634: ;
    if ((0 & 1)) goto label_0x3d3620;
    goto label_0x3d3624;

label_0x3d3640: ;
    if (0) goto label_0x3d3650;
    goto label_0x3d36a8;
    r20 = DYMsg(self, @selector(setBoundAuthorID:), authorID);
    r21 = DYMsg(self, @selector(setShowingFollowedFeedback:), 0);
    r22 = DYMsg(self, @selector(followFeedbackGen));
    r23 = DYMsg(self, @selector(setFollowFeedbackGen:), (r22 + 1));
    r24 = DYMsg(self, @selector(followPill));
    r25 = DYMsg(r24, @selector(setAlpha:), 1);
    r26 = DYMsg(self, @selector(followPill));
    r27 = DYMsg(r26, @selector(setUserInteractionEnabled:), 1);

label_0x3d36a8: ;
    r28 = DYMsg(self, @selector(showingFollowedFeedback));
    if (!r28) goto label_0x3d36c0;
    goto label_0x3d386c;
    r29 = DYMsg(authorID, @selector(length));
    if (!r29) goto label_0x3d370c;
    r30 = hook_or_fn_0x3d3e04(r29, 1);
    r31 = DYMsg(r30, @selector(objectForKeyedSubscript:), authorID);
    if (!r31) goto label_0x3d373c;
    r32 = DYCallSDK(CACurrentMediaTime, r30, authorID);
    r33 = DYMsg(r31, @selector(doubleValue));
    if (d9 <= 56) goto label_0x3d3720;
    goto label_0x3d3860;

label_0x3d370c: ;
    if (showFollow) goto label_0x3d3744;

label_0x3d3714: ;
    goto label_0x3d3864;

label_0x3d3720: ;
    r34 = hook_or_fn_0x3d3e04();
    r35 = DYMsg(r34, @selector(removeObjectForKey:), authorID);

label_0x3d373c: ;
    if (!(showFollow & 1)) goto label_0x3d3714;

label_0x3d3744: ;
    r36 = DYMsg(self, @selector(followPill));
    r37 = DYMsg(r36, @selector(setTitle:forState:), @"关注", 0);
    r38 = DYMsg(self, @selector(followPill));
    r39 = DYMsg(objc_getClass("UIColor"), @selector(whiteColor));
    r40 = DYMsg(r38, @selector(setTitleColor:forState:), r39, 0);
    r41 = DYMsg(objc_getClass("UIColor"), @selector(colorWithWhite:alpha:), r39, 0);
    r42 = DYMsg(r41, @selector(CGColor));
    r43 = DYMsg(self, @selector(followPill));
    r44 = DYMsg(r43, @selector(layer));
    r45 = DYMsg(r44, @selector(setBorderColor:), r42);
    r46 = DYMsg(objc_getClass("UIColor"), @selector(clearColor));
    r47 = DYMsg(self, @selector(followPill));
    r48 = DYMsg(r47, @selector(setBackgroundColor:), r46);
    r49 = DYMsg(self, @selector(followPill));
    r50 = DYMsg(r49, @selector(setAlpha:), 1);
    r51 = DYMsg(self, @selector(followPill));
    r52 = DYMsg(r51, @selector(setUserInteractionEnabled:), 1);

label_0x3d386c: ;
    r53 = DYMsg(v0, @selector(relayoutNameAndFollowWithShowFollow:followWidth:maxWidth:), v2, v3, v4);
    return;

label_0x3d359c: ;
label_0x3d35f8: ;
label_0x3d3620: ;
label_0x3d3648: ;
label_0x3d3650: ;
label_0x3d36c0: ;
label_0x3d3860: ;
label_0x3d3864: ;
    return;
}

// [0x3d3888..0x3d3894]
- (id)avatarBtn {
    return self->_avatarBtn;
}

// [0x3d3894..0x3d38c0]
- (void)setAvatarBtn:(id)avatarBtn {
    self->_avatarBtn = avatarBtn;
    return;
}

// [0x3d38c0..0x3d38cc]
- (id)avatarView {
    return self->_avatarView;
}

// [0x3d38cc..0x3d38f8]
- (void)setAvatarView:(id)avatarView {
    self->_avatarView = avatarView;
    return;
}

// [0x3d38f8..0x3d3904]
- (id)ringGradientLayer {
    return self->_ringGradientLayer;
}

// [0x3d3904..0x3d3930]
- (void)setRingGradientLayer:(id)ringGradientLayer {
    self->_ringGradientLayer = ringGradientLayer;
    return;
}

// [0x3d3930..0x3d393c]
- (id)ringMaskLayer {
    return self->_ringMaskLayer;
}

// [0x3d393c..0x3d3968]
- (void)setRingMaskLayer:(id)ringMaskLayer {
    self->_ringMaskLayer = ringMaskLayer;
    return;
}

// [0x3d3968..0x3d3974]
- (id)livePulseRing {
    return self->_livePulseRing;
}

// [0x3d3974..0x3d39a0]
- (void)setLivePulseRing:(id)livePulseRing {
    self->_livePulseRing = livePulseRing;
    return;
}

// [0x3d39a0..0x3d39ac]
- (id)liveBadgeView {
    return self->_liveBadgeView;
}

// [0x3d39ac..0x3d39d8]
- (void)setLiveBadgeView:(id)liveBadgeView {
    self->_liveBadgeView = liveBadgeView;
    return;
}

// [0x3d39d8..0x3d39e4]
- (id)liveBadgeGrad {
    return self->_liveBadgeGrad;
}

// [0x3d39e4..0x3d3a10]
- (void)setLiveBadgeGrad:(id)liveBadgeGrad {
    self->_liveBadgeGrad = liveBadgeGrad;
    return;
}

// [0x3d3a10..0x3d3a1c]
- (id)liveBadgeLabel {
    return self->_liveBadgeLabel;
}

// [0x3d3a1c..0x3d3a48]
- (void)setLiveBadgeLabel:(id)liveBadgeLabel {
    self->_liveBadgeLabel = liveBadgeLabel;
    return;
}

// [0x3d3a48..0x3d3a54]
- (NSInteger)ringMode {
    return self->_ringMode;
}

// [0x3d3a54..0x3d3a60]
- (void)setRingMode:(NSInteger)ringMode {
    self->_ringMode = ringMode;
    return;
}

// [0x3d3a60..0x3d3a7c]
- (id)nativeRingTarget {
    return self->_nativeRingTarget;
}

// [0x3d3a7c..0x3d3a8c]
- (void)setNativeRingTarget:(id)nativeRingTarget {
    self->_nativeRingTarget = nativeRingTarget;
    return;
}

// [0x3d3a8c..0x3d3a98]
- (id)nameBtn {
    return self->_nameBtn;
}

// [0x3d3a98..0x3d3ac4]
- (void)setNameBtn:(id)nameBtn {
    self->_nameBtn = nameBtn;
    return;
}

// [0x3d3ac4..0x3d3ad0]
- (id)followPill {
    return self->_followPill;
}

// [0x3d3ad0..0x3d3afc]
- (void)setFollowPill:(id)followPill {
    self->_followPill = followPill;
    return;
}

// [0x3d3afc..0x3d3b08]
- (id)dateLabel {
    return self->_dateLabel;
}

// [0x3d3b08..0x3d3b34]
- (void)setDateLabel:(id)dateLabel {
    self->_dateLabel = dateLabel;
    return;
}

// [0x3d3b34..0x3d3b40]
- (id)noticeLabel {
    return self->_noticeLabel;
}

// [0x3d3b40..0x3d3b6c]
- (void)setNoticeLabel:(id)noticeLabel {
    self->_noticeLabel = noticeLabel;
    return;
}

// [0x3d3b6c..0x3d3b78]
- (id)publishDateText {
    return self->_publishDateText;
}

// [0x3d3b78..0x3d3b84]
- (void)setPublishDateText:(id)publishDateText {
    self->_publishDateText = publishDateText;
    return;
}

// [0x3d3b84..0x3d3b90]
- (id)riskNoticeText {
    return self->_riskNoticeText;
}

// [0x3d3b90..0x3d3b9c]
- (void)setRiskNoticeText:(id)riskNoticeText {
    self->_riskNoticeText = riskNoticeText;
    return;
}

// [0x3d3b9c..0x3d3bb8]
- (id)nativeAvatarTarget {
    return self->_nativeAvatarTarget;
}

// [0x3d3bb8..0x3d3bc8]
- (void)setNativeAvatarTarget:(id)nativeAvatarTarget {
    self->_nativeAvatarTarget = nativeAvatarTarget;
    return;
}

// [0x3d3bc8..0x3d3be4]
- (id)nativeFollowTarget {
    return self->_nativeFollowTarget;
}

// [0x3d3be4..0x3d3bf4]
- (void)setNativeFollowTarget:(id)nativeFollowTarget {
    self->_nativeFollowTarget = nativeFollowTarget;
    return;
}

// [0x3d3bf4..0x3d3c10]
- (id)nativeAvatarElement {
    return self->_nativeAvatarElement;
}

// [0x3d3c10..0x3d3c20]
- (void)setNativeAvatarElement:(id)nativeAvatarElement {
    self->_nativeAvatarElement = nativeAvatarElement;
    return;
}

// [0x3d3c20..0x3d3c3c]
- (id)nativeAuthorElement {
    return self->_nativeAuthorElement;
}

// [0x3d3c3c..0x3d3c4c]
- (void)setNativeAuthorElement:(id)nativeAuthorElement {
    self->_nativeAuthorElement = nativeAuthorElement;
    return;
}

// [0x3d3c4c..0x3d3c68]
- (id)nativeAuthorButton {
    return self->_nativeAuthorButton;
}

// [0x3d3c68..0x3d3c78]
- (void)setNativeAuthorButton:(id)nativeAuthorButton {
    self->_nativeAuthorButton = nativeAuthorButton;
    return;
}

// [0x3d3c78..0x3d3c84]
- (id)boundAuthorID {
    return self->_boundAuthorID;
}

// [0x3d3c84..0x3d3c90]
- (void)setBoundAuthorID:(id)boundAuthorID {
    self->_boundAuthorID = boundAuthorID;
    return;
}

// [0x3d3c90..0x3d3c9c]
- (id)boundAuthorSecUID {
    return self->_boundAuthorSecUID;
}

// [0x3d3c9c..0x3d3ca8]
- (void)setBoundAuthorSecUID:(id)boundAuthorSecUID {
    self->_boundAuthorSecUID = boundAuthorSecUID;
    return;
}

// [0x3d3ca8..0x3d3cc4]
- (id)boundAuthorModel {
    return self->_boundAuthorModel;
}

// [0x3d3cc4..0x3d3cd4]
- (void)setBoundAuthorModel:(id)boundAuthorModel {
    self->_boundAuthorModel = boundAuthorModel;
    return;
}

// [0x3d3cd4..0x3d3ce0]
- (id)requestedAvatarURL {
    return self->_requestedAvatarURL;
}

// [0x3d3ce0..0x3d3cec]
- (void)setRequestedAvatarURL:(id)requestedAvatarURL {
    self->_requestedAvatarURL = requestedAvatarURL;
    return;
}

// [0x3d3cec..0x3d3cf8]
- (BOOL)boundHasStory {
    return self->_boundHasStory;
}

// [0x3d3cf8..0x3d3d04]
- (void)setBoundHasStory:(BOOL)boundHasStory {
    self->_boundHasStory = boundHasStory;
    return;
}

// [0x3d3d04..0x3d3d10]
- (BOOL)boundIsLive {
    return self->_boundIsLive;
}

// [0x3d3d10..0x3d3d1c]
- (void)setBoundIsLive:(BOOL)boundIsLive {
    self->_boundIsLive = boundIsLive;
    return;
}

// [0x3d3d1c..0x3d3d28]
- (BOOL)showingFollowedFeedback {
    return self->_showingFollowedFeedback;
}

// [0x3d3d28..0x3d3d34]
- (void)setShowingFollowedFeedback:(BOOL)showingFollowedFeedback {
    self->_showingFollowedFeedback = showingFollowedFeedback;
    return;
}

// [0x3d3d34..0x3d3d40]
- (NSUInteger)followFeedbackGen {
    return self->_followFeedbackGen;
}

// [0x3d3d40..0x3d3d4c]
- (void)setFollowFeedbackGen:(NSUInteger)followFeedbackGen {
    self->_followFeedbackGen = followFeedbackGen;
    return;
}

// [0x3d3d4c..0x3d3d58]
- (double)lastMaxWidth {
    return self->_lastMaxWidth;
}

// [0x3d3d58..0x3d3d64]
- (void)setLastMaxWidth:(double)lastMaxWidth {
    self->_lastMaxWidth = lastMaxWidth;
    return;
}


@end
