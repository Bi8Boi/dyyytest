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
    r1 = [(id)arg0 layer];
    r2 = [(id)r1 mask];
    if (!r2) goto label_0x0f1004;
    r3 = DY_SDK_CALL(objc_getAssociatedObject, r2, g_data_0x88a5a0, arg2, arg3);
    r4 = [(id)r3 boolValue];
    if ((r4 & 1)) goto label_0x0f1048;

label_0x0f1004: ;
    r5 = CALayer.layer;
    r6 = [(id)r5 setFrame:CGRectMake(d0, d1, d2, d3)];
    r7 = DY_SDK_CALL(objc_setAssociatedObject, r5, g_data_0x88a5a0, kCFBooleanTrue, 1);
    r8 = [(id)arg0 layer];
    r9 = [(id)r8 setMask:r5];
    r10 = [(id)arg0 isHidden];
    if (!r10) goto label_0x0f1054;
    r11 = [(id)arg0 setHidden:0];
    r12 = [(id)arg0 alpha];
    if (d0 <= 0.001) goto label_0x0f106c;
    r13 = [(id)arg0 setAlpha:0.0];
    r14 = [(id)arg0 isUserInteractionEnabled];
    if (!r14) goto label_0x0f1078;
    r15 = [(id)arg0 setUserInteractionEnabled:0];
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
    r1 = DY_SDK_CALL(NSStringFromClass, arg0, arg1, arg2, arg3);
    r2 = [(id)r1 isEqualToString:@"AWEUserDetailViewControllerV2"];
    if (!(r2 & 1)) goto label_0x0f10d0;
    goto label_0x0f10e0;

label_0x0f10c8: ;
    goto label_0x0f10e4;

label_0x0f10d0: ;
    r3 = [(id)r1 isEqualToString:@"AWEUserDetailViewController"];

label_0x0f10e4: ;
    return r3;

label_0x0f10e0: ;
    return (DYVal)DYVal();
}

// [0x0f10f0..0x0f112c] // GlobalBlock struct @ 0x73d9e8 | Refs: NSMutableSet
DYVal __global_block_invoke_0x0f10f0(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1;
    r1 = [NSMutableSet setWithObject:@"AWEProfileMixCollectionViewCell"];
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
    r1 = [(id)arg0 isHidden];
    if ((r1 & 1)) goto label_0x0f1444;
    r2 = [(id)arg0 alpha];
    if (d0 > 0.02) goto label_0x0f1444;
    r3 = [(id)arg0 tag];
    if (r3 <= 0xbdfd8) goto label_0x0f1190;
    r4 = [(id)arg0 tag];
    if (r4 < (0xbdfd8 + 7)) goto label_0x0f1444;

label_0x0f1190: ;
    r5 = [(id)arg0 tag];
    if (r5 <= 0xe22c9) goto label_0x0f11b4;
    r6 = [(id)arg0 tag];
    if (r6 < (0xe22c9 + 7)) goto label_0x0f1444;
    r7 = [UICollectionViewCell class];
    r8 = DY_SDK_CALL(objc_opt_isKindOfClass, arg0, r7);
    if (!(r8 & 1)) goto label_0x0f11ec;
    r9 = [(id)arg0 bounds];
    if (d2 <= 80) goto label_0x0f11ec;
    if (d2 > 180) goto label_0x0f1444;

label_0x0f11ec: ;
    r10 = [UIColor colorWithRed:v2 green:v3 blue:v4 alpha:v5];
    r11 = [UIColor colorWithWhite:v2 alpha:v3];
    r12 = [UILabel class];
    r13 = DY_SDK_CALL(objc_opt_isKindOfClass, arg0, r12);
    if (!(r13 & 1)) goto label_0x0f130c;
    r14 = DY_SDK_CALL(objc_getAssociatedObject, arg0, g_data_0x88b398);
    r15 = [(id)arg0 textColor];
    r16 = [(id)arg0 traitCollection];
    r17 = [(id)r15 resolvedColorWithTraitCollection:r16];
    r18 = hook_or_fn_0x13f7c0(r17, &local_0x40, r16);
    if (!arg1) goto label_0x0f13d0;
    if (0.92 < 0.3) goto label_0x0f1418;
    if (1 < 0.62) goto label_0x0f1418;
    if (r14) goto label_0x0f1304;
    r19 = [(id)arg0 textColor];
    r20 = DY_SDK_CALL(objc_setAssociatedObject, arg0, g_data_0x88b398, r19, 1);
    goto label_0x0f1410;
    r21 = [UIImageView class];
    r22 = DY_SDK_CALL(objc_opt_isKindOfClass, arg0, r21, r10, 1);
    if (!(r22 & 1)) goto label_0x0f1458;
    r23 = [(id)arg0 bounds];
    if (0.3 hi 0.0) goto label_0x0f1434;
    if (0.9 hi 0.0) goto label_0x0f1434;
    r24 = [(id)arg0 image];
    if (!r24) goto label_0x0f1434;
    r25 = [(id)arg0 image];
    r26 = [(id)r25 renderingMode];
    if (r26 != 2) goto label_0x0f14c0;
    r27 = DY_SDK_CALL(objc_getAssociatedObject, arg0, g_data_0x88b3a0, r10, 1);
    if (r27) goto label_0x0f13bc;
    r28 = [(id)arg0 tintColor];
    r29 = DY_SDK_CALL(objc_setAssociatedObject, arg0, g_data_0x88b3a0, r28, 1);

label_0x0f13bc: ;
    r30 = [(id)arg0 setTintColor:((g_data_0x88b398 != 0) ? r10 : r11)];
    goto label_0x0f1430;

label_0x0f13d0: ;
    if (g_data_0x88b398 < 0) goto label_0x0f1418;
    if (d0 hi 0.56) goto label_0x0f1418;
    if (r27) goto label_0x0f140c;
    r31 = [(id)arg0 textColor];
    r32 = DY_SDK_CALL(objc_setAssociatedObject, arg0, g_data_0x88b398, r31, 1);

label_0x0f1410: ;
    r33 = [(id)v0 setTextColor:v2];
    goto label_0x0f142c;

label_0x0f1418: ;
    if (!r27) goto label_0x0f142c;
    r34 = [(id)arg0 setTextColor:r27];
    r35 = DY_SDK_CALL(objc_setAssociatedObject, arg0, g_data_0x88b398, 0, 1);

label_0x0f1434: ;

label_0x0f1438: ;
    if ((*stack_chk_guard) != v8) goto label_0x0f14fc;
    return arg0;

label_0x0f1458: ;
    if (!r27) goto label_0x0f143c;
    r36 = [(id)arg0 subviews];
    r37 = [(id)r36 countByEnumeratingWithState:&local_0x0 objects:&local_0x48 count:16];
    if (!r37) goto label_0x0f14b8;

label_0x0f1480: ;
    if ((*v8) == (*v8)) goto label_0x0f1490;
    r38 = DY_SDK_CALL(objc_enumerationMutation, r36);
    r39 = hook_or_fn_0x0f112c((*v8)[0], g_data_0x88b398, (r27 - 1));
    if ((0 + 1) < r37) goto label_0x0f1484;
    r40 = [(id)r36 countByEnumeratingWithState:&local_0x0 objects:&local_0x48 count:16];
    if (r40) goto label_0x0f1480;

label_0x0f14b8: ;
    goto label_0x0f1438;

label_0x0f14c0: ;
    if ((g_data_0x88b398 & 1)) goto label_0x0f1434;
    r41 = [(id)arg0 image];
    r42 = [(id)r41 imageWithRenderingMode:2];
    r43 = [(id)arg0 setImage:r42];
    r44 = [(id)arg0 setTintColor:r11];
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
    r1 = [(id)arg0 window];
    if (!r1) goto label_0x0f1554;
    r2 = [(id)arg0 window];
    r3 = [(id)r2 safeAreaInsets];
    if (arg0) goto label_0x0f155c;
    goto label_0x0f156c;

label_0x0f1554: ;
    if (!arg0) goto label_0x0f156c;
    if (0.0 <= 16) goto label_0x0f156c;
    r4 = [(id)arg0 safeAreaInsets];

label_0x0f156c: ;
    if (d8 <= 16) goto label_0x0f1680;
    r5 = UIApplication.sharedApplication;
    r6 = [(id)r5 connectedScenes];
    r7 = [(id)r6 countByEnumeratingWithState:&local_0x50 objects:(v29 - 0x100) count:16];
    if (!r7) goto label_0x0f1678;

label_0x0f15c4: ;
    if ((*v8) == @selector(iconOnlyMode)) goto label_0x0f15d4;
    r8 = DY_SDK_CALL(objc_enumerationMutation, r6);
    r9 = [UIWindowScene class];
    r10 = DY_SDK_CALL(objc_opt_isKindOfClass, (*v8)[0], r9);
    if (!(r10 & 1)) goto label_0x0f1658;
    r11 = [(*v8)[0] windows];
    r12 = [(id)r11 countByEnumeratingWithState:&local_0x10 objects:&local_0x90 count:16];
    if (!r12) goto label_0x0f1654;

label_0x0f1608: ;
    if ((*v8) == (*(*v8))) goto label_0x0f1618;
    r13 = DY_SDK_CALL(objc_enumerationMutation, r11);

label_0x0f1618: ;
    r14 = [v8[0] isKeyWindow];
    if (!r14) goto label_0x0f1634;
    r15 = [v8[0] safeAreaInsets];
    if (d0 > d10) goto label_0x0f164c;
    if ((0 + 1) < r12) goto label_0x0f160c;
    r16 = [(id)r11 countByEnumeratingWithState:&local_0x10 objects:&local_0x90 count:16];
    if (r16) goto label_0x0f1608;
    goto label_0x0f1654;
    r17 = [v8[0] safeAreaInsets];

label_0x0f1658: ;
    if (d8 >= d10) goto label_0x0f1678;
    if ((0 + 1) < r7) goto label_0x0f15c8;
    r18 = [(id)r6 countByEnumeratingWithState:&local_0x50 objects:(v29 - 0x100) count:16];
    if (r18) goto label_0x0f15c4;

label_0x0f1680: ;
    if ((*stack_chk_guard) != 0x404b000000000000) goto label_0x0f16b8;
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
    r1 = [(id)arg0 tag];
    if ((r1 - 0xf1000) != 0x206) goto label_0x0f1700;

label_0x0f16f8: ;
    goto label_0x0f1780;

label_0x0f1700: ;
    r2 = [(id)arg0 tag];
    if (r2 <= 0xbdfd8) goto label_0x0f1724;
    r3 = [(id)arg0 tag];
    if (r3 < (0xbdfd8 + 7)) goto label_0x0f16f8;
    r4 = [(id)arg0 class];
    r5 = DY_SDK_CALL(NSStringFromClass, r4);
    r6 = [(id)r5 containsString:@"AWENavigationBar"];
    if ((r6 & 1)) goto label_0x0f1778;
    r7 = [(id)r5 containsString:@"ProfileNavigation"];
    if ((r7 & 1)) goto label_0x0f1778;
    r8 = [(id)r5 containsString:@"UserDetailNav"];
    if ((r8 & 1)) goto label_0x0f1778;
    r9 = [(id)r5 containsString:@"TitleView"];
    if (!(r9 & 1)) goto label_0x0f1794;

label_0x0f1778: ;
    return 1;
    r10 = [UIView class];
    r11 = [(id)arg0 isMemberOfClass:r10];
    if (!r11) goto label_0x0f17f8;
    r12 = [(id)arg0 frame];
    r13 = [(id)arg1 bounds];
    if (d2 ls 200) goto label_0x0f1778;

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
    r1 = [(id)*(arg0 + 0x20) applyAdaptiveContrast];
    return *(arg0 + 0x20);
}

