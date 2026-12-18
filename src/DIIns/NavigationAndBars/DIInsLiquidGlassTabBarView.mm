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
    r1 = [arg0[0x20] indicatorView];
    r2 = [(id)r1 setCenter:arg2];
    r3 = [arg0[0x20] indicatorView];
    r4 = [(id)r3 setTransform:&local_0x0];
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
    return [(id)g_data_0x8905d0 setCompact:0 animated:1];
}

// [0x463c2c..0x463c7c]
DYVal hook_or_fn_0x463c2c(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4;
    DYVal local_0x0;
    r1 = [arg0[0x20] indicatorView];
    r2 = [(id)r1 setCenter:arg2];
    r3 = [arg0[0x20] indicatorView];
    r4 = [(id)r3 setTransform:&local_0x0];
    return r3;
}

// [0x463c7c..0x463d00]
DYVal hook_or_fn_0x463c7c(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6;
    DYVal local_0x0;
    r1 = [arg0[0x20] indicatorView];
    r2 = [(id)r1 setBounds:arg2];
    r3 = [arg0[0x20] indicatorView];
    r4 = [(id)r3 setCenter:arg2];
    r5 = [arg0[0x20] indicatorView];
    r6 = [(id)r5 setTransform:&local_0x0];
    return r5;
}

// [0x463d00..0x463d44]
DYVal hook_or_fn_0x463d00(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2;
    DYVal local_0x0;
    r1 = [arg0[0x20] buttonContainerView];
    r2 = [(id)r1 setTransform:&local_0x0];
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
    r3 = [UIView class];
    r4 = DY_SDK_CALL(objc_opt_isKindOfClass, arg0, r3, arg2, arg3);
    if (!(r4 & 1)) goto label_0x463edc;
    r5 = [(id)arg0 subviews];
    r6 = [(id)r5 countByEnumeratingWithState:&local_0x60 objects:(v29 - 0xf0) count:16];
    if (!r6) goto label_0x463ed4;

label_0x463dc8: ;
    if ((*v8) == @selector(iconOnlyMode)) goto label_0x463ddc;
    r7 = DY_SDK_CALL(objc_enumerationMutation, r5);

label_0x463ddc: ;
    r8 = [v8[0] class];
    r9 = DY_SDK_CALL(NSStringFromClass, r8);
    r10 = [(id)r9 isEqualToString:@"AWENormalModeTabBarBadgeContainerView"];
    if (!r10) goto label_0x463ebc;
    r11 = [v8[0] isHidden];
    if ((r11 & 1)) goto label_0x463ebc;
    r12 = [v8[0] alpha];
    if (d0 > d8) goto label_0x463ebc;
    r13 = [v8[0] subviews];
    r14 = [(id)r13 countByEnumeratingWithState:&local_0x20 objects:&local_0xa0 count:16];
    if (!r14) goto label_0x463ea8;

label_0x463e40: ;
    if ((*v8) == (*v8)) goto label_0x463e50;
    r15 = DY_SDK_CALL(objc_enumerationMutation, r13);
    r16 = [(*v8)[0] class];
    r17 = DY_SDK_CALL(NSStringFromClass, r16);
    r18 = [(id)r17 isEqualToString:@"DUXBadge"];
    if (!r18) goto label_0x463e94;
    r19 = [(*v8)[0] isHidden];
    if ((r19 & 1)) goto label_0x463e94;
    r20 = [(*v8)[0] alpha];
    if (d0 > d8) goto label_0x463e94;
    r21 = [(*v8)[0] bounds];
    r22 = DY_SDK_CALL(CGRectIsEmpty, r21, @"DUXBadge");
    if (!(r22 & 1)) goto label_0x463ef8;
    if ((0 + 1) < r14) goto label_0x463e44;
    r23 = [(id)r13 countByEnumeratingWithState:&local_0x20 objects:&local_0xa0 count:16];
    if (r23) goto label_0x463e40;
    if ((0 + 1) < r18) goto label_0x463dd0;
    r24 = [(id)r17 countByEnumeratingWithState:&local_0x60 objects:(v29 - 0xf0) count:16];
    if (r24) goto label_0x463dc8;

label_0x463ed4: ;
    goto label_0x463fb0;

label_0x463edc: ;
    if ((*stack_chk_guard) != v8) goto label_0x463fb8;
    return 0;

label_0x463ef8: ;
    r25 = hook_or_fn_0x463fbc((*v8)[0], @"badgeText");
    r26 = [NSString class];
    r27 = DY_SDK_CALL(objc_opt_isKindOfClass, r25, r26);
    if (!(r27 & 1)) goto label_0x463f38;
    r28 = [(id)r25 length];
    if (!r28) goto label_0x463f38;
    goto label_0x463fa8;

label_0x463f38: ;
    r29 = hook_or_fn_0x463fbc((*v8)[0], @"badgeNumber");
    r30 = [(id)r29 unsignedLongLongValue];
    if (!r30) goto label_0x463f94;
    if (r30 hi 0x63) goto label_0x463fa0;
    r31 = [NSNumber numberWithUnsignedLongLong:r30];
    r32 = [(id)r31 stringValue];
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
    r1 = [(id)arg1 length];
    if (!r1) goto label_0x464000;
    r2 = [(id)arg0 valueForKey:arg1];
    goto label_0x464004;
    r3 = DY_SDK_CALL(objc_begin_catch, r2, arg1, arg1, arg3);
    r4 = DY_SDK_CALL(objc_end_catch, r3, arg1, arg1, arg3);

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
    r1 = [arg0[0x20] layoutTabBarGeometry];
    if (arg0[0x28] != 1) goto label_0x464064;
    goto label_0x4640bc;

label_0x464064: ;
    r2 = [arg0[0x20] compact];
    r3 = [arg0[0x20] compact];
    r4 = DY_SDK_CALL(CGAffineTransformMakeScale, r3);
    r5 = [arg0[0x20] rubberBandOffset];
    r6 = DY_SDK_CALL(CGAffineTransformMakeTranslation, r5);
    r7 = DY_SDK_CALL(CGAffineTransformConcat, &local_0x100, &local_0xd0);

label_0x4640bc: ;
    r8 = [arg0[0x20] buttonContainerView];
    r9 = [(id)r8 setTransform:&local_0x100];
    r10 = [arg0[0x20] tabButtons];
    r11 = [(id)r10 countByEnumeratingWithState:&local_0x90 objects:(v29 - 0xf8) count:16];
    if (!r11) goto label_0x464194;

label_0x464120: ;
    if ((*v8) == (*v8)) goto label_0x464130;
    r12 = DY_SDK_CALL(objc_enumerationMutation, r10);
    r13 = [(*v8)[0] setAlpha:d0];
    if (arg0[0x28] != 1) goto label_0x464154;
    r14 = DY_SDK_CALL(CGAffineTransformMakeScale, r13);
    goto label_0x464158;

label_0x464158: ;
    r15 = [(*v8)[0] setTransform:&local_0x100];
    r16 = [(*v8)[0] setUserInteractionEnabled:&local_0x100];
    if ((0 + 1) < r11) goto label_0x464124;
    r17 = [(id)r10 countByEnumeratingWithState:&local_0x90 objects:(v29 - 0xf8) count:16];
    if (r17) goto label_0x464120;
    r18 = [arg0[0x20] indicatorView];
    r19 = [(id)r18 setAlpha:1];
    if (arg0[0x28] != 1) goto label_0x4641d8;
    r20 = DY_SDK_CALL(CGAffineTransformMakeScale, r18, &local_0x90, (v29 - 0xf8));
    goto label_0x4641dc;

label_0x4641dc: ;
    r21 = [arg0[0x20] indicatorView];
    r22 = [(id)r21 setTransform:&local_0x100];
    r23 = [arg0[0x20] collapsedPillBtn];
    r24 = [(id)r23 setAlpha:0.0];
    if (arg0[0x28] != 1) goto label_0x464240;
    goto label_0x464250;

label_0x464240: ;
    r25 = DY_SDK_CALL(CGAffineTransformMakeScale);

label_0x464250: ;
    r26 = [arg0[0x20] collapsedPillBtn];
    r27 = [(id)r26 setTransform:&local_0x100];
    if ((*stack_chk_guard) != v8) goto label_0x464290;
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
    r1 = [arg0[0x20] idleCollapsed];
    if (!(r1 & 1)) goto label_0x4642b4;
    return r1;

label_0x4642b4: ;
    r2 = [arg0[0x20] collapsedPillBtn];
    r3 = [(id)r2 setHidden:1];
    return r2;
}

// [0x4642d4..0x4642dc]
DYVal hook_or_fn_0x4642d4(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    return [arg0[0x20] layoutTabBarGeometry];
}

// [0x4642dc..0x464340]
DYVal hook_or_fn_0x4642dc(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6;
    if (!*(arg0 + 0x20)) goto label_0x464334;
    r1 = [(id)*(arg0 + 0x20) isMirrorBar];
    if ((r1 & 1)) goto label_0x464334;
    r2 = [(id)*(arg0 + 0x20) isDragging];
    if ((r2 & 1)) goto label_0x464334;
    r3 = [(id)*(arg0 + 0x20) isHidden];
    if ((r3 & 1)) goto label_0x464334;
    r4 = [(id)*(arg0 + 0x20) window];
    if (!r4) goto label_0x464334;
    r5 = hook_or_fn_0x45c628(r4, arg1, arg2, arg3);
    if (!r5) goto label_0x464334;
    r6 = [(id)*(arg0 + 0x20) setIdleCollapsed:1 animated:1];

label_0x464334: ;
    return *(arg0 + 0x20);
}

// [0x464340..0x464378]
DYVal hook_or_fn_0x464340(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1;
    r1 = hook_or_fn_0x464378(*0x8905a0, @"消息", arg2, arg3);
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
    r2 = [(id)r1 length];
    goto label_0x4644f0;

label_0x4643d0: ;
    goto label_0x4644f4;
    r3 = DKPrefBool(@"DYInsTabBarRemoveBadge");
    if ((r3 & 1)) goto label_0x4643e8;
    r4 = DKPrefBool(@"DYInsDYskinDockHideBadges");
    if (!(r4 & 1)) goto label_0x4643f0;

label_0x4643e8: ;
    goto label_0x4644f0;
    r5 = [NSMutableArray arrayWithObject:arg0];
    r6 = [(id)r5 count];
    if (!r6) goto label_0x4644e8;
    r7 = [(id)r5 firstObject];
    r8 = [(id)r5 removeObjectAtIndex:0];
    r9 = [UILabel class];
    r10 = DY_SDK_CALL(objc_opt_isKindOfClass, r7, r9, 0);
    if (!(r10 & 1)) goto label_0x46448c;
    r11 = [(id)r7 isHidden];
    if ((r11 & 1)) goto label_0x46448c;
    r12 = [(id)r7 alpha];
    if (d0 <= 0.05) goto label_0x46448c;
    r13 = [(id)r7 text];
    r14 = [(id)r13 length];
    if (!r14) goto label_0x464488;
    r15 = [(id)r13 length];
    if (r15 hi 4) goto label_0x464488;
    r16 = [(id)r13 isEqualToString:arg1];
    if (!r16) goto label_0x464510;
    r17 = [(id)r7 subviews];
    r18 = [(id)r17 countByEnumeratingWithState:&local_0x0 objects:&local_0x40 count:16];
    if (!r18) goto label_0x4644dc;

label_0x4644b0: ;
    if ((*v8) == g_data_0x5c0000) goto label_0x4644c0;
    r19 = DY_SDK_CALL(objc_enumerationMutation, r17);
    r20 = [(id)r5 addObject:(*v8)[0]];
    if ((0 + 1) < r18) goto label_0x4644b4;
    r21 = [(id)r17 countByEnumeratingWithState:&local_0x0 objects:&local_0x40 count:16];
    if (r21) goto label_0x4644b0;
    goto label_0x464414;

label_0x4644e8: ;
    if ((*stack_chk_guard) != v8) goto label_0x464518;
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
    r1 = [(id)arg1 length];
    if (r1 < 64) goto label_0x464598;
    r2 = [UIImage imageWithData:arg1];
    if (!r2) goto label_0x464594;
    r3 = DY_SDK_CALL(dispatch_async, dispatch_main_q, &local_0x0, arg1, arg3);
    return arg1;

label_0x464594: ;
label_0x464598: ;
    return (DYVal)DYVal();
}

// [0x4645a4..0x4645d4]
DYVal hook_or_fn_0x4645a4(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2;
    if (!*(arg0 + 0x28)) goto label_0x4645c8;
    r1 = [(id)*(arg0 + 0x28) setCachedMyAvatarImage:arg0[0x20]];
    r2 = [(id)*(arg0 + 0x28) refreshCollapsedPillContent];

label_0x4645c8: ;
    return *(arg0 + 0x28);
}

