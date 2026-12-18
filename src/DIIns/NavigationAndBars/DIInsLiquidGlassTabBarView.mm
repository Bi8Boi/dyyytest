// ============================================================================
//  DIInsLiquidGlassTabBarView.mm
//  Subsystem : DIIns / NavigationAndBars
//  Hierarchy : DIInsLiquidGlassTabBarView : UIView <UIGestureRecognizerDelegate>
//  Layout    : Binary Class @ 0x888bf8 | Instance Size: 208 bytes
//  Members   : 32 ivars, 36 properties, 100 methods, 64 helper/hook funcs
//  Pref Keys : DYInsCleanHideBottomTabBar, DYInsDYskinDockGlow, DYInsDYskinDockHideBadges, DYInsDYskinGlassMode, DYInsDYskinMsgEnabled, DYInsDockCustomIconsEnabled, DYInsJokerProfileDidChangeNotification, DYInsTabBarOrder (+1 more)
//  Class Refs: AWEUserService, DAIJokerProfile, DIInsIGTabButton, DIInsLiquidGlassIndicatorView, DIInsTabSlot, NSArray, NSDictionary, NSMutableArray (+29 more)
// ============================================================================

#import "DYinsHeaders.h"
#import "HostAppHeaders.h"

#pragma mark - Associated Static Helpers, Block Callbacks & Hook Replacements

// [0x463b78..0x463bd4]
DYVal hook_or_fn_0x463b78(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4;
    DYVal local_0x0;
    r1 = DYMsg(arg0[0x20], @selector(indicatorView));
    r2 = DYMsg(r1, @selector(setCenter:), arg2);
    r3 = DYMsg(arg0[0x20], @selector(indicatorView));
    r4 = DYMsg(r3, @selector(setTransform:), &local_0x0);
    return r3;
}

// [0x463bd4..0x463c2c]
DYVal hook_or_fn_0x463bd4(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2;
    DYVal v0, v8;
    r1 = hook_or_fn_0x45b3a4(arg0, arg1, arg2, arg3);
    if (!r1) goto label_0x463bf4;
    r2 = hook_or_fn_0x45c600(r1, arg1, arg2, arg3);
    if ((r2 & 1)) goto label_0x463bf8;

label_0x463bf4: ;

label_0x463bf8: ;
    if (g_data_0x88bf13 != 0) goto label_0x463c10;
    return v0;

label_0x463c10: ;
    *(v8 + 0xf13) = 0;
    return DYMsg(g_data_0x8905d0, @selector(setCompact:animated:), 0, 1);
}

// [0x463c2c..0x463c7c]
DYVal hook_or_fn_0x463c2c(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4;
    DYVal local_0x0;
    r1 = DYMsg(arg0[0x20], @selector(indicatorView));
    r2 = DYMsg(r1, @selector(setCenter:), arg2);
    r3 = DYMsg(arg0[0x20], @selector(indicatorView));
    r4 = DYMsg(r3, @selector(setTransform:), &local_0x0);
    return r3;
}

// [0x463c7c..0x463d00]
DYVal hook_or_fn_0x463c7c(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6;
    DYVal local_0x0;
    r1 = DYMsg(arg0[0x20], @selector(indicatorView));
    r2 = DYMsg(r1, @selector(setBounds:), arg2);
    r3 = DYMsg(arg0[0x20], @selector(indicatorView));
    r4 = DYMsg(r3, @selector(setCenter:), arg2);
    r5 = DYMsg(arg0[0x20], @selector(indicatorView));
    r6 = DYMsg(r5, @selector(setTransform:), &local_0x0);
    return r5;
}

// [0x463d00..0x463d44]
DYVal hook_or_fn_0x463d00(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2;
    DYVal local_0x0;
    r1 = DYMsg(arg0[0x20], @selector(buttonContainerView));
    r2 = DYMsg(r1, @selector(setTransform:), &local_0x0);
    return r1;
}

// [0x463d44..0x463fbc] // Keys: DYInsDYskinDockHideBadges, DYInsTabBarRemoveBadge | Refs: NSNumber, NSString, UIView
DYVal hook_or_fn_0x463d44(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12, r13, r14, r15, r16;
    DYVal r17, r18, r19, r20, r21, r22, r23, r24, r25, r26, r27, r28, r29, r30, r31, r32;
    DYVal local_0x20, local_0x60, local_0xa0;
    DYVal stack_chk_guard, v29, v30, v8;
    double d0 = 0.0, d8 = 0.0;
    r1 = DKPrefBool(@"DYInsTabBarRemoveBadge", v30, arg2, arg3);
    if ((r1 & 1)) goto label_0x463edc;
    r2 = DKPrefBool(@"DYInsDYskinDockHideBadges", v30, arg2, arg3);
    if ((r2 & 1)) goto label_0x463edc;
    r3 = DYMsg(objc_getClass("UIView"), @selector(class));
    r4 = DYCallSDK(objc_opt_isKindOfClass, arg0, r3, arg2, arg3);
    if (!(r4 & 1)) goto label_0x463edc;
    r5 = DYMsg(arg0, @selector(subviews));
    r6 = DYMsg(r5, @selector(countByEnumeratingWithState:objects:count:), &local_0x60, (v29 - 0xf0), 16);
    if (!r6) goto label_0x463ed4;

label_0x463dc8: ;
    if ((*DYVal(v8)) == @selector(iconOnlyMode)) goto label_0x463ddc;
    r7 = DYCallSDK(objc_enumerationMutation, r5);

label_0x463ddc: ;
    r8 = DYMsg(v8[0], @selector(class));
    r9 = DYCallSDK(NSStringFromClass, r8);
    r10 = DYMsg(r9, @selector(isEqualToString:), @"AWENormalModeTabBarBadgeContainerView");
    if (!r10) goto label_0x463ebc;
    r11 = DYMsg(v8[0], @selector(isHidden));
    if ((r11 & 1)) goto label_0x463ebc;
    r12 = DYMsg(v8[0], @selector(alpha));
    if (d0 > d8) goto label_0x463ebc;
    r13 = DYMsg(v8[0], @selector(subviews));
    r14 = DYMsg(r13, @selector(countByEnumeratingWithState:objects:count:), &local_0x20, &local_0xa0, 16);
    if (!r14) goto label_0x463ea8;

label_0x463e40: ;
    if ((*DYVal(v8)) == (*DYVal(v8))) goto label_0x463e50;
    r15 = DYCallSDK(objc_enumerationMutation, r13);
    r16 = DYMsg((*DYVal(v8))[0], @selector(class));
    r17 = DYCallSDK(NSStringFromClass, r16);
    r18 = DYMsg(r17, @selector(isEqualToString:), @"DUXBadge");
    if (!r18) goto label_0x463e94;
    r19 = DYMsg((*DYVal(v8))[0], @selector(isHidden));
    if ((r19 & 1)) goto label_0x463e94;
    r20 = DYMsg((*DYVal(v8))[0], @selector(alpha));
    if (d0 > d8) goto label_0x463e94;
    r21 = DYMsg((*DYVal(v8))[0], @selector(bounds));
    r22 = DYCallSDK(CGRectIsEmpty, r21, @"DUXBadge");
    if (!(r22 & 1)) goto label_0x463ef8;
    if ((0 + 1) < r14) goto label_0x463e44;
    r23 = DYMsg(r13, @selector(countByEnumeratingWithState:objects:count:), &local_0x20, &local_0xa0, 16);
    if (r23) goto label_0x463e40;
    if ((0 + 1) < r18) goto label_0x463dd0;
    r24 = DYMsg(r17, @selector(countByEnumeratingWithState:objects:count:), &local_0x60, (v29 - 0xf0), 16);
    if (r24) goto label_0x463dc8;

label_0x463ed4: ;
    goto label_0x463fb0;

label_0x463edc: ;
    if (stack_chk_guard != v8) goto label_0x463fb8;
    return 0;

label_0x463ef8: ;
    r25 = hook_or_fn_0x463fbc((*DYVal(v8))[0], @"badgeText");
    r26 = DYMsg(objc_getClass("NSString"), @selector(class));
    r27 = DYCallSDK(objc_opt_isKindOfClass, r25, r26);
    if (!(r27 & 1)) goto label_0x463f38;
    r28 = DYMsg(r25, @selector(length));
    if (!r28) goto label_0x463f38;
    goto label_0x463fa8;

label_0x463f38: ;
    r29 = hook_or_fn_0x463fbc((*DYVal(v8))[0], @"badgeNumber");
    r30 = DYMsg(r29, @selector(unsignedLongLongValue));
    if (!r30) goto label_0x463f94;
    if (r30 > 0x63) goto label_0x463fa0;
    r31 = DYMsg(objc_getClass("NSNumber"), @selector(numberWithUnsignedLongLong:), r30);
    r32 = DYMsg(r31, @selector(stringValue));
    goto label_0x463fa8;

label_0x463f94: ;
    goto label_0x463fa8;

label_0x463fa0: ;
    goto label_0x463ee0;

label_0x463fb8: ;

label_0x463dd0: ;
label_0x463e44: ;
label_0x463e50: ;
label_0x463e94: ;
label_0x463ea8: ;
label_0x463ebc: ;
label_0x463ee0: ;
label_0x463fa8: ;
label_0x463fb0: ;
    return (DYVal)DYVal();
}

// [0x463fbc..0x464018]
DYVal hook_or_fn_0x463fbc(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4;
    if (!arg0) goto label_0x464000;
    r1 = DYMsg(arg1, @selector(length));
    if (!r1) goto label_0x464000;
    r2 = DYMsg(arg0, @selector(valueForKey:), arg1);
    goto label_0x464004;
    r3 = DYCallSDK(objc_begin_catch, r2, arg1, arg1, arg3);
    r4 = DYCallSDK(objc_end_catch, r3, arg1, arg1, arg3);

label_0x464000: ;
    return 0;

label_0x464004: ;
    return (DYVal)DYVal();
}

// [0x464018..0x464294]
DYVal hook_or_fn_0x464018(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12, r13, r14, r15, r16;
    DYVal r17, r18, r19, r20, r21, r22, r23, r24, r25, r26, r27;
    DYVal local_0x100, local_0x90, local_0xd0;
    DYVal stack_chk_guard, v29, v8;
    double d0 = 0.0;
    r1 = DYMsg(arg0[0x20], @selector(layoutTabBarGeometry));
    if (arg0[0x28] != 1) goto label_0x464064;
    goto label_0x4640bc;

label_0x464064: ;
    r2 = DYMsg(arg0[0x20], @selector(compact));
    r3 = DYMsg(arg0[0x20], @selector(compact));
    r4 = DYCallSDK(CGAffineTransformMakeScale, r3);
    r5 = DYMsg(arg0[0x20], @selector(rubberBandOffset));
    r6 = DYCallSDK(CGAffineTransformMakeTranslation, r5);
    r7 = DYCallSDK(CGAffineTransformConcat, &local_0x100, &local_0xd0);

label_0x4640bc: ;
    r8 = DYMsg(arg0[0x20], @selector(buttonContainerView));
    r9 = DYMsg(r8, @selector(setTransform:), &local_0x100);
    r10 = DYMsg(arg0[0x20], @selector(tabButtons));
    r11 = DYMsg(r10, @selector(countByEnumeratingWithState:objects:count:), &local_0x90, (v29 - 0xf8), 16);
    if (!r11) goto label_0x464194;

label_0x464120: ;
    if ((*DYVal(v8)) == (*DYVal(v8))) goto label_0x464130;
    r12 = DYCallSDK(objc_enumerationMutation, r10);
    r13 = DYMsg((*DYVal(v8))[0], @selector(setAlpha:), d0);
    if (arg0[0x28] != 1) goto label_0x464154;
    r14 = DYCallSDK(CGAffineTransformMakeScale, r13);
    goto label_0x464158;

label_0x464158: ;
    r15 = DYMsg((*DYVal(v8))[0], @selector(setTransform:), &local_0x100);
    r16 = DYMsg((*DYVal(v8))[0], @selector(setUserInteractionEnabled:), &local_0x100);
    if ((0 + 1) < r11) goto label_0x464124;
    r17 = DYMsg(r10, @selector(countByEnumeratingWithState:objects:count:), &local_0x90, (v29 - 0xf8), 16);
    if (r17) goto label_0x464120;
    r18 = DYMsg(arg0[0x20], @selector(indicatorView));
    r19 = DYMsg(r18, @selector(setAlpha:), 1);
    if (arg0[0x28] != 1) goto label_0x4641d8;
    r20 = DYCallSDK(CGAffineTransformMakeScale, r18, &local_0x90, (v29 - 0xf8));
    goto label_0x4641dc;

label_0x4641dc: ;
    r21 = DYMsg(arg0[0x20], @selector(indicatorView));
    r22 = DYMsg(r21, @selector(setTransform:), &local_0x100);
    r23 = DYMsg(arg0[0x20], @selector(collapsedPillBtn));
    r24 = DYMsg(r23, @selector(setAlpha:), 0.0);
    if (arg0[0x28] != 1) goto label_0x464240;
    goto label_0x464250;

label_0x464240: ;
    r25 = DYCallSDK(CGAffineTransformMakeScale);

label_0x464250: ;
    r26 = DYMsg(arg0[0x20], @selector(collapsedPillBtn));
    r27 = DYMsg(r26, @selector(setTransform:), &local_0x100);
    if (stack_chk_guard != v8) goto label_0x464290;
    return r26;

label_0x464290: ;

label_0x464124: ;
label_0x464130: ;
label_0x464154: ;
label_0x464194: ;
label_0x4641d8: ;
    return (DYVal)DYVal();
}

// [0x464294..0x4642d4]
DYVal hook_or_fn_0x464294(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3;
    r1 = DYMsg(arg0[0x20], @selector(idleCollapsed));
    if (!(r1 & 1)) goto label_0x4642b4;
    return r1;

label_0x4642b4: ;
    r2 = DYMsg(arg0[0x20], @selector(collapsedPillBtn));
    r3 = DYMsg(r2, @selector(setHidden:), 1);
    return r2;
}

// [0x4642d4..0x4642dc]
DYVal hook_or_fn_0x4642d4(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    return DYMsg(arg0[0x20], @selector(layoutTabBarGeometry));
}

// [0x4642dc..0x464340]
DYVal hook_or_fn_0x4642dc(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6;
    if (!*(arg0 + 0x20)) goto label_0x464334;
    r1 = DYMsg(*(arg0 + 0x20), @selector(isMirrorBar));
    if ((r1 & 1)) goto label_0x464334;
    r2 = DYMsg(*(arg0 + 0x20), @selector(isDragging));
    if ((r2 & 1)) goto label_0x464334;
    r3 = DYMsg(*(arg0 + 0x20), @selector(isHidden));
    if ((r3 & 1)) goto label_0x464334;
    r4 = DYMsg(*(arg0 + 0x20), @selector(window));
    if (!r4) goto label_0x464334;
    r5 = hook_or_fn_0x45c628(r4, arg1, arg2, arg3);
    if (!r5) goto label_0x464334;
    r6 = DYMsg(*(arg0 + 0x20), @selector(setIdleCollapsed:animated:), 1, 1);

label_0x464334: ;
    return *(arg0 + 0x20);
}

// [0x464340..0x464378]
DYVal hook_or_fn_0x464340(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1;
    r1 = hook_or_fn_0x464378((*DYVal(0x8905a0)), @"消息", arg2, arg3);
    return r1;
}

// [0x464378..0x46451c] // Keys: DYInsDYskinDockHideBadges, DYInsTabBarRemoveBadge | Refs: NSMutableArray, UILabel
DYVal hook_or_fn_0x464378(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12, r13, r14, r15, r16;
    DYVal r17, r18, r19, r20, r21;
    DYVal local_0x0, local_0x40;
    DYVal stack_chk_guard, v30, v8;
    double d0 = 0.0;
    if (!arg0) goto label_0x4643d0;
    r1 = hook_or_fn_0x463d44(arg0, arg1, v30, arg3);
    if (!r1) goto label_0x4643d8;
    r2 = DYMsg(r1, @selector(length));
    goto label_0x4644f0;

label_0x4643d0: ;
    goto label_0x4644f4;
    r3 = DKPrefBool(@"DYInsTabBarRemoveBadge");
    if ((r3 & 1)) goto label_0x4643e8;
    r4 = DKPrefBool(@"DYInsDYskinDockHideBadges");
    if (!(r4 & 1)) goto label_0x4643f0;

label_0x4643e8: ;
    goto label_0x4644f0;
    r5 = DYMsg(objc_getClass("NSMutableArray"), @selector(arrayWithObject:), arg0);
    r6 = DYMsg(r5, @selector(count));
    if (!r6) goto label_0x4644e8;
    r7 = DYMsg(r5, @selector(firstObject));
    r8 = DYMsg(r5, @selector(removeObjectAtIndex:), 0);
    r9 = DYMsg(objc_getClass("UILabel"), @selector(class));
    r10 = DYCallSDK(objc_opt_isKindOfClass, r7, r9, 0);
    if (!(r10 & 1)) goto label_0x46448c;
    r11 = DYMsg(r7, @selector(isHidden));
    if ((r11 & 1)) goto label_0x46448c;
    r12 = DYMsg(r7, @selector(alpha));
    if (d0 <= 0.05) goto label_0x46448c;
    r13 = DYMsg(r7, @selector(text));
    r14 = DYMsg(r13, @selector(length));
    if (!r14) goto label_0x464488;
    r15 = DYMsg(r13, @selector(length));
    if (r15 > 4) goto label_0x464488;
    r16 = DYMsg(r13, @selector(isEqualToString:), arg1);
    if (!r16) goto label_0x464510;
    r17 = DYMsg(r7, @selector(subviews));
    r18 = DYMsg(r17, @selector(countByEnumeratingWithState:objects:count:), &local_0x0, &local_0x40, 16);
    if (!r18) goto label_0x4644dc;

label_0x4644b0: ;
    if ((*DYVal(v8)) == g_data_0x5c0000) goto label_0x4644c0;
    r19 = DYCallSDK(objc_enumerationMutation, r17);
    r20 = DYMsg(r5, @selector(addObject:), (*DYVal(v8))[0]);
    if ((0 + 1) < r18) goto label_0x4644b4;
    r21 = DYMsg(r17, @selector(countByEnumeratingWithState:objects:count:), &local_0x0, &local_0x40, 16);
    if (r21) goto label_0x4644b0;
    goto label_0x464414;

label_0x4644e8: ;
    if (stack_chk_guard != v8) goto label_0x464518;
    return 0;
    goto label_0x4644ec;

label_0x464518: ;

label_0x4643d8: ;
label_0x4643f0: ;
label_0x464414: ;
label_0x464488: ;
label_0x46448c: ;
label_0x4644b4: ;
label_0x4644c0: ;
label_0x4644dc: ;
label_0x4644ec: ;
label_0x4644f0: ;
label_0x4644f4: ;
label_0x464510: ;
    return (DYVal)DYVal();
}

// [0x46451c..0x4645a4] // Refs: UIImage
DYVal hook_or_fn_0x46451c(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3;
    DYVal local_0x0;
    if (arg3) goto label_0x464598;
    r1 = DYMsg(arg1, @selector(length));
    if (r1 < 64) goto label_0x464598;
    r2 = DYMsg(objc_getClass("UIImage"), @selector(imageWithData:), arg1);
    if (!r2) goto label_0x464594;
    r3 = DYCallSDK(dispatch_async, dispatch_main_q, &local_0x0, arg1, arg3);
    return arg1;

label_0x464594: ;
label_0x464598: ;
    return (DYVal)DYVal();
}

// [0x4645a4..0x4645d4]
DYVal hook_or_fn_0x4645a4(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2;
    if (!*(arg0 + 0x28)) goto label_0x4645c8;
    r1 = DYMsg(*(arg0 + 0x28), @selector(setCachedMyAvatarImage:), arg0[0x20]);
    r2 = DYMsg(*(arg0 + 0x28), @selector(refreshCollapsedPillContent));

label_0x4645c8: ;
    return *(arg0 + 0x28);
}

// [0x4645d4..0x4648c4] // Keys: DYInsDYskinGlassMode | Refs: NSUserDefaults, UIBlurEffect, UIColor, UIGlassEffect
DYVal hook_or_fn_0x4645d4(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12, r13, r14, r15, r16;
    DYVal r17, r18, r19, r20, r21, r22, r23, r24, r25, r26;
    DYVal v0, v2, v3, v30, v4, v5, v8, w1, w26;
    r1 = DYCallSDK(NSSelectorFromString, @"effectWithStyle:", arg1, v30, arg3);
    if (!DYCallSDK(NSClassFromString, @"UIGlassEffect")) goto label_0x464890;
    r2 = DYCallSDK(objc_opt_respondsToSelector, DYCallSDK(NSClassFromString, @"UIGlassEffect"), r1, v30, arg3);
    if (!(r2 & 1)) goto label_0x464890;
    r3 = hook_or_fn_0x45c768(r2, r1, v30, arg3);
    if (!w26) goto label_0x464668;
    r4 = DYMsg(objc_getClass("NSUserDefaults"), @selector(standardUserDefaults));
    r5 = DYMsg(r4, @selector(integerForKey:), @"DYInsDYskinGlassMode");
    goto label_0x46466c;

label_0x464668: ;

label_0x46466c: ;
    r6 = DYMsg(DYCallSDK(NSClassFromString, @"UIGlassEffect"), r1, v2);
    if (r6) goto label_0x4646a4;
    r7 = DYMsg(DYCallSDK(NSClassFromString, @"UIGlassEffect"), r1, 0);
    if (!r7) goto label_0x464890;

label_0x4646a4: ;
    r8 = DYCallSDK(NSSelectorFromString, @"setInteractive:");
    r9 = DYCallSDK(objc_opt_respondsToSelector, r7, r8);
    if (!(r9 & 1)) goto label_0x4646bc;
    r10 = DYMsg(r7, r8, 1);

label_0x4646bc: ;
    r11 = DYCallSDK(NSSelectorFromString, @"setTintColor:");
    r12 = DYCallSDK(objc_opt_respondsToSelector, r7, r11);
    if (!(r12 & 1)) goto label_0x4648b4;
    if (!w26) goto label_0x464704;
    if (!(r5 & 1)) goto label_0x464750;
    if (!arg0) goto label_0x4647e4;
    r13 = DYMsg(objc_getClass("UIColor"), @selector(colorWithWhite:alpha:), v2, v3);
    goto label_0x464834;

label_0x464704: ;
    if (!r3) goto label_0x464774;
    if (!arg0) goto label_0x464800;
    r14 = DYMsg(v8[0xbb0], @selector(colorWithRed:green:blue:alpha:), v2, v3, v4, v5);
    goto label_0x464858;

label_0x464750: ;
    if (!arg0) goto label_0x46481c;
    r15 = DYMsg(v0, @selector(colorWithWhite:alpha:), v2, v3);
    goto label_0x464834;

label_0x464774: ;
    if (!arg0) goto label_0x4647b0;
    if (!arg1) goto label_0x4647b0;
    r16 = DYMsg(v8[0xbb0], @selector(colorWithRed:green:blue:alpha:), v2, v3, v4, v5);
    goto label_0x464858;

label_0x4647b0: ;
    if (!arg0) goto label_0x464840;
    r17 = DYMsg(v0, @selector(colorWithRed:green:blue:alpha:), v2, v3, v4, v5);
    goto label_0x464858;

label_0x4647e4: ;
    r18 = DYMsg(v0, @selector(colorWithWhite:alpha:), v2, v3);
    goto label_0x464834;

label_0x464800: ;
    r19 = DYMsg(v0, @selector(colorWithWhite:alpha:), v2, v3);
    goto label_0x464858;

label_0x46481c: ;
    r20 = DYMsg(v0, @selector(colorWithWhite:alpha:), v2, v3);
    goto label_0x46485c;

label_0x464840: ;
    r21 = DYMsg(v0, @selector(colorWithWhite:alpha:), v2, v3);

label_0x464858: ;
    r22 = DYMsg(r7, r11, v0);
    goto label_0x4648b4;
    goto label_0x464880;
    goto label_0x464880;
    goto label_0x464880;
    goto label_0x464880;
    goto label_0x464880;

label_0x464880: ;
    if (w1 != 1) goto label_0x4648c0;
    r23 = DYCallSDK(objc_begin_catch);
    r24 = DYCallSDK(objc_end_catch, r23);

label_0x464890: ;
    r25 = DYMsg(objc_getClass("UIBlurEffect"), @selector(effectWithStyle:), ((arg0 != 0) ? DYVal(16 ) : DYVal(11)));

label_0x4648b4: ;
    return r25;

label_0x4648c0: ;
    r26 = __Unwind_Resume();

label_0x464834: ;
label_0x46485c: ;
    return (DYVal)DYVal();
}

