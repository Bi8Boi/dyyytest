// ============================================================================
//  TKKSCardDataBus.mm
//  Subsystem : TKKS / CardsAndHeaders
//  Hierarchy : TKKSCardDataBus : NSObject
//  Layout    : Binary Class @ 0x882b18 | Instance Size: 72 bytes
//  Members   : 9 ivars, 11 properties, 41 methods, 31 helper/hook funcs
//  Pref Keys : tkks.cards.activeGroupId.v1, tkks.cards.customGroups.v1, tkks.cards.orbitSids.v1, tkks.cards.syncGroupToList.v1
//  Class Refs: AWEUserService, CALayer, DAIInsDialogAction, DAITheme, NSArray, NSCharacterSet, NSDictionary, NSMutableArray (+31 more)
// ============================================================================

#import "DYinsHeaders.h"
#import "HostAppHeaders.h"

#pragma mark - Associated Static Helpers, Block Callbacks & Hook Replacements

// [0x0f0f98..0x0f1090] // Refs: CALayer
DYVal hook_or_fn_0x0f0f98(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12, r13, r14, r15, r16;
    double d0 = 0.0, d1 = 0.0, d2 = 0.0, d3 = 0.0;
    if (!arg0) goto label_0x0f1084;
    if (!arg1) goto label_0x0f1080;
    r1 = DYMsg(arg0, @selector(layer));
    r2 = DYMsg(r1, @selector(mask));
    if (!r2) goto label_0x0f1004;
    r3 = DYCallSDK(objc_getAssociatedObject, r2, g_data_0x88a5a0, arg2, arg3);
    r4 = DYMsg(r3, @selector(boolValue));
    if ((r4 & 1)) goto label_0x0f1048;

label_0x0f1004: ;
    r5 = DYMsg(objc_getClass("CALayer"), @selector(layer));
    r6 = DYMsg(r5, @selector(setFrame:), CGRectMake(d0, d1, d2, d3));
    r7 = DYCallSDK(objc_setAssociatedObject, r5, g_data_0x88a5a0, kCFBooleanTrue, 1);
    r8 = DYMsg(arg0, @selector(layer));
    r9 = DYMsg(r8, @selector(setMask:), r5);
    r10 = DYMsg(arg0, @selector(isHidden));
    if (!r10) goto label_0x0f1054;
    r11 = DYMsg(arg0, @selector(setHidden:), 0);
    r12 = DYMsg(arg0, @selector(alpha));
    if (d0 <= 0.001) goto label_0x0f106c;
    r13 = DYMsg(arg0, @selector(setAlpha:), 0.0);
    r14 = DYMsg(arg0, @selector(isUserInteractionEnabled));
    if (!r14) goto label_0x0f1078;
    r15 = DYMsg(arg0, @selector(setUserInteractionEnabled:), 0);
    goto label_0x0f1084;
    r16 = hook_or_fn_0x0efe10(r2, 0, 0, 1);

label_0x0f1084: ;
    return arg0;

label_0x0f1048: ;
label_0x0f1054: ;
label_0x0f106c: ;
label_0x0f1078: ;
label_0x0f1080: ;
    return (DYVal)DYVal();
}

// [0x0f1090..0x0f10f0]
DYVal hook_or_fn_0x0f1090(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3;
    if (!arg0) goto label_0x0f10c8;
    r1 = DYCallSDK(NSStringFromClass, arg0, arg1, arg2, arg3);
    r2 = DYMsg(r1, @selector(isEqualToString:), @"AWEUserDetailViewControllerV2");
    if (!(r2 & 1)) goto label_0x0f10d0;
    goto label_0x0f10e0;

label_0x0f10c8: ;
    goto label_0x0f10e4;

label_0x0f10d0: ;
    r3 = DYMsg(r1, @selector(isEqualToString:), @"AWEUserDetailViewController");

label_0x0f10e4: ;
    return r3;

label_0x0f10e0: ;
    return (DYVal)DYVal();
}

// [0x0f10f0..0x0f112c] // GlobalBlock struct @ 0x73d9e8 | Refs: NSMutableSet
DYVal __global_block_invoke_0x0f10f0(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1;
    r1 = DYMsg(objc_getClass("NSMutableSet"), @selector(setWithObject:), @"AWEProfileMixCollectionViewCell");
    g_data_0x88d168 = r1;
    return g_data_0x88d168;
}

// [0x0f112c..0x0f1500] // Refs: UICollectionViewCell, UIColor, UIImageView, UILabel
DYVal hook_or_fn_0x0f112c(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12, r13, r14, r15, r16;
    DYVal r17, r18, r19, r20, r21, r22, r23, r24, r25, r26, r27, r28, r29, r30, r31, r32;
    DYVal r33, r34, r35, r36, r37, r38, r39, r40, r41, r42, r43, r44;
    DYVal local_0x0, local_0x40, local_0x48;
    DYVal stack_chk_guard, v0, v2, v3, v4, v5, v8;
    double d0 = 0.0, d2 = 0.0;
    if (!arg0) goto label_0x0f1444;
    r1 = DYMsg(arg0, @selector(isHidden));
    if ((r1 & 1)) goto label_0x0f1444;
    r2 = DYMsg(arg0, @selector(alpha));
    if (d0 > 0.02) goto label_0x0f1444;
    r3 = DYMsg(arg0, @selector(tag));
    if (r3 <= 0xbdfd8) goto label_0x0f1190;
    r4 = DYMsg(arg0, @selector(tag));
    if (r4 < (0xbdfd8 + 7)) goto label_0x0f1444;

label_0x0f1190: ;
    r5 = DYMsg(arg0, @selector(tag));
    if (r5 <= 0xe22c9) goto label_0x0f11b4;
    r6 = DYMsg(arg0, @selector(tag));
    if (r6 < (0xe22c9 + 7)) goto label_0x0f1444;
    r7 = DYMsg(objc_getClass("UICollectionViewCell"), @selector(class));
    r8 = DYCallSDK(objc_opt_isKindOfClass, arg0, r7);
    if (!(r8 & 1)) goto label_0x0f11ec;
    r9 = DYMsg(arg0, @selector(bounds));
    if (d2 <= 80) goto label_0x0f11ec;
    if (d2 > 180) goto label_0x0f1444;

label_0x0f11ec: ;
    r10 = DYMsg(objc_getClass("UIColor"), @selector(colorWithRed:green:blue:alpha:), v2, v3, v4, v5);
    r11 = DYMsg(objc_getClass("UIColor"), @selector(colorWithWhite:alpha:), v2, v3);
    r12 = DYMsg(objc_getClass("UILabel"), @selector(class));
    r13 = DYCallSDK(objc_opt_isKindOfClass, arg0, r12);
    if (!(r13 & 1)) goto label_0x0f130c;
    r14 = DYCallSDK(objc_getAssociatedObject, arg0, g_data_0x88b398);
    r15 = DYMsg(arg0, @selector(textColor));
    r16 = DYMsg(arg0, @selector(traitCollection));
    r17 = DYMsg(r15, @selector(resolvedColorWithTraitCollection:), r16);
    r18 = hook_or_fn_0x13f7c0(r17, &local_0x40, r16);
    if (!arg1) goto label_0x0f13d0;
    if (0.92 < 0.3) goto label_0x0f1418;
    if (1 < 0.62) goto label_0x0f1418;
    if (r14) goto label_0x0f1304;
    r19 = DYMsg(arg0, @selector(textColor));
    r20 = DYCallSDK(objc_setAssociatedObject, arg0, g_data_0x88b398, r19, 1);
    goto label_0x0f1410;
    r21 = DYMsg(objc_getClass("UIImageView"), @selector(class));
    r22 = DYCallSDK(objc_opt_isKindOfClass, arg0, r21, r10, 1);
    if (!(r22 & 1)) goto label_0x0f1458;
    r23 = DYMsg(arg0, @selector(bounds));
    if (0.3 > 0.0) goto label_0x0f1434;
    if (0.9 > 0.0) goto label_0x0f1434;
    r24 = DYMsg(arg0, @selector(image));
    if (!r24) goto label_0x0f1434;
    r25 = DYMsg(arg0, @selector(image));
    r26 = DYMsg(r25, @selector(renderingMode));
    if (r26 != 2) goto label_0x0f14c0;
    r27 = DYCallSDK(objc_getAssociatedObject, arg0, g_data_0x88b3a0, r10, 1);
    if (r27) goto label_0x0f13bc;
    r28 = DYMsg(arg0, @selector(tintColor));
    r29 = DYCallSDK(objc_setAssociatedObject, arg0, g_data_0x88b3a0, r28, 1);

label_0x0f13bc: ;
    r30 = DYMsg(arg0, @selector(setTintColor:), ((g_data_0x88b398 != 0) ? DYVal(r10 ) : DYVal(r11)));
    goto label_0x0f1430;

label_0x0f13d0: ;
    if (g_data_0x88b398 < 0) goto label_0x0f1418;
    if (d0 > 0.56) goto label_0x0f1418;
    if (r27) goto label_0x0f140c;
    r31 = DYMsg(arg0, @selector(textColor));
    r32 = DYCallSDK(objc_setAssociatedObject, arg0, g_data_0x88b398, r31, 1);

label_0x0f1410: ;
    r33 = DYMsg(v0, @selector(setTextColor:), v2);
    goto label_0x0f142c;

label_0x0f1418: ;
    if (!r27) goto label_0x0f142c;
    r34 = DYMsg(arg0, @selector(setTextColor:), r27);
    r35 = DYCallSDK(objc_setAssociatedObject, arg0, g_data_0x88b398, 0, 1);

label_0x0f1434: ;

label_0x0f1438: ;
    if (stack_chk_guard != v8) goto label_0x0f14fc;
    return arg0;

label_0x0f1458: ;
    if (!r27) goto label_0x0f143c;
    r36 = DYMsg(arg0, @selector(subviews));
    r37 = DYMsg(r36, @selector(countByEnumeratingWithState:objects:count:), &local_0x0, &local_0x48, 16);
    if (!r37) goto label_0x0f14b8;

label_0x0f1480: ;
    if ((*DYVal(v8)) == (*DYVal(v8))) goto label_0x0f1490;
    r38 = DYCallSDK(objc_enumerationMutation, r36);
    r39 = hook_or_fn_0x0f112c((*DYVal(v8))[0], g_data_0x88b398, (r27 - 1));
    if ((0 + 1) < r37) goto label_0x0f1484;
    r40 = DYMsg(r36, @selector(countByEnumeratingWithState:objects:count:), &local_0x0, &local_0x48, 16);
    if (r40) goto label_0x0f1480;

label_0x0f14b8: ;
    goto label_0x0f1438;

label_0x0f14c0: ;
    if ((g_data_0x88b398 & 1)) goto label_0x0f1434;
    r41 = DYMsg(arg0, @selector(image));
    r42 = DYMsg(r41, @selector(imageWithRenderingMode:), 2);
    r43 = DYMsg(arg0, @selector(setImage:), r42);
    r44 = DYMsg(arg0, @selector(setTintColor:), r11);
    goto label_0x0f1434;

label_0x0f14fc: ;

label_0x0f11b4: ;
label_0x0f1304: ;
label_0x0f130c: ;
label_0x0f140c: ;
label_0x0f142c: ;
label_0x0f1430: ;
label_0x0f143c: ;
label_0x0f1444: ;
label_0x0f1484: ;
label_0x0f1490: ;
    return (DYVal)DYVal();
}

// [0x0f1500..0x0f16bc] // Refs: UIApplication, UIWindowScene
DYVal hook_or_fn_0x0f1500(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12, r13, r14, r15, r16;
    DYVal r17, r18;
    DYVal local_0x10, local_0x50, local_0x90;
    DYVal stack_chk_guard, v29, v30, v8;
    double d0 = 0.0, d10 = 0.0, d8 = 0.0;
    r1 = DYMsg(arg0, @selector(window));
    if (!r1) goto label_0x0f1554;
    r2 = DYMsg(arg0, @selector(window));
    r3 = DYMsg(r2, @selector(safeAreaInsets));
    if (arg0) goto label_0x0f155c;
    goto label_0x0f156c;

label_0x0f1554: ;
    if (!arg0) goto label_0x0f156c;
    if (0.0 <= 16) goto label_0x0f156c;
    r4 = DYMsg(arg0, @selector(safeAreaInsets));

label_0x0f156c: ;
    if (d8 <= 16) goto label_0x0f1680;
    r5 = DYMsg(objc_getClass("UIApplication"), @selector(sharedApplication));
    r6 = DYMsg(r5, @selector(connectedScenes));
    r7 = DYMsg(r6, @selector(countByEnumeratingWithState:objects:count:), &local_0x50, (v29 - 0x100), 16);
    if (!r7) goto label_0x0f1678;

label_0x0f15c4: ;
    if ((*DYVal(v8)) == @selector(iconOnlyMode)) goto label_0x0f15d4;
    r8 = DYCallSDK(objc_enumerationMutation, r6);
    r9 = DYMsg(objc_getClass("UIWindowScene"), @selector(class));
    r10 = DYCallSDK(objc_opt_isKindOfClass, (*DYVal(v8))[0], r9);
    if (!(r10 & 1)) goto label_0x0f1658;
    r11 = DYMsg((*DYVal(v8))[0], @selector(windows));
    r12 = DYMsg(r11, @selector(countByEnumeratingWithState:objects:count:), &local_0x10, &local_0x90, 16);
    if (!r12) goto label_0x0f1654;

label_0x0f1608: ;
    if ((*DYVal(v8)) == (*(*DYVal(v8)))) goto label_0x0f1618;
    r13 = DYCallSDK(objc_enumerationMutation, r11);

label_0x0f1618: ;
    r14 = DYMsg(v8[0], @selector(isKeyWindow));
    if (!r14) goto label_0x0f1634;
    r15 = DYMsg(v8[0], @selector(safeAreaInsets));
    if (d0 > d10) goto label_0x0f164c;
    if ((0 + 1) < r12) goto label_0x0f160c;
    r16 = DYMsg(r11, @selector(countByEnumeratingWithState:objects:count:), &local_0x10, &local_0x90, 16);
    if (r16) goto label_0x0f1608;
    goto label_0x0f1654;
    r17 = DYMsg(v8[0], @selector(safeAreaInsets));

label_0x0f1658: ;
    if (d8 >= d10) goto label_0x0f1678;
    if ((0 + 1) < r7) goto label_0x0f15c8;
    r18 = DYMsg(r6, @selector(countByEnumeratingWithState:objects:count:), &local_0x50, (v29 - 0x100), 16);
    if (r18) goto label_0x0f15c4;

label_0x0f1680: ;
    if (stack_chk_guard != 0x404b000000000000) goto label_0x0f16b8;
    return v30;

label_0x0f16b8: ;

label_0x0f155c: ;
label_0x0f15c8: ;
label_0x0f15d4: ;
label_0x0f160c: ;
label_0x0f1634: ;
label_0x0f164c: ;
label_0x0f1654: ;
label_0x0f1678: ;
    return (DYVal)DYVal();
}

// [0x0f16bc..0x0f1800] // Refs: UIView
DYVal hook_or_fn_0x0f16bc(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12, r13;
    double d2 = 0.0;
    if (!arg0) goto label_0x0f1780;
    if (!arg1) goto label_0x0f1780;
    r1 = DYMsg(arg0, @selector(tag));
    if ((r1 - 0xf1000) != 0x206) goto label_0x0f1700;

label_0x0f16f8: ;
    goto label_0x0f1780;

label_0x0f1700: ;
    r2 = DYMsg(arg0, @selector(tag));
    if (r2 <= 0xbdfd8) goto label_0x0f1724;
    r3 = DYMsg(arg0, @selector(tag));
    if (r3 < (0xbdfd8 + 7)) goto label_0x0f16f8;
    r4 = DYMsg(arg0, @selector(class));
    r5 = DYCallSDK(NSStringFromClass, r4);
    r6 = DYMsg(r5, @selector(containsString:), @"AWENavigationBar");
    if ((r6 & 1)) goto label_0x0f1778;
    r7 = DYMsg(r5, @selector(containsString:), @"ProfileNavigation");
    if ((r7 & 1)) goto label_0x0f1778;
    r8 = DYMsg(r5, @selector(containsString:), @"UserDetailNav");
    if ((r8 & 1)) goto label_0x0f1778;
    r9 = DYMsg(r5, @selector(containsString:), @"TitleView");
    if (!(r9 & 1)) goto label_0x0f1794;

label_0x0f1778: ;
    return 1;
    r10 = DYMsg(objc_getClass("UIView"), @selector(class));
    r11 = DYMsg(arg0, @selector(isMemberOfClass:), r10);
    if (!r11) goto label_0x0f17f8;
    r12 = DYMsg(arg0, @selector(frame));
    r13 = DYMsg(arg1, @selector(bounds));
    if (d2 <= 200) goto label_0x0f1778;

label_0x0f17f8: ;
    goto label_0x0f177c;

label_0x0f1724: ;
label_0x0f177c: ;
label_0x0f1780: ;
label_0x0f1794: ;
    return (DYVal)DYVal();
}

