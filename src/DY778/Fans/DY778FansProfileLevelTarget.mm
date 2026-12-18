// ============================================================================
//  DY778FansProfileLevelTarget.mm
//  Subsystem : DY778 / Fans
//  Hierarchy : DY778FansProfileLevelTarget : NSObject
//  Layout    : Binary Class @ 0x884238 | Instance Size: 40 bytes
//  Members   : 4 ivars, 4 properties, 9 methods, 11 helper/hook funcs
//  Class Refs: AVPlayer, DY778FansLevelLabel, NSArray, NSCharacterSet, NSDate, NSDictionary, NSMapTable, NSMutableArray (+8 more)
// ============================================================================

#import "DYinsHeaders.h"
#import "HostAppHeaders.h"

#pragma mark - Associated Static Helpers, Block Callbacks & Hook Replacements

// [0x23242c..0x232628] // Refs: NSDate, NSDictionary, NSNumber
DYVal hook_or_fn_0x23242c(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12, r13, r14, r15, r16;
    DYVal r17, r18, r19, r20, r21, r22;
    DYVal local_0x10, local_0x50;
    DYVal stack_chk_guard, v29, v30, v8;
    double d0 = 0.0;
    r1 = hook_or_fn_0x251f48(arg0, arg1, v30, arg3);
    if (!arg0) goto label_0x23260c;
    if (!arg1) goto label_0x23260c;
    if (!(g_data_0x88be4d & 1)) goto label_0x23260c;
    r2 = hook_or_fn_0x246e74(r1, arg1, v30, arg3);
    r3 = DYMsg(r2, @selector(length));
    if (!r3) goto label_0x232608;
    r4 = DYMsg(objc_getClass("NSDate"), @selector(date));
    r5 = DYMsg(r4, @selector(timeIntervalSince1970));
    r6 = DYMsg(objc_getClass("NSNumber"), @selector(numberWithDouble:), (d0 + 120));
    r7 = DYMsg(objc_getClass("NSDictionary"), @selector(dictionaryWithObjects:forKeys:count:), (v29 - 0x70), (v29 - 0x80), 2);
    r8 = hook_or_fn_0x232628(r2, arg0, (v29 - 0x70), (v29 - 0x80));
    r9 = DYMsg(g_data_0x88e438, @selector(setObject:forKey:), r7, r8);
    r10 = DYMsg(g_data_0x88e430, @selector(allObjects));
    r11 = DYMsg(r10, @selector(countByEnumeratingWithState:objects:count:), &local_0x10, &local_0x50, 16);
    if (!r11) goto label_0x232604;

label_0x232558: ;
    if ((*DYVal(v8)) == @selector(iconOnlyMode)) goto label_0x232568;
    r12 = DYCallSDK(objc_enumerationMutation, r10);
    r13 = DYCallSDK(objc_getAssociatedObject, (*DYVal(v8))[0], 0x88be4c);
    r14 = DYMsg(r13, @selector(account));
    r15 = DYMsg(r14, @selector(isEqual:), r2);
    if (!(r15 & 1)) goto label_0x2325e8;
    r16 = DYMsg(r13, @selector(person));
    r17 = hook_or_fn_0x23ea8c(r16, arg0, r2);
    if (!r17) goto label_0x2325ec;
    r18 = DYMsg(r13, @selector(setLevel:), arg1);
    r19 = DYMsg(r13, @selector(setLoading:), 0);
    r20 = DYMsg(r13, @selector(setUnavailable:), 0);
    r21 = hook_or_fn_0x232708(r13, arg0, 0);
    goto label_0x2325ec;
    if ((0 + 1) < r11) goto label_0x23255c;
    r22 = DYMsg(r10, @selector(countByEnumeratingWithState:objects:count:), &local_0x10, &local_0x50, 16);
    if (r22) goto label_0x232558;
    if (stack_chk_guard != (*DYVal(v8))) goto label_0x232624;
    return arg0;

label_0x232624: ;

label_0x23255c: ;
label_0x232568: ;
label_0x2325e8: ;
label_0x2325ec: ;
label_0x232604: ;
label_0x232608: ;
label_0x23260c: ;
    return (DYVal)DYVal();
}

// [0x232628..0x232708] // Refs: NSArray
DYVal hook_or_fn_0x232628(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5;
    DYVal local_0x8;
    DYVal stack_chk_guard;
    r1 = DYMsg(arg1, @selector(objectForKeyedSubscript:), @"uid");
    r2 = DYMsg(r1, @selector(length));
    if (!r2) goto label_0x2326a4;
    r3 = DYMsg(arg1, @selector(objectForKeyedSubscript:), @"uid");
    goto label_0x2326c8;

label_0x2326a4: ;
    r4 = DYMsg(arg1, @selector(objectForKeyedSubscript:), @"secUID");

label_0x2326c8: ;
    r5 = DYMsg(objc_getClass("NSArray"), @selector(arrayWithObjects:count:), &local_0x8, 2);
    if (stack_chk_guard != stack_chk_guard) goto label_0x232704;
    return r5;

label_0x232704: ;
    return (DYVal)DYVal();
}