// [0x4645d4..0x4648c4] // Keys: DYInsDYskinGlassMode | Refs: NSUserDefaults, UIBlurEffect, UIColor, UIGlassEffect
DYVal hook_or_fn_0x4645d4(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12, r13, r14, r15, r16;
    DYVal r17, r18, r19, r20, r21, r22, r23, r24, r25, r26;
    DYVal v0, v2, v3, v30, v4, v5, v8, w1, w26;
    r1 = DY_SDK_CALL(NSSelectorFromString, @"effectWithStyle:", arg1, v30, arg3);
    if (!DY_SDK_CALL(NSClassFromString, @"UIGlassEffect")) goto label_0x464890;
    r2 = DY_SDK_CALL(objc_opt_respondsToSelector, DY_SDK_CALL(NSClassFromString, @"UIGlassEffect"), r1, v30, arg3);
    if (!(r2 & 1)) goto label_0x464890;
    r3 = hook_or_fn_0x45c768(r2, r1, v30, arg3);
    if (!w26) goto label_0x464668;
    r4 = NSUserDefaults.standardUserDefaults;
    r5 = [(id)r4 integerForKey:@"DYInsDYskinGlassMode"];
    goto label_0x46466c;

label_0x464668: ;

label_0x46466c: ;
    r6 = objc_msgSend(DY_SDK_CALL(NSClassFromString, @"UIGlassEffect"), r1, v2);
    if (r6) goto label_0x4646a4;
    r7 = objc_msgSend(DY_SDK_CALL(NSClassFromString, @"UIGlassEffect"), r1, 0);
    if (!r7) goto label_0x464890;

label_0x4646a4: ;
    r8 = DY_SDK_CALL(NSSelectorFromString, @"setInteractive:");
    r9 = DY_SDK_CALL(objc_opt_respondsToSelector, r7, r8);
    if (!(r9 & 1)) goto label_0x4646bc;
    r10 = objc_msgSend(r7, r8, 1);

label_0x4646bc: ;
    r11 = DY_SDK_CALL(NSSelectorFromString, @"setTintColor:");
    r12 = DY_SDK_CALL(objc_opt_respondsToSelector, r7, r11);
    if (!(r12 & 1)) goto label_0x4648b4;
    if (!w26) goto label_0x464704;
    if (!(r5 & 1)) goto label_0x464750;
    if (!arg0) goto label_0x4647e4;
    r13 = [UIColor colorWithWhite:v2 alpha:v3];
    goto label_0x464834;

label_0x464704: ;
    if (!r3) goto label_0x464774;
    if (!arg0) goto label_0x464800;
    r14 = [v8[0xbb0] colorWithRed:v2 green:v3 blue:v4 alpha:v5];
    goto label_0x464858;

label_0x464750: ;
    if (!arg0) goto label_0x46481c;
    r15 = [(id)v0 colorWithWhite:v2 alpha:v3];
    goto label_0x464834;

label_0x464774: ;
    if (!arg0) goto label_0x4647b0;
    if (!arg1) goto label_0x4647b0;
    r16 = [v8[0xbb0] colorWithRed:v2 green:v3 blue:v4 alpha:v5];
    goto label_0x464858;

label_0x4647b0: ;
    if (!arg0) goto label_0x464840;
    r17 = [(id)v0 colorWithRed:v2 green:v3 blue:v4 alpha:v5];
    goto label_0x464858;

label_0x4647e4: ;
    r18 = [(id)v0 colorWithWhite:v2 alpha:v3];
    goto label_0x464834;

label_0x464800: ;
    r19 = [(id)v0 colorWithWhite:v2 alpha:v3];
    goto label_0x464858;

label_0x46481c: ;
    r20 = [(id)v0 colorWithWhite:v2 alpha:v3];
    goto label_0x46485c;

label_0x464840: ;
    r21 = [(id)v0 colorWithWhite:v2 alpha:v3];

label_0x464858: ;
    r22 = objc_msgSend(r7, r11, v0);
    goto label_0x4648b4;
    goto label_0x464880;
    goto label_0x464880;
    goto label_0x464880;
    goto label_0x464880;
    goto label_0x464880;

label_0x464880: ;
    if (w1 != 1) goto label_0x4648c0;
    r23 = DY_SDK_CALL(objc_begin_catch);
    r24 = DY_SDK_CALL(objc_end_catch, r23);

label_0x464890: ;
    r25 = [UIBlurEffect effectWithStyle:((arg0 != 0) ? 16 : 11)];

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
    *0x8905c0 = /* weak */ arg0;
    r1 = hook_or_fn_0x45c7b8(arg0, arg0, arg2, arg3);
    if (!r1) goto label_0x464e40;
    r2 = hook_or_fn_0x45c82c(r1, arg0, arg2, arg3);
    if (!r2) goto label_0x464e48;
    r3 = DY_SDK_CALL(dispatch_time, 0, 0xa6e49c00, arg2, arg3);
    return DY_SDK_CALL(dispatch_after, r3, dispatch_main_q, __global_block_0x469ec0, arg3);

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
    *0x8905c0 = /* weak */ arg0;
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
    *0x8905c0 = /* weak */ arg0;
    r2 = hook_or_fn_0x45b3a4(arg0, arg0, arg2, arg3);
    if ((r2 & 1)) goto label_0x464ee4;
    r3 = hook_or_fn_0x45a55c(r2, arg0, arg2, arg3);
    if (!r3) goto label_0x464f14;
    if ((g_data_0x88bf10 & 1)) goto label_0x464f14;
    *(v29 - 0x18) = /* weak */ arg0;
    r4 = DY_SDK_CALL(dispatch_async, dispatch_main_q, &local_0x0, arg2, arg3);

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
    *0x8905c0 = /* weak */ arg0;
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
    r5 = DY_SDK_CALL(dispatch_time, 0, 0x20c85580);
    r6 = DY_SDK_CALL(dispatch_after, r5, dispatch_main_q, &local_0x0);

label_0x464f9c: ;
    r7 = hook_or_fn_0x45a55c();
    if (!r7) goto label_0x464fb0;
    r8 = hook_or_fn_0x4acb8c(*0x890580);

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
    if (!*0x890580) goto label_0x465060;
    r3 = hook_or_fn_0x468874(*0x890580, arg1, arg2, arg3);
    if (!r3) goto label_0x465060;
    r4 = [*0x890580 isHidden];
    if ((r4 & 1)) goto label_0x465030;
    r5 = [*0x890580 alpha];
    if (d0 <= 0.99) goto label_0x465048;
    return DY_SDK_CALL(dispatch_async, dispatch_main_q, __global_block_0x469e5c, arg2, arg3);
    if (!g_data_0x8905d0) goto label_0x465068;
    r6 = [(id)g_data_0x8905d0 isHidden];
    if ((r6 & 1)) goto label_0x465034;

label_0x465060: ;
    return v0;
    return *0x890580;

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
    r1 = hook_or_fn_0x468874(*0x890580, arg1, arg2, arg3);
    if (!r1) goto label_0x4650d0;
    return (g_data_0x890630)(arg0, arg1, 0, 0);

label_0x4650d0: ;
    r2 = (g_data_0x890630)(arg0, arg1, arg2, arg3);
    r3 = hook_or_fn_0x45a55c(r2, arg1, arg2, arg3);
    if (!r3) goto label_0x465104;
    r4 = hook_or_fn_0x4acb8c(*0x890580, arg1, arg2, arg3);
    return *0x890580;

label_0x465104: ;
    return v0;
}

// [0x46510c..0x465188]
DYVal hook_or_fn_0x46510c(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3;
    DYVal v0;
    if (!arg2) goto label_0x465154;
    r1 = hook_or_fn_0x468874(*0x890580, arg1, arg2, arg3);
    if (!r1) goto label_0x465154;
    return (g_data_0x890638)(arg0, arg1, 0, g_data_0x890638);

label_0x465154: ;
    return (g_data_0x890638)(arg0, arg1, arg2);
    r2 = hook_or_fn_0x45a55c(arg0, arg1, arg2);
    if (!r2) goto label_0x465180;
    r3 = hook_or_fn_0x4acb8c(*0x890580, arg1, arg2);
    return *0x890580;

label_0x465180: ;
    return v0;
}

// [0x465188..0x4651f0]
DYVal hook_or_fn_0x465188(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3;
    if (!arg2) goto label_0x4651cc;
    r1 = hook_or_fn_0x469c38(arg3, arg1, arg2, arg3);
    if ((r1 & 1)) goto label_0x4651cc;
    r2 = hook_or_fn_0x468874(*0x890580, arg1, arg2, arg3);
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
    r2 = hook_or_fn_0x468874(*0x890580, arg1, arg2, arg3);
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
    r2 = [(id)arg0 selectedViewController];
    r3 = [UINavigationController class];
    r4 = DY_SDK_CALL(objc_opt_isKindOfClass, r2, r3, arg2, arg3);
    if (!(r4 & 1)) goto label_0x4652c0;
    r5 = [(id)arg0 selectedViewController];
    goto label_0x4652c4;

label_0x4652c0: ;
    if (!arg2) goto label_0x46534c;
    r6 = hook_or_fn_0x45b3a4(r2);
    if (!r6) goto label_0x465384;
    if (!0) goto label_0x465384;
    r7 = [0 viewControllers];
    r8 = [(id)r7 count];
    if (!r8) goto label_0x465380;
    r9 = [0 viewControllers];
    r10 = [(id)r9 count];
    if (r10 hi 2) goto label_0x465384;
    r11 = [0 viewControllers];
    r12 = [(id)r11 firstObject];
    r13 = hook_or_fn_0x46952c(0, r12, 0);
    r14 = hook_or_fn_0x469860(0, r12, 0);
    goto label_0x465384;

label_0x46534c: ;
    r15 = [(id)r11 navigationPopTransitionFlag];
    if (r15) goto label_0x465384;
    if (!g_data_0x88bf17) goto label_0x465384;
    r16 = [0 transitionCoordinator];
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
    r2 = [(id)arg0 selectedViewController];
    r3 = [UINavigationController class];
    r4 = DY_SDK_CALL(objc_opt_isKindOfClass, r2, r3, arg2, arg3);
    if (!(r4 & 1)) goto label_0x4653e8;
    r5 = [(id)arg0 selectedViewController];
    goto label_0x4653ec;

label_0x4653e8: ;
    if (!arg2) goto label_0x465474;
    r6 = hook_or_fn_0x45b3a4(r2);
    if (!r6) goto label_0x4654ac;
    if (!0) goto label_0x4654ac;
    r7 = [0 viewControllers];
    r8 = [(id)r7 count];
    if (!r8) goto label_0x4654a8;
    r9 = [0 viewControllers];
    r10 = [(id)r9 count];
    if (r10 hi 2) goto label_0x4654ac;
    r11 = [0 viewControllers];
    r12 = [(id)r11 firstObject];
    r13 = hook_or_fn_0x46952c(0, r12, 0);
    r14 = hook_or_fn_0x469860(0, r12, 0);
    goto label_0x4654ac;

label_0x465474: ;
    r15 = [(id)r11 navigationTransitionFlag];
    if (r15) goto label_0x4654ac;
    if (!g_data_0x88bf17) goto label_0x4654ac;
    r16 = [0 transitionCoordinator];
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
    r1 = [UINavigationController class];
    r2 = DY_SDK_CALL(objc_opt_isKindOfClass, arg2, r1, arg2, arg3);
    r3 = [(id)arg0 navigationTransitionFlag];
    if ((r3 & 1)) goto label_0x465544;
    r4 = [(id)arg0 navigationPopTransitionFlag];
    if ((r4 & 1)) goto label_0x465544;
    r5 = [((cond != 0) ? arg2 : 0) transitionCoordinator];
    if (r5) goto label_0x465544;
    r6 = hook_or_fn_0x467bdc(((cond != 0) ? arg2 : 0), r1, arg2, arg3);
    if (!arg3) goto label_0x465544;
    r7 = hook_or_fn_0x468874(*0x890580, r1, arg2, arg3);
    if (!r7) goto label_0x465544;
    r8 = hook_or_fn_0x468d68(*0x890580, r1, arg2, arg3);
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
    r2 = [(id)arg0 viewControllers];
    r3 = [(id)r2 count];
    if (r3 != 1) goto label_0x46564c;
    r4 = [(id)arg0 viewControllers];
    r5 = [(id)r4 firstObject];
    if (!r5) goto label_0x46564c;
    r6 = hook_or_fn_0x46952c(arg0, r5, 0, arg3);
    r7 = (g_data_0x890678)(arg0, arg1, arg2, 1);
    if (!g_data_0x8905d8) goto label_0x46563c;
    r8 = [(id)g_data_0x8905d8 superview];
    r9 = [(id)r5 view];
    if (r8 != r9) goto label_0x46563c;
    r10 = [(id)r5 view];
    r11 = [(id)r10 bringSubviewToFront:g_data_0x8905d8];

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
    r2 = [(id)arg0 viewControllers];
    r3 = [(id)r2 count];
    if (r3 != 2) goto label_0x4656e0;
    r4 = [(id)arg0 viewControllers];
    r5 = [(id)r4 firstObject];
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
    r10 = [(id)arg0 transitionCoordinator];
    if (!r10) goto label_0x465754;
    r11 = [(id)r10 animateAlongsideTransition:0 completion:__global_block_0x469c0c];
    goto label_0x465764;
    r12 = DY_SDK_CALL(dispatch_async, dispatch_main_q, __global_block_0x469be0, 0, __global_block_0x469c0c);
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
    r2 = [(id)arg0 viewControllers];
    r3 = [(id)r2 count];
    if (r3 < 2) goto label_0x4657e8;
    r4 = [(id)arg0 viewControllers];
    r5 = [(id)r4 firstObject];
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
    r10 = DY_SDK_CALL(dispatch_async, dispatch_main_q, __global_block_0x469bb4);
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
    r2 = [(id)arg0 viewControllers];
    r3 = [(id)r2 count];
    if (r3 < 2) goto label_0x4658cc;
    r4 = [(id)arg0 viewControllers];
    r5 = [(id)r4 firstObject];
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
    r2 = [(id)arg0 transitionCoordinator];
    if (!r2) goto label_0x465958;

label_0x465950: ;
    return v0;

label_0x465958: ;
    r3 = hook_or_fn_0x4691d8();
    if ((r3 & 1)) goto label_0x4659a8;
    r4 = hook_or_fn_0x467bdc(arg0);
    if (!arg2) goto label_0x4659a8;
    r5 = [(id)arg0 viewControllers];
    r6 = [(id)r5 count];
    if (r6 >= 2) goto label_0x4659b0;
    r7 = hook_or_fn_0x468874(*0x890580);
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
    r2 = [(id)arg0 navigationController];
    r3 = [(id)r2 viewControllers];
    r4 = [(id)r3 count];
    if (r4 hi 1) goto label_0x465a48;
    r5 = [UIGestureRecognizer class];
    r6 = DY_SDK_CALL(objc_opt_isKindOfClass, arg2, r5, arg2, arg3);
    r7 = [(id)arg0 navigationController];
    r8 = hook_or_fn_0x46952c(r7, arg0, ((r4 != 1) ? arg2 : 0), arg3);

label_0x465a48: ;
    return (g_data_0x8906a8)(arg0, arg1, arg2, arg3);
    if (g_data_0x88bf17 != 1) goto label_0x465a7c;
    r9 = [(id)arg0 navigationController];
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
    r2 = [(id)arg0 navigationController];
    r3 = [(id)r2 viewControllers];
    r4 = [(id)r3 count];
    if (r4 hi 1) goto label_0x465b00;
    r5 = [(id)arg0 navigationController];
    r6 = hook_or_fn_0x46952c(r5, arg0, 0, arg3);

label_0x465b00: ;
    return (g_data_0x8906b0)(arg0, arg1, arg2);
    if (g_data_0x88bf17 != 1) goto label_0x465b34;
    r7 = [(id)arg0 navigationController];
    r8 = hook_or_fn_0x469860(r7, arg1, arg2);

label_0x465b34: ;
    return arg2;
}

// [0x465b40..0x465b7c]
DYVal hook_or_fn_0x465b40(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3;
    r1 = (g_data_0x8906b8)(arg0, arg1, arg2, arg3);
    r2 = [(id)arg0 navigationController];
    r3 = hook_or_fn_0x467bdc(r2, arg1, arg2, arg3);
    return r2;
}

// [0x465b7c..0x465bb8]
DYVal hook_or_fn_0x465b7c(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3;
    r1 = (g_data_0x8906c0)(arg0, arg1, arg2, arg3);
    r2 = [(id)arg0 navigationController];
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
    if (arg0 == *0x890580) goto label_0x465cc4;
    if (!*0x890580) goto label_0x465cc4;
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
    if (arg0 == *0x890580) goto label_0x465d6c;
    if (!*0x890580) goto label_0x465d6c;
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
    if (arg0 == *0x890580) goto label_0x465e24;
    if (!*0x890580) goto label_0x465e24;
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
    if (arg0 == *0x890580) goto label_0x465eb8;
    if (!*0x890580) goto label_0x465eb8;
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
    r2 = [(id)arg0 window];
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
    r4 = hook_or_fn_0x4acb8c(*0x890580);
    return *0x890580;

label_0x46604c: ;
    return v0;
}

