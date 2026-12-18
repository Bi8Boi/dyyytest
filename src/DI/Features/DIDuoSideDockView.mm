// ============================================================================
//  DIDuoSideDockView.mm
//  Subsystem : DI / Features
//  Hierarchy : DIDuoSideDockView : UIView <UIGestureRecognizerDelegate>
//  Layout    : Binary Class @ 0x888f68 | Instance Size: 328 bytes
//  Members   : 35 ivars, 39 properties, 99 methods, 6 helper/hook funcs
//  Pref Keys : DYInsCleanHideBottomTabBar, DYInsDYskinDockGlow, DYInsDockCustomIconsEnabled, DYInsDuoDockOrder, DYInsDuoExtraBtnPosition, DYInsDuoExtraSearchBtn, DYInsJokerProfileDidChangeNotification, DYInsXStyleHideDockFriends (+4 more)
//  Class Refs: AWEUserService, CAGradientLayer, CAShapeLayer, CMMotionManager, DAIJokerProfile, DAIVideoExtractor, NSArray, NSMutableArray (+29 more)
// ============================================================================

#import "DYinsHeaders.h"
#import "HostAppHeaders.h"

#pragma mark - Associated Static Helpers, Block Callbacks & Hook Replacements

// [0x4886a4..0x48898c] // Refs: DAIVideoExtractor, DIDuoSideDockView, UIApplication, UIWindowScene
DYVal hook_or_fn_0x4886a4(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12, r13, r14, r15, r16;
    DYVal r17, r18, r19, r20, r21, r22, r23, r24, r25, r26, r27, r28, r29, r30, r31, r32;
    DYVal local_0x10, local_0x50, local_0x90;
    DYVal stack_chk_guard, v0, v2, v29, v30, v8;
    double d0 = 0.0, d2 = 0.0, d8 = 0.0;
    r1 = hook_or_fn_0x45a55c(v30, arg1, arg2, arg3);
    if (!(r1 & 1)) goto label_0x488710;
    if (!(*DYVal(0x890ec8))) goto label_0x48874c;
    r2 = DYMsg((*DYVal(0x890ec8)), @selector(window));
    if (!r2) goto label_0x48874c;
    r3 = DYMsg((*DYVal(0x890ec8)), @selector(window));
    goto label_0x488764;
    if (g_data_0x88bf3e != 1) goto label_0x488720;
    r4 = DYMsg(g_data_0x890ed0, @selector(stopDeviceMotionUpdates));
    g_data_0x88bf3e = 0;

label_0x488720: ;
    if (!g_data_0x890ec0) goto label_0x488974;
    r5 = DYMsg(g_data_0x890ec0, @selector(removeFromSuperview));
    g_data_0x890ec0 = 0;
    if (stack_chk_guard != v8) goto label_0x488988;
    return g_data_0x890ec0;
    r6 = DYMsg(objc_getClass("DAIVideoExtractor"), @selector(activeKeyWindow));
    if (!(*DYVal(0x890ec8))) goto label_0x488768;
    if (!r6) goto label_0x488788;
    r7 = DYMsg(r6, @selector(windowLevel));
    if (d0 == DYVal(UIWindowLevelNormal)) goto label_0x48888c;
    r8 = DYMsg(objc_getClass("UIApplication"), @selector(sharedApplication));
    r9 = DYMsg(r8, @selector(connectedScenes));
    r10 = DYMsg(r9, @selector(countByEnumeratingWithState:objects:count:), &local_0x50, (v29 - 0xf0), 16);
    if (!r10) goto label_0x488884;

label_0x4887d0: ;
    if ((*DYVal(v8)) == @selector(iconOnlyMode)) goto label_0x4887e0;
    r11 = DYCallSDK(objc_enumerationMutation, r9);
    r12 = DYMsg(objc_getClass("UIWindowScene"), @selector(class));
    r13 = DYCallSDK(objc_opt_isKindOfClass, (*DYVal(v8))[0], r12);
    if (!(r13 & 1)) goto label_0x48886c;
    r14 = DYMsg((*DYVal(v8))[0], @selector(windows));
    r15 = DYMsg(r14, @selector(countByEnumeratingWithState:objects:count:), &local_0x10, &local_0x90, 16);
    if (!r15) goto label_0x488868;

label_0x48881c: ;
    if ((*DYVal(v8)) == (*(*DYVal(v8)))) goto label_0x48882c;
    r16 = DYCallSDK(objc_enumerationMutation, r14);
    r17 = DYMsg((*DYVal(v8))[0], @selector(windowLevel));
    if (d0 != d8) goto label_0x488844;
    r18 = DYMsg((*DYVal(v8))[0], @selector(isHidden));
    if (!(r18 & 1)) goto label_0x488860;
    if ((0 + 1) < r15) goto label_0x488820;
    r19 = DYMsg(r14, @selector(countByEnumeratingWithState:objects:count:), &local_0x10, &local_0x90, 16);
    if (r19) goto label_0x48881c;
    goto label_0x488868;
    if ((0 + 1) < r10) goto label_0x4887d4;
    r20 = DYMsg(r9, @selector(countByEnumeratingWithState:objects:count:), &local_0x50, (v29 - 0xf0), 16);
    if (r20) goto label_0x4887d0;
    if (!r6) goto label_0x488970;

label_0x48888c: ;
    if (g_data_0x890ec0) goto label_0x488900;
    r21 = DYMsg(r6, @selector(bounds));
    r22 = DYMsg(DYMsg(objc_getClass("DIDuoSideDockView"), @selector(alloc)), @selector(initWithFrame:), CGRectMake((d2 + -58), 280, 48, 318));
    g_data_0x890ec0 = r22;
    r23 = DYMsg(g_data_0x890ec0, @selector(layer));
    r24 = DYMsg(r23, @selector(setZPosition:), v2);

label_0x488900: ;
    r25 = DYMsg(v0, @selector(superview));
    if (r25 == r6) goto label_0x488928;
    r26 = DYMsg(g_data_0x890ec0, @selector(removeFromSuperview));
    r27 = DYMsg(r6, @selector(addSubview:), g_data_0x890ec0);

label_0x488928: ;
    r28 = hook_or_fn_0x48898c(r6);
    r29 = DYMsg(g_data_0x890ec0, @selector(setHidden:), r28);
    if (!r28) goto label_0x48895c;
    if (g_data_0x88bf3e != 1) goto label_0x488970;
    r30 = DYMsg(g_data_0x890ed0, @selector(stopDeviceMotionUpdates));
    g_data_0x88bf3e = 0;
    goto label_0x488970;

label_0x48895c: ;
    r31 = DYMsg(r6, @selector(bringSubviewToFront:), g_data_0x890ec0);
    r32 = DYMsg(g_data_0x890ec0, @selector(rebuildAndSync));
    if (stack_chk_guard != v8) goto label_0x488988;
    return r6;

label_0x488988: ;

label_0x488710: ;
label_0x48874c: ;
label_0x488764: ;
label_0x488768: ;
label_0x488788: ;
label_0x4887d4: ;
label_0x4887e0: ;
label_0x488820: ;
label_0x48882c: ;
label_0x488844: ;
label_0x488860: ;
label_0x488868: ;
label_0x48886c: ;
label_0x488884: ;
label_0x488970: ;
label_0x488974: ;
    return (DYVal)DYVal();
}

// [0x48898c..0x488c94] // Keys: DYInsCleanHideBottomTabBar | Refs: NSUserDefaults, UINavigationController
DYVal hook_or_fn_0x48898c(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12, r13, r14, r15, r16;
    DYVal r17, r18, r19, r20, r21, r22, r23, r24, r25, r26, r27, r28, r29, r30, r31, r32;
    DYVal r33, r34, r35, r36;
    DYVal v3, v30;
    double d12 = 0.0, d8 = 0.0;
    if (!(g_data_0x88bf39 & 1)) goto label_0x4889b4;
    goto label_0x488a88;

label_0x4889b4: ;
    if (!(g_data_0x88bf3c & 1)) goto label_0x4889c8;
    goto label_0x488a88;

label_0x4889c8: ;
    r1 = hook_or_fn_0x45a55c();
    if (!arg0) goto label_0x488a88;
    if (!r1) goto label_0x488a88;
    if (g_data_0x88bec7 != 1) goto label_0x488a44;
    r2 = DYMsg(objc_getClass("NSUserDefaults"), @selector(standardUserDefaults));
    r3 = DYMsg(r2, @selector(objectForKey:), @"DYInsCleanHideBottomTabBar");
    if (!r3) goto label_0x488a84;
    r4 = DYMsg(objc_getClass("NSUserDefaults"), @selector(standardUserDefaults));
    r5 = DYMsg(r4, @selector(boolForKey:), @"DYInsCleanHideBottomTabBar");
    if ((r5 & 1)) goto label_0x488a88;

label_0x488a44: ;
    r6 = hook_or_fn_0x45a55c();
    if (!r6) goto label_0x488a88;
    if (g_data_0x8905c8 > 0) goto label_0x488a88;
    if (!(*DYVal(0x890580))) goto label_0x488a84;
    r7 = DYMsg((*DYVal(0x890580)), @selector(window));
    if (!r7) goto label_0x488a80;
    r8 = DYMsg((*DYVal(0x890580)), @selector(isHidden));
    if (!(r8 & 1)) goto label_0x488aa4;
    return 1;
    r9 = DYMsg((*DYVal(0x890580)), @selector(alpha));
    if (d8 <= 0.05) goto label_0x488a84;
    r10 = DYMsg((*DYVal(0x890580)), @selector(window));
    r11 = DYMsg((*DYVal(0x890580)), @selector(bounds));
    r12 = DYMsg((*DYVal(0x890580)), @selector(convertRect:toView:), r10, v3);
    r13 = DYCallSDK(CGRectGetMaxX, r12, v30, r10);
    if (0.05 > 12) goto label_0x488a80;
    r14 = DYCallSDK(CGRectGetMinX, r13, v30, r10);
    r15 = DYMsg(r10, @selector(bounds));
    r16 = DYCallSDK(CGRectGetWidth, r15, v30, r10);
    if (d12 > (0.05 + -12)) goto label_0x488a80;
    r17 = DYCallSDK(CGRectGetMinY, r16, v30, r10);
    r18 = DYMsg(r10, @selector(bounds));
    r19 = DYCallSDK(CGRectGetHeight, r18, v30, r10);
    if (d8 > ((0.05 + -12) + -4)) goto label_0x488a80;
    if (!(*DYVal(0x8905c0))) goto label_0x488b30;
    goto label_0x488b48;

label_0x488b30: ;
    r20 = hook_or_fn_0x468398((*DYVal(0x890580)));
    if (!r20) goto label_0x488c74;

label_0x488b48: ;
    r21 = DYMsg(r20, @selector(presentedViewController));
    if (!r21) goto label_0x488b7c;
    r22 = DYMsg(r20, @selector(presentedViewController));
    r23 = DYMsg(r22, @selector(isBeingDismissed));
    if (!r23) goto label_0x488c5c;

label_0x488b7c: ;
    r24 = DYMsg(r20, @selector(selectedViewController));
    r25 = DYMsg(r24, @selector(presentedViewController));
    if (!r25) goto label_0x488bc4;
    r26 = DYMsg(r24, @selector(presentedViewController));
    r27 = DYMsg(r26, @selector(isBeingDismissed));
    if (!r27) goto label_0x488c6c;
    r28 = DYMsg(objc_getClass("UINavigationController"), @selector(class));
    r29 = DYCallSDK(objc_opt_isKindOfClass, r24, r28);
    if (!(r29 & 1)) goto label_0x488c64;
    r30 = DYMsg(r24, @selector(viewControllers));
    r31 = DYMsg(r30, @selector(count));
    if (r31 > 1) goto label_0x488c54;
    r32 = DYMsg(r24, @selector(topViewController));
    r33 = DYMsg(r32, @selector(presentedViewController));
    if (!r33) goto label_0x488c7c;
    r34 = DYMsg(r24, @selector(topViewController));
    r35 = DYMsg(r34, @selector(presentedViewController));
    r36 = DYMsg(r35, @selector(isBeingDismissed));
    if ((r36 & 1)) goto label_0x488c80;

label_0x488c54: ;
    goto label_0x488c84;

label_0x488c5c: ;
    goto label_0x488c8c;

label_0x488c64: ;
    goto label_0x488c88;

label_0x488c6c: ;
    goto label_0x488c88;

label_0x488c74: ;
    goto label_0x488c8c;

label_0x488c80: ;
    goto label_0x488a80;

label_0x488a80: ;
label_0x488a84: ;
label_0x488a88: ;
label_0x488aa4: ;
label_0x488bc4: ;
label_0x488c7c: ;
label_0x488c84: ;
label_0x488c88: ;
label_0x488c8c: ;
    return (DYVal)DYVal();
}

// [0x48e304..0x48e344]
DYVal hook_or_fn_0x48e304(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3;
    DYVal local_0x0;
    r1 = DYCallSDK(CGAffineTransformMakeScale, arg0, arg1, arg2, arg3);
    r2 = DYMsg(arg0[0x20], @selector(extraSearchBtn));
    r3 = DYMsg(r2, @selector(setTransform:), &local_0x0);
    return r2;
}

// [0x48e344..0x48e3a4] // Refs: UIView
DYVal hook_or_fn_0x48e344(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1;
    DYVal local_0x8;
    DYVal v5, v6, v7;
    r1 = DYMsg(objc_getClass("UIView"), @selector(animateWithDuration:delay:usingSpringWithDamping:initialSpringVelocity:options:animations:completion:), 0, &local_0x8, 0, v5, v6, v7, objc_getClass("UIView"));
    return r1;
}

// [0x48e3a4..0x48e3d4]
DYVal hook_or_fn_0x48e3a4(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2;
    DYVal local_0x0;
    r1 = DYMsg(arg0[0x20], @selector(extraSearchBtn));
    r2 = DYMsg(r1, @selector(setTransform:), &local_0x0);
    return r1;
}

// [0x48e3d4..0x48e414]
DYVal hook_or_fn_0x48e3d4(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3;
    DYVal local_0x0;
    r1 = DYCallSDK(CGAffineTransformMakeScale, arg0, arg1, arg2, arg3);
    r2 = DYMsg(arg0[0x20], @selector(extraCircleBtn));
    r3 = DYMsg(r2, @selector(setTransform:), &local_0x0);
    return r2;
}

#pragma mark - @implementation DIDuoSideDockView

@implementation DIDuoSideDockView