// [0x232708..0x2327b0] // Refs: UIView
DYVal hook_or_fn_0x232708(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9;
    DYVal local_0x8;
    r1 = DYMsg(arg0, @selector(placing));
    if ((r1 & 1)) goto label_0x232774;
    r2 = DYMsg(arg0, @selector(setPlacing:), 1);
    r3 = DYMsg(objc_getClass("UIView"), @selector(performWithoutAnimation:), &local_0x8);
    r4 = DYMsg(arg0, @selector(setPlacing:), 0);
    if (0) goto label_0x232780;

label_0x232774: ;
    return arg0;

label_0x232780: ;
    r5 = DYCallSDK(objc_exception_rethrow);
    goto label_0x232798;
    if (!0) goto label_0x23279c;

label_0x232798: ;
    r6 = DYCallSDK(objc_end_catch);
    r7 = __Unwind_Resume(r5);
    r8 = DYCallSDK(objc_terminate, r7);
    r9 = DYCallSDK(objc_begin_catch, r8);
    goto label_0x232768;

label_0x232768: ;
label_0x23279c: ;
    return (DYVal)DYVal();
}

// [0x2327b0..0x232dc0] // Refs: DY778FansLevelLabel
DYVal hook_or_fn_0x2327b0(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12, r13, r14, r15, r16;
    DYVal r17, r18, r19, r20, r21, r22, r23, r24, r25, r26, r27, r28, r29, r30, r31, r32;
    DYVal r33, r34, r35, r36, r37, r38, r39, r40, r41, r42, r43, r44, r45, r46, r47, r48;
    DYVal r49, r50, r51, r52, r53, r54, r55, r56, r57, r58, r59, r60, r61, r62, r63, r64;
    DYVal r65, r66, r67, r68, r69, r70, r71, r72, r73, r74, r75, r76, r77, r78, r79, r80;
    DYVal r81, r82, r83, r84, r85, r86, r87, r88, r89, r90, r91, r92, r93, r94, r95, r96;
    DYVal r97;
    DYVal v0, v2, v30;
    double d0 = 0.0, d1 = 0.0, d2 = 0.0, d3 = 0.0;
    r1 = DYMsg(arg0[0x20], @selector(host));
    r2 = DYMsg(arg0[0x20], @selector(loading));
    if ((r2 & 1)) goto label_0x232970;
    r3 = DYMsg(arg0[0x20], @selector(level));
    if (!r3) goto label_0x232970;
    r4 = DYMsg(r1, @selector(window));
    if (!r4) goto label_0x232968;
    r5 = hook_or_fn_0x232dc0(r1, v30, arg2, arg3);
    if ((r5 & 1)) goto label_0x232968;
    r6 = hook_or_fn_0x232ec4(r1, v30, arg2, arg3);
    if (!r6) goto label_0x232968;
    r7 = hook_or_fn_0x232f84(r1, v30, arg2, arg3);
    if (!(r7 & 1)) goto label_0x232970;
    r8 = DYMsg(arg0[0x20], @selector(titleLabel));
    if (!r8) goto label_0x23286c;
    r9 = DYMsg(r8, @selector(isHidden));
    if ((r9 & 1)) goto label_0x23286c;
    r10 = DYMsg(r8, @selector(isDescendantOfView:), r1);
    if (!r10) goto label_0x23286c;
    r11 = hook_or_fn_0x233114(r8, v30, r1, arg3);
    if ((r11 & 1)) goto label_0x232888;

label_0x23286c: ;
    r12 = hook_or_fn_0x233264(r1);
    if (!r12) goto label_0x2329fc;

label_0x232888: ;
    r13 = hook_or_fn_0x232ec4(r12);
    if (!(r13 & 1)) goto label_0x2329fc;
    r14 = hook_or_fn_0x2333f0(arg0[0x20], r12);
    r15 = DYMsg(arg0[0x20], @selector(badge));
    if (r15) goto label_0x2328fc;
    r16 = DYMsg(objc_getClass("DY778FansLevelLabel"), @selector(new));
    r17 = DYMsg(arg0[0x20], @selector(setBadge:), r16);
    r18 = DYMsg(arg0[0x20], @selector(badge));
    r19 = DYMsg(r18, @selector(setHidden:), 1);
    r20 = DYMsg(arg0[0x20], @selector(setDisplayedStyle:), 0);
    r21 = DYMsg(arg0[0x20], @selector(setDisplayedLevel:), 0);

label_0x2328fc: ;
    r22 = hook_or_fn_0x2369bc();
    r23 = DYMsg(arg0[0x20], @selector(displayedLevel));
    r24 = DYMsg(arg0[0x20], @selector(level));
    if (r23 == r24) goto label_0x232a14;
    r25 = DYMsg(arg0[0x20], @selector(displayedLevel));
    r26 = DYMsg(arg0[0x20], @selector(level));
    r27 = DYMsg(r25, @selector(isEqual:), r26);
    goto label_0x232a18;

label_0x232970: ;
    r28 = DYMsg(arg0[0x20], @selector(badge));
    r29 = DYMsg(r28, @selector(isHidden));
    if ((r29 & 1)) goto label_0x2329a4;
    r30 = DYMsg(arg0[0x20], @selector(badge));
    r31 = DYMsg(r30, @selector(setHidden:), 1);

label_0x2329a4: ;
    r32 = DYMsg(arg0[0x20], @selector(badge));
    r33 = DYMsg(r32, @selector(superview));
    r34 = hook_or_fn_0x232dc0(r33);
    if (!r34) goto label_0x2329f0;
    r35 = DYMsg(arg0[0x20], @selector(badge));
    r36 = DYMsg(r35, @selector(removeFromSuperview));

label_0x2329f0: ;
    return r1;

label_0x2329fc: ;
    r37 = DYMsg(arg0[0x20], @selector(badge));
    r38 = DYMsg(r37, @selector(setHidden:), 1);
    goto label_0x232cb4;

label_0x232a14: ;
    r39 = DYMsg(arg0[0x20], @selector(displayedStyle));
    r40 = DYMsg(r39, @selector(isEqual:), r37);
    if (!r40) goto label_0x232a44;
    if ((1 & 1)) goto label_0x232ad4;

label_0x232a44: ;
    r41 = DYMsg(arg0[0x20], @selector(badge));
    r42 = DYMsg(r41, @selector(isHidden));
    if ((r42 & 1)) goto label_0x232a78;
    r43 = DYMsg(arg0[0x20], @selector(badge));
    r44 = DYMsg(r43, @selector(setHidden:), 1);

label_0x232a78: ;
    r45 = DYMsg(arg0[0x20], @selector(badge));
    r46 = DYMsg(arg0[0x20], @selector(level));
    r47 = DYMsg(r45, @selector(configureLevel:style:), r46, r37);
    r48 = DYMsg(arg0[0x20], @selector(setDisplayedStyle:), r37);
    r49 = DYMsg(arg0[0x20], @selector(level));
    r50 = DYMsg(arg0[0x20], @selector(setDisplayedLevel:), r49);
    r51 = hook_or_fn_0x233580(r35, r1, r49, r37);
    r52 = DYMsg(arg0[0x20], @selector(badge));
    r53 = DYMsg(r52, @selector(intrinsicContentSize));
    r54 = DYCallSDK(CGRectGetMaxX, r52, r1, r49, r37);
    r55 = DYCallSDK(CGRectGetMidY, r54, r1, r49, r37);
    r56 = hook_or_fn_0x233b78(r55, r1, r49, r37);
    if (!r56) goto label_0x232c98;
    r57 = hook_or_fn_0x233b78(r56, r1, r49, r37);
    if (!(r57 & 1)) goto label_0x232c98;
    r58 = DYMsg(r1, @selector(bounds));
    r59 = DYCallSDK(CGRectContainsRect, r58, r1, r49, r37);
    if ((r59 & 1)) goto label_0x232c08;
    r60 = hook_or_fn_0x233bc4(r35, r1, r49, r37);
    if (!r60) goto label_0x232cbc;
    if (r60 == r1) goto label_0x232cbc;
    r61 = hook_or_fn_0x233d78(r60, r1, r49, r37);
    r62 = DYCallSDK(objc_setAssociatedObject, r1, 0x88be4c, 0, 1);
    r63 = DYMsg(g_data_0x88e430, @selector(removeObject:), r1);
    r64 = DYMsg(arg0[0x20], @selector(setHost:), r60);
    r65 = DYCallSDK(objc_setAssociatedObject, r60, 0x88be4c, arg0[0x20], 1);
    r66 = DYMsg(g_data_0x88e430, @selector(addObject:), r60);
    r67 = hook_or_fn_0x233580(r35, r60, r60, 1);
    r68 = DYCallSDK(CGRectGetMaxX, r60, r60, r60, 1);
    r69 = DYCallSDK(CGRectGetMidY, r68, r60, r60, 1);
    r70 = hook_or_fn_0x233b78(r69, r60, r60, 1);
    if (!r70) goto label_0x232c98;
    r71 = hook_or_fn_0x233b78(r70, r60, r60, 1);
    if (!r71) goto label_0x232c98;
    r72 = DYMsg(r60, @selector(bounds));
    r73 = DYCallSDK(CGRectContainsRect, r72, r60, r60, 1);
    if (!(r73 & 1)) goto label_0x232c98;
    r74 = DYMsg(arg0[0x20], @selector(badge));
    r75 = DYMsg(r74, @selector(superview));
    if (r75 == r60) goto label_0x232cd8;
    r76 = DYMsg(arg0[0x20], @selector(badge));
    r77 = DYMsg(r76, @selector(isHidden));
    if ((r77 & 1)) goto label_0x232ce0;
    r78 = DYMsg(arg0[0x20], @selector(badge));
    r79 = DYMsg(r78, @selector(setHidden:), 1);
    goto label_0x232cdc;

label_0x232c98: ;
    r80 = DYMsg(arg0[0x20], @selector(badge));

label_0x232cac: ;
    r81 = DYMsg(v0, @selector(setHidden:), v2);
    goto label_0x2329ec;

label_0x232cbc: ;
    r82 = DYMsg(arg0[0x20], @selector(badge));
    r83 = DYMsg(r82, @selector(setHidden:), 1);
    goto label_0x232cb0;

label_0x232ce0: ;
    r84 = DYMsg(r82[0x20], @selector(badge));
    r85 = DYMsg(r84, @selector(frame));
    r86 = DYCallSDK(CGRectEqualToRect, r85);
    if ((r86 & 1)) goto label_0x232d24;
    r87 = DYMsg(r82[0x20], @selector(badge));
    r88 = DYMsg(r87, @selector(setFrame:), CGRectMake(d0, d1, d2, d3));

label_0x232d24: ;
    r89 = DYMsg(r82[0x20], @selector(badge));
    r90 = DYMsg(r89, @selector(layoutIfNeeded));
    r91 = DYMsg(r82[0x20], @selector(badge));
    r92 = DYMsg(r91, @selector(superview));
    if (r92 == r60) goto label_0x232d8c;
    r93 = DYMsg(r82[0x20], @selector(badge));
    r94 = DYMsg(r60, @selector(addSubview:), r93);

label_0x232d8c: ;
    r95 = DYMsg(r82[0x20], @selector(badge));
    r96 = DYMsg(r95, @selector(isHidden));
    if (!r96) goto label_0x232cb4;
    r97 = DYMsg(r82[0x20], @selector(badge));
    goto label_0x232cac;

label_0x232968: ;
label_0x2329ec: ;
label_0x232a18: ;
label_0x232ad4: ;
label_0x232c08: ;
label_0x232cb0: ;
label_0x232cb4: ;
label_0x232cd8: ;
label_0x232cdc: ;
    return (DYVal)DYVal();
}