// [0x464df4..0x464e54]
DYVal hook_or_fn_0x464df4(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3;
    DYVal v0;
    return (g_data_0x890608)(arg0, arg1, arg2, arg3);
    (*DYVal(0x8905c0)) = /* weak */ arg0;
    r1 = hook_or_fn_0x45c7b8(arg0, arg0, arg2, arg3);
    if (!r1) goto label_0x464e40;
    r2 = hook_or_fn_0x45c82c(r1, arg0, arg2, arg3);
    if (!r2) goto label_0x464e48;
    r3 = DYCallSDK(dispatch_time, 0, 0xa6e49c00, arg2, arg3);
    return DYCallSDK(dispatch_after, r3, dispatch_main_q, __global_block_0x469ec0, arg3);

label_0x464e40: ;
    return v0;

label_0x464e48: ;
    return hook_or_fn_0x41a338();
}

// [0x464e54..0x464eb4]
DYVal hook_or_fn_0x464e54(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6;
    DYVal v0;
    r1 = (g_data_0x890610)(arg0, arg1, arg2, arg3);
    (*DYVal(0x8905c0)) = /* weak */ arg0;
    r2 = hook_or_fn_0x45b3a4(arg0, arg0, arg2, arg3);
    if ((r2 & 1)) goto label_0x464e80;
    r3 = hook_or_fn_0x45a55c(r2, arg0, arg2, arg3);
    if (!r3) goto label_0x464e98;

label_0x464e80: ;
    r4 = hook_or_fn_0x45c7b8();
    if (!r4) goto label_0x464e98;
    if ((g_data_0x88bf10 & 1)) goto label_0x464e98;
    r5 = hook_or_fn_0x45c82c(r4);
    if (!r5) goto label_0x464ea0;

label_0x464e98: ;
    return v0;

label_0x464ea0: ;
    r6 = hook_or_fn_0x41a338();
    return hook_or_fn_0x41a3d8(1);
}

// [0x464eb4..0x464f1c]
DYVal hook_or_fn_0x464eb4(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4;
    DYVal local_0x0;
    DYVal v0, v29;
    r1 = (g_data_0x890618)(arg0, arg1, arg2, arg3);
    (*DYVal(0x8905c0)) = /* weak */ arg0;
    r2 = hook_or_fn_0x45b3a4(arg0, arg0, arg2, arg3);
    if ((r2 & 1)) goto label_0x464ee4;
    r3 = hook_or_fn_0x45a55c(r2, arg0, arg2, arg3);
    if (!r3) goto label_0x464f14;
    if ((g_data_0x88bf10 & 1)) goto label_0x464f14;
    *(v29 - 0x18) = /* weak */ arg0;
    r4 = DYCallSDK(dispatch_async, dispatch_main_q, &local_0x0, arg2, arg3);

label_0x464f14: ;
    return v0;

label_0x464ee4: ;
    return (DYVal)DYVal();
}

// [0x464f1c..0x464fb8]
DYVal hook_or_fn_0x464f1c(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8;
    DYVal local_0x0;
    DYVal v0, v29;
    r1 = (g_data_0x890620)(arg0, arg1, arg2, arg3);
    (*DYVal(0x8905c0)) = /* weak */ arg0;
    r2 = hook_or_fn_0x45b3a4(arg0, arg0, arg2, arg3);
    if ((r2 & 1)) goto label_0x464f50;
    r3 = hook_or_fn_0x45a55c(r2, arg0, arg2, arg3);
    if (!r3) goto label_0x464f9c;

label_0x464f50: ;
    if ((g_data_0x88bf15 & 1)) goto label_0x464f9c;
    if ((g_data_0x88bf10 & 1)) goto label_0x464f9c;
    g_data_0x88bf15 = 1;
    r4 = hook_or_fn_0x467cac(arg0, 1);
    *(v29 - 0x18) = /* weak */ arg0;
    r5 = DYCallSDK(dispatch_time, 0, 0x20c85580);
    r6 = DYCallSDK(dispatch_after, r5, dispatch_main_q, &local_0x0);

label_0x464f9c: ;
    r7 = hook_or_fn_0x45a55c();
    if (!r7) goto label_0x464fb0;
    r8 = hook_or_fn_0x4acb8c((*DYVal(0x890580)));

label_0x464fb0: ;
    return v0;
}

// [0x464fb8..0x465078]
DYVal hook_or_fn_0x464fb8(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6;
    DYVal v0;
    double d0 = 0.0;
    r1 = (g_data_0x890628)(arg0, arg1, arg2, arg3);
    if ((g_data_0x88bf12 & 1)) goto label_0x465060;
    r2 = hook_or_fn_0x45b3a4(r1, arg1, arg2, arg3);
    if (!r2) goto label_0x465060;
    if (!(*DYVal(0x890580))) goto label_0x465060;
    r3 = hook_or_fn_0x468874((*DYVal(0x890580)), arg1, arg2, arg3);
    if (!r3) goto label_0x465060;
    r4 = DYMsg((*DYVal(0x890580)), @selector(isHidden));
    if ((r4 & 1)) goto label_0x465030;
    r5 = DYMsg((*DYVal(0x890580)), @selector(alpha));
    if (d0 <= 0.99) goto label_0x465048;
    return DYCallSDK(dispatch_async, dispatch_main_q, __global_block_0x469e5c, arg2, arg3);
    if (!g_data_0x8905d0) goto label_0x465068;
    r6 = DYMsg(g_data_0x8905d0, @selector(isHidden));
    if ((r6 & 1)) goto label_0x465034;

label_0x465060: ;
    return v0;
    return (*DYVal(0x890580));

label_0x465030: ;
label_0x465034: ;
label_0x465048: ;
label_0x465068: ;
    return (DYVal)DYVal();
}

// [0x465078..0x46510c]
DYVal hook_or_fn_0x465078(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4;
    DYVal v0;
    if (!arg2) goto label_0x4650d0;
    r1 = hook_or_fn_0x468874((*DYVal(0x890580)), arg1, arg2, arg3);
    if (!r1) goto label_0x4650d0;
    return (g_data_0x890630)(arg0, arg1, 0, 0);

label_0x4650d0: ;
    r2 = (g_data_0x890630)(arg0, arg1, arg2, arg3);
    r3 = hook_or_fn_0x45a55c(r2, arg1, arg2, arg3);
    if (!r3) goto label_0x465104;
    r4 = hook_or_fn_0x4acb8c((*DYVal(0x890580)), arg1, arg2, arg3);
    return (*DYVal(0x890580));

label_0x465104: ;
    return v0;
}

// [0x46510c..0x465188]
DYVal hook_or_fn_0x46510c(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3;
    DYVal v0;
    if (!arg2) goto label_0x465154;
    r1 = hook_or_fn_0x468874((*DYVal(0x890580)), arg1, arg2, arg3);
    if (!r1) goto label_0x465154;
    return (g_data_0x890638)(arg0, arg1, 0, g_data_0x890638);

label_0x465154: ;
    return (g_data_0x890638)(arg0, arg1, arg2);
    r2 = hook_or_fn_0x45a55c(arg0, arg1, arg2);
    if (!r2) goto label_0x465180;
    r3 = hook_or_fn_0x4acb8c((*DYVal(0x890580)), arg1, arg2);
    return (*DYVal(0x890580));

label_0x465180: ;
    return v0;
}

// [0x465188..0x4651f0]
DYVal hook_or_fn_0x465188(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3;
    if (!arg2) goto label_0x4651cc;
    r1 = hook_or_fn_0x469c38(arg3, arg1, arg2, arg3);
    if ((r1 & 1)) goto label_0x4651cc;
    r2 = hook_or_fn_0x468874((*DYVal(0x890580)), arg1, arg2, arg3);
    if (!(r2 & 1)) goto label_0x4651cc;

label_0x4651cc: ;
    r3 = (g_data_0x890640)(arg0, arg1, 0, arg3);
    return arg3;
}

// [0x4651f0..0x465268]
DYVal hook_or_fn_0x4651f0(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3;
    double d8 = 0.0;
    if (d8 <= 0.99) goto label_0x465244;
    r1 = hook_or_fn_0x469c38(arg2, arg1, arg2, arg3);
    if ((r1 & 1)) goto label_0x465244;
    r2 = hook_or_fn_0x468874((*DYVal(0x890580)), arg1, arg2, arg3);
    if ((r2 & 1)) goto label_0x465248;

label_0x465244: ;

label_0x465248: ;
    r3 = (g_data_0x890648)(arg0, arg1, arg2, arg3);
    return arg2;
}

// [0x465268..0x465390] // Refs: UINavigationController
DYVal hook_or_fn_0x465268(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12, r13, r14, r15, r16;
    DYVal r17;
    r1 = (g_data_0x890658)(arg0, arg1, arg2, arg3);
    r2 = DYMsg(arg0, @selector(selectedViewController));
    r3 = DYMsg(objc_getClass("UINavigationController"), @selector(class));
    r4 = DYCallSDK(objc_opt_isKindOfClass, r2, r3, arg2, arg3);
    if (!(r4 & 1)) goto label_0x4652c0;
    r5 = DYMsg(arg0, @selector(selectedViewController));
    goto label_0x4652c4;

label_0x4652c0: ;
    if (!arg2) goto label_0x46534c;
    r6 = hook_or_fn_0x45b3a4(r2);
    if (!r6) goto label_0x465384;
    if (!0) goto label_0x465384;
    r7 = DYMsg(0, @selector(viewControllers));
    r8 = DYMsg(r7, @selector(count));
    if (!r8) goto label_0x465380;
    r9 = DYMsg(0, @selector(viewControllers));
    r10 = DYMsg(r9, @selector(count));
    if (r10 > 2) goto label_0x465384;
    r11 = DYMsg(0, @selector(viewControllers));
    r12 = DYMsg(r11, @selector(firstObject));
    r13 = hook_or_fn_0x46952c(0, r12, 0);
    r14 = hook_or_fn_0x469860(0, r12, 0);
    goto label_0x465384;

label_0x46534c: ;
    r15 = DYMsg(r11, @selector(navigationPopTransitionFlag));
    if (r15) goto label_0x465384;
    if (!g_data_0x88bf17) goto label_0x465384;
    r16 = DYMsg(0, @selector(transitionCoordinator));
    if (r16) goto label_0x465384;
    r17 = hook_or_fn_0x467bdc(0);
    goto label_0x465384;

label_0x465384: ;
    return 0;

label_0x4652c4: ;
label_0x465380: ;
    return (DYVal)DYVal();
}

// [0x465390..0x4654b8] // Refs: UINavigationController
DYVal hook_or_fn_0x465390(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12, r13, r14, r15, r16;
    DYVal r17;
    r1 = (g_data_0x890660)(arg0, arg1, arg2, arg3);
    r2 = DYMsg(arg0, @selector(selectedViewController));
    r3 = DYMsg(objc_getClass("UINavigationController"), @selector(class));
    r4 = DYCallSDK(objc_opt_isKindOfClass, r2, r3, arg2, arg3);
    if (!(r4 & 1)) goto label_0x4653e8;
    r5 = DYMsg(arg0, @selector(selectedViewController));
    goto label_0x4653ec;

label_0x4653e8: ;
    if (!arg2) goto label_0x465474;
    r6 = hook_or_fn_0x45b3a4(r2);
    if (!r6) goto label_0x4654ac;
    if (!0) goto label_0x4654ac;
    r7 = DYMsg(0, @selector(viewControllers));
    r8 = DYMsg(r7, @selector(count));
    if (!r8) goto label_0x4654a8;
    r9 = DYMsg(0, @selector(viewControllers));
    r10 = DYMsg(r9, @selector(count));
    if (r10 > 2) goto label_0x4654ac;
    r11 = DYMsg(0, @selector(viewControllers));
    r12 = DYMsg(r11, @selector(firstObject));
    r13 = hook_or_fn_0x46952c(0, r12, 0);
    r14 = hook_or_fn_0x469860(0, r12, 0);
    goto label_0x4654ac;

label_0x465474: ;
    r15 = DYMsg(r11, @selector(navigationTransitionFlag));
    if (r15) goto label_0x4654ac;
    if (!g_data_0x88bf17) goto label_0x4654ac;
    r16 = DYMsg(0, @selector(transitionCoordinator));
    if (r16) goto label_0x4654ac;
    r17 = hook_or_fn_0x467bdc(0);
    goto label_0x4654ac;

label_0x4654ac: ;
    return 0;

label_0x4653ec: ;
label_0x4654a8: ;
    return (DYVal)DYVal();
}

// [0x4654b8..0x465554] // Refs: UINavigationController
DYVal hook_or_fn_0x4654b8(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8;
    DYVal cond;
    return (g_data_0x890668)(arg0, arg1, arg2, arg3);
    r1 = DYMsg(objc_getClass("UINavigationController"), @selector(class));
    r2 = DYCallSDK(objc_opt_isKindOfClass, arg2, r1, arg2, arg3);
    r3 = DYMsg(arg0, @selector(navigationTransitionFlag));
    if ((r3 & 1)) goto label_0x465544;
    r4 = DYMsg(arg0, @selector(navigationPopTransitionFlag));
    if ((r4 & 1)) goto label_0x465544;
    r5 = DYMsg(((cond != 0) ? DYVal(arg2 ) : DYVal(0)), @selector(transitionCoordinator));
    if (r5) goto label_0x465544;
    r6 = hook_or_fn_0x467bdc(((cond != 0) ? DYVal(arg2 ) : DYVal(0)), r1, arg2, arg3);
    if (!arg3) goto label_0x465544;
    r7 = hook_or_fn_0x468874((*DYVal(0x890580)), r1, arg2, arg3);
    if (!r7) goto label_0x465544;
    r8 = hook_or_fn_0x468d68((*DYVal(0x890580)), r1, arg2, arg3);
    return arg2;

label_0x465544: ;
    return (DYVal)DYVal();
}

// [0x465554..0x46566c]
DYVal hook_or_fn_0x465554(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12, r13;
    if (!arg3) goto label_0x46564c;
    r1 = hook_or_fn_0x45b3a4(arg2, arg1, arg2, arg3);
    if (!r1) goto label_0x46564c;
    r2 = DYMsg(arg0, @selector(viewControllers));
    r3 = DYMsg(r2, @selector(count));
    if (r3 != 1) goto label_0x46564c;
    r4 = DYMsg(arg0, @selector(viewControllers));
    r5 = DYMsg(r4, @selector(firstObject));
    if (!r5) goto label_0x46564c;
    r6 = hook_or_fn_0x46952c(arg0, r5, 0, arg3);
    r7 = (g_data_0x890678)(arg0, arg1, arg2, 1);
    if (!g_data_0x8905d8) goto label_0x46563c;
    r8 = DYMsg(g_data_0x8905d8, @selector(superview));
    r9 = DYMsg(r5, @selector(view));
    if (r8 != r9) goto label_0x46563c;
    r10 = DYMsg(r5, @selector(view));
    r11 = DYMsg(r10, @selector(bringSubviewToFront:), g_data_0x8905d8);

label_0x46563c: ;
    r12 = hook_or_fn_0x469860(arg0);
    goto label_0x465660;

label_0x46564c: ;
    r13 = (g_data_0x890678)(arg0, r10, arg2, r9);

label_0x465660: ;
    return arg2;
}

// [0x46566c..0x465778]
DYVal hook_or_fn_0x46566c(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12;
    if (!arg2) goto label_0x4656e0;
    r1 = hook_or_fn_0x45b3a4(arg0, arg1, arg2, arg3);
    if (!r1) goto label_0x4656e0;
    r2 = DYMsg(arg0, @selector(viewControllers));
    r3 = DYMsg(r2, @selector(count));
    if (r3 != 2) goto label_0x4656e0;
    r4 = DYMsg(arg0, @selector(viewControllers));
    r5 = DYMsg(r4, @selector(firstObject));
    goto label_0x4656e8;

label_0x4656e0: ;

label_0x4656e8: ;
    r6 = (g_data_0x890680)(arg0, arg1, arg2);
    if (!0) goto label_0x465720;
    if (!0) goto label_0x465720;
    r7 = hook_or_fn_0x46952c(arg0, 0, 0);
    r8 = hook_or_fn_0x469860(arg0, 0, 0);
    goto label_0x465768;

label_0x465720: ;
    r9 = hook_or_fn_0x45b3a4();
    if (!r9) goto label_0x465768;
    r10 = DYMsg(arg0, @selector(transitionCoordinator));
    if (!r10) goto label_0x465754;
    r11 = DYMsg(r10, @selector(animateAlongsideTransition:completion:), 0, __global_block_0x469c0c);
    goto label_0x465764;
    r12 = DYCallSDK(dispatch_async, dispatch_main_q, __global_block_0x469be0, 0, __global_block_0x469c0c);
    return r6;

label_0x465754: ;
label_0x465764: ;
label_0x465768: ;
    return (DYVal)DYVal();
}

// [0x465778..0x465850]
DYVal hook_or_fn_0x465778(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10;
    if (!arg2) goto label_0x4657e8;
    r1 = hook_or_fn_0x45b3a4(arg0, arg1, arg2, arg3);
    if (!r1) goto label_0x4657e8;
    r2 = DYMsg(arg0, @selector(viewControllers));
    r3 = DYMsg(r2, @selector(count));
    if (r3 < 2) goto label_0x4657e8;
    r4 = DYMsg(arg0, @selector(viewControllers));
    r5 = DYMsg(r4, @selector(firstObject));
    goto label_0x4657f0;

label_0x4657e8: ;

label_0x4657f0: ;
    r6 = (g_data_0x890688)(arg0, arg1, arg2);
    if (!0) goto label_0x465828;
    if (!0) goto label_0x465828;
    r7 = hook_or_fn_0x46952c(arg0, 0, 0);
    r8 = hook_or_fn_0x469860(arg0, 0, 0);
    goto label_0x465840;

label_0x465828: ;
    r9 = hook_or_fn_0x45b3a4();
    if (!r9) goto label_0x465840;
    r10 = DYCallSDK(dispatch_async, dispatch_main_q, __global_block_0x469bb4);
    return r6;

label_0x465840: ;
    return (DYVal)DYVal();
}

// [0x465850..0x46591c]
DYVal hook_or_fn_0x465850(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8;
    if (!arg3) goto label_0x4658c4;
    r1 = hook_or_fn_0x45b3a4(arg2, arg1, arg2, arg3);
    if (!r1) goto label_0x4658c4;
    r2 = DYMsg(arg0, @selector(viewControllers));
    r3 = DYMsg(r2, @selector(count));
    if (r3 < 2) goto label_0x4658cc;
    r4 = DYMsg(arg0, @selector(viewControllers));
    r5 = DYMsg(r4, @selector(firstObject));
    goto label_0x4658d0;

label_0x4658c4: ;
    goto label_0x4658d4;

label_0x4658cc: ;

label_0x4658d4: ;
    r6 = (g_data_0x890690)(arg0, arg1, arg2, arg3);
    if (!arg2) goto label_0x46590c;
    if (!0) goto label_0x46590c;
    r7 = hook_or_fn_0x46952c(arg0, arg2, 0, arg3);
    r8 = hook_or_fn_0x469860(arg0, arg2, 0, arg3);
    return r6;

label_0x4658d0: ;
label_0x46590c: ;
    return (DYVal)DYVal();
}

// [0x46591c..0x4659b8]
DYVal hook_or_fn_0x46591c(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6, r7;
    DYVal v0;
    r1 = (g_data_0x890698)(arg0, arg1, arg2, arg3);
    r2 = DYMsg(arg0, @selector(transitionCoordinator));
    if (!r2) goto label_0x465958;

label_0x465950: ;
    return v0;

label_0x465958: ;
    r3 = hook_or_fn_0x4691d8();
    if ((r3 & 1)) goto label_0x4659a8;
    r4 = hook_or_fn_0x467bdc(arg0);
    if (!arg2) goto label_0x4659a8;
    r5 = DYMsg(arg0, @selector(viewControllers));
    r6 = DYMsg(r5, @selector(count));
    if (r6 >= 2) goto label_0x4659b0;
    r7 = hook_or_fn_0x468874((*DYVal(0x890580)));
    if (!r7) goto label_0x4659a8;
    return hook_or_fn_0x468d68(r5);

label_0x4659a8: ;
    return v0;

label_0x4659b0: ;
    goto label_0x465950;
    return (DYVal)DYVal();
}

// [0x4659b8..0x465a8c] // Refs: UIGestureRecognizer
DYVal hook_or_fn_0x4659b8(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10;
    r1 = hook_or_fn_0x45b3a4(arg3, arg1, arg2, arg3);
    if (!r1) goto label_0x465a48;
    r2 = DYMsg(arg0, @selector(navigationController));
    r3 = DYMsg(r2, @selector(viewControllers));
    r4 = DYMsg(r3, @selector(count));
    if (r4 > 1) goto label_0x465a48;
    r5 = DYMsg(objc_getClass("UIGestureRecognizer"), @selector(class));
    r6 = DYCallSDK(objc_opt_isKindOfClass, arg2, r5, arg2, arg3);
    r7 = DYMsg(arg0, @selector(navigationController));
    r8 = hook_or_fn_0x46952c(r7, arg0, ((r4 != 1) ? DYVal(arg2 ) : DYVal(0)), arg3);

label_0x465a48: ;
    return (g_data_0x8906a8)(arg0, arg1, arg2, arg3);
    if (g_data_0x88bf17 != 1) goto label_0x465a7c;
    r9 = DYMsg(arg0, @selector(navigationController));
    r10 = hook_or_fn_0x469860(r9, arg1, arg2, arg3);
    return arg2;

label_0x465a7c: ;
    return (DYVal)DYVal();
}

// [0x465a8c..0x465b40]
DYVal hook_or_fn_0x465a8c(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8;
    r1 = hook_or_fn_0x45b3a4(arg2, arg1, arg2, arg3);
    if (!r1) goto label_0x465b00;
    r2 = DYMsg(arg0, @selector(navigationController));
    r3 = DYMsg(r2, @selector(viewControllers));
    r4 = DYMsg(r3, @selector(count));
    if (r4 > 1) goto label_0x465b00;
    r5 = DYMsg(arg0, @selector(navigationController));
    r6 = hook_or_fn_0x46952c(r5, arg0, 0, arg3);

label_0x465b00: ;
    return (g_data_0x8906b0)(arg0, arg1, arg2);
    if (g_data_0x88bf17 != 1) goto label_0x465b34;
    r7 = DYMsg(arg0, @selector(navigationController));
    r8 = hook_or_fn_0x469860(r7, arg1, arg2);

label_0x465b34: ;
    return arg2;
}

// [0x465b40..0x465b7c]
DYVal hook_or_fn_0x465b40(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3;
    r1 = (g_data_0x8906b8)(arg0, arg1, arg2, arg3);
    r2 = DYMsg(arg0, @selector(navigationController));
    r3 = hook_or_fn_0x467bdc(r2, arg1, arg2, arg3);
    return r2;
}

// [0x465b7c..0x465bb8]
DYVal hook_or_fn_0x465b7c(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3;
    r1 = (g_data_0x8906c0)(arg0, arg1, arg2, arg3);
    r2 = DYMsg(arg0, @selector(navigationController));
    r3 = hook_or_fn_0x467bdc(r2, arg1, arg2, arg3);
    return r2;
}

// [0x465bb8..0x465bec]
DYVal hook_or_fn_0x465bb8(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1;
    r1 = (g_data_0x8906d0)(arg0, arg1, arg2, arg3);
    g_data_0x8905c8 = (g_data_0x8905c8 + 1);
    return hook_or_fn_0x4694f8(r1, arg1, arg2, arg3);
}

// [0x465bec..0x465c08]
DYVal hook_or_fn_0x465bec(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1;
    r1 = (g_data_0x8906d8)(arg0, arg1, arg2, arg3);
    return hook_or_fn_0x4694f8(r1, arg1, arg2, arg3);
}

// [0x465c08..0x465c4c]
DYVal hook_or_fn_0x465c08(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1;
    DYVal cond;
    r1 = (g_data_0x8906e0)(arg0, arg1, arg2, arg3);
    if (cond < 0) goto label_0x465c44;
    g_data_0x8905c8 = (g_data_0x8905c8 - 1);
    if (cond == 0) goto label_0x465c44;
    return r1;

label_0x465c44: ;
    return hook_or_fn_0x468d68();
}