// [0x0f1800..0x0f1824]
DYVal hook_or_fn_0x0f1800(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1;
    r1 = DYMsg(*(arg0 + 0x20), @selector(applyAdaptiveContrast));
    return *(arg0 + 0x20);
}

// [0x0f1824..0x0f1ae8]
DYVal hook_or_fn_0x0f1824(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12, r13, r14, r15, r16;
    DYVal r17, r18, r19, r20, r21, r22, r23, r24, r25, r26, r27, r28, r29, r30, r31, r32;
    DYVal r33, r34, r35;
    DYVal v2, v3, v30;
    double d0 = 0.0, d1 = 0.0, d2 = 0.0, d3 = 0.0, d8 = 0.0;
    r1 = DYMsg(arg0[0x20], @selector(headerView));
    r2 = DYMsg(r1, @selector(frame));
    r3 = DYCallSDK(CGRectEqualToRect, r2, v30, arg2, arg3);
    if ((r3 & 1)) goto label_0x0f1880;
    r4 = DYMsg(arg0[0x20], @selector(headerView));
    r5 = DYMsg(r4, @selector(setFrame:), CGRectMake(d0, d1, d2, d3));

label_0x0f1880: ;
    r6 = DYMsg(arg0[0x20], @selector(headerView));
    r7 = DYMsg(r6, @selector(alpha));
    if (d8 <= 0.005) goto label_0x0f18cc;
    r8 = DYMsg(arg0[0x20], @selector(headerView));
    r9 = DYMsg(r8, @selector(setAlpha:), 0.005);

label_0x0f18cc: ;
    r10 = DYMsg(arg0[0x20], @selector(tabPillBar));
    r11 = DYMsg(r10, @selector(frame));
    r12 = DYCallSDK(CGRectEqualToRect, r11);
    if ((r12 & 1)) goto label_0x0f1914;
    r13 = DYMsg(arg0[0x20], @selector(tabPillBar));
    r14 = DYMsg(r13, @selector(setFrame:), CGRectMake(d0, d1, d2, d3));

label_0x0f1914: ;
    r15 = DYMsg(arg0[0x20], @selector(backdropView));
    r16 = DYMsg(r15, @selector(updateScrollOffset:safeAreaTop:), v2, v3);
    r17 = DYMsg(arg0[0x20], @selector(navBar));
    r18 = DYMsg(arg0[0x20], @selector(lastSnapshot));
    r19 = DYMsg(r18, @selector(nickname));
    r20 = DYMsg(r17, @selector(setCollapsedTitle:progress:), r19, v3);
    r21 = DYMsg(arg0[0x28], @selector(view));
    r22 = DYMsg(r21, @selector(viewWithTag:), 0xf1206);
    if (!r22) goto label_0x0f1adc;
    r23 = DYMsg(r22, @selector(superview));
    r24 = DYMsg(arg0[0x28], @selector(view));
    if (r23 != r24) goto label_0x0f1adc;
    r25 = DYMsg(r22, @selector(layer));
    r26 = DYMsg(r25, @selector(setMask:), 0);
    r27 = DYMsg(r22, @selector(layer));
    r28 = DYMsg(r27, @selector(setZPosition:), 0);
    r29 = DYMsg(arg0[0x28], @selector(view));
    r30 = DYMsg(r29, @selector(subviews));
    r31 = DYMsg(r30, @selector(lastObject));
    if (r31 == r22) goto label_0x0f1ad0;
    r32 = DYMsg(arg0[0x20], @selector(extensionPopover));
    r33 = DYMsg(r32, @selector(superview));
    if (r33) goto label_0x0f1adc;
    r34 = DYMsg(arg0[0x28], @selector(view));
    r35 = DYMsg(r34, @selector(bringSubviewToFront:), r22);
    goto label_0x0f1ad8;

label_0x0f1adc: ;
    return r22;

label_0x0f1ad0: ;
label_0x0f1ad8: ;
    return (DYVal)DYVal();
}

// [0x0f1ae8..0x0f1b7c] // Refs: NSString
DYVal hook_or_fn_0x0f1ae8(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1;
    DYVal v0, v2;
    if (arg0 < 0x5f5e100) goto label_0x0f1b28;
    goto label_0x0f1b68;

label_0x0f1b28: ;
    if (v0 < 0x2710) goto label_0x0f1b5c;
    goto label_0x0f1b68;

label_0x0f1b5c: ;

label_0x0f1b68: ;
    r1 = DYMsg(v0, @selector(stringWithFormat:), v2);
    return r1;
}

// [0x0f1b7c..0x0f1cdc] // Refs: NSCharacterSet, UIButton, UILabel
DYVal hook_or_fn_0x0f1b7c(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12, r13, r14, r15, r16;
    DYVal r17, r18, r19, r20;
    DYVal local_0x0, local_0x48;
    DYVal stack_chk_guard, v8;
    if (!arg0) goto label_0x0f1cc0;
    if ((arg3 & 1)) goto label_0x0f1bb0;
    r1 = DYMsg(arg0, @selector(isHidden));
    if ((r1 & 1)) goto label_0x0f1cc0;
    r2 = DYMsg(objc_getClass("UILabel"), @selector(class));
    r3 = DYCallSDK(objc_opt_isKindOfClass, arg0, r2, arg2, arg3);
    if (!(r3 & 1)) goto label_0x0f1c0c;
    r4 = DYMsg(arg0, @selector(text));
    r5 = DYMsg(objc_getClass("NSCharacterSet"), @selector(whitespaceAndNewlineCharacterSet));
    r6 = DYMsg(r4, @selector(stringByTrimmingCharactersInSet:), r5);
    r7 = DYMsg(r6, @selector(length));
    if (!r7) goto label_0x0f1c04;
    r8 = DYMsg(arg1, @selector(addObject:), r6);

label_0x0f1c04: ;
    goto label_0x0f1cbc;
    r9 = DYMsg(objc_getClass("UIButton"), @selector(class));
    r10 = DYCallSDK(objc_opt_isKindOfClass, arg0, r9);
    if (!(r10 & 1)) goto label_0x0f1c64;
    r11 = DYMsg(arg0, @selector(currentTitle));
    r12 = DYMsg(objc_getClass("NSCharacterSet"), @selector(whitespaceAndNewlineCharacterSet));
    r13 = DYMsg(r11, @selector(stringByTrimmingCharactersInSet:), r12);
    r14 = DYMsg(r13, @selector(length));
    if (!r14) goto label_0x0f1c60;
    r15 = DYMsg(arg1, @selector(addObject:), r13);

label_0x0f1c64: ;
    if (!r6) goto label_0x0f1cc0;
    r16 = DYMsg(arg0, @selector(subviews));
    r17 = DYMsg(r16, @selector(countByEnumeratingWithState:objects:count:), &local_0x0, &local_0x48, 16);
    if (!r17) goto label_0x0f1cb8;

label_0x0f1c88: ;
    if ((*DYVal(v8)) == (*DYVal(v8))) goto label_0x0f1c98;
    r18 = DYCallSDK(objc_enumerationMutation, r16);
    r19 = hook_or_fn_0x0f1b7c((*DYVal(v8))[0], arg1, (r6 - 1), 0);
    if ((0 + 1) < r17) goto label_0x0f1c8c;
    r20 = DYMsg(r16, @selector(countByEnumeratingWithState:objects:count:), &local_0x0, &local_0x48, 16);
    if (r20) goto label_0x0f1c88;

label_0x0f1cb8: ;

label_0x0f1cbc: ;
    if (stack_chk_guard != v8) goto label_0x0f1cd8;
    return arg0;

label_0x0f1cd8: ;

label_0x0f1bb0: ;
label_0x0f1c0c: ;
label_0x0f1c60: ;
label_0x0f1c8c: ;
label_0x0f1c98: ;
label_0x0f1cc0: ;
    return (DYVal)DYVal();
}

// [0x0f1cdc..0x0f1dc8] // Refs: TKKSRuntime
DYVal hook_or_fn_0x0f1cdc(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12, r13;
    if (!arg0[0x20]) goto label_0x0f1d44;
    r1 = DYMsg(arg0[0x20], @selector(count));
    if (arg1 >= r1) goto label_0x0f1d44;
    r2 = DYMsg(arg0[0x20], @selector(objectAtIndexedSubscript:), arg1);
    r3 = DYCallSDK(NSSelectorFromString, @"lockIconVisible", arg1, arg1, arg3);
    r4 = DYCallSDK(objc_opt_respondsToSelector, r2, r3, arg1, arg3);
    if (!(r4 & 1)) goto label_0x0f1d40;
    r5 = DYMsg(objc_getClass("TKKSRuntime"), @selector(safeBoolFrom:selectors:defaultValue:), r2, @[@"lockIconVisible"], 0);
    goto label_0x0f1db4;

label_0x0f1d44: ;
    if (!arg3) goto label_0x0f1d90;
    r6 = DYCallSDK(NSSelectorFromString, @"lockIconVisible");
    r7 = DYCallSDK(objc_opt_respondsToSelector, arg3, r6);
    if ((r7 & 1)) goto label_0x0f1d7c;
    r8 = DYCallSDK(NSSelectorFromString, @"showLock", r6);
    r9 = DYCallSDK(objc_opt_respondsToSelector, arg3, r8);
    if ((r9 & 1)) goto label_0x0f1d7c;
    r10 = DYCallSDK(NSSelectorFromString, @"isLock", r8);
    r11 = DYCallSDK(objc_opt_respondsToSelector, arg3, r10);
    if (!(r11 & 1)) goto label_0x0f1d90;
    r12 = DYMsg(objc_getClass("TKKSRuntime"), @selector(safeBoolFrom:selectors:defaultValue:), arg3, @[@"lockIconVisible", @"showLock", @"isLock", @"isPrivate", @"locked"], 0);
    goto label_0x0f1da8;

label_0x0f1d90: ;
    if (r5[0x28] != 1) goto label_0x0f1db0;
    r13 = DYMsg(arg2, @selector(containsString:), @"喜欢");

label_0x0f1da8: ;
    goto label_0x0f1db4;

label_0x0f1db0: ;
    return 0;

label_0x0f1d40: ;
label_0x0f1d7c: ;
label_0x0f1db4: ;
    return (DYVal)DYVal();
}

// [0x0f1dc8..0x0f22dc] // Refs: NSArray, NSCharacterSet, NSMutableArray, NSString
DYVal hook_or_fn_0x0f1dc8(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12, r13, r14, r15, r16;
    DYVal r17, r18, r19, r20, r21, r22, r23, r24, r25, r26, r27, r28, r29, r30, r31, r32;
    DYVal r33, r34, r35, r36, r37, r38, r39, r40, r41, r42, r43, r44, r45, r46, r47, r48;
    DYVal r49, r50;
    DYVal local_0x30, local_0x70, local_0xb0;
    DYVal stack_chk_guard, v29, v4, v5, v8;
    r1 = DYMsg(objc_getClass("NSCharacterSet"), @selector(whitespaceAndNewlineCharacterSet));
    r2 = DYMsg(arg0, @selector(stringByTrimmingCharactersInSet:), r1);
    r3 = DYMsg(r2, @selector(length));
    if (!r3) goto label_0x0f1e40;
    r4 = hook_or_fn_0x0f22dc(r2, arg1, r1, arg3);
    if (!r4) goto label_0x0f1e80;
    goto label_0x0f1e54;

label_0x0f1e40: ;
    if (stack_chk_guard != @"") goto label_0x0f22d8;
    return ((arg0 == 0) ? DYVal(@"" ) : DYVal(arg0));

label_0x0f1e80: ;
    if (!v5) goto label_0x0f1e94;
    r5 = DYMsg(r2, @selector(containsString:), @"喜欢");
    if (r5) goto label_0x0f1e34;

label_0x0f1e94: ;
    if (((arg1 >> 63) & 1)) goto label_0x0f2108;
    if (!arg2) goto label_0x0f2108;
    r6 = DYMsg(objc_getClass("TKKSRuntime"), @selector(safeObjectFrom:selectors:), arg2, @[@"segmentItems", @"segmentItemArray", @"itemModels", @"items"]);
    r7 = DYMsg(objc_getClass("NSArray"), @selector(class));
    r8 = DYCallSDK(objc_opt_isKindOfClass, r6, r7, arg2, @[@"segmentItems", @"segmentItemArray", @"itemModels", @"items"]);
    if (!(r8 & 1)) goto label_0x0f1f78;
    r9 = DYMsg(r6, @selector(count));
    if (arg1 >= r9) goto label_0x0f1f78;
    r10 = DYMsg(r6, @selector(objectAtIndexedSubscript:), arg1);
    r11 = hook_or_fn_0x0f2334(r10, r7, arg1, @[@"segmentItems", @"segmentItemArray", @"itemModels", @"items"]);
    r12 = DYMsg(r11, @selector(length));
    if (!r12) goto label_0x0f1f6c;
    r13 = DYMsg(r11, @selector(hasPrefix:), r2);
    if (!r13) goto label_0x0f1f34;
    goto label_0x0f1f60;

label_0x0f1f34: ;
    r14 = hook_or_fn_0x0f2468(r11);
    if (!r14) goto label_0x0f1f6c;
    r15 = DYMsg(objc_getClass("NSString"), @selector(stringWithFormat:), @"%@ %@");
    goto label_0x0f2274;

label_0x0f1f78: ;
    r16 = DYCallSDK(NSSelectorFromString, @"segmentItemViewAtIndex:");
    r17 = DYCallSDK(objc_opt_respondsToSelector, arg2, r16);
    if (!(r17 & 1)) goto label_0x0f20a4;
    r18 = DYMsg(arg2, r16, arg1);
    r19 = DYMsg(objc_getClass("UIView"), @selector(class));
    r20 = DYCallSDK(objc_opt_isKindOfClass, r18, r19, arg1);
    if (!(r20 & 1)) goto label_0x0f20b0;
    r21 = DYMsg(objc_getClass("NSMutableArray"), @selector(array));
    r22 = hook_or_fn_0x0f1b7c(r18, r21, 5, 1);
    r23 = DYMsg(r21, @selector(countByEnumeratingWithState:objects:count:), &local_0x70, (v29 - 0xe0), 16);
    if (!r23) goto label_0x0f2044;

label_0x0f1ffc: ;
    if ((*DYVal(v8)) == @selector(iconOnlyMode)) goto label_0x0f200c;
    r24 = DYCallSDK(objc_enumerationMutation, r21);

label_0x0f200c: ;
    r25 = DYMsg(v8[0], @selector(hasPrefix:), r2);
    if (!r25) goto label_0x0f202c;
    r26 = hook_or_fn_0x0f22dc(v8[0], r2);
    if ((r26 & 1)) goto label_0x0f20b8;
    if ((0 + 1) < r23) goto label_0x0f2000;
    r27 = DYMsg(r21, @selector(countByEnumeratingWithState:objects:count:), &local_0x70, (v29 - 0xe0), 16);
    if (r27) goto label_0x0f1ffc;
    r28 = DYMsg(r21, @selector(countByEnumeratingWithState:objects:count:), &local_0x30, &local_0xb0, 16);
    if (!r28) goto label_0x0f209c;

label_0x0f2064: ;
    if ((*DYVal(v8)) == (*DYVal(v8))) goto label_0x0f2074;
    r29 = DYCallSDK(objc_enumerationMutation, r21);

label_0x0f2074: ;
    r30 = hook_or_fn_0x0f2468(v8[0]);
    if (r30) goto label_0x0f20c8;
    if ((0 + 1) < r28) goto label_0x0f2068;
    r31 = DYMsg(r21, @selector(countByEnumeratingWithState:objects:count:), &local_0x30, &local_0xb0, 16);
    if (r31) goto label_0x0f2064;

label_0x0f209c: ;
    goto label_0x0f20c0;
    goto label_0x0f2108;

label_0x0f20b0: ;
    goto label_0x0f20f8;

label_0x0f20c0: ;
    goto label_0x0f20ec;

label_0x0f20c8: ;
    r32 = DYMsg(objc_getClass("NSString"), @selector(stringWithFormat:), @"%@ %@");

label_0x0f20f8: ;
    if (!0) goto label_0x0f1e54;

label_0x0f2108: ;
    if (((arg1 >> 63) & 1)) goto label_0x0f21b0;
    if (!arg3) goto label_0x0f21b0;
    r33 = DYMsg(objc_getClass("TKKSRuntime"), @selector(safeObjectFrom:selectors:), arg3, @[@"tabArray"]);
    r34 = DYMsg(objc_getClass("NSArray"), @selector(class));
    r35 = DYCallSDK(objc_opt_isKindOfClass, r33, r34, arg3, @[@"tabArray"]);
    if (!(r35 & 1)) goto label_0x0f21a8;
    r36 = DYMsg(r33, @selector(count));
    if (arg1 >= r36) goto label_0x0f21a8;
    r37 = DYMsg(r33, @selector(objectAtIndexedSubscript:), arg1);
    r38 = hook_or_fn_0x0f2334(r37, r34, arg1, @[@"tabArray"]);
    r39 = DYMsg(r38, @selector(length));
    if (!r39) goto label_0x0f227c;
    r40 = DYMsg(r38, @selector(hasPrefix:), r2);
    if (!r40) goto label_0x0f2288;
    goto label_0x0f22bc;

label_0x0f21b0: ;
    if (!v4) goto label_0x0f1e34;
    r41 = DYMsg(r2, @selector(isEqualToString:), @"作品");
    if (!r41) goto label_0x0f2214;
    r42 = DYMsg(objc_getClass("TKKSRuntime"), @selector(safeBoolFrom:selectors:defaultValue:), v4, @[@"hideHerPostCount", @"shouldHideTabNum"], 0);
    if ((r42 & 1)) goto label_0x0f1e34;
    r43 = DYMsg(objc_getClass("TKKSRuntime"), @selector(safeIntegerFrom:selectors:defaultValue:), v4, @[@"awemeCount", @"totalAwemeCount", @"postCount", @"workCount"], -1);
    if (r43 > 0) goto label_0x0f2244;
    if (r43) goto label_0x0f1e34;
    r44 = DYMsg(objc_getClass("TKKSRuntime"), @selector(safeBoolFrom:selectors:defaultValue:), v4, @[@"hasAwemeCount"], 0);
    if (!r44) goto label_0x0f1e34;
    goto label_0x0f2244;

label_0x0f2214: ;
    if ((r11 & 1)) goto label_0x0f1e34;
    r45 = DYMsg(r2, @selector(isEqualToString:), @"喜欢");
    if (!r45) goto label_0x0f1e34;
    r46 = DYMsg(objc_getClass("TKKSRuntime"), @selector(safeIntegerFrom:selectors:defaultValue:), v4, @[@"favoritingCount"], -1);
    if (r46 < 1) goto label_0x0f1e34;

label_0x0f2244: ;
    r47 = hook_or_fn_0x0f1ae8();
    r48 = DYMsg(r38[0xb88], @selector(stringWithFormat:), @"%@ %@");

label_0x0f2274: ;
    goto label_0x0f1e54;
    goto label_0x0f22bc;

label_0x0f2288: ;
    r49 = hook_or_fn_0x0f2468(r47);
    if (!r49) goto label_0x0f22b8;
    r50 = DYMsg(objc_getClass("NSString"), @selector(stringWithFormat:), @"%@ %@");
    goto label_0x0f22bc;
    if (!1) goto label_0x0f1e54;
    goto label_0x0f21b0;

label_0x0f22d8: ;

label_0x0f1e34: ;
label_0x0f1e54: ;
label_0x0f1f60: ;
label_0x0f1f6c: ;
label_0x0f2000: ;
label_0x0f202c: ;
label_0x0f2044: ;
label_0x0f2068: ;
label_0x0f20a4: ;
label_0x0f20b8: ;
label_0x0f20ec: ;
label_0x0f21a8: ;
label_0x0f227c: ;
label_0x0f22b8: ;
label_0x0f22bc: ;
    return (DYVal)DYVal();
}