// [0x232dc0..0x232ec4] // Refs: UINavigationController, UITabBarController, UIWindow
DYVal hook_or_fn_0x232dc0(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12, r13, r14, r15;
    if (!arg0) goto label_0x232dec;
    r1 = DYMsg(objc_getClass("UIWindow"), @selector(class));
    r2 = DYCallSDK(objc_opt_isKindOfClass, arg0, r1, arg2, arg3);
    if (!(r2 & 1)) goto label_0x232df4;

label_0x232dec: ;
    goto label_0x232ea0;

label_0x232df4: ;
    r3 = DYMsg(arg0, @selector(nextResponder));
    r4 = DYMsg(objc_getClass("UINavigationController"), @selector(class));
    r5 = DYCallSDK(objc_opt_isKindOfClass, r3, r4);
    if ((r5 & 1)) goto label_0x232e28;
    r6 = DYMsg(objc_getClass("UITabBarController"), @selector(class));
    r7 = DYCallSDK(objc_opt_isKindOfClass, r3, r6);
    if (!(r7 & 1)) goto label_0x232e30;

label_0x232e28: ;
    goto label_0x232e9c;
    r8 = DYMsg(arg0, @selector(class));
    r9 = DYCallSDK(NSStringFromClass, r8);
    r10 = DYMsg(r9, @selector(isEqualToString:), @"UIViewControllerWrapperView");
    if ((r10 & 1)) goto label_0x232e94;
    r11 = DYMsg(r9, @selector(isEqualToString:), @"UINavigationTransitionView");
    if ((r11 & 1)) goto label_0x232e94;
    r12 = DYMsg(r9, @selector(isEqualToString:), @"UILayoutContainerView");
    if ((r12 & 1)) goto label_0x232e94;
    r13 = DYMsg(r9, @selector(isEqualToString:), @"UITransitionView");
    if ((r13 & 1)) goto label_0x232e94;
    r14 = DYMsg(r9, @selector(isEqualToString:), @"UIDropShadowView");
    if (!(r14 & 1)) goto label_0x232eb0;

label_0x232e94: ;
    return 1;

label_0x232eb0: ;
    r15 = DYMsg(r9, @selector(isEqualToString:), @"_UITouchFallbackView");
    goto label_0x232e98;

label_0x232e30: ;
label_0x232e98: ;
label_0x232e9c: ;
label_0x232ea0: ;
    return (DYVal)DYVal();
}