// [0x0f1824..0x0f1ae8]
DYVal hook_or_fn_0x0f1824(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12, r13, r14, r15, r16;
    DYVal r17, r18, r19, r20, r21, r22, r23, r24, r25, r26, r27, r28, r29, r30, r31, r32;
    DYVal r33, r34, r35;
    DYVal v2, v3, v30;
    double d0 = 0.0, d1 = 0.0, d2 = 0.0, d3 = 0.0, d8 = 0.0;
    r1 = [arg0[0x20] headerView];
    r2 = [(id)r1 frame];
    r3 = DY_SDK_CALL(CGRectEqualToRect, r2, v30, arg2, arg3);
    if ((r3 & 1)) goto label_0x0f1880;
    r4 = [arg0[0x20] headerView];
    r5 = [(id)r4 setFrame:CGRectMake(d0, d1, d2, d3)];

label_0x0f1880: ;
    r6 = [arg0[0x20] headerView];
    r7 = [(id)r6 alpha];
    if (d8 <= 0.005) goto label_0x0f18cc;
    r8 = [arg0[0x20] headerView];
    r9 = [(id)r8 setAlpha:0.005];

label_0x0f18cc: ;
    r10 = [arg0[0x20] tabPillBar];
    r11 = [(id)r10 frame];
    r12 = DY_SDK_CALL(CGRectEqualToRect, r11);
    if ((r12 & 1)) goto label_0x0f1914;
    r13 = [arg0[0x20] tabPillBar];
    r14 = [(id)r13 setFrame:CGRectMake(d0, d1, d2, d3)];

label_0x0f1914: ;
    r15 = [arg0[0x20] backdropView];
    r16 = [(id)r15 updateScrollOffset:v2 safeAreaTop:v3];
    r17 = [arg0[0x20] navBar];
    r18 = [arg0[0x20] lastSnapshot];
    r19 = [(id)r18 nickname];
    r20 = [(id)r17 setCollapsedTitle:r19 progress:v3];
    r21 = [arg0[0x28] view];
    r22 = [(id)r21 viewWithTag:0xf1206];
    if (!r22) goto label_0x0f1adc;
    r23 = [(id)r22 superview];
    r24 = [arg0[0x28] view];
    if (r23 != r24) goto label_0x0f1adc;
    r25 = [(id)r22 layer];
    r26 = [(id)r25 setMask:0];
    r27 = [(id)r22 layer];
    r28 = [(id)r27 setZPosition:0];
    r29 = [arg0[0x28] view];
    r30 = [(id)r29 subviews];
    r31 = [(id)r30 lastObject];
    if (r31 == r22) goto label_0x0f1ad0;
    r32 = [arg0[0x20] extensionPopover];
    r33 = [(id)r32 superview];
    if (r33) goto label_0x0f1adc;
    r34 = [arg0[0x28] view];
    r35 = [(id)r34 bringSubviewToFront:r22];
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
    r1 = [(id)v0 stringWithFormat:v2];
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
    r1 = [(id)arg0 isHidden];
    if ((r1 & 1)) goto label_0x0f1cc0;
    r2 = [UILabel class];
    r3 = DY_SDK_CALL(objc_opt_isKindOfClass, arg0, r2, arg2, arg3);
    if (!(r3 & 1)) goto label_0x0f1c0c;
    r4 = [(id)arg0 text];
    r5 = [NSCharacterSet whitespaceAndNewlineCharacterSet];
    r6 = [(id)r4 stringByTrimmingCharactersInSet:r5];
    r7 = [(id)r6 length];
    if (!r7) goto label_0x0f1c04;
    r8 = [(id)arg1 addObject:r6];

label_0x0f1c04: ;
    goto label_0x0f1cbc;
    r9 = [UIButton class];
    r10 = DY_SDK_CALL(objc_opt_isKindOfClass, arg0, r9);
    if (!(r10 & 1)) goto label_0x0f1c64;
    r11 = [(id)arg0 currentTitle];
    r12 = [NSCharacterSet whitespaceAndNewlineCharacterSet];
    r13 = [(id)r11 stringByTrimmingCharactersInSet:r12];
    r14 = [(id)r13 length];
    if (!r14) goto label_0x0f1c60;
    r15 = [(id)arg1 addObject:r13];

label_0x0f1c64: ;
    if (!r6) goto label_0x0f1cc0;
    r16 = [(id)arg0 subviews];
    r17 = [(id)r16 countByEnumeratingWithState:&local_0x0 objects:&local_0x48 count:16];
    if (!r17) goto label_0x0f1cb8;

label_0x0f1c88: ;
    if ((*v8) == (*v8)) goto label_0x0f1c98;
    r18 = DY_SDK_CALL(objc_enumerationMutation, r16);
    r19 = hook_or_fn_0x0f1b7c((*v8)[0], arg1, (r6 - 1), 0);
    if ((0 + 1) < r17) goto label_0x0f1c8c;
    r20 = [(id)r16 countByEnumeratingWithState:&local_0x0 objects:&local_0x48 count:16];
    if (r20) goto label_0x0f1c88;

label_0x0f1cb8: ;

label_0x0f1cbc: ;
    if ((*stack_chk_guard) != v8) goto label_0x0f1cd8;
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
    r1 = [arg0[0x20] count];
    if (arg1 >= r1) goto label_0x0f1d44;
    r2 = [arg0[0x20] objectAtIndexedSubscript:arg1];
    r3 = DY_SDK_CALL(NSSelectorFromString, @"lockIconVisible", arg1, arg1, arg3);
    r4 = DY_SDK_CALL(objc_opt_respondsToSelector, r2, r3, arg1, arg3);
    if (!(r4 & 1)) goto label_0x0f1d40;
    r5 = [TKKSRuntime safeBoolFrom:r2 selectors:@[@"lockIconVisible"] defaultValue:0];
    goto label_0x0f1db4;

label_0x0f1d44: ;
    if (!arg3) goto label_0x0f1d90;
    r6 = DY_SDK_CALL(NSSelectorFromString, @"lockIconVisible");
    r7 = DY_SDK_CALL(objc_opt_respondsToSelector, arg3, r6);
    if ((r7 & 1)) goto label_0x0f1d7c;
    r8 = DY_SDK_CALL(NSSelectorFromString, @"showLock", r6);
    r9 = DY_SDK_CALL(objc_opt_respondsToSelector, arg3, r8);
    if ((r9 & 1)) goto label_0x0f1d7c;
    r10 = DY_SDK_CALL(NSSelectorFromString, @"isLock", r8);
    r11 = DY_SDK_CALL(objc_opt_respondsToSelector, arg3, r10);
    if (!(r11 & 1)) goto label_0x0f1d90;
    r12 = [TKKSRuntime safeBoolFrom:arg3 selectors:@[@"lockIconVisible", @"showLock", @"isLock", @"isPrivate", @"locked"] defaultValue:0];
    goto label_0x0f1da8;

label_0x0f1d90: ;
    if (r5[0x28] != 1) goto label_0x0f1db0;
    r13 = [(id)arg2 containsString:@"喜欢"];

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
    r1 = [NSCharacterSet whitespaceAndNewlineCharacterSet];
    r2 = [(id)arg0 stringByTrimmingCharactersInSet:r1];
    r3 = [(id)r2 length];
    if (!r3) goto label_0x0f1e40;
    r4 = hook_or_fn_0x0f22dc(r2, arg1, r1, arg3);
    if (!r4) goto label_0x0f1e80;
    goto label_0x0f1e54;

label_0x0f1e40: ;
    if ((*stack_chk_guard) != @"") goto label_0x0f22d8;
    return ((arg0 == 0) ? @"" : arg0);

label_0x0f1e80: ;
    if (!v5) goto label_0x0f1e94;
    r5 = [(id)r2 containsString:@"喜欢"];
    if (r5) goto label_0x0f1e34;

label_0x0f1e94: ;
    if (((arg1 >> 63) & 1)) goto label_0x0f2108;
    if (!arg2) goto label_0x0f2108;
    r6 = [TKKSRuntime safeObjectFrom:arg2 selectors:@[@"segmentItems", @"segmentItemArray", @"itemModels", @"items"]];
    r7 = [NSArray class];
    r8 = DY_SDK_CALL(objc_opt_isKindOfClass, r6, r7, arg2, @[@"segmentItems", @"segmentItemArray", @"itemModels", @"items"]);
    if (!(r8 & 1)) goto label_0x0f1f78;
    r9 = [(id)r6 count];
    if (arg1 >= r9) goto label_0x0f1f78;
    r10 = [(id)r6 objectAtIndexedSubscript:arg1];
    r11 = hook_or_fn_0x0f2334(r10, r7, arg1, @[@"segmentItems", @"segmentItemArray", @"itemModels", @"items"]);
    r12 = [(id)r11 length];
    if (!r12) goto label_0x0f1f6c;
    r13 = [(id)r11 hasPrefix:r2];
    if (!r13) goto label_0x0f1f34;
    goto label_0x0f1f60;

label_0x0f1f34: ;
    r14 = hook_or_fn_0x0f2468(r11);
    if (!r14) goto label_0x0f1f6c;
    r15 = [NSString stringWithFormat:@"%@ %@"];
    goto label_0x0f2274;

label_0x0f1f78: ;
    r16 = DY_SDK_CALL(NSSelectorFromString, @"segmentItemViewAtIndex:");
    r17 = DY_SDK_CALL(objc_opt_respondsToSelector, arg2, r16);
    if (!(r17 & 1)) goto label_0x0f20a4;
    r18 = objc_msgSend(arg2, r16, arg1);
    r19 = [UIView class];
    r20 = DY_SDK_CALL(objc_opt_isKindOfClass, r18, r19, arg1);
    if (!(r20 & 1)) goto label_0x0f20b0;
    r21 = [NSMutableArray array];
    r22 = hook_or_fn_0x0f1b7c(r18, r21, 5, 1);
    r23 = [(id)r21 countByEnumeratingWithState:&local_0x70 objects:(v29 - 0xe0) count:16];
    if (!r23) goto label_0x0f2044;

label_0x0f1ffc: ;
    if ((*v8) == @selector(iconOnlyMode)) goto label_0x0f200c;
    r24 = DY_SDK_CALL(objc_enumerationMutation, r21);

label_0x0f200c: ;
    r25 = [v8[0] hasPrefix:r2];
    if (!r25) goto label_0x0f202c;
    r26 = hook_or_fn_0x0f22dc(v8[0], r2);
    if ((r26 & 1)) goto label_0x0f20b8;
    if ((0 + 1) < r23) goto label_0x0f2000;
    r27 = [(id)r21 countByEnumeratingWithState:&local_0x70 objects:(v29 - 0xe0) count:16];
    if (r27) goto label_0x0f1ffc;
    r28 = [(id)r21 countByEnumeratingWithState:&local_0x30 objects:&local_0xb0 count:16];
    if (!r28) goto label_0x0f209c;

label_0x0f2064: ;
    if ((*v8) == (*v8)) goto label_0x0f2074;
    r29 = DY_SDK_CALL(objc_enumerationMutation, r21);

label_0x0f2074: ;
    r30 = hook_or_fn_0x0f2468(v8[0]);
    if (r30) goto label_0x0f20c8;
    if ((0 + 1) < r28) goto label_0x0f2068;
    r31 = [(id)r21 countByEnumeratingWithState:&local_0x30 objects:&local_0xb0 count:16];
    if (r31) goto label_0x0f2064;

label_0x0f209c: ;
    goto label_0x0f20c0;
    goto label_0x0f2108;

label_0x0f20b0: ;
    goto label_0x0f20f8;

label_0x0f20c0: ;
    goto label_0x0f20ec;

label_0x0f20c8: ;
    r32 = [NSString stringWithFormat:@"%@ %@"];

label_0x0f20f8: ;
    if (!0) goto label_0x0f1e54;

label_0x0f2108: ;
    if (((arg1 >> 63) & 1)) goto label_0x0f21b0;
    if (!arg3) goto label_0x0f21b0;
    r33 = [TKKSRuntime safeObjectFrom:arg3 selectors:@[@"tabArray"]];
    r34 = [NSArray class];
    r35 = DY_SDK_CALL(objc_opt_isKindOfClass, r33, r34, arg3, @[@"tabArray"]);
    if (!(r35 & 1)) goto label_0x0f21a8;
    r36 = [(id)r33 count];
    if (arg1 >= r36) goto label_0x0f21a8;
    r37 = [(id)r33 objectAtIndexedSubscript:arg1];
    r38 = hook_or_fn_0x0f2334(r37, r34, arg1, @[@"tabArray"]);
    r39 = [(id)r38 length];
    if (!r39) goto label_0x0f227c;
    r40 = [(id)r38 hasPrefix:r2];
    if (!r40) goto label_0x0f2288;
    goto label_0x0f22bc;

label_0x0f21b0: ;
    if (!v4) goto label_0x0f1e34;
    r41 = [(id)r2 isEqualToString:@"作品"];
    if (!r41) goto label_0x0f2214;
    r42 = [TKKSRuntime safeBoolFrom:v4 selectors:@[@"hideHerPostCount", @"shouldHideTabNum"] defaultValue:0];
    if ((r42 & 1)) goto label_0x0f1e34;
    r43 = [TKKSRuntime safeIntegerFrom:v4 selectors:@[@"awemeCount", @"totalAwemeCount", @"postCount", @"workCount"] defaultValue:-1];
    if (r43 > 0) goto label_0x0f2244;
    if (r43) goto label_0x0f1e34;
    r44 = [TKKSRuntime safeBoolFrom:v4 selectors:@[@"hasAwemeCount"] defaultValue:0];
    if (!r44) goto label_0x0f1e34;
    goto label_0x0f2244;

label_0x0f2214: ;
    if ((r11 & 1)) goto label_0x0f1e34;
    r45 = [(id)r2 isEqualToString:@"喜欢"];
    if (!r45) goto label_0x0f1e34;
    r46 = [TKKSRuntime safeIntegerFrom:v4 selectors:@[@"favoritingCount"] defaultValue:-1];
    if (r46 < 1) goto label_0x0f1e34;

label_0x0f2244: ;
    r47 = hook_or_fn_0x0f1ae8();
    r48 = [r38[0xb88] stringWithFormat:@"%@ %@"];

label_0x0f2274: ;
    goto label_0x0f1e54;
    goto label_0x0f22bc;

label_0x0f2288: ;
    r49 = hook_or_fn_0x0f2468(r47);
    if (!r49) goto label_0x0f22b8;
    r50 = [NSString stringWithFormat:@"%@ %@"];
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
    r1 = [(id)arg0 length];
    if (!r1) goto label_0x0f2320;
    r2 = [NSCharacterSet decimalDigitCharacterSet];
    r3 = [(id)arg0 rangeOfCharacterFromSet:r2];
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
    r1 = [TKKSRuntime safeStringFrom:arg0 selectors:@[@"title", @"selectedTitle", @"backupTitle", @"text", @"displayTitle"]];
    r2 = [NSCharacterSet whitespaceAndNewlineCharacterSet];
    r3 = [(id)r1 stringByTrimmingCharactersInSet:r2];
    r4 = hook_or_fn_0x0f22dc(r3, arg1, r2, @[@"title", @"selectedTitle", @"backupTitle", @"text", @"displayTitle"]);
    if (!r4) goto label_0x0f23c0;
    goto label_0x0f2454;

label_0x0f23b8: ;
    goto label_0x0f2458;

label_0x0f23c0: ;
    r5 = [TKKSRuntime safeStringFrom:arg0 selectors:@[@"countString", @"tabCountText", @"subTitle", @"subtitle", @"numText", @"badgeText"]];
    r6 = [NSCharacterSet whitespaceAndNewlineCharacterSet];
    r7 = [(id)r5 stringByTrimmingCharactersInSet:r6];
    r8 = hook_or_fn_0x0f2468(r7, r6, @[@"countString", @"tabCountText", @"subTitle", @"subtitle", @"numText", @"badgeText"]);
    if (!r8) goto label_0x0f2420;
    goto label_0x0f2450;

label_0x0f2420: ;
    r9 = [TKKSRuntime safeIntegerFrom:arg0 selectors:@[@"tabCount", @"count", @"tabNumber", @"tabNum"] defaultValue:-1];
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
    r1 = [(id)arg0 length];
    if (!r1) goto label_0x0f249c;
    r2 = [(id)arg0 length];
    if (r2 hi 12) goto label_0x0f249c;
    r3 = [(id)arg0 characterAtIndex:0];
    if ((r3 - 0x3a) >= -10) goto label_0x0f24b0;

label_0x0f249c: ;
    return 0;
    r4 = [NSCharacterSet characterSetWithCharactersInString:@"0123456789.,万亿wWkK+"];
    r5 = [(id)r4 invertedSet];
    r6 = [(id)arg0 rangeOfCharacterFromSet:r5];
    goto label_0x0f24a0;

label_0x0f24a0: ;
label_0x0f24b0: ;
    return (DYVal)DYVal();
}