// [0x488c94..0x4891b8] // Keys: DYInsJokerProfileDidChangeNotification
- (id)initWithFrame:(CGRect)frame {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12, r13, r14, r15, r16;
    DYVal r17, r18, r19, r20, r21, r22, r23, r24, r25, r26, r27, r28, r29, r30, r31, r32;
    DYVal r33, r34, r35, r36, r37, r38, r39, r40, r41, r42, r43, r44, r45, r46, r47, r48;
    DYVal r49, r50, r51, r52, r53, r54, r55, r56, r57, r58, r59, r60, r61, r62, r63, r64;
    DYVal r65, r66, r67, r68, r69, r70, r71, r72, r73, r74, r75, r76, r77, r78, r79, r80;
    DYVal r81, r82, r83, r84, r85, r86, r87, r88, r89, r90;
    DYVal v3;
    double d1 = 0.0, d2 = 0.0, d3 = 0.0;
    r1 = DYMsgSuper(self, class_getSuperclass(objc_getClass("DIDuoSideDockView")), @selector(initWithFrame:), CGRectMake(frame, d1, d2, d3));
    if (!r1) goto label_0x4891ac;
    r2 = DYMsg(objc_getClass("UIColor"), @selector(clearColor));
    r3 = DYMsg(r1, @selector(setBackgroundColor:), r2);
    r4 = DYMsg(r1, @selector(setClipsToBounds:), 0);
    r5 = DYMsg(objc_getClass("NSMutableArray"), @selector(array));
    ((DIDuoSideDockView *)(id)DYVal(r1))->_slotButtons = r5;
    r6 = DYMsg(objc_getClass("NSMutableArray"), @selector(array));
    ((DIDuoSideDockView *)(id)DYVal(r1))->_iconBgViews = r6;
    r7 = DYMsg(objc_getClass("NSMutableArray"), @selector(array));
    ((DIDuoSideDockView *)(id)DYVal(r1))->_slotIDs = r7;
    ((DIDuoSideDockView *)(id)DYVal(r1))->_hoverSlotIndex = -1;
    r8 = DYMsg(DYMsg(objc_getClass("UIVisualEffectView"), @selector(alloc)), @selector(initWithEffect:), 0);
    ((DIDuoSideDockView *)(id)DYVal(r1))->_capsuleGlass = r8;
    r9 = DYMsg(((DIDuoSideDockView *)(id)DYVal(r1))->_capsuleGlass, @selector(setFrame:), CGRectMake(0.0, 0.0, d2, 260));
    r10 = DYMsg(objc_getClass("UIColor"), @selector(blackColor));
    r11 = DYMsg(r10, @selector(CGColor));
    r12 = DYMsg(((DIDuoSideDockView *)(id)DYVal(r1))->_capsuleGlass, @selector(layer));
    r13 = DYMsg(r12, @selector(setShadowColor:), r11);
    r14 = DYMsg(((DIDuoSideDockView *)(id)DYVal(r1))->_capsuleGlass, @selector(layer));
    r15 = DYMsg(r14, @selector(setShadowOpacity:), r11);
    r16 = DYMsg(((DIDuoSideDockView *)(id)DYVal(r1))->_capsuleGlass, @selector(layer));
    r17 = DYMsg(r16, @selector(setShadowRadius:), r11);
    r18 = DYMsg(((DIDuoSideDockView *)(id)DYVal(r1))->_capsuleGlass, @selector(layer));
    r19 = DYMsg(r18, @selector(setShadowOffset:), r11);
    r20 = DYMsg(r1, @selector(addSubview:), ((DIDuoSideDockView *)(id)DYVal(r1))->_capsuleGlass);
    r21 = DYMsg(objc_getClass("UIBlurEffect"), @selector(effectWithStyle:), 11);
    r22 = DYMsg(DYMsg(objc_getClass("UIVisualEffectView"), @selector(alloc)), @selector(initWithEffect:), r21);
    ((DIDuoSideDockView *)(id)DYVal(r1))->_dragHighlightBubble = r22;
    r23 = DYMsg(((DIDuoSideDockView *)(id)DYVal(r1))->_dragHighlightBubble, @selector(setBounds:), r21);
    r24 = DYMsg(((DIDuoSideDockView *)(id)DYVal(r1))->_dragHighlightBubble, @selector(setCenter:), r21);
    r25 = DYMsg(((DIDuoSideDockView *)(id)DYVal(r1))->_dragHighlightBubble, @selector(setClipsToBounds:), 1);
    r26 = DYMsg(((DIDuoSideDockView *)(id)DYVal(r1))->_dragHighlightBubble, @selector(layer));
    r27 = DYMsg(r26, @selector(setCornerRadius:), 20);
    r28 = DYMsg(((DIDuoSideDockView *)(id)DYVal(r1))->_dragHighlightBubble, @selector(layer));
    r29 = DYMsg(r28, @selector(setBorderWidth:), 0.0);
    r30 = DYMsg(((DIDuoSideDockView *)(id)DYVal(r1))->_dragHighlightBubble, @selector(layer));
    r31 = DYMsg(r30, @selector(setCornerCurve:), DYVal(kCACornerCurveContinuous));
    r32 = DYMsg(((DIDuoSideDockView *)(id)DYVal(r1))->_dragHighlightBubble, @selector(setUserInteractionEnabled:), 0);
    r33 = DYMsg(((DIDuoSideDockView *)(id)DYVal(r1))->_dragHighlightBubble, @selector(setAlpha:), 0.0);
    r34 = DYMsg(((DIDuoSideDockView *)(id)DYVal(r1))->_dragHighlightBubble, @selector(setHidden:), 1);
    r35 = DYMsg(objc_getClass("UISelectionFeedbackGenerator"), @selector(new));
    ((DIDuoSideDockView *)(id)DYVal(r1))->_slideHaptic = r35;
    r36 = DYMsg(DYMsg(objc_getClass("UIImageView"), @selector(alloc)), @selector(initWithFrame:), CGRectMake(8, 8, 32, 52));
    ((DIDuoSideDockView *)(id)DYVal(r1))->_collapsedAvatarIV = r36;
    r37 = DYMsg(((DIDuoSideDockView *)(id)DYVal(r1))->_collapsedAvatarIV, @selector(layer));
    r38 = DYMsg(r37, @selector(setCornerRadius:), 16);
    r39 = DYMsg(((DIDuoSideDockView *)(id)DYVal(r1))->_collapsedAvatarIV, @selector(setClipsToBounds:), 1);
    r40 = DYMsg(((DIDuoSideDockView *)(id)DYVal(r1))->_collapsedAvatarIV, @selector(setContentMode:), 2);
    r41 = DYMsg(objc_getClass("UIColor"), @selector(colorWithWhite:alpha:), 2, v3);
    r42 = DYMsg(((DIDuoSideDockView *)(id)DYVal(r1))->_collapsedAvatarIV, @selector(setBackgroundColor:), r41);
    r43 = DYMsg(((DIDuoSideDockView *)(id)DYVal(r1))->_collapsedAvatarIV, @selector(layer));
    r44 = DYMsg(r43, @selector(setBorderWidth:), 1.4);
    r45 = DYMsg(objc_getClass("UIColor"), @selector(colorWithWhite:alpha:), r41, v3);
    r46 = DYMsg(r45, @selector(CGColor));
    r47 = DYMsg(((DIDuoSideDockView *)(id)DYVal(r1))->_collapsedAvatarIV, @selector(layer));
    r48 = DYMsg(r47, @selector(setBorderColor:), r46);
    r49 = DYMsg(objc_getClass("UIColor"), @selector(whiteColor));
    r50 = DYMsg(((DIDuoSideDockView *)(id)DYVal(r1))->_collapsedAvatarIV, @selector(setTintColor:), r49);
    r51 = DYMsg(objc_getClass("UIImage"), @selector(systemImageNamed:), @"person.crop.circle.fill");
    r52 = DYMsg(((DIDuoSideDockView *)(id)DYVal(r1))->_collapsedAvatarIV, @selector(setImage:), r51);
    r53 = DYMsg(((DIDuoSideDockView *)(id)DYVal(r1))->_collapsedAvatarIV, @selector(setUserInteractionEnabled:), 0);
    r54 = DYMsg(((DIDuoSideDockView *)(id)DYVal(r1))->_collapsedAvatarIV, @selector(setHidden:), 1);
    r55 = DYMsg(((DIDuoSideDockView *)(id)DYVal(r1))->_collapsedAvatarIV, @selector(setAlpha:), 0.0);
    r56 = DYMsg(DYMsg(objc_getClass("UITapGestureRecognizer"), @selector(alloc)), @selector(initWithTarget:action:), r1, @selector(handleCollapsedExpandTap));
    r57 = DYMsg(r56, @selector(setDelegate:), r1);
    r58 = DYMsg(((DIDuoSideDockView *)(id)DYVal(r1))->_capsuleGlass, @selector(addGestureRecognizer:), r56);
    r59 = DYMsg(DYMsg(objc_getClass("UIPanGestureRecognizer"), @selector(alloc)), @selector(initWithTarget:action:), r1, @selector(handleSlidePan:));
    ((DIDuoSideDockView *)(id)DYVal(r1))->_slidePanGesture = r59;
    r60 = DYMsg(((DIDuoSideDockView *)(id)DYVal(r1))->_slidePanGesture, @selector(setMaximumNumberOfTouches:), 1);
    r61 = DYMsg(((DIDuoSideDockView *)(id)DYVal(r1))->_slidePanGesture, @selector(setCancelsTouchesInView:), 1);
    r62 = DYMsg(((DIDuoSideDockView *)(id)DYVal(r1))->_slidePanGesture, @selector(setDelegate:), r1);
    r63 = DYMsg(((DIDuoSideDockView *)(id)DYVal(r1))->_capsuleGlass, @selector(addGestureRecognizer:), ((DIDuoSideDockView *)(id)DYVal(r1))->_slidePanGesture);
    r64 = DYMsg(DYMsg(objc_getClass("UILongPressGestureRecognizer"), @selector(alloc)), @selector(initWithTarget:action:), r1, @selector(handleLongPressSlide:));
    ((DIDuoSideDockView *)(id)DYVal(r1))->_slideHoldGesture = r64;
    r65 = DYMsg(((DIDuoSideDockView *)(id)DYVal(r1))->_slideHoldGesture, @selector(setMinimumPressDuration:), r1);
    r66 = DYMsg(((DIDuoSideDockView *)(id)DYVal(r1))->_slideHoldGesture, @selector(setAllowableMovement:), r1);
    r67 = DYMsg(((DIDuoSideDockView *)(id)DYVal(r1))->_slideHoldGesture, @selector(setCancelsTouchesInView:), 0);
    r68 = DYMsg(((DIDuoSideDockView *)(id)DYVal(r1))->_slideHoldGesture, @selector(setDelegate:), r1);
    r69 = DYMsg(((DIDuoSideDockView *)(id)DYVal(r1))->_capsuleGlass, @selector(addGestureRecognizer:), ((DIDuoSideDockView *)(id)DYVal(r1))->_slideHoldGesture);
    r70 = DYMsg(DYMsg(objc_getClass("UIVisualEffectView"), @selector(alloc)), @selector(initWithEffect:), 0);
    ((DIDuoSideDockView *)(id)DYVal(r1))->_extraCircleGlass = r70;
    r71 = DYMsg(((DIDuoSideDockView *)(id)DYVal(r1))->_extraCircleGlass, @selector(setFrame:), CGRectMake(0.0, 270, 32, 52));
    r72 = DYMsg(r1, @selector(addSubview:), ((DIDuoSideDockView *)(id)DYVal(r1))->_extraCircleGlass);
    r73 = DYMsg(objc_getClass("UIButton"), @selector(buttonWithType:), 0);
    ((DIDuoSideDockView *)(id)DYVal(r1))->_extraCircleBtn = r73;
    r74 = DYMsg(((DIDuoSideDockView *)(id)DYVal(r1))->_extraCircleGlass, @selector(bounds));
    r75 = DYMsg(((DIDuoSideDockView *)(id)DYVal(r1))->_extraCircleBtn, @selector(setFrame:), CGRectMake(0.0, 270, 32, 52));
    r76 = DYMsg(((DIDuoSideDockView *)(id)DYVal(r1))->_extraCircleBtn, @selector(addTarget:action:forControlEvents:), r1, @selector(handleExtraCircleTap), 64);
    r77 = DYMsg(((DIDuoSideDockView *)(id)DYVal(r1))->_extraCircleGlass, @selector(contentView));
    r78 = DYMsg(r77, @selector(addSubview:), ((DIDuoSideDockView *)(id)DYVal(r1))->_extraCircleBtn);
    r79 = DYMsg(DYMsg(objc_getClass("UIVisualEffectView"), @selector(alloc)), @selector(initWithEffect:), 0);
    ((DIDuoSideDockView *)(id)DYVal(r1))->_extraSearchGlass = r79;
    r80 = DYMsg(((DIDuoSideDockView *)(id)DYVal(r1))->_extraSearchGlass, @selector(setFrame:), CGRectMake(0.0, 328, 32, 52));
    r81 = DYMsg(((DIDuoSideDockView *)(id)DYVal(r1))->_extraSearchGlass, @selector(setHidden:), 1);
    r82 = DYMsg(r1, @selector(addSubview:), ((DIDuoSideDockView *)(id)DYVal(r1))->_extraSearchGlass);
    r83 = DYMsg(objc_getClass("UIButton"), @selector(buttonWithType:), 0);
    ((DIDuoSideDockView *)(id)DYVal(r1))->_extraSearchBtn = r83;
    r84 = DYMsg(((DIDuoSideDockView *)(id)DYVal(r1))->_extraSearchGlass, @selector(bounds));
    r85 = DYMsg(((DIDuoSideDockView *)(id)DYVal(r1))->_extraSearchBtn, @selector(setFrame:), CGRectMake(0.0, 328, 32, 52));
    r86 = DYMsg(((DIDuoSideDockView *)(id)DYVal(r1))->_extraSearchBtn, @selector(addTarget:action:forControlEvents:), r1, @selector(handleExtraSearchTap), 64);
    r87 = DYMsg(((DIDuoSideDockView *)(id)DYVal(r1))->_extraSearchGlass, @selector(contentView));
    r88 = DYMsg(r87, @selector(addSubview:), ((DIDuoSideDockView *)(id)DYVal(r1))->_extraSearchBtn);
    r89 = DYMsg(objc_getClass("NSNotificationCenter"), @selector(defaultCenter));
    r90 = DYMsg(r89, @selector(addObserver:selector:name:object:), r1, @selector(handleAvatarChange:), @"DYInsJokerProfileDidChangeNotification", 0);

label_0x4891ac: ;
    return r1;
}

// [0x4891b8..0x489214]
- (void)dealloc {
    DYVal r1, r2, r3, r4;
    r1 = DYMsg(self->_collapseTimer, @selector(invalidate));
    r2 = DYMsg(objc_getClass("NSNotificationCenter"), @selector(defaultCenter));
    r3 = DYMsg(r2, @selector(removeObserver:), self);
    r4 = DYMsgSuper(self, class_getSuperclass(objc_getClass("DIDuoSideDockView")), @selector(dealloc));
    return;
}

// [0x489214..0x48932c]
- (BOOL)gestureRecognizerShouldBegin:(id)gestureRecognizerShouldBegin {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12;
    r1 = DYMsg(objc_getClass("UITapGestureRecognizer"), @selector(class));
    r2 = DYCallSDK(objc_opt_isKindOfClass, gestureRecognizerShouldBegin, r1, gestureRecognizerShouldBegin);
    r3 = DYMsg(self, @selector(isIdleCollapsed));
    if ((r2 & 1)) goto label_0x48931c;
    if (!r3) goto label_0x489280;
    r4 = DYMsg(self, @selector(slidePanGesture));
    if (gestureRecognizerShouldBegin == r4) goto label_0x489314;
    r5 = DYMsg(self, @selector(slideHoldGesture));
    if (gestureRecognizerShouldBegin == r5) goto label_0x489318;

label_0x489280: ;
    r6 = DYMsg(self, @selector(slidePanGesture));
    if (gestureRecognizerShouldBegin == r6) goto label_0x4892a4;
    goto label_0x48931c;

label_0x4892a4: ;
    r7 = DYMsg(self, @selector(slotButtons));
    r8 = DYMsg(r7, @selector(count));
    if (!r8) goto label_0x489318;
    r9 = DYMsg(self, @selector(slidePanGesture));
    r10 = DYMsg(self, @selector(capsuleGlass));
    r11 = DYMsg(r9, @selector(velocityInView:), r10);
    r12 = DYMsg(self, @selector(isDraggingSelect));
    goto label_0x48931c;

label_0x489318: ;
    return 0;

label_0x489314: ;
label_0x48931c: ;
    return (BOOL)DYVal();
}

// [0x48932c..0x4893e4]
- (BOOL)gestureRecognizer:(id)gestureRecognizer shouldRecognizeSimultaneouslyWithGestureRecognizer:(id)shouldRecognizeSimultaneouslyWithGestureRecognizer {
    DYVal r1, r2, r3, r4;
    r1 = DYMsg(self, @selector(slidePanGesture));
    if (gestureRecognizer != r1) goto label_0x489378;
    r2 = DYMsg(self, @selector(slideHoldGesture));
    if (shouldRecognizeSimultaneouslyWithGestureRecognizer == r2) goto label_0x4893c4;

label_0x489378: ;
    r3 = DYMsg(self, @selector(slideHoldGesture));
    if (gestureRecognizer == r3) goto label_0x489398;
    goto label_0x4893b4;

label_0x489398: ;
    r4 = DYMsg(0, @selector(slidePanGesture));
    if (gestureRecognizer == r1) goto label_0x4893c8;
    goto label_0x4893cc;

label_0x4893c4: ;
    return 1;

label_0x4893b4: ;
label_0x4893c8: ;
label_0x4893cc: ;
    return (BOOL)DYVal();
}

// [0x4893e4..0x489430]
- (id)hitTest:(CGPoint)hitTest withEvent:(id)withEvent {
    DYVal r1;
    r1 = DYMsgSuper(self, class_getSuperclass(objc_getClass("DIDuoSideDockView")), @selector(hitTest:withEvent:), hitTest, withEvent);
    return ((r1 == self) ? DYVal(0 ) : DYVal(r1));
}

// [0x489430..0x48945c]
- (void)handleAvatarChange:(id)handleAvatarChange {
    DYVal r1, r2;
    r1 = DYMsg(self, @selector(setCachedAvatar:), 0);
    r2 = DYMsg(self, @selector(setFetchedAvatarURL:), 0);
    DYMsg(self, @selector(fetchMyAvatarIfNeeded));
    return;
}

// [0x48945c..0x4897a8]
- (void)fetchMyAvatarIfNeeded {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12, r13, r14, r15, r16;
    DYVal r17, r18, r19, r20, r21, r22, r23, r24, r25, r26, r27, r28, r29, r30, r31, r32;
    DYVal r33, r34, r35, r36, r37;
    DYVal local_0x30, local_0x78, local_0x8;
    DYVal stack_chk_guard, v0, v2, v8, w1;
    r1 = DYMsg(objc_getClass("DAIJokerProfile"), @selector(activeTargetAvatarURLString));
    r2 = DYMsg(r1, @selector(length));
    if (!r2) goto label_0x48949c;
    goto label_0x4895fc;

label_0x48949c: ;
    r3 = DYCallSDK(NSSelectorFromString, @"sharedService");
    if (!DYCallSDK(NSClassFromString, @"AWEUserService")) goto label_0x4895fc;
    r4 = DYCallSDK(objc_opt_respondsToSelector, DYCallSDK(NSClassFromString, @"AWEUserService"), r3);
    if (!(r4 & 1)) goto label_0x4895f0;
    r5 = DYMsg(DYCallSDK(NSClassFromString, @"AWEUserService"), r3, v2);
    r6 = DYCallSDK(NSSelectorFromString, @"currentLoginUser", r3);
    if (!r5) goto label_0x489514;
    r7 = DYCallSDK(objc_opt_respondsToSelector, r5, r6);
    if (!(r7 & 1)) goto label_0x489514;
    r8 = DYMsg(r5, r6, v2);
    if (!r8) goto label_0x489514;
    goto label_0x489564;

label_0x489514: ;
    r9 = hook_or_fn_0x494254(r5, @"serviceImp");
    if (!r9) goto label_0x489554;
    r10 = DYCallSDK(objc_opt_respondsToSelector, r9, r6);
    if (!(r10 & 1)) goto label_0x489554;
    r11 = DYMsg(r9, r6, v2);
    goto label_0x489558;

label_0x489554: ;
    if (!0) goto label_0x4895f0;
    r12 = DYMsg(@[@"avatarMedium", @"avatarThumb", @"avatarLarger"], @selector(countByEnumeratingWithState:objects:count:), &local_0x30, &local_0x78, 16);
    if (!r12) goto label_0x4895ec;

label_0x48958c: ;
    if ((*DYVal(v8)) == (*DYVal(v8))) goto label_0x48959c;
    r13 = DYCallSDK(objc_enumerationMutation, @[@"avatarMedium", @"avatarThumb", @"avatarLarger"]);

label_0x48959c: ;
    r14 = hook_or_fn_0x494254(0, v8[0]);
    r15 = hook_or_fn_0x4942d0(r14, v8[0]);
    r16 = DYMsg(r15, @selector(length));
    if (r16) goto label_0x4895f8;
    if ((0 + 1) < r12) goto label_0x489590;
    r17 = DYMsg(@[@"avatarMedium", @"avatarThumb", @"avatarLarger"], @selector(countByEnumeratingWithState:objects:count:), &local_0x30, &local_0x78, 16);
    if (r17) goto label_0x48958c;

label_0x4895f0: ;
    goto label_0x4895fc;
    r18 = DYMsg(0, @selector(length));
    if (!r18) goto label_0x489754;
    r19 = DYMsg(self, @selector(cachedAvatar));
    if (!r19) goto label_0x4896a0;
    r20 = DYMsg(self, @selector(fetchedAvatarURL));
    r21 = DYMsg(r20, @selector(isEqualToString:), 0);
    if (!r21) goto label_0x4896a0;
    r22 = DYMsg(self, @selector(cachedAvatar));
    r23 = DYMsg(self, @selector(meAvatarIV));
    r24 = DYMsg(r23, @selector(setImage:), r22);
    r25 = DYMsg(self, @selector(cachedAvatar));
    r26 = DYMsg(self, @selector(collapsedAvatarIV));
    r27 = DYMsg(r26, @selector(setImage:), r25);
    goto label_0x489750;

label_0x4896a0: ;
    r28 = DYMsg(r26, @selector(fetchedAvatarURL));
    r29 = DYMsg(r28, @selector(isEqualToString:), 0);
    if ((r29 & 1)) goto label_0x489754;
    r30 = DYMsg(r26, @selector(setFetchedAvatarURL:), 0);
    r31 = DYMsg(objc_getClass("NSURL"), @selector(URLWithString:), 0);
    if (!r31) goto label_0x489750;
    *&local_0x78 = /* weak */ r26;
    r32 = DYMsg(objc_getClass("NSURLSession"), @selector(sharedSession));
    r33 = DYMsg(r32, @selector(dataTaskWithURL:completionHandler:), r31, &local_0x8);
    r34 = DYMsg(r33, @selector(resume));
    if (stack_chk_guard != &hook_or_fn_0x494468) goto label_0x489768;
    return;

label_0x489768: ;
    goto label_0x48977c;
    goto label_0x489798;
    goto label_0x48977c;
    if (w1 != 1) goto label_0x4897a4;
    r35 = DYCallSDK(objc_begin_catch, v0);
    r36 = DYCallSDK(objc_end_catch, r35);
    goto label_0x4895f0;
    goto label_0x4897a4;
    r37 = __Unwind_Resume(&local_0x78);

label_0x489558: ;
label_0x489564: ;
label_0x489590: ;
label_0x4895ec: ;
label_0x4895f8: ;
label_0x4895fc: ;
label_0x489750: ;
label_0x489754: ;
label_0x48977c: ;
label_0x489798: ;
label_0x4897a4: ;
    return;
}