// [0x466054..0x4660b8]
DYVal hook_or_fn_0x466054(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4;
    r1 = (g_data_0x890760)(arg0, arg1, arg2, arg3);
    if (!g_data_0x8905d0) goto label_0x466094;
    r2 = [(id)g_data_0x8905d0 refreshBadges:g_data_0x8905b0];
    goto label_0x4660ac;

label_0x466094: ;
    r3 = hook_or_fn_0x45a55c();
    if (!r3) goto label_0x4660ac;
    r4 = hook_or_fn_0x4acb8c(*0x890580);

label_0x4660ac: ;
    return r1;
}

// [0x4660b8..0x466110]
DYVal hook_or_fn_0x4660b8(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3;
    DYVal v0;
    r1 = (g_data_0x890768)(arg0, arg1, arg2, arg3);
    if (!g_data_0x8905d0) goto label_0x4660ec;
    return [(id)g_data_0x8905d0 refreshBadges:g_data_0x8905b0];

label_0x4660ec: ;
    r2 = hook_or_fn_0x45a55c();
    if (!r2) goto label_0x466108;
    r3 = hook_or_fn_0x4acb8c(*0x890580);
    return *0x890580;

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
    r3 = hook_or_fn_0x4acb8c(*0x890580);
    return *0x890580;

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
    r2 = [(id)arg2 contentOffset];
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
    r2 = [NSThread isMainThread];
    if (!r2) goto label_0x466354;
    r3 = hook_or_fn_0x45c600(r2, arg1, v30, arg3);
    if (!r3) goto label_0x466354;
    if (!g_data_0x8905d0) goto label_0x466354;
    r4 = [(id)g_data_0x8905d0 window];
    if (!r4) goto label_0x466354;
    r5 = [(id)arg0 window];
    r6 = [(id)g_data_0x8905d0 window];
    if (r5 != r6) goto label_0x46634c;
    r7 = [(id)g_data_0x8905d0 isHidden];
    if (!(r7 & 1)) goto label_0x466368;

label_0x466354: ;

label_0x466358: ;

label_0x46635c: ;
    return arg0;

label_0x466368: ;
    r8 = [(id)g_data_0x8905d0 alpha];
    if (d8 > 0.05) goto label_0x466354;
    r9 = [(id)arg0 isScrollEnabled];
    if (!r9) goto label_0x466354;
    r10 = [(id)arg0 isHidden];
    if ((r10 & 1)) goto label_0x466354;
    r11 = [(id)arg0 alpha];
    if (d0 > 0.05) goto label_0x466354;
    r12 = [UITextView class];
    r13 = DY_SDK_CALL(objc_opt_isKindOfClass, arg0, r12);
    if ((r13 & 1)) goto label_0x466354;
    r14 = [(id)arg0 isPagingEnabled];
    if (!r14) goto label_0x4663dc;
    r15 = [(id)arg0 bounds];
    if (d3 >= 450) goto label_0x466354;
    r16 = [(id)arg0 bounds];
    r17 = DY_SDK_CALL(CGRectGetHeight, r16, r12);
    if (450 > 260) goto label_0x466354;
    r18 = [(id)arg0 bounds];
    r19 = DY_SDK_CALL(CGRectGetWidth, r18, r12);
    if (450 > 220) goto label_0x466354;
    r20 = [(id)arg0 contentSize];
    r21 = [(id)arg0 bounds];
    r22 = DY_SDK_CALL(CGRectGetHeight, r21, r12);
    if (d8 ls (450 + 40)) goto label_0x466354;
    if (!arg0) goto label_0x4664c8;
    r23 = [(id)arg0 class];
    r24 = DY_SDK_CALL(NSStringFromClass, r23, r12);
    r25 = [(id)r24 containsString:@"Comment"];
    if ((r25 & 1)) goto label_0x46634c;
    r26 = [(id)r24 containsString:@"Share"];
    if ((r26 & 1)) goto label_0x46634c;
    r27 = [(id)r24 containsString:@"ActionSheet"];
    if ((r27 & 1)) goto label_0x46634c;
    r28 = [(id)r24 containsString:@"Settings"];
    if ((r28 & 1)) goto label_0x46634c;
    r29 = [(id)r24 containsString:@"DISettings"];
    if ((r29 & 1)) goto label_0x46634c;
    r30 = [(id)arg0 superview];
    if (r30) goto label_0x46645c;
    r31 = [(id)arg0 isDragging];
    if ((r31 & 1)) goto label_0x4664dc;
    r32 = [(id)arg0 isDecelerating];
    if (!r32) goto label_0x46635c;
    r33 = [(id)arg0 adjustedContentInset];
    r34 = [(id)arg0 contentOffset];
    if (40 ls (10 - 0.05)) goto label_0x46659c;
    r35 = DY_SDK_CALL(objc_getAssociatedObject, arg0, 0x88bf1a, @"DISettings");
    r36 = DY_SDK_CALL(objc_getAssociatedObject, arg0, 0x88bf19, @"DISettings");
    if (!r35) goto label_0x4665f8;
    if (!r36) goto label_0x4665f8;
    r37 = [(id)r35 doubleValue];
    r38 = [(id)r36 doubleValue];
    r39 = [NSNumber numberWithDouble:(10 - 0.05)];
    r40 = DY_SDK_CALL(objc_setAssociatedObject, arg0, 0x88bf1a, r39, 1);
    if ((d8 - d10) > 1) goto label_0x466624;
    if ((d8 - d10) > -1) goto label_0x466624;
    goto label_0x46664c;

label_0x46659c: ;
    r41 = [NSNumber numberWithDouble:d0];
    r42 = DY_SDK_CALL(objc_setAssociatedObject, arg0, 0x88bf19, r41, 1);
    r43 = [NSNumber numberWithDouble:d0];
    r44 = DY_SDK_CALL(objc_setAssociatedObject, arg0, 0x88bf1a, r43, 1);
    r45 = hook_or_fn_0x463bd4(0, 0x88bf1a, r43, 1);
    goto label_0x46635c;

label_0x4665f8: ;
    r46 = [NSNumber numberWithDouble:d0];
    r47 = DY_SDK_CALL(objc_setAssociatedObject, arg0, @selector(iconOnlyMode), r46, 1);
    goto label_0x466688;

label_0x466624: ;
    r48 = [NSNumber numberWithDouble:d0];
    r49 = DY_SDK_CALL(objc_setAssociatedObject, arg0, 0x88bf19, r48, 1);

label_0x46664c: ;
    if (d12 > 30) goto label_0x466678;
    if (d12 <= -26) goto label_0x4666a8;
    goto label_0x46667c;

label_0x466678: ;

label_0x46667c: ;
    r50 = hook_or_fn_0x463bd4();

label_0x466688: ;
    r51 = [NSNumber numberWithDouble:d0];
    r52 = DY_SDK_CALL(objc_setAssociatedObject, arg0, 0x88bf19, r51, 1);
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
    r3 = [(id)arg0 isViewLoaded];
    if (!r3) goto label_0x466788;
    r4 = [(id)arg0 view];
    r5 = [(id)r4 window];
    if (!r5) goto label_0x466788;
    r6 = [(id)arg0 navigationController];
    r7 = [(id)r6 viewControllers];
    r8 = [(id)r7 count];
    if (r8 hi 1) goto label_0x466790;
    r9 = [(id)arg1 bounds];
    r10 = DY_SDK_CALL(CGRectGetHeight, r9, arg1, v30, arg3);
    if (d8 > 300) goto label_0x466790;
    r11 = [(id)arg1 contentOffset];
    if (d1 <= -12) goto label_0x4667a0;
    r12 = hook_or_fn_0x463bd4(0, arg1, v30, arg3);
    r13 = hook_or_fn_0x3e642c(0, arg1, v30, arg3);
    goto label_0x466790;

label_0x466788: ;

label_0x46678c: ;
    return arg0;
    r14 = [(id)arg1 contentOffset];
    r15 = DY_SDK_CALL(objc_getAssociatedObject, arg0, 0x88bcd8);
    if (!r15) goto label_0x46682c;
    r16 = [(id)r15 integerValue];
    if (r7 == r16) goto label_0x46686c;
    r17 = [NSNumber numberWithInteger:r7];
    r18 = DY_SDK_CALL(objc_setAssociatedObject, arg0, 0x88bcd8, r17, 1);
    r19 = hook_or_fn_0x45c600(r17, 0x88bcd8, r17, 1);
    if (r7 <= r16) goto label_0x466854;
    if (!r19) goto label_0x46681c;
    r20 = hook_or_fn_0x463bd4(1, 0x88bcd8, r17, 1);

label_0x46681c: ;
    r21 = hook_or_fn_0x4590c8();
    if (!r21) goto label_0x46686c;
    goto label_0x466868;
    r22 = [NSNumber numberWithInteger:r7];
    r23 = DY_SDK_CALL(objc_setAssociatedObject, arg0, 0x88bcd8, r22, 1);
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
    if (!*0x890580) goto label_0x4668b4;
    g_data_0x88bf18 = 1;
    return DY_SDK_CALL(dispatch_async, dispatch_main_q, __global_block_0x4668bc, arg2, arg3);

label_0x4668b4: ;
    return v0;
}