// [0x232ec4..0x232f84] // Refs: UIWindow
DYVal hook_or_fn_0x232ec4(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6, r7;
    double d0 = 0.0, d8 = 0.0;
    if (!arg0) goto label_0x232f64;
    r1 = DYMsg(arg0, @selector(window));
    if (!r1) goto label_0x232f64;
    if (!arg0) goto label_0x232f5c;

label_0x232f10: ;
    r2 = DYMsg(objc_getClass("UIWindow"), @selector(class));
    r3 = DYCallSDK(objc_opt_isKindOfClass, arg0, r2);
    if ((r3 & 1)) goto label_0x232f5c;
    r4 = DYMsg(arg0, @selector(isHidden));
    if ((r4 & 1)) goto label_0x232f6c;
    r5 = DYMsg(arg0, @selector(alpha));
    if (d0 > d8) goto label_0x232f6c;
    r6 = hook_or_fn_0x233e5c(arg0, r2);
    if ((r6 & 1)) goto label_0x232f6c;
    r7 = DYMsg(arg0, @selector(superview));
    if (r7) goto label_0x232f10;

label_0x232f5c: ;
    goto label_0x232f70;

label_0x232f64: ;
    goto label_0x232f74;

label_0x232f6c: ;
    return 0;

label_0x232f70: ;
label_0x232f74: ;
    return (DYVal)DYVal();
}