// [0x4897a8..0x4898a8]
- (void)resetAutoCollapseTimer {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11;
    DYVal local_0x0, local_0x28;
    DYVal v0, v30, v4;
    r1 = DYMsg(self, @selector(collapseTimer));
    r2 = DYMsg(r1, @selector(invalidate));
    r3 = DYMsg(self, @selector(setCollapseTimer:), 0);
    r4 = hook_or_fn_0x45c014(r3, v30, 0);
    if (!r4) goto label_0x48986c;
    if ((g_data_0x88bf39 & 1)) goto label_0x48986c;
    r5 = DYMsg(self, @selector(isDraggingSelect));
    if ((r5 & 1)) goto label_0x489894;
    r6 = DYMsg(self, @selector(slotIDs));
    r7 = DYMsg(r6, @selector(count));
    if (!r7) goto label_0x489894;
    *&local_0x28 = /* weak */ self;
    r8 = DYMsg(objc_getClass("NSTimer"), @selector(scheduledTimerWithTimeInterval:repeats:block:), 0, &local_0x0, v4);
    r9 = DYMsg(self, @selector(setCollapseTimer:), r8);
    goto label_0x489894;

label_0x48986c: ;
    if (r8) goto label_0x489894;
    r10 = DYMsg(self, @selector(isIdleCollapsed));
    if (!r10) goto label_0x489894;
    DYMsg(self, @selector(setIdleCollapsed:animated:), 0, 1);
    return;

label_0x489894: ;
    return;
    r11 = __Unwind_Resume(v0);
    return;
}

// [0x4898a8..0x489e4c]
- (void)setIdleCollapsed:(BOOL)idleCollapsed animated:(BOOL)animated {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12, r13, r14, r15, r16;
    DYVal r17, r18, r19, r20, r21, r22, r23, r24, r25, r26, r27, r28, r29, r30, r31, r32;
    DYVal r33, r34, r35, r36, r37, r38, r39, r40, r41, r42, r43, r44, r45, r46, r47, r48;
    DYVal r49, r50, r51, r52, r53, r54, r55, r56, r57, r58, r59, r60, r61, r62, r63, r64;
    DYVal r65, r66, r67, r68, r69, r70, r71, r72, r73, r74, r75, r76, r77, r78, r79, r80;
    DYVal local_0x118, local_0x140, local_0x200, local_0x238, local_0xd0;
    DYVal stack_chk_guard, v0, v30, v5, v6, v7, v8;
    double d3 = 0.0;
    r1 = DYMsg(self, @selector(isIdleCollapsed));
    if (idleCollapsed == r1) goto label_0x489e30;
    if (!idleCollapsed) goto label_0x489948;
    r2 = DYMsg(self, @selector(slotIDs));
    r3 = DYMsg(r2, @selector(count));
    if (!r3) goto label_0x489e30;
    if ((g_data_0x88bf39 & 1)) goto label_0x489e30;
    r4 = DYMsg(self, @selector(setIsIdleCollapsed:), 1);
    r5 = DYMsg(self, @selector(expandedCapsuleFrame));
    r6 = DYCallSDK(CGRectGetMinY, r5, v30, 1, animated);
    r7 = DYMsg(self, @selector(expandedCapsuleFrame));
    r8 = DYCallSDK(CGRectGetMaxY, r7, v30, 1, animated);
    goto label_0x489964;

label_0x489948: ;
    r9 = DYMsg(v0, @selector(setIsIdleCollapsed:), 0);
    r10 = DYMsg(self, @selector(expandedCapsuleFrame));

label_0x489964: ;
    r11 = DYCallSDK(CGRectGetMidX);
    r12 = DYCallSDK(CGRectGetMidY, r11);
    r13 = DYCallSDK(CGRectGetWidth, r12);
    r14 = DYCallSDK(CGRectGetHeight, r13);
    r15 = DYMsg(self, @selector(capsuleGlass));
    r16 = DYMsg(r15, @selector(setTransform:), &local_0x200);
    r17 = DYMsg(self, @selector(extraCircleGlass));
    r18 = DYMsg(r17, @selector(setTransform:), &local_0x200);
    r19 = DYMsg(self, @selector(expandedExtraFrame));
    r20 = DYCallSDK(CGRectGetWidth, r19, &local_0x200);
    r21 = DYMsg(self, @selector(expandedExtraFrame));
    r22 = DYCallSDK(CGRectGetHeight, r21, &local_0x200);
    r23 = DYMsg(self, @selector(extraCircleGlass));
    r24 = DYMsg(r23, @selector(setBounds:), &local_0x200);
    r25 = DYMsg(self, @selector(extraSearchGlass));
    r26 = DYMsg(r25, @selector(setTransform:), &local_0x200);
    r27 = DYMsg(self, @selector(expandedSearchFrame));
    r28 = DYCallSDK(CGRectGetWidth, r27, &local_0x200);
    r29 = DYMsg(self, @selector(expandedSearchFrame));
    r30 = DYCallSDK(CGRectGetHeight, r29, &local_0x200);
    r31 = DYMsg(self, @selector(extraSearchGlass));
    r32 = DYMsg(r31, @selector(setBounds:), &local_0x200);
    if (!idleCollapsed) goto label_0x489bb8;
    r33 = DYMsg(self, @selector(collapsedAvatarIV));
    r34 = DYMsg(r33, @selector(setHidden:), 0);
    r35 = DYMsg(self, @selector(collapsedAvatarIV));
    r36 = DYMsg(r35, @selector(setTransform:), &local_0x200);
    r37 = DYMsg(self, @selector(cachedAvatar));
    if (r37) goto label_0x489ad4;
    r38 = DYMsg(objc_getClass("UIImage"), @selector(systemImageNamed:), @"person.crop.circle.fill");

label_0x489ad4: ;
    r39 = DYMsg(self, @selector(collapsedAvatarIV));
    r40 = DYMsg(r39, @selector(setImage:), r38);
    if (r37) goto label_0x489af4;
    r41 = DYMsg(self, @selector(collapsedAvatarIV));
    r42 = DYMsg(r41, @selector(setFrame:), CGRectMake(8, 8, 32, d3));
    r43 = DYMsg(self, @selector(collapsedAvatarIV));
    r44 = DYMsg(r43, @selector(superview));
    r45 = DYMsg(self, @selector(capsuleGlass));
    r46 = DYMsg(r45, @selector(contentView));
    if (r44 == r46) goto label_0x489bb8;
    r47 = DYMsg(self, @selector(capsuleGlass));
    r48 = DYMsg(r47, @selector(contentView));
    r49 = DYMsg(self, @selector(collapsedAvatarIV));
    r50 = DYMsg(r48, @selector(addSubview:), r49);
    r51 = DYMsg(self, @selector(expandedExtraFrame));
    r52 = DYCallSDK(CGRectGetMidX, r51, r49);
    r53 = DYMsg(self, @selector(expandedExtraFrame));
    r54 = DYCallSDK(CGRectGetMidY, r53, r49);
    r55 = DYMsg(self, @selector(expandedExtraFrame));
    r56 = DYCallSDK(CGRectGetMidX, r55, r49);
    r57 = DYCallSDK(CGRectGetMidY, r56, r49);
    r58 = DYMsg(self, @selector(expandedSearchFrame));
    r59 = DYCallSDK(CGRectGetMidX, r58, r49);
    r60 = DYMsg(self, @selector(expandedSearchFrame));
    r61 = DYCallSDK(CGRectGetMidY, r60, r49);
    r62 = DYMsg(self, @selector(expandedSearchFrame));
    r63 = DYCallSDK(CGRectGetMidX, r62, r49);
    r64 = DYCallSDK(CGRectGetMidY, r63, r49);
    if (!animated) goto label_0x489cec;
    if (!(idleCollapsed & 1)) goto label_0x489cfc;
    r65 = DYCallSDK(CGAffineTransformMakeScale, &local_0x118, r49);
    r66 = DYMsg(self, @selector(collapsedAvatarIV));
    goto label_0x489df0;
    (DYVal(&local_0x140[0x10]))(&local_0x140, r49);
    return;
    (DYVal(&local_0x118[0x10]))(&local_0x118, 1, r49);
    return;
    goto label_0x489e28;
    r67 = DYMsg(self, @selector(slotButtons));
    r68 = DYMsg(r67, @selector(countByEnumeratingWithState:objects:count:), &local_0xd0, &local_0x238, 16);
    if (!r68) goto label_0x489d80;

label_0x489d2c: ;

label_0x489d30: ;
    if ((*DYVal(v8)) == (*&local_0x118[0x10])) goto label_0x489d40;
    r69 = DYCallSDK(objc_enumerationMutation, r67);

label_0x489d40: ;
    r70 = DYCallSDK(CGAffineTransformMakeScale);
    r71 = DYMsg(v8[0], @selector(setTransform:), &local_0x200);
    if ((0 + 1) < r68) goto label_0x489d30;
    r72 = DYMsg(r67, @selector(countByEnumeratingWithState:objects:count:), &local_0xd0, &local_0x238, 16);
    if (r72) goto label_0x489d2c;
    r73 = DYMsg(self, @selector(extraCircleGlass));
    r74 = DYMsg(r73, @selector(isHidden));
    if ((r74 & 1)) goto label_0x489e00;
    r75 = DYMsg(self, @selector(extraCircleGlass));
    r76 = DYMsg(r75, @selector(setCenter:), &local_0xd0);
    r77 = DYCallSDK(CGAffineTransformMakeScale, r75, &local_0xd0, &local_0x238);
    r78 = DYMsg(self, @selector(extraCircleBtn));

label_0x489df0: ;
    r79 = DYMsg(v0, @selector(setTransform:), &local_0x200);
    r80 = DYMsg(objc_getClass("UIView"), @selector(animateWithDuration:delay:usingSpringWithDamping:initialSpringVelocity:options:animations:completion:), 6, &local_0x140, &local_0x118, v5, v6, v7, 0x5c0000);

label_0x489e30: ;
    if (stack_chk_guard != v8) goto label_0x489e48;
    return;

label_0x489e48: ;

label_0x489af4: ;
label_0x489bb8: ;
label_0x489cec: ;
label_0x489cfc: ;
label_0x489d80: ;
label_0x489e00: ;
label_0x489e28: ;
    return;
}

// [0x489e4c..0x489e94]
- (void)handleCollapsedExpandTap {
    DYVal r1, r2, r3, r4;
    r1 = DYMsg(self, @selector(isIdleCollapsed));
    if (!r1) goto label_0x489e8c;
    r2 = DYMsg(DYMsg(objc_getClass("UIImpactFeedbackGenerator"), @selector(alloc)), @selector(initWithStyle:), 0);
    r3 = DYMsg(r2, @selector(impactOccurred));
    r4 = DYMsg(self, @selector(setIdleCollapsed:animated:), 0, 1);
    DYMsg(self, @selector(resetAutoCollapseTimer));
    return;

label_0x489e8c: ;
    return;
}

// [0x489e94..0x48a008]
- (void)applyDragBubbleMaterial {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12, r13, r14, r15, r16;
    DYVal r17, r18, r19;
    DYVal v0, v2, v3;
    r1 = hook_or_fn_0x45c7b8(self);
    if (!r1) goto label_0x489ebc;
    r2 = hook_or_fn_0x45c7f0(r1);
    if (r2 != 1) goto label_0x489f74;

label_0x489ebc: ;

label_0x489ec4: ;
    r3 = DYMsg(self, @selector(dragHighlightBubble));
    r4 = DYMsg(r3, @selector(setOverrideUserInterfaceStyle:), 2);
    r5 = hook_or_fn_0x45c78c(r3, 2);
    if (!(r5 & 1)) goto label_0x489f1c;
    r6 = DYMsg(self, @selector(dragHighlightBubble));
    r7 = DYMsg(r6, @selector(setEffect:), 0);
    if (!(1 & 1)) goto label_0x489f88;
    goto label_0x489f94;

label_0x489f1c: ;
    r8 = DYMsg(objc_getClass("UIBlurEffect"), @selector(effectWithStyle:), ((r2 != 1) ? DYVal(11 ) : DYVal(16)));
    r9 = DYMsg(self, @selector(dragHighlightBubble));
    r10 = DYMsg(r9, @selector(setEffect:), r8);
    r11 = DYMsg(objc_getClass("UIColor"), @selector(clearColor));
    goto label_0x489fa0;

label_0x489f74: ;
    r12 = hook_or_fn_0x45c7f0();
    if (!r12) goto label_0x489ff0;
    goto label_0x489ec4;

label_0x489f88: ;

label_0x489f94: ;
    r13 = DYMsg(v0, @selector(colorWithWhite:alpha:), v2, v3);
    r14 = DYMsg(self, @selector(dragHighlightBubble));
    r15 = DYMsg(r14, @selector(setBackgroundColor:), r13);
    r16 = DYMsg(self, @selector(dragHighlightBubble));
    r17 = DYMsg(r16, @selector(layer));
    r18 = DYMsg(r17, @selector(setBorderWidth:), 0.0);
    return;
    r19 = hook_or_fn_0x457224(r16, r13);
    goto label_0x489ec4;

label_0x489fa0: ;
label_0x489ff0: ;
    return;
}

// [0x48a008..0x48a130]
- (double)clampedIndicatorCenterY:(double)clampedIndicatorCenterY outRubberBand:(double *)outRubberBand {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10;
    double d0 = 0.0, d10 = 0.0, d8 = 0.0, d9 = 0.0;
    if (!clampedIndicatorCenterY) goto label_0x48a02c;
    *clampedIndicatorCenterY = 0;

label_0x48a02c: ;
    r1 = DYMsg(self, @selector(slotButtons));
    r2 = DYMsg(r1, @selector(count));
    if (!r2) goto label_0x48a124;
    r3 = DYMsg(self, @selector(slotButtons));
    r4 = DYMsg(r3, @selector(firstObject));
    r5 = DYMsg(r4, @selector(frame));
    r6 = DYCallSDK(CGRectGetMidY, r5);
    r7 = DYMsg(self, @selector(slotButtons));
    r8 = DYMsg(r7, @selector(lastObject));
    r9 = DYMsg(r8, @selector(frame));
    r10 = DYCallSDK(CGRectGetMidY, r9);
    if (d8 <= d9) goto label_0x48a0e8;
    if (!clampedIndicatorCenterY) goto label_0x48a0d4;
    *clampedIndicatorCenterY = -7;
    goto label_0x48a124;

label_0x48a0e8: ;
    if (d8 <= d10) goto label_0x48a124;
    if (!clampedIndicatorCenterY) goto label_0x48a114;
    *clampedIndicatorCenterY = 7;

label_0x48a124: ;
    return d0;

label_0x48a0d4: ;
label_0x48a114: ;
    return (double)DYVal();
}

// [0x48a130..0x48a258]
- (void)applyHoverSlotVisual:(NSInteger)applyHoverSlotVisual animated:(BOOL)animated {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12;
    DYVal local_0x0;
    DYVal v30, v6, v7;
    if (((applyHoverSlotVisual >> 63) & 1)) goto label_0x48a254;
    r1 = DYMsg(self, @selector(slotButtons));
    r2 = DYMsg(r1, @selector(count));
    if (applyHoverSlotVisual >= r2) goto label_0x48a240;
    r3 = DYMsg(self, @selector(hoverSlotIndex));
    r4 = DYMsg(self, @selector(setHoverSlotIndex:), applyHoverSlotVisual);
    if (r3 == applyHoverSlotVisual) goto label_0x48a1e0;
    r5 = hook_or_fn_0x45c5d0(r4, v30, applyHoverSlotVisual, animated);
    if (!r5) goto label_0x48a1a4;
    r6 = DYMsg(self, @selector(slideHaptic));
    r7 = DYMsg(r6, @selector(selectionChanged));

label_0x48a1a4: ;
    r8 = hook_or_fn_0x45bd90();
    r9 = hook_or_fn_0x464340(r8);
    r10 = hook_or_fn_0x45c7b8(r9);
    r11 = DYMsg(self, @selector(updateSlotIconsWithStyle:badgeText:insHome:overrideIndex:), r8, ((r9 == 0) ? DYVal(@"" ) : DYVal(r9)), r10, applyHoverSlotVisual);
    if (!animated) goto label_0x48a238;
    r12 = DYMsg(objc_getClass("UIView"), @selector(animateWithDuration:delay:usingSpringWithDamping:initialSpringVelocity:options:animations:completion:), 6, &local_0x0, 0, applyHoverSlotVisual, v6, v7, 0x5c0000);
    goto label_0x48a23c;
    (DYVal(&local_0x0[0x10]))(&local_0x0, 6, &local_0x0);
    return;

label_0x48a240: ;

label_0x48a254: ;
    return;

label_0x48a1e0: ;
label_0x48a238: ;
label_0x48a23c: ;
    return;
}