// [0x4668bc..0x4668fc] // GlobalBlock struct @ 0x74e1c0
DYVal __global_block_invoke_0x4668bc(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1;
    DYVal v0;
    g_data_0x88bf18 = 0;
    if (!*0x890580) goto label_0x4668f4;
    r1 = hook_or_fn_0x4668fc(*0x890580, arg1, arg2, arg3);
    return *0x890580;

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
    if (!*0x890580) goto label_0x466968;
    if (*0x890580 == arg0) goto label_0x466968;
    if (!g_data_0x8905d0) goto label_0x466968;
    r1 = hook_or_fn_0x463fbc(*0x890580, @"tabBarButtons", arg2, arg3);
    r2 = hook_or_fn_0x467840(*0x890580, r1, 1, arg3);

label_0x466968: ;
    *0x890580 = /* weak */ arg0;
    r3 = hook_or_fn_0x463fbc(arg0, @"tabBarButtons");
    r4 = hook_or_fn_0x45a55c(r3, @"tabBarButtons");
    r5 = hook_or_fn_0x45b3a4(r4, @"tabBarButtons");
    if (!r4) goto label_0x466ba8;
    if (!g_data_0x8905d0) goto label_0x4669c4;
    r6 = [(id)g_data_0x8905d0 removeFromSuperview];
    g_data_0x8905d0 = 0;

label_0x4669c4: ;
    g_data_0x8905b8 = 0;
    g_data_0x8907c8 = 0;
    r7 = [(id)r3 countByEnumeratingWithState:&local_0x110 objects:&local_0x350 count:16];
    if (!r7) goto label_0x466b20;

label_0x466a04: ;

label_0x466a08: ;
    if ((*v8) == (*v8)) goto label_0x466a18;
    r8 = DY_SDK_CALL(objc_enumerationMutation, r3);

label_0x466a18: ;
    r9 = [UIView class];
    r10 = DY_SDK_CALL(objc_opt_isKindOfClass, v8[0], r9);
    if (!(r10 & 1)) goto label_0x466a88;
    r11 = hook_or_fn_0x01693c(v8[0], r9);
    r12 = hook_or_fn_0x463fbc(v8[0], @"type");
    r13 = [(id)r12 longLongValue];
    if (r13 == 2) goto label_0x466a74;
    r14 = [(id)r11 isEqualToString:@"homepage_publish"];
    if (!(r14 & 1)) goto label_0x466a94;

label_0x466a74: ;
    *0x890588 = /* weak */ v8[0];
    if ((0 + 1) < r7) goto label_0x466a08;
    goto label_0x466b10;

label_0x466a94: ;
    r15 = [(id)r11 isEqualToString:@"homepage_home"];
    if ((r15 & 1)) goto label_0x466a7c;
    r16 = [(id)r11 isEqualToString:@"homepage_familiar"];
    if ((r16 & 1)) goto label_0x466acc;
    r17 = [(id)r11 isEqualToString:@"homepage_mall"];
    if (!(r17 & 1)) goto label_0x466ad8;

label_0x466acc: ;
    goto label_0x466a7c;

label_0x466ad8: ;
    r18 = [(id)r11 isEqualToString:@"homepage_notification"];
    if ((r18 & 1)) goto label_0x466a7c;
    r19 = [(id)r11 isEqualToString:@"homepage_profile"];
    if (r19) goto label_0x466a7c;
    goto label_0x466a80;
    r20 = [(id)r3 countByEnumeratingWithState:&local_0x110 objects:&local_0x350 count:16];
    if (r20) goto label_0x466a04;
    r21 = hook_or_fn_0x467840((*v8), r3, 0, &local_0x350);
    r22 = [(*v8) setUserInteractionEnabled:0];
    r23 = [(id)g_data_0x890578 allObjects];
    r24 = [(id)r23 countByEnumeratingWithState:&local_0xd0 objects:&local_0x2d0 count:16];
    if (!r24) goto label_0x466b9c;

label_0x466b6c: ;
    if ((*v8) == g_data_0x890000) goto label_0x466b7c;
    r25 = DY_SDK_CALL(objc_enumerationMutation, r23);
    r26 = hook_or_fn_0x467b3c((*v8)[0]);
    if ((0 + 1) < r24) goto label_0x466b70;
    r27 = [(id)r23 countByEnumeratingWithState:&local_0xd0 objects:&local_0x2d0 count:16];
    if (r27) goto label_0x466b6c;
    goto label_0x466d50;
    r28 = [(*v8) setUserInteractionEnabled:1];
    if (!((*v8) & 1)) goto label_0x466c78;
    r29 = [(0 + 1)[0x578] allObjects];
    r30 = [(id)r29 countByEnumeratingWithState:&local_0x90 objects:&local_0x250 count:16];
    if (!r30) goto label_0x466c14;

label_0x466be0: ;
    if ((*v8) == (*(*v8))) goto label_0x466bf0;
    r31 = DY_SDK_CALL(objc_enumerationMutation, r29);

label_0x466bf0: ;
    r32 = hook_or_fn_0x467b3c(v8[0]);
    if ((0 + 1) < r30) goto label_0x466be4;
    r33 = [(id)r29 countByEnumeratingWithState:&local_0x90 objects:&local_0x250 count:16];
    if (r33) goto label_0x466be0;
    if (g_data_0x890b58) goto label_0x466c54;
    r34 = [(*v8) bounds];
    r35 = [[DIInsLiquidGlassTabBarView alloc] initWithFrame:CGRectMake(d0, d1, d2, d3)];
    g_data_0x8905d0 = r35;
    r36 = [(id)g_data_0x8905d0 setOnSelectSlotIndex:__global_block_0x4685fc];
    g_data_0x8905b8 = 0;

label_0x466c54: ;
    r37 = [(id)v0 superview];
    if (r37 == (*v8)) goto label_0x466d58;
    r38 = [(*v8) addSubview:g_data_0x890b58];
    goto label_0x466d9c;

label_0x466c78: ;
    if (!g_data_0x890b58) goto label_0x466d4c;
    r39 = hook_or_fn_0x467bdc(0);
    r40 = hook_or_fn_0x467840((*v8), r3, 1);
    r41 = [(id)g_data_0x8905d0 removeFromSuperview];
    g_data_0x8905d0 = 0;
    g_data_0x8905b0 = 0;
    g_data_0x8905b8 = 0;
    g_data_0x8907c8 = 0;
    g_data_0x88bf13 = 0;
    r42 = [(id)g_data_0x890578 allObjects];
    r43 = [(id)r42 countByEnumeratingWithState:&local_0x3d0 objects:(v29 - 0x100) count:16];
    if (!r43) goto label_0x466d40;

label_0x466d04: ;

label_0x466d08: ;
    if ((*v8) == g_data_0x88b000) goto label_0x466d18;
    r44 = DY_SDK_CALL(objc_enumerationMutation, r42);

label_0x466d18: ;
    r45 = hook_or_fn_0x467b3c(v8[0]);
    if ((0 + 1) < r43) goto label_0x466d08;
    r46 = [(id)r42 countByEnumeratingWithState:&local_0x3d0 objects:(v29 - 0x100) count:16];
    if (r46) goto label_0x466d04;

label_0x466d4c: ;

label_0x466d50: ;
    r47 = hook_or_fn_0x4acb8c();
    goto label_0x46781c;

label_0x466d58: ;
    r48 = [(*v8) subviews];
    r49 = [(id)r48 lastObject];
    if (r49 == g_data_0x890b58) goto label_0x466d9c;
    r50 = [(*v8) bringSubviewToFront:g_data_0x890b58];

label_0x466d9c: ;
    r51 = [(id)g_data_0x890b58 frame];
    r52 = [(*v8) bounds];
    r53 = DY_SDK_CALL(CGRectEqualToRect, r52);
    if ((r53 & 1)) goto label_0x466dc0;
    r54 = [(*v8) bounds];
    r55 = [(id)g_data_0x890b58 setFrame:CGRectMake(d0, d1, d2, d3)];
    r56 = [NSMutableDictionary dictionary];
    r57 = hook_or_fn_0x463fbc((*v8), @"tabBarButtons");
    r58 = [(id)r57 countByEnumeratingWithState:&local_0x190 objects:(v29 - 0x100) count:16];
    if (!r58) goto label_0x466ed8;

label_0x466e20: ;

label_0x466e24: ;
    if ((*v8) == @selector(iconOnlyMode)) goto label_0x466e34;
    r59 = DY_SDK_CALL(objc_enumerationMutation, r57);

label_0x466e34: ;
    r60 = [g_data_0x88b000[0xba8] class];
    r61 = DY_SDK_CALL(objc_opt_isKindOfClass, v8[0], r60);
    if (!(r61 & 1)) goto label_0x466ea0;
    r62 = hook_or_fn_0x01693c(v8[0], r60);
    r63 = hook_or_fn_0x463fbc(v8[0], @"type");
    r64 = [(id)r63 longLongValue];
    if (r64 == 2) goto label_0x466e90;
    r65 = [(id)r62 isEqualToString:@"homepage_publish"];
    if (!r65) goto label_0x466eac;

label_0x466e90: ;
    *0x890588 = /* weak */ v8[0];
    if ((0 + 1) < r58) goto label_0x466e24;
    goto label_0x466ec4;
    r66 = [(id)r62 length];
    if (!r66) goto label_0x466e98;
    r67 = [(id)r66 setObject:v8[0] forKeyedSubscript:r62];
    goto label_0x466e98;

label_0x466ec4: ;
    r68 = [(id)r57 countByEnumeratingWithState:&local_0x190 objects:(v29 - 0x100) count:16];
    if (r68) goto label_0x466e20;
    r69 = [@"type" objectForKeyedSubscript:@"homepage_home"];
    r70 = [@"type" objectForKeyedSubscript:@"homepage_familiar"];
    if (!r70) goto label_0x466f18;
    goto label_0x466f34;

label_0x466f18: ;
    r71 = [@"type" objectForKeyedSubscript:@"homepage_mall"];
    r72 = [@"type" objectForKeyedSubscript:@"homepage_notification"];
    r73 = [@"type" objectForKeyedSubscript:@"homepage_profile"];
    if (!r69) goto label_0x466f7c;
    *0x890590 = /* weak */ r69;

label_0x466f7c: ;
    if (!r71) goto label_0x466f8c;
    *0x890598 = /* weak */ r71;

label_0x466f8c: ;
    if (!r72) goto label_0x466fa0;
    *0x8905a0 = /* weak */ r72;

label_0x466fa0: ;
    if (!r73) goto label_0x466fb0;
    *0x8905a8 = /* weak */ r73;

label_0x466fb0: ;
    r74 = hook_or_fn_0x45c7b8();
    r75 = [NSMutableDictionary dictionaryWithCapacity:5];
    r76 = [NSMutableDictionary dictionaryWithCapacity:5];
    if (!r74) goto label_0x4670a8;
    if (!r69) goto label_0x467168;
    r77 = hook_or_fn_0x01662c(r69, 5);
    if ((r77 & 1)) goto label_0x467168;
    r78 = [DIInsTabSlot new];
    r79 = [(id)r78 setKind:0];
    r80 = [(id)r78 setIconTabID:@"homepage_home"];
    r81 = [(id)r78 setA11yLabel:@"Ins 首页"];
    r82 = [(id)r78 setDouyinButton:0];
    r83 = [(id)r75 setObject:r78 forKeyedSubscript:@"home"];
    r84 = [(id)r76 setObject:@"IH|" forKeyedSubscript:@"home"];
    r85 = [DIInsTabSlot new];
    r86 = [(id)r85 setKind:1];
    r87 = [(id)r85 setIconTabID:@"homepage_familiar"];
    r88 = [(id)r85 setA11yLabel:@"首页"];
    r89 = [(id)r85 setDouyinButton:r69];
    r90 = [(id)r75 setObject:r85 forKeyedSubscript:@"friends"];
    r91 = [(id)r76 setObject:@"DH|" forKeyedSubscript:@"friends"];
    goto label_0x467164;

label_0x4670a8: ;
    if (!r69) goto label_0x467104;
    r92 = hook_or_fn_0x01662c(r69);
    if ((r92 & 1)) goto label_0x467104;
    r93 = [DIInsTabSlot new];
    r94 = [(id)r93 setKind:0];
    r95 = [(id)r93 setIconTabID:@"homepage_home"];
    r96 = [(id)r93 setA11yLabel:@"首页"];
    r97 = [(id)r93 setDouyinButton:r69];
    r98 = [(id)r75 setObject:r93 forKeyedSubscript:@"home"];
    r99 = [(id)r76 setObject:@"H|" forKeyedSubscript:@"home"];

label_0x467104: ;
    if (!r71) goto label_0x467168;
    r100 = hook_or_fn_0x01662c(r71);
    if ((r100 & 1)) goto label_0x467168;
    r101 = [DIInsTabSlot new];
    r102 = [(id)r101 setKind:1];
    r103 = [(id)r101 setIconTabID:@"homepage_familiar"];
    r104 = [(id)r101 setA11yLabel:@"Reels"];
    r105 = [(id)r101 setDouyinButton:r71];
    r106 = [(id)r75 setObject:r101 forKeyedSubscript:@"friends"];
    r107 = [(id)r76 setObject:@"R|" forKeyedSubscript:@"friends"];

label_0x467168: ;
    if (!r72) goto label_0x4671c4;
    r108 = hook_or_fn_0x01662c(r72);
    if ((r108 & 1)) goto label_0x4671c4;
    r109 = [DIInsTabSlot new];
    r110 = [(id)r109 setKind:2];
    r111 = [(id)r109 setIconTabID:@"homepage_notification"];
    r112 = [(id)r109 setA11yLabel:@"消息"];
    r113 = [(id)r109 setDouyinButton:r72];
    r114 = [(id)r75 setObject:r109 forKeyedSubscript:@"message"];
    r115 = [(id)r76 setObject:@"M|" forKeyedSubscript:@"message"];

label_0x4671c4: ;
    r116 = [DIInsTabSlot new];
    r117 = [(id)r116 setKind:3];
    r118 = [(id)r116 setIconTabID:@"homepage_mall"];
    r119 = [(id)r116 setA11yLabel:@"搜索"];
    r120 = [(id)r116 setDouyinButton:0];
    r121 = [(id)r75 setObject:r116 forKeyedSubscript:@"search"];
    r122 = [(id)r76 setObject:@"S|" forKeyedSubscript:@"search"];
    if (!r73) goto label_0x467284;
    r123 = hook_or_fn_0x01662c(r73, @"S|", @"search");
    if ((r123 & 1)) goto label_0x467284;
    r124 = [DIInsTabSlot new];
    r125 = [(id)r124 setKind:4];
    r126 = [(id)r124 setIconTabID:@"homepage_profile"];
    r127 = [(id)r124 setA11yLabel:@"我"];
    r128 = [(id)r124 setDouyinButton:r73];
    r129 = [(id)r75 setObject:r124 forKeyedSubscript:@"me"];
    r130 = [(id)r76 setObject:@"P|" forKeyedSubscript:@"me"];

label_0x467284: ;
    r131 = hook_or_fn_0x493138(@"DYInsTabBarOrder", @[@"home", @"friends", @"message", @"search", @"me"]);
    r132 = [NSMutableArray arrayWithCapacity:5];
    r133 = [NSMutableString string];
    r134 = [(id)r131 countByEnumeratingWithState:&local_0x150 objects:&local_0x3d0 count:16];
    if (!r134) goto label_0x467378;

label_0x467300: ;

label_0x467304: ;
    if ((*v8) == @selector(iconOnlyMode)) goto label_0x467314;
    r135 = DY_SDK_CALL(objc_enumerationMutation, r131);

label_0x467314: ;
    r136 = [(id)r75 objectForKeyedSubscript:v8[0]];
    if (!r136) goto label_0x46735c;
    r137 = [(id)r132 addObject:r136];
    r138 = [(id)r76 objectForKeyedSubscript:v8[0]];
    r139 = [(id)r133 appendString:((r138 == 0) ? @"" : r138)];
    if ((0 + 1) < r134) goto label_0x467304;
    r140 = [(id)r131 countByEnumeratingWithState:&local_0x150 objects:&local_0x3d0 count:16];
    if (r140) goto label_0x467300;
    r141 = [(id)r133 copy];
    r142 = [(id)r132 countByEnumeratingWithState:&local_0x50 objects:&local_0x1d0 count:16];
    if (!r142) goto label_0x4674a0;

label_0x4673e0: ;
    if ((*v8) == (*v8)) goto label_0x4673f0;
    r143 = DY_SDK_CALL(objc_enumerationMutation, r132);
    r144 = [(*v8)[0] douyinButton];
    if ((0 + 1) < r142) goto label_0x4673e4;
    r145 = [(id)r132 countByEnumeratingWithState:&local_0x50 objects:&local_0x1d0 count:16];
    if (r145) goto label_0x4673e0;
    if (((r144 == 0) ? 0 : (0 + 1)) < 2) goto label_0x4674a8;
    r146 = [(id)r132 count];
    if (r146 ls 1) goto label_0x4674a8;
    if (g_data_0x88bec7 != 1) goto label_0x4674c0;
    r147 = NSUserDefaults.standardUserDefaults;
    r148 = [(id)r147 objectForKey:@"DYInsCleanHideBottomTabBar"];
    if (!r148) goto label_0x4674c8;
    r149 = NSUserDefaults.standardUserDefaults;
    r150 = [(id)r149 boolForKey:@"DYInsCleanHideBottomTabBar"];
    goto label_0x4674cc;
    r151 = [(id)g_data_0x8905b0 count];
    if (r151 hi 1) goto label_0x467810;
    r152 = [(id)g_data_0x8905d0 setHidden:1];
    goto label_0x467810;

label_0x4674c0: ;
    goto label_0x4674d4;

label_0x4674c8: ;
    if ((g_data_0x88bf17 & 1)) goto label_0x4674ec;
    if ((1 & 1)) goto label_0x4674ec;

label_0x4674ec: ;
    r153 = [(id)g_data_0x8905d0 setHidden:v2];
    g_data_0x8905b0 = r132;
    r154 = [(id)r141 isEqualToString:g_data_0x8905b8];
    if ((r154 & 1)) goto label_0x467538;
    g_data_0x8905b8 = r141;
    r155 = [(id)g_data_0x8905d0 rebuildButtonsForSlots:r132];

label_0x467538: ;
    r156 = hook_or_fn_0x45b3a4();
    if (!r156) goto label_0x46758c;
    if (g_data_0x88bf14) goto label_0x46758c;
    if (((r144 == 0) ? 0 : (0 + 1)) == 2) goto label_0x46758c;
    g_data_0x88bf14 = 1;
    r157 = hook_or_fn_0x467cac(0, 1);
    r158 = DY_SDK_CALL(dispatch_time, 0, 0x1ad27480);
    r159 = DY_SDK_CALL(dispatch_after, r158, dispatch_main_q, __global_block_0x468388);
    goto label_0x467598;

label_0x46758c: ;
    r160 = hook_or_fn_0x45b3a4();
    if ((r160 & 1)) goto label_0x467598;
    *(r158 + 0xf14) = 0;

label_0x467598: ;
    r161 = hook_or_fn_0x467ff0(r3);
    r162 = hook_or_fn_0x468144(r3);
    if (!r162) goto label_0x4675cc;
    r163 = NSUserDefaults.standardUserDefaults;
    r164 = [(id)r163 boolForKey:@"DYInsDYskinMsgEnabled"];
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
    r167 = NSUserDefaults.standardUserDefaults;
    r168 = [(id)r167 boolForKey:@"DYInsDYskinMsgEnabled"];
    if (!r168) goto label_0x46766c;
    r169 = UIScreen.mainScreen;
    r170 = [(id)r169 traitCollection];
    r171 = [(id)r170 userInterfaceStyle];
    if ((r171 - 3) hi -3) goto label_0x467680;

label_0x46766c: ;
    r172 = hook_or_fn_0x457224();
    r173 = hook_or_fn_0x45c78c(r3);
    r174 = hook_or_fn_0x45a7c4(r173);
    r175 = hook_or_fn_0x45c768(r174);
    r176 = [(id)g_data_0x8905d0 appliedUsesFauxStyle];
    if (!r173) goto label_0x4676c0;
    if (!r176) goto label_0x4676c0;
    r177 = [(id)g_data_0x8905d0 appliedFauxHighlight];
    if (!(r173 & 1)) goto label_0x4676f0;
    r178 = [(id)g_data_0x8905d0 appliedLowSysBlurFraction];
    r179 = hook_or_fn_0x45aa1c(r178);
    goto label_0x4676fc;

label_0x4676f0: ;
    r180 = [(id)v0 appliedNativeClear];

label_0x4676fc: ;
    if (((r172 == 0) ? 1 : (1 + 1)) != g_data_0x8907c8) goto label_0x46774c;
    if (!(v8 & 1)) goto label_0x467770;

label_0x46774c: ;
    g_data_0x8907c8 = ((r172 == 0) ? 1 : (1 + 1));
    *(v10 + 0xd48) = r161;
    r181 = [(id)g_data_0x8905d0 applyStyleDark:(((r172 == 0) ? 1 : (1 + 1)) == 2) immersive:r161];

label_0x467770: ;
    r182 = hook_or_fn_0x45c600();
    if (!(r182 & 1)) goto label_0x46778c;
    r183 = [(id)g_data_0x8905d0 setCompact:g_data_0x88bf13 animated:0];
    goto label_0x4677b4;

label_0x46778c: ;
    if (g_data_0x88bf13 != 1) goto label_0x4677b4;
    g_data_0x88bf13 = 0;
    r184 = [(id)g_data_0x8905d0 setCompact:0 animated:1];

label_0x4677b4: ;
    if ((r161 & 1)) goto label_0x4677bc;
    r185 = hook_or_fn_0x3e642c(0);

label_0x4677bc: ;
    r186 = [(id)g_data_0x8905d0 isDragging];
    if ((r186 & 1)) goto label_0x4677f0;
    r187 = hook_or_fn_0x468280(r186);
    r188 = [(id)g_data_0x8905d0 setSelectedIndex:r187 animated:r154];
    r189 = [(id)g_data_0x8905d0 idleCollapsed];
    if (!r189) goto label_0x4677f0;
    r190 = [(id)g_data_0x8905d0 refreshCollapsedPillContent];

label_0x4677f0: ;
    r191 = [(id)g_data_0x8905d0 syncIdleShrinkPreferences];
    r192 = [(id)g_data_0x8905d0 refreshBadges:r132];
    r193 = hook_or_fn_0x467840(0, r3, 0);
    if ((*stack_chk_guard) != v8) goto label_0x46783c;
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
    r1 = [super initWithFrame:CGRectMake(frame, d1, d2, d3)];
    if (!r1) goto label_0x4607e8;
    r2 = [UIColor clearColor];
    r3 = [(id)r1 setBackgroundColor:r2];
    r1->_selectedIndex = 0;
    r1->_hoverIndex = -1;
    r1->_darkAppearance = 1;
    r1->_immersiveAppearance = 1;
    r1->_appliedLowSysBlurFraction = 0xbff0000000000000;
    r4 = hook_or_fn_0x45c78c(r2, @selector(initWithFrame:), r2);
    r1->_appliedUsesFauxStyle = r4;
    r5 = hook_or_fn_0x45a7c4(r4, @selector(initWithFrame:), r2);
    r1->_appliedFauxHighlight = r5;
    r6 = hook_or_fn_0x45c768(r5, @selector(initWithFrame:), r2);
    r1->_appliedNativeClear = r6;
    r1->_appliedShrinkSec = -1;
    r1->_appliedShrinkPos = -1;
    r1->_appliedShrinkMode = -1;
    r7 = [NSMutableArray array];
    r1->_tabButtons = r7;
    r8 = [UISelectionFeedbackGenerator new];
    r1->_haptic = r8;
    r9 = [UIView new];
    r1->_buttonContainerView = r9;
    r10 = [UIColor clearColor];
    r11 = [r1->_buttonContainerView setBackgroundColor:r10];
    r12 = [(id)r1 addSubview:r1->_buttonContainerView];
    r13 = [UIView new];
    r1->_shadowView = r13;
    r14 = [r1->_shadowView setUserInteractionEnabled:0];
    r15 = [UIColor clearColor];
    r16 = [r1->_shadowView setBackgroundColor:r15];
    r17 = [UIColor blackColor];
    r18 = [(id)r17 CGColor];
    r19 = [r1->_shadowView layer];
    r20 = [(id)r19 setShadowColor:r18];
    r21 = [r1->_shadowView layer];
    r22 = [(id)r21 setShadowOpacity:r18];
    r23 = [r1->_shadowView layer];
    r24 = [(id)r23 setShadowRadius:r18];
    r25 = [r1->_shadowView layer];
    r26 = [(id)r25 setShadowOffset:r18];
    r27 = [r1->_buttonContainerView addSubview:r1->_shadowView];
    r28 = hook_or_fn_0x45c78c([UIVisualEffectView alloc], @selector(initWithFrame:), r1->_shadowView);
    if (!(r28 & 1)) goto label_0x46053c;
    goto label_0x460550;
    r29 = hook_or_fn_0x4645d4(1, 1, r1->_shadowView);
    r30 = [[UIVisualEffectView alloc] initWithEffect:r29];
    r1->_glassView = r30;
    if ((r28 & 1)) goto label_0x46056c;
    r31 = [r1->_glassView setClipsToBounds:1];
    r32 = [r1->_glassView layer];
    r33 = [(id)r32 setCornerRadius:30];
    r34 = [r1->_glassView layer];
    r35 = [(id)r34 setCornerCurve:(*kCACornerCurveContinuous)];
    r36 = hook_or_fn_0x45fe18(r1->_glassView, 1, (*kCACornerCurveContinuous));
    r37 = hook_or_fn_0x45c78c(r36, 1, (*kCACornerCurveContinuous));
    if (!r37) goto label_0x4605d8;
    r38 = hook_or_fn_0x45a7c4(r37, 1, (*kCACornerCurveContinuous));
    r39 = hook_or_fn_0x45f3a8(r1->_glassView, 1, 1, 1);
    r40 = [r1->_buttonContainerView addSubview:r1->_glassView];
    r41 = [[DIInsLiquidGlassIndicatorView alloc] initWithFrame:CGRectMake(30, 2, d2, d3)];
    r1->_indicatorView = r41;
    r42 = [r1->_glassView contentView];
    r43 = [(id)r42 addSubview:r1->_indicatorView];
    r44 = [UIButton buttonWithType:0];
    r1->_collapsedPillBtn = r44;
    r45 = [r1->_collapsedPillBtn setAdjustsImageWhenHighlighted:0];
    r46 = [r1->_collapsedPillBtn setAlpha:0.0];
    r47 = [r1->_collapsedPillBtn setHidden:1];
    r48 = [r1->_collapsedPillBtn setUserInteractionEnabled:0];
    r49 = [r1->_collapsedPillBtn addTarget:r1 action:@selector(handleCollapsedPillTap:) forControlEvents:64];
    r50 = [r1->_glassView contentView];
    r51 = [(id)r50 addSubview:r1->_collapsedPillBtn];
    r52 = [[UIImageView alloc] initWithFrame:CGRectMake(0.0, 2, d2, d3)];
    r1->_collapsedAvatarView = r52;
    r53 = [r1->_collapsedAvatarView setContentMode:2];
    r54 = [r1->_collapsedAvatarView setClipsToBounds:1];
    r55 = [r1->_collapsedAvatarView setUserInteractionEnabled:0];
    r56 = [r1->_collapsedAvatarView setHidden:1];
    r57 = [r1->_collapsedAvatarView layer];
    r58 = [(id)r57 setCornerRadius:19];
    r59 = [r1->_collapsedAvatarView layer];
    r60 = [(id)r59 setBorderWidth:1];
    r61 = [UIColor colorWithWhite:1 alpha:@selector(handleCollapsedPillTap:)];
    r62 = [(id)r61 CGColor];
    r63 = [r1->_collapsedAvatarView layer];
    r64 = [(id)r63 setBorderColor:r62];
    r65 = [r1->_collapsedPillBtn addSubview:r1->_collapsedAvatarView];
    r66 = [[UIPanGestureRecognizer alloc] initWithTarget:r1 action:@selector(handleBarPan:)];
    r1->_panGesture = r66;
    r67 = [r1->_panGesture setDelegate:r1];
    r68 = [r1->_panGesture setMaximumNumberOfTouches:1];
    r69 = [r1->_panGesture setCancelsTouchesInView:1];
    r70 = [r1->_buttonContainerView addGestureRecognizer:r1->_panGesture];
    r71 = [[UILongPressGestureRecognizer alloc] initWithTarget:r1 action:@selector(handleBarHold:)];
    r1->_holdGesture = r71;
    r72 = [r1->_holdGesture setDelegate:r1];
    r73 = [r1->_holdGesture setMinimumPressDuration:r1];
    r74 = [r1->_holdGesture setAllowableMovement:r1];
    r75 = [r1->_buttonContainerView addGestureRecognizer:r1->_holdGesture];
    r76 = NSNotificationCenter.defaultCenter;
    r77 = [(id)r76 addObserver:r1 selector:@selector(handleJokerProfileDidChange:) name:@"DYInsJokerProfileDidChangeNotification" object:0];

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
    r1 = [self setCachedMyAvatarImage:0];
    r2 = [self setFetchedMyAvatarURL:0];
    [self refreshCollapsedPillContent];
    return;
}