// [0x465c4c..0x465c84]
DYVal hook_or_fn_0x465c4c(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1;
    r1 = (g_data_0x8906e8)(arg0, arg1, arg2, arg3);
    if (g_data_0x8905c8 <= 0) goto label_0x465c7c;
    return r1;

label_0x465c7c: ;
    return hook_or_fn_0x468d68();
}

// [0x465c84..0x465d24]
DYVal hook_or_fn_0x465c84(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4;
    DYVal v0;
    if (!arg2) goto label_0x465cf4;
    if (arg0 == (*DYVal(0x890580))) goto label_0x465cc4;
    if (!(*DYVal(0x890580))) goto label_0x465cc4;
    goto label_0x465cf4;

label_0x465cc4: ;
    r1 = hook_or_fn_0x468874(arg0);
    if (!r1) goto label_0x465cf4;
    r2 = (g_data_0x8906f8)(arg0, arg1, 0);
    r3 = hook_or_fn_0x45a55c(r2, arg1, 0);
    if ((r3 & 1)) goto label_0x465d0c;

label_0x465cec: ;
    return v0;

label_0x465cf4: ;
    return (g_data_0x8906f8)(arg0, arg1, arg2);
    r4 = hook_or_fn_0x45a55c(arg0, arg1, arg2);
    if (!r4) goto label_0x465cec;

label_0x465d0c: ;
    return hook_or_fn_0x4acb8c(arg0);
}

// [0x465d24..0x465dd0]
DYVal hook_or_fn_0x465d24(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4;
    DYVal v0;
    double d8 = 0.0;
    if (d8 <= 0.99) goto label_0x465da0;
    if (arg0 == (*DYVal(0x890580))) goto label_0x465d6c;
    if (!(*DYVal(0x890580))) goto label_0x465d6c;
    goto label_0x465da0;

label_0x465d6c: ;
    r1 = hook_or_fn_0x468874(arg0);
    if (!r1) goto label_0x465da0;
    r2 = (g_data_0x890700)(arg0, arg1);
    r3 = hook_or_fn_0x45a55c(r2, arg1);
    if ((r3 & 1)) goto label_0x465db8;

label_0x465d98: ;
    return v0;

label_0x465da0: ;
    return (g_data_0x890700)(arg0, arg1);
    r4 = hook_or_fn_0x45a55c(arg0, arg1);
    if (!r4) goto label_0x465d98;

label_0x465db8: ;
    return hook_or_fn_0x4acb8c(arg0);
}

// [0x465dd0..0x465e70]
DYVal hook_or_fn_0x465dd0(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1;
    DYVal local_0x0;
    if (arg2[0x28] > 12) goto label_0x465e04;
    if (arg2[0x20] <= 12) goto label_0x465e54;
    if (arg0 == (*DYVal(0x890580))) goto label_0x465e24;
    if (!(*DYVal(0x890580))) goto label_0x465e24;
    goto label_0x465e54;

label_0x465e24: ;
    r1 = hook_or_fn_0x468874(arg0);
    if (!r1) goto label_0x465e54;
    goto label_0x465e60;

label_0x465e54: ;
    return (g_data_0x890708)(arg0, arg1, &local_0x0);
    return arg0;

label_0x465e04: ;
label_0x465e60: ;
    return (DYVal)DYVal();
}

// [0x465e70..0x465ee8]
DYVal hook_or_fn_0x465e70(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1;
    double d0 = 0.0;
    if (d0 <= 1) goto label_0x465ed0;
    if (arg0 == (*DYVal(0x890580))) goto label_0x465eb8;
    if (!(*DYVal(0x890580))) goto label_0x465eb8;
    goto label_0x465ed0;

label_0x465eb8: ;
    r1 = hook_or_fn_0x468874(arg0);

label_0x465ed0: ;
    return (g_data_0x890710)(arg0, arg1, g_data_0x890710);
}

// [0x465ee8..0x465f14]
DYVal hook_or_fn_0x465ee8(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1;
    r1 = (g_data_0x890718)(arg0, arg1, arg2, arg3);
    return hook_or_fn_0x4668fc(arg0, arg1, arg2, arg3);
}

// [0x465f14..0x465f4c]
DYVal hook_or_fn_0x465f14(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2;
    DYVal v0;
    r1 = (g_data_0x890720)(arg0, arg1, arg2, arg3);
    r2 = hook_or_fn_0x45a55c(r1, arg1, arg2, arg3);
    if (!r2) goto label_0x465f44;
    return hook_or_fn_0x4acb8c(arg0, arg1, arg2, arg3);

label_0x465f44: ;
    return v0;
}

// [0x465f4c..0x465f90]
DYVal hook_or_fn_0x465f4c(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4;
    DYVal v0;
    r1 = (g_data_0x890728)(arg0, arg1, arg2, arg3);
    r2 = hook_or_fn_0x45b3a4(r1, arg1, arg2, arg3);
    if (!r2) goto label_0x465f74;
    r3 = hook_or_fn_0x466874(r2, arg1, arg2, arg3);

label_0x465f74: ;
    r4 = hook_or_fn_0x45a55c();
    if (!r4) goto label_0x465f88;
    return hook_or_fn_0x4acb8c(arg0);

label_0x465f88: ;
    return v0;
}

// [0x465f90..0x465fbc]
DYVal hook_or_fn_0x465f90(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1;
    r1 = (g_data_0x890738)(arg0, arg1, arg2, arg3);
    return hook_or_fn_0x467b3c(arg0, arg1, arg2, arg3);
}

// [0x465fbc..0x466008]
DYVal hook_or_fn_0x465fbc(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2;
    DYVal v0;
    r1 = (g_data_0x890740)(arg0, arg1, arg2, arg3);
    r2 = DYMsg(arg0, @selector(window));
    if (!r2) goto label_0x466000;
    return hook_or_fn_0x467b3c(arg0, arg1, arg2, arg3);

label_0x466000: ;
    return v0;
}

// [0x466008..0x466054]
DYVal hook_or_fn_0x466008(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4;
    DYVal v0;
    r1 = (g_data_0x890750)(arg0, arg1, arg2, arg3);
    r2 = hook_or_fn_0x45b3a4(r1, arg1, arg2, arg3);
    if (!r2) goto label_0x466030;
    return hook_or_fn_0x466874(r2, arg1, arg2, arg3);

label_0x466030: ;
    r3 = hook_or_fn_0x45a55c();
    if (!r3) goto label_0x46604c;
    r4 = hook_or_fn_0x4acb8c((*DYVal(0x890580)));
    return (*DYVal(0x890580));

label_0x46604c: ;
    return v0;
}

// [0x466054..0x4660b8]
DYVal hook_or_fn_0x466054(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4;
    r1 = (g_data_0x890760)(arg0, arg1, arg2, arg3);
    if (!g_data_0x8905d0) goto label_0x466094;
    r2 = DYMsg(g_data_0x8905d0, @selector(refreshBadges:), g_data_0x8905b0);
    goto label_0x4660ac;

label_0x466094: ;
    r3 = hook_or_fn_0x45a55c();
    if (!r3) goto label_0x4660ac;
    r4 = hook_or_fn_0x4acb8c((*DYVal(0x890580)));

label_0x4660ac: ;
    return r1;
}

// [0x4660b8..0x466110]
DYVal hook_or_fn_0x4660b8(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3;
    DYVal v0;
    r1 = (g_data_0x890768)(arg0, arg1, arg2, arg3);
    if (!g_data_0x8905d0) goto label_0x4660ec;
    return DYMsg(g_data_0x8905d0, @selector(refreshBadges:), g_data_0x8905b0);

label_0x4660ec: ;
    r2 = hook_or_fn_0x45a55c();
    if (!r2) goto label_0x466108;
    r3 = hook_or_fn_0x4acb8c((*DYVal(0x890580)));
    return (*DYVal(0x890580));

label_0x466108: ;
    return v0;
}

// [0x466110..0x466140]
DYVal hook_or_fn_0x466110(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1;
    DYVal v0;
    r1 = (g_data_0x890778)(arg0, arg1, arg2, arg3);
    if (!g_data_0x8905d0) goto label_0x466138;
    return hook_or_fn_0x466874(r1, arg1, arg2, arg3);

label_0x466138: ;
    return v0;
}

// [0x466140..0x466170]
DYVal hook_or_fn_0x466140(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1;
    DYVal v0;
    r1 = (g_data_0x890780)(arg0, arg1, arg2, arg3);
    if (!g_data_0x8905d0) goto label_0x466168;
    return hook_or_fn_0x466874(r1, arg1, arg2, arg3);

label_0x466168: ;
    return v0;
}

// [0x466170..0x4661bc]
DYVal hook_or_fn_0x466170(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3;
    DYVal v0;
    r1 = (g_data_0x890790)(arg0, arg1, arg2, arg3);
    if (!g_data_0x8905d0) goto label_0x466198;
    return hook_or_fn_0x466874(r1, arg1, arg2, arg3);

label_0x466198: ;
    r2 = hook_or_fn_0x45a55c();
    if (!r2) goto label_0x4661b4;
    r3 = hook_or_fn_0x4acb8c((*DYVal(0x890580)));
    return (*DYVal(0x890580));

label_0x4661b4: ;
    return v0;
}

// [0x4661bc..0x4661f4]
DYVal hook_or_fn_0x4661bc(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1;
    return (g_data_0x8907a0)(arg0, arg1, arg2, arg3);
    r1 = hook_or_fn_0x4666b4(arg0, arg2, arg2, arg3);
    return arg2;
}

// [0x4661f4..0x46622c]
DYVal hook_or_fn_0x4661f4(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1;
    return (g_data_0x8907a8)(arg0, arg1, arg2, arg3);
    r1 = hook_or_fn_0x4666b4(arg0, arg2, arg2, arg3);
    return arg2;
}

// [0x46622c..0x4662b4]
DYVal hook_or_fn_0x46622c(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4;
    DYVal v0, v30;
    double d8 = 0.0;
    r1 = (g_data_0x8907b0)(arg0, arg1, arg2, arg3);
    if (!(arg3 & 1)) goto label_0x466298;
    r2 = DYMsg(arg2, @selector(contentOffset));
    if (d8 <= -12) goto label_0x4662ac;
    r3 = hook_or_fn_0x463bd4(0, arg1, arg2, arg3);
    return hook_or_fn_0x3e642c(0, v30, arg2, arg3);
    r4 = hook_or_fn_0x4666b4(arg0, arg2, arg2, arg3);
    return arg2;

label_0x4662ac: ;
    return v0;

label_0x466298: ;
    return (DYVal)DYVal();
}

// [0x4662b4..0x4666b4] // Refs: NSNumber, NSThread, UITextView
DYVal hook_or_fn_0x4662b4(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12, r13, r14, r15, r16;
    DYVal r17, r18, r19, r20, r21, r22, r23, r24, r25, r26, r27, r28, r29, r30, r31, r32;
    DYVal r33, r34, r35, r36, r37, r38, r39, r40, r41, r42, r43, r44, r45, r46, r47, r48;
    DYVal r49, r50, r51, r52;
    DYVal v30;
    double d0 = 0.0, d10 = 0.0, d12 = 0.0, d3 = 0.0, d8 = 0.0;
    r1 = (g_data_0x8907c0)(arg0, arg1, v30, arg3);
    if (!arg0) goto label_0x466354;
    r2 = DYMsg(objc_getClass("NSThread"), @selector(isMainThread));
    if (!r2) goto label_0x466354;
    r3 = hook_or_fn_0x45c600(r2, arg1, v30, arg3);
    if (!r3) goto label_0x466354;
    if (!g_data_0x8905d0) goto label_0x466354;
    r4 = DYMsg(g_data_0x8905d0, @selector(window));
    if (!r4) goto label_0x466354;
    r5 = DYMsg(arg0, @selector(window));
    r6 = DYMsg(g_data_0x8905d0, @selector(window));
    if (r5 != r6) goto label_0x46634c;
    r7 = DYMsg(g_data_0x8905d0, @selector(isHidden));
    if (!(r7 & 1)) goto label_0x466368;

label_0x466354: ;

label_0x466358: ;

label_0x46635c: ;
    return arg0;

label_0x466368: ;
    r8 = DYMsg(g_data_0x8905d0, @selector(alpha));
    if (d8 > 0.05) goto label_0x466354;
    r9 = DYMsg(arg0, @selector(isScrollEnabled));
    if (!r9) goto label_0x466354;
    r10 = DYMsg(arg0, @selector(isHidden));
    if ((r10 & 1)) goto label_0x466354;
    r11 = DYMsg(arg0, @selector(alpha));
    if (d0 > 0.05) goto label_0x466354;
    r12 = DYMsg(objc_getClass("UITextView"), @selector(class));
    r13 = DYCallSDK(objc_opt_isKindOfClass, arg0, r12);
    if ((r13 & 1)) goto label_0x466354;
    r14 = DYMsg(arg0, @selector(isPagingEnabled));
    if (!r14) goto label_0x4663dc;
    r15 = DYMsg(arg0, @selector(bounds));
    if (d3 >= 450) goto label_0x466354;
    r16 = DYMsg(arg0, @selector(bounds));
    r17 = DYCallSDK(CGRectGetHeight, r16, r12);
    if (450 > 260) goto label_0x466354;
    r18 = DYMsg(arg0, @selector(bounds));
    r19 = DYCallSDK(CGRectGetWidth, r18, r12);
    if (450 > 220) goto label_0x466354;
    r20 = DYMsg(arg0, @selector(contentSize));
    r21 = DYMsg(arg0, @selector(bounds));
    r22 = DYCallSDK(CGRectGetHeight, r21, r12);
    if (d8 ls (450 + 40)) goto label_0x466354;
    if (!arg0) goto label_0x4664c8;
    r23 = DYMsg(arg0, @selector(class));
    r24 = DYCallSDK(NSStringFromClass, r23, r12);
    r25 = DYMsg(r24, @selector(containsString:), @"Comment");
    if ((r25 & 1)) goto label_0x46634c;
    r26 = DYMsg(r24, @selector(containsString:), @"Share");
    if ((r26 & 1)) goto label_0x46634c;
    r27 = DYMsg(r24, @selector(containsString:), @"ActionSheet");
    if ((r27 & 1)) goto label_0x46634c;
    r28 = DYMsg(r24, @selector(containsString:), @"Settings");
    if ((r28 & 1)) goto label_0x46634c;
    r29 = DYMsg(r24, @selector(containsString:), @"DISettings");
    if ((r29 & 1)) goto label_0x46634c;
    r30 = DYMsg(arg0, @selector(superview));
    if (r30) goto label_0x46645c;
    r31 = DYMsg(arg0, @selector(isDragging));
    if ((r31 & 1)) goto label_0x4664dc;
    r32 = DYMsg(arg0, @selector(isDecelerating));
    if (!r32) goto label_0x46635c;
    r33 = DYMsg(arg0, @selector(adjustedContentInset));
    r34 = DYMsg(arg0, @selector(contentOffset));
    if (40 ls (10 - 0.05)) goto label_0x46659c;
    r35 = DYCallSDK(objc_getAssociatedObject, arg0, 0x88bf1a, @"DISettings");
    r36 = DYCallSDK(objc_getAssociatedObject, arg0, 0x88bf19, @"DISettings");
    if (!r35) goto label_0x4665f8;
    if (!r36) goto label_0x4665f8;
    r37 = DYMsg(r35, @selector(doubleValue));
    r38 = DYMsg(r36, @selector(doubleValue));
    r39 = DYMsg(objc_getClass("NSNumber"), @selector(numberWithDouble:), (10 - 0.05));
    r40 = DYCallSDK(objc_setAssociatedObject, arg0, 0x88bf1a, r39, 1);
    if ((d8 - d10) > 1) goto label_0x466624;
    if ((d8 - d10) > -1) goto label_0x466624;
    goto label_0x46664c;

label_0x46659c: ;
    r41 = DYMsg(objc_getClass("NSNumber"), @selector(numberWithDouble:), d0);
    r42 = DYCallSDK(objc_setAssociatedObject, arg0, 0x88bf19, r41, 1);
    r43 = DYMsg(objc_getClass("NSNumber"), @selector(numberWithDouble:), d0);
    r44 = DYCallSDK(objc_setAssociatedObject, arg0, 0x88bf1a, r43, 1);
    r45 = hook_or_fn_0x463bd4(0, 0x88bf1a, r43, 1);
    goto label_0x46635c;

label_0x4665f8: ;
    r46 = DYMsg(objc_getClass("NSNumber"), @selector(numberWithDouble:), d0);
    r47 = DYCallSDK(objc_setAssociatedObject, arg0, @selector(iconOnlyMode), r46, 1);
    goto label_0x466688;

label_0x466624: ;
    r48 = DYMsg(objc_getClass("NSNumber"), @selector(numberWithDouble:), d0);
    r49 = DYCallSDK(objc_setAssociatedObject, arg0, 0x88bf19, r48, 1);

label_0x46664c: ;
    if (d12 > 30) goto label_0x466678;
    if (d12 <= -26) goto label_0x4666a8;
    goto label_0x46667c;

label_0x466678: ;

label_0x46667c: ;
    r50 = hook_or_fn_0x463bd4();

label_0x466688: ;
    r51 = DYMsg(objc_getClass("NSNumber"), @selector(numberWithDouble:), d0);
    r52 = DYCallSDK(objc_setAssociatedObject, arg0, 0x88bf19, r51, 1);
    goto label_0x466358;

label_0x46634c: ;
label_0x4663dc: ;
label_0x46645c: ;
label_0x4664c8: ;
label_0x4664dc: ;
label_0x4666a8: ;
    return (DYVal)DYVal();
}

// [0x4666b4..0x466874] // Refs: NSNumber
DYVal hook_or_fn_0x4666b4(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12, r13, r14, r15, r16;
    DYVal r17, r18, r19, r20, r21, r22, r23, r24, r25, r26;
    DYVal v30, w0;
    double d1 = 0.0, d8 = 0.0;
    r1 = hook_or_fn_0x45b3a4(arg1, arg1, v30, arg3);
    if ((r1 & 1)) goto label_0x4666e0;
    r2 = hook_or_fn_0x4590c8(r1, arg1, v30, arg3);
    if (!r2) goto label_0x466790;
    r3 = DYMsg(arg0, @selector(isViewLoaded));
    if (!r3) goto label_0x466788;
    r4 = DYMsg(arg0, @selector(view));
    r5 = DYMsg(r4, @selector(window));
    if (!r5) goto label_0x466788;
    r6 = DYMsg(arg0, @selector(navigationController));
    r7 = DYMsg(r6, @selector(viewControllers));
    r8 = DYMsg(r7, @selector(count));
    if (r8 > 1) goto label_0x466790;
    r9 = DYMsg(arg1, @selector(bounds));
    r10 = DYCallSDK(CGRectGetHeight, r9, arg1, v30, arg3);
    if (d8 > 300) goto label_0x466790;
    r11 = DYMsg(arg1, @selector(contentOffset));
    if (d1 <= -12) goto label_0x4667a0;
    r12 = hook_or_fn_0x463bd4(0, arg1, v30, arg3);
    r13 = hook_or_fn_0x3e642c(0, arg1, v30, arg3);
    goto label_0x466790;

label_0x466788: ;

label_0x46678c: ;
    return arg0;
    r14 = DYMsg(arg1, @selector(contentOffset));
    r15 = DYCallSDK(objc_getAssociatedObject, arg0, 0x88bcd8);
    if (!r15) goto label_0x46682c;
    r16 = DYMsg(r15, @selector(integerValue));
    if (r7 == r16) goto label_0x46686c;
    r17 = DYMsg(objc_getClass("NSNumber"), @selector(numberWithInteger:), r7);
    r18 = DYCallSDK(objc_setAssociatedObject, arg0, 0x88bcd8, r17, 1);
    r19 = hook_or_fn_0x45c600(r17, 0x88bcd8, r17, 1);
    if (r7 <= r16) goto label_0x466854;
    if (!r19) goto label_0x46681c;
    r20 = hook_or_fn_0x463bd4(1, 0x88bcd8, r17, 1);

label_0x46681c: ;
    r21 = hook_or_fn_0x4590c8();
    if (!r21) goto label_0x46686c;
    goto label_0x466868;
    r22 = DYMsg(objc_getClass("NSNumber"), @selector(numberWithInteger:), r7);
    r23 = DYCallSDK(objc_setAssociatedObject, arg0, 0x88bcd8, r22, 1);
    goto label_0x46686c;

label_0x466854: ;
    if (!w0) goto label_0x46685c;
    r24 = hook_or_fn_0x463bd4(0);

label_0x46685c: ;
    r25 = hook_or_fn_0x4590c8();
    if (!r25) goto label_0x46686c;

label_0x466868: ;
    r26 = hook_or_fn_0x3e642c();

label_0x46686c: ;
    goto label_0x46678c;

label_0x4666e0: ;
label_0x466790: ;
label_0x4667a0: ;
label_0x46682c: ;
    return (DYVal)DYVal();
}

// [0x466874..0x4668bc]
DYVal hook_or_fn_0x466874(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal v0;
    if ((g_data_0x88bf18 & 1)) goto label_0x4668b4;
    if (!(*DYVal(0x890580))) goto label_0x4668b4;
    g_data_0x88bf18 = 1;
    return DYCallSDK(dispatch_async, dispatch_main_q, __global_block_0x4668bc, arg2, arg3);

label_0x4668b4: ;
    return v0;
}

// [0x4668bc..0x4668fc] // GlobalBlock struct @ 0x74e1c0
DYVal __global_block_invoke_0x4668bc(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1;
    DYVal v0;
    g_data_0x88bf18 = 0;
    if (!(*DYVal(0x890580))) goto label_0x4668f4;
    r1 = hook_or_fn_0x4668fc((*DYVal(0x890580)), arg1, arg2, arg3);
    return (*DYVal(0x890580));

label_0x4668f4: ;
    return v0;
}