// [0x232f84..0x233114] // Refs: UINavigationController, UITabBarController, UIViewController
DYVal hook_or_fn_0x232f84(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12, r13, r14, r15;
    if (!arg0) goto label_0x23300c;
    r1 = DYMsg(arg0, @selector(window));
    if (!r1) goto label_0x23300c;
    if (!arg0) goto label_0x233000;

label_0x232fcc: ;
    if (!40) goto label_0x233014;
    r2 = DYMsg(objc_getClass("UIViewController"), @selector(class));
    r3 = DYCallSDK(objc_opt_isKindOfClass, arg0, r2);
    if ((r3 & 1)) goto label_0x233024;
    r4 = DYMsg(arg0, @selector(nextResponder));
    if (r4) goto label_0x232fcc;

label_0x233000: ;

label_0x233004: ;
    goto label_0x23301c;

label_0x23300c: ;
    goto label_0x23304c;

label_0x233014: ;
    goto label_0x233048;

label_0x233024: ;
    r5 = DYMsg(objc_getClass("UINavigationController"), @selector(class));
    r6 = DYCallSDK(objc_opt_isKindOfClass, 0, r5);
    if ((r6 & 1)) goto label_0x233044;
    r7 = DYMsg(objc_getClass("UITabBarController"), @selector(class));
    r8 = DYCallSDK(objc_opt_isKindOfClass, 0, r7);
    if (!(r8 & 1)) goto label_0x23305c;

label_0x233044: ;
    return 0;

label_0x233068: ;
    r9 = DYMsg(0, @selector(parentViewController));
    if (!r9) goto label_0x233004;
    if (!16) goto label_0x233004;
    r10 = DYMsg(0, @selector(parentViewController));
    r11 = DYMsg(objc_getClass("UINavigationController"), @selector(class));
    r12 = DYCallSDK(objc_opt_isKindOfClass, r10, r11);
    r13 = DYMsg(0, @selector(parentViewController));
    if ((r12 & 1)) goto label_0x2330d0;
    goto label_0x233068;

label_0x2330d0: ;
    r14 = DYMsg(r13, @selector(topViewController));
    if (!r14) goto label_0x233108;
    r15 = DYMsg(r13, @selector(topViewController));
    goto label_0x23310c;

label_0x233108: ;
    goto label_0x23301c;

label_0x23301c: ;
label_0x233048: ;
label_0x23304c: ;
label_0x23305c: ;
label_0x23310c: ;
    return (DYVal)DYVal();
}