// [0x0f22dc..0x0f2334] // Refs: NSCharacterSet
DYVal hook_or_fn_0x0f22dc(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3;
    r1 = DYMsg(arg0, @selector(length));
    if (!r1) goto label_0x0f2320;
    r2 = DYMsg(objc_getClass("NSCharacterSet"), @selector(decimalDigitCharacterSet));
    r3 = DYMsg(arg0, @selector(rangeOfCharacterFromSet:), r2);
    goto label_0x0f2324;

label_0x0f2320: ;
    return 0;

label_0x0f2324: ;
    return (DYVal)DYVal();
}

// [0x0f2334..0x0f2468] // Refs: NSCharacterSet, TKKSRuntime
DYVal hook_or_fn_0x0f2334(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10;
    if (!arg0) goto label_0x0f23b8;
    r1 = DYMsg(objc_getClass("TKKSRuntime"), @selector(safeStringFrom:selectors:), arg0, @[@"title", @"selectedTitle", @"backupTitle", @"text", @"displayTitle"]);
    r2 = DYMsg(objc_getClass("NSCharacterSet"), @selector(whitespaceAndNewlineCharacterSet));
    r3 = DYMsg(r1, @selector(stringByTrimmingCharactersInSet:), r2);
    r4 = hook_or_fn_0x0f22dc(r3, arg1, r2, @[@"title", @"selectedTitle", @"backupTitle", @"text", @"displayTitle"]);
    if (!r4) goto label_0x0f23c0;
    goto label_0x0f2454;

label_0x0f23b8: ;
    goto label_0x0f2458;

label_0x0f23c0: ;
    r5 = DYMsg(objc_getClass("TKKSRuntime"), @selector(safeStringFrom:selectors:), arg0, @[@"countString", @"tabCountText", @"subTitle", @"subtitle", @"numText", @"badgeText"]);
    r6 = DYMsg(objc_getClass("NSCharacterSet"), @selector(whitespaceAndNewlineCharacterSet));
    r7 = DYMsg(r5, @selector(stringByTrimmingCharactersInSet:), r6);
    r8 = hook_or_fn_0x0f2468(r7, r6, @[@"countString", @"tabCountText", @"subTitle", @"subtitle", @"numText", @"badgeText"]);
    if (!r8) goto label_0x0f2420;
    goto label_0x0f2450;

label_0x0f2420: ;
    r9 = DYMsg(objc_getClass("TKKSRuntime"), @selector(safeIntegerFrom:selectors:defaultValue:), arg0, @[@"tabCount", @"count", @"tabNumber", @"tabNum"], -1);
    if (r9 < 1) goto label_0x0f244c;
    r10 = hook_or_fn_0x0f1ae8(r9, arg0, @[@"tabCount", @"count", @"tabNumber", @"tabNum"]);
    goto label_0x0f2450;

label_0x0f244c: ;
    return 0;

label_0x0f2450: ;
label_0x0f2454: ;
label_0x0f2458: ;
    return (DYVal)DYVal();
}

// [0x0f2468..0x0f24f4] // Refs: NSCharacterSet
DYVal hook_or_fn_0x0f2468(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6;
    r1 = DYMsg(arg0, @selector(length));
    if (!r1) goto label_0x0f249c;
    r2 = DYMsg(arg0, @selector(length));
    if (r2 > 12) goto label_0x0f249c;
    r3 = DYMsg(arg0, @selector(characterAtIndex:), 0);
    if ((r3 - 0x3a) >= -10) goto label_0x0f24b0;

label_0x0f249c: ;
    return 0;
    r4 = DYMsg(objc_getClass("NSCharacterSet"), @selector(characterSetWithCharactersInString:), @"0123456789.,万亿wWkK+");
    r5 = DYMsg(r4, @selector(invertedSet));
    r6 = DYMsg(arg0, @selector(rangeOfCharacterFromSet:), r5);
    goto label_0x0f24a0;

label_0x0f24a0: ;
label_0x0f24b0: ;
    return (DYVal)DYVal();
}

// [0x0f24f4..0x0f25cc]
DYVal hook_or_fn_0x0f24f4(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12;
    DYVal v30;
    r1 = DYMsg(arg1, @selector(length));
    if (!r1) goto label_0x0f25c0;
    r2 = (arg0[0x28][0x10])(arg0[0x28], arg1, v30, arg3);
    r3 = DYMsg(arg0[0x20], @selector(count));
    if (0 >= r3) goto label_0x0f25b8;
    r4 = DYMsg(arg0[0x20], @selector(objectAtIndexedSubscript:), 0);
    r5 = DYMsg(r4, @selector(isEqualToString:), arg1);
    if ((r5 & 1)) goto label_0x0f2590;
    r6 = DYMsg(r2, @selector(length));
    if (!r6) goto label_0x0f2584;
    r7 = (arg0[0x28][0x10])(arg0[0x28], r4, arg1, arg3);
    r8 = DYMsg(r7, @selector(isEqualToString:), r2);
    if (r8) goto label_0x0f2590;
    goto label_0x0f252c;
    r9 = DYMsg(arg1, @selector(length));
    r10 = DYMsg(r4, @selector(length));
    if (r9 >= r10) goto label_0x0f25b0;
    r11 = DYMsg(arg0[0x20], @selector(setObject:atIndexedSubscript:), arg1, (0 + 1));
    goto label_0x0f25bc;
    r12 = DYMsg(r4, @selector(addObject:), arg1);

label_0x0f25c0: ;
    return arg1;

label_0x0f252c: ;
label_0x0f2584: ;
label_0x0f2590: ;
label_0x0f25b0: ;
label_0x0f25b8: ;
label_0x0f25bc: ;
    return (DYVal)DYVal();
}

// [0x0f25cc..0x0f26c0] // GlobalBlock struct @ 0x73d968
DYVal __global_block_invoke_0x0f25cc(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10;
    DYVal local_0x0, local_0x48;
    DYVal stack_chk_guard, v8;
    r1 = DYMsg(arg1, @selector(length));
    if (r1 > 2) goto label_0x0f260c;
    goto label_0x0f26a4;
    r2 = DYMsg(@[@"特别行政区", @"自治区", @"省", @"市"], @selector(countByEnumeratingWithState:objects:count:), &local_0x0, &local_0x48, 16);
    if (!r2) goto label_0x0f2674;

label_0x0f262c: ;
    if ((*DYVal(v8)) == g_data_0x752ee8) goto label_0x0f263c;
    r3 = DYCallSDK(objc_enumerationMutation, @[@"特别行政区", @"自治区", @"省", @"市"]);
    r4 = DYMsg(arg1, @selector(hasSuffix:), (*DYVal(v8))[0]);
    if (!r4) goto label_0x0f2660;
    r5 = DYMsg(arg1, @selector(length));
    r6 = DYMsg((*DYVal(v8))[0], @selector(length));
    if (r5 hi (r6 + 1)) goto label_0x0f2680;
    if ((0 + 1) < r2) goto label_0x0f2630;
    r7 = DYMsg(@[@"特别行政区", @"自治区", @"省", @"市"], @selector(countByEnumeratingWithState:objects:count:), &local_0x0, &local_0x48, 16);
    if (r7) goto label_0x0f262c;
    goto label_0x0f26a4;
    r8 = DYMsg(arg1, @selector(length));
    r9 = DYMsg((*DYVal(v8))[0], @selector(length));
    r10 = DYMsg(arg1, @selector(substringToIndex:), (r8 - r9));
    if (stack_chk_guard != (r6 + 1)) goto label_0x0f26bc;
    return r10;

label_0x0f26bc: ;

label_0x0f260c: ;
label_0x0f2630: ;
label_0x0f263c: ;
label_0x0f2660: ;
label_0x0f2674: ;
label_0x0f2680: ;
label_0x0f26a4: ;
    return (DYVal)DYVal();
}

// [0x0f26c0..0x0f27ac] // Refs: NSCharacterSet
DYVal hook_or_fn_0x0f26c0(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12, r13;
    r1 = DYMsg(objc_getClass("NSCharacterSet"), @selector(whitespaceAndNewlineCharacterSet));
    r2 = DYMsg(arg1, @selector(stringByTrimmingCharactersInSet:), r1);
    r3 = DYMsg(r2, @selector(length));
    if (!r3) goto label_0x0f27a0;
    r4 = DYMsg(r2, @selector(length));
    if (r4 > 28) goto label_0x0f27a0;
    r5 = DYMsg(r2, @selector(containsString:), @"添加");
    if ((r5 & 1)) goto label_0x0f27a0;
    r6 = DYMsg(r2, @selector(containsString:), @"填写");
    if ((r6 & 1)) goto label_0x0f27a0;
    r7 = DYMsg(r2, @selector(containsString:), @"编辑");
    if ((r7 & 1)) goto label_0x0f27a0;
    r8 = DYMsg(r2, @selector(containsString:), @"完善");
    if ((r8 & 1)) goto label_0x0f27a0;
    r9 = DYMsg(r2, @selector(isEqualToString:), @"更多");
    if ((r9 & 1)) goto label_0x0f27a0;
    r10 = DYMsg(r2, @selector(isEqualToString:), @"展开");
    if ((r10 & 1)) goto label_0x0f27a0;
    r11 = DYMsg(r2, @selector(isEqualToString:), @"收起");
    if ((r11 & 1)) goto label_0x0f27a0;
    r12 = DYMsg(arg0[0x20], @selector(containsObject:), r2);
    if ((r12 & 1)) goto label_0x0f27a0;
    r13 = DYMsg(arg0[0x20], @selector(addObject:), r2);

label_0x0f27a0: ;
    return r2;
}

// [0x0f27ac..0x0f27dc]
DYVal hook_or_fn_0x0f27ac(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2;
    r1 = DYMsg(*(arg0 + 0x20), @selector(setRefreshScheduled:), 0);
    r2 = DYMsg(*(arg0 + 0x20), @selector(refreshAllDetailUI));
    return *(arg0 + 0x20);
}

// [0x0f642c..0x0f6460]
DYVal hook_or_fn_0x0f642c(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1;
    DYVal v19;
    r1 = DYMsg(arg0, @selector(array));
    return (v19[0x10])(v19, r1, arg2, arg3);
    return r1;
}

// [0x0f6460..0x0f64b0]
DYVal hook_or_fn_0x0f6460(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4;
    DYVal v0, v2;
    r1 = DYMsg(arg0[0x20], @selector(containsObject:), arg0[0x28]);
    if (!r1) goto label_0x0f648c;
    r2 = DYMsg(r1, @selector(removeObject:), arg0[0x28]);
    goto label_0x0f6490;

label_0x0f648c: ;
    r3 = DYMsg(v0, @selector(addObject:), v2);
    r4 = DYMsg(arg0[0x20], @selector(array));
    return (arg0[0x30][0x10])(arg0[0x30], r4);
    return r4;

label_0x0f6490: ;
    return (DYVal)DYVal();
}

// [0x0f64b0..0x0f64b8]
DYVal hook_or_fn_0x0f64b0(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    return (arg0[0x20][0x10])(arg0[0x20], 0, arg0[0x20][0x10], arg3);
}

// [0x0f64b8..0x0f64bc]
DYVal hook_or_fn_0x0f64b8(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal v8;
    return (v8[0x10])(v8, arg1, v8[0x10], arg3);
}

// [0x0f64bc..0x0f651c] // Keys: tkks.cards.orbitSids.v1 | Refs: NSUserDefaults
DYVal hook_or_fn_0x0f64bc(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3;
    DYVal v1;
    r1 = DYMsg(objc_getClass("NSUserDefaults"), @selector(standardUserDefaults));
    r2 = DYMsg(r1, @selector(setObject:forKey:), ((arg1 == 0) ? DYVal(NSArray0__struct ) : DYVal(arg1)), @"tkks.cards.orbitSids.v1");
    r3 = DYMsg(*(arg0 + 0x20), @selector(scheduleDebouncedBroadcastForce:), 1);
    return *(arg0 + 0x20);
}

// [0x0f651c..0x0f6694] // Refs: NSCharacterSet, NSString
DYVal hook_or_fn_0x0f651c(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11;
    DYVal local_0x8;
    r1 = DYMsg(arg0[0x20], @selector(textFields));
    r2 = DYMsg(r1, @selector(firstObject));
    r3 = DYMsg(r2, @selector(text));
    r4 = DYMsg(objc_getClass("NSCharacterSet"), @selector(whitespaceAndNewlineCharacterSet));
    r5 = DYMsg(r3, @selector(stringByTrimmingCharactersInSet:), r4);
    r6 = DYMsg(r5, @selector(length));
    if (r6) goto label_0x0f65b0;

label_0x0f65b0: ;
    r7 = DYCallSDK(arc4random_uniform, 0xf423f);
    r8 = DYMsg(objc_getClass("NSString"), @selector(stringWithFormat:), @"cg_%u");
    r9 = DYMsg(objc_getClass("NSString"), @selector(stringWithFormat:), @"选择「%@」成员");
    r10 = DYMsg(*(arg0 + 0x30), @selector(presentMultiFriendPickerFromViewController:title:initialSids:completion:), arg0[0x28], r9, NSArray0__struct, &local_0x8);
    return arg1;
    r11 = __Unwind_Resume(arg1, (arg0 + 0x30), arg0[0x28], r9);
    return (DYVal)DYVal();
}