// [0x0f24f4..0x0f25cc]
DYVal hook_or_fn_0x0f24f4(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12;
    DYVal v30;
    r1 = [(id)arg1 length];
    if (!r1) goto label_0x0f25c0;
    r2 = (arg0[0x28][0x10])(arg0[0x28], arg1, v30, arg3);
    r3 = [arg0[0x20] count];
    if (0 >= r3) goto label_0x0f25b8;
    r4 = [arg0[0x20] objectAtIndexedSubscript:0];
    r5 = [(id)r4 isEqualToString:arg1];
    if ((r5 & 1)) goto label_0x0f2590;
    r6 = [(id)r2 length];
    if (!r6) goto label_0x0f2584;
    r7 = (arg0[0x28][0x10])(arg0[0x28], r4, arg1, arg3);
    r8 = [(id)r7 isEqualToString:r2];
    if (r8) goto label_0x0f2590;
    goto label_0x0f252c;
    r9 = [(id)arg1 length];
    r10 = [(id)r4 length];
    if (r9 >= r10) goto label_0x0f25b0;
    r11 = [arg0[0x20] setObject:arg1 atIndexedSubscript:(0 + 1)];
    goto label_0x0f25bc;
    r12 = [(id)r4 addObject:arg1];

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
    r1 = [(id)arg1 length];
    if (r1 hi 2) goto label_0x0f260c;
    goto label_0x0f26a4;
    r2 = [@[@"特别行政区", @"自治区", @"省", @"市"] countByEnumeratingWithState:&local_0x0 objects:&local_0x48 count:16];
    if (!r2) goto label_0x0f2674;

label_0x0f262c: ;
    if ((*v8) == g_data_0x752ee8) goto label_0x0f263c;
    r3 = DY_SDK_CALL(objc_enumerationMutation, @[@"特别行政区", @"自治区", @"省", @"市"]);
    r4 = [(id)arg1 hasSuffix:(*v8)[0]];
    if (!r4) goto label_0x0f2660;
    r5 = [(id)arg1 length];
    r6 = [(*v8)[0] length];
    if (r5 hi (r6 + 1)) goto label_0x0f2680;
    if ((0 + 1) < r2) goto label_0x0f2630;
    r7 = [@[@"特别行政区", @"自治区", @"省", @"市"] countByEnumeratingWithState:&local_0x0 objects:&local_0x48 count:16];
    if (r7) goto label_0x0f262c;
    goto label_0x0f26a4;
    r8 = [(id)arg1 length];
    r9 = [(*v8)[0] length];
    r10 = [(id)arg1 substringToIndex:(r8 - r9)];
    if ((*stack_chk_guard) != (r6 + 1)) goto label_0x0f26bc;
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
    r1 = [NSCharacterSet whitespaceAndNewlineCharacterSet];
    r2 = [(id)arg1 stringByTrimmingCharactersInSet:r1];
    r3 = [(id)r2 length];
    if (!r3) goto label_0x0f27a0;
    r4 = [(id)r2 length];
    if (r4 hi 28) goto label_0x0f27a0;
    r5 = [(id)r2 containsString:@"添加"];
    if ((r5 & 1)) goto label_0x0f27a0;
    r6 = [(id)r2 containsString:@"填写"];
    if ((r6 & 1)) goto label_0x0f27a0;
    r7 = [(id)r2 containsString:@"编辑"];
    if ((r7 & 1)) goto label_0x0f27a0;
    r8 = [(id)r2 containsString:@"完善"];
    if ((r8 & 1)) goto label_0x0f27a0;
    r9 = [(id)r2 isEqualToString:@"更多"];
    if ((r9 & 1)) goto label_0x0f27a0;
    r10 = [(id)r2 isEqualToString:@"展开"];
    if ((r10 & 1)) goto label_0x0f27a0;
    r11 = [(id)r2 isEqualToString:@"收起"];
    if ((r11 & 1)) goto label_0x0f27a0;
    r12 = [arg0[0x20] containsObject:r2];
    if ((r12 & 1)) goto label_0x0f27a0;
    r13 = [arg0[0x20] addObject:r2];

label_0x0f27a0: ;
    return r2;
}

// [0x0f27ac..0x0f27dc]
DYVal hook_or_fn_0x0f27ac(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2;
    r1 = [(id)*(arg0 + 0x20) setRefreshScheduled:0];
    r2 = [(id)*(arg0 + 0x20) refreshAllDetailUI];
    return *(arg0 + 0x20);
}

// [0x0f642c..0x0f6460]
DYVal hook_or_fn_0x0f642c(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1;
    DYVal v19;
    r1 = [(id)arg0 array];
    return (v19[0x10])(v19, r1, arg2, arg3);
    return r1;
}