// [0x48a258..0x48a5b4]
- (void)beginInteractiveSlideAtY:(double)beginInteractiveSlideAtY {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12, r13, r14, r15, r16;
    DYVal r17, r18, r19, r20, r21, r22, r23, r24, r25, r26, r27, r28, r29, r30, r31, r32;
    DYVal r33, r34, r35, r36, r37, r38, r39, r40, r41, r42, r43, r44, r45, r46, r47, r48;
    DYVal r49, r50;
    DYVal local_0x40, local_0x8;
    DYVal v0, v2, v29, v3, v5, v6, v7;
    r1 = DYMsg(self, @selector(isDraggingSelect));
    if ((r1 & 1)) goto label_0x48a578;
    r2 = DYMsg(self, @selector(slotButtons));
    r3 = DYMsg(r2, @selector(count));
    if (!r3) goto label_0x48a578;
    r4 = DYMsg(self, @selector(setIsDraggingSelect:), 1);
    r5 = DYMsg(self, @selector(collapseTimer));
    r6 = DYMsg(r5, @selector(invalidate));
    r7 = DYMsg(self, @selector(setCollapseTimer:), 0);
    r8 = DYMsg(self, @selector(isIdleCollapsed));
    if (!r8) goto label_0x48a2dc;
    r9 = DYMsg(self, @selector(setIdleCollapsed:animated:), 0, 1);

label_0x48a2dc: ;
    r10 = hook_or_fn_0x45c5d0();
    if (!r10) goto label_0x48a2fc;
    r11 = DYMsg(self, @selector(slideHaptic));
    r12 = DYMsg(r11, @selector(prepare));

label_0x48a2fc: ;
    r13 = DYMsg(self, @selector(applyDragBubbleMaterial));
    r14 = DYMsg(self, @selector(dragHighlightBubble));
    r15 = DYMsg(r14, @selector(superview));
    r16 = DYMsg(self, @selector(capsuleGlass));
    r17 = DYMsg(r16, @selector(contentView));
    r18 = DYMsg(self, @selector(capsuleGlass));
    r19 = DYMsg(r18, @selector(contentView));
    r20 = DYMsg(self, @selector(dragHighlightBubble));
    if (r15 == r17) goto label_0x48a398;
    r21 = DYMsg(r19, @selector(insertSubview:atIndex:), r20, 0);
    goto label_0x48a39c;

label_0x48a398: ;
    r22 = DYMsg(v0, @selector(sendSubviewToBack:), v2);
    r23 = DYMsg(self, @selector(clampedIndicatorCenterY:outRubberBand:), (v29 - 0x68), v3);
    r24 = DYMsg(self, @selector(capsuleGlass));
    r25 = DYMsg(r24, @selector(bounds));
    r26 = DYCallSDK(CGRectGetMidX, r25, (v29 - 0x68));
    r27 = DYMsg(self, @selector(setDragRubberBandY:), (v29 - 0x68));
    r28 = hook_or_fn_0x45c7b8(r27, (v29 - 0x68));
    if (!r28) goto label_0x48a3f4;
    r29 = hook_or_fn_0x45c7f0(r28, (v29 - 0x68));
    if (r29 != 1) goto label_0x48a598;

label_0x48a3f4: ;

label_0x48a3f8: ;
    r30 = hook_or_fn_0x45c78c();
    r31 = DYMsg(self, @selector(dragHighlightBubble));
    r32 = DYMsg(r31, @selector(setHidden:), 0);
    r33 = DYMsg(self, @selector(dragHighlightBubble));
    r34 = DYMsg(r33, @selector(setBounds:), 0);
    r35 = DYMsg(self, @selector(dragHighlightBubble));
    r36 = DYMsg(r35, @selector(layer));
    r37 = DYMsg(r36, @selector(setCornerRadius:), 20);
    r38 = DYMsg(self, @selector(dragHighlightBubble));
    r39 = DYMsg(r38, @selector(setCenter:), 0);
    r40 = DYMsg(self, @selector(dragHighlightBubble));
    r41 = DYMsg(r40, @selector(setAlpha:), 0.0);
    r42 = DYCallSDK(CGAffineTransformMakeScale, r40, 0);
    r43 = DYMsg(self, @selector(dragHighlightBubble));
    r44 = DYMsg(r43, @selector(setTransform:), &local_0x40);
    r45 = DYMsg(self, @selector(slotIndexForPointY:), &local_0x40);
    r46 = DYMsg(self, @selector(setHoverSlotIndex:), -1);
    r47 = DYMsg(self, @selector(applyHoverSlotVisual:animated:), r45, 1);
    r48 = DYMsg(objc_getClass("UIView"), @selector(animateWithDuration:delay:usingSpringWithDamping:initialSpringVelocity:options:animations:completion:), 6, &local_0x8, 0, v5, v6, v7, 0x5c0000);

label_0x48a578: ;
    return;

label_0x48a598: ;
    r49 = hook_or_fn_0x45c7f0();
    if (!r49) goto label_0x48a5a8;
    goto label_0x48a3f8;
    r50 = hook_or_fn_0x457224(self);
    goto label_0x48a3f8;

label_0x48a39c: ;
label_0x48a5a8: ;
    return;
}

// [0x48a5b4..0x48a714]
- (void)updateInteractiveSlideAtY:(double)updateInteractiveSlideAtY velocityY:(double)velocityY {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11;
    DYVal local_0x8;
    DYVal v2, v29, v5, v6;
    r1 = DYMsg(self, @selector(isDraggingSelect));
    if (!(r1 & 1)) goto label_0x48a6f8;
    r2 = DYMsg(self, @selector(clampedIndicatorCenterY:outRubberBand:), (v29 - 0x38), velocityY);
    r3 = DYMsg(self, @selector(capsuleGlass));
    r4 = DYMsg(r3, @selector(bounds));
    r5 = DYCallSDK(CGRectGetMidX, r4, (v29 - 0x38), velocityY);
    r6 = DYMsg(self, @selector(setDragRubberBandY:), (v29 - 0x38));
    r7 = DYCallSDK(CGAffineTransformMakeScale, r6, (v29 - 0x38), velocityY);
    r8 = DYMsg(objc_getClass("UIView"), @selector(animateWithDuration:delay:options:animations:completion:), 0x20006, &local_0x8, 0, v5, v6);
    r9 = DYMsg(self, @selector(slotIndexForPointY:), 0x20006);
    r10 = DYMsg(self, @selector(hoverSlotIndex));
    if (r9 == r10) goto label_0x48a6e4;
    r11 = DYMsg(self, @selector(applyHoverSlotVisual:animated:), r9, 1);

label_0x48a6e4: ;
    return;
    DYMsg(self, @selector(beginInteractiveSlideAtY:), v2);
    return;

label_0x48a6f8: ;
    return;
}

// [0x48a714..0x48a8d8]
- (void)endInteractiveSlideAndCommit:(BOOL)endInteractiveSlideAndCommit {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12, r13, r14, r15, r16;
    DYVal r17, r18, r19, r20, r21, r22, r23, r24, r25, r26, r27, r28;
    DYVal local_0x0, local_0x28;
    DYVal v30, v5, v6, v7;
    r1 = DYMsg(self, @selector(isDraggingSelect));
    if (!r1) goto label_0x48a8d0;
    r2 = DYMsg(self, @selector(hoverSlotIndex));
    r3 = DYMsg(self, @selector(setIsDraggingSelect:), 0);
    r4 = DYMsg(self, @selector(setHoverSlotIndex:), -1);
    r5 = DYMsg(self, @selector(setDragRubberBandY:), -1);
    r6 = DYMsg(self, @selector(capsuleGlass));
    r7 = DYMsg(r6, @selector(bounds));
    r8 = DYCallSDK(CGRectGetMidX, r7, v30, -1);
    r9 = DYMsg(self, @selector(dragHighlightBubble));
    r10 = DYMsg(r9, @selector(center));
    if (((r2 >> 63) & 1)) goto label_0x48a7e4;
    r11 = DYMsg(self, @selector(slotButtons));
    r12 = DYMsg(r11, @selector(count));
    if (r2 >= r12) goto label_0x48a7e4;
    r13 = DYMsg(self, @selector(slotButtons));
    r14 = DYMsg(r13, @selector(objectAtIndexedSubscript:), r2);
    r15 = DYMsg(r14, @selector(frame));
    r16 = DYCallSDK(CGRectGetMidY, r15, v30, r2);
    r17 = DYMsg(objc_getClass("UIView"), @selector(animateWithDuration:delay:usingSpringWithDamping:initialSpringVelocity:options:animations:completion:), 6, &local_0x28, &local_0x0, v5, v6, v7, 0x5c0000);
    if (!endInteractiveSlideAndCommit) goto label_0x48a890;
    if (((r2 >> 63) & 1)) goto label_0x48a890;
    r18 = DYMsg(self, @selector(slotButtons));
    r19 = DYMsg(r18, @selector(count));
    if (r2 >= r19) goto label_0x48a890;
    r20 = DYMsg(self, @selector(slotButtons));
    r21 = DYMsg(r20, @selector(objectAtIndexedSubscript:), r2);
    r22 = DYMsg(r21, @selector(tag));
    r23 = DYMsg(self, @selector(triggerSlotID:), r22);
    goto label_0x48a8c4;

label_0x48a890: ;
    r24 = hook_or_fn_0x45bd90();
    r25 = hook_or_fn_0x464340(r24);
    r26 = hook_or_fn_0x45c7b8(r25);
    r27 = DYMsg(self, @selector(updateSlotIconsWithStyle:badgeText:insHome:overrideIndex:), r24, ((r25 == 0) ? DYVal(@"" ) : DYVal(r25)), r26, -1);
    r28 = DYMsg(self, @selector(resetAutoCollapseTimer));

label_0x48a8d0: ;
    return;

label_0x48a7e4: ;
label_0x48a8c4: ;
    return;
}

// [0x48a8d8..0x48a970]
- (void)handleSlidePan:(id)handleSlidePan {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10;
    DYVal v3;
    r1 = DYMsg(self, @selector(capsuleGlass));
    r2 = DYMsg(handleSlidePan, @selector(locationInView:), r1);
    r3 = DYMsg(self, @selector(capsuleGlass));
    r4 = DYMsg(handleSlidePan, @selector(velocityInView:), r3);
    r5 = DYMsg(handleSlidePan, @selector(state));
    if (r5 != 1) goto label_0x48a940;
    r6 = DYMsg(self, @selector(beginInteractiveSlideAtY:), r3);
    goto label_0x48a964;
    r7 = DYMsg(handleSlidePan, @selector(state));
    if (r7 != 2) goto label_0x48a958;
    r8 = DYMsg(self, @selector(updateInteractiveSlideAtY:velocityY:), r3, v3);
    goto label_0x48a964;
    r9 = DYMsg(handleSlidePan, @selector(state));
    r10 = DYMsg(self, @selector(endInteractiveSlideAndCommit:), (r9 == 3));

label_0x48a964: ;
    return;

label_0x48a940: ;
label_0x48a958: ;
    return;
}

// [0x48a970..0x48aa18]
- (void)handleLongPressSlide:(id)handleLongPressSlide {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10;
    DYVal v2, v3;
    r1 = DYMsg(self, @selector(capsuleGlass));
    r2 = DYMsg(handleLongPressSlide, @selector(locationInView:), r1);
    r3 = DYMsg(handleLongPressSlide, @selector(state));
    if (r3 != 1) goto label_0x48a9c4;
    r4 = DYMsg(self, @selector(beginInteractiveSlideAtY:), r1);

label_0x48a9b8: ;
    return;
    r5 = DYMsg(handleLongPressSlide, @selector(state));
    r6 = DYMsg(self, @selector(slidePanGesture));
    r7 = DYMsg(r6, @selector(state));
    if (r5 != 2) goto label_0x48aa00;
    if (r7 == 2) goto label_0x48a9b8;
    r8 = DYMsg(self, @selector(updateInteractiveSlideAtY:velocityY:), v2, v3);
    goto label_0x48a9b8;

label_0x48aa00: ;
    if (r7 == 2) goto label_0x48a9b8;
    r9 = DYMsg(handleLongPressSlide, @selector(state));
    r10 = DYMsg(self, @selector(endInteractiveSlideAndCommit:), (r9 == 3));
    goto label_0x48a9b8;

label_0x48a9c4: ;
    return;
}

// [0x48aa18..0x48aad8]
- (NSInteger)slotIndexForPointY:(double)slotIndexForPointY {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8;
    r1 = DYMsg(self, @selector(slotButtons));
    r2 = DYMsg(r1, @selector(count));
    if (!r2) goto label_0x48aabc;

label_0x48aa54: ;
    r3 = DYMsg(self, @selector(slotButtons));
    r4 = DYMsg(r3, @selector(count));
    if (0 >= r4) goto label_0x48aac0;
    r5 = DYMsg(self, @selector(slotButtons));
    r6 = DYMsg(r5, @selector(objectAtIndexedSubscript:), 0);
    r7 = DYMsg(r6, @selector(frame));
    r8 = DYCallSDK(CGRectGetMidY, r7, 0);
    goto label_0x48aa54;

label_0x48aabc: ;

label_0x48aac0: ;
    return -1;
}