// [0x0f6694..0x0f6784] // Keys: tkks.cards.customGroups.v1 | Refs: NSDictionary, NSUserDefaults
DYVal hook_or_fn_0x0f6694(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6, r7;
    DYVal local_0x28, local_0x8;
    DYVal stack_chk_guard, v1;
    r1 = DYMsg(*(arg0 + 0x30), @selector(customGroups));
    r2 = DYMsg(r1, @selector(mutableCopy));
    r3 = DYMsg(objc_getClass("NSDictionary"), @selector(dictionaryWithObjects:forKeys:count:), &local_0x28, &local_0x8, 4);
    r4 = DYMsg(r2, @selector(addObject:), r3);
    r5 = DYMsg(objc_getClass("NSUserDefaults"), @selector(standardUserDefaults));
    r6 = DYMsg(r5, @selector(setObject:forKey:), r2, @"tkks.cards.customGroups.v1");
    r7 = DYMsg(*(arg0 + 0x30), @selector(selectGroupId:), arg0[0x20]);
    if (stack_chk_guard != @selector(iconOnlyMode)) goto label_0x0f6780;
    return r2;

label_0x0f6780: ;
    return (DYVal)DYVal();
}

// [0x0f6784..0x0f6794] // GlobalBlock struct @ 0x73dc58
DYVal __global_block_invoke_0x0f6784(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    return DYMsg(arg1, @selector(setPlaceholder:), @"如：挚友 / 家人 / 工作");
}

// [0x0f6794..0x0f67e8] // Refs: NSNotificationCenter
DYVal hook_or_fn_0x0f6794(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3;
    r1 = DYMsg(*(arg0 + 0x20), @selector(setPendingDebounceBlock:), 0);
    r2 = DYMsg(objc_getClass("NSNotificationCenter"), @selector(defaultCenter));
    r3 = DYMsg(r2, @selector(postNotificationName:object:), @"TKKSCardDataBusDidUpdateNotification", *(arg0 + 0x20));
    return r2;
}

// [0x0f67e8..0x0f6890] // GlobalBlock struct @ 0x73dc38
DYVal __global_block_invoke_0x0f67e8(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5;
    r1 = DYMsg(arg1, @selector(nativeIndexPath));
    r2 = DYMsg(arg2, @selector(nativeIndexPath));
    if (!r1) goto label_0x0f6868;
    if (!r2) goto label_0x0f6878;
    r3 = DYMsg(arg1, @selector(nativeIndexPath));
    r4 = DYMsg(arg2, @selector(nativeIndexPath));
    r5 = DYMsg(r3, @selector(compare:), r4);
    goto label_0x0f6870;

label_0x0f6868: ;
    goto label_0x0f687c;

label_0x0f6878: ;
    return -1;

label_0x0f6870: ;
label_0x0f687c: ;
    return (DYVal)DYVal();
}

// [0x0f6890..0x0f68cc] // Refs: NSNotificationCenter
DYVal hook_or_fn_0x0f6890(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2;
    r1 = DYMsg(objc_getClass("NSNotificationCenter"), @selector(defaultCenter));
    r2 = DYMsg(r1, @selector(postNotificationName:object:), @"TKKSCardActiveGroupDidChangeNotification", arg0[0x20]);
    return r1;
}

// [0x0f68cc..0x0f68f0]
DYVal hook_or_fn_0x0f68cc(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1;
    r1 = DYMsg(*(arg0 + 0x20), @selector(scheduleDebouncedBroadcastForce:), 1);
    return *(arg0 + 0x20);
}

#pragma mark - @implementation TKKSCardDataBus

@implementation TKKSCardDataBus

// [0x0f27dc..0x0f2914]
- (id)init {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9;
    DYVal local_0x0, local_0x28;
    r1 = DYMsgSuper(self, class_getSuperclass(objc_getClass("TKKSCardDataBus")), @selector(init));
    if (!r1) goto label_0x0f28f4;
    *(r1 + 0x18) = NSArray0__struct;
    *(r1 + 0x20) = NSDictionary0__struct;
    *(r1 + 0x10) = NSDictionary0__struct;
    *(r1 + 0x28) = NSArray0__struct;
    *(r1 + 0x30) = NSArray0__struct;
    r2 = DYMsg(DYMsg(objc_getClass("TKKSMessageStore"), @selector(alloc)), @selector(init));
    r3 = DYMsg(r1, @selector(ingestMessageStore:), r2);
    r4 = DYMsg(objc_getClass("UIDevice"), @selector(currentDevice));
    r5 = DYMsg(r4, @selector(setBatteryMonitoringEnabled:), 1);
    *&local_0x28 = /* weak */ r1;
    r6 = DYMsg(objc_getClass("NSNotificationCenter"), @selector(defaultCenter));
    r7 = DYMsg(objc_getClass("NSOperationQueue"), @selector(mainQueue));
    r8 = DYMsg(r6, @selector(addObserverForName:object:queue:usingBlock:), @"TKKSMusicPlayerStateDidChangeNotification", 0, r7, &local_0x0);
    *(r1 + 0x40) = r8;

label_0x0f28f4: ;
    return r1;
    goto label_0x0f290c;
    r9 = __Unwind_Resume((&local_0x0 + 0x20));

label_0x0f290c: ;
    return (id)DYVal();
}

// [0x0f2914..0x0f2970]
- (void)dealloc {
    DYVal r1, r2, r3;
    if (!self[0x40]) goto label_0x0f2950;
    r1 = DYMsg(objc_getClass("NSNotificationCenter"), @selector(defaultCenter));
    r2 = DYMsg(r1, @selector(removeObserver:), self[0x40]);

label_0x0f2950: ;
    r3 = DYMsgSuper(self, class_getSuperclass(objc_getClass("TKKSCardDataBus")), @selector(dealloc));
    return;
}

// [0x0f2970..0x0f29c8] // Keys: tkks.cards.activeGroupId.v1
- (id)activeGroupId {
    DYVal r1, r2, r3;
    DYVal v1;
    r1 = DYMsg(objc_getClass("NSUserDefaults"), @selector(standardUserDefaults));
    r2 = DYMsg(r1, @selector(stringForKey:), @"tkks.cards.activeGroupId.v1");
    r3 = DYMsg(r2, @selector(length));
    return ((r3 == 0) ? DYVal(@"all" ) : DYVal(r2));
}

// [0x0f29c8..0x0f2a2c] // Keys: tkks.cards.syncGroupToList.v1
- (BOOL)syncGroupToList {
    DYVal r1, r2, r3;
    DYVal v1;
    r1 = DYMsg(objc_getClass("NSUserDefaults"), @selector(standardUserDefaults));
    r2 = DYMsg(r1, @selector(objectForKey:), @"tkks.cards.syncGroupToList.v1");
    if (!r2) goto label_0x0f2a18;
    r3 = DYMsg(r1, @selector(boolForKey:), @"tkks.cards.syncGroupToList.v1");
    goto label_0x0f2a1c;

label_0x0f2a18: ;
    return 1;

label_0x0f2a1c: ;
    return (BOOL)DYVal();
}

// [0x0f2a2c..0x0f2a90] // Keys: tkks.cards.syncGroupToList.v1
- (void)setSyncGroupToList:(BOOL)syncGroupToList {
    DYVal r1, r2, r3, r4;
    DYVal v1;
    r1 = DYMsg(objc_getClass("NSUserDefaults"), @selector(standardUserDefaults));
    r2 = DYMsg(r1, @selector(setBool:forKey:), syncGroupToList, @"tkks.cards.syncGroupToList.v1");
    r3 = DYMsg(objc_getClass("NSNotificationCenter"), @selector(defaultCenter));
    r4 = DYMsg(r3, @selector(postNotificationName:object:), @"TKKSCardActiveGroupDidChangeNotification", self);
    return;
}

// [0x0f2a90..0x0f2ae8] // Keys: tkks.cards.customGroups.v1
- (id)customGroups {
    DYVal r1, r2, r3, r4;
    DYVal cond, v1;
    r1 = DYMsg(objc_getClass("NSUserDefaults"), @selector(standardUserDefaults));
    r2 = DYMsg(r1, @selector(arrayForKey:), @"tkks.cards.customGroups.v1");
    r3 = DYMsg(objc_getClass("NSArray"), @selector(class));
    r4 = DYCallSDK(objc_opt_isKindOfClass, r2, r3, @"tkks.cards.customGroups.v1");
    return ((cond != 0) ? DYVal(r2 ) : DYVal(NSArray0__struct));
}

// [0x0f2ae8..0x0f2b40] // Keys: tkks.cards.orbitSids.v1
- (id)orbitSids {
    DYVal r1, r2, r3, r4;
    DYVal cond, v1;
    r1 = DYMsg(objc_getClass("NSUserDefaults"), @selector(standardUserDefaults));
    r2 = DYMsg(r1, @selector(arrayForKey:), @"tkks.cards.orbitSids.v1");
    r3 = DYMsg(objc_getClass("NSArray"), @selector(class));
    r4 = DYCallSDK(objc_opt_isKindOfClass, r2, r3, @"tkks.cards.orbitSids.v1");
    return ((cond != 0) ? DYVal(r2 ) : DYVal(NSArray0__struct));
}

// [0x0f2b40..0x0f2cc8]
- (id)activeCustomGroupSidSet {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12, r13, r14, r15, r16;
    DYVal r17, r18;
    DYVal local_0x0, local_0x40;
    DYVal stack_chk_guard, v8;
    r1 = DYMsg(self, @selector(syncGroupToList));
    if (!r1) goto label_0x0f2bc4;
    r2 = DYMsg(self, @selector(activeGroupId));
    r3 = DYMsg(r2, @selector(length));
    if (!r3) goto label_0x0f2bb8;
    r4 = DYMsg(r2, @selector(isEqualToString:), @"all");
    if ((r4 & 1)) goto label_0x0f2bb8;
    r5 = DYMsg(r2, @selector(isEqualToString:), @"unread");
    if ((r5 & 1)) goto label_0x0f2bb8;
    r6 = DYMsg(r2, @selector(isEqualToString:), @"pinned");
    if ((r6 & 1)) goto label_0x0f2bb8;
    r7 = DYMsg(r2, @selector(isEqualToString:), @"group");
    if (!(r7 & 1)) goto label_0x0f2bdc;

label_0x0f2bb8: ;
    goto label_0x0f2bc8;

label_0x0f2bc4: ;
    if (stack_chk_guard != v8) goto label_0x0f2cc4;
    return 0;
    r8 = DYMsg(self, @selector(customGroups));
    r9 = DYMsg(r8, @selector(countByEnumeratingWithState:objects:count:), &local_0x0, &local_0x40, 16);
    if (!r9) goto label_0x0f2c80;

label_0x0f2c04: ;
    if ((*DYVal(v8)) == (*DYVal(v8))) goto label_0x0f2c14;
    r10 = DYCallSDK(objc_enumerationMutation, r8);

label_0x0f2c14: ;
    r11 = DYMsg(v8[0], @selector(objectForKeyedSubscript:), @"id");
    r12 = DYMsg(r11, @selector(isEqualToString:), r2);
    if (!(r12 & 1)) goto label_0x0f2c68;
    r13 = DYMsg(v8[0], @selector(objectForKeyedSubscript:), @"sids");
    r14 = DYMsg(objc_getClass("NSArray"), @selector(class));
    r15 = DYCallSDK(objc_opt_isKindOfClass, r13, r14, @"sids");
    if ((r15 & 1)) goto label_0x0f2c88;
    goto label_0x0f2c6c;
    if ((0 + 1) < r9) goto label_0x0f2c08;
    r16 = DYMsg(r8, @selector(countByEnumeratingWithState:objects:count:), &local_0x0, &local_0x40, 16);
    if (r16) goto label_0x0f2c04;

label_0x0f2c80: ;
    goto label_0x0f2cbc;

label_0x0f2c88: ;
    r17 = DYMsg(v8[0], @selector(objectForKeyedSubscript:), @"sids");
    r18 = DYMsg(objc_getClass("NSSet"), @selector(setWithArray:), r17);
    goto label_0x0f2bbc;

label_0x0f2cc4: ;

label_0x0f2bbc: ;
label_0x0f2bc8: ;
label_0x0f2bdc: ;
label_0x0f2c08: ;
label_0x0f2c68: ;
label_0x0f2c6c: ;
label_0x0f2cbc: ;
    return (id)DYVal();
}

// [0x0f2cc8..0x0f2d58] // Keys: tkks.cards.activeGroupId.v1
- (void)selectGroupId:(id)selectGroupId {
    DYVal r1, r2, r3, r4, r5;
    DYVal local_0x8;
    DYVal v1;
    r1 = DYMsg(selectGroupId, @selector(length));
    r2 = DYMsg(objc_getClass("NSUserDefaults"), @selector(standardUserDefaults));
    r3 = DYMsg(r2, @selector(setObject:forKey:), ((r1 == 0) ? DYVal(@"all" ) : DYVal(selectGroupId)), @"tkks.cards.activeGroupId.v1");
    r4 = DYMsg(self, @selector(scheduleDebouncedBroadcastForce:), 1);
    r5 = DYCallSDK(dispatch_async, dispatch_main_q, &local_0x8, 1, @"tkks.cards.activeGroupId.v1");
    return;
}