// [0x4668fc..0x467840] // Keys: DYInsCleanHideBottomTabBar, DYInsDYskinMsgEnabled, DYInsTabBarOrder | Refs: DIInsLiquidGlassTabBarView, DIInsTabSlot, NSMutableArray, NSMutableDictionary
DYVal hook_or_fn_0x4668fc(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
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
    DYVal r193;
    DYVal local_0x110, local_0x150, local_0x190, local_0x1d0, local_0x250, local_0x2d0, local_0x350, local_0x3d0, local_0x50, local_0x90, local_0xd0;
    DYVal stack_chk_guard, v0, v10, v2, v29, v8;
    double d0 = 0.0, d1 = 0.0, d2 = 0.0, d3 = 0.0;
    if (!arg0) goto label_0x467824;
    if (!(*DYVal(0x890580))) goto label_0x466968;
    if ((*DYVal(0x890580)) == arg0) goto label_0x466968;
    if (!g_data_0x8905d0) goto label_0x466968;
    r1 = hook_or_fn_0x463fbc((*DYVal(0x890580)), @"tabBarButtons", arg2, arg3);
    r2 = hook_or_fn_0x467840((*DYVal(0x890580)), r1, 1, arg3);

label_0x466968: ;
    (*DYVal(0x890580)) = /* weak */ arg0;
    r3 = hook_or_fn_0x463fbc(arg0, @"tabBarButtons");
    r4 = hook_or_fn_0x45a55c(r3, @"tabBarButtons");
    r5 = hook_or_fn_0x45b3a4(r4, @"tabBarButtons");
    if (!r4) goto label_0x466ba8;
    if (!g_data_0x8905d0) goto label_0x4669c4;
    r6 = DYMsg(g_data_0x8905d0, @selector(removeFromSuperview));
    g_data_0x8905d0 = 0;

label_0x4669c4: ;
    g_data_0x8905b8 = 0;
    g_data_0x8907c8 = 0;
    r7 = DYMsg(r3, @selector(countByEnumeratingWithState:objects:count:), &local_0x110, &local_0x350, 16);
    if (!r7) goto label_0x466b20;

label_0x466a04: ;

label_0x466a08: ;
    if ((*DYVal(v8)) == (*DYVal(v8))) goto label_0x466a18;
    r8 = DYCallSDK(objc_enumerationMutation, r3);

label_0x466a18: ;
    r9 = DYMsg(objc_getClass("UIView"), @selector(class));
    r10 = DYCallSDK(objc_opt_isKindOfClass, v8[0], r9);
    if (!(r10 & 1)) goto label_0x466a88;
    r11 = hook_or_fn_0x01693c(v8[0], r9);
    r12 = hook_or_fn_0x463fbc(v8[0], @"type");
    r13 = DYMsg(r12, @selector(longLongValue));
    if (r13 == 2) goto label_0x466a74;
    r14 = DYMsg(r11, @selector(isEqualToString:), @"homepage_publish");
    if (!(r14 & 1)) goto label_0x466a94;

label_0x466a74: ;
    (*DYVal(0x890588)) = /* weak */ v8[0];
    if ((0 + 1) < r7) goto label_0x466a08;
    goto label_0x466b10;

label_0x466a94: ;
    r15 = DYMsg(r11, @selector(isEqualToString:), @"homepage_home");
    if ((r15 & 1)) goto label_0x466a7c;
    r16 = DYMsg(r11, @selector(isEqualToString:), @"homepage_familiar");
    if ((r16 & 1)) goto label_0x466acc;
    r17 = DYMsg(r11, @selector(isEqualToString:), @"homepage_mall");
    if (!(r17 & 1)) goto label_0x466ad8;

label_0x466acc: ;
    goto label_0x466a7c;

label_0x466ad8: ;
    r18 = DYMsg(r11, @selector(isEqualToString:), @"homepage_notification");
    if ((r18 & 1)) goto label_0x466a7c;
    r19 = DYMsg(r11, @selector(isEqualToString:), @"homepage_profile");
    if (r19) goto label_0x466a7c;
    goto label_0x466a80;
    r20 = DYMsg(r3, @selector(countByEnumeratingWithState:objects:count:), &local_0x110, &local_0x350, 16);
    if (r20) goto label_0x466a04;
    r21 = hook_or_fn_0x467840((*DYVal(v8)), r3, 0, &local_0x350);
    r22 = DYMsg((*DYVal(v8)), @selector(setUserInteractionEnabled:), 0);
    r23 = DYMsg(g_data_0x890578, @selector(allObjects));
    r24 = DYMsg(r23, @selector(countByEnumeratingWithState:objects:count:), &local_0xd0, &local_0x2d0, 16);
    if (!r24) goto label_0x466b9c;

label_0x466b6c: ;
    if ((*DYVal(v8)) == g_data_0x890000) goto label_0x466b7c;
    r25 = DYCallSDK(objc_enumerationMutation, r23);
    r26 = hook_or_fn_0x467b3c((*DYVal(v8))[0]);
    if ((0 + 1) < r24) goto label_0x466b70;
    r27 = DYMsg(r23, @selector(countByEnumeratingWithState:objects:count:), &local_0xd0, &local_0x2d0, 16);
    if (r27) goto label_0x466b6c;
    goto label_0x466d50;
    r28 = DYMsg((*DYVal(v8)), @selector(setUserInteractionEnabled:), 1);
    if (!((*DYVal(v8)) & 1)) goto label_0x466c78;
    r29 = DYMsg((0 + 1)[0x578], @selector(allObjects));
    r30 = DYMsg(r29, @selector(countByEnumeratingWithState:objects:count:), &local_0x90, &local_0x250, 16);
    if (!r30) goto label_0x466c14;

label_0x466be0: ;
    if ((*DYVal(v8)) == (*(*DYVal(v8)))) goto label_0x466bf0;
    r31 = DYCallSDK(objc_enumerationMutation, r29);

label_0x466bf0: ;
    r32 = hook_or_fn_0x467b3c(v8[0]);
    if ((0 + 1) < r30) goto label_0x466be4;
    r33 = DYMsg(r29, @selector(countByEnumeratingWithState:objects:count:), &local_0x90, &local_0x250, 16);
    if (r33) goto label_0x466be0;
    if (g_data_0x890b58) goto label_0x466c54;
    r34 = DYMsg((*DYVal(v8)), @selector(bounds));
    r35 = DYMsg(DYMsg(objc_getClass("DIInsLiquidGlassTabBarView"), @selector(alloc)), @selector(initWithFrame:), CGRectMake(d0, d1, d2, d3));
    g_data_0x8905d0 = r35;
    r36 = DYMsg(g_data_0x8905d0, @selector(setOnSelectSlotIndex:), __global_block_0x4685fc);
    g_data_0x8905b8 = 0;

label_0x466c54: ;
    r37 = DYMsg(v0, @selector(superview));
    if (r37 == (*DYVal(v8))) goto label_0x466d58;
    r38 = DYMsg((*DYVal(v8)), @selector(addSubview:), g_data_0x890b58);
    goto label_0x466d9c;

label_0x466c78: ;
    if (!g_data_0x890b58) goto label_0x466d4c;
    r39 = hook_or_fn_0x467bdc(0);
    r40 = hook_or_fn_0x467840((*DYVal(v8)), r3, 1);
    r41 = DYMsg(g_data_0x8905d0, @selector(removeFromSuperview));
    g_data_0x8905d0 = 0;
    g_data_0x8905b0 = 0;
    g_data_0x8905b8 = 0;
    g_data_0x8907c8 = 0;
    g_data_0x88bf13 = 0;
    r42 = DYMsg(g_data_0x890578, @selector(allObjects));
    r43 = DYMsg(r42, @selector(countByEnumeratingWithState:objects:count:), &local_0x3d0, (v29 - 0x100), 16);
    if (!r43) goto label_0x466d40;

label_0x466d04: ;

label_0x466d08: ;
    if ((*DYVal(v8)) == g_data_0x88b000) goto label_0x466d18;
    r44 = DYCallSDK(objc_enumerationMutation, r42);

label_0x466d18: ;
    r45 = hook_or_fn_0x467b3c(v8[0]);
    if ((0 + 1) < r43) goto label_0x466d08;
    r46 = DYMsg(r42, @selector(countByEnumeratingWithState:objects:count:), &local_0x3d0, (v29 - 0x100), 16);
    if (r46) goto label_0x466d04;

label_0x466d4c: ;

label_0x466d50: ;
    r47 = hook_or_fn_0x4acb8c();
    goto label_0x46781c;

label_0x466d58: ;
    r48 = DYMsg((*DYVal(v8)), @selector(subviews));
    r49 = DYMsg(r48, @selector(lastObject));
    if (r49 == g_data_0x890b58) goto label_0x466d9c;
    r50 = DYMsg((*DYVal(v8)), @selector(bringSubviewToFront:), g_data_0x890b58);

label_0x466d9c: ;
    r51 = DYMsg(g_data_0x890b58, @selector(frame));
    r52 = DYMsg((*DYVal(v8)), @selector(bounds));
    r53 = DYCallSDK(CGRectEqualToRect, r52);
    if ((r53 & 1)) goto label_0x466dc0;
    r54 = DYMsg((*DYVal(v8)), @selector(bounds));
    r55 = DYMsg(g_data_0x890b58, @selector(setFrame:), CGRectMake(d0, d1, d2, d3));
    r56 = DYMsg(objc_getClass("NSMutableDictionary"), @selector(dictionary));
    r57 = hook_or_fn_0x463fbc((*DYVal(v8)), @"tabBarButtons");
    r58 = DYMsg(r57, @selector(countByEnumeratingWithState:objects:count:), &local_0x190, (v29 - 0x100), 16);
    if (!r58) goto label_0x466ed8;

label_0x466e20: ;

label_0x466e24: ;
    if ((*DYVal(v8)) == @selector(iconOnlyMode)) goto label_0x466e34;
    r59 = DYCallSDK(objc_enumerationMutation, r57);

label_0x466e34: ;
    r60 = DYMsg(g_data_0x88b000[0xba8], @selector(class));
    r61 = DYCallSDK(objc_opt_isKindOfClass, v8[0], r60);
    if (!(r61 & 1)) goto label_0x466ea0;
    r62 = hook_or_fn_0x01693c(v8[0], r60);
    r63 = hook_or_fn_0x463fbc(v8[0], @"type");
    r64 = DYMsg(r63, @selector(longLongValue));
    if (r64 == 2) goto label_0x466e90;
    r65 = DYMsg(r62, @selector(isEqualToString:), @"homepage_publish");
    if (!r65) goto label_0x466eac;

label_0x466e90: ;
    (*DYVal(0x890588)) = /* weak */ v8[0];
    if ((0 + 1) < r58) goto label_0x466e24;
    goto label_0x466ec4;
    r66 = DYMsg(r62, @selector(length));
    if (!r66) goto label_0x466e98;
    r67 = DYMsg(r66, @selector(setObject:forKeyedSubscript:), v8[0], r62);
    goto label_0x466e98;

label_0x466ec4: ;
    r68 = DYMsg(r57, @selector(countByEnumeratingWithState:objects:count:), &local_0x190, (v29 - 0x100), 16);
    if (r68) goto label_0x466e20;
    r69 = DYMsg(@"type", @selector(objectForKeyedSubscript:), @"homepage_home");
    r70 = DYMsg(@"type", @selector(objectForKeyedSubscript:), @"homepage_familiar");
    if (!r70) goto label_0x466f18;
    goto label_0x466f34;

label_0x466f18: ;
    r71 = DYMsg(@"type", @selector(objectForKeyedSubscript:), @"homepage_mall");
    r72 = DYMsg(@"type", @selector(objectForKeyedSubscript:), @"homepage_notification");
    r73 = DYMsg(@"type", @selector(objectForKeyedSubscript:), @"homepage_profile");
    if (!r69) goto label_0x466f7c;
    (*DYVal(0x890590)) = /* weak */ r69;

label_0x466f7c: ;
    if (!r71) goto label_0x466f8c;
    (*DYVal(0x890598)) = /* weak */ r71;

label_0x466f8c: ;
    if (!r72) goto label_0x466fa0;
    (*DYVal(0x8905a0)) = /* weak */ r72;

label_0x466fa0: ;
    if (!r73) goto label_0x466fb0;
    (*DYVal(0x8905a8)) = /* weak */ r73;

label_0x466fb0: ;
    r74 = hook_or_fn_0x45c7b8();
    r75 = DYMsg(objc_getClass("NSMutableDictionary"), @selector(dictionaryWithCapacity:), 5);
    r76 = DYMsg(objc_getClass("NSMutableDictionary"), @selector(dictionaryWithCapacity:), 5);
    if (!r74) goto label_0x4670a8;
    if (!r69) goto label_0x467168;
    r77 = hook_or_fn_0x01662c(r69, 5);
    if ((r77 & 1)) goto label_0x467168;
    r78 = DYMsg(objc_getClass("DIInsTabSlot"), @selector(new));
    r79 = DYMsg(r78, @selector(setKind:), 0);
    r80 = DYMsg(r78, @selector(setIconTabID:), @"homepage_home");
    r81 = DYMsg(r78, @selector(setA11yLabel:), @"Ins 首页");
    r82 = DYMsg(r78, @selector(setDouyinButton:), 0);
    r83 = DYMsg(r75, @selector(setObject:forKeyedSubscript:), r78, @"home");
    r84 = DYMsg(r76, @selector(setObject:forKeyedSubscript:), @"IH|", @"home");
    r85 = DYMsg(objc_getClass("DIInsTabSlot"), @selector(new));
    r86 = DYMsg(r85, @selector(setKind:), 1);
    r87 = DYMsg(r85, @selector(setIconTabID:), @"homepage_familiar");
    r88 = DYMsg(r85, @selector(setA11yLabel:), @"首页");
    r89 = DYMsg(r85, @selector(setDouyinButton:), r69);
    r90 = DYMsg(r75, @selector(setObject:forKeyedSubscript:), r85, @"friends");
    r91 = DYMsg(r76, @selector(setObject:forKeyedSubscript:), @"DH|", @"friends");
    goto label_0x467164;

label_0x4670a8: ;
    if (!r69) goto label_0x467104;
    r92 = hook_or_fn_0x01662c(r69);
    if ((r92 & 1)) goto label_0x467104;
    r93 = DYMsg(objc_getClass("DIInsTabSlot"), @selector(new));
    r94 = DYMsg(r93, @selector(setKind:), 0);
    r95 = DYMsg(r93, @selector(setIconTabID:), @"homepage_home");
    r96 = DYMsg(r93, @selector(setA11yLabel:), @"首页");
    r97 = DYMsg(r93, @selector(setDouyinButton:), r69);
    r98 = DYMsg(r75, @selector(setObject:forKeyedSubscript:), r93, @"home");
    r99 = DYMsg(r76, @selector(setObject:forKeyedSubscript:), @"H|", @"home");

label_0x467104: ;
    if (!r71) goto label_0x467168;
    r100 = hook_or_fn_0x01662c(r71);
    if ((r100 & 1)) goto label_0x467168;
    r101 = DYMsg(objc_getClass("DIInsTabSlot"), @selector(new));
    r102 = DYMsg(r101, @selector(setKind:), 1);
    r103 = DYMsg(r101, @selector(setIconTabID:), @"homepage_familiar");
    r104 = DYMsg(r101, @selector(setA11yLabel:), @"Reels");
    r105 = DYMsg(r101, @selector(setDouyinButton:), r71);
    r106 = DYMsg(r75, @selector(setObject:forKeyedSubscript:), r101, @"friends");
    r107 = DYMsg(r76, @selector(setObject:forKeyedSubscript:), @"R|", @"friends");

label_0x467168: ;
    if (!r72) goto label_0x4671c4;
    r108 = hook_or_fn_0x01662c(r72);
    if ((r108 & 1)) goto label_0x4671c4;
    r109 = DYMsg(objc_getClass("DIInsTabSlot"), @selector(new));
    r110 = DYMsg(r109, @selector(setKind:), 2);
    r111 = DYMsg(r109, @selector(setIconTabID:), @"homepage_notification");
    r112 = DYMsg(r109, @selector(setA11yLabel:), @"消息");
    r113 = DYMsg(r109, @selector(setDouyinButton:), r72);
    r114 = DYMsg(r75, @selector(setObject:forKeyedSubscript:), r109, @"message");
    r115 = DYMsg(r76, @selector(setObject:forKeyedSubscript:), @"M|", @"message");

label_0x4671c4: ;
    r116 = DYMsg(objc_getClass("DIInsTabSlot"), @selector(new));
    r117 = DYMsg(r116, @selector(setKind:), 3);
    r118 = DYMsg(r116, @selector(setIconTabID:), @"homepage_mall");
    r119 = DYMsg(r116, @selector(setA11yLabel:), @"搜索");
    r120 = DYMsg(r116, @selector(setDouyinButton:), 0);
    r121 = DYMsg(r75, @selector(setObject:forKeyedSubscript:), r116, @"search");
    r122 = DYMsg(r76, @selector(setObject:forKeyedSubscript:), @"S|", @"search");
    if (!r73) goto label_0x467284;
    r123 = hook_or_fn_0x01662c(r73, @"S|", @"search");
    if ((r123 & 1)) goto label_0x467284;
    r124 = DYMsg(objc_getClass("DIInsTabSlot"), @selector(new));
    r125 = DYMsg(r124, @selector(setKind:), 4);
    r126 = DYMsg(r124, @selector(setIconTabID:), @"homepage_profile");
    r127 = DYMsg(r124, @selector(setA11yLabel:), @"我");
    r128 = DYMsg(r124, @selector(setDouyinButton:), r73);
    r129 = DYMsg(r75, @selector(setObject:forKeyedSubscript:), r124, @"me");
    r130 = DYMsg(r76, @selector(setObject:forKeyedSubscript:), @"P|", @"me");

label_0x467284: ;
    r131 = hook_or_fn_0x493138(@"DYInsTabBarOrder", @[@"home", @"friends", @"message", @"search", @"me"]);
    r132 = DYMsg(objc_getClass("NSMutableArray"), @selector(arrayWithCapacity:), 5);
    r133 = DYMsg(objc_getClass("NSMutableString"), @selector(string));
    r134 = DYMsg(r131, @selector(countByEnumeratingWithState:objects:count:), &local_0x150, &local_0x3d0, 16);
    if (!r134) goto label_0x467378;

label_0x467300: ;

label_0x467304: ;
    if ((*DYVal(v8)) == @selector(iconOnlyMode)) goto label_0x467314;
    r135 = DYCallSDK(objc_enumerationMutation, r131);

label_0x467314: ;
    r136 = DYMsg(r75, @selector(objectForKeyedSubscript:), v8[0]);
    if (!r136) goto label_0x46735c;
    r137 = DYMsg(r132, @selector(addObject:), r136);
    r138 = DYMsg(r76, @selector(objectForKeyedSubscript:), v8[0]);
    r139 = DYMsg(r133, @selector(appendString:), ((r138 == 0) ? DYVal(@"" ) : DYVal(r138)));
    if ((0 + 1) < r134) goto label_0x467304;
    r140 = DYMsg(r131, @selector(countByEnumeratingWithState:objects:count:), &local_0x150, &local_0x3d0, 16);
    if (r140) goto label_0x467300;
    r141 = DYMsg(r133, @selector(copy));
    r142 = DYMsg(r132, @selector(countByEnumeratingWithState:objects:count:), &local_0x50, &local_0x1d0, 16);
    if (!r142) goto label_0x4674a0;

label_0x4673e0: ;
    if ((*DYVal(v8)) == (*DYVal(v8))) goto label_0x4673f0;
    r143 = DYCallSDK(objc_enumerationMutation, r132);
    r144 = DYMsg((*DYVal(v8))[0], @selector(douyinButton));
    if ((0 + 1) < r142) goto label_0x4673e4;
    r145 = DYMsg(r132, @selector(countByEnumeratingWithState:objects:count:), &local_0x50, &local_0x1d0, 16);
    if (r145) goto label_0x4673e0;
    if (((r144 == 0) ? 0 : (0 + 1)) < 2) goto label_0x4674a8;
    r146 = DYMsg(r132, @selector(count));
    if (r146 <= 1) goto label_0x4674a8;
    if (g_data_0x88bec7 != 1) goto label_0x4674c0;
    r147 = DYMsg(objc_getClass("NSUserDefaults"), @selector(standardUserDefaults));
    r148 = DYMsg(r147, @selector(objectForKey:), @"DYInsCleanHideBottomTabBar");
    if (!r148) goto label_0x4674c8;
    r149 = DYMsg(objc_getClass("NSUserDefaults"), @selector(standardUserDefaults));
    r150 = DYMsg(r149, @selector(boolForKey:), @"DYInsCleanHideBottomTabBar");
    goto label_0x4674cc;
    r151 = DYMsg(g_data_0x8905b0, @selector(count));
    if (r151 > 1) goto label_0x467810;
    r152 = DYMsg(g_data_0x8905d0, @selector(setHidden:), 1);
    goto label_0x467810;

label_0x4674c0: ;
    goto label_0x4674d4;

label_0x4674c8: ;
    if ((g_data_0x88bf17 & 1)) goto label_0x4674ec;
    if ((1 & 1)) goto label_0x4674ec;

label_0x4674ec: ;
    r153 = DYMsg(g_data_0x8905d0, @selector(setHidden:), v2);
    g_data_0x8905b0 = r132;
    r154 = DYMsg(r141, @selector(isEqualToString:), g_data_0x8905b8);
    if ((r154 & 1)) goto label_0x467538;
    g_data_0x8905b8 = r141;
    r155 = DYMsg(g_data_0x8905d0, @selector(rebuildButtonsForSlots:), r132);

label_0x467538: ;
    r156 = hook_or_fn_0x45b3a4();
    if (!r156) goto label_0x46758c;
    if (g_data_0x88bf14) goto label_0x46758c;
    if (((r144 == 0) ? 0 : (0 + 1)) == 2) goto label_0x46758c;
    g_data_0x88bf14 = 1;
    r157 = hook_or_fn_0x467cac(0, 1);
    r158 = DYCallSDK(dispatch_time, 0, 0x1ad27480);
    r159 = DYCallSDK(dispatch_after, r158, dispatch_main_q, __global_block_0x468388);
    goto label_0x467598;

label_0x46758c: ;
    r160 = hook_or_fn_0x45b3a4();
    if ((r160 & 1)) goto label_0x467598;
    *(r158 + 0xf14) = 0;

label_0x467598: ;
    r161 = hook_or_fn_0x467ff0(r3);
    r162 = hook_or_fn_0x468144(r3);
    if (!r162) goto label_0x4675cc;
    r163 = DYMsg(objc_getClass("NSUserDefaults"), @selector(standardUserDefaults));
    r164 = DYMsg(r163, @selector(boolForKey:), @"DYInsDYskinMsgEnabled");
    goto label_0x4675d0;

label_0x4675cc: ;

label_0x4675d0: ;
    g_data_0x88bf16 = 0;
    r165 = hook_or_fn_0x467ff0(r3);
    if (!(r165 & 1)) goto label_0x467600;
    goto label_0x467680;

label_0x467600: ;
    r166 = hook_or_fn_0x468144(r3);
    if (!r166) goto label_0x46766c;
    r167 = DYMsg(objc_getClass("NSUserDefaults"), @selector(standardUserDefaults));
    r168 = DYMsg(r167, @selector(boolForKey:), @"DYInsDYskinMsgEnabled");
    if (!r168) goto label_0x46766c;
    r169 = DYMsg(objc_getClass("UIScreen"), @selector(mainScreen));
    r170 = DYMsg(r169, @selector(traitCollection));
    r171 = DYMsg(r170, @selector(userInterfaceStyle));
    if ((r171 - 3) > -3) goto label_0x467680;

label_0x46766c: ;
    r172 = hook_or_fn_0x457224();
    r173 = hook_or_fn_0x45c78c(r3);
    r174 = hook_or_fn_0x45a7c4(r173);
    r175 = hook_or_fn_0x45c768(r174);
    r176 = DYMsg(g_data_0x8905d0, @selector(appliedUsesFauxStyle));
    if (!r173) goto label_0x4676c0;
    if (!r176) goto label_0x4676c0;
    r177 = DYMsg(g_data_0x8905d0, @selector(appliedFauxHighlight));
    if (!(r173 & 1)) goto label_0x4676f0;
    r178 = DYMsg(g_data_0x8905d0, @selector(appliedLowSysBlurFraction));
    r179 = hook_or_fn_0x45aa1c(r178);
    goto label_0x4676fc;

label_0x4676f0: ;
    r180 = DYMsg(v0, @selector(appliedNativeClear));

label_0x4676fc: ;
    if (((r172 == 0) ? 1 : (1 + 1)) != g_data_0x8907c8) goto label_0x46774c;
    if (!(v8 & 1)) goto label_0x467770;

label_0x46774c: ;
    g_data_0x8907c8 = ((r172 == 0) ? 1 : (1 + 1));
    *(v10 + 0xd48) = r161;
    r181 = DYMsg(g_data_0x8905d0, @selector(applyStyleDark:immersive:), (((r172 == 0) ? 1 : (1 + 1)) == 2), r161);

label_0x467770: ;
    r182 = hook_or_fn_0x45c600();
    if (!(r182 & 1)) goto label_0x46778c;
    r183 = DYMsg(g_data_0x8905d0, @selector(setCompact:animated:), g_data_0x88bf13, 0);
    goto label_0x4677b4;

label_0x46778c: ;
    if (g_data_0x88bf13 != 1) goto label_0x4677b4;
    g_data_0x88bf13 = 0;
    r184 = DYMsg(g_data_0x8905d0, @selector(setCompact:animated:), 0, 1);

label_0x4677b4: ;
    if ((r161 & 1)) goto label_0x4677bc;
    r185 = hook_or_fn_0x3e642c(0);

label_0x4677bc: ;
    r186 = DYMsg(g_data_0x8905d0, @selector(isDragging));
    if ((r186 & 1)) goto label_0x4677f0;
    r187 = hook_or_fn_0x468280(r186);
    r188 = DYMsg(g_data_0x8905d0, @selector(setSelectedIndex:animated:), r187, r154);
    r189 = DYMsg(g_data_0x8905d0, @selector(idleCollapsed));
    if (!r189) goto label_0x4677f0;
    r190 = DYMsg(g_data_0x8905d0, @selector(refreshCollapsedPillContent));

label_0x4677f0: ;
    r191 = DYMsg(g_data_0x8905d0, @selector(syncIdleShrinkPreferences));
    r192 = DYMsg(g_data_0x8905d0, @selector(refreshBadges:), r132);
    r193 = hook_or_fn_0x467840(0, r3, 0);
    if (stack_chk_guard != v8) goto label_0x46783c;
    return 0;

label_0x46783c: ;

label_0x466a7c: ;
label_0x466a80: ;
label_0x466a88: ;
label_0x466b10: ;
label_0x466b20: ;
label_0x466b70: ;
label_0x466b7c: ;
label_0x466b9c: ;
label_0x466ba8: ;
label_0x466be4: ;
label_0x466c14: ;
label_0x466d40: ;
label_0x466dc0: ;
label_0x466e98: ;
label_0x466ea0: ;
label_0x466eac: ;
label_0x466ed8: ;
label_0x466f34: ;
label_0x467164: ;
label_0x46735c: ;
label_0x467378: ;
label_0x4673e4: ;
label_0x4673f0: ;
label_0x4674a0: ;
label_0x4674a8: ;
label_0x4674cc: ;
label_0x4674d4: ;
label_0x467680: ;
label_0x4676c0: ;
label_0x467810: ;
label_0x46781c: ;
label_0x467824: ;
    return (DYVal)DYVal();
}