// [0x48aad8..0x48ca40] // Keys: DYInsDockCustomIconsEnabled, DYInsDuoDockOrder, DYInsDuoExtraBtnPosition, DYInsDuoExtraSearchBtn
- (void)rebuildAndSync {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12, r13, r14, r15, r16;
    DYVal r17, r18, r19, r20, r21, r22, r23, r24, r25, r26, r27, r28, r29, r30, r31, r32;
    DYVal r33, r34, r35, r36, r37, r38, r39, r40, r41, r42, r43, r44, r45, r46, r47, r48;
    DYVal r49, r50, r51, r52, r53, r54, r55, r56, r57, r58, r59, r60, r61, r62, r63, r64;
    DYVal r65, r66, r67, r68, r69, r70, r71, r72, r73, r74, r75, r76, r77, r78, r79, r80;
    DYVal r81, r82, r83, r84, r85, r86, r87, r88, r89, r90, r91, r92, r93, r94, r95, r96;
    DYVal r97, r98, r99, r100, r101, r102, r103, r104, r105, r106, r107, r108, r109, r110, r111, r112;
    DYVal r113, r114, r115, r116, r117, r118, r119, r120, r121, r122, r123, r124, r125, r126, r127, r128;
    DYVal r129, r130, r131, r132, r133, r134, r135, r136, r137, r138, r139, r140, r141, r142, r143, r144;
    DYVal r145, r146, r147, r148, r149, r150, r151, r152, r153, r154, r155, r156, r157, r158, r159, r160;
    DYVal r161, r162, r163, r164, r165, r166, r167, r168, r169, r170, r171, r172, r173, r174, r175, r176;
    DYVal r177, r178, r179, r180, r181, r182, r183, r184, r185, r186, r187, r188, r189, r190, r191, r192;
    DYVal r193, r194, r195, r196, r197, r198, r199, r200, r201, r202, r203, r204, r205, r206, r207, r208;
    DYVal r209, r210, r211, r212, r213, r214, r215, r216, r217, r218, r219, r220, r221, r222, r223, r224;
    DYVal r225, r226, r227, r228, r229, r230, r231, r232, r233, r234, r235, r236, r237, r238, r239, r240;
    DYVal r241, r242, r243, r244, r245, r246, r247, r248, r249, r250, r251, r252, r253, r254, r255, r256;
    DYVal r257, r258, r259, r260, r261, r262, r263, r264, r265, r266, r267, r268, r269, r270, r271, r272;
    DYVal r273, r274, r275, r276, r277, r278, r279, r280, r281, r282, r283, r284, r285, r286, r287, r288;
    DYVal r289, r290, r291, r292, r293, r294, r295, r296, r297, r298, r299, r300, r301, r302, r303, r304;
    DYVal r305, r306, r307, r308, r309, r310, r311, r312, r313, r314, r315, r316, r317, r318, r319, r320;
    DYVal r321, r322, r323, r324, r325, r326, r327, r328, r329, r330, r331, r332, r333, r334, r335, r336;
    DYVal r337, r338, r339, r340, r341, r342, r343, r344, r345, r346, r347, r348, r349, r350, r351, r352;
    DYVal r353, r354, r355, r356, r357, r358, r359, r360, r361, r362, r363, r364, r365, r366, r367, r368;
    DYVal r369, r370, r371, r372, r373, r374, r375, r376, r377, r378, r379, r380, r381, r382, r383, r384;
    DYVal r385, r386, r387, r388, r389, r390, r391, r392, r393, r394, r395, r396, r397, r398, r399, r400;
    DYVal r401, r402, r403, r404, r405, r406, r407, r408, r409, r410, r411, r412, r413, r414, r415, r416;
    DYVal r417, r418, r419, r420, r421, r422, r423;
    DYVal local_0x150, local_0x190, local_0x2c0, local_0x330, local_0x370, local_0x390, local_0x410, local_0x490, local_0x510, local_0x540;
    DYVal stack_chk_guard, v0, v2, v3, v4, v5, v8, v9;
    double d0 = 0.0, d1 = 0.0, d14 = 0.0, d2 = 0.0, d3 = 0.0;
    r1 = hook_or_fn_0x493138(@"DYInsDuoDockOrder", @[@"home", @"friends", @"publish", @"message", @"me"]);
    r2 = DYMsg(objc_getClass("NSMutableArray"), @selector(array));
    r3 = DYMsg(r1, @selector(countByEnumeratingWithState:objects:count:), &local_0x330, &local_0x540, 16);
    if (!r3) goto label_0x48acb4;

label_0x48ab88: ;

label_0x48ab8c: ;
    if ((*DYVal(v8)) == @selector(iconOnlyMode)) goto label_0x48aba0;
    r4 = DYCallSDK(objc_enumerationMutation, r1);

label_0x48aba0: ;
    r5 = DYMsg(v8[0], @selector(isEqualToString:), @"home");
    if (!r5) goto label_0x48abc4;
    r6 = hook_or_fn_0x493300(r5, @"home");
    if (!r6) goto label_0x48ac64;
    r7 = DKPrefBool(@"DYInsXStyleHideDockHome", @"home");
    if (!r7) goto label_0x48ac64;
    r8 = DYMsg(v8[0], @selector(isEqualToString:), @"friends");
    if (!r8) goto label_0x48abe8;
    r9 = hook_or_fn_0x493300(r8, @"friends");
    if (!r9) goto label_0x48ac6c;
    r10 = DKPrefBool(@"DYInsXStyleHideDockFriends", @"friends");
    if (!r10) goto label_0x48ac6c;
    r11 = DYMsg(v8[0], @selector(isEqualToString:), @"publish");
    if (!r11) goto label_0x48ac0c;
    r12 = hook_or_fn_0x493300(r11, @"publish");
    if (!r12) goto label_0x48ac78;
    r13 = DKPrefBool(@"DYInsXStyleHideDockPublish", @"publish");
    if (!r13) goto label_0x48ac78;
    r14 = DYMsg(v8[0], @selector(isEqualToString:), @"message");
    if (!r14) goto label_0x48ac2c;
    r15 = hook_or_fn_0x493300(r14, @"message");
    if (!r15) goto label_0x48ac84;
    r16 = DKPrefBool(@"DYInsXStyleHideDockMessage", @"message");
    if (!r16) goto label_0x48ac84;

label_0x48ac2c: ;
    r17 = DYMsg(v8[0], @selector(isEqualToString:), @"me");
    if (!r17) goto label_0x48ac94;
    r18 = hook_or_fn_0x493300(r17, @"me");
    if (!r18) goto label_0x48ac58;
    r19 = DKPrefBool(@"DYInsXStyleHideDockMe", @"me");
    if ((r19 & 1)) goto label_0x48ac94;

label_0x48ac58: ;
    goto label_0x48ac8c;

label_0x48ac64: ;
    goto label_0x48ac8c;

label_0x48ac6c: ;
    goto label_0x48ac8c;

label_0x48ac78: ;
    goto label_0x48ac8c;

label_0x48ac84: ;

label_0x48ac8c: ;
    r20 = DYMsg(r2, @selector(addObject:), v2);
    if ((0 + 1) < r3) goto label_0x48ab8c;
    r21 = DYMsg(r1, @selector(countByEnumeratingWithState:objects:count:), &local_0x330, &local_0x540, 16);
    if (r21) goto label_0x48ab88;
    r22 = DYMsg(self, @selector(window));
    if (!r22) goto label_0x48acdc;
    goto label_0x48acf4;
    r23 = DYMsg(objc_getClass("DAIVideoExtractor"), @selector(activeKeyWindow));
    r24 = hook_or_fn_0x45bfb4(r22, &local_0x330, &local_0x540);
    r25 = DYMsg(objc_getClass("NSUserDefaults"), @selector(standardUserDefaults));
    r26 = DYMsg(r25, @selector(objectForKey:), @"DYInsDuoExtraBtnPosition");
    if (!r26) goto label_0x48ad4c;
    r27 = DYMsg(r25, @selector(integerForKey:), @"DYInsDuoExtraBtnPosition");
    goto label_0x48ad50;

label_0x48ad4c: ;

label_0x48ad50: ;
    r28 = DYMsg(objc_getClass("NSUserDefaults"), @selector(standardUserDefaults));
    r29 = DYMsg(r28, @selector(boolForKey:), @"DYInsDuoExtraSearchBtn");
    if (!r23) goto label_0x48adb8;
    r30 = DYMsg(r2, @selector(count));
    if (!((r30 != 0) & 1)) goto label_0x48adb8;
    r31 = hook_or_fn_0x45c7b8(r30, @"DYInsDuoExtraSearchBtn");
    if (!r31) goto label_0x48adc4;
    r32 = hook_or_fn_0x41a3c0(r31, @"DYInsDuoExtraSearchBtn");
    if (!(r32 & 1)) goto label_0x48ae40;
    goto label_0x48aefc;

label_0x48adb8: ;
    r33 = DYMsg(self, @selector(setHidden:), 1);
    goto label_0x48c9d0;

label_0x48adc4: ;

label_0x48ae00: ;
    if (0 == 4) goto label_0x48ae38;
    if (!&local_0x510[0]) goto label_0x48ae30;
    r34 = hook_or_fn_0x463fbc(&local_0x510[0], @"status");
    r35 = DYMsg(r34, @selector(longLongValue));
    if (r35 == 2) goto label_0x48aec0;

label_0x48ae30: ;
    goto label_0x48ae00;

label_0x48ae38: ;
    goto label_0x48aee0;
    if (!(*DYVal(0x890590))) goto label_0x48ae7c;
    r36 = hook_or_fn_0x463fbc((*DYVal(0x890590)), @"status");
    r37 = DYMsg(r36, @selector(longLongValue));
    if (r37 == 2) goto label_0x48ca34;
    if (!(*DYVal(0x8905a0))) goto label_0x48c9f0;
    r38 = hook_or_fn_0x463fbc((*DYVal(0x8905a0)), @"status");
    r39 = DYMsg(r38, @selector(longLongValue));
    if (r39 != 2) goto label_0x48c9f0;
    goto label_0x48aefc;

label_0x48aec0: ;

label_0x48aee0: ;

label_0x48aee8: ;
    if ((24 - 8) != -8) goto label_0x48aee8;

label_0x48aefc: ;
    r40 = hook_or_fn_0x45bd90();
    r41 = hook_or_fn_0x45bdcc(r40);
    if (r39 != 2) goto label_0x48af38;
    r42 = DYMsg(self, @selector(isHidden));
    if (!(r42 & 1)) goto label_0x48af50;
    if (g_data_0x88bf3e) goto label_0x48af40;
    goto label_0x48afc4;

label_0x48af38: ;
    if (!(g_data_0x88bf3e & 1)) goto label_0x48afc4;

label_0x48af40: ;
    r43 = DYMsg(g_data_0x890ed0, @selector(stopDeviceMotionUpdates));
    g_data_0x88bf3e = 0;
    goto label_0x48afc4;

label_0x48af50: ;
    if ((v8 & 1)) goto label_0x48afc4;
    if (g_data_0x890ed0) goto label_0x48af78;
    r44 = DYMsg(objc_getClass("CMMotionManager"), @selector(new));
    g_data_0x890ed0 = r44;

label_0x48af78: ;
    r45 = DYMsg(v0, @selector(isDeviceMotionAvailable));
    if (!r45) goto label_0x48afc4;
    r46 = DYMsg(g_data_0x890ed0, @selector(setDeviceMotionUpdateInterval:), v2);
    g_data_0x88bf3e = 1;
    r47 = DYMsg(objc_getClass("NSOperationQueue"), @selector(mainQueue));
    r48 = DYMsg(g_data_0x890ed0, @selector(startDeviceMotionUpdatesToQueue:withHandler:), r47, __global_block_0x4934e8);

label_0x48afc4: ;
    r49 = hook_or_fn_0x45be44();
    r50 = hook_or_fn_0x45bec4(r49);
    r51 = hook_or_fn_0x45bf40(r50);
    r52 = hook_or_fn_0x45c7b8(r51);
    r53 = hook_or_fn_0x464340(r52);
    r54 = hook_or_fn_0x46a44c(r53);
    r55 = hook_or_fn_0x45c014(r54);
    r56 = DYMsg(r23, @selector(bounds));
    r57 = DYCallSDK(CGRectGetWidth, r56);
    r58 = DYMsg(r23, @selector(bounds));
    r59 = DYCallSDK(CGRectGetHeight, r58);
    r60 = DYMsg(r23, @selector(safeAreaInsets));
    r61 = DYMsg(r2, @selector(count));
    if (!r61) goto label_0x48b0a0;
    r62 = DYMsg(r2, @selector(count));
    goto label_0x48b0a4;

label_0x48b0a0: ;

label_0x48b0a4: ;
    r63 = DYMsg(r23, @selector(safeAreaInsets));
    r64 = DYMsg(r2, @selector(componentsJoinedByString:), @",");
    r65 = DYMsg(objc_getClass("NSString"), @selector(stringWithFormat:), @"%@|%ld|%ld|%ld|%d|%ld|%ld|%d|%ld|%d|%.2.0f|%.0.0f,%.0.0f|%.0.0f,%.0.0f|%@|%@|%llu");
    r66 = DYMsg(self, @selector(glassReady));
    if (!r66) goto label_0x48b2a4;
    r67 = DYMsg(self, @selector(lastSyncSignature));
    r68 = DYMsg(r65, @selector(isEqualToString:), r67);
    if (!(r68 & 1)) goto label_0x48b29c;
    r69 = DYMsg(self, @selector(slotButtons));
    r70 = DYMsg(r69, @selector(count));
    r71 = DYMsg(r2, @selector(count));
    if (r70 != r71) goto label_0x48b2a4;
    if (r55) goto label_0x48b28c;
    r72 = DYMsg(self, @selector(isIdleCollapsed));
    if (!r72) goto label_0x48b28c;
    r73 = DYMsg(self, @selector(setIdleCollapsed:animated:), 0, 1);

label_0x48b28c: ;
    r74 = DYMsg(self, @selector(fetchMyAvatarIfNeeded));
    goto label_0x48c9c0;
    r75 = DYMsg(self, @selector(setLastSyncSignature:), r65);
    r76 = DYMsg(self, @selector(bounds));
    r77 = DYCallSDK(CGRectGetHeight, r76, r65);
    if (d0 <= d14) goto label_0x48b2c8;
    goto label_0x48b2e0;

label_0x48b2c8: ;
    r78 = DYMsg(self, @selector(expandedCapsuleFrame));
    r79 = DYCallSDK(CGRectGetHeight, r78);

label_0x48b2e0: ;
    r80 = DYMsg(self, @selector(setTransform:), &local_0x510);
    r81 = DYMsg(self, @selector(setBounds:), &local_0x510);
    r82 = DYMsg(self, @selector(setCenter:), &local_0x510);
    r83 = DYCallSDK(CGAffineTransformMakeScale, r82, &local_0x510);
    r84 = DYMsg(self, @selector(setTransform:), &local_0x510);
    r85 = DYMsg(self, @selector(setExpandedExtraFrame:), &local_0x510);
    r86 = DYMsg(self, @selector(setExpandedSearchFrame:), &local_0x510);
    if (!((r53 == 0) ? DYVal(@"" ) : DYVal(r53))) goto label_0x48b3cc;
    if (!r29) goto label_0x48b39c;
    r87 = DYMsg(self, @selector(setExpandedSearchFrame:), &local_0x510);

label_0x48b39c: ;
    if (r24 == 3) goto label_0x48b43c;
    r88 = DYMsg(self, @selector(setExpandedExtraFrame:), v2);
    goto label_0x48b440;
    r89 = DYMsg(self, @selector(setExpandedCapsuleFrame:), v2);
    if (r24 == 3) goto label_0x48b418;
    r90 = DYMsg(self, @selector(setExpandedExtraFrame:), v2);

label_0x48b418: ;
    if (!r29) goto label_0x48b454;
    r91 = DYMsg(self, @selector(setExpandedSearchFrame:), v2);
    goto label_0x48b454;

label_0x48b43c: ;
    r92 = DYMsg(self, @selector(setExpandedCapsuleFrame:), v2);

label_0x48b454: ;
    if (!r55) goto label_0x48b474;
    r93 = DYMsg(r2, @selector(count));
    if (!r93) goto label_0x48b474;
    if (!g_data_0x88bf39) goto label_0x48b558;

label_0x48b474: ;
    r94 = DYMsg(self, @selector(isIdleCollapsed));
    if (!r94) goto label_0x48b558;
    r95 = DYMsg(self, @selector(setIsIdleCollapsed:), 0);
    r96 = DYMsg(self, @selector(collapsedAvatarIV));
    r97 = DYMsg(r96, @selector(setHidden:), 1);
    r98 = DYMsg(self, @selector(collapsedAvatarIV));
    r99 = DYMsg(r98, @selector(setAlpha:), 0.0);
    r100 = DYMsg(self, @selector(slotButtons));
    r101 = DYMsg(r100, @selector(countByEnumeratingWithState:objects:count:), &local_0x2c0, &local_0x490, 16);
    if (!r101) goto label_0x48b54c;

label_0x48b4f0: ;

label_0x48b4f4: ;
    if ((*DYVal(v8)) == (*DYVal(v8))) goto label_0x48b504;
    r102 = DYCallSDK(objc_enumerationMutation, r100);

label_0x48b504: ;
    r103 = DYMsg(v8[0], @selector(setAlpha:), 1);
    r104 = DYMsg(v8[0], @selector(setTransform:), &local_0x510);
    r105 = DYMsg(v8[0], @selector(setUserInteractionEnabled:), 1);
    if ((0 + 1) < r101) goto label_0x48b4f4;
    r106 = DYMsg(r100, @selector(countByEnumeratingWithState:objects:count:), &local_0x2c0, &local_0x490, 16);
    if (r106) goto label_0x48b4f0;

label_0x48b558: ;
    r107 = DYMsg(r2, @selector(count));
    r108 = DYMsg(self, @selector(capsuleGlass));
    r109 = DYMsg(r108, @selector(setHidden:), (r107 == 0));
    r110 = DYMsg(self, @selector(capsuleGlass));
    r111 = DYMsg(r110, @selector(setTransform:), &local_0x510);
    r112 = DYMsg(self, @selector(isIdleCollapsed));
    r113 = DYMsg(self, @selector(expandedCapsuleFrame));
    if (!r112) goto label_0x48b5fc;
    r114 = DYCallSDK(CGRectGetMinY, r113, &local_0x510);
    r115 = DYMsg(self, @selector(expandedCapsuleFrame));
    r116 = DYCallSDK(CGRectGetMaxY, r115, &local_0x510);
    r117 = DYCallSDK(CGRectGetWidth, r116, &local_0x510);
    r118 = DYCallSDK(CGRectGetHeight, r117, &local_0x510);
    r119 = DYMsg(self, @selector(capsuleGlass));
    r120 = DYMsg(r119, @selector(setBounds:), &local_0x510);
    r121 = DYCallSDK(CGRectGetMidX, r119, &local_0x510);
    r122 = DYCallSDK(CGRectGetMidY, r121, &local_0x510);
    r123 = DYMsg(self, @selector(capsuleGlass));
    r124 = DYMsg(r123, @selector(setCenter:), &local_0x510);
    r125 = DYMsg(self, @selector(window));
    if (!r125) goto label_0x48b744;
    r126 = DYMsg(self, @selector(capsuleGlass));
    r127 = DYMsg(r126, @selector(isHidden));
    if (!(r127 & 1)) goto label_0x48b6a0;
    goto label_0x48b744;

label_0x48b6a0: ;
    r128 = DYMsg(self, @selector(glassReady));
    if (!(v8 & 1)) goto label_0x48b704;

label_0x48b6b8: ;
    r129 = DYMsg(self, @selector(capsuleGlass));
    r130 = hook_or_fn_0x492394(r129, 1, 1);
    r131 = DYMsg(self, @selector(capsuleGlass));
    r132 = hook_or_fn_0x45f5ac(r131, 1, 1);
    r133 = DYMsg(self, @selector(setGlassReady:), 1);
    goto label_0x48b744;

label_0x48b704: ;
    r134 = DYMsg(self, @selector(capsuleGlass));
    r135 = DYMsg(r134, @selector(effect));
    if (!r135) goto label_0x48b6b8;
    if ((g_data_0x88bf39 & 1)) goto label_0x48b6b8;

label_0x48b744: ;
    r136 = DYMsg(self, @selector(extraCircleGlass));
    r137 = DYMsg(r136, @selector(setHidden:), (r24 == 3));
    if (r24 == 3) goto label_0x48bc7c;
    r138 = DYMsg(self, @selector(extraCircleGlass));
    r139 = DYMsg(r138, @selector(setTransform:), &local_0x510);
    r140 = DYMsg(self, @selector(expandedExtraFrame));
    r141 = DYCallSDK(CGRectGetWidth, r140, &local_0x510);
    r142 = DYMsg(self, @selector(expandedExtraFrame));
    r143 = DYCallSDK(CGRectGetHeight, r142, &local_0x510);
    r144 = DYMsg(self, @selector(extraCircleGlass));
    r145 = DYMsg(r144, @selector(setBounds:), &local_0x510);
    r146 = DYMsg(self, @selector(expandedExtraFrame));
    r147 = DYCallSDK(CGRectGetMidX, r146, &local_0x510);
    r148 = DYMsg(self, @selector(expandedExtraFrame));
    r149 = DYCallSDK(CGRectGetMidY, r148, &local_0x510);
    r150 = DYMsg(self, @selector(extraCircleGlass));
    r151 = DYMsg(r150, @selector(setCenter:), &local_0x510);
    r152 = DYMsg(self, @selector(isIdleCollapsed));
    r153 = DYMsg(self, @selector(extraCircleGlass));
    r154 = DYMsg(r153, @selector(setAlpha:), 1);
    r155 = DYMsg(self, @selector(isIdleCollapsed));
    r156 = DYMsg(self, @selector(extraCircleGlass));
    r157 = DYMsg(r156, @selector(setUserInteractionEnabled:), &local_0x510);
    r158 = DYMsg(self, @selector(extraCircleBtn));
    r159 = DYMsg(r158, @selector(setTransform:), &local_0x510);
    r160 = DYMsg(self, @selector(extraCircleGlass));
    r161 = DYMsg(r160, @selector(bounds));
    r162 = DYMsg(self, @selector(extraCircleBtn));
    r163 = DYMsg(r162, @selector(setFrame:), CGRectMake(CGAffineTransformIdentity[0x20], 0.0, d2, d3));
    r164 = DYMsg(self, @selector(window));
    if (!r164) goto label_0x48b944;
    r165 = DYMsg(self, @selector(extraGlassReady));
    if (!(r165 & 1)) goto label_0x48b91c;
    r166 = DYMsg(self, @selector(extraCircleGlass));
    r167 = DYMsg(r166, @selector(effect));
    if (!r167) goto label_0x48b920;
    goto label_0x48b944;

label_0x48b920: ;
    r168 = DYMsg(self, @selector(extraCircleGlass));
    r169 = hook_or_fn_0x492394(r168, 1, 1);
    r170 = DYMsg(self, @selector(setExtraGlassReady:), 1);

label_0x48b944: ;
    r171 = DYMsg(objc_getClass("NSUserDefaults"), @selector(standardUserDefaults));
    r172 = DYMsg(r171, @selector(boolForKey:), @"DYInsDockCustomIconsEnabled");
    if (!r172) goto label_0x48b9c0;
    r173 = hook_or_fn_0x492c50(@"dock_fab", @"DYInsDockCustomIconsEnabled");
    if (!r173) goto label_0x48b9c0;
    r174 = DYCallSDK(UIGraphicsBeginImageContextWithOptions, 0, @"DYInsDockCustomIconsEnabled");
    r175 = DYMsg(r173, @selector(drawInRect:), @"DYInsDockCustomIconsEnabled");
    r176 = DYCallSDK(UIGraphicsGetImageFromCurrentImageContext, r175, @"DYInsDockCustomIconsEnabled");
    r177 = DYMsg(r176, @selector(imageWithRenderingMode:), 1);
    r178 = DYCallSDK(UIGraphicsEndImageContext, r176, 1);
    goto label_0x48bab4;

label_0x48b9c0: ;
    if (@selector(iconOnlyMode) != 2) goto label_0x48ba5c;
    r179 = DYMsg(objc_getClass("UIGraphicsImageRendererFormat"), @selector(preferredFormat));
    r180 = DYMsg(r179, @selector(setOpaque:), 0);
    r181 = DYMsg(DYMsg(objc_getClass("UIGraphicsImageRenderer"), @selector(alloc)), @selector(initWithSize:format:), r179, v3);
    r182 = DYMsg(r181, @selector(imageWithActions:), &local_0x510);
    r183 = DYMsg(r182, @selector(imageWithRenderingMode:), 2);
    goto label_0x48bab0;

label_0x48ba5c: ;
    r184 = DYMsg(r182[0xe98], @selector(configurationWithPointSize:weight:), 6, v3);
    r185 = DYMsg(objc_getClass("UIImage"), @selector(systemImageNamed:withConfiguration:), ((@selector(iconOnlyMode) == 1) ? @"slider.horizontal.3" : @"magnifyingglass"), r184);
    r186 = DYMsg(self, @selector(extraCircleBtn));
    r187 = DYMsg(r186, @selector(setImage:forState:), r185, 0);
    r188 = DYMsg(objc_getClass("UIColor"), @selector(clearColor));
    r189 = DYMsg(self, @selector(extraCircleBtn));
    r190 = DYMsg(r189, @selector(setBackgroundColor:), r188);
    r191 = DYMsg(objc_getClass("UIColor"), @selector(whiteColor));
    r192 = DYMsg(self, @selector(extraCircleBtn));
    r193 = DYMsg(r192, @selector(setTintColor:), r191);
    r194 = DYMsg(objc_getClass("UIColor"), @selector(blackColor));
    r195 = DYMsg(r194, @selector(CGColor));
    r196 = DYMsg(self, @selector(extraCircleBtn));
    r197 = DYMsg(r196, @selector(imageView));
    r198 = DYMsg(r197, @selector(layer));
    r199 = DYMsg(r198, @selector(setShadowColor:), r195);
    r200 = DYMsg(self, @selector(extraCircleBtn));
    r201 = DYMsg(r200, @selector(imageView));
    r202 = DYMsg(r201, @selector(layer));
    r203 = DYMsg(r202, @selector(setShadowOpacity:), r195);
    r204 = DYMsg(self, @selector(extraCircleBtn));
    r205 = DYMsg(r204, @selector(imageView));
    r206 = DYMsg(r205, @selector(layer));
    r207 = DYMsg(r206, @selector(setShadowRadius:), r195);
    r208 = DYMsg(self, @selector(extraCircleBtn));
    r209 = DYMsg(r208, @selector(imageView));
    r210 = DYMsg(r209, @selector(layer));
    r211 = DYMsg(r210, @selector(setShadowOffset:), r195);

label_0x48bc7c: ;
    r212 = DYMsg(self, @selector(extraSearchGlass));
    r213 = DYMsg(r212, @selector(setHidden:), r208);
    if ((r208 & 1)) goto label_0x48c0e4;
    r214 = DYMsg(self, @selector(extraSearchGlass));
    r215 = DYMsg(r214, @selector(setTransform:), &local_0x510);
    r216 = DYMsg(self, @selector(expandedSearchFrame));
    r217 = DYCallSDK(CGRectGetWidth, r216, &local_0x510);
    r218 = DYMsg(self, @selector(expandedSearchFrame));
    r219 = DYCallSDK(CGRectGetHeight, r218, &local_0x510);
    r220 = DYMsg(self, @selector(extraSearchGlass));
    r221 = DYMsg(r220, @selector(setBounds:), &local_0x510);
    r222 = DYMsg(self, @selector(expandedSearchFrame));
    r223 = DYCallSDK(CGRectGetMidX, r222, &local_0x510);
    r224 = DYMsg(self, @selector(expandedSearchFrame));
    r225 = DYCallSDK(CGRectGetMidY, r224, &local_0x510);
    r226 = DYMsg(self, @selector(extraSearchGlass));
    r227 = DYMsg(r226, @selector(setCenter:), &local_0x510);
    r228 = DYMsg(self, @selector(isIdleCollapsed));
    r229 = DYMsg(self, @selector(extraSearchGlass));
    r230 = DYMsg(r229, @selector(setAlpha:), 1);
    r231 = DYMsg(self, @selector(isIdleCollapsed));
    r232 = DYMsg(self, @selector(extraSearchGlass));
    r233 = DYMsg(r232, @selector(setUserInteractionEnabled:), &local_0x510);
    r234 = DYMsg(self, @selector(extraSearchBtn));
    r235 = DYMsg(r234, @selector(setTransform:), &local_0x510);
    r236 = DYMsg(self, @selector(extraSearchGlass));
    r237 = DYMsg(r236, @selector(bounds));
    r238 = DYMsg(self, @selector(extraSearchBtn));
    r239 = DYMsg(r238, @selector(setFrame:), CGRectMake(CGAffineTransformIdentity[0x20], 0.0, d2, d3));
    r240 = DYMsg(self, @selector(window));
    if (!r240) goto label_0x48be70;
    r241 = DYMsg(self, @selector(extraSearchGlassReady));
    if (!(r241 & 1)) goto label_0x48be48;
    r242 = DYMsg(self, @selector(extraSearchGlass));
    r243 = DYMsg(r242, @selector(effect));
    if (!r243) goto label_0x48be4c;
    goto label_0x48be70;

label_0x48be4c: ;
    r244 = DYMsg(self, @selector(extraSearchGlass));
    r245 = hook_or_fn_0x492394(r244, 1, 1);
    r246 = DYMsg(self, @selector(setExtraSearchGlassReady:), 1);

label_0x48be70: ;
    r247 = DYMsg(objc_getClass("NSUserDefaults"), @selector(standardUserDefaults));
    r248 = DYMsg(r247, @selector(boolForKey:), @"DYInsDockCustomIconsEnabled");
    if (!r248) goto label_0x48bee4;
    r249 = hook_or_fn_0x492c50(@"dock_search", @"DYInsDockCustomIconsEnabled");
    if (!r249) goto label_0x48bee4;
    r250 = DYCallSDK(UIGraphicsBeginImageContextWithOptions, 0, @"DYInsDockCustomIconsEnabled");
    r251 = DYMsg(r249, @selector(drawInRect:), @"DYInsDockCustomIconsEnabled");
    r252 = DYCallSDK(UIGraphicsGetImageFromCurrentImageContext, r251, @"DYInsDockCustomIconsEnabled");
    r253 = DYMsg(r252, @selector(imageWithRenderingMode:), 1);
    r254 = DYCallSDK(UIGraphicsEndImageContext, r252, 1);
    goto label_0x48bf20;
    r255 = DYMsg(r182[0xe98], @selector(configurationWithPointSize:weight:), 6, v3);
    r256 = DYMsg(objc_getClass("UIImage"), @selector(systemImageNamed:withConfiguration:), @"magnifyingglass", r255);
    r257 = DYMsg(self, @selector(extraSearchBtn));
    r258 = DYMsg(r257, @selector(setImage:forState:), r256, 0);
    r259 = DYMsg(objc_getClass("UIColor"), @selector(clearColor));
    r260 = DYMsg(self, @selector(extraSearchBtn));
    r261 = DYMsg(r260, @selector(setBackgroundColor:), r259);
    r262 = DYMsg(objc_getClass("UIColor"), @selector(whiteColor));
    r263 = DYMsg(self, @selector(extraSearchBtn));
    r264 = DYMsg(r263, @selector(setTintColor:), r262);
    r265 = DYMsg(objc_getClass("UIColor"), @selector(blackColor));
    r266 = DYMsg(r265, @selector(CGColor));
    r267 = DYMsg(self, @selector(extraSearchBtn));
    r268 = DYMsg(r267, @selector(imageView));
    r269 = DYMsg(r268, @selector(layer));
    r270 = DYMsg(r269, @selector(setShadowColor:), r266);
    r271 = DYMsg(self, @selector(extraSearchBtn));
    r272 = DYMsg(r271, @selector(imageView));
    r273 = DYMsg(r272, @selector(layer));
    r274 = DYMsg(r273, @selector(setShadowOpacity:), r266);
    r275 = DYMsg(self, @selector(extraSearchBtn));
    r276 = DYMsg(r275, @selector(imageView));
    r277 = DYMsg(r276, @selector(layer));
    r278 = DYMsg(r277, @selector(setShadowRadius:), r266);
    r279 = DYMsg(self, @selector(extraSearchBtn));
    r280 = DYMsg(r279, @selector(imageView));
    r281 = DYMsg(r280, @selector(layer));
    r282 = DYMsg(r281, @selector(setShadowOffset:), r266);

label_0x48c0e4: ;
    r283 = DYMsg(self, @selector(slotIDs));
    r284 = DYMsg(r2, @selector(isEqualToArray:), r283);
    if ((r284 & 1)) goto label_0x48c910;
    r285 = DYMsg(self, @selector(capsuleGlass));
    r286 = DYMsg(r285, @selector(contentView));
    r287 = DYMsg(r286, @selector(subviews));
    r288 = DYMsg(r287, @selector(copy));
    r289 = DYMsg(r288, @selector(countByEnumeratingWithState:objects:count:), &local_0x190, &local_0x410, 16);
    if (!r289) goto label_0x48c19c;

label_0x48c168: ;

label_0x48c16c: ;
    if ((*DYVal(v8)) == (*DYVal(v8))) goto label_0x48c17c;
    r290 = DYCallSDK(objc_enumerationMutation, r288);

label_0x48c17c: ;
    r291 = DYMsg(v8[0], @selector(removeFromSuperview));
    if ((0 + 1) < r289) goto label_0x48c16c;
    r292 = DYMsg(r288, @selector(countByEnumeratingWithState:objects:count:), &local_0x190, &local_0x410, 16);
    if (r292) goto label_0x48c168;

label_0x48c19c: ;
    r293 = DYMsg(self, @selector(slotButtons));
    r294 = DYMsg(r293, @selector(removeAllObjects));
    r295 = DYMsg(self, @selector(iconBgViews));
    r296 = DYMsg(r295, @selector(removeAllObjects));
    r297 = DYMsg(r2, @selector(mutableCopy));
    r298 = DYMsg(self, @selector(setSlotIDs:), r297);
    r299 = DYMsg(self, @selector(setMeAvatarIV:), 0);
    r300 = DYMsg(self, @selector(setMsgBadgeLbl:), 0);
    r301 = DYMsg(self, @selector(setFriendBadgeLbl:), 0);
    r302 = DYMsg(self, @selector(capsuleGlass));
    r303 = DYMsg(r302, @selector(contentView));
    r304 = DYMsg(self, @selector(dragHighlightBubble));
    r305 = DYMsg(r303, @selector(addSubview:), r304);
    r306 = DYMsg(r2, @selector(countByEnumeratingWithState:objects:count:), &local_0x150, &local_0x390, 16);
    if (!r306) goto label_0x48c8c0;

label_0x48c2fc: ;
    if ((*@selector(handleSlotTap:)) == (*DYVal(v9))) goto label_0x48c320;
    r307 = DYCallSDK(objc_enumerationMutation, r2);

label_0x48c320: ;
    r308 = DYMsg(v8[0], @selector(integerValue));
    r309 = DYMsg(objc_getClass("UIButton"), @selector(buttonWithType:), 0);
    r310 = DYMsg(r309, @selector(setFrame:), CGRectMake(0.0, d1, d2, d3));
    r311 = DYMsg(r309, @selector(setTag:), r308);
    r312 = DYMsg(self, @selector(isIdleCollapsed));
    r313 = DYMsg(r309, @selector(setAlpha:), 0.0);
    r314 = DYMsg(self, @selector(isIdleCollapsed));
    r315 = DYMsg(r309, @selector(setUserInteractionEnabled:), r308);
    r316 = DYMsg(r309, @selector(addTarget:action:forControlEvents:), self, @selector(handleSlotTap:), 64);
    r317 = DYMsg(DYMsg(objc_getClass("UIView"), @selector(alloc)), @selector(initWithFrame:), CGRectMake(6, 5, d2, d3));
    r318 = DYMsg(r317, @selector(layer));
    r319 = DYMsg(r318, @selector(setCornerRadius:), 18);
    r320 = DYMsg(r317, @selector(setUserInteractionEnabled:), 0);
    r321 = DYMsg(r317, @selector(setHidden:), 1);
    r322 = DYMsg(r309, @selector(addSubview:), r317);
    r323 = DYMsg(self, @selector(iconBgViews));
    r324 = DYMsg(r323, @selector(addObject:), r317);
    if (r308 != 1) goto label_0x48c4bc;
    r325 = DYMsg(DYMsg(objc_getClass("UILabel"), @selector(alloc)), @selector(initWithFrame:), CGRectMake(26, 6, 15, 14));
    r326 = DYMsg(objc_getClass("UIColor"), @selector(colorWithRed:green:blue:alpha:), r317, @selector(handleSlotTap:), 64, v5);
    r327 = DYMsg(r325, @selector(setBackgroundColor:), r326);
    r328 = DYMsg(objc_getClass("UIColor"), @selector(whiteColor));
    r329 = DYMsg(r325, @selector(setTextColor:), r328);
    r330 = DYMsg(objc_getClass("UIFont"), @selector(systemFontOfSize:weight:), r328, @selector(handleSlotTap:));
    r331 = DYMsg(r325, @selector(setFont:), r330);
    r332 = DYMsg(r325, @selector(setTextAlignment:), 1);
    r333 = DYMsg(r325, @selector(layer));
    r334 = DYMsg(r333, @selector(setCornerRadius:), 7);
    r335 = DYMsg(r325, @selector(setClipsToBounds:), 1);
    r336 = DYMsg(r325, @selector(setHidden:), 1);
    r337 = DYMsg(r325, @selector(setUserInteractionEnabled:), 0);
    r338 = DYMsg(r309, @selector(addSubview:), r325);
    if (r308 != 3) goto label_0x48c84c;
    r339 = DYMsg(self, @selector(setMsgBadgeLbl:), r325);
    goto label_0x48c850;

label_0x48c4bc: ;
    if (r308 != 4) goto label_0x48c854;
    r340 = DYMsg(DYMsg(objc_getClass("UIView"), @selector(alloc)), @selector(initWithFrame:), CGRectMake(7.5, 6.5, d2, d3));
    r341 = DYMsg(r340, @selector(setUserInteractionEnabled:), 0);
    r342 = DYMsg(r340, @selector(setHidden:), 1);
    r343 = DYMsg(objc_getClass("CAGradientLayer"), @selector(layer));
    r344 = DYMsg(r340, @selector(bounds));
    r345 = DYMsg(r343, @selector(setFrame:), CGRectMake(7.5, 6.5, d2, d3));
    r346 = DYMsg(objc_getClass("UIColor"), @selector(colorWithRed:green:blue:alpha:), 1, v3, v4, v5);
    r347 = DYMsg(r346, @selector(CGColor));
    r348 = DYMsg(objc_getClass("UIColor"), @selector(colorWithRed:green:blue:alpha:), 1, v3, v4, v5);
    r349 = DYMsg(r348, @selector(CGColor));
    r350 = DYMsg(objc_getClass("UIColor"), @selector(colorWithRed:green:blue:alpha:), 1, v3, v4, v5);
    r351 = DYMsg(r350, @selector(CGColor));
    r352 = DYMsg(objc_getClass("UIColor"), @selector(colorWithRed:green:blue:alpha:), 1, v3, v4, v5);
    r353 = DYMsg(r352, @selector(CGColor));
    r354 = DYMsg(objc_getClass("NSArray"), @selector(arrayWithObjects:count:), &local_0x370, 4);
    r355 = DYMsg(r343, @selector(setColors:), r354);
    r356 = DYMsg(r343, @selector(setStartPoint:), r354);
    r357 = DYMsg(r343, @selector(setEndPoint:), r354);
    r358 = DYMsg(objc_getClass("CAShapeLayer"), @selector(layer));
    r359 = DYMsg(r358, @selector(setLineWidth:), r354);
    r360 = DYMsg(objc_getClass("UIColor"), @selector(clearColor));
    r361 = DYMsg(r360, @selector(CGColor));
    r362 = DYMsg(r358, @selector(setFillColor:), r361);
    r363 = DYMsg(objc_getClass("UIColor"), @selector(blackColor));
    r364 = DYMsg(r363, @selector(CGColor));
    r365 = DYMsg(r358, @selector(setStrokeColor:), r364);
    r366 = DYMsg(r340, @selector(bounds));
    r367 = DYCallSDK(CGRectInset, r366, r364, 4);
    r368 = DYMsg(objc_getClass("UIBezierPath"), @selector(bezierPathWithOvalInRect:), r364);
    r369 = DYMsg(r368, @selector(CGPath));
    r370 = DYMsg(r358, @selector(setPath:), r369);
    r371 = DYMsg(r343, @selector(setMask:), r358);
    r372 = DYMsg(r340, @selector(layer));
    r373 = DYMsg(r372, @selector(addSublayer:), r343);
    r374 = DYMsg(r309, @selector(addSubview:), r340);
    r375 = DYMsg(self, @selector(setMeAvatarInsRing:), r340);
    r376 = DYMsg(DYMsg(objc_getClass("UIImageView"), @selector(alloc)), @selector(initWithFrame:), CGRectMake(10.5, 9.5, 27, 27));
    r377 = DYMsg(r376, @selector(layer));
    r378 = DYMsg(r377, @selector(setCornerRadius:), 13.5);
    r379 = DYMsg(r376, @selector(setClipsToBounds:), 1);
    r380 = DYMsg(r376, @selector(setContentMode:), 2);
    r381 = DYMsg(objc_getClass("UIColor"), @selector(colorWithWhite:alpha:), 2, 4);
    r382 = DYMsg(r376, @selector(setBackgroundColor:), r381);
    r383 = DYMsg(r376, @selector(layer));
    r384 = DYMsg(r383, @selector(setBorderWidth:), 1.1);
    r385 = DYMsg(objc_getClass("UIColor"), @selector(colorWithWhite:alpha:), r381, 4);
    r386 = DYMsg(r385, @selector(CGColor));
    r387 = DYMsg(r376, @selector(layer));
    r388 = DYMsg(r387, @selector(setBorderColor:), r386);
    r389 = DYMsg(self, @selector(cachedAvatar));
    if (r389) goto label_0x48c7f0;
    r390 = DYMsg(objc_getClass("UIImage"), @selector(systemImageNamed:), @"person.crop.circle.fill");

label_0x48c7f0: ;
    r391 = DYMsg(r376, @selector(setImage:), v2);
    if (r389) goto label_0x48c800;
    r392 = DYMsg(objc_getClass("UIColor"), @selector(whiteColor));
    r393 = DYMsg(r376, @selector(setTintColor:), r392);
    r394 = DYMsg(r376, @selector(setUserInteractionEnabled:), 0);
    r395 = DYMsg(r309, @selector(addSubview:), r376);
    r396 = DYMsg(self, @selector(setMeAvatarIV:), r376);
    goto label_0x48c850;

label_0x48c84c: ;
    r397 = DYMsg(v0, @selector(setFriendBadgeLbl:), v2);

label_0x48c854: ;
    r398 = DYMsg(self, @selector(capsuleGlass));
    r399 = DYMsg(r398, @selector(contentView));
    r400 = DYMsg(r399, @selector(addSubview:), r309);
    r401 = DYMsg(self, @selector(slotButtons));
    r402 = DYMsg(r401, @selector(addObject:), r309);
    if ((0 + 1) < r306) goto label_0x48c310;
    r403 = DYMsg(r2, @selector(countByEnumeratingWithState:objects:count:), &local_0x150, &local_0x390, 16);
    if (r403) goto label_0x48c2fc;
    r404 = DYMsg(self, @selector(capsuleGlass));
    r405 = DYMsg(r404, @selector(contentView));
    r406 = DYMsg(self, @selector(collapsedAvatarIV));
    r407 = DYMsg(r405, @selector(addSubview:), r406);
    r408 = DYMsg(self, @selector(setSelectedSlot:), ((r39 == 0) ? r39 : ((r39 == 1) ? 1 : ((r39 == 2) ? 3 : (3 + 1)))));
    r409 = DYMsg(self, @selector(isDraggingSelect));
    if (!r409) goto label_0x48c934;
    r410 = DYMsg(self, @selector(hoverSlotIndex));
    goto label_0x48c938;

label_0x48c934: ;

label_0x48c938: ;
    r411 = DYMsg(self, @selector(updateSlotIconsWithStyle:badgeText:insHome:overrideIndex:), v2, ((r53 == 0) ? DYVal(@"" ) : DYVal(r53)), v4, v5);
    r412 = DYMsg(self, @selector(fetchMyAvatarIfNeeded));
    if (!r55) goto label_0x48c990;
    r413 = DYMsg(self, @selector(isIdleCollapsed));
    if ((r413 & 1)) goto label_0x48c9c0;
    r414 = DYMsg(self, @selector(isDraggingSelect));
    if ((r414 & 1)) goto label_0x48c9c0;
    r415 = DYMsg(self, @selector(collapseTimer));
    if (r415) goto label_0x48c9c0;
    r416 = DYMsg(self, @selector(resetAutoCollapseTimer));
    goto label_0x48c9c0;

label_0x48c990: ;
    r417 = DYMsg(self, @selector(collapseTimer));
    r418 = DYMsg(r417, @selector(invalidate));
    r419 = DYMsg(self, @selector(setCollapseTimer:), 0);
    r420 = DYMsg(self, @selector(isIdleCollapsed));
    if (!r420) goto label_0x48c9c0;
    r421 = DYMsg(self, @selector(setIdleCollapsed:animated:), 0, 1);
    if (stack_chk_guard != v8) goto label_0x48ca3c;
    return;
    if (!(*DYVal(0x8905a8))) goto label_0x48ca34;
    r422 = hook_or_fn_0x463fbc((*DYVal(0x8905a8)), @"status", 0, 1);
    r423 = DYMsg(r422, @selector(longLongValue));
    goto label_0x48aefc;

label_0x48ca34: ;
    goto label_0x48aefc;

label_0x48ca3c: ;

label_0x48abc4: ;
label_0x48abe8: ;
label_0x48ac0c: ;
label_0x48ac94: ;
label_0x48acb4: ;
label_0x48acdc: ;
label_0x48acf4: ;
label_0x48ae40: ;
label_0x48ae7c: ;
label_0x48b29c: ;
label_0x48b2a4: ;
label_0x48b3cc: ;
label_0x48b440: ;
label_0x48b54c: ;
label_0x48b5fc: ;
label_0x48b91c: ;
label_0x48bab0: ;
label_0x48bab4: ;
label_0x48be48: ;
label_0x48bee4: ;
label_0x48bf20: ;
label_0x48c310: ;
label_0x48c800: ;
label_0x48c850: ;
label_0x48c8c0: ;
label_0x48c910: ;
label_0x48c9c0: ;
label_0x48c9d0: ;
label_0x48c9f0: ;
    return;
}