// [0x233114..0x233264] // Refs: NSCharacterSet
DYVal hook_or_fn_0x233114(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12, r13, r14;
    r1 = DYMsg(arg0, @selector(text));
    if (r1) goto label_0x233168;
    r2 = DYMsg(arg0, @selector(attributedText));
    r3 = DYMsg(r2, @selector(string));

label_0x233168: ;
    r4 = DYMsg(objc_getClass("NSCharacterSet"), @selector(whitespaceAndNewlineCharacterSet));
    r5 = DYMsg(r3, @selector(stringByTrimmingCharactersInSet:), r4);
    if (r1) goto label_0x23319c;
    r6 = DYMsg(r5, @selector(isEqualToString:), @"粉丝");
    if (!(r6 & 1)) goto label_0x2331b8;
    goto label_0x233250;
    r7 = DYMsg(r5, @selector(length));
    if (r7 > 31) goto label_0x23323c;
    r8 = DYMsg(r5, @selector(hasSuffix:), @"粉丝");
    if (!r8) goto label_0x23323c;
    r9 = DYMsg(r5, @selector(length));
    r10 = DYMsg(r5, @selector(substringToIndex:), (r9 - 2));
    r11 = DYMsg(objc_getClass("NSCharacterSet"), @selector(characterSetWithCharactersInString:), @"0123456789.,万亿千wW+  ");
    r12 = DYMsg(r10, @selector(length));
    if (!r12) goto label_0x233244;
    r13 = DYMsg(r11, @selector(invertedSet));
    r14 = DYMsg(r10, @selector(rangeOfCharacterFromSet:), r13);
    goto label_0x233248;

label_0x23323c: ;
    goto label_0x233250;

label_0x233244: ;
    return 0;

label_0x23319c: ;
label_0x2331b8: ;
label_0x233248: ;
label_0x233250: ;
    return (DYVal)DYVal();
}

// [0x233264..0x2333f0] // Refs: DY778FansLevelLabel, NSMutableArray, UILabel
DYVal hook_or_fn_0x233264(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12, r13, r14, r15, r16;
    DYVal r17, r18, r19;
    DYVal v30;
    double d0 = 0.0;
    r1 = hook_or_fn_0x232ec4(arg0, v30, arg2, arg3);
    if (!r1) goto label_0x2333d4;
    r2 = DYMsg(objc_getClass("NSMutableArray"), @selector(arrayWithObject:), arg0);
    r3 = DYMsg(r2, @selector(count));
    if (0 >= r3) goto label_0x2333dc;
    if (0 > 0x1ff) goto label_0x2333dc;
    r4 = DYMsg(r2, @selector(objectAtIndexedSubscript:), 0);
    r5 = DYMsg(r4, @selector(isHidden));
    if ((r5 & 1)) goto label_0x2333c8;
    r6 = DYMsg(r4, @selector(alpha));
    if (d0 > 0.01) goto label_0x2333c8;
    r7 = hook_or_fn_0x233e5c(r4, v30, 0, arg3);
    if ((r7 & 1)) goto label_0x2333c8;
    r8 = DYMsg(objc_getClass("DY778FansLevelLabel"), @selector(class));
    r9 = DYCallSDK(objc_opt_isKindOfClass, r4, r8, 0, arg3);
    if ((r9 & 1)) goto label_0x2333c8;
    r10 = DYMsg(objc_getClass("UILabel"), @selector(class));
    r11 = DYCallSDK(objc_opt_isKindOfClass, r4, r10, 0, arg3);
    if (!(r11 & 1)) goto label_0x233330;
    r12 = hook_or_fn_0x233114(r4, r10, 0, arg3);
    if (!r12) goto label_0x233330;
    r13 = hook_or_fn_0x232ec4(r4, r10, 0, arg3);
    if ((r13 & 1)) goto label_0x2333dc;
    r14 = DYMsg(r2, @selector(count));
    if (r14 == 0x200) goto label_0x2333c8;
    r15 = DYMsg(r4, @selector(subviews));
    r16 = DYMsg(r15, @selector(count));
    r17 = DYMsg(r4, @selector(subviews));
    if (r16 ls (512 - r14)) goto label_0x233398;
    r18 = DYMsg(r17, @selector(subarrayWithRange:), 0);
    goto label_0x23339c;

label_0x233398: ;
    r19 = DYMsg(r2, @selector(addObjectsFromArray:), r18);
    if (r16 ls (512 - r14)) goto label_0x2333b8;

label_0x2333b8: ;
    goto label_0x2332b0;

label_0x2333d4: ;
    goto label_0x2333e0;
    return 0;

label_0x2332b0: ;
label_0x233330: ;
label_0x23339c: ;
label_0x2333c8: ;
label_0x2333dc: ;
label_0x2333e0: ;
    return (DYVal)DYVal();
}