#pragma mark - @implementation DIInsLiquidGlassTabBarView

@implementation DIInsLiquidGlassTabBarView

// [0x460344..0x4607f4] // Keys: DYInsJokerProfileDidChangeNotification
- (id)initWithFrame:(CGRect)frame {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12, r13, r14, r15, r16;
    DYVal r17, r18, r19, r20, r21, r22, r23, r24, r25, r26, r27, r28, r29, r30, r31, r32;
    DYVal r33, r34, r35, r36, r37, r38, r39, r40, r41, r42, r43, r44, r45, r46, r47, r48;
    DYVal r49, r50, r51, r52, r53, r54, r55, r56, r57, r58, r59, r60, r61, r62, r63, r64;
    DYVal r65, r66, r67, r68, r69, r70, r71, r72, r73, r74, r75, r76, r77;
    double d1 = 0.0, d2 = 0.0, d3 = 0.0;
    r1 = DYMsgSuper(self, class_getSuperclass(objc_getClass("DIInsLiquidGlassTabBarView")), @selector(initWithFrame:), CGRectMake(frame, d1, d2, d3));
    if (!r1) goto label_0x4607e8;
    r2 = DYMsg(objc_getClass("UIColor"), @selector(clearColor));
    r3 = DYMsg(r1, @selector(setBackgroundColor:), r2);
    ((DIInsLiquidGlassTabBarView *)(id)DYVal(r1))->_selectedIndex = 0;
    ((DIInsLiquidGlassTabBarView *)(id)DYVal(r1))->_hoverIndex = -1;
    ((DIInsLiquidGlassTabBarView *)(id)DYVal(r1))->_darkAppearance = 1;
    ((DIInsLiquidGlassTabBarView *)(id)DYVal(r1))->_immersiveAppearance = 1;
    ((DIInsLiquidGlassTabBarView *)(id)DYVal(r1))->_appliedLowSysBlurFraction = 0xbff0000000000000;
    r4 = hook_or_fn_0x45c78c(r2, @selector(initWithFrame:), r2);
    ((DIInsLiquidGlassTabBarView *)(id)DYVal(r1))->_appliedUsesFauxStyle = r4;
    r5 = hook_or_fn_0x45a7c4(r4, @selector(initWithFrame:), r2);
    ((DIInsLiquidGlassTabBarView *)(id)DYVal(r1))->_appliedFauxHighlight = r5;
    r6 = hook_or_fn_0x45c768(r5, @selector(initWithFrame:), r2);
    ((DIInsLiquidGlassTabBarView *)(id)DYVal(r1))->_appliedNativeClear = r6;
    ((DIInsLiquidGlassTabBarView *)(id)DYVal(r1))->_appliedShrinkSec = -1;
    ((DIInsLiquidGlassTabBarView *)(id)DYVal(r1))->_appliedShrinkPos = -1;
    ((DIInsLiquidGlassTabBarView *)(id)DYVal(r1))->_appliedShrinkMode = -1;
    r7 = DYMsg(objc_getClass("NSMutableArray"), @selector(array));
    ((DIInsLiquidGlassTabBarView *)(id)DYVal(r1))->_tabButtons = r7;
    r8 = DYMsg(objc_getClass("UISelectionFeedbackGenerator"), @selector(new));
    ((DIInsLiquidGlassTabBarView *)(id)DYVal(r1))->_haptic = r8;
    r9 = DYMsg(objc_getClass("UIView"), @selector(new));
    ((DIInsLiquidGlassTabBarView *)(id)DYVal(r1))->_buttonContainerView = r9;
    r10 = DYMsg(objc_getClass("UIColor"), @selector(clearColor));
    r11 = DYMsg(((DIInsLiquidGlassTabBarView *)(id)DYVal(r1))->_buttonContainerView, @selector(setBackgroundColor:), r10);
    r12 = DYMsg(r1, @selector(addSubview:), ((DIInsLiquidGlassTabBarView *)(id)DYVal(r1))->_buttonContainerView);
    r13 = DYMsg(objc_getClass("UIView"), @selector(new));
    ((DIInsLiquidGlassTabBarView *)(id)DYVal(r1))->_shadowView = r13;
    r14 = DYMsg(((DIInsLiquidGlassTabBarView *)(id)DYVal(r1))->_shadowView, @selector(setUserInteractionEnabled:), 0);
    r15 = DYMsg(objc_getClass("UIColor"), @selector(clearColor));
    r16 = DYMsg(((DIInsLiquidGlassTabBarView *)(id)DYVal(r1))->_shadowView, @selector(setBackgroundColor:), r15);
    r17 = DYMsg(objc_getClass("UIColor"), @selector(blackColor));
    r18 = DYMsg(r17, @selector(CGColor));
    r19 = DYMsg(((DIInsLiquidGlassTabBarView *)(id)DYVal(r1))->_shadowView, @selector(layer));
    r20 = DYMsg(r19, @selector(setShadowColor:), r18);
    r21 = DYMsg(((DIInsLiquidGlassTabBarView *)(id)DYVal(r1))->_shadowView, @selector(layer));
    r22 = DYMsg(r21, @selector(setShadowOpacity:), r18);
    r23 = DYMsg(((DIInsLiquidGlassTabBarView *)(id)DYVal(r1))->_shadowView, @selector(layer));
    r24 = DYMsg(r23, @selector(setShadowRadius:), r18);
    r25 = DYMsg(((DIInsLiquidGlassTabBarView *)(id)DYVal(r1))->_shadowView, @selector(layer));
    r26 = DYMsg(r25, @selector(setShadowOffset:), r18);
    r27 = DYMsg(((DIInsLiquidGlassTabBarView *)(id)DYVal(r1))->_buttonContainerView, @selector(addSubview:), ((DIInsLiquidGlassTabBarView *)(id)DYVal(r1))->_shadowView);
    r28 = hook_or_fn_0x45c78c(DYMsg(objc_getClass("UIVisualEffectView"), @selector(alloc)), @selector(initWithFrame:), ((DIInsLiquidGlassTabBarView *)(id)DYVal(r1))->_shadowView);
    if (!(r28 & 1)) goto label_0x46053c;
    goto label_0x460550;
    r29 = hook_or_fn_0x4645d4(1, 1, ((DIInsLiquidGlassTabBarView *)(id)DYVal(r1))->_shadowView);
    r30 = DYMsg(DYMsg(objc_getClass("UIVisualEffectView"), @selector(alloc)), @selector(initWithEffect:), r29);
    ((DIInsLiquidGlassTabBarView *)(id)DYVal(r1))->_glassView = r30;
    if ((r28 & 1)) goto label_0x46056c;
    r31 = DYMsg(((DIInsLiquidGlassTabBarView *)(id)DYVal(r1))->_glassView, @selector(setClipsToBounds:), 1);
    r32 = DYMsg(((DIInsLiquidGlassTabBarView *)(id)DYVal(r1))->_glassView, @selector(layer));
    r33 = DYMsg(r32, @selector(setCornerRadius:), 30);
    r34 = DYMsg(((DIInsLiquidGlassTabBarView *)(id)DYVal(r1))->_glassView, @selector(layer));
    r35 = DYMsg(r34, @selector(setCornerCurve:), DYVal(kCACornerCurveContinuous));
    r36 = hook_or_fn_0x45fe18(((DIInsLiquidGlassTabBarView *)(id)DYVal(r1))->_glassView, 1, DYVal(kCACornerCurveContinuous));
    r37 = hook_or_fn_0x45c78c(r36, 1, DYVal(kCACornerCurveContinuous));
    if (!r37) goto label_0x4605d8;
    r38 = hook_or_fn_0x45a7c4(r37, 1, DYVal(kCACornerCurveContinuous));
    r39 = hook_or_fn_0x45f3a8(((DIInsLiquidGlassTabBarView *)(id)DYVal(r1))->_glassView, 1, 1, 1);
    r40 = DYMsg(((DIInsLiquidGlassTabBarView *)(id)DYVal(r1))->_buttonContainerView, @selector(addSubview:), ((DIInsLiquidGlassTabBarView *)(id)DYVal(r1))->_glassView);
    r41 = DYMsg(DYMsg(objc_getClass("DIInsLiquidGlassIndicatorView"), @selector(alloc)), @selector(initWithFrame:), CGRectMake(30, 2, d2, d3));
    ((DIInsLiquidGlassTabBarView *)(id)DYVal(r1))->_indicatorView = r41;
    r42 = DYMsg(((DIInsLiquidGlassTabBarView *)(id)DYVal(r1))->_glassView, @selector(contentView));
    r43 = DYMsg(r42, @selector(addSubview:), ((DIInsLiquidGlassTabBarView *)(id)DYVal(r1))->_indicatorView);
    r44 = DYMsg(objc_getClass("UIButton"), @selector(buttonWithType:), 0);
    ((DIInsLiquidGlassTabBarView *)(id)DYVal(r1))->_collapsedPillBtn = r44;
    r45 = DYMsg(((DIInsLiquidGlassTabBarView *)(id)DYVal(r1))->_collapsedPillBtn, @selector(setAdjustsImageWhenHighlighted:), 0);
    r46 = DYMsg(((DIInsLiquidGlassTabBarView *)(id)DYVal(r1))->_collapsedPillBtn, @selector(setAlpha:), 0.0);
    r47 = DYMsg(((DIInsLiquidGlassTabBarView *)(id)DYVal(r1))->_collapsedPillBtn, @selector(setHidden:), 1);
    r48 = DYMsg(((DIInsLiquidGlassTabBarView *)(id)DYVal(r1))->_collapsedPillBtn, @selector(setUserInteractionEnabled:), 0);
    r49 = DYMsg(((DIInsLiquidGlassTabBarView *)(id)DYVal(r1))->_collapsedPillBtn, @selector(addTarget:action:forControlEvents:), r1, @selector(handleCollapsedPillTap:), 64);
    r50 = DYMsg(((DIInsLiquidGlassTabBarView *)(id)DYVal(r1))->_glassView, @selector(contentView));
    r51 = DYMsg(r50, @selector(addSubview:), ((DIInsLiquidGlassTabBarView *)(id)DYVal(r1))->_collapsedPillBtn);
    r52 = DYMsg(DYMsg(objc_getClass("UIImageView"), @selector(alloc)), @selector(initWithFrame:), CGRectMake(0.0, 2, d2, d3));
    ((DIInsLiquidGlassTabBarView *)(id)DYVal(r1))->_collapsedAvatarView = r52;
    r53 = DYMsg(((DIInsLiquidGlassTabBarView *)(id)DYVal(r1))->_collapsedAvatarView, @selector(setContentMode:), 2);
    r54 = DYMsg(((DIInsLiquidGlassTabBarView *)(id)DYVal(r1))->_collapsedAvatarView, @selector(setClipsToBounds:), 1);
    r55 = DYMsg(((DIInsLiquidGlassTabBarView *)(id)DYVal(r1))->_collapsedAvatarView, @selector(setUserInteractionEnabled:), 0);
    r56 = DYMsg(((DIInsLiquidGlassTabBarView *)(id)DYVal(r1))->_collapsedAvatarView, @selector(setHidden:), 1);
    r57 = DYMsg(((DIInsLiquidGlassTabBarView *)(id)DYVal(r1))->_collapsedAvatarView, @selector(layer));
    r58 = DYMsg(r57, @selector(setCornerRadius:), 19);
    r59 = DYMsg(((DIInsLiquidGlassTabBarView *)(id)DYVal(r1))->_collapsedAvatarView, @selector(layer));
    r60 = DYMsg(r59, @selector(setBorderWidth:), 1);
    r61 = DYMsg(objc_getClass("UIColor"), @selector(colorWithWhite:alpha:), 1, @selector(handleCollapsedPillTap:));
    r62 = DYMsg(r61, @selector(CGColor));
    r63 = DYMsg(((DIInsLiquidGlassTabBarView *)(id)DYVal(r1))->_collapsedAvatarView, @selector(layer));
    r64 = DYMsg(r63, @selector(setBorderColor:), r62);
    r65 = DYMsg(((DIInsLiquidGlassTabBarView *)(id)DYVal(r1))->_collapsedPillBtn, @selector(addSubview:), ((DIInsLiquidGlassTabBarView *)(id)DYVal(r1))->_collapsedAvatarView);
    r66 = DYMsg(DYMsg(objc_getClass("UIPanGestureRecognizer"), @selector(alloc)), @selector(initWithTarget:action:), r1, @selector(handleBarPan:));
    ((DIInsLiquidGlassTabBarView *)(id)DYVal(r1))->_panGesture = r66;
    r67 = DYMsg(((DIInsLiquidGlassTabBarView *)(id)DYVal(r1))->_panGesture, @selector(setDelegate:), r1);
    r68 = DYMsg(((DIInsLiquidGlassTabBarView *)(id)DYVal(r1))->_panGesture, @selector(setMaximumNumberOfTouches:), 1);
    r69 = DYMsg(((DIInsLiquidGlassTabBarView *)(id)DYVal(r1))->_panGesture, @selector(setCancelsTouchesInView:), 1);
    r70 = DYMsg(((DIInsLiquidGlassTabBarView *)(id)DYVal(r1))->_buttonContainerView, @selector(addGestureRecognizer:), ((DIInsLiquidGlassTabBarView *)(id)DYVal(r1))->_panGesture);
    r71 = DYMsg(DYMsg(objc_getClass("UILongPressGestureRecognizer"), @selector(alloc)), @selector(initWithTarget:action:), r1, @selector(handleBarHold:));
    ((DIInsLiquidGlassTabBarView *)(id)DYVal(r1))->_holdGesture = r71;
    r72 = DYMsg(((DIInsLiquidGlassTabBarView *)(id)DYVal(r1))->_holdGesture, @selector(setDelegate:), r1);
    r73 = DYMsg(((DIInsLiquidGlassTabBarView *)(id)DYVal(r1))->_holdGesture, @selector(setMinimumPressDuration:), r1);
    r74 = DYMsg(((DIInsLiquidGlassTabBarView *)(id)DYVal(r1))->_holdGesture, @selector(setAllowableMovement:), r1);
    r75 = DYMsg(((DIInsLiquidGlassTabBarView *)(id)DYVal(r1))->_buttonContainerView, @selector(addGestureRecognizer:), ((DIInsLiquidGlassTabBarView *)(id)DYVal(r1))->_holdGesture);
    r76 = DYMsg(objc_getClass("NSNotificationCenter"), @selector(defaultCenter));
    r77 = DYMsg(r76, @selector(addObserver:selector:name:object:), r1, @selector(handleJokerProfileDidChange:), @"DYInsJokerProfileDidChangeNotification", 0);

label_0x4607e8: ;
    return r1;

label_0x46053c: ;
label_0x460550: ;
label_0x46056c: ;
label_0x4605d8: ;
    return (id)DYVal();
}

// [0x4607f4..0x460820]
- (void)handleJokerProfileDidChange:(id)handleJokerProfileDidChange {
    DYVal r1, r2;
    r1 = DYMsg(self, @selector(setCachedMyAvatarImage:), 0);
    r2 = DYMsg(self, @selector(setFetchedMyAvatarURL:), 0);
    DYMsg(self, @selector(refreshCollapsedPillContent));
    return;
}

// [0x460820..0x4608a8]
- (void)dealloc {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8;
    r1 = DYMsg(objc_getClass("NSNotificationCenter"), @selector(defaultCenter));
    r2 = DYMsg(r1, @selector(removeObserver:), self);
    r3 = DYMsg(self, @selector(idleShrinkTimer));
    r4 = DYMsg(r3, @selector(invalidate));
    r5 = DYMsg(self, @selector(setIdleShrinkTimer:), 0);
    r6 = DYMsg(self, @selector(glassView));
    r7 = hook_or_fn_0x45f328(r6, 0);
    r8 = DYMsgSuper(self, class_getSuperclass(objc_getClass("DIInsLiquidGlassTabBarView")), @selector(dealloc));
    return;
}

// [0x4608a8..0x460930]
- (void)didMoveToWindow {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10;
    r1 = DYMsgSuper(self, class_getSuperclass(objc_getClass("DIInsLiquidGlassTabBarView")), @selector(didMoveToWindow));
    r2 = DYMsg(self, @selector(window));
    if (!r2) goto label_0x46090c;
    r3 = hook_or_fn_0x45c78c(r2, @selector(didMoveToWindow));
    if (!r3) goto label_0x4608f8;
    r4 = DYMsg(self, @selector(darkAppearance));
    r5 = DYMsg(self, @selector(applyLowSysBlurIntensityDark:), r4);
    r6 = DYMsg(self, @selector(isMirrorBar));
    if ((r6 & 1)) goto label_0x460928;
    r7 = DYMsg(self, @selector(resetIdleShrinkTimer));
    goto label_0x460928;

label_0x46090c: ;
    r8 = DYMsg(self, @selector(idleShrinkTimer));
    r9 = DYMsg(r8, @selector(invalidate));
    r10 = DYMsg(self, @selector(setIdleShrinkTimer:), 0);

label_0x460928: ;
    return;

label_0x4608f8: ;
    return;
}

// [0x460930..0x4609cc]
- (void)applyLowSysBlurIntensityDark:(BOOL)applyLowSysBlurIntensityDark {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10;
    r1 = hook_or_fn_0x45c78c(self, applyLowSysBlurIntensityDark);
    if (!r1) goto label_0x4609c4;
    r2 = hook_or_fn_0x45aa1c(r1, applyLowSysBlurIntensityDark);
    r3 = hook_or_fn_0x45a7c4(r2, applyLowSysBlurIntensityDark);
    r4 = DYMsg(self, @selector(setAppliedLowSysBlurFraction:), applyLowSysBlurIntensityDark);
    r5 = DYMsg(self, @selector(setAppliedUsesFauxStyle:), 1);
    r6 = DYMsg(self, @selector(setAppliedFauxHighlight:), r3);
    r7 = DYMsg(self, @selector(idleCollapsed));
    if (!r7) goto label_0x46098c;
    r8 = hook_or_fn_0x45c6f4(r7, r3);

label_0x46098c: ;
    r9 = DYMsg(self, @selector(glassView));
    r10 = hook_or_fn_0x45f3a8(r9, applyLowSysBlurIntensityDark, 1, 1);
    return;

label_0x4609c4: ;
    return;
}

// [0x4609cc..0x460a74]
- (id)hitTest:(CGPoint)hitTest withEvent:(id)withEvent {
    DYVal r1, r2, r3, r4, r5;
    r1 = DYMsg(self, @selector(buttonContainerView));
    r2 = DYMsg(r1, @selector(convertPoint:fromView:), self, withEvent);
    r3 = DYMsg(self, @selector(buttonContainerView));
    r4 = DYMsg(r3, @selector(pointInside:withEvent:), hitTest, withEvent);
    if (!r4) goto label_0x460a50;
    r5 = DYMsgSuper(self, class_getSuperclass(objc_getClass("DIInsLiquidGlassTabBarView")), @selector(hitTest:withEvent:), hitTest, withEvent);
    goto label_0x460a54;

label_0x460a50: ;
    return 0;

label_0x460a54: ;
    return (id)DYVal();
}

// [0x460a74..0x460b14]
- (BOOL)gestureRecognizerShouldBegin:(id)gestureRecognizerShouldBegin {
    DYVal r1, r2, r3, r4, r5;
    double d0 = 0.0, d1 = 0.0;
    r1 = DYMsg(self, @selector(idleCollapsed));
    if (!(r1 & 1)) goto label_0x460a9c;
    goto label_0x460b04;

label_0x460a9c: ;
    r2 = DYMsg(0, @selector(panGesture));
    if (gestureRecognizerShouldBegin == r2) goto label_0x460ac0;
    goto label_0x460b04;

label_0x460ac0: ;
    r3 = DYMsg(1, @selector(panGesture));
    r4 = DYMsg(1, @selector(glassView));
    r5 = DYMsg(r3, @selector(velocityInView:), r4);
    return (d0 > (d1 * 0.75));

label_0x460b04: ;
    return (BOOL)DYVal();
}

// [0x460b14..0x460bcc]
- (BOOL)gestureRecognizer:(id)gestureRecognizer shouldRecognizeSimultaneouslyWithGestureRecognizer:(id)shouldRecognizeSimultaneouslyWithGestureRecognizer {
    DYVal r1, r2, r3, r4;
    r1 = DYMsg(self, @selector(panGesture));
    if (gestureRecognizer != r1) goto label_0x460b60;
    r2 = DYMsg(self, @selector(holdGesture));
    if (shouldRecognizeSimultaneouslyWithGestureRecognizer == r2) goto label_0x460bac;

label_0x460b60: ;
    r3 = DYMsg(self, @selector(holdGesture));
    if (gestureRecognizer == r3) goto label_0x460b80;
    goto label_0x460b9c;

label_0x460b80: ;
    r4 = DYMsg(0, @selector(panGesture));
    if (gestureRecognizer == r1) goto label_0x460bb0;
    goto label_0x460bb4;

label_0x460bac: ;
    return 1;

label_0x460b9c: ;
label_0x460bb0: ;
label_0x460bb4: ;
    return (BOOL)DYVal();
}

// [0x460bcc..0x460d78]
- (void)rebuildButtonsForSlots:(id)rebuildButtonsForSlots {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12, r13, r14, r15, r16;
    DYVal r17, r18, r19, r20, r21, r22, r23, r24, r25, r26, r27, r28;
    DYVal local_0x0, local_0x40;
    DYVal stack_chk_guard, v8;
    r1 = DYMsg(self, @selector(tabButtons));
    r2 = DYMsg(r1, @selector(countByEnumeratingWithState:objects:count:), &local_0x0, &local_0x40, 16);
    if (!r2) goto label_0x460c30;

label_0x460c04: ;
    if ((*DYVal(v8)) == (*stack_chk_guard)) goto label_0x460c14;
    r3 = DYCallSDK(objc_enumerationMutation, r1);
    r4 = DYMsg((*DYVal(v8))[0], @selector(removeFromSuperview));
    if ((0 + 1) < r2) goto label_0x460c08;
    r5 = DYMsg(r1, @selector(countByEnumeratingWithState:objects:count:), &local_0x0, &local_0x40, 16);
    if (r5) goto label_0x460c04;
    r6 = DYMsg(self, @selector(tabButtons));
    r7 = DYMsg(r6, @selector(removeAllObjects));
    r8 = DYMsg(rebuildButtonsForSlots, @selector(count));
    if (0 >= r8) goto label_0x460d44;
    r9 = DYMsg(rebuildButtonsForSlots, @selector(objectAtIndexedSubscript:), 0);
    r10 = DYMsg(objc_getClass("DIInsIGTabButton"), @selector(buttonWithType:), 0);
    r11 = DYMsg(r10, @selector(setTag:), 0);
    r12 = DYMsg(r9, @selector(a11yLabel));
    r13 = DYMsg(r10, @selector(setAccessibilityLabel:), r12);
    r14 = DYMsg(r10, @selector(addTarget:action:forControlEvents:), self, @selector(handleButtonTap:), 64);
    r15 = DYMsg(self, @selector(idleCollapsed));
    if (!r15) goto label_0x460cd0;
    r16 = DYMsg(r10, @selector(setAlpha:), 0.0);
    r17 = DYMsg(r10, @selector(setUserInteractionEnabled:), 0);

label_0x460cd0: ;
    r18 = DYMsg(self, @selector(glassView));
    r19 = DYMsg(r18, @selector(contentView));
    r20 = DYMsg(self, @selector(collapsedPillBtn));
    r21 = DYMsg(r19, @selector(insertSubview:belowSubview:), r10, r20);
    r22 = DYMsg(self, @selector(tabButtons));
    r23 = DYMsg(r22, @selector(addObject:), r10);
    goto label_0x460c5c;
    r24 = DYMsg(self, @selector(selectedIndex));
    r25 = DYMsg(self, @selector(updateButtonIconsForIndex:), r24);
    r26 = DYMsg(self, @selector(refreshCollapsedPillContent));
    r27 = DYMsg(self, @selector(setNeedsLayout));
    r28 = DYMsg(self, @selector(layoutIfNeeded));
    if (stack_chk_guard != v8) goto label_0x460d74;
    return;

label_0x460d74: ;

label_0x460c08: ;
label_0x460c14: ;
label_0x460c30: ;
label_0x460c5c: ;
label_0x460d44: ;
    return;
}