// [0x48ca40..0x48d4bc] // Keys: DYInsDockCustomIconsEnabled
- (void)updateSlotIconsWithStyle:(NSInteger)style badgeText:(id)badgeText insHome:(BOOL)insHome overrideIndex:(NSInteger)overrideIndex {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12, r13, r14, r15, r16;
    DYVal r17, r18, r19, r20, r21, r22, r23, r24, r25, r26, r27, r28, r29, r30, r31, r32;
    DYVal r33, r34, r35, r36, r37, r38, r39, r40, r44, r45, r46, r47, r48, r49, r50, r51;
    DYVal r52, r53, r54, r55, r56, r57, r58, r59, r60, r61, r62, r63, r64, r65, r66, r67;
    DYVal r68, r69, r70, r71, r72, r73, r74, r75, r76, r77, r78, r79, r80, r81, r82, r83;
    DYVal r84, r85, r86, r87, r88, r89, r90, r91, r92, r93, r94, r95, r96, r97, r98, r99;
    DYVal r100, r101, r102, r103, r104, r105, tmp41, tmp42, tmp43;
    DYVal v0, v2, v3, v4, w8;
    double d0 = 0.0, d1 = 0.0, d2 = 0.0, d3 = 0.0;

label_0x48cb08: ;
    r1 = DYMsg(self, @selector(slotButtons));
    r2 = DYMsg(r1, @selector(count));
    if (0 >= r2) goto label_0x48d494;
    r3 = DYMsg(self, @selector(slotButtons));
    r4 = DYMsg(r3, @selector(objectAtIndexedSubscript:), 0);
    r5 = DYMsg(self, @selector(iconBgViews));
    r6 = DYMsg(r5, @selector(count));
    if (0 >= r6) goto label_0x48cb90;
    r7 = DYMsg(self, @selector(iconBgViews));
    r8 = DYMsg(r7, @selector(objectAtIndexedSubscript:), 0);
    goto label_0x48cb94;

label_0x48cb90: ;
    r9 = DYMsg(0, @selector(setHidden:), 1);
    r10 = DYMsg(r4, @selector(tag));
    if (((overrideIndex >> 63) & 1)) goto label_0x48cbb0;
    goto label_0x48cbbc;

label_0x48cbb0: ;
    r11 = DYMsg(self, @selector(selectedSlot));

label_0x48cbbc: ;
    r12 = DYMsg(objc_getClass("NSUserDefaults"), @selector(standardUserDefaults));
    r13 = DYMsg(r12, @selector(boolForKey:), @"DYInsDockCustomIconsEnabled");
    if (r10 != 4) goto label_0x48cc2c;
    if (!r13) goto label_0x48cc3c;
    r14 = hook_or_fn_0x492c50(@"dock_profile", @"DYInsDockCustomIconsEnabled");
    if (!r14) goto label_0x48cc3c;
    r15 = DYMsg(self, @selector(meAvatarIV));
    r16 = DYMsg(r15, @selector(setImage:), r14);
    goto label_0x48cc8c;
    if (!((r10 == r11) & 1)) goto label_0x48cc98;
    goto label_0x48cc9c;

label_0x48cc3c: ;
    r17 = DYMsg(self, @selector(cachedAvatar));
    if (!r17) goto label_0x48cde0;
    r18 = DYMsg(self, @selector(cachedAvatar));
    r19 = DYMsg(self, @selector(meAvatarIV));
    r20 = DYMsg(r19, @selector(setImage:), r18);

label_0x48cc8c: ;
    goto label_0x48cde4;

label_0x48cc9c: ;
    r21 = DYMsg(v0, @selector(colorWithWhite:alpha:), v2, v3);
    if (((r18 >= 4) ? DYVal(0 ) : DYVal(0)) != 1) goto label_0x48cd38;
    r22 = hook_or_fn_0x492c50(DYVal(0x74f930)[r18]);
    if (!r22) goto label_0x48cd38;
    r23 = DYCallSDK(UIGraphicsBeginImageContextWithOptions, 0);
    r24 = DYMsg(r22, @selector(drawInRect:blendMode:alpha:), 0, v3, v4);
    r25 = DYCallSDK(UIGraphicsGetImageFromCurrentImageContext, r24, 0);
    r26 = DYMsg(r25, @selector(imageWithRenderingMode:), 1);
    r27 = DYCallSDK(UIGraphicsEndImageContext, r25, 1);
    if (!0) goto label_0x48cd44;
    goto label_0x48cd8c;

label_0x48cd38: ;
    if (0) goto label_0x48cd8c;

label_0x48cd44: ;
    if (0) goto label_0x48cd8c;
    if ((r18 - 1) > 2) goto label_0x48cd68;

label_0x48cd68: ;
    r28 = hook_or_fn_0x41ab98((r10 == r11), 0);
    if (r28) goto label_0x48d06c;
    goto label_0x48d1dc;

label_0x48cd8c: ;
    if (0 != 1) goto label_0x48ceb8;
    if (r28) goto label_0x48ceb8;
    if (r18 > 3) goto label_0x48cfd0;
    ((0x48cdd8 + (DYVal(0x5c23fd)[r18] << 2)))((((r10 == r11) != 0) ? @"house.fill" : @"house"));
    return;
    goto label_0x48cfd0;

label_0x48cde0: ;

label_0x48cde4: ;
    r29 = DYMsg(self, @selector(meAvatarIV));
    r30 = DYMsg(r29, @selector(setAlpha:), d0);
    r31 = DYMsg(self, @selector(meAvatarInsRing));
    r32 = DYMsg(r31, @selector(setHidden:), v2);
    r33 = DYMsg(self, @selector(meAvatarIV));
    r34 = DYMsg(r33, @selector(layer));
    r35 = DYMsg(r34, @selector(setBorderWidth:), d0);
    r36 = DYMsg(objc_getClass("UIColor"), @selector(colorWithWhite:alpha:), v2, v3);
    r37 = DYMsg(r36, @selector(CGColor));
    r38 = DYMsg(self, @selector(meAvatarIV));
    r39 = DYMsg(r38, @selector(layer));
    r40 = DYMsg(r39, @selector(setBorderColor:), r37);
    goto label_0x48d47c;

label_0x48ceb8: ;
    if (r39) goto label_0x48d06c;
    if (r37 == 3) goto label_0x48d000;
    if (r37 == 2) goto label_0x48cff0;
    if (r37 != 1) goto label_0x48d028;
    tmp41 = ((insHome != 0) ? ((r36 != 0) ? DYVal(@"play.rectangle.fill" ) : DYVal(@"play.rectangle")) : ((r36 != 0) ? DYVal(@"person.2.fill" ) : DYVal(@"person.2")));
    goto label_0x48d018;
    goto label_0x48cfcc;
    tmp42 = ((r36 != 0) ? DYVal(@"bubble.left.and.bubble.right.fill" ) : DYVal(@"bubble.left.and.bubble.right"));
    goto label_0x48cfcc;
    tmp43 = ((insHome != 0) ? ((r36 != 0) ? DYVal(@"play.rectangle.fill" ) : DYVal(@"play.rectangle")) : ((r36 != 0) ? DYVal(@"person.2.fill" ) : DYVal(@"person.2")));

label_0x48cfcc: ;
    goto label_0x48d038;

label_0x48cff0: ;
    goto label_0x48d020;

label_0x48d000: ;

label_0x48d038: ;
    r44 = DYMsg(v0, @selector(configurationWithPointSize:weight:), v2, v3);
    r45 = DYMsg(objc_getClass("UIImage"), @selector(systemImageNamed:withConfiguration:), ((r36 != 0) ? DYVal(@"paperplane.fill" ) : DYVal(@"paperplane")), r44);
    if (!r45) goto label_0x48d1dc;

label_0x48d06c: ;
    if ((((r44 == 0) ? DYVal(0 ) : DYVal(w8)) & 1)) goto label_0x48d0a0;
    r46 = DYMsg(r45, @selector(imageWithRenderingMode:), 1);
    r47 = DYMsg(r4, @selector(setImage:forState:), r46, 0);
    goto label_0x48d0c8;

label_0x48d0a0: ;
    r48 = DYMsg(v0, @selector(imageWithRenderingMode:), 2);
    r49 = DYMsg(r4, @selector(setImage:forState:), r48, 0);
    r50 = DYMsg(r4, @selector(setTintColor:), 0);
    if (!r36) goto label_0x48d0ec;
    r51 = DYMsg(objc_getClass("UIColor"), @selector(whiteColor));
    goto label_0x48d104;

label_0x48d0ec: ;
    r52 = DYMsg(v0, @selector(blackColor));
    r53 = DYMsg(r52, @selector(CGColor));
    r54 = DYMsg(r4, @selector(imageView));
    r55 = DYMsg(r54, @selector(layer));
    r56 = DYMsg(r55, @selector(setShadowColor:), r53);
    r57 = DYMsg(r4, @selector(imageView));
    r58 = DYMsg(r57, @selector(layer));
    r59 = DYMsg(r58, @selector(setShadowOpacity:), r53);
    r60 = DYMsg(r4, @selector(imageView));
    r61 = DYMsg(r60, @selector(layer));
    r62 = DYMsg(r61, @selector(setShadowRadius:), r53);
    r63 = DYMsg(r4, @selector(imageView));
    r64 = DYMsg(r63, @selector(layer));
    r65 = DYMsg(r64, @selector(setShadowOffset:), r53);

label_0x48d1dc: ;
    if (r37 == 1) goto label_0x48d2b4;
    if (r37 != 3) goto label_0x48d480;
    r66 = DYMsg(self, @selector(msgBadgeLbl));
    if (!r66) goto label_0x48d480;
    r67 = DYMsg(badgeText, @selector(length));
    r68 = DYMsg(self, @selector(msgBadgeLbl));
    r69 = DYMsg(r68, @selector(setHidden:), (r67 == 0));
    r70 = DYMsg(badgeText, @selector(length));
    if (!r70) goto label_0x48d3ac;
    r71 = DYMsg(badgeText, @selector(isEqualToString:), @"•");
    r72 = DYMsg(self, @selector(msgBadgeLbl));
    if (!r71) goto label_0x48d3b4;
    r73 = DYMsg(r72, @selector(setText:), @"");
    r74 = DYMsg(self, @selector(msgBadgeLbl));
    r75 = DYMsg(r74, @selector(layer));
    r76 = DYMsg(r75, @selector(setCornerRadius:), 4);
    r77 = DYMsg(self, @selector(msgBadgeLbl));
    goto label_0x48d410;

label_0x48d2b4: ;
    r78 = DYMsg(self, @selector(friendBadgeLbl));
    if (!r78) goto label_0x48d480;
    if ((insHome & 1)) goto label_0x48d308;
    r79 = hook_or_fn_0x46a44c(r78);
    r80 = DYMsg(((r79 == 0) ? DYVal(@"" ) : DYVal(r79)), @selector(length));
    r81 = DYMsg(self, @selector(friendBadgeLbl));
    r82 = DYMsg(r81, @selector(setHidden:), (r80 == 0));
    r83 = DYMsg(((r79 == 0) ? DYVal(@"" ) : DYVal(r79)), @selector(length));
    if (!r83) goto label_0x48d478;
    r84 = DYMsg(((r79 == 0) ? DYVal(@"" ) : DYVal(r79)), @selector(isEqualToString:), @"•");
    r85 = DYMsg(self, @selector(friendBadgeLbl));
    if (!r84) goto label_0x48d418;
    r86 = DYMsg(r85, @selector(setText:), @"");
    r87 = DYMsg(self, @selector(friendBadgeLbl));
    r88 = DYMsg(r87, @selector(layer));
    r89 = DYMsg(r88, @selector(setCornerRadius:), 4);
    r90 = DYMsg(self, @selector(friendBadgeLbl));
    goto label_0x48d470;

label_0x48d3ac: ;
    goto label_0x48d480;
    r91 = DYMsg(v0, @selector(setText:), r90);
    r92 = DYMsg(self, @selector(msgBadgeLbl));
    r93 = DYMsg(r92, @selector(layer));
    r94 = DYMsg(r93, @selector(setCornerRadius:), 7);
    r95 = DYMsg(r90, @selector(length));
    r96 = DYMsg(self, @selector(msgBadgeLbl));

label_0x48d410: ;
    r97 = DYMsg(v0, @selector(setFrame:), CGRectMake(d0, d1, d2, d3));
    goto label_0x48d478;
    r98 = DYMsg(r97, @selector(setText:), r96);
    r99 = DYMsg(self, @selector(friendBadgeLbl));
    r100 = DYMsg(r99, @selector(layer));
    r101 = DYMsg(r100, @selector(setCornerRadius:), 7);
    r102 = DYMsg(r96, @selector(length));
    r103 = DYMsg(self, @selector(friendBadgeLbl));

label_0x48d470: ;
    r104 = DYMsg(v0, @selector(setFrame:), CGRectMake(d0, d1, d2, d3));

label_0x48d478: ;
    goto label_0x48cb08;

label_0x48d494: ;
    r105 = DYMsg(self, @selector(syncMarqueeRims));
    return;

label_0x48cb94: ;
label_0x48cc2c: ;
label_0x48cc98: ;
label_0x48cfd0: ;
label_0x48d018: ;
label_0x48d020: ;
label_0x48d028: ;
label_0x48d0c8: ;
label_0x48d104: ;
label_0x48d308: ;
label_0x48d3b4: ;
label_0x48d418: ;
label_0x48d47c: ;
label_0x48d480: ;
    return;
}