// [0x460820..0x4608a8]
- (void)dealloc {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8;
    r1 = NSNotificationCenter.defaultCenter;
    r2 = [(id)r1 removeObserver:self];
    r3 = [self idleShrinkTimer];
    r4 = [(id)r3 invalidate];
    r5 = [self setIdleShrinkTimer:0];
    r6 = [self glassView];
    r7 = hook_or_fn_0x45f328(r6, 0);
    r8 = [super dealloc];
    return;
}

// [0x4608a8..0x460930]
- (void)didMoveToWindow {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10;
    r1 = [super didMoveToWindow];
    r2 = [self window];
    if (!r2) goto label_0x46090c;
    r3 = hook_or_fn_0x45c78c(r2, @selector(didMoveToWindow));
    if (!r3) goto label_0x4608f8;
    r4 = [self darkAppearance];
    r5 = [self applyLowSysBlurIntensityDark:r4];
    r6 = [self isMirrorBar];
    if ((r6 & 1)) goto label_0x460928;
    r7 = [self resetIdleShrinkTimer];
    goto label_0x460928;

label_0x46090c: ;
    r8 = [self idleShrinkTimer];
    r9 = [(id)r8 invalidate];
    r10 = [self setIdleShrinkTimer:0];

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
    r4 = [self setAppliedLowSysBlurFraction:applyLowSysBlurIntensityDark];
    r5 = [self setAppliedUsesFauxStyle:1];
    r6 = [self setAppliedFauxHighlight:r3];
    r7 = [self idleCollapsed];
    if (!r7) goto label_0x46098c;
    r8 = hook_or_fn_0x45c6f4(r7, r3);

label_0x46098c: ;
    r9 = [self glassView];
    r10 = hook_or_fn_0x45f3a8(r9, applyLowSysBlurIntensityDark, 1, 1);
    return;

label_0x4609c4: ;
    return;
}

// [0x4609cc..0x460a74]
- (id)hitTest:(CGPoint)hitTest withEvent:(id)withEvent {
    DYVal r1, r2, r3, r4, r5;
    r1 = [self buttonContainerView];
    r2 = [(id)r1 convertPoint:self fromView:withEvent];
    r3 = [self buttonContainerView];
    r4 = [(id)r3 pointInside:hitTest withEvent:withEvent];
    if (!r4) goto label_0x460a50;
    r5 = [super hitTest:hitTest withEvent:withEvent];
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
    r1 = [self idleCollapsed];
    if (!(r1 & 1)) goto label_0x460a9c;
    goto label_0x460b04;

label_0x460a9c: ;
    r2 = [0 panGesture];
    if (gestureRecognizerShouldBegin == r2) goto label_0x460ac0;
    goto label_0x460b04;

label_0x460ac0: ;
    r3 = [1 panGesture];
    r4 = [1 glassView];
    r5 = [(id)r3 velocityInView:r4];
    return (d0 > (d1 * 0.75));

label_0x460b04: ;
    return (BOOL)DYVal();
}