// [0x0f2d58..0x0f41a4]
- (void)ingestMessageStore:(id)ingestMessageStore {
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
    DYVal r193, r194, r195, r196, r197, r198, r199, r200, r201, r202, r203, r204, r205, r206, r207;
    DYVal local_0x100, local_0x140, local_0x180, local_0x1c0, local_0x200, local_0x240, local_0x280, local_0x2a0, local_0x320, local_0x3a0, local_0x438, local_0x4d0;
    DYVal local_0x550, local_0x5d0, local_0x658, local_0x6e0;
    DYVal stack_chk_guard, v2, v29, v8;
    if (!ingestMessageStore) goto label_0x0f4188;
    r1 = DYMsg(ingestMessageStore, @selector(allItems));
    r2 = DYMsg(((r1 == 0) ? DYVal(NSArray0__struct ) : DYVal(r1)), @selector(count));
    if (r2 < 0x9c5) goto label_0x0f2dcc;
    r3 = DYMsg(((r1 == 0) ? DYVal(NSArray0__struct ) : DYVal(r1)), @selector(subarrayWithRange:), 0);
    r4 = DYMsg(ingestMessageStore, @selector(dailySkylightItems));
    r5 = DYMsg(self, @selector(setChatItems:), r3);
    r6 = DYMsg(objc_getClass("TKKSCardMediaServer"), @selector(shared));
    r7 = DYMsg(r3, @selector(count));
    r8 = DYMsg(objc_getClass("NSMutableDictionary"), @selector(dictionaryWithCapacity:), r7);
    r9 = DYMsg(r3, @selector(count));
    r10 = DYMsg(objc_getClass("NSMutableArray"), @selector(arrayWithCapacity:), r9);
    r11 = DYMsg(objc_getClass("NSMutableDictionary"), @selector(dictionary));
    r12 = DYMsg(self, @selector(customGroups));
    r13 = DYMsg(r12, @selector(countByEnumeratingWithState:objects:count:), &local_0x240, (v29 - 0x100), 16);
    if (!r13) goto label_0x0f3054;

label_0x0f2eb8: ;

label_0x0f2ebc: ;
    if ((*DYVal(v8)) == @selector(iconOnlyMode)) goto label_0x0f2ecc;
    r14 = DYCallSDK(objc_enumerationMutation, r12);

label_0x0f2ecc: ;
    r15 = DYMsg(v8[0], @selector(objectForKeyedSubscript:), @"id");
    r16 = DYMsg(objc_getClass("NSString"), @selector(class));
    r17 = DYCallSDK(objc_opt_isKindOfClass, r15, r16, @"id");
    if (!(r17 & 1)) goto label_0x0f302c;
    r18 = DYMsg(v8[0], @selector(objectForKeyedSubscript:), @"sids");
    r19 = DYMsg(objc_getClass("NSArray"), @selector(class));
    r20 = DYCallSDK(objc_opt_isKindOfClass, r18, r19, @"sids");
    if (!(r20 & 1)) goto label_0x0f3030;
    r21 = DYMsg(v8[0], @selector(objectForKeyedSubscript:), @"sids");
    r22 = DYMsg(r21, @selector(countByEnumeratingWithState:objects:count:), &local_0x200, &local_0x6e0, 16);
    if (!r22) goto label_0x0f3028;

label_0x0f2f64: ;

label_0x0f2f68: ;
    if ((*DYVal(v8)) == @selector(iconOnlyMode)) goto label_0x0f2f78;
    r23 = DYCallSDK(objc_enumerationMutation, r21);

label_0x0f2f78: ;
    r24 = DYMsg(objc_getClass("NSString"), @selector(class));
    r25 = DYCallSDK(objc_opt_isKindOfClass, v8[0], r24);
    if (!(r25 & 1)) goto label_0x0f2ffc;
    r26 = DYMsg(r11, @selector(objectForKeyedSubscript:), v8[0]);
    if (r26) goto label_0x0f2fc8;
    r27 = DYMsg(objc_getClass("NSMutableArray"), @selector(array));
    r28 = DYMsg(r11, @selector(setObject:forKeyedSubscript:), r27, v8[0]);
    r29 = DYMsg(r11, @selector(objectForKeyedSubscript:), v8[0]);
    r30 = DYMsg(v8[0], @selector(objectForKeyedSubscript:), @"id");
    r31 = DYMsg(r29, @selector(addObject:), r30);
    if ((0 + 1) < r22) goto label_0x0f2f68;
    r32 = DYMsg(r21, @selector(countByEnumeratingWithState:objects:count:), &local_0x200, &local_0x6e0, 16);
    if (r32) goto label_0x0f2f64;

label_0x0f3028: ;

label_0x0f3030: ;
    if ((0 + 1) < r13) goto label_0x0f2ebc;
    r33 = DYMsg(r12, @selector(countByEnumeratingWithState:objects:count:), &local_0x240, (v29 - 0x100), 16);
    if (r33) goto label_0x0f2eb8;

label_0x0f3060: ;
    r34 = DYMsg(r12, @selector(count));
    if (0 >= r34) goto label_0x0f3498;
    r35 = DYMsg(r12, @selector(objectAtIndexedSubscript:), 0);
    r36 = DYMsg(r35, @selector(identifier));
    r37 = DYMsg(r36, @selector(length));
    if (!r37) goto label_0x0f30b0;
    r38 = DYMsg(r35, @selector(identifier));
    goto label_0x0f30cc;

label_0x0f30b0: ;
    r39 = DYMsg(objc_getClass("NSString"), @selector(stringWithFormat:), @"chat_%lu");
    r40 = DYMsg(r36, @selector(setObject:forKeyedSubscript:), r35, r39);
    r41 = DYMsg(r11, @selector(objectForKeyedSubscript:), r39);
    if (!r41) goto label_0x0f30fc;
    goto label_0x0f3110;
    r42 = DYMsg(objc_getClass("NSMutableArray"), @selector(array));

label_0x0f3110: ;
    r43 = DYMsg(r35, @selector(category));
    if (r43 != 1) goto label_0x0f3134;
    r44 = DYMsg(r42, @selector(addObject:), @"group");

label_0x0f3134: ;
    r45 = DYMsg(objc_getClass("NSString"), @selector(stringWithFormat:), @"c_%@");
    r46 = DYMsg(r35, @selector(avatarURL));
    r47 = DYMsg(r35, @selector(placeholderAvatar));
    r48 = DYMsg(r35, @selector(title));
    r49 = DYMsg(r6, @selector(registerAvatarForKey:urlString:fallbackImage:displayName:), r45, r46, r47, r48);
    r50 = DYMsg(r35, @selector(title));
    r51 = DYMsg(r35, @selector(subtitle));
    r52 = DYMsg(r35, @selector(timeText));
    r53 = DYMsg(r35, @selector(hasUnreadDot));
    r54 = DYMsg(r35, @selector(unreadCount));
    r55 = DYMsg(objc_getClass("NSNumber"), @selector(numberWithInteger:), ((r52 > 0) ? DYVal(r54 ) : DYVal(r53)));
    r56 = DYMsg(r35, @selector(hasUnreadDot));
    r57 = DYMsg(objc_getClass("NSNumber"), @selector(numberWithBool:), r56);
    r58 = DYMsg(r35, @selector(isPinned));
    r59 = DYMsg(objc_getClass("NSNumber"), @selector(numberWithBool:), r58);
    r60 = DYMsg(r35, @selector(category));
    r61 = DYMsg(objc_getClass("NSNumber"), @selector(numberWithInt:), (r60 == 1));
    r62 = DYMsg(r35, @selector(category));
    r63 = DYMsg(objc_getClass("NSNumber"), @selector(numberWithInt:), (r62 == 2));
    r64 = DYMsg(r35, @selector(isMuted));
    r65 = DYMsg(objc_getClass("NSNumber"), @selector(numberWithBool:), r64);
    r66 = DYMsg(r35, @selector(streakDays));
    r67 = DYMsg(objc_getClass("NSNumber"), @selector(numberWithInteger:), r64);
    r68 = DYMsg(r35, @selector(streakText));
    r69 = DYMsg(objc_getClass("NSDictionary"), @selector(dictionaryWithObjects:forKeys:count:), &local_0x658, &local_0x5d0, 17);
    r70 = DYMsg(r10, @selector(addObject:), r69);
    goto label_0x0f3060;
    r71 = DYMsg(objc_getClass("NSMutableArray"), @selector(array));
    r72 = DYMsg(((r4 == 0) ? DYVal(NSArray0__struct ) : DYVal(r4)), @selector(countByEnumeratingWithState:objects:count:), &local_0x1c0, &local_0x550, 16);
    if (!r72) goto label_0x0f3560;

label_0x0f34d0: ;

label_0x0f34d4: ;
    if ((*DYVal(v8)) == @selector(iconOnlyMode)) goto label_0x0f34e4;
    r73 = DYCallSDK(objc_enumerationMutation, ((r4 == 0) ? DYVal(NSArray0__struct ) : DYVal(r4)));

label_0x0f34e4: ;
    r74 = DYMsg(v8[0], @selector(isDailyCreator));
    if (!r74) goto label_0x0f3508;
    goto label_0x0f3540;

label_0x0f3508: ;
    r75 = DYMsg(v8[0], @selector(isSystemShortcut));
    if ((r75 & 1)) goto label_0x0f3540;
    r76 = DYMsg(v8[0], @selector(identifier));
    r77 = DYMsg(r76, @selector(length));
    if (!r77) goto label_0x0f353c;
    r78 = DYMsg(r71, @selector(addObject:), v8[0]);

label_0x0f353c: ;
    if ((0 + 1) < r72) goto label_0x0f34d4;
    r79 = DYMsg(((r4 == 0) ? DYVal(NSArray0__struct ) : DYVal(r4)), @selector(countByEnumeratingWithState:objects:count:), &local_0x1c0, &local_0x550, 16);
    if (r79) goto label_0x0f34d0;
    goto label_0x0f3564;

label_0x0f3560: ;
    r80 = DYMsg(r71, @selector(sortWithOptions:usingComparator:), 16, __global_block_0x0f67e8);
    if (0) goto label_0x0f359c;
    r81 = DYMsg(self, @selector(fallbackDailyCreator));
    r82 = DYMsg(r71, @selector(insertObject:atIndex:), r81, 0);
    if (0) goto label_0x0f35b0;

label_0x0f35b0: ;
    r83 = DYMsg(objc_getClass("NSMutableDictionary"), @selector(dictionary));
    r84 = DYMsg(r71, @selector(count));
    r85 = DYMsg(objc_getClass("NSMutableArray"), @selector(arrayWithCapacity:), r84);
    r86 = DYMsg(r71, @selector(countByEnumeratingWithState:objects:count:), &local_0x180, &local_0x4d0, 16);
    if (!r86) goto label_0x0f3e40;

label_0x0f3610: ;

label_0x0f3618: ;
    if ((*DYVal(v8)) == @selector(iconOnlyMode)) goto label_0x0f3628;
    r87 = DYCallSDK(objc_enumerationMutation, r71);

label_0x0f3628: ;
    r88 = DYMsg(v8[0], @selector(nativeIndexPath));
    if (!r88) goto label_0x0f3674;
    r89 = DYMsg(r88, @selector(section));
    r90 = DYMsg(r88, @selector(item));
    r91 = DYMsg(objc_getClass("NSString"), @selector(stringWithFormat:), @"sky:%ld:%ld");
    goto label_0x0f3684;

label_0x0f3674: ;
    r92 = DYMsg(v8[0], @selector(dailyActionID));
    r93 = DYMsg(r92, @selector(length));
    if (!r93) goto label_0x0f3dd8;
    r94 = DYMsg(r83, @selector(objectForKeyedSubscript:), r92);
    if (r94) goto label_0x0f3dd8;
    r95 = DYMsg(v8[0], @selector(externalDailyTarget));
    r96 = DYMsg(r83, @selector(setObject:forKeyedSubscript:), r95, r92);
    r97 = DYMsg(v8[0], @selector(dailyActionID));
    r98 = DYMsg(r83, @selector(setObject:forKeyedSubscript:), r95, r97);
    if (!r88) goto label_0x0f3730;
    r99 = DYMsg(r88, @selector(section));
    if (r99) goto label_0x0f3730;
    r100 = DYMsg(r88, @selector(item));
    r101 = DYMsg(objc_getClass("NSString"), @selector(stringWithFormat:), @"sky:%ld");
    r102 = DYMsg(r101, @selector(setObject:forKeyedSubscript:), @"sky:%ld", r101);
    r103 = DYMsg(v8[0], @selector(isDailyCreator));
    if (!r103) goto label_0x0f3774;
    r104 = DYMsg(v8[0], @selector(avatarURL));
    r105 = DYMsg(r104, @selector(length));
    if (!r105) goto label_0x0f3758;
    goto label_0x0f3774;

label_0x0f3758: ;
    r106 = DYMsg(v8[0], @selector(fallbackImage));
    if (!r106) goto label_0x0f3dec;
    r107 = DYMsg(v8[0], @selector(avatarURL));
    r108 = DYMsg(r107, @selector(length));
    if (!r108) goto label_0x0f37a8;
    r109 = DYMsg(v8[0], @selector(avatarURL));
    goto label_0x0f37dc;

label_0x0f37a8: ;
    r110 = DYMsg(v8[0], @selector(fallbackImage));
    r111 = DYMsg(objc_getClass("NSString"), @selector(stringWithFormat:), @"local:%p");
    r112 = DYMsg(v8[0], @selector(identifier));
    r113 = DYMsg(r112, @selector(length));
    r114 = DYMsg(v8[0], @selector(identifier));
    r115 = DYMsg(objc_getClass("NSString"), @selector(stringWithFormat:), @"%lu:%@:%@");
    r116 = DYMsg(r115, @selector(dataUsingEncoding:), 4);
    r117 = DYMsg(r116, @selector(bytes));
    r118 = DYMsg(r116, @selector(length));
    r119 = DYCallSDK(CC_SHA256, r117, r118, (v29 - 0x80));
    r120 = DYMsg(objc_getClass("NSMutableString"), @selector(stringWithString:), @"d_");

label_0x0f3888: ;
    if (0 == 16) goto label_0x0f38b0;
    r121 = DYMsg(r120, @selector(appendFormat:), @"%02x");
    goto label_0x0f3888;
    r122 = DYMsg(v8[0], @selector(avatarURL));
    r123 = DYMsg(v8[0], @selector(fallbackImage));
    r124 = DYMsg(v8[0], @selector(displayName));
    r125 = DYMsg(r6, @selector(registerAvatarForKey:urlString:fallbackImage:displayName:), r120, r122, r123, r124);
    r126 = DYMsg(r125, @selector(length));
    if (!r126) goto label_0x0f3978;
    r127 = DYMsg(v8[0], @selector(isDailyCreator));
    if ((r127 & 1)) goto label_0x0f3978;
    r128 = DYMsg(v8[0], @selector(dailyActionID));
    r129 = DYMsg(r128, @selector(hash));
    r130 = DYMsg(v8[0], @selector(isLive));
    r131 = DYMsg(r125, @selector(stringByAppendingFormat:), @"?v=%lx_%d");

label_0x0f3978: ;
    r132 = DYMsg(v8[0], @selector(isDailyCreator));
    if ((r132 & 1)) goto label_0x0f39fc;
    r133 = DYMsg(v8[0], @selector(isLive));
    if ((r133 & 1)) goto label_0x0f39fc;
    r134 = DYMsg(v8[0], @selector(hasStory));
    if (!r134) goto label_0x0f39c4;
    r135 = DYMsg(v8[0], @selector(storyUnread));
    goto label_0x0f39f4;

label_0x0f39c4: ;
    r136 = DYMsg(v8[0], @selector(onlineKnown));
    if (!r136) goto label_0x0f39fc;
    r137 = DYMsg(v8[0], @selector(isOnline));

label_0x0f39f4: ;

label_0x0f39fc: ;
    r138 = DYMsg(r85, @selector(count));
    r139 = DYMsg(objc_getClass("NSNumber"), @selector(numberWithUnsignedInteger:), r138);
    r140 = DYMsg(v8[0], @selector(dailyActionID));
    r141 = DYMsg(v8[0], @selector(storyID));
    r142 = DYMsg(v8[0], @selector(uid));
    r143 = DYMsg(r142, @selector(length));
    if (!r143) goto label_0x0f3acc;
    r144 = DYMsg(v8[0], @selector(uid));
    goto label_0x0f3adc;

label_0x0f3acc: ;
    r145 = DYMsg(v8[0], @selector(identifier));

label_0x0f3adc: ;
    r146 = DYMsg(v8[0], @selector(conversationID));
    r147 = DYMsg(r146, @selector(length));
    if (!r147) goto label_0x0f3b1c;
    r148 = DYMsg(v8[0], @selector(conversationID));
    goto label_0x0f3b2c;

label_0x0f3b1c: ;
    r149 = DYMsg(v8[0], @selector(identifier));

label_0x0f3b2c: ;
    r150 = DYMsg(v8[0], @selector(displayName));
    r151 = DYMsg(v8[0], @selector(isLive));
    r152 = DYMsg(objc_getClass("NSNumber"), @selector(numberWithBool:), r151);
    r153 = DYMsg(v8[0], @selector(isLive));
    r154 = DYMsg(objc_getClass("NSNumber"), @selector(numberWithBool:), r153);
    r155 = DYMsg(v8[0], @selector(isDailyCreator));
    r156 = DYMsg(objc_getClass("NSNumber"), @selector(numberWithBool:), r155);
    r157 = DYMsg(v8[0], @selector(onlineKnown));
    r158 = DYMsg(objc_getClass("NSNumber"), @selector(numberWithBool:), r157);
    r159 = DYMsg(v8[0], @selector(storyUnread));
    r160 = DYMsg(objc_getClass("NSNumber"), @selector(numberWithBool:), r159);
    r161 = DYMsg(v8[0], @selector(hasStory));
    r162 = DYMsg(objc_getClass("NSNumber"), @selector(numberWithBool:), r161);
    r163 = DYMsg(v8[0], @selector(isOnline));
    r164 = DYMsg(objc_getClass("NSNumber"), @selector(numberWithBool:), r163);
    r165 = DYMsg(v8[0], @selector(isLive));
    if (!(r165 & 1)) goto label_0x0f3cfc;
    goto label_0x0f3d04;
    r166 = DYMsg(v8[0], @selector(hasStory));

label_0x0f3d04: ;
    r167 = DYMsg(objc_getClass("NSNumber"), @selector(numberWithInt:), v2);
    r168 = DYMsg(v8[0], @selector(badgeText));
    r169 = DYMsg(objc_getClass("NSDictionary"), @selector(dictionaryWithObjects:forKeys:count:), &local_0x438, &local_0x3a0, 19);
    r170 = DYMsg(r85, @selector(addObject:), r169);
    if ((0 + 1) < r167) goto label_0x0f3618;
    goto label_0x0f3e2c;

label_0x0f3dec: ;
    r171 = DYMsg(self, @selector(selfUserInfo));
    r172 = DYMsg(r171, @selector(objectForKeyedSubscript:), @"avatarUrl");
    goto label_0x0f3918;

label_0x0f3e2c: ;
    r173 = DYMsg(r71, @selector(countByEnumeratingWithState:objects:count:), &local_0x180, &local_0x4d0, 16);
    if (r173) goto label_0x0f3610;
    r174 = DYMsg(objc_getClass("NSMutableSet"), @selector(set));
    r175 = DYMsg(r83, @selector(allValues));
    r176 = DYMsg(objc_getClass("NSOrderedSet"), @selector(orderedSetWithArray:), r175);
    r177 = DYMsg(r176, @selector(array));
    r178 = DYMsg(r177, @selector(countByEnumeratingWithState:objects:count:), &local_0x140, &local_0x320, 16);
    if (!r178) goto label_0x0f40b8;

label_0x0f3ed8: ;

label_0x0f3ee0: ;
    if ((*DYVal(v8)) == objc_getClass("TKKSChatBackingState")) goto label_0x0f3ef0;
    r179 = DYCallSDK(objc_enumerationMutation, r177);

label_0x0f3ef0: ;
    r180 = DYMsg(v8[0], @selector(isSystemShortcut));
    if ((r180 & 1)) goto label_0x0f4098;
    r181 = DYMsg(v8[0], @selector(uid));
    r182 = DYMsg(v8[0], @selector(secUid));
    r183 = DYMsg(v8[0], @selector(conversationID));
    r184 = DYMsg(v8[0], @selector(identifier));
    r185 = DYMsg(objc_getClass("NSArray"), @selector(arrayWithObjects:count:), &local_0x280, 4);
    r186 = DYMsg(r185, @selector(countByEnumeratingWithState:objects:count:), &local_0x100, &local_0x2a0, 16);
    if (!r186) goto label_0x0f408c;

label_0x0f3fcc: ;

label_0x0f3fd0: ;
    if ((*DYVal(v8)) == @selector(iconOnlyMode)) goto label_0x0f3fe0;
    r187 = DYCallSDK(objc_enumerationMutation, r185);

label_0x0f3fe0: ;
    r188 = DYMsg(v8[0], @selector(length));
    if (!r188) goto label_0x0f4070;
    r189 = DYMsg(v8[0], @selector(hasPrefix:), @"sky:");
    if ((r189 & 1)) goto label_0x0f4070;
    r190 = DYMsg(v8[0], @selector(hasPrefix:), @"daily:");
    if ((r190 & 1)) goto label_0x0f4070;
    r191 = DYMsg(r174, @selector(containsObject:), v8[0]);
    if ((r191 & 1)) goto label_0x0f4070;
    r192 = DYMsg(r83, @selector(objectForKeyedSubscript:), v8[0]);
    if (!r192) goto label_0x0f4064;
    r193 = DYMsg(r83, @selector(objectForKeyedSubscript:), v8[0]);
    if (r193 == v8[0]) goto label_0x0f4064;
    r194 = DYMsg(r174, @selector(addObject:), v8[0]);
    r195 = DYMsg(r83, @selector(removeObjectForKey:), v8[0]);
    goto label_0x0f4070;

label_0x0f4064: ;
    r196 = DYMsg(r83, @selector(setObject:forKeyedSubscript:), v8[0], v8[0]);
    if ((0 + 1) < r186) goto label_0x0f3fd0;
    r197 = DYMsg(r185, @selector(countByEnumeratingWithState:objects:count:), &local_0x100, &local_0x2a0, 16);
    if (r197) goto label_0x0f3fcc;
    if ((0 + 1) < (0 + 1)) goto label_0x0f3ee0;
    r198 = DYMsg(r177, @selector(countByEnumeratingWithState:objects:count:), &local_0x140, &local_0x320, 16);
    if (r198) goto label_0x0f3ed8;
    r199 = DYMsg(self, @selector(setChatBySid:), &local_0x140);
    r200 = DYMsg(self, @selector(setDailyById:), r83);
    r201 = DYMsg(self, @selector(cachedAllFriends));
    r202 = DYMsg(r201, @selector(isEqualToArray:), r10);
    if (!(r202 & 1)) goto label_0x0f412c;
    r203 = DYMsg(self, @selector(cachedDailyDicts));
    r204 = DYMsg(r203, @selector(isEqualToArray:), r85);
    if (!(r204 & 1)) goto label_0x0f413c;
    goto label_0x0f4154;
    r205 = DYMsg(self, @selector(setCachedAllFriends:), r10);
    r206 = DYMsg(self, @selector(setCachedDailyDicts:), r85);
    r207 = DYMsg(self, @selector(scheduleDebouncedBroadcastForce:), 0);
    if (stack_chk_guard != v8) goto label_0x0f41a0;
    return;

label_0x0f41a0: ;

label_0x0f2dcc: ;
label_0x0f2fc8: ;
label_0x0f2ffc: ;
label_0x0f302c: ;
label_0x0f3054: ;
label_0x0f30cc: ;
label_0x0f30fc: ;
label_0x0f3498: ;
label_0x0f3540: ;
label_0x0f3564: ;
label_0x0f359c: ;
label_0x0f3684: ;
label_0x0f3730: ;
label_0x0f3774: ;
label_0x0f37dc: ;
label_0x0f38b0: ;
label_0x0f3918: ;
label_0x0f3cfc: ;
label_0x0f3dd8: ;
label_0x0f3e40: ;
label_0x0f4070: ;
label_0x0f408c: ;
label_0x0f4098: ;
label_0x0f40b8: ;
label_0x0f412c: ;
label_0x0f413c: ;
label_0x0f4154: ;
label_0x0f4188: ;
    return;
}