// [0x0f6460..0x0f64b0]
DYVal hook_or_fn_0x0f6460(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4;
    DYVal v0, v2;
    r1 = [arg0[0x20] containsObject:arg0[0x28]];
    if (!r1) goto label_0x0f648c;
    r2 = [(id)r1 removeObject:arg0[0x28]];
    goto label_0x0f6490;

label_0x0f648c: ;
    r3 = [(id)v0 addObject:v2];
    r4 = [arg0[0x20] array];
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
    r1 = NSUserDefaults.standardUserDefaults;
    r2 = [(id)r1 setObject:((arg1 == 0) ? NSArray0__struct : arg1) forKey:@"tkks.cards.orbitSids.v1"];
    r3 = [(id)*(arg0 + 0x20) scheduleDebouncedBroadcastForce:1];
    return *(arg0 + 0x20);
}

// [0x0f651c..0x0f6694] // Refs: NSCharacterSet, NSString
DYVal hook_or_fn_0x0f651c(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11;
    DYVal local_0x8;
    r1 = [arg0[0x20] textFields];
    r2 = [(id)r1 firstObject];
    r3 = [(id)r2 text];
    r4 = [NSCharacterSet whitespaceAndNewlineCharacterSet];
    r5 = [(id)r3 stringByTrimmingCharactersInSet:r4];
    r6 = [(id)r5 length];
    if (r6) goto label_0x0f65b0;

label_0x0f65b0: ;
    r7 = DY_SDK_CALL(arc4random_uniform, 0xf423f);
    r8 = [NSString stringWithFormat:@"cg_%u"];
    r9 = [NSString stringWithFormat:@"选择「%@」成员"];
    r10 = [(id)*(arg0 + 0x30) presentMultiFriendPickerFromViewController:arg0[0x28] title:r9 initialSids:NSArray0__struct completion:&local_0x8];
    return arg1;
    r11 = __Unwind_Resume(arg1, (arg0 + 0x30), arg0[0x28], r9);
    return (DYVal)DYVal();
}

// [0x0f6694..0x0f6784] // Keys: tkks.cards.customGroups.v1 | Refs: NSDictionary, NSUserDefaults
DYVal hook_or_fn_0x0f6694(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6, r7;
    DYVal local_0x28, local_0x8;
    DYVal stack_chk_guard, v1;
    r1 = [(id)*(arg0 + 0x30) customGroups];
    r2 = [(id)r1 mutableCopy];
    r3 = [NSDictionary dictionaryWithObjects:&local_0x28 forKeys:&local_0x8 count:4];
    r4 = [(id)r2 addObject:r3];
    r5 = NSUserDefaults.standardUserDefaults;
    r6 = [(id)r5 setObject:r2 forKey:@"tkks.cards.customGroups.v1"];
    r7 = [(id)*(arg0 + 0x30) selectGroupId:arg0[0x20]];
    if ((*stack_chk_guard) != @selector(iconOnlyMode)) goto label_0x0f6780;
    return r2;

label_0x0f6780: ;
    return (DYVal)DYVal();
}

// [0x0f6784..0x0f6794] // GlobalBlock struct @ 0x73dc58
DYVal __global_block_invoke_0x0f6784(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    return [(id)arg1 setPlaceholder:@"如：挚友 / 家人 / 工作"];
}

// [0x0f6794..0x0f67e8] // Refs: NSNotificationCenter
DYVal hook_or_fn_0x0f6794(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3;
    r1 = [(id)*(arg0 + 0x20) setPendingDebounceBlock:0];
    r2 = NSNotificationCenter.defaultCenter;
    r3 = [(id)r2 postNotificationName:@"TKKSCardDataBusDidUpdateNotification" object:*(arg0 + 0x20)];
    return r2;
}

// [0x0f67e8..0x0f6890] // GlobalBlock struct @ 0x73dc38
DYVal __global_block_invoke_0x0f67e8(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5;
    r1 = [(id)arg1 nativeIndexPath];
    r2 = [(id)arg2 nativeIndexPath];
    if (!r1) goto label_0x0f6868;
    if (!r2) goto label_0x0f6878;
    r3 = [(id)arg1 nativeIndexPath];
    r4 = [(id)arg2 nativeIndexPath];
    r5 = [(id)r3 compare:r4];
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
    r1 = NSNotificationCenter.defaultCenter;
    r2 = [(id)r1 postNotificationName:@"TKKSCardActiveGroupDidChangeNotification" object:arg0[0x20]];
    return r1;
}

// [0x0f68cc..0x0f68f0]
DYVal hook_or_fn_0x0f68cc(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1;
    r1 = [(id)*(arg0 + 0x20) scheduleDebouncedBroadcastForce:1];
    return *(arg0 + 0x20);
}

#pragma mark - @implementation TKKSCardDataBus

@implementation TKKSCardDataBus

// [0x0f27dc..0x0f2914]
- (id)init {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9;
    DYVal local_0x0, local_0x28;
    r1 = [super init];
    if (!r1) goto label_0x0f28f4;
    *(r1 + 0x18) = NSArray0__struct;
    *(r1 + 0x20) = NSDictionary0__struct;
    *(r1 + 0x10) = NSDictionary0__struct;
    *(r1 + 0x28) = NSArray0__struct;
    *(r1 + 0x30) = NSArray0__struct;
    r2 = [[TKKSMessageStore alloc] init];
    r3 = [(id)r1 ingestMessageStore:r2];
    r4 = UIDevice.currentDevice;
    r5 = [(id)r4 setBatteryMonitoringEnabled:1];
    *&local_0x28 = /* weak */ r1;
    r6 = NSNotificationCenter.defaultCenter;
    r7 = [NSOperationQueue mainQueue];
    r8 = [(id)r6 addObserverForName:@"TKKSMusicPlayerStateDidChangeNotification" object:0 queue:r7 usingBlock:&local_0x0];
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
    r1 = NSNotificationCenter.defaultCenter;
    r2 = [(id)r1 removeObserver:self[0x40]];

label_0x0f2950: ;
    r3 = [super dealloc];
    return;
}

// [0x0f2970..0x0f29c8] // Keys: tkks.cards.activeGroupId.v1
- (id)activeGroupId {
    DYVal r1, r2, r3;
    DYVal v1;
    r1 = NSUserDefaults.standardUserDefaults;
    r2 = [(id)r1 stringForKey:@"tkks.cards.activeGroupId.v1"];
    r3 = [(id)r2 length];
    return ((r3 == 0) ? @"all" : r2);
}

// [0x0f29c8..0x0f2a2c] // Keys: tkks.cards.syncGroupToList.v1
- (BOOL)syncGroupToList {
    DYVal r1, r2, r3;
    DYVal v1;
    r1 = NSUserDefaults.standardUserDefaults;
    r2 = [(id)r1 objectForKey:@"tkks.cards.syncGroupToList.v1"];
    if (!r2) goto label_0x0f2a18;
    r3 = [(id)r1 boolForKey:@"tkks.cards.syncGroupToList.v1"];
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
    r1 = NSUserDefaults.standardUserDefaults;
    r2 = [(id)r1 setBool:syncGroupToList forKey:@"tkks.cards.syncGroupToList.v1"];
    r3 = NSNotificationCenter.defaultCenter;
    r4 = [(id)r3 postNotificationName:@"TKKSCardActiveGroupDidChangeNotification" object:self];
    return;
}

// [0x0f2a90..0x0f2ae8] // Keys: tkks.cards.customGroups.v1
- (id)customGroups {
    DYVal r1, r2, r3, r4;
    DYVal cond, v1;
    r1 = NSUserDefaults.standardUserDefaults;
    r2 = [(id)r1 arrayForKey:@"tkks.cards.customGroups.v1"];
    r3 = [NSArray class];
    r4 = DY_SDK_CALL(objc_opt_isKindOfClass, r2, r3, @"tkks.cards.customGroups.v1");
    return ((cond != 0) ? r2 : NSArray0__struct);
}

// [0x0f2ae8..0x0f2b40] // Keys: tkks.cards.orbitSids.v1
- (id)orbitSids {
    DYVal r1, r2, r3, r4;
    DYVal cond, v1;
    r1 = NSUserDefaults.standardUserDefaults;
    r2 = [(id)r1 arrayForKey:@"tkks.cards.orbitSids.v1"];
    r3 = [NSArray class];
    r4 = DY_SDK_CALL(objc_opt_isKindOfClass, r2, r3, @"tkks.cards.orbitSids.v1");
    return ((cond != 0) ? r2 : NSArray0__struct);
}