// [0x460b14..0x460bcc]
- (BOOL)gestureRecognizer:(id)gestureRecognizer shouldRecognizeSimultaneouslyWithGestureRecognizer:(id)shouldRecognizeSimultaneouslyWithGestureRecognizer {
    DYVal r1, r2, r3, r4;
    r1 = [self panGesture];
    if (gestureRecognizer != r1) goto label_0x460b60;
    r2 = [self holdGesture];
    if (shouldRecognizeSimultaneouslyWithGestureRecognizer == r2) goto label_0x460bac;

label_0x460b60: ;
    r3 = [self holdGesture];
    if (gestureRecognizer == r3) goto label_0x460b80;
    goto label_0x460b9c;

label_0x460b80: ;
    r4 = [0 panGesture];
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
    r1 = [self tabButtons];
    r2 = [(id)r1 countByEnumeratingWithState:&local_0x0 objects:&local_0x40 count:16];
    if (!r2) goto label_0x460c30;

label_0x460c04: ;
    if ((*v8) == (*(*stack_chk_guard))) goto label_0x460c14;
    r3 = DY_SDK_CALL(objc_enumerationMutation, r1);
    r4 = [(*v8)[0] removeFromSuperview];
    if ((0 + 1) < r2) goto label_0x460c08;
    r5 = [(id)r1 countByEnumeratingWithState:&local_0x0 objects:&local_0x40 count:16];
    if (r5) goto label_0x460c04;
    r6 = [self tabButtons];
    r7 = [(id)r6 removeAllObjects];
    r8 = rebuildButtonsForSlots.count;
    if (0 >= r8) goto label_0x460d44;
    r9 = [rebuildButtonsForSlots objectAtIndexedSubscript:0];
    r10 = [DIInsIGTabButton buttonWithType:0];
    r11 = [(id)r10 setTag:0];
    r12 = [(id)r9 a11yLabel];
    r13 = [(id)r10 setAccessibilityLabel:r12];
    r14 = [(id)r10 addTarget:self action:@selector(handleButtonTap:) forControlEvents:64];
    r15 = [self idleCollapsed];
    if (!r15) goto label_0x460cd0;
    r16 = [(id)r10 setAlpha:0.0];
    r17 = [(id)r10 setUserInteractionEnabled:0];

label_0x460cd0: ;
    r18 = [self glassView];
    r19 = [(id)r18 contentView];
    r20 = [self collapsedPillBtn];
    r21 = [(id)r19 insertSubview:r10 belowSubview:r20];
    r22 = [self tabButtons];
    r23 = [(id)r22 addObject:r10];
    goto label_0x460c5c;
    r24 = [self selectedIndex];
    r25 = [self updateButtonIconsForIndex:r24];
    r26 = [self refreshCollapsedPillContent];
    r27 = [self setNeedsLayout];
    r28 = [self layoutIfNeeded];
    if ((*stack_chk_guard) != v8) goto label_0x460d74;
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
    r1 = [self setOverrideUserInterfaceStyle:((applyStyleDark == 0) ? 1 : (1 + 1))];
    r2 = [self glassView];
    r3 = [(id)r2 setOverrideUserInterfaceStyle:((applyStyleDark == 0) ? 1 : (1 + 1))];
    r4 = hook_or_fn_0x45c78c(r2, ((applyStyleDark == 0) ? 1 : (1 + 1)), immersive);
    r5 = [self setAppliedUsesFauxStyle:r4];
    r6 = hook_or_fn_0x45a7c4(r5, r4, immersive);
    r7 = [self setAppliedFauxHighlight:r6];
    r8 = hook_or_fn_0x45c768(r7, r6, immersive);
    r9 = [self setAppliedNativeClear:r8];
    if (!(r4 & 1)) goto label_0x460e14;
    r10 = [self applyLowSysBlurIntensityDark:applyStyleDark];
    goto label_0x460e8c;

label_0x460e14: ;
    r11 = [(id)v0 glassView];
    r12 = hook_or_fn_0x45f328(r11);
    r13 = [UIColor clearColor];
    r14 = [self glassView];
    r15 = [(id)r14 setBackgroundColor:r13];
    r16 = hook_or_fn_0x4645d4(applyStyleDark, immersive, r13);
    r17 = [self glassView];
    r18 = [(id)r17 setEffect:r16];

label_0x460e8c: ;
    r19 = [self indicatorView];
    r20 = [(id)r19 applyAppearanceDark:applyStyleDark];
    r21 = [self isDragging];
    if (!r21) goto label_0x460ec0;
    r22 = [self hoverIndex];
    if (((r22 >> 63) & 1)) goto label_0x460ec0;
    r23 = [self hoverIndex];
    goto label_0x460ec4;
    r24 = [self selectedIndex];
    r25 = [self updateButtonIconsForIndex:r24];
    r26 = [self refreshCollapsedPillContent];
    [self syncMarqueeRim];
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
    r1 = NSUserDefaults.standardUserDefaults;
    r2 = [(id)r1 boolForKey:@"DYInsDYskinDockGlow"];
    if (!(r2 & 1)) goto label_0x461108;
    r3 = [self glassView];
    r4 = [(id)r3 frame];
    r5 = DY_SDK_CALL(CGRectGetWidth, r3, v30, @"DYInsDYskinDockGlow");
    if (d0 > 8) goto label_0x461164;
    r6 = DY_SDK_CALL(CGRectGetHeight, r5, v30, @"DYInsDYskinDockGlow");
    if (d0 > 8) goto label_0x461164;
    r7 = [self marqueeRim];
    if (r7) goto label_0x461000;
    r8 = DY_SDK_CALL(CGRectGetHeight, [TKKSOrbitalRimGlowView alloc], v30, @"DYInsDYskinDockGlow");
    r9 = [[TKKSOrbitalRimGlowView alloc] initWithCornerRadius:@"DYInsDYskinDockGlow"];
    r10 = [self setMarqueeRim:r9];
    r11 = [self marqueeRim];
    r12 = [(id)r11 setUserInteractionEnabled:0];
    r13 = [self marqueeRim];
    r14 = [(id)r13 setAccessibilityElementsHidden:1];
    r15 = [self buttonContainerView];
    r16 = [self marqueeRim];
    r17 = [(id)r15 addSubview:r16];

label_0x461000: ;
    r18 = [self marqueeRim];
    r19 = [(id)r18 superview];
    r20 = [self buttonContainerView];
    if (r19 == r20) goto label_0x461070;
    r21 = [self buttonContainerView];
    r22 = [self marqueeRim];
    r23 = [(id)r21 addSubview:r22];

label_0x461070: ;
    r24 = [self marqueeRim];
    r25 = [(id)r24 frame];
    r26 = DY_SDK_CALL(CGRectEqualToRect, r25);
    if ((r26 & 1)) goto label_0x4610ac;
    r27 = [self marqueeRim];
    r28 = [(id)r27 setFrame:CGRectMake(d0, d1, d2, d3)];

label_0x4610ac: ;
    r29 = [self glassView];
    r30 = [(id)r29 layer];
    r31 = [(id)r30 cornerRadius];
    if (d12 <= 1) goto label_0x46116c;
    r32 = [self glassView];
    r33 = [(id)r32 layer];
    r34 = [(id)r33 cornerRadius];
    goto label_0x461174;

label_0x461108: ;
    r35 = [(id)v0 marqueeRim];
    if (!r35) goto label_0x461164;
    r36 = [self marqueeRim];
    r37 = [self darkAppearance];
    r38 = [(id)r36 syncWithEnabled:0 speed:v3 lightBackdrop:v4];
    r39 = [self marqueeRim];
    r40 = [(id)r39 setHidden:1];
    goto label_0x461218;

label_0x461164: ;
    return;
    r41 = DY_SDK_CALL(CGRectGetHeight);

label_0x461174: ;
    r42 = [self marqueeRim];
    r43 = [(id)r42 setCornerRadius:d0];
    if (d12 <= 1) goto label_0x46119c;
    r44 = [self marqueeRim];
    r45 = [(id)r44 setHidden:0];
    r46 = [self buttonContainerView];
    r47 = [self marqueeRim];
    r48 = [(id)r46 bringSubviewToFront:r47];
    r49 = [self marqueeRim];
    r50 = [self darkAppearance];
    r51 = [(id)r49 syncWithEnabled:1 speed:v3 lightBackdrop:v4];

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
    r1 = [DAIJokerProfile activeTargetAvatarURLString];
    r2 = [(id)r1 length];
    if (!r2) goto label_0x46126c;
    goto label_0x461524;

label_0x46126c: ;
    r3 = DY_SDK_CALL(NSSelectorFromString, @"sharedService");
    if (!DY_SDK_CALL(NSClassFromString, @"AWEUserService")) goto label_0x46151c;
    r4 = DY_SDK_CALL(objc_opt_respondsToSelector, DY_SDK_CALL(NSClassFromString, @"AWEUserService"), r3);
    if (!(r4 & 1)) goto label_0x46151c;
    r5 = objc_msgSend(DY_SDK_CALL(NSClassFromString, @"AWEUserService"), r3, v2);
    r6 = DY_SDK_CALL(NSSelectorFromString, @"currentLoginUser", r3);
    if (!r5) goto label_0x4612e8;
    r7 = DY_SDK_CALL(objc_opt_respondsToSelector, r5, r6);
    if (!(r7 & 1)) goto label_0x4612e8;
    r8 = objc_msgSend(r5, r6, v2);
    if (!r8) goto label_0x4612e8;
    goto label_0x461338;

label_0x4612e8: ;
    r9 = hook_or_fn_0x463fbc(r5, @"serviceImp");
    if (!r9) goto label_0x461328;
    r10 = DY_SDK_CALL(objc_opt_respondsToSelector, r9, r6);
    if (!(r10 & 1)) goto label_0x461328;
    r11 = objc_msgSend(r9, r6, v2);
    goto label_0x46132c;

label_0x461328: ;
    if (!0) goto label_0x46151c;

label_0x461338: ;
    r12 = [@[@"avatarMedium", @"avatarThumb", @"avatarLarger"] countByEnumeratingWithState:&local_0xf0 objects:(v29 - 0xe8) count:16];
    if (!r12) goto label_0x461518;

label_0x461374: ;

label_0x461378: ;
    if ((*v8) == (*r12)) goto label_0x461398;
    r13 = DY_SDK_CALL(objc_enumerationMutation, @[@"avatarMedium", @"avatarThumb", @"avatarLarger"]);

label_0x461398: ;
    r14 = hook_or_fn_0x463fbc(0, v8[v10]);
    if (!r14) goto label_0x4614f0;
    r15 = [@[@"originURLList", @"URLList", @"urlList"] countByEnumeratingWithState:&local_0xb0 objects:&local_0x1b8 count:16];
    if (!r15) goto label_0x4614ec;

label_0x4613e8: ;

label_0x4613ec: ;
    if ((*v8) == (*&local_0xb0)) goto label_0x461404;
    r16 = DY_SDK_CALL(objc_enumerationMutation, @[@"originURLList", @"URLList", @"urlList"]);

label_0x461404: ;
    r17 = hook_or_fn_0x463fbc(r14, v8[0]);
    r18 = [NSArray class];
    r19 = DY_SDK_CALL(objc_opt_isKindOfClass, r17, r18);
    if (!(r19 & 1)) goto label_0x4614ac;
    r20 = [(id)r17 countByEnumeratingWithState:&local_0x70 objects:&local_0x138 count:16];
    if (!r20) goto label_0x4614a4;

label_0x461454: ;
    if ((*v8) == @selector(iconOnlyMode)) goto label_0x461464;
    r21 = DY_SDK_CALL(objc_enumerationMutation, r17);

label_0x461464: ;
    r22 = [NSString class];
    r23 = DY_SDK_CALL(objc_opt_isKindOfClass, v8[0], r22);
    if (!(r23 & 1)) goto label_0x46148c;
    r24 = [v8[0] hasPrefix:@"http"];
    if (r24) goto label_0x4614b4;
    if ((0 + 1) < r20) goto label_0x461458;
    r25 = [(id)r17 countByEnumeratingWithState:&local_0x70 objects:&local_0x138 count:16];
    if (r25) goto label_0x461454;

label_0x4614a4: ;
    goto label_0x4614c0;
    goto label_0x4614cc;
    if (!0) goto label_0x461650;
    if ((0 + 1) < r15) goto label_0x4613ec;
    r26 = [@[@"originURLList", @"URLList", @"urlList"] countByEnumeratingWithState:&local_0xb0 objects:&local_0x1b8 count:16];
    if (r26) goto label_0x4613e8;

label_0x4614f0: ;
    if ((v10 + 1) < v8) goto label_0x461378;
    r27 = [@[@"avatarMedium", @"avatarThumb", @"avatarLarger"] countByEnumeratingWithState:&local_0xf0 objects:(v29 - 0xe8) count:16];
    if (r27) goto label_0x461374;

label_0x46151c: ;

label_0x461520: ;
    r28 = [0 length];
    if (!r28) goto label_0x461638;
    r29 = [self cachedMyAvatarImage];
    if (!r29) goto label_0x46156c;
    r30 = [self fetchedMyAvatarURL];
    r31 = [(id)r30 isEqualToString:0];
    if ((r31 & 1)) goto label_0x461638;

label_0x46156c: ;
    r32 = [self fetchedMyAvatarURL];
    r33 = [(id)r32 isEqualToString:0];
    if ((r33 & 1)) goto label_0x461638;
    r34 = [self setFetchedMyAvatarURL:0];
    r35 = [NSURL URLWithString:0];
    if (!r35) goto label_0x461634;
    *(v29 - 0xe8) = /* weak */ self;
    r36 = [NSURLSession sharedSession];
    r37 = [(id)r36 dataTaskWithURL:r35 completionHandler:&local_0x48];
    r38 = [(id)r37 resume];
    if ((*stack_chk_guard) != &hook_or_fn_0x46451c) goto label_0x46165c;
    return;
    goto label_0x461520;

label_0x46165c: ;
    goto label_0x461670;
    goto label_0x46168c;
    goto label_0x461670;
    if (w1 != 1) goto label_0x46169c;
    r39 = DY_SDK_CALL(objc_begin_catch, v0);
    r40 = DY_SDK_CALL(objc_end_catch, r39);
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
    r2 = [self setAppliedShrinkMode:r1];
    r3 = [self darkAppearance];
    if (!(r3 & 1)) goto label_0x4616e8;
    r4 = [UIColor whiteColor];
    goto label_0x461710;

label_0x4616e8: ;
    r5 = [(id)v0 colorWithRed:v2 green:v3 blue:v4 alpha:v5];

label_0x461710: ;
    if (r1 != 1) goto label_0x4617a4;
    r6 = [self fetchMyAvatarIfNeeded];
    r7 = [self cachedMyAvatarImage];
    if (!r7) goto label_0x4617a4;
    r8 = [self collapsedPillBtn];
    r9 = [(id)r8 setImage:0 forState:0];
    r10 = [self cachedMyAvatarImage];
    r11 = [self collapsedAvatarView];
    r12 = [(id)r11 setImage:r10];
    r13 = [self darkAppearance];
    if (!r13) goto label_0x46184c;
    goto label_0x461858;

label_0x4617a4: ;
    r14 = [self collapsedAvatarView];
    r15 = [(id)r14 setHidden:1];
    if (r11 hi 6) goto label_0x4618c0;
    ((0x4617e4 + (0x5c23df[r11] << 2)))(r14, 1);
    return;
    r16 = [self selectedIndex];
    if (((r16 >> 63) & 1)) goto label_0x4618c0;
    r17 = [self selectedIndex];
    r18 = [(id)g_data_0x8905b0 count];
    if (r17 >= r18) goto label_0x4618ec;
    r19 = [self selectedIndex];
    r20 = [(id)g_data_0x8905b0 objectAtIndexedSubscript:r19];
    r21 = [(id)r20 iconTabID];
    goto label_0x4618ec;

label_0x46184c: ;

label_0x461858: ;
    r22 = [(id)v0 colorWithWhite:v2 alpha:v3];
    r23 = [(id)r22 CGColor];
    r24 = [self collapsedAvatarView];
    r25 = [(id)r24 layer];
    r26 = [(id)r25 setBorderColor:r23];
    r27 = [self collapsedAvatarView];
    r28 = [(id)r27 setHidden:0];
    r29 = [self updateCollapsedPillBadge];
    goto label_0x46194c;

label_0x4618c0: ;
    goto label_0x4618ec;
    goto label_0x4618ec;
    goto label_0x4618ec;

label_0x4618ec: ;
    r30 = hook_or_fn_0x45c6f4();
    r31 = hook_or_fn_0x41ab98(@"homepage_notification", 1, v0);
    r32 = [self collapsedPillBtn];
    r33 = [(id)r32 setImage:r31 forState:0];
    r34 = [self updateCollapsedPillBadge];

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
    r1 = [self collapsedPillBtn];
    if (!r1) goto label_0x461c54;
    r2 = [self collapsedPillBtn];
    r3 = [(id)r2 setClipsToBounds:0];
    r4 = [self collapsedPillBtn];
    r5 = [(id)r4 viewWithTag:0x18454];
    if (r5) goto label_0x461a7c;
    r6 = [[UILabel alloc] init];
    r7 = [(id)r6 setTag:0x18454];
    r8 = [UIColor colorWithRed:0x18454 green:v3 blue:v4 alpha:v5];
    r9 = [(id)r6 setBackgroundColor:r8];
    r10 = [UIColor whiteColor];
    r11 = [(id)r6 setTextColor:r10];
    r12 = [UIFont systemFontOfSize:r10 weight:v3];
    r13 = [(id)r6 setFont:r12];
    r14 = [(id)r6 setTextAlignment:1];
    r15 = [(id)r6 setClipsToBounds:1];
    r16 = [(id)r6 setUserInteractionEnabled:0];
    r17 = [self collapsedPillBtn];
    r18 = [(id)r17 addSubview:r6];
    r19 = NSUserDefaults.standardUserDefaults;
    r20 = [(id)r19 boolForKey:@"DYInsDYskinDockHideBadges"];
    if (!(r20 & 1)) goto label_0x461aa8;
    r21 = [(id)r6 setHidden:1];
    goto label_0x461c4c;
    r22 = [self idleCollapsed];
    if (!r22) goto label_0x461ae0;
    if (!*0x8905a0) goto label_0x461ae8;
    r23 = hook_or_fn_0x463d44(*0x8905a0, v30, 1);
    goto label_0x461af0;

label_0x461ae0: ;
    goto label_0x461b10;

label_0x461ae8: ;
    r24 = [0 length];
    if (r24) goto label_0x461b10;
    r25 = hook_or_fn_0x464340(r24);
    r26 = [self idleCollapsed];
    if (!r26) goto label_0x461aa0;
    if (!r25) goto label_0x461aa0;
    r27 = [self collapsedPillBtn];
    r28 = [(id)r27 bounds];
    r29 = DY_SDK_CALL(CGRectGetWidth, r28);
    if (d8 <= 20) goto label_0x461b48;
    r30 = hook_or_fn_0x45c6f4(r27);
    r31 = [(id)r6 setHidden:0];
    r32 = [(id)r25 length];
    if (!r32) goto label_0x461b64;
    r33 = [(id)r25 isEqualToString:@"•"];
    if (!(r33 & 1)) goto label_0x461ba4;

label_0x461b64: ;
    r34 = [(id)r6 setText:@""];
    r35 = [(id)r6 layer];
    r36 = [(id)r35 setCornerRadius:5];
    goto label_0x461c2c;
    r37 = [(id)r6 setText:r25];
    r38 = [(id)r6 font];
    r39 = [NSDictionary dictionaryWithObjects:&local_0x10 forKeys:&local_0x8 count:1];
    r40 = [(id)r25 sizeWithAttributes:r39];
    r41 = [(id)r6 layer];
    r42 = [(id)r41 setCornerRadius:9];

label_0x461c2c: ;
    r43 = [(id)v0 setFrame:CGRectMake(d0, d1, d2, d3)];
    r44 = [self collapsedPillBtn];
    r45 = [(id)r44 bringSubviewToFront:r6];
    if ((*stack_chk_guard) != (*stack_chk_guard)) goto label_0x461c64;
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
    r1 = [self idleShrinkTimer];
    r2 = [(id)r1 invalidate];
    r3 = [self setIdleShrinkTimer:0];
    r4 = [self isMirrorBar];
    if ((r4 & 1)) goto label_0x461d20;
    r5 = [self isDragging];
    if ((r5 & 1)) goto label_0x461d20;
    r6 = [self idleCollapsed];
    if ((r6 & 1)) goto label_0x461d20;
    r7 = hook_or_fn_0x45c628(r6, v30, 0);
    if (!r7) goto label_0x461d20;
    r8 = [self window];
    if (!r8) goto label_0x461d20;
    *&local_0x28 = /* weak */ self;
    r9 = [NSTimer scheduledTimerWithTimeInterval:0 repeats:&local_0x0 block:v4];
    r10 = [self setIdleShrinkTimer:r9];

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
    r1 = [self isMirrorBar];
    if (!(r1 & 1)) goto label_0x461d68;

label_0x461d54: ;
    return;

label_0x461d68: ;
    r2 = hook_or_fn_0x45c628();
    r3 = hook_or_fn_0x45c678(r2);
    r4 = hook_or_fn_0x45c6b4(r3);
    r5 = hook_or_fn_0x45c6f4(r4);
    r6 = [self appliedShrinkSec];
    r7 = [self setAppliedShrinkSec:r2];
    if (!r2) goto label_0x461e3c;
    r8 = [self idleCollapsed];
    if (!r8) goto label_0x461e78;
    r9 = [self appliedShrinkPos];
    r10 = [self appliedShrinkMode];
    r11 = [self appliedShrinkSize];
    if (r10 <= r4) goto label_0x461dd8;
    r12 = [self refreshCollapsedPillContent];

label_0x461dd8: ;
    if (r9 <= r3) goto label_0x461d54;
    r13 = [self setAppliedShrinkPos:r3];
    r14 = [self setAppliedShrinkSize:r3];
    r15 = [UIView animateWithDuration:6 delay:&local_0x8 usingSpringWithDamping:0 initialSpringVelocity:v5 options:v6 animations:v7 completion:0x5c0000];
    goto label_0x461d54;

label_0x461e3c: ;
    r16 = [(id)v0 idleShrinkTimer];
    r17 = [(id)r16 invalidate];
    r18 = [self setIdleShrinkTimer:0];
    r19 = [self idleCollapsed];
    if (!r19) goto label_0x461d54;
    [self setIdleCollapsed:0 animated:1];
    return;

label_0x461e78: ;
    if (r10 != r9) goto label_0x461ea8;
    r20 = [self idleShrinkTimer];
    if (!r20) goto label_0x461ea8;
    return;

label_0x461ea8: ;
    r21 = [self window];
    if (!r21) goto label_0x461d54;
    [self resetIdleShrinkTimer];
    return;
}