// [0x0f41a4..0x0f4294]
- (void)scheduleDebouncedBroadcastForce:(BOOL)scheduleDebouncedBroadcastForce {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10;
    DYVal local_0x0, local_0x28;
    DYVal v0;
    r1 = DYMsg(self, @selector(pendingDebounceBlock));
    if ((scheduleDebouncedBroadcastForce & 1)) goto label_0x0f41d4;
    if (r1) goto label_0x0f4280;

label_0x0f41d4: ;
    r2 = DYMsg(self, @selector(pendingDebounceBlock));
    if (!r2) goto label_0x0f4210;
    r3 = DYMsg(self, @selector(pendingDebounceBlock));
    r4 = DYCallSDK(dispatch_block_cancel, r3);
    r5 = DYMsg(self, @selector(setPendingDebounceBlock:), 0);
    *&local_0x28 = /* weak */ self;
    r6 = DYCallSDK(dispatch_block_create, 0, &local_0x0, 0);
    r7 = DYMsg(self, @selector(setPendingDebounceBlock:), r6);
    r8 = DYCallSDK(dispatch_time, 0, ((scheduleDebouncedBroadcastForce != 0) ? DYVal(0x1c9c380 ) : DYVal(0x7270e00)), r6);
    r9 = DYCallSDK(dispatch_after, r8, dispatch_main_q, r6);

label_0x0f4280: ;
    return;
    r10 = __Unwind_Resume(v0);

label_0x0f4210: ;
    return;
}

// [0x0f4294..0x0f43a4]
- (id)chatItemForSid:(id)chatItemForSid {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11;
    DYVal local_0x0, local_0x40;
    DYVal stack_chk_guard, v8;
    r1 = DYMsg(chatItemForSid, @selector(length));
    if (!r1) goto label_0x0f42e8;
    r2 = DYMsg(self, @selector(chatBySid));
    r3 = DYMsg(r2, @selector(objectForKeyedSubscript:), chatItemForSid);
    if (!r3) goto label_0x0f42f0;
    goto label_0x0f4384;

label_0x0f42e8: ;
    goto label_0x0f4388;
    r4 = DYMsg(self, @selector(chatItems));
    r5 = DYMsg(r4, @selector(countByEnumeratingWithState:objects:count:), &local_0x0, &local_0x40, 16);
    if (!r5) goto label_0x0f436c;

label_0x0f4310: ;
    if ((*DYVal(v8)) == (*DYVal(v8))) goto label_0x0f4320;
    r6 = DYCallSDK(objc_enumerationMutation, r4);
    r7 = DYMsg((*DYVal(v8))[0], @selector(identifier));
    r8 = DYMsg(r7, @selector(isEqualToString:), chatItemForSid);
    if (r8) goto label_0x0f4378;
    r9 = DYMsg((*DYVal(v8))[0], @selector(title));
    r10 = DYMsg(r9, @selector(isEqualToString:), chatItemForSid);
    if ((r10 & 1)) goto label_0x0f437c;
    if ((0 + 1) < r5) goto label_0x0f4314;
    r11 = DYMsg(r4, @selector(countByEnumeratingWithState:objects:count:), &local_0x0, &local_0x40, 16);
    if (r11) goto label_0x0f4310;
    goto label_0x0f4384;
    if (stack_chk_guard != (*DYVal(v8))) goto label_0x0f43a0;
    return 0;

label_0x0f43a0: ;

label_0x0f42f0: ;
label_0x0f4314: ;
label_0x0f4320: ;
label_0x0f436c: ;
label_0x0f4378: ;
label_0x0f437c: ;
label_0x0f4384: ;
label_0x0f4388: ;
    return (id)DYVal();
}

// [0x0f43a4..0x0f43f0]
- (id)fallbackDailyCreator {
    DYVal r1, r2, r3, r4;
    r1 = DYMsg(DYMsg(objc_getClass("TKKSSkylightAvatarItem"), @selector(alloc)), @selector(init));
    r2 = DYMsg(r1, @selector(setIdentifier:), @"daily:create");
    r3 = DYMsg(r1, @selector(setDisplayName:), @"限时日常");
    r4 = DYMsg(r1, @selector(setIsSystemShortcut:), 1);
    return r1;
}

// [0x0f43f0..0x0f4464]
- (id)dailyCreationItem {
    DYVal r1, r2, r3;
    r1 = DYMsg(self, @selector(dailyById));
    r2 = DYMsg(r1, @selector(objectForKeyedSubscript:), @"daily:create");
    if (!r2) goto label_0x0f443c;
    goto label_0x0f4450;

label_0x0f443c: ;
    r3 = DYMsg(r2, @selector(fallbackDailyCreator));
    return r3;

label_0x0f4450: ;
    return (id)DYVal();
}

// [0x0f4464..0x0f464c]
- (id)selfUserInfo {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11;
    DYVal local_0x28, local_0x8;
    DYVal stack_chk_guard;
    r1 = DYMsg(objc_getClass("TKKSRuntime"), @selector(safeObjectFrom:selectors:), NSClassFromString(@"AWEUserService"), @[@"sharedService"]);
    r2 = DYMsg(objc_getClass("TKKSRuntime"), @selector(safeObjectFrom:selectors:), r1, @[@"currentLoginUser"]);
    r3 = DYMsg(objc_getClass("TKKSRuntime"), @selector(safeStringFrom:selectors:), r2, @[@"userID", @"uid"]);
    r4 = DYMsg(objc_getClass("TKKSRuntime"), @selector(safeStringFrom:selectors:), r2, @[@"nickname", @"shortID"]);
    r5 = DYMsg(objc_getClass("TKKSConfig"), @selector(shared));
    r6 = DYMsg(r5, @selector(namedImageForKey:), @"profile_self_avatar");
    r7 = DYMsg(objc_getClass("TKKSCardMediaServer"), @selector(shared));
    r8 = DYMsg(((r3 == 0) ? DYVal(@"" ) : DYVal(r3)), @selector(length));
    if (!r8) goto label_0x0f45a8;
    r9 = DYMsg(objc_getClass("NSString"), @selector(stringWithFormat:), @"self_%@");
    goto label_0x0f45b0;

label_0x0f45a8: ;
    r10 = DYMsg(r7, @selector(registerAvatarForKey:urlString:fallbackImage:displayName:), @"self_me", 0, r6, ((r4 == 0) ? DYVal(@"我" ) : DYVal(r4)));
    if (!r8) goto label_0x0f45d4;
    r11 = DYMsg(objc_getClass("NSDictionary"), @selector(dictionaryWithObjects:forKeys:count:), &local_0x28, &local_0x8, 4);
    if (stack_chk_guard != stack_chk_guard) goto label_0x0f4648;
    return r11;

label_0x0f4648: ;

label_0x0f45b0: ;
label_0x0f45d4: ;
    return (id)DYVal();
}