// [0x2333f0..0x233580] // Refs: NSMapTable
DYVal hook_or_fn_0x2333f0(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12, r13, r14, r15, r16;
    DYVal r17;
    DYVal v0;
    if (g_data_0x88e458) goto label_0x23343c;
    r1 = DYMsg(objc_getClass("NSMapTable"), @selector(weakToWeakObjectsMapTable));
    g_data_0x88e458 = r1;

label_0x23343c: ;
    r2 = DYMsg(v0, @selector(objectForKey:), arg1);
    if (r2 == 0) goto label_0x2334c8;
    r3 = DYMsg(r2, @selector(host));
    r4 = DYCallSDK(objc_getAssociatedObject, r3, 0x88be4c, arg1);
    if (r4 == r2) goto label_0x2334bc;
    r5 = DYMsg(r2, @selector(service));
    r6 = DYMsg(r5, @selector(cancel));
    r7 = DYMsg(r2, @selector(badge));
    r8 = DYMsg(r7, @selector(removeFromSuperview));
    goto label_0x2334c4;

label_0x2334bc: ;
    r9 = hook_or_fn_0x233d78(r3);

label_0x2334c8: ;
    r10 = DYMsg(arg0, @selector(titleLabel));
    if (!r10) goto label_0x233558;
    r11 = DYMsg(arg0, @selector(titleLabel));
    if (r11 == arg1) goto label_0x233550;
    r12 = DYMsg(arg0, @selector(titleLabel));
    r13 = DYMsg(g_data_0x88e458, @selector(objectForKey:), r12);
    if (r13 != arg0) goto label_0x233558;
    r14 = DYMsg(arg0, @selector(titleLabel));
    r15 = DYMsg(g_data_0x88e458, @selector(removeObjectForKey:), r14);
    goto label_0x233554;
    r16 = DYMsg(arg0, @selector(setTitleLabel:), arg1);
    r17 = DYMsg(g_data_0x88e458, @selector(setObject:forKey:), arg0, arg1);
    return arg0;

label_0x2334c4: ;
label_0x233550: ;
label_0x233554: ;
label_0x233558: ;
    return (DYVal)DYVal();
}