// [0x461edc..0x461f4c]
- (void)handleCollapsedPillTap:(id)handleCollapsedPillTap {
    DYVal r1, r2, r3, r4, r5, r6, r7;
    r1 = [self idleCollapsed];
    if (!r1) goto label_0x461f44;
    r2 = hook_or_fn_0x45c5d0(r1, handleCollapsedPillTap);
    if (!r2) goto label_0x461f2c;
    r3 = [self haptic];
    r4 = [(id)r3 prepare];
    r5 = [self haptic];
    r6 = [(id)r5 selectionChanged];
    r7 = [self setIdleCollapsed:0 animated:1];
    [self resetIdleShrinkTimer];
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
    r2 = [self setAppliedShrinkPos:r1];
    r3 = hook_or_fn_0x45c6f4(r2, r1, animated);
    r4 = [self setAppliedShrinkSize:r1];
    r5 = [self idleShrinkTimer];
    r6 = [(id)r5 invalidate];
    r7 = [self setIdleShrinkTimer:0];
    if (!idleCollapsed) goto label_0x462048;
    r8 = [self refreshCollapsedPillContent];
    r9 = [self collapsedPillBtn];
    r10 = [(id)r9 setHidden:0];
    r11 = [self collapsedPillBtn];
    r12 = [(id)r11 setUserInteractionEnabled:1];
    if (!animated) goto label_0x46205c;
    r13 = [self collapsedPillBtn];
    r14 = [(id)r13 setAlpha:0.0];
    r15 = DY_SDK_CALL(CGAffineTransformMakeScale, r13, 1, animated);
    r16 = [self collapsedPillBtn];
    r17 = [(id)r16 setTransform:&local_0x60];
    goto label_0x462058;

label_0x462048: ;
    r18 = [(id)v0 collapsedPillBtn];
    r19 = [(id)r18 setUserInteractionEnabled:0];
    if (!animated) goto label_0x462100;
    r20 = [UIView animateWithDuration:6 delay:&local_0x30 usingSpringWithDamping:&local_0x8 initialSpringVelocity:v5 options:v6 animations:v7 completion:&hook_or_fn_0x464294];
    goto label_0x462120;
    (&local_0x30[0x10])(&local_0x30, 6, &local_0x30);
    return;
    r21 = [self collapsedPillBtn];
    r22 = [(id)r21 setHidden:6];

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
    r1 = [self darkAppearance];
    if (!(r1 & 1)) goto label_0x462188;
    r2 = [UIColor whiteColor];
    goto label_0x4621a4;

label_0x462188: ;
    r3 = [(id)v0 colorWithRed:v2 green:v3 blue:v4 alpha:v5];
    r4 = [self darkAppearance];
    if (!(r4 & 1)) goto label_0x4621d4;
    r5 = [UIColor colorWithWhite:v2 alpha:v3];
    goto label_0x4621f4;

label_0x4621d4: ;
    r6 = [(id)v0 colorWithRed:v2 green:v3 blue:v4 alpha:v5];

label_0x4621f4: ;
    r7 = NSUserDefaults.standardUserDefaults;
    r8 = [(id)r7 boolForKey:@"DYInsDockCustomIconsEnabled"];
    r9 = [self tabButtons];
    r10 = [(id)r9 count];
    r11 = [(id)g_data_0x8905b0 count];

label_0x462250: ;
    if (((r10 < r11) ? r10 : r11) == 0) goto label_0x462464;
    r12 = [(id)g_data_0x8905b0 objectAtIndexedSubscript:0];
    r13 = [self tabButtons];
    r14 = [(id)r13 objectAtIndexedSubscript:0];
    if (!r8) goto label_0x462340;
    r15 = [(id)r12 kind];
    if (r15 == 3) goto label_0x4622c8;
    r16 = [(id)r12 iconTabID];
    r17 = [(id)r16 isEqualToString:@"homepage_mall"];
    if (!(r17 & 1)) goto label_0x4623b8;

label_0x4622c8: ;

label_0x4622d0: ;
    r18 = hook_or_fn_0x492c50();
    if (!r18) goto label_0x46233c;
    r19 = DY_SDK_CALL(UIGraphicsBeginImageContextWithOptions, 0);
    r20 = [(id)r18 drawInRect:0 blendMode:v3 alpha:v4];
    r21 = DY_SDK_CALL(UIGraphicsGetImageFromCurrentImageContext, r20, 0);
    r22 = [(id)r21 imageWithRenderingMode:1];
    r23 = DY_SDK_CALL(UIGraphicsEndImageContext, r21, 1);
    if (!r22) goto label_0x462340;
    goto label_0x46237c;

label_0x46233c: ;

label_0x462340: ;
    r24 = [(id)r12 iconTabID];
    r25 = hook_or_fn_0x41ab98(r24, (updateButtonIconsForIndex == 0), ((updateButtonIconsForIndex == 0) ? v8 : v9));
    r26 = [(id)r14 imageForState:0];
    if (r26 == r25) goto label_0x4623a0;
    r27 = [(id)r14 setImage:r25 forState:0];
    goto label_0x462250;

label_0x4623b8: ;
    r28 = [(id)r12 iconTabID];
    r29 = [(id)r28 isEqualToString:@"homepage_home"];
    if ((r29 & 1)) goto label_0x4622d0;
    r30 = [(id)r12 iconTabID];
    r31 = [(id)r30 isEqualToString:@"homepage_familiar"];
    if ((r31 & 1)) goto label_0x4622d0;
    r32 = [(id)r12 iconTabID];
    r33 = [(id)r32 isEqualToString:@"homepage_notification"];
    if ((r33 & 1)) goto label_0x4622d0;
    r34 = [(id)r12 iconTabID];
    r35 = [(id)r34 isEqualToString:@"homepage_profile"];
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
    r1 = NSUserDefaults.standardUserDefaults;
    r2 = [(id)r1 boolForKey:@"DYInsDYskinDockHideBadges"];
    r3 = [self tabButtons];
    r4 = [(id)r3 count];
    r5 = refreshBadges.count;

label_0x4624d0: ;
    if (((r4 < r5) ? r4 : r5) == 0) goto label_0x462590;
    if (!(r2 & 1)) goto label_0x4624e4;
    goto label_0x462554;
    r6 = [refreshBadges objectAtIndexedSubscript:0];
    r7 = [(id)r6 douyinButton];
    if (!r7) goto label_0x462548;
    r8 = [refreshBadges objectAtIndexedSubscript:0];
    r9 = [(id)r8 douyinButton];
    r10 = hook_or_fn_0x463d44(r9, 0);
    goto label_0x46254c;

label_0x462548: ;

label_0x462554: ;
    r11 = [self tabButtons];
    r12 = [(id)r11 objectAtIndexedSubscript:0];
    r13 = [(id)r12 updateBadge:0];
    goto label_0x4624d0;

label_0x462590: ;
    r14 = [self updateCollapsedPillBadge];
    return;

label_0x4624e4: ;
label_0x46254c: ;
    return;
}

// [0x4625a4..0x462650]
- (double)slotCenterXForIndex:(NSInteger)slotCenterXForIndex {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8;
    double d0 = 0.0;
    r1 = [self tabButtons];
    r2 = [(id)r1 count];
    if (r2 <= 0) goto label_0x462628;
    r3 = [self glassView];
    r4 = [(id)r3 bounds];
    r5 = DY_SDK_CALL(CGRectGetWidth, r4, slotCenterXForIndex);
    goto label_0x462648;

label_0x462628: ;
    r6 = [(id)r3 glassView];
    r7 = [(id)r6 bounds];
    r8 = DY_SDK_CALL(CGRectGetMidX, r7);

label_0x462648: ;
    return d0;
}

// [0x462650..0x4626e0]
- (NSInteger)slotIndexAtX:(double)slotIndexAtX {
    DYVal r1, r2, r3, r4, r5;
    DYVal cond, v0;
    r1 = [self tabButtons];
    r2 = [(id)r1 count];
    if (cond < 0) goto label_0x4626d4;
    r3 = [self glassView];
    r4 = [(id)r3 bounds];
    r5 = DY_SDK_CALL(CGRectGetWidth, r4, slotIndexAtX);
    goto label_0x4626d8;

label_0x4626d4: ;

label_0x4626d8: ;
    return v0;
}

// [0x4626e0..0x462774]
- (CGSize)indicatorRestingSize {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8;
    double d1 = 0.0, d8 = 0.0;
    r1 = [self tabButtons];
    r2 = [(id)r1 count];
    r3 = [self glassView];
    r4 = [(id)r3 bounds];
    r5 = DY_SDK_CALL(CGRectGetWidth, r4);
    r6 = [self glassView];
    r7 = [(id)r6 bounds];
    r8 = DY_SDK_CALL(CGRectGetHeight, r7);
    return CGSizeMake((((d8 + -20) / d1) + 20), 20);
}

// [0x462774..0x46286c]
- (double)clampedIndicatorCenterX:(double)clampedIndicatorCenterX outRubberBand:(double *)outRubberBand {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8;
    DYVal v30;
    double d0 = 0.0, d11 = 0.0, d8 = 0.0, d9 = 0.0;
    r1 = [self indicatorRestingSize];
    r2 = [self glassView];
    r3 = [(id)r2 bounds];
    r4 = DY_SDK_CALL(CGRectGetWidth, r3, v30, clampedIndicatorCenterX, outRubberBand);
    if ((clampedIndicatorCenterX * 0.5) <= 0.5) goto label_0x4627f4;
    if (!clampedIndicatorCenterX) goto label_0x4627d4;
    *clampedIndicatorCenterX = 0;

label_0x4627d4: ;
    r5 = [self glassView];
    r6 = [(id)r5 bounds];
    r7 = DY_SDK_CALL(CGRectGetMidX, r6);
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
    r8 = DY_SDK_CALL(exp);
    *r5 = (1 - (d0 / -70));

label_0x462860: ;
    return d0;
}