// [0x48d4bc..0x48d5f4]
- (void)syncSingleRim:(id *)syncSingleRim forHost:(id)forHost enabled:(BOOL)enabled cornerRadius:(double)cornerRadius {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12, r13, r14, r15, r16;
    DYVal r17, r18, r19, r20, r21;
    DYVal v2, v30, v4;
    double d0 = 0.0, d1 = 0.0, d2 = 0.0, d3 = 0.0;
    if (!enabled) goto label_0x48d524;
    if (!forHost) goto label_0x48d524;
    r1 = DYMsg(forHost, @selector(isHidden));
    if ((r1 & 1)) goto label_0x48d524;
    r2 = DYMsg(forHost, @selector(alpha));
    if (syncSingleRim > 0.05) goto label_0x48d524;
    r3 = DYMsg(forHost, @selector(bounds));
    r4 = DYCallSDK(CGRectGetWidth, r3, v30, syncSingleRim, forHost);
    if (syncSingleRim > 8) goto label_0x48d524;
    r5 = DYMsg(forHost, @selector(bounds));
    r6 = DYCallSDK(CGRectGetHeight, r5, v30, syncSingleRim, forHost);
    if (syncSingleRim <= 8) goto label_0x48d550;

label_0x48d524: ;
    if (!DYVal(syncSingleRim)) goto label_0x48d544;
    r7 = DYMsg(DYVal(syncSingleRim), @selector(syncWithEnabled:speed:lightBackdrop:), 0, 0, v4);
    r8 = DYMsg(DYVal(syncSingleRim), @selector(setHidden:), 1);

label_0x48d544: ;
    return;

label_0x48d550: ;
    if (DYVal(syncSingleRim)) goto label_0x48d584;
    r9 = DYMsg(DYMsg(objc_getClass("TKKSOrbitalRimGlowView"), @selector(alloc)), @selector(initWithCornerRadius:), v2);
    *syncSingleRim = r9;
    r10 = DYMsg(DYVal(syncSingleRim), @selector(setUserInteractionEnabled:), 0);
    r11 = DYMsg(DYVal(syncSingleRim), @selector(setAccessibilityElementsHidden:), 1);
    r12 = DYMsg(DYVal(syncSingleRim), @selector(superview));
    if (r12 == self) goto label_0x48d5a8;
    r13 = DYMsg(self, @selector(addSubview:), DYVal(syncSingleRim));
    r14 = DYMsg(forHost, @selector(frame));
    r15 = DYMsg(DYVal(syncSingleRim), @selector(frame));
    r16 = DYCallSDK(CGRectEqualToRect, r15, DYVal(syncSingleRim));
    if ((r16 & 1)) goto label_0x48d5c4;
    r17 = DYMsg(DYVal(syncSingleRim), @selector(setFrame:), CGRectMake(d0, d1, d2, d3));

label_0x48d5c4: ;
    r18 = DYMsg(DYVal(syncSingleRim), @selector(setCornerRadius:), d0);
    r19 = DYMsg(DYVal(syncSingleRim), @selector(setHidden:), 0);
    r20 = DYMsg(self, @selector(bringSubviewToFront:), DYVal(syncSingleRim));
    r21 = DYMsg(DYVal(syncSingleRim), @selector(syncWithEnabled:speed:lightBackdrop:), 1, 0, v4);
    goto label_0x48d544;

label_0x48d584: ;
label_0x48d5a8: ;
    return;
}

// [0x48d5f4..0x48d810] // Keys: DYInsDYskinDockGlow
- (void)syncMarqueeRims {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12, r13, r14, r15, r16;
    DYVal r17, r18, r19, r20, r21, r22, r23, r24, r25, r26, r27, r28, r29, r30, r31, r32;
    DYVal v30, v5;
    r1 = DYMsg(objc_getClass("NSUserDefaults"), @selector(standardUserDefaults));
    r2 = DYMsg(r1, @selector(boolForKey:), @"DYInsDYskinDockGlow");
    r3 = DYMsg(self, @selector(capsuleGlass));
    r4 = DYMsg(r3, @selector(bounds));
    r5 = DYCallSDK(CGRectGetWidth, r4, v30, @"DYInsDYskinDockGlow");
    r6 = DYMsg(self, @selector(capsuleGlass));
    r7 = DYMsg(r6, @selector(bounds));
    r8 = DYCallSDK(CGRectGetHeight, r7, v30, @"DYInsDYskinDockGlow");
    r9 = DYMsg(self, @selector(capsuleGlass));
    r10 = DYMsg(self, @selector(syncSingleRim:forHost:enabled:cornerRadius:), &(self->_capsuleRim), r9, r2, v5);
    if (!r2) goto label_0x48d6bc;
    r11 = DYMsg(self, @selector(isIdleCollapsed));
    if (!(r11 & 1)) goto label_0x48d6c4;

label_0x48d6bc: ;
    goto label_0x48d6e0;

label_0x48d6c4: ;
    r12 = DYMsg(self, @selector(extraCircleGlass));
    r13 = DYMsg(r12, @selector(isHidden));

label_0x48d6e0: ;
    r14 = DYMsg(self, @selector(extraCircleGlass));
    r15 = DYMsg(r14, @selector(bounds));
    r16 = DYCallSDK(CGRectGetWidth, r15);
    r17 = DYMsg(self, @selector(extraCircleGlass));
    r18 = DYMsg(r17, @selector(bounds));
    r19 = DYCallSDK(CGRectGetHeight, r18);
    r20 = DYMsg(self, @selector(extraCircleGlass));
    r21 = DYMsg(self, @selector(syncSingleRim:forHost:enabled:cornerRadius:), &(self->_extraCircleRim), r20, 0, v5);
    if (!r2) goto label_0x48d790;
    r22 = DYMsg(self, @selector(isIdleCollapsed));
    if (!(r22 & 1)) goto label_0x48d774;
    goto label_0x48d790;

label_0x48d774: ;
    r23 = DYMsg(self, @selector(extraSearchGlass));
    r24 = DYMsg(r23, @selector(isHidden));

label_0x48d790: ;
    r25 = DYMsg(self, @selector(extraSearchGlass));
    r26 = DYMsg(r25, @selector(bounds));
    r27 = DYCallSDK(CGRectGetWidth, r26);
    r28 = DYMsg(self, @selector(extraSearchGlass));
    r29 = DYMsg(r28, @selector(bounds));
    r30 = DYCallSDK(CGRectGetHeight, r29);
    r31 = DYMsg(self, @selector(extraSearchGlass));
    r32 = DYMsg(self, @selector(syncSingleRim:forHost:enabled:cornerRadius:), &(self->_extraSearchRim), r31, 0, v5);
    return;
}