// [0x0f464c..0x0f50e0]
- (id)buildGroupItemsArray {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12, r13, r14, r15, r16;
    DYVal r17, r18, r19, r20, r21, r22, r23, r24, r25, r26, r27, r28, r29, r30, r31, r32;
    DYVal r33, r34, r35, r36, r37, r38, r39, r40, r41, r42, r43, r44, r45, r46, r47, r48;
    DYVal r49, r50, r51, r52, r53, r54, r55, r56, r57, r58, r59, r60, r61, r62, r63, r64;
    DYVal r65, r66, r67, r68, r69, r70, r71, r72, r73, r74, r75, r76, r77, r78, r79, r80;
    DYVal r81, r82, r83, r84, r85, r86, r87, r88, r89, r90;
    DYVal local_0x130, local_0x170, local_0x1b0, local_0x1f0, local_0x230, local_0x2b0, local_0x330, local_0x3b0, local_0x3f0, local_0x430, local_0x470, local_0x4b0;
    DYVal local_0x4f0, local_0x530, local_0x570, local_0xb0, local_0xf0;
    DYVal stack_chk_guard, v29, v8;
    r1 = DYMsg(self, @selector(cachedAllFriends));
    r2 = DYMsg(objc_getClass("NSMutableArray"), @selector(array));
    r3 = DYMsg(objc_getClass("NSMutableArray"), @selector(array));
    r4 = DYMsg(objc_getClass("NSMutableArray"), @selector(array));
    r5 = DYMsg(((r1 == 0) ? DYVal(NSArray0__struct ) : DYVal(r1)), @selector(countByEnumeratingWithState:objects:count:), &local_0x170, (v29 - 0xe0), 16);
    if (!r5) goto label_0x0f47e0;

label_0x0f4708: ;

label_0x0f470c: ;
    if ((*DYVal(v8)) == DYVal(NSArray0__struct)) goto label_0x0f471c;
    r6 = DYCallSDK(objc_enumerationMutation, ((r1 == 0) ? DYVal(NSArray0__struct ) : DYVal(r1)));

label_0x0f471c: ;
    r7 = DYMsg(v8[0], @selector(objectForKeyedSubscript:), @"unread");
    r8 = DYMsg(r7, @selector(integerValue));
    if (r8 < 1) goto label_0x0f4758;
    r9 = DYMsg(r2, @selector(addObject:), v8[0]);

label_0x0f4758: ;
    r10 = DYMsg(v8[0], @selector(objectForKeyedSubscript:), @"pinned");
    r11 = DYMsg(r10, @selector(boolValue));
    if (!r11) goto label_0x0f4790;
    r12 = DYMsg(r3, @selector(addObject:), v8[0]);
    r13 = DYMsg(v8[0], @selector(objectForKeyedSubscript:), @"isGroup");
    r14 = DYMsg(r13, @selector(boolValue));
    if (!r14) goto label_0x0f47c0;
    r15 = DYMsg(r4, @selector(addObject:), v8[0]);
    if ((0 + 1) < r5) goto label_0x0f470c;
    r16 = DYMsg(((r1 == 0) ? DYVal(NSArray0__struct ) : DYVal(r1)), @selector(countByEnumeratingWithState:objects:count:), &local_0x170, (v29 - 0xe0), 16);
    if (r16) goto label_0x0f4708;
    goto label_0x0f47e8;

label_0x0f47e0: ;

label_0x0f47e8: ;
    r17 = DYMsg(((r1 == 0) ? DYVal(NSArray0__struct ) : DYVal(r1)), @selector(count));
    r18 = DYMsg(objc_getClass("NSNumber"), @selector(numberWithUnsignedInteger:), r17);
    r19 = DYMsg(((r1 == 0) ? DYVal(NSArray0__struct ) : DYVal(r1)), @selector(count));
    r20 = DYMsg(objc_getClass("NSNumber"), @selector(numberWithUnsignedInteger:), r19);
    r21 = DYMsg(objc_getClass("NSNumber"), @selector(numberWithInteger:), 0);
    r22 = DYMsg(objc_getClass("NSNumber"), @selector(numberWithInteger:), 0);
    r23 = DYMsg(objc_getClass("NSDictionary"), @selector(dictionaryWithObjects:forKeys:count:), &local_0x570, &local_0x530, 8);
    r24 = DYMsg(r2, @selector(count));
    r25 = DYMsg(objc_getClass("NSNumber"), @selector(numberWithUnsignedInteger:), r24);
    r26 = DYMsg(r2, @selector(count));
    r27 = DYMsg(objc_getClass("NSNumber"), @selector(numberWithUnsignedInteger:), r26);
    r28 = DYMsg(objc_getClass("NSNumber"), @selector(numberWithInteger:), 0);
    r29 = DYMsg(objc_getClass("NSNumber"), @selector(numberWithInteger:), 0);
    r30 = DYMsg(objc_getClass("NSDictionary"), @selector(dictionaryWithObjects:forKeys:count:), &local_0x4f0, &local_0x4b0, 8);
    r31 = DYMsg(r3, @selector(count));
    r32 = DYMsg(objc_getClass("NSNumber"), @selector(numberWithUnsignedInteger:), r31);
    r33 = DYMsg(r3, @selector(count));
    r34 = DYMsg(objc_getClass("NSNumber"), @selector(numberWithUnsignedInteger:), r33);
    r35 = DYMsg(objc_getClass("NSNumber"), @selector(numberWithInteger:), (r8 + v8));
    r36 = DYMsg(objc_getClass("NSNumber"), @selector(numberWithInteger:), (r8 + v8));
    r37 = DYMsg(objc_getClass("NSDictionary"), @selector(dictionaryWithObjects:forKeys:count:), &local_0x470, &local_0x430, 8);
    r38 = DYMsg(r4, @selector(count));
    r39 = DYMsg(objc_getClass("NSNumber"), @selector(numberWithUnsignedInteger:), r38);
    r40 = DYMsg(r4, @selector(count));
    r41 = DYMsg(objc_getClass("NSNumber"), @selector(numberWithUnsignedInteger:), r40);
    r42 = DYMsg(objc_getClass("NSNumber"), @selector(numberWithInteger:), (r8 + (r8 + v8)));
    r43 = DYMsg(objc_getClass("NSNumber"), @selector(numberWithInteger:), (r8 + (r8 + v8)));
    r44 = DYMsg(objc_getClass("NSDictionary"), @selector(dictionaryWithObjects:forKeys:count:), &local_0x3f0, &local_0x3b0, 8);
    r45 = DYMsg(objc_getClass("NSArray"), @selector(arrayWithObjects:count:), (v29 - 0x100), 4);
    r46 = DYMsg(objc_getClass("NSMutableArray"), @selector(arrayWithArray:), r45);
    r47 = DYMsg(((r1 == 0) ? DYVal(NSArray0__struct ) : DYVal(r1)), @selector(count));
    r48 = DYMsg(objc_getClass("NSMutableDictionary"), @selector(dictionaryWithCapacity:), r47);
    r49 = DYMsg(((r1 == 0) ? DYVal(NSArray0__struct ) : DYVal(r1)), @selector(countByEnumeratingWithState:objects:count:), &local_0x130, &local_0x330, 16);
    if (!r49) goto label_0x0f4d18;

label_0x0f4cc4: ;

label_0x0f4cc8: ;
    if ((*DYVal(v8)) == @selector(iconOnlyMode)) goto label_0x0f4cd8;
    r50 = DYCallSDK(objc_enumerationMutation, ((r1 == 0) ? DYVal(NSArray0__struct ) : DYVal(r1)));

label_0x0f4cd8: ;
    r51 = DYMsg(v8[0], @selector(objectForKeyedSubscript:), @"sid");
    r52 = DYMsg(r48, @selector(setObject:forKeyedSubscript:), v8[0], r51);
    if ((0 + 1) < r49) goto label_0x0f4cc8;
    r53 = DYMsg(((r1 == 0) ? DYVal(NSArray0__struct ) : DYVal(r1)), @selector(countByEnumeratingWithState:objects:count:), &local_0x130, &local_0x330, 16);
    if (r53) goto label_0x0f4cc4;
    r54 = DYMsg(self, @selector(customGroups));
    r55 = DYMsg(r54, @selector(countByEnumeratingWithState:objects:count:), &local_0xf0, &local_0x2b0, 16);
    if (!r55) goto label_0x0f50ac;

label_0x0f4d60: ;
    if ((*DYVal(v8)) == (*DYVal(v8))) goto label_0x0f4d74;
    r56 = DYCallSDK(objc_enumerationMutation, r54);

label_0x0f4d74: ;
    r57 = DYMsg(v8[0], @selector(objectForKeyedSubscript:), @"id");
    r58 = DYMsg(objc_getClass("NSString"), @selector(class));
    r59 = DYCallSDK(objc_opt_isKindOfClass, r57, r58, @"id");
    if (!(r59 & 1)) goto label_0x0f4db8;
    r60 = DYMsg(v8[0], @selector(objectForKeyedSubscript:), @"id");
    r61 = DYMsg(v8[0], @selector(objectForKeyedSubscript:), @"name");
    r62 = DYMsg(objc_getClass("NSString"), @selector(class));
    r63 = DYCallSDK(objc_opt_isKindOfClass, r61, r62, @"name");
    if (!(r63 & 1)) goto label_0x0f4dfc;
    r64 = DYMsg(v8[0], @selector(objectForKeyedSubscript:), @"name");
    r65 = DYMsg(v8[0], @selector(objectForKeyedSubscript:), @"icon");
    r66 = DYMsg(objc_getClass("NSString"), @selector(class));
    r67 = DYCallSDK(objc_opt_isKindOfClass, r65, r66, @"icon");
    if (!(r67 & 1)) goto label_0x0f4e4c;
    r68 = DYMsg(v8[0], @selector(objectForKeyedSubscript:), @"icon");
    r69 = DYMsg(v8[0], @selector(objectForKeyedSubscript:), @"sids");
    r70 = DYMsg(objc_getClass("NSArray"), @selector(class));
    r71 = DYCallSDK(objc_opt_isKindOfClass, r69, r70, @"sids");
    if (!(r71 & 1)) goto label_0x0f4e88;
    r72 = DYMsg(v8[0], @selector(objectForKeyedSubscript:), @"sids");
    r73 = DYMsg(r60, @selector(length));
    if (!r73) goto label_0x0f507c;
    r74 = DYMsg(objc_getClass("NSMutableArray"), @selector(array));
    r75 = DYMsg(r72, @selector(countByEnumeratingWithState:objects:count:), &local_0xb0, &local_0x230, 16);
    if (!r75) goto label_0x0f4f48;

label_0x0f4ed0: ;

label_0x0f4ed4: ;
    if ((*DYVal(v8)) == @selector(iconOnlyMode)) goto label_0x0f4ee4;
    r76 = DYCallSDK(objc_enumerationMutation, r72);

label_0x0f4ee4: ;
    r77 = DYMsg(r48, @selector(objectForKeyedSubscript:), v8[0]);
    if (!r77) goto label_0x0f4f28;
    r78 = DYMsg(r74, @selector(addObject:), r77);
    r79 = DYMsg(r77, @selector(objectForKeyedSubscript:), @"unread");
    r80 = DYMsg(r79, @selector(integerValue));
    if ((0 + 1) < r75) goto label_0x0f4ed4;
    r81 = DYMsg(r72, @selector(countByEnumeratingWithState:objects:count:), &local_0xb0, &local_0x230, 16);
    if (r81) goto label_0x0f4ed0;
    goto label_0x0f4f4c;

label_0x0f4f48: ;
    r82 = DYMsg(r74, @selector(count));
    r83 = DYMsg(objc_getClass("NSNumber"), @selector(numberWithUnsignedInteger:), r82);
    r84 = DYMsg(r74, @selector(count));
    r85 = DYMsg(objc_getClass("NSNumber"), @selector(numberWithUnsignedInteger:), r84);
    r86 = DYMsg(objc_getClass("NSNumber"), @selector(numberWithInteger:), 0);
    r87 = DYMsg(objc_getClass("NSNumber"), @selector(numberWithInteger:), 0);
    r88 = DYMsg(objc_getClass("NSDictionary"), @selector(dictionaryWithObjects:forKeys:count:), &local_0x1f0, &local_0x1b0, 8);
    r89 = DYMsg(r46, @selector(addObject:), r88);
    if ((0 + 1) < r55) goto label_0x0f4d64;
    r90 = DYMsg(r54, @selector(countByEnumeratingWithState:objects:count:), &local_0xf0, &local_0x2b0, 16);
    if (r90) goto label_0x0f4d60;
    if (stack_chk_guard != r55) goto label_0x0f50dc;
    return r46;

label_0x0f50dc: ;

label_0x0f4790: ;
label_0x0f47c0: ;
label_0x0f4d18: ;
label_0x0f4d64: ;
label_0x0f4db8: ;
label_0x0f4dfc: ;
label_0x0f4e4c: ;
label_0x0f4e88: ;
label_0x0f4f28: ;
label_0x0f4f4c: ;
label_0x0f507c: ;
label_0x0f50ac: ;
    return (id)DYVal();
}

// [0x0f50e0..0x0f5da4]
- (id)payloadDictionaryForInstanceId:(id)payloadDictionaryForInstanceId cardState:(id)cardState glassMode:(BOOL)glassMode {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12, r13, r14, r15, r16;
    DYVal r17, r18, r19, r20, r21, r22, r23, r24, r25, r26, r27, r28, r29, r30, r31, r32;
    DYVal r33, r34, r35, r36, r37, r38, r39, r40, r41, r42, r43, r44, r45, r46, r47, r48;
    DYVal r49, r50, r51, r52, r53, r54, r55, r56, r57, r58, r59, r60, r61, r62, r63, r64;
    DYVal r65, r66, r67, r68, r69, r70, r71, r72, r73, r74, r75, r76, r77, r78, r79, r80;
    DYVal r81, r82, r83, r84, r85, r86, r87, r88, r89, r90, r91, r92, r93, r94, r95;
    DYVal local_0x100, local_0x140, local_0x180, local_0x1c0, local_0x200, local_0x238, local_0x270, local_0x298, local_0x2c0, local_0x388, local_0x450, local_0x490;
    DYVal local_0x4d0, local_0x550, local_0x5d0;
    DYVal stack_chk_guard, v0, v29, v8, w8;
    double d0 = 0.0;
    r1 = DYMsg(objc_getClass("TKKSConfig"), @selector(shared));
    r2 = DYMsg(r1, @selector(appearanceMode));
    r3 = DYMsg(r1, @selector(appearanceMode));
    if (r3) goto label_0x0f5158;
    r4 = DYMsg(objc_getClass("UITraitCollection"), @selector(currentTraitCollection));
    r5 = DYMsg(r4, @selector(userInterfaceStyle));
    r6 = hook_or_fn_0x038560(r4, 26, 0, 0);
    if (!r6) goto label_0x0f517c;
    r7 = DYMsg(r1, @selector(liquidGlassMode));
    goto label_0x0f5180;

label_0x0f517c: ;

label_0x0f5180: ;
    r8 = DYMsg(self, @selector(cachedAllFriends));
    r9 = DYMsg(self, @selector(cachedDailyDicts));
    r10 = DYMsg(self, @selector(buildGroupItemsArray));
    r11 = DYMsg(((r8 == 0) ? DYVal(NSArray0__struct ) : DYVal(r8)), @selector(countByEnumeratingWithState:objects:count:), &local_0x1c0, (v29 - 0xe0), 16);
    if (!r11) goto label_0x0f525c;

label_0x0f5208: ;

label_0x0f520c: ;
    if ((*DYVal(v8)) == (*DYVal(v8))) goto label_0x0f521c;
    r12 = DYCallSDK(objc_enumerationMutation, ((r8 == 0) ? DYVal(NSArray0__struct ) : DYVal(r8)));

label_0x0f521c: ;
    r13 = DYMsg(v8[0], @selector(objectForKeyedSubscript:), @"unread");
    r14 = DYMsg(r13, @selector(integerValue));
    if ((0 + 1) < r11) goto label_0x0f520c;
    r15 = DYMsg(((r8 == 0) ? DYVal(NSArray0__struct ) : DYVal(r8)), @selector(countByEnumeratingWithState:objects:count:), &local_0x1c0, (v29 - 0xe0), 16);
    if (r15) goto label_0x0f5208;
    goto label_0x0f5260;

label_0x0f525c: ;

label_0x0f5260: ;
    r16 = DYMsg(((r9 == 0) ? DYVal(NSArray0__struct ) : DYVal(r9)), @selector(countByEnumeratingWithState:objects:count:), &local_0x180, &local_0x5d0, 16);
    if (!r16) goto label_0x0f531c;

label_0x0f529c: ;

label_0x0f52a0: ;
    if ((*DYVal(v8)) == (*DYVal(v8))) goto label_0x0f52b4;
    r17 = DYCallSDK(objc_enumerationMutation, ((r9 == 0) ? DYVal(NSArray0__struct ) : DYVal(r9)));

label_0x0f52b4: ;
    r18 = DYMsg(v8[0], @selector(objectForKeyedSubscript:), @"isLive");
    r19 = DYMsg(r18, @selector(boolValue));
    r20 = DYMsg(v8[0], @selector(objectForKeyedSubscript:), @"isOnline");
    r21 = DYMsg(r20, @selector(boolValue));
    if ((0 + 1) < r16) goto label_0x0f52a0;
    r22 = DYMsg(((r9 == 0) ? DYVal(NSArray0__struct ) : DYVal(r9)), @selector(countByEnumeratingWithState:objects:count:), &local_0x180, &local_0x5d0, 16);
    if (r22) goto label_0x0f529c;
    goto label_0x0f5324;

label_0x0f531c: ;
    r23 = DYMsg(self, @selector(orbitSids));
    r24 = DYMsg(objc_getClass("NSMutableArray"), @selector(array));
    r25 = DYMsg(r23, @selector(count));
    if (!r25) goto label_0x0f54a8;
    r26 = DYMsg(((r8 == 0) ? DYVal(NSArray0__struct ) : DYVal(r8)), @selector(count));
    r27 = DYMsg(objc_getClass("NSMutableDictionary"), @selector(dictionaryWithCapacity:), r26);
    r28 = DYMsg(((r8 == 0) ? DYVal(NSArray0__struct ) : DYVal(r8)), @selector(countByEnumeratingWithState:objects:count:), &local_0x140, &local_0x550, 16);
    if (!r28) goto label_0x0f5408;

label_0x0f53ac: ;

label_0x0f53b0: ;
    if ((*DYVal(v8)) == @selector(iconOnlyMode)) goto label_0x0f53c0;
    r29 = DYCallSDK(objc_enumerationMutation, ((r8 == 0) ? DYVal(NSArray0__struct ) : DYVal(r8)));

label_0x0f53c0: ;
    r30 = DYMsg(v8[0], @selector(objectForKeyedSubscript:), @"sid");
    r31 = DYMsg(r27, @selector(setObject:forKeyedSubscript:), v8[0], r30);
    if ((0 + 1) < r28) goto label_0x0f53b0;
    r32 = DYMsg(((r8 == 0) ? DYVal(NSArray0__struct ) : DYVal(r8)), @selector(countByEnumeratingWithState:objects:count:), &local_0x140, &local_0x550, 16);
    if (r32) goto label_0x0f53ac;
    r33 = DYMsg(@"sid", @selector(countByEnumeratingWithState:objects:count:), &local_0x100, &local_0x4d0, 16);
    if (!r33) goto label_0x0f54a0;

label_0x0f5430: ;

label_0x0f5434: ;
    if ((*DYVal(v8)) == (*DYVal(v8))) goto label_0x0f5444;
    r34 = DYCallSDK(objc_enumerationMutation);

label_0x0f5444: ;
    r35 = DYMsg(r27, @selector(objectForKeyedSubscript:), v8[0]);
    if (!r35) goto label_0x0f5484;
    r36 = DYMsg(r27, @selector(objectForKeyedSubscript:), v8[0]);
    r37 = DYMsg(r36, @selector(addObject:), r36);
    if ((0 + 1) < r33) goto label_0x0f5434;
    r38 = DYMsg(r36, @selector(countByEnumeratingWithState:objects:count:), &local_0x100, &local_0x4d0, 16);
    if (r38) goto label_0x0f5430;

label_0x0f54a8: ;
    r39 = DYMsg(v0, @selector(count));
    if (r39) goto label_0x0f54f0;
    r40 = DYMsg(((r8 == 0) ? DYVal(NSArray0__struct ) : DYVal(r8)), @selector(count));
    if (!r40) goto label_0x0f54f0;
    r41 = DYMsg(((r8 == 0) ? DYVal(NSArray0__struct ) : DYVal(r8)), @selector(count));
    r42 = DYMsg(((r8 == 0) ? DYVal(NSArray0__struct ) : DYVal(r8)), @selector(subarrayWithRange:), 0);
    r43 = DYMsg(r42, @selector(addObjectsFromArray:), r42);

label_0x0f54f0: ;
    r44 = DYMsg(objc_getClass("UIDevice"), @selector(currentDevice));
    r45 = DYMsg(r44, @selector(batteryLevel));
    if (d0 >= 0.0) goto label_0x0f551c;
    goto label_0x0f5534;

label_0x0f551c: ;
    r46 = DYMsg(r44, @selector(batteryLevel));

label_0x0f5534: ;
    r47 = DYMsg(r44, @selector(batteryState));
    if (r47 != 2) goto label_0x0f5554;
    goto label_0x0f5564;

label_0x0f5554: ;
    r48 = DYMsg(r44, @selector(batteryState));

label_0x0f5564: ;
    r49 = DYMsg(objc_getClass("TKKSMusicPlayerBridge"), @selector(shared));
    r50 = DYMsg(r49, @selector(cardStateDictionary));
    r51 = DYMsg(((r50 == 0) ? DYVal(NSDictionary0__struct ) : DYVal(r50)), @selector(objectForKeyedSubscript:), @"playing");
    r52 = DYMsg(((r50 == 0) ? DYVal(NSDictionary0__struct ) : DYVal(r50)), @selector(objectForKeyedSubscript:), @"title");
    r53 = DYMsg(((r50 == 0) ? DYVal(NSDictionary0__struct ) : DYVal(r50)), @selector(objectForKeyedSubscript:), @"title");
    r54 = DYMsg(((r50 == 0) ? DYVal(NSDictionary0__struct ) : DYVal(r50)), @selector(objectForKeyedSubscript:), @"artist");
    r55 = DYMsg(((r50 == 0) ? DYVal(NSDictionary0__struct ) : DYVal(r50)), @selector(objectForKeyedSubscript:), @"cover");
    r56 = DYMsg(((r50 == 0) ? DYVal(NSDictionary0__struct ) : DYVal(r50)), @selector(objectForKeyedSubscript:), @"cover");
    r57 = DYMsg(((r50 == 0) ? DYVal(NSDictionary0__struct ) : DYVal(r50)), @selector(objectForKeyedSubscript:), @"lyric");
    r58 = DYMsg(((r50 == 0) ? DYVal(NSDictionary0__struct ) : DYVal(r50)), @selector(objectForKeyedSubscript:), @"level");
    r59 = DYMsg(objc_getClass("NSDictionary"), @selector(dictionaryWithObjects:forKeys:count:), &local_0x490, &local_0x450, 8);
    r60 = DYMsg(self, @selector(selfUserInfo));
    r61 = DYMsg(r1, @selector(textColorHexForZone:), 0);
    r62 = DYMsg(r61, @selector(length));
    if (!r62) goto label_0x0f577c;
    goto label_0x0f5790;

label_0x0f577c: ;
    r63 = DYMsg(r1, @selector(customTextColorHex));

label_0x0f5790: ;
    r64 = DYMsg(objc_getClass("NSNumber"), @selector(numberWithBool:), (r5 == 2));
    r65 = DYMsg(objc_getClass("NSNumber"), @selector(numberWithBool:), glassMode);
    r66 = DYMsg(objc_getClass("NSNumber"), @selector(numberWithBool:), 0);
    r67 = DYMsg(objc_getClass("NSNumber"), @selector(numberWithBool:), 0);
    r68 = DYMsg(r63, @selector(length));
    r69 = DYMsg(objc_getClass("NSNumber"), @selector(numberWithInteger:), v8);
    r70 = DYMsg(objc_getClass("NSNumber"), @selector(numberWithBool:), w8);
    r71 = DYMsg(objc_getClass("NSNumber"), @selector(numberWithInteger:), 0);
    r72 = DYMsg(objc_getClass("NSNumber"), @selector(numberWithInteger:), 0);
    r73 = DYMsg(objc_getClass("NSNumber"), @selector(numberWithInteger:), 0);
    r74 = DYMsg(r60, @selector(objectForKeyedSubscript:), @"name");
    r75 = DYMsg(r60, @selector(objectForKeyedSubscript:), @"avatarUrl");
    r76 = DYMsg(self, @selector(hasMoreFriends));
    r77 = DYMsg(objc_getClass("NSNumber"), @selector(numberWithBool:), r76);
    r78 = DYMsg(objc_getClass("TKKSUnifiedCardStore"), @selector(shared));
    r79 = DYMsg(r78, @selector(instanceCountForCardId:), @"builtin_daily_native");
    r80 = DYMsg(objc_getClass("NSNumber"), @selector(numberWithInt:), (r79 != 0));
    r81 = DYMsg(((r9 == 0) ? DYVal(NSArray0__struct ) : DYVal(r9)), @selector(count));
    r82 = DYMsg(objc_getClass("NSNumber"), @selector(numberWithUnsignedInteger:), r81);
    r83 = DYMsg(objc_getClass("NSNumber"), @selector(numberWithInteger:), 0);
    r84 = DYMsg(objc_getClass("NSNumber"), @selector(numberWithInteger:), 0);
    r85 = DYMsg(objc_getClass("NSDictionary"), @selector(dictionaryWithObjects:forKeys:count:), &local_0x298, &local_0x270, 5);
    r86 = DYMsg(self, @selector(activeGroupId));
    r87 = DYMsg(self, @selector(hasMoreFriends));
    r88 = DYMsg(objc_getClass("NSNumber"), @selector(numberWithBool:), r87);
    r89 = DYMsg(self, @selector(syncingFriends));
    r90 = DYMsg(objc_getClass("NSNumber"), @selector(numberWithBool:), r89);
    r91 = DYMsg(((r8 == 0) ? DYVal(NSArray0__struct ) : DYVal(r8)), @selector(count));
    r92 = DYMsg(objc_getClass("NSNumber"), @selector(numberWithUnsignedInteger:), r91);
    r93 = DYMsg(objc_getClass("NSNumber"), @selector(numberWithInteger:), 0);
    r94 = DYMsg(objc_getClass("NSDictionary"), @selector(dictionaryWithObjects:forKeys:count:), &local_0x238, &local_0x200, 7);
    r95 = DYMsg(objc_getClass("NSDictionary"), @selector(dictionaryWithObjects:forKeys:count:), &local_0x388, &local_0x2c0, 25);
    if (stack_chk_guard != ((cardState == 0) ? DYVal(NSDictionary0__struct ) : DYVal(cardState))) goto label_0x0f5da0;
    return r95;

label_0x0f5da0: ;

label_0x0f5158: ;
label_0x0f5324: ;
label_0x0f5408: ;
label_0x0f5484: ;
label_0x0f54a0: ;
    return (id)DYVal();
}