// [0x46286c..0x4629bc]
- (void)applyContainerTransformAnimated:(BOOL)applyContainerTransformAnimated {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12;
    DYVal local_0x60, local_0x8, local_0x90;
    DYVal v5, v6, v7;
    r1 = [self idleCollapsed];
    if ((r1 & 1)) goto label_0x4629a8;
    r2 = [self compact];
    r3 = DY_SDK_CALL(CGAffineTransformMakeScale, r2, applyContainerTransformAnimated);
    r4 = [self rubberBandOffset];
    r5 = DY_SDK_CALL(CGAffineTransformMakeTranslation, r4, applyContainerTransformAnimated);
    r6 = DY_SDK_CALL(CGAffineTransformConcat, &local_0x90, &local_0x60, applyContainerTransformAnimated);
    r7 = [self buttonContainerView];
    if (!r7) goto label_0x4628f4;
    r8 = [(id)r7 transform];
    goto label_0x462900;

label_0x4628f4: ;

label_0x462900: ;
    r9 = DY_SDK_CALL(CGAffineTransformEqualToTransform, &local_0x90, &local_0x60);
    if ((r9 & 1)) goto label_0x4629a8;
    if (!applyContainerTransformAnimated) goto label_0x46297c;
    r10 = [UIView animateWithDuration:6 delay:&local_0x8 usingSpringWithDamping:0 initialSpringVelocity:v5 options:v6 animations:v7 completion:0x5c0000];
    goto label_0x4629a8;

label_0x46297c: ;
    r11 = [self buttonContainerView];
    r12 = [(id)r11 setTransform:&local_0x90];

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
    [(id)v0 applyContainerTransformAnimated:v3];
    return;
}

// [0x4629e0..0x462bdc]
- (void)setSelectedIndex:(NSInteger)selectedIndex animated:(BOOL)animated {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12, r13, r14, r15, r16;
    DYVal r17, r18, r19, r20, r21, r22;
    DYVal local_0x60, local_0x8;
    DYVal cond, v2, v5, v6, v7;
    r1 = [self tabButtons];
    r2 = [(id)r1 count];
    if (cond < 0) goto label_0x462bc4;
    self->_selectedIndex = selectedIndex;
    r3 = [self isDragging];
    if ((r3 & 1)) goto label_0x462bc4;
    r4 = [self updateButtonIconsForIndex:selectedIndex];
    r5 = [self indicatorRestingSize];
    r6 = [self slotCenterXForIndex:selectedIndex];
    r7 = [self clampedIndicatorCenterX:0 outRubberBand:animated];
    r8 = [self glassView];
    r9 = [(id)r8 bounds];
    r10 = DY_SDK_CALL(CGRectGetMidY, r9, 0, animated);
    r11 = [self indicatorView];
    r12 = [(id)r11 center];
    if (!animated) goto label_0x462b04;
    if (self->_selectedIndex > selectedIndex) goto label_0x462b6c;
    r13 = [self indicatorView];
    if (!r13) goto label_0x462ae8;
    r14 = [(id)r13 transform];
    goto label_0x462af4;

label_0x462ae8: ;

label_0x462af4: ;
    r15 = DY_SDK_CALL(CGAffineTransformIsIdentity, &local_0x60);
    if (!(r15 & 1)) goto label_0x462b6c;

label_0x462b04: ;
    r16 = [self indicatorView];
    r17 = [(id)r16 setBounds:v2];
    r18 = [self indicatorView];
    r19 = [(id)r18 setCenter:v2];
    r20 = [self indicatorView];
    r21 = [(id)r20 setTransform:&local_0x60];
    goto label_0x462bc4;
    r22 = [UIView animateWithDuration:6 delay:&local_0x8 usingSpringWithDamping:0 initialSpringVelocity:v5 options:v6 animations:v7 completion:0x5c0000];

label_0x462bc4: ;
    return;

label_0x462b6c: ;
    return;
}

// [0x462bdc..0x462cd4]
- (void)handleButtonTap:(id)handleButtonTap {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12, r13, r14, r15, r16;
    r1 = [self isDragging];
    if ((r1 & 1)) goto label_0x462cc8;
    r2 = DY_SDK_CALL(CACurrentMediaTime, r1, handleButtonTap);
    if ((handleButtonTap - 0) > 0.08) goto label_0x462cc8;
    g_data_0x88bcd0 = handleButtonTap;
    r3 = [handleButtonTap tag];
    r4 = [self selectedIndex];
    if (r3 == r4) goto label_0x462c6c;
    r5 = hook_or_fn_0x45c5d0(r4, handleButtonTap);
    if (!r5) goto label_0x462c6c;
    r6 = [self haptic];
    r7 = [(id)r6 prepare];
    r8 = [self haptic];
    r9 = [(id)r8 selectionChanged];

label_0x462c6c: ;
    r10 = [self compact];
    if (!r10) goto label_0x462c7c;
    r11 = hook_or_fn_0x463bd4(0);
    r12 = [self setSelectedIndex:r3 animated:1];
    r13 = [self refreshCollapsedPillContent];
    r14 = [self resetIdleShrinkTimer];
    r15 = [self onSelectSlotIndex];
    if (!r15) goto label_0x462cc8;
    r16 = [self onSelectSlotIndex];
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
    r1 = [self isDragging];
    if ((r1 & 1)) goto label_0x462dec;
    r2 = [self setIsDragging:1];
    r3 = [self slotIndexAtX:1];
    r4 = [self setHoverIndex:r3];
    r5 = hook_or_fn_0x45c5d0(r4, r3);
    if (!r5) goto label_0x462d2c;
    r6 = [self haptic];
    r7 = [(id)r6 prepare];

label_0x462d2c: ;
    r8 = [self indicatorView];
    r9 = [(id)r8 setDragging:1 animated:1];
    r10 = [self compact];
    if (!r10) goto label_0x462d58;
    r11 = hook_or_fn_0x463bd4(0, 1, 1);

label_0x462d58: ;
    r12 = [self clampedIndicatorCenterX:(v29 - 0x28) outRubberBand:v3];
    r13 = [self glassView];
    r14 = [(id)r13 bounds];
    r15 = DY_SDK_CALL(CGRectGetMidY, r14, (v29 - 0x28));
    r16 = [self setRubberBandOffset:(v29 - 0x28)];
    r17 = [self hoverIndex];
    r18 = [self updateButtonIconsForIndex:r17];
    r19 = [UIView animateWithDuration:6 delay:&local_0x0 usingSpringWithDamping:0 initialSpringVelocity:v5 options:v6 animations:v7 completion:0x5c0000];
    r20 = [self applyContainerTransformAnimated:1];

label_0x462dec: ;
    return;
}

// [0x462dfc..0x462f64]
- (void)updateInteractiveDragAtX:(double)updateInteractiveDragAtX velocityX:(double)velocityX {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12, r13, r14, r15;
    DYVal local_0x0;
    DYVal v29, v5, v6;
    r1 = [self clampedIndicatorCenterX:(v29 - 0x48) outRubberBand:velocityX];
    r2 = [self glassView];
    r3 = [(id)r2 bounds];
    r4 = DY_SDK_CALL(CGRectGetMidY, r3, (v29 - 0x48), velocityX);
    r5 = DY_SDK_CALL(CGAffineTransformMakeScale, r2, (v29 - 0x48), velocityX);
    r6 = [UIView animateWithDuration:0x20006 delay:&local_0x0 options:0 animations:v5 completion:v6];
    r7 = [self setRubberBandOffset:0x20006];
    r8 = [self applyContainerTransformAnimated:0];
    r9 = [self slotIndexAtX:0];
    r10 = [self hoverIndex];
    if (r9 == r10) goto label_0x462f4c;
    r11 = [self setHoverIndex:r9];
    r12 = hook_or_fn_0x45c5d0(r11, r9, &local_0x0);
    if (!r12) goto label_0x462f44;
    r13 = [self haptic];
    r14 = [(id)r13 selectionChanged];
    r15 = [self updateButtonIconsForIndex:r9];

label_0x462f4c: ;
    return;

label_0x462f44: ;
    return;
}

// [0x462f64..0x463038]
- (void)endInteractiveDragAndCommit:(BOOL)endInteractiveDragAndCommit {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12, r13, r14, r15;
    r1 = [self isDragging];
    if (!r1) goto label_0x463030;
    if (!endInteractiveDragAndCommit) goto label_0x462f94;
    r2 = [self hoverIndex];
    if (((r2 >> 63) & 1)) goto label_0x462f94;
    r3 = [self hoverIndex];
    goto label_0x462f98;
    r4 = [self selectedIndex];
    r5 = [self setIsDragging:0];
    r6 = [self setHoverIndex:-1];
    r7 = [self setRubberBandOffset:-1];
    r8 = [self applyContainerTransformAnimated:1];
    r9 = [self indicatorView];
    r10 = [(id)r9 setDragging:0 animated:1];
    r11 = [self setSelectedIndex:r4 animated:1];
    r12 = [self refreshCollapsedPillContent];
    r13 = [self resetIdleShrinkTimer];
    if (!endInteractiveDragAndCommit) goto label_0x463030;
    r14 = [self onSelectSlotIndex];
    if (!r14) goto label_0x463030;
    r15 = [self onSelectSlotIndex];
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
    r1 = [self glassView];
    r2 = [handleBarPan locationInView:r1];
    r3 = [self glassView];
    r4 = [handleBarPan velocityInView:r3];
    r5 = [handleBarPan state];
    if (r5 != 1) goto label_0x4630a0;
    r6 = [self beginInteractiveDragAtX:r3];
    goto label_0x4630c4;
    r7 = [handleBarPan state];
    if (r7 != 2) goto label_0x4630b8;
    r8 = [self updateInteractiveDragAtX:r3 velocityX:v3];
    goto label_0x4630c4;
    r9 = [handleBarPan state];
    r10 = [self endInteractiveDragAndCommit:(r9 == 3)];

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
    r1 = [self glassView];
    r2 = [handleBarHold locationInView:r1];
    r3 = [handleBarHold state];
    if (r3 != 1) goto label_0x463124;
    r4 = [self beginInteractiveDragAtX:r1];

label_0x463118: ;
    return;
    r5 = [handleBarHold state];
    r6 = [self panGesture];
    r7 = [(id)r6 state];
    if (r5 != 2) goto label_0x463160;
    if (r7 == 2) goto label_0x463118;
    r8 = [self updateInteractiveDragAtX:v2 velocityX:v3];
    goto label_0x463118;

label_0x463160: ;
    if (r7 == 2) goto label_0x463118;
    r9 = [handleBarHold state];
    r10 = [self endInteractiveDragAndCommit:(r9 == 3)];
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
    r1 = [self bounds];
    r2 = DY_SDK_CALL(CGRectGetWidth, r1, v30);
    r3 = [self bounds];
    r4 = DY_SDK_CALL(CGRectGetHeight, r3, v30);
    if (d9 > 80) goto label_0x4635c4;
    r5 = hook_or_fn_0x45c6f4(r4, v30);
    r6 = [self setAppliedShrinkSize:v2];
    r7 = [self idleCollapsed];
    r8 = [self idleCollapsed];
    r9 = [self idleCollapsed];
    if (!r9) goto label_0x46324c;
    r10 = hook_or_fn_0x45c678(r9, v30);
    r11 = [self setAppliedShrinkPos:r10];

label_0x46324c: ;
    r12 = [self buttonContainerView];
    r13 = [(id)r12 bounds];
    r14 = DY_SDK_CALL(CGRectEqualToRect, r13);
    if ((r14 & 1)) goto label_0x46329c;
    r15 = [self buttonContainerView];
    r16 = [(id)r15 setBounds:v2];

label_0x46329c: ;
    r17 = [self buttonContainerView];
    r18 = [(id)r17 center];
    if (d0 > 0.25) goto label_0x4632f4;
    r19 = [self buttonContainerView];
    r20 = [(id)r19 center];
    if (d15 > 0.25) goto label_0x4632f8;
    goto label_0x463318;

label_0x4632f8: ;
    r21 = [self buttonContainerView];
    r22 = [(id)r21 setCenter:v2];

label_0x463318: ;
    r23 = [self shadowView];
    r24 = [(id)r23 setFrame:CGRectMake(0.0, 0.0, d2, d3)];
    r25 = [UIBezierPath bezierPathWithRoundedRect:v2 cornerRadius:v3];
    r26 = [(id)r25 CGPath];
    r27 = [self shadowView];
    r28 = [(id)r27 layer];
    r29 = [(id)r28 setShadowPath:r26];
    r30 = [self glassView];
    r31 = [(id)r30 setFrame:CGRectMake(0.0, 0.0, d2, d3)];
    r32 = [self glassView];
    r33 = [(id)r32 layer];
    r34 = [(id)r33 setCornerRadius:0.0];
    r35 = [self glassView];
    r36 = hook_or_fn_0x45c78c(r35, r26);
    r37 = hook_or_fn_0x45f5ac(r35, r36, r26);
    r38 = [self syncMarqueeRim];
    r39 = [self collapsedPillBtn];
    r40 = [(id)r39 setFrame:CGRectMake(0.0, 0.0, d2, d3)];
    r41 = [self collapsedAvatarView];
    r42 = [(id)r41 setFrame:CGRectMake((d11 - d10), 0.0, d2, d3)];
    r43 = [self collapsedAvatarView];
    r44 = [(id)r43 layer];
    r45 = [(id)r44 setCornerRadius:(d11 - d10)];
    r46 = [self tabButtons];
    r47 = [(id)r46 count];
    if (r47 < 1) goto label_0x4635c4;
    r48 = [self idleCollapsed];
    if (!r48) goto label_0x463524;

label_0x4634d0: ;
    if (r47 == 0) goto label_0x4635a4;
    r49 = [self tabButtons];
    r50 = [(id)r49 objectAtIndexedSubscript:0];
    r51 = [(id)r50 setBounds:0];
    r52 = [(id)r50 setCenter:0];
    goto label_0x4634d0;

label_0x463524: ;

label_0x463548: ;
    if (r47 == (0 + 1)) goto label_0x4635bc;
    r53 = [self tabButtons];
    r54 = [(id)r53 objectAtIndexedSubscript:(0 + 1)];
    r55 = [(id)r54 setBounds:(0 + 1)];
    r56 = [(id)r54 setCenter:(0 + 1)];
    goto label_0x463548;

label_0x4635a4: ;
    r57 = [self indicatorView];
    goto label_0x463628;

label_0x4635bc: ;
    r58 = [(id)v0 isDragging];
    if (!(r58 & 1)) goto label_0x4635cc;

label_0x4635c4: ;
    return;

label_0x4635cc: ;
    r59 = [(id)r57 indicatorRestingSize];
    r60 = [(id)r57 selectedIndex];
    r61 = [(id)r57 slotCenterXForIndex:r60];
    r62 = [(id)r57 clampedIndicatorCenterX:0 outRubberBand:v3];
    r63 = [(id)r57 indicatorView];
    r64 = [(id)r63 setBounds:0];
    r65 = [(id)r57 indicatorView];

label_0x463628: ;
    r66 = [(id)v0 setCenter:v2];
    return;

label_0x4632f4: ;
    return;
}

// [0x463644..0x463678]
- (void)layoutSubviews {
    DYVal r1, r2;
    r1 = [super layoutSubviews];
    r2 = [self layoutTabBarGeometry];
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

// [0x463b18..0x463b78]
- (void).cxx_destruct {
    // Compiler-synthesized ARC ivar destructor (.cxx_destruct)
    return;
}

@end
