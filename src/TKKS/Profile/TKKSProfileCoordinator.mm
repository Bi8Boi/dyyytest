// ============================================================================
//  TKKSProfileCoordinator.mm
//  Subsystem : TKKS / Profile
//  Hierarchy : TKKSProfileCoordinator : NSObject <TKKSProfileNavBarDelegate, TKKSProfileEditorialHeaderDelegate, TKKSProfileTabPillBarDelegate, UIGestureRecognizerDelegate>
//  Layout    : Binary Class @ 0x881088 | Instance Size: 432 bytes
//  Members   : 56 ivars, 60 properties, 214 methods, 42 helper/hook funcs
//  Pref Keys : DYInsProfileHideMixBar, tkks.profile.cachedSnap.v1
//  Class Refs: AWEProfileExtensionAreaHelper, AWEProfileKMPCardEntryBridge, AWEProfileMergedTabContainerViewController, AWERouter, AWEUserService, CAGradientLayer, CALayer, CAShapeLayer (+61 more)
// ============================================================================

#import "DYinsHeaders.h"
#import "HostAppHeaders.h"

#pragma mark - Associated Static Helpers, Block Callbacks & Hook Replacements

// [0x0ad124..0x0ad2e8] // Refs: NSMutableArray
DYVal hook_or_fn_0x0ad124(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12, r13, r14, r15, r16;
    DYVal r17, r18, r19, r20, r21, r22, r23, r24, r25;
    DYVal local_0x0, local_0x40;
    DYVal stack_chk_guard, v8;
    double d0 = 0.0;
    r1 = DY_SDK_CALL(objc_getAssociatedObject, arg0, 0x88bde7, arg2, arg3);
    if (!r1) goto label_0x0ad160;
    r2 = DY_SDK_CALL(objc_setAssociatedObject, arg0, 0x88bde7, 0, 1);

label_0x0ad160: ;
    r3 = DY_SDK_CALL(objc_getAssociatedObject, arg0, 0x88bde3);
    if (!r3) goto label_0x0ad2cc;
    r4 = [(id)g_data_0x88d038 removeObject:arg0];
    r5 = [(id)arg0 contentView];
    r6 = [NSMutableArray arrayWithObject:r5];
    r7 = [(id)r6 count];
    if (!r7) goto label_0x0ad28c;
    r8 = [(id)r6 firstObject];
    r9 = [(id)r6 removeObjectAtIndex:0];
    r10 = DY_SDK_CALL(objc_getAssociatedObject, r8, 0x88bde6, 0);
    if (!r10) goto label_0x0ad220;
    r11 = [(id)r10 doubleValue];
    r12 = [(id)r8 layer];
    r13 = [(id)r12 setBorderWidth:d0];
    r14 = DY_SDK_CALL(objc_setAssociatedObject, r8, 0x88bde6, 0, 1);
    r15 = [(id)r8 subviews];
    r16 = [(id)r15 countByEnumeratingWithState:&local_0x0 objects:&local_0x40 count:16];
    if (!r16) goto label_0x0ad27c;

label_0x0ad248: ;
    if ((*v8) == @selector(iconOnlyMode)) goto label_0x0ad258;
    r17 = DY_SDK_CALL(objc_enumerationMutation, r15);

label_0x0ad258: ;
    r18 = [(id)r6 addObject:v8[0]];
    if ((0 + 1) < r16) goto label_0x0ad24c;
    r19 = [(id)r15 countByEnumeratingWithState:&local_0x0 objects:&local_0x40 count:16];
    if (r19) goto label_0x0ad248;
    goto label_0x0ad1c0;

label_0x0ad28c: ;
    r20 = [(id)r3 restoreCardLayout];
    r21 = DY_SDK_CALL(objc_getAssociatedObject, arg0, 0x88bde5);
    r22 = [(id)r21 removeFromSuperview];
    r23 = DY_SDK_CALL(objc_setAssociatedObject, arg0, 0x88bde3, 0, 1);
    r24 = DY_SDK_CALL(objc_setAssociatedObject, arg0, 0x88bde5, 0, 1);
    r25 = DY_SDK_CALL(objc_setAssociatedObject, arg0, 0x88bde4, 0, 1);
    if ((*stack_chk_guard) != v8) goto label_0x0ad2e4;
    return arg0;

label_0x0ad2e4: ;

label_0x0ad1c0: ;
label_0x0ad220: ;
label_0x0ad24c: ;
label_0x0ad27c: ;
label_0x0ad2cc: ;
    return (DYVal)DYVal();
}

// [0x0ad2e8..0x0ad378] // Refs: NSObject
DYVal hook_or_fn_0x0ad2e8(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4;
    DYVal local_0x8;
    DYVal v29;
    r1 = DY_SDK_CALL(objc_getAssociatedObject, arg0, 0x88bde7, arg2, arg3);
    if (r1) goto label_0x0ad36c;
    r2 = [NSObject new];
    r3 = DY_SDK_CALL(objc_setAssociatedObject, arg0, 0x88bde7, r2, 1);
    *(v29 - 0x28) = /* weak */ arg0;
    r4 = DY_SDK_CALL(dispatch_async, dispatch_main_q, &local_0x8, r2, 1);
    return arg0;

label_0x0ad36c: ;
    return (DYVal)DYVal();
}

// [0x0ad378..0x0ad43c] // Refs: NSNumber
DYVal hook_or_fn_0x0ad378(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9;
    double d0 = 0.0, d8 = 0.0;
    r1 = [(id)arg0 layer];
    r2 = [(id)r1 borderWidth];
    if (d8 <= 0.0) goto label_0x0ad430;
    r3 = DY_SDK_CALL(objc_getAssociatedObject, arg0, 0x88bde6, arg2, arg3);
    if (r3) goto label_0x0ad418;
    r4 = [(id)arg0 layer];
    r5 = [(id)r4 borderWidth];
    r6 = [NSNumber numberWithDouble:d0];
    r7 = DY_SDK_CALL(objc_setAssociatedObject, arg0, 0x88bde6, r6, 1);

label_0x0ad418: ;
    r8 = [(id)arg0 layer];
    r9 = [(id)r8 setBorderWidth:0.0];

label_0x0ad430: ;
    return arg0;
}

// [0x0ad43c..0x0ad4ac]
DYVal hook_or_fn_0x0ad43c(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4;
    if (!*(arg0 + 0x28)) goto label_0x0ad4a0;
    r1 = DY_SDK_CALL(objc_getAssociatedObject, *(arg0 + 0x28), 0x88bde7, arg2, arg3);
    if (r1 != arg0[0x20]) goto label_0x0ad4a0;
    r2 = DY_SDK_CALL(objc_setAssociatedObject, *(arg0 + 0x28), 0x88bde7, 0, 1);
    r3 = [(id)*(arg0 + 0x28) window];
    if (!r3) goto label_0x0ad4a0;
    r4 = hook_or_fn_0x0ac2e8(*(arg0 + 0x28), 0, 0, 1);

label_0x0ad4a0: ;
    return *(arg0 + 0x28);
}

// [0x0ad4ac..0x0ad4b4]
DYVal hook_or_fn_0x0ad4ac(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    return [arg0[0x20] refreshVisibleCells];
}

// [0x0bc090..0x0bc1a4] // Refs: NSArray, NSCharacterSet, TKKSRuntime
DYVal hook_or_fn_0x0bc090(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8;
    DYVal local_0x0, local_0x48, local_0x50;
    DYVal stack_chk_guard, v8;
    r1 = [@[@"title", @"selectedTitle", @"backupTitle", @"tabShowName", @"name"] countByEnumeratingWithState:&local_0x0 objects:&local_0x50 count:16];
    if (!r1) goto label_0x0bc184;

label_0x0bc0d4: ;
    if ((*v8) == (*(*stack_chk_guard))) goto label_0x0bc0ec;
    r2 = DY_SDK_CALL(objc_enumerationMutation, @[@"title", @"selectedTitle", @"backupTitle", @"tabShowName", @"name"]);

label_0x0bc0ec: ;
    r3 = [NSArray arrayWithObjects:&local_0x48 count:1];
    r4 = [TKKSRuntime safeStringFrom:arg0 selectors:r3];
    r5 = [NSCharacterSet whitespaceAndNewlineCharacterSet];
    r6 = [(id)r4 stringByTrimmingCharactersInSet:r5];
    r7 = [(id)r6 length];
    if (r7) goto label_0x0bc188;
    if ((0 + 1) < r1) goto label_0x0bc0d8;
    r8 = [@[@"title", @"selectedTitle", @"backupTitle", @"tabShowName", @"name"] countByEnumeratingWithState:&local_0x0 objects:&local_0x50 count:16];
    if (r8) goto label_0x0bc0d4;

label_0x0bc184: ;
    if ((*stack_chk_guard) != v8) goto label_0x0bc1a0;
    return 0;

label_0x0bc1a0: ;

label_0x0bc0d8: ;
label_0x0bc188: ;
    return (DYVal)DYVal();
}

// [0x0bc1a4..0x0bc424] // Refs: CALayer, NSArray, NSNull, NSNumber
DYVal hook_or_fn_0x0bc1a4(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12, r13, r14, r15, r16;
    DYVal r17, r18, r19, r20, r21, r22, r23, r24, r25, r26, r27, r28, r29;
    DYVal local_0x0;
    DYVal stack_chk_guard, v30;
    if (!arg0) goto label_0x0bc40c;
    r1 = DY_SDK_CALL(objc_getAssociatedObject, arg0, g_data_0x88a3f8, v30, arg3);
    if (!arg1) goto label_0x0bc31c;
    if (r1) goto label_0x0bc298;
    r2 = CALayer.layer;
    r3 = [(id)arg0 layer];
    r4 = [(id)r3 mask];
    if (r4) goto label_0x0bc240;
    r5 = [NSNull null];

label_0x0bc240: ;
    r6 = [(id)arg0 isUserInteractionEnabled];
    r7 = [NSNumber numberWithBool:r6];
    r8 = [NSArray arrayWithObjects:&local_0x0 count:3];
    if (r4) goto label_0x0bc284;
    r9 = DY_SDK_CALL(objc_setAssociatedObject, arg0, g_data_0x88a3f8, r8, 1);

label_0x0bc298: ;
    r10 = [(id)arg0 layer];
    r11 = [(id)r10 mask];
    r12 = [(id)r8 objectAtIndexedSubscript:0];
    if (r11 == r12) goto label_0x0bc30c;
    r13 = [(id)r8 objectAtIndexedSubscript:0];
    r14 = [(id)arg0 layer];
    r15 = [(id)r14 setMask:r13];
    r16 = [(id)arg0 isUserInteractionEnabled];
    if (!r16) goto label_0x0bc408;
    r17 = [(id)arg0 setUserInteractionEnabled:0];
    goto label_0x0bc408;

label_0x0bc31c: ;
    if (!r8) goto label_0x0bc408;
    r18 = [(id)arg0 layer];
    r19 = [(id)r18 mask];
    r20 = [(id)r8 objectAtIndexedSubscript:0];
    if (r19 != r20) goto label_0x0bc3e4;
    r21 = [(id)r8 objectAtIndexedSubscript:1];
    r22 = [NSNull null];
    if (r21 == r22) goto label_0x0bc3b0;
    r23 = [(id)r8 objectAtIndexedSubscript:1];
    goto label_0x0bc3b4;

label_0x0bc3b0: ;

label_0x0bc3b4: ;
    r24 = [(id)arg0 layer];
    r25 = [(id)r24 setMask:0];
    if (r21 == r22) goto label_0x0bc3dc;
    r26 = [(id)r8 objectAtIndexedSubscript:2];
    r27 = [(id)r26 boolValue];
    r28 = [(id)arg0 setUserInteractionEnabled:r27];
    r29 = DY_SDK_CALL(objc_setAssociatedObject, arg0, g_data_0x88a3f8, 0, 1);
    if ((*stack_chk_guard) != (*stack_chk_guard)) goto label_0x0bc420;
    return arg0;

label_0x0bc420: ;

label_0x0bc284: ;
label_0x0bc30c: ;
label_0x0bc3dc: ;
label_0x0bc3e4: ;
label_0x0bc408: ;
label_0x0bc40c: ;
    return (DYVal)DYVal();
}

// [0x0bc424..0x0bc4b0]
DYVal hook_or_fn_0x0bc424(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4;
    DYVal v0;
    double d8 = 0.0, d9 = 0.0;
    if (!*(arg0 + 0x20)) goto label_0x0bc4a8;
    r1 = [(id)*(arg0 + 0x20) didHydrateColdStartMergedTab];
    if (!(r1 & 1)) goto label_0x0bc45c;
    goto label_0x0bc49c;

label_0x0bc45c: ;
    r2 = DY_SDK_CALL(CACurrentMediaTime);
    r3 = [(id)*(arg0 + 0x20) coldStartMergedTabGuardUntil];
    if (d8 <= d9) goto label_0x0bc4a8;
    r4 = [(id)*(arg0 + 0x20) refreshActiveMergedTabIfNeededWithLanding:1 reason:@"autoJump-0.28s"];

label_0x0bc49c: ;
    return *(arg0 + 0x20);

label_0x0bc4a8: ;
    return v0;
}

// [0x0bc4b0..0x0bc53c]
DYVal hook_or_fn_0x0bc4b0(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4;
    DYVal v0;
    double d8 = 0.0, d9 = 0.0;
    if (!*(arg0 + 0x20)) goto label_0x0bc534;
    r1 = [(id)*(arg0 + 0x20) didHydrateColdStartMergedTab];
    if (!(r1 & 1)) goto label_0x0bc4e8;
    goto label_0x0bc528;

label_0x0bc4e8: ;
    r2 = DY_SDK_CALL(CACurrentMediaTime);
    r3 = [(id)*(arg0 + 0x20) coldStartMergedTabGuardUntil];
    if (d8 <= d9) goto label_0x0bc534;
    r4 = [(id)*(arg0 + 0x20) refreshActiveMergedTabIfNeededWithLanding:1 reason:@"autoJump-0.85s"];

label_0x0bc528: ;
    return *(arg0 + 0x20);

label_0x0bc534: ;
    return v0;
}

// [0x0bc53c..0x0bc660] // Refs: TKKSRuntime
DYVal hook_or_fn_0x0bc53c(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9;
    if (!arg0) goto label_0x0bc5a8;
    r1 = [(id)arg0 class];
    r2 = DY_SDK_CALL(NSStringFromClass, r1, arg1, arg2, arg3);
    r3 = [(id)r2 isEqualToString:@"AWEUserDetailViewControllerV2"];
    if ((r3 & 1)) goto label_0x0bc58c;
    r4 = [(id)r2 isEqualToString:@"AWEUserDetailViewController"];
    if (!r4) goto label_0x0bc638;
    r5 = [TKKSRuntime safeBoolFrom:arg0 selectors:@[@"isCurrentUser", @"isCurrentUserProfilePage", @"isMine"] defaultValue:0];
    if (!(r5 & 1)) goto label_0x0bc5b0;
    goto label_0x0bc64c;

label_0x0bc5a8: ;
    goto label_0x0bc650;

label_0x0bc5b0: ;
    r6 = [0[0xf60] safeObjectFrom:arg0 selectors:@[@"pageContext", @"profileContext"]];
    if (!r6) goto label_0x0bc5f4;
    r7 = [0[0xf60] safeBoolFrom:r6 selectors:@[@"isCurrentUser", @"isCurrentUserProfilePage", @"isMine"] defaultValue:0];
    if (!(r7 & 1)) goto label_0x0bc5f4;
    goto label_0x0bc648;

label_0x0bc5f4: ;
    r8 = [1[0xf60] safeObjectFrom:arg0 selectors:@[@"getUserModel", @"userModel", @"user"]];
    if (!r8) goto label_0x0bc640;
    r9 = [1[0xf60] safeBoolFrom:r8 selectors:@[@"isMe", @"isCurrentUser"] defaultValue:0];
    if (!(r9 & 1)) goto label_0x0bc640;
    goto label_0x0bc644;

label_0x0bc638: ;
    goto label_0x0bc64c;

label_0x0bc640: ;
    return 0;

label_0x0bc58c: ;
label_0x0bc644: ;
label_0x0bc648: ;
label_0x0bc64c: ;
label_0x0bc650: ;
    return (DYVal)DYVal();
}

// [0x0bc660..0x0bd2a4] // Refs: TKKSGlassCardView, UIButton, UICollectionViewCell, UIColor
DYVal hook_or_fn_0x0bc660(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12, r13, r14, r15, r16;
    DYVal r17, r18, r19, r20, r21, r22, r23, r24, r25, r26, r27, r28, r29, r30, r31, r32;
    DYVal r33, r34, r35, r36, r37, r38, r39, r40, r41, r42, r43, r44, r45, r46, r47, r48;
    DYVal r49, r50, r51, r52, r53, r54, r55, r56, r57, r58, r59, r60, r61, r62, r63, r64;
    DYVal r65, r66, r67, r68, r69, r70, r71, r72, r73, r74, r75, r76, r77, r78, r79, r80;
    DYVal r81, r82, r83, r84, r85, r86, r87, r88, r89, r90, r91, r92, r93, r94, r95, r96;
    DYVal r97, r98, r99, r100, r101, r102, r103, r104, r105, r106, r107, r108, r109, r110, r111, r112;
    DYVal r113, r114, r115, r116, r117, r118, r119, r120, r121, r122, r123, r124, r125, r126, r127, r128;
    DYVal r129, r130, r131, r132, r133, r134, r135, r136, r137, r138, r139, r140, r141;
    DYVal local_0x40, local_0x80, local_0x88, local_0x90;
    DYVal stack_chk_guard, v0, v30, v4, v5, v8, v9;
    double d0 = 0.0, d1 = 0.0, d2 = 0.0, d8 = 0.0, d9 = 0.0;
    if (!arg0) goto label_0x0bcfe0;
    r1 = [(id)arg0 isHidden];
    if ((r1 & 1)) goto label_0x0bcfe0;
    r2 = [(id)arg0 alpha];
    if (d0 > 0.02) goto label_0x0bcfe0;
    r3 = [(id)arg0 tag];
    if (r3 == (0xbdf75 + 1)) goto label_0x0bcfe0;
    r4 = [(id)arg0 tag];
    if (r4 == 0xbdf75) goto label_0x0bcfe0;
    r5 = [(id)arg0 tag];
    if (r5 == (0xbdf75 + 2)) goto label_0x0bcfe0;
    r6 = [(id)arg0 tag];
    if (r6 == (0xbdf75 + 3)) goto label_0x0bcfe0;
    r7 = [(id)arg0 tag];
    if (r7 == (0xbdf75 + 4)) goto label_0x0bcfe0;
    r8 = [(id)arg0 tag];
    if (r8 <= 0xe22c9) goto label_0x0bc718;
    r9 = [(id)arg0 tag];
    if (r9 < (0xe22c9 + 7)) goto label_0x0bcfe0;
    r10 = [TKKSGlassCardView class];
    r11 = DY_SDK_CALL(objc_opt_isKindOfClass, arg0, r10, arg2, v30);
    if ((r11 & 1)) goto label_0x0bcfe0;
    r12 = [(id)arg0 class];
    r13 = DY_SDK_CALL(NSStringFromClass, r12, r10, arg2, v30);
    r14 = [(id)r13 containsString:@"PrivateEntranceStackView"];
    if ((r14 & 1)) goto label_0x0bcfdc;
    r15 = [(id)r13 containsString:@"Avatar"];
    if ((r15 & 1)) goto label_0x0bcfdc;
    r16 = [(id)r13 isEqualToString:@"AWEProfileBaseHeaderSegmentCell"];
    if ((r16 & 1)) goto label_0x0bcfdc;
    r17 = [UICollectionViewCell class];
    r18 = DY_SDK_CALL(objc_opt_isKindOfClass, arg0, r17, @"AWEProfileBaseHeaderSegmentCell", v30);
    if (!(r18 & 1)) goto label_0x0bc7a0;
    r19 = [(id)arg0 bounds];
    if (d2 <= 80) goto label_0x0bc7a0;
    if (d2 > 180) goto label_0x0bcfdc;
    r20 = [UIColor colorWithRed:@"AWEProfileBaseHeaderSegmentCell" green:v30 blue:v4 alpha:v5];
    r21 = [UIColor colorWithWhite:@"AWEProfileBaseHeaderSegmentCell" alpha:v30];
    r22 = [UIColor colorWithWhite:@"AWEProfileBaseHeaderSegmentCell" alpha:v30];
    r23 = [UILabel class];
    r24 = DY_SDK_CALL(objc_opt_isKindOfClass, arg0, r23, @"AWEProfileBaseHeaderSegmentCell", v30);
    if (!(r24 & 1)) goto label_0x0bc858;
    r25 = DY_SDK_CALL(objc_getAssociatedObject, arg0, g_data_0x88b328, @"AWEProfileBaseHeaderSegmentCell", v30);
    if (!r25) goto label_0x0bc8f0;
    goto label_0x0bc904;
    r26 = [UIButton class];
    r27 = DY_SDK_CALL(objc_opt_isKindOfClass, arg0, r26, @"AWEProfileBaseHeaderSegmentCell", v30);
    if (!(r27 & 1)) goto label_0x0bc8b8;
    r28 = DY_SDK_CALL(objc_getAssociatedObject, arg0, g_data_0x88b328, @"AWEProfileBaseHeaderSegmentCell", v30);
    r29 = DY_SDK_CALL(objc_getAssociatedObject, arg0, g_data_0x88b330, @"AWEProfileBaseHeaderSegmentCell", v30);
    if (!r28) goto label_0x0bcb84;
    goto label_0x0bcb98;
    r30 = [UIImageView class];
    r31 = DY_SDK_CALL(objc_opt_isKindOfClass, arg0, r30, @"AWEProfileBaseHeaderSegmentCell", v30);
    if (!(r31 & 1)) goto label_0x0bcf68;
    r32 = [(id)arg0 bounds];
    if (0.24 <= 0.5) goto label_0x0bcce0;
    r33 = [(id)arg0 bounds];
    if (0.88 <= 0.5) goto label_0x0bcce0;
    r34 = [(id)arg0 bounds];
    goto label_0x0bcd00;

label_0x0bc8f0: ;
    r35 = [(id)arg0 textColor];
    r36 = [(id)arg0 traitCollection];
    r37 = [(id)r35 resolvedColorWithTraitCollection:r36];
    r38 = hook_or_fn_0x13f7c0(r37, &local_0x88, r36);
    if (!arg1) goto label_0x0bc974;
    if (d1 < 0.3) goto label_0x0bcaa4;
    if (d0 >= 0.7) goto label_0x0bc9a4;
    goto label_0x0bcaa4;
    if (0.7 < 0.25) goto label_0x0bcaa4;
    if (d0 hi 0.52) goto label_0x0bcaa4;
    if (!((0.7 ls 0.65) ? 0x5c0000 : v9)) goto label_0x0bcaa4;
    if (r25) goto label_0x0bc9ec;
    r39 = [(id)arg0 textColor];
    if (!r39) goto label_0x0bc9ec;
    r40 = [(id)arg0 textColor];
    r41 = DY_SDK_CALL(objc_setAssociatedObject, arg0, g_data_0x88b328, r40, 1);

label_0x0bc9ec: ;
    r42 = [(id)arg0 textColor];
    r43 = [(id)r42 isEqual:((0.7 ls 0.65) ? 0x5c0000 : v9)];
    if ((r43 & 1)) goto label_0x0bca10;
    r44 = [(id)arg0 setTextColor:((0.7 ls 0.65) ? 0x5c0000 : v9)];

label_0x0bca10: ;
    r45 = [(id)arg0 attributedText];
    r46 = [(id)r45 length];
    if (!r46) goto label_0x0bcb6c;
    r47 = [(id)arg0 attributedText];
    r48 = [(id)r47 attribute:(*NSForegroundColorAttributeName) atIndex:0 effectiveRange:0];
    r49 = [(id)r48 isEqual:((0.7 ls 0.65) ? 0x5c0000 : v9)];
    if ((r49 & 1)) goto label_0x0bca9c;
    r50 = [(id)arg0 attributedText];
    r51 = [(id)r50 mutableCopy];
    r52 = [(id)r51 length];
    r53 = [(id)r51 addAttribute:(*NSForegroundColorAttributeName) value:((0.7 ls 0.65) ? 0x5c0000 : v9) range:0];
    r54 = [(id)arg0 setAttributedText:r51];
    goto label_0x0bcb6c;

label_0x0bcaa4: ;
    if (!r25) goto label_0x0bcb68;
    r55 = [(id)arg0 textColor];
    r56 = [(id)r55 isEqual:r25];
    if ((r56 & 1)) goto label_0x0bcad0;
    r57 = [(id)arg0 setTextColor:r25];

label_0x0bcad0: ;
    r58 = [(id)arg0 attributedText];
    r59 = [(id)r58 length];
    if (!r59) goto label_0x0bcb60;
    r60 = [(id)arg0 attributedText];
    r61 = [(id)r60 attribute:(*NSForegroundColorAttributeName) atIndex:0 effectiveRange:0];
    r62 = [(id)r61 isEqual:r25];
    if ((r62 & 1)) goto label_0x0bcb5c;
    r63 = [(id)arg0 attributedText];
    r64 = [(id)r63 mutableCopy];
    r65 = [(id)r64 length];
    r66 = [(id)r64 addAttribute:(*NSForegroundColorAttributeName) value:r25 range:0];
    r67 = [(id)arg0 setAttributedText:r64];

label_0x0bcb60: ;
    r68 = DY_SDK_CALL(objc_setAssociatedObject, arg0, r51[0x328], 0, 1);

label_0x0bcb68: ;
    goto label_0x0bcfcc;

label_0x0bcb84: ;
    r69 = [(id)arg0 currentTitleColor];

label_0x0bcb98: ;
    r70 = [(id)arg0 traitCollection];
    r71 = [(id)r69 resolvedColorWithTraitCollection:r70];
    r72 = hook_or_fn_0x13f7c0(r71, &local_0x88, r70);
    if (!r63) goto label_0x0bcc0c;
    if (d1 < 0.3) goto label_0x0bccac;
    if (d0 >= 0.7) goto label_0x0bcc40;
    goto label_0x0bccac;
    if (0.7 < 0.25) goto label_0x0bccac;
    if (d0 hi 0.52) goto label_0x0bccac;
    if (!((0.7 ls 0.65) ? 0x5c0000 : v9)) goto label_0x0bccac;
    if (r35) goto label_0x0bcc90;
    r73 = [(id)arg0 currentTitleColor];
    if (!r73) goto label_0x0bcc90;
    r74 = [(id)arg0 currentTitleColor];
    r75 = DY_SDK_CALL(objc_setAssociatedObject, arg0, g_data_0x88b328, r74, 1);

label_0x0bcc90: ;
    r76 = [(id)arg0 setTitleColor:((0.7 ls 0.65) ? 0x5c0000 : v9) forState:0];
    r77 = [(id)arg0 setTitleColor:((0.7 ls 0.65) ? 0x5c0000 : v9) forState:4];
    goto label_0x0bccd0;

label_0x0bccac: ;
    if (!r35) goto label_0x0bcccc;
    r78 = [(id)arg0 setTitleColor:r35 forState:0];
    r79 = DY_SDK_CALL(objc_setAssociatedObject, arg0, g_data_0x88b328, 0, 1);

label_0x0bcccc: ;

label_0x0bccd0: ;
    if (!(*NSForegroundColorAttributeName)) goto label_0x0bcdf8;
    goto label_0x0bce0c;

label_0x0bcce0: ;
    r80 = [(id)arg0 image];
    r81 = [(id)r80 size];

label_0x0bcd00: ;
    if (d9 hi 0.0) goto label_0x0bcfcc;
    if (d8 hi 0.0) goto label_0x0bcfcc;
    r82 = [(id)arg0 image];
    if (!r82) goto label_0x0bcfcc;
    r83 = DY_SDK_CALL(objc_getAssociatedObject, arg0, g_data_0x88b330);
    r84 = DY_SDK_CALL(objc_getAssociatedObject, arg0, g_data_0x88b338);
    r85 = [(id)arg0 image];
    if (!r84) goto label_0x0bcff4;
    if (!r63) goto label_0x0bd014;
    if (r85 == r84) goto label_0x0bcdb0;
    r86 = [(id)arg0 setImage:r84];

label_0x0bcdb0: ;
    r87 = DY_SDK_CALL(objc_setAssociatedObject, arg0, g_data_0x88b338, 0, 1);
    if (!r83) goto label_0x0bcb74;
    r88 = [(id)arg0 tintColor];
    r89 = [(id)r88 isEqual:r83];
    if ((r89 & 1)) goto label_0x0bcde8;
    r90 = [(id)arg0 setTintColor:r83];

label_0x0bcde8: ;
    r91 = DY_SDK_CALL(objc_setAssociatedObject, arg0, g_data_0x88b330, 0, 1);
    goto label_0x0bcb74;

label_0x0bcdf8: ;
    r92 = [(id)arg0 tintColor];
    r93 = [(id)arg0 traitCollection];
    r94 = [(id)r92 resolvedColorWithTraitCollection:r93];
    r95 = hook_or_fn_0x13f7c0(r94, &local_0x80, r93);
    if (!r63) goto label_0x0bce74;
    if (d1 < 0.3) goto label_0x0bcf08;
    if (d0 >= 0.7) goto label_0x0bce90;
    goto label_0x0bcf08;
    if (0.7 < 0.25) goto label_0x0bcf08;
    if (d0 hi 0.52) goto label_0x0bcf08;
    if (!r21) goto label_0x0bcf08;
    if (r89) goto label_0x0bcedc;
    r96 = [(id)arg0 tintColor];
    if (!r96) goto label_0x0bcedc;
    r97 = [(id)arg0 tintColor];
    r98 = DY_SDK_CALL(objc_setAssociatedObject, arg0, g_data_0x88b330, r97, 1);

label_0x0bcedc: ;
    r99 = [(id)arg0 tintColor];
    r100 = [(id)r99 isEqual:r21];
    if ((r100 & 1)) goto label_0x0bcf44;
    r101 = [(id)arg0 setTintColor:r21];
    goto label_0x0bcf44;

label_0x0bcf08: ;
    if (!r89) goto label_0x0bcf40;
    r102 = [(id)arg0 tintColor];
    r103 = [(id)r102 isEqual:r89];
    if ((r103 & 1)) goto label_0x0bcf34;
    r104 = [(id)arg0 setTintColor:r89];

label_0x0bcf34: ;
    r105 = DY_SDK_CALL(objc_setAssociatedObject, arg0, g_data_0x88b330, 0, 1);

label_0x0bcf40: ;

label_0x0bcf68: ;
    if (!r83) goto label_0x0bcfd0;
    r106 = [(id)arg0 subviews];
    r107 = [(id)r106 countByEnumeratingWithState:&local_0x40 objects:&local_0x90 count:16];
    if (!r107) goto label_0x0bcfcc;

label_0x0bcf94: ;
    if ((*v8) == (*v8)) goto label_0x0bcfa4;
    r108 = DY_SDK_CALL(objc_enumerationMutation, r106);
    r109 = hook_or_fn_0x0bc660((*v8)[0], r63, (r83 - 1));
    if ((0 + 1) < r107) goto label_0x0bcf98;
    r110 = [(id)r106 countByEnumeratingWithState:&local_0x40 objects:&local_0x90 count:16];
    if (r110) goto label_0x0bcf94;
    if ((*stack_chk_guard) != (*v8)) goto label_0x0bd13c;
    return arg0;

label_0x0bcff4: ;
    r111 = [(id)v0 renderingMode];
    if (r111 != 2) goto label_0x0bd080;
    if (!(0 + 1)) goto label_0x0bd140;
    goto label_0x0bd154;

label_0x0bd014: ;
    r112 = [(id)v0 renderingMode];
    if (r112 == 2) goto label_0x0bd054;
    r113 = [(id)arg0 image];
    r114 = [(id)r113 imageWithRenderingMode:2];
    r115 = [(id)arg0 setImage:r114];

label_0x0bd054: ;
    r116 = [(id)arg0 tintColor];
    r117 = [(id)r116 isEqual:r22];
    if ((r117 & 1)) goto label_0x0bcb74;
    r118 = [(id)arg0 setTintColor:r22];
    goto label_0x0bcb74;

label_0x0bd080: ;
    if (d9 hi 24) goto label_0x0bcb74;
    if (r63) goto label_0x0bcb74;
    if (d8 hi 24) goto label_0x0bcb74;
    r119 = [(id)arg0 image];
    r120 = DY_SDK_CALL(objc_setAssociatedObject, arg0, g_data_0x88b338, r119, 1);
    if ((0 + 1)) goto label_0x0bd100;
    r121 = [(id)arg0 tintColor];
    if (!r121) goto label_0x0bd100;
    r122 = [(id)arg0 tintColor];
    r123 = DY_SDK_CALL(objc_setAssociatedObject, arg0, g_data_0x88b330, r122, 1);

label_0x0bd100: ;
    r124 = [(id)arg0 image];
    r125 = [(id)r124 imageWithRenderingMode:2];
    r126 = [(id)arg0 setImage:r125];
    r127 = [(id)arg0 setTintColor:r22];
    goto label_0x0bd29c;

label_0x0bd13c: ;

label_0x0bd140: ;
    r128 = [(id)arg0 tintColor];
    r129 = [(id)arg0 traitCollection];
    r130 = [(id)r128 resolvedColorWithTraitCollection:r129];
    r131 = hook_or_fn_0x13f7c0(r130, &local_0x88, r129);
    if (!r63) goto label_0x0bd1c0;
    if (d1 < 0.3) goto label_0x0bd254;
    if (d0 >= 0.7) goto label_0x0bd1dc;
    goto label_0x0bd254;
    if (0.7 < 0.25) goto label_0x0bd254;
    if (d0 hi 0.52) goto label_0x0bd254;
    if (!r21) goto label_0x0bd254;
    if ((0 + 1)) goto label_0x0bd228;
    r132 = [(id)arg0 tintColor];
    if (!r132) goto label_0x0bd228;
    r133 = [(id)arg0 tintColor];
    r134 = DY_SDK_CALL(objc_setAssociatedObject, arg0, g_data_0x88b330, r133, 1);

label_0x0bd228: ;
    r135 = [(id)arg0 tintColor];
    r136 = [(id)r135 isEqual:r21];
    if ((r136 & 1)) goto label_0x0bd290;
    r137 = [(id)arg0 setTintColor:r21];
    goto label_0x0bd290;

label_0x0bd254: ;
    if (!(0 + 1)) goto label_0x0bd28c;
    r138 = [(id)arg0 tintColor];
    r139 = [(id)r138 isEqual:(0 + 1)];
    if ((r139 & 1)) goto label_0x0bd280;
    r140 = [(id)arg0 setTintColor:(0 + 1)];

label_0x0bd280: ;
    r141 = DY_SDK_CALL(objc_setAssociatedObject, arg0, g_data_0x88b330, 0, 1);

label_0x0bd28c: ;

label_0x0bd29c: ;
    goto label_0x0bcb74;

label_0x0bc718: ;
label_0x0bc7a0: ;
label_0x0bc858: ;
label_0x0bc8b8: ;
label_0x0bc904: ;
label_0x0bc974: ;
label_0x0bc9a4: ;
label_0x0bca9c: ;
label_0x0bcb5c: ;
label_0x0bcb6c: ;
label_0x0bcb74: ;
label_0x0bcc0c: ;
label_0x0bcc40: ;
label_0x0bce0c: ;
label_0x0bce74: ;
label_0x0bce90: ;
label_0x0bcf44: ;
label_0x0bcf98: ;
label_0x0bcfa4: ;
label_0x0bcfcc: ;
label_0x0bcfd0: ;
label_0x0bcfdc: ;
label_0x0bcfe0: ;
label_0x0bd154: ;
label_0x0bd1c0: ;
label_0x0bd1dc: ;
label_0x0bd290: ;
    return (DYVal)DYVal();
}

// [0x0bd2a4..0x0bd59c] // Refs: CALayer, NSDictionary, NSNumber
DYVal hook_or_fn_0x0bd2a4(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12, r13, r14, r15, r16;
    DYVal r17, r18, r19, r20, r21, r22, r23, r24, r25, r26, r27, r28, r29, r30, r31, r32;
    DYVal r33, r34, r35, r36, r37, r38, r39, r40, r41, r42, r43, r44, r45, r46, r47, r48;
    DYVal local_0x20, local_0x8;
    DYVal stack_chk_guard, v30;
    double d0 = 0.0, d1 = 0.0, d2 = 0.0, d3 = 0.0;
    if (!arg0) goto label_0x0bd584;
    r1 = [(id)arg0 layer];
    r2 = [(id)r1 mask];
    if (!arg1) goto label_0x0bd45c;
    if (!r2) goto label_0x0bd314;
    r3 = DY_SDK_CALL(objc_getAssociatedObject, r2, g_data_0x88b318, v30, arg3);
    r4 = [(id)r3 boolValue];
    if ((r4 & 1)) goto label_0x0bd428;

label_0x0bd314: ;
    r5 = DY_SDK_CALL(objc_getAssociatedObject, arg0, g_data_0x88b320);
    if (r5) goto label_0x0bd3e0;
    r6 = [(id)arg0 isHidden];
    r7 = [NSNumber numberWithBool:r6];
    r8 = [(id)arg0 alpha];
    r9 = [NSNumber numberWithDouble:d0];
    r10 = [(id)arg0 isUserInteractionEnabled];
    r11 = [NSNumber numberWithBool:r10];
    r12 = [NSDictionary dictionaryWithObjects:&local_0x20 forKeys:&local_0x8 count:3];
    r13 = DY_SDK_CALL(objc_setAssociatedObject, arg0, g_data_0x88b320, r12, 1);

label_0x0bd3e0: ;
    r14 = CALayer.layer;
    r15 = [(id)r14 setFrame:CGRectMake(d0, d1, d2, d3)];
    r16 = DY_SDK_CALL(objc_setAssociatedObject, r14, g_data_0x88b318, kCFBooleanTrue, 1);
    r17 = [(id)arg0 layer];
    r18 = [(id)r17 setMask:r14];
    r19 = [(id)arg0 isHidden];
    if ((r19 & 1)) goto label_0x0bd434;
    r20 = [(id)arg0 setHidden:1];
    r21 = [(id)arg0 alpha];
    if (d0 <= 0.001) goto label_0x0bd44c;
    r22 = [(id)arg0 setAlpha:0.0];
    r23 = [(id)arg0 isUserInteractionEnabled];
    if (!r23) goto label_0x0bd580;
    r24 = [(id)arg0 setUserInteractionEnabled:0];
    goto label_0x0bd580;

label_0x0bd45c: ;
    if (!r2) goto label_0x0bd550;
    r25 = DY_SDK_CALL(objc_getAssociatedObject, r2, g_data_0x88b318);
    r26 = [(id)r25 boolValue];
    if (!r26) goto label_0x0bd550;
    r27 = [(id)arg0 layer];
    r28 = [(id)r27 setMask:0];
    r29 = DY_SDK_CALL(objc_getAssociatedObject, arg0, g_data_0x88b320, 0);
    r30 = DY_SDK_CALL(objc_setAssociatedObject, arg0, g_data_0x88b320, 0, 1);
    r31 = [NSDictionary class];
    r32 = DY_SDK_CALL(objc_opt_isKindOfClass, r29, r31, 0, 1);
    if (!(r32 & 1)) goto label_0x0bd540;
    r33 = [(id)r29 objectForKeyedSubscript:@"h"];
    r34 = [(id)r33 boolValue];
    r35 = [(id)arg0 setHidden:r34];
    r36 = [(id)r29 objectForKeyedSubscript:@"a"];
    r37 = [(id)r36 doubleValue];
    r38 = [(id)arg0 setAlpha:d0];
    r39 = [(id)r29 objectForKeyedSubscript:@"u"];
    r40 = [(id)r39 boolValue];
    r41 = [(id)arg0 setUserInteractionEnabled:r40];
    goto label_0x0bd54c;
    r42 = [(id)arg0 setHidden:0];
    r43 = [(id)arg0 setAlpha:1];
    r44 = [(id)arg0 setUserInteractionEnabled:1];

label_0x0bd550: ;
    r45 = DY_SDK_CALL(objc_getAssociatedObject, arg0, g_data_0x88b2a0);
    r46 = [(id)r45 boolValue];
    if (!r46) goto label_0x0bd580;
    r47 = DY_SDK_CALL(objc_setAssociatedObject, arg0, g_data_0x88b2a0, 0, 1);
    r48 = [(id)arg0 setAlpha:1];
    if ((*stack_chk_guard) != (*stack_chk_guard)) goto label_0x0bd598;
    return arg0;

label_0x0bd598: ;

label_0x0bd428: ;
label_0x0bd434: ;
label_0x0bd44c: ;
label_0x0bd540: ;
label_0x0bd54c: ;
label_0x0bd580: ;
label_0x0bd584: ;
    return (DYVal)DYVal();
}

// [0x0bd59c..0x0bd5e4]
DYVal hook_or_fn_0x0bd59c(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2;
    r1 = [(id)arg0 containsString:@"AWETabContainerSectionCell"];
    if (!(r1 & 1)) goto label_0x0bd5c4;
    goto label_0x0bd5d4;

label_0x0bd5c4: ;
    r2 = [(id)arg0 containsString:@"AWETabContentItemContainerCell"];
    return r2;

label_0x0bd5d4: ;
    return (DYVal)DYVal();
}

// [0x0bd5e4..0x0bd63c]
DYVal hook_or_fn_0x0bd5e4(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2;
    double d0 = 0.0;
    if (!arg0) goto label_0x0bd60c;
    r1 = [(id)arg0 isLightBackdrop];
    if (!(r1 & 1)) goto label_0x0bd614;
    goto label_0x0bd62c;

label_0x0bd60c: ;
    goto label_0x0bd62c;

label_0x0bd614: ;
    r2 = [(id)arg0 bodyLuminance];
    return (d0 >= 0.35);

label_0x0bd62c: ;
    return (DYVal)DYVal();
}

// [0x0bd63c..0x0bd7bc] // Refs: UICollectionReusableView
DYVal hook_or_fn_0x0bd63c(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12, r13, r14, r15, r16;
    DYVal r17, r18;
    double d3 = 0.0;
    r1 = [arg0[0x20] clearSystemBackgroundAndDecorationsOnRow:arg0[0x28]];
    if (!(arg0[0x40] & 1)) goto label_0x0bd680;
    r2 = [arg0[0x28] contentView];
    goto label_0x0bd684;
    r3 = [arg0[0x20] clearCardContentBackgroundsInView:r2 depth:12];
    if ((arg0[0x41] & 1)) goto label_0x0bd6d4;
    r4 = [arg0[0x30] containsString:@"Filter"];
    if ((r4 & 1)) goto label_0x0bd6d4;
    r5 = [arg0[0x30] containsString:@"Tag"];
    if ((r5 & 1)) goto label_0x0bd6d4;
    r6 = [arg0[0x30] containsString:@"Category"];
    if (!r6) goto label_0x0bd7a4;

label_0x0bd6d4: ;
    r7 = [arg0[0x20] userHomeVC];
    r8 = [(id)r7 viewIfLoaded];
    r9 = [arg0[0x28] superview];
    if (!r9) goto label_0x0bd790;

label_0x0bd718: ;
    if (r9 hi r8) goto label_0x0bd790;
    r10 = [arg0[0x20] isInsideTKKSManagedView:r9];
    if ((r10 & 1)) goto label_0x0bd790;
    r11 = [arg0[0x20] isProtectedProfileMediaView:r9];
    if ((r11 & 1)) goto label_0x0bd790;
    r12 = [(id)r9 bounds];
    if (d3 <= 88) goto label_0x0bd764;
    r13 = [UICollectionReusableView class];
    r14 = DY_SDK_CALL(objc_opt_isKindOfClass, r9, r13, r9);
    if (!(r14 & 1)) goto label_0x0bd790;

label_0x0bd764: ;
    r15 = [arg0[0x20] lockClearNeutralBgOnView:r9];
    r16 = [(id)r9 superview];
    if (r16) goto label_0x0bd718;

label_0x0bd790: ;
    r17 = hook_or_fn_0x0bd7bc(r2, arg0[0x38], 8);

label_0x0bd7a4: ;
    r18 = hook_or_fn_0x0bc660(r2, arg0[0x42], 10);
    return r2;

label_0x0bd680: ;
label_0x0bd684: ;
    return (DYVal)DYVal();
}

// [0x0bd7bc..0x0bd9b0] // Refs: TKKSGlassCardView, UIColor, UILabel
DYVal hook_or_fn_0x0bd7bc(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12, r13, r14, r15, r16;
    DYVal r17, r18, r19, r20, r21, r22, r23, r24, r25, r26, r27, r28;
    DYVal local_0x0, local_0x48;
    DYVal stack_chk_guard, v2, v3, v30, v4, v5, v8;
    if (!arg0) goto label_0x0bd998;
    if (((arg2 >> 63) & 1)) goto label_0x0bd998;
    r1 = [(id)arg0 isHidden];
    if ((r1 & 1)) goto label_0x0bd998;
    r2 = [TKKSGlassCardView class];
    r3 = DY_SDK_CALL(objc_opt_isKindOfClass, arg0, r2, arg2, v30);
    if ((r3 & 1)) goto label_0x0bd998;
    r4 = [(id)arg0 class];
    r5 = DY_SDK_CALL(NSStringFromClass, r4, r2, arg2, v30);
    r6 = [(id)r5 isEqualToString:@"AWEProfileBaseHeaderSegmentCell"];
    if ((r6 & 1)) goto label_0x0bd994;
    r7 = [(id)r5 containsString:@"PrivateEntranceStackView"];
    if ((r7 & 1)) goto label_0x0bd994;
    r8 = [UILabel class];
    r9 = DY_SDK_CALL(objc_opt_isKindOfClass, arg0, r8, @"PrivateEntranceStackView", v30);
    if (!(r9 & 1)) goto label_0x0bd854;
    if (arg1 != 2) goto label_0x0bd8ac;
    r10 = [(id)arg0 layer];
    r11 = [(id)r10 setShadowOpacity:@"PrivateEntranceStackView"];
    goto label_0x0bd988;
    r12 = [(id)arg0 subviews];
    r13 = [(id)r12 countByEnumeratingWithState:&local_0x0 objects:&local_0x48 count:16];
    if (!r13) goto label_0x0bd8a4;

label_0x0bd874: ;
    if ((*v8) == @selector(iconOnlyMode)) goto label_0x0bd884;
    r14 = DY_SDK_CALL(objc_enumerationMutation, r12);
    r15 = hook_or_fn_0x0bd7bc((*v8)[0], r10, (arg2 - 1));
    if ((0 + 1) < r13) goto label_0x0bd878;
    r16 = [(id)r12 countByEnumeratingWithState:&local_0x0 objects:&local_0x48 count:16];
    if (r16) goto label_0x0bd874;

label_0x0bd8a4: ;
    goto label_0x0bd990;
    r17 = [UIColor colorWithRed:v2 green:v3 blue:v4 alpha:v5];
    r18 = [(id)r17 CGColor];
    r19 = [(id)arg0 layer];
    r20 = [(id)r19 setShadowColor:r18];
    r21 = [(id)arg0 layer];
    r22 = [(id)r21 setShadowOpacity:r18];
    r23 = [(id)arg0 layer];
    r24 = [(id)r23 setShadowRadius:r18];
    r25 = [(id)arg0 layer];
    r26 = [(id)r25 setShadowOffset:r18];
    r27 = [(id)arg0 layer];
    r28 = [(id)r27 setMasksToBounds:0];

label_0x0bd990: ;
    if ((*stack_chk_guard) != v8) goto label_0x0bd9ac;
    return arg0;

label_0x0bd9ac: ;

label_0x0bd854: ;
label_0x0bd878: ;
label_0x0bd884: ;
label_0x0bd8ac: ;
label_0x0bd988: ;
label_0x0bd994: ;
label_0x0bd998: ;
    return (DYVal)DYVal();
}

// [0x0bd9b0..0x0bda84]
DYVal hook_or_fn_0x0bd9b0(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11;
    r1 = DY_SDK_CALL(objc_setAssociatedObject, arg0[0x20], g_data_0x88b2b0, kCFBooleanTrue, 1);
    r2 = [arg0[0x20] setOpaque:0];
    r3 = [(id)r2 clearCardContentBackgroundsInView:0 depth:14];
    r4 = [arg0[0x28] userHomeVC];
    r5 = [(id)r4 viewIfLoaded];
    r6 = [arg0[0x20] superview];
    if (!r6) goto label_0x0bda68;

label_0x0bda1c: ;
    if (r6 hi r5) goto label_0x0bda68;
    r7 = [arg0[0x28] isInsideTKKSManagedView:r6];
    if ((r7 & 1)) goto label_0x0bda68;
    r8 = [arg0[0x28] isProtectedProfileMediaView:r6];
    if ((r8 & 1)) goto label_0x0bda68;
    r9 = [arg0[0x28] lockClearNeutralBgOnView:r6];
    r10 = [(id)r6 superview];
    if (r10) goto label_0x0bda1c;

label_0x0bda68: ;
    r11 = hook_or_fn_0x0bc660(arg0[0x20], arg0[0x30], 10);
    return r5;
}

// [0x0bda84..0x0bdf70] // Refs: UICollectionReusableView, UICollectionView, UICollectionViewCell, UIColor
DYVal hook_or_fn_0x0bda84(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12, r13, r14, r15, r16;
    DYVal r17, r18, r19, r20, r21, r22, r23, r24, r25, r26, r27, r28, r29, r30, r31, r32;
    DYVal r33, r34, r35, r36, r37, r38, r39, r40, r41, r42, r43, r44, r45, r46, r47, r48;
    DYVal r49, r50, r51, r52, r53, r54, r55, r56, r57, r58, r59, r60, r61, r62, r63, r64;
    DYVal r65, r66, r67, r68, r69, r70, r71, r72, r73, r74, r75, r76;
    DYVal local_0x160, local_0x20, local_0x60, local_0xa0, local_0xe0;
    DYVal stack_chk_guard, v29, v8;
    double d3 = 0.0;
    r1 = DY_SDK_CALL(objc_setAssociatedObject, arg0[0x20], g_data_0x88b2b0, kCFBooleanTrue, 1);
    r2 = [UIColor clearColor];
    r3 = [arg0[0x20] setBackgroundColor:r2];
    r4 = [UIColor clearColor];
    r5 = [(id)r4 CGColor];
    r6 = [arg0[0x20] layer];
    r7 = [(id)r6 setBackgroundColor:r5];
    r8 = [arg0[0x20] setOpaque:0];
    r9 = [UICollectionView class];
    r10 = DY_SDK_CALL(objc_opt_isKindOfClass, arg0[0x20], r9, 0, 1);
    if (!(r10 & 1)) goto label_0x0bdb90;
    r11 = [arg0[0x20] backgroundView];
    if (!r11) goto label_0x0bdb8c;
    r12 = [arg0[0x20] backgroundView];
    r13 = DY_SDK_CALL(objc_setAssociatedObject, r12, g_data_0x88b2b0, kCFBooleanTrue, 1);
    r14 = [UIColor clearColor];
    r15 = [arg0[0x20] backgroundView];
    r16 = [(id)r15 setBackgroundColor:r14];
    r17 = [arg0[0x20] backgroundView];
    r18 = [(id)r17 setHidden:1];

label_0x0bdb90: ;
    r19 = DY_SDK_CALL(objc_getAssociatedObject, arg0[0x20], g_data_0x88b2f0);
    if (!r19) goto label_0x0bdbc0;
    r20 = [(id)r19 removeFromSuperview];
    r21 = DY_SDK_CALL(objc_setAssociatedObject, arg0[0x20], g_data_0x88b2f0, 0, 1);

label_0x0bdbc0: ;
    r22 = [arg0[0x28] userHomeVC];
    r23 = [(id)r22 viewIfLoaded];
    r24 = [arg0[0x20] superview];
    if (!r24) goto label_0x0bdde4;

label_0x0bdc18: ;
    if (r24 hi r23) goto label_0x0bdde4;
    r25 = [arg0[0x28] isInsideTKKSManagedView:r24];
    if ((r25 & 1)) goto label_0x0bdde4;
    r26 = [arg0[0x28] isProtectedProfileMediaView:r24];
    if ((r26 & 1)) goto label_0x0bdde4;
    r27 = [(id)r24 bounds];
    if (d3 <= 88) goto label_0x0bdc5c;
    r28 = [UICollectionReusableView class];
    r29 = DY_SDK_CALL(objc_opt_isKindOfClass, r24, r28, r24);
    if (!(r29 & 1)) goto label_0x0bdde4;
    r30 = [arg0[0x28] lockClearNeutralBgOnView:r24];
    r31 = [UICollectionViewCell class];
    r32 = DY_SDK_CALL(objc_opt_isKindOfClass, r24, r31, r24);
    if ((r32 & 1)) goto label_0x0bdc84;
    r33 = [UICollectionReusableView class];
    r34 = DY_SDK_CALL(objc_opt_isKindOfClass, r24, r33, r24);
    if (!(r34 & 1)) goto label_0x0bdc8c;
    r35 = [arg0[0x28] clearSystemBackgroundAndDecorationsOnRow:r24];

label_0x0bdc8c: ;
    r36 = [(id)r24 superview];
    if (!r36) goto label_0x0bddc4;
    r37 = [(id)r24 frame];
    r38 = DY_SDK_CALL(CGRectIsEmpty, r37);
    if ((r38 & 1)) goto label_0x0bddc4;
    r39 = [(id)r24 superview];
    r40 = [(id)r39 subviews];
    r41 = [(id)r40 countByEnumeratingWithState:&local_0xa0 objects:(v29 - 0x100) count:16];
    if (!r41) goto label_0x0bddb0;

label_0x0bdcf8: ;
    if ((*v8) == (*v8)) goto label_0x0bdd08;
    r42 = DY_SDK_CALL(objc_enumerationMutation, r40);

label_0x0bdd08: ;
    if (v8[0] == r24) goto label_0x0bdd98;
    r43 = [arg0[0x28] isInsideTKKSManagedView:v8[0]];
    if ((r43 & 1)) goto label_0x0bdd98;
    r44 = [v8[0] class];
    r45 = DY_SDK_CALL(NSStringFromClass, r44, v8[0]);
    r46 = [(id)r45 containsString:@"AWEBaseListSectionBackgroundView"];
    if ((r46 & 1)) goto label_0x0bdd50;
    r47 = [(id)r45 containsString:@"_UISystemBackgroundView"];
    if (!r47) goto label_0x0bdd94;
    r48 = [v8[0] frame];
    r49 = [(id)r24 frame];
    r50 = DY_SDK_CALL(CGRectIntersectsRect, r49, @"_UISystemBackgroundView");
    if (!r50) goto label_0x0bdd94;
    r51 = DY_SDK_CALL(objc_setAssociatedObject, v8[0], g_data_0x88b2b0, kCFBooleanTrue, 1);
    r52 = [UIColor clearColor];
    r53 = [v8[0] setBackgroundColor:r52];
    r54 = [v8[0] setHidden:1];
    if ((0 + 1) < r41) goto label_0x0bdcfc;
    r55 = [(id)r40 countByEnumeratingWithState:&local_0xa0 objects:(v29 - 0x100) count:16];
    if (r55) goto label_0x0bdcf8;

label_0x0bddc4: ;
    r56 = [(id)r24 superview];
    if (r56) goto label_0x0bdc18;

label_0x0bdde4: ;
    r57 = [UICollectionView class];
    r58 = DY_SDK_CALL(objc_opt_isKindOfClass, arg0[0x20], r57);
    if (!(r58 & 1)) goto label_0x0bdec8;
    r59 = [arg0[0x20] visibleCells];
    r60 = [(id)r59 countByEnumeratingWithState:&local_0x60 objects:&local_0x160 count:16];
    if (!r60) goto label_0x0bdebc;

label_0x0bde20: ;
    if ((*v8) == @selector(iconOnlyMode)) goto label_0x0bde30;
    r61 = DY_SDK_CALL(objc_enumerationMutation, r59);

label_0x0bde30: ;
    r62 = [arg0[0x28] clearSystemBackgroundAndDecorationsOnRow:v8[0]];
    r63 = [v8[0] contentView];
    r64 = [arg0[0x28] clearCardContentBackgroundsInView:r63 depth:8];
    r65 = [v8[0] contentView];
    r66 = hook_or_fn_0x0bc660(r65, arg0[0x38], 8, 8);
    r67 = [v8[0] contentView];
    r68 = hook_or_fn_0x0bd7bc(r67, arg0[0x30], 8, 8);
    if ((0 + 1) < r60) goto label_0x0bde24;
    r69 = [(id)r59 countByEnumeratingWithState:&local_0x60 objects:&local_0x160 count:16];
    if (r69) goto label_0x0bde20;
    goto label_0x0bdf48;
    r70 = [arg0[0x20] subviews];
    r71 = [(id)r70 countByEnumeratingWithState:&local_0x20 objects:&local_0xe0 count:16];
    if (!r71) goto label_0x0bdf48;

label_0x0bdef0: ;

label_0x0bdef4: ;
    if ((*v8) == (*v8)) goto label_0x0bdf04;
    r72 = DY_SDK_CALL(objc_enumerationMutation, r70);

label_0x0bdf04: ;
    r73 = [arg0[0x28] clearCardContentBackgroundsInView:v8[0] depth:8];
    r74 = hook_or_fn_0x0bc660(v8[0], arg0[0x38], 8, 8);
    r75 = hook_or_fn_0x0bd7bc(v8[0], arg0[0x30], 8, 8);
    if ((0 + 1) < r71) goto label_0x0bdef4;
    r76 = [(id)r70 countByEnumeratingWithState:&local_0x20 objects:&local_0xe0 count:16];
    if (r76) goto label_0x0bdef0;
    if ((*stack_chk_guard) != v8) goto label_0x0bdf6c;
    return r19;

label_0x0bdf6c: ;

label_0x0bdb8c: ;
label_0x0bdc5c: ;
label_0x0bdc84: ;
label_0x0bdcfc: ;
label_0x0bdd50: ;
label_0x0bdd94: ;
label_0x0bdd98: ;
label_0x0bddb0: ;
label_0x0bde24: ;
label_0x0bdebc: ;
label_0x0bdec8: ;
label_0x0bdf48: ;
    return (DYVal)DYVal();
}

// [0x0bdf70..0x0be040]
DYVal hook_or_fn_0x0bdf70(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10;
    DYVal local_0x0, local_0x48;
    DYVal stack_chk_guard, v8;
    r1 = [arg0[0x20] clearSystemBackgroundAndDecorationsOnRow:arg0[0x28]];
    r2 = DY_SDK_CALL(objc_getAssociatedObject, arg0[0x28], g_data_0x88a328, arg0[0x28], arg3);
    if (!r2) goto label_0x0bdfc4;
    r3 = [(id)r2 removeFromSuperview];
    r4 = DY_SDK_CALL(objc_setAssociatedObject, arg0[0x28], g_data_0x88a328, 0, 1);
    r5 = [arg0[0x30] subviews];
    r6 = [(id)r5 countByEnumeratingWithState:&local_0x0 objects:&local_0x48 count:16];
    if (!r6) goto label_0x0be018;

label_0x0bdfe4: ;
    if ((*v8) == (*(*stack_chk_guard))) goto label_0x0bdff4;
    r7 = DY_SDK_CALL(objc_enumerationMutation, r5);
    r8 = [arg0[0x20] clearCardContentBackgroundsInView:(*v8)[0] depth:12];
    if ((0 + 1) < r6) goto label_0x0bdfe8;
    r9 = [(id)r5 countByEnumeratingWithState:&local_0x0 objects:&local_0x48 count:16];
    if (r9) goto label_0x0bdfe4;
    r10 = hook_or_fn_0x0bc660(arg0[0x30], arg0[0x38], 10, &local_0x48);
    if ((*stack_chk_guard) != (*v8)) goto label_0x0be03c;
    return r2;

label_0x0be03c: ;

label_0x0bdfc4: ;
label_0x0bdfe8: ;
label_0x0bdff4: ;
label_0x0be018: ;
    return (DYVal)DYVal();
}

// [0x0be040..0x0be06c] // Refs: TKKSRuntime
DYVal hook_or_fn_0x0be040(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1;
    r1 = [TKKSRuntime safePerformVoid:arg0[0x20] selectorName:@"p_updateTitleContent"];
    return hook_or_fn_0x0be06c(r1, arg0[0x30], arg0[0x20], @"p_updateTitleContent");
}

// [0x0be06c..0x0bf29c] // Refs: NSNumber, TKKSConfig, TKKSRuntime, UICollectionViewCell
DYVal hook_or_fn_0x0be06c(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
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
    DYVal r225, r226, r227, r228, r229, r230, r231, r232, r233, r234, r235, r236, r237, r238, r239;
    DYVal local_0x170, local_0x70, local_0xb0, local_0xf0;
    DYVal stack_chk_guard, v0, v2, v3, v4, v5, v8;
    double d0 = 0.0, d1 = 0.0, d10 = 0.0, d11 = 0.0, d12 = 0.0, d2 = 0.0, d3 = 0.0, d8 = 0.0, d9 = 0.0;
    if (!arg0) goto label_0x0bf168;
    r1 = [NSNumber numberWithBool:arg1];
    r2 = DY_SDK_CALL(objc_setAssociatedObject, arg0, g_data_0x88b2e8, r1, 1);
    r3 = [NSNumber numberWithInteger:arg2];
    r4 = DY_SDK_CALL(objc_setAssociatedObject, arg0, g_data_0x88b2d8, r3, 1);
    r5 = [TKKSRuntime safeObjectFrom:arg0 selectors:@[@"redDot"]];
    r6 = [TKKSRuntime safeObjectFrom:arg0 selectors:@[@"label"]];
    r7 = [TKKSRuntime safeObjectFrom:arg0 selectors:@[@"titleDecorationView"]];
    r8 = [(id)arg0 backgroundColor];
    r9 = [UIColor clearColor];
    if (r8 == r9) goto label_0x0be1b4;
    r10 = [UIColor clearColor];
    r11 = [(id)arg0 setBackgroundColor:r10];

label_0x0be1b4: ;
    r12 = [UIColor clearColor];
    r13 = [(id)r12 CGColor];
    r14 = [(id)arg0 layer];
    r15 = [(id)r14 setBackgroundColor:r13];
    r16 = [(id)arg0 layer];
    r17 = [(id)r16 setBorderWidth:0.0];
    r18 = [UICollectionViewCell class];
    r19 = DY_SDK_CALL(objc_opt_isKindOfClass, arg0, r18, r13);
    if (!(r19 & 1)) goto label_0x0be22c;
    r20 = [(id)arg0 contentView];
    goto label_0x0be234;

label_0x0be234: ;
    r21 = DY_SDK_CALL(objc_getAssociatedObject, arg0, g_data_0x88b2a8);
    if (r21) goto label_0x0be2a4;
    r22 = [[UIView alloc] initWithFrame:CGRectMake(d0, d1, d2, d3)];
    r23 = [(id)r22 setUserInteractionEnabled:0];
    r24 = [(id)r22 layer];
    r25 = [(id)r24 setCornerCurve:(*kCACornerCurveContinuous)];
    r26 = DY_SDK_CALL(objc_setAssociatedObject, r22, g_data_0x88b2a8, kCFBooleanTrue, 1);
    r27 = DY_SDK_CALL(objc_setAssociatedObject, arg0, g_data_0x88b2a8, r22, 1);

label_0x0be2a4: ;
    r28 = [(id)r22 superview];
    if (r28 == v0) goto label_0x0be2d0;
    r29 = [(id)v0 insertSubview:r22 atIndex:0];
    goto label_0x0be310;

label_0x0be2d0: ;
    r30 = [(id)v0 subviews];
    r31 = [(id)r30 firstObject];
    if (r31 == r22) goto label_0x0be310;
    r32 = [(id)v0 sendSubviewToBack:r22];
    r33 = [(id)v0 subviews];
    r34 = [(id)r33 countByEnumeratingWithState:&local_0xb0 objects:&local_0x170 count:16];
    if (!r34) goto label_0x0be524;

label_0x0be340: ;
    if ((*v8) == (*v8)) goto label_0x0be354;
    r35 = DY_SDK_CALL(objc_enumerationMutation, r33);

label_0x0be354: ;
    if (v8[0] == r5) goto label_0x0be50c;
    r36 = [v8[0] backgroundColor];
    r37 = [UIColor clearColor];
    if (r36 == r37) goto label_0x0be3bc;
    r38 = [UIColor clearColor];
    r39 = [v8[0] setBackgroundColor:r38];

label_0x0be3bc: ;
    r40 = [UIColor clearColor];
    r41 = [(id)r40 CGColor];
    r42 = [v8[0] layer];
    r43 = [(id)r42 setBackgroundColor:r41];
    r44 = [v8[0] layer];
    r45 = [(id)r44 setBorderWidth:0.0];
    r46 = [v8[0] subviews];
    r47 = [(id)r46 countByEnumeratingWithState:&local_0x70 objects:&local_0xf0 count:16];
    if (!r47) goto label_0x0be500;

label_0x0be438: ;

label_0x0be43c: ;
    if ((*v8) == (*v8)) goto label_0x0be44c;
    r48 = DY_SDK_CALL(objc_enumerationMutation, r46);

label_0x0be44c: ;
    if (v8[0] == r5) goto label_0x0be4e8;
    r49 = [v8[0] backgroundColor];
    r50 = [UIColor clearColor];
    if (r49 == r50) goto label_0x0be4b0;
    r51 = [UIColor clearColor];
    r52 = [v8[0] setBackgroundColor:r51];

label_0x0be4b0: ;
    r53 = [UIColor clearColor];
    r54 = [(id)r53 CGColor];
    r55 = [v8[0] layer];
    r56 = [(id)r55 setBackgroundColor:r54];
    if ((0 + 1) < r47) goto label_0x0be43c;
    r57 = [(id)r46 countByEnumeratingWithState:&local_0x70 objects:&local_0xf0 count:16];
    if (r57) goto label_0x0be438;
    if ((0 + 1) < r54) goto label_0x0be348;
    r58 = [(id)r33 countByEnumeratingWithState:&local_0xb0 objects:&local_0x170 count:16];
    if (r58) goto label_0x0be340;
    r59 = [UIView class];
    r60 = DY_SDK_CALL(objc_opt_isKindOfClass, r7, r59, &local_0xb0, &local_0x170);
    if (!(r60 & 1)) goto label_0x0be590;
    r61 = [UIColor clearColor];
    r62 = [(id)r7 setBackgroundColor:r61];
    r63 = [UIColor clearColor];
    r64 = [(id)r63 CGColor];
    r65 = [(id)r7 layer];
    r66 = [(id)r65 setBackgroundColor:r64];

label_0x0be590: ;
    r67 = [(id)v0 backgroundColor];
    r68 = [UIColor clearColor];
    if (r67 == r68) goto label_0x0be5e4;
    r69 = [UIColor clearColor];
    r70 = [(id)v0 setBackgroundColor:r69];

label_0x0be5e4: ;
    r71 = [UIColor clearColor];
    r72 = [(id)r71 CGColor];
    r73 = [(id)v0 layer];
    r74 = [(id)r73 setBackgroundColor:r72];
    r75 = [(id)v0 layer];
    r76 = [(id)r75 setCornerRadius:0.0];
    r77 = [(id)v0 setClipsToBounds:0];
    r78 = [(id)v0 bounds];
    r79 = DY_SDK_CALL(CGRectGetWidth, r78, 0);
    r80 = [(id)v0 bounds];
    r81 = DY_SDK_CALL(CGRectGetHeight, r80, 0);
    if (!arg1) goto label_0x0be7a0;
    if (d8 <= 8) goto label_0x0be7a0;
    r82 = [(id)r22 frame];
    r83 = DY_SDK_CALL(CGRectEqualToRect, r82, 0);
    if ((r83 & 1)) goto label_0x0be6d0;
    r84 = [(id)r22 setFrame:CGRectMake(0.0, 24, 33, d3)];

label_0x0be6d0: ;
    r85 = [(id)r22 layer];
    r86 = [(id)r85 cornerRadius];
    if (d11 <= 0.2) goto label_0x0be71c;
    r87 = [(id)r22 layer];
    r88 = [(id)r87 setCornerRadius:0.2];
    r89 = [TKKSConfig shared];
    r90 = [(id)r89 textColorForZone:4];
    if (!r90) goto label_0x0be7e4;
    r91 = hook_or_fn_0x13f7c0(r90, 0, 4);
    if (arg2 != 2) goto label_0x0be7ec;
    if (0.2 <= 0.72) goto label_0x0be7ec;
    r92 = [UIColor colorWithRed:4 green:v3 blue:v4 alpha:v5];
    goto label_0x0be82c;
    r93 = [(id)r22 setHidden:1];
    r94 = [(id)r22 layer];
    r95 = [(id)r94 setBorderWidth:0.0];
    r96 = [(id)r22 layer];
    r97 = [(id)r96 setShadowOpacity:1];
    goto label_0x0be9cc;

label_0x0be7e4: ;

label_0x0be7ec: ;
    r98 = [UIColor colorWithWhite:v2 alpha:v3];

label_0x0be82c: ;
    r99 = [(id)r22 backgroundColor];
    r100 = [(id)r99 isEqual:r98];
    if ((r100 & 1)) goto label_0x0be854;
    r101 = [(id)r22 setBackgroundColor:r98];

label_0x0be854: ;
    r102 = [(id)r22 layer];
    r103 = [(id)r102 setBorderWidth:1];
    r104 = [UIColor colorWithWhite:v2 alpha:v3];
    r105 = [(id)r104 CGColor];
    r106 = [(id)r22 layer];
    r107 = [(id)r106 setBorderColor:r105];
    if ((arg2 - 1) hi 1) goto label_0x0be998;
    r108 = [UIColor colorWithRed:r105 green:v3 blue:v4 alpha:v5];
    r109 = [(id)r108 CGColor];
    r110 = [(id)r22 layer];
    r111 = [(id)r110 setShadowColor:r109];
    r112 = [(id)r22 layer];
    r113 = [(id)r112 setShadowOpacity:r109];
    r114 = [(id)r22 layer];
    r115 = [(id)r114 setShadowRadius:r109];
    r116 = [(id)r22 layer];
    r117 = [(id)r116 setShadowOffset:r109];
    goto label_0x0be9b0;

label_0x0be998: ;
    r118 = [(id)r22 layer];
    r119 = [(id)r118 setShadowOpacity:v2];

label_0x0be9b0: ;
    r120 = [(id)r22 setHidden:0];
    if (!(arg1 & 1)) goto label_0x0be9f4;
    r121 = hook_or_fn_0x0bf31c(arg2, 0);
    goto label_0x0bea10;

label_0x0be9f4: ;
    r122 = hook_or_fn_0x0bf29c(arg2);

label_0x0bea10: ;
    r123 = hook_or_fn_0x13eb58(r122, 4);
    r124 = [UILabel class];
    r125 = DY_SDK_CALL(objc_opt_isKindOfClass, r6, r124);
    if (!(r125 & 1)) goto label_0x0bf148;
    r126 = [(id)r6 backgroundColor];
    r127 = [UIColor clearColor];
    if (r126 == r127) goto label_0x0bea88;
    r128 = [UIColor clearColor];
    r129 = [(id)r6 setBackgroundColor:r128];

label_0x0bea88: ;
    r130 = [UIColor clearColor];
    r131 = [(id)r130 CGColor];
    r132 = [(id)r6 layer];
    r133 = [(id)r132 setBackgroundColor:r131];
    r134 = [(id)r6 textColor];
    r135 = [(id)r134 isEqual:r123];
    if ((r135 & 1)) goto label_0x0beae4;
    r136 = [(id)r6 setTextColor:r123];
    if (!r6) goto label_0x0bec14;
    r137 = [TKKSConfig shared];
    r138 = [(id)r137 hasCustomFont];
    if (!r138) goto label_0x0beb20;
    r139 = [(id)r137 customFontPostScriptName];
    goto label_0x0beb24;

label_0x0beb20: ;
    r140 = [(id)r137 fontScaleForZone:4];
    r141 = DY_SDK_CALL(objc_getAssociatedObject, r6, 0x88bdf0, 4);
    if (!r141) goto label_0x0beb5c;

label_0x0beb50: ;
    goto label_0x0bebb0;

label_0x0beb5c: ;
    r142 = [(id)r6 font];
    if (!r142) goto label_0x0beb98;
    r143 = [(id)r6 font];
    r144 = DY_SDK_CALL(objc_setAssociatedObject, r6, 0x88bdf0, r143, 1);
    if (r143) goto label_0x0beb50;

label_0x0beb98: ;
    r145 = [(id)r6 font];
    r146 = hook_or_fn_0x13ec8c(r145, 0);
    if (!1) goto label_0x0bebd0;

label_0x0bebd0: ;
    if (!r146) goto label_0x0bebfc;
    r147 = [(id)r6 font];
    r148 = hook_or_fn_0x13ed68(r147, r146);
    if ((r148 & 1)) goto label_0x0bebfc;
    r149 = [(id)r6 setFont:r146];
    r150 = [(id)r6 attributedText];
    r151 = [(id)r150 length];
    if (!r151) goto label_0x0bee1c;
    r152 = [(id)r6 attributedText];
    r153 = [(id)r152 attribute:(*NSForegroundColorAttributeName) atIndex:0 effectiveRange:0];
    r154 = [(id)r6 attributedText];
    r155 = [(id)r154 attribute:(*NSFontAttributeName) atIndex:0 effectiveRange:0];
    r156 = [(id)r153 isEqual:r123];
    r157 = [(id)r6 font];
    if (!r157) goto label_0x0bed54;
    if (!r155) goto label_0x0bed5c;
    r158 = [(id)r155 fontName];
    r159 = [(id)r6 font];
    r160 = [(id)r159 fontName];
    r161 = [(id)r158 isEqualToString:r160];
    if (!r161) goto label_0x0bed6c;
    r162 = [(id)r155 pointSize];
    r163 = [(id)r6 font];
    r164 = [(id)r163 pointSize];
    goto label_0x0bed70;

label_0x0bed54: ;
    goto label_0x0bed80;
    goto label_0x0bed94;

label_0x0bed6c: ;

label_0x0bed80: ;
    if (!(v8 & 1)) goto label_0x0bee10;

label_0x0bed94: ;
    r165 = [(id)r6 attributedText];
    r166 = [(id)r165 mutableCopy];
    r167 = [(id)r166 length];
    if ((r156 & 1)) goto label_0x0bedd4;
    r168 = [(id)r166 addAttribute:(*NSForegroundColorAttributeName) value:r123 range:0];

label_0x0bedd4: ;
    if (!1) goto label_0x0bee00;
    r169 = [(id)r6 font];
    r170 = [(id)r166 addAttribute:(*NSFontAttributeName) value:r169 range:0];

label_0x0bee00: ;
    r171 = [(id)r6 setAttributedText:r166];

label_0x0bee1c: ;
    if (arg2 != 2) goto label_0x0bee44;
    r172 = [(id)r6 layer];
    r173 = [(id)r172 setShadowOpacity:v2];
    goto label_0x0bef68;

label_0x0bee44: ;
    r174 = [UIColor colorWithRed:v2 green:v3 blue:v4 alpha:v5];
    r175 = [(id)r174 CGColor];
    r176 = [(id)r6 layer];
    r177 = [(id)r176 setShadowColor:r175];
    r178 = [(id)r6 layer];
    if (arg2 != 1) goto label_0x0beef0;
    r179 = [(id)r178 setShadowOpacity:r175];
    goto label_0x0bef1c;

label_0x0beef0: ;
    r180 = [(id)r178 setShadowOpacity:v2];

label_0x0bef1c: ;
    r181 = [(id)r6 layer];
    r182 = [(id)r181 setShadowRadius:v2];
    r183 = [(id)r6 layer];
    r184 = [(id)r183 setShadowOffset:v2];
    r185 = [(id)r6 layer];
    r186 = [(id)r185 setMasksToBounds:0];

label_0x0bef68: ;
    r187 = [(id)r6 superview];
    if (!r187) goto label_0x0bf140;
    if (d8 <= 8) goto label_0x0bf144;
    if (d9 <= 8) goto label_0x0bf148;
    r188 = [(id)r6 setTextAlignment:1];
    r189 = [(id)r6 superview];
    r190 = [(id)v0 bounds];
    r191 = [(id)v0 convertRect:r189 toView:v3];
    r192 = [UIView class];
    r193 = DY_SDK_CALL(objc_opt_isKindOfClass, r7, r192, r189);
    if (!(r193 & 1)) goto label_0x0bf02c;
    r194 = [(id)r7 isHidden];
    if ((r194 & 1)) goto label_0x0bf02c;
    r195 = [(id)r7 alpha];
    if (d0 <= 0.02) goto label_0x0bf02c;
    r196 = [(id)r7 frame];
    r197 = DY_SDK_CALL(CGRectGetWidth, r196, r192, r189);
    if (d0 <= 1) goto label_0x0bf02c;
    r198 = [(id)r7 superview];
    if (r198 == r189) goto label_0x0bf1b4;
    r199 = DY_SDK_CALL(CGRectGetWidth, r198, r192, r189);
    r200 = DY_SDK_CALL(CGRectGetHeight, r199, r192, r189);
    r201 = [(id)r6 sizeThatFits:r189];
    r202 = DY_SDK_CALL(CGRectGetWidth, r201, r192, r189);
    r203 = DY_SDK_CALL(CGRectGetHeight, r202, r192, r189);
    if (d12 <= 4) goto label_0x0bf144;
    r204 = DY_SDK_CALL(CGRectGetMinX, r203, r192, r189);
    r205 = DY_SDK_CALL(CGRectGetWidth, r204, r192, r189);
    r206 = DY_SDK_CALL(CGRectGetMinY, r205, r192, r189);
    r207 = DY_SDK_CALL(CGRectGetHeight, r206, r192, r189);
    r208 = [(id)r6 frame];
    r209 = [(id)r6 frame];
    r210 = [(id)r6 frame];
    r211 = DY_SDK_CALL(CGRectEqualToRect, r210, r192, r189);
    if ((r211 & 1)) goto label_0x0bf10c;
    r212 = [(id)r6 setFrame:CGRectMake(((((4 - d12) * 0.5) - 2) * 0.5), 0.5, d2, d3)];
    r213 = [UIView class];
    r214 = DY_SDK_CALL(objc_opt_isKindOfClass, r5, r213, r189);
    if (!(r214 & 1)) goto label_0x0bf144;
    r215 = [(id)r5 isHidden];
    if ((r215 & 1)) goto label_0x0bf144;
    r216 = [(id)r5 superview];
    if (r216 == r189) goto label_0x0bf180;
    goto label_0x0bf144;

label_0x0bf140: ;
    if ((*stack_chk_guard) != v8) goto label_0x0bf298;
    return arg0;

label_0x0bf180: ;
    if (d10 <= 0.5) goto label_0x0bf144;
    r217 = [(id)r5 frame];
    r218 = DY_SDK_CALL(CGRectOffset, r217);
    r219 = [(id)r5 setFrame:CGRectMake(0.5, d1, d2, d3)];
    goto label_0x0bf144;
    r220 = [(id)r6 frame];
    r221 = [(id)r7 frame];
    r222 = DY_SDK_CALL(CGRectUnion, r221);
    r223 = DY_SDK_CALL(CGRectGetMidX, r222);
    r224 = DY_SDK_CALL(CGRectGetMidX, r223);
    r225 = DY_SDK_CALL(CGRectGetMidY, r224);
    r226 = DY_SDK_CALL(CGRectGetMidY, r225);
    if (((d8 - d10) - (d12 - 0.5)) <= 0.5) goto label_0x0bf144;
    r227 = [(id)r6 frame];
    r228 = DY_SDK_CALL(CGRectOffset, r227);
    r229 = [(id)r6 setFrame:CGRectMake(((d8 - d10) - (d12 - 0.5)), d1, 0.5, d3)];
    r230 = [(id)r7 frame];
    r231 = DY_SDK_CALL(CGRectOffset, r230);
    r232 = [(id)r7 setFrame:CGRectMake(((d8 - d10) - (d12 - 0.5)), d1, 0.5, d3)];
    r233 = [UIView class];
    r234 = DY_SDK_CALL(objc_opt_isKindOfClass, r5, r233);
    if (!(r234 & 1)) goto label_0x0bf144;
    r235 = [(id)r5 isHidden];
    if ((r235 & 1)) goto label_0x0bf144;
    r236 = [(id)r5 superview];
    if (r236 != r189) goto label_0x0bf290;
    r237 = [(id)r5 frame];
    r238 = DY_SDK_CALL(CGRectOffset, r237, r233);
    r239 = [(id)r5 setFrame:CGRectMake(((d8 - d10) - (d12 - 0.5)), d1, 0.5, d3)];

label_0x0bf290: ;
    goto label_0x0bf144;

label_0x0bf298: ;

label_0x0be22c: ;
label_0x0be310: ;
label_0x0be348: ;
label_0x0be4e8: ;
label_0x0be500: ;
label_0x0be50c: ;
label_0x0be524: ;
label_0x0be71c: ;
label_0x0be7a0: ;
label_0x0be9cc: ;
label_0x0beae4: ;
label_0x0beb24: ;
label_0x0bebb0: ;
label_0x0bebfc: ;
label_0x0bec14: ;
label_0x0bed5c: ;
label_0x0bed70: ;
label_0x0bee10: ;
label_0x0bf02c: ;
label_0x0bf10c: ;
label_0x0bf144: ;
label_0x0bf148: ;
label_0x0bf168: ;
label_0x0bf1b4: ;
    return (DYVal)DYVal();
}

// [0x0bf29c..0x0bf31c] // Refs: UIColor
DYVal hook_or_fn_0x0bf29c(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2;
    DYVal v0, v2, v3, v4, v5;
    if (arg0 == 1) goto label_0x0bf2f0;
    if (arg0 != 2) goto label_0x0bf2fc;
    r1 = [UIColor colorWithRed:arg2 green:arg3 blue:v4 alpha:v5];
    goto label_0x0bf314;

label_0x0bf2f0: ;
    goto label_0x0bf304;

label_0x0bf2fc: ;

label_0x0bf304: ;
    r2 = [(id)v0 colorWithWhite:v2 alpha:v3];

label_0x0bf314: ;
    return v0;
}

// [0x0bf31c..0x0bf37c] // Refs: UIColor
DYVal hook_or_fn_0x0bf31c(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2;
    DYVal v0, v4, v5;
    if (arg0 != 2) goto label_0x0bf368;
    r1 = [UIColor colorWithRed:arg2 green:arg3 blue:v4 alpha:v5];
    goto label_0x0bf374;

label_0x0bf368: ;
    r2 = [(id)v0 whiteColor];

label_0x0bf374: ;
    return v0;
}

// [0x0bf37c..0x0c0984] // Refs: NSIndexPath, NSMutableArray, NSNumber, TKKSGlassCardView
DYVal hook_or_fn_0x0bf37c(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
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
    DYVal r273, r274, r275, r276, r277, r278, r279, r280, r281;
    DYVal local_0x130, local_0x170, local_0x1b0, local_0x1f0, local_0x230, local_0x270, local_0x2b0, local_0x2f0, local_0x330, local_0x370, local_0x3f0, local_0x470;
    DYVal local_0x4f0, local_0x570, local_0x5f0, local_0x670, local_0x6f0, local_0x770, local_0x7f0, local_0x870, local_0xb0, local_0xf0;
    DYVal stack_chk_guard, v0, v2, v3, v30, v4, v5, v8;
    double d0 = 0.0, d1 = 0.0, d12 = 0.0, d14 = 0.0, d15 = 0.0, d2 = 0.0, d3 = 0.0, d8 = 0.0, d9 = 0.0;
    r1 = [arg0[0x20] clearSystemBackgroundAndDecorationsOnRow:arg0[0x28]];
    r2 = [arg0[0x28] layer];
    r3 = [(id)r2 setBorderWidth:0.0];
    r4 = [arg0[0x28] contentView];
    r5 = [(id)r4 layer];
    r6 = [(id)r5 setBorderWidth:0.0];
    r7 = [arg0[0x28] contentView];
    r8 = [(id)r7 layer];
    r9 = [(id)r8 setCornerRadius:0.0];
    r10 = [arg0[0x28] contentView];
    r11 = [(id)r10 setClipsToBounds:0];
    r12 = [arg0[0x28] superview];
    if (!r12) goto label_0x0bf5a0;
    r13 = [arg0[0x28] frame];
    r14 = DY_SDK_CALL(CGRectIsEmpty, r13, v30, 0, arg3);
    if ((r14 & 1)) goto label_0x0bf5a0;
    r15 = [(id)r12 subviews];
    r16 = [(id)r15 countByEnumeratingWithState:&local_0x330 objects:&local_0x870 count:16];
    if (!r16) goto label_0x0bf598;

label_0x0bf4a0: ;

label_0x0bf4a4: ;
    if ((*v8) == (*(*stack_chk_guard))) goto label_0x0bf4b4;
    r17 = DY_SDK_CALL(objc_enumerationMutation, r15);

label_0x0bf4b4: ;
    if (v8[0] == arg0[0x28]) goto label_0x0bf57c;
    r18 = [v8[0] class];
    r19 = DY_SDK_CALL(NSStringFromClass, r18);
    r20 = [(id)r19 containsString:@"AWEBaseListSectionBackgroundView"];
    if ((r20 & 1)) goto label_0x0bf4f4;
    r21 = [(id)r19 containsString:@"_UISystemBackgroundView"];
    if (!r21) goto label_0x0bf578;
    r22 = [v8[0] frame];
    r23 = [arg0[0x28] frame];
    r24 = DY_SDK_CALL(CGRectIntersectsRect, r23, @"_UISystemBackgroundView");
    if (!r24) goto label_0x0bf578;
    r25 = DY_SDK_CALL(objc_setAssociatedObject, v8[0], g_data_0x88b2b0, kCFBooleanTrue, 1);
    r26 = [UIColor clearColor];
    r27 = [v8[0] setBackgroundColor:r26];
    r28 = [UIColor clearColor];
    r29 = [(id)r28 CGColor];
    r30 = [v8[0] layer];
    r31 = [(id)r30 setBackgroundColor:r29];
    r32 = [v8[0] setHidden:1];
    if ((0 + 1) < r16) goto label_0x0bf4a4;
    r33 = [(id)r15 countByEnumeratingWithState:&local_0x330 objects:&local_0x870 count:16];
    if (r33) goto label_0x0bf4a0;
    r34 = [arg0[0x28] contentView];
    r35 = [(id)r34 subviews];
    r36 = [(id)r35 countByEnumeratingWithState:&local_0x2f0 objects:&local_0x7f0 count:16];
    if (!r36) goto label_0x0bf628;

label_0x0bf5e4: ;

label_0x0bf5e8: ;
    if ((*v8) == g_data_0x88b000) goto label_0x0bf5f8;
    r37 = DY_SDK_CALL(objc_enumerationMutation, r35);

label_0x0bf5f8: ;
    r38 = [arg0[0x20] clearPrivateCellInnerBackgrounds:v8[0] depth:10];
    if ((0 + 1) < r36) goto label_0x0bf5e8;
    r39 = [(id)r35 countByEnumeratingWithState:&local_0x2f0 objects:&local_0x7f0 count:16];
    if (r39) goto label_0x0bf5e4;
    r40 = [arg0[0x28] contentView];
    r41 = [(id)r40 bounds];
    r42 = DY_SDK_CALL(CGRectGetWidth, r41, &local_0x2f0, &local_0x7f0);
    if (d9 <= 40) goto label_0x0bf664;
    r43 = [arg0[0x28] bounds];
    r44 = DY_SDK_CALL(CGRectGetWidth, r43, &local_0x2f0, &local_0x7f0);

label_0x0bf664: ;
    r45 = [arg0[0x28] contentView];
    r46 = [(id)r45 bounds];
    r47 = DY_SDK_CALL(CGRectGetHeight, r46);
    if (d15 <= 20) goto label_0x0bf6a0;
    r48 = [arg0[0x28] bounds];
    r49 = DY_SDK_CALL(CGRectGetHeight, r48);

label_0x0bf6a0: ;
    if (arg0[0x38] != 1) goto label_0x0bf7dc;
    r50 = DY_SDK_CALL(objc_getAssociatedObject, arg0[0x28], g_data_0x88b2c0);
    if (r50) goto label_0x0bf788;
    r51 = [[TKKSGlassCardView alloc] initWithCornerRadius:v2 tintAlpha:v3];
    r52 = [(id)r51 setUserInteractionEnabled:0];
    r53 = [(id)r51 setInteractiveGlass:0];
    r54 = DY_SDK_CALL(objc_setAssociatedObject, arg0[0x28], g_data_0x88b2c0, r51, 1);

label_0x0bf788: ;
    r55 = [(id)r51 superview];
    r56 = [arg0[0x28] contentView];
    r57 = [arg0[0x28] contentView];
    if (r55 == r56) goto label_0x0bf7e4;
    r58 = [(id)r57 insertSubview:r51 atIndex:0];
    goto label_0x0bf82c;

label_0x0bf7dc: ;
    goto label_0x0bf930;

label_0x0bf7e4: ;
    r59 = [(id)v0 subviews];
    r60 = [(id)r59 firstObject];
    if (r60 == 0) goto label_0x0bf830;
    r61 = [arg0[0x28] contentView];
    r62 = [(id)r61 sendSubviewToBack:0];
    r63 = [0 frame];
    r64 = DY_SDK_CALL(CGRectEqualToRect, r63, 0);
    if ((r64 & 1)) goto label_0x0bf854;
    r65 = [0 setFrame:CGRectMake(d0, d1, d2, d3)];

label_0x0bf854: ;
    r66 = [0 cornerRadius];
    if (d0 <= 0.2) goto label_0x0bf880;
    r67 = [0 setCornerRadius:d0];
    r68 = [0 setReadabilityFillColor:0];
    r69 = [0 setReadabilityBorderColor:0];
    if (arg0[0x30] != 2) goto label_0x0bf8d4;
    r70 = [UIColor colorWithRed:0 green:v3 blue:v4 alpha:v5];
    goto label_0x0bf8d8;

label_0x0bf8d4: ;
    r71 = [0 setGlassTintColor:0];
    if (arg0[0x30] != 2) goto label_0x0bf8ec;

label_0x0bf8ec: ;
    r72 = [0 setTintAlpha:v2];
    r73 = [0 setOverrideUserInterfaceStyle:((arg0[0x39] != 0) ? 1 : (1 + 1))];
    r74 = [0 refreshGlassAppearance];

label_0x0bf930: ;
    r75 = [TKKSRuntime safeObjectFrom:arg0[0x28] selectors:@[@"indicatorView"]];
    r76 = [UIView class];
    r77 = DY_SDK_CALL(objc_opt_isKindOfClass, r75, r76, arg0[0x28], @[@"indicatorView"]);
    if (!(r77 & 1)) goto label_0x0bf980;
    r78 = [UIColor clearColor];
    r79 = [(id)r75 setBackgroundColor:r78];
    r80 = [(id)r75 setHidden:1];

label_0x0bf980: ;
    if (!(arg0[0x38] & 1)) goto label_0x0bf994;
    if ((1 & 1)) goto label_0x0c0060;
    goto label_0x0c08f8;
    r81 = [arg0[0x28] contentView];
    r82 = [(id)r81 subviews];
    r83 = [(id)r82 countByEnumeratingWithState:&local_0x2b0 objects:&local_0x770 count:16];
    if (!r83) goto label_0x0bfad8;

label_0x0bf9dc: ;

label_0x0bf9e0: ;
    if ((*v8) == (*1)) goto label_0x0bf9f0;
    r84 = DY_SDK_CALL(objc_enumerationMutation, r82);

label_0x0bf9f0: ;
    r85 = [UICollectionView class];
    r86 = DY_SDK_CALL(objc_opt_isKindOfClass, v8[0], r85);
    if ((r86 & 1)) goto label_0x0bfac0;
    r87 = [v8[0] subviews];
    r88 = [(id)r87 countByEnumeratingWithState:&local_0x270 objects:&local_0x6f0 count:16];
    if (!r88) goto label_0x0bfa7c;

label_0x0bfa38: ;

label_0x0bfa3c: ;
    if ((*v8) == @selector(iconOnlyMode)) goto label_0x0bfa4c;
    r89 = DY_SDK_CALL(objc_enumerationMutation, r87);

label_0x0bfa4c: ;
    r90 = [UICollectionView class];
    r91 = DY_SDK_CALL(objc_opt_isKindOfClass, v8[0], r90);
    if ((r91 & 1)) goto label_0x0bfa84;
    if ((0 + 1) < r88) goto label_0x0bfa3c;
    r92 = [(id)r87 countByEnumeratingWithState:&local_0x270 objects:&local_0x6f0 count:16];
    if (r92) goto label_0x0bfa38;
    goto label_0x0bfa90;
    if (v8[0]) goto label_0x0bfae0;
    if ((0 + 1) < r83) goto label_0x0bf9e0;
    r93 = [(id)r82 countByEnumeratingWithState:&local_0x2b0 objects:&local_0x770 count:16];
    if (r93) goto label_0x0bf9dc;
    goto label_0x0c0054;
    if (r87) goto label_0x0bfae8;
    goto label_0x0c0058;

label_0x0bfad8: ;
    goto label_0x0c0054;
    r94 = [NSMutableArray array];
    r95 = [(id)r82 subviews];
    r96 = [(id)r95 countByEnumeratingWithState:&local_0x230 objects:&local_0x670 count:16];
    if (!r96) goto label_0x0bfb7c;

label_0x0bfb34: ;

label_0x0bfb38: ;
    if ((*v8) == @selector(iconOnlyMode)) goto label_0x0bfb48;
    r97 = DY_SDK_CALL(objc_enumerationMutation, r95);

label_0x0bfb48: ;
    r98 = [UICollectionViewCell class];
    r99 = DY_SDK_CALL(objc_opt_isKindOfClass, v8[0], r98);
    if (!(r99 & 1)) goto label_0x0bfb64;
    r100 = [(id)r94 addObject:v8[0]];
    if ((0 + 1) < r96) goto label_0x0bfb38;
    r101 = [(id)r95 countByEnumeratingWithState:&local_0x230 objects:&local_0x670 count:16];
    if (r101) goto label_0x0bfb34;
    r102 = [NSMutableArray array];
    r103 = [(id)r94 countByEnumeratingWithState:&local_0x1f0 objects:&local_0x5f0 count:16];
    if (!r103) goto label_0x0bfe70;

label_0x0bfbd4: ;

label_0x0bfbd8: ;
    if ((*v8) == @selector(iconOnlyMode)) goto label_0x0bfbe8;
    r104 = DY_SDK_CALL(objc_enumerationMutation, r94);

label_0x0bfbe8: ;
    r105 = [NSMutableArray arrayWithObject:v8[0]];
    r106 = [(id)r105 count];
    if (0 >= r106) goto label_0x0bfde4;
    r107 = [(id)r105 objectAtIndexedSubscript:0];
    r108 = [(id)r107 class];
    r109 = DY_SDK_CALL(NSStringFromClass, r108, 0);
    r110 = [(id)r109 containsString:@"PrivateEntranceStackView"];
    if (!(r110 & 1)) goto label_0x0bfc5c;
    goto label_0x0bfd3c;
    r111 = [UILabel class];
    r112 = DY_SDK_CALL(objc_opt_isKindOfClass, r107, r111, @"PrivateEntranceStackView");
    if (!(r112 & 1)) goto label_0x0bfc98;
    r113 = [(id)r107 text];
    r114 = [(id)r113 length];
    if (!r114) goto label_0x0bfcd8;
    r115 = [(id)r107 text];
    goto label_0x0bfcd0;
    r116 = [UIButton class];
    r117 = DY_SDK_CALL(objc_opt_isKindOfClass, r107, r116, @"PrivateEntranceStackView");
    if (!(r117 & 1)) goto label_0x0bfd3c;
    r118 = [(id)r107 currentTitle];
    r119 = [(id)r118 length];
    if (!r119) goto label_0x0bfcec;
    r120 = [(id)r107 currentTitle];

label_0x0bfcd0: ;
    goto label_0x0bfd10;

label_0x0bfcd8: ;
    r121 = [(id)r107 attributedText];
    goto label_0x0bfcfc;

label_0x0bfcec: ;
    r122 = [(id)r107 currentAttributedTitle];

label_0x0bfcfc: ;
    r123 = [(id)v0 string];
    r124 = [(id)r123 containsString:@"私密作品"];
    r125 = [(id)r123 containsString:@"合集管理"];
    if ((r125 & 1)) goto label_0x0bfd2c;
    r126 = [(id)r123 containsString:@"创建合集"];
    if (!r126) goto label_0x0bfd34;

label_0x0bfd2c: ;
    r127 = [(id)r105 count];
    if (r127 hi 47) goto label_0x0bfdd8;
    r128 = [(id)r107 subviews];
    r129 = [(id)r128 countByEnumeratingWithState:&local_0x1b0 objects:&local_0x570 count:16];
    if (!r129) goto label_0x0bfdc4;

label_0x0bfd88: ;

label_0x0bfd8c: ;
    if ((*v8) == (*1)) goto label_0x0bfd9c;
    r130 = DY_SDK_CALL(objc_enumerationMutation, r128);

label_0x0bfd9c: ;
    r131 = [(id)r105 addObject:v8[0]];
    if ((0 + 1) < r129) goto label_0x0bfd8c;
    r132 = [(id)r128 countByEnumeratingWithState:&local_0x1b0 objects:&local_0x570 count:16];
    if (r132) goto label_0x0bfd88;

label_0x0bfdd8: ;
    goto label_0x0bfc14;

label_0x0bfde4: ;
    if (!(1 & 1)) goto label_0x0bfe14;
    r133 = [(0 + 1) isHidden];
    if ((r133 & 1)) goto label_0x0bfe48;
    r134 = [(0 + 1) alpha];
    if (d0 > d8) goto label_0x0bfe40;
    goto label_0x0bfe48;

label_0x0bfe14: ;
    r135 = hook_or_fn_0x0bd2a4((0 + 1), arg0[0x3a]);
    if (!(arg0[0x3a] & 1)) goto label_0x0bfe40;
    goto label_0x0bfe48;

label_0x0bfe40: ;
    r136 = [(id)r102 addObject:(0 + 1)];
    if (((*1) + 1) < r103) goto label_0x0bfbd8;
    r137 = [(id)r94 countByEnumeratingWithState:&local_0x1f0 objects:&local_0x5f0 count:16];
    if (r137) goto label_0x0bfbd4;
    goto label_0x0bfe78;

label_0x0bfe70: ;
    if (arg0[0x3a] != 1) goto label_0x0bff74;
    if (!(0 & 1)) goto label_0x0bff74;
    r138 = [(id)r102 count];
    if (r138 != 1) goto label_0x0bff74;
    r139 = [(id)r102 firstObject];
    r140 = [(id)r82 bounds];
    r141 = DY_SDK_CALL(CGRectGetWidth, r140);
    r142 = [(id)r139 frame];
    r143 = [(id)r139 frame];
    if (d8 <= (d2 + 20)) goto label_0x0bff5c;
    r144 = DY_SDK_CALL(objc_getAssociatedObject, r139, g_data_0x88b2c8);
    if (r144) goto label_0x0bff48;
    r145 = [(id)r139 frame];
    r146 = [NSNumber numberWithDouble:(d2 + 20)];
    r147 = DY_SDK_CALL(objc_setAssociatedObject, r139, g_data_0x88b2c8, r146, 1);
    r148 = [(id)r139 frame];
    r149 = [(id)r139 setFrame:CGRectMake((d2 + 20), -2, d2, d3)];
    r150 = [(id)r139 setNeedsLayout];
    r151 = [(id)r139 layoutIfNeeded];
    r152 = [(id)r82 isScrollEnabled];
    if (!r152) goto label_0x0c0040;
    r153 = [(id)r82 setScrollEnabled:0];
    goto label_0x0c0040;

label_0x0bff74: ;
    r154 = [(id)r82 isScrollEnabled];
    if ((r154 & 1)) goto label_0x0bff8c;
    r155 = [(id)r82 setScrollEnabled:1];

label_0x0bff8c: ;
    if ((arg0[0x3a] & 1)) goto label_0x0c0044;
    r156 = [(id)r94 countByEnumeratingWithState:&local_0x170 objects:&local_0x4f0 count:16];
    if (!r156) goto label_0x0c0040;

label_0x0bffb8: ;

label_0x0bffbc: ;
    if ((*v8) == (*arg0[0x3a])) goto label_0x0bffcc;
    r157 = DY_SDK_CALL(objc_enumerationMutation, r94);

label_0x0bffcc: ;
    r158 = DY_SDK_CALL(objc_getAssociatedObject, v8[0], r82[0x2c8]);
    if (!r158) goto label_0x0c0018;
    r159 = [v8[0] frame];
    r160 = [(id)r158 doubleValue];
    r161 = [v8[0] setFrame:CGRectMake(d0, d1, d2, d3)];
    r162 = DY_SDK_CALL(objc_setAssociatedObject, v8[0], r82[0x2c8], 0, 1);
    if ((0 + 1) < r156) goto label_0x0bffbc;
    r163 = [(id)r94 countByEnumeratingWithState:&local_0x170 objects:&local_0x4f0 count:16];
    if (r163) goto label_0x0bffb8;

label_0x0c0054: ;

label_0x0c0058: ;
    if (!(arg0[0x38] & 1)) goto label_0x0c08f8;
    if (d14 <= 60) goto label_0x0c08f8;
    r164 = [TKKSRuntime safeObjectFrom:arg0[0x28] selectors:@[@"collectionView"]];
    r165 = [UICollectionView class];
    r166 = DY_SDK_CALL(objc_opt_isKindOfClass, r164, r165, arg0[0x28], @[@"collectionView"]);
    if ((r166 & 1)) goto label_0x0c013c;
    r167 = [arg0[0x28] contentView];
    r168 = [(id)r167 subviews];
    r169 = [(id)r168 countByEnumeratingWithState:&local_0x130 objects:&local_0x470 count:16];
    if (!r169) goto label_0x0c0134;

label_0x0c00dc: ;

label_0x0c00e0: ;
    if ((*v8) == @selector(iconOnlyMode)) goto label_0x0c00f0;
    r170 = DY_SDK_CALL(objc_enumerationMutation, r168);

label_0x0c00f0: ;
    r171 = [UICollectionView class];
    r172 = DY_SDK_CALL(objc_opt_isKindOfClass, v8[0], r171);
    if ((r172 & 1)) goto label_0x0c0128;
    if ((0 + 1) < r169) goto label_0x0c00e0;
    r173 = [(id)r168 countByEnumeratingWithState:&local_0x130 objects:&local_0x470 count:16];
    if (r173) goto label_0x0c00dc;
    goto label_0x0c012c;

label_0x0c012c: ;
    goto label_0x0c0138;

label_0x0c0134: ;

label_0x0c013c: ;
    if (!0) goto label_0x0c08f4;
    r174 = [0 superview];
    if (!r174) goto label_0x0c08f4;
    r175 = [arg0[0x28] contentView];
    r176 = [0 superview];
    r177 = [(id)r175 convertRect:r176 toView:v3];
    r178 = DY_SDK_CALL(CGRectGetMaxX, r175, r176);
    r179 = DY_SDK_CALL(CGRectGetMaxX, r178, r176);
    r180 = DY_SDK_CALL(CGRectGetMinY, r179, r176);
    r181 = DY_SDK_CALL(CGRectGetHeight, r180, r176);
    r182 = [NSMutableArray array];
    r183 = [0 superview];
    if (!r183) goto label_0x0c0228;
    r184 = [0 superview];
    r185 = [(id)r182 addObject:r184];

label_0x0c0228: ;
    r186 = [0 superview];
    if (arg0[0x28] == r186) goto label_0x0c0258;
    r187 = [(id)r182 addObject:arg0[0x28]];

label_0x0c0258: ;
    r188 = [arg0[0x28] superview];
    if (!r188) goto label_0x0c028c;
    r189 = [arg0[0x28] superview];
    r190 = [(id)r182 addObject:r189];

label_0x0c028c: ;
    r191 = [arg0[0x28] superview];
    r192 = [(id)r191 superview];
    if (!r192) goto label_0x0c02e8;
    r193 = [arg0[0x28] superview];
    r194 = [(id)r193 superview];
    r195 = [(id)r182 addObject:r194];

label_0x0c02e8: ;
    r196 = [(id)r182 countByEnumeratingWithState:&local_0xf0 objects:&local_0x3f0 count:16];
    if (!r196) goto label_0x0c05f0;

label_0x0c0350: ;

label_0x0c0354: ;
    if ((*v8) == (*0xc054000000000000)) goto label_0x0c0364;
    r197 = DY_SDK_CALL(objc_enumerationMutation, r182);

label_0x0c0364: ;
    r198 = [v8[0] subviews];
    r199 = [(id)r198 countByEnumeratingWithState:&local_0xb0 objects:&local_0x370 count:16];
    if (!r199) goto label_0x0c05c4;

label_0x0c03a4: ;
    if ((*v8) == (*v8)) goto label_0x0c03b4;
    r200 = DY_SDK_CALL(objc_enumerationMutation, r198);

label_0x0c03b4: ;
    if (v8[0] == 0) goto label_0x0c0408;
    if (v8[0] == arg0[0x28]) goto label_0x0c0408;
    r201 = [arg0[0x28] contentView];
    if (v8[0] == r201) goto label_0x0c0404;
    r202 = [v8[0] isHidden];
    if ((r202 & 1)) goto label_0x0c0404;
    r203 = [v8[0] alpha];
    if (d0 <= d15) goto label_0x0c0414;
    if ((0 + 1) < r199) goto label_0x0c03a8;
    goto label_0x0c05b0;
    r204 = [UICollectionViewCell class];
    r205 = DY_SDK_CALL(objc_opt_isKindOfClass, v8[0], r204);
    if ((r205 & 1)) goto label_0x0c0430;
    r206 = [UIScrollView class];
    r207 = DY_SDK_CALL(objc_opt_isKindOfClass, v8[0], r206);
    if (!(r207 & 1)) goto label_0x0c0438;

label_0x0c0430: ;
    goto label_0x0c0408;
    r208 = [TKKSGlassCardView class];
    r209 = DY_SDK_CALL(objc_opt_isKindOfClass, v8[0], r208);
    if ((r209 & 1)) goto label_0x0c0408;
    r210 = [v8[0] frame];
    r211 = [0 superview];
    r212 = [v8[0] convertRect:r211 toView:v3];
    r213 = DY_SDK_CALL(CGRectGetWidth, r211, r208, r211);
    r214 = DY_SDK_CALL(CGRectGetHeight, r213, r208, r211);
    if (d8 hi 12) goto label_0x0c0408;
    r215 = DY_SDK_CALL(CGRectGetMinX, r214, r208, r211);
    if (d0 <= 60) goto label_0x0c0408;
    r216 = DY_SDK_CALL(CGRectIntersectsRect, r215, r208, r211);
    if (!r216) goto label_0x0c0408;
    r217 = [0 superview];
    if (v8[0] == r217) goto label_0x0c0510;
    if (v8[0] == arg0[0x28]) goto label_0x0c0514;
    goto label_0x0c0594;

label_0x0c0510: ;
    r218 = [v8[0] frame];
    r219 = DY_SDK_CALL(CGRectGetMaxX, r218);
    r220 = DY_SDK_CALL(CGRectGetMaxX, r219);
    if (d0 <= ((d0 + -10) + 0.5)) goto label_0x0c0594;
    r221 = DY_SDK_CALL(CGRectGetMaxX, r220);
    r222 = [v8[0] setFrame:CGRectMake((d8 - (d0 - (d0 + -10))), ((d0 + -10) + 0.5), d2, d3)];
    r223 = [v8[0] frame];
    r224 = [0 superview];
    r225 = [v8[0] convertRect:r224 toView:v3];
    r226 = DY_SDK_CALL(CGRectGetMinX, r224, r224);
    goto label_0x0c0408;

label_0x0c05b0: ;
    r227 = [(id)r198 countByEnumeratingWithState:&local_0xb0 objects:&local_0x370 count:16];
    if (r227) goto label_0x0c03a4;
    if ((0 + 1) < v8) goto label_0x0c0354;
    r228 = [(id)r227 countByEnumeratingWithState:&local_0xf0 objects:&local_0x3f0 count:16];
    if (r228) goto label_0x0c0350;
    r229 = [0 frame];
    r230 = [0 frame];
    r231 = DY_SDK_CALL(CGRectGetHeight, r230, &local_0xf0, &local_0x3f0);
    if ((d0 - d12) <= 4) goto label_0x0c0630;
    r232 = [0 frame];
    r233 = DY_SDK_CALL(CGRectGetHeight, r232, &local_0xf0, &local_0x3f0);
    r234 = [0 frame];
    r235 = DY_SDK_CALL(CGRectEqualToRect, r234, &local_0xf0, &local_0x3f0);
    if ((r235 & 1)) goto label_0x0c0654;
    r236 = [0 setFrame:CGRectMake((d0 - d12), 4, d2, d3)];

label_0x0c0654: ;
    r237 = [0 layer];
    r238 = [(id)r237 cornerRadius];
    if (d8 <= 0.2) goto label_0x0c06bc;
    r239 = [0 layer];
    r240 = [(id)r239 setCornerRadius:0.2];
    r241 = [0 layer];
    r242 = [(id)r241 setCornerCurve:(*kCACornerCurveContinuous)];
    r243 = [0 clipsToBounds];
    if ((r243 & 1)) goto label_0x0c06c8;
    r244 = [0 setClipsToBounds:1];

label_0x0c06c8: ;
    r245 = [0 numberOfSections];
    if (r245 < 1) goto label_0x0c08f0;
    r246 = [0 numberOfItemsInSection:0];
    if (r246 < 1) goto label_0x0c08f0;
    r247 = [0 numberOfItemsInSection:0];
    r248 = [0 collectionViewLayout];
    r249 = [NSIndexPath indexPathForItem:0 inSection:0];
    r250 = [(id)r248 layoutAttributesForItemAtIndexPath:r249];
    if (!r250) goto label_0x0c08e8;
    r251 = [(id)r250 frame];
    r252 = DY_SDK_CALL(CGRectGetWidth, r251, r249, 0);
    if (d0 <= 4) goto label_0x0c08e8;
    r253 = [(id)r250 frame];
    r254 = DY_SDK_CALL(CGRectGetMinX, r253, r249, 0);
    r255 = [0 collectionViewLayout];
    r256 = [NSIndexPath indexPathForItem:(r247 - 1) inSection:0];
    r257 = [(id)r255 layoutAttributesForItemAtIndexPath:r256];
    if (!r257) goto label_0x0c07dc;
    r258 = [0 contentSize];
    r259 = [(id)r257 frame];
    r260 = DY_SDK_CALL(CGRectGetMaxX, r259, r256, 0);
    if (d9 <= (d0 + -0.5)) goto label_0x0c07e0;
    r261 = [0 contentSize];
    r262 = [(id)r257 frame];
    r263 = DY_SDK_CALL(CGRectGetMaxX, r262, r256, 0);
    goto label_0x0c07e0;

label_0x0c07dc: ;

label_0x0c07e0: ;
    r264 = [0 contentInset];
    if (3.5 <= 0.5) goto label_0x0c0838;
    r265 = [0 setContentInset:v2];

label_0x0c0838: ;
    r266 = DY_SDK_CALL(objc_getAssociatedObject, 0, g_data_0x88b2d0);
    if (!r266) goto label_0x0c0880;
    r267 = [(id)r266 doubleValue];
    if (d0 > 0.5) goto label_0x0c0880;
    r268 = [0 contentOffset];
    if (d0 <= (-0.5 - d8)) goto label_0x0c08e0;

label_0x0c0880: ;
    r269 = [0 isTracking];
    if ((r269 & 1)) goto label_0x0c08e0;
    r270 = [0 isDragging];
    if ((r270 & 1)) goto label_0x0c08e0;
    r271 = [0 isDecelerating];
    if ((r271 & 1)) goto label_0x0c08e0;
    r272 = [NSNumber numberWithDouble:d0];
    r273 = DY_SDK_CALL(objc_setAssociatedObject, 0, g_data_0x88b2d0, r272, 1);
    r274 = [0 contentOffset];
    r275 = [0 setContentOffset:r272];

label_0x0c08f8: ;
    r276 = [arg0[0x28] contentView];
    r277 = hook_or_fn_0x0bc660(r276, arg0[0x39], 8);
    if ((arg0[0x38] & 1)) goto label_0x0c0960;
    r278 = [arg0[0x28] contentView];
    r279 = hook_or_fn_0x0bd7bc(r278, arg0[0x30], 8);
    r280 = [arg0[0x28] contentView];
    r281 = hook_or_fn_0x13ee10(r280, 4, 8);
    if ((*stack_chk_guard) != arg0[0x38]) goto label_0x0c0980;
    return r12;

label_0x0c0980: ;

label_0x0bf4f4: ;
label_0x0bf578: ;
label_0x0bf57c: ;
label_0x0bf598: ;
label_0x0bf5a0: ;
label_0x0bf628: ;
label_0x0bf82c: ;
label_0x0bf830: ;
label_0x0bf880: ;
label_0x0bf8d8: ;
label_0x0bf994: ;
label_0x0bfa7c: ;
label_0x0bfa84: ;
label_0x0bfa90: ;
label_0x0bfac0: ;
label_0x0bfae0: ;
label_0x0bfae8: ;
label_0x0bfb64: ;
label_0x0bfb7c: ;
label_0x0bfc14: ;
label_0x0bfc5c: ;
label_0x0bfc98: ;
label_0x0bfd10: ;
label_0x0bfd34: ;
label_0x0bfd3c: ;
label_0x0bfdc4: ;
label_0x0bfe48: ;
label_0x0bfe78: ;
label_0x0bff48: ;
label_0x0bff5c: ;
label_0x0c0018: ;
label_0x0c0040: ;
label_0x0c0044: ;
label_0x0c0060: ;
label_0x0c0128: ;
label_0x0c0138: ;
label_0x0c03a8: ;
label_0x0c0404: ;
label_0x0c0408: ;
label_0x0c0414: ;
label_0x0c0438: ;
label_0x0c0514: ;
label_0x0c0594: ;
label_0x0c05c4: ;
label_0x0c05f0: ;
label_0x0c0630: ;
label_0x0c06bc: ;
label_0x0c08e0: ;
label_0x0c08e8: ;
label_0x0c08f0: ;
label_0x0c08f4: ;
label_0x0c0960: ;
    return (DYVal)DYVal();
}

// [0x0c0984..0x0c0a1c] // Refs: TKKSConfig, TKKSProfileCoordinator
DYVal hook_or_fn_0x0c0984(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6, r7;
    if (!arg0[0x20][0x8][0x18]) goto label_0x0c09a8;
    return (arg0[0x20][0x8][0x18])(arg1, @selector(layoutSubviews), arg2, arg3);
    r1 = [TKKSProfileCoordinator shared];
    r2 = [TKKSConfig shared];
    r3 = [(id)r2 profileGlassEnabled];
    if (!r3) goto label_0x0c0a08;
    r4 = [(id)r1 isViewInMyProfileHome:arg1];
    if (!r4) goto label_0x0c0a0c;
    r5 = [TKKSConfig shared];
    r6 = [(id)r5 profilePurifyEnabled];
    r7 = [(id)r1 polishPostWorkCell:arg1 forcePrivatePill:1 purify:r6];
    return arg1;

label_0x0c09a8: ;
label_0x0c0a08: ;
label_0x0c0a0c: ;
    return (DYVal)DYVal();
}

// [0x0c0a1c..0x0c0b18] // Refs: UIColor
DYVal hook_or_fn_0x0c0a1c(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8;
    if (!arg0) goto label_0x0c0a80;
    r1 = hook_or_fn_0x038560(arg0, 15, 0, 0);
    if (!r1) goto label_0x0c0a60;
    r2 = [(id)arg0 image];
    if (!r2) goto label_0x0c0a60;
    goto label_0x0c0b08;

label_0x0c0a60: ;
    r3 = [(id)arg0 customView];
    if (!r3) goto label_0x0c0a88;
    goto label_0x0c0b04;

label_0x0c0a80: ;
    goto label_0x0c0b08;

label_0x0c0a88: ;
    r4 = [(id)arg0 visualEffect];
    if (!r4) goto label_0x0c0aa8;
    goto label_0x0c0b00;

label_0x0c0aa8: ;
    r5 = [(id)arg0 backgroundColorTransformer];
    if (!r5) goto label_0x0c0ac8;
    goto label_0x0c0afc;

label_0x0c0ac8: ;
    r6 = [(id)arg0 backgroundColor];
    r7 = [UIColor clearColor];
    r8 = [(id)r6 isEqual:r7];
    return 1;

label_0x0c0afc: ;
label_0x0c0b00: ;
label_0x0c0b04: ;
label_0x0c0b08: ;
    return (DYVal)DYVal();
}

// [0x0c0b18..0x0c0b3c]
DYVal hook_or_fn_0x0c0b18(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1;
    r1 = [(id)*(arg0 + 0x20) applyProfileBackdropContrast];
    return *(arg0 + 0x20);
}

// [0x0c0b3c..0x0c0bbc] // Refs: TKKSConfig
DYVal hook_or_fn_0x0c0b3c(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6;
    r1 = [(id)*(arg0 + 0x20) userHomeVC];
    if (!r1) goto label_0x0c0bb0;
    r2 = [(id)r1 isViewLoaded];
    if (!r2) goto label_0x0c0bb0;
    r3 = [(id)r1 view];
    r4 = [TKKSConfig shared];
    r5 = [(id)r4 profileGlassEnabled];
    r6 = [(id)*(arg0 + 0x20) syncExternalThemeBackgroundInHomeView:r3 enabled:r5];

label_0x0c0bb0: ;
    return r1;
}

// [0x0c0bbc..0x0c0e2c] // Refs: UIApplication, UIWindowScene
DYVal hook_or_fn_0x0c0bbc(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12, r13, r14, r15, r16;
    DYVal r17, r18, r19, r20, r21, r22, r23, r24, r25, r26, r27;
    DYVal local_0x10, local_0x50, local_0x90;
    DYVal stack_chk_guard, v29, v30, v8;
    double d0 = 0.0, d10 = 0.0, d8 = 0.0, d9 = 0.0;
    r1 = [(id)arg0 window];
    if (!r1) goto label_0x0c0c2c;
    r2 = [(id)arg0 window];
    r3 = [(id)r2 safeAreaInsets];
    if (d8 <= 20) goto label_0x0c0c2c;
    r4 = [(id)arg0 window];
    r5 = [(id)r4 safeAreaInsets];
    goto label_0x0c0c48;

label_0x0c0c2c: ;
    if (!arg0) goto label_0x0c0c50;
    r6 = [(id)arg0 safeAreaInsets];
    if (d0 <= 20) goto label_0x0c0c50;
    r7 = [(id)arg0 safeAreaInsets];
    if (0.0 hi 20) goto label_0x0c0dd4;

label_0x0c0c50: ;
    r8 = UIApplication.sharedApplication;
    r9 = [(id)r8 connectedScenes];
    r10 = [(id)r9 countByEnumeratingWithState:&local_0x50 objects:(v29 - 0x100) count:16];
    if (!r10) goto label_0x0c0dcc;

label_0x0c0c9c: ;
    if ((*v8) == @selector(iconOnlyMode)) goto label_0x0c0cac;
    r11 = DY_SDK_CALL(objc_enumerationMutation, r9);

label_0x0c0cac: ;
    r12 = [UIWindowScene class];
    r13 = DY_SDK_CALL(objc_opt_isKindOfClass, v8[0], r12);
    if (!(r13 & 1)) goto label_0x0c0db4;
    r14 = [v8[0] windows];
    r15 = [(id)r14 countByEnumeratingWithState:&local_0x10 objects:&local_0x90 count:16];
    if (!r15) goto label_0x0c0d3c;

label_0x0c0cf0: ;
    if ((*v8) == (*v8)) goto label_0x0c0d00;
    r16 = DY_SDK_CALL(objc_enumerationMutation, r14);

label_0x0c0d00: ;
    r17 = [v8[0] isKeyWindow];
    if (!r17) goto label_0x0c0d1c;
    r18 = [v8[0] safeAreaInsets];
    if (d0 > d10) goto label_0x0c0d34;
    if ((0 + 1) < r15) goto label_0x0c0cf4;
    r19 = [(id)r14 countByEnumeratingWithState:&local_0x10 objects:&local_0x90 count:16];
    if (r19) goto label_0x0c0cf0;
    goto label_0x0c0d3c;
    r20 = [v8[0] safeAreaInsets];
    if (d8 hi d10) goto label_0x0c0da8;
    r21 = [v8[0] windows];
    r22 = [(id)r21 firstObject];
    r23 = [(id)r22 safeAreaInsets];
    if (d9 <= d10) goto label_0x0c0da8;
    r24 = [v8[0] windows];
    r25 = [(id)r24 firstObject];
    r26 = [(id)r25 safeAreaInsets];
    if (d8 > d10) goto label_0x0c0dcc;
    if ((0 + 1) < r10) goto label_0x0c0ca0;
    r27 = [(id)r9 countByEnumeratingWithState:&local_0x50 objects:(v29 - 0x100) count:16];
    if (r27) goto label_0x0c0c9c;

label_0x0c0dd4: ;
    if (d8 <= 20) goto label_0x0c0dec;
    g_data_0x88b990 = d8;
    goto label_0x0c0e00;

label_0x0c0dec: ;
    if ((*stack_chk_guard) != 0x5c0000) goto label_0x0c0e28;
    return v30;

label_0x0c0e28: ;

label_0x0c0c48: ;
label_0x0c0ca0: ;
label_0x0c0cf4: ;
label_0x0c0d1c: ;
label_0x0c0d34: ;
label_0x0c0d3c: ;
label_0x0c0da8: ;
label_0x0c0db4: ;
label_0x0c0dcc: ;
label_0x0c0e00: ;
    return (DYVal)DYVal();
}

// [0x0c0e2c..0x0c0e64]
DYVal hook_or_fn_0x0c0e2c(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2;
    double d0 = 0.0, d1 = 0.0, d2 = 0.0, d3 = 0.0;
    r1 = [arg0[0x20] navBar];
    r2 = [(id)r1 setFrame:CGRectMake(d0, d1, d2, d3)];
    return r1;
}

// [0x0c0e64..0x0c0f5c] // Refs: CALayer
DYVal hook_or_fn_0x0c0e64(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12, r13, r14, r15, r16;
    double d0 = 0.0, d1 = 0.0, d2 = 0.0, d3 = 0.0;
    if (!arg0) goto label_0x0c0f50;
    if (!arg1) goto label_0x0c0f4c;
    r1 = [(id)arg0 layer];
    r2 = [(id)r1 mask];
    if (!r2) goto label_0x0c0ed0;
    r3 = DY_SDK_CALL(objc_getAssociatedObject, r2, g_data_0x88b318, arg2, arg3);
    r4 = [(id)r3 boolValue];
    if ((r4 & 1)) goto label_0x0c0f14;

label_0x0c0ed0: ;
    r5 = CALayer.layer;
    r6 = [(id)r5 setFrame:CGRectMake(d0, d1, d2, d3)];
    r7 = DY_SDK_CALL(objc_setAssociatedObject, r5, g_data_0x88b318, kCFBooleanTrue, 1);
    r8 = [(id)arg0 layer];
    r9 = [(id)r8 setMask:r5];
    r10 = [(id)arg0 isHidden];
    if (!r10) goto label_0x0c0f20;
    r11 = [(id)arg0 setHidden:0];
    r12 = [(id)arg0 alpha];
    if (d0 <= 0.001) goto label_0x0c0f38;
    r13 = [(id)arg0 setAlpha:0.0];
    r14 = [(id)arg0 isUserInteractionEnabled];
    if (!r14) goto label_0x0c0f44;
    r15 = [(id)arg0 setUserInteractionEnabled:0];
    goto label_0x0c0f50;
    r16 = hook_or_fn_0x0bd2a4(r2, 0, 0, 1);

label_0x0c0f50: ;
    return arg0;

label_0x0c0f14: ;
label_0x0c0f20: ;
label_0x0c0f38: ;
label_0x0c0f44: ;
label_0x0c0f4c: ;
    return (DYVal)DYVal();
}

// [0x0c0f5c..0x0c0f9c]
DYVal hook_or_fn_0x0c0f5c(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1;
    r1 = [(id)*(arg0 + 0x20) titlesForShownProfileShortcuts];
    return ((r1 == 0) ? NSArray0__struct : r1);
}

// [0x0c0f9c..0x0c0fc4]
DYVal hook_or_fn_0x0c0f9c(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1;
    r1 = [(id)*(arg0 + 0x20) openProfileShortcutAtIndex:arg1];
    return *(arg0 + 0x20);
}

// [0x0c0fc4..0x0c1120] // Refs: TKKSRuntime
DYVal hook_or_fn_0x0c0fc4(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12, r13, r14, r15;
    DYVal v20, v30;
    r1 = [arg0[0x20] nickname];
    r2 = [arg0[0x20] praiseText];
    r3 = [arg0[0x20] mutualText];
    r4 = [arg0[0x20] followingText];
    r5 = [arg0[0x20] followerText];
    r6 = [arg0[0x28] editorialHeaderView];
    r7 = [(id)r6 frame];
    r8 = DY_SDK_CALL(NSStringFromCGRect, r7, v30, arg2, arg3);
    r9 = [arg0[0x28] tabPillBar];
    r10 = [(id)r9 frame];
    r11 = DY_SDK_CALL(NSStringFromCGRect, r10, v30, arg2, arg3);
    r12 = [arg0[0x28] navBar];
    r13 = [(id)r12 frame];
    r14 = DY_SDK_CALL(NSStringFromCGRect, r13, v30, arg2, arg3);
    r15 = [(id)r14 log:@"[ProfileReady] nick=%@ stats=%@/%@/%@/%@ ed=%@ tab=%@ nav=%@"];
    return v20;
}

// [0x0c1120..0x0c1258]
DYVal hook_or_fn_0x0c1120(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12, r13, r14, r15, r16;
    DYVal r17, r18;
    DYVal v0, v30;
    double d0 = 0.0, d1 = 0.0, d2 = 0.0, d3 = 0.0, d8 = 0.0;
    r1 = [arg0[0x20] editorialHeaderView];
    r2 = [(id)r1 frame];
    r3 = DY_SDK_CALL(CGRectEqualToRect, r2, v30, arg2, arg3);
    if ((r3 & 1)) goto label_0x0c1174;
    r4 = [arg0[0x20] editorialHeaderView];
    r5 = [(id)r4 setFrame:CGRectMake(d0, d1, d2, d3)];

label_0x0c1174: ;
    r6 = [arg0[0x20] editorialHeaderView];
    r7 = [(id)r6 alpha];
    if (d8 <= 0.005) goto label_0x0c11c0;
    r8 = [arg0[0x20] editorialHeaderView];
    r9 = [(id)r8 setAlpha:0.005];

label_0x0c11c0: ;
    r10 = [arg0[0x20] tabPillBar];
    r11 = [(id)r10 frame];
    r12 = DY_SDK_CALL(CGRectEqualToRect, r11);
    if ((r12 & 1)) goto label_0x0c1208;
    r13 = [arg0[0x20] tabPillBar];
    r14 = [(id)r13 setFrame:CGRectMake(d0, d1, d2, d3)];

label_0x0c1208: ;
    r15 = [arg0[0x20] tabPillBar];
    r16 = [(id)r15 alpha];
    if (d8 <= 0.999) goto label_0x0c1250;
    r17 = [arg0[0x20] tabPillBar];
    r18 = [(id)r17 setAlpha:1];
    return r17;

label_0x0c1250: ;
    return v0;
}

// [0x0c1258..0x0c12c8] // Refs: TKKSProfileCoordinator
DYVal hook_or_fn_0x0c1258(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3;
    r1 = [TKKSProfileCoordinator shared];
    r2 = [(id)r1 isViewInMyProfileHome:arg1];
    if (!r2) goto label_0x0c12a4;
    r3 = [(id)r1 isViewOnMenuPassthroughBranch:arg1];
    if (!arg0[0x20][0x8][0x18]) goto label_0x0c12b8;
    return (arg0[0x20][0x8][0x18])(arg1, @selector(setAlpha:), arg1, arg3);
    return arg1;

label_0x0c12a4: ;
label_0x0c12b8: ;
    return (DYVal)DYVal();
}

// [0x0c12c8..0x0c1330] // Refs: TKKSProfileCoordinator
DYVal hook_or_fn_0x0c12c8(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3;
    r1 = [TKKSProfileCoordinator shared];
    r2 = [(id)r1 isViewInMyProfileHome:arg1];
    if (!r2) goto label_0x0c130c;
    r3 = [(id)r1 isViewOnMenuPassthroughBranch:arg1];
    if (!arg0[0x20][0x8][0x18]) goto label_0x0c1320;
    return (arg0[0x20][0x8][0x18])(arg1, @selector(setHidden:), arg2, arg3);
    return arg1;

label_0x0c130c: ;
label_0x0c1320: ;
    return (DYVal)DYVal();
}

// [0x0c1330..0x0c1400]
DYVal hook_or_fn_0x0c1330(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12;
    DYVal v30;
    r1 = [(id)arg1 length];
    if (!r1) goto label_0x0c13f0;
    r2 = hook_or_fn_0x0c1400(arg1, arg1, v30, arg3);
    r3 = [(id)arg0 count];
    if (0 >= r3) goto label_0x0c13e8;
    r4 = [(id)arg0 objectAtIndexedSubscript:0];
    r5 = hook_or_fn_0x0c1400(r4, arg1, 0, arg3);
    r6 = [(id)r4 isEqualToString:arg1];
    if ((r6 & 1)) goto label_0x0c13c0;
    r7 = [(id)r2 length];
    if (!r7) goto label_0x0c13b0;
    r8 = [(id)r5 isEqualToString:r2];
    if (r8) goto label_0x0c13c0;
    goto label_0x0c1368;
    r9 = [(id)arg1 length];
    r10 = [(id)r4 length];
    if (r9 >= r10) goto label_0x0c13dc;
    r11 = [(id)arg0 setObject:arg1 atIndexedSubscript:(0 + 1)];
    goto label_0x0c13ec;
    r12 = [(id)arg0 addObject:arg1];
    return arg0;

label_0x0c1368: ;
label_0x0c13b0: ;
label_0x0c13c0: ;
label_0x0c13dc: ;
label_0x0c13e8: ;
label_0x0c13ec: ;
label_0x0c13f0: ;
    return (DYVal)DYVal();
}

// [0x0c1400..0x0c14ec]
DYVal hook_or_fn_0x0c1400(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10;
    DYVal local_0x0, local_0x48;
    DYVal stack_chk_guard, v8;
    r1 = [(id)arg0 length];
    if (r1 hi 2) goto label_0x0c1438;
    goto label_0x0c14d0;
    r2 = [@[@"特别行政区", @"自治区", @"省", @"市"] countByEnumeratingWithState:&local_0x0 objects:&local_0x48 count:16];
    if (!r2) goto label_0x0c14a0;

label_0x0c1458: ;
    if ((*v8) == g_data_0x752ee8) goto label_0x0c1468;
    r3 = DY_SDK_CALL(objc_enumerationMutation, @[@"特别行政区", @"自治区", @"省", @"市"]);
    r4 = [(id)arg0 hasSuffix:(*v8)[0]];
    if (!r4) goto label_0x0c148c;
    r5 = [(id)arg0 length];
    r6 = [(*v8)[0] length];
    if (r5 hi (r6 + 1)) goto label_0x0c14ac;
    if ((0 + 1) < r2) goto label_0x0c145c;
    r7 = [@[@"特别行政区", @"自治区", @"省", @"市"] countByEnumeratingWithState:&local_0x0 objects:&local_0x48 count:16];
    if (r7) goto label_0x0c1458;
    goto label_0x0c14d0;
    r8 = [(id)arg0 length];
    r9 = [(*v8)[0] length];
    r10 = [(id)arg0 substringToIndex:(r8 - r9)];
    if ((*stack_chk_guard) != (r6 + 1)) goto label_0x0c14e8;
    return r10;

label_0x0c14e8: ;

label_0x0c1438: ;
label_0x0c145c: ;
label_0x0c1468: ;
label_0x0c148c: ;
label_0x0c14a0: ;
label_0x0c14ac: ;
label_0x0c14d0: ;
    return (DYVal)DYVal();
}

// [0x0c14ec..0x0c1520]
DYVal hook_or_fn_0x0c14ec(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2;
    r1 = [(id)*(arg0 + 0x20) setRefreshScheduled:0];
    r2 = [(id)*(arg0 + 0x20) refreshAllProfileUI];
    return *(arg0 + 0x20);
}

// [0x0c1520..0x0c1528]
DYVal hook_or_fn_0x0c1520(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    return [arg0[0x20] refreshAllProfileUI];
}

// [0x0c1528..0x0c162c] // Refs: NSDictionary, NSNumber
DYVal hook_or_fn_0x0c1528(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8;
    DYVal local_0x20, local_0x8;
    DYVal stack_chk_guard;
    r1 = [(id)arg1 rangeValue];
    if (!arg1) goto label_0x0c1614;
    r2 = [(id)arg2 absoluteString];
    r3 = [(id)r2 length];
    if (!r3) goto label_0x0c1614;
    r4 = [NSNumber numberWithUnsignedInteger:r1];
    r5 = [NSNumber numberWithUnsignedInteger:arg1];
    r6 = [(id)arg2 absoluteString];
    r7 = [NSDictionary dictionaryWithObjects:&local_0x20 forKeys:&local_0x8 count:3];
    r8 = [arg0[0x20] addObject:r7];
    if ((*stack_chk_guard) != (*stack_chk_guard)) goto label_0x0c1628;
    return arg2;

label_0x0c1628: ;

label_0x0c1614: ;
    return (DYVal)DYVal();
}

#pragma mark - @implementation TKKSProfileCoordinator

@implementation TKKSProfileCoordinator

// [0x0ad4b4..0x0ad4fc]
- (void)setMySegmentView:(id)mySegmentView {
    DYVal r1;
    if (*(self + 16) == mySegmentView) goto label_0x0ad4f0;
    r1 = hook_or_fn_0x0bc1a4(*(self + 16), 0, mySegmentView);
    *(self + 16) = /* weak */ mySegmentView;

label_0x0ad4f0: ;
    return;
}

// [0x0ad4fc..0x0ad604]
- (id)init {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9;
    r1 = [super init];
    if (!r1) goto label_0x0ad5f8;
    r2 = [NSMutableSet set];
    *(r1 + 0x128) = r2;
    r3 = [NSMutableSet set];
    *(r1 + 0x130) = r3;
    r4 = [NSHashTable weakObjectsHashTable];
    *(r1 + 0x190) = r4;
    r5 = [[NSCache alloc] init];
    *(r1 + 0x138) = r5;
    r6 = [r1[0x138] setCountLimit:12];
    r7 = [(id)r1 loadCachedSnapshot];
    *(r1 + 0x118) = r7;
    r8 = NSNotificationCenter.defaultCenter;
    r9 = [(id)r8 addObserver:r1 selector:@selector(handleConfigChanged) name:@"TKKSConfigDidChangeNotification" object:0];

label_0x0ad5f8: ;
    return r1;
}

// [0x0ad604..0x0ad6e0]
- (void)restoreMaskedExternalThemeBackgroundViews {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11;
    DYVal local_0x0, local_0x48;
    DYVal stack_chk_guard, v8;
    r1 = [self maskedExternalThemeBgViews];
    if (!r1) goto label_0x0ad6cc;
    r2 = [self maskedExternalThemeBgViews];
    r3 = [(id)r2 count];
    if (!r3) goto label_0x0ad6cc;
    r4 = [self maskedExternalThemeBgViews];
    r5 = [(id)r4 allObjects];
    r6 = [(id)r5 countByEnumeratingWithState:&local_0x0 objects:&local_0x48 count:16];
    if (!r6) goto label_0x0ad6ac;

label_0x0ad680: ;
    if ((*v8) == (*(*stack_chk_guard))) goto label_0x0ad690;
    r7 = DY_SDK_CALL(objc_enumerationMutation, r5);
    r8 = hook_or_fn_0x0bd2a4((*v8)[0], 0);
    if ((0 + 1) < r6) goto label_0x0ad684;
    r9 = [(id)r5 countByEnumeratingWithState:&local_0x0 objects:&local_0x48 count:16];
    if (r9) goto label_0x0ad680;
    r10 = [self maskedExternalThemeBgViews];
    r11 = [(id)r10 removeAllObjects];
    if ((*stack_chk_guard) != (*v8)) goto label_0x0ad6dc;
    return;

label_0x0ad6dc: ;

label_0x0ad684: ;
label_0x0ad690: ;
label_0x0ad6ac: ;
label_0x0ad6cc: ;
    return;
}

// [0x0ad6e0..0x0ada18]
- (void)syncExternalThemeBackgroundInHomeView:(id)syncExternalThemeBackgroundInHomeView enabled:(BOOL)enabled {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12, r13, r14, r15, r16;
    DYVal r17, r18, r19, r20, r21, r22, r23, r24, r25, r26, r27, r28, r29, r30, r31, r32;
    DYVal r33, r34, r35, r36, r37, r38, r39, r40, r41, r42, r43;
    DYVal local_0x30, local_0x78, local_0x80;
    DYVal stack_chk_guard, v8, w8;
    if (!enabled) goto label_0x0ad764;
    if (!syncExternalThemeBackgroundInHomeView) goto label_0x0ad764;
    r1 = [self maskedExternalThemeBgViews];
    r2 = [(id)r1 count];
    if (!r2) goto label_0x0ad788;
    r3 = [self maskedExternalThemeBgViews];
    r4 = [(id)r3 allObjects];
    r5 = [NSSet setWithArray:r4];
    goto label_0x0ad78c;
    r6 = [self restoreMaskedExternalThemeBackgroundViews];
    r7 = [self backgroundView];
    r8 = [(id)r7 setExternalThemeImage:0];
    goto label_0x0ad9fc;

label_0x0ad788: ;
    r9 = [(id)r7 backgroundView];
    r10 = [TKKSBackgroundView detectExternalThemeBackgroundViewInRootView:syncExternalThemeBackgroundInHomeView excludingView:r9 includeMaskedViews:0 extractedImage:&local_0x78];
    r11 = [(id)r7 backgroundView];
    r12 = [(id)r11 hasUserExplicitWallpaper];
    if (!r10) goto label_0x0ad994;
    if (!0) goto label_0x0ad994;
    r13 = [(id)r10 class];
    r14 = DY_SDK_CALL(NSStringFromClass, r13, syncExternalThemeBackgroundInHomeView, r9);
    r15 = [0 size];
    r16 = [0 size];
    r17 = [NSString stringWithFormat:@"%@:%.0fx%.0f:exp=%d"];
    r18 = [(id)r7 lastLoggedExternalProfileBgSignature];
    r19 = [(id)r18 isEqualToString:r17];
    if ((r19 & 1)) goto label_0x0ad890;
    r20 = [(id)r7 setLastLoggedExternalProfileBgSignature:r17];
    r21 = [TKKSRuntime log:@"[ExternalTheme] scope=profile matched=%@"];

label_0x0ad890: ;
    r22 = [(id)r7 backgroundView];
    r23 = [(id)r22 setExternalThemeImage:0];
    if (r10 == syncExternalThemeBackgroundInHomeView) goto label_0x0ad9e8;
    r24 = [(id)r10 isDescendantOfView:syncExternalThemeBackgroundInHomeView];
    if (w8 != 1) goto label_0x0ad9e8;
    r25 = [(id)r7 maskedExternalThemeBgViews];
    r26 = [(id)r25 allObjects];
    r27 = [(id)r26 countByEnumeratingWithState:&local_0x30 objects:&local_0x80 count:16];
    if (!r27) goto label_0x0ad964;

label_0x0ad908: ;
    if ((*v8) == (*v8)) goto label_0x0ad918;
    r28 = DY_SDK_CALL(objc_enumerationMutation, r26);

label_0x0ad918: ;
    if (v8[0] == r10) goto label_0x0ad94c;
    r29 = hook_or_fn_0x0bd2a4(v8[0], 0);
    r30 = [(id)r7 maskedExternalThemeBgViews];
    r31 = [(id)r30 removeObject:v8[0]];
    if ((0 + 1) < r27) goto label_0x0ad90c;
    r32 = [(id)r26 countByEnumeratingWithState:&local_0x30 objects:&local_0x80 count:16];
    if (r32) goto label_0x0ad908;
    r33 = hook_or_fn_0x0bd2a4(r10, 1, &local_0x30, &local_0x80);
    r34 = [(id)r7 maskedExternalThemeBgViews];
    r35 = [(id)r34 addObject:r10];
    goto label_0x0ad9ec;
    r36 = [(id)r34 restoreMaskedExternalThemeBackgroundViews];
    r37 = [(id)r34 lastLoggedExternalProfileBgSignature];
    r38 = [(id)r37 length];
    if (!r38) goto label_0x0ad9cc;
    r39 = [(id)r34 setLastLoggedExternalProfileBgSignature:0];
    r40 = [TKKSRuntime log:@"[ExternalTheme] scope=profile cleared"];

label_0x0ad9cc: ;
    r41 = [(id)r34 backgroundView];
    r42 = [(id)r41 setExternalThemeImage:0];
    goto label_0x0ad9ec;
    r43 = [(id)r34 restoreMaskedExternalThemeBackgroundViews];

label_0x0ad9fc: ;
    if ((*stack_chk_guard) != v8) goto label_0x0ada14;
    return;

label_0x0ada14: ;

label_0x0ad764: ;
label_0x0ad78c: ;
label_0x0ad90c: ;
label_0x0ad94c: ;
label_0x0ad964: ;
label_0x0ad994: ;
label_0x0ad9e8: ;
label_0x0ad9ec: ;
    return;
}

// [0x0ada18..0x0ae104] // Keys: tkks.profile.cachedSnap.v1
- (id)loadCachedSnapshot {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12, r13, r14, r15, r16;
    DYVal r17, r18, r19, r20, r21, r22, r23, r24, r25, r26, r27, r28, r29, r30, r31, r32;
    DYVal r33, r34, r35, r36, r37, r38, r39, r40, r41, r42, r43, r44, r45, r46, r47, r48;
    DYVal r49, r50, r51, r52, r53, r54, r55, r56, r57, r58, r59, r60, r61, r62, r63, r64;
    DYVal r65, r66, r67, r68, r69, r70, r71, r72, r73, r74, r75, r76, r77, r78, r79, r80;
    DYVal r81, r82, r83, r84, r85, r86, r87, r88, r89;
    DYVal local_0x40, local_0x80;
    DYVal stack_chk_guard, v1, v2, v8, v9;
    r1 = NSUserDefaults.standardUserDefaults;
    r2 = [(id)r1 dictionaryForKey:@"tkks.profile.cachedSnap.v1"];
    r3 = [NSDictionary class];
    r4 = DY_SDK_CALL(objc_opt_isKindOfClass, r2, r3, @"tkks.profile.cachedSnap.v1");
    if (!(r4 & 1)) goto label_0x0adb20;
    r5 = [(id)r2 objectForKeyedSubscript:@"nickname"];
    r6 = [NSString class];
    r7 = DY_SDK_CALL(objc_opt_isKindOfClass, r5, r6, @"nickname");
    if (!(r7 & 1)) goto label_0x0adb20;
    r8 = [[TKKSProfileSnapshot alloc] init];
    r9 = [(id)r2 objectForKeyedSubscript:@"nickname"];
    r10 = [(id)r8 setNickname:r9];
    r11 = [(id)r2 objectForKeyedSubscript:@"douyinID"];
    r12 = [NSString class];
    r13 = DY_SDK_CALL(objc_opt_isKindOfClass, r11, r12, @"douyinID");
    if (!(r13 & 1)) goto label_0x0adb28;
    r14 = [(id)r2 objectForKeyedSubscript:@"douyinID"];
    goto label_0x0adb30;

label_0x0adb20: ;
    goto label_0x0ae0e8;

label_0x0adb28: ;
    r15 = [0 setDouyinID:@""];
    if (!(r13 & 1)) goto label_0x0adb40;
    r16 = [(id)r2 objectForKeyedSubscript:@"signature"];
    r17 = [NSString class];
    r18 = DY_SDK_CALL(objc_opt_isKindOfClass, r16, r17, @"signature");
    if (!(r18 & 1)) goto label_0x0adb8c;
    r19 = [(id)r2 objectForKeyedSubscript:@"signature"];
    goto label_0x0adb94;

label_0x0adb8c: ;
    r20 = [0 setSignature:@""];
    if (!(r18 & 1)) goto label_0x0adba4;
    r21 = [NSMutableDictionary dictionary];
    r22 = [(id)r2 objectForKeyedSubscript:@"signatureLinks"];
    r23 = [NSArray class];
    r24 = DY_SDK_CALL(objc_opt_isKindOfClass, r22, r23, @"signatureLinks");
    if (!(r24 & 1)) goto label_0x0adc10;
    r25 = [(id)r2 objectForKeyedSubscript:@"signatureLinks"];
    goto label_0x0adc14;

label_0x0adc10: ;

label_0x0adc14: ;
    r26 = [0 countByEnumeratingWithState:&local_0x40 objects:&local_0x80 count:16];
    if (!r26) goto label_0x0addb4;

label_0x0adc3c: ;
    if ((*v8) == (*v8)) goto label_0x0adc4c;
    r27 = DY_SDK_CALL(objc_enumerationMutation, 0);

label_0x0adc4c: ;
    r28 = [NSDictionary class];
    r29 = DY_SDK_CALL(objc_opt_isKindOfClass, v8[0], r28);
    if (!(r29 & 1)) goto label_0x0add9c;
    r30 = [v8[0] objectForKeyedSubscript:@"loc"];
    r31 = [v8[0] objectForKeyedSubscript:@"len"];
    r32 = [v8[0] objectForKeyedSubscript:@"url"];
    r33 = [NSNumber class];
    r34 = DY_SDK_CALL(objc_opt_isKindOfClass, r30, r33, @"url");
    if (!(r34 & 1)) goto label_0x0add90;
    r35 = [NSNumber class];
    r36 = DY_SDK_CALL(objc_opt_isKindOfClass, r31, r35, @"url");
    if (!(r36 & 1)) goto label_0x0add90;
    r37 = [NSString class];
    r38 = DY_SDK_CALL(objc_opt_isKindOfClass, r32, r37, @"url");
    if (!(r38 & 1)) goto label_0x0add90;
    r39 = [(id)r32 length];
    if (!r39) goto label_0x0add90;
    r40 = [(id)r30 unsignedIntegerValue];
    r41 = [(id)r31 unsignedIntegerValue];
    r42 = [NSURL URLWithString:r32];
    if (!r42) goto label_0x0add88;
    if (!r41) goto label_0x0add88;
    r43 = [0 signature];
    r44 = [(id)r43 length];
    if ((r41 + r40) hi v9) goto label_0x0add88;
    r45 = [NSValue valueWithRange:r40];
    r46 = [(id)r21 setObject:r42 forKeyedSubscript:r45];
    if ((0 + 1) < r26) goto label_0x0adc40;
    r47 = [0 countByEnumeratingWithState:&local_0x40 objects:&local_0x80 count:16];
    if (r47) goto label_0x0adc3c;
    r48 = [(id)r21 copy];
    r49 = [0 setSignatureLinks:r48];
    r50 = [(id)r2 objectForKeyedSubscript:@"locationText"];
    r51 = [NSString class];
    r52 = DY_SDK_CALL(objc_opt_isKindOfClass, r50, r51, @"locationText", &local_0x80);
    if (!(r52 & 1)) goto label_0x0ade24;
    r53 = [(id)r2 objectForKeyedSubscript:@"locationText"];
    goto label_0x0ade2c;

label_0x0ade24: ;
    r54 = [0 setLocationText:@""];
    if (!(r52 & 1)) goto label_0x0ade3c;
    r55 = [(id)r2 objectForKeyedSubscript:@"avatarURL"];
    r56 = [NSString class];
    r57 = DY_SDK_CALL(objc_opt_isKindOfClass, r55, r56, @"avatarURL");
    if (!(r57 & 1)) goto label_0x0ade88;
    r58 = [(id)r2 objectForKeyedSubscript:@"avatarURL"];
    goto label_0x0ade8c;

label_0x0ade88: ;
    r59 = [0 setAvatarURL:0];
    if (!(r57 & 1)) goto label_0x0ade9c;
    r60 = [(id)r2 objectForKeyedSubscript:@"coverURL"];
    r61 = [NSString class];
    r62 = DY_SDK_CALL(objc_opt_isKindOfClass, r60, r61, @"coverURL");
    if (!(r62 & 1)) goto label_0x0adee8;
    r63 = [(id)r2 objectForKeyedSubscript:@"coverURL"];
    goto label_0x0adeec;

label_0x0adee8: ;
    r64 = [0 setCoverURL:0];
    if (!(r62 & 1)) goto label_0x0adefc;
    r65 = [(id)r2 objectForKeyedSubscript:@"praiseText"];
    r66 = [NSString class];
    r67 = DY_SDK_CALL(objc_opt_isKindOfClass, r65, r66, @"praiseText");
    if (!(r67 & 1)) goto label_0x0adf48;
    r68 = [(id)r2 objectForKeyedSubscript:@"praiseText"];
    goto label_0x0adf4c;
    r69 = [0 setPraiseText:@"0"];
    if (!(r67 & 1)) goto label_0x0adf5c;
    r70 = [(id)r2 objectForKeyedSubscript:@"mutualText"];
    r71 = [NSString class];
    r72 = DY_SDK_CALL(objc_opt_isKindOfClass, r70, r71, @"mutualText");
    if (!(r72 & 1)) goto label_0x0adfa8;
    r73 = [(id)r2 objectForKeyedSubscript:@"mutualText"];
    goto label_0x0adfac;
    r74 = [0 setMutualText:@"0"];
    if (!(r72 & 1)) goto label_0x0adfbc;
    r75 = [(id)r2 objectForKeyedSubscript:@"followingText"];
    r76 = [NSString class];
    r77 = DY_SDK_CALL(objc_opt_isKindOfClass, r75, r76, @"followingText");
    if (!(r77 & 1)) goto label_0x0ae008;
    r78 = [(id)r2 objectForKeyedSubscript:@"followingText"];
    goto label_0x0ae00c;
    r79 = [0 setFollowingText:@"0"];
    if (!(r77 & 1)) goto label_0x0ae01c;
    r80 = [(id)r2 objectForKeyedSubscript:@"followerText"];
    r81 = [NSString class];
    r82 = DY_SDK_CALL(objc_opt_isKindOfClass, r80, r81, @"followerText");
    if (!(r82 & 1)) goto label_0x0ae068;
    r83 = [(id)r2 objectForKeyedSubscript:@"followerText"];
    goto label_0x0ae06c;
    r84 = [0 setFollowerText:@"0"];
    if (!(r82 & 1)) goto label_0x0ae07c;
    r85 = [(id)r2 objectForKeyedSubscript:@"visitorCount"];
    r86 = DY_SDK_CALL(objc_opt_respondsToSelector, r85, @selector(integerValue), @"visitorCount");
    if (!(r86 & 1)) goto label_0x0ae0c8;
    r87 = [(id)r2 objectForKeyedSubscript:@"visitorCount"];
    r88 = [(id)r87 integerValue];
    goto label_0x0ae0cc;

label_0x0ae0c8: ;

label_0x0ae0cc: ;
    r89 = [0 setVisitorCount:v2];
    if (!(r86 & 1)) goto label_0x0ae0dc;
    if ((*stack_chk_guard) != v8) goto label_0x0ae100;
    return 0;

label_0x0ae100: ;

label_0x0adb30: ;
label_0x0adb40: ;
label_0x0adb94: ;
label_0x0adba4: ;
label_0x0adc40: ;
label_0x0add88: ;
label_0x0add90: ;
label_0x0add9c: ;
label_0x0addb4: ;
label_0x0ade2c: ;
label_0x0ade3c: ;
label_0x0ade8c: ;
label_0x0ade9c: ;
label_0x0adeec: ;
label_0x0adefc: ;
label_0x0adf48: ;
label_0x0adf4c: ;
label_0x0adf5c: ;
label_0x0adfa8: ;
label_0x0adfac: ;
label_0x0adfbc: ;
label_0x0ae008: ;
label_0x0ae00c: ;
label_0x0ae01c: ;
label_0x0ae068: ;
label_0x0ae06c: ;
label_0x0ae07c: ;
label_0x0ae0dc: ;
label_0x0ae0e8: ;
    return (id)DYVal();
}

// [0x0ae104..0x0ae460] // Keys: tkks.profile.cachedSnap.v1
- (void)saveCachedSnapshotIfReal:(id)saveCachedSnapshotIfReal {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12, r13, r14, r15, r16;
    DYVal r17, r18, r19, r20, r21, r22, r23, r24, r25, r26, r27, r28, r29, r30, r31, r32;
    DYVal r33, r34, r35, r36, r37, r38, r39, r40, r41, r42, r43;
    DYVal local_0x8;
    DYVal v1;
    if (!saveCachedSnapshotIfReal) goto label_0x0ae454;
    r1 = [saveCachedSnapshotIfReal nickname];
    r2 = [(id)r1 length];
    if (!r2) goto label_0x0ae450;
    r3 = [saveCachedSnapshotIfReal nickname];
    r4 = [(id)r3 isEqualToString:@"抖音用户"];
    if ((r4 & 1)) goto label_0x0ae454;
    r5 = [NSMutableDictionary dictionary];
    r6 = [saveCachedSnapshotIfReal nickname];
    r7 = [(id)r5 setObject:((r6 == 0) ? @"" : r6) forKeyedSubscript:@"nickname"];
    r8 = [saveCachedSnapshotIfReal douyinID];
    r9 = [(id)r5 setObject:((r8 == 0) ? @"" : r8) forKeyedSubscript:@"douyinID"];
    r10 = [saveCachedSnapshotIfReal signature];
    r11 = [(id)r5 setObject:((r10 == 0) ? @"" : r10) forKeyedSubscript:@"signature"];
    r12 = [saveCachedSnapshotIfReal signatureLinks];
    r13 = [(id)r12 count];
    if (!r13) goto label_0x0ae2a0;
    r14 = [saveCachedSnapshotIfReal signatureLinks];
    r15 = [(id)r14 count];
    r16 = [NSMutableArray arrayWithCapacity:r15];
    r17 = [saveCachedSnapshotIfReal signatureLinks];
    r18 = [(id)r17 enumerateKeysAndObjectsUsingBlock:&local_0x8];
    r19 = [(id)r16 count];
    if (!r19) goto label_0x0ae298;
    r20 = [(id)r5 setObject:r16 forKeyedSubscript:@"signatureLinks"];

label_0x0ae2a0: ;
    r21 = [saveCachedSnapshotIfReal locationText];
    r22 = [(id)r5 setObject:((r21 == 0) ? @"" : r21) forKeyedSubscript:@"locationText"];
    r23 = [saveCachedSnapshotIfReal avatarURL];
    r24 = [(id)r23 length];
    if (!r24) goto label_0x0ae308;
    r25 = [saveCachedSnapshotIfReal avatarURL];
    r26 = [(id)r5 setObject:r25 forKeyedSubscript:@"avatarURL"];

label_0x0ae308: ;
    r27 = [saveCachedSnapshotIfReal coverURL];
    r28 = [(id)r27 length];
    if (!r28) goto label_0x0ae348;
    r29 = [saveCachedSnapshotIfReal coverURL];
    r30 = [(id)r5 setObject:r29 forKeyedSubscript:@"coverURL"];

label_0x0ae348: ;
    r31 = [saveCachedSnapshotIfReal praiseText];
    r32 = [(id)r5 setObject:((r31 == 0) ? @"0" : r31) forKeyedSubscript:@"praiseText"];
    r33 = [saveCachedSnapshotIfReal mutualText];
    r34 = [(id)r5 setObject:((r33 == 0) ? @"0" : r33) forKeyedSubscript:@"mutualText"];
    r35 = [saveCachedSnapshotIfReal followingText];
    r36 = [(id)r5 setObject:((r35 == 0) ? @"0" : r35) forKeyedSubscript:@"followingText"];
    r37 = [saveCachedSnapshotIfReal followerText];
    r38 = [(id)r5 setObject:((r37 == 0) ? @"0" : r37) forKeyedSubscript:@"followerText"];
    r39 = [saveCachedSnapshotIfReal visitorCount];
    r40 = [NSNumber numberWithInteger:((r37 == 0) ? @"0" : r37)];
    r41 = [(id)r5 setObject:r40 forKeyedSubscript:@"visitorCount"];
    r42 = NSUserDefaults.standardUserDefaults;
    r43 = [(id)r42 setObject:r5 forKey:@"tkks.profile.cachedSnap.v1"];

label_0x0ae454: ;
    return;

label_0x0ae298: ;
label_0x0ae450: ;
    return;
}

// [0x0ae460..0x0ae48c]
- (void)handleConfigChanged {
    DYVal r1;
    DYVal local_0x8;
    r1 = DY_SDK_CALL(dispatch_async, dispatch_main_q, &local_0x8);
    return;
}

// [0x0ae48c..0x0ae568]
- (BOOL)isUnderUserHomeVC:(id)isUnderUserHomeVC {
    DYVal r1, r2, r3, r4, r5, r6, r7;
    DYVal v30;
    if (!isUnderUserHomeVC) goto label_0x0ae524;
    r1 = [isUnderUserHomeVC class];
    r2 = DY_SDK_CALL(NSStringFromClass, r1, v30, isUnderUserHomeVC);
    r3 = [(id)r2 containsString:@"UserDetail"];
    r4 = [self userHomeVC];
    if (r3) goto label_0x0ae52c;
    if (isUnderUserHomeVC == r4) goto label_0x0ae540;
    r5 = [(id)r2 isEqualToString:@"AWEUserHomeViewControllerV2"];
    if ((r5 & 1)) goto label_0x0ae54c;
    r6 = [isUnderUserHomeVC parentViewController];
    if (r6) goto label_0x0ae4c0;

label_0x0ae524: ;
    goto label_0x0ae554;

label_0x0ae52c: ;
    if (isUnderUserHomeVC == r4) goto label_0x0ae540;
    r7 = hook_or_fn_0x0bc53c(r6);
    goto label_0x0ae544;

label_0x0ae540: ;
    goto label_0x0ae550;

label_0x0ae54c: ;
    return 1;

label_0x0ae4c0: ;
label_0x0ae544: ;
label_0x0ae550: ;
label_0x0ae554: ;
    return (BOOL)DYVal();
}

// [0x0ae568..0x0ae648]
- (id)findChildVCOfClassName:(id)findChildVCOfClassName underVC:(id)underVC depth:(NSInteger)depth {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8;
    DYVal local_0x0, local_0x48;
    DYVal stack_chk_guard, v30, v8;
    if (!underVC) goto label_0x0ae628;
    if (((depth >> 63) & 1)) goto label_0x0ae628;
    r1 = [underVC class];
    r2 = DY_SDK_CALL(NSStringFromClass, r1, v30, findChildVCOfClassName, underVC);
    r3 = [(id)r2 isEqualToString:findChildVCOfClassName];
    if (!r3) goto label_0x0ae5bc;
    goto label_0x0ae628;
    r4 = [underVC childViewControllers];
    r5 = [(id)r4 countByEnumeratingWithState:&local_0x0 objects:&local_0x48 count:16];
    if (!r5) goto label_0x0ae618;

label_0x0ae5dc: ;
    if ((*v8) == (*(*stack_chk_guard))) goto label_0x0ae5ec;
    r6 = DY_SDK_CALL(objc_enumerationMutation, r4);
    r7 = [self findChildVCOfClassName:findChildVCOfClassName underVC:(*v8)[0] depth:(depth - 1)];
    if (r7) goto label_0x0ae624;
    if ((0 + 1) < r5) goto label_0x0ae5e0;
    r8 = [(id)r4 countByEnumeratingWithState:&local_0x0 objects:&local_0x48 count:16];
    if (r8) goto label_0x0ae5dc;
    goto label_0x0ae628;
    if ((*stack_chk_guard) != (*v8)) goto label_0x0ae644;
    return r4;

label_0x0ae644: ;

label_0x0ae5bc: ;
label_0x0ae5e0: ;
label_0x0ae5ec: ;
label_0x0ae618: ;
label_0x0ae624: ;
label_0x0ae628: ;
    return (id)DYVal();
}

// [0x0ae648..0x0ae72c]
- (id)findSubviewOfClassNameContaining:(id)findSubviewOfClassNameContaining inView:(id)inView depth:(NSInteger)depth {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8;
    DYVal local_0x0, local_0x48;
    DYVal stack_chk_guard, v30, v8;
    if (!inView) goto label_0x0ae70c;
    if (((depth >> 63) & 1)) goto label_0x0ae70c;
    r1 = [inView class];
    r2 = DY_SDK_CALL(NSStringFromClass, r1, v30, findSubviewOfClassNameContaining, inView);
    r3 = [(id)r2 containsString:findSubviewOfClassNameContaining];
    if (!r3) goto label_0x0ae6a0;
    goto label_0x0ae70c;
    r4 = inView.subviews;
    r5 = [(id)r4 countByEnumeratingWithState:&local_0x0 objects:&local_0x48 count:16];
    if (!r5) goto label_0x0ae6fc;

label_0x0ae6c0: ;
    if ((*v8) == (*(*stack_chk_guard))) goto label_0x0ae6d0;
    r6 = DY_SDK_CALL(objc_enumerationMutation, r4);
    r7 = [self findSubviewOfClassNameContaining:findSubviewOfClassNameContaining inView:(*v8)[0] depth:(depth - 1)];
    if (r7) goto label_0x0ae708;
    if ((0 + 1) < r5) goto label_0x0ae6c4;
    r8 = [(id)r4 countByEnumeratingWithState:&local_0x0 objects:&local_0x48 count:16];
    if (r8) goto label_0x0ae6c0;
    goto label_0x0ae70c;
    if ((*stack_chk_guard) != (*v8)) goto label_0x0ae728;
    return r4;

label_0x0ae728: ;

label_0x0ae6a0: ;
label_0x0ae6c4: ;
label_0x0ae6d0: ;
label_0x0ae6fc: ;
label_0x0ae708: ;
label_0x0ae70c: ;
    return (id)DYVal();
}

// [0x0ae72c..0x0ae844]
- (BOOL)isMyProfileHeaderVC:(id)isMyProfileHeaderVC {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11;
    if (!isMyProfileHeaderVC) goto label_0x0ae764;
    r1 = [self isUnderUserHomeVC:isMyProfileHeaderVC];
    if (!r1) goto label_0x0ae76c;
    r2 = [self setHeaderContainerVC:isMyProfileHeaderVC];
    goto label_0x0ae834;

label_0x0ae764: ;
    goto label_0x0ae834;

label_0x0ae76c: ;
    r3 = [0 userHomeVC];
    if (!r3) goto label_0x0ae81c;
    r4 = [TKKSRuntime safeObjectFrom:r3 selectors:@[@"tabListViewController", @"currentTabListViewController"]];
    r5 = [TKKSRuntime safeObjectFrom:r4 selectors:@[@"headerViewController"]];
    if (r5 == isMyProfileHeaderVC) goto label_0x0ae80c;
    r6 = [(id)r3 isViewLoaded];
    if (!r6) goto label_0x0ae824;
    r7 = [isMyProfileHeaderVC isViewLoaded];
    if (!r7) goto label_0x0ae824;
    r8 = isMyProfileHeaderVC.view;
    r9 = [(id)r3 view];
    r10 = [(id)r8 isDescendantOfView:r9];
    if (!r10) goto label_0x0ae824;
    r11 = [0 setHeaderContainerVC:isMyProfileHeaderVC];
    goto label_0x0ae828;

label_0x0ae81c: ;
    goto label_0x0ae830;

label_0x0ae824: ;
    return 0;

label_0x0ae80c: ;
label_0x0ae828: ;
label_0x0ae830: ;
label_0x0ae834: ;
    return (BOOL)DYVal();
}

// [0x0ae844..0x0ae918]
- (BOOL)isMySegmentView:(id)isMySegmentView {
    DYVal r1, r2, r3, r4, r5;
    if (!isMySegmentView) goto label_0x0ae8f0;
    r1 = [self mySegmentView];
    if (isMySegmentView == r1) goto label_0x0ae8f8;
    r2 = [self userHomeVC];
    if (!r2) goto label_0x0ae900;
    r3 = [TKKSRuntime safeObjectFrom:r2 selectors:@[@"tabListViewController", @"currentTabListViewController"]];
    r4 = [TKKSRuntime safeObjectFrom:r3 selectors:@[@"segmentView"]];
    if (r4 != isMySegmentView) goto label_0x0ae8e4;
    r5 = [self setMySegmentView:r4];
    goto label_0x0ae904;

label_0x0ae8f0: ;
    goto label_0x0ae908;

label_0x0ae8f8: ;
    goto label_0x0ae908;

label_0x0ae900: ;
    return 0;

label_0x0ae8e4: ;
label_0x0ae904: ;
label_0x0ae908: ;
    return (BOOL)DYVal();
}

// [0x0ae918..0x0ae984]
- (void)scheduleRefreshUI {
    DYVal r1, r2, r3, r4, r5;
    DYVal local_0x0;
    DYVal v29;
    r1 = [self enforceNativeSilenceDuringScroll];
    r2 = [self refreshScheduled];
    if ((r2 & 1)) goto label_0x0ae97c;
    r3 = [self setRefreshScheduled:1];
    *(v29 - 0x18) = /* weak */ self;
    r4 = DY_SDK_CALL(dispatch_time, 0, 0x1c9c380, 1);
    r5 = DY_SDK_CALL(dispatch_after, r4, dispatch_main_q, &local_0x0);

label_0x0ae97c: ;
    return;
}

// [0x0ae984..0x0ae9fc]
- (id)profilePagerTabHelperForList:(id)profilePagerTabHelperForList {
    DYVal r1, r2, r3, r4;
    r1 = [TKKSRuntime safeObjectFrom:profilePagerTabHelperForList selectors:@[@"dataSource"]];
    r2 = DY_SDK_CALL(NSSelectorFromString, @"tabListItemForTabListViewController:atIndex:", profilePagerTabHelperForList, @[@"dataSource"]);
    r3 = DY_SDK_CALL(objc_opt_respondsToSelector, r1, r2, profilePagerTabHelperForList, @[@"dataSource"]);
    if (!(r3 & 1)) goto label_0x0ae9e8;
    r4 = [TKKSRuntime safeObjectFrom:r1 selectors:@[@"tabHelper"]];
    goto label_0x0ae9ec;

label_0x0ae9e8: ;
    return 0;

label_0x0ae9ec: ;
    return (id)DYVal();
}

// [0x0ae9fc..0x0aea80]
- (BOOL)hasMappedProfileTabs {
    DYVal r1, r2, r3, r4, r5;
    r1 = [TKKSConfig shared];
    r2 = [(id)r1 profileGlassEnabled];
    if (!r2) goto label_0x0aea60;
    r3 = [self mappedProfileTabList];
    if (!r3) goto label_0x0aea68;
    r4 = [self visibleProfileTabTypes];
    r5 = [(id)r4 count];
    goto label_0x0aea6c;

label_0x0aea60: ;
    goto label_0x0aea70;

label_0x0aea68: ;
    return 0;

label_0x0aea6c: ;
label_0x0aea70: ;
    return (BOOL)DYVal();
}

// [0x0aea80..0x0aec20]
- (id)urlStringFromAWEURLModel:(id)urlStringFromAWEURLModel {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12, r13, r14, r15, r16;
    DYVal r17, r18, r19, r20, r21, r22;
    DYVal local_0x0, local_0x48;
    DYVal stack_chk_guard, v8;
    if (!urlStringFromAWEURLModel) goto label_0x0aeb50;
    r1 = [NSString class];
    r2 = DY_SDK_CALL(objc_opt_isKindOfClass, urlStringFromAWEURLModel, r1, urlStringFromAWEURLModel);
    if (!(r2 & 1)) goto label_0x0aeabc;
    goto label_0x0aec04;

label_0x0aeabc: ;
    r3 = [NSURL class];
    r4 = DY_SDK_CALL(objc_opt_isKindOfClass, urlStringFromAWEURLModel, r3);
    if (!(r4 & 1)) goto label_0x0aeae4;
    r5 = [urlStringFromAWEURLModel absoluteString];
    goto label_0x0aec04;

label_0x0aeae4: ;
    r6 = [NSArray class];
    r7 = DY_SDK_CALL(objc_opt_isKindOfClass, urlStringFromAWEURLModel, r6);
    if (!(r7 & 1)) goto label_0x0aeb58;
    r8 = [urlStringFromAWEURLModel countByEnumeratingWithState:&local_0x0 objects:&local_0x48 count:16];
    if (!r8) goto label_0x0aeb4c;

label_0x0aeb0c: ;
    if ((*v8) == (*v8)) goto label_0x0aeb1c;
    r9 = DY_SDK_CALL(objc_enumerationMutation, urlStringFromAWEURLModel);
    r10 = [self urlStringFromAWEURLModel:(*v8)[0]];
    r11 = [(id)r10 length];
    if (r11) goto label_0x0aebc8;
    if ((0 + 1) < r8) goto label_0x0aeb10;
    r12 = [urlStringFromAWEURLModel countByEnumeratingWithState:&local_0x0 objects:&local_0x48 count:16];
    if (r12) goto label_0x0aeb0c;

label_0x0aeb50: ;
    goto label_0x0aec04;
    r13 = [TKKSRuntime safeObjectFrom:urlStringFromAWEURLModel selectors:@[@"originURLList", @"URLList", @"urlList"]];
    r14 = [r12[0xc48] class];
    r15 = DY_SDK_CALL(objc_opt_isKindOfClass, r13, r14, urlStringFromAWEURLModel, @[@"originURLList", @"URLList", @"urlList"]);
    if (!(r15 & 1)) goto label_0x0aebc0;
    r16 = [(id)r13 count];
    if (!r16) goto label_0x0aebc0;
    r17 = [(id)r13 firstObject];
    r18 = [0[0xb88] class];
    r19 = DY_SDK_CALL(objc_opt_isKindOfClass, r17, r18, urlStringFromAWEURLModel, @[@"originURLList", @"URLList", @"urlList"]);
    if (!(r19 & 1)) goto label_0x0aebd0;
    goto label_0x0aebf8;

label_0x0aebc0: ;
    goto label_0x0aebfc;

label_0x0aebc8: ;
    goto label_0x0aec00;
    r20 = [(*v8)[0xf68] class];
    r21 = DY_SDK_CALL(objc_opt_isKindOfClass, r17, r20);
    if (!(r21 & 1)) goto label_0x0aebf4;
    r22 = [(id)r17 absoluteString];
    goto label_0x0aebf8;

label_0x0aebf4: ;

label_0x0aebfc: ;

label_0x0aec00: ;
    if ((*stack_chk_guard) != v8) goto label_0x0aec1c;
    return 0;

label_0x0aec1c: ;

label_0x0aeb10: ;
label_0x0aeb1c: ;
label_0x0aeb4c: ;
label_0x0aeb58: ;
label_0x0aebd0: ;
label_0x0aebf8: ;
label_0x0aec04: ;
    return (id)DYVal();
}

// [0x0aec20..0x0aecb4]
- (id)formatCountNumber:(NSInteger)formatCountNumber {
    DYVal r1;
    DYVal v0, v2;
    if (formatCountNumber < 0x5f5e100) goto label_0x0aec64;
    goto label_0x0aeca0;

label_0x0aec64: ;
    if (v2 < 0x2710) goto label_0x0aec94;
    goto label_0x0aeca0;

label_0x0aec94: ;

label_0x0aeca0: ;
    r1 = [(id)v0 stringWithFormat:v2];
    return r1;
}

// [0x0aecb4..0x0aedb4]
- (NSInteger)extractDigitsFromView:(id)extractDigitsFromView {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12, r13;
    DYVal local_0x0, local_0x48;
    DYVal stack_chk_guard, v0, v8;
    if (!extractDigitsFromView) goto label_0x0aed88;
    r1 = [UIButton class];
    r2 = DY_SDK_CALL(objc_opt_isKindOfClass, extractDigitsFromView, r1, extractDigitsFromView);
    if (!(r2 & 1)) goto label_0x0aed00;
    r3 = [extractDigitsFromView currentTitle];
    r4 = [self firstIntegerInString:r3];
    if (r4 > 0) goto label_0x0aed98;
    r5 = [UILabel class];
    r6 = DY_SDK_CALL(objc_opt_isKindOfClass, extractDigitsFromView, r5, r3);
    if (!(r6 & 1)) goto label_0x0aed30;
    r7 = [extractDigitsFromView text];
    r8 = [self firstIntegerInString:r7];
    if (r8 > 0) goto label_0x0aed98;
    r9 = extractDigitsFromView.subviews;
    r10 = [(id)r9 countByEnumeratingWithState:&local_0x0 objects:&local_0x48 count:16];
    if (!r10) goto label_0x0aed80;

label_0x0aed4c: ;
    if ((*v8) == @selector(iconOnlyMode)) goto label_0x0aed5c;
    r11 = DY_SDK_CALL(objc_enumerationMutation, r9);
    r12 = [self extractDigitsFromView:(*v8)[0]];
    if (r12 > 0) goto label_0x0aed90;
    if ((0 + 1) < r10) goto label_0x0aed50;
    r13 = [(id)r9 countByEnumeratingWithState:&local_0x0 objects:&local_0x48 count:16];
    if (r13) goto label_0x0aed4c;

label_0x0aed80: ;
    goto label_0x0aed94;

label_0x0aed88: ;
    goto label_0x0aed98;

label_0x0aed90: ;
    if ((*stack_chk_guard) != v8) goto label_0x0aedb0;
    return v0;

label_0x0aedb0: ;

label_0x0aed00: ;
label_0x0aed30: ;
label_0x0aed50: ;
label_0x0aed5c: ;
label_0x0aed94: ;
label_0x0aed98: ;
    return (NSInteger)DYVal();
}

// [0x0aedb4..0x0aee48]
- (NSInteger)firstIntegerInString:(id)firstIntegerInString {
    DYVal r1, r2, r3, r4, r5;
    DYVal local_0x8;
    r1 = firstIntegerInString.length;
    if (!r1) goto label_0x0aee34;
    r2 = [NSCharacterSet decimalDigitCharacterSet];
    r3 = [NSScanner scannerWithString:firstIntegerInString];
    r4 = [(id)r3 scanUpToCharactersFromSet:r2 intoString:0];
    r5 = [(id)r3 scanInteger:&local_0x8];
    goto label_0x0aee38;

label_0x0aee34: ;
    return 0;

label_0x0aee38: ;
    return (NSInteger)DYVal();
}

// [0x0aee48..0x0af954]
- (id)buildSnapshot {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12, r13, r14, r15, r16;
    DYVal r17, r18, r19, r20, r21, r22, r23, r24, r25, r26, r27, r28, r29, r30, r31, r32;
    DYVal r33, r34, r35, r36, r37, r38, r39, r40, r41, r42, r43, r44, r45, r46, r47, r48;
    DYVal r49, r50, r51, r52, r53, r54, r55, r56, r57, r58, r59, r60, r61, r62, r63, r64;
    DYVal r65, r66, r67, r68, r69, r70, r71, r72, r73, r74, r75, r76, r77, r78, r79, r80;
    DYVal r81, r82, r83, r84, r85, r86, r87, r88, r89, r90, r91, r92, r93, r94, r95, r96;
    DYVal r97, r98, r99, r100, r101, r102, r103, r104, r105, r106, r107, r108, r109, r110, r111, r112;
    DYVal r113, r114, r115, r116, r117, r118, r119, r120, r121, r122, r123, r124, r125, r126;
    DYVal local_0x70, local_0xb8, local_0xc0;
    DYVal stack_chk_guard, v2, v8;
    r1 = [self userHomeVC];
    r2 = [TKKSRuntime safeObjectFrom:r1 selectors:@[@"userModel"]];
    if (r2) goto label_0x0aeeec;
    r3 = [self headerContainerVC];
    if (!r3) goto label_0x0aeee8;
    r4 = [self headerContainerVC];
    r5 = [TKKSRuntime safeObjectFrom:r4 selectors:@[@"user"]];
    goto label_0x0aeeec;

label_0x0aeee8: ;

label_0x0aeeec: ;
    r6 = [[TKKSProfileSnapshot alloc] init];
    r7 = [TKKSRuntime safeStringFrom:0 selectors:@[@"nickname"]];
    r8 = [(id)r6 setNickname:((r7 == 0) ? @"抖音用户" : r7)];
    r9 = [TKKSRuntime safeStringFrom:0 selectors:@[@"customID", @"uniqueID"]];
    r10 = [TKKSRuntime safeStringFrom:0 selectors:@[@"shortID"]];
    r11 = [(id)r9 length];
    r12 = [(id)r6 setDouyinID:((r11 == 0) ? ((r10 == 0) ? @"" : r10) : r9)];
    r13 = [TKKSRuntime safeStringFrom:0 selectors:@[@"signature", @"profileSignature"]];
    if (!r13) goto label_0x0aefe4;
    r14 = [NSCharacterSet whitespaceAndNewlineCharacterSet];
    r15 = [(id)r13 stringByTrimmingCharactersInSet:r14];
    r16 = [(id)r15 length];
    if (!r16) goto label_0x0af344;
    r17 = [(id)r6 setSignature:r13];
    r18 = [TKKSRuntime safeObjectFrom:0 selectors:@[@"signatureExtra"]];
    r19 = [(id)r13 length];
    if (!r19) goto label_0x0af324;
    r20 = [NSArray class];
    r21 = DY_SDK_CALL(objc_opt_isKindOfClass, r18, r20, 0, @[@"signatureExtra"]);
    if (!(r21 & 1)) goto label_0x0af324;
    r22 = [NSMutableDictionary dictionary];
    r23 = [NSCharacterSet characterSetWithCharactersInString:@"0123456789"];
    r24 = [(id)r23 invertedSet];
    r25 = [(id)r18 countByEnumeratingWithState:&local_0x70 objects:&local_0xc0 count:16];
    if (!r25) goto label_0x0af2fc;

label_0x0af0bc: ;
    if ((*v8) == @selector(iconOnlyMode)) goto label_0x0af0cc;
    r26 = DY_SDK_CALL(objc_enumerationMutation, r18);

label_0x0af0cc: ;
    r27 = [TKKSRuntime safeIntegerFrom:v8[0] selectors:@[@"type"] defaultValue:-1];
    if (!r27) goto label_0x0af0f0;
    if ((0 + 1) < r25) goto label_0x0af0c0;
    goto label_0x0af2e8;
    r28 = [TKKSRuntime safeIntegerFrom:v8[0] selectors:@[@"start"] defaultValue:-1];
    r29 = [TKKSRuntime safeIntegerFrom:v8[0] selectors:@[@"end"] defaultValue:-1];
    if (((r28 >> 63) & 1)) goto label_0x0af0e4;
    if ((0 + 1) <= r25) goto label_0x0af0e4;
    r30 = [(id)r13 length];
    if (r29 hi r30) goto label_0x0af0e4;
    r31 = [TKKSRuntime safeStringFrom:v8[0] selectors:@[@"userId"]];
    r32 = [TKKSRuntime safeStringFrom:v8[0] selectors:@[@"secUserID"]];
    r33 = [(id)r31 length];
    if (!r33) goto label_0x0af1a4;
    r34 = [(id)r31 isEqualToString:@"0"];
    if ((r34 & 1)) goto label_0x0af1a4;
    r35 = [(id)r31 rangeOfCharacterFromSet:r24];
    if (r35 != 9223372036854775807) goto label_0x0af1a4;
    goto label_0x0af1b0;
    r36 = [(id)r32 length];
    if (!r36) goto label_0x0af2d8;

label_0x0af1b0: ;
    r37 = [[NSURLComponents alloc] init];
    r38 = [(id)r37 setScheme:@"aweme"];
    r39 = [(id)r37 setHost:@"user"];
    if (!0) goto label_0x0af208;
    r40 = [@"/profile/" stringByAppendingString:r31];

label_0x0af208: ;
    r41 = [(id)r37 setPath:v2];
    if (!0) goto label_0x0af218;
    r42 = [(id)r32 length];
    if (!r42) goto label_0x0af274;
    r43 = [NSURLQueryItem queryItemWithName:@"sec_uid" value:r32];
    r44 = [NSArray arrayWithObjects:&local_0xb8 count:1];
    r45 = [(id)r37 setQueryItems:r44];

label_0x0af274: ;
    r46 = [(id)r37 URL];
    if (!r46) goto label_0x0af2d0;
    r47 = [(id)r37 URL];
    r48 = [NSValue valueWithRange:r28];
    r49 = [(id)r22 setObject:r47 forKeyedSubscript:r48];
    goto label_0x0af0e4;

label_0x0af2e8: ;
    r50 = [(id)r18 countByEnumeratingWithState:&local_0x70 objects:&local_0xc0 count:16];
    if (r50) goto label_0x0af0bc;
    r51 = [(id)r22 copy];
    goto label_0x0af328;
    r52 = [(id)r6 setSignatureLinks:NSDictionary0__struct];
    goto label_0x0af360;

label_0x0af344: ;
    r53 = [(id)r6 setSignature:@""];
    r54 = [(id)r6 setSignatureLinks:NSDictionary0__struct];

label_0x0af360: ;
    r55 = [TKKSRuntime safeBoolFrom:0 selectors:@[@"hideLocation"] defaultValue:0];
    r56 = [NSCharacterSet whitespaceAndNewlineCharacterSet];
    r57 = [TKKSRuntime safeStringFrom:0 selectors:@[@"city"]];
    r58 = [(id)r57 stringByTrimmingCharactersInSet:r56];
    r59 = [TKKSRuntime safeStringFrom:0 selectors:@[@"district"]];
    r60 = [(id)r59 stringByTrimmingCharactersInSet:r56];
    r61 = [TKKSRuntime safeStringFrom:0 selectors:@[@"province"]];
    r62 = [(id)r61 stringByTrimmingCharactersInSet:r56];
    r63 = [TKKSRuntime safeStringFrom:0 selectors:@[@"country", @"countryName"]];
    r64 = [(id)r63 stringByTrimmingCharactersInSet:r56];
    r65 = [TKKSRuntime safeStringFrom:0 selectors:@[@"displayLocation", @"location"]];
    r66 = [(id)r65 stringByTrimmingCharactersInSet:r56];
    r67 = [NSMutableArray array];
    if ((r55 & 1)) goto label_0x0af58c;
    r68 = [(id)r62 length];
    if (r68) goto label_0x0af4b4;
    r69 = [(id)r58 length];
    if (!r69) goto label_0x0af540;

label_0x0af4b4: ;
    r70 = [(id)r64 length];
    if (!r70) goto label_0x0af558;
    if (!1) goto label_0x0af550;
    r71 = [(id)r64 length];
    if (!r71) goto label_0x0af54c;
    r72 = [(id)r64 isEqualToString:@"中国"];
    if ((r72 & 1)) goto label_0x0af538;
    r73 = [(id)r64 isEqualToString:@"中国大陆"];
    if ((r73 & 1)) goto label_0x0af538;
    r74 = [(id)r64 isEqualToString:@"中国内地"];
    if ((r74 & 1)) goto label_0x0af538;
    r75 = [(id)r64 isEqualToString:@"中华人民共和国"];
    if ((r75 & 1)) goto label_0x0af538;
    r76 = [(id)r64 lowercaseString];
    r77 = [(id)r76 isEqualToString:@"china"];
    if (!(r77 & 1)) goto label_0x0af934;
    goto label_0x0af558;
    r78 = [(id)r60 length];
    goto label_0x0af4b8;
    r79 = hook_or_fn_0x0c1330(r67, r64, @"china");
    r80 = hook_or_fn_0x0c1330(r67, r62, @"china");
    r81 = hook_or_fn_0x0c1330(r67, r58, @"china");
    r82 = hook_or_fn_0x0c1330(r67, r60, @"china");
    r83 = [(id)r67 count];
    if (r83) goto label_0x0af58c;
    r84 = [(id)r66 length];
    if (!r84) goto label_0x0af58c;
    r85 = [(id)r67 addObject:r66];
    r86 = [(id)r67 count];
    if (r86) goto label_0x0af628;
    r87 = [TKKSRuntime safeStringFrom:0 selectors:@[@"ipLocation", @"iplocation"]];
    r88 = [(id)r87 stringByTrimmingCharactersInSet:r56];
    r89 = [(id)r88 length];
    if (!r89) goto label_0x0af624;
    r90 = [(id)r88 containsString:@"IP"];
    if ((r90 & 1)) goto label_0x0af5ec;
    r91 = [(id)r88 containsString:@"属地"];
    if (!r91) goto label_0x0af5f8;
    goto label_0x0af61c;

label_0x0af5f8: ;
    r92 = [NSString stringWithFormat:@"IP：%@"];
    r93 = [(id)r67 addObject:r92];

label_0x0af628: ;
    r94 = [(id)r67 componentsJoinedByString:@" · "];
    r95 = [(id)r6 setLocationText:r94];
    r96 = [TKKSRuntime safeObjectFrom:0 selectors:@[@"avatarLarger", @"avatar300", @"avatarMedium", @"avatarThumb"]];
    r97 = [self urlStringFromAWEURLModel:r96];
    r98 = [(id)r6 setAvatarURL:r97];
    r99 = [TKKSRuntime safeObjectFrom:0 selectors:@[@"profileCover", @"whiteProfileCover"]];
    r100 = [self urlStringFromAWEURLModel:r99];
    r101 = [(id)r6 setCoverURL:r100];
    r102 = [TKKSRuntime safeStringFrom:0 selectors:@[@"totalFavoriteStr"]];
    r103 = [TKKSRuntime safeIntegerFrom:0 selectors:@[@"favoritedCount"] defaultValue:0];
    r104 = [(id)r102 length];
    if (r104) goto label_0x0af730;
    r105 = [self formatCountNumber:r103];
    r106 = [(id)r6 setPraiseText:r105];
    if (r104) goto label_0x0af744;

label_0x0af744: ;
    r107 = [self mutualComponent];
    r108 = [TKKSRuntime safeIntegerFrom:r107 selectors:@[@"mutualCount"] defaultValue:-1];
    if (!((r108 >> 63) & 1)) goto label_0x0af79c;
    r109 = [TKKSRuntime safeIntegerFrom:0 selectors:@[@"friendsCount", @"friendCount"] defaultValue:0];
    r110 = [self formatCountNumber:r109];
    r111 = [(id)r6 setMutualText:r110];
    r112 = [TKKSRuntime safeIntegerFrom:0 selectors:@[@"followingCount"] defaultValue:0];
    r113 = [self formatCountNumber:r112];
    r114 = [(id)r6 setFollowingText:r113];
    r115 = [TKKSRuntime safeStringFrom:0 selectors:@[@"followerCountStr", @"allFollowersCountStr"]];
    r116 = [TKKSRuntime safeIntegerFrom:0 selectors:@[@"followerCount"] defaultValue:0];
    r117 = [(id)r115 length];
    if (r117) goto label_0x0af844;
    r118 = [self formatCountNumber:r116];

label_0x0af844: ;
    r119 = [(id)r6 setFollowerText:r118];
    if (r117) goto label_0x0af858;
    r120 = [TKKSRuntime safeIntegerFrom:0 selectors:@[@"profileVisitorCount"] defaultValue:0];
    if (r120 > 0) goto label_0x0af8d0;
    r121 = [self visitorItemController];
    if (!r121) goto label_0x0af8d0;
    r122 = [self visitorItemController];
    r123 = [TKKSRuntime safeObjectFrom:r122 selectors:@[@"visitorButton"]];
    r124 = [self extractDigitsFromView:r123];

label_0x0af8d0: ;
    r125 = [(id)r6 setVisitorCount:v2];
    if ((*stack_chk_guard) != v8) goto label_0x0af950;
    return r6;

label_0x0af934: ;
    r126 = [(id)r102 isEqualToString:@"cn"];
    if (!(r126 & 1)) goto label_0x0af550;
    goto label_0x0af558;

label_0x0af950: ;

label_0x0aefe4: ;
label_0x0af0c0: ;
label_0x0af0e4: ;
label_0x0af0f0: ;
label_0x0af1a4: ;
label_0x0af218: ;
label_0x0af2d0: ;
label_0x0af2d8: ;
label_0x0af2fc: ;
label_0x0af324: ;
label_0x0af328: ;
label_0x0af4b8: ;
label_0x0af538: ;
label_0x0af540: ;
label_0x0af54c: ;
label_0x0af550: ;
label_0x0af558: ;
label_0x0af58c: ;
label_0x0af5ec: ;
label_0x0af61c: ;
label_0x0af624: ;
label_0x0af730: ;
label_0x0af79c: ;
label_0x0af858: ;
    return (id)DYVal();
}

// [0x0af954..0x0afa34]
- (void)prepareProfileHeader {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12, r13, r14;
    double d0 = 0.0, d1 = 0.0, d2 = 0.0, d3 = 0.0;
    r1 = [self editorialHeaderView];
    if (r1) goto label_0x0af9d0;
    r2 = [[TKKSProfileEditorialHeaderView alloc] initWithFrame:CGRectMake(d0, d1, d2, d3)];
    r3 = [self setEditorialHeaderView:r2];
    r4 = [self editorialHeaderView];
    r5 = [(id)r4 setTag:0xbdf77];
    r6 = [self editorialHeaderView];
    r7 = [(id)r6 setDelegate:self];
    r8 = [TKKSConfig shared];
    r9 = [(id)r8 profileMode];
    r10 = [self editorialHeaderView];
    r11 = [(id)r10 setProfileMode:r9];
    r12 = [(id)r8 visibleProfileComponents];
    r13 = [self editorialHeaderView];
    r14 = [(id)r13 setVisibleComponents:r12];
    return;

label_0x0af9d0: ;
    return;
}

// [0x0afa34..0x0afbcc]
- (double)editorialHeaderHeightForVC:(id)editorialHeaderHeightForVC {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12, r13, r14, r15, r16;
    DYVal r17, r18, r19, r20;
    DYVal v2, v3;
    double d0 = 0.0, d8 = 0.0;
    r1 = [self prepareProfileHeader];
    r2 = [self lastSnapshot];
    if (!r2) goto label_0x0afa78;
    goto label_0x0afa8c;

label_0x0afa78: ;
    r3 = [self buildSnapshot];
    r4 = [self editorialHeaderView];
    r5 = [(id)r4 applySnapshot:r3];
    r6 = [editorialHeaderHeightForVC isViewLoaded];
    if (!(r6 & 1)) goto label_0x0afacc;
    r7 = editorialHeaderHeightForVC.view;
    goto label_0x0afadc;

label_0x0afacc: ;
    r8 = UIScreen.mainScreen;
    r9 = [(id)r8 bounds];
    if (d8 <= 100) goto label_0x0afb04;
    r10 = UIScreen.mainScreen;
    r11 = [(id)r10 bounds];
    r12 = [editorialHeaderHeightForVC isViewLoaded];
    if (!r12) goto label_0x0afb28;
    r13 = editorialHeaderHeightForVC.view;
    goto label_0x0afb68;

label_0x0afb28: ;
    r14 = [self userHomeVC];
    r15 = [(id)r14 isViewLoaded];
    if (!r15) goto label_0x0afb70;
    r16 = [self userHomeVC];
    r17 = [(id)r16 view];

label_0x0afb68: ;
    goto label_0x0afb78;

label_0x0afb70: ;

label_0x0afb78: ;
    r18 = hook_or_fn_0x0c0bbc(0);
    if (!0) goto label_0x0afb90;

label_0x0afb90: ;
    r19 = [self editorialHeaderView];
    r20 = [(id)r19 preferredHeightForWidth:v2 safeAreaTop:v3];
    return d0;

label_0x0afa8c: ;
label_0x0afadc: ;
label_0x0afb04: ;
    return (double)DYVal();
}

// [0x0afbcc..0x0afbe4]
- (double)reportedNativeHeaderHeightForVC:(id)reportedNativeHeaderHeightForVC {
    DYVal r1;
    r1 = [self editorialHeaderHeightForVC:reportedNativeHeaderHeightForVC];
    return (reportedNativeHeaderHeightForVC + 16);
}

// [0x0afbe4..0x0afca0]
- (BOOL)isViewInMyProfileHome:(id)isViewInMyProfileHome {
    DYVal r1, r2, r3, r4, r5, r6, r7;
    if (!isViewInMyProfileHome) goto label_0x0afc74;
    r1 = [TKKSConfig shared];
    r2 = [(id)r1 profileGlassEnabled];
    if (!r2) goto label_0x0afc74;
    r3 = [self userHomeVC];
    if (!r3) goto label_0x0afc7c;
    r4 = [(id)r3 isViewLoaded];
    if (!r4) goto label_0x0afc7c;
    r5 = [(id)r3 view];
    if (isViewInMyProfileHome == r5) goto label_0x0afc84;
    r6 = [(id)r3 view];
    r7 = [isViewInMyProfileHome isDescendantOfView:r6];
    goto label_0x0afc88;

label_0x0afc74: ;
    goto label_0x0afc90;

label_0x0afc7c: ;
    goto label_0x0afc8c;

label_0x0afc84: ;
    return 0;

label_0x0afc88: ;
label_0x0afc8c: ;
label_0x0afc90: ;
    return (BOOL)DYVal();
}

// [0x0afca0..0x0afd4c]
- (BOOL)isViewOnMenuPassthroughBranch:(id)isViewOnMenuPassthroughBranch {
    DYVal r1, r2, r3, r4, r5, r6, r7;
    if (!isViewOnMenuPassthroughBranch) goto label_0x0afcf0;
    r1 = [self cachedSideBarEntranceView];
    if (!r1) goto label_0x0afcf8;
    if (isViewOnMenuPassthroughBranch == r1) goto label_0x0afce8;
    r2 = [(id)r1 isDescendantOfView:isViewOnMenuPassthroughBranch];
    if ((r2 & 1)) goto label_0x0afce8;
    r3 = [isViewOnMenuPassthroughBranch isDescendantOfView:r1];
    if (!(r3 & 1)) goto label_0x0afcf8;

label_0x0afce8: ;
    goto label_0x0afd38;

label_0x0afcf0: ;
    goto label_0x0afd3c;
    r4 = [isViewOnMenuPassthroughBranch class];
    r5 = DY_SDK_CALL(NSStringFromClass, r4);
    r6 = [(id)r5 containsString:@"AWELeftSideBarEntranceView"];
    if (!(r6 & 1)) goto label_0x0afd24;
    goto label_0x0afd34;

label_0x0afd24: ;
    r7 = [(id)r5 containsString:@"AWEUserHomeMoreButton"];
    return r7;

label_0x0afcf8: ;
label_0x0afd34: ;
label_0x0afd38: ;
label_0x0afd3c: ;
    return (BOOL)DYVal();
}

// [0x0afd4c..0x0aff1c]
- (void)dynamicallySilenceNavViewClassIfNeeded:(id)dynamicallySilenceNavViewClassIfNeeded {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12, r13, r14, r15, r16;
    DYVal r17, r18, r19;
    DYVal local_0x0, local_0x28, local_0x48, local_0x70;
    DYVal v30;
    if (!dynamicallySilenceNavViewClassIfNeeded) goto label_0x0afef0;
    r1 = [dynamicallySilenceNavViewClassIfNeeded class];
    if (!r1) goto label_0x0afef0;
    r2 = [UIView class];
    if (r1 == r2) goto label_0x0afef0;
    r3 = [UIControl class];
    if (r1 == r3) goto label_0x0afef0;
    r4 = [UIButton class];
    if (r1 == r4) goto label_0x0afef0;
    r5 = DY_SDK_CALL(NSStringFromClass, r1, v30, dynamicallySilenceNavViewClassIfNeeded);
    r6 = [(id)r5 length];
    if (!r6) goto label_0x0afeec;
    r7 = [self hookedNavViewClasses];
    r8 = [(id)r7 containsObject:r5];
    if ((r8 & 1)) goto label_0x0afeec;
    r9 = [(id)r5 containsString:@"AWELeftSideBarEntranceView"];
    if ((r9 & 1)) goto label_0x0afeec;
    r10 = [(id)r5 containsString:@"AWEUserHomeMoreButton"];
    if ((r10 & 1)) goto label_0x0afeec;
    r11 = [self hookedNavViewClasses];
    r12 = [(id)r11 addObject:r5];
    r13 = [TKKSRuntime hookInstanceMethod:r1 selector:@selector(setAlpha:) withBlock:&local_0x48];
    *(&local_0x70 + 0x18) = r13;
    r14 = [TKKSRuntime hookInstanceMethod:r1 selector:@selector(setHidden:) withBlock:&local_0x0];
    *(&local_0x28 + 0x18) = r14;
    r15 = __Block_object_dispose(&local_0x28, 8, r1, @selector(setHidden:));
    r16 = __Block_object_dispose(&local_0x70, 8, r1, @selector(setHidden:));
    return;
    r17 = __Block_object_dispose(&local_0x28, 8, r1, @selector(setHidden:));
    goto label_0x0aff10;

label_0x0aff10: ;
    r18 = __Block_object_dispose(&local_0x70, 8);
    r19 = __Unwind_Resume(r17, 8);

label_0x0afeec: ;
label_0x0afef0: ;
    return;
}

// [0x0aff1c..0x0b0018]
- (void)enforceNativeSilenceDuringScroll {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12, r13, r14;
    r1 = [TKKSConfig shared];
    r2 = [(id)r1 profileGlassEnabled];
    if (!r2) goto label_0x0b0010;
    r3 = [self userHomeVC];
    if (!r3) goto label_0x0b0004;
    r4 = [(id)r3 isViewLoaded];
    if (!r4) goto label_0x0b0004;
    r5 = [self headerContainerVC];
    r6 = [(id)r5 isViewLoaded];
    if (!r6) goto label_0x0affb8;
    r7 = [self headerContainerVC];
    r8 = [(id)r7 view];
    r9 = hook_or_fn_0x0c0e64(r8, 1);

label_0x0affb8: ;
    r10 = [self mySegmentView];
    r11 = [self hasMappedProfileTabs];
    r12 = hook_or_fn_0x0bc1a4(r10, r11);
    r13 = [(id)r3 view];
    r14 = [self configureNativeNavContainersForEnabled:1 inRootView:r13];

label_0x0b0004: ;
    return;

label_0x0b0010: ;
    return;
}

// [0x0b0018..0x0b0240]
- (void)syncScrollLayoutWithTabListVC:(id)tabListVC scrollView:(id)scrollView {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12, r13, r14, r15, r16;
    DYVal r17, r18, r19;
    DYVal local_0x0;
    DYVal v30;
    double d8 = 0.0;
    r1 = [self userHomeVC];
    if (!r1) goto label_0x0b0220;
    r2 = [(id)r1 isViewLoaded];
    if (!r2) goto label_0x0b0220;
    r3 = [TKKSConfig shared];
    r4 = [(id)r3 profileGlassEnabled];
    if (!r4) goto label_0x0b0220;
    r5 = [self editorialHeaderView];
    if (!r5) goto label_0x0b0220;
    r6 = [self tabPillBar];
    if (!r6) goto label_0x0b0220;
    r7 = [self enforceNativeSilenceDuringScroll];
    r8 = [(id)r1 view];
    r9 = [(id)r8 bounds];
    if (d8 > 10) goto label_0x0b0220;
    r10 = [(id)r1 view];
    r11 = hook_or_fn_0x0c0bbc(r10, v30, tabListVC, scrollView);
    r12 = [self headerContainerVC];
    r13 = [self editorialHeaderHeightForVC:((r12 == 0) ? r1 : r12)];
    r14 = DY_SDK_CALL(NSSelectorFromString, @"headerFrame", v30, ((r12 == 0) ? r1 : r12), scrollView);
    if (!tabListVC) goto label_0x0b0164;
    r15 = DY_SDK_CALL(objc_opt_respondsToSelector, tabListVC, r14, ((r12 == 0) ? r1 : r12), scrollView);
    if (!(r15 & 1)) goto label_0x0b0164;
    r16 = objc_msgSend(tabListVC, r14, ((r12 == 0) ? r1 : r12));
    goto label_0x0b0184;

label_0x0b0164: ;
    if (!scrollView) goto label_0x0b0180;
    r17 = [scrollView contentOffset];
    r18 = [scrollView contentInset];
    goto label_0x0b0184;

label_0x0b0180: ;
    r19 = [UIView performWithoutAnimation:&local_0x0];
    return;

label_0x0b0184: ;
label_0x0b0220: ;
    return;
}

// [0x0b0240..0x0b23a8] // Keys: DYInsProfileHideMixBar
- (void)refreshAllProfileUI {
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
    DYVal r417, r418, r419, r420, r421, r422, r423, r424, r425, r426, r427, r428, r429, r430, r431, r432;
    DYVal r433, r434, r435, r436, r437, r438, r439, r440, r441, r442, r443, r444, r445, r446, r447, r448;
    DYVal r449, r450, r451, r452, r453, r454, r455, r456;
    DYVal local_0x100, local_0x140, local_0x188, local_0x1b0, local_0x1d8, local_0x1e0, local_0x40, local_0x70, local_0x98, local_0xc0;
    DYVal stack_chk_guard, v0, v2, v29, v3, v8, w1, w8;
    double d0 = 0.0, d1 = 0.0, d2 = 0.0, d3 = 0.0, d8 = 0.0;
    r1 = [self userHomeVC];
    if (!r1) goto label_0x0b232c;
    r2 = [(id)r1 isViewLoaded];
    if (!r2) goto label_0x0b232c;
    r3 = [TKKSConfig shared];
    r4 = [(id)r3 profileGlassEnabled];
    if ((r4 & 1)) goto label_0x0b02a4;
    r5 = [self clearProfileTabMapping];

label_0x0b02a4: ;
    r6 = [TKKSRuntime safeObjectFrom:r1 selectors:@[@"tabListViewController", @"currentTabListViewController"]];
    r7 = [self headerContainerVC];
    if (r7) goto label_0x0b02f8;
    r8 = [TKKSRuntime safeObjectFrom:r6 selectors:@[@"headerViewController"]];
    if (!r8) goto label_0x0b0af4;
    r9 = [self isMyProfileHeaderVC:r8];
    if (!r9) goto label_0x0b0314;
    r10 = [self setHeaderContainerVC:r8];

label_0x0b0314: ;

label_0x0b0318: ;
    r11 = [self myProfileVC];
    if (r11) goto label_0x0b0388;
    r12 = [TKKSRuntime safeObjectFrom:r8 selectors:@[@"myProfileVC"]];
    if (r12) goto label_0x0b0374;
    r13 = [self findChildVCOfClassName:@"AWEProfileHeaderMyProfileViewController" underVC:r1 depth:6];
    r14 = [self setMyProfileVC:r13];
    if (r12) goto label_0x0b0384;

label_0x0b0388: ;
    if (!r4) goto label_0x0b03bc;
    r15 = [UIColor clearColor];
    r16 = [(id)r1 view];
    r17 = [(id)r16 setBackgroundColor:r15];

label_0x0b03bc: ;
    r18 = [self backgroundView];
    if (r18) goto label_0x0b0460;
    r19 = [(id)r1 view];
    r20 = [(id)r19 bounds];
    r21 = [[TKKSBackgroundView alloc] initWithFrame:CGRectMake(d0, d1, d2, d3)];
    r22 = [self setBackgroundView:r21];
    r23 = [self backgroundView];
    r24 = [(id)r23 setWallpaperScope:2];
    r25 = [self backgroundView];
    r26 = [(id)r25 setTag:0xbdf75];
    r27 = [self backgroundView];
    r28 = [(id)r27 setAutoresizingMask:18];

label_0x0b0460: ;
    r29 = [self backgroundView];
    r30 = [(id)r29 onBackdropLuminanceChanged];
    if (r30) goto label_0x0b04f4;
    *&local_0x1d8 = /* weak */ self;
    r31 = [self backgroundView];
    r32 = [(id)r31 setOnBackdropLuminanceChanged:&local_0x1b0];

label_0x0b04f4: ;
    r33 = [self backgroundView];
    r34 = [(id)r33 onRequestExternalThemeSync];
    if (!(r34 == 0)) goto label_0x0b0584;
    *&local_0x1d8 = /* weak */ self;
    r35 = [self backgroundView];
    r36 = [(id)r35 setOnRequestExternalThemeSync:&local_0x188];

label_0x0b0584: ;
    r37 = [self backgroundView];
    r38 = [(id)r37 superview];
    r39 = [(id)r1 view];
    if (((r38 == r39) & 1)) goto label_0x0b062c;
    r40 = [(id)r1 view];
    r41 = [(id)r40 bounds];
    r42 = [self backgroundView];
    r43 = [(id)r42 setFrame:CGRectMake(d0, d1, d2, d3)];
    r44 = [(id)r1 view];
    r45 = [self backgroundView];
    r46 = [(id)r44 insertSubview:r45 atIndex:0];
    goto label_0x0b0724;

label_0x0b062c: ;
    r47 = [self backgroundView];
    r48 = [(id)r47 frame];
    r49 = [(id)r1 view];
    r50 = [(id)r49 bounds];
    r51 = DY_SDK_CALL(CGRectEqualToRect, r50);
    if ((r51 & 1)) goto label_0x0b069c;
    r52 = [(id)r1 view];
    r53 = [(id)r52 bounds];
    r54 = [self backgroundView];
    r55 = [(id)r54 setFrame:CGRectMake(d0, d1, d2, d3)];

label_0x0b069c: ;
    r56 = [(id)r1 view];
    r57 = [(id)r56 subviews];
    r58 = [(id)r57 firstObject];
    r59 = [self backgroundView];
    if (((r58 == r59) & 1)) goto label_0x0b072c;
    r60 = [(id)r1 view];
    r61 = [self backgroundView];
    r62 = [(id)r60 sendSubviewToBack:r61];

label_0x0b072c: ;
    r63 = [self backgroundView];
    r64 = [(id)r63 isHidden];
    if ((r4 & 1)) goto label_0x0b0768;
    r65 = [self backgroundView];
    r66 = [(id)r65 setHidden:v2];

label_0x0b0768: ;
    r67 = [self navBar];
    if (!(r67 == 0)) goto label_0x0b07e4;
    r68 = [[TKKSProfileNavBar alloc] initWithFrame:CGRectMake(d0, d1, d2, d3)];
    r69 = [self setNavBar:r68];
    r70 = [self navBar];
    r71 = [(id)r70 setTag:(0xbdf75 + 1)];
    r72 = [self navBar];
    r73 = [(id)r72 setDelegate:self];

label_0x0b07e4: ;
    r74 = [self navBar];
    r75 = [(id)r74 superview];
    r76 = [(id)r1 view];
    if (((r75 == r76) & 1)) goto label_0x0b0858;
    r77 = [(id)r1 view];
    r78 = [self navBar];
    r79 = [(id)r77 addSubview:r78];

label_0x0b0858: ;
    r80 = [(id)r1 view];
    r81 = hook_or_fn_0x0c0bbc(r80);
    r82 = [(id)r1 view];
    r83 = [(id)r82 bounds];
    r84 = [self navBar];
    r85 = [(id)r84 frame];
    r86 = DY_SDK_CALL(CGRectEqualToRect, r85);
    if ((r86 & 1)) goto label_0x0b0908;
    r87 = [UIView performWithoutAnimation:&local_0x140];

label_0x0b0908: ;
    r88 = [self navBar];
    r89 = [(id)r88 isHidden];
    if ((r4 & 1)) goto label_0x0b0944;
    r90 = [self navBar];
    r91 = [(id)r90 setHidden:v2];

label_0x0b0944: ;
    if (!r4) goto label_0x0b0ab8;
    r92 = hook_or_fn_0x0bc53c(r1);
    if (!r92) goto label_0x0b0ab8;
    r93 = [(id)r1 navigationController];
    r94 = [(id)r93 viewControllers];
    r95 = [(id)r94 count];
    if (!(r95 hi 1)) goto label_0x0b0ab8;
    r96 = [self pushedBackButton];
    if (!(r96 == 0)) goto label_0x0b0a6c;
    r97 = [UIButton buttonWithType:1];
    r98 = [(id)r97 setTag:0x16153];
    r99 = [(id)r97 layer];
    r100 = [(id)r99 setCornerRadius:18];
    r101 = [(id)r97 setClipsToBounds:1];
    r102 = [UIImageSymbolConfiguration configurationWithPointSize:6 weight:v3];
    r103 = [UIImage systemImageNamed:@"chevron.left" withConfiguration:r102];
    r104 = [(id)r97 setImage:r103 forState:0];
    r105 = [(id)r97 addTarget:self action:@selector(handlePushedSelfDetailBack) forControlEvents:64];
    r106 = [self setPushedBackButton:r97];

label_0x0b0a6c: ;
    r107 = [self backgroundView];
    r108 = [(id)r107 hasActiveBackdropImage];
    if (!(r108 & 1)) goto label_0x0b0b28;
    r109 = [self backgroundView];
    r110 = [(id)r109 topLuminance];
    goto label_0x0b0b4c;

label_0x0b0ab8: ;
    r111 = [self pushedBackButton];
    if (!r111) goto label_0x0b0ae8;
    r112 = [self pushedBackButton];
    r113 = [(id)r112 setHidden:1];

label_0x0b0ae8: ;
    if (r4) goto label_0x0b0d00;
    goto label_0x0b0d4c;

label_0x0b0af4: ;
    r114 = [self findChildVCOfClassName:@"AWEProfileHeaderContainerViewController" underVC:0x5c0000 depth:5];
    if (r114) goto label_0x0b0300;
    goto label_0x0b0318;

label_0x0b0b28: ;
    r115 = [(id)r1 traitCollection];
    r116 = [(id)r115 userInterfaceStyle];

label_0x0b0b4c: ;
    if (!((r116 == 2) & 1)) goto label_0x0b0b74;
    r117 = [UIColor colorWithWhite:v2 alpha:v3];
    goto label_0x0b0b98;

label_0x0b0b74: ;
    r118 = [v8[0xbb0] colorWithWhite:v2 alpha:v3];

label_0x0b0b98: ;
    r119 = [self pushedBackButton];
    r120 = [(id)r119 setTintColor:r118];
    if (!(1 & 1)) goto label_0x0b0bdc;
    r121 = [UIColor colorWithWhite:r118 alpha:v3];
    goto label_0x0b0bfc;
    r122 = [UIColor colorWithWhite:r118 alpha:v3];

label_0x0b0bfc: ;
    r123 = [self pushedBackButton];
    r124 = [(id)r123 setBackgroundColor:v0];
    r125 = [self pushedBackButton];
    r126 = [(id)r125 setFrame:CGRectMake(12, (d8 + 8), 36, d3)];
    r127 = [self pushedBackButton];
    r128 = [(id)r127 superview];
    r129 = [(id)r1 view];
    if (((r128 == r129) & 1)) goto label_0x0b0cb8;
    r130 = [(id)r1 view];
    r131 = [self pushedBackButton];
    r132 = [(id)r130 addSubview:r131];

label_0x0b0cb8: ;
    r133 = [self pushedBackButton];
    r134 = [(id)r133 setHidden:0];
    r135 = [(id)r1 view];
    r136 = [self pushedBackButton];
    r137 = [(id)r135 bringSubviewToFront:r136];

label_0x0b0d00: ;
    r138 = [(id)r3 profileTopMistEnabled];
    if (!r138) goto label_0x0b0d4c;
    r139 = [self topFeatherMist];
    if (!(r139 == 0)) goto label_0x0b0d44;
    r140 = [[TKKSFeatherMistView alloc] initWithBottom:0];
    r141 = [self setTopFeatherMist:r140];

label_0x0b0d44: ;
    goto label_0x0b0d50;

label_0x0b0d4c: ;

label_0x0b0d50: ;
    r142 = [self topFeatherMist];
    if (!r142) goto label_0x0b0fd8;
    r143 = [self topFeatherMist];
    r144 = [(id)r143 setHidden:v2];
    if (!0) goto label_0x0b0fd8;
    r145 = [(id)r1 view];
    r146 = [(id)r145 bounds];
    r147 = [(id)r3 profileTopMistRange];
    r148 = [self topFeatherMist];
    r149 = [(id)r148 frame];
    r150 = DY_SDK_CALL(CGRectEqualToRect, r149);
    if ((r150 & 1)) goto label_0x0b0de8;
    r151 = [self topFeatherMist];
    r152 = [(id)r151 setFrame:CGRectMake(0.0, 0.0, d2, d3)];

label_0x0b0de8: ;
    r153 = [self backgroundView];
    r154 = [(id)r153 hasActiveBackdropImage];
    r155 = [self topFeatherMist];
    r156 = [(id)r155 setHasWallpaper:r154];
    r157 = [self backgroundView];
    r158 = [(id)r157 hasActiveBackdropImage];
    if (!r158) goto label_0x0b0e60;
    r159 = [self backgroundView];
    r160 = [(id)r159 topLuminance];
    goto label_0x0b0e7c;

label_0x0b0e60: ;
    r161 = [(id)r1 traitCollection];
    r162 = [(id)r161 userInterfaceStyle];

label_0x0b0e7c: ;
    r163 = [self topFeatherMist];
    r164 = [(id)r163 setLightBackdrop:(r162 != 2)];
    r165 = [(id)r3 profileTopMistIntensity];
    r166 = [self topFeatherMist];
    r167 = [(id)r166 setIntensity:(r162 != 2)];
    r168 = [self topFeatherMist];
    r169 = [(id)r168 refreshAppearance];
    r170 = [self navBar];
    r171 = [(id)r170 superview];
    r172 = [(id)r1 view];
    if ((r171 == r172)) goto label_0x0b0f94;
    r173 = [self topFeatherMist];
    r174 = [(id)r173 superview];
    r175 = [(id)r1 view];
    if (((r174 == r175) & 1)) goto label_0x0b0fd8;
    r176 = [(id)r1 view];
    r177 = [self topFeatherMist];
    r178 = [(id)r176 addSubview:r177];
    goto label_0x0b0fd0;

label_0x0b0f94: ;
    r179 = [(id)r1 view];
    r180 = [self topFeatherMist];
    r181 = [self navBar];
    r182 = [(id)r179 insertSubview:r180 belowSubview:r181];

label_0x0b0fd8: ;
    if (!r4) goto label_0x0b102c;
    r183 = [(id)r3 profileBottomMistEnabled];
    if (!r183) goto label_0x0b102c;
    r184 = [self bottomFeatherMist];
    if (!(r184 == 0)) goto label_0x0b1024;
    r185 = [[TKKSFeatherMistView alloc] initWithBottom:1];
    r186 = [self setBottomFeatherMist:r185];

label_0x0b1024: ;
    goto label_0x0b1030;

label_0x0b102c: ;

label_0x0b1030: ;
    r187 = [self bottomFeatherMist];
    if (!r187) goto label_0x0b12ec;
    r188 = [self bottomFeatherMist];
    r189 = [(id)r188 setHidden:v2];
    if (!0) goto label_0x0b12ec;
    r190 = [(id)r3 profileBottomMistRange];
    r191 = [(id)r1 view];
    r192 = [(id)r191 bounds];
    r193 = [(id)r1 view];
    r194 = [(id)r193 bounds];
    r195 = [self bottomFeatherMist];
    r196 = [(id)r195 frame];
    r197 = DY_SDK_CALL(CGRectEqualToRect, r196);
    if ((r197 & 1)) goto label_0x0b10fc;
    r198 = [self bottomFeatherMist];
    r199 = [(id)r198 setFrame:CGRectMake(0.0, d1, d2, d3)];

label_0x0b10fc: ;
    r200 = [self backgroundView];
    r201 = [(id)r200 hasActiveBackdropImage];
    r202 = [self bottomFeatherMist];
    r203 = [(id)r202 setHasWallpaper:r201];
    r204 = [self backgroundView];
    r205 = [(id)r204 hasActiveBackdropImage];
    if (!r205) goto label_0x0b1174;
    r206 = [self backgroundView];
    r207 = [(id)r206 bodyLuminance];
    goto label_0x0b1190;

label_0x0b1174: ;
    r208 = [(id)r1 traitCollection];
    r209 = [(id)r208 userInterfaceStyle];

label_0x0b1190: ;
    r210 = [self bottomFeatherMist];
    r211 = [(id)r210 setLightBackdrop:(r209 != 2)];
    r212 = [(id)r3 profileBottomMistIntensity];
    r213 = [self bottomFeatherMist];
    r214 = [(id)r213 setIntensity:(r209 != 2)];
    r215 = [self bottomFeatherMist];
    r216 = [(id)r215 refreshAppearance];
    r217 = [self navBar];
    r218 = [(id)r217 superview];
    r219 = [(id)r1 view];
    if ((r218 == r219)) goto label_0x0b12a8;
    r220 = [self bottomFeatherMist];
    r221 = [(id)r220 superview];
    r222 = [(id)r1 view];
    if (((r221 == r222) & 1)) goto label_0x0b12ec;
    r223 = [(id)r1 view];
    r224 = [self bottomFeatherMist];
    r225 = [(id)r223 addSubview:r224];
    goto label_0x0b12e4;

label_0x0b12a8: ;
    r226 = [(id)r1 view];
    r227 = [self bottomFeatherMist];
    r228 = [self navBar];
    r229 = [(id)r226 insertSubview:r227 belowSubview:r228];
    r230 = NSUserDefaults.standardUserDefaults;
    r231 = [(id)r230 boolForKey:@"DYInsProfileHideMixBar"];
    r232 = [self lastAppliedHideMixBarState];
    if (r232 == ((r231 == 0) ? 1 : (1 + 1))) goto label_0x0b156c;
    r233 = [self lastAppliedHideMixBarState];
    r234 = [self setLastAppliedHideMixBarState:((r231 == 0) ? 1 : (1 + 1))];
    if (((r233 == 0) & 1)) goto label_0x0b156c;
    r235 = [(id)r1 view];
    r236 = [NSMutableArray arrayWithObject:r235];
    r237 = [(id)r236 count];
    if (!r237) goto label_0x0b1568;
    if (0 hi 0x18f) goto label_0x0b1568;
    r238 = [(id)r236 firstObject];
    r239 = [(id)r236 removeObjectAtIndex:0];
    r240 = [UICollectionView class];
    r241 = DY_SDK_CALL(objc_opt_isKindOfClass, r238, r240, 0, r228);
    if (!(r241 & 1)) goto label_0x0b14c0;
    r242 = [(id)r238 visibleCells];
    r243 = [(id)r242 countByEnumeratingWithState:&local_0x100 objects:(v29 - 0x100) count:16];
    if (!r243) goto label_0x0b14b8;

label_0x0b1408: ;

label_0x0b140c: ;
    if ((*v8) == @selector(iconOnlyMode)) goto label_0x0b141c;
    r244 = DY_SDK_CALL(objc_enumerationMutation, r242);

label_0x0b141c: ;
    r245 = [v8[0] class];
    r246 = DY_SDK_CALL(NSStringFromClass, r245);
    r247 = [(id)r246 containsString:@"Mix"];
    if ((r247 & 1)) goto label_0x0b1454;
    r248 = [(id)r246 containsString:@"Horizontal"];
    if (!r248) goto label_0x0b1468;

label_0x0b1454: ;
    r249 = [v8[0] setHidden:r231];
    r250 = [v8[0] setAlpha:d0];
    if ((0 + 1) < r243) goto label_0x0b140c;
    r251 = [(id)r242 countByEnumeratingWithState:&local_0x100 objects:(v29 - 0x100) count:16];
    if (r251) goto label_0x0b1408;
    if (!(1 & 1)) goto label_0x0b14bc;
    r252 = [(id)r238 collectionViewLayout];
    r253 = [(id)r252 invalidateLayout];
    r254 = [(id)r238 performBatchUpdates:0 completion:0];
    goto label_0x0b14bc;
    r255 = [(id)r238 subviews];
    r256 = [(id)r255 countByEnumeratingWithState:&local_0xc0 objects:&local_0x1e0 count:16];
    if (!r256) goto label_0x0b1524;

label_0x0b14ec: ;
    if ((*v8) == (*v8)) goto label_0x0b14fc;
    r257 = DY_SDK_CALL(objc_enumerationMutation, r255);

label_0x0b14fc: ;
    r258 = [(id)r236 addObject:v8[0]];
    if ((0 + 1) < r256) goto label_0x0b14f0;
    r259 = [(id)r255 countByEnumeratingWithState:&local_0xc0 objects:&local_0x1e0 count:16];
    if (r259) goto label_0x0b14ec;
    goto label_0x0b1388;
    if (w1 != 1) goto label_0x0b23a4;
    r260 = DY_SDK_CALL(objc_begin_catch, r238, &local_0xc0, &local_0x1e0);
    r261 = [(id)r238 setNeedsLayout];
    r262 = [(id)r238 layoutIfNeeded];
    r263 = DY_SDK_CALL(objc_end_catch, r260, &local_0xc0, &local_0x1e0);
    goto label_0x0b14bc;

label_0x0b156c: ;
    r264 = [(id)r1 view];
    r265 = [self configureNativeNavContainersForEnabled:r4 inRootView:r264];
    r266 = [self buildSnapshot];
    r267 = [(id)r266 nickname];
    r268 = [(id)r267 isEqualToString:@"抖音用户"];
    if (!r268) goto label_0x0b15e0;
    r269 = [(id)r266 douyinID];
    r270 = [(id)r269 length];
    goto label_0x0b15e4;

label_0x0b15e0: ;
    r271 = [self lastSnapshot];
    if (!w8) goto label_0x0b1628;
    r272 = [self lastSnapshot];
    goto label_0x0b163c;
    r273 = [self setLastSnapshot:r272];
    if ((0 & 1)) goto label_0x0b163c;
    r274 = [self saveCachedSnapshotIfReal:r272];

label_0x0b163c: ;
    if (!r4) goto label_0x0b16a8;
    r275 = [self backgroundView];
    r276 = [(id)r275 setWallpaperScope:2];
    r277 = [(id)r3 profileBackgroundMode];
    if (r277 != 1) goto label_0x0b16d4;
    r278 = [(id)r272 coverURL];
    r279 = [(id)r278 length];
    if (!r279) goto label_0x0b16e0;
    r280 = [(id)r272 coverURL];
    goto label_0x0b16e8;

label_0x0b16a8: ;
    r281 = [(id)r1 view];
    r282 = [self syncExternalThemeBackgroundInHomeView:r281 enabled:0];
    r283 = [(id)r1 setNeedsStatusBarAppearanceUpdate];
    goto label_0x0b1794;

label_0x0b16d4: ;
    goto label_0x0b16e8;

label_0x0b16e0: ;

label_0x0b16e8: ;
    r284 = [self backgroundView];
    r285 = [(id)r284 setOverrideWallpaperURL:0];
    if (!0) goto label_0x0b170c;

label_0x0b170c: ;
    if (r277 != 1) goto label_0x0b1718;

label_0x0b1718: ;
    r286 = [self backgroundView];
    r287 = [(id)r286 reloadFromConfig];
    r288 = [(id)r1 view];
    r289 = [self syncExternalThemeBackgroundInHomeView:r288 enabled:1];
    r290 = [self navBar];
    r291 = [(id)r272 visitorCount];
    r292 = [(id)r290 updateVisitorCount:r291];
    r293 = [self navBar];
    r294 = [(id)r293 refreshAppearance];
    r295 = [self applyProfileBackdropContrast];

label_0x0b1794: ;
    if ((1 & 1)) goto label_0x0b1848;
    r296 = [(id)r8 isViewLoaded];
    if (!r296) goto label_0x0b1848;
    r297 = [TKKSRuntime safeObjectFrom:r8 selectors:@[@"headerView"]];
    r298 = [TKKSRuntime safeObjectFrom:r297 selectors:@[@"bgCornerView"]];
    r299 = [TKKSRuntime safeObjectFrom:r8 selectors:@[@"headerBackgroundView"]];
    r300 = hook_or_fn_0x0bd2a4(r298, r4, r8, @[@"headerBackgroundView"]);
    r301 = hook_or_fn_0x0bd2a4(r299, r4, r8, @[@"headerBackgroundView"]);
    r302 = [(id)r8 view];
    r303 = hook_or_fn_0x0c0e64(r302, r4, r8, @[@"headerBackgroundView"]);
    r304 = [TKKSRuntime safeObjectFrom:r6 selectors:@[@"segmentView"]];
    r305 = [self setMySegmentView:r304];
    r306 = [self prepareProfileHeader];
    r307 = [self editorialHeaderView];
    r308 = [(id)r307 superview];
    r309 = [(id)r1 view];
    if (((r308 == r309) & 1)) goto label_0x0b18ec;
    r310 = [(id)r1 view];
    r311 = [self editorialHeaderView];
    r312 = [(id)r310 addSubview:r311];

label_0x0b18ec: ;
    r313 = [self editorialHeaderView];
    r314 = [(id)r313 setHidden:v2];
    r315 = [self tabPillBar];
    if (!(r315 == 0)) goto label_0x0b1980;
    r316 = [[TKKSProfileTabPillBar alloc] initWithFrame:CGRectMake(d0, d1, d2, d3)];
    r317 = [self setTabPillBar:r316];
    r318 = [self tabPillBar];
    r319 = [(id)r318 setTag:(0xbdf75 + 3)];
    r320 = [self tabPillBar];
    r321 = [(id)r320 setDelegate:self];

label_0x0b1980: ;
    r322 = [self tabPillBar];
    r323 = [(id)r322 superview];
    r324 = [(id)r1 view];
    if (((r323 == r324) & 1)) goto label_0x0b19f4;
    r325 = [(id)r1 view];
    r326 = [self tabPillBar];
    r327 = [(id)r325 addSubview:r326];

label_0x0b19f4: ;
    if (!r4) goto label_0x0b1c44;
    r328 = [self profileShortcutsVisible];
    r329 = [self shortcutsView];
    if (!r328) goto label_0x0b1cac;
    if (!(r329 == 0)) goto label_0x0b1b34;
    r330 = [(id)r1 view];
    r331 = [(id)r330 bounds];
    r332 = [[TKKSProfileShortcutsView alloc] initWithFrame:CGRectMake(d0, d1, d2, d3)];
    r333 = [self setShortcutsView:r332];
    r334 = [self shortcutsView];
    r335 = [(id)r334 setTag:(0xbdf75 + 4)];
    *&local_0x1d8 = /* weak */ self;
    r336 = [self shortcutsView];
    r337 = [(id)r336 setShortcutTitlesProvider:&local_0x98];
    r338 = [self shortcutsView];
    r339 = [(id)r338 setOnSelectShortcutAtIndex:&local_0x70];

label_0x0b1b34: ;
    r340 = [self shortcutsView];
    r341 = [(id)r340 superview];
    r342 = [(id)r1 view];
    if (((r341 == r342) & 1)) goto label_0x0b1bf4;
    r343 = [self shortcutsView];
    r344 = [(id)r343 collapseShortcuts];
    r345 = [(id)r1 view];
    r346 = [(id)r345 bounds];
    r347 = [self shortcutsView];
    r348 = [(id)r347 setFrame:CGRectMake(d0, d1, d2, d3)];
    r349 = [(id)r1 view];
    r350 = [self shortcutsView];
    r351 = [(id)r349 addSubview:r350];

label_0x0b1bf4: ;
    r352 = [self shortcutsView];
    r353 = [(id)r352 setHidden:0];
    r354 = [self shortcutsView];
    r355 = [self backgroundView];
    r356 = [(id)r355 isLightBackdrop];
    r357 = [(id)r354 applyShortcutsLightBackdrop:r356];
    goto label_0x0b1ccc;

label_0x0b1c44: ;
    r358 = [self shortcutsView];
    r359 = [(id)r358 collapseShortcuts];
    r360 = [self shortcutsView];
    r361 = [(id)r360 setHidden:1];
    r362 = [self shortcutsView];
    r363 = [(id)r362 removeFromSuperview];
    r364 = [self setLastAppliedHeaderHeight:1];
    if (!r6) goto label_0x0b22c4;
    r365 = [TKKSRuntime safePerformVoid:r6 selectorName:@"updateHeader"];
    goto label_0x0b22c4;

label_0x0b1cac: ;
    r366 = [(id)r362 collapseShortcuts];
    r367 = [self shortcutsView];
    r368 = [(id)r367 setHidden:1];
    r369 = [self editorialHeaderView];
    r370 = [(id)r369 applySnapshot:r272];
    r371 = [self editorialHeaderView];
    r372 = [(id)r371 refreshAppearance];
    r373 = [self applyProfileTabVisibilityForList:r6];
    r374 = [self tabPillBar];
    r375 = [(id)r374 refreshAppearance];
    r376 = [self applyProfileBackdropContrast];
    r377 = [self findNativeNavContainerInHomeView];
    r378 = [NSMutableArray array];
    r379 = [self editorialHeaderView];
    r380 = [(id)r379 superview];
    r381 = [(id)r1 view];
    if (!(r380 == r381)) goto label_0x0b1db8;
    r382 = [self editorialHeaderView];
    r383 = [(id)r378 addObject:r382];

label_0x0b1db8: ;
    r384 = [self tabPillBar];
    r385 = [(id)r384 superview];
    r386 = [(id)r1 view];
    if (!(r385 == r386)) goto label_0x0b1e1c;
    r387 = [self tabPillBar];
    r388 = [(id)r378 addObject:r387];

label_0x0b1e1c: ;
    if (!r377) goto label_0x0b1e88;
    r389 = [(id)r377 superview];
    r390 = [(id)r1 view];
    if (r389 == r390) goto label_0x0b1e58;
    goto label_0x0b1e88;

label_0x0b1e58: ;
    r391 = [self navBar];
    r392 = [(id)r391 passthroughMenuTap];
    if (!r392) goto label_0x0b1e88;
    r393 = [(id)r378 addObject:r377];

label_0x0b1e88: ;
    r394 = [self navBar];
    r395 = [(id)r394 superview];
    r396 = [(id)r1 view];
    if (!(r395 == r396)) goto label_0x0b1eec;
    r397 = [self navBar];
    r398 = [(id)r378 addObject:r397];

label_0x0b1eec: ;
    r399 = [self shortcutsView];
    if (!r399) goto label_0x0b1f6c;
    r400 = [self shortcutsView];
    r401 = [(id)r400 superview];
    r402 = [(id)r1 view];
    if (!(r401 == r402)) goto label_0x0b1f6c;
    r403 = [self shortcutsView];
    r404 = [(id)r378 addObject:r403];

label_0x0b1f6c: ;
    r405 = [(id)r1 view];
    r406 = [(id)r405 subviews];
    r407 = [(id)r406 count];
    r408 = [(id)r378 count];
    if (r407 < r408) goto label_0x0b1ffc;
    r409 = [(id)r406 count];
    r410 = [(id)r378 count];
    r411 = [(id)r378 count];
    if (0 >= r411) goto label_0x0b20a4;
    r412 = [(id)r406 objectAtIndexedSubscript:(r409 - r410)];
    r413 = [(id)r378 objectAtIndexedSubscript:0];
    if (((r412 == r413) & 1)) goto label_0x0b1fb0;

label_0x0b1ffc: ;
    r414 = [(id)r378 count];
    if (0 >= r414) goto label_0x0b20a4;
    r415 = [(id)r378 objectAtIndexedSubscript:0];
    r416 = [(id)r1 view];
    r417 = [(id)r416 subviews];
    r418 = [(id)r417 count];
    r419 = [(id)r378 count];
    if (r418 < r419) goto label_0x0b2068;
    r420 = [(id)r417 count];
    r421 = [(id)r378 count];
    r422 = [(id)r417 indexOfObjectIdenticalTo:r415];
    if (r422 == ((r420 + 0) - r421)) goto label_0x0b2094;
    r423 = [(id)r1 view];
    r424 = [(id)r423 bringSubviewToFront:r415];
    goto label_0x0b2000;
    r425 = [UIViewController class];
    r426 = DY_SDK_CALL(objc_opt_isKindOfClass, r6, r425, r415);
    if (!(r426 & 1)) goto label_0x0b226c;
    r427 = [(id)r6 isViewLoaded];
    if (!r427) goto label_0x0b2100;
    r428 = [UIColor clearColor];
    r429 = [(id)r6 view];
    r430 = [(id)r429 setBackgroundColor:r428];
    r431 = [TKKSRuntime safeObjectFrom:r6 selectors:@[@"topBackgroundView"]];
    r432 = [TKKSRuntime safeObjectFrom:r6 selectors:@[@"topContainerView"]];
    r433 = [TKKSRuntime safeObjectFrom:r6 selectors:@[@"segmentPlaceholderView"]];
    r434 = [UIColor clearColor];
    r435 = [(id)r431 setBackgroundColor:r434];
    r436 = [UIColor clearColor];
    r437 = [(id)r432 setBackgroundColor:r436];
    r438 = [UIColor clearColor];
    r439 = [(id)r433 setBackgroundColor:r438];
    r440 = [TKKSRuntime safeObjectFrom:r6 selectors:@[@"pageViewController"]];
    r441 = [(id)r440 isViewLoaded];
    if (!r441) goto label_0x0b2228;
    r442 = [UIColor clearColor];
    r443 = [(id)r440 view];
    r444 = [(id)r443 setBackgroundColor:r442];
    r445 = [(id)r440 view];
    r446 = [self clearContainerBackgroundsInView:r445 maxDepth:3];
    r447 = [TKKSRuntime safeObjectFrom:r6 selectors:@[@"selectedItemViewController"]];
    if (!r447) goto label_0x0b2254;
    r448 = [self styleChildListViewController:r447];

label_0x0b226c: ;
    r449 = [self reportedNativeHeaderHeightForVC:((1 != 0) ? r1 : r8)];
    r450 = [self lastAppliedHeaderHeight];
    if (d0 <= 2) goto label_0x0b22b8;
    r451 = [self setLastAppliedHeaderHeight:((1 != 0) ? r1 : r8)];
    if (!r6) goto label_0x0b22b8;
    r452 = [TKKSRuntime safePerformVoid:r6 selectorName:@"updateHeader"];

label_0x0b22b8: ;
    r453 = [self syncScrollLayoutWithTabListVC:r6 scrollView:0];
    if (g_data_0x88b980 != -1) goto label_0x0b2344;

label_0x0b2304: ;
    if ((*stack_chk_guard) != v8) goto label_0x0b2358;
    return;

label_0x0b2344: ;
    r454 = DY_SDK_CALL(dispatch_once, 0x88b980, &local_0x40);
    goto label_0x0b2304;

label_0x0b2358: ;
    r455 = DY_SDK_CALL(objc_end_catch);
    goto label_0x0b23a4;
    goto label_0x0b2374;
    goto label_0x0b23a4;
    goto label_0x0b23a4;
    goto label_0x0b23a4;
    r456 = __Unwind_Resume(&local_0x1d8);

label_0x0b02f8: ;
label_0x0b0300: ;
label_0x0b0374: ;
label_0x0b0384: ;
label_0x0b0724: ;
label_0x0b0bdc: ;
label_0x0b0fd0: ;
label_0x0b12e4: ;
label_0x0b12ec: ;
label_0x0b1388: ;
label_0x0b1468: ;
label_0x0b14b8: ;
label_0x0b14bc: ;
label_0x0b14c0: ;
label_0x0b14f0: ;
label_0x0b1524: ;
label_0x0b1568: ;
label_0x0b15e4: ;
label_0x0b1628: ;
label_0x0b1848: ;
label_0x0b1ccc: ;
label_0x0b1fb0: ;
label_0x0b2000: ;
label_0x0b2068: ;
label_0x0b2094: ;
label_0x0b20a4: ;
label_0x0b2100: ;
label_0x0b2228: ;
label_0x0b2254: ;
label_0x0b22c4: ;
label_0x0b232c: ;
label_0x0b2374: ;
label_0x0b23a4: ;
    return;
}

// [0x0b23a8..0x0b28ec]
- (void)configureNativeNavContainersForEnabled:(BOOL)configureNativeNavContainersForEnabled inRootView:(id)inRootView {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12, r13, r14, r15, r16;
    DYVal r17, r18, r19, r20, r21, r22, r23, r24, r25, r26, r27, r28, r29, r30, r31, r32;
    DYVal r33, r34, r35, r36, r37, r38, r39, r40, r41, r42, r43, r44, r45, r46, r47, r48;
    DYVal r49, r50, r51, r52, r53, r54, r55, r56, r57;
    DYVal local_0x138, local_0x30, local_0x70, local_0xb8;
    DYVal stack_chk_guard, v29, v8;
    double d0 = 0.0, d10 = 0.0, d9 = 0.0;
    r1 = [self moreFuncItemController];
    r2 = [TKKSRuntime safeObjectFrom:r1 selectors:@[@"p_sidebarEntranceView"]];
    r3 = [TKKSConfig shared];
    r4 = [(id)r3 hiddenProfileElements];
    r5 = inRootView.subviews;
    r6 = [(id)r5 countByEnumeratingWithState:&local_0x70 objects:(v29 - 0x100) count:16];
    if (!r6) goto label_0x0b26cc;

label_0x0b248c: ;
    if ((*v8) == @selector(iconOnlyMode)) goto label_0x0b249c;
    r7 = DY_SDK_CALL(objc_enumerationMutation, r5);

label_0x0b249c: ;
    r8 = [v8[0] tag];
    if (r8 == (0xbdf75 + 1)) goto label_0x0b26b0;
    r9 = [v8[0] tag];
    if (r9 == 0xbdf75) goto label_0x0b26b0;
    r10 = [v8[0] tag];
    if (r10 == (0xbdf75 + 2)) goto label_0x0b26b0;
    r11 = [v8[0] tag];
    if (r11 == (0xbdf75 + 3)) goto label_0x0b26b0;
    r12 = [v8[0] class];
    r13 = DY_SDK_CALL(NSStringFromClass, r12);
    r14 = [(id)r13 containsString:@"ProfileNavigation"];
    if ((r14 & 1)) goto label_0x0b2518;
    r15 = [(id)r13 containsString:@"UserHomeNav"];
    if (!r15) goto label_0x0b2644;

label_0x0b2518: ;
    if (!(configureNativeNavContainersForEnabled & 1)) goto label_0x0b2638;
    if (((r4 >> 3) & 1)) goto label_0x0b2678;
    if (!r2) goto label_0x0b253c;
    r16 = [(id)r2 isDescendantOfView:v8[0]];
    if ((r16 & 1)) goto label_0x0b25a4;

label_0x0b253c: ;
    r17 = [self findSubviewOfClassNameContaining:@"AWELeftSideBarEntranceView" inView:v8[0] depth:8];
    if (r17) goto label_0x0b2588;
    r18 = [self findSubviewOfClassNameContaining:@"AWEUserHomeMoreButton" inView:v8[0] depth:8];
    if (r17) goto label_0x0b2598;
    if (!r18) goto label_0x0b2688;
    r19 = [(id)r18 isDescendantOfView:v8[0]];
    if (!r19) goto label_0x0b268c;
    r20 = [self setCachedSideBarEntranceView:r18];
    r21 = hook_or_fn_0x0bd2a4(v8[0], 0, r18, v8[0]);
    r22 = [UIColor clearColor];
    r23 = [v8[0] setBackgroundColor:r22];
    r24 = [self hideSiblingsKeepingBranchTo:r18 inContainer:v8[0]];
    r25 = hook_or_fn_0x0bd2a4(r18, 0, r18, v8[0]);
    r26 = [(id)r18 isHidden];
    if (!r26) goto label_0x0b25fc;
    r27 = [(id)r18 setHidden:0];

label_0x0b25fc: ;
    r28 = DY_SDK_CALL(objc_setAssociatedObject, r18, g_data_0x88b2a0, kCFBooleanTrue, 1);
    r29 = [(id)r18 alpha];
    if ((d0 + d9) <= d10) goto label_0x0b2624;
    r30 = [(id)r18 setAlpha:(d0 + d9)];
    r31 = [(id)r18 isUserInteractionEnabled];
    if (!(r31 & 1)) goto label_0x0b2698;
    goto label_0x0b26a4;
    r32 = [self restoreAlphaRecursivelyInView:v8[0]];
    goto label_0x0b26ac;

label_0x0b2644: ;
    r33 = [(id)r13 containsString:@"ProfileBannerBGCover"];
    if ((r33 & 1)) goto label_0x0b266c;
    r34 = [(id)r13 containsString:@"ProfileCover"];
    if (!r34) goto label_0x0b26ac;

label_0x0b266c: ;
    goto label_0x0b2680;

label_0x0b2678: ;

label_0x0b2680: ;
    r35 = hook_or_fn_0x0bd2a4();
    goto label_0x0b26ac;

label_0x0b2688: ;

label_0x0b268c: ;
    r36 = hook_or_fn_0x0bd2a4(v8[0], 1);
    goto label_0x0b26a4;

label_0x0b2698: ;
    r37 = [(id)r18 setUserInteractionEnabled:1];
    if ((0 + 1) < r6) goto label_0x0b2490;
    r38 = [(id)r5 countByEnumeratingWithState:&local_0x70 objects:(v29 - 0x100) count:16];
    if (r38) goto label_0x0b248c;
    goto label_0x0b26d4;

label_0x0b26cc: ;
    r39 = [self addFriendItemController];
    if (r39) goto label_0x0b2710;
    r40 = [NSNull null];

label_0x0b2710: ;
    r41 = [self visitorItemController];
    if (r41) goto label_0x0b2740;
    r42 = [NSNull null];

label_0x0b2740: ;
    r43 = [self searchItemController];
    if (r43) goto label_0x0b2770;
    r44 = [NSNull null];

label_0x0b2770: ;
    r45 = [NSArray arrayWithObjects:&local_0x138 count:3];
    if (r43) goto label_0x0b2798;
    if (r41) goto label_0x0b27a4;
    if (r39) goto label_0x0b27b0;
    r46 = [(id)r45 countByEnumeratingWithState:&local_0x30 objects:&local_0xb8 count:16];
    if (!r46) goto label_0x0b286c;

label_0x0b27d8: ;
    if ((*v8) == @selector(iconOnlyMode)) goto label_0x0b27e8;
    r47 = DY_SDK_CALL(objc_enumerationMutation, r45);

label_0x0b27e8: ;
    r48 = [NSNull null];
    if (v8[0] == r48) goto label_0x0b2854;
    r49 = [TKKSRuntime safeObjectFrom:v8[0] selectors:@[@"navigationItemView", @"visitorButton", @"addFriendButton"]];
    if (!r49) goto label_0x0b2850;
    r50 = [(id)r49 isDescendantOfView:inRootView];
    if (!r50) goto label_0x0b2850;
    r51 = [self isViewOnMenuPassthroughBranch:r49];
    if ((r51 & 1)) goto label_0x0b2850;
    r52 = hook_or_fn_0x0bd2a4(r49, configureNativeNavContainersForEnabled, r49, @[@"navigationItemView", @"visitorButton", @"addFriendButton"]);
    if ((0 + 1) < r46) goto label_0x0b27dc;
    r53 = [(id)r45 countByEnumeratingWithState:&local_0x30 objects:&local_0xb8 count:16];
    if (r53) goto label_0x0b27d8;
    r54 = [self navBar];
    r55 = [(id)r54 passthroughMenuTap];
    if (r53 == r55) goto label_0x0b28c8;
    r56 = [self navBar];
    r57 = [(id)r56 setPassthroughMenuTap:r53];
    if ((*stack_chk_guard) != configureNativeNavContainersForEnabled) goto label_0x0b28e8;
    return;

label_0x0b28e8: ;

label_0x0b2490: ;
label_0x0b2588: ;
label_0x0b2598: ;
label_0x0b25a4: ;
label_0x0b2624: ;
label_0x0b2638: ;
label_0x0b26a4: ;
label_0x0b26ac: ;
label_0x0b26b0: ;
label_0x0b26d4: ;
label_0x0b2798: ;
label_0x0b27a4: ;
label_0x0b27b0: ;
label_0x0b27dc: ;
label_0x0b2850: ;
label_0x0b2854: ;
label_0x0b286c: ;
label_0x0b28c8: ;
    return;
}

// [0x0b28ec..0x0b2a5c]
- (void)hideSiblingsKeepingBranchTo:(id)hideSiblingsKeepingBranchTo inContainer:(id)inContainer {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12, r13, r14, r15, r16;
    DYVal r17, r18, r19, r20, r21, r22;
    DYVal local_0x0, local_0x40;
    DYVal stack_chk_guard, v8;
    double d0 = 0.0, d10 = 0.0, d9 = 0.0;
    if (!inContainer) goto label_0x0b2a40;
    if (inContainer == hideSiblingsKeepingBranchTo) goto label_0x0b2a40;
    r1 = [UIColor clearColor];
    r2 = [inContainer setBackgroundColor:r1];
    r3 = inContainer.isHidden;
    if (!r3) goto label_0x0b293c;
    r4 = [inContainer setHidden:0];
    r5 = inContainer.alpha;
    if (hideSiblingsKeepingBranchTo <= 0.999) goto label_0x0b2954;
    r6 = [inContainer setAlpha:1];
    r7 = [inContainer isUserInteractionEnabled];
    if ((r7 & 1)) goto label_0x0b2964;
    r8 = [inContainer setUserInteractionEnabled:1];
    r9 = inContainer.subviews;
    r10 = [(id)r9 countByEnumeratingWithState:&local_0x0 objects:&local_0x40 count:16];
    if (!r10) goto label_0x0b2a3c;

label_0x0b29a4: ;
    if ((*v8) == g_data_0x5c0000) goto label_0x0b29b4;
    r11 = DY_SDK_CALL(objc_enumerationMutation, r9);
    if ((*v8)[0] == hideSiblingsKeepingBranchTo) goto label_0x0b29dc;
    r12 = [hideSiblingsKeepingBranchTo isDescendantOfView:(*v8)[0]];
    if (!r12) goto label_0x0b2a20;
    r13 = [self hideSiblingsKeepingBranchTo:hideSiblingsKeepingBranchTo inContainer:(*v8)[0]];
    goto label_0x0b2a28;
    r14 = [(*v8)[0] isHidden];
    if (!r14) goto label_0x0b29e8;
    r15 = [(*v8)[0] setHidden:0];

label_0x0b29e8: ;
    r16 = DY_SDK_CALL(objc_setAssociatedObject, (*v8)[0], g_data_0x88b2a0, kCFBooleanTrue, 1);
    r17 = [(*v8)[0] alpha];
    if ((d0 + d9) <= d10) goto label_0x0b2a0c;
    r18 = [(*v8)[0] setAlpha:(d0 + d9)];
    r19 = [(*v8)[0] isUserInteractionEnabled];
    if ((r19 & 1)) goto label_0x0b2a28;
    r20 = [(*v8)[0] setUserInteractionEnabled:1];
    goto label_0x0b2a28;

label_0x0b2a20: ;
    r21 = hook_or_fn_0x0bd2a4((*v8)[0], 1);
    if ((0 + 1) < r10) goto label_0x0b29a8;
    r22 = [(id)r9 countByEnumeratingWithState:&local_0x0 objects:&local_0x40 count:16];
    if (r22) goto label_0x0b29a4;
    if ((*stack_chk_guard) != v8) goto label_0x0b2a58;
    return;

label_0x0b2a58: ;

label_0x0b293c: ;
label_0x0b2954: ;
label_0x0b2964: ;
label_0x0b29a8: ;
label_0x0b29b4: ;
label_0x0b29dc: ;
label_0x0b2a0c: ;
label_0x0b2a28: ;
label_0x0b2a3c: ;
label_0x0b2a40: ;
    return;
}

// [0x0b2a5c..0x0b2ae4]
- (void)restoreAlphaRecursivelyInView:(id)restoreAlphaRecursivelyInView {
    DYVal r1, r2, r3, r4, r5, r6;
    DYVal local_0x0, local_0x48;
    DYVal stack_chk_guard, v8;
    if (!restoreAlphaRecursivelyInView) goto label_0x0b2acc;
    r1 = hook_or_fn_0x0bd2a4(restoreAlphaRecursivelyInView, 0, restoreAlphaRecursivelyInView);
    r2 = restoreAlphaRecursivelyInView.subviews;
    r3 = [(id)r2 countByEnumeratingWithState:&local_0x0 objects:&local_0x48 count:16];
    if (!r3) goto label_0x0b2ac8;

label_0x0b2a9c: ;
    if ((*v8) == (*(*stack_chk_guard))) goto label_0x0b2aac;
    r4 = DY_SDK_CALL(objc_enumerationMutation, r2);
    r5 = [self restoreAlphaRecursivelyInView:(*v8)[0]];
    if ((0 + 1) < r3) goto label_0x0b2aa0;
    r6 = [(id)r2 countByEnumeratingWithState:&local_0x0 objects:&local_0x48 count:16];
    if (r6) goto label_0x0b2a9c;
    if ((*stack_chk_guard) != (*v8)) goto label_0x0b2ae0;
    return;

label_0x0b2ae0: ;

label_0x0b2aa0: ;
label_0x0b2aac: ;
label_0x0b2ac8: ;
label_0x0b2acc: ;
    return;
}

// [0x0b2ae4..0x0b2be4]
- (BOOL)isInsideTKKSManagedView:(id)isInsideTKKSManagedView {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10;
    if (!isInsideTKKSManagedView) goto label_0x0b2bcc;
    r1 = [isInsideTKKSManagedView tag];
    if (r1 == 0xbdf75) goto label_0x0b2bc8;
    r2 = [isInsideTKKSManagedView tag];
    if (r2 == (0xbdf75 + 1)) goto label_0x0b2bc8;
    r3 = [isInsideTKKSManagedView tag];
    if (r3 == (0xbdf75 + 2)) goto label_0x0b2bc8;
    r4 = [isInsideTKKSManagedView tag];
    if (r4 == (0xbdf75 + 3)) goto label_0x0b2bc8;
    r5 = [isInsideTKKSManagedView tag];
    if (r5 == (0xbdf75 + 4)) goto label_0x0b2bc8;
    r6 = DY_SDK_CALL(objc_getAssociatedObject, isInsideTKKSManagedView, g_data_0x88b2a8, isInsideTKKSManagedView);
    if (r6) goto label_0x0b2bc8;
    r7 = [isInsideTKKSManagedView class];
    r8 = DY_SDK_CALL(NSStringFromClass, r7, g_data_0x88b2a8, isInsideTKKSManagedView);
    r9 = [(id)r8 hasPrefix:@"TKKS"];
    if ((r9 & 1)) goto label_0x0b2bc8;
    r10 = isInsideTKKSManagedView.superview;
    if (!r10) goto label_0x0b2bcc;
    goto label_0x0b2b20;

label_0x0b2bcc: ;
    return (r10 != 0);

label_0x0b2b20: ;
label_0x0b2bc8: ;
    return (BOOL)DYVal();
}

// [0x0b2be4..0x0b2bec]
- (BOOL)isNearWhiteOrLightGrayColor:(id)isNearWhiteOrLightGrayColor {
    return [self isNearWhiteOrLightGrayColor:isNearWhiteOrLightGrayColor forView:0];
}

// [0x0b2bec..0x0b2f14]
- (BOOL)isNearWhiteOrLightGrayColor:(id)isNearWhiteOrLightGrayColor forView:(id)forView {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11;
    DYVal local_0x10, local_0x18, local_0x20, local_0x28, local_0x8;
    DYVal v0;
    double d0 = 0.0, d2 = 0.0, d3 = 0.0, d4 = 0.0, d5 = 0.0, d8 = 0.0;
    if (!isNearWhiteOrLightGrayColor) goto label_0x0b2d50;
    r1 = [UIColor clearColor];
    if (isNearWhiteOrLightGrayColor == r1) goto label_0x0b2d50;
    if (!forView) goto label_0x0b2c7c;
    r2 = [forView traitCollection];
    if (!r2) goto label_0x0b2c7c;
    r3 = [forView traitCollection];
    r4 = [isNearWhiteOrLightGrayColor resolvedColorWithTraitCollection:r3];
    if (!r4) goto label_0x0b2eec;

label_0x0b2c7c: ;
    r5 = [UIColor clearColor];
    if (r4 == r5) goto label_0x0b2eec;
    r6 = [(id)r4 getRed:&local_0x28 green:&local_0x20 blue:&local_0x18 alpha:&local_0x10];
    if (!r6) goto label_0x0b2d58;
    if (d0 > 0.04) goto label_0x0b2eec;
    if (d4 <= 0.78) goto label_0x0b2d10;
    if (d3 <= 0.78) goto label_0x0b2d10;
    if (0.04 <= 0.78) goto label_0x0b2d10;
    if ((d2 - d5) > 0.14) goto label_0x0b2d8c;

label_0x0b2d10: ;
    goto label_0x0b2e30;

label_0x0b2d50: ;
    goto label_0x0b2ef4;
    r7 = [(id)r4 getWhite:&local_0x8 alpha:&local_0x10];
    if (!r7) goto label_0x0b2d94;
    if (d0 < 0.04) goto label_0x0b2eec;
    if (0.04 <= 0.78) goto label_0x0b2e14;

label_0x0b2d8c: ;
    goto label_0x0b2ef0;
    r8 = [(id)r4 CGColor];
    if (!r8) goto label_0x0b2ef0;
    r9 = DY_SDK_CALL(CGColorGetAlpha, r8);
    if (d8 > 0.04) goto label_0x0b2eec;
    r10 = DY_SDK_CALL(CGColorGetNumberOfComponents, r8);
    r11 = DY_SDK_CALL(CGColorGetComponents, r8);
    if (!r11) goto label_0x0b2eec;
    if (r10 != 2) goto label_0x0b2e38;
    if ((*r11) > 0.78) goto label_0x0b2d8c;
    if (d8 < 0.82) goto label_0x0b2eec;
    goto label_0x0b2ef0;

label_0x0b2e14: ;

label_0x0b2e30: ;
    goto label_0x0b2ef0;

label_0x0b2e38: ;
    if (r10 < 4) goto label_0x0b2eec;
    if ((*v0) <= 0.78) goto label_0x0b2e9c;
    if (d3 <= 0.78) goto label_0x0b2e9c;
    if (v0[0x10] <= 0.78) goto label_0x0b2e9c;
    if ((d2 - d4) > 0.14) goto label_0x0b2d8c;

label_0x0b2e9c: ;
    goto label_0x0b2ef0;

label_0x0b2eec: ;
    return 0;

label_0x0b2d58: ;
label_0x0b2d94: ;
label_0x0b2ef0: ;
label_0x0b2ef4: ;
    return (BOOL)DYVal();
}

// [0x0b2f14..0x0b30b8]
- (BOOL)isVibrantActionButton:(id)isVibrantActionButton {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11;
    DYVal local_0x0, local_0x10, local_0x18, local_0x8;
    double d0 = 0.0, d2 = 0.0;
    if (!isVibrantActionButton) goto label_0x0b2f6c;
    r1 = [isVibrantActionButton backgroundColor];
    if (!r1) goto label_0x0b2f74;
    r2 = [UIColor clearColor];
    if (r1 == r2) goto label_0x0b2f74;
    goto label_0x0b2fe0;

label_0x0b2f6c: ;
    goto label_0x0b30a0;

label_0x0b2f74: ;
    r3 = isVibrantActionButton.layer;
    r4 = [(id)r3 backgroundColor];
    if (!r1) goto label_0x0b2fa0;
    if (r4) goto label_0x0b2fa4;
    goto label_0x0b2fe0;

label_0x0b2fa0: ;
    if (!r4) goto label_0x0b30b0;

label_0x0b2fa4: ;
    r5 = isVibrantActionButton.layer;
    r6 = [(id)r5 backgroundColor];
    r7 = [UIColor colorWithCGColor:r6];
    if (!r7) goto label_0x0b308c;

label_0x0b2fe0: ;
    r8 = [UIColor clearColor];
    if (r7 == r8) goto label_0x0b308c;
    r9 = [isVibrantActionButton traitCollection];
    r10 = [(id)r7 resolvedColorWithTraitCollection:r9];
    r11 = [(id)r10 getRed:&local_0x18 green:&local_0x10 blue:&local_0x8 alpha:&local_0x0];
    if (!r11) goto label_0x0b3098;
    if (d0 < 0.35) goto label_0x0b3098;
    if ((d0 - d2) >= 0.14) goto label_0x0b3094;
    goto label_0x0b3098;

label_0x0b308c: ;
    goto label_0x0b309c;

label_0x0b3094: ;

label_0x0b3098: ;
    return 1;

label_0x0b30b0: ;
    goto label_0x0b309c;

label_0x0b309c: ;
label_0x0b30a0: ;
    return (BOOL)DYVal();
}

// [0x0b30b8..0x0b31d0]
- (BOOL)isProtectedProfileMediaView:(id)isProtectedProfileMediaView {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12, r13, r14, r15, r16;
    if (!isProtectedProfileMediaView) goto label_0x0b30f8;
    r1 = [TKKSGlassCardView class];
    r2 = DY_SDK_CALL(objc_opt_isKindOfClass, isProtectedProfileMediaView, r1, isProtectedProfileMediaView);
    if ((r2 & 1)) goto label_0x0b30f0;
    r3 = [TKKSBackgroundView class];
    r4 = DY_SDK_CALL(objc_opt_isKindOfClass, isProtectedProfileMediaView, r3, isProtectedProfileMediaView);
    if (!(r4 & 1)) goto label_0x0b3100;

label_0x0b30f0: ;
    goto label_0x0b31ac;

label_0x0b30f8: ;
    goto label_0x0b31ac;
    r5 = [isProtectedProfileMediaView class];
    r6 = DY_SDK_CALL(NSStringFromClass, r5);
    r7 = [(id)r6 containsString:@"MKMap"];
    if ((r7 & 1)) goto label_0x0b31a4;
    r8 = [(id)r6 containsString:@"AMap"];
    if ((r8 & 1)) goto label_0x0b31a4;
    r9 = [(id)r6 containsString:@"MAMap"];
    if ((r9 & 1)) goto label_0x0b31a4;
    r10 = [(id)r6 containsString:@"BDMap"];
    if ((r10 & 1)) goto label_0x0b31a4;
    r11 = [(id)r6 containsString:@"BMKMap"];
    if ((r11 & 1)) goto label_0x0b31a4;
    r12 = [(id)r6 containsString:@"QMap"];
    if ((r12 & 1)) goto label_0x0b31a4;
    r13 = [(id)r6 containsString:@"GMSMap"];
    if ((r13 & 1)) goto label_0x0b31a4;
    r14 = [(id)r6 containsString:@"POIMap"];
    if ((r14 & 1)) goto label_0x0b31a4;
    r15 = [(id)r6 containsString:@"AWEPOIMap"];
    if (!(r15 & 1)) goto label_0x0b31bc;

label_0x0b31a4: ;
    return 1;

label_0x0b31bc: ;
    r16 = [(id)r6 containsString:@"MapView"];
    goto label_0x0b31a8;

label_0x0b3100: ;
label_0x0b31a8: ;
label_0x0b31ac: ;
    return (BOOL)DYVal();
}

// [0x0b31d0..0x0b337c]
- (BOOL)viewContainsKeyword:(id)viewContainsKeyword inView:(id)inView depth:(NSInteger)depth {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12, r13, r14, r15, r16;
    DYVal r17, r18, r19, r20, r21;
    DYVal local_0x0, local_0x48;
    DYVal stack_chk_guard, v0, v8;
    if (!inView) goto label_0x0b3348;
    r1 = viewContainsKeyword.length;
    if (((depth >> 63) & 1)) goto label_0x0b335c;
    if (!r1) goto label_0x0b335c;
    r2 = [UILabel class];
    r3 = DY_SDK_CALL(objc_opt_isKindOfClass, inView, r2, viewContainsKeyword, inView);
    if (!(r3 & 1)) goto label_0x0b3240;
    r4 = [inView text];
    r5 = [(id)r4 length];
    if (!r5) goto label_0x0b3280;
    r6 = [inView text];
    goto label_0x0b3278;
    r7 = [UIButton class];
    r8 = DY_SDK_CALL(objc_opt_isKindOfClass, inView, r7, viewContainsKeyword, inView);
    if (!(r8 & 1)) goto label_0x0b32e4;
    r9 = [inView currentTitle];
    r10 = [(id)r9 length];
    if (!r10) goto label_0x0b3294;
    r11 = [inView currentTitle];

label_0x0b3278: ;
    goto label_0x0b32b8;

label_0x0b3280: ;
    r12 = [inView attributedText];
    goto label_0x0b32a4;

label_0x0b3294: ;
    r13 = [inView currentAttributedTitle];

label_0x0b32a4: ;
    r14 = [(id)v0 string];
    r15 = [(id)r14 length];
    if (!r15) goto label_0x0b32dc;
    r16 = [(id)r14 containsString:viewContainsKeyword];
    if (!r16) goto label_0x0b32dc;
    goto label_0x0b3354;

label_0x0b32e4: ;
    if (!depth) goto label_0x0b3348;
    r17 = inView.subviews;
    r18 = [(id)r17 countByEnumeratingWithState:&local_0x0 objects:&local_0x48 count:16];
    if (!r18) goto label_0x0b3344;

label_0x0b3308: ;
    if ((*v8) == (*v8)) goto label_0x0b3318;
    r19 = DY_SDK_CALL(objc_enumerationMutation, r17);

label_0x0b3318: ;
    r20 = [self viewContainsKeyword:viewContainsKeyword inView:v8[0] depth:(depth - 1)];
    if ((r20 & 1)) goto label_0x0b3350;
    if ((0 + 1) < r18) goto label_0x0b330c;
    r21 = [(id)r17 countByEnumeratingWithState:&local_0x0 objects:&local_0x48 count:16];
    if (r21) goto label_0x0b3308;

label_0x0b3348: ;
    goto label_0x0b335c;

label_0x0b3350: ;

label_0x0b3354: ;
    if ((*stack_chk_guard) != v8) goto label_0x0b3378;
    return 1;

label_0x0b3378: ;

label_0x0b3240: ;
label_0x0b32b8: ;
label_0x0b32dc: ;
label_0x0b330c: ;
label_0x0b3344: ;
label_0x0b335c: ;
    return (BOOL)DYVal();
}

// [0x0b337c..0x0b3434]
- (BOOL)hasAncestorClassContaining:(id)hasAncestorClassContaining forView:(id)forView maxHops:(NSInteger)maxHops {
    DYVal r1, r2, r3, r4, r5, r6;
    if (!forView) goto label_0x0b3414;
    r1 = hasAncestorClassContaining.length;
    if (!r1) goto label_0x0b3414;
    r2 = forView.superview;

label_0x0b33c0: ;
    if ((r2 < 0) != 1) goto label_0x0b341c;
    r3 = [(id)r2 class];
    r4 = DY_SDK_CALL(NSStringFromClass, r3);
    r5 = [(id)r4 containsString:hasAncestorClassContaining];
    if ((r5 & 1)) goto label_0x0b341c;
    r6 = [(id)r2 superview];
    goto label_0x0b33c0;

label_0x0b3414: ;
    goto label_0x0b3420;
    return 0;

label_0x0b341c: ;
label_0x0b3420: ;
    return (BOOL)DYVal();
}

// [0x0b3434..0x0b352c]
- (BOOL)containsLynxCanvasInView:(id)containsLynxCanvasInView depth:(NSInteger)depth {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9;
    DYVal local_0x0, local_0x48;
    DYVal stack_chk_guard, v30, v8;
    if (!containsLynxCanvasInView) goto label_0x0b3498;
    if (((depth >> 63) & 1)) goto label_0x0b3498;
    r1 = [containsLynxCanvasInView class];
    r2 = DY_SDK_CALL(NSStringFromClass, r1, v30, containsLynxCanvasInView, depth);
    r3 = [(id)r2 containsString:@"BDXView"];
    if ((r3 & 1)) goto label_0x0b3490;
    r4 = [(id)r2 containsString:@"LynxView"];
    if (!(r4 & 1)) goto label_0x0b34b0;

label_0x0b3490: ;
    if ((*stack_chk_guard) != v8) goto label_0x0b3528;
    return 1;

label_0x0b34b0: ;
    if (!depth) goto label_0x0b3520;
    r5 = containsLynxCanvasInView.subviews;
    r6 = [(id)r5 countByEnumeratingWithState:&local_0x0 objects:&local_0x48 count:16];
    if (!r6) goto label_0x0b3518;

label_0x0b34d8: ;
    if ((*v8) == (*v8)) goto label_0x0b34e8;
    r7 = DY_SDK_CALL(objc_enumerationMutation, r5);
    r8 = [self containsLynxCanvasInView:(*v8)[0] depth:(depth - 1)];
    if ((r8 & 1)) goto label_0x0b3514;
    if ((0 + 1) < r6) goto label_0x0b34dc;
    r9 = [(id)r5 countByEnumeratingWithState:&local_0x0 objects:&local_0x48 count:16];
    if (r9) goto label_0x0b34d8;
    goto label_0x0b3518;

label_0x0b3514: ;
    goto label_0x0b3494;

label_0x0b3520: ;
    goto label_0x0b3494;

label_0x0b3528: ;

label_0x0b3494: ;
label_0x0b3498: ;
label_0x0b34dc: ;
label_0x0b34e8: ;
label_0x0b3518: ;
    return (BOOL)DYVal();
}

// [0x0b352c..0x0b3b14]
- (void)lockClearNeutralBgOnView:(id)lockClearNeutralBgOnView {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12, r13, r14, r15, r16;
    DYVal r17, r18, r19, r20, r21, r22, r23, r24, r25, r26, r27, r28, r29, r30, r31, r32;
    DYVal r33, r34, r35, r36, r37, r38, r39, r40, r41, r42, r43, r44, r45, r46, r47, r48;
    DYVal r49, r50, r51, r52, r53, r54, r55, r56, r57, r58, r59, r60, r61, r62, r63, r64;
    DYVal r65, r66, r67, r68, r69, r70, r71, r72, r73, r74, r75, r76, r77, r78, r79, r80;
    DYVal r81, r82, r83, r84, r85, r86, r87, r88, r89, r90;
    DYVal local_0x138, local_0x30, local_0x70, local_0xb8;
    DYVal stack_chk_guard, v0, v29, v30, v8;
    double d0 = 0.0, d10 = 0.0, d2 = 0.0, d3 = 0.0, d8 = 0.0, d9 = 0.0;
    if (!lockClearNeutralBgOnView) goto label_0x0b3af8;
    r1 = [self isInsideTKKSManagedView:lockClearNeutralBgOnView];
    if ((r1 & 1)) goto label_0x0b3af8;
    r2 = [self isProtectedProfileMediaView:lockClearNeutralBgOnView];
    if ((r2 & 1)) goto label_0x0b3af8;
    r3 = [self isVibrantActionButton:lockClearNeutralBgOnView];
    if ((r3 & 1)) goto label_0x0b3af8;
    r4 = [lockClearNeutralBgOnView class];
    r5 = DY_SDK_CALL(NSStringFromClass, r4, v30, lockClearNeutralBgOnView);
    r6 = [(id)r5 containsString:@"AWEBaseListSectionBackgroundView"];
    if ((r6 & 1)) goto label_0x0b35a8;
    r7 = [(id)r5 containsString:@"_UISystemBackgroundView"];
    if (!r7) goto label_0x0b3604;

label_0x0b35a8: ;
    r8 = DY_SDK_CALL(objc_setAssociatedObject, lockClearNeutralBgOnView, g_data_0x88b2b0, kCFBooleanTrue, 1);
    r9 = [UIColor clearColor];
    r10 = [lockClearNeutralBgOnView setBackgroundColor:r9];
    r11 = [UIColor clearColor];
    r12 = [(id)r11 CGColor];
    r13 = lockClearNeutralBgOnView.layer;
    r14 = [(id)r13 setBackgroundColor:r12];
    r15 = [lockClearNeutralBgOnView setHidden:1];
    goto label_0x0b3af4;

label_0x0b3604: ;
    r16 = [lockClearNeutralBgOnView backgroundColor];
    r17 = [self isNearWhiteOrLightGrayColor:r16 forView:lockClearNeutralBgOnView];
    if (!r17) goto label_0x0b364c;
    r18 = DY_SDK_CALL(objc_setAssociatedObject, lockClearNeutralBgOnView, r12[0x2b0], kCFBooleanTrue, 1);
    r19 = [UIColor clearColor];
    r20 = [lockClearNeutralBgOnView setBackgroundColor:r19];

label_0x0b364c: ;
    r21 = lockClearNeutralBgOnView.layer;
    r22 = [(id)r21 backgroundColor];
    if (!r22) goto label_0x0b36dc;
    r23 = [UIColor colorWithCGColor:r22];
    r24 = [self isNearWhiteOrLightGrayColor:r23 forView:lockClearNeutralBgOnView];
    if (!r24) goto label_0x0b36d8;
    r25 = DY_SDK_CALL(objc_setAssociatedObject, lockClearNeutralBgOnView, r12[0x2b0], kCFBooleanTrue, 1);
    r26 = [UIColor clearColor];
    r27 = [(id)r26 CGColor];
    r28 = lockClearNeutralBgOnView.layer;
    r29 = [(id)r28 setBackgroundColor:r27];
    r30 = hook_or_fn_0x038560(r23, 15, 0, 0);
    if (!r30) goto label_0x0b37d4;
    r31 = [UIButton class];
    r32 = DY_SDK_CALL(objc_opt_isKindOfClass, lockClearNeutralBgOnView, r31, 0, 0);
    if (!(r32 & 1)) goto label_0x0b37d4;
    r33 = [lockClearNeutralBgOnView configuration];
    if (!r33) goto label_0x0b37cc;
    r34 = [(id)r33 background];
    r35 = [lockClearNeutralBgOnView tintColor];
    r36 = [(id)r34 resolvedBackgroundColorForTintColor:r35];
    r37 = [self isNearWhiteOrLightGrayColor:r36 forView:lockClearNeutralBgOnView];
    if (!r37) goto label_0x0b37c4;
    r38 = [(id)r33 copy];
    r39 = [UIColor clearColor];
    r40 = [(id)r38 background];
    r41 = [(id)r40 setBackgroundColor:r39];
    r42 = [(id)r38 background];
    r43 = [(id)r42 setBackgroundColorTransformer:0];
    r44 = [lockClearNeutralBgOnView setConfiguration:r38];
    goto label_0x0b37cc;

label_0x0b37c4: ;

label_0x0b37d4: ;
    r45 = lockClearNeutralBgOnView.layer;
    r46 = [(id)r45 sublayers];
    r47 = [CAGradientLayer class];
    r48 = DY_SDK_CALL(objc_opt_isKindOfClass, r45, r47);
    if ((r48 & 1)) goto label_0x0b3810;
    r49 = [CAShapeLayer class];
    r50 = DY_SDK_CALL(objc_opt_isKindOfClass, r45, r49);
    if (!(r50 & 1)) goto label_0x0b3854;

label_0x0b3810: ;
    if (!r46) goto label_0x0b3828;
    r51 = [(id)r46 arrayByAddingObject:r45];
    goto label_0x0b3844;

label_0x0b3828: ;
    r52 = [NSArray arrayWithObjects:(v29 - 0x88) count:1];

label_0x0b3844: ;

label_0x0b3854: ;
    r53 = [(id)v0 countByEnumeratingWithState:&local_0x70 objects:&local_0x138 count:16];
    if (!r53) goto label_0x0b3ab8;

label_0x0b388c: ;
    if ((*v8) == (*v8)) goto label_0x0b389c;
    r54 = DY_SDK_CALL(objc_enumerationMutation, v0);

label_0x0b389c: ;
    if (v8[0] == r45) goto label_0x0b38c4;
    r55 = [v8[0] delegate];
    if (r55) goto label_0x0b3a98;
    r56 = [v8[0] bounds];
    if (d2 > d8) goto label_0x0b3a98;
    r57 = [v8[0] bounds];
    if (d3 > d9) goto label_0x0b3a98;
    r58 = [CAShapeLayer class];
    r59 = DY_SDK_CALL(objc_opt_isKindOfClass, v8[0], r58);
    if (!(r59 & 1)) goto label_0x0b3948;
    r60 = [v8[0] fillColor];
    if (!r60) goto label_0x0b3a94;
    r61 = [v8[0] fillColor];
    r62 = [UIColor colorWithCGColor:r61];
    r63 = [self isNearWhiteOrLightGrayColor:r62 forView:lockClearNeutralBgOnView];
    if (!r63) goto label_0x0b3a90;
    r64 = [UIColor clearColor];
    r65 = [(id)r64 CGColor];
    r66 = [v8[0] setFillColor:r65];
    goto label_0x0b3a90;
    r67 = [CAGradientLayer class];
    r68 = DY_SDK_CALL(objc_opt_isKindOfClass, v8[0], r67, r65, lockClearNeutralBgOnView);
    if (!(r68 & 1)) goto label_0x0b3a18;
    r69 = [v8[0] colors];
    r70 = [(id)r69 countByEnumeratingWithState:&local_0x30 objects:&local_0xb8 count:16];
    if (!r70) goto label_0x0b3a7c;

label_0x0b3990: ;
    if ((*v8) == @selector(iconOnlyMode)) goto label_0x0b39a0;
    r71 = DY_SDK_CALL(objc_enumerationMutation, r69);

label_0x0b39a0: ;
    if (!v8[0]) goto label_0x0b39e8;
    r72 = DY_SDK_CALL(CGColorGetAlpha, v8[0]);
    if (d0 > d10) goto label_0x0b39e8;
    r73 = [UIColor colorWithCGColor:v8[0]];
    r74 = [self isNearWhiteOrLightGrayColor:r73 forView:lockClearNeutralBgOnView];
    if (!r74) goto label_0x0b3a7c;
    if ((0 + 1) < r70) goto label_0x0b3994;
    r75 = [(id)r69 countByEnumeratingWithState:&local_0x30 objects:&local_0xb8 count:16];
    if (r75) goto label_0x0b3990;
    if (!(1 & 1)) goto label_0x0b3a80;
    r76 = [v8[0] setColors:0];
    goto label_0x0b3a80;

label_0x0b3a18: ;
    r77 = [v8[0] backgroundColor];
    if (!r77) goto label_0x0b3a98;
    r78 = [v8[0] backgroundColor];
    r79 = [lockClearNeutralBgOnView[0xbb0] colorWithCGColor:r78];
    r80 = [(id)r75 isNearWhiteOrLightGrayColor:r79 forView:@selector(iconOnlyMode)];
    if (!r80) goto label_0x0b3a98;
    r81 = [lockClearNeutralBgOnView[0xbb0] clearColor];
    r82 = [(id)r81 CGColor];
    r83 = [v8[0] setBackgroundColor:r82];
    goto label_0x0b3a94;

label_0x0b3a80: ;

label_0x0b3a90: ;

label_0x0b3a98: ;
    if ((0 + 1) < r53) goto label_0x0b3890;
    r84 = [self countByEnumeratingWithState:&local_0x70 objects:&local_0x138 count:16];
    if (r84) goto label_0x0b388c;
    if (!(1 & 1)) goto label_0x0b3ae8;
    r85 = [lockClearNeutralBgOnView isOpaque];
    if (!r85) goto label_0x0b3ae8;
    r86 = [UIImageView class];
    r87 = DY_SDK_CALL(objc_opt_isKindOfClass, lockClearNeutralBgOnView, r86, &local_0x70, &local_0x138);
    if ((r87 & 1)) goto label_0x0b3ae8;
    r88 = [UILabel class];
    r89 = DY_SDK_CALL(objc_opt_isKindOfClass, lockClearNeutralBgOnView, r88, &local_0x70, &local_0x138);
    if ((r89 & 1)) goto label_0x0b3ae8;
    r90 = [lockClearNeutralBgOnView setOpaque:0];
    if ((*stack_chk_guard) != @selector(iconOnlyMode)) goto label_0x0b3b10;
    return;

label_0x0b3b10: ;

label_0x0b36d8: ;
label_0x0b36dc: ;
label_0x0b37cc: ;
label_0x0b3890: ;
label_0x0b38c4: ;
label_0x0b3948: ;
label_0x0b3994: ;
label_0x0b39e8: ;
label_0x0b3a7c: ;
label_0x0b3a94: ;
label_0x0b3ab8: ;
label_0x0b3ae8: ;
label_0x0b3af4: ;
label_0x0b3af8: ;
    return;
}

// [0x0b3b14..0x0b3b18]
- (void)clearNeutralLayerFillOnView:(id)clearNeutralLayerFillOnView {
    [self lockClearNeutralBgOnView:clearNeutralLayerFillOnView];
    return;
}

// [0x0b3b18..0x0b4014]
- (void)clearSystemBackgroundAndDecorationsOnRow:(id)clearSystemBackgroundAndDecorationsOnRow {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12, r13, r14, r15, r16;
    DYVal r17, r18, r19, r20, r21, r22, r23, r24, r25, r26, r27, r28, r29, r30, r31, r32;
    DYVal r33, r34, r35, r36, r37, r38, r39, r40, r41, r42, r43, r44, r45, r46, r47, r48;
    DYVal r49, r50, r51, r52, r53, r54, r55, r56, r57, r58, r59, r60, r61, r62, r63, r64;
    DYVal r65, r66, r67, r68, r69, r70, r71, r72, r73, r74, r75, r76, r77, r78, r79, r80;
    DYVal r81, r82, r83;
    DYVal local_0x20, local_0x60;
    DYVal stack_chk_guard, v8;
    if (!clearSystemBackgroundAndDecorationsOnRow) goto label_0x0b3f24;
    r1 = [self isInsideTKKSManagedView:clearSystemBackgroundAndDecorationsOnRow];
    if ((r1 & 1)) goto label_0x0b3f24;
    r2 = [self isProtectedProfileMediaView:clearSystemBackgroundAndDecorationsOnRow];
    if ((r2 & 1)) goto label_0x0b3f24;
    r3 = DY_SDK_CALL(objc_setAssociatedObject, clearSystemBackgroundAndDecorationsOnRow, g_data_0x88b2b0, kCFBooleanTrue, 1);
    r4 = [clearSystemBackgroundAndDecorationsOnRow backgroundColor];
    r5 = [UIColor clearColor];
    if (r4 == r5) goto label_0x0b3ba0;
    r6 = [UIColor clearColor];
    r7 = [clearSystemBackgroundAndDecorationsOnRow setBackgroundColor:r6];

label_0x0b3ba0: ;
    r8 = [UIColor clearColor];
    r9 = [(id)r8 CGColor];
    r10 = clearSystemBackgroundAndDecorationsOnRow.layer;
    r11 = [(id)r10 setBackgroundColor:r9];
    r12 = [clearSystemBackgroundAndDecorationsOnRow setOpaque:0];
    r13 = [UITableViewCell class];
    r14 = DY_SDK_CALL(objc_opt_isKindOfClass, clearSystemBackgroundAndDecorationsOnRow, r13, 0);
    if ((r14 & 1)) goto label_0x0b3bf4;
    r15 = [UICollectionViewCell class];
    r16 = DY_SDK_CALL(objc_opt_isKindOfClass, clearSystemBackgroundAndDecorationsOnRow, r15, 0);
    if (!(r16 & 1)) goto label_0x0b3f38;
    r17 = [clearSystemBackgroundAndDecorationsOnRow backgroundView];
    if (!r17) goto label_0x0b3c94;
    r18 = [clearSystemBackgroundAndDecorationsOnRow backgroundView];
    r19 = [TKKSGlassCardView class];
    r20 = DY_SDK_CALL(objc_opt_isKindOfClass, r18, r19, 0);
    if ((r20 & 1)) goto label_0x0b3c94;
    r21 = [clearSystemBackgroundAndDecorationsOnRow backgroundView];
    r22 = DY_SDK_CALL(objc_setAssociatedObject, r21, g_data_0x88b2b0, kCFBooleanTrue, 1);
    r23 = [UIColor clearColor];
    r24 = [clearSystemBackgroundAndDecorationsOnRow backgroundView];
    r25 = [(id)r24 setBackgroundColor:r23];
    r26 = [clearSystemBackgroundAndDecorationsOnRow backgroundView];
    r27 = [(id)r26 setHidden:1];

label_0x0b3c94: ;
    r28 = [clearSystemBackgroundAndDecorationsOnRow selectedBackgroundView];
    if (!r28) goto label_0x0b3cf4;
    r29 = [clearSystemBackgroundAndDecorationsOnRow selectedBackgroundView];
    r30 = DY_SDK_CALL(objc_setAssociatedObject, r29, g_data_0x88b2b0, kCFBooleanTrue, 1);
    r31 = [UIColor clearColor];
    r32 = [clearSystemBackgroundAndDecorationsOnRow selectedBackgroundView];
    r33 = [(id)r32 setBackgroundColor:r31];

label_0x0b3cf4: ;
    r34 = [clearSystemBackgroundAndDecorationsOnRow backgroundConfiguration];
    r35 = hook_or_fn_0x0c0a1c(r34);
    if (!(r35 & 1)) goto label_0x0b3d34;

label_0x0b3d14: ;
    r36 = [UIBackgroundConfiguration clearConfiguration];
    r37 = [clearSystemBackgroundAndDecorationsOnRow setBackgroundConfiguration:r36];

label_0x0b3d34: ;
    r38 = clearSystemBackgroundAndDecorationsOnRow.contentView;
    if (!r38) goto label_0x0b3de4;
    r39 = DY_SDK_CALL(objc_setAssociatedObject, r38, g_data_0x88b2b0, kCFBooleanTrue, 1);
    r40 = [(id)r38 backgroundColor];
    r41 = [UIColor clearColor];
    if (r40 == r41) goto label_0x0b3da8;
    r42 = [UIColor clearColor];
    r43 = [(id)r38 setBackgroundColor:r42];

label_0x0b3da8: ;
    r44 = [UIColor clearColor];
    r45 = [(id)r44 CGColor];
    r46 = [(id)r38 layer];
    r47 = [(id)r46 setBackgroundColor:r45];
    r48 = [(id)r38 setOpaque:0];
    r49 = clearSystemBackgroundAndDecorationsOnRow.subviews;
    r50 = [(id)r49 countByEnumeratingWithState:&local_0x20 objects:&local_0x60 count:16];
    if (!r50) goto label_0x0b3f18;

label_0x0b3e10: ;
    if ((*v8) == (*v8)) goto label_0x0b3e20;
    r51 = DY_SDK_CALL(objc_enumerationMutation, r49);

label_0x0b3e20: ;
    if (v8[0] == r38) goto label_0x0b3ef0;
    r52 = [TKKSGlassCardView class];
    r53 = DY_SDK_CALL(objc_opt_isKindOfClass, v8[0], r52);
    if ((r53 & 1)) goto label_0x0b3ef0;
    r54 = [v8[0] class];
    r55 = DY_SDK_CALL(NSStringFromClass, r54, r52);
    r56 = [(id)r55 containsString:@"_UISystemBackgroundView"];
    if ((r56 & 1)) goto label_0x0b3e78;
    r57 = [(id)r55 containsString:@"AWEBaseListSectionBackgroundView"];
    if ((r57 & 1)) goto label_0x0b3e78;
    r58 = [(id)r55 containsString:@"CellBackgroundView"];
    if (!r58) goto label_0x0b3efc;
    r59 = DY_SDK_CALL(objc_setAssociatedObject, v8[0], g_data_0x88b2b0, kCFBooleanTrue, 1);
    r60 = [UIColor clearColor];
    r61 = [v8[0] setBackgroundColor:r60];
    r62 = [UIColor clearColor];
    r63 = [(id)r62 CGColor];
    r64 = [v8[0] layer];
    r65 = [(id)r64 setBackgroundColor:r63];
    r66 = [v8[0] setHidden:1];
    if ((0 + 1) < r50) goto label_0x0b3e14;
    goto label_0x0b3f0c;

label_0x0b3efc: ;
    r67 = [self lockClearNeutralBgOnView:v8[0]];
    goto label_0x0b3eec;
    r68 = [(id)r49 countByEnumeratingWithState:&local_0x20 objects:&local_0x60 count:16];
    if (r68) goto label_0x0b3e10;
    if ((*stack_chk_guard) != v8) goto label_0x0b4010;
    return;
    r69 = [UITableViewHeaderFooterView class];
    r70 = DY_SDK_CALL(objc_opt_isKindOfClass, clearSystemBackgroundAndDecorationsOnRow, r69, &local_0x20, &local_0x60);
    if (!(r70 & 1)) goto label_0x0b4008;
    r71 = [clearSystemBackgroundAndDecorationsOnRow backgroundView];
    if (!r71) goto label_0x0b3fe4;
    r72 = [clearSystemBackgroundAndDecorationsOnRow backgroundView];
    r73 = [TKKSGlassCardView class];
    r74 = DY_SDK_CALL(objc_opt_isKindOfClass, r72, r73, &local_0x20, &local_0x60);
    if ((r74 & 1)) goto label_0x0b3fe4;
    r75 = [clearSystemBackgroundAndDecorationsOnRow backgroundView];
    r76 = DY_SDK_CALL(objc_setAssociatedObject, r75, g_data_0x88b2b0, kCFBooleanTrue, 1);
    r77 = [UIColor clearColor];
    r78 = [clearSystemBackgroundAndDecorationsOnRow backgroundView];
    r79 = [(id)r78 setBackgroundColor:r77];
    r80 = [clearSystemBackgroundAndDecorationsOnRow backgroundView];
    r81 = [(id)r80 setHidden:1];

label_0x0b3fe4: ;
    r82 = [clearSystemBackgroundAndDecorationsOnRow backgroundConfiguration];
    r83 = hook_or_fn_0x0c0a1c(r82);
    if (r83) goto label_0x0b3d14;
    goto label_0x0b3d34;

label_0x0b4008: ;
    goto label_0x0b3de4;

label_0x0b4010: ;

label_0x0b3bf4: ;
label_0x0b3de4: ;
label_0x0b3e14: ;
label_0x0b3e78: ;
label_0x0b3eec: ;
label_0x0b3ef0: ;
label_0x0b3f0c: ;
label_0x0b3f18: ;
label_0x0b3f24: ;
label_0x0b3f38: ;
    return;
}

// [0x0b4014..0x0b43f4]
- (void)clearContainerBackgroundsInView:(id)clearContainerBackgroundsInView maxDepth:(NSInteger)maxDepth {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12, r13, r14, r15, r16;
    DYVal r17, r18, r19, r20, r21, r22, r23, r24, r25, r26, r27, r28, r29, r30, r31, r32;
    DYVal r33, r34, r35, r36, r37, r38, r39, r40, r41, r42, r43, r44, r45, r46, r47, r48;
    DYVal r49, r50, r51, r52, r53, r54, r55, r56, r57, r58, r59, r60, r61, r62, r63, r64;
    DYVal r65, r66, r67, r68, r69, r70, r71, r72, r73, r74, r75;
    DYVal local_0x0, local_0x40;
    DYVal stack_chk_guard, v8;
    if (!clearContainerBackgroundsInView) goto label_0x0b40fc;
    if (((maxDepth >> 63) & 1)) goto label_0x0b40fc;
    r1 = [self isInsideTKKSManagedView:clearContainerBackgroundsInView];
    if ((r1 & 1)) goto label_0x0b40fc;
    r2 = [self isProtectedProfileMediaView:clearContainerBackgroundsInView];
    if ((r2 & 1)) goto label_0x0b40fc;
    r3 = [self isVibrantActionButton:clearContainerBackgroundsInView];
    if ((r3 & 1)) goto label_0x0b40fc;
    r4 = [UIImageView class];
    r5 = DY_SDK_CALL(objc_opt_isKindOfClass, clearContainerBackgroundsInView, r4, clearContainerBackgroundsInView, maxDepth);
    if ((r5 & 1)) goto label_0x0b40fc;
    r6 = [UIVisualEffectView class];
    r7 = DY_SDK_CALL(objc_opt_isKindOfClass, clearContainerBackgroundsInView, r6, clearContainerBackgroundsInView, maxDepth);
    if ((r7 & 1)) goto label_0x0b40fc;
    r8 = [UILabel class];
    r9 = DY_SDK_CALL(objc_opt_isKindOfClass, clearContainerBackgroundsInView, r8, clearContainerBackgroundsInView, maxDepth);
    if ((r9 & 1)) goto label_0x0b40fc;
    r10 = [clearContainerBackgroundsInView class];
    r11 = DY_SDK_CALL(NSStringFromClass, r10, r8, clearContainerBackgroundsInView, maxDepth);
    r12 = [(id)r11 containsString:@"AWEBaseListSectionBackgroundView"];
    if ((r12 & 1)) goto label_0x0b40a0;
    r13 = [(id)r11 containsString:@"_UISystemBackgroundView"];
    if (!r13) goto label_0x0b4110;
    r14 = DY_SDK_CALL(objc_setAssociatedObject, clearContainerBackgroundsInView, g_data_0x88b2b0, kCFBooleanTrue, 1);
    r15 = [UIColor clearColor];
    r16 = [clearContainerBackgroundsInView setBackgroundColor:r15];
    r17 = [UIColor clearColor];
    r18 = [(id)r17 CGColor];
    r19 = clearContainerBackgroundsInView.layer;
    r20 = [(id)r19 setBackgroundColor:r18];
    r21 = [clearContainerBackgroundsInView setHidden:1];
    if ((*stack_chk_guard) != 0x88b000) goto label_0x0b43f0;
    return;

label_0x0b4110: ;
    r22 = [(id)r11 containsString:@"BDXView"];
    if ((r22 & 1)) goto label_0x0b4130;
    r23 = [(id)r11 containsString:@"LynxView"];
    if (!r23) goto label_0x0b41dc;
    r24 = DY_SDK_CALL(objc_setAssociatedObject, clearContainerBackgroundsInView, g_data_0x88b2b0, kCFBooleanTrue, 1);
    r25 = [clearContainerBackgroundsInView setOpaque:0];
    r26 = [clearContainerBackgroundsInView backgroundColor];
    r27 = [(id)r17 isNearWhiteOrLightGrayColor:r26 forView:clearContainerBackgroundsInView];
    if (!r27) goto label_0x0b4174;
    r28 = [UIColor clearColor];
    r29 = [clearContainerBackgroundsInView setBackgroundColor:r28];
    r30 = [(id)r17 lockClearNeutralBgOnView:clearContainerBackgroundsInView];

label_0x0b417c: ;
    if (!r18) goto label_0x0b40f8;
    r31 = clearContainerBackgroundsInView.subviews;
    r32 = [(id)r31 countByEnumeratingWithState:&local_0x0 objects:&local_0x40 count:16];
    if (!r32) goto label_0x0b41d4;

label_0x0b41a4: ;
    if ((*v8) == (*v8)) goto label_0x0b41b4;
    r33 = DY_SDK_CALL(objc_enumerationMutation, r31);
    r34 = [(id)r17 clearContainerBackgroundsInView:(*v8)[0] maxDepth:(r18 - 1)];
    if ((0 + 1) < r32) goto label_0x0b41a8;
    r35 = [(id)r31 countByEnumeratingWithState:&local_0x0 objects:&local_0x40 count:16];
    if (r35) goto label_0x0b41a4;
    goto label_0x0b40f8;
    r36 = [UITableView class];
    r37 = DY_SDK_CALL(objc_opt_isKindOfClass, clearContainerBackgroundsInView, r36, &local_0x0, &local_0x40);
    if (!(r37 & 1)) goto label_0x0b42dc;
    r38 = DY_SDK_CALL(objc_setAssociatedObject, clearContainerBackgroundsInView, g_data_0x88b2b0, kCFBooleanTrue, 1);
    r39 = [UIColor clearColor];
    r40 = [clearContainerBackgroundsInView setBackgroundColor:r39];
    r41 = [UIColor clearColor];
    r42 = [(id)r41 CGColor];
    r43 = clearContainerBackgroundsInView.layer;
    r44 = [(id)r43 setBackgroundColor:r42];
    r45 = [clearContainerBackgroundsInView backgroundView];
    if (!r45) goto label_0x0b42c4;
    r46 = [clearContainerBackgroundsInView backgroundView];
    r47 = DY_SDK_CALL(objc_setAssociatedObject, r46, g_data_0x88b2b0, kCFBooleanTrue, 1);
    r48 = [UIColor clearColor];
    r49 = [clearContainerBackgroundsInView backgroundView];
    r50 = [(id)r49 setBackgroundColor:r48];
    r51 = [clearContainerBackgroundsInView backgroundView];
    r52 = [(id)r51 setHidden:1];

label_0x0b42c4: ;
    r53 = [clearContainerBackgroundsInView separatorStyle];
    if (!r53) goto label_0x0b43e8;
    r54 = [clearContainerBackgroundsInView setSeparatorStyle:0];
    goto label_0x0b43e8;
    r55 = [UIScrollView class];
    r56 = DY_SDK_CALL(objc_opt_isKindOfClass, clearContainerBackgroundsInView, r55, 0);
    if ((r56 & 1)) goto label_0x0b42fc;
    r57 = [UICollectionView class];
    r58 = DY_SDK_CALL(objc_opt_isKindOfClass, clearContainerBackgroundsInView, r57, 0);
    if (!(r58 & 1)) goto label_0x0b4174;

label_0x0b42fc: ;
    r59 = DY_SDK_CALL(objc_setAssociatedObject, clearContainerBackgroundsInView, g_data_0x88b2b0, kCFBooleanTrue, 1);
    r60 = [UIColor clearColor];
    r61 = [clearContainerBackgroundsInView setBackgroundColor:r60];
    r62 = [UIColor clearColor];
    r63 = [(id)r62 CGColor];
    r64 = clearContainerBackgroundsInView.layer;
    r65 = [(id)r64 setBackgroundColor:r63];
    r66 = [UICollectionView class];
    r67 = DY_SDK_CALL(objc_opt_isKindOfClass, clearContainerBackgroundsInView, r66, r63, 1);
    if (!(r67 & 1)) goto label_0x0b417c;
    r68 = [clearContainerBackgroundsInView backgroundView];
    if (!r68) goto label_0x0b43e8;
    r69 = [clearContainerBackgroundsInView backgroundView];
    r70 = DY_SDK_CALL(objc_setAssociatedObject, r69, g_data_0x88b2b0, kCFBooleanTrue, 1);
    r71 = [UIColor clearColor];
    r72 = [clearContainerBackgroundsInView backgroundView];
    r73 = [(id)r72 setBackgroundColor:r71];
    r74 = [clearContainerBackgroundsInView backgroundView];
    r75 = [(id)r74 setHidden:1];
    goto label_0x0b417c;

label_0x0b43f0: ;

label_0x0b40a0: ;
label_0x0b40f8: ;
label_0x0b40fc: ;
label_0x0b4130: ;
label_0x0b4174: ;
label_0x0b41a8: ;
label_0x0b41b4: ;
label_0x0b41d4: ;
label_0x0b41dc: ;
label_0x0b42dc: ;
label_0x0b43e8: ;
    return;
}

// [0x0b43f4..0x0b4530]
- (void)styleChildListViewController:(id)styleChildListViewController {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12, r13, r14, r15, r16;
    DYVal r17, r18, r19;
    if (!styleChildListViewController) goto label_0x0b4524;
    r1 = [styleChildListViewController isViewLoaded];
    if (!r1) goto label_0x0b4524;
    r2 = [TKKSConfig shared];
    r3 = [(id)r2 profileGlassEnabled];
    if (!r3) goto label_0x0b4524;
    r4 = styleChildListViewController.view;
    r5 = DY_SDK_CALL(objc_setAssociatedObject, r4, g_data_0x88b2b0, kCFBooleanTrue, 1);
    r6 = [UIColor clearColor];
    r7 = styleChildListViewController.view;
    r8 = [(id)r7 setBackgroundColor:r6];
    r9 = [UIColor clearColor];
    r10 = [(id)r9 CGColor];
    r11 = styleChildListViewController.view;
    r12 = [(id)r11 layer];
    r13 = [(id)r12 setBackgroundColor:r10];
    r14 = styleChildListViewController.view;
    r15 = [self clearContainerBackgroundsInView:r14 maxDepth:16];
    r16 = [TKKSConfig shared];
    r17 = [(id)r16 profilePurifyEnabled];
    r18 = styleChildListViewController.view;
    r19 = [self inspectAndPolishCollectionViewsIn:r18 purify:r17 depth:16];

label_0x0b4524: ;
    return;
}

// [0x0b4530..0x0b4678]
- (BOOL)viewContainsPurifiableMarketingText:(id)viewContainsPurifiableMarketingText depth:(NSInteger)depth {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12, r13, r14, r15, r16;
    DYVal r17;
    DYVal local_0x0, local_0x48;
    DYVal stack_chk_guard, v8;
    if (!viewContainsPurifiableMarketingText) goto label_0x0b465c;
    if (((depth >> 63) & 1)) goto label_0x0b465c;
    r1 = [UILabel class];
    r2 = DY_SDK_CALL(objc_opt_isKindOfClass, viewContainsPurifiableMarketingText, r1, viewContainsPurifiableMarketingText, depth);
    if (!(r2 & 1)) goto label_0x0b45a8;
    r3 = [viewContainsPurifiableMarketingText text];
    r4 = [(id)r3 length];
    if (!r4) goto label_0x0b45f8;
    r5 = [(id)r3 containsString:@"去发布"];
    if ((r5 & 1)) goto label_0x0b45ec;
    r6 = [(id)r3 containsString:@"分享计划"];
    if ((r6 & 1)) goto label_0x0b45ec;
    goto label_0x0b45e4;
    r7 = [UIButton class];
    r8 = DY_SDK_CALL(objc_opt_isKindOfClass, viewContainsPurifiableMarketingText, r7, @"创作灵感", depth);
    if (!(r8 & 1)) goto label_0x0b45fc;
    r9 = [viewContainsPurifiableMarketingText currentTitle];
    r10 = [(id)r9 length];
    if (!r10) goto label_0x0b45f8;
    r11 = [(id)r9 containsString:@"去发布"];
    if ((r11 & 1)) goto label_0x0b45ec;
    r12 = [(id)r9 containsString:@"发作品"];
    if (!r12) goto label_0x0b45f8;
    goto label_0x0b465c;

label_0x0b45fc: ;
    if (!depth) goto label_0x0b4658;
    r13 = viewContainsPurifiableMarketingText.subviews;
    r14 = [(id)r13 countByEnumeratingWithState:&local_0x0 objects:&local_0x48 count:16];
    if (!r14) goto label_0x0b4654;

label_0x0b4620: ;
    if ((*v8) == (*v8)) goto label_0x0b4630;
    r15 = DY_SDK_CALL(objc_enumerationMutation, r13);
    r16 = [self viewContainsPurifiableMarketingText:(*v8)[0] depth:(depth - 1)];
    if ((r16 & 1)) goto label_0x0b45ec;
    if ((0 + 1) < r14) goto label_0x0b4624;
    r17 = [(id)r13 countByEnumeratingWithState:&local_0x0 objects:&local_0x48 count:16];
    if (r17) goto label_0x0b4620;

label_0x0b4658: ;
    if ((*stack_chk_guard) != v8) goto label_0x0b4674;
    return 0;

label_0x0b4674: ;

label_0x0b45a8: ;
label_0x0b45e4: ;
label_0x0b45ec: ;
label_0x0b45f8: ;
label_0x0b4624: ;
label_0x0b4630: ;
label_0x0b4654: ;
label_0x0b465c: ;
    return (BOOL)DYVal();
}

// [0x0b4678..0x0b477c]
- (void)dynamicallyHookPrivateCellClassIfNeeded:(id)dynamicallyHookPrivateCellClassIfNeeded {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12;
    DYVal local_0x30, local_0x8;
    DYVal v30;
    if (!dynamicallyHookPrivateCellClassIfNeeded) goto label_0x0b4768;
    r1 = [dynamicallyHookPrivateCellClassIfNeeded class];
    if (!r1) goto label_0x0b4768;
    r2 = [UICollectionViewCell class];
    if (r1 == r2) goto label_0x0b4768;
    r3 = DY_SDK_CALL(NSStringFromClass, r1, v30, dynamicallyHookPrivateCellClassIfNeeded);
    r4 = [(id)r3 length];
    if (!r4) goto label_0x0b4764;
    r5 = [self hookedPrivateCellClasses];
    r6 = [(id)r5 containsObject:r3];
    if ((r6 & 1)) goto label_0x0b4764;
    r7 = [self hookedPrivateCellClasses];
    r8 = [(id)r7 addObject:r3];
    r9 = [TKKSRuntime hookInstanceMethod:r1 selector:@selector(layoutSubviews) withBlock:&local_0x8];
    *(&local_0x30 + 0x18) = r9;
    r10 = __Block_object_dispose(&local_0x30, 8, r1, @selector(layoutSubviews));
    return;
    r11 = __Block_object_dispose(&local_0x30, 8, r1, @selector(layoutSubviews));
    r12 = __Unwind_Resume(dynamicallyHookPrivateCellClassIfNeeded, 8, r1, @selector(layoutSubviews));

label_0x0b4764: ;
label_0x0b4768: ;
    return;
}

// [0x0b477c..0x0b4e54]
- (void)clearPrivateCellInnerBackgrounds:(id)clearPrivateCellInnerBackgrounds depth:(NSInteger)depth {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12, r13, r14, r15, r16;
    DYVal r17, r18, r19, r20, r21, r22, r23, r24, r25, r26, r27, r28, r29, r30, r31, r32;
    DYVal r33, r34, r35, r36, r37, r38, r39, r40, r41, r42, r43, r44, r45, r46, r47, r48;
    DYVal r49, r50, r51, r52, r53, r54, r55, r56, r57, r58, r59, r60, r61, r62, r63, r64;
    DYVal r65, r66, r67, r68, r69, r70, r71, r72, r73, r74, r75, r76, r77, r78, r79, r80;
    DYVal r81, r82, r83, r84, r85, r86, r87, r88, r89, r90, r91, r92, r93, r94, r95, r96;
    DYVal r97, r98, r99, r100, r101, r102, r103, r104, r105, r106, r107, r108, r109, r110, r111, r112;
    DYVal r113, r114, r115, r116, r117, r118, r119, r120, r121, r122;
    DYVal local_0x20, local_0x60, local_0xa0;
    DYVal stack_chk_guard, v2, v29, v8;
    double d0 = 0.0, d2 = 0.0, d3 = 0.0, d8 = 0.0;
    if (!clearPrivateCellInnerBackgrounds) goto label_0x0b48e8;
    if (((depth >> 63) & 1)) goto label_0x0b48e8;
    r1 = [UILabel class];
    r2 = DY_SDK_CALL(objc_opt_isKindOfClass, clearPrivateCellInnerBackgrounds, r1, clearPrivateCellInnerBackgrounds, depth);
    if ((r2 & 1)) goto label_0x0b48e8;
    r3 = [self isInsideTKKSManagedView:clearPrivateCellInnerBackgrounds];
    if ((r3 & 1)) goto label_0x0b48e8;
    r4 = [clearPrivateCellInnerBackgrounds class];
    r5 = DY_SDK_CALL(NSStringFromClass, r4, r1, clearPrivateCellInnerBackgrounds, depth);
    r6 = [(id)r5 isEqualToString:@"AWEProfileBaseHeaderSegmentCell"];
    if ((r6 & 1)) goto label_0x0b48e4;
    r7 = [(id)r5 containsString:@"PrivateEntranceStackView"];
    if (!r7) goto label_0x0b4800;
    r8 = DY_SDK_CALL(objc_setAssociatedObject, clearPrivateCellInnerBackgrounds, g_data_0x88b2b0, kCFBooleanTrue, 1);
    goto label_0x0b4894;
    r9 = clearPrivateCellInnerBackgrounds.bounds;
    if (d2 hi 0.0) goto label_0x0b4850;
    if (d3 hi 0.0) goto label_0x0b4850;
    r10 = [(id)r5 containsString:@"RedPoint"];
    if ((r10 & 1)) goto label_0x0b48e4;
    r11 = [(id)r5 containsString:@"Badge"];
    if ((r11 & 1)) goto label_0x0b48e4;
    r12 = [(id)r5 containsString:@"Dot"];
    if ((r12 & 1)) goto label_0x0b48e4;
    r13 = [UIVisualEffectView class];
    r14 = DY_SDK_CALL(objc_opt_isKindOfClass, clearPrivateCellInnerBackgrounds, r13, @"Dot", 1);
    if ((r14 & 1)) goto label_0x0b4888;
    r15 = [(id)r5 containsString:@"TriangleBorderView"];
    if ((r15 & 1)) goto label_0x0b4888;
    r16 = [(id)r5 containsString:@"_UISystemBackgroundView"];
    if ((r16 & 1)) goto label_0x0b4888;
    r17 = [(id)r5 containsString:@"AWEBaseListSectionBackgroundView"];
    if (!r17) goto label_0x0b4900;

label_0x0b4888: ;
    r18 = DY_SDK_CALL(objc_setAssociatedObject, clearPrivateCellInnerBackgrounds, g_data_0x88b2b0, kCFBooleanTrue, 1);
    r19 = [clearPrivateCellInnerBackgrounds setHidden:1];

label_0x0b4894: ;
    r20 = [UIColor clearColor];
    r21 = [clearPrivateCellInnerBackgrounds setBackgroundColor:r20];
    r22 = [UIColor clearColor];
    r23 = [(id)r22 CGColor];
    r24 = clearPrivateCellInnerBackgrounds.layer;
    r25 = [(id)r24 setBackgroundColor:r23];

label_0x0b48e0: ;
    if ((*stack_chk_guard) != v8) goto label_0x0b4e50;
    return;
    r26 = [UIImageView class];
    r27 = DY_SDK_CALL(objc_opt_isKindOfClass, clearPrivateCellInnerBackgrounds, r26);
    if (!(r27 & 1)) goto label_0x0b4998;
    r28 = [clearPrivateCellInnerBackgrounds backgroundColor];
    r29 = [(id)r22 isNearWhiteOrLightGrayColor:r28 forView:clearPrivateCellInnerBackgrounds];
    if (!r29) goto label_0x0b4980;
    r30 = DY_SDK_CALL(objc_setAssociatedObject, clearPrivateCellInnerBackgrounds, g_data_0x88b2b0, kCFBooleanTrue, 1);
    r31 = [UIColor clearColor];
    r32 = [clearPrivateCellInnerBackgrounds setBackgroundColor:r31];
    r33 = [UIColor clearColor];
    r34 = [(id)r33 CGColor];
    r35 = clearPrivateCellInnerBackgrounds.layer;
    r36 = [(id)r35 setBackgroundColor:r34];
    r37 = clearPrivateCellInnerBackgrounds.bounds;
    r38 = DY_SDK_CALL(CGRectGetWidth, r37, g_data_0x88b2b0, r34, 1);
    if (d0 <= 120) goto label_0x0b48e4;
    r39 = [clearPrivateCellInnerBackgrounds setHidden:1];
    goto label_0x0b48e4;
    r40 = [UICollectionViewCell class];
    r41 = DY_SDK_CALL(objc_opt_isKindOfClass, clearPrivateCellInnerBackgrounds, r40, 1, 1);
    if (!(r41 & 1)) goto label_0x0b49ac;
    r42 = [(id)r33 clearSystemBackgroundAndDecorationsOnRow:clearPrivateCellInnerBackgrounds];

label_0x0b49ac: ;
    r43 = [(id)r5 containsString:@"TouchableView"];
    if (!r43) goto label_0x0b49e4;
    r44 = DY_SDK_CALL(objc_setAssociatedObject, clearPrivateCellInnerBackgrounds, g_data_0x88b2b8, kCFBooleanTrue, 1);
    r45 = DY_SDK_CALL(NSSelectorFromString, @"setDisableBgColorChange:", g_data_0x88b2b8, kCFBooleanTrue, 1);
    r46 = DY_SDK_CALL(objc_opt_respondsToSelector, clearPrivateCellInnerBackgrounds, r45, kCFBooleanTrue, 1);
    if (!(r46 & 1)) goto label_0x0b49e4;
    r47 = objc_msgSend(clearPrivateCellInnerBackgrounds, r45, 1);

label_0x0b49e4: ;
    r48 = DY_SDK_CALL(objc_setAssociatedObject, clearPrivateCellInnerBackgrounds, g_data_0x88b2b0, kCFBooleanTrue, 1);
    r49 = [clearPrivateCellInnerBackgrounds backgroundColor];
    if (!r49) goto label_0x0b4a50;
    r50 = [clearPrivateCellInnerBackgrounds backgroundColor];
    r51 = [UIColor clearColor];
    if (r50 == r51) goto label_0x0b4a50;
    r52 = [UIColor clearColor];
    r53 = [clearPrivateCellInnerBackgrounds setBackgroundColor:r52];

label_0x0b4a50: ;
    r54 = [UIColor clearColor];
    r55 = [(id)r54 CGColor];
    r56 = clearPrivateCellInnerBackgrounds.layer;
    r57 = [(id)r56 setBackgroundColor:r55];
    r58 = [clearPrivateCellInnerBackgrounds isOpaque];
    if (!r58) goto label_0x0b4a90;
    r59 = [clearPrivateCellInnerBackgrounds setOpaque:0];

label_0x0b4a90: ;
    r60 = clearPrivateCellInnerBackgrounds.layer;
    r61 = [(id)r60 borderWidth];
    if (d8 <= 0.0) goto label_0x0b4ae4;
    r62 = clearPrivateCellInnerBackgrounds.layer;
    r63 = [(id)r62 setBorderWidth:0.0];
    r64 = clearPrivateCellInnerBackgrounds.layer;
    r65 = [(id)r64 setBorderColor:0];

label_0x0b4ae4: ;
    r66 = clearPrivateCellInnerBackgrounds.layer;
    r67 = [(id)r66 shadowOpacity];
    if (d8 <= 0.0) goto label_0x0b4b24;
    r68 = clearPrivateCellInnerBackgrounds.layer;
    r69 = [(id)r68 setShadowOpacity:v2];

label_0x0b4b24: ;
    r70 = hook_or_fn_0x038560(15, 0, 0);
    if (!r70) goto label_0x0b4c48;
    r71 = [UIButton class];
    r72 = DY_SDK_CALL(objc_opt_isKindOfClass, clearPrivateCellInnerBackgrounds, r71, 0, 0);
    if (!(r72 & 1)) goto label_0x0b4c48;
    r73 = [clearPrivateCellInnerBackgrounds configuration];
    if (!r73) goto label_0x0b4c44;
    r74 = [clearPrivateCellInnerBackgrounds configuration];
    r75 = [(id)r74 background];
    r76 = [(id)r75 backgroundColor];
    if (!r76) goto label_0x0b4c38;
    r77 = [clearPrivateCellInnerBackgrounds configuration];
    r78 = [(id)r77 background];
    r79 = [(id)r78 backgroundColor];
    r80 = [(id)r33 isNearWhiteOrLightGrayColor:r79 forView:clearPrivateCellInnerBackgrounds];
    if (!r80) goto label_0x0b4c44;
    r81 = [clearPrivateCellInnerBackgrounds configuration];
    r82 = [(id)r81 copy];
    r83 = [UIColor clearColor];
    r84 = [(id)r82 background];
    r85 = [(id)r84 setBackgroundColor:r83];
    r86 = [clearPrivateCellInnerBackgrounds setConfiguration:r82];
    goto label_0x0b4c40;
    r87 = clearPrivateCellInnerBackgrounds.layer;
    r88 = [(id)r87 sublayers];
    r89 = [(id)r88 countByEnumeratingWithState:&local_0x60 objects:(v29 - 0xf0) count:16];
    if (!r89) goto label_0x0b4de0;

label_0x0b4c80: ;
    if ((*v8) == (*r80)) goto label_0x0b4c90;
    r90 = DY_SDK_CALL(objc_enumerationMutation, r88);

label_0x0b4c90: ;
    r91 = [v8[0] delegate];
    if (r91) goto label_0x0b4dc8;
    r92 = [CAShapeLayer class];
    r93 = DY_SDK_CALL(objc_opt_isKindOfClass, v8[0], r92);
    if (!(r93 & 1)) goto label_0x0b4d38;
    r94 = [UIControl class];
    r95 = DY_SDK_CALL(objc_opt_isKindOfClass, clearPrivateCellInnerBackgrounds, r94);
    if (!(r95 & 1)) goto label_0x0b4d04;
    r96 = [v8[0] fillColor];
    if (!r96) goto label_0x0b4d2c;
    r97 = [v8[0] fillColor];
    r98 = [UIColor colorWithCGColor:r97];
    r99 = [(id)r33 isNearWhiteOrLightGrayColor:r98 forView:clearPrivateCellInnerBackgrounds];
    if (!r99) goto label_0x0b4d2c;
    r100 = [UIColor clearColor];
    r101 = [(id)r100 CGColor];
    r102 = [v8[0] setFillColor:r101];
    r103 = [v8[0] setHidden:1];

label_0x0b4d2c: ;

label_0x0b4d30: ;
    goto label_0x0b4dc8;
    r104 = [CAGradientLayer class];
    r105 = DY_SDK_CALL(objc_opt_isKindOfClass, v8[0], r104);
    if (!(r105 & 1)) goto label_0x0b4d64;
    r106 = [UIControl class];
    r107 = DY_SDK_CALL(objc_opt_isKindOfClass, clearPrivateCellInnerBackgrounds, r106);
    if (!(r107 & 1)) goto label_0x0b4d5c;
    r108 = [v8[0] bounds];
    if (d2 <= 100) goto label_0x0b4dc8;
    r109 = [v8[0] setHidden:1];
    goto label_0x0b4dc8;

label_0x0b4d64: ;
    r110 = [v8[0] backgroundColor];
    if (!r110) goto label_0x0b4dc8;
    r111 = [v8[0] backgroundColor];
    r112 = [UIColor colorWithCGColor:r111];
    r113 = [(id)r33 isNearWhiteOrLightGrayColor:r112 forView:clearPrivateCellInnerBackgrounds];
    if (!r113) goto label_0x0b4dc8;
    r114 = [UIColor clearColor];
    r115 = [(id)r114 CGColor];
    r116 = [v8[0] setBackgroundColor:r115];
    goto label_0x0b4d30;
    if ((0 + 1) < r89) goto label_0x0b4c84;
    r117 = [(id)r88 countByEnumeratingWithState:&local_0x60 objects:(v29 - 0xf0) count:16];
    if (r117) goto label_0x0b4c80;
    if (!r34) goto label_0x0b48e4;
    r118 = clearPrivateCellInnerBackgrounds.subviews;
    r119 = [(id)r118 countByEnumeratingWithState:&local_0x20 objects:&local_0xa0 count:16];
    if (!r119) goto label_0x0b4e48;

label_0x0b4e14: ;
    if ((*v8) == @selector(iconOnlyMode)) goto label_0x0b4e24;
    r120 = DY_SDK_CALL(objc_enumerationMutation, r118);

label_0x0b4e24: ;
    r121 = [(id)r33 clearPrivateCellInnerBackgrounds:v8[0] depth:(r34 - 1)];
    if ((0 + 1) < r119) goto label_0x0b4e18;
    r122 = [(id)r118 countByEnumeratingWithState:&local_0x20 objects:&local_0xa0 count:16];
    if (r122) goto label_0x0b4e14;

label_0x0b4e48: ;
    goto label_0x0b48e0;

label_0x0b4e50: ;

label_0x0b4800: ;
label_0x0b4850: ;
label_0x0b48e4: ;
label_0x0b48e8: ;
label_0x0b4900: ;
label_0x0b4980: ;
label_0x0b4998: ;
label_0x0b4c38: ;
label_0x0b4c40: ;
label_0x0b4c44: ;
label_0x0b4c48: ;
label_0x0b4c84: ;
label_0x0b4d04: ;
label_0x0b4d38: ;
label_0x0b4d5c: ;
label_0x0b4dc8: ;
label_0x0b4de0: ;
label_0x0b4e18: ;
    return;
}

// [0x0b4e54..0x0b523c]
- (void)polishPostWorkCell:(id)polishPostWorkCell forcePrivatePill:(BOOL)forcePrivatePill purify:(BOOL)purify {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12, r13, r14, r15, r16;
    DYVal r17, r18, r19, r20, r21, r22, r23, r24, r25, r26, r27, r28, r29, r30, r31, r32;
    DYVal r33, r34, r35, r36, r37, r38, r39, r40, r41, r42, r43, r44;
    DYVal local_0x0;
    DYVal v30, v8;
    double d10 = 0.0, d8 = 0.0, d9 = 0.0;
    if (!polishPostWorkCell) goto label_0x0b4ef0;
    r1 = [TKKSConfig shared];
    r2 = [(id)r1 profileGlassEnabled];
    if (!r2) goto label_0x0b4ef0;
    r3 = [polishPostWorkCell class];
    r4 = DY_SDK_CALL(NSStringFromClass, r3, v30, polishPostWorkCell, forcePrivatePill);
    r5 = hook_or_fn_0x0bd59c(r4, v30, polishPostWorkCell, forcePrivatePill);
    if (!r5) goto label_0x0b4ec4;
    r6 = [self clearSystemBackgroundAndDecorationsOnRow:polishPostWorkCell];
    goto label_0x0b4eec;

label_0x0b4ec4: ;
    r7 = [(id)r4 containsString:@"SwitchLoading"];
    if ((r7 & 1)) goto label_0x0b4ee4;
    r8 = [(id)r4 containsString:@"LoadingCollectionViewCell"];
    if (!r8) goto label_0x0b4f08;

label_0x0b4ee8: ;
    r9 = hook_or_fn_0x0bd2a4();

label_0x0b4ef0: ;
    return;
    r10 = polishPostWorkCell.bounds;
    r11 = [(id)r4 containsString:@"PlaceHolder"];
    if ((r11 & 1)) goto label_0x0b4f60;
    r12 = [(id)r4 containsString:@"Empty"];
    if ((r12 & 1)) goto label_0x0b4f60;
    r13 = [(id)r4 containsString:@"Guide"];
    if ((r13 & 1)) goto label_0x0b4f60;
    r14 = [(id)r4 containsString:@"Recommend"];
    if ((r14 & 1)) goto label_0x0b4f60;
    r15 = [(id)r4 containsString:@"Contribution"];
    if (!(r15 & 1)) goto label_0x0b514c;

label_0x0b4f60: ;

label_0x0b4f64: ;
    if (forcePrivatePill) goto label_0x0b4fa0;
    if (d9 <= 200) goto label_0x0b4fa0;
    r16 = polishPostWorkCell.contentView;
    r17 = [self viewContainsPurifiableMarketingText:r16 depth:4];

label_0x0b4fa0: ;
    if (!(v8 & 1)) goto label_0x0b4fb0;
    goto label_0x0b4ee8;
    r18 = [(id)r4 isEqualToString:@"AWEProfileBaseHeaderCell"];
    if (!(forcePrivatePill & 1)) goto label_0x0b503c;
    r19 = [self dynamicallyHookPrivateCellClassIfNeeded:polishPostWorkCell];
    r20 = [self backgroundView];
    r21 = hook_or_fn_0x0bd5e4(r20, purify, polishPostWorkCell);
    r22 = [UIView performWithoutAnimation:&local_0x0];

label_0x0b5034: ;
    goto label_0x0b4eec;
    if (d9 ls 200) goto label_0x0b5094;
    if ((r18 & 1)) goto label_0x0b4fc0;

label_0x0b5060: ;
    if (d9 < 180) goto label_0x0b50f0;
    if (d8 hi 74) goto label_0x0b50f0;
    r23 = [self polishDynamicProfileReusableView:polishPostWorkCell];
    goto label_0x0b4eec;

label_0x0b5094: ;
    r24 = [(id)r4 containsString:@"Mix"];
    if ((r24 & 1)) goto label_0x0b4fc0;
    r25 = [(id)r4 containsString:@"Private"];
    if ((r25 & 1)) goto label_0x0b4fc0;
    r26 = polishPostWorkCell.contentView;
    r27 = [self viewContainsKeyword:@"私密作品" inView:r26 depth:6];
    if ((r27 & 1)) goto label_0x0b4fc0;
    if (r18) goto label_0x0b4fc0;
    goto label_0x0b5060;

label_0x0b50f0: ;
    r28 = UIScreen.mainScreen;
    r29 = [(id)r28 bounds];
    r30 = DY_SDK_CALL(CGRectGetWidth, r29);
    if (d9 <= 260) goto label_0x0b5160;
    if (d8 <= r26[0x9d8]) goto label_0x0b5160;
    r31 = [self polishProfileTableCell:polishPostWorkCell isHeader:0];
    goto label_0x0b4eec;

label_0x0b514c: ;
    r32 = [(id)r4 containsString:@"MixCreateTip"];
    goto label_0x0b4f64;

label_0x0b5160: ;
    if (d9 <= 80) goto label_0x0b4eec;
    if (d9 <= d10) goto label_0x0b4eec;
    r33 = [TKKSConfig shared];
    r34 = [(id)r33 profileGridGlassEnabled];
    if (r34) goto label_0x0b5234;
    r35 = [TKKSConfig shared];
    r36 = [(id)r35 profileGridGlowEnabled];
    if ((r36 & 1)) goto label_0x0b4eec;
    r37 = polishPostWorkCell.contentView;
    r38 = [(id)r37 layer];
    r39 = [(id)r38 setCornerRadius:14];
    r40 = polishPostWorkCell.contentView;
    r41 = [(id)r40 layer];
    r42 = [(id)r41 setCornerCurve:(*kCACornerCurveContinuous)];
    r43 = polishPostWorkCell.contentView;
    r44 = [(id)r43 setClipsToBounds:1];

label_0x0b5234: ;
    goto label_0x0b5034;

label_0x0b4ee4: ;
label_0x0b4eec: ;
label_0x0b4f08: ;
label_0x0b4fb0: ;
label_0x0b4fc0: ;
label_0x0b503c: ;
    return;
}

// [0x0b523c..0x0b53bc]
- (void)refreshNativeSubTabSegmentsInView:(id)refreshNativeSubTabSegmentsInView tone:(NSInteger)tone depth:(NSInteger)depth {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12, r13, r14, r15;
    DYVal local_0x0, local_0x40, local_0x78;
    DYVal stack_chk_guard, v30, v8;
    if (!refreshNativeSubTabSegmentsInView) goto label_0x0b53a4;
    if (((depth >> 63) & 1)) goto label_0x0b53a4;
    r1 = [refreshNativeSubTabSegmentsInView class];
    r2 = DY_SDK_CALL(NSStringFromClass, r1, v30, refreshNativeSubTabSegmentsInView, tone);
    r3 = [(id)r2 isEqualToString:@"AWEProfileBaseHeaderSegmentCell"];
    if (!r3) goto label_0x0b52e0;
    r4 = DY_SDK_CALL(objc_getAssociatedObject, refreshNativeSubTabSegmentsInView, g_data_0x88b2d8, @"AWEProfileBaseHeaderSegmentCell", tone);
    if (!r4) goto label_0x0b52ac;
    r5 = [(id)r4 integerValue];
    if (r5 == tone) goto label_0x0b539c;

label_0x0b52ac: ;
    r6 = DY_SDK_CALL(objc_setAssociatedObject, refreshNativeSubTabSegmentsInView, g_data_0x88b2e0, kCFBooleanTrue, 1);
    r7 = DY_SDK_CALL(objc_getAssociatedObject, refreshNativeSubTabSegmentsInView, g_data_0x88b2e8, kCFBooleanTrue, 1);
    if (!r7) goto label_0x0b5344;
    r8 = [(id)r7 boolValue];
    goto label_0x0b5354;
    r9 = refreshNativeSubTabSegmentsInView.subviews;
    r10 = [(id)r9 countByEnumeratingWithState:&local_0x0 objects:&local_0x78 count:16];
    if (!r10) goto label_0x0b533c;

label_0x0b5304: ;
    if ((*v8) == (*v8)) goto label_0x0b5314;
    r11 = DY_SDK_CALL(objc_enumerationMutation, r9);
    r12 = [(id)r4 refreshNativeSubTabSegmentsInView:(*v8)[0] tone:tone depth:(depth - 1)];
    if ((0 + 1) < r10) goto label_0x0b5308;
    r13 = [(id)r9 countByEnumeratingWithState:&local_0x0 objects:&local_0x78 count:16];
    if (r13) goto label_0x0b5304;

label_0x0b533c: ;
    goto label_0x0b53a0;
    r14 = [TKKSRuntime safeBoolFrom:refreshNativeSubTabSegmentsInView selectors:@[@"isSelected"] defaultValue:0];

label_0x0b5354: ;
    r15 = [UIView performWithoutAnimation:&local_0x40];

label_0x0b539c: ;

label_0x0b53a0: ;
    if ((*stack_chk_guard) != v8) goto label_0x0b53b8;
    return;

label_0x0b53b8: ;

label_0x0b52e0: ;
label_0x0b5308: ;
label_0x0b5314: ;
label_0x0b5344: ;
label_0x0b53a4: ;
    return;
}

// [0x0b53bc..0x0b5668]
- (void)applyProfileBackdropContrast {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12, r13, r14, r15, r16;
    DYVal r17, r18, r19, r20, r21, r22, r23, r24, r25, r26, r27, r28, r29, r30, r31, r32;
    DYVal r33, r34, r35, r36, r37, r38, r39, r40, r41, r42;
    DYVal v30;
    r1 = [TKKSConfig shared];
    r2 = [(id)r1 profileGlassEnabled];
    if (!r2) goto label_0x0b5660;
    r3 = [self backgroundView];
    if (!r3) goto label_0x0b5660;
    r4 = [self backgroundView];
    r5 = [(id)r4 isLightBackdrop];
    r6 = [self backgroundView];
    r7 = [(id)r6 isTopLightBackdrop];
    r8 = [self backgroundView];
    r9 = [(id)r8 bodyLuminance];
    r10 = [self backgroundView];
    r11 = hook_or_fn_0x0bd5e4(r10, v30);
    r12 = [self backgroundView];
    r13 = [TKKSTabBarHook refreshGlassDockForPageBackdrop:r12 light:r5];
    r14 = [self navBar];
    r15 = [(id)r14 setOverrideUserInterfaceStyle:((r7 != 0) ? 1 : (1 + 1))];
    r16 = [self editorialHeaderView];
    r17 = [(id)r16 setOverrideUserInterfaceStyle:((r5 != 0) ? 1 : (1 + 1))];
    r18 = [self tabPillBar];
    r19 = [(id)r18 setOverrideUserInterfaceStyle:((r5 != 0) ? 1 : (1 + 1))];
    r20 = [self navBar];
    r21 = [(id)r20 setLightBackdrop:r7];
    r22 = [self editorialHeaderView];
    r23 = [(id)r22 setBackdropLuminance:r7];
    r24 = [self editorialHeaderView];
    r25 = [(id)r24 setLightBackdrop:r5];
    r26 = [self tabPillBar];
    r27 = [(id)r26 setBackdropLuminance:r5];
    r28 = [self tabPillBar];
    r29 = [(id)r28 setLightBackdrop:r5];
    r30 = [self shortcutsView];
    r31 = [(id)r30 applyShortcutsLightBackdrop:r5];
    r32 = [self userHomeVC];
    if (!r32) goto label_0x0b5654;
    r33 = [(id)r32 isViewLoaded];
    if (!r33) goto label_0x0b5654;
    r34 = [(id)r32 setNeedsStatusBarAppearanceUpdate];
    r35 = [(id)r32 view];
    r36 = [self clearContainerBackgroundsInView:r35 maxDepth:10];
    r37 = [(id)r32 view];
    r38 = [TKKSConfig shared];
    r39 = [(id)r38 profilePurifyEnabled];
    r40 = [self inspectAndPolishCollectionViewsIn:r37 purify:r39 depth:12];
    r41 = [(id)r32 view];
    r42 = [self refreshNativeSubTabSegmentsInView:r41 tone:r11 depth:10];

label_0x0b5654: ;
    return;

label_0x0b5660: ;
    return;
}

// [0x0b5668..0x0b5794]
- (id)userForProfileShortcuts {
    DYVal r1, r2, r3, r4, r5, r6, r7;
    r1 = [TKKSRuntime safeObjectFrom:NSClassFromString(@"AWEUserService") selectors:@[@"sharedService"]];
    r2 = [TKKSRuntime safeObjectFrom:r1 selectors:@[@"currentLoginUser"]];
    if (!r2) goto label_0x0b56e0;
    goto label_0x0b5780;

label_0x0b56e0: ;
    r3 = [self userHomeVC];
    r4 = [TKKSRuntime safeObjectFrom:r3 selectors:@[@"userModel", @"user"]];
    r5 = [self headerContainerVC];
    r6 = [TKKSRuntime safeObjectFrom:r5 selectors:@[@"context"]];
    if (!r4) goto label_0x0b5758;
    goto label_0x0b5778;

label_0x0b5758: ;
    r7 = [TKKSRuntime safeObjectFrom:r6 selectors:@[@"userModel"]];
    return r7;

label_0x0b5778: ;
label_0x0b5780: ;
    return (id)DYVal();
}

// [0x0b5794..0x0b59c4]
- (id)titlesForShownProfileShortcuts {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12, r13, r14, r15, r16;
    DYVal r17, r18, r19, r20, r21, r22, r23;
    DYVal local_0x40, local_0x80;
    DYVal stack_chk_guard, v30, v8;
    r1 = [NSMutableArray array];
    r2 = [NSMutableArray array];
    r3 = [self userForProfileShortcuts];
    r4 = DY_SDK_CALL(NSSelectorFromString, @"showExtensionAreaCardList:", v30);
    if (!r3) goto label_0x0b5978;
    r5 = DY_SDK_CALL(objc_opt_respondsToSelector, DY_SDK_CALL(NSClassFromString, @"AWEProfileExtensionAreaHelper"), r4);
    if (!(r5 & 1)) goto label_0x0b5978;
    r6 = objc_msgSend(DY_SDK_CALL(NSClassFromString, @"AWEProfileExtensionAreaHelper"), r4, r3);
    r7 = [TKKSRuntime safeObjectFrom:r3 selectors:@[@"profileExpandCardInfoModel"]];
    r8 = [TKKSRuntime safeObjectFrom:r7 selectors:@[@"showMoreCard"]];
    r9 = [TKKSRuntime safeIntegerFrom:r8 selectors:@[@"cardType"] defaultValue:9223372036854775807];
    r10 = [NSArray class];
    r11 = DY_SDK_CALL(objc_opt_isKindOfClass, r6, r10, r8, @[@"cardType"]);
    if (!(r11 & 1)) goto label_0x0b596c;
    r12 = [(id)r6 countByEnumeratingWithState:&local_0x40 objects:&local_0x80 count:16];
    if (!r12) goto label_0x0b595c;

label_0x0b58b8: ;
    if ((*v8) == @selector(iconOnlyMode)) goto label_0x0b58cc;
    r13 = DY_SDK_CALL(objc_enumerationMutation, r6);
    r14 = [TKKSRuntime safeStringFrom:(*v8)[0] selectors:@[@"title"]];
    r15 = [TKKSRuntime safeIntegerFrom:(*v8)[0] selectors:@[@"cardType"] defaultValue:9223372036854775807];
    r16 = [(id)r14 length];
    if (!r16) goto label_0x0b593c;
    if (((r9 == 9223372036854775807) & 1)) goto label_0x0b593c;
    r17 = [(id)r14 isEqualToString:@"全部功能"];
    if ((r17 & 1)) goto label_0x0b593c;
    r18 = [(id)r1 addObject:(*v8)[0]];
    r19 = [(id)r2 addObject:r14];
    if ((0 + 1) < r12) goto label_0x0b58c0;
    r20 = [(id)r6 countByEnumeratingWithState:&local_0x40 objects:&local_0x80 count:16];
    if (r20) goto label_0x0b58b8;

label_0x0b5978: ;
    r21 = [(id)r20 setShownShortcutModels:r1];
    r22 = [(id)r6 count];
    r23 = [TKKSRuntime log:@"[ProfileTools] Synced %lu profile shortcuts"];
    if ((*stack_chk_guard) != v8) goto label_0x0b59c0;
    return r6;

label_0x0b59c0: ;

label_0x0b58c0: ;
label_0x0b58cc: ;
label_0x0b593c: ;
label_0x0b595c: ;
label_0x0b596c: ;
    return (id)DYVal();
}

// [0x0b59c4..0x0b5cf0]
- (BOOL)openNativePinnedProfileCard:(id)openNativePinnedProfileCard user:(id)user index:(NSUInteger)index context:(id)context {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12, r13, r14, r15, r16;
    DYVal r17, r18, r19, r20, r21, r22, r23, r24, r25, r26, r27, r28, r29, r30, r31;
    DYVal v30;
    r1 = [TKKSRuntime safeIntegerFrom:openNativePinnedProfileCard selectors:@[@"cardType"] defaultValue:9223372036854775807];
    r2 = [self nativeShortcutsContainer];
    if (!context) goto label_0x0b5b40;
    r3 = [TKKSRuntime safeObjectFrom:r2 selectors:@[@"profileContext"]];
    if (r3 != context) goto label_0x0b5b40;
    r4 = [TKKSRuntime safeObjectFrom:r2 selectors:@[@"context"]];
    r5 = [TKKSRuntime safeObjectFrom:r4 selectors:@[@"dataSource"]];
    r6 = [TKKSRuntime safeObjectFrom:r2 selectors:@[@"viewHolder"]];
    r7 = DY_SDK_CALL(NSSelectorFromString, @"indexPathWithCardType:", v30, r2, @[@"viewHolder"]);
    r8 = DY_SDK_CALL(NSSelectorFromString, @"cardDidClickAtIndexPath:", v30, r2, @[@"viewHolder"]);
    if (r1 == 9223372036854775807) goto label_0x0b5b30;
    r9 = DY_SDK_CALL(objc_opt_respondsToSelector, r5, r7, r2, @[@"viewHolder"]);
    if (!(r9 & 1)) goto label_0x0b5b30;
    r10 = DY_SDK_CALL(objc_opt_respondsToSelector, r6, r8, r2, @[@"viewHolder"]);
    if (!(r10 & 1)) goto label_0x0b5b30;
    r11 = objc_msgSend(r5, r7, r1);
    r12 = [NSIndexPath class];
    r13 = DY_SDK_CALL(objc_opt_isKindOfClass, r11, r12, r1, @[@"viewHolder"]);
    if (!(r13 & 1)) goto label_0x0b5b2c;
    r14 = objc_msgSend(r6, r8, r11);
    goto label_0x0b5cc4;

label_0x0b5b40: ;
    r15 = [self nativeShortcutsPageHost];
    r16 = [TKKSRuntime safeObjectFrom:r15 selectors:@[@"profileContext"]];
    if (r16 == context) goto label_0x0b5b84;

label_0x0b5b84: ;
    r17 = [TKKSRuntime safeObjectFrom:NSClassFromString(@"AWEProfileKMPCardEntryBridge") selectors:@[@"sharedBridge"]];
    r18 = DY_SDK_CALL(NSSelectorFromString, @"createSessionForCardModel:userModel:index:listSize:eventExtra:currentPage:pageHost:", DY_SDK_CALL(NSClassFromString, @"AWEProfileKMPCardEntryBridge"), @[@"sharedBridge"]);
    if (!user) goto label_0x0b5c64;
    r19 = DY_SDK_CALL(objc_opt_respondsToSelector, r17, r18, DY_SDK_CALL(NSClassFromString, @"AWEProfileKMPCardEntryBridge"), @[@"sharedBridge"]);
    if (!(r19 & 1)) goto label_0x0b5c64;
    r20 = [self shownShortcutModels];
    r21 = [(id)r20 count];
    r22 = objc_msgSend(r17, r18, openNativePinnedProfileCard);
    r23 = DY_SDK_CALL(NSSelectorFromString, @"prepareClickForCardModel:pageHost:", r18, openNativePinnedProfileCard, user);
    if (!0) goto label_0x0b5c40;
    if (!r22) goto label_0x0b5c40;
    r24 = DY_SDK_CALL(objc_opt_respondsToSelector, r17, r23, openNativePinnedProfileCard, user);
    if (!(r24 & 1)) goto label_0x0b5c40;
    r25 = objc_msgSend(r17, r23, openNativePinnedProfileCard);

label_0x0b5c40: ;
    r26 = [TKKSRuntime safeBoolFrom:r22 selectors:@[@"handleClick"] defaultValue:0];
    if (!(r26 & 1)) goto label_0x0b5c64;
    goto label_0x0b5ccc;

label_0x0b5c64: ;
    r27 = [TKKSRuntime safeStringFrom:openNativePinnedProfileCard selectors:@[@"schema"]];
    r28 = DY_SDK_CALL(NSSelectorFromString, @"transferToURLString:", openNativePinnedProfileCard, @[@"schema"]);
    r29 = [(id)r27 length];
    if (!r29) goto label_0x0b5cc0;
    r30 = DY_SDK_CALL(objc_opt_respondsToSelector, DY_SDK_CALL(NSClassFromString, @"AWERouter"), r28, openNativePinnedProfileCard, @[@"schema"]);
    if (!(r30 & 1)) goto label_0x0b5cc0;
    r31 = objc_msgSend(DY_SDK_CALL(NSClassFromString, @"AWERouter"), r28, r27);
    goto label_0x0b5cc4;

label_0x0b5cc0: ;
    return 0;

label_0x0b5b2c: ;
label_0x0b5b30: ;
label_0x0b5cc4: ;
label_0x0b5ccc: ;
    return (BOOL)DYVal();
}

// [0x0b5cf0..0x0b5f30]
- (void)openProfileShortcutAtIndex:(NSUInteger)openProfileShortcutAtIndex {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12, r13, r14, r15, r16;
    DYVal r17, r18, r19, r20, r21, r22, r23, r24, r25, r26;
    DYVal v2;
    r1 = [self userHomeVC];
    r2 = [self profileShortcutsVisible];
    if (!r2) goto label_0x0b5f24;
    r3 = [(id)r1 viewIfLoaded];
    r4 = [(id)r3 window];
    if (!r4) goto label_0x0b5f20;
    r5 = [TKKSConfig shared];
    r6 = [(id)r5 profileGlassEnabled];
    if (!r6) goto label_0x0b5f24;
    r7 = [TKKSRuntime safeObjectFrom:r1 selectors:@[@"profileContext"]];
    if (openProfileShortcutAtIndex != 9223372036854775807) goto label_0x0b5e1c;
    r8 = [self allFunctionsCard];
    r9 = [TKKSRuntime safeObjectFrom:r8 selectors:@[@"cardView"]];
    r10 = [UIView class];
    r11 = DY_SDK_CALL(objc_opt_isKindOfClass, r9, r10, r8, @[@"cardView"]);
    if (!(r11 & 1)) goto label_0x0b5eac;
    r12 = [(id)r1 view];
    r13 = [(id)r9 isDescendantOfView:r12];
    if (!(r13 & 1)) goto label_0x0b5ea8;
    r14 = [TKKSRuntime safePerformVoid:r8 selectorName:@"cardDidClicked"];
    if (!(r14 & 1)) goto label_0x0b5eac;
    goto label_0x0b5f10;

label_0x0b5e1c: ;
    r15 = [(id)r9 shownShortcutModels];
    r16 = [(id)r15 count];
    if (r8 >= r16) goto label_0x0b5f20;
    r17 = [(id)r9 shownShortcutModels];
    r18 = [(id)r17 objectAtIndexedSubscript:r8];
    r19 = [(id)r9 userForProfileShortcuts];
    r20 = [(id)r9 openNativePinnedProfileCard:r18 user:r19 index:r8 context:r7];
    r21 = [TKKSRuntime log:@"[ProfileTools] Pinned shortcut opened=%d"];
    goto label_0x0b5f20;
    r22 = DY_SDK_CALL(NSSelectorFromString, @"transferToAllCardPageWithEditing:entranceType:entranceSubType:extraQueryParams:profileContext:", @"[ProfileTools] Pinned shortcut opened=%d", r19);
    if (!DY_SDK_CALL(NSClassFromString, @"AWEProfileExtensionAreaHelper")) goto label_0x0b5f18;
    r23 = DY_SDK_CALL(class_getClassMethod, DY_SDK_CALL(NSClassFromString, @"AWEProfileExtensionAreaHelper"), r22, @"[ProfileTools] Pinned shortcut opened=%d", r19);
    if (!r7) goto label_0x0b5f18;
    if (!r23) goto label_0x0b5f18;
    r24 = DY_SDK_CALL(method_getNumberOfArguments, r23, r22, @"[ProfileTools] Pinned shortcut opened=%d", r19);
    if (r24 != 7) goto label_0x0b5f18;
    r25 = objc_msgSend(DY_SDK_CALL(NSClassFromString, @"AWEProfileExtensionAreaHelper"), r22, 0);

label_0x0b5f10: ;
    r26 = [TKKSRuntime log:v2];

label_0x0b5f24: ;
    return;

label_0x0b5ea8: ;
label_0x0b5eac: ;
label_0x0b5f18: ;
label_0x0b5f20: ;
    return;
}

// [0x0b5f30..0x0b61dc]
- (void)clearCardContentBackgroundsInView:(id)clearCardContentBackgroundsInView depth:(NSInteger)depth {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12, r13, r14, r15, r16;
    DYVal r17, r18, r19, r20, r21, r22, r23, r24, r25, r26, r27, r28, r29, r30, r31, r32;
    DYVal r33, r34, r35, r36, r37, r38, r39, r40, r41, r42, r43, r44, r45, r46, r47, r48;
    DYVal r49, r50, r51, r52, r53, r54, r55;
    DYVal local_0x0, local_0x48;
    DYVal stack_chk_guard, v8;
    double d8 = 0.0;
    if (!clearCardContentBackgroundsInView) goto label_0x0b600c;
    if (((depth >> 63) & 1)) goto label_0x0b600c;
    r1 = [self isInsideTKKSManagedView:clearCardContentBackgroundsInView];
    if ((r1 & 1)) goto label_0x0b600c;
    r2 = [self isProtectedProfileMediaView:clearCardContentBackgroundsInView];
    if ((r2 & 1)) goto label_0x0b600c;
    r3 = [self isVibrantActionButton:clearCardContentBackgroundsInView];
    if ((r3 & 1)) goto label_0x0b600c;
    r4 = [UILabel class];
    r5 = DY_SDK_CALL(objc_opt_isKindOfClass, clearCardContentBackgroundsInView, r4, clearCardContentBackgroundsInView, depth);
    if ((r5 & 1)) goto label_0x0b600c;
    r6 = [clearCardContentBackgroundsInView class];
    r7 = DY_SDK_CALL(NSStringFromClass, r6, r4, clearCardContentBackgroundsInView, depth);
    r8 = [(id)r7 containsString:@"AWEBaseListSectionBackgroundView"];
    if ((r8 & 1)) goto label_0x0b5fb0;
    r9 = [(id)r7 containsString:@"_UISystemBackgroundView"];
    if (!r9) goto label_0x0b6020;
    r10 = DY_SDK_CALL(objc_setAssociatedObject, clearCardContentBackgroundsInView, g_data_0x88b2b0, kCFBooleanTrue, 1);
    r11 = [UIColor clearColor];
    r12 = [clearCardContentBackgroundsInView setBackgroundColor:r11];
    r13 = [UIColor clearColor];
    r14 = [(id)r13 CGColor];
    r15 = clearCardContentBackgroundsInView.layer;
    r16 = [(id)r15 setBackgroundColor:r14];
    r17 = [clearCardContentBackgroundsInView setHidden:1];
    if ((*stack_chk_guard) != 0x88b000) goto label_0x0b61d8;
    return;
    r18 = [UIVisualEffectView class];
    r19 = DY_SDK_CALL(objc_opt_isKindOfClass, clearCardContentBackgroundsInView, r18, 1, 1);
    if (!(r19 & 1)) goto label_0x0b604c;
    r20 = DY_SDK_CALL(objc_setAssociatedObject, clearCardContentBackgroundsInView, g_data_0x88b2b0, kCFBooleanTrue, 1);
    r21 = [UIColor clearColor];
    r22 = [clearCardContentBackgroundsInView setBackgroundColor:r21];
    goto label_0x0b6000;
    r23 = [UIImageView class];
    r24 = DY_SDK_CALL(objc_opt_isKindOfClass, clearCardContentBackgroundsInView, r23, r21, 1);
    if (!(r24 & 1)) goto label_0x0b60d0;
    r25 = [clearCardContentBackgroundsInView backgroundColor];
    r26 = [(id)r21 isNearWhiteOrLightGrayColor:r25 forView:clearCardContentBackgroundsInView];
    if (!r26) goto label_0x0b6008;
    r27 = DY_SDK_CALL(objc_setAssociatedObject, clearCardContentBackgroundsInView, g_data_0x88b2b0, kCFBooleanTrue, 1);
    r28 = [UIColor clearColor];
    r29 = [clearCardContentBackgroundsInView setBackgroundColor:r28];
    r30 = [UIColor clearColor];
    r31 = [(id)r30 CGColor];
    r32 = clearCardContentBackgroundsInView.layer;
    r33 = [(id)r32 setBackgroundColor:r31];
    goto label_0x0b61d0;
    r34 = [UITableViewCell class];
    r35 = DY_SDK_CALL(objc_opt_isKindOfClass, clearCardContentBackgroundsInView, r34, r31, 1);
    if ((r35 & 1)) goto label_0x0b60f4;
    r36 = [UICollectionViewCell class];
    r37 = DY_SDK_CALL(objc_opt_isKindOfClass, clearCardContentBackgroundsInView, r36, r31, 1);
    if ((r37 & 1)) goto label_0x0b60f4;
    r38 = [UITableViewHeaderFooterView class];
    r39 = DY_SDK_CALL(objc_opt_isKindOfClass, clearCardContentBackgroundsInView, r38, r31, 1);
    if (!(r39 & 1)) goto label_0x0b60fc;
    r40 = [(id)r30 clearSystemBackgroundAndDecorationsOnRow:clearCardContentBackgroundsInView];
    r41 = [(id)r30 lockClearNeutralBgOnView:clearCardContentBackgroundsInView];
    r42 = clearCardContentBackgroundsInView.layer;
    r43 = [(id)r42 borderWidth];
    if (clearCardContentBackgroundsInView <= 0.0) goto label_0x0b6174;
    r44 = clearCardContentBackgroundsInView.bounds;
    if (d8 <= 120) goto label_0x0b6178;
    r45 = [UIControl class];
    r46 = DY_SDK_CALL(objc_opt_isKindOfClass, clearCardContentBackgroundsInView, r45, clearCardContentBackgroundsInView, 1);
    if ((r46 & 1)) goto label_0x0b6178;
    r47 = clearCardContentBackgroundsInView.layer;
    r48 = [(id)r47 setBorderWidth:0.0];
    r49 = clearCardContentBackgroundsInView.layer;
    r50 = [(id)r49 setBorderColor:0];

label_0x0b6178: ;
    if (!r31) goto label_0x0b6008;
    r51 = clearCardContentBackgroundsInView.subviews;
    r52 = [(id)r51 countByEnumeratingWithState:&local_0x0 objects:&local_0x48 count:16];
    if (!r52) goto label_0x0b61cc;

label_0x0b619c: ;
    if ((*v8) == (*v8)) goto label_0x0b61ac;
    r53 = DY_SDK_CALL(objc_enumerationMutation, r51);
    r54 = [(id)r30 clearCardContentBackgroundsInView:(*v8)[0] depth:(r31 - 1)];
    if ((0 + 1) < r52) goto label_0x0b61a0;
    r55 = [(id)r51 countByEnumeratingWithState:&local_0x0 objects:&local_0x48 count:16];
    if (r55) goto label_0x0b619c;

label_0x0b61cc: ;

label_0x0b61d0: ;
    goto label_0x0b6008;

label_0x0b61d8: ;

label_0x0b5fb0: ;
label_0x0b6000: ;
label_0x0b6008: ;
label_0x0b600c: ;
label_0x0b6020: ;
label_0x0b604c: ;
label_0x0b60d0: ;
label_0x0b60f4: ;
label_0x0b60fc: ;
label_0x0b6174: ;
label_0x0b61a0: ;
label_0x0b61ac: ;
    return;
}

// [0x0b61dc..0x0b62ec]
- (void)polishProfileTableCell:(id)polishProfileTableCell isHeader:(BOOL)isHeader {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12, r13, r14;
    DYVal local_0x0;
    if (!polishProfileTableCell) goto label_0x0b62d4;
    r1 = [TKKSConfig shared];
    r2 = [(id)r1 profileGlassEnabled];
    if (!r2) goto label_0x0b62d4;
    r3 = [self isInsideTKKSManagedView:polishProfileTableCell];
    if ((r3 & 1)) goto label_0x0b62d4;
    r4 = [self isProtectedProfileMediaView:polishProfileTableCell];
    if ((r4 & 1)) goto label_0x0b62d4;
    r5 = [UITableViewCell class];
    r6 = DY_SDK_CALL(objc_opt_isKindOfClass, polishProfileTableCell, r5, polishProfileTableCell, isHeader);
    if ((r6 & 1)) goto label_0x0b6250;
    r7 = [UICollectionViewCell class];
    r8 = DY_SDK_CALL(objc_opt_isKindOfClass, polishProfileTableCell, r7, polishProfileTableCell, isHeader);
    if ((r8 & 1)) goto label_0x0b6250;
    r9 = [UITableViewHeaderFooterView class];
    r10 = DY_SDK_CALL(objc_opt_isKindOfClass, polishProfileTableCell, r9, polishProfileTableCell, isHeader);
    if (!(r10 & 1)) goto label_0x0b6264;

label_0x0b6250: ;
    r11 = polishProfileTableCell.contentView;

label_0x0b6264: ;
    r12 = [self backgroundView];
    r13 = hook_or_fn_0x0bd5e4(r12);
    r14 = [UIView performWithoutAnimation:&local_0x0];

label_0x0b62d4: ;
    return;
}

// [0x0b62ec..0x0b6390]
- (void)polishProfileSubtabBackground:(id)polishProfileSubtabBackground {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12, r13;
    r1 = [self isInsideTKKSManagedView:polishProfileSubtabBackground];
    if ((r1 & 1)) goto label_0x0b6384;
    r2 = [self isProtectedProfileMediaView:polishProfileSubtabBackground];
    if ((r2 & 1)) goto label_0x0b6384;
    r3 = [UIScrollView class];
    r4 = DY_SDK_CALL(objc_opt_isKindOfClass, polishProfileSubtabBackground, r3, polishProfileSubtabBackground);
    if (!(r4 & 1)) goto label_0x0b6328;
    r5 = [self polishDynamicProfileScrollView:polishProfileSubtabBackground];
    goto label_0x0b6384;
    r6 = [polishProfileSubtabBackground class];
    r7 = DY_SDK_CALL(NSStringFromClass, r6, r3, polishProfileSubtabBackground);
    r8 = [(id)r7 containsString:@"AWEBaseListSectionBackgroundView"];
    if (!r8) goto label_0x0b6350;
    r9 = [self lockClearNeutralBgOnView:polishProfileSubtabBackground];
    goto label_0x0b6380;

label_0x0b6350: ;
    r10 = hook_or_fn_0x0bd59c(r7);
    if (!r10) goto label_0x0b6368;
    r11 = [self clearSystemBackgroundAndDecorationsOnRow:polishProfileSubtabBackground];
    goto label_0x0b6380;

label_0x0b6368: ;
    r12 = [(id)r7 containsString:@"Header"];
    r13 = [self polishProfileTableCell:polishProfileSubtabBackground isHeader:r12];

label_0x0b6384: ;
    return;

label_0x0b6328: ;
label_0x0b6380: ;
    return;
}

// [0x0b6390..0x0b679c]
- (void)polishProfileTableView:(id)polishProfileTableView {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12, r13, r14, r15, r16;
    DYVal r17, r18, r19, r20, r21, r22, r23, r24, r25, r26, r27, r28, r29, r30, r31, r32;
    DYVal r33, r34, r35, r36, r37, r38, r39, r40, r41, r42, r43, r44, r45, r46, r47, r48;
    DYVal r49, r50, r51, r52, r53, r54, r55, r56, r57;
    DYVal local_0x10, local_0x50, local_0x90;
    DYVal stack_chk_guard, v29, v8;
    double d2 = 0.0, d3 = 0.0, d8 = 0.0, d9 = 0.0;
    if (!polishProfileTableView) goto label_0x0b6780;
    r1 = [TKKSConfig shared];
    r2 = [(id)r1 profileGlassEnabled];
    if (!r2) goto label_0x0b6780;
    r3 = [self isInsideTKKSManagedView:polishProfileTableView];
    if ((r3 & 1)) goto label_0x0b6780;
    r4 = [self isProtectedProfileMediaView:polishProfileTableView];
    if ((r4 & 1)) goto label_0x0b6780;
    r5 = DY_SDK_CALL(objc_setAssociatedObject, polishProfileTableView, g_data_0x88b2b0, kCFBooleanTrue, 1);
    r6 = [UIColor clearColor];
    r7 = [polishProfileTableView setBackgroundColor:r6];
    r8 = [UIColor clearColor];
    r9 = [(id)r8 CGColor];
    r10 = polishProfileTableView.layer;
    r11 = [(id)r10 setBackgroundColor:r9];
    r12 = [polishProfileTableView backgroundView];
    if (!r12) goto label_0x0b64b8;
    r13 = [polishProfileTableView backgroundView];
    r14 = DY_SDK_CALL(objc_setAssociatedObject, r13, g_data_0x88b2b0, kCFBooleanTrue, 1);
    r15 = [UIColor clearColor];
    r16 = [polishProfileTableView backgroundView];
    r17 = [(id)r16 setBackgroundColor:r15];
    r18 = [polishProfileTableView backgroundView];
    r19 = [(id)r18 setHidden:1];

label_0x0b64b8: ;
    r20 = [polishProfileTableView separatorStyle];
    if (!r20) goto label_0x0b64cc;
    r21 = [polishProfileTableView setSeparatorStyle:0];

label_0x0b64cc: ;
    r22 = [self userHomeVC];
    r23 = [(id)r22 viewIfLoaded];
    r24 = polishProfileTableView.superview;
    if (!r24) goto label_0x0b6554;

label_0x0b6508: ;
    if (r24 hi r23) goto label_0x0b6554;
    r25 = [self isInsideTKKSManagedView:r24];
    if ((r25 & 1)) goto label_0x0b6554;
    r26 = [self isProtectedProfileMediaView:r24];
    if ((r26 & 1)) goto label_0x0b6554;
    r27 = [self lockClearNeutralBgOnView:r24];
    r28 = [(id)r24 superview];
    if (r28) goto label_0x0b6508;

label_0x0b6554: ;
    r29 = [polishProfileTableView tableHeaderView];
    if (!r29) goto label_0x0b65ac;
    r30 = [polishProfileTableView tableHeaderView];
    r31 = [self clearContainerBackgroundsInView:r30 maxDepth:12];
    r32 = [polishProfileTableView tableHeaderView];
    r33 = [self polishProfileTableCell:r32 isHeader:1];

label_0x0b65ac: ;
    r34 = [polishProfileTableView tableFooterView];
    if (!r34) goto label_0x0b65e8;
    r35 = [polishProfileTableView tableFooterView];
    r36 = [self clearContainerBackgroundsInView:r35 maxDepth:10];
    r37 = [polishProfileTableView visibleCells];
    r38 = [(id)r37 countByEnumeratingWithState:&local_0x50 objects:(v29 - 0xf0) count:16];
    if (!r38) goto label_0x0b6648;

label_0x0b6610: ;
    if ((*v8) == (*v8)) goto label_0x0b6620;
    r39 = DY_SDK_CALL(objc_enumerationMutation, r37);

label_0x0b6620: ;
    r40 = [self polishProfileTableCell:v8[0] isHeader:0];
    if ((0 + 1) < r38) goto label_0x0b6614;
    r41 = [(id)r37 countByEnumeratingWithState:&local_0x50 objects:(v29 - 0xf0) count:16];
    if (r41) goto label_0x0b6610;
    r42 = [polishProfileTableView numberOfSections];

label_0x0b6664: ;
    if (((v8 < 16) ? v8 : 16) == 0) goto label_0x0b66c4;
    r43 = [polishProfileTableView headerViewForSection:0];
    if (!r43) goto label_0x0b6690;
    r44 = [self polishProfileTableCell:r43 isHeader:1];
    r45 = [polishProfileTableView footerViewForSection:0];
    if (!r45) goto label_0x0b66b4;
    r46 = [self clearContainerBackgroundsInView:r45 maxDepth:8];
    goto label_0x0b6664;
    r47 = polishProfileTableView.subviews;
    r48 = [(id)r47 countByEnumeratingWithState:&local_0x10 objects:&local_0x90 count:16];
    if (!r48) goto label_0x0b6774;

label_0x0b66fc: ;
    if ((*v8) == (*v8)) goto label_0x0b670c;
    r49 = DY_SDK_CALL(objc_enumerationMutation, r47);
    r50 = [UITableViewCell class];
    r51 = DY_SDK_CALL(objc_opt_isKindOfClass, (*v8)[0], r50);
    if ((r51 & 1)) goto label_0x0b6760;
    r52 = [self isInsideTKKSManagedView:(*v8)[0]];
    if ((r52 & 1)) goto label_0x0b6760;
    r53 = [(*v8)[0] bounds];
    if (d2 <= d8) goto label_0x0b6760;
    r54 = [(*v8)[0] bounds];
    if (d3 < d9) goto label_0x0b6760;
    r55 = [(*v8)[0] bounds];
    if (d3 hi 120) goto label_0x0b6760;
    r56 = [self clearCardContentBackgroundsInView:(*v8)[0] depth:10];
    if ((0 + 1) < r48) goto label_0x0b6700;
    r57 = [(id)r47 countByEnumeratingWithState:&local_0x10 objects:&local_0x90 count:16];
    if (r57) goto label_0x0b66fc;
    if ((*stack_chk_guard) != (*v8)) goto label_0x0b6798;
    return;

label_0x0b6798: ;

label_0x0b65e8: ;
label_0x0b6614: ;
label_0x0b6648: ;
label_0x0b6690: ;
label_0x0b66b4: ;
label_0x0b66c4: ;
label_0x0b6700: ;
label_0x0b670c: ;
label_0x0b6760: ;
label_0x0b6774: ;
label_0x0b6780: ;
    return;
}

// [0x0b679c..0x0b67a0]
- (void)polishHorizontalFilterStripCollectionView:(id)polishHorizontalFilterStripCollectionView {
    [self polishHorizontalFilterStripView:polishHorizontalFilterStripCollectionView];
    return;
}

// [0x0b67a0..0x0b6a3c]
- (void)polishHorizontalFilterStripView:(id)polishHorizontalFilterStripView {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12, r13, r14, r15, r16;
    DYVal r17, r18, r19, r20, r21, r22, r23, r24, r25, r26, r27, r28, r29, r30, r31, r32;
    DYVal r33, r34, r35, r36, r37;
    DYVal local_0x0;
    double d0 = 0.0, d2 = 0.0, d3 = 0.0, d8 = 0.0, d9 = 0.0;
    if (!polishHorizontalFilterStripView) goto label_0x0b6894;
    r1 = [TKKSConfig shared];
    r2 = [(id)r1 profileGlassEnabled];
    if (!r2) goto label_0x0b6894;
    r3 = [self isInsideTKKSManagedView:polishHorizontalFilterStripView];
    if ((r3 & 1)) goto label_0x0b6894;
    r4 = [self isProtectedProfileMediaView:polishHorizontalFilterStripView];
    if ((r4 & 1)) goto label_0x0b6894;
    r5 = polishHorizontalFilterStripView.bounds;
    if (d2 > 180) goto label_0x0b6894;
    r6 = [self hasAncestorClassContaining:@"AWEProfileBaseHeaderCell" forView:polishHorizontalFilterStripView maxHops:4];
    if ((r6 & 1)) goto label_0x0b6840;
    r7 = [self hasAncestorClassContaining:@"AWEProfileMixCollectionViewCell" forView:polishHorizontalFilterStripView maxHops:4];
    if ((r7 & 1)) goto label_0x0b6840;
    r8 = [self hasAncestorClassContaining:@"TKKSGlassCardView" forView:polishHorizontalFilterStripView maxHops:4];
    if (!r8) goto label_0x0b68a0;
    r9 = DY_SDK_CALL(objc_setAssociatedObject, polishHorizontalFilterStripView, g_data_0x88b2b0, kCFBooleanTrue, 1);
    r10 = [UIColor clearColor];
    r11 = [polishHorizontalFilterStripView setBackgroundColor:r10];
    r12 = [UIColor clearColor];
    r13 = [(id)r12 CGColor];
    r14 = polishHorizontalFilterStripView.layer;
    r15 = [(id)r14 setBackgroundColor:r13];

label_0x0b6894: ;
    return;
    r16 = [UICollectionView class];
    r17 = DY_SDK_CALL(objc_opt_isKindOfClass, polishHorizontalFilterStripView, r16);
    if (!(r17 & 1)) goto label_0x0b690c;
    r18 = [polishHorizontalFilterStripView collectionViewLayout];
    r19 = [UICollectionViewFlowLayout class];
    r20 = DY_SDK_CALL(objc_opt_isKindOfClass, r18, r19);
    if (!(r20 & 1)) goto label_0x0b6908;
    r21 = [polishHorizontalFilterStripView collectionViewLayout];
    r22 = [(id)r21 scrollDirection];
    if (r22 != 1) goto label_0x0b690c;
    goto label_0x0b69bc;

label_0x0b6908: ;
    r23 = [polishHorizontalFilterStripView class];
    r24 = DY_SDK_CALL(NSStringFromClass, r23);
    r25 = [polishHorizontalFilterStripView contentSize];
    if (d0 <= (d9 * 0.35)) goto label_0x0b6948;
    r26 = [polishHorizontalFilterStripView contentSize];
    if ((d9 * 0.35) ls (d8 + 12)) goto label_0x0b69b8;
    r27 = polishHorizontalFilterStripView.bounds;
    if (d3 hi 56) goto label_0x0b6968;
    r28 = polishHorizontalFilterStripView.bounds;
    if (d2 > 240) goto label_0x0b69b8;

label_0x0b6968: ;
    r29 = [(id)r24 containsString:@"Filter"];
    if ((r29 & 1)) goto label_0x0b69b8;
    r30 = [(id)r24 containsString:@"Tag"];
    if ((r30 & 1)) goto label_0x0b69b8;
    r31 = [(id)r24 containsString:@"Category"];
    if ((r31 & 1)) goto label_0x0b69b8;
    r32 = [(id)r24 containsString:@"Segment"];
    if ((r32 & 1)) goto label_0x0b69b8;
    r33 = [(id)r24 containsString:@"Tab"];
    if (!(r33 & 1)) goto label_0x0b6a24;

label_0x0b69bc: ;
    r34 = [(id)r12 backgroundView];
    r35 = hook_or_fn_0x0bd5e4(r34);
    r36 = [UIView performWithoutAnimation:&local_0x0];
    goto label_0x0b6890;

label_0x0b6a24: ;
    r37 = [UIView containsString:@"Label"];
    if (!(r37 & 1)) goto label_0x0b6894;
    goto label_0x0b69bc;

label_0x0b6840: ;
label_0x0b6890: ;
label_0x0b68a0: ;
label_0x0b690c: ;
label_0x0b6948: ;
label_0x0b69b8: ;
    return;
}

// [0x0b6a3c..0x0b6b44]
- (void)sweepProfileLynxOrDitoContainer:(id)sweepProfileLynxOrDitoContainer {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12;
    DYVal local_0x8;
    DYVal v30;
    double d0 = 0.0, d8 = 0.0;
    if (!sweepProfileLynxOrDitoContainer) goto label_0x0b6b38;
    r1 = [TKKSConfig shared];
    r2 = [(id)r1 profileGlassEnabled];
    if (!r2) goto label_0x0b6b38;
    r3 = [self isInsideTKKSManagedView:sweepProfileLynxOrDitoContainer];
    if ((r3 & 1)) goto label_0x0b6b38;
    r4 = [self isProtectedProfileMediaView:sweepProfileLynxOrDitoContainer];
    if ((r4 & 1)) goto label_0x0b6b38;
    r5 = DY_SDK_CALL(CACurrentMediaTime, r4, v30, sweepProfileLynxOrDitoContainer);
    r6 = DY_SDK_CALL(objc_getAssociatedObject, sweepProfileLynxOrDitoContainer, g_data_0x88b2f8, sweepProfileLynxOrDitoContainer);
    if (!r6) goto label_0x0b6ab8;
    r7 = [(id)r6 doubleValue];
    if ((d8 - sweepProfileLynxOrDitoContainer) > 0.18) goto label_0x0b6b34;

label_0x0b6ab8: ;
    r8 = [NSNumber numberWithDouble:d0];
    r9 = DY_SDK_CALL(objc_setAssociatedObject, sweepProfileLynxOrDitoContainer, g_data_0x88b2f8, r8, 1);
    r10 = [self backgroundView];
    r11 = hook_or_fn_0x0bd5e4(r10, g_data_0x88b2f8, r8, 1);
    r12 = [UIView performWithoutAnimation:&local_0x8];

label_0x0b6b38: ;
    return;

label_0x0b6b34: ;
    return;
}

// [0x0b6b44..0x0b6ee8]
- (void)polishDynamicProfileReusableView:(id)polishDynamicProfileReusableView {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12, r13, r14, r15, r16;
    DYVal r17, r18, r19, r20, r21, r22, r23, r24, r25, r26, r27, r28, r29, r30, r31, r32;
    DYVal r33, r34, r35, r36, r37, r38, r39, r40, r41, r42;
    DYVal local_0x8;
    DYVal v30, v8;
    double d2 = 0.0, d8 = 0.0, d9 = 0.0;
    if (!polishDynamicProfileReusableView) goto label_0x0b6c1c;
    r1 = [TKKSConfig shared];
    r2 = [(id)r1 profileGlassEnabled];
    if (!r2) goto label_0x0b6c1c;
    r3 = [self isInsideTKKSManagedView:polishDynamicProfileReusableView];
    if ((r3 & 1)) goto label_0x0b6c1c;
    r4 = [self isProtectedProfileMediaView:polishDynamicProfileReusableView];
    if ((r4 & 1)) goto label_0x0b6c1c;
    r5 = [polishDynamicProfileReusableView class];
    r6 = DY_SDK_CALL(NSStringFromClass, r5, v30, polishDynamicProfileReusableView);
    r7 = [(id)r6 containsString:@"AWEBaseListSectionBackgroundView"];
    if ((r7 & 1)) goto label_0x0b6bc0;
    r8 = [(id)r6 containsString:@"_UISystemBackgroundView"];
    if (!r8) goto label_0x0b6c34;
    r9 = DY_SDK_CALL(objc_setAssociatedObject, polishDynamicProfileReusableView, g_data_0x88b2b0, kCFBooleanTrue, 1);
    r10 = [UIColor clearColor];
    r11 = [polishDynamicProfileReusableView setBackgroundColor:r10];
    r12 = [UIColor clearColor];
    r13 = [(id)r12 CGColor];
    r14 = polishDynamicProfileReusableView.layer;
    r15 = [(id)r14 setBackgroundColor:r13];
    r16 = [polishDynamicProfileReusableView setHidden:1];

label_0x0b6c1c: ;
    return;
    r17 = [(id)r6 isEqualToString:@"AWEProfileBaseHeaderCell"];
    if ((r17 & 1)) goto label_0x0b6c18;
    r18 = [(id)r6 isEqualToString:@"AWEProfileBaseHeaderSegmentCell"];
    if ((r18 & 1)) goto label_0x0b6c18;
    r19 = hook_or_fn_0x0bd59c(r6, v30, @"AWEProfileBaseHeaderSegmentCell");
    if ((r19 & 1)) goto label_0x0b6c18;
    r20 = polishDynamicProfileReusableView.bounds;
    if (d2 > 20) goto label_0x0b6c18;
    r21 = [UICollectionViewCell class];
    r22 = DY_SDK_CALL(objc_opt_isKindOfClass, polishDynamicProfileReusableView, r21, @"AWEProfileBaseHeaderSegmentCell");
    r23 = [(id)r6 containsString:@"Mix"];
    if ((r23 & 1)) goto label_0x0b6ca4;
    r24 = [(id)r6 containsString:@"Private"];
    if (!(r24 & 1)) goto label_0x0b6d10;
    if (d9 <= 200) goto label_0x0b6cf8;
    if (!r13) goto label_0x0b6cf8;
    if (d8 hi 36) goto label_0x0b6cf8;
    r25 = [r14[0xd70] shared];
    r26 = [(id)r25 profilePurifyEnabled];
    r27 = [(id)r12 polishPostWorkCell:polishDynamicProfileReusableView forcePrivatePill:1 purify:r26];

label_0x0b6cf0: ;
    goto label_0x0b6c18;
    r28 = [(id)r12 clearSystemBackgroundAndDecorationsOnRow:polishDynamicProfileReusableView];
    r29 = [(id)r12 clearPrivateCellInnerBackgrounds:polishDynamicProfileReusableView depth:10];
    goto label_0x0b6c18;
    if (d9 hi 200) goto label_0x0b6d48;
    r30 = [(id)r12 viewContainsKeyword:@"私密作品" inView:polishDynamicProfileReusableView depth:6];
    if (r30) goto label_0x0b6ca4;

label_0x0b6d48: ;
    r31 = [(id)r6 containsString:@"Footprint"];
    if ((r31 & 1)) goto label_0x0b6dc8;
    r32 = [(id)r6 containsString:@"POI"];
    if ((r32 & 1)) goto label_0x0b6dc8;
    r33 = [(id)r6 containsString:@"Dito"];
    if ((r33 & 1)) goto label_0x0b6dc8;
    r34 = [(id)r6 containsString:@"OriginalSoundTrack"];
    if ((r34 & 1)) goto label_0x0b6dc8;
    r35 = [(id)r6 containsString:@"Music"];
    if ((r35 & 1)) goto label_0x0b6dc8;
    r36 = [(id)r6 containsString:@"Filter"];
    if ((r36 & 1)) goto label_0x0b6dc8;
    r37 = [(id)r6 containsString:@"Category"];
    if ((r37 & 1)) goto label_0x0b6dc8;
    r38 = [(id)r6 containsString:@"Tag"];
    if (!(r38 & 1)) goto label_0x0b6ed8;

label_0x0b6dc8: ;

label_0x0b6dcc: ;
    if (d9 hi 235) goto label_0x0b6e08;
    if (d9 < 70) goto label_0x0b6e08;
    if ((v8 & 1)) goto label_0x0b6e08;
    if (d8 >= 95) goto label_0x0b6c18;

label_0x0b6e08: ;
    if ((v8 & 1)) goto label_0x0b6e54;
    if (!((d8 < 24) ? 0 : (d9 > 220))) goto label_0x0b6c18;

label_0x0b6e54: ;
    r39 = [(id)r12 backgroundView];
    r40 = hook_or_fn_0x0bd5e4(r39);
    r41 = [UIView performWithoutAnimation:&local_0x8];
    goto label_0x0b6cf0;

label_0x0b6ed8: ;
    r42 = [(id)r6 containsString:@"Label"];
    goto label_0x0b6dcc;

label_0x0b6bc0: ;
label_0x0b6c18: ;
label_0x0b6c34: ;
label_0x0b6ca4: ;
label_0x0b6cf8: ;
label_0x0b6d10: ;
    return;
}

// [0x0b6ee8..0x0b70dc]
- (void)polishDynamicProfileScrollView:(id)polishDynamicProfileScrollView {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12, r13, r14, r15, r16;
    DYVal r17, r18, r19, r20, r21, r22, r23, r24, r25, r26, r27, r28;
    double d0 = 0.0, d2 = 0.0, d8 = 0.0;
    if (!polishDynamicProfileScrollView) goto label_0x0b70d0;
    r1 = [TKKSConfig shared];
    r2 = [(id)r1 profileGlassEnabled];
    if (!r2) goto label_0x0b70d0;
    r3 = [self isInsideTKKSManagedView:polishDynamicProfileScrollView];
    if ((r3 & 1)) goto label_0x0b70d0;
    r4 = [self isProtectedProfileMediaView:polishDynamicProfileScrollView];
    if ((r4 & 1)) goto label_0x0b70d0;
    r5 = DY_SDK_CALL(objc_setAssociatedObject, polishDynamicProfileScrollView, g_data_0x88b2b0, kCFBooleanTrue, 1);
    r6 = [polishDynamicProfileScrollView backgroundColor];
    r7 = [UIColor clearColor];
    if (r6 == r7) goto label_0x0b6f84;
    r8 = [UIColor clearColor];
    r9 = [polishDynamicProfileScrollView setBackgroundColor:r8];

label_0x0b6f84: ;
    r10 = [UIColor clearColor];
    r11 = [(id)r10 CGColor];
    r12 = polishDynamicProfileScrollView.layer;
    r13 = [(id)r12 setBackgroundColor:r11];
    r14 = [polishDynamicProfileScrollView setOpaque:0];
    r15 = polishDynamicProfileScrollView.bounds;
    if (d2 ls 180) goto label_0x0b70c8;
    r16 = DY_SDK_CALL(CACurrentMediaTime, r15, 0);
    r17 = DY_SDK_CALL(objc_getAssociatedObject, polishDynamicProfileScrollView, g_data_0x88b2f8, 0);
    if (!r17) goto label_0x0b7010;
    r18 = [(id)r17 doubleValue];
    if ((d8 - 72) > 0.25) goto label_0x0b70c0;

label_0x0b7010: ;
    r19 = [NSNumber numberWithDouble:d0];
    r20 = DY_SDK_CALL(objc_setAssociatedObject, polishDynamicProfileScrollView, g_data_0x88b2f8, r19, 1);
    r21 = [self userHomeVC];
    r22 = [(id)r21 viewIfLoaded];
    r23 = polishDynamicProfileScrollView.superview;
    if (!r23) goto label_0x0b70b8;

label_0x0b706c: ;
    if (r23 hi r22) goto label_0x0b70b8;
    r24 = [self isInsideTKKSManagedView:r23];
    if ((r24 & 1)) goto label_0x0b70b8;
    r25 = [self isProtectedProfileMediaView:r23];
    if ((r25 & 1)) goto label_0x0b70b8;
    r26 = [self lockClearNeutralBgOnView:r23];
    r27 = [(id)r23 superview];
    if (r27) goto label_0x0b706c;
    goto label_0x0b70d0;
    r28 = [self polishHorizontalFilterStripView:polishDynamicProfileScrollView];

label_0x0b70d0: ;
    return;

label_0x0b70b8: ;
label_0x0b70c0: ;
label_0x0b70c8: ;
    return;
}

// [0x0b70dc..0x0b75bc]
- (void)inspectAndPolishCollectionViewsIn:(id)inspectAndPolishCollectionViewsIn purify:(BOOL)purify depth:(NSInteger)depth {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12, r13, r14, r15, r16;
    DYVal r17, r18, r19, r20, r21, r22, r23, r24, r25, r26, r27, r28, r29, r30, r31, r32;
    DYVal r33, r34, r35, r36, r37, r38, r39, r40, r41, r42, r43, r44, r45, r46, r47, r48;
    DYVal r49, r50, r51, r52, r53, r54, r55, r56, r57, r58, r59, r60, r61, r62;
    DYVal local_0x160, local_0x20, local_0x60, local_0xa0, local_0xe0;
    DYVal stack_chk_guard, v29, v8, w8;
    double d2 = 0.0, d3 = 0.0, d8 = 0.0, d9 = 0.0;
    if (!inspectAndPolishCollectionViewsIn) goto label_0x0b75a0;
    if (((depth >> 63) & 1)) goto label_0x0b75a0;
    r1 = [TKKSGlassCardView class];
    r2 = DY_SDK_CALL(objc_opt_isKindOfClass, inspectAndPolishCollectionViewsIn, r1, inspectAndPolishCollectionViewsIn, purify);
    if ((r2 & 1)) goto label_0x0b75a0;
    r3 = [self isProtectedProfileMediaView:inspectAndPolishCollectionViewsIn];
    if ((r3 & 1)) goto label_0x0b75a0;
    r4 = [self backgroundView];
    if (!r4) goto label_0x0b7168;
    r5 = [self backgroundView];
    r6 = [(id)r5 isLightBackdrop];
    goto label_0x0b716c;

label_0x0b7168: ;
    r7 = [UITableView class];
    r8 = DY_SDK_CALL(objc_opt_isKindOfClass, inspectAndPolishCollectionViewsIn, r7);
    if (!(r8 & 1)) goto label_0x0b7188;
    r9 = [self polishProfileTableView:inspectAndPolishCollectionViewsIn];
    goto label_0x0b75a0;
    r10 = [UICollectionView class];
    r11 = DY_SDK_CALL(objc_opt_isKindOfClass, inspectAndPolishCollectionViewsIn, r10, inspectAndPolishCollectionViewsIn);
    if (!(r11 & 1)) goto label_0x0b7328;
    r12 = [UIColor clearColor];
    r13 = [inspectAndPolishCollectionViewsIn setBackgroundColor:r12];
    r14 = [UIColor clearColor];
    r15 = [(id)r14 CGColor];
    r16 = inspectAndPolishCollectionViewsIn.layer;
    r17 = [(id)r16 setBackgroundColor:r15];
    r18 = inspectAndPolishCollectionViewsIn.bounds;
    if (d2 ls 220) goto label_0x0b73b8;
    r19 = [inspectAndPolishCollectionViewsIn visibleCells];
    r20 = [(id)r19 countByEnumeratingWithState:&local_0xa0 objects:(v29 - 0xf0) count:16];
    if (!r20) goto label_0x0b72c8;

label_0x0b724c: ;
    if ((*v8) == (*0x404e000000000000)) goto label_0x0b725c;
    r21 = DY_SDK_CALL(objc_enumerationMutation, r19);

label_0x0b725c: ;
    r22 = [self polishPostWorkCell:v8[0] forcePrivatePill:0 purify:purify];
    r23 = [v8[0] bounds];
    if (d2 <= d9) goto label_0x0b7290;
    if (d2 > d8) goto label_0x0b72b0;

label_0x0b7290: ;
    r24 = [v8[0] contentView];
    r25 = hook_or_fn_0x0bc660(r24, 0, 8);
    if ((0 + 1) < r20) goto label_0x0b7250;
    r26 = [(id)r19 countByEnumeratingWithState:&local_0xa0 objects:(v29 - 0xf0) count:16];
    if (r26) goto label_0x0b724c;
    r27 = [inspectAndPolishCollectionViewsIn backgroundView];
    if (!r27) goto label_0x0b73ec;
    r28 = [inspectAndPolishCollectionViewsIn backgroundView];
    r29 = [self viewContainsPurifiableMarketingText:r28 depth:5];
    r30 = [inspectAndPolishCollectionViewsIn backgroundView];
    if (!r29) goto label_0x0b73c4;
    r31 = hook_or_fn_0x0bd2a4(r30, purify, r28, 5);
    goto label_0x0b73e8;
    r32 = inspectAndPolishCollectionViewsIn.bounds;
    if (d2 <= 180) goto label_0x0b752c;
    r33 = inspectAndPolishCollectionViewsIn.bounds;
    if (d3 <= 100) goto label_0x0b752c;
    r34 = [inspectAndPolishCollectionViewsIn class];
    r35 = DY_SDK_CALL(NSStringFromClass, r34, purify, r28, 5);
    r36 = [(id)r35 containsString:@"Empty"];
    if ((r36 & 1)) goto label_0x0b7398;
    r37 = [inspectAndPolishCollectionViewsIn class];
    r38 = DY_SDK_CALL(NSStringFromClass, r37, purify, @"Empty", 5);
    r39 = [(id)r38 containsString:@"Guide"];
    if (!r39) goto label_0x0b7524;
    r40 = [self viewContainsPurifiableMarketingText:inspectAndPolishCollectionViewsIn depth:4];
    if (!(r36 & 1)) goto label_0x0b750c;
    if (r40) goto label_0x0b7518;
    goto label_0x0b752c;
    r41 = [self polishHorizontalFilterStripCollectionView:inspectAndPolishCollectionViewsIn];
    goto label_0x0b7504;
    r42 = [self clearNeutralLayerFillOnView:r36];
    r43 = [inspectAndPolishCollectionViewsIn backgroundView];
    r44 = hook_or_fn_0x0bc660(r43, 0, 5, 4);
    r45 = inspectAndPolishCollectionViewsIn.subviews;
    r46 = [(id)r45 countByEnumeratingWithState:&local_0x60 objects:&local_0x160 count:16];
    if (!r46) goto label_0x0b74fc;

label_0x0b742c: ;
    if ((*v8) == (*0x4059000000000000)) goto label_0x0b743c;
    r47 = DY_SDK_CALL(objc_enumerationMutation, r45);
    r48 = [UICollectionViewCell class];
    r49 = DY_SDK_CALL(objc_opt_isKindOfClass, (*v8)[0], r48);
    r50 = [(*v8)[0] bounds];
    if (!(r49 & 1)) goto label_0x0b7490;
    if (d2 <= 80) goto label_0x0b747c;
    if (d2 <= d8) goto label_0x0b747c;

label_0x0b747c: ;
    if (depth < 2) goto label_0x0b74e4;
    if (w8) goto label_0x0b74d4;
    goto label_0x0b74e4;

label_0x0b7490: ;
    if (d2 <= d9) goto label_0x0b74c4;
    r51 = [(*v8)[0] bounds];
    if (d3 <= 100) goto label_0x0b74c4;
    r52 = [self viewContainsPurifiableMarketingText:(*v8)[0] depth:5];
    if (!r52) goto label_0x0b74c4;
    r53 = hook_or_fn_0x0bd2a4((*v8)[0], purify, (*v8)[0], 5);
    goto label_0x0b74e4;

label_0x0b74c4: ;
    r54 = hook_or_fn_0x0bc660((*v8)[0], 0, 5);
    if (depth < 2) goto label_0x0b74e4;
    r55 = [self inspectAndPolishCollectionViewsIn:(*v8)[0] purify:purify depth:(depth - 1)];
    if ((0 + 1) < r46) goto label_0x0b7430;
    r56 = [(id)r45 countByEnumeratingWithState:&local_0x60 objects:&local_0x160 count:16];
    if (r56) goto label_0x0b742c;

label_0x0b7504: ;
    goto label_0x0b759c;
    if (!(r56 & 1)) goto label_0x0b752c;

label_0x0b7518: ;
    r57 = hook_or_fn_0x0bd2a4(inspectAndPolishCollectionViewsIn, purify);
    goto label_0x0b75a0;
    r58 = inspectAndPolishCollectionViewsIn.subviews;
    r59 = [(id)r58 countByEnumeratingWithState:&local_0x20 objects:&local_0xe0 count:16];
    if (!r59) goto label_0x0b7598;

label_0x0b7558: ;
    if ((*v8) == (*v8)) goto label_0x0b7568;
    r60 = DY_SDK_CALL(objc_enumerationMutation, r58);

label_0x0b7568: ;
    r61 = [self inspectAndPolishCollectionViewsIn:v8[0] purify:purify depth:(depth - 1)];
    if ((0 + 1) < r59) goto label_0x0b755c;
    r62 = [(id)r58 countByEnumeratingWithState:&local_0x20 objects:&local_0xe0 count:16];
    if (r62) goto label_0x0b7558;

label_0x0b7598: ;

label_0x0b759c: ;
    if ((*stack_chk_guard) != v8) goto label_0x0b75b8;
    return;

label_0x0b75b8: ;

label_0x0b716c: ;
label_0x0b7188: ;
label_0x0b7250: ;
label_0x0b72b0: ;
label_0x0b72c8: ;
label_0x0b7328: ;
label_0x0b7398: ;
label_0x0b73b8: ;
label_0x0b73c4: ;
label_0x0b73e8: ;
label_0x0b73ec: ;
label_0x0b7430: ;
label_0x0b743c: ;
label_0x0b74d4: ;
label_0x0b74e4: ;
label_0x0b74fc: ;
label_0x0b750c: ;
label_0x0b7524: ;
label_0x0b752c: ;
label_0x0b755c: ;
label_0x0b75a0: ;
    return;
}

// [0x0b75bc..0x0b762c]
- (BOOL)openAWERouterURL:(id)openAWERouterURL {
    DYVal r1, r2, r3, r4, r5;
    r1 = openAWERouterURL.length;
    if (!r1) goto label_0x0b7618;
    r2 = DY_SDK_CALL(NSSelectorFromString, @"transferToURLString:", openAWERouterURL);
    if (!DY_SDK_CALL(NSClassFromString, @"AWERouter")) goto label_0x0b761c;
    r3 = DY_SDK_CALL(objc_opt_respondsToSelector, DY_SDK_CALL(NSClassFromString, @"AWERouter"), r2, openAWERouterURL);
    if (!(r3 & 1)) goto label_0x0b7618;
    r4 = objc_msgSend(DY_SDK_CALL(NSClassFromString, @"AWERouter"), r2, openAWERouterURL);
    r5 = [TKKSRuntime log:@"[ProfileRouter] %@ -> %d"];
    goto label_0x0b761c;

label_0x0b7618: ;
    return 0;

label_0x0b761c: ;
    return (BOOL)DYVal();
}

// [0x0b762c..0x0b7778]
- (id)findButtonContainingText:(id)findButtonContainingText inView:(id)inView {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12, r13, r14, r15, r16;
    DYVal r17;
    DYVal local_0x10, local_0x50;
    DYVal stack_chk_guard, v8;
    if (!inView) goto label_0x0b773c;
    r1 = findButtonContainingText.length;
    if (!r1) goto label_0x0b773c;
    r2 = [UIButton class];
    r3 = DY_SDK_CALL(objc_opt_isKindOfClass, inView, r2, findButtonContainingText, inView);
    if (!(r3 & 1)) goto label_0x0b769c;
    r4 = [inView currentTitle];
    r5 = [(id)r4 length];
    if (!r5) goto label_0x0b7698;
    r6 = [(id)r4 containsString:findButtonContainingText];
    if (!r6) goto label_0x0b7698;
    goto label_0x0b7758;
    r7 = inView.subviews;
    r8 = [(id)r7 countByEnumeratingWithState:&local_0x10 objects:&local_0x50 count:16];
    if (!r8) goto label_0x0b7738;

label_0x0b76bc: ;
    if ((*v8) == @selector(iconOnlyMode)) goto label_0x0b76cc;
    r9 = DY_SDK_CALL(objc_enumerationMutation, r7);
    r10 = [UILabel class];
    r11 = DY_SDK_CALL(objc_opt_isKindOfClass, (*v8)[0], r10);
    if (!(r11 & 1)) goto label_0x0b770c;
    r12 = [(*v8)[0] text];
    r13 = [(id)r12 containsString:findButtonContainingText];
    if (!r13) goto label_0x0b770c;
    r14 = [UIControl class];
    r15 = DY_SDK_CALL(objc_opt_isKindOfClass, inView, r14, findButtonContainingText);
    if ((r15 & 1)) goto label_0x0b774c;
    r16 = [self findButtonContainingText:findButtonContainingText inView:(*v8)[0]];
    if (r16) goto label_0x0b7744;
    if ((0 + 1) < r8) goto label_0x0b76c0;
    r17 = [(id)r7 countByEnumeratingWithState:&local_0x10 objects:&local_0x50 count:16];
    if (r17) goto label_0x0b76bc;

label_0x0b773c: ;
    goto label_0x0b7758;

label_0x0b7744: ;
    goto label_0x0b7754;
    if ((*stack_chk_guard) != v8) goto label_0x0b7774;
    return inView;

label_0x0b7774: ;

label_0x0b7698: ;
label_0x0b769c: ;
label_0x0b76c0: ;
label_0x0b76cc: ;
label_0x0b770c: ;
label_0x0b7738: ;
label_0x0b774c: ;
label_0x0b7754: ;
label_0x0b7758: ;
    return (id)DYVal();
}

// [0x0b7778..0x0b789c]
- (id)findNativeNavContainerInHomeView {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12, r13;
    DYVal local_0x0, local_0x40;
    DYVal stack_chk_guard, v8;
    r1 = [self userHomeVC];
    if (!r1) goto label_0x0b786c;
    r2 = [(id)r1 isViewLoaded];
    if (!r2) goto label_0x0b786c;
    r3 = [(id)r1 view];
    r4 = [(id)r3 subviews];
    r5 = [(id)r4 countByEnumeratingWithState:&local_0x0 objects:&local_0x40 count:16];
    if (!r5) goto label_0x0b7864;

label_0x0b77f8: ;
    if ((*v8) == (*(*stack_chk_guard))) goto label_0x0b7808;
    r6 = DY_SDK_CALL(objc_enumerationMutation, r4);
    r7 = [(*v8)[0] tag];
    if (r7 == (0xbdf75 + 1)) goto label_0x0b7850;
    r8 = [(*v8)[0] tag];
    if (r8 == 0xbdf75) goto label_0x0b7850;
    r9 = [(*v8)[0] class];
    r10 = DY_SDK_CALL(NSStringFromClass, r9);
    r11 = [(id)r10 containsString:@"ProfileNavigation"];
    if ((r11 & 1)) goto label_0x0b7874;
    r12 = [(id)r10 containsString:@"UserHomeNav"];
    if ((r12 & 1)) goto label_0x0b7874;
    if ((0 + 1) < r5) goto label_0x0b77fc;
    r13 = [(id)r4 countByEnumeratingWithState:&local_0x0 objects:&local_0x40 count:16];
    if (r13) goto label_0x0b77f8;

label_0x0b7864: ;
    goto label_0x0b787c;

label_0x0b786c: ;
    goto label_0x0b7880;
    if ((*stack_chk_guard) != v8) goto label_0x0b7898;
    return 0;

label_0x0b7898: ;

label_0x0b77fc: ;
label_0x0b7808: ;
label_0x0b7850: ;
label_0x0b7874: ;
label_0x0b787c: ;
label_0x0b7880: ;
    return (id)DYVal();
}

// [0x0b789c..0x0b78e8]
- (BOOL)triggerNativeViewMatchingClassKeyword:(id)triggerNativeViewMatchingClassKeyword inRoot:(id)inRoot {
    DYVal r1, r2;
    r1 = [self findSubviewOfClassNameContaining:triggerNativeViewMatchingClassKeyword inView:inRoot depth:6];
    if (!r1) goto label_0x0b78d4;
    r2 = [self fireTapOnNativeView:r1];
    goto label_0x0b78d8;

label_0x0b78d4: ;
    return 0;

label_0x0b78d8: ;
    return (BOOL)DYVal();
}

// [0x0b78e8..0x0b7b9c]
- (BOOL)fireTapOnNativeView:(id)fireTapOnNativeView {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12, r13, r14, r15, r16;
    DYVal r17, r18, r19, r20, r21, r22, r23, r24, r25, r26, r27, r28, r29, r30, r31;
    DYVal local_0x170, local_0x30, local_0x70, local_0xb0, local_0xf0;
    DYVal stack_chk_guard, v29, v8, w1;
    if (!fireTapOnNativeView) goto label_0x0b7950;
    r1 = [UIControl class];
    r2 = DY_SDK_CALL(objc_opt_isKindOfClass, fireTapOnNativeView, r1, fireTapOnNativeView);
    if (!(r2 & 1)) goto label_0x0b795c;
    r3 = [fireTapOnNativeView allTargets];
    r4 = [(id)r3 count];
    if (!r4) goto label_0x0b7958;
    r5 = [fireTapOnNativeView sendActionsForControlEvents:64];
    goto label_0x0b7b78;

label_0x0b7950: ;
    goto label_0x0b7b78;

label_0x0b7958: ;
    r6 = [fireTapOnNativeView gestureRecognizers];
    r7 = [(id)r6 countByEnumeratingWithState:&local_0xb0 objects:(v29 - 0xe0) count:16];
    if (!r7) goto label_0x0b7adc;

label_0x0b799c: ;

label_0x0b79a0: ;
    if ((*v8) == (*r7)) goto label_0x0b79b0;
    r8 = DY_SDK_CALL(objc_enumerationMutation, r6);

label_0x0b79b0: ;
    r9 = [UITapGestureRecognizer class];
    r10 = DY_SDK_CALL(objc_opt_isKindOfClass, v8[0], r9);
    if (!(r10 & 1)) goto label_0x0b7ab8;
    r11 = [v8[0] valueForKey:@"_targets"];
    r12 = [NSArray class];
    r13 = DY_SDK_CALL(objc_opt_isKindOfClass, r11, r12, @"_targets");
    if (!(r13 & 1)) goto label_0x0b7ab4;
    r14 = [(id)r11 countByEnumeratingWithState:&local_0x70 objects:&local_0x170 count:16];
    if (!r14) goto label_0x0b7ab0;

label_0x0b7a1c: ;
    if ((*v8) == @selector(iconOnlyMode)) goto label_0x0b7a2c;
    r15 = DY_SDK_CALL(objc_enumerationMutation, r11);

label_0x0b7a2c: ;
    r16 = [v8[0] valueForKey:@"_target"];
    r17 = [v8[0] class];
    r18 = DY_SDK_CALL(class_getInstanceVariable, r17, "_action", @"_target");
    if (!r18) goto label_0x0b7a70;
    r19 = DY_SDK_CALL(ivar_getOffset, r18, "_action", @"_target");
    if (!r16) goto label_0x0b7a70;
    if (!v8[0][r19]) goto label_0x0b7a70;
    r20 = DY_SDK_CALL(objc_opt_respondsToSelector, r16, v8[0][r19], @"_target");
    if ((r20 & 1)) goto label_0x0b7b50;
    if ((0 + 1) < r14) goto label_0x0b7a20;
    goto label_0x0b7aa0;
    goto label_0x0b7a8c;
    goto label_0x0b7a8c;

label_0x0b7a8c: ;
    if (w1 != 1) goto label_0x0b7b98;
    r21 = DY_SDK_CALL(objc_begin_catch);
    r22 = DY_SDK_CALL(objc_end_catch, r21);
    goto label_0x0b7a70;
    r23 = [(id)r11 countByEnumeratingWithState:&local_0x70 objects:&local_0x170 count:16];
    if (r23) goto label_0x0b7a1c;

label_0x0b7ab8: ;
    if ((0 + 1) < r7) goto label_0x0b79a0;
    r24 = [(id)r6 countByEnumeratingWithState:&local_0xb0 objects:(v29 - 0xe0) count:16];
    if (r24) goto label_0x0b799c;
    r25 = fireTapOnNativeView.subviews;
    r26 = [(id)r25 countByEnumeratingWithState:&local_0x30 objects:&local_0xf0 count:16];
    if (!r26) goto label_0x0b7b44;

label_0x0b7b08: ;
    if ((*v8) == (*r24)) goto label_0x0b7b18;
    r27 = DY_SDK_CALL(objc_enumerationMutation, r25);

label_0x0b7b18: ;
    r28 = [self fireTapOnNativeView:v8[0]];
    if ((r28 & 1)) goto label_0x0b7b6c;
    if ((0 + 1) < r26) goto label_0x0b7b0c;
    r29 = [(id)r25 countByEnumeratingWithState:&local_0x30 objects:&local_0xf0 count:16];
    if (r29) goto label_0x0b7b08;
    goto label_0x0b7b74;
    r30 = objc_msgSend(0, r25, v8[0]);
    goto label_0x0b7b70;

label_0x0b7b70: ;

label_0x0b7b74: ;
    if ((*stack_chk_guard) != v8) goto label_0x0b7b94;
    return 1;

label_0x0b7b94: ;

label_0x0b7b98: ;
    r31 = __Unwind_Resume();

label_0x0b795c: ;
label_0x0b7a20: ;
label_0x0b7a70: ;
label_0x0b7aa0: ;
label_0x0b7ab0: ;
label_0x0b7ab4: ;
label_0x0b7adc: ;
label_0x0b7b0c: ;
label_0x0b7b44: ;
label_0x0b7b50: ;
label_0x0b7b6c: ;
label_0x0b7b78: ;
    return (BOOL)DYVal();
}

// [0x0b7b9c..0x0b7c38]
- (void)handlePushedSelfDetailBack {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8;
    DYVal v0;
    r1 = [self userHomeVC];
    r2 = [(id)r1 navigationController];
    r3 = [(id)r2 viewControllers];
    r4 = [(id)r3 count];
    if (r4 < 2) goto label_0x0b7c10;
    r5 = [(id)r1 navigationController];
    r6 = [(id)r5 popViewControllerAnimated:1];
    goto label_0x0b7c2c;

label_0x0b7c10: ;
    r7 = [(id)v0 presentingViewController];
    if (!r7) goto label_0x0b7c2c;
    r8 = [(id)r1 dismissViewControllerAnimated:1 completion:0];

label_0x0b7c2c: ;
    return;
}

// [0x0b7c38..0x0b7d04]
- (void)profileNavBarDidTapDress {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8;
    r1 = [self userHomeVC];
    r2 = hook_or_fn_0x0bc53c(r1);
    if (!(r2 & 1)) goto label_0x0b7ccc;
    r3 = [self userHomeVC];
    r4 = [(id)r3 navigationController];
    r5 = [(id)r4 viewControllers];
    r6 = [(id)r5 count];
    if (r6 < 2) goto label_0x0b7cd0;
    [self handlePushedSelfDetailBack];
    return;

label_0x0b7cd0: ;
    r7 = [self userHomeVC];
    if (!r7) goto label_0x0b7cf8;
    r8 = [TKKSSettingsViewController presentFromViewController:r7];

label_0x0b7cf8: ;
    return;

label_0x0b7ccc: ;
    return;
}

// [0x0b7d04..0x0b7dbc]
- (void)profileNavBarDidTapAddFriend {
    DYVal r1, r2, r3, r4, r5, r6, r7;
    r1 = [self addFriendItemController];
    r2 = [TKKSRuntime safeObjectFrom:r1 selectors:@[@"addFriendButton"]];
    r3 = [TKKSRuntime safePerform:r1 selectorName:@"addFriendButtonClicked:" withObject:r2];
    if ((r3 & 1)) goto label_0x0b7dac;
    r4 = [self fireTapOnNativeView:r2];
    if ((r4 & 1)) goto label_0x0b7dac;
    r5 = [self findNativeNavContainerInHomeView];
    r6 = [self triggerNativeViewMatchingClassKeyword:@"AddFriend" inRoot:r5];
    if ((r6 & 1)) goto label_0x0b7dac;
    r7 = [self openAWERouterURL:@"aweme://add_friends"];
    return;

label_0x0b7dac: ;
    return;
}

// [0x0b7dbc..0x0b7e68]
- (void)profileNavBarDidTapVisitor {
    DYVal r1, r2, r3, r4, r5, r6, r7;
    r1 = [self visitorItemController];
    r2 = [TKKSRuntime safePerformVoid:r1 selectorName:@"visitorButtonClicked"];
    if ((r2 & 1)) goto label_0x0b7e5c;
    r3 = [TKKSRuntime safeObjectFrom:r1 selectors:@[@"visitorButton"]];
    r4 = [self fireTapOnNativeView:r3];
    if ((r4 & 1)) goto label_0x0b7e58;
    r5 = [self findNativeNavContainerInHomeView];
    r6 = [self triggerNativeViewMatchingClassKeyword:@"VisitorButton" inRoot:r5];
    if ((r6 & 1)) goto label_0x0b7e58;
    r7 = [self openAWERouterURL:@"aweme://profile/visitor"];

label_0x0b7e5c: ;
    return;

label_0x0b7e58: ;
    return;
}

// [0x0b7e68..0x0b7eac]
- (void)profileNavBarDidTapStar {
    DYVal r1, r2, r3;
    r1 = [self userForProfileShortcuts];
    r2 = hook_or_fn_0x23e2a8(r1);
    if (!r2) goto label_0x0b7e9c;
    r3 = hook_or_fn_0x254d84(r2);
    return;

label_0x0b7e9c: ;
    return;
}

// [0x0b7eac..0x0b7fac]
- (void)profileNavBarDidTapSearch {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11;
    DYVal v0;
    r1 = [self searchItemController];
    r2 = [TKKSRuntime safePerformVoid:r1 selectorName:@"searchButtonClicked"];
    if (!r2) goto label_0x0b7f00;
    r3 = [TKKSRuntime log:@"[ProfileNav] Search triggered via controller"];
    goto label_0x0b7fa0;

label_0x0b7f00: ;
    r4 = [(id)v0 safeObjectFrom:r1 selectors:@[@"searchBtn", @"searchItemView", @"searchBar"]];
    r5 = [self fireTapOnNativeView:r4];
    if (!r5) goto label_0x0b7f38;
    r6 = [TKKSRuntime log:@"[ProfileNav] Search triggered via controller view"];
    goto label_0x0b7f9c;

label_0x0b7f38: ;
    r7 = [self findNativeNavContainerInHomeView];
    r8 = [self triggerNativeViewMatchingClassKeyword:@"SearchButton" inRoot:r7];
    if ((r8 & 1)) goto label_0x0b7f74;
    r9 = [self triggerNativeViewMatchingClassKeyword:@"Search" inRoot:r7];
    if (!r9) goto label_0x0b7f88;

label_0x0b7f74: ;
    r10 = [TKKSRuntime log:@"[ProfileNav] Search triggered via navContainer scan"];
    goto label_0x0b7f98;

label_0x0b7f88: ;
    r11 = [self openAWERouterURL:@"aweme://search"];

label_0x0b7fa0: ;
    return;

label_0x0b7f98: ;
label_0x0b7f9c: ;
    return;
}

// [0x0b7fac..0x0b84f8]
- (void)profileNavBarDidTapMenu {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12, r13, r14, r15, r16;
    DYVal r17, r18, r19, r20, r21, r22, r23, r24, r25, r26, r27, r28, r29, r30, r31, r32;
    DYVal r33, r34, r35, r36, r37, r38, r39, r40, r41, r42, r43, r44, r45, r46, r47, r48;
    DYVal r49, r50, r51, r52, r53, r54, r55, r56, r57, r58, r59, r60, r61, r62;
    DYVal local_0x158, local_0x160, local_0x50, local_0x90, local_0xd8;
    DYVal stack_chk_guard, v0, v2, v3, v30, v8;
    double d0 = 0.0, d13 = 0.0, d2 = 0.0, d8 = 0.0;
    r1 = [self sideBarEntranceAbility];
    r2 = DY_SDK_CALL(NSSelectorFromString, @"openLeftSideBar", v30);
    if (!r1) goto label_0x0b8014;
    r3 = DY_SDK_CALL(objc_opt_respondsToSelector, r1, r2);
    if (!(r3 & 1)) goto label_0x0b8014;
    r4 = objc_msgSend(r1, r2, v2);
    r5 = [TKKSRuntime log:@"[ProfileNav] openLeftSideBar via AbilityImpl -> %d"];
    if ((r4 & 1)) goto label_0x0b8180;

label_0x0b8014: ;
    r6 = [self moreFuncItemController];
    r7 = [@[@"p_sidebarEntranceView", @"homeMoreBtn", @"moreFuncItemView"] countByEnumeratingWithState:&local_0x90 objects:&local_0x160 count:16];
    if (!r7) goto label_0x0b80e4;

label_0x0b8058: ;

label_0x0b805c: ;
    if ((*v8) == (*v8)) goto label_0x0b806c;
    r8 = DY_SDK_CALL(objc_enumerationMutation, @[@"p_sidebarEntranceView", @"homeMoreBtn", @"moreFuncItemView"]);

label_0x0b806c: ;
    r9 = [NSArray arrayWithObjects:&local_0x158 count:1];
    r10 = [TKKSRuntime safeObjectFrom:r6 selectors:r9];
    if (!r10) goto label_0x0b80c4;
    r11 = [self fireTapOnNativeView:r10];
    if (r11) goto label_0x0b8148;
    if ((0 + 1) < r7) goto label_0x0b805c;
    r12 = [@[@"p_sidebarEntranceView", @"homeMoreBtn", @"moreFuncItemView"] countByEnumeratingWithState:&local_0x90 objects:&local_0x160 count:16];
    if (r12) goto label_0x0b8058;

label_0x0b80e4: ;
    r13 = [self findNativeNavContainerInHomeView];
    r14 = [self triggerNativeViewMatchingClassKeyword:@"SideBar" inRoot:r13];
    if ((r14 & 1)) goto label_0x0b8134;
    r15 = [self triggerNativeViewMatchingClassKeyword:@"HomeMoreButton" inRoot:r13];
    if ((r15 & 1)) goto label_0x0b8134;
    r16 = [self triggerNativeViewMatchingClassKeyword:@"MoreButton" inRoot:r13];
    if (!r16) goto label_0x0b8198;
    r17 = [TKKSRuntime log:@"[ProfileNav] Menu triggered via navContainer scan"];
    goto label_0x0b8174;
    r18 = [(id)r13 class];
    r19 = DY_SDK_CALL(NSStringFromClass, r18, @"[ProfileNav] Menu triggered via navContainer scan", r13);
    r20 = [TKKSRuntime log:@"[ProfileNav] Menu triggered via %@ (%@)"];

label_0x0b8174: ;
    if ((*stack_chk_guard) != v8) goto label_0x0b84f4;
    return;

label_0x0b8198: ;
    r21 = [NSMutableArray array];
    if (!r13) goto label_0x0b81cc;
    r22 = [NSMutableArray arrayWithObject:r13];
    goto label_0x0b81d8;

label_0x0b81cc: ;
    r23 = [(id)v0 array];

label_0x0b81d8: ;
    r24 = [(id)v0 count];
    if (!r24) goto label_0x0b8398;
    r25 = [(id)v0 firstObject];
    r26 = [(id)v0 removeObjectAtIndex:0];
    r27 = [UIControl class];
    r28 = DY_SDK_CALL(objc_opt_isKindOfClass, r25, r27, 0);
    if (!(r28 & 1)) goto label_0x0b8244;
    r29 = [(id)r25 allTargets];
    r30 = [(id)r29 count];
    goto label_0x0b8248;

label_0x0b8244: ;
    r31 = [(id)r25 gestureRecognizers];
    r32 = [(id)r31 countByEnumeratingWithState:&local_0x50 objects:&local_0xd8 count:16];
    if (!r32) goto label_0x0b82b0;

label_0x0b8274: ;
    if ((*v8) == (*v8)) goto label_0x0b8284;
    r33 = DY_SDK_CALL(objc_enumerationMutation, r31);
    r34 = [UITapGestureRecognizer class];
    r35 = DY_SDK_CALL(objc_opt_isKindOfClass, (*v8)[0], r34);
    if ((r35 & 1)) goto label_0x0b82c4;
    if ((0 + 1) < r32) goto label_0x0b8278;
    r36 = [(id)r31 countByEnumeratingWithState:&local_0x50 objects:&local_0xd8 count:16];
    if (r36) goto label_0x0b8274;
    if (!0) goto label_0x0b8370;
    goto label_0x0b82cc;

label_0x0b82cc: ;
    r37 = [(id)r25 bounds];
    if (d2 <= d13) goto label_0x0b8374;
    r38 = [(id)r25 bounds];
    r39 = [(id)r25 convertRect:r13 toView:v3];
    r40 = [(id)r25 class];
    r41 = DY_SDK_CALL(NSStringFromClass, r40, r13);
    r42 = [NSString stringWithFormat:@"%@(x=%.0f,ctrl=%d,gr=%d)"];
    r43 = [(id)r21 addObject:r42];
    r44 = DY_SDK_CALL(CGRectGetMaxX, r41, r42);
    if (d0 <= d8) goto label_0x0b8374;
    r45 = DY_SDK_CALL(CGRectGetMaxX, r44, r42);
    goto label_0x0b8374;

label_0x0b8370: ;

label_0x0b8374: ;
    r46 = [(id)r25 subviews];
    r47 = [(id)v0 addObjectsFromArray:r46];
    goto label_0x0b81f0;

label_0x0b8398: ;
    if (!r25) goto label_0x0b83f4;
    r48 = [TKKSRuntime fireTapOnNativeView:r25];
    if (!r48) goto label_0x0b83f4;
    r49 = [(id)r25 class];
    r50 = DY_SDK_CALL(NSStringFromClass, r49, r25);
    r51 = [(id)r21 componentsJoinedByString:@","];
    r52 = [TKKSRuntime log:@"[ProfileNav] Menu triggered via rightmost %@ | all=[%@]"];
    goto label_0x0b8454;

label_0x0b83f4: ;
    r53 = [(id)r50 profileSideBarComponent];
    r54 = [TKKSRuntime safePerform:r53 selectorName:@"openSidebarBySchema:" withObject:@""];
    if (!r54) goto label_0x0b845c;
    r55 = [(id)r21 componentsJoinedByString:@","];
    r56 = [TKKSRuntime log:@"[ProfileNav] Menu triggered via openSidebarBySchema | all=[%@]"];

label_0x0b8454: ;
    goto label_0x0b84e0;

label_0x0b845c: ;
    if (!r6) goto label_0x0b8478;
    r57 = [(id)r6 class];
    r58 = DY_SDK_CALL(NSStringFromClass, r57);
    goto label_0x0b8480;

label_0x0b8478: ;

label_0x0b8480: ;
    if (!r1) goto label_0x0b84a0;
    r59 = [(id)r1 class];
    r60 = DY_SDK_CALL(NSStringFromClass, r59);
    goto label_0x0b84a8;

label_0x0b84a0: ;
    r61 = [(id)r21 componentsJoinedByString:@","];
    r62 = [TKKSRuntime log:@"[ProfileNav] Menu fallback failed | ctrl=%@ ability=%@ navDump=[%@]"];
    if (!r1) goto label_0x0b84dc;

label_0x0b84dc: ;
    if (!r6) goto label_0x0b84e4;
    goto label_0x0b8178;

label_0x0b84f4: ;

label_0x0b80c4: ;
label_0x0b8134: ;
label_0x0b8148: ;
label_0x0b8178: ;
label_0x0b8180: ;
label_0x0b81f0: ;
label_0x0b8248: ;
label_0x0b8278: ;
label_0x0b8284: ;
label_0x0b82b0: ;
label_0x0b82c4: ;
label_0x0b84a8: ;
label_0x0b84e0: ;
label_0x0b84e4: ;
    return;
}

// [0x0b84f8..0x0b87cc]
- (id)findTappableEditViewContainingText:(id)findTappableEditViewContainingText inView:(id)inView {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12, r13, r14, r15, r16;
    DYVal r17, r18, r19, r20, r21, r22, r23, r24, r25, r26, r27, r28, r29, r30, r31;
    DYVal local_0x20, local_0x60, local_0xa0;
    DYVal stack_chk_guard, v0, v29, v30, v8;
    if (!inView) goto label_0x0b859c;
    r1 = findTappableEditViewContainingText.length;
    if (!r1) goto label_0x0b859c;
    r2 = [inView class];
    r3 = DY_SDK_CALL(NSStringFromClass, r2, v30, findTappableEditViewContainingText, inView);
    r4 = [((r3 == 0) ? @"" : r3) hasPrefix:@"TKKS"];
    if ((r4 & 1)) goto label_0x0b8784;
    r5 = [UIButton class];
    r6 = DY_SDK_CALL(objc_opt_isKindOfClass, inView, r5, @"TKKS", inView);
    if (!(r6 & 1)) goto label_0x0b85a8;
    r7 = [inView currentTitle];
    r8 = [(id)r7 length];
    if (!r8) goto label_0x0b85a4;
    r9 = [(id)r7 containsString:findTappableEditViewContainingText];
    if (!r9) goto label_0x0b85a4;
    goto label_0x0b8794;

label_0x0b859c: ;
    goto label_0x0b8798;
    r10 = [UILabel class];
    r11 = DY_SDK_CALL(objc_opt_isKindOfClass, inView, r10);
    if (!(r11 & 1)) goto label_0x0b8718;
    r12 = [inView text];
    r13 = [(id)r12 length];
    if (!r13) goto label_0x0b8714;
    r14 = [(id)r12 containsString:findTappableEditViewContainingText];
    if (!r14) goto label_0x0b8714;

label_0x0b85f0: ;
    if (0 hi 3) goto label_0x0b870c;
    if (!inView) goto label_0x0b870c;
    r15 = [inView class];
    r16 = DY_SDK_CALL(NSStringFromClass, r15);
    r17 = [((r16 == 0) ? @"" : r16) hasPrefix:@"TKKS"];
    if ((r17 & 1)) goto label_0x0b87b4;
    r18 = [UIControl class];
    r19 = DY_SDK_CALL(objc_opt_isKindOfClass, inView, r18, @"TKKS");
    if ((r19 & 1)) goto label_0x0b87bc;
    r20 = [inView gestureRecognizers];
    r21 = [(id)r20 countByEnumeratingWithState:&local_0x60 objects:(v29 - 0xe0) count:16];
    if (!r21) goto label_0x0b86b0;

label_0x0b8670: ;
    if ((*v8) == (*v8)) goto label_0x0b8680;
    r22 = DY_SDK_CALL(objc_enumerationMutation, r20);

label_0x0b8680: ;
    r23 = [UITapGestureRecognizer class];
    r24 = DY_SDK_CALL(objc_opt_isKindOfClass, v8[0], r23);
    if ((r24 & 1)) goto label_0x0b86e8;
    if ((0 + 1) < r21) goto label_0x0b8674;
    r25 = [(id)r20 countByEnumeratingWithState:&local_0x60 objects:(v29 - 0xe0) count:16];
    if (r25) goto label_0x0b8670;
    r26 = [(0 + 1) superview];
    goto label_0x0b85f0;

label_0x0b86e8: ;
    goto label_0x0b8790;
    r27 = inView.subviews;
    r28 = [(id)r27 countByEnumeratingWithState:&local_0x20 objects:&local_0xa0 count:16];
    if (!r28) goto label_0x0b8780;

label_0x0b8740: ;
    if ((*v8) == (*v8)) goto label_0x0b8750;
    r29 = DY_SDK_CALL(objc_enumerationMutation, r27);

label_0x0b8750: ;
    r30 = [self findTappableEditViewContainingText:findTappableEditViewContainingText inView:v8[0]];
    if (r30) goto label_0x0b878c;
    if ((0 + 1) < r28) goto label_0x0b8744;
    r31 = [(id)r27 countByEnumeratingWithState:&local_0x20 objects:&local_0xa0 count:16];
    if (r31) goto label_0x0b8740;

label_0x0b8784: ;
    goto label_0x0b8794;

label_0x0b8790: ;
    if ((*stack_chk_guard) != v8) goto label_0x0b87c8;
    return v0;

label_0x0b87b4: ;
    goto label_0x0b86fc;
    goto label_0x0b86fc;

label_0x0b87c8: ;

label_0x0b85a4: ;
label_0x0b85a8: ;
label_0x0b8674: ;
label_0x0b86b0: ;
label_0x0b86fc: ;
label_0x0b870c: ;
label_0x0b8714: ;
label_0x0b8718: ;
label_0x0b8744: ;
label_0x0b8780: ;
label_0x0b878c: ;
label_0x0b8794: ;
label_0x0b8798: ;
label_0x0b87bc: ;
    return (id)DYVal();
}

// [0x0b87cc..0x0b8aa4]
- (void)profileHeaderDidTapEditProfile {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12, r13, r14, r15, r16;
    DYVal r17, r18, r19, r20, r21, r22, r23, r24, r25, r26, r27, r28, r29, r30, r31, r32;
    DYVal r33, r34;
    DYVal local_0x10, local_0x50, local_0x90;
    DYVal stack_chk_guard, v29, v8;
    r1 = [self headerContainerVC];
    r2 = [TKKSRuntime safeObjectFrom:r1 selectors:@[@"myProfileVC"]];
    r3 = [NSMutableArray array];
    r4 = [self headerContainerVC];
    r5 = [(id)r4 isViewLoaded];
    if (!r5) goto label_0x0b88a0;
    r6 = [self headerContainerVC];
    r7 = [(id)r6 view];
    if (!r7) goto label_0x0b88a4;
    r8 = [self headerContainerVC];
    r9 = [(id)r8 view];
    r10 = [(id)r3 addObject:r9];
    r11 = [(id)r2 isViewLoaded];
    if (!r11) goto label_0x0b88dc;
    r12 = [(id)r2 view];
    if (!r12) goto label_0x0b88dc;
    r13 = [(id)r2 view];
    r14 = [(id)r3 addObject:r13];

label_0x0b88dc: ;
    r15 = [self userHomeVC];
    r16 = [(id)r15 isViewLoaded];
    if (!r16) goto label_0x0b8950;
    r17 = [self userHomeVC];
    r18 = [(id)r17 view];
    if (!r18) goto label_0x0b8954;
    r19 = [self userHomeVC];
    r20 = [(id)r19 view];
    r21 = [(id)r3 addObject:r20];
    r22 = [(id)r3 countByEnumeratingWithState:&local_0x50 objects:(v29 - 0xe0) count:16];
    if (!r22) goto label_0x0b8a20;

label_0x0b897c: ;
    if ((*v8) == (*v8)) goto label_0x0b898c;
    r23 = DY_SDK_CALL(objc_enumerationMutation, r3);

label_0x0b898c: ;
    r24 = [@[@"编辑资料", @"编辑主页", @"编辑"] countByEnumeratingWithState:&local_0x10 objects:&local_0x90 count:16];
    if (!r24) goto label_0x0b89fc;

label_0x0b89a8: ;
    if ((*v8) == (*v8)) goto label_0x0b89b8;
    r25 = DY_SDK_CALL(objc_enumerationMutation, @[@"编辑资料", @"编辑主页", @"编辑"]);
    r26 = [self findTappableEditViewContainingText:(*v8)[0] inView:v8[0]];
    if (!r26) goto label_0x0b89e4;
    r27 = [self fireTapOnNativeView:r26];
    if ((r27 & 1)) goto label_0x0b8a78;
    if ((0 + 1) < r24) goto label_0x0b89ac;
    r28 = [@[@"编辑资料", @"编辑主页", @"编辑"] countByEnumeratingWithState:&local_0x10 objects:&local_0x90 count:16];
    if (r28) goto label_0x0b89a8;
    if ((0 + 1) < r22) goto label_0x0b8980;
    r29 = [(id)r3 countByEnumeratingWithState:&local_0x50 objects:(v29 - 0xe0) count:16];
    if (r29) goto label_0x0b897c;
    r30 = [self openAWERouterURL:@"aweme://profile_edit"];
    if ((r30 & 1)) goto label_0x0b8a84;
    r31 = [self openAWERouterURL:@"snssdk1128://profile_edit"];
    if ((r31 & 1)) goto label_0x0b8a84;
    r32 = [self openAWERouterURL:@"aweme://user/profile/edit"];
    if ((r32 & 1)) goto label_0x0b8a84;
    r33 = [self openAWERouterURL:@"aweme://profile/edit"];
    if ((r33 & 1)) goto label_0x0b8a84;
    r34 = [TKKSRuntime log:@"[ProfileEdit] No native edit button or router available"];
    goto label_0x0b8a84;
    if ((*stack_chk_guard) != (*v8)) goto label_0x0b8aa0;
    return;

label_0x0b8aa0: ;

label_0x0b88a0: ;
label_0x0b88a4: ;
label_0x0b8950: ;
label_0x0b8954: ;
label_0x0b8980: ;
label_0x0b89ac: ;
label_0x0b89b8: ;
label_0x0b89e4: ;
label_0x0b89fc: ;
label_0x0b8a20: ;
label_0x0b8a78: ;
label_0x0b8a84: ;
    return;
}

// [0x0b8aa4..0x0b8aa8]
- (void)profileHeaderDidTapAvatar {
    [self profileHeaderDidTapEditProfile];
    return;
}

// [0x0b8aa8..0x0b8e58]
- (void)profileHeaderDidTapAvatarPlus {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12, r13, r14, r15, r16;
    DYVal r17, r18, r19, r20, r21, r22, r23, r24, r25, r26, r27, r28, r29, r30, r31, r32;
    DYVal r33, r34, r35, r36, r37, r38, r39, r40, r41;
    DYVal local_0x30, local_0x70;
    DYVal cond, stack_chk_guard, v0, v8;
    r1 = [self nativeStoryPublishController];
    if (!r1) goto label_0x0b8b00;
    r2 = [TKKSRuntime safePerformVoid:r1 selectorName:@"handleCustomTapAction"];
    if (!r2) goto label_0x0b8b00;
    r3 = [TKKSRuntime log:@"[ProfileAvatarPlus] Triggered captured AWEProfileAvatarStoryPublishController"];
    goto label_0x0b8e40;

label_0x0b8b00: ;
    r4 = [self headerContainerVC];
    r5 = [(id)r4 isViewLoaded];
    if (!(r5 & 1)) goto label_0x0b8b2c;
    r6 = [self headerContainerVC];
    goto label_0x0b8b3c;

label_0x0b8b2c: ;
    r7 = [self userHomeVC];

label_0x0b8b3c: ;
    r8 = [(id)v0 view];
    r9 = [self findSubviewOfClassNameContaining:@"AWEProfileAvatarCollectionViewCell" inView:r8 depth:10];
    if (!r9) goto label_0x0b8cd8;
    r10 = [TKKSRuntime safeObjectFrom:r9 selectors:@[@"delegate"]];
    r11 = [TKKSRuntime safeObjectFrom:r10 selectors:@[@"subControllerManager"]];
    r12 = [TKKSRuntime safeObjectFrom:r11 selectors:@[@"subControllers"]];
    r13 = [NSDictionary class];
    r14 = DY_SDK_CALL(objc_opt_isKindOfClass, r12, r13, r11, @[@"subControllers"]);
    if (!(r14 & 1)) goto label_0x0b8c0c;
    r15 = [(id)r12 allValues];
    goto label_0x0b8c20;
    r16 = [NSArray class];
    r17 = DY_SDK_CALL(objc_opt_isKindOfClass, r12, r16, r11, @[@"subControllers"]);
    r18 = [((cond != 0) ? r12 : 0) countByEnumeratingWithState:&local_0x30 objects:&local_0x70 count:16];
    if (!r18) goto label_0x0b8cb8;

label_0x0b8c4c: ;
    if ((*v8) == @selector(iconOnlyMode)) goto label_0x0b8c5c;
    r19 = DY_SDK_CALL(objc_enumerationMutation, ((cond != 0) ? r12 : 0));

label_0x0b8c5c: ;
    r20 = [v8[0] class];
    r21 = DY_SDK_CALL(NSStringFromClass, r20);
    r22 = [(id)r21 containsString:@"AvatarStoryPublishController"];
    if (!r22) goto label_0x0b8ca0;
    r23 = [self setNativeStoryPublishController:v8[0]];
    r24 = [TKKSRuntime safePerformVoid:v8[0] selectorName:@"handleCustomTapAction"];
    if (r24) goto label_0x0b8d98;
    if ((0 + 1) < r18) goto label_0x0b8c50;
    r25 = [((cond != 0) ? r12 : 0) countByEnumeratingWithState:&local_0x30 objects:&local_0x70 count:16];
    if (r25) goto label_0x0b8c4c;
    r26 = DY_SDK_CALL(NSSelectorFromString, @"defaultCenter", &local_0x30, &local_0x70);
    if (!DY_SDK_CALL(NSClassFromString, @"HTSServiceCenter")) goto label_0x0b8e28;
    r27 = DY_SDK_CALL(objc_opt_respondsToSelector, DY_SDK_CALL(NSClassFromString, @"HTSServiceCenter"), r26, &local_0x30, &local_0x70);
    if (!(r27 & 1)) goto label_0x0b8e28;
    r28 = objc_msgSend(DY_SDK_CALL(NSClassFromString, @"HTSServiceCenter"), r26, &local_0x30);
    r29 = DY_SDK_CALL(objc_getProtocol, "AWEStory25CameraService", r26, &local_0x30, &local_0x70);
    r30 = DY_SDK_CALL(NSSelectorFromString, @"getProtocolService:", r26, &local_0x30, &local_0x70);
    if (!r29) goto label_0x0b8d54;
    r31 = DY_SDK_CALL(objc_opt_respondsToSelector, r28, r30, &local_0x30, &local_0x70);
    if (!(r31 & 1)) goto label_0x0b8d54;
    r32 = objc_msgSend(r28, r30, r29);
    if (r32) goto label_0x0b8dcc;

label_0x0b8d54: ;
    r33 = DY_SDK_CALL(NSSelectorFromString, @"getService:");
    if (!DY_SDK_CALL(NSClassFromString, @"_TtC17AWEStorySwiftImpl20Story25CameraService")) goto label_0x0b8dcc;
    r34 = DY_SDK_CALL(objc_opt_respondsToSelector, r28, r33);
    if (!(r34 & 1)) goto label_0x0b8dc8;
    r35 = objc_msgSend(r28, r33, DY_SDK_CALL(NSClassFromString, @"_TtC17AWEStorySwiftImpl20Story25CameraService"));
    goto label_0x0b8dcc;
    r36 = [TKKSRuntime log:@"[ProfileAvatarPlus] Triggered scanned AvatarStoryPublishController"];
    goto label_0x0b8e38;

label_0x0b8dc8: ;

label_0x0b8dcc: ;
    r37 = DY_SDK_CALL(NSSelectorFromString, @"enterStory25SocialCameraWithShootWay:enterFrom:");
    if (!0) goto label_0x0b8e1c;
    r38 = DY_SDK_CALL(objc_opt_respondsToSelector, 0, r37);
    if (!(r38 & 1)) goto label_0x0b8e1c;
    r39 = objc_msgSend(0, r37, @"personal_homepage_profile_photo");
    r40 = [TKKSRuntime log:@"[ProfileAvatarPlus] Triggered AWEStory25CameraService directly"];
    goto label_0x0b8e38;

label_0x0b8e28: ;
    r41 = [TKKSRuntime log:@"[ProfileAvatarPlus] No native story publish entry available"];
    if ((*stack_chk_guard) != v8) goto label_0x0b8e54;
    return;

label_0x0b8e54: ;

label_0x0b8c0c: ;
label_0x0b8c20: ;
label_0x0b8c50: ;
label_0x0b8ca0: ;
label_0x0b8cb8: ;
label_0x0b8cd8: ;
label_0x0b8d98: ;
label_0x0b8e1c: ;
label_0x0b8e38: ;
label_0x0b8e40: ;
    return;
}

// [0x0b8e58..0x0b930c]
- (BOOL)invokeQuickSwitchOnTarget:(id)invokeQuickSwitchOnTarget label:(id)label {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12, r13, r14, r15, r16;
    DYVal r17, r18, r19, r20, r21, r22, r23, r24, r25, r26, r27, r28, r29, r30, r31, r32;
    DYVal local_0x40, local_0x88, local_0x90;
    DYVal stack_chk_guard, v29, v8, w8;
    r1 = [NSNull null];
    r2 = [NSArray arrayWithObjects:(v29 - 0xa8) count:1];
    r3 = [NSDictionary dictionaryWithObjects:(v29 - 0x90) forKeys:(v29 - 0xa0) count:2];
    r4 = [NSNull null];
    r5 = [NSArray arrayWithObjects:(v29 - 0xd0) count:1];
    r6 = [NSDictionary dictionaryWithObjects:(v29 - 0xb8) forKeys:(v29 - 0xc8) count:2];
    r7 = [NSNull null];
    r8 = [NSArray arrayWithObjects:(v29 - 0x100) count:2];
    r9 = [NSDictionary dictionaryWithObjects:(v29 - 0xe0) forKeys:(v29 - 0xf0) count:2];
    r10 = [NSArray arrayWithObjects:(v29 - 0x80) count:4];
    r11 = [(id)r10 countByEnumeratingWithState:&local_0x40 objects:&local_0x90 count:16];
    if (!r11) goto label_0x0b92d0;

label_0x0b9054: ;
    if ((*v8) == g_data_0x802a58) goto label_0x0b9068;
    r12 = DY_SDK_CALL(objc_enumerationMutation, r10);

label_0x0b9068: ;
    r13 = [v8[0] objectForKeyedSubscript:@"sel"];
    r14 = DY_SDK_CALL(NSSelectorFromString, r13, @"sel");
    r15 = DY_SDK_CALL(objc_opt_respondsToSelector, invokeQuickSwitchOnTarget, r14, @"sel");
    if (!(r15 & 1)) goto label_0x0b9248;
    r16 = [v8[0] objectForKeyedSubscript:@"args"];
    r17 = DY_SDK_CALL(NSSelectorFromString, r13, r14, @"args");
    if (!invokeQuickSwitchOnTarget) goto label_0x0b9234;
    if (!r17) goto label_0x0b9234;
    r18 = DY_SDK_CALL(objc_opt_respondsToSelector, invokeQuickSwitchOnTarget, r17, @"args");
    if (!(r18 & 1)) goto label_0x0b9234;
    r19 = [invokeQuickSwitchOnTarget methodSignatureForSelector:r17];
    if (!r19) goto label_0x0b9234;
    r20 = [NSInvocation invocationWithMethodSignature:r19];
    r21 = [(id)r20 setTarget:invokeQuickSwitchOnTarget];
    r22 = [(id)r20 setSelector:r17];
    r23 = [(id)r19 numberOfArguments];

label_0x0b911c: ;
    if (2 >= r23) goto label_0x0b9258;
    r24 = [(id)r19 getArgumentTypeAtIndex:2];
    if (!r24) goto label_0x0b925c;
    if (((*r24) - 0x23) hi 48) goto label_0x0b9178;
    if (((*r24) - 0x23) != 48) goto label_0x0b919c;
    if (((*r24) - 0x23) != 48) goto label_0x0b91ac;
    if (((*r24) - 0x23) != 48) goto label_0x0b91a4;

label_0x0b9178: ;
    if ((w8 - 0x63) hi 16) goto label_0x0b925c;
    return ((0xb919c + (0x5c2191[(w8 - 0x63)] << 2)))();

label_0x0b919c: ;
    goto label_0x0b9228;

label_0x0b91a4: ;
    goto label_0x0b9228;

label_0x0b91ac: ;
    r25 = [(id)r16 count];
    if (0 >= r25) goto label_0x0b9214;
    r26 = [(id)r16 objectAtIndexedSubscript:0];
    r27 = [NSNull null];

label_0x0b9214: ;
    r28 = [(id)r20 setArgument:&local_0x88 atIndex:2];
    goto label_0x0b922c;
    r29 = [(id)r20 setArgument:&local_0x88 atIndex:2];

label_0x0b922c: ;
    goto label_0x0b911c;
    if ((0 + 1) < r19) goto label_0x0b905c;
    goto label_0x0b9294;
    r30 = [(id)r20 invoke];
    if ((2 + 1) >= r23) goto label_0x0b92ac;
    goto label_0x0b9248;
    r31 = [(id)r10 countByEnumeratingWithState:&local_0x40 objects:&local_0x90 count:16];
    if (r31) goto label_0x0b9054;
    goto label_0x0b92d8;
    r32 = [TKKSRuntime log:@"[AccountSwitch] 通过 %@ -> %@ 拉起账号切换"];
    goto label_0x0b92dc;

label_0x0b92d0: ;

label_0x0b92d8: ;

label_0x0b92dc: ;
    if ((*stack_chk_guard) != v8) goto label_0x0b9308;
    return 0;

label_0x0b9308: ;

label_0x0b905c: ;
label_0x0b9228: ;
label_0x0b9234: ;
label_0x0b9248: ;
label_0x0b9258: ;
label_0x0b925c: ;
label_0x0b9294: ;
label_0x0b92ac: ;
    return (BOOL)DYVal();
}

// [0x0b930c..0x0b959c]
- (BOOL)invokeNativeQuickSwitchService {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12, r13, r14, r15, r16;
    DYVal r17, r18, r19, r20, r21, r22, r23;
    DYVal local_0x160, local_0x20, local_0x60, local_0xa0, local_0xe0;
    DYVal stack_chk_guard, v0, v2, v29, v30, v8;
    if (!DY_SDK_CALL(NSClassFromString, @"HTSServiceCenter")) goto label_0x0b9568;
    r1 = DY_SDK_CALL(NSSelectorFromString, @"defaultCenter", v30);
    r2 = DY_SDK_CALL(objc_opt_respondsToSelector, DY_SDK_CALL(NSClassFromString, @"HTSServiceCenter"), r1);
    if (!(r2 & 1)) goto label_0x0b9568;
    r3 = objc_msgSend(DY_SDK_CALL(NSClassFromString, @"HTSServiceCenter"), r1, v2);
    if (!r3) goto label_0x0b9568;
    r4 = [@[@"AWEAccountService", @"AWEUserService", @"AWEUserAccountService", @"AWEKmpCJAccountService", @"AWEProfileQuickSwitchAccountProtocol"] countByEnumeratingWithState:&local_0xa0 objects:(v29 - 0xe0) count:16];
    if (!r4) goto label_0x0b94b8;

label_0x0b9384: ;
    if ((*v8) == (*(*stack_chk_guard))) goto label_0x0b93a0;
    r5 = DY_SDK_CALL(objc_enumerationMutation, @[@"AWEAccountService", @"AWEUserService", @"AWEUserAccountService", @"AWEKmpCJAccountService", @"AWEProfileQuickSwitchAccountProtocol"]);

label_0x0b93a0: ;
    r6 = [v8[0] UTF8String];
    r7 = DY_SDK_CALL(objc_getProtocol, r6);
    if (!r7) goto label_0x0b9498;
    r8 = [@[@"getProtocolService:", @"serviceWithProtocol:", @"getServiceWithProtocol:", @"protocolService:"] countByEnumeratingWithState:&local_0x60 objects:&local_0x160 count:16];
    if (!r8) goto label_0x0b948c;

label_0x0b93e0: ;
    if ((*v8) == (*v8)) goto label_0x0b93f0;
    r9 = DY_SDK_CALL(objc_enumerationMutation, @[@"getProtocolService:", @"serviceWithProtocol:", @"getServiceWithProtocol:", @"protocolService:"]);

label_0x0b93f0: ;
    r10 = DY_SDK_CALL(NSSelectorFromString, v8[0]);
    r11 = DY_SDK_CALL(objc_opt_respondsToSelector, r3, r10);
    if (!(r11 & 1)) goto label_0x0b9420;
    r12 = objc_msgSend(r3, r10, r7);
    if (r12) goto label_0x0b9440;
    if ((0 + 1) < r8) goto label_0x0b93e4;
    r13 = [@[@"getProtocolService:", @"serviceWithProtocol:", @"getServiceWithProtocol:", @"protocolService:"] countByEnumeratingWithState:&local_0x60 objects:&local_0x160 count:16];
    if (r13) goto label_0x0b93e0;
    goto label_0x0b9480;

label_0x0b9440: ;
    r14 = [NSString stringWithFormat:@"协议 %@"];
    r15 = [self invokeQuickSwitchOnTarget:v0 label:r14];
    if ((r15 & 1)) goto label_0x0b9584;

label_0x0b9480: ;
    goto label_0x0b9490;

label_0x0b948c: ;
    if ((0 + 1) < r4) goto label_0x0b938c;
    r16 = [@[@"AWEAccountService", @"AWEUserService", @"AWEUserAccountService", @"AWEKmpCJAccountService", @"AWEProfileQuickSwitchAccountProtocol"] countByEnumeratingWithState:&local_0xa0 objects:(v29 - 0xe0) count:16];
    if (r16) goto label_0x0b9384;
    r17 = [@[@"AWEAccountServiceImpl", @"AWEKmpCJAccountServiceImpl", @"AWEUserServiceImpl"] countByEnumeratingWithState:&local_0x20 objects:&local_0xe0 count:16];
    if (!r17) goto label_0x0b9560;

label_0x0b94e4: ;
    if ((*v8) == (*v8)) goto label_0x0b94f4;
    r18 = DY_SDK_CALL(objc_enumerationMutation, @[@"AWEAccountServiceImpl", @"AWEKmpCJAccountServiceImpl", @"AWEUserServiceImpl"]);

label_0x0b94f4: ;
    if (!DY_SDK_CALL(NSClassFromString, v8[0])) goto label_0x0b9548;
    r19 = DY_SDK_CALL(NSSelectorFromString, @"getService:");
    r20 = DY_SDK_CALL(objc_opt_respondsToSelector, r3, r19);
    if (!(r20 & 1)) goto label_0x0b9548;
    r21 = objc_msgSend(r3, r19, DY_SDK_CALL(NSClassFromString, v8[0]));
    if (!r21) goto label_0x0b9544;
    r22 = [self invokeQuickSwitchOnTarget:r21 label:v8[0]];
    if ((r22 & 1)) goto label_0x0b9588;
    if ((0 + 1) < r17) goto label_0x0b94e8;
    r23 = [@[@"AWEAccountServiceImpl", @"AWEKmpCJAccountServiceImpl", @"AWEUserServiceImpl"] countByEnumeratingWithState:&local_0x20 objects:&local_0xe0 count:16];
    if (r23) goto label_0x0b94e4;

label_0x0b9560: ;
    goto label_0x0b9590;

label_0x0b9568: ;
    if ((*stack_chk_guard) != v8) goto label_0x0b9598;
    return 0;
    goto label_0x0b956c;

label_0x0b9598: ;

label_0x0b938c: ;
label_0x0b93e4: ;
label_0x0b9420: ;
label_0x0b9490: ;
label_0x0b9498: ;
label_0x0b94b8: ;
label_0x0b94e8: ;
label_0x0b9544: ;
label_0x0b9548: ;
label_0x0b956c: ;
label_0x0b9584: ;
label_0x0b9588: ;
label_0x0b9590: ;
    return (BOOL)DYVal();
}

// [0x0b959c..0x0b9700]
- (void)profileHeaderDidTapAccountSwitch {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12, r13;
    DYVal local_0x10, local_0x58;
    DYVal stack_chk_guard, v0, v2, v8;
    r1 = [TKKSConfig shared];
    r2 = [(id)r1 profileGlassEnabled];
    if (!r2) goto label_0x0b96dc;
    r3 = [self findNativeNavContainerInHomeView];
    if (r3) goto label_0x0b9644;
    r4 = [self userHomeVC];
    r5 = [(id)r4 isViewLoaded];
    if (!(r5 & 1)) goto label_0x0b9638;
    r6 = [self userHomeVC];
    r7 = [(id)r6 view];
    goto label_0x0b9640;
    r8 = [@[@"QuickSwitchAccount", @"AccountQuickSwitch", @"SwitchAccount", @"AccountSwitch", @"AccountEntry", @"MultiAccount"] countByEnumeratingWithState:&local_0x10 objects:&local_0x58 count:16];
    if (!r8) goto label_0x0b96a8;

label_0x0b9668: ;
    if ((*v8) == @selector(iconOnlyMode)) goto label_0x0b9678;
    r9 = DY_SDK_CALL(objc_enumerationMutation, @[@"QuickSwitchAccount", @"AccountQuickSwitch", @"SwitchAccount", @"AccountSwitch", @"AccountEntry", @"MultiAccount"]);

label_0x0b9678: ;
    r10 = [self triggerNativeViewMatchingClassKeyword:v8[0] inRoot:0];
    if (r10) goto label_0x0b96c4;
    if ((0 + 1) < r8) goto label_0x0b966c;
    r11 = [@[@"QuickSwitchAccount", @"AccountQuickSwitch", @"SwitchAccount", @"AccountSwitch", @"AccountEntry", @"MultiAccount"] countByEnumeratingWithState:&local_0x10 objects:&local_0x58 count:16];
    if (r11) goto label_0x0b9668;

label_0x0b96a8: ;
    r12 = [self invokeNativeQuickSwitchService];
    if ((r12 & 1)) goto label_0x0b96d8;
    goto label_0x0b96d4;

label_0x0b96d4: ;
    r13 = [(id)v0 log:v2];
    if ((*stack_chk_guard) != v8) goto label_0x0b96fc;
    return;

label_0x0b96fc: ;

label_0x0b9638: ;
label_0x0b9640: ;
label_0x0b9644: ;
label_0x0b966c: ;
label_0x0b96c4: ;
label_0x0b96d8: ;
label_0x0b96dc: ;
    return;
}

// [0x0b9700..0x0b97fc]
- (void)profileHeaderDidTapMentionURL:(id)profileHeaderDidTapMentionURL releasedAt:(double)releasedAt {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10;
    r1 = [TKKSConfig shared];
    r2 = [(id)r1 profileGlassEnabled];
    if (!r2) goto label_0x0b97e0;
    r3 = [profileHeaderDidTapMentionURL absoluteString];
    r4 = [(id)r3 length];
    if (!r4) goto label_0x0b97e4;
    r5 = [NSProcessInfo processInfo];
    r6 = [(id)r5 systemUptime];
    r7 = [profileHeaderDidTapMentionURL absoluteString];
    r8 = [self openAWERouterURL:r7];
    r9 = [profileHeaderDidTapMentionURL absoluteString];
    r10 = [TKKSRuntime log:@"[ProfileBio] Own profile mention opened=%d delay=%.0fms url=%@"];

label_0x0b97e4: ;
    return;

label_0x0b97e0: ;
    return;
}

// [0x0b97fc..0x0b9960]
- (void)captureSocialStatisticComponentsFromSectionController:(id)captureSocialStatisticComponentsFromSectionController {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12, r13, r14, r15, r16;
    DYVal r17, r18, r19;
    DYVal local_0x10, local_0x50;
    DYVal stack_chk_guard, v8;
    if (!captureSocialStatisticComponentsFromSectionController) goto label_0x0b994c;
    r1 = [TKKSRuntime safeObjectFrom:captureSocialStatisticComponentsFromSectionController selectors:@[@"components"]];
    r2 = [NSDictionary class];
    r3 = DY_SDK_CALL(objc_opt_isKindOfClass, r1, r2, captureSocialStatisticComponentsFromSectionController, @[@"components"]);
    if (!(r3 & 1)) goto label_0x0b9860;
    r4 = [(id)r1 allValues];
    goto label_0x0b9878;
    r5 = [NSArray class];
    r6 = DY_SDK_CALL(objc_opt_isKindOfClass, r4, r5, captureSocialStatisticComponentsFromSectionController, @[@"components"]);
    if (!(r6 & 1)) goto label_0x0b9874;
    goto label_0x0b9878;

label_0x0b9874: ;
    r7 = [0 countByEnumeratingWithState:&local_0x10 objects:&local_0x50 count:16];
    if (!r7) goto label_0x0b9940;

label_0x0b98a4: ;
    if ((*v8) == (*v8)) goto label_0x0b98b4;
    r8 = DY_SDK_CALL(objc_enumerationMutation, 0);

label_0x0b98b4: ;
    r9 = [v8[0] class];
    r10 = DY_SDK_CALL(NSStringFromClass, r9);
    r11 = [(id)r10 containsString:@"PraiseComponent"];
    if (!r11) goto label_0x0b98e4;
    r12 = [self setPraiseComponent:v8[0]];
    goto label_0x0b9928;
    r13 = [(id)r10 containsString:@"MutualComponent"];
    if (!r13) goto label_0x0b98f8;
    r14 = [self setMutualComponent:v8[0]];
    goto label_0x0b9928;
    r15 = [(id)r10 containsString:@"FollowComponent"];
    if (!r15) goto label_0x0b990c;
    r16 = [self setFollowComponent:v8[0]];
    goto label_0x0b9928;

label_0x0b990c: ;
    r17 = [(id)r10 containsString:@"FansComponent"];
    if (!r17) goto label_0x0b9928;
    r18 = [self setFansComponent:v8[0]];
    if ((0 + 1) < r7) goto label_0x0b98a8;
    r19 = [0 countByEnumeratingWithState:&local_0x10 objects:&local_0x50 count:16];
    if (r19) goto label_0x0b98a4;
    if ((*stack_chk_guard) != v8) goto label_0x0b995c;
    return;

label_0x0b995c: ;

label_0x0b9860: ;
label_0x0b9878: ;
label_0x0b98a8: ;
label_0x0b98e4: ;
label_0x0b98f8: ;
label_0x0b9928: ;
label_0x0b9940: ;
label_0x0b994c: ;
    return;
}

// [0x0b9960..0x0ba158]
- (void)profileHeaderDidTapStatAtIndex:(NSInteger)profileHeaderDidTapStatAtIndex {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12, r13, r14, r15, r16;
    DYVal r17, r18, r19, r20, r21, r22, r23, r24, r25, r26, r27, r28, r29, r30, r31, r32;
    DYVal r33, r34, r35, r36, r37, r38, r39, r40, r41, r42, r43, r44, r45, r46, r47, r48;
    DYVal r49, r50, r51, r52, r53, r54, r55, r56, r57, r58, r59, r60, r61, r62, r63, r64;
    DYVal r65, r66, r67, r68, r69, r70, r71, r72, r73, r74, r75, r76, r77, r78, r79, r80;
    DYVal r81, r82, r83;
    DYVal local_0x80, local_0xc0;
    DYVal stack_chk_guard, v0, v2, v8;
    r1 = [self socialStatisticSectionController];
    if (!r1) goto label_0x0b99b0;
    r2 = [self socialStatisticSectionController];
    r3 = [self captureSocialStatisticComponentsFromSectionController:r2];

label_0x0b99b0: ;
    if (profileHeaderDidTapStatAtIndex hi 3) goto label_0x0b9cd8;
    ((0xb99d0 + (0x5c21a2[profileHeaderDidTapStatAtIndex] << 2)))();
    return;
    r4 = [self praiseComponent];
    goto label_0x0b9a4c;
    r5 = [self followComponent];
    goto label_0x0b9a4c;
    r6 = [self fansComponent];
    goto label_0x0b9a4c;
    r7 = [self mutualComponent];

label_0x0b9a4c: ;

label_0x0b9a50: ;
    r8 = [self socialStatisticSectionController];
    r9 = DY_SDK_CALL(NSSelectorFromString, @"socialStatisticCellDidClickItemId:");
    if (!r8) goto label_0x0b9adc;
    if (!r7) goto label_0x0b9adc;
    r10 = DY_SDK_CALL(objc_opt_respondsToSelector, r8, r9);
    if (!(r10 & 1)) goto label_0x0b9adc;
    r11 = [TKKSRuntime safeIntegerFrom:r7 selectors:@[@"itemId"] defaultValue:-1];
    if (((r11 >> 63) & 1)) goto label_0x0b9adc;
    r12 = objc_msgSend(r8, r9, r11);
    r13 = [(id)r7 class];
    r14 = DY_SDK_CALL(NSStringFromClass, r13, r9, r11, @[@"itemId"]);
    r15 = [TKKSRuntime log:@"[ProfileStat] Triggered secCtrl socialStatisticCellDidClickItemId:%ld for index=%ld (%@)"];
    goto label_0x0ba07c;

label_0x0b9adc: ;
    r16 = [self mySocialStatisticView];
    if (!r16) goto label_0x0b9c54;

label_0x0b9afc: ;
    r17 = [@"互关" length];
    if (!r17) goto label_0x0b9cd0;
    r18 = [TKKSRuntime safeObjectFrom:r16 selectors:@[@"titleLabels"]];
    r19 = [TKKSRuntime safeObjectFrom:r16 selectors:@[@"itemOrder"]];
    r20 = [TKKSRuntime safeObjectFrom:r16 selectors:@[@"itemContainers"]];
    r21 = [TKKSRuntime safeObjectFrom:r16 selectors:@[@"itemClickHandler"]];
    r22 = [NSDictionary class];
    r23 = DY_SDK_CALL(objc_opt_isKindOfClass, r18, r22, r16, @[@"itemClickHandler"]);
    if (!(r23 & 1)) goto label_0x0b9cec;
    r24 = [(id)r18 countByEnumeratingWithState:&local_0x80 objects:&local_0xc0 count:16];
    if (!r24) goto label_0x0b9d98;

label_0x0b9bd0: ;
    if ((*v8) == @selector(iconOnlyMode)) goto label_0x0b9be0;
    r25 = DY_SDK_CALL(objc_enumerationMutation, r18);

label_0x0b9be0: ;
    r26 = [(id)r18 objectForKeyedSubscript:v8[0]];
    r27 = [UILabel class];
    r28 = DY_SDK_CALL(objc_opt_isKindOfClass, r26, r27, v8[0]);
    if (!(r28 & 1)) goto label_0x0b9c24;
    r29 = [(id)r26 text];
    r30 = [(id)r29 containsString:@"互关"];
    if (r30) goto label_0x0b9d70;
    if ((0 + 1) < r24) goto label_0x0b9bd4;
    r31 = [(id)r18 countByEnumeratingWithState:&local_0x80 objects:&local_0xc0 count:16];
    if (r31) goto label_0x0b9bd0;
    goto label_0x0b9e08;

label_0x0b9c54: ;
    r32 = [(id)r18 headerContainerVC];
    r33 = [(id)r32 isViewLoaded];
    if (!r33) goto label_0x0b9d60;
    r34 = [(id)r18 headerContainerVC];
    r35 = [(id)r34 view];
    r36 = [(id)r18 findSubviewOfClassNameContaining:@"SocialStatisticView" inView:r35 depth:10];
    if (!r36) goto label_0x0b9db8;
    goto label_0x0b9afc;

label_0x0b9cd0: ;
    goto label_0x0b9ee4;

label_0x0b9cd8: ;
    goto label_0x0b9a50;

label_0x0b9cec: ;
    r37 = [NSArray class];
    r38 = DY_SDK_CALL(objc_opt_isKindOfClass, r18, r37);
    if (!(r38 & 1)) goto label_0x0b9d8c;
    r39 = [(id)r18 count];
    if (0 >= r39) goto label_0x0b9da4;
    r40 = [(id)r18 objectAtIndexedSubscript:0];
    r41 = [0[0xbf8] class];
    r42 = DY_SDK_CALL(objc_opt_isKindOfClass, r40, r41, 0);
    if (!(r42 & 1)) goto label_0x0b9d54;
    r43 = [(id)r40 text];
    r44 = [(id)r43 containsString:@"互关"];
    if (r44) goto label_0x0ba098;
    goto label_0x0b9d0c;

label_0x0b9d60: ;
    goto label_0x0b9ee4;

label_0x0b9d70: ;
    r45 = DY_SDK_CALL(objc_opt_respondsToSelector, r44, @selector(integerValue));
    if (!(r45 & 1)) goto label_0x0b9dc8;
    r46 = [(id)r44 integerValue];
    goto label_0x0b9dcc;

label_0x0b9d8c: ;
    goto label_0x0b9ec4;

label_0x0b9d98: ;
    goto label_0x0b9e08;

label_0x0b9da4: ;
    goto label_0x0b9e10;

label_0x0b9db8: ;
    goto label_0x0b9ee4;

label_0x0b9dc8: ;

label_0x0b9dcc: ;
    r47 = [NSDictionary class];
    r48 = DY_SDK_CALL(objc_opt_isKindOfClass, r20, r47);
    if (!(r48 & 1)) goto label_0x0b9dfc;
    r49 = [(id)r20 objectForKeyedSubscript:r34];
    goto label_0x0b9e00;

label_0x0b9dfc: ;

label_0x0b9e00: ;

label_0x0b9e08: ;

label_0x0b9e0c: ;
    if (!(0 + 1)) goto label_0x0b9e50;
    if (((-1 >> 63) & 1)) goto label_0x0b9e50;
    r50 = DY_SDK_CALL(objc_opt_respondsToSelector, (0 + 1), @"互关");
    if (!(r50 & 1)) goto label_0x0b9e50;
    r51 = objc_msgSend((0 + 1), @"互关", -1);
    goto label_0x0b9ea8;

label_0x0b9e50: ;
    if (((-1 >> 63) & 1)) goto label_0x0b9e88;
    if (!r21) goto label_0x0b9e88;
    r52 = (r21[0x10])(r21, -1);
    r53 = [TKKSRuntime log:@"[ProfileStat] Triggered statView.itemClickHandler(%ld) for %@"];
    goto label_0x0b9eac;

label_0x0b9e88: ;
    if (!0) goto label_0x0b9ec4;
    r54 = [self fireTapOnNativeView:0];
    if (!r54) goto label_0x0b9ec4;

label_0x0b9ea8: ;
    r55 = [(id)v0 log:v2];
    goto label_0x0ba074;

label_0x0b9ee4: ;
    if (!r7) goto label_0x0b9f34;
    r56 = [TKKSRuntime safePerformVoid:r7 selectorName:@"onClick"];
    if (!r56) goto label_0x0b9f34;
    r57 = [(id)r7 class];
    r58 = DY_SDK_CALL(NSStringFromClass, r57, r7, @"onClick");

label_0x0b9f2c: ;
    r59 = [(id)v0 log:v2];
    goto label_0x0ba074;

label_0x0b9f34: ;
    r60 = [(id)r58 headerContainerVC];
    r61 = [(id)r60 isViewLoaded];
    if (!r61) goto label_0x0b9fc4;
    r62 = [0 length];
    if (!r62) goto label_0x0b9fc8;
    r63 = [(id)r58 headerContainerVC];
    r64 = [(id)r63 view];
    r65 = [(id)r58 findButtonContainingText:0 inView:r64];
    if (!r65) goto label_0x0b9fc4;
    r66 = [(id)r58 fireTapOnNativeView:r65];
    if (!r66) goto label_0x0b9fc4;
    goto label_0x0b9f2c;

label_0x0b9fc8: ;
    if (!(0 + 1)) goto label_0x0b9ff8;
    r67 = [(0 + 1) class];
    r68 = DY_SDK_CALL(NSStringFromClass, r67);
    if (!(0 & 1)) goto label_0x0ba004;

label_0x0b9fec: ;
    goto label_0x0ba018;

label_0x0b9ff8: ;
    if ((0 & 1)) goto label_0x0b9fec;
    r69 = [0 class];
    r70 = DY_SDK_CALL(NSStringFromClass, r69);

label_0x0ba018: ;
    if (!r7) goto label_0x0ba038;
    r71 = [(id)r7 class];
    r72 = DY_SDK_CALL(NSStringFromClass, r71);
    goto label_0x0ba040;

label_0x0ba038: ;

label_0x0ba040: ;
    r73 = [TKKSRuntime log:@"[ProfileStat] Tap unresolved for index=%ld (%@) | secCtrl=%@ statView=%@ comp=%@"];
    if (!r7) goto label_0x0ba064;

label_0x0ba064: ;
    if ((0 & 1)) goto label_0x0ba06c;

label_0x0ba06c: ;
    if (!(0 + 1)) goto label_0x0ba078;

label_0x0ba078: ;

label_0x0ba07c: ;
    if ((*stack_chk_guard) != v8) goto label_0x0ba154;
    return;

label_0x0ba098: ;
    r74 = [r58[0xc48] class];
    r75 = DY_SDK_CALL(objc_opt_isKindOfClass, r34, r74);
    if (!(r75 & 1)) goto label_0x0ba0e8;
    r76 = [(id)r34 count];
    if (0 >= r76) goto label_0x0ba0f8;
    r77 = [(id)r34 objectAtIndexedSubscript:0];
    r78 = DY_SDK_CALL(objc_opt_respondsToSelector, r77, @selector(integerValue), 0);
    if (!(r78 & 1)) goto label_0x0ba100;
    r79 = [(id)r77 integerValue];
    goto label_0x0ba104;

label_0x0ba0e8: ;
    goto label_0x0ba10c;

label_0x0ba0f8: ;
    goto label_0x0ba10c;

label_0x0ba100: ;

label_0x0ba10c: ;
    r80 = [r79[0xc48] class];
    r81 = DY_SDK_CALL(objc_opt_isKindOfClass, 0, r80);
    if (!(r81 & 1)) goto label_0x0ba148;
    r82 = [0 count];
    if (0 >= r82) goto label_0x0ba148;
    r83 = [0 objectAtIndexedSubscript:0];
    goto label_0x0ba14c;

label_0x0ba148: ;

label_0x0ba14c: ;
    goto label_0x0b9e0c;

label_0x0ba154: ;

label_0x0b9bd4: ;
label_0x0b9c24: ;
label_0x0b9d0c: ;
label_0x0b9d54: ;
label_0x0b9e10: ;
label_0x0b9eac: ;
label_0x0b9ec4: ;
label_0x0b9fc4: ;
label_0x0ba004: ;
label_0x0ba074: ;
label_0x0ba104: ;
    return;
}

// [0x0ba158..0x0ba2e4]
- (void)clearPageViewControllerBackgrounds:(id)clearPageViewControllerBackgrounds {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12, r13, r14, r15, r16;
    DYVal r17, r18, r19, r20, r21, r22, r23;
    DYVal local_0x0, local_0x48;
    DYVal stack_chk_guard, v8;
    if (!clearPageViewControllerBackgrounds) goto label_0x0ba2cc;
    r1 = [TKKSConfig shared];
    r2 = [(id)r1 profileGlassEnabled];
    if (!r2) goto label_0x0ba2cc;
    r3 = [TKKSRuntime safeObjectFrom:clearPageViewControllerBackgrounds selectors:@[@"pageViewController"]];
    r4 = [UIViewController class];
    r5 = DY_SDK_CALL(objc_opt_isKindOfClass, r3, r4, clearPageViewControllerBackgrounds, @[@"pageViewController"]);
    if (!(r5 & 1)) goto label_0x0ba2c8;
    r6 = [(id)r3 isViewLoaded];
    if (!r6) goto label_0x0ba234;
    r7 = [(id)r3 view];
    r8 = DY_SDK_CALL(objc_setAssociatedObject, r7, g_data_0x88b2b0, kCFBooleanTrue, 1);
    r9 = [UIColor clearColor];
    r10 = [(id)r3 view];
    r11 = [(id)r10 setBackgroundColor:r9];
    r12 = [(id)r3 view];
    r13 = [self clearContainerBackgroundsInView:r12 maxDepth:12];

label_0x0ba234: ;
    r14 = [TKKSRuntime safeObjectFrom:r3 selectors:@[@"scrollView", @"contentScrollView"]];
    r15 = [UIView class];
    r16 = DY_SDK_CALL(objc_opt_isKindOfClass, r14, r15, r3, @[@"scrollView", @"contentScrollView"]);
    if (!(r16 & 1)) goto label_0x0ba278;
    r17 = [UIColor clearColor];
    r18 = [(id)r14 setBackgroundColor:r17];
    r19 = [(id)r3 childViewControllers];
    r20 = [(id)r19 countByEnumeratingWithState:&local_0x0 objects:&local_0x48 count:16];
    if (!r20) goto label_0x0ba2c0;

label_0x0ba294: ;
    if ((*v8) == @selector(iconOnlyMode)) goto label_0x0ba2a4;
    r21 = DY_SDK_CALL(objc_enumerationMutation, r19);
    r22 = [self styleChildListViewController:(*v8)[0]];
    if ((0 + 1) < r20) goto label_0x0ba298;
    r23 = [(id)r19 countByEnumeratingWithState:&local_0x0 objects:&local_0x48 count:16];
    if (r23) goto label_0x0ba294;
    if ((*stack_chk_guard) != (*v8)) goto label_0x0ba2e0;
    return;

label_0x0ba2e0: ;

label_0x0ba278: ;
label_0x0ba298: ;
label_0x0ba2a4: ;
label_0x0ba2c0: ;
label_0x0ba2c8: ;
label_0x0ba2cc: ;
    return;
}

// [0x0ba2e4..0x0ba4f8]
- (id)profileTabTypesForList:(id)profileTabTypesForList models:(id *)models helper:(id *)helper {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12, r13, r14, r15, r16;
    DYVal r17;
    DYVal local_0x20, local_0x60;
    DYVal stack_chk_guard, v8;
    r1 = [self profilePagerTabHelperForList:profileTabTypesForList];
    r2 = [TKKSRuntime safeObjectFrom:r1 selectors:@[@"tabArray"]];
    r3 = [TKKSRuntime safeObjectFrom:profileTabTypesForList selectors:@[@"pageViewController"]];
    r4 = [TKKSRuntime safeIntegerFrom:r3 selectors:@[@"numberOfViewControllers"] defaultValue:0];
    if (r4 < 1) goto label_0x0ba488;
    r5 = [NSArray class];
    r6 = DY_SDK_CALL(objc_opt_isKindOfClass, r2, r5, r3, @[@"numberOfViewControllers"]);
    if (!(r6 & 1)) goto label_0x0ba488;
    r7 = [(id)r2 count];
    if (r7 != r4) goto label_0x0ba488;
    r8 = [(id)r2 count];
    r9 = [NSMutableArray arrayWithCapacity:r8];
    r10 = [(id)r2 countByEnumeratingWithState:&local_0x20 objects:&local_0x60 count:16];
    if (!r10) goto label_0x0ba478;

label_0x0ba3dc: ;

label_0x0ba3e0: ;
    if ((*v8) == @selector(iconOnlyMode)) goto label_0x0ba3f0;
    r11 = DY_SDK_CALL(objc_enumerationMutation, r2);

label_0x0ba3f0: ;
    r12 = [TKKSRuntime safeIntegerFrom:v8[0] selectors:@[@"profileTabType"] defaultValue:9223372036854775807];
    if (r12 hi @selector(iconOnlyMode)) goto label_0x0ba4d8;
    r13 = [NSNumber numberWithInteger:r12];
    r14 = [(id)r9 containsObject:r13];
    if ((r14 & 1)) goto label_0x0ba4d8;
    r15 = [NSNumber numberWithInteger:r12];
    r16 = [(id)r9 addObject:r15];
    if ((0 + 1) < r10) goto label_0x0ba3e0;
    r17 = [(id)r2 countByEnumeratingWithState:&local_0x20 objects:&local_0x60 count:16];
    if (r17) goto label_0x0ba3dc;
    goto label_0x0ba4e8;

label_0x0ba488: ;
    if (!0) goto label_0x0ba4b0;
    if (!models) goto label_0x0ba4a0;
    *models = r2;

label_0x0ba4a0: ;
    if (!r14) goto label_0x0ba4ac;
    *r14 = r15;
    if ((*stack_chk_guard) != v8) goto label_0x0ba4f4;
    return 0;
    goto label_0x0ba48c;

label_0x0ba4f4: ;

label_0x0ba478: ;
label_0x0ba48c: ;
label_0x0ba4ac: ;
label_0x0ba4b0: ;
label_0x0ba4d8: ;
label_0x0ba4e8: ;
    return (id)DYVal();
}

// [0x0ba4f8..0x0ba570]
- (void)clearProfileTabMapping {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10;
    r1 = [self setMappedProfileTabList:0];
    r2 = [self setNativeProfileTabTypes:0];
    r3 = [self setVisibleProfileTabTypes:0];
    r4 = [self setPendingSelectedTabIndex:-1];
    r5 = [self setPendingSelectedTabUntil:-1];
    r6 = [self tabPillBar];
    r7 = [(id)r6 setHidden:1];
    r8 = [self configureFilteredProfilePager:0];
    r9 = [self mySegmentView];
    r10 = hook_or_fn_0x0bc1a4(r9, 0, 0);
    return;
}

// [0x0ba570..0x0ba5d0]
- (void)logProfileTabMapping:(id)logProfileTabMapping {
    DYVal r1, r2, r3, r4;
    r1 = [self lastResolvedTabTitleSignature];
    r2 = [logProfileTabMapping isEqualToString:r1];
    if ((r2 & 1)) goto label_0x0ba5c4;
    r3 = [self setLastResolvedTabTitleSignature:logProfileTabMapping];
    r4 = [TKKSRuntime log:@"[ProfileTab] %@"];

label_0x0ba5c4: ;
    return;
}

// [0x0ba5d0..0x0bad7c]
- (void)applyProfileTabVisibilityForList:(id)applyProfileTabVisibilityForList {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12, r13, r14, r15, r16;
    DYVal r17, r18, r19, r20, r21, r22, r23, r24, r25, r26, r27, r28, r29, r30, r31, r32;
    DYVal r33, r34, r35, r36, r37, r38, r39, r40, r41, r42, r43, r44, r45, r46, r47, r48;
    DYVal r49, r50, r51, r52, r53, r54, r55, r56, r57, r58, r59, r60, r61, r62, r63, r64;
    DYVal r65, r66, r67, r68, r69, r70, r71, r72, r73, r74, r75, r76, r77, r78, r79, r80;
    DYVal r81, r82, r83, r84, r85, r86, r87, r88, r89, r90, r91, r92, r93, r94;
    DYVal local_0x70, local_0x98, local_0xc0, local_0xc8, local_0xd0;
    DYVal stack_chk_guard, v0, v29, v30, v8;
    double d0 = 0.0, d8 = 0.0;
    r1 = [self profileTabTypesForList:applyProfileTabVisibilityForList models:&local_0xc8 helper:&local_0xc0];
    r2 = [(id)r1 count];
    if (!r2) goto label_0x0ba950;
    r3 = [TKKSConfig shared];
    r4 = [(id)r3 hiddenProfileTabTitles];
    r5 = [NSMutableArray array];
    r6 = [NSMutableArray array];
    r7 = DY_SDK_CALL(NSSelectorFromString, @"tabStructModelWithType:", v30, applyProfileTabVisibilityForList, &local_0xc8);
    r8 = [(id)r1 count];
    if (0 >= r8) goto label_0x0ba968;
    r9 = [(id)r1 objectAtIndexedSubscript:0];
    r10 = [(id)r1 objectAtIndexedSubscript:0];
    r11 = hook_or_fn_0x0bc090(r10, v30, 0, &local_0xc8);
    r12 = [(id)r11 length];
    if (r12) goto label_0x0ba734;
    r13 = DY_SDK_CALL(objc_opt_respondsToSelector, self, r7, 0, &local_0xc8);
    if (!(r13 & 1)) goto label_0x0ba734;
    r14 = [(id)r9 integerValue];
    r15 = objc_msgSend(self, r7, r14);
    r16 = hook_or_fn_0x0bc090(r15, r7, r14, &local_0xc8);
    r17 = [(id)r16 length];
    if (!r17) goto label_0x0ba9b8;
    if (0) goto label_0x0ba750;
    r18 = [(id)r4 countByEnumeratingWithState:&local_0xd0 objects:(v29 - 0xf0) count:16];
    if (!r18) goto label_0x0ba900;

label_0x0ba774: ;
    if ((*v8) == @selector(iconOnlyMode)) goto label_0x0ba784;
    r19 = DY_SDK_CALL(objc_enumerationMutation, r4);

label_0x0ba784: ;
    r20 = [(id)r16 isEqualToString:v8[0]];
    if ((r20 & 1)) goto label_0x0ba92c;
    r21 = [(id)r16 hasPrefix:v8[0]];
    if (!r21) goto label_0x0ba8e8;
    r22 = [v8[0] length];
    r23 = [(id)r16 substringFromIndex:r22];
    r24 = [NSCharacterSet whitespaceAndNewlineCharacterSet];
    r25 = [(id)r23 stringByTrimmingCharactersInSet:r24];
    r26 = [(id)r25 hasPrefix:@"("];
    if (!r26) goto label_0x0ba810;
    r27 = [(id)r25 hasSuffix:@")"];
    if ((r27 & 1)) goto label_0x0ba838;

label_0x0ba810: ;
    r28 = [(id)r25 hasPrefix:@"（"];
    if (!r28) goto label_0x0ba858;
    r29 = [(id)r25 hasSuffix:@"）"];
    if (!r29) goto label_0x0ba858;
    r30 = [(id)r25 length];
    r31 = [(id)r25 substringWithRange:1];
    r32 = [(id)r31 hasSuffix:@"万"];
    if ((r32 & 1)) goto label_0x0ba88c;
    r33 = [(id)r31 hasSuffix:@"亿"];
    if ((r33 & 1)) goto label_0x0ba88c;
    r34 = [(id)r31 hasSuffix:@"+"];
    if (!r34) goto label_0x0ba8ac;
    r35 = [(id)r31 length];
    r36 = [(id)r31 substringToIndex:(r35 - 1)];

label_0x0ba8ac: ;
    r37 = [NSScanner scannerWithString:r36];
    r38 = [(id)r37 scanDouble:0];
    if (!r38) goto label_0x0ba8e0;
    r39 = [(id)r37 isAtEnd];
    if ((r39 & 1)) goto label_0x0ba924;
    if ((0 + 1) < r18) goto label_0x0ba778;
    r40 = [(id)r4 countByEnumeratingWithState:&local_0xd0 objects:(v29 - 0xf0) count:16];
    if (r40) goto label_0x0ba774;
    r41 = [(id)r5 addObject:r16];
    r42 = [(id)r6 addObject:r9];
    goto label_0x0ba93c;
    goto label_0x0ba6a8;
    r43 = [(id)r9 clearProfileTabMapping];
    r44 = [(id)r9 logProfileTabMapping:@"Native tabs shown while the pager mapping is unavailable"];
    goto label_0x0bad54;
    r45 = [(id)r5 count];
    if (r45) goto label_0x0ba990;
    r46 = [(id)r45 addObject:@"Native tabs shown while the pager mapping is unavailable"];
    r47 = [(0 + 1) firstObject];
    r48 = [(id)r6 addObject:r47];
    r49 = [(0 + 1) mappedProfileTabList];
    if (r49 == applyProfileTabVisibilityForList) goto label_0x0ba9dc;
    goto label_0x0baa00;

label_0x0ba9b8: ;
    r50 = [(id)r49 clearProfileTabMapping];
    r51 = [(id)r49 logProfileTabMapping:@"Native tabs shown while a page title is unavailable"];

label_0x0ba9d4: ;
    goto label_0x0bad38;

label_0x0ba9dc: ;
    r52 = [applyProfileTabVisibilityForList nativeProfileTabTypes];
    r53 = [(id)r52 isEqualToArray:(0 + 1)];
    if ((r53 & 1)) goto label_0x0baa14;

label_0x0baa00: ;
    r54 = [applyProfileTabVisibilityForList setPendingSelectedTabIndex:-1];
    r55 = [applyProfileTabVisibilityForList setPendingSelectedTabUntil:-1];
    r56 = [applyProfileTabVisibilityForList setMappedProfileTabList:applyProfileTabVisibilityForList];
    r57 = [applyProfileTabVisibilityForList setNativeProfileTabTypes:(0 + 1)];
    r58 = [applyProfileTabVisibilityForList setVisibleProfileTabTypes:r6];
    r59 = [applyProfileTabVisibilityForList tabPillBar];
    r60 = [(id)r59 setHidden:0];
    r61 = [applyProfileTabVisibilityForList mySegmentView];
    r62 = hook_or_fn_0x0bc1a4(r61, 1, 0);
    r63 = [(id)r5 componentsJoinedByString:@"|"];
    r64 = [NSString stringWithFormat:@"native=%@ visible=%@ titles=%@"];
    r65 = [applyProfileTabVisibilityForList logProfileTabMapping:r64];
    r66 = [TKKSRuntime safeObjectFrom:applyProfileTabVisibilityForList selectors:@[@"pageViewController"]];
    r67 = [(id)r6 count];
    r68 = [(0 + 1) count];
    if (r67 >= r68) goto label_0x0bab18;
    r69 = [TKKSRuntime safeObjectFrom:r66 selectors:@[@"scrollView"]];
    goto label_0x0bab20;

label_0x0bab18: ;
    r70 = [UIScrollView class];
    r71 = DY_SDK_CALL(objc_opt_isKindOfClass, 0, r70);
    if ((r71 & 1)) goto label_0x0bab38;
    r72 = [(0 + 1) configureFilteredProfilePager:0];
    r73 = [TKKSRuntime safeIntegerFrom:applyProfileTabVisibilityForList selectors:@[@"selectedIndex"] defaultValue:-1];
    r74 = [(0 + 1) pendingSelectedTabIndex];
    if (((r74 >> 63) & 1)) goto label_0x0bab80;
    r75 = DY_SDK_CALL(CACurrentMediaTime, r74, r70, applyProfileTabVisibilityForList, @[@"selectedIndex"]);
    r76 = [(0 + 1) pendingSelectedTabUntil];
    if (d8 <= d0) goto label_0x0bab80;
    r77 = [(0 + 1) pendingSelectedTabIndex];

label_0x0bab80: ;
    if (((r77 >> 63) & 1)) goto label_0x0babc4;
    r78 = [(id)r1 count];
    if (r77 >= r78) goto label_0x0babc4;
    r79 = [(id)r1 objectAtIndexedSubscript:r77];
    if (!r79) goto label_0x0babc4;
    r80 = [(id)r6 indexOfObject:r79];
    goto label_0x0babcc;

label_0x0babc4: ;

label_0x0babcc: ;
    r81 = [(id)v0 tabPillBar];
    r82 = [(id)r81 updateWithTitles:r5 selectedIndex:((9223372036854775807 == 9223372036854775807) ? 0 : 9223372036854775807)];
    if (r67 >= r68) goto label_0x0bad2c;
    if (!0) goto label_0x0ba9d4;
    if (9223372036854775807 != 9223372036854775807) goto label_0x0ba9d4;
    r83 = [9223372036854775807 tabPillBar];
    r84 = [(id)r83 window];
    if (!r84) goto label_0x0bad38;
    r85 = [9223372036854775807 setDidAutoJumpFromHiddenProfileTab:1];
    r86 = [9223372036854775807 setDidHydrateColdStartMergedTab:0];
    r87 = DY_SDK_CALL(CACurrentMediaTime, r86, 0, ((9223372036854775807 == 9223372036854775807) ? 0 : 9223372036854775807));
    r88 = [9223372036854775807 setColdStartMergedTabGuardUntil:0];
    r89 = [(id)r6 firstObject];
    r90 = [9223372036854775807 openProfileTabType:r89 animateWhenAdjacent:0];
    *(v29 - 0xf0) = /* weak */ 9223372036854775807;
    r91 = DY_SDK_CALL(dispatch_time, 0, 0x10b07600, r89, 0);
    r92 = DY_SDK_CALL(dispatch_after, r91, dispatch_main_q, &local_0x98, 0);
    r93 = DY_SDK_CALL(dispatch_time, 0, 0x32a9f880, &local_0x98, 0);
    r94 = DY_SDK_CALL(dispatch_after, r93, dispatch_main_q, &local_0x70, 0);
    goto label_0x0bad38;

label_0x0bad2c: ;
    if ((*stack_chk_guard) != v8) goto label_0x0bad78;
    return;

label_0x0bad78: ;

label_0x0ba6a8: ;
label_0x0ba734: ;
label_0x0ba750: ;
label_0x0ba778: ;
label_0x0ba838: ;
label_0x0ba858: ;
label_0x0ba88c: ;
label_0x0ba8e0: ;
label_0x0ba8e8: ;
label_0x0ba900: ;
label_0x0ba924: ;
label_0x0ba92c: ;
label_0x0ba93c: ;
label_0x0ba950: ;
label_0x0ba968: ;
label_0x0ba990: ;
label_0x0baa14: ;
label_0x0bab20: ;
label_0x0bab38: ;
label_0x0bad38: ;
label_0x0bad54: ;
    return;
}

// [0x0bad7c..0x0bae58]
- (id)findMergedTabVCIn:(id)findMergedTabVCIn depth:(NSInteger)depth {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8;
    DYVal local_0x0, local_0x48;
    DYVal stack_chk_guard, v8;
    if (!findMergedTabVCIn) goto label_0x0bae3c;
    if (depth > 3) goto label_0x0bae3c;
    if (!DY_SDK_CALL(NSClassFromString, @"AWEProfileMergedTabContainerViewController")) goto label_0x0badb8;
    r1 = DY_SDK_CALL(objc_opt_isKindOfClass, findMergedTabVCIn, DY_SDK_CALL(NSClassFromString, @"AWEProfileMergedTabContainerViewController"), findMergedTabVCIn, depth);
    if ((r1 & 1)) goto label_0x0badc4;
    r2 = DY_SDK_CALL(NSSelectorFromString, @"reloadTabItemsIfNeededWithLanding:", DY_SDK_CALL(NSClassFromString, @"AWEProfileMergedTabContainerViewController"), findMergedTabVCIn, depth);
    r3 = DY_SDK_CALL(objc_opt_respondsToSelector, findMergedTabVCIn, r2, findMergedTabVCIn, depth);
    if (!(r3 & 1)) goto label_0x0badd0;
    goto label_0x0bae3c;
    r4 = [findMergedTabVCIn childViewControllers];
    r5 = [(id)r4 countByEnumeratingWithState:&local_0x0 objects:&local_0x48 count:16];
    if (!r5) goto label_0x0bae2c;

label_0x0badec: ;
    if ((*v8) == (*(*stack_chk_guard))) goto label_0x0badfc;
    r6 = DY_SDK_CALL(objc_enumerationMutation, r4);
    r7 = [self findMergedTabVCIn:(*v8)[0] depth:(depth + 1)];
    if (r7) goto label_0x0bae38;
    if ((0 + 1) < r5) goto label_0x0badf0;
    r8 = [(id)r4 countByEnumeratingWithState:&local_0x0 objects:&local_0x48 count:16];
    if (r8) goto label_0x0badec;
    goto label_0x0bae3c;
    if ((*stack_chk_guard) != (*v8)) goto label_0x0bae54;
    return r4;

label_0x0bae54: ;

label_0x0badb8: ;
label_0x0badc4: ;
label_0x0badd0: ;
label_0x0badf0: ;
label_0x0badfc: ;
label_0x0bae2c: ;
label_0x0bae38: ;
label_0x0bae3c: ;
    return (id)DYVal();
}

// [0x0bae58..0x0baf24]
- (void)resetHeaderBarInsetCacheInView:(id)resetHeaderBarInsetCacheInView depth:(NSInteger)depth {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9;
    DYVal local_0x0, local_0x48;
    DYVal stack_chk_guard, v8;
    if (!resetHeaderBarInsetCacheInView) goto label_0x0baf0c;
    if (depth > 8) goto label_0x0baf0c;
    r1 = [UICollectionView class];
    r2 = DY_SDK_CALL(objc_opt_isKindOfClass, resetHeaderBarInsetCacheInView, r1, resetHeaderBarInsetCacheInView, depth);
    if (!(r2 & 1)) goto label_0x0baeb8;
    r3 = DY_SDK_CALL(objc_getAssociatedObject, resetHeaderBarInsetCacheInView, g_data_0x88b2d0, resetHeaderBarInsetCacheInView, depth);
    if (!r3) goto label_0x0baeb8;
    r4 = DY_SDK_CALL(objc_setAssociatedObject, resetHeaderBarInsetCacheInView, g_data_0x88b2d0, 0, 1);
    r5 = resetHeaderBarInsetCacheInView.subviews;
    r6 = [(id)r5 countByEnumeratingWithState:&local_0x0 objects:&local_0x48 count:16];
    if (!r6) goto label_0x0baf08;

label_0x0baed4: ;
    if ((*v8) == @selector(iconOnlyMode)) goto label_0x0baee4;
    r7 = DY_SDK_CALL(objc_enumerationMutation, r5);
    r8 = [self resetHeaderBarInsetCacheInView:(*v8)[0] depth:(depth + 1)];
    if ((0 + 1) < r6) goto label_0x0baed8;
    r9 = [(id)r5 countByEnumeratingWithState:&local_0x0 objects:&local_0x48 count:16];
    if (r9) goto label_0x0baed4;
    if ((*stack_chk_guard) != (*v8)) goto label_0x0baf20;
    return;

label_0x0baf20: ;

label_0x0baeb8: ;
label_0x0baed8: ;
label_0x0baee4: ;
label_0x0baf08: ;
label_0x0baf0c: ;
    return;
}

// [0x0baf24..0x0bb1fc]
- (void)refreshActiveMergedTabIfNeededWithLanding:(BOOL)landing reason:(id)reason {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12, r13, r14, r15, r16;
    DYVal r17, r18, r19, r20, r21, r22, r23, r24, r25, r26, r27, r28, r29, r30, r31, r32;
    DYVal r33, r34, r35, r36, r37, r38, r39, r40, r41, r42, r43;
    DYVal v0, v2, v30;
    r1 = [TKKSConfig shared];
    r2 = [(id)r1 profileGlassEnabled];
    if (!r2) goto label_0x0bb1ec;
    r3 = [self userHomeVC];
    r4 = [(id)r3 isViewLoaded];
    if (!r4) goto label_0x0bb1f0;
    r5 = [self userHomeVC];
    r6 = [TKKSRuntime safeObjectFrom:r5 selectors:@[@"tabListViewController", @"currentTabListViewController"]];
    if (!r6) goto label_0x0bb1ec;
    r7 = [TKKSRuntime safeIntegerFrom:r6 selectors:@[@"selectedIndex"] defaultValue:-1];
    if (((r7 >> 63) & 1)) goto label_0x0bb1ec;
    r8 = DY_SDK_CALL(NSSelectorFromString, @"itemViewControllerAtIndex:", v30, r6, @[@"selectedIndex"]);
    r9 = DY_SDK_CALL(objc_opt_respondsToSelector, r6, r8, r6, @[@"selectedIndex"]);
    if (!(r9 & 1)) goto label_0x0bb1ec;
    r10 = objc_msgSend(r6, r8, r7);
    r11 = [UIViewController class];
    r12 = DY_SDK_CALL(objc_opt_isKindOfClass, r10, r11, r7, @[@"selectedIndex"]);
    if (!(r12 & 1)) goto label_0x0bb1e8;
    r13 = [self findMergedTabVCIn:r10 depth:0];
    if (!r13) goto label_0x0bb1e4;
    r14 = [TKKSRuntime safeObjectFrom:r13 selectors:@[@"tabItems"]];
    r15 = [NSArray class];
    r16 = DY_SDK_CALL(objc_opt_isKindOfClass, r14, r15, r13, @[@"tabItems"]);
    if (!(r16 & 1)) goto label_0x0bb054;
    r17 = [(id)r14 count];
    goto label_0x0bb058;

label_0x0bb054: ;
    r18 = DY_SDK_CALL(NSSelectorFromString, @"reloadTabItemsIfNeededWithLanding:");
    r19 = DY_SDK_CALL(NSSelectorFromString, @"reloadTabItemsWithLanding:");
    r20 = DY_SDK_CALL(NSSelectorFromString, @"refreshTabItems");
    r21 = DY_SDK_CALL(objc_opt_respondsToSelector, r13, r18);
    if (!(r21 & 1)) goto label_0x0bb098;
    r22 = objc_msgSend(r13, r18, landing);

label_0x0bb098: ;
    r23 = [TKKSRuntime safeObjectFrom:r13 selectors:@[@"tabItems"]];
    r24 = [NSArray class];
    r25 = DY_SDK_CALL(objc_opt_isKindOfClass, r23, r24, r13, @[@"tabItems"]);
    if (!(r25 & 1)) goto label_0x0bb0cc;
    r26 = [(id)r23 count];
    goto label_0x0bb0d0;

label_0x0bb0cc: ;

label_0x0bb0d0: ;
    if (!landing) goto label_0x0bb10c;
    if (v0 != 0) goto label_0x0bb10c;
    r27 = DY_SDK_CALL(objc_opt_respondsToSelector, r13, r19);
    if (!(r27 & 1)) goto label_0x0bb0f4;
    r28 = objc_msgSend(r13, r19, 1);
    goto label_0x0bb10c;

label_0x0bb0f4: ;
    r29 = DY_SDK_CALL(objc_opt_respondsToSelector, r13, r20);
    if (!(r29 & 1)) goto label_0x0bb10c;
    r30 = objc_msgSend(r13, r20, v2);

label_0x0bb10c: ;
    r31 = [TKKSRuntime safeObjectFrom:r13 selectors:@[@"tabItems"]];
    r32 = [NSArray class];
    r33 = DY_SDK_CALL(objc_opt_isKindOfClass, r31, r32, r13, @[@"tabItems"]);
    if (!(r33 & 1)) goto label_0x0bb1d8;
    r34 = [(id)r31 count];
    if (r34 ls 0) goto label_0x0bb19c;
    r35 = [self setDidHydrateColdStartMergedTab:1];
    r36 = [(id)r13 view];
    r37 = [self resetHeaderBarInsetCacheInView:r36 depth:0];
    r38 = [self styleChildListViewController:r13];
    r39 = [TKKSRuntime log:@"[ProfileMergedTab] %@ hydrated tabItems (%lu -> %lu)"];
    goto label_0x0bb1d8;

label_0x0bb19c: ;
    if (!r34) goto label_0x0bb1d8;
    r40 = [reason isEqualToString:@"fullUserUpdate"];
    if (!r40) goto label_0x0bb1d8;
    r41 = [(id)r13 view];
    r42 = [self resetHeaderBarInsetCacheInView:r41 depth:0];
    r43 = [self styleChildListViewController:r13];

label_0x0bb1f0: ;
    return;

label_0x0bb058: ;
label_0x0bb1d8: ;
label_0x0bb1e4: ;
label_0x0bb1e8: ;
label_0x0bb1ec: ;
    return;
}

// [0x0bb1fc..0x0bb438]
- (void)configureFilteredProfilePager:(id)configureFilteredProfilePager {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12, r13, r14, r15, r16;
    DYVal r17, r18, r19, r20, r21, r22, r23, r24, r25, r26, r27, r28, r29, r30, r31, r32;
    DYVal r33, r34, r35, r36, r37;
    r1 = [self filteredProfilePager];
    if (r1 == configureFilteredProfilePager) goto label_0x0bb3e8;
    if (!r1) goto label_0x0bb29c;
    r2 = [self profileTabSwipeLeft];
    r3 = [(id)r1 removeGestureRecognizer:r2];
    r4 = [self profileTabSwipeRight];
    r5 = [(id)r1 removeGestureRecognizer:r4];
    r6 = [self profilePagerPanWasEnabled];
    if (!r6) goto label_0x0bb29c;
    r7 = [(id)r1 isScrollEnabled];
    if (!r7) goto label_0x0bb29c;
    r8 = [(id)r1 panGestureRecognizer];
    r9 = [(id)r8 setEnabled:1];
    r10 = [self setFilteredProfilePager:configureFilteredProfilePager];
    if (!configureFilteredProfilePager) goto label_0x0bb428;
    r11 = [self profileTabSwipeLeft];
    if (r11) goto label_0x0bb374;
    r12 = [[UISwipeGestureRecognizer alloc] initWithTarget:self action:@selector(handleProfileTabSwipe:)];
    r13 = [self setProfileTabSwipeLeft:r12];
    r14 = [self profileTabSwipeLeft];
    r15 = [(id)r14 setDirection:2];
    r16 = [self profileTabSwipeLeft];
    r17 = [(id)r16 setDelegate:self];
    r18 = [[UISwipeGestureRecognizer alloc] initWithTarget:self action:@selector(handleProfileTabSwipe:)];
    r19 = [self setProfileTabSwipeRight:r18];
    r20 = [self profileTabSwipeRight];
    r21 = [(id)r20 setDirection:1];
    r22 = [self profileTabSwipeRight];
    r23 = [(id)r22 setDelegate:self];

label_0x0bb374: ;
    r24 = [configureFilteredProfilePager panGestureRecognizer];
    r25 = [(id)r24 isEnabled];
    r26 = [self setProfilePagerPanWasEnabled:r25];
    r27 = [configureFilteredProfilePager panGestureRecognizer];
    r28 = [(id)r27 setEnabled:0];
    r29 = [self profileTabSwipeLeft];
    r30 = [configureFilteredProfilePager addGestureRecognizer:r29];
    r31 = [self profileTabSwipeRight];
    r32 = [configureFilteredProfilePager addGestureRecognizer:r31];
    goto label_0x0bb424;

label_0x0bb3e8: ;
    r33 = [configureFilteredProfilePager panGestureRecognizer];
    r34 = [(id)r33 isEnabled];
    if (!r34) goto label_0x0bb428;
    r35 = [(id)r31 setProfilePagerPanWasEnabled:1];
    r36 = [configureFilteredProfilePager panGestureRecognizer];
    r37 = [(id)r36 setEnabled:0];
    return;

label_0x0bb29c: ;
label_0x0bb424: ;
label_0x0bb428: ;
    return;
}

// [0x0bb438..0x0bb594]
- (BOOL)gestureRecognizer:(id)gestureRecognizer shouldReceiveTouch:(id)shouldReceiveTouch {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12, r13, r14, r15, r16;
    DYVal r17, r18;
    double d0 = 0.0, d8 = 0.0, d9 = 0.0;
    r1 = [self filteredProfilePager];
    r2 = gestureRecognizer.view;
    if (r2 != r1) goto label_0x0bb4b4;
    r3 = [(id)r1 isScrollEnabled];
    if (!r3) goto label_0x0bb4b4;
    r4 = [self profilePagerPanWasEnabled];
    if (!r4) goto label_0x0bb4b4;
    r5 = [self visibleProfileTabTypes];
    r6 = [(id)r5 count];
    if (r6 >= 2) goto label_0x0bb4d4;

label_0x0bb4b4: ;
    return 0;

label_0x0bb4d4: ;
    r7 = [0 hasMappedProfileTabs];
    if (!r7) goto label_0x0bb4bc;
    r8 = shouldReceiveTouch.view;

label_0x0bb508: ;
    if (!r8) goto label_0x0bb4b8;
    if (r8 == r1) goto label_0x0bb4b8;
    r9 = [UIControl class];
    r10 = DY_SDK_CALL(objc_opt_isKindOfClass, r8, r9);
    if ((r10 & 1)) goto label_0x0bb4b4;
    r11 = [UIScrollView class];
    r12 = DY_SDK_CALL(objc_opt_isKindOfClass, r8, r11);
    if (!(r12 & 1)) goto label_0x0bb570;
    r13 = [(id)r8 isScrollEnabled];
    if (!r13) goto label_0x0bb56c;
    r14 = [(id)r8 alwaysBounceHorizontal];
    if ((r14 & 1)) goto label_0x0bb58c;
    r15 = [(id)r8 contentSize];
    r16 = [(id)r8 bounds];
    r17 = DY_SDK_CALL(CGRectGetWidth, r16, r11);
    if (d8 > (d0 + d9)) goto label_0x0bb58c;

label_0x0bb570: ;
    r18 = [(id)r8 superview];
    goto label_0x0bb508;

label_0x0bb58c: ;
    goto label_0x0bb4b0;

label_0x0bb4b0: ;
label_0x0bb4b8: ;
label_0x0bb4bc: ;
label_0x0bb56c: ;
    return (BOOL)DYVal();
}

// [0x0bb594..0x0bb6d4]
- (void)handleProfileTabSwipe:(id)handleProfileTabSwipe {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12, r13, r14, r15, r16;
    DYVal r17;
    DYVal v30;
    double d8 = 0.0;
    r1 = [handleProfileTabSwipe state];
    if (r1 != 3) goto label_0x0bb6c8;
    r2 = [self mappedProfileTabList];
    r3 = [TKKSRuntime safeIntegerFrom:r2 selectors:@[@"selectedIndex"] defaultValue:-1];
    r4 = [self pendingSelectedTabIndex];
    if (((r4 >> 63) & 1)) goto label_0x0bb608;
    r5 = DY_SDK_CALL(CACurrentMediaTime, r4, v30, r2, @[@"selectedIndex"]);
    r6 = [self pendingSelectedTabUntil];
    if (d8 <= handleProfileTabSwipe) goto label_0x0bb608;
    r7 = [self pendingSelectedTabIndex];

label_0x0bb608: ;
    if (((r7 >> 63) & 1)) goto label_0x0bb6c4;
    r8 = [self nativeProfileTabTypes];
    r9 = [(id)r8 count];
    if (r7 >= r9) goto label_0x0bb6c4;
    r10 = [self nativeProfileTabTypes];
    r11 = [(id)r10 objectAtIndexedSubscript:r7];
    r12 = [self visibleProfileTabTypes];
    r13 = [(id)r12 indexOfObject:r11];
    if (r13 == 9223372036854775807) goto label_0x0bb6c0;
    r14 = [handleProfileTabSwipe direction];
    r15 = handleProfileTabSwipe.view;
    r16 = [(id)r15 effectiveUserInterfaceLayoutDirection];
    r17 = [self profileTabPillBarDidSelectIndex:((9223372036854775807 == 0) ? (r13 - 1) : (r13 + 1))];

label_0x0bb6c8: ;
    return;

label_0x0bb6c0: ;
label_0x0bb6c4: ;
    return;
}

// [0x0bb6d4..0x0bb7bc]
- (void)updateProfileTabSelectionForNativeIndex:(NSInteger)updateProfileTabSelectionForNativeIndex animated:(BOOL)animated {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10;
    DYVal v0;
    r1 = [self hasMappedProfileTabs];
    if (!r1) goto label_0x0bb774;
    if (((updateProfileTabSelectionForNativeIndex >> 63) & 1)) goto label_0x0bb77c;
    r2 = [self nativeProfileTabTypes];
    r3 = [(id)r2 count];
    if (updateProfileTabSelectionForNativeIndex >= r3) goto label_0x0bb77c;
    r4 = [self nativeProfileTabTypes];
    r5 = [(id)r4 objectAtIndexedSubscript:updateProfileTabSelectionForNativeIndex];
    r6 = [self visibleProfileTabTypes];
    r7 = [(id)r6 indexOfObject:r5];
    if (r7 != 9223372036854775807) goto label_0x0bb794;
    r8 = [self scheduleRefreshUI];
    goto label_0x0bb7b0;

label_0x0bb774: ;
    return;

label_0x0bb77c: ;
    [self scheduleRefreshUI];
    return;

label_0x0bb794: ;
    r9 = [(id)v0 tabPillBar];
    r10 = [(id)r9 setSelectedIndex:r7 animated:animated];

label_0x0bb7b0: ;
    return;
}

// [0x0bb7bc..0x0bb834]
- (void)profileTabPillBarDidSelectIndex:(NSInteger)profileTabPillBarDidSelectIndex {
    DYVal r1, r2, r3, r4, r5;
    if (((profileTabPillBarDidSelectIndex >> 63) & 1)) goto label_0x0bb82c;
    r1 = [self visibleProfileTabTypes];
    r2 = [(id)r1 count];
    if (profileTabPillBarDidSelectIndex >= r2) goto label_0x0bb82c;
    r3 = [self visibleProfileTabTypes];
    r4 = [(id)r3 objectAtIndexedSubscript:profileTabPillBarDidSelectIndex];
    r5 = [self openProfileTabType:r4 animateWhenAdjacent:1];
    return;

label_0x0bb82c: ;
    return;
}

// [0x0bb834..0x0bba5c]
- (void)openProfileTabType:(id)openProfileTabType animateWhenAdjacent:(BOOL)animateWhenAdjacent {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12, r13, r14, r15, r16;
    DYVal r17, r18, r19, r20, r21, r22, r23, r24, r25, r26, r27, r28, r29, r30, r31, r32;
    DYVal local_0x8;
    r1 = [self userHomeVC];
    r2 = [TKKSRuntime safeObjectFrom:r1 selectors:@[@"tabListViewController", @"currentTabListViewController"]];
    r3 = [self hasMappedProfileTabs];
    if (!r3) goto label_0x0bb8b0;
    r4 = [self mappedProfileTabList];
    if (r4 == r2) goto label_0x0bba3c;

label_0x0bb8b4: ;
    r5 = DY_SDK_CALL(NSSelectorFromString, @"indexForVCType:");
    r6 = DY_SDK_CALL(NSSelectorFromString, @"scrollToItemAtIndex:animated:");
    r7 = [0 count];
    if (!r7) goto label_0x0bba20;
    r8 = DY_SDK_CALL(objc_opt_respondsToSelector, 0, r5);
    if (!(r8 & 1)) goto label_0x0bba20;
    r9 = DY_SDK_CALL(objc_opt_respondsToSelector, r2, r6);
    if (!(r9 & 1)) goto label_0x0bba20;
    r10 = openProfileTabType.integerValue;
    r11 = objc_msgSend(0, r5, r10);
    if (((r11 >> 63) & 1)) goto label_0x0bba20;
    r12 = [0 count];
    if (r11 >= r12) goto label_0x0bba20;
    r13 = [0 objectAtIndexedSubscript:r11];
    r14 = [(id)r13 isEqualToNumber:openProfileTabType];
    if (!(r14 & 1)) goto label_0x0bba20;
    r15 = [TKKSRuntime safeIntegerFrom:r2 selectors:@[@"selectedIndex"] defaultValue:-1];
    r16 = [self nativeProfileTabTypes];
    r17 = [(id)r16 isEqualToArray:0];
    if (!animateWhenAdjacent) goto label_0x0bb9a0;
    if (!r17) goto label_0x0bb9a0;
    r18 = [self filteredProfilePager];

label_0x0bb9a0: ;
    r19 = [self setPendingSelectedTabIndex:r11];
    r20 = DY_SDK_CALL(CACurrentMediaTime, r19, r11);
    r21 = [self setPendingSelectedTabUntil:r11];
    r22 = objc_msgSend(r2, r6, r11);
    if ((r17 & 1)) goto label_0x0bb9d8;
    r23 = [self scheduleRefreshUI];
    r24 = [self clearPageViewControllerBackgrounds:r2];
    r25 = DY_SDK_CALL(NSSelectorFromString, @"itemViewControllerAtIndex:", r6, r2, (r18 == 0));
    r26 = DY_SDK_CALL(objc_opt_respondsToSelector, r2, r25, r2, (r18 == 0));
    if (!(r26 & 1)) goto label_0x0bba24;
    r27 = objc_msgSend(r2, r25, r11);
    r28 = [UIViewController class];
    r29 = DY_SDK_CALL(objc_opt_isKindOfClass, r27, r28, r11, (r18 == 0));
    if (!(r29 & 1)) goto label_0x0bba18;
    r30 = [self styleChildListViewController:r27];
    goto label_0x0bba24;
    r31 = [self scheduleRefreshUI];
    return;
    r32 = [self profileTabTypesForList:r2 models:0 helper:&local_0x8];
    goto label_0x0bb8b4;

label_0x0bb8b0: ;
label_0x0bb9d8: ;
label_0x0bba18: ;
label_0x0bba20: ;
label_0x0bba24: ;
label_0x0bba3c: ;
    return;
}

// [0x0bba5c..0x0bba70]
- (id)mySegmentView {
    return self->_mySegmentView;
}

// [0x0bba70..0x0bba84]
- (id)userHomeVC {
    return self->_userHomeVC;
}

// [0x0bba84..0x0bba88]
- (void)setUserHomeVC:(id)userHomeVC {
    self->_userHomeVC = userHomeVC;
    return;
}

// [0x0bba88..0x0bba9c]
- (id)primaryHomeTabVC {
    return self->_primaryHomeTabVC;
}

// [0x0bba9c..0x0bbaa0]
- (void)setPrimaryHomeTabVC:(id)primaryHomeTabVC {
    self->_primaryHomeTabVC = primaryHomeTabVC;
    return;
}

// [0x0bbaa0..0x0bbaa4]
- (id)pushedBackButton {
    return self->_pushedBackButton;
}

// [0x0bbaa4..0x0bbac0]
- (void)setPushedBackButton:(id)pushedBackButton {
    self->_pushedBackButton = pushedBackButton;
    return;
}

// [0x0bbac0..0x0bbad4]
- (id)headerContainerVC {
    return self->_headerContainerVC;
}

// [0x0bbad4..0x0bbad8]
- (void)setHeaderContainerVC:(id)headerContainerVC {
    self->_headerContainerVC = headerContainerVC;
    return;
}

// [0x0bbad8..0x0bbaec]
- (id)myProfileVC {
    return self->_myProfileVC;
}

// [0x0bbaec..0x0bbaf0]
- (void)setMyProfileVC:(id)myProfileVC {
    self->_myProfileVC = myProfileVC;
    return;
}

// [0x0bbaf0..0x0bbb04]
- (id)myBaseHeaderCell {
    return self->_myBaseHeaderCell;
}

// [0x0bbb04..0x0bbb08]
- (void)setMyBaseHeaderCell:(id)myBaseHeaderCell {
    self->_myBaseHeaderCell = myBaseHeaderCell;
    return;
}

// [0x0bbb08..0x0bbb1c]
- (id)cachedSideBarEntranceView {
    return self->_cachedSideBarEntranceView;
}

// [0x0bbb1c..0x0bbb20]
- (void)setCachedSideBarEntranceView:(id)cachedSideBarEntranceView {
    self->_cachedSideBarEntranceView = cachedSideBarEntranceView;
    return;
}

// [0x0bbb20..0x0bbb34]
- (id)addFriendItemController {
    return self->_addFriendItemController;
}

// [0x0bbb34..0x0bbb38]
- (void)setAddFriendItemController:(id)addFriendItemController {
    self->_addFriendItemController = addFriendItemController;
    return;
}

// [0x0bbb38..0x0bbb4c]
- (id)visitorItemController {
    return self->_visitorItemController;
}

// [0x0bbb4c..0x0bbb50]
- (void)setVisitorItemController:(id)visitorItemController {
    self->_visitorItemController = visitorItemController;
    return;
}

// [0x0bbb50..0x0bbb64]
- (id)searchItemController {
    return self->_searchItemController;
}

// [0x0bbb64..0x0bbb68]
- (void)setSearchItemController:(id)searchItemController {
    self->_searchItemController = searchItemController;
    return;
}

// [0x0bbb68..0x0bbb7c]
- (id)moreFuncItemController {
    return self->_moreFuncItemController;
}

// [0x0bbb7c..0x0bbb80]
- (void)setMoreFuncItemController:(id)moreFuncItemController {
    self->_moreFuncItemController = moreFuncItemController;
    return;
}

// [0x0bbb80..0x0bbb94]
- (id)profileSideBarComponent {
    return self->_profileSideBarComponent;
}

// [0x0bbb94..0x0bbb98]
- (void)setProfileSideBarComponent:(id)profileSideBarComponent {
    self->_profileSideBarComponent = profileSideBarComponent;
    return;
}

// [0x0bbb98..0x0bbbac]
- (id)sideBarEntranceAbility {
    return self->_sideBarEntranceAbility;
}

// [0x0bbbac..0x0bbbb0]
- (void)setSideBarEntranceAbility:(id)sideBarEntranceAbility {
    self->_sideBarEntranceAbility = sideBarEntranceAbility;
    return;
}

// [0x0bbbb0..0x0bbbc4]
- (id)socialStatisticSectionController {
    return self->_socialStatisticSectionController;
}

// [0x0bbbc4..0x0bbbc8]
- (void)setSocialStatisticSectionController:(id)socialStatisticSectionController {
    self->_socialStatisticSectionController = socialStatisticSectionController;
    return;
}

// [0x0bbbc8..0x0bbbdc]
- (id)mySocialStatisticView {
    return self->_mySocialStatisticView;
}

// [0x0bbbdc..0x0bbbe0]
- (void)setMySocialStatisticView:(id)mySocialStatisticView {
    self->_mySocialStatisticView = mySocialStatisticView;
    return;
}

// [0x0bbbe0..0x0bbbf4]
- (id)praiseComponent {
    return self->_praiseComponent;
}

// [0x0bbbf4..0x0bbbf8]
- (void)setPraiseComponent:(id)praiseComponent {
    self->_praiseComponent = praiseComponent;
    return;
}

// [0x0bbbf8..0x0bbc0c]
- (id)mutualComponent {
    return self->_mutualComponent;
}

// [0x0bbc0c..0x0bbc10]
- (void)setMutualComponent:(id)mutualComponent {
    self->_mutualComponent = mutualComponent;
    return;
}

// [0x0bbc10..0x0bbc24]
- (id)followComponent {
    return self->_followComponent;
}

// [0x0bbc24..0x0bbc28]
- (void)setFollowComponent:(id)followComponent {
    self->_followComponent = followComponent;
    return;
}

// [0x0bbc28..0x0bbc3c]
- (id)fansComponent {
    return self->_fansComponent;
}

// [0x0bbc3c..0x0bbc40]
- (void)setFansComponent:(id)fansComponent {
    self->_fansComponent = fansComponent;
    return;
}

// [0x0bbc40..0x0bbc54]
- (id)nativeStoryPublishController {
    return self->_nativeStoryPublishController;
}

// [0x0bbc54..0x0bbc58]
- (void)setNativeStoryPublishController:(id)nativeStoryPublishController {
    self->_nativeStoryPublishController = nativeStoryPublishController;
    return;
}

// [0x0bbc58..0x0bbc5c]
- (id)backgroundView {
    return self->_backgroundView;
}

// [0x0bbc5c..0x0bbc78]
- (void)setBackgroundView:(id)backgroundView {
    self->_backgroundView = backgroundView;
    return;
}

// [0x0bbc78..0x0bbc7c]
- (id)topFeatherMist {
    return self->_topFeatherMist;
}

// [0x0bbc7c..0x0bbc98]
- (void)setTopFeatherMist:(id)topFeatherMist {
    self->_topFeatherMist = topFeatherMist;
    return;
}

// [0x0bbc98..0x0bbc9c]
- (id)bottomFeatherMist {
    return self->_bottomFeatherMist;
}

// [0x0bbc9c..0x0bbcb8]
- (void)setBottomFeatherMist:(id)bottomFeatherMist {
    self->_bottomFeatherMist = bottomFeatherMist;
    return;
}

// [0x0bbcb8..0x0bbcbc]
- (id)navBar {
    return self->_navBar;
}

// [0x0bbcbc..0x0bbcd8]
- (void)setNavBar:(id)navBar {
    self->_navBar = navBar;
    return;
}

// [0x0bbcd8..0x0bbcdc]
- (NSInteger)lastAppliedHideMixBarState {
    return self->_lastAppliedHideMixBarState;
}

// [0x0bbcdc..0x0bbce0]
- (void)setLastAppliedHideMixBarState:(NSInteger)lastAppliedHideMixBarState {
    self->_lastAppliedHideMixBarState = lastAppliedHideMixBarState;
    return;
}

// [0x0bbce0..0x0bbce4]
- (id)editorialHeaderView {
    return self->_editorialHeaderView;
}

// [0x0bbce4..0x0bbd00]
- (void)setEditorialHeaderView:(id)editorialHeaderView {
    self->_editorialHeaderView = editorialHeaderView;
    return;
}

// [0x0bbd00..0x0bbd04]
- (id)tabPillBar {
    return self->_tabPillBar;
}

// [0x0bbd04..0x0bbd20]
- (void)setTabPillBar:(id)tabPillBar {
    self->_tabPillBar = tabPillBar;
    return;
}

// [0x0bbd20..0x0bbd24]
- (id)shortcutsView {
    return self->_shortcutsView;
}

// [0x0bbd24..0x0bbd40]
- (void)setShortcutsView:(id)shortcutsView {
    self->_shortcutsView = shortcutsView;
    return;
}

// [0x0bbd40..0x0bbd44]
- (BOOL)profileShortcutsVisible {
    return self->_profileShortcutsVisible;
}

// [0x0bbd44..0x0bbd48]
- (void)setProfileShortcutsVisible:(BOOL)profileShortcutsVisible {
    self->_profileShortcutsVisible = profileShortcutsVisible;
    return;
}

// [0x0bbd48..0x0bbd60]
- (id)allFunctionsCard {
    return self->_allFunctionsCard;
}

// [0x0bbd60..0x0bbd6c]
- (void)setAllFunctionsCard:(id)allFunctionsCard {
    self->_allFunctionsCard = allFunctionsCard;
    return;
}

// [0x0bbd6c..0x0bbd84]
- (id)nativeShortcutsContainer {
    return self->_nativeShortcutsContainer;
}

// [0x0bbd84..0x0bbd90]
- (void)setNativeShortcutsContainer:(id)nativeShortcutsContainer {
    self->_nativeShortcutsContainer = nativeShortcutsContainer;
    return;
}

// [0x0bbd90..0x0bbda4]
- (id)nativeShortcutsPageHost {
    return self->_nativeShortcutsPageHost;
}

// [0x0bbda4..0x0bbda8]
- (void)setNativeShortcutsPageHost:(id)nativeShortcutsPageHost {
    self->_nativeShortcutsPageHost = nativeShortcutsPageHost;
    return;
}

// [0x0bbda8..0x0bbdac]
- (id)shownShortcutModels {
    return self->_shownShortcutModels;
}

// [0x0bbdac..0x0bbdb0]
- (void)setShownShortcutModels:(id)shownShortcutModels {
    self->_shownShortcutModels = shownShortcutModels;
    return;
}

// [0x0bbdb0..0x0bbdb4]
- (id)lastSnapshot {
    return self->_lastSnapshot;
}

// [0x0bbdb4..0x0bbdd0]
- (void)setLastSnapshot:(id)lastSnapshot {
    self->_lastSnapshot = lastSnapshot;
    return;
}

// [0x0bbdd0..0x0bbdd4]
- (BOOL)refreshScheduled {
    return self->_refreshScheduled;
}

// [0x0bbdd4..0x0bbdd8]
- (void)setRefreshScheduled:(BOOL)refreshScheduled {
    self->_refreshScheduled = refreshScheduled;
    return;
}

// [0x0bbdd8..0x0bbde0]
- (double)lastAppliedHeaderHeight {
    return self->_lastAppliedHeaderHeight;
}

// [0x0bbde0..0x0bbde8]
- (void)setLastAppliedHeaderHeight:(double)lastAppliedHeaderHeight {
    self->_lastAppliedHeaderHeight = lastAppliedHeaderHeight;
    return;
}

// [0x0bbde8..0x0bbdf0]
- (CGSize)lastLayoutBoundsSize {
    return self->_lastLayoutBoundsSize;
}

// [0x0bbdf0..0x0bbdf8]
- (void)setLastLayoutBoundsSize:(CGSize)lastLayoutBoundsSize {
    self->_lastLayoutBoundsSize = lastLayoutBoundsSize;
    return;
}

// [0x0bbdf8..0x0bbdfc]
- (id)hookedNavViewClasses {
    return self->_hookedNavViewClasses;
}

// [0x0bbdfc..0x0bbe1c]
- (void)setHookedNavViewClasses:(id)hookedNavViewClasses {
    *(self + 0x128) = hookedNavViewClasses;
    return;
}

// [0x0bbe1c..0x0bbe20]
- (id)hookedPrivateCellClasses {
    return self->_hookedPrivateCellClasses;
}

// [0x0bbe20..0x0bbe40]
- (void)setHookedPrivateCellClasses:(id)hookedPrivateCellClasses {
    *(self + 0x130) = hookedPrivateCellClasses;
    return;
}

// [0x0bbe40..0x0bbe44]
- (id)privateThumbCache {
    return self->_privateThumbCache;
}

// [0x0bbe44..0x0bbe64]
- (void)setPrivateThumbCache:(id)privateThumbCache {
    *(self + 0x138) = privateThumbCache;
    return;
}

// [0x0bbe64..0x0bbe68]
- (NSInteger)pendingSelectedTabIndex {
    return self->_pendingSelectedTabIndex;
}

// [0x0bbe68..0x0bbe70]
- (void)setPendingSelectedTabIndex:(NSInteger)pendingSelectedTabIndex {
    self->_pendingSelectedTabIndex = pendingSelectedTabIndex;
    return;
}

// [0x0bbe70..0x0bbe78]
- (double)pendingSelectedTabUntil {
    return self->_pendingSelectedTabUntil;
}

// [0x0bbe78..0x0bbe80]
- (void)setPendingSelectedTabUntil:(double)pendingSelectedTabUntil {
    self->_pendingSelectedTabUntil = pendingSelectedTabUntil;
    return;
}

// [0x0bbe80..0x0bbe98]
- (id)mappedProfileTabList {
    return self->_mappedProfileTabList;
}

// [0x0bbe98..0x0bbea4]
- (void)setMappedProfileTabList:(id)mappedProfileTabList {
    self->_mappedProfileTabList = mappedProfileTabList;
    return;
}

// [0x0bbea4..0x0bbea8]
- (id)nativeProfileTabTypes {
    return self->_nativeProfileTabTypes;
}

// [0x0bbea8..0x0bbeb0]
- (void)setNativeProfileTabTypes:(id)nativeProfileTabTypes {
    self->_nativeProfileTabTypes = nativeProfileTabTypes;
    return;
}

// [0x0bbeb0..0x0bbeb4]
- (id)visibleProfileTabTypes {
    return self->_visibleProfileTabTypes;
}

// [0x0bbeb4..0x0bbebc]
- (void)setVisibleProfileTabTypes:(id)visibleProfileTabTypes {
    self->_visibleProfileTabTypes = visibleProfileTabTypes;
    return;
}

// [0x0bbebc..0x0bbec0]
- (id)lastResolvedTabTitleSignature {
    return self->_lastResolvedTabTitleSignature;
}

// [0x0bbec0..0x0bbec8]
- (void)setLastResolvedTabTitleSignature:(id)lastResolvedTabTitleSignature {
    self->_lastResolvedTabTitleSignature = lastResolvedTabTitleSignature;
    return;
}

// [0x0bbec8..0x0bbee0]
- (id)filteredProfilePager {
    return self->_filteredProfilePager;
}

// [0x0bbee0..0x0bbee4]
- (void)setFilteredProfilePager:(id)filteredProfilePager {
    self->_filteredProfilePager = filteredProfilePager;
    return;
}

// [0x0bbee4..0x0bbeec]
- (id)profileTabSwipeLeft {
    return self->_profileTabSwipeLeft;
}

// [0x0bbeec..0x0bbf0c]
- (void)setProfileTabSwipeLeft:(id)profileTabSwipeLeft {
    *(self + 0x178) = profileTabSwipeLeft;
    return;
}

// [0x0bbf0c..0x0bbf14]
- (id)profileTabSwipeRight {
    return self->_profileTabSwipeRight;
}

// [0x0bbf14..0x0bbf34]
- (void)setProfileTabSwipeRight:(id)profileTabSwipeRight {
    *(self + 0x180) = profileTabSwipeRight;
    return;
}

// [0x0bbf34..0x0bbf38]
- (BOOL)profilePagerPanWasEnabled {
    return self->_profilePagerPanWasEnabled;
}

// [0x0bbf38..0x0bbf3c]
- (void)setProfilePagerPanWasEnabled:(BOOL)profilePagerPanWasEnabled {
    self->_profilePagerPanWasEnabled = profilePagerPanWasEnabled;
    return;
}

// [0x0bbf3c..0x0bbf40]
- (BOOL)didAutoJumpFromHiddenProfileTab {
    return self->_didAutoJumpFromHiddenProfileTab;
}

// [0x0bbf40..0x0bbf44]
- (void)setDidAutoJumpFromHiddenProfileTab:(BOOL)didAutoJumpFromHiddenProfileTab {
    self->_didAutoJumpFromHiddenProfileTab = didAutoJumpFromHiddenProfileTab;
    return;
}

// [0x0bbf44..0x0bbf4c]
- (double)coldStartMergedTabGuardUntil {
    return self->_coldStartMergedTabGuardUntil;
}

// [0x0bbf4c..0x0bbf54]
- (void)setColdStartMergedTabGuardUntil:(double)coldStartMergedTabGuardUntil {
    self->_coldStartMergedTabGuardUntil = coldStartMergedTabGuardUntil;
    return;
}

// [0x0bbf54..0x0bbf58]
- (BOOL)didHydrateColdStartMergedTab {
    return self->_didHydrateColdStartMergedTab;
}

// [0x0bbf58..0x0bbf5c]
- (void)setDidHydrateColdStartMergedTab:(BOOL)didHydrateColdStartMergedTab {
    self->_didHydrateColdStartMergedTab = didHydrateColdStartMergedTab;
    return;
}

// [0x0bbf5c..0x0bbf60]
- (id)maskedExternalThemeBgViews {
    return self->_maskedExternalThemeBgViews;
}

// [0x0bbf60..0x0bbf80]
- (void)setMaskedExternalThemeBgViews:(id)maskedExternalThemeBgViews {
    *(self + 0x190) = maskedExternalThemeBgViews;
    return;
}

// [0x0bbf80..0x0bbf84]
- (id)lastLoggedExternalProfileBgSignature {
    return self->_lastLoggedExternalProfileBgSignature;
}

// [0x0bbf84..0x0bbf8c]
- (void)setLastLoggedExternalProfileBgSignature:(id)lastLoggedExternalProfileBgSignature {
    self->_lastLoggedExternalProfileBgSignature = lastLoggedExternalProfileBgSignature;
    return;
}

// [0x0bbf8c..0x0bc090]
- (void).cxx_destruct {
    // Compiler-synthesized ARC ivar destructor (.cxx_destruct)
    return;
}

// [0x0c162c..0x0c1678]
+ (id)shared {
    DYVal r1;
    if (g_data_0x88d048 != -1) goto label_0x0c1660;

label_0x0c1648: ;
    return g_data_0x88d040;

label_0x0c1660: ;
    r1 = DY_SDK_CALL(dispatch_once, 0x88d048, __global_block_0x0c1678);
    goto label_0x0c1648;
    return (id)DYVal();
}

@end