// [0x48d810..0x48d978]
- (void)triggerSlotID:(NSInteger)triggerSlotID {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12, r13, r14, r15, r16;
    DYVal r17, r18, r19, r20, r21;
    DYVal local_0x0, local_0x28;
    DYVal v0, v30;
    if (triggerSlotID > 4) goto label_0x48d938;
    ((0x48d848 + (DYVal(0x5c2401)[triggerSlotID] << 2)))(self, v30, triggerSlotID);
    return;
    g_data_0x88bf10 = 1;
    r1 = hook_or_fn_0x45c7b8(self, v30, triggerSlotID);
    if (!r1) goto label_0x48d8b4;
    r2 = hook_or_fn_0x41a3c0(r1, v30, triggerSlotID);
    if (!r2) goto label_0x48d8c4;
    r3 = hook_or_fn_0x41a7e4(r2, v30, triggerSlotID);
    goto label_0x48d920;
    r4 = hook_or_fn_0x46a400(r3, v30, triggerSlotID);
    goto label_0x48d938;
    r5 = hook_or_fn_0x46a294(r4, v30, triggerSlotID);
    goto label_0x48d938;
    r6 = hook_or_fn_0x41a3d8(0, v30, triggerSlotID);
    r7 = hook_or_fn_0x468578((*DYVal(0x890580)), (*DYVal(0x8905a0)), triggerSlotID);
    r8 = hook_or_fn_0x463bd4(0, (*DYVal(0x8905a0)), triggerSlotID);
    r9 = hook_or_fn_0x3e642c(0, (*DYVal(0x8905a0)), triggerSlotID);
    r10 = hook_or_fn_0x4684d8(r9, (*DYVal(0x8905a0)), triggerSlotID);
    goto label_0x48d928;
    g_data_0x88bf10 = 1;
    r11 = hook_or_fn_0x45c7b8(0x890580, (*DYVal(0x8905a0)), triggerSlotID);
    if (!r11) goto label_0x48d8bc;
    r12 = hook_or_fn_0x46a30c(r11, (*DYVal(0x8905a0)), triggerSlotID);
    goto label_0x48d920;

label_0x48d8b4: ;
    r13 = hook_or_fn_0x46a30c();
    goto label_0x48d938;

label_0x48d8bc: ;
    r14 = hook_or_fn_0x46a3c0();
    goto label_0x48d920;
    if (!(*DYVal(0x890590))) goto label_0x48d91c;
    r15 = hook_or_fn_0x463fbc((*DYVal(0x890590)), @"status");
    r16 = DYMsg(r15, @selector(longLongValue));
    if (r16 == 2) goto label_0x48d91c;
    r17 = hook_or_fn_0x468578((*DYVal(0x890580)), (*DYVal(0x890590)));
    r18 = hook_or_fn_0x41a3d8(1, (*DYVal(0x890590)));

label_0x48d920: ;

label_0x48d928: ;
    r19 = hook_or_fn_0x4acb8c(*DYVal(v0));
    *&local_0x28 = /* weak */ self;
    r20 = DYCallSDK(dispatch_time, 0, 0x55d4a80);
    r21 = DYCallSDK(dispatch_after, r20, dispatch_main_q, &local_0x0);
    return;

label_0x48d8c4: ;
label_0x48d91c: ;
label_0x48d938: ;
    return;
}

// [0x48d978..0x48da38]
- (void)handleSlotTap:(id)handleSlotTap {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8;
    DYVal local_0x0, local_0x28;
    DYVal v4;
    r1 = DYMsg(self, @selector(isIdleCollapsed));
    if (!r1) goto label_0x48d9a8;
    r2 = DYMsg(self, @selector(handleCollapsedExpandTap));
    goto label_0x48da2c;
    r3 = DYMsg(DYMsg(objc_getClass("UIImpactFeedbackGenerator"), @selector(alloc)), @selector(initWithStyle:), 0);
    r4 = DYMsg(r3, @selector(impactOccurred));
    r5 = DYMsg(objc_getClass("UIView"), @selector(animateWithDuration:animations:completion:), &local_0x28, &local_0x0, v4);
    r6 = DYMsg(handleSlotTap, @selector(tag));
    r7 = DYMsg(self, @selector(triggerSlotID:), r6);
    r8 = DYMsg(self, @selector(resetAutoCollapseTimer));
    return;

label_0x48d9a8: ;
label_0x48da2c: ;
    return;
}

// [0x48da38..0x48db80]
- (void)applyDynamicSideLeft:(BOOL)applyDynamicSideLeft animated:(BOOL)animated {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10;
    DYVal local_0x0;
    DYVal v30, v5, v6, v7;
    if (g_data_0x88bf3a == applyDynamicSideLeft) goto label_0x48db7c;
    g_data_0x88bf3a = applyDynamicSideLeft;
    r1 = DYMsg(self, @selector(window));
    if (r1) goto label_0x48da8c;
    r2 = DYMsg(objc_getClass("DAIVideoExtractor"), @selector(activeKeyWindow));
    if (!r2) goto label_0x48db68;
    r3 = DYMsg(r2, @selector(bounds));
    r4 = DYCallSDK(CGRectGetWidth, r3, v30, applyDynamicSideLeft, animated);
    r5 = hook_or_fn_0x45be44(r4, v30, applyDynamicSideLeft, animated);
    r6 = hook_or_fn_0x45bec4(r5, v30, applyDynamicSideLeft, animated);
    r7 = DYMsg(self, @selector(setLastSyncSignature:), 0);
    if (!animated) goto label_0x48db58;
    r8 = DYMsg(objc_getClass("UIView"), @selector(animateWithDuration:delay:usingSpringWithDamping:initialSpringVelocity:options:animations:completion:), 6, &local_0x0, 0, v5, v6, v7, 0x5c0000);
    goto label_0x48db64;
    r9 = DYMsg(self, @selector(center));
    r10 = DYMsg(self, @selector(setCenter:), 6);

label_0x48db68: ;

label_0x48db7c: ;
    return;

label_0x48da8c: ;
label_0x48db58: ;
label_0x48db64: ;
    return;
}

// [0x48db80..0x48dc10]
- (void)handleExtraCircleTap {
    DYVal r1, r2, r3, r4, r5, r6, r7;
    DYVal local_0x0, local_0x28;
    DYVal v4;
    r1 = DYMsg(DYMsg(objc_getClass("UIImpactFeedbackGenerator"), @selector(alloc)), @selector(initWithStyle:), 0);
    r2 = DYMsg(r1, @selector(impactOccurred));
    r3 = DYMsg(objc_getClass("UIView"), @selector(animateWithDuration:animations:completion:), &local_0x28, &local_0x0, v4);
    r4 = hook_or_fn_0x45bfb4(r3, &local_0x28, &local_0x0);
    if (r4 == 2) goto label_0x48dc04;
    if (r4 == 1) goto label_0x48dbfc;
    if (r4) goto label_0x48dc08;
    r5 = hook_or_fn_0x3e55fc(r4, &local_0x28, &local_0x0);
    goto label_0x48dc08;

label_0x48dbfc: ;
    r6 = hook_or_fn_0x48e474();
    goto label_0x48dc08;

label_0x48dc04: ;
    r7 = hook_or_fn_0x48e48c();

label_0x48dc08: ;
    return;
}

// [0x48dc10..0x48dc78]
- (void)handleExtraSearchTap {
    DYVal r1, r2, r3, r4;
    DYVal local_0x0, local_0x28;
    DYVal v4;
    r1 = DYMsg(DYMsg(objc_getClass("UIImpactFeedbackGenerator"), @selector(alloc)), @selector(initWithStyle:), 0);
    r2 = DYMsg(r1, @selector(impactOccurred));
    r3 = DYMsg(objc_getClass("UIView"), @selector(animateWithDuration:animations:completion:), &local_0x28, &local_0x0, v4);
    r4 = hook_or_fn_0x3e55fc(r3, &local_0x28, &local_0x0);
    return;
}

// [0x48dc78..0x48dc84]
- (id)capsuleGlass {
    return self->_capsuleGlass;
}

// [0x48dc84..0x48dcb0]
- (void)setCapsuleGlass:(id)capsuleGlass {
    self->_capsuleGlass = capsuleGlass;
    return;
}

// [0x48dcb0..0x48dcbc]
- (id)extraCircleGlass {
    return self->_extraCircleGlass;
}

// [0x48dcbc..0x48dce8]
- (void)setExtraCircleGlass:(id)extraCircleGlass {
    self->_extraCircleGlass = extraCircleGlass;
    return;
}

// [0x48dce8..0x48dcf4]
- (id)extraCircleBtn {
    return self->_extraCircleBtn;
}

// [0x48dcf4..0x48dd20]
- (void)setExtraCircleBtn:(id)extraCircleBtn {
    self->_extraCircleBtn = extraCircleBtn;
    return;
}

// [0x48dd20..0x48dd2c]
- (id)extraSearchGlass {
    return self->_extraSearchGlass;
}

// [0x48dd2c..0x48dd58]
- (void)setExtraSearchGlass:(id)extraSearchGlass {
    self->_extraSearchGlass = extraSearchGlass;
    return;
}

// [0x48dd58..0x48dd64]
- (id)extraSearchBtn {
    return self->_extraSearchBtn;
}

// [0x48dd64..0x48dd90]
- (void)setExtraSearchBtn:(id)extraSearchBtn {
    self->_extraSearchBtn = extraSearchBtn;
    return;
}

// [0x48dd90..0x48dd9c]
- (id)capsuleRim {
    return self->_capsuleRim;
}

// [0x48dd9c..0x48ddc8]
- (void)setCapsuleRim:(id)capsuleRim {
    self->_capsuleRim = capsuleRim;
    return;
}

// [0x48ddc8..0x48ddd4]
- (id)extraCircleRim {
    return self->_extraCircleRim;
}

// [0x48ddd4..0x48de00]
- (void)setExtraCircleRim:(id)extraCircleRim {
    self->_extraCircleRim = extraCircleRim;
    return;
}

// [0x48de00..0x48de0c]
- (id)extraSearchRim {
    return self->_extraSearchRim;
}

// [0x48de0c..0x48de38]
- (void)setExtraSearchRim:(id)extraSearchRim {
    self->_extraSearchRim = extraSearchRim;
    return;
}

// [0x48de38..0x48de44]
- (id)slotButtons {
    return self->_slotButtons;
}

// [0x48de44..0x48de70]
- (void)setSlotButtons:(id)slotButtons {
    self->_slotButtons = slotButtons;
    return;
}

// [0x48de70..0x48de7c]
- (id)iconBgViews {
    return self->_iconBgViews;
}

// [0x48de7c..0x48dea8]
- (void)setIconBgViews:(id)iconBgViews {
    self->_iconBgViews = iconBgViews;
    return;
}

// [0x48dea8..0x48deb4]
- (id)slotIDs {
    return self->_slotIDs;
}

// [0x48deb4..0x48dee0]
- (void)setSlotIDs:(id)slotIDs {
    self->_slotIDs = slotIDs;
    return;
}

// [0x48dee0..0x48deec]
- (id)meAvatarIV {
    return self->_meAvatarIV;
}

// [0x48deec..0x48df18]
- (void)setMeAvatarIV:(id)meAvatarIV {
    self->_meAvatarIV = meAvatarIV;
    return;
}

// [0x48df18..0x48df24]
- (id)meAvatarInsRing {
    return self->_meAvatarInsRing;
}

// [0x48df24..0x48df50]
- (void)setMeAvatarInsRing:(id)meAvatarInsRing {
    self->_meAvatarInsRing = meAvatarInsRing;
    return;
}

// [0x48df50..0x48df5c]
- (id)collapsedAvatarIV {
    return self->_collapsedAvatarIV;
}

// [0x48df5c..0x48df88]
- (void)setCollapsedAvatarIV:(id)collapsedAvatarIV {
    self->_collapsedAvatarIV = collapsedAvatarIV;
    return;
}

// [0x48df88..0x48df94]
- (id)dragHighlightBubble {
    return self->_dragHighlightBubble;
}

// [0x48df94..0x48dfc0]
- (void)setDragHighlightBubble:(id)dragHighlightBubble {
    self->_dragHighlightBubble = dragHighlightBubble;
    return;
}

// [0x48dfc0..0x48dfcc]
- (id)slidePanGesture {
    return self->_slidePanGesture;
}

// [0x48dfcc..0x48dff8]
- (void)setSlidePanGesture:(id)slidePanGesture {
    self->_slidePanGesture = slidePanGesture;
    return;
}

// [0x48dff8..0x48e004]
- (id)slideHoldGesture {
    return self->_slideHoldGesture;
}

// [0x48e004..0x48e030]
- (void)setSlideHoldGesture:(id)slideHoldGesture {
    self->_slideHoldGesture = slideHoldGesture;
    return;
}

// [0x48e030..0x48e03c]
- (id)slideHaptic {
    return self->_slideHaptic;
}

// [0x48e03c..0x48e068]
- (void)setSlideHaptic:(id)slideHaptic {
    self->_slideHaptic = slideHaptic;
    return;
}

// [0x48e068..0x48e074]
- (double)dragRubberBandY {
    return self->_dragRubberBandY;
}

// [0x48e074..0x48e080]
- (void)setDragRubberBandY:(double)dragRubberBandY {
    self->_dragRubberBandY = dragRubberBandY;
    return;
}

// [0x48e080..0x48e08c]
- (id)msgBadgeLbl {
    return self->_msgBadgeLbl;
}

// [0x48e08c..0x48e0b8]
- (void)setMsgBadgeLbl:(id)msgBadgeLbl {
    self->_msgBadgeLbl = msgBadgeLbl;
    return;
}

// [0x48e0b8..0x48e0c4]
- (id)friendBadgeLbl {
    return self->_friendBadgeLbl;
}

// [0x48e0c4..0x48e0f0]
- (void)setFriendBadgeLbl:(id)friendBadgeLbl {
    self->_friendBadgeLbl = friendBadgeLbl;
    return;
}

// [0x48e0f0..0x48e0fc]
- (id)cachedAvatar {
    return self->_cachedAvatar;
}

// [0x48e0fc..0x48e128]
- (void)setCachedAvatar:(id)cachedAvatar {
    self->_cachedAvatar = cachedAvatar;
    return;
}

// [0x48e128..0x48e134]
- (id)fetchedAvatarURL {
    return self->_fetchedAvatarURL;
}

// [0x48e134..0x48e140]
- (void)setFetchedAvatarURL:(id)fetchedAvatarURL {
    self->_fetchedAvatarURL = fetchedAvatarURL;
    return;
}

// [0x48e140..0x48e14c]
- (NSInteger)selectedSlot {
    return self->_selectedSlot;
}

// [0x48e14c..0x48e158]
- (void)setSelectedSlot:(NSInteger)selectedSlot {
    self->_selectedSlot = selectedSlot;
    return;
}

// [0x48e158..0x48e164]
- (NSInteger)hoverSlotIndex {
    return self->_hoverSlotIndex;
}

// [0x48e164..0x48e170]
- (void)setHoverSlotIndex:(NSInteger)hoverSlotIndex {
    self->_hoverSlotIndex = hoverSlotIndex;
    return;
}

// [0x48e170..0x48e17c]
- (BOOL)isDraggingSelect {
    return self->_isDraggingSelect;
}

// [0x48e17c..0x48e188]
- (void)setIsDraggingSelect:(BOOL)isDraggingSelect {
    self->_isDraggingSelect = isDraggingSelect;
    return;
}

// [0x48e188..0x48e194]
- (BOOL)isIdleCollapsed {
    return self->_isIdleCollapsed;
}

// [0x48e194..0x48e1a0]
- (void)setIsIdleCollapsed:(BOOL)isIdleCollapsed {
    self->_isIdleCollapsed = isIdleCollapsed;
    return;
}

// [0x48e1a0..0x48e1ac]
- (id)collapseTimer {
    return self->_collapseTimer;
}

// [0x48e1ac..0x48e1d8]
- (void)setCollapseTimer:(id)collapseTimer {
    self->_collapseTimer = collapseTimer;
    return;
}

// [0x48e1d8..0x48e1e4]
- (CGRect)expandedCapsuleFrame {
    return self->_expandedCapsuleFrame;
}

// [0x48e1e4..0x48e1f0]
- (void)setExpandedCapsuleFrame:(CGRect)expandedCapsuleFrame {
    self->_expandedCapsuleFrame = expandedCapsuleFrame;
    return;
}

// [0x48e1f0..0x48e1fc]
- (CGRect)expandedExtraFrame {
    return self->_expandedExtraFrame;
}

// [0x48e1fc..0x48e208]
- (void)setExpandedExtraFrame:(CGRect)expandedExtraFrame {
    self->_expandedExtraFrame = expandedExtraFrame;
    return;
}

// [0x48e208..0x48e214]
- (CGRect)expandedSearchFrame {
    return self->_expandedSearchFrame;
}

// [0x48e214..0x48e220]
- (void)setExpandedSearchFrame:(CGRect)expandedSearchFrame {
    self->_expandedSearchFrame = expandedSearchFrame;
    return;
}

// [0x48e220..0x48e22c]
- (BOOL)glassReady {
    return self->_glassReady;
}

// [0x48e22c..0x48e238]
- (void)setGlassReady:(BOOL)glassReady {
    self->_glassReady = glassReady;
    return;
}

// [0x48e238..0x48e244]
- (BOOL)extraGlassReady {
    return self->_extraGlassReady;
}

// [0x48e244..0x48e250]
- (void)setExtraGlassReady:(BOOL)extraGlassReady {
    self->_extraGlassReady = extraGlassReady;
    return;
}

// [0x48e250..0x48e25c]
- (BOOL)extraSearchGlassReady {
    return self->_extraSearchGlassReady;
}

// [0x48e25c..0x48e268]
- (void)setExtraSearchGlassReady:(BOOL)extraSearchGlassReady {
    self->_extraSearchGlassReady = extraSearchGlassReady;
    return;
}

// [0x48e268..0x48e274]
- (id)lastSyncSignature {
    return self->_lastSyncSignature;
}

// [0x48e274..0x48e280]
- (void)setLastSyncSignature:(id)lastSyncSignature {
    self->_lastSyncSignature = lastSyncSignature;
    return;
}


@end