// [0x0f5da4..0x0f5eb8]
- (void)presentAddGroupAlertFromViewController:(id)presentAddGroupAlertFromViewController {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8;
    DYVal local_0x0;
    DYVal v29;
    if (!presentAddGroupAlertFromViewController) goto label_0x0f5e94;
    *(v29 - 0x28) = /* weak */ self;
    r1 = DYMsg(objc_getClass("UIAlertController"), @selector(alertControllerWithTitle:message:preferredStyle:), @"新建自定义好友分组", @"输入分组名称后可勾选任意好友（支持同步过滤消息列表）", 1);
    r2 = DYMsg(r1, @selector(addTextFieldWithConfigurationHandler:), __global_block_0x0f6784);
    r3 = DYMsg(objc_getClass("UIAlertAction"), @selector(actionWithTitle:style:handler:), @"取消", 1, 0);
    r4 = DYMsg(r1, @selector(addAction:), r3);
    r5 = DYMsg(objc_getClass("UIAlertAction"), @selector(actionWithTitle:style:handler:), @"创建并选好友", 0, &local_0x0);
    r6 = DYMsg(r1, @selector(addAction:), r5);
    r7 = DYMsg(presentAddGroupAlertFromViewController, @selector(presentViewController:animated:completion:), r1, 1, 0);
    return;
    goto label_0x0f5ea4;
    goto label_0x0f5eb0;
    r8 = __Unwind_Resume((&local_0x0 + 0x30), (v29 - 0x28), r1, 1);

label_0x0f5e94: ;
label_0x0f5ea4: ;
label_0x0f5eb0: ;
    return;
}

// [0x0f5eb8..0x0f5f4c]
- (void)presentOrbitPickerFromViewController:(id)presentOrbitPickerFromViewController {
    DYVal r1, r2, r3;
    DYVal local_0x0, local_0x28;
    if (!presentOrbitPickerFromViewController) goto label_0x0f5f2c;
    *&local_0x28 = /* weak */ self;
    r1 = DYMsg(self, @selector(orbitSids));
    r2 = DYMsg(self, @selector(presentMultiFriendPickerFromViewController:title:initialSids:completion:), presentOrbitPickerFromViewController, @"选择星球轨道好友", r1, &local_0x0);
    return;
    goto label_0x0f5f44;
    r3 = __Unwind_Resume((&local_0x0 + 0x20), &local_0x28, presentOrbitPickerFromViewController, @"选择星球轨道好友");

label_0x0f5f2c: ;
label_0x0f5f44: ;
    return;
}

// [0x0f5f4c..0x0f6108]
- (void)presentFriendPickerFromViewController:(id)presentFriendPickerFromViewController title:(id)title completion:(id /* block */)completion {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10;
    DYVal local_0x18, local_0x40;
    if (!presentFriendPickerFromViewController) goto label_0x0f60f0;
    r1 = DYMsg(objc_getClass("NSMutableArray"), @selector(array));
    r2 = DYMsg(self, @selector(cachedAllFriends));
    r3 = DYMsg(((r2 == 0) ? DYVal(NSArray0__struct ) : DYVal(r2)), @selector(count));

label_0x0f5fc8: ;
    if (((r3 < 24) ? DYVal(r3 ) : DYVal(24)) == 0) goto label_0x0f606c;
    r4 = DYMsg(((r2 == 0) ? DYVal(NSArray0__struct ) : DYVal(r2)), @selector(objectAtIndexedSubscript:), 0);
    r5 = DYMsg(r4, @selector(objectForKeyedSubscript:), @"name");
    r6 = DYMsg(objc_getClass("DAIInsDialogAction"), @selector(actionWithTitle:style:handler:), ((r5 == 0) ? DYVal(@"好友" ) : DYVal(r5)), 1, &local_0x40);
    r7 = DYMsg(r1, @selector(addObject:), r6);
    goto label_0x0f5fc8;

label_0x0f606c: ;
    r8 = DYMsg(objc_getClass("DAIInsDialogAction"), @selector(actionWithTitle:style:handler:), @"取消", 3, &local_0x18);
    r9 = DYMsg(r1, @selector(addObject:), r8);
    r10 = DYMsg(objc_getClass("DAITheme"), @selector(presentInsActionsDialogFromViewController:symbolName:title:message:actions:), ((r3 < 24) ? DYVal(r3 ) : DYVal(24)), @"person.2", ((r6 == 0) ? DYVal(@"选择好友" ) : DYVal(r6)), 0, r1);
    goto label_0x0f60f4;
    (completion[0x10])(completion, 0, ((r3 < 24) ? DYVal(r3 ) : DYVal(24)), @"person.2");
    return;
    return;

label_0x0f60f0: ;
label_0x0f60f4: ;
    return;
}

// [0x0f6108..0x0f639c]
- (void)presentMultiFriendPickerFromViewController:(id)presentMultiFriendPickerFromViewController title:(id)title initialSids:(id)initialSids completion:(id /* block */)completion {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12, r13, r14, r15, r16;
    DYVal local_0x40, local_0x70;
    DYVal v0;
    r1 = DYMsg(self, @selector(cachedAllFriends));
    r2 = DYMsg(((r1 == 0) ? DYVal(NSArray0__struct ) : DYVal(r1)), @selector(count));
    if (!r2) goto label_0x0f6370;
    r3 = DYMsg(objc_getClass("NSMutableOrderedSet"), @selector(orderedSetWithArray:), ((initialSids == 0) ? DYVal(NSArray0__struct ) : DYVal(initialSids)));
    r4 = DYMsg(objc_getClass("NSMutableArray"), @selector(array));
    r5 = DYMsg(((r1 == 0) ? DYVal(NSArray0__struct ) : DYVal(r1)), @selector(count));

label_0x0f61c0: ;
    if (((r5 < 16) ? DYVal(r5 ) : DYVal(16)) == 0) goto label_0x0f62dc;
    r6 = DYMsg(v0, @selector(objectAtIndexedSubscript:), 0);
    r7 = DYMsg(r6, @selector(objectForKeyedSubscript:), @"sid");
    r8 = DYMsg(r3, @selector(containsObject:), r7);
    r9 = DYMsg(r6, @selector(objectForKeyedSubscript:), @"name");
    r10 = DYMsg(objc_getClass("NSString"), @selector(stringWithFormat:), @"%@ %@");
    r11 = DYMsg(objc_getClass("DAIInsDialogAction"), @selector(actionWithTitle:style:handler:), r10, r8, &local_0x70);
    r12 = DYMsg(r11, @selector(addObject:), r11);
    goto label_0x0f61c0;

label_0x0f62dc: ;
    r13 = DYMsg(objc_getClass("DAIInsDialogAction"), @selector(actionWithTitle:style:handler:), @"完成保存", 3, &local_0x40);
    r14 = DYMsg(r6, @selector(addObject:), r13);
    r15 = DYMsg(objc_getClass("DAITheme"), @selector(presentInsActionsDialogFromViewController:symbolName:title:message:actions:), r7, @"person.2", ((((r5 < 16) ? DYVal(r5 ) : DYVal(16)) == 0) ? @"选择好友" : ((r5 < 16) ? DYVal(r5 ) : DYVal(16))), 0, r6);
    goto label_0x0f6380;

label_0x0f6370: ;
    r16 = (completion[0x10])(completion, NSArray0__struct);
    return;

label_0x0f6380: ;
    return;
}

// [0x0f639c..0x0f63a0]
- (BOOL)hasMoreFriends {
    return self->_hasMoreFriends;
}

// [0x0f63a0..0x0f63a4]
- (void)setHasMoreFriends:(BOOL)hasMoreFriends {
    self->_hasMoreFriends = hasMoreFriends;
    return;
}

// [0x0f63a4..0x0f63a8]
- (BOOL)syncingFriends {
    return self->_syncingFriends;
}

// [0x0f63a8..0x0f63ac]
- (void)setSyncingFriends:(BOOL)syncingFriends {
    self->_syncingFriends = syncingFriends;
    return;
}

// [0x0f63ac..0x0f63b0]
- (id)dailyById {
    return self->_dailyById;
}

// [0x0f63b0..0x0f63b4]
- (void)setDailyById:(id)dailyById {
    self->_dailyById = dailyById;
    return;
}

// [0x0f63b4..0x0f63b8]
- (id)chatItems {
    return self->_chatItems;
}

// [0x0f63b8..0x0f63bc]
- (void)setChatItems:(id)chatItems {
    self->_chatItems = chatItems;
    return;
}

// [0x0f63bc..0x0f63c0]
- (id)chatBySid {
    return self->_chatBySid;
}

// [0x0f63c0..0x0f63c4]
- (void)setChatBySid:(id)chatBySid {
    self->_chatBySid = chatBySid;
    return;
}

// [0x0f63c4..0x0f63c8]
- (id)cachedAllFriends {
    return self->_cachedAllFriends;
}

// [0x0f63c8..0x0f63cc]
- (void)setCachedAllFriends:(id)cachedAllFriends {
    self->_cachedAllFriends = cachedAllFriends;
    return;
}

// [0x0f63cc..0x0f63d0]
- (id)cachedDailyDicts {
    return self->_cachedDailyDicts;
}

// [0x0f63d0..0x0f63d4]
- (void)setCachedDailyDicts:(id)cachedDailyDicts {
    self->_cachedDailyDicts = cachedDailyDicts;
    return;
}

// [0x0f63d4..0x0f63d8]
- (id /* block */)pendingDebounceBlock {
    return self->_pendingDebounceBlock;
}

// [0x0f63d8..0x0f63dc]
- (void)setPendingDebounceBlock:(id /* block */)pendingDebounceBlock {
    self->_pendingDebounceBlock = pendingDebounceBlock;
    return;
}

// [0x0f63dc..0x0f63e0]
- (id)musicObserver {
    return self->_musicObserver;
}

// [0x0f63e0..0x0f63fc]
- (void)setMusicObserver:(id)musicObserver {
    self->_musicObserver = musicObserver;
    return;
}


// [0x0f68f0..0x0f693c]
+ (id)shared {
    DYVal r1;
    if (g_data_0x88d1a0 != -1) goto label_0x0f6924;

label_0x0f690c: ;
    return g_data_0x88d198;

label_0x0f6924: ;
    r1 = DYCallSDK(dispatch_once, 0x88d1a0, __global_block_0x0f693c);
    goto label_0x0f690c;
    return (id)DYVal();
}

@end