// [0x460d78..0x460ee8]
- (void)applyStyleDark:(BOOL)applyStyleDark immersive:(BOOL)immersive {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12, r13, r14, r15, r16;
    DYVal r17, r18, r19, r20, r21, r22, r23, r24, r25, r26;
    DYVal v0;
    self->_darkAppearance = applyStyleDark;
    self->_immersiveAppearance = immersive;
    r1 = DYMsg(self, @selector(setOverrideUserInterfaceStyle:), ((applyStyleDark == 0) ? 1 : (1 + 1)));
    r2 = DYMsg(self, @selector(glassView));
    r3 = DYMsg(r2, @selector(setOverrideUserInterfaceStyle:), ((applyStyleDark == 0) ? 1 : (1 + 1)));
    r4 = hook_or_fn_0x45c78c(r2, ((applyStyleDark == 0) ? 1 : (1 + 1)), immersive);
    r5 = DYMsg(self, @selector(setAppliedUsesFauxStyle:), r4);
    r6 = hook_or_fn_0x45a7c4(r5, r4, immersive);
    r7 = DYMsg(self, @selector(setAppliedFauxHighlight:), r6);
    r8 = hook_or_fn_0x45c768(r7, r6, immersive);
    r9 = DYMsg(self, @selector(setAppliedNativeClear:), r8);
    if (!(r4 & 1)) goto label_0x460e14;
    r10 = DYMsg(self, @selector(applyLowSysBlurIntensityDark:), applyStyleDark);
    goto label_0x460e8c;

label_0x460e14: ;
    r11 = DYMsg(v0, @selector(glassView));
    r12 = hook_or_fn_0x45f328(r11);
    r13 = DYMsg(objc_getClass("UIColor"), @selector(clearColor));
    r14 = DYMsg(self, @selector(glassView));
    r15 = DYMsg(r14, @selector(setBackgroundColor:), r13);
    r16 = hook_or_fn_0x4645d4(applyStyleDark, immersive, r13);
    r17 = DYMsg(self, @selector(glassView));
    r18 = DYMsg(r17, @selector(setEffect:), r16);

label_0x460e8c: ;
    r19 = DYMsg(self, @selector(indicatorView));
    r20 = DYMsg(r19, @selector(applyAppearanceDark:), applyStyleDark);
    r21 = DYMsg(self, @selector(isDragging));
    if (!r21) goto label_0x460ec0;
    r22 = DYMsg(self, @selector(hoverIndex));
    if (((r22 >> 63) & 1)) goto label_0x460ec0;
    r23 = DYMsg(self, @selector(hoverIndex));
    goto label_0x460ec4;
    r24 = DYMsg(self, @selector(selectedIndex));
    r25 = DYMsg(self, @selector(updateButtonIconsForIndex:), r24);
    r26 = DYMsg(self, @selector(refreshCollapsedPillContent));
    DYMsg(self, @selector(syncMarqueeRim));
    return;

label_0x460ec0: ;
label_0x460ec4: ;
    return;
}

// [0x460ee8..0x461224] // Keys: DYInsDYskinDockGlow
- (void)syncMarqueeRim {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12, r13, r14, r15, r16;
    DYVal r17, r18, r19, r20, r21, r22, r23, r24, r25, r26, r27, r28, r29, r30, r31, r32;
    DYVal r33, r34, r35, r36, r37, r38, r39, r40, r41, r42, r43, r44, r45, r46, r47, r48;
    DYVal r49, r50, r51;
    DYVal v0, v3, v30, v4;
    double d0 = 0.0, d1 = 0.0, d12 = 0.0, d2 = 0.0, d3 = 0.0;
    r1 = DYMsg(objc_getClass("NSUserDefaults"), @selector(standardUserDefaults));
    r2 = DYMsg(r1, @selector(boolForKey:), @"DYInsDYskinDockGlow");
    if (!(r2 & 1)) goto label_0x461108;
    r3 = DYMsg(self, @selector(glassView));
    r4 = DYMsg(r3, @selector(frame));
    r5 = DYCallSDK(CGRectGetWidth, r3, v30, @"DYInsDYskinDockGlow");
    if (d0 > 8) goto label_0x461164;
    r6 = DYCallSDK(CGRectGetHeight, r5, v30, @"DYInsDYskinDockGlow");
    if (d0 > 8) goto label_0x461164;
    r7 = DYMsg(self, @selector(marqueeRim));
    if (r7) goto label_0x461000;
    r8 = DYCallSDK(CGRectGetHeight, DYMsg(objc_getClass("TKKSOrbitalRimGlowView"), @selector(alloc)), v30, @"DYInsDYskinDockGlow");
    r9 = DYMsg(DYMsg(objc_getClass("TKKSOrbitalRimGlowView"), @selector(alloc)), @selector(initWithCornerRadius:), @"DYInsDYskinDockGlow");
    r10 = DYMsg(self, @selector(setMarqueeRim:), r9);
    r11 = DYMsg(self, @selector(marqueeRim));
    r12 = DYMsg(r11, @selector(setUserInteractionEnabled:), 0);
    r13 = DYMsg(self, @selector(marqueeRim));
    r14 = DYMsg(r13, @selector(setAccessibilityElementsHidden:), 1);
    r15 = DYMsg(self, @selector(buttonContainerView));
    r16 = DYMsg(self, @selector(marqueeRim));
    r17 = DYMsg(r15, @selector(addSubview:), r16);

label_0x461000: ;
    r18 = DYMsg(self, @selector(marqueeRim));
    r19 = DYMsg(r18, @selector(superview));
    r20 = DYMsg(self, @selector(buttonContainerView));
    if (r19 == r20) goto label_0x461070;
    r21 = DYMsg(self, @selector(buttonContainerView));
    r22 = DYMsg(self, @selector(marqueeRim));
    r23 = DYMsg(r21, @selector(addSubview:), r22);

label_0x461070: ;
    r24 = DYMsg(self, @selector(marqueeRim));
    r25 = DYMsg(r24, @selector(frame));
    r26 = DYCallSDK(CGRectEqualToRect, r25);
    if ((r26 & 1)) goto label_0x4610ac;
    r27 = DYMsg(self, @selector(marqueeRim));
    r28 = DYMsg(r27, @selector(setFrame:), CGRectMake(d0, d1, d2, d3));

label_0x4610ac: ;
    r29 = DYMsg(self, @selector(glassView));
    r30 = DYMsg(r29, @selector(layer));
    r31 = DYMsg(r30, @selector(cornerRadius));
    if (d12 <= 1) goto label_0x46116c;
    r32 = DYMsg(self, @selector(glassView));
    r33 = DYMsg(r32, @selector(layer));
    r34 = DYMsg(r33, @selector(cornerRadius));
    goto label_0x461174;

label_0x461108: ;
    r35 = DYMsg(v0, @selector(marqueeRim));
    if (!r35) goto label_0x461164;
    r36 = DYMsg(self, @selector(marqueeRim));
    r37 = DYMsg(self, @selector(darkAppearance));
    r38 = DYMsg(r36, @selector(syncWithEnabled:speed:lightBackdrop:), 0, v3, v4);
    r39 = DYMsg(self, @selector(marqueeRim));
    r40 = DYMsg(r39, @selector(setHidden:), 1);
    goto label_0x461218;

label_0x461164: ;
    return;
    r41 = DYCallSDK(CGRectGetHeight);

label_0x461174: ;
    r42 = DYMsg(self, @selector(marqueeRim));
    r43 = DYMsg(r42, @selector(setCornerRadius:), d0);
    if (d12 <= 1) goto label_0x46119c;
    r44 = DYMsg(self, @selector(marqueeRim));
    r45 = DYMsg(r44, @selector(setHidden:), 0);
    r46 = DYMsg(self, @selector(buttonContainerView));
    r47 = DYMsg(self, @selector(marqueeRim));
    r48 = DYMsg(r46, @selector(bringSubviewToFront:), r47);
    r49 = DYMsg(self, @selector(marqueeRim));
    r50 = DYMsg(self, @selector(darkAppearance));
    r51 = DYMsg(r49, @selector(syncWithEnabled:speed:lightBackdrop:), 1, v3, v4);

label_0x461218: ;
    return;

label_0x46116c: ;
label_0x46119c: ;
    return;
}

// [0x461224..0x4616a0]
- (void)fetchMyAvatarIfNeeded {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12, r13, r14, r15, r16;
    DYVal r17, r18, r19, r20, r21, r22, r23, r24, r25, r26, r27, r28, r29, r30, r31, r32;
    DYVal r33, r34, r35, r36, r37, r38, r39, r40, r41;
    DYVal local_0x138, local_0x1b8, local_0x48, local_0x70, local_0xb0, local_0xf0;
    DYVal stack_chk_guard, v0, v10, v2, v29, v8, w1;
    r1 = DYMsg(objc_getClass("DAIJokerProfile"), @selector(activeTargetAvatarURLString));
    r2 = DYMsg(r1, @selector(length));
    if (!r2) goto label_0x46126c;
    goto label_0x461524;

label_0x46126c: ;
    r3 = DYCallSDK(NSSelectorFromString, @"sharedService");
    if (!DYCallSDK(NSClassFromString, @"AWEUserService")) goto label_0x46151c;
    r4 = DYCallSDK(objc_opt_respondsToSelector, DYCallSDK(NSClassFromString, @"AWEUserService"), r3);
    if (!(r4 & 1)) goto label_0x46151c;
    r5 = DYMsg(DYCallSDK(NSClassFromString, @"AWEUserService"), r3, v2);
    r6 = DYCallSDK(NSSelectorFromString, @"currentLoginUser", r3);
    if (!r5) goto label_0x4612e8;
    r7 = DYCallSDK(objc_opt_respondsToSelector, r5, r6);
    if (!(r7 & 1)) goto label_0x4612e8;
    r8 = DYMsg(r5, r6, v2);
    if (!r8) goto label_0x4612e8;
    goto label_0x461338;

label_0x4612e8: ;
    r9 = hook_or_fn_0x463fbc(r5, @"serviceImp");
    if (!r9) goto label_0x461328;
    r10 = DYCallSDK(objc_opt_respondsToSelector, r9, r6);
    if (!(r10 & 1)) goto label_0x461328;
    r11 = DYMsg(r9, r6, v2);
    goto label_0x46132c;

label_0x461328: ;
    if (!0) goto label_0x46151c;

label_0x461338: ;
    r12 = DYMsg(@[@"avatarMedium", @"avatarThumb", @"avatarLarger"], @selector(countByEnumeratingWithState:objects:count:), &local_0xf0, (v29 - 0xe8), 16);
    if (!r12) goto label_0x461518;

label_0x461374: ;

label_0x461378: ;
    if ((*DYVal(v8)) == (*DYVal(r12))) goto label_0x461398;
    r13 = DYCallSDK(objc_enumerationMutation, @[@"avatarMedium", @"avatarThumb", @"avatarLarger"]);

label_0x461398: ;
    r14 = hook_or_fn_0x463fbc(0, v8[v10]);
    if (!r14) goto label_0x4614f0;
    r15 = DYMsg(@[@"originURLList", @"URLList", @"urlList"], @selector(countByEnumeratingWithState:objects:count:), &local_0xb0, &local_0x1b8, 16);
    if (!r15) goto label_0x4614ec;

label_0x4613e8: ;

label_0x4613ec: ;
    if ((*DYVal(v8)) == (*&local_0xb0)) goto label_0x461404;
    r16 = DYCallSDK(objc_enumerationMutation, @[@"originURLList", @"URLList", @"urlList"]);

label_0x461404: ;
    r17 = hook_or_fn_0x463fbc(r14, v8[0]);
    r18 = DYMsg(objc_getClass("NSArray"), @selector(class));
    r19 = DYCallSDK(objc_opt_isKindOfClass, r17, r18);
    if (!(r19 & 1)) goto label_0x4614ac;
    r20 = DYMsg(r17, @selector(countByEnumeratingWithState:objects:count:), &local_0x70, &local_0x138, 16);
    if (!r20) goto label_0x4614a4;

label_0x461454: ;
    if ((*DYVal(v8)) == @selector(iconOnlyMode)) goto label_0x461464;
    r21 = DYCallSDK(objc_enumerationMutation, r17);

label_0x461464: ;
    r22 = DYMsg(objc_getClass("NSString"), @selector(class));
    r23 = DYCallSDK(objc_opt_isKindOfClass, v8[0], r22);
    if (!(r23 & 1)) goto label_0x46148c;
    r24 = DYMsg(v8[0], @selector(hasPrefix:), @"http");
    if (r24) goto label_0x4614b4;
    if ((0 + 1) < r20) goto label_0x461458;
    r25 = DYMsg(r17, @selector(countByEnumeratingWithState:objects:count:), &local_0x70, &local_0x138, 16);
    if (r25) goto label_0x461454;

label_0x4614a4: ;
    goto label_0x4614c0;
    goto label_0x4614cc;
    if (!0) goto label_0x461650;
    if ((0 + 1) < r15) goto label_0x4613ec;
    r26 = DYMsg(@[@"originURLList", @"URLList", @"urlList"], @selector(countByEnumeratingWithState:objects:count:), &local_0xb0, &local_0x1b8, 16);
    if (r26) goto label_0x4613e8;

label_0x4614f0: ;
    if ((v10 + 1) < v8) goto label_0x461378;
    r27 = DYMsg(@[@"avatarMedium", @"avatarThumb", @"avatarLarger"], @selector(countByEnumeratingWithState:objects:count:), &local_0xf0, (v29 - 0xe8), 16);
    if (r27) goto label_0x461374;

label_0x46151c: ;

label_0x461520: ;
    r28 = DYMsg(0, @selector(length));
    if (!r28) goto label_0x461638;
    r29 = DYMsg(self, @selector(cachedMyAvatarImage));
    if (!r29) goto label_0x46156c;
    r30 = DYMsg(self, @selector(fetchedMyAvatarURL));
    r31 = DYMsg(r30, @selector(isEqualToString:), 0);
    if ((r31 & 1)) goto label_0x461638;

label_0x46156c: ;
    r32 = DYMsg(self, @selector(fetchedMyAvatarURL));
    r33 = DYMsg(r32, @selector(isEqualToString:), 0);
    if ((r33 & 1)) goto label_0x461638;
    r34 = DYMsg(self, @selector(setFetchedMyAvatarURL:), 0);
    r35 = DYMsg(objc_getClass("NSURL"), @selector(URLWithString:), 0);
    if (!r35) goto label_0x461634;
    *(v29 - 0xe8) = /* weak */ self;
    r36 = DYMsg(objc_getClass("NSURLSession"), @selector(sharedSession));
    r37 = DYMsg(r36, @selector(dataTaskWithURL:completionHandler:), r35, &local_0x48);
    r38 = DYMsg(r37, @selector(resume));
    if (stack_chk_guard != &hook_or_fn_0x46451c) goto label_0x46165c;
    return;
    goto label_0x461520;

label_0x46165c: ;
    goto label_0x461670;
    goto label_0x46168c;
    goto label_0x461670;
    if (w1 != 1) goto label_0x46169c;
    r39 = DYCallSDK(objc_begin_catch, v0);
    r40 = DYCallSDK(objc_end_catch, r39);
    goto label_0x46151c;

label_0x46168c: ;
    goto label_0x46169c;
    r41 = __Unwind_Resume((v29 - 0xe8));

label_0x46132c: ;
label_0x461458: ;
label_0x46148c: ;
label_0x4614ac: ;
label_0x4614b4: ;
label_0x4614c0: ;
label_0x4614cc: ;
label_0x4614ec: ;
label_0x461518: ;
label_0x461524: ;
label_0x461634: ;
label_0x461638: ;
label_0x461650: ;
label_0x461670: ;
label_0x46169c: ;
    return;
}

// [0x4616a0..0x461958]
- (void)refreshCollapsedPillContent {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12, r13, r14, r15, r16;
    DYVal r17, r18, r19, r20, r21, r22, r23, r24, r25, r26, r27, r28, r29, r30, r31, r32;
    DYVal r33, r34;
    DYVal v0, v2, v3, v4, v5;
    r1 = hook_or_fn_0x45c6b4(self);
    r2 = DYMsg(self, @selector(setAppliedShrinkMode:), r1);
    r3 = DYMsg(self, @selector(darkAppearance));
    if (!(r3 & 1)) goto label_0x4616e8;
    r4 = DYMsg(objc_getClass("UIColor"), @selector(whiteColor));
    goto label_0x461710;

label_0x4616e8: ;
    r5 = DYMsg(v0, @selector(colorWithRed:green:blue:alpha:), v2, v3, v4, v5);

label_0x461710: ;
    if (r1 != 1) goto label_0x4617a4;
    r6 = DYMsg(self, @selector(fetchMyAvatarIfNeeded));
    r7 = DYMsg(self, @selector(cachedMyAvatarImage));
    if (!r7) goto label_0x4617a4;
    r8 = DYMsg(self, @selector(collapsedPillBtn));
    r9 = DYMsg(r8, @selector(setImage:forState:), 0, 0);
    r10 = DYMsg(self, @selector(cachedMyAvatarImage));
    r11 = DYMsg(self, @selector(collapsedAvatarView));
    r12 = DYMsg(r11, @selector(setImage:), r10);
    r13 = DYMsg(self, @selector(darkAppearance));
    if (!r13) goto label_0x46184c;
    goto label_0x461858;

label_0x4617a4: ;
    r14 = DYMsg(self, @selector(collapsedAvatarView));
    r15 = DYMsg(r14, @selector(setHidden:), 1);
    if (r11 > 6) goto label_0x4618c0;
    ((0x4617e4 + (DYVal(0x5c23df)[r11] << 2)))(r14, 1);
    return;
    r16 = DYMsg(self, @selector(selectedIndex));
    if (((r16 >> 63) & 1)) goto label_0x4618c0;
    r17 = DYMsg(self, @selector(selectedIndex));
    r18 = DYMsg(g_data_0x8905b0, @selector(count));
    if (r17 >= r18) goto label_0x4618ec;
    r19 = DYMsg(self, @selector(selectedIndex));
    r20 = DYMsg(g_data_0x8905b0, @selector(objectAtIndexedSubscript:), r19);
    r21 = DYMsg(r20, @selector(iconTabID));
    goto label_0x4618ec;

label_0x46184c: ;

label_0x461858: ;
    r22 = DYMsg(v0, @selector(colorWithWhite:alpha:), v2, v3);
    r23 = DYMsg(r22, @selector(CGColor));
    r24 = DYMsg(self, @selector(collapsedAvatarView));
    r25 = DYMsg(r24, @selector(layer));
    r26 = DYMsg(r25, @selector(setBorderColor:), r23);
    r27 = DYMsg(self, @selector(collapsedAvatarView));
    r28 = DYMsg(r27, @selector(setHidden:), 0);
    r29 = DYMsg(self, @selector(updateCollapsedPillBadge));
    goto label_0x46194c;

label_0x4618c0: ;
    goto label_0x4618ec;
    goto label_0x4618ec;
    goto label_0x4618ec;

label_0x4618ec: ;
    r30 = hook_or_fn_0x45c6f4();
    r31 = hook_or_fn_0x41ab98(@"homepage_notification", 1, v0);
    r32 = DYMsg(self, @selector(collapsedPillBtn));
    r33 = DYMsg(r32, @selector(setImage:forState:), r31, 0);
    r34 = DYMsg(self, @selector(updateCollapsedPillBadge));

label_0x46194c: ;
    return;
}

// [0x461958..0x461c68] // Keys: DYInsDYskinDockHideBadges
- (void)updateCollapsedPillBadge {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12, r13, r14, r15, r16;
    DYVal r17, r18, r19, r20, r21, r22, r23, r24, r25, r26, r27, r28, r29, r30, r31, r32;
    DYVal r33, r34, r35, r36, r37, r38, r39, r40, r41, r42, r43, r44, r45;
    DYVal local_0x10, local_0x8;
    DYVal stack_chk_guard, v0, v3, v30, v4, v5;
    double d0 = 0.0, d1 = 0.0, d2 = 0.0, d3 = 0.0, d8 = 0.0;
    r1 = DYMsg(self, @selector(collapsedPillBtn));
    if (!r1) goto label_0x461c54;
    r2 = DYMsg(self, @selector(collapsedPillBtn));
    r3 = DYMsg(r2, @selector(setClipsToBounds:), 0);
    r4 = DYMsg(self, @selector(collapsedPillBtn));
    r5 = DYMsg(r4, @selector(viewWithTag:), 0x18454);
    if (r5) goto label_0x461a7c;
    r6 = DYMsg(DYMsg(objc_getClass("UILabel"), @selector(alloc)), @selector(init));
    r7 = DYMsg(r6, @selector(setTag:), 0x18454);
    r8 = DYMsg(objc_getClass("UIColor"), @selector(colorWithRed:green:blue:alpha:), 0x18454, v3, v4, v5);
    r9 = DYMsg(r6, @selector(setBackgroundColor:), r8);
    r10 = DYMsg(objc_getClass("UIColor"), @selector(whiteColor));
    r11 = DYMsg(r6, @selector(setTextColor:), r10);
    r12 = DYMsg(objc_getClass("UIFont"), @selector(systemFontOfSize:weight:), r10, v3);
    r13 = DYMsg(r6, @selector(setFont:), r12);
    r14 = DYMsg(r6, @selector(setTextAlignment:), 1);
    r15 = DYMsg(r6, @selector(setClipsToBounds:), 1);
    r16 = DYMsg(r6, @selector(setUserInteractionEnabled:), 0);
    r17 = DYMsg(self, @selector(collapsedPillBtn));
    r18 = DYMsg(r17, @selector(addSubview:), r6);
    r19 = DYMsg(objc_getClass("NSUserDefaults"), @selector(standardUserDefaults));
    r20 = DYMsg(r19, @selector(boolForKey:), @"DYInsDYskinDockHideBadges");
    if (!(r20 & 1)) goto label_0x461aa8;
    r21 = DYMsg(r6, @selector(setHidden:), 1);
    goto label_0x461c4c;
    r22 = DYMsg(self, @selector(idleCollapsed));
    if (!r22) goto label_0x461ae0;
    if (!(*DYVal(0x8905a0))) goto label_0x461ae8;
    r23 = hook_or_fn_0x463d44((*DYVal(0x8905a0)), v30, 1);
    goto label_0x461af0;

label_0x461ae0: ;
    goto label_0x461b10;

label_0x461ae8: ;
    r24 = DYMsg(0, @selector(length));
    if (r24) goto label_0x461b10;
    r25 = hook_or_fn_0x464340(r24);
    r26 = DYMsg(self, @selector(idleCollapsed));
    if (!r26) goto label_0x461aa0;
    if (!r25) goto label_0x461aa0;
    r27 = DYMsg(self, @selector(collapsedPillBtn));
    r28 = DYMsg(r27, @selector(bounds));
    r29 = DYCallSDK(CGRectGetWidth, r28);
    if (d8 <= 20) goto label_0x461b48;
    r30 = hook_or_fn_0x45c6f4(r27);
    r31 = DYMsg(r6, @selector(setHidden:), 0);
    r32 = DYMsg(r25, @selector(length));
    if (!r32) goto label_0x461b64;
    r33 = DYMsg(r25, @selector(isEqualToString:), @"•");
    if (!(r33 & 1)) goto label_0x461ba4;

label_0x461b64: ;
    r34 = DYMsg(r6, @selector(setText:), @"");
    r35 = DYMsg(r6, @selector(layer));
    r36 = DYMsg(r35, @selector(setCornerRadius:), 5);
    goto label_0x461c2c;
    r37 = DYMsg(r6, @selector(setText:), r25);
    r38 = DYMsg(r6, @selector(font));
    r39 = DYMsg(objc_getClass("NSDictionary"), @selector(dictionaryWithObjects:forKeys:count:), &local_0x10, &local_0x8, 1);
    r40 = DYMsg(r25, @selector(sizeWithAttributes:), r39);
    r41 = DYMsg(r6, @selector(layer));
    r42 = DYMsg(r41, @selector(setCornerRadius:), 9);

label_0x461c2c: ;
    r43 = DYMsg(v0, @selector(setFrame:), CGRectMake(d0, d1, d2, d3));
    r44 = DYMsg(self, @selector(collapsedPillBtn));
    r45 = DYMsg(r44, @selector(bringSubviewToFront:), r6);
    if (stack_chk_guard != stack_chk_guard) goto label_0x461c64;
    return;

label_0x461c64: ;

label_0x461a7c: ;
label_0x461aa0: ;
label_0x461aa8: ;
label_0x461af0: ;
label_0x461b10: ;
label_0x461b48: ;
label_0x461ba4: ;
label_0x461c4c: ;
label_0x461c54: ;
    return;
}