// [0x233580..0x233b78] // Refs: AVPlayer, DY778FansLevelLabel, NSCharacterSet, NSMutableArray
DYVal hook_or_fn_0x233580(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12, r13, r14, r15, r16;
    DYVal r17, r18, r19, r20, r21, r22, r23, r24, r25, r26, r27, r28, r29, r30, r31, r32;
    DYVal r33, r34, r35, r36, r37, r38, r39, r40, r41, r42, r43, r44, r45, r46;
    DYVal v30, v8;
    double d0 = 0.0, d10 = 0.0, d9 = 0.0;
    r1 = hook_or_fn_0x233ed8(arg0, arg1, v30, arg3);
    r2 = DYMsg(arg0, @selector(superview));
    if (!r2) goto label_0x233b34;

label_0x2335f8: ;
    if (0 > 2) goto label_0x233b34;
    r3 = DYMsg(objc_getClass("NSMutableArray"), @selector(arrayWithObject:), r2);
    r4 = DYMsg(r3, @selector(count));
    if (0 >= r4) goto label_0x233aac;
    if (0 >= 64) goto label_0x233aac;
    r5 = DYMsg(r3, @selector(objectAtIndexedSubscript:), 0);
    r6 = DYMsg(r5, @selector(isHidden));
    if ((r6 & 1)) goto label_0x233808;
    r7 = DYMsg(r5, @selector(alpha));
    if (d0 > d9) goto label_0x233808;
    r8 = DYMsg(objc_getClass("DY778FansLevelLabel"), @selector(class));
    r9 = DYCallSDK(objc_opt_isKindOfClass, r5, r8, 0);
    if ((r9 & 1)) goto label_0x233808;
    r10 = DYMsg(objc_getClass("UILabel"), @selector(class));
    r11 = DYCallSDK(objc_opt_isKindOfClass, r5, r10, 0);
    if (r5 == @selector(iconOnlyMode)) goto label_0x233778;
    if (!(r11 & 1)) goto label_0x233778;
    r12 = DYMsg(r5, @selector(text));
    if (r12) goto label_0x2336d8;
    r13 = DYMsg(r5, @selector(attributedText));
    r14 = DYMsg(r13, @selector(string));

label_0x2336d8: ;
    r15 = DYMsg(objc_getClass("NSCharacterSet"), @selector(whitespaceAndNewlineCharacterSet));
    r16 = DYMsg(r14, @selector(stringByTrimmingCharactersInSet:), r15);
    if (r12) goto label_0x23370c;
    r17 = DYMsg(r16, @selector(length));
    if (!r17) goto label_0x233768;
    r18 = DYMsg(r16, @selector(length));
    if (r18 > 23) goto label_0x233768;
    r19 = DYMsg(objc_getClass("NSCharacterSet"), @selector(decimalDigitCharacterSet));
    r20 = DYMsg(r16, @selector(rangeOfCharacterFromSet:), r19);
    if (r20 != 9223372036854775807) goto label_0x233814;
    goto label_0x233774;

label_0x233774: ;
    r21 = DYMsg(r3, @selector(count));
    if (r21 > 63) goto label_0x233808;
    r22 = DYMsg(r3, @selector(count));
    r23 = DYMsg(r5, @selector(subviews));
    r24 = DYMsg(r23, @selector(count));
    r25 = DYMsg(r5, @selector(subviews));
    if (r24 ls (64 - r22)) goto label_0x2337e0;
    r26 = DYMsg(r25, @selector(subarrayWithRange:), 0);
    goto label_0x2337e4;

label_0x2337e0: ;
    r27 = DYMsg(r3, @selector(addObjectsFromArray:), r26);
    if (r24 ls (64 - r22)) goto label_0x233800;

label_0x233800: ;
    goto label_0x233630;

label_0x233814: ;
    r28 = DYMsg(objc_getClass("AVPlayer"), @selector(characterSetWithCharactersInString:), @"0123456789.,万亿千wW+  ");
    r29 = DYMsg(r28, @selector(invertedSet));
    r30 = DYMsg(r23, @selector(rangeOfCharacterFromSet:), r29);
    if (r30 != r2) goto label_0x233918;
    r31 = hook_or_fn_0x233ed8(r5, arg1, r29);
    r32 = DYCallSDK(CGRectGetMidX, r31, arg1, r29);
    r33 = DYCallSDK(CGRectGetMidX, r32, arg1, r29);
    r34 = DYCallSDK(CGRectGetMidY, r33, arg1, r29);
    r35 = DYCallSDK(CGRectGetMidY, r34, arg1, r29);
    if (8 ls (d0 * 0.5)) goto label_0x233924;
    goto label_0x2339b0;

label_0x233918: ;
    goto label_0x233778;

label_0x233924: ;
    r36 = DYCallSDK(CGRectGetMaxY);
    r37 = DYCallSDK(CGRectGetMinY, r36);
    if (d10 ls (d0 + 3)) goto label_0x233974;
    goto label_0x2339a8;

label_0x233974: ;
    r38 = DYCallSDK(CGRectGetMinY);
    r39 = DYCallSDK(CGRectGetMaxY, r38);

label_0x2339a8: ;

label_0x2339b0: ;
    if (d10 hi (d0 * 0.4)) goto label_0x233a1c;
    r40 = DYCallSDK(CGRectGetMaxX);
    r41 = DYCallSDK(CGRectGetMinX, r40);
    if (2 ls ((d0 * 0.4) + 2)) goto label_0x233a24;

label_0x233a1c: ;
    goto label_0x233a50;
    r42 = DYCallSDK(CGRectGetMinX);
    r43 = DYCallSDK(CGRectGetMaxX, r42);

label_0x233a50: ;
    if (!(v8 & 1)) goto label_0x233a9c;
    if ((d0 + d10) <= d0) goto label_0x233a94;
    goto label_0x233774;
    goto label_0x233aa4;

label_0x233aa4: ;
    goto label_0x233778;

label_0x233aac: ;
    if (!r5) goto label_0x233ae8;
    r44 = hook_or_fn_0x233ed8(r5, arg1);
    r45 = DYCallSDK(CGRectUnion, r44, arg1);
    goto label_0x233af8;

label_0x233ae8: ;
    if (!(r2 != arg1)) goto label_0x233b30;
    r46 = DYMsg(r2, @selector(superview));
    if (!r46) goto label_0x233b34;
    goto label_0x2335f8;

label_0x233b30: ;
    if (!objc_getClass("TKKSChatBackingState")) goto label_0x233b44;

label_0x233b34: ;
    return v30;

label_0x233630: ;
label_0x23370c: ;
label_0x233768: ;
label_0x233778: ;
label_0x2337e4: ;
label_0x233808: ;
label_0x233a24: ;
label_0x233a94: ;
label_0x233a9c: ;
label_0x233af8: ;
label_0x233b44: ;
    return (DYVal)DYVal();
}

#pragma mark - @implementation DY778FansProfileLevelTarget

@implementation DY778FansProfileLevelTarget

// [0x2323cc..0x2323e0]
- (id)host {
    return self->_host;
}

// [0x2323e0..0x2323e4]
- (void)setHost:(id)host {
    self->_host = host;
    return;
}

// [0x2323e4..0x2323f8]
- (id)titleLabel {
    return self->_titleLabel;
}

// [0x2323f8..0x2323fc]
- (void)setTitleLabel:(id)titleLabel {
    self->_titleLabel = titleLabel;
    return;
}

// [0x2323fc..0x232400]
- (id)identity {
    return self->_identity;
}

// [0x232400..0x232404]
- (void)setIdentity:(id)identity {
    self->_identity = identity;
    return;
}

// [0x232404..0x232408]
- (double)lastScan {
    return self->_lastScan;
}

// [0x232408..0x23240c]
- (void)setLastScan:(double)lastScan {
    self->_lastScan = lastScan;
    return;
}


@end