// [0x0f2b40..0x0f2cc8]
- (id)activeCustomGroupSidSet {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12, r13, r14, r15, r16;
    DYVal r17, r18;
    DYVal local_0x0, local_0x40;
    DYVal stack_chk_guard, v8;
    r1 = [self syncGroupToList];
    if (!r1) goto label_0x0f2bc4;
    r2 = [self activeGroupId];
    r3 = [(id)r2 length];
    if (!r3) goto label_0x0f2bb8;
    r4 = [(id)r2 isEqualToString:@"all"];
    if ((r4 & 1)) goto label_0x0f2bb8;
    r5 = [(id)r2 isEqualToString:@"unread"];
    if ((r5 & 1)) goto label_0x0f2bb8;
    r6 = [(id)r2 isEqualToString:@"pinned"];
    if ((r6 & 1)) goto label_0x0f2bb8;
    r7 = [(id)r2 isEqualToString:@"group"];
    if (!(r7 & 1)) goto label_0x0f2bdc;

label_0x0f2bb8: ;
    goto label_0x0f2bc8;

label_0x0f2bc4: ;
    if ((*stack_chk_guard) != v8) goto label_0x0f2cc4;
    return 0;
    r8 = [self customGroups];
    r9 = [(id)r8 countByEnumeratingWithState:&local_0x0 objects:&local_0x40 count:16];
    if (!r9) goto label_0x0f2c80;

label_0x0f2c04: ;
    if ((*v8) == (*v8)) goto label_0x0f2c14;
    r10 = DY_SDK_CALL(objc_enumerationMutation, r8);

label_0x0f2c14: ;
    r11 = [v8[0] objectForKeyedSubscript:@"id"];
    r12 = [(id)r11 isEqualToString:r2];
    if (!(r12 & 1)) goto label_0x0f2c68;
    r13 = [v8[0] objectForKeyedSubscript:@"sids"];
    r14 = [NSArray class];
    r15 = DY_SDK_CALL(objc_opt_isKindOfClass, r13, r14, @"sids");
    if ((r15 & 1)) goto label_0x0f2c88;
    goto label_0x0f2c6c;
    if ((0 + 1) < r9) goto label_0x0f2c08;
    r16 = [(id)r8 countByEnumeratingWithState:&local_0x0 objects:&local_0x40 count:16];
    if (r16) goto label_0x0f2c04;

label_0x0f2c80: ;
    goto label_0x0f2cbc;

label_0x0f2c88: ;
    r17 = [v8[0] objectForKeyedSubscript:@"sids"];
    r18 = [NSSet setWithArray:r17];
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
    r1 = selectGroupId.length;
    r2 = NSUserDefaults.standardUserDefaults;
    r3 = [(id)r2 setObject:((r1 == 0) ? @"all" : selectGroupId) forKey:@"tkks.cards.activeGroupId.v1"];
    r4 = [self scheduleDebouncedBroadcastForce:1];
    r5 = DY_SDK_CALL(dispatch_async, dispatch_main_q, &local_0x8, 1, @"tkks.cards.activeGroupId.v1");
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
    r1 = [ingestMessageStore allItems];
    r2 = [((r1 == 0) ? NSArray0__struct : r1) count];
    if (r2 < 0x9c5) goto label_0x0f2dcc;
    r3 = [((r1 == 0) ? NSArray0__struct : r1) subarrayWithRange:0];
    r4 = [ingestMessageStore dailySkylightItems];
    r5 = [self setChatItems:r3];
    r6 = [TKKSCardMediaServer shared];
    r7 = [(id)r3 count];
    r8 = [NSMutableDictionary dictionaryWithCapacity:r7];
    r9 = [(id)r3 count];
    r10 = [NSMutableArray arrayWithCapacity:r9];
    r11 = [NSMutableDictionary dictionary];
    r12 = [self customGroups];
    r13 = [(id)r12 countByEnumeratingWithState:&local_0x240 objects:(v29 - 0x100) count:16];
    if (!r13) goto label_0x0f3054;

label_0x0f2eb8: ;

label_0x0f2ebc: ;
    if ((*v8) == @selector(iconOnlyMode)) goto label_0x0f2ecc;
    r14 = DY_SDK_CALL(objc_enumerationMutation, r12);

label_0x0f2ecc: ;
    r15 = [v8[0] objectForKeyedSubscript:@"id"];
    r16 = [NSString class];
    r17 = DY_SDK_CALL(objc_opt_isKindOfClass, r15, r16, @"id");
    if (!(r17 & 1)) goto label_0x0f302c;
    r18 = [v8[0] objectForKeyedSubscript:@"sids"];
    r19 = [NSArray class];
    r20 = DY_SDK_CALL(objc_opt_isKindOfClass, r18, r19, @"sids");
    if (!(r20 & 1)) goto label_0x0f3030;
    r21 = [v8[0] objectForKeyedSubscript:@"sids"];
    r22 = [(id)r21 countByEnumeratingWithState:&local_0x200 objects:&local_0x6e0 count:16];
    if (!r22) goto label_0x0f3028;

label_0x0f2f64: ;

label_0x0f2f68: ;
    if ((*v8) == @selector(iconOnlyMode)) goto label_0x0f2f78;
    r23 = DY_SDK_CALL(objc_enumerationMutation, r21);

label_0x0f2f78: ;
    r24 = [NSString class];
    r25 = DY_SDK_CALL(objc_opt_isKindOfClass, v8[0], r24);
    if (!(r25 & 1)) goto label_0x0f2ffc;
    r26 = [(id)r11 objectForKeyedSubscript:v8[0]];
    if (r26) goto label_0x0f2fc8;
    r27 = [NSMutableArray array];
    r28 = [(id)r11 setObject:r27 forKeyedSubscript:v8[0]];
    r29 = [(id)r11 objectForKeyedSubscript:v8[0]];
    r30 = [v8[0] objectForKeyedSubscript:@"id"];
    r31 = [(id)r29 addObject:r30];
    if ((0 + 1) < r22) goto label_0x0f2f68;
    r32 = [(id)r21 countByEnumeratingWithState:&local_0x200 objects:&local_0x6e0 count:16];
    if (r32) goto label_0x0f2f64;

label_0x0f3028: ;

label_0x0f3030: ;
    if ((0 + 1) < r13) goto label_0x0f2ebc;
    r33 = [(id)r12 countByEnumeratingWithState:&local_0x240 objects:(v29 - 0x100) count:16];
    if (r33) goto label_0x0f2eb8;

label_0x0f3060: ;
    r34 = [(id)r12 count];
    if (0 >= r34) goto label_0x0f3498;
    r35 = [(id)r12 objectAtIndexedSubscript:0];
    r36 = [(id)r35 identifier];
    r37 = [(id)r36 length];
    if (!r37) goto label_0x0f30b0;
    r38 = [(id)r35 identifier];
    goto label_0x0f30cc;

label_0x0f30b0: ;
    r39 = [NSString stringWithFormat:@"chat_%lu"];
    r40 = [(id)r36 setObject:r35 forKeyedSubscript:r39];
    r41 = [(id)r11 objectForKeyedSubscript:r39];
    if (!r41) goto label_0x0f30fc;
    goto label_0x0f3110;
    r42 = [NSMutableArray array];

label_0x0f3110: ;
    r43 = [(id)r35 category];
    if (r43 != 1) goto label_0x0f3134;
    r44 = [(id)r42 addObject:@"group"];

label_0x0f3134: ;
    r45 = [NSString stringWithFormat:@"c_%@"];
    r46 = [(id)r35 avatarURL];
    r47 = [(id)r35 placeholderAvatar];
    r48 = [(id)r35 title];
    r49 = [(id)r6 registerAvatarForKey:r45 urlString:r46 fallbackImage:r47 displayName:r48];
    r50 = [(id)r35 title];
    r51 = [(id)r35 subtitle];
    r52 = [(id)r35 timeText];
    r53 = [(id)r35 hasUnreadDot];
    r54 = [(id)r35 unreadCount];
    r55 = [NSNumber numberWithInteger:((r52 > 0) ? r54 : r53)];
    r56 = [(id)r35 hasUnreadDot];
    r57 = [NSNumber numberWithBool:r56];
    r58 = [(id)r35 isPinned];
    r59 = [NSNumber numberWithBool:r58];
    r60 = [(id)r35 category];
    r61 = [NSNumber numberWithInt:(r60 == 1)];
    r62 = [(id)r35 category];
    r63 = [NSNumber numberWithInt:(r62 == 2)];
    r64 = [(id)r35 isMuted];
    r65 = [NSNumber numberWithBool:r64];
    r66 = [(id)r35 streakDays];
    r67 = [NSNumber numberWithInteger:r64];
    r68 = [(id)r35 streakText];
    r69 = [NSDictionary dictionaryWithObjects:&local_0x658 forKeys:&local_0x5d0 count:17];
    r70 = [(id)r10 addObject:r69];
    goto label_0x0f3060;
    r71 = [NSMutableArray array];
    r72 = [((r4 == 0) ? NSArray0__struct : r4) countByEnumeratingWithState:&local_0x1c0 objects:&local_0x550 count:16];
    if (!r72) goto label_0x0f3560;

label_0x0f34d0: ;

label_0x0f34d4: ;
    if ((*v8) == @selector(iconOnlyMode)) goto label_0x0f34e4;
    r73 = DY_SDK_CALL(objc_enumerationMutation, ((r4 == 0) ? NSArray0__struct : r4));

label_0x0f34e4: ;
    r74 = [v8[0] isDailyCreator];
    if (!r74) goto label_0x0f3508;
    goto label_0x0f3540;

label_0x0f3508: ;
    r75 = [v8[0] isSystemShortcut];
    if ((r75 & 1)) goto label_0x0f3540;
    r76 = [v8[0] identifier];
    r77 = [(id)r76 length];
    if (!r77) goto label_0x0f353c;
    r78 = [(id)r71 addObject:v8[0]];

label_0x0f353c: ;
    if ((0 + 1) < r72) goto label_0x0f34d4;
    r79 = [((r4 == 0) ? NSArray0__struct : r4) countByEnumeratingWithState:&local_0x1c0 objects:&local_0x550 count:16];
    if (r79) goto label_0x0f34d0;
    goto label_0x0f3564;

label_0x0f3560: ;
    r80 = [(id)r71 sortWithOptions:16 usingComparator:__global_block_0x0f67e8];
    if (0) goto label_0x0f359c;
    r81 = [self fallbackDailyCreator];
    r82 = [(id)r71 insertObject:r81 atIndex:0];
    if (0) goto label_0x0f35b0;

label_0x0f35b0: ;
    r83 = [NSMutableDictionary dictionary];
    r84 = [(id)r71 count];
    r85 = [NSMutableArray arrayWithCapacity:r84];
    r86 = [(id)r71 countByEnumeratingWithState:&local_0x180 objects:&local_0x4d0 count:16];
    if (!r86) goto label_0x0f3e40;

label_0x0f3610: ;

label_0x0f3618: ;
    if ((*v8) == @selector(iconOnlyMode)) goto label_0x0f3628;
    r87 = DY_SDK_CALL(objc_enumerationMutation, r71);

label_0x0f3628: ;
    r88 = [v8[0] nativeIndexPath];
    if (!r88) goto label_0x0f3674;
    r89 = [(id)r88 section];
    r90 = [(id)r88 item];
    r91 = [NSString stringWithFormat:@"sky:%ld:%ld"];
    goto label_0x0f3684;

label_0x0f3674: ;
    r92 = [v8[0] dailyActionID];
    r93 = [(id)r92 length];
    if (!r93) goto label_0x0f3dd8;
    r94 = [(id)r83 objectForKeyedSubscript:r92];
    if (r94) goto label_0x0f3dd8;
    r95 = [v8[0] externalDailyTarget];
    r96 = [(id)r83 setObject:r95 forKeyedSubscript:r92];
    r97 = [v8[0] dailyActionID];
    r98 = [(id)r83 setObject:r95 forKeyedSubscript:r97];
    if (!r88) goto label_0x0f3730;
    r99 = [(id)r88 section];
    if (r99) goto label_0x0f3730;
    r100 = [(id)r88 item];
    r101 = [NSString stringWithFormat:@"sky:%ld"];
    r102 = [(id)r101 setObject:@"sky:%ld" forKeyedSubscript:r101];
    r103 = [v8[0] isDailyCreator];
    if (!r103) goto label_0x0f3774;
    r104 = [v8[0] avatarURL];
    r105 = [(id)r104 length];
    if (!r105) goto label_0x0f3758;
    goto label_0x0f3774;

label_0x0f3758: ;
    r106 = [v8[0] fallbackImage];
    if (!r106) goto label_0x0f3dec;
    r107 = [v8[0] avatarURL];
    r108 = [(id)r107 length];
    if (!r108) goto label_0x0f37a8;
    r109 = [v8[0] avatarURL];
    goto label_0x0f37dc;

label_0x0f37a8: ;
    r110 = [v8[0] fallbackImage];
    r111 = [NSString stringWithFormat:@"local:%p"];
    r112 = [v8[0] identifier];
    r113 = [(id)r112 length];
    r114 = [v8[0] identifier];
    r115 = [NSString stringWithFormat:@"%lu:%@:%@"];
    r116 = [(id)r115 dataUsingEncoding:4];
    r117 = [(id)r116 bytes];
    r118 = [(id)r116 length];
    r119 = DY_SDK_CALL(CC_SHA256, r117, r118, (v29 - 0x80));
    r120 = [NSMutableString stringWithString:@"d_"];

label_0x0f3888: ;
    if (0 == 16) goto label_0x0f38b0;
    r121 = [(id)r120 appendFormat:@"%02x"];
    goto label_0x0f3888;
    r122 = [v8[0] avatarURL];
    r123 = [v8[0] fallbackImage];
    r124 = [v8[0] displayName];
    r125 = [(id)r6 registerAvatarForKey:r120 urlString:r122 fallbackImage:r123 displayName:r124];
    r126 = [(id)r125 length];
    if (!r126) goto label_0x0f3978;
    r127 = [v8[0] isDailyCreator];
    if ((r127 & 1)) goto label_0x0f3978;
    r128 = [v8[0] dailyActionID];
    r129 = [(id)r128 hash];
    r130 = [v8[0] isLive];
    r131 = [(id)r125 stringByAppendingFormat:@"?v=%lx_%d"];

label_0x0f3978: ;
    r132 = [v8[0] isDailyCreator];
    if ((r132 & 1)) goto label_0x0f39fc;
    r133 = [v8[0] isLive];
    if ((r133 & 1)) goto label_0x0f39fc;
    r134 = [v8[0] hasStory];
    if (!r134) goto label_0x0f39c4;
    r135 = [v8[0] storyUnread];
    goto label_0x0f39f4;

label_0x0f39c4: ;
    r136 = [v8[0] onlineKnown];
    if (!r136) goto label_0x0f39fc;
    r137 = [v8[0] isOnline];

label_0x0f39f4: ;

label_0x0f39fc: ;
    r138 = [(id)r85 count];
    r139 = [NSNumber numberWithUnsignedInteger:r138];
    r140 = [v8[0] dailyActionID];
    r141 = [v8[0] storyID];
    r142 = [v8[0] uid];
    r143 = [(id)r142 length];
    if (!r143) goto label_0x0f3acc;
    r144 = [v8[0] uid];
    goto label_0x0f3adc;

label_0x0f3acc: ;
    r145 = [v8[0] identifier];

label_0x0f3adc: ;
    r146 = [v8[0] conversationID];
    r147 = [(id)r146 length];
    if (!r147) goto label_0x0f3b1c;
    r148 = [v8[0] conversationID];
    goto label_0x0f3b2c;

label_0x0f3b1c: ;
    r149 = [v8[0] identifier];

label_0x0f3b2c: ;
    r150 = [v8[0] displayName];
    r151 = [v8[0] isLive];
    r152 = [NSNumber numberWithBool:r151];
    r153 = [v8[0] isLive];
    r154 = [NSNumber numberWithBool:r153];
    r155 = [v8[0] isDailyCreator];
    r156 = [NSNumber numberWithBool:r155];
    r157 = [v8[0] onlineKnown];
    r158 = [NSNumber numberWithBool:r157];
    r159 = [v8[0] storyUnread];
    r160 = [NSNumber numberWithBool:r159];
    r161 = [v8[0] hasStory];
    r162 = [NSNumber numberWithBool:r161];
    r163 = [v8[0] isOnline];
    r164 = [NSNumber numberWithBool:r163];
    r165 = [v8[0] isLive];
    if (!(r165 & 1)) goto label_0x0f3cfc;
    goto label_0x0f3d04;
    r166 = [v8[0] hasStory];

label_0x0f3d04: ;
    r167 = [NSNumber numberWithInt:v2];
    r168 = [v8[0] badgeText];
    r169 = [NSDictionary dictionaryWithObjects:&local_0x438 forKeys:&local_0x3a0 count:19];
    r170 = [(id)r85 addObject:r169];
    if ((0 + 1) < r167) goto label_0x0f3618;
    goto label_0x0f3e2c;

label_0x0f3dec: ;
    r171 = [self selfUserInfo];
    r172 = [(id)r171 objectForKeyedSubscript:@"avatarUrl"];
    goto label_0x0f3918;

label_0x0f3e2c: ;
    r173 = [(id)r71 countByEnumeratingWithState:&local_0x180 objects:&local_0x4d0 count:16];
    if (r173) goto label_0x0f3610;
    r174 = [NSMutableSet set];
    r175 = [(id)r83 allValues];
    r176 = [NSOrderedSet orderedSetWithArray:r175];
    r177 = [(id)r176 array];
    r178 = [(id)r177 countByEnumeratingWithState:&local_0x140 objects:&local_0x320 count:16];
    if (!r178) goto label_0x0f40b8;

label_0x0f3ed8: ;

label_0x0f3ee0: ;
    if ((*v8) == TKKSChatBackingState) goto label_0x0f3ef0;
    r179 = DY_SDK_CALL(objc_enumerationMutation, r177);

label_0x0f3ef0: ;
    r180 = [v8[0] isSystemShortcut];
    if ((r180 & 1)) goto label_0x0f4098;
    r181 = [v8[0] uid];
    r182 = [v8[0] secUid];
    r183 = [v8[0] conversationID];
    r184 = [v8[0] identifier];
    r185 = [NSArray arrayWithObjects:&local_0x280 count:4];
    r186 = [(id)r185 countByEnumeratingWithState:&local_0x100 objects:&local_0x2a0 count:16];
    if (!r186) goto label_0x0f408c;

label_0x0f3fcc: ;

label_0x0f3fd0: ;
    if ((*v8) == @selector(iconOnlyMode)) goto label_0x0f3fe0;
    r187 = DY_SDK_CALL(objc_enumerationMutation, r185);

label_0x0f3fe0: ;
    r188 = [v8[0] length];
    if (!r188) goto label_0x0f4070;
    r189 = [v8[0] hasPrefix:@"sky:"];
    if ((r189 & 1)) goto label_0x0f4070;
    r190 = [v8[0] hasPrefix:@"daily:"];
    if ((r190 & 1)) goto label_0x0f4070;
    r191 = [(id)r174 containsObject:v8[0]];
    if ((r191 & 1)) goto label_0x0f4070;
    r192 = [(id)r83 objectForKeyedSubscript:v8[0]];
    if (!r192) goto label_0x0f4064;
    r193 = [(id)r83 objectForKeyedSubscript:v8[0]];
    if (r193 == v8[0]) goto label_0x0f4064;
    r194 = [(id)r174 addObject:v8[0]];
    r195 = [(id)r83 removeObjectForKey:v8[0]];
    goto label_0x0f4070;

label_0x0f4064: ;
    r196 = [(id)r83 setObject:v8[0] forKeyedSubscript:v8[0]];
    if ((0 + 1) < r186) goto label_0x0f3fd0;
    r197 = [(id)r185 countByEnumeratingWithState:&local_0x100 objects:&local_0x2a0 count:16];
    if (r197) goto label_0x0f3fcc;
    if ((0 + 1) < (0 + 1)) goto label_0x0f3ee0;
    r198 = [(id)r177 countByEnumeratingWithState:&local_0x140 objects:&local_0x320 count:16];
    if (r198) goto label_0x0f3ed8;
    r199 = [self setChatBySid:&local_0x140];
    r200 = [self setDailyById:r83];
    r201 = [self cachedAllFriends];
    r202 = [(id)r201 isEqualToArray:r10];
    if (!(r202 & 1)) goto label_0x0f412c;
    r203 = [self cachedDailyDicts];
    r204 = [(id)r203 isEqualToArray:r85];
    if (!(r204 & 1)) goto label_0x0f413c;
    goto label_0x0f4154;
    r205 = [self setCachedAllFriends:r10];
    r206 = [self setCachedDailyDicts:r85];
    r207 = [self scheduleDebouncedBroadcastForce:0];
    if ((*stack_chk_guard) != v8) goto label_0x0f41a0;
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
    r1 = [self pendingDebounceBlock];
    if ((scheduleDebouncedBroadcastForce & 1)) goto label_0x0f41d4;
    if (r1) goto label_0x0f4280;

label_0x0f41d4: ;
    r2 = [self pendingDebounceBlock];
    if (!r2) goto label_0x0f4210;
    r3 = [self pendingDebounceBlock];
    r4 = DY_SDK_CALL(dispatch_block_cancel, r3);
    r5 = [self setPendingDebounceBlock:0];
    *&local_0x28 = /* weak */ self;
    r6 = DY_SDK_CALL(dispatch_block_create, 0, &local_0x0, 0);
    r7 = [self setPendingDebounceBlock:r6];
    r8 = DY_SDK_CALL(dispatch_time, 0, ((scheduleDebouncedBroadcastForce != 0) ? 0x1c9c380 : 0x7270e00), r6);
    r9 = DY_SDK_CALL(dispatch_after, r8, dispatch_main_q, r6);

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
    r1 = chatItemForSid.length;
    if (!r1) goto label_0x0f42e8;
    r2 = [self chatBySid];
    r3 = [(id)r2 objectForKeyedSubscript:chatItemForSid];
    if (!r3) goto label_0x0f42f0;
    goto label_0x0f4384;

label_0x0f42e8: ;
    goto label_0x0f4388;
    r4 = [self chatItems];
    r5 = [(id)r4 countByEnumeratingWithState:&local_0x0 objects:&local_0x40 count:16];
    if (!r5) goto label_0x0f436c;

label_0x0f4310: ;
    if ((*v8) == (*v8)) goto label_0x0f4320;
    r6 = DY_SDK_CALL(objc_enumerationMutation, r4);
    r7 = [(*v8)[0] identifier];
    r8 = [(id)r7 isEqualToString:chatItemForSid];
    if (r8) goto label_0x0f4378;
    r9 = [(*v8)[0] title];
    r10 = [(id)r9 isEqualToString:chatItemForSid];
    if ((r10 & 1)) goto label_0x0f437c;
    if ((0 + 1) < r5) goto label_0x0f4314;
    r11 = [(id)r4 countByEnumeratingWithState:&local_0x0 objects:&local_0x40 count:16];
    if (r11) goto label_0x0f4310;
    goto label_0x0f4384;
    if ((*stack_chk_guard) != (*v8)) goto label_0x0f43a0;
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
    r1 = [[TKKSSkylightAvatarItem alloc] init];
    r2 = [(id)r1 setIdentifier:@"daily:create"];
    r3 = [(id)r1 setDisplayName:@"限时日常"];
    r4 = [(id)r1 setIsSystemShortcut:1];
    return r1;
}