// [0x461c68..0x461d34]
- (void)resetIdleShrinkTimer {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11;
    DYVal local_0x0, local_0x28;
    DYVal v0, v30, v4;
    r1 = DYMsg(self, @selector(idleShrinkTimer));
    r2 = DYMsg(r1, @selector(invalidate));
    r3 = DYMsg(self, @selector(setIdleShrinkTimer:), 0);
    r4 = DYMsg(self, @selector(isMirrorBar));
    if ((r4 & 1)) goto label_0x461d20;
    r5 = DYMsg(self, @selector(isDragging));
    if ((r5 & 1)) goto label_0x461d20;
    r6 = DYMsg(self, @selector(idleCollapsed));
    if ((r6 & 1)) goto label_0x461d20;
    r7 = hook_or_fn_0x45c628(r6, v30, 0);
    if (!r7) goto label_0x461d20;
    r8 = DYMsg(self, @selector(window));
    if (!r8) goto label_0x461d20;
    *&local_0x28 = /* weak */ self;
    r9 = DYMsg(objc_getClass("NSTimer"), @selector(scheduledTimerWithTimeInterval:repeats:block:), 0, &local_0x0, v4);
    r10 = DYMsg(self, @selector(setIdleShrinkTimer:), r9);

label_0x461d20: ;
    return;
    r11 = __Unwind_Resume(v0);
    return;
}

// [0x461d34..0x461edc]
- (void)syncIdleShrinkPreferences {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12, r13, r14, r15, r16;
    DYVal r17, r18, r19, r20, r21;
    DYVal local_0x8;
    DYVal v0, v5, v6, v7;
    r1 = DYMsg(self, @selector(isMirrorBar));
    if (!(r1 & 1)) goto label_0x461d68;

label_0x461d54: ;
    return;

label_0x461d68: ;
    r2 = hook_or_fn_0x45c628();
    r3 = hook_or_fn_0x45c678(r2);
    r4 = hook_or_fn_0x45c6b4(r3);
    r5 = hook_or_fn_0x45c6f4(r4);
    r6 = DYMsg(self, @selector(appliedShrinkSec));
    r7 = DYMsg(self, @selector(setAppliedShrinkSec:), r2);
    if (!r2) goto label_0x461e3c;
    r8 = DYMsg(self, @selector(idleCollapsed));
    if (!r8) goto label_0x461e78;
    r9 = DYMsg(self, @selector(appliedShrinkPos));
    r10 = DYMsg(self, @selector(appliedShrinkMode));
    r11 = DYMsg(self, @selector(appliedShrinkSize));
    if (r10 <= r4) goto label_0x461dd8;
    r12 = DYMsg(self, @selector(refreshCollapsedPillContent));

label_0x461dd8: ;
    if (r9 <= r3) goto label_0x461d54;
    r13 = DYMsg(self, @selector(setAppliedShrinkPos:), r3);
    r14 = DYMsg(self, @selector(setAppliedShrinkSize:), r3);
    r15 = DYMsg(objc_getClass("UIView"), @selector(animateWithDuration:delay:usingSpringWithDamping:initialSpringVelocity:options:animations:completion:), 6, &local_0x8, 0, v5, v6, v7, 0x5c0000);
    goto label_0x461d54;

label_0x461e3c: ;
    r16 = DYMsg(v0, @selector(idleShrinkTimer));
    r17 = DYMsg(r16, @selector(invalidate));
    r18 = DYMsg(self, @selector(setIdleShrinkTimer:), 0);
    r19 = DYMsg(self, @selector(idleCollapsed));
    if (!r19) goto label_0x461d54;
    DYMsg(self, @selector(setIdleCollapsed:animated:), 0, 1);
    return;

label_0x461e78: ;
    if (r10 != r9) goto label_0x461ea8;
    r20 = DYMsg(self, @selector(idleShrinkTimer));
    if (!r20) goto label_0x461ea8;
    return;

label_0x461ea8: ;
    r21 = DYMsg(self, @selector(window));
    if (!r21) goto label_0x461d54;
    DYMsg(self, @selector(resetIdleShrinkTimer));
    return;
}

// [0x461edc..0x461f4c]
- (void)handleCollapsedPillTap:(id)handleCollapsedPillTap {
    DYVal r1, r2, r3, r4, r5, r6, r7;
    r1 = DYMsg(self, @selector(idleCollapsed));
    if (!r1) goto label_0x461f44;
    r2 = hook_or_fn_0x45c5d0(r1, handleCollapsedPillTap);
    if (!r2) goto label_0x461f2c;
    r3 = DYMsg(self, @selector(haptic));
    r4 = DYMsg(r3, @selector(prepare));
    r5 = DYMsg(self, @selector(haptic));
    r6 = DYMsg(r5, @selector(selectionChanged));
    r7 = DYMsg(self, @selector(setIdleCollapsed:animated:), 0, 1);
    DYMsg(self, @selector(resetIdleShrinkTimer));
    return;

label_0x461f44: ;
    return;

label_0x461f2c: ;
    return;
}

// [0x461f4c..0x462140]
- (void)setIdleCollapsed:(BOOL)idleCollapsed animated:(BOOL)animated {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12, r13, r14, r15, r16;
    DYVal r17, r18, r19, r20, r21, r22;
    DYVal local_0x30, local_0x60, local_0x8;
    DYVal v0, v5, v6, v7;
    if (self->_idleCollapsed == idleCollapsed) goto label_0x46213c;
    self->_idleCollapsed = idleCollapsed;
    r1 = hook_or_fn_0x45c678(self, idleCollapsed, animated);
    r2 = DYMsg(self, @selector(setAppliedShrinkPos:), r1);
    r3 = hook_or_fn_0x45c6f4(r2, r1, animated);
    r4 = DYMsg(self, @selector(setAppliedShrinkSize:), r1);
    r5 = DYMsg(self, @selector(idleShrinkTimer));
    r6 = DYMsg(r5, @selector(invalidate));
    r7 = DYMsg(self, @selector(setIdleShrinkTimer:), 0);
    if (!idleCollapsed) goto label_0x462048;
    r8 = DYMsg(self, @selector(refreshCollapsedPillContent));
    r9 = DYMsg(self, @selector(collapsedPillBtn));
    r10 = DYMsg(r9, @selector(setHidden:), 0);
    r11 = DYMsg(self, @selector(collapsedPillBtn));
    r12 = DYMsg(r11, @selector(setUserInteractionEnabled:), 1);
    if (!animated) goto label_0x46205c;
    r13 = DYMsg(self, @selector(collapsedPillBtn));
    r14 = DYMsg(r13, @selector(setAlpha:), 0.0);
    r15 = DYCallSDK(CGAffineTransformMakeScale, r13, 1, animated);
    r16 = DYMsg(self, @selector(collapsedPillBtn));
    r17 = DYMsg(r16, @selector(setTransform:), &local_0x60);
    goto label_0x462058;

label_0x462048: ;
    r18 = DYMsg(v0, @selector(collapsedPillBtn));
    r19 = DYMsg(r18, @selector(setUserInteractionEnabled:), 0);
    if (!animated) goto label_0x462100;
    r20 = DYMsg(objc_getClass("UIView"), @selector(animateWithDuration:delay:usingSpringWithDamping:initialSpringVelocity:options:animations:completion:), 6, &local_0x30, &local_0x8, v5, v6, v7, &hook_or_fn_0x464294);
    goto label_0x462120;
    (DYVal(&local_0x30[0x10]))(&local_0x30, 6, &local_0x30);
    return;
    r21 = DYMsg(self, @selector(collapsedPillBtn));
    r22 = DYMsg(r21, @selector(setHidden:), 6);

label_0x46213c: ;
    return;

label_0x462058: ;
label_0x46205c: ;
label_0x462100: ;
label_0x462120: ;
    return;
}

// [0x462140..0x462474] // Keys: DYInsDockCustomIconsEnabled
- (void)updateButtonIconsForIndex:(NSInteger)updateButtonIconsForIndex {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12, r13, r14, r15, r16;
    DYVal r17, r18, r19, r20, r21, r22, r23, r24, r25, r26, r27, r28, r29, r30, r31, r32;
    DYVal r33, r34, r35;
    DYVal v0, v2, v3, v4, v5, v8, v9;
    r1 = DYMsg(self, @selector(darkAppearance));
    if (!(r1 & 1)) goto label_0x462188;
    r2 = DYMsg(objc_getClass("UIColor"), @selector(whiteColor));
    goto label_0x4621a4;

label_0x462188: ;
    r3 = DYMsg(v0, @selector(colorWithRed:green:blue:alpha:), v2, v3, v4, v5);
    r4 = DYMsg(self, @selector(darkAppearance));
    if (!(r4 & 1)) goto label_0x4621d4;
    r5 = DYMsg(objc_getClass("UIColor"), @selector(colorWithWhite:alpha:), v2, v3);
    goto label_0x4621f4;

label_0x4621d4: ;
    r6 = DYMsg(v0, @selector(colorWithRed:green:blue:alpha:), v2, v3, v4, v5);

label_0x4621f4: ;
    r7 = DYMsg(objc_getClass("NSUserDefaults"), @selector(standardUserDefaults));
    r8 = DYMsg(r7, @selector(boolForKey:), @"DYInsDockCustomIconsEnabled");
    r9 = DYMsg(self, @selector(tabButtons));
    r10 = DYMsg(r9, @selector(count));
    r11 = DYMsg(g_data_0x8905b0, @selector(count));

label_0x462250: ;
    if (((r10 < r11) ? DYVal(r10 ) : DYVal(r11)) == 0) goto label_0x462464;
    r12 = DYMsg(g_data_0x8905b0, @selector(objectAtIndexedSubscript:), 0);
    r13 = DYMsg(self, @selector(tabButtons));
    r14 = DYMsg(r13, @selector(objectAtIndexedSubscript:), 0);
    if (!r8) goto label_0x462340;
    r15 = DYMsg(r12, @selector(kind));
    if (r15 == 3) goto label_0x4622c8;
    r16 = DYMsg(r12, @selector(iconTabID));
    r17 = DYMsg(r16, @selector(isEqualToString:), @"homepage_mall");
    if (!(r17 & 1)) goto label_0x4623b8;

label_0x4622c8: ;

label_0x4622d0: ;
    r18 = hook_or_fn_0x492c50();
    if (!r18) goto label_0x46233c;
    r19 = DYCallSDK(UIGraphicsBeginImageContextWithOptions, 0);
    r20 = DYMsg(r18, @selector(drawInRect:blendMode:alpha:), 0, v3, v4);
    r21 = DYCallSDK(UIGraphicsGetImageFromCurrentImageContext, r20, 0);
    r22 = DYMsg(r21, @selector(imageWithRenderingMode:), 1);
    r23 = DYCallSDK(UIGraphicsEndImageContext, r21, 1);
    if (!r22) goto label_0x462340;
    goto label_0x46237c;

label_0x46233c: ;

label_0x462340: ;
    r24 = DYMsg(r12, @selector(iconTabID));
    r25 = hook_or_fn_0x41ab98(r24, (updateButtonIconsForIndex == 0), ((updateButtonIconsForIndex == 0) ? DYVal(v8 ) : DYVal(v9)));
    r26 = DYMsg(r14, @selector(imageForState:), 0);
    if (r26 == r25) goto label_0x4623a0;
    r27 = DYMsg(r14, @selector(setImage:forState:), r25, 0);
    goto label_0x462250;

label_0x4623b8: ;
    r28 = DYMsg(r12, @selector(iconTabID));
    r29 = DYMsg(r28, @selector(isEqualToString:), @"homepage_home");
    if ((r29 & 1)) goto label_0x4622d0;
    r30 = DYMsg(r12, @selector(iconTabID));
    r31 = DYMsg(r30, @selector(isEqualToString:), @"homepage_familiar");
    if ((r31 & 1)) goto label_0x4622d0;
    r32 = DYMsg(r12, @selector(iconTabID));
    r33 = DYMsg(r32, @selector(isEqualToString:), @"homepage_notification");
    if ((r33 & 1)) goto label_0x4622d0;
    r34 = DYMsg(r12, @selector(iconTabID));
    r35 = DYMsg(r34, @selector(isEqualToString:), @"homepage_profile");
    if (r35) goto label_0x4622d0;
    goto label_0x462340;
    return;

label_0x4621a4: ;
label_0x46237c: ;
label_0x4623a0: ;
label_0x462464: ;
    return;
}

// [0x462474..0x4625a4] // Keys: DYInsDYskinDockHideBadges
- (void)refreshBadges:(id)refreshBadges {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12, r13, r14;
    r1 = DYMsg(objc_getClass("NSUserDefaults"), @selector(standardUserDefaults));
    r2 = DYMsg(r1, @selector(boolForKey:), @"DYInsDYskinDockHideBadges");
    r3 = DYMsg(self, @selector(tabButtons));
    r4 = DYMsg(r3, @selector(count));
    r5 = DYMsg(refreshBadges, @selector(count));

label_0x4624d0: ;
    if (((r4 < r5) ? DYVal(r4 ) : DYVal(r5)) == 0) goto label_0x462590;
    if (!(r2 & 1)) goto label_0x4624e4;
    goto label_0x462554;
    r6 = DYMsg(refreshBadges, @selector(objectAtIndexedSubscript:), 0);
    r7 = DYMsg(r6, @selector(douyinButton));
    if (!r7) goto label_0x462548;
    r8 = DYMsg(refreshBadges, @selector(objectAtIndexedSubscript:), 0);
    r9 = DYMsg(r8, @selector(douyinButton));
    r10 = hook_or_fn_0x463d44(r9, 0);
    goto label_0x46254c;

label_0x462548: ;

label_0x462554: ;
    r11 = DYMsg(self, @selector(tabButtons));
    r12 = DYMsg(r11, @selector(objectAtIndexedSubscript:), 0);
    r13 = DYMsg(r12, @selector(updateBadge:), 0);
    goto label_0x4624d0;

label_0x462590: ;
    r14 = DYMsg(self, @selector(updateCollapsedPillBadge));
    return;

label_0x4624e4: ;
label_0x46254c: ;
    return;
}

// [0x4625a4..0x462650]
- (double)slotCenterXForIndex:(NSInteger)slotCenterXForIndex {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8;
    double d0 = 0.0;
    r1 = DYMsg(self, @selector(tabButtons));
    r2 = DYMsg(r1, @selector(count));
    if (r2 <= 0) goto label_0x462628;
    r3 = DYMsg(self, @selector(glassView));
    r4 = DYMsg(r3, @selector(bounds));
    r5 = DYCallSDK(CGRectGetWidth, r4, slotCenterXForIndex);
    goto label_0x462648;

label_0x462628: ;
    r6 = DYMsg(r3, @selector(glassView));
    r7 = DYMsg(r6, @selector(bounds));
    r8 = DYCallSDK(CGRectGetMidX, r7);

label_0x462648: ;
    return d0;
}

// [0x462650..0x4626e0]
- (NSInteger)slotIndexAtX:(double)slotIndexAtX {
    DYVal r1, r2, r3, r4, r5;
    DYVal cond, v0;
    r1 = DYMsg(self, @selector(tabButtons));
    r2 = DYMsg(r1, @selector(count));
    if (cond < 0) goto label_0x4626d4;
    r3 = DYMsg(self, @selector(glassView));
    r4 = DYMsg(r3, @selector(bounds));
    r5 = DYCallSDK(CGRectGetWidth, r4, slotIndexAtX);
    goto label_0x4626d8;

label_0x4626d4: ;

label_0x4626d8: ;
    return v0;
}

// [0x4626e0..0x462774]
- (CGSize)indicatorRestingSize {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8;
    double d1 = 0.0, d8 = 0.0;
    r1 = DYMsg(self, @selector(tabButtons));
    r2 = DYMsg(r1, @selector(count));
    r3 = DYMsg(self, @selector(glassView));
    r4 = DYMsg(r3, @selector(bounds));
    r5 = DYCallSDK(CGRectGetWidth, r4);
    r6 = DYMsg(self, @selector(glassView));
    r7 = DYMsg(r6, @selector(bounds));
    r8 = DYCallSDK(CGRectGetHeight, r7);
    return CGSizeMake((((d8 + -20) / d1) + 20), 20);
}

// [0x462774..0x46286c]
- (double)clampedIndicatorCenterX:(double)clampedIndicatorCenterX outRubberBand:(double *)outRubberBand {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8;
    DYVal v30;
    double d0 = 0.0, d11 = 0.0, d8 = 0.0, d9 = 0.0;
    r1 = DYMsg(self, @selector(indicatorRestingSize));
    r2 = DYMsg(self, @selector(glassView));
    r3 = DYMsg(r2, @selector(bounds));
    r4 = DYCallSDK(CGRectGetWidth, r3, v30, clampedIndicatorCenterX, outRubberBand);
    if ((clampedIndicatorCenterX * 0.5) <= 0.5) goto label_0x4627f4;
    if (!clampedIndicatorCenterX) goto label_0x4627d4;
    *clampedIndicatorCenterX = 0;

label_0x4627d4: ;
    r5 = DYMsg(self, @selector(glassView));
    r6 = DYMsg(r5, @selector(bounds));
    r7 = DYCallSDK(CGRectGetMidX, r6);
    goto label_0x462860;

label_0x4627f4: ;
    if (d9 <= d8) goto label_0x462808;
    if (r5) goto label_0x46282c;
    goto label_0x462860;

label_0x462808: ;
    if (d9 <= d11) goto label_0x462824;
    if (r5) goto label_0x46282c;
    goto label_0x462860;

label_0x462824: ;
    if (!r5) goto label_0x462860;

label_0x46282c: ;
    r8 = DYCallSDK(exp);
    *r5 = (1 - (d0 / -70));

label_0x462860: ;
    return d0;
}

// [0x46286c..0x4629bc]
- (void)applyContainerTransformAnimated:(BOOL)applyContainerTransformAnimated {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12;
    DYVal local_0x60, local_0x8, local_0x90;
    DYVal v5, v6, v7;
    r1 = DYMsg(self, @selector(idleCollapsed));
    if ((r1 & 1)) goto label_0x4629a8;
    r2 = DYMsg(self, @selector(compact));
    r3 = DYCallSDK(CGAffineTransformMakeScale, r2, applyContainerTransformAnimated);
    r4 = DYMsg(self, @selector(rubberBandOffset));
    r5 = DYCallSDK(CGAffineTransformMakeTranslation, r4, applyContainerTransformAnimated);
    r6 = DYCallSDK(CGAffineTransformConcat, &local_0x90, &local_0x60, applyContainerTransformAnimated);
    r7 = DYMsg(self, @selector(buttonContainerView));
    if (!r7) goto label_0x4628f4;
    r8 = DYMsg(r7, @selector(transform));
    goto label_0x462900;

label_0x4628f4: ;

label_0x462900: ;
    r9 = DYCallSDK(CGAffineTransformEqualToTransform, &local_0x90, &local_0x60);
    if ((r9 & 1)) goto label_0x4629a8;
    if (!applyContainerTransformAnimated) goto label_0x46297c;
    r10 = DYMsg(objc_getClass("UIView"), @selector(animateWithDuration:delay:usingSpringWithDamping:initialSpringVelocity:options:animations:completion:), 6, &local_0x8, 0, v5, v6, v7, 0x5c0000);
    goto label_0x4629a8;

label_0x46297c: ;
    r11 = DYMsg(self, @selector(buttonContainerView));
    r12 = DYMsg(r11, @selector(setTransform:), &local_0x90);

label_0x4629a8: ;
    return;
}

// [0x4629bc..0x4629e0]
- (void)setCompact:(BOOL)compact animated:(BOOL)animated {
    DYVal v0, v3, v8, w2;
    if (self->_compact != compact) goto label_0x4629d4;
    return;

label_0x4629d4: ;
    v0[v8] = w2;
    DYMsg(v0, @selector(applyContainerTransformAnimated:), v3);
    return;
}

// [0x4629e0..0x462bdc]
- (void)setSelectedIndex:(NSInteger)selectedIndex animated:(BOOL)animated {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12, r13, r14, r15, r16;
    DYVal r17, r18, r19, r20, r21, r22;
    DYVal local_0x60, local_0x8;
    DYVal cond, v2, v5, v6, v7;
    r1 = DYMsg(self, @selector(tabButtons));
    r2 = DYMsg(r1, @selector(count));
    if (cond < 0) goto label_0x462bc4;
    self->_selectedIndex = selectedIndex;
    r3 = DYMsg(self, @selector(isDragging));
    if ((r3 & 1)) goto label_0x462bc4;
    r4 = DYMsg(self, @selector(updateButtonIconsForIndex:), selectedIndex);
    r5 = DYMsg(self, @selector(indicatorRestingSize));
    r6 = DYMsg(self, @selector(slotCenterXForIndex:), selectedIndex);
    r7 = DYMsg(self, @selector(clampedIndicatorCenterX:outRubberBand:), 0, animated);
    r8 = DYMsg(self, @selector(glassView));
    r9 = DYMsg(r8, @selector(bounds));
    r10 = DYCallSDK(CGRectGetMidY, r9, 0, animated);
    r11 = DYMsg(self, @selector(indicatorView));
    r12 = DYMsg(r11, @selector(center));
    if (!animated) goto label_0x462b04;
    if (self->_selectedIndex > selectedIndex) goto label_0x462b6c;
    r13 = DYMsg(self, @selector(indicatorView));
    if (!r13) goto label_0x462ae8;
    r14 = DYMsg(r13, @selector(transform));
    goto label_0x462af4;

label_0x462ae8: ;

label_0x462af4: ;
    r15 = DYCallSDK(CGAffineTransformIsIdentity, &local_0x60);
    if (!(r15 & 1)) goto label_0x462b6c;

label_0x462b04: ;
    r16 = DYMsg(self, @selector(indicatorView));
    r17 = DYMsg(r16, @selector(setBounds:), v2);
    r18 = DYMsg(self, @selector(indicatorView));
    r19 = DYMsg(r18, @selector(setCenter:), v2);
    r20 = DYMsg(self, @selector(indicatorView));
    r21 = DYMsg(r20, @selector(setTransform:), &local_0x60);
    goto label_0x462bc4;
    r22 = DYMsg(objc_getClass("UIView"), @selector(animateWithDuration:delay:usingSpringWithDamping:initialSpringVelocity:options:animations:completion:), 6, &local_0x8, 0, v5, v6, v7, 0x5c0000);

label_0x462bc4: ;
    return;

label_0x462b6c: ;
    return;
}

// [0x462bdc..0x462cd4]
- (void)handleButtonTap:(id)handleButtonTap {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12, r13, r14, r15, r16;
    r1 = DYMsg(self, @selector(isDragging));
    if ((r1 & 1)) goto label_0x462cc8;
    r2 = DYCallSDK(CACurrentMediaTime, r1, handleButtonTap);
    if ((handleButtonTap - 0) > 0.08) goto label_0x462cc8;
    g_data_0x88bcd0 = handleButtonTap;
    r3 = DYMsg(handleButtonTap, @selector(tag));
    r4 = DYMsg(self, @selector(selectedIndex));
    if (r3 == r4) goto label_0x462c6c;
    r5 = hook_or_fn_0x45c5d0(r4, handleButtonTap);
    if (!r5) goto label_0x462c6c;
    r6 = DYMsg(self, @selector(haptic));
    r7 = DYMsg(r6, @selector(prepare));
    r8 = DYMsg(self, @selector(haptic));
    r9 = DYMsg(r8, @selector(selectionChanged));

label_0x462c6c: ;
    r10 = DYMsg(self, @selector(compact));
    if (!r10) goto label_0x462c7c;
    r11 = hook_or_fn_0x463bd4(0);
    r12 = DYMsg(self, @selector(setSelectedIndex:animated:), r3, 1);
    r13 = DYMsg(self, @selector(refreshCollapsedPillContent));
    r14 = DYMsg(self, @selector(resetIdleShrinkTimer));
    r15 = DYMsg(self, @selector(onSelectSlotIndex));
    if (!r15) goto label_0x462cc8;
    r16 = DYMsg(self, @selector(onSelectSlotIndex));
    (r16[0x10])(r16, r3, r3, 1);
    return;

label_0x462cc8: ;
    return;

label_0x462c7c: ;
    return;
}

// [0x462cd4..0x462dfc]
- (void)beginInteractiveDragAtX:(double)beginInteractiveDragAtX {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12, r13, r14, r15, r16;
    DYVal r17, r18, r19, r20;
    DYVal local_0x0;
    DYVal v29, v3, v5, v6, v7;
    r1 = DYMsg(self, @selector(isDragging));
    if ((r1 & 1)) goto label_0x462dec;
    r2 = DYMsg(self, @selector(setIsDragging:), 1);
    r3 = DYMsg(self, @selector(slotIndexAtX:), 1);
    r4 = DYMsg(self, @selector(setHoverIndex:), r3);
    r5 = hook_or_fn_0x45c5d0(r4, r3);
    if (!r5) goto label_0x462d2c;
    r6 = DYMsg(self, @selector(haptic));
    r7 = DYMsg(r6, @selector(prepare));

label_0x462d2c: ;
    r8 = DYMsg(self, @selector(indicatorView));
    r9 = DYMsg(r8, @selector(setDragging:animated:), 1, 1);
    r10 = DYMsg(self, @selector(compact));
    if (!r10) goto label_0x462d58;
    r11 = hook_or_fn_0x463bd4(0, 1, 1);

label_0x462d58: ;
    r12 = DYMsg(self, @selector(clampedIndicatorCenterX:outRubberBand:), (v29 - 0x28), v3);
    r13 = DYMsg(self, @selector(glassView));
    r14 = DYMsg(r13, @selector(bounds));
    r15 = DYCallSDK(CGRectGetMidY, r14, (v29 - 0x28));
    r16 = DYMsg(self, @selector(setRubberBandOffset:), (v29 - 0x28));
    r17 = DYMsg(self, @selector(hoverIndex));
    r18 = DYMsg(self, @selector(updateButtonIconsForIndex:), r17);
    r19 = DYMsg(objc_getClass("UIView"), @selector(animateWithDuration:delay:usingSpringWithDamping:initialSpringVelocity:options:animations:completion:), 6, &local_0x0, 0, v5, v6, v7, 0x5c0000);
    r20 = DYMsg(self, @selector(applyContainerTransformAnimated:), 1);

label_0x462dec: ;
    return;
}

// [0x462dfc..0x462f64]
- (void)updateInteractiveDragAtX:(double)updateInteractiveDragAtX velocityX:(double)velocityX {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12, r13, r14, r15;
    DYVal local_0x0;
    DYVal v29, v5, v6;
    r1 = DYMsg(self, @selector(clampedIndicatorCenterX:outRubberBand:), (v29 - 0x48), velocityX);
    r2 = DYMsg(self, @selector(glassView));
    r3 = DYMsg(r2, @selector(bounds));
    r4 = DYCallSDK(CGRectGetMidY, r3, (v29 - 0x48), velocityX);
    r5 = DYCallSDK(CGAffineTransformMakeScale, r2, (v29 - 0x48), velocityX);
    r6 = DYMsg(objc_getClass("UIView"), @selector(animateWithDuration:delay:options:animations:completion:), 0x20006, &local_0x0, 0, v5, v6);
    r7 = DYMsg(self, @selector(setRubberBandOffset:), 0x20006);
    r8 = DYMsg(self, @selector(applyContainerTransformAnimated:), 0);
    r9 = DYMsg(self, @selector(slotIndexAtX:), 0);
    r10 = DYMsg(self, @selector(hoverIndex));
    if (r9 == r10) goto label_0x462f4c;
    r11 = DYMsg(self, @selector(setHoverIndex:), r9);
    r12 = hook_or_fn_0x45c5d0(r11, r9, &local_0x0);
    if (!r12) goto label_0x462f44;
    r13 = DYMsg(self, @selector(haptic));
    r14 = DYMsg(r13, @selector(selectionChanged));
    r15 = DYMsg(self, @selector(updateButtonIconsForIndex:), r9);

label_0x462f4c: ;
    return;

label_0x462f44: ;
    return;
}

// [0x462f64..0x463038]
- (void)endInteractiveDragAndCommit:(BOOL)endInteractiveDragAndCommit {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12, r13, r14, r15;
    r1 = DYMsg(self, @selector(isDragging));
    if (!r1) goto label_0x463030;
    if (!endInteractiveDragAndCommit) goto label_0x462f94;
    r2 = DYMsg(self, @selector(hoverIndex));
    if (((r2 >> 63) & 1)) goto label_0x462f94;
    r3 = DYMsg(self, @selector(hoverIndex));
    goto label_0x462f98;
    r4 = DYMsg(self, @selector(selectedIndex));
    r5 = DYMsg(self, @selector(setIsDragging:), 0);
    r6 = DYMsg(self, @selector(setHoverIndex:), -1);
    r7 = DYMsg(self, @selector(setRubberBandOffset:), -1);
    r8 = DYMsg(self, @selector(applyContainerTransformAnimated:), 1);
    r9 = DYMsg(self, @selector(indicatorView));
    r10 = DYMsg(r9, @selector(setDragging:animated:), 0, 1);
    r11 = DYMsg(self, @selector(setSelectedIndex:animated:), r4, 1);
    r12 = DYMsg(self, @selector(refreshCollapsedPillContent));
    r13 = DYMsg(self, @selector(resetIdleShrinkTimer));
    if (!endInteractiveDragAndCommit) goto label_0x463030;
    r14 = DYMsg(self, @selector(onSelectSlotIndex));
    if (!r14) goto label_0x463030;
    r15 = DYMsg(self, @selector(onSelectSlotIndex));
    (r15[0x10])(r15, r4, r4, 1);
    return;
    return;

label_0x463030: ;
    return;

label_0x462f94: ;
label_0x462f98: ;
    return;
}

// [0x463038..0x4630d0]
- (void)handleBarPan:(id)handleBarPan {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10;
    DYVal v3;
    r1 = DYMsg(self, @selector(glassView));
    r2 = DYMsg(handleBarPan, @selector(locationInView:), r1);
    r3 = DYMsg(self, @selector(glassView));
    r4 = DYMsg(handleBarPan, @selector(velocityInView:), r3);
    r5 = DYMsg(handleBarPan, @selector(state));
    if (r5 != 1) goto label_0x4630a0;
    r6 = DYMsg(self, @selector(beginInteractiveDragAtX:), r3);
    goto label_0x4630c4;
    r7 = DYMsg(handleBarPan, @selector(state));
    if (r7 != 2) goto label_0x4630b8;
    r8 = DYMsg(self, @selector(updateInteractiveDragAtX:velocityX:), r3, v3);
    goto label_0x4630c4;
    r9 = DYMsg(handleBarPan, @selector(state));
    r10 = DYMsg(self, @selector(endInteractiveDragAndCommit:), (r9 == 3));

label_0x4630c4: ;
    return;

label_0x4630a0: ;
label_0x4630b8: ;
    return;
}

// [0x4630d0..0x463178]
- (void)handleBarHold:(id)handleBarHold {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10;
    DYVal v2, v3;
    r1 = DYMsg(self, @selector(glassView));
    r2 = DYMsg(handleBarHold, @selector(locationInView:), r1);
    r3 = DYMsg(handleBarHold, @selector(state));
    if (r3 != 1) goto label_0x463124;
    r4 = DYMsg(self, @selector(beginInteractiveDragAtX:), r1);

label_0x463118: ;
    return;
    r5 = DYMsg(handleBarHold, @selector(state));
    r6 = DYMsg(self, @selector(panGesture));
    r7 = DYMsg(r6, @selector(state));
    if (r5 != 2) goto label_0x463160;
    if (r7 == 2) goto label_0x463118;
    r8 = DYMsg(self, @selector(updateInteractiveDragAtX:velocityX:), v2, v3);
    goto label_0x463118;

label_0x463160: ;
    if (r7 == 2) goto label_0x463118;
    r9 = DYMsg(handleBarHold, @selector(state));
    r10 = DYMsg(self, @selector(endInteractiveDragAndCommit:), (r9 == 3));
    goto label_0x463118;

label_0x463124: ;
    return;
}

// [0x463178..0x463644]
- (void)layoutTabBarGeometry {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12, r13, r14, r15, r16;
    DYVal r17, r18, r19, r20, r21, r22, r23, r24, r25, r26, r27, r28, r29, r30, r31, r32;
    DYVal r33, r34, r35, r36, r37, r38, r39, r40, r41, r42, r43, r44, r45, r46, r47, r48;
    DYVal r49, r50, r51, r52, r53, r54, r55, r56, r57, r58, r59, r60, r61, r62, r63, r64;
    DYVal r65, r66;
    DYVal v0, v2, v3, v30;
    double d0 = 0.0, d10 = 0.0, d11 = 0.0, d15 = 0.0, d2 = 0.0, d3 = 0.0, d9 = 0.0;
    r1 = DYMsg(self, @selector(bounds));
    r2 = DYCallSDK(CGRectGetWidth, r1, v30);
    r3 = DYMsg(self, @selector(bounds));
    r4 = DYCallSDK(CGRectGetHeight, r3, v30);
    if (d9 > 80) goto label_0x4635c4;
    r5 = hook_or_fn_0x45c6f4(r4, v30);
    r6 = DYMsg(self, @selector(setAppliedShrinkSize:), v2);
    r7 = DYMsg(self, @selector(idleCollapsed));
    r8 = DYMsg(self, @selector(idleCollapsed));
    r9 = DYMsg(self, @selector(idleCollapsed));
    if (!r9) goto label_0x46324c;
    r10 = hook_or_fn_0x45c678(r9, v30);
    r11 = DYMsg(self, @selector(setAppliedShrinkPos:), r10);

label_0x46324c: ;
    r12 = DYMsg(self, @selector(buttonContainerView));
    r13 = DYMsg(r12, @selector(bounds));
    r14 = DYCallSDK(CGRectEqualToRect, r13);
    if ((r14 & 1)) goto label_0x46329c;
    r15 = DYMsg(self, @selector(buttonContainerView));
    r16 = DYMsg(r15, @selector(setBounds:), v2);

label_0x46329c: ;
    r17 = DYMsg(self, @selector(buttonContainerView));
    r18 = DYMsg(r17, @selector(center));
    if (d0 > 0.25) goto label_0x4632f4;
    r19 = DYMsg(self, @selector(buttonContainerView));
    r20 = DYMsg(r19, @selector(center));
    if (d15 > 0.25) goto label_0x4632f8;
    goto label_0x463318;

label_0x4632f8: ;
    r21 = DYMsg(self, @selector(buttonContainerView));
    r22 = DYMsg(r21, @selector(setCenter:), v2);

label_0x463318: ;
    r23 = DYMsg(self, @selector(shadowView));
    r24 = DYMsg(r23, @selector(setFrame:), CGRectMake(0.0, 0.0, d2, d3));
    r25 = DYMsg(objc_getClass("UIBezierPath"), @selector(bezierPathWithRoundedRect:cornerRadius:), v2, v3);
    r26 = DYMsg(r25, @selector(CGPath));
    r27 = DYMsg(self, @selector(shadowView));
    r28 = DYMsg(r27, @selector(layer));
    r29 = DYMsg(r28, @selector(setShadowPath:), r26);
    r30 = DYMsg(self, @selector(glassView));
    r31 = DYMsg(r30, @selector(setFrame:), CGRectMake(0.0, 0.0, d2, d3));
    r32 = DYMsg(self, @selector(glassView));
    r33 = DYMsg(r32, @selector(layer));
    r34 = DYMsg(r33, @selector(setCornerRadius:), 0.0);
    r35 = DYMsg(self, @selector(glassView));
    r36 = hook_or_fn_0x45c78c(r35, r26);
    r37 = hook_or_fn_0x45f5ac(r35, r36, r26);
    r38 = DYMsg(self, @selector(syncMarqueeRim));
    r39 = DYMsg(self, @selector(collapsedPillBtn));
    r40 = DYMsg(r39, @selector(setFrame:), CGRectMake(0.0, 0.0, d2, d3));
    r41 = DYMsg(self, @selector(collapsedAvatarView));
    r42 = DYMsg(r41, @selector(setFrame:), CGRectMake((d11 - d10), 0.0, d2, d3));
    r43 = DYMsg(self, @selector(collapsedAvatarView));
    r44 = DYMsg(r43, @selector(layer));
    r45 = DYMsg(r44, @selector(setCornerRadius:), (d11 - d10));
    r46 = DYMsg(self, @selector(tabButtons));
    r47 = DYMsg(r46, @selector(count));
    if (r47 < 1) goto label_0x4635c4;
    r48 = DYMsg(self, @selector(idleCollapsed));
    if (!r48) goto label_0x463524;

label_0x4634d0: ;
    if (r47 == 0) goto label_0x4635a4;
    r49 = DYMsg(self, @selector(tabButtons));
    r50 = DYMsg(r49, @selector(objectAtIndexedSubscript:), 0);
    r51 = DYMsg(r50, @selector(setBounds:), 0);
    r52 = DYMsg(r50, @selector(setCenter:), 0);
    goto label_0x4634d0;

label_0x463524: ;

label_0x463548: ;
    if (r47 == (0 + 1)) goto label_0x4635bc;
    r53 = DYMsg(self, @selector(tabButtons));
    r54 = DYMsg(r53, @selector(objectAtIndexedSubscript:), (0 + 1));
    r55 = DYMsg(r54, @selector(setBounds:), (0 + 1));
    r56 = DYMsg(r54, @selector(setCenter:), (0 + 1));
    goto label_0x463548;

label_0x4635a4: ;
    r57 = DYMsg(self, @selector(indicatorView));
    goto label_0x463628;

label_0x4635bc: ;
    r58 = DYMsg(v0, @selector(isDragging));
    if (!(r58 & 1)) goto label_0x4635cc;

label_0x4635c4: ;
    return;

label_0x4635cc: ;
    r59 = DYMsg(r57, @selector(indicatorRestingSize));
    r60 = DYMsg(r57, @selector(selectedIndex));
    r61 = DYMsg(r57, @selector(slotCenterXForIndex:), r60);
    r62 = DYMsg(r57, @selector(clampedIndicatorCenterX:outRubberBand:), 0, v3);
    r63 = DYMsg(r57, @selector(indicatorView));
    r64 = DYMsg(r63, @selector(setBounds:), 0);
    r65 = DYMsg(r57, @selector(indicatorView));

label_0x463628: ;
    r66 = DYMsg(v0, @selector(setCenter:), v2);
    return;

label_0x4632f4: ;
    return;
}

// [0x463644..0x463678]
- (void)layoutSubviews {
    DYVal r1, r2;
    r1 = DYMsgSuper(self, class_getSuperclass(objc_getClass("DIInsLiquidGlassTabBarView")), @selector(layoutSubviews));
    r2 = DYMsg(self, @selector(layoutTabBarGeometry));
    return;
}

// [0x463678..0x463684]
- (id)buttonContainerView {
    return self->_buttonContainerView;
}

// [0x463684..0x4636b0]
- (void)setButtonContainerView:(id)buttonContainerView {
    self->_buttonContainerView = buttonContainerView;
    return;
}

// [0x4636b0..0x4636bc]
- (id)shadowView {
    return self->_shadowView;
}

// [0x4636bc..0x4636e8]
- (void)setShadowView:(id)shadowView {
    self->_shadowView = shadowView;
    return;
}

// [0x4636e8..0x4636f4]
- (id)glassView {
    return self->_glassView;
}

// [0x4636f4..0x463720]
- (void)setGlassView:(id)glassView {
    self->_glassView = glassView;
    return;
}

// [0x463720..0x46372c]
- (id)marqueeRim {
    return self->_marqueeRim;
}

// [0x46372c..0x463758]
- (void)setMarqueeRim:(id)marqueeRim {
    self->_marqueeRim = marqueeRim;
    return;
}

// [0x463758..0x463764]
- (id)indicatorView {
    return self->_indicatorView;
}

// [0x463764..0x463790]
- (void)setIndicatorView:(id)indicatorView {
    self->_indicatorView = indicatorView;
    return;
}

// [0x463790..0x46379c]
- (id)tabButtons {
    return self->_tabButtons;
}

// [0x46379c..0x4637c8]
- (void)setTabButtons:(id)tabButtons {
    self->_tabButtons = tabButtons;
    return;
}

// [0x4637c8..0x4637d4]
- (id)panGesture {
    return self->_panGesture;
}

// [0x4637d4..0x463800]
- (void)setPanGesture:(id)panGesture {
    self->_panGesture = panGesture;
    return;
}

// [0x463800..0x46380c]
- (id)holdGesture {
    return self->_holdGesture;
}

// [0x46380c..0x463838]
- (void)setHoldGesture:(id)holdGesture {
    self->_holdGesture = holdGesture;
    return;
}

// [0x463838..0x463844]
- (id)haptic {
    return self->_haptic;
}

// [0x463844..0x463870]
- (void)setHaptic:(id)haptic {
    self->_haptic = haptic;
    return;
}

// [0x463870..0x46387c]
- (id)collapsedPillBtn {
    return self->_collapsedPillBtn;
}

// [0x46387c..0x4638a8]
- (void)setCollapsedPillBtn:(id)collapsedPillBtn {
    self->_collapsedPillBtn = collapsedPillBtn;
    return;
}

// [0x4638a8..0x4638b4]
- (id)collapsedAvatarView {
    return self->_collapsedAvatarView;
}

// [0x4638b4..0x4638e0]
- (void)setCollapsedAvatarView:(id)collapsedAvatarView {
    self->_collapsedAvatarView = collapsedAvatarView;
    return;
}

// [0x4638e0..0x4638ec]
- (id)cachedMyAvatarImage {
    return self->_cachedMyAvatarImage;
}

// [0x4638ec..0x463918]
- (void)setCachedMyAvatarImage:(id)cachedMyAvatarImage {
    self->_cachedMyAvatarImage = cachedMyAvatarImage;
    return;
}

// [0x463918..0x463924]
- (id)fetchedMyAvatarURL {
    return self->_fetchedMyAvatarURL;
}

// [0x463924..0x463930]
- (void)setFetchedMyAvatarURL:(id)fetchedMyAvatarURL {
    self->_fetchedMyAvatarURL = fetchedMyAvatarURL;
    return;
}

// [0x463930..0x46393c]
- (id)idleShrinkTimer {
    return self->_idleShrinkTimer;
}

// [0x46393c..0x463968]
- (void)setIdleShrinkTimer:(id)idleShrinkTimer {
    self->_idleShrinkTimer = idleShrinkTimer;
    return;
}

// [0x463968..0x463974]
- (double)appliedLowSysBlurFraction {
    return self->_appliedLowSysBlurFraction;
}

// [0x463974..0x463980]
- (void)setAppliedLowSysBlurFraction:(double)appliedLowSysBlurFraction {
    self->_appliedLowSysBlurFraction = appliedLowSysBlurFraction;
    return;
}

// [0x463980..0x46398c]
- (BOOL)appliedUsesFauxStyle {
    return self->_appliedUsesFauxStyle;
}

// [0x46398c..0x463998]
- (void)setAppliedUsesFauxStyle:(BOOL)appliedUsesFauxStyle {
    self->_appliedUsesFauxStyle = appliedUsesFauxStyle;
    return;
}

// [0x463998..0x4639a4]
- (BOOL)appliedFauxHighlight {
    return self->_appliedFauxHighlight;
}

// [0x4639a4..0x4639b0]
- (void)setAppliedFauxHighlight:(BOOL)appliedFauxHighlight {
    self->_appliedFauxHighlight = appliedFauxHighlight;
    return;
}

// [0x4639b0..0x4639bc]
- (BOOL)appliedNativeClear {
    return self->_appliedNativeClear;
}

// [0x4639bc..0x4639c8]
- (void)setAppliedNativeClear:(BOOL)appliedNativeClear {
    self->_appliedNativeClear = appliedNativeClear;
    return;
}

// [0x4639c8..0x4639d4]
- (NSInteger)appliedShrinkSec {
    return self->_appliedShrinkSec;
}

// [0x4639d4..0x4639e0]
- (void)setAppliedShrinkSec:(NSInteger)appliedShrinkSec {
    self->_appliedShrinkSec = appliedShrinkSec;
    return;
}

// [0x4639e0..0x4639ec]
- (NSInteger)appliedShrinkPos {
    return self->_appliedShrinkPos;
}

// [0x4639ec..0x4639f8]
- (void)setAppliedShrinkPos:(NSInteger)appliedShrinkPos {
    self->_appliedShrinkPos = appliedShrinkPos;
    return;
}

// [0x4639f8..0x463a04]
- (NSInteger)appliedShrinkMode {
    return self->_appliedShrinkMode;
}

// [0x463a04..0x463a10]
- (void)setAppliedShrinkMode:(NSInteger)appliedShrinkMode {
    self->_appliedShrinkMode = appliedShrinkMode;
    return;
}

// [0x463a10..0x463a1c]
- (double)appliedShrinkSize {
    return self->_appliedShrinkSize;
}

// [0x463a1c..0x463a28]
- (void)setAppliedShrinkSize:(double)appliedShrinkSize {
    self->_appliedShrinkSize = appliedShrinkSize;
    return;
}

// [0x463a28..0x463a34]
- (BOOL)idleCollapsed {
    return self->_idleCollapsed;
}

// [0x463a34..0x463a40]
- (void)setIdleCollapsed:(BOOL)idleCollapsed {
    self->_idleCollapsed = idleCollapsed;
    return;
}

// [0x463a40..0x463a4c]
- (BOOL)isMirrorBar {
    return self->_isMirrorBar;
}

// [0x463a4c..0x463a58]
- (void)setIsMirrorBar:(BOOL)isMirrorBar {
    self->_isMirrorBar = isMirrorBar;
    return;
}

// [0x463a58..0x463a64]
- (NSInteger)selectedIndex {
    return self->_selectedIndex;
}

// [0x463a64..0x463a70]
- (void)setSelectedIndex:(NSInteger)selectedIndex {
    self->_selectedIndex = selectedIndex;
    return;
}

// [0x463a70..0x463a7c]
- (NSInteger)hoverIndex {
    return self->_hoverIndex;
}

// [0x463a7c..0x463a88]
- (void)setHoverIndex:(NSInteger)hoverIndex {
    self->_hoverIndex = hoverIndex;
    return;
}

// [0x463a88..0x463a94]
- (BOOL)isDragging {
    return self->_isDragging;
}

// [0x463a94..0x463aa0]
- (void)setIsDragging:(BOOL)isDragging {
    self->_isDragging = isDragging;
    return;
}

// [0x463aa0..0x463aac]
- (BOOL)darkAppearance {
    return self->_darkAppearance;
}

// [0x463aac..0x463ab8]
- (void)setDarkAppearance:(BOOL)darkAppearance {
    self->_darkAppearance = darkAppearance;
    return;
}

// [0x463ab8..0x463ac4]
- (BOOL)immersiveAppearance {
    return self->_immersiveAppearance;
}

// [0x463ac4..0x463ad0]
- (void)setImmersiveAppearance:(BOOL)immersiveAppearance {
    self->_immersiveAppearance = immersiveAppearance;
    return;
}

// [0x463ad0..0x463adc]
- (BOOL)compact {
    return self->_compact;
}

// [0x463adc..0x463ae8]
- (void)setCompact:(BOOL)compact {
    self->_compact = compact;
    return;
}

// [0x463ae8..0x463af4]
- (double)rubberBandOffset {
    return self->_rubberBandOffset;
}

// [0x463af4..0x463b00]
- (void)setRubberBandOffset:(double)rubberBandOffset {
    self->_rubberBandOffset = rubberBandOffset;
    return;
}

// [0x463b00..0x463b0c]
- (id /* block */)onSelectSlotIndex {
    return self->_onSelectSlotIndex;
}

// [0x463b0c..0x463b18]
- (void)setOnSelectSlotIndex:(id /* block */)onSelectSlotIndex {
    self->_onSelectSlotIndex = onSelectSlotIndex;
    return;
}


@end