// [0x0f43f0..0x0f4464]
- (id)dailyCreationItem {
    DYVal r1, r2, r3;
    r1 = [self dailyById];
    r2 = [(id)r1 objectForKeyedSubscript:@"daily:create"];
    if (!r2) goto label_0x0f443c;
    goto label_0x0f4450;

label_0x0f443c: ;
    r3 = [(id)r2 fallbackDailyCreator];
    return r3;

label_0x0f4450: ;
    return (id)DYVal();
}

// [0x0f4464..0x0f464c]
- (id)selfUserInfo {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11;
    DYVal local_0x28, local_0x8;
    DYVal stack_chk_guard;
    r1 = [TKKSRuntime safeObjectFrom:NSClassFromString(@"AWEUserService") selectors:@[@"sharedService"]];
    r2 = [TKKSRuntime safeObjectFrom:r1 selectors:@[@"currentLoginUser"]];
    r3 = [TKKSRuntime safeStringFrom:r2 selectors:@[@"userID", @"uid"]];
    r4 = [TKKSRuntime safeStringFrom:r2 selectors:@[@"nickname", @"shortID"]];
    r5 = [TKKSConfig shared];
    r6 = [(id)r5 namedImageForKey:@"profile_self_avatar"];
    r7 = [TKKSCardMediaServer shared];
    r8 = [((r3 == 0) ? @"" : r3) length];
    if (!r8) goto label_0x0f45a8;
    r9 = [NSString stringWithFormat:@"self_%@"];
    goto label_0x0f45b0;

label_0x0f45a8: ;
    r10 = [(id)r7 registerAvatarForKey:@"self_me" urlString:0 fallbackImage:r6 displayName:((r4 == 0) ? @"我" : r4)];
    if (!r8) goto label_0x0f45d4;
    r11 = [NSDictionary dictionaryWithObjects:&local_0x28 forKeys:&local_0x8 count:4];
    if ((*stack_chk_guard) != (*stack_chk_guard)) goto label_0x0f4648;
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
    r1 = [self cachedAllFriends];
    r2 = [NSMutableArray array];
    r3 = [NSMutableArray array];
    r4 = [NSMutableArray array];
    r5 = [((r1 == 0) ? NSArray0__struct : r1) countByEnumeratingWithState:&local_0x170 objects:(v29 - 0xe0) count:16];
    if (!r5) goto label_0x0f47e0;

label_0x0f4708: ;

label_0x0f470c: ;
    if ((*v8) == (*NSArray0__struct)) goto label_0x0f471c;
    r6 = DY_SDK_CALL(objc_enumerationMutation, ((r1 == 0) ? NSArray0__struct : r1));

label_0x0f471c: ;
    r7 = [v8[0] objectForKeyedSubscript:@"unread"];
    r8 = [(id)r7 integerValue];
    if (r8 < 1) goto label_0x0f4758;
    r9 = [(id)r2 addObject:v8[0]];

label_0x0f4758: ;
    r10 = [v8[0] objectForKeyedSubscript:@"pinned"];
    r11 = [(id)r10 boolValue];
    if (!r11) goto label_0x0f4790;
    r12 = [(id)r3 addObject:v8[0]];
    r13 = [v8[0] objectForKeyedSubscript:@"isGroup"];
    r14 = [(id)r13 boolValue];
    if (!r14) goto label_0x0f47c0;
    r15 = [(id)r4 addObject:v8[0]];
    if ((0 + 1) < r5) goto label_0x0f470c;
    r16 = [((r1 == 0) ? NSArray0__struct : r1) countByEnumeratingWithState:&local_0x170 objects:(v29 - 0xe0) count:16];
    if (r16) goto label_0x0f4708;
    goto label_0x0f47e8;

label_0x0f47e0: ;

label_0x0f47e8: ;
    r17 = [((r1 == 0) ? NSArray0__struct : r1) count];
    r18 = [NSNumber numberWithUnsignedInteger:r17];
    r19 = [((r1 == 0) ? NSArray0__struct : r1) count];
    r20 = [NSNumber numberWithUnsignedInteger:r19];
    r21 = [NSNumber numberWithInteger:0];
    r22 = [NSNumber numberWithInteger:0];
    r23 = [NSDictionary dictionaryWithObjects:&local_0x570 forKeys:&local_0x530 count:8];
    r24 = [(id)r2 count];
    r25 = [NSNumber numberWithUnsignedInteger:r24];
    r26 = [(id)r2 count];
    r27 = [NSNumber numberWithUnsignedInteger:r26];
    r28 = [NSNumber numberWithInteger:0];
    r29 = [NSNumber numberWithInteger:0];
    r30 = [NSDictionary dictionaryWithObjects:&local_0x4f0 forKeys:&local_0x4b0 count:8];
    r31 = [(id)r3 count];
    r32 = [NSNumber numberWithUnsignedInteger:r31];
    r33 = [(id)r3 count];
    r34 = [NSNumber numberWithUnsignedInteger:r33];
    r35 = [NSNumber numberWithInteger:(r8 + v8)];
    r36 = [NSNumber numberWithInteger:(r8 + v8)];
    r37 = [NSDictionary dictionaryWithObjects:&local_0x470 forKeys:&local_0x430 count:8];
    r38 = [(id)r4 count];
    r39 = [NSNumber numberWithUnsignedInteger:r38];
    r40 = [(id)r4 count];
    r41 = [NSNumber numberWithUnsignedInteger:r40];
    r42 = [NSNumber numberWithInteger:(r8 + (r8 + v8))];
    r43 = [NSNumber numberWithInteger:(r8 + (r8 + v8))];
    r44 = [NSDictionary dictionaryWithObjects:&local_0x3f0 forKeys:&local_0x3b0 count:8];
    r45 = [NSArray arrayWithObjects:(v29 - 0x100) count:4];
    r46 = [NSMutableArray arrayWithArray:r45];
    r47 = [((r1 == 0) ? NSArray0__struct : r1) count];
    r48 = [NSMutableDictionary dictionaryWithCapacity:r47];
    r49 = [((r1 == 0) ? NSArray0__struct : r1) countByEnumeratingWithState:&local_0x130 objects:&local_0x330 count:16];
    if (!r49) goto label_0x0f4d18;

label_0x0f4cc4: ;

label_0x0f4cc8: ;
    if ((*v8) == @selector(iconOnlyMode)) goto label_0x0f4cd8;
    r50 = DY_SDK_CALL(objc_enumerationMutation, ((r1 == 0) ? NSArray0__struct : r1));

label_0x0f4cd8: ;
    r51 = [v8[0] objectForKeyedSubscript:@"sid"];
    r52 = [(id)r48 setObject:v8[0] forKeyedSubscript:r51];
    if ((0 + 1) < r49) goto label_0x0f4cc8;
    r53 = [((r1 == 0) ? NSArray0__struct : r1) countByEnumeratingWithState:&local_0x130 objects:&local_0x330 count:16];
    if (r53) goto label_0x0f4cc4;
    r54 = [self customGroups];
    r55 = [(id)r54 countByEnumeratingWithState:&local_0xf0 objects:&local_0x2b0 count:16];
    if (!r55) goto label_0x0f50ac;

label_0x0f4d60: ;
    if ((*v8) == (*v8)) goto label_0x0f4d74;
    r56 = DY_SDK_CALL(objc_enumerationMutation, r54);

label_0x0f4d74: ;
    r57 = [v8[0] objectForKeyedSubscript:@"id"];
    r58 = [NSString class];
    r59 = DY_SDK_CALL(objc_opt_isKindOfClass, r57, r58, @"id");
    if (!(r59 & 1)) goto label_0x0f4db8;
    r60 = [v8[0] objectForKeyedSubscript:@"id"];
    r61 = [v8[0] objectForKeyedSubscript:@"name"];
    r62 = [NSString class];
    r63 = DY_SDK_CALL(objc_opt_isKindOfClass, r61, r62, @"name");
    if (!(r63 & 1)) goto label_0x0f4dfc;
    r64 = [v8[0] objectForKeyedSubscript:@"name"];
    r65 = [v8[0] objectForKeyedSubscript:@"icon"];
    r66 = [NSString class];
    r67 = DY_SDK_CALL(objc_opt_isKindOfClass, r65, r66, @"icon");
    if (!(r67 & 1)) goto label_0x0f4e4c;
    r68 = [v8[0] objectForKeyedSubscript:@"icon"];
    r69 = [v8[0] objectForKeyedSubscript:@"sids"];
    r70 = [NSArray class];
    r71 = DY_SDK_CALL(objc_opt_isKindOfClass, r69, r70, @"sids");
    if (!(r71 & 1)) goto label_0x0f4e88;
    r72 = [v8[0] objectForKeyedSubscript:@"sids"];
    r73 = [(id)r60 length];
    if (!r73) goto label_0x0f507c;
    r74 = [NSMutableArray array];
    r75 = [(id)r72 countByEnumeratingWithState:&local_0xb0 objects:&local_0x230 count:16];
    if (!r75) goto label_0x0f4f48;

label_0x0f4ed0: ;

label_0x0f4ed4: ;
    if ((*v8) == @selector(iconOnlyMode)) goto label_0x0f4ee4;
    r76 = DY_SDK_CALL(objc_enumerationMutation, r72);

label_0x0f4ee4: ;
    r77 = [(id)r48 objectForKeyedSubscript:v8[0]];
    if (!r77) goto label_0x0f4f28;
    r78 = [(id)r74 addObject:r77];
    r79 = [(id)r77 objectForKeyedSubscript:@"unread"];
    r80 = [(id)r79 integerValue];
    if ((0 + 1) < r75) goto label_0x0f4ed4;
    r81 = [(id)r72 countByEnumeratingWithState:&local_0xb0 objects:&local_0x230 count:16];
    if (r81) goto label_0x0f4ed0;
    goto label_0x0f4f4c;

label_0x0f4f48: ;
    r82 = [(id)r74 count];
    r83 = [NSNumber numberWithUnsignedInteger:r82];
    r84 = [(id)r74 count];
    r85 = [NSNumber numberWithUnsignedInteger:r84];
    r86 = [NSNumber numberWithInteger:0];
    r87 = [NSNumber numberWithInteger:0];
    r88 = [NSDictionary dictionaryWithObjects:&local_0x1f0 forKeys:&local_0x1b0 count:8];
    r89 = [(id)r46 addObject:r88];
    if ((0 + 1) < r55) goto label_0x0f4d64;
    r90 = [(id)r54 countByEnumeratingWithState:&local_0xf0 objects:&local_0x2b0 count:16];
    if (r90) goto label_0x0f4d60;
    if ((*stack_chk_guard) != r55) goto label_0x0f50dc;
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
    r1 = [TKKSConfig shared];
    r2 = [(id)r1 appearanceMode];
    r3 = [(id)r1 appearanceMode];
    if (r3) goto label_0x0f5158;
    r4 = [UITraitCollection currentTraitCollection];
    r5 = [(id)r4 userInterfaceStyle];
    r6 = hook_or_fn_0x038560(r4, 26, 0, 0);
    if (!r6) goto label_0x0f517c;
    r7 = [(id)r1 liquidGlassMode];
    goto label_0x0f5180;

label_0x0f517c: ;

label_0x0f5180: ;
    r8 = [self cachedAllFriends];
    r9 = [self cachedDailyDicts];
    r10 = [self buildGroupItemsArray];
    r11 = [((r8 == 0) ? NSArray0__struct : r8) countByEnumeratingWithState:&local_0x1c0 objects:(v29 - 0xe0) count:16];
    if (!r11) goto label_0x0f525c;

label_0x0f5208: ;

label_0x0f520c: ;
    if ((*v8) == (*v8)) goto label_0x0f521c;
    r12 = DY_SDK_CALL(objc_enumerationMutation, ((r8 == 0) ? NSArray0__struct : r8));

label_0x0f521c: ;
    r13 = [v8[0] objectForKeyedSubscript:@"unread"];
    r14 = [(id)r13 integerValue];
    if ((0 + 1) < r11) goto label_0x0f520c;
    r15 = [((r8 == 0) ? NSArray0__struct : r8) countByEnumeratingWithState:&local_0x1c0 objects:(v29 - 0xe0) count:16];
    if (r15) goto label_0x0f5208;
    goto label_0x0f5260;

label_0x0f525c: ;

label_0x0f5260: ;
    r16 = [((r9 == 0) ? NSArray0__struct : r9) countByEnumeratingWithState:&local_0x180 objects:&local_0x5d0 count:16];
    if (!r16) goto label_0x0f531c;

label_0x0f529c: ;

label_0x0f52a0: ;
    if ((*v8) == (*v8)) goto label_0x0f52b4;
    r17 = DY_SDK_CALL(objc_enumerationMutation, ((r9 == 0) ? NSArray0__struct : r9));

label_0x0f52b4: ;
    r18 = [v8[0] objectForKeyedSubscript:@"isLive"];
    r19 = [(id)r18 boolValue];
    r20 = [v8[0] objectForKeyedSubscript:@"isOnline"];
    r21 = [(id)r20 boolValue];
    if ((0 + 1) < r16) goto label_0x0f52a0;
    r22 = [((r9 == 0) ? NSArray0__struct : r9) countByEnumeratingWithState:&local_0x180 objects:&local_0x5d0 count:16];
    if (r22) goto label_0x0f529c;
    goto label_0x0f5324;

label_0x0f531c: ;
    r23 = [self orbitSids];
    r24 = [NSMutableArray array];
    r25 = [(id)r23 count];
    if (!r25) goto label_0x0f54a8;
    r26 = [((r8 == 0) ? NSArray0__struct : r8) count];
    r27 = [NSMutableDictionary dictionaryWithCapacity:r26];
    r28 = [((r8 == 0) ? NSArray0__struct : r8) countByEnumeratingWithState:&local_0x140 objects:&local_0x550 count:16];
    if (!r28) goto label_0x0f5408;

label_0x0f53ac: ;

label_0x0f53b0: ;
    if ((*v8) == @selector(iconOnlyMode)) goto label_0x0f53c0;
    r29 = DY_SDK_CALL(objc_enumerationMutation, ((r8 == 0) ? NSArray0__struct : r8));

label_0x0f53c0: ;
    r30 = [v8[0] objectForKeyedSubscript:@"sid"];
    r31 = [(id)r27 setObject:v8[0] forKeyedSubscript:r30];
    if ((0 + 1) < r28) goto label_0x0f53b0;
    r32 = [((r8 == 0) ? NSArray0__struct : r8) countByEnumeratingWithState:&local_0x140 objects:&local_0x550 count:16];
    if (r32) goto label_0x0f53ac;
    r33 = [@"sid" countByEnumeratingWithState:&local_0x100 objects:&local_0x4d0 count:16];
    if (!r33) goto label_0x0f54a0;

label_0x0f5430: ;

label_0x0f5434: ;
    if ((*v8) == (*v8)) goto label_0x0f5444;
    r34 = DY_SDK_CALL(objc_enumerationMutation);

label_0x0f5444: ;
    r35 = [(id)r27 objectForKeyedSubscript:v8[0]];
    if (!r35) goto label_0x0f5484;
    r36 = [(id)r27 objectForKeyedSubscript:v8[0]];
    r37 = [(id)r36 addObject:r36];
    if ((0 + 1) < r33) goto label_0x0f5434;
    r38 = [(id)r36 countByEnumeratingWithState:&local_0x100 objects:&local_0x4d0 count:16];
    if (r38) goto label_0x0f5430;

label_0x0f54a8: ;
    r39 = [(id)v0 count];
    if (r39) goto label_0x0f54f0;
    r40 = [((r8 == 0) ? NSArray0__struct : r8) count];
    if (!r40) goto label_0x0f54f0;
    r41 = [((r8 == 0) ? NSArray0__struct : r8) count];
    r42 = [((r8 == 0) ? NSArray0__struct : r8) subarrayWithRange:0];
    r43 = [(id)r42 addObjectsFromArray:r42];

label_0x0f54f0: ;
    r44 = UIDevice.currentDevice;
    r45 = [(id)r44 batteryLevel];
    if (d0 >= 0.0) goto label_0x0f551c;
    goto label_0x0f5534;

label_0x0f551c: ;
    r46 = [(id)r44 batteryLevel];

label_0x0f5534: ;
    r47 = [(id)r44 batteryState];
    if (r47 != 2) goto label_0x0f5554;
    goto label_0x0f5564;

label_0x0f5554: ;
    r48 = [(id)r44 batteryState];

label_0x0f5564: ;
    r49 = [TKKSMusicPlayerBridge shared];
    r50 = [(id)r49 cardStateDictionary];
    r51 = [((r50 == 0) ? NSDictionary0__struct : r50) objectForKeyedSubscript:@"playing"];
    r52 = [((r50 == 0) ? NSDictionary0__struct : r50) objectForKeyedSubscript:@"title"];
    r53 = [((r50 == 0) ? NSDictionary0__struct : r50) objectForKeyedSubscript:@"title"];
    r54 = [((r50 == 0) ? NSDictionary0__struct : r50) objectForKeyedSubscript:@"artist"];
    r55 = [((r50 == 0) ? NSDictionary0__struct : r50) objectForKeyedSubscript:@"cover"];
    r56 = [((r50 == 0) ? NSDictionary0__struct : r50) objectForKeyedSubscript:@"cover"];
    r57 = [((r50 == 0) ? NSDictionary0__struct : r50) objectForKeyedSubscript:@"lyric"];
    r58 = [((r50 == 0) ? NSDictionary0__struct : r50) objectForKeyedSubscript:@"level"];
    r59 = [NSDictionary dictionaryWithObjects:&local_0x490 forKeys:&local_0x450 count:8];
    r60 = [self selfUserInfo];
    r61 = [(id)r1 textColorHexForZone:0];
    r62 = [(id)r61 length];
    if (!r62) goto label_0x0f577c;
    goto label_0x0f5790;

label_0x0f577c: ;
    r63 = [(id)r1 customTextColorHex];

label_0x0f5790: ;
    r64 = [NSNumber numberWithBool:(r5 == 2)];
    r65 = [NSNumber numberWithBool:glassMode];
    r66 = [NSNumber numberWithBool:0];
    r67 = [NSNumber numberWithBool:0];
    r68 = [(id)r63 length];
    r69 = [NSNumber numberWithInteger:v8];
    r70 = [NSNumber numberWithBool:w8];
    r71 = [NSNumber numberWithInteger:0];
    r72 = [NSNumber numberWithInteger:0];
    r73 = [NSNumber numberWithInteger:0];
    r74 = [(id)r60 objectForKeyedSubscript:@"name"];
    r75 = [(id)r60 objectForKeyedSubscript:@"avatarUrl"];
    r76 = [self hasMoreFriends];
    r77 = [NSNumber numberWithBool:r76];
    r78 = [TKKSUnifiedCardStore shared];
    r79 = [(id)r78 instanceCountForCardId:@"builtin_daily_native"];
    r80 = [NSNumber numberWithInt:(r79 != 0)];
    r81 = [((r9 == 0) ? NSArray0__struct : r9) count];
    r82 = [NSNumber numberWithUnsignedInteger:r81];
    r83 = [NSNumber numberWithInteger:0];
    r84 = [NSNumber numberWithInteger:0];
    r85 = [NSDictionary dictionaryWithObjects:&local_0x298 forKeys:&local_0x270 count:5];
    r86 = [self activeGroupId];
    r87 = [self hasMoreFriends];
    r88 = [NSNumber numberWithBool:r87];
    r89 = [self syncingFriends];
    r90 = [NSNumber numberWithBool:r89];
    r91 = [((r8 == 0) ? NSArray0__struct : r8) count];
    r92 = [NSNumber numberWithUnsignedInteger:r91];
    r93 = [NSNumber numberWithInteger:0];
    r94 = [NSDictionary dictionaryWithObjects:&local_0x238 forKeys:&local_0x200 count:7];
    r95 = [NSDictionary dictionaryWithObjects:&local_0x388 forKeys:&local_0x2c0 count:25];
    if ((*stack_chk_guard) != ((cardState == 0) ? NSDictionary0__struct : cardState)) goto label_0x0f5da0;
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
    r1 = [UIAlertController alertControllerWithTitle:@"新建自定义好友分组" message:@"输入分组名称后可勾选任意好友（支持同步过滤消息列表）" preferredStyle:1];
    r2 = [(id)r1 addTextFieldWithConfigurationHandler:__global_block_0x0f6784];
    r3 = [UIAlertAction actionWithTitle:@"取消" style:1 handler:0];
    r4 = [(id)r1 addAction:r3];
    r5 = [UIAlertAction actionWithTitle:@"创建并选好友" style:0 handler:&local_0x0];
    r6 = [(id)r1 addAction:r5];
    r7 = [presentAddGroupAlertFromViewController presentViewController:r1 animated:1 completion:0];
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
    r1 = [self orbitSids];
    r2 = [self presentMultiFriendPickerFromViewController:presentOrbitPickerFromViewController title:@"选择星球轨道好友" initialSids:r1 completion:&local_0x0];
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
    r1 = [NSMutableArray array];
    r2 = [self cachedAllFriends];
    r3 = [((r2 == 0) ? NSArray0__struct : r2) count];

label_0x0f5fc8: ;
    if (((r3 < 24) ? r3 : 24) == 0) goto label_0x0f606c;
    r4 = [((r2 == 0) ? NSArray0__struct : r2) objectAtIndexedSubscript:0];
    r5 = [(id)r4 objectForKeyedSubscript:@"name"];
    r6 = [DAIInsDialogAction actionWithTitle:((r5 == 0) ? @"好友" : r5) style:1 handler:&local_0x40];
    r7 = [(id)r1 addObject:r6];
    goto label_0x0f5fc8;

label_0x0f606c: ;
    r8 = [DAIInsDialogAction actionWithTitle:@"取消" style:3 handler:&local_0x18];
    r9 = [(id)r1 addObject:r8];
    r10 = [DAITheme presentInsActionsDialogFromViewController:((r3 < 24) ? r3 : 24) symbolName:@"person.2" title:((r6 == 0) ? @"选择好友" : r6) message:0 actions:r1];
    goto label_0x0f60f4;
    (completion[0x10])(completion, 0, ((r3 < 24) ? r3 : 24), @"person.2");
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
    r1 = [self cachedAllFriends];
    r2 = [((r1 == 0) ? NSArray0__struct : r1) count];
    if (!r2) goto label_0x0f6370;
    r3 = [NSMutableOrderedSet orderedSetWithArray:((initialSids == 0) ? NSArray0__struct : initialSids)];
    r4 = [NSMutableArray array];
    r5 = [((r1 == 0) ? NSArray0__struct : r1) count];

label_0x0f61c0: ;
    if (((r5 < 16) ? r5 : 16) == 0) goto label_0x0f62dc;
    r6 = [(id)v0 objectAtIndexedSubscript:0];
    r7 = [(id)r6 objectForKeyedSubscript:@"sid"];
    r8 = [(id)r3 containsObject:r7];
    r9 = [(id)r6 objectForKeyedSubscript:@"name"];
    r10 = [NSString stringWithFormat:@"%@ %@"];
    r11 = [DAIInsDialogAction actionWithTitle:r10 style:r8 handler:&local_0x70];
    r12 = [(id)r11 addObject:r11];
    goto label_0x0f61c0;

label_0x0f62dc: ;
    r13 = [DAIInsDialogAction actionWithTitle:@"完成保存" style:3 handler:&local_0x40];
    r14 = [(id)r6 addObject:r13];
    r15 = [DAITheme presentInsActionsDialogFromViewController:r7 symbolName:@"person.2" title:((((r5 < 16) ? r5 : 16) == 0) ? @"选择好友" : ((r5 < 16) ? r5 : 16)) message:0 actions:r6];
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

// [0x0f63fc..0x0f642c]
- (void).cxx_destruct {
    // Compiler-synthesized ARC ivar destructor (.cxx_destruct)
    return;
}

// [0x0f68f0..0x0f693c]
+ (id)shared {
    DYVal r1;
    if (g_data_0x88d1a0 != -1) goto label_0x0f6924;

label_0x0f690c: ;
    return g_data_0x88d198;

label_0x0f6924: ;
    r1 = DY_SDK_CALL(dispatch_once, 0x88d1a0, __global_block_0x0f693c);
    goto label_0x0f690c;
    return (id)DYVal();
}

@end
