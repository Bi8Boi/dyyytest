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
    r1 = DYCallSDK(objc_getAssociatedObject, arg0, 0x88bde7, arg2, arg3);
    if (!r1) goto label_0x0ad160;
    r2 = DYCallSDK(objc_setAssociatedObject, arg0, 0x88bde7, 0, 1);

label_0x0ad160: ;
    r3 = DYCallSDK(objc_getAssociatedObject, arg0, 0x88bde3);
    if (!r3) goto label_0x0ad2cc;
    r4 = DYMsg(g_data_0x88d038, @selector(removeObject:), arg0);
    r5 = DYMsg(arg0, @selector(contentView));
    r6 = DYMsg(objc_getClass("NSMutableArray"), @selector(arrayWithObject:), r5);
    r7 = DYMsg(r6, @selector(count));
    if (!r7) goto label_0x0ad28c;
    r8 = DYMsg(r6, @selector(firstObject));
    r9 = DYMsg(r6, @selector(removeObjectAtIndex:), 0);
    r10 = DYCallSDK(objc_getAssociatedObject, r8, 0x88bde6, 0);
    if (!r10) goto label_0x0ad220;
    r11 = DYMsg(r10, @selector(doubleValue));
    r12 = DYMsg(r8, @selector(layer));
    r13 = DYMsg(r12, @selector(setBorderWidth:), d0);
    r14 = DYCallSDK(objc_setAssociatedObject, r8, 0x88bde6, 0, 1);
    r15 = DYMsg(r8, @selector(subviews));
    r16 = DYMsg(r15, @selector(countByEnumeratingWithState:objects:count:), &local_0x0, &local_0x40, 16);
    if (!r16) goto label_0x0ad27c;

label_0x0ad248: ;
    if ((*DYVal(v8)) == @selector(iconOnlyMode)) goto label_0x0ad258;
    r17 = DYCallSDK(objc_enumerationMutation, r15);

label_0x0ad258: ;
    r18 = DYMsg(r6, @selector(addObject:), v8[0]);
    if ((0 + 1) < r16) goto label_0x0ad24c;
    r19 = DYMsg(r15, @selector(countByEnumeratingWithState:objects:count:), &local_0x0, &local_0x40, 16);
    if (r19) goto label_0x0ad248;
    goto label_0x0ad1c0;

label_0x0ad28c: ;
    r20 = DYMsg(r3, @selector(restoreCardLayout));
    r21 = DYCallSDK(objc_getAssociatedObject, arg0, 0x88bde5);
    r22 = DYMsg(r21, @selector(removeFromSuperview));
    r23 = DYCallSDK(objc_setAssociatedObject, arg0, 0x88bde3, 0, 1);
    r24 = DYCallSDK(objc_setAssociatedObject, arg0, 0x88bde5, 0, 1);
    r25 = DYCallSDK(objc_setAssociatedObject, arg0, 0x88bde4, 0, 1);
    if (stack_chk_guard != v8) goto label_0x0ad2e4;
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
    r1 = DYCallSDK(objc_getAssociatedObject, arg0, 0x88bde7, arg2, arg3);
    if (r1) goto label_0x0ad36c;
    r2 = DYMsg(objc_getClass("NSObject"), @selector(new));
    r3 = DYCallSDK(objc_setAssociatedObject, arg0, 0x88bde7, r2, 1);
    *(v29 - 0x28) = /* weak */ arg0;
    r4 = DYCallSDK(dispatch_async, dispatch_main_q, &local_0x8, r2, 1);
    return arg0;

label_0x0ad36c: ;
    return (DYVal)DYVal();
}

// [0x0ad378..0x0ad43c] // Refs: NSNumber
DYVal hook_or_fn_0x0ad378(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9;
    double d0 = 0.0, d8 = 0.0;
    r1 = DYMsg(arg0, @selector(layer));
    r2 = DYMsg(r1, @selector(borderWidth));
    if (d8 <= 0.0) goto label_0x0ad430;
    r3 = DYCallSDK(objc_getAssociatedObject, arg0, 0x88bde6, arg2, arg3);
    if (r3) goto label_0x0ad418;
    r4 = DYMsg(arg0, @selector(layer));
    r5 = DYMsg(r4, @selector(borderWidth));
    r6 = DYMsg(objc_getClass("NSNumber"), @selector(numberWithDouble:), d0);
    r7 = DYCallSDK(objc_setAssociatedObject, arg0, 0x88bde6, r6, 1);

label_0x0ad418: ;
    r8 = DYMsg(arg0, @selector(layer));
    r9 = DYMsg(r8, @selector(setBorderWidth:), 0.0);

label_0x0ad430: ;
    return arg0;
}

// [0x0ad43c..0x0ad4ac]
DYVal hook_or_fn_0x0ad43c(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4;
    if (!*(arg0 + 0x28)) goto label_0x0ad4a0;
    r1 = DYCallSDK(objc_getAssociatedObject, *(arg0 + 0x28), 0x88bde7, arg2, arg3);
    if (r1 != arg0[0x20]) goto label_0x0ad4a0;
    r2 = DYCallSDK(objc_setAssociatedObject, *(arg0 + 0x28), 0x88bde7, 0, 1);
    r3 = DYMsg(*(arg0 + 0x28), @selector(window));
    if (!r3) goto label_0x0ad4a0;
    r4 = hook_or_fn_0x0ac2e8(*(arg0 + 0x28), 0, 0, 1);

label_0x0ad4a0: ;
    return *(arg0 + 0x28);
}

// [0x0ad4ac..0x0ad4b4]
DYVal hook_or_fn_0x0ad4ac(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    return DYMsg(arg0[0x20], @selector(refreshVisibleCells));
}

// [0x0bc090..0x0bc1a4] // Refs: NSArray, NSCharacterSet, TKKSRuntime
DYVal hook_or_fn_0x0bc090(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8;
    DYVal local_0x0, local_0x48, local_0x50;
    DYVal stack_chk_guard, v8;
    r1 = DYMsg(@[@"title", @"selectedTitle", @"backupTitle", @"tabShowName", @"name"], @selector(countByEnumeratingWithState:objects:count:), &local_0x0, &local_0x50, 16);
    if (!r1) goto label_0x0bc184;

label_0x0bc0d4: ;
    if ((*DYVal(v8)) == (*stack_chk_guard)) goto label_0x0bc0ec;
    r2 = DYCallSDK(objc_enumerationMutation, @[@"title", @"selectedTitle", @"backupTitle", @"tabShowName", @"name"]);

label_0x0bc0ec: ;
    r3 = DYMsg(objc_getClass("NSArray"), @selector(arrayWithObjects:count:), &local_0x48, 1);
    r4 = DYMsg(objc_getClass("TKKSRuntime"), @selector(safeStringFrom:selectors:), arg0, r3);
    r5 = DYMsg(objc_getClass("NSCharacterSet"), @selector(whitespaceAndNewlineCharacterSet));
    r6 = DYMsg(r4, @selector(stringByTrimmingCharactersInSet:), r5);
    r7 = DYMsg(r6, @selector(length));
    if (r7) goto label_0x0bc188;
    if ((0 + 1) < r1) goto label_0x0bc0d8;
    r8 = DYMsg(@[@"title", @"selectedTitle", @"backupTitle", @"tabShowName", @"name"], @selector(countByEnumeratingWithState:objects:count:), &local_0x0, &local_0x50, 16);
    if (r8) goto label_0x0bc0d4;

label_0x0bc184: ;
    if (stack_chk_guard != v8) goto label_0x0bc1a0;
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
    r1 = DYCallSDK(objc_getAssociatedObject, arg0, g_data_0x88a3f8, v30, arg3);
    if (!arg1) goto label_0x0bc31c;
    if (r1) goto label_0x0bc298;
    r2 = DYMsg(objc_getClass("CALayer"), @selector(layer));
    r3 = DYMsg(arg0, @selector(layer));
    r4 = DYMsg(r3, @selector(mask));
    if (r4) goto label_0x0bc240;
    r5 = DYMsg(objc_getClass("NSNull"), @selector(null));

label_0x0bc240: ;
    r6 = DYMsg(arg0, @selector(isUserInteractionEnabled));
    r7 = DYMsg(objc_getClass("NSNumber"), @selector(numberWithBool:), r6);
    r8 = DYMsg(objc_getClass("NSArray"), @selector(arrayWithObjects:count:), &local_0x0, 3);
    if (r4) goto label_0x0bc284;
    r9 = DYCallSDK(objc_setAssociatedObject, arg0, g_data_0x88a3f8, r8, 1);

label_0x0bc298: ;
    r10 = DYMsg(arg0, @selector(layer));
    r11 = DYMsg(r10, @selector(mask));
    r12 = DYMsg(r8, @selector(objectAtIndexedSubscript:), 0);
    if (r11 == r12) goto label_0x0bc30c;
    r13 = DYMsg(r8, @selector(objectAtIndexedSubscript:), 0);
    r14 = DYMsg(arg0, @selector(layer));
    r15 = DYMsg(r14, @selector(setMask:), r13);
    r16 = DYMsg(arg0, @selector(isUserInteractionEnabled));
    if (!r16) goto label_0x0bc408;
    r17 = DYMsg(arg0, @selector(setUserInteractionEnabled:), 0);
    goto label_0x0bc408;

label_0x0bc31c: ;
    if (!r8) goto label_0x0bc408;
    r18 = DYMsg(arg0, @selector(layer));
    r19 = DYMsg(r18, @selector(mask));
    r20 = DYMsg(r8, @selector(objectAtIndexedSubscript:), 0);
    if (r19 != r20) goto label_0x0bc3e4;
    r21 = DYMsg(r8, @selector(objectAtIndexedSubscript:), 1);
    r22 = DYMsg(objc_getClass("NSNull"), @selector(null));
    if (r21 == r22) goto label_0x0bc3b0;
    r23 = DYMsg(r8, @selector(objectAtIndexedSubscript:), 1);
    goto label_0x0bc3b4;

label_0x0bc3b0: ;

label_0x0bc3b4: ;
    r24 = DYMsg(arg0, @selector(layer));
    r25 = DYMsg(r24, @selector(setMask:), 0);
    if (r21 == r22) goto label_0x0bc3dc;
    r26 = DYMsg(r8, @selector(objectAtIndexedSubscript:), 2);
    r27 = DYMsg(r26, @selector(boolValue));
    r28 = DYMsg(arg0, @selector(setUserInteractionEnabled:), r27);
    r29 = DYCallSDK(objc_setAssociatedObject, arg0, g_data_0x88a3f8, 0, 1);
    if (stack_chk_guard != stack_chk_guard) goto label_0x0bc420;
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
    r1 = DYMsg(*(arg0 + 0x20), @selector(didHydrateColdStartMergedTab));
    if (!(r1 & 1)) goto label_0x0bc45c;
    goto label_0x0bc49c;

label_0x0bc45c: ;
    r2 = DYCallSDK(CACurrentMediaTime);
    r3 = DYMsg(*(arg0 + 0x20), @selector(coldStartMergedTabGuardUntil));
    if (d8 <= d9) goto label_0x0bc4a8;
    r4 = DYMsg(*(arg0 + 0x20), @selector(refreshActiveMergedTabIfNeededWithLanding:reason:), 1, @"autoJump-0.28s");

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
    r1 = DYMsg(*(arg0 + 0x20), @selector(didHydrateColdStartMergedTab));
    if (!(r1 & 1)) goto label_0x0bc4e8;
    goto label_0x0bc528;

label_0x0bc4e8: ;
    r2 = DYCallSDK(CACurrentMediaTime);
    r3 = DYMsg(*(arg0 + 0x20), @selector(coldStartMergedTabGuardUntil));
    if (d8 <= d9) goto label_0x0bc534;
    r4 = DYMsg(*(arg0 + 0x20), @selector(refreshActiveMergedTabIfNeededWithLanding:reason:), 1, @"autoJump-0.85s");

label_0x0bc528: ;
    return *(arg0 + 0x20);

label_0x0bc534: ;
    return v0;
}

// [0x0bc53c..0x0bc660] // Refs: TKKSRuntime
DYVal hook_or_fn_0x0bc53c(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9;
    if (!arg0) goto label_0x0bc5a8;
    r1 = DYMsg(arg0, @selector(class));
    r2 = DYCallSDK(NSStringFromClass, r1, arg1, arg2, arg3);
    r3 = DYMsg(r2, @selector(isEqualToString:), @"AWEUserDetailViewControllerV2");
    if ((r3 & 1)) goto label_0x0bc58c;
    r4 = DYMsg(r2, @selector(isEqualToString:), @"AWEUserDetailViewController");
    if (!r4) goto label_0x0bc638;
    r5 = DYMsg(objc_getClass("TKKSRuntime"), @selector(safeBoolFrom:selectors:defaultValue:), arg0, @[@"isCurrentUser", @"isCurrentUserProfilePage", @"isMine"], 0);
    if (!(r5 & 1)) goto label_0x0bc5b0;
    goto label_0x0bc64c;

label_0x0bc5a8: ;
    goto label_0x0bc650;

label_0x0bc5b0: ;
    r6 = DYMsg(DYVal(0)[0xf60], @selector(safeObjectFrom:selectors:), arg0, @[@"pageContext", @"profileContext"]);
    if (!r6) goto label_0x0bc5f4;
    r7 = DYMsg(DYVal(0)[0xf60], @selector(safeBoolFrom:selectors:defaultValue:), r6, @[@"isCurrentUser", @"isCurrentUserProfilePage", @"isMine"], 0);
    if (!(r7 & 1)) goto label_0x0bc5f4;
    goto label_0x0bc648;

label_0x0bc5f4: ;
    r8 = DYMsg(DYVal(1)[0xf60], @selector(safeObjectFrom:selectors:), arg0, @[@"getUserModel", @"userModel", @"user"]);
    if (!r8) goto label_0x0bc640;
    r9 = DYMsg(DYVal(1)[0xf60], @selector(safeBoolFrom:selectors:defaultValue:), r8, @[@"isMe", @"isCurrentUser"], 0);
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
    r1 = DYMsg(arg0, @selector(isHidden));
    if ((r1 & 1)) goto label_0x0bcfe0;
    r2 = DYMsg(arg0, @selector(alpha));
    if (d0 > 0.02) goto label_0x0bcfe0;
    r3 = DYMsg(arg0, @selector(tag));
    if (r3 == (0xbdf75 + 1)) goto label_0x0bcfe0;
    r4 = DYMsg(arg0, @selector(tag));
    if (r4 == 0xbdf75) goto label_0x0bcfe0;
    r5 = DYMsg(arg0, @selector(tag));
    if (r5 == (0xbdf75 + 2)) goto label_0x0bcfe0;
    r6 = DYMsg(arg0, @selector(tag));
    if (r6 == (0xbdf75 + 3)) goto label_0x0bcfe0;
    r7 = DYMsg(arg0, @selector(tag));
    if (r7 == (0xbdf75 + 4)) goto label_0x0bcfe0;
    r8 = DYMsg(arg0, @selector(tag));
    if (r8 <= 0xe22c9) goto label_0x0bc718;
    r9 = DYMsg(arg0, @selector(tag));
    if (r9 < (0xe22c9 + 7)) goto label_0x0bcfe0;
    r10 = DYMsg(objc_getClass("TKKSGlassCardView"), @selector(class));
    r11 = DYCallSDK(objc_opt_isKindOfClass, arg0, r10, arg2, v30);
    if ((r11 & 1)) goto label_0x0bcfe0;
    r12 = DYMsg(arg0, @selector(class));
    r13 = DYCallSDK(NSStringFromClass, r12, r10, arg2, v30);
    r14 = DYMsg(r13, @selector(containsString:), @"PrivateEntranceStackView");
    if ((r14 & 1)) goto label_0x0bcfdc;
    r15 = DYMsg(r13, @selector(containsString:), @"Avatar");
    if ((r15 & 1)) goto label_0x0bcfdc;
    r16 = DYMsg(r13, @selector(isEqualToString:), @"AWEProfileBaseHeaderSegmentCell");
    if ((r16 & 1)) goto label_0x0bcfdc;
    r17 = DYMsg(objc_getClass("UICollectionViewCell"), @selector(class));
    r18 = DYCallSDK(objc_opt_isKindOfClass, arg0, r17, @"AWEProfileBaseHeaderSegmentCell", v30);
    if (!(r18 & 1)) goto label_0x0bc7a0;
    r19 = DYMsg(arg0, @selector(bounds));
    if (d2 <= 80) goto label_0x0bc7a0;
    if (d2 > 180) goto label_0x0bcfdc;
    r20 = DYMsg(objc_getClass("UIColor"), @selector(colorWithRed:green:blue:alpha:), @"AWEProfileBaseHeaderSegmentCell", v30, v4, v5);
    r21 = DYMsg(objc_getClass("UIColor"), @selector(colorWithWhite:alpha:), @"AWEProfileBaseHeaderSegmentCell", v30);
    r22 = DYMsg(objc_getClass("UIColor"), @selector(colorWithWhite:alpha:), @"AWEProfileBaseHeaderSegmentCell", v30);
    r23 = DYMsg(objc_getClass("UILabel"), @selector(class));
    r24 = DYCallSDK(objc_opt_isKindOfClass, arg0, r23, @"AWEProfileBaseHeaderSegmentCell", v30);
    if (!(r24 & 1)) goto label_0x0bc858;
    r25 = DYCallSDK(objc_getAssociatedObject, arg0, g_data_0x88b328, @"AWEProfileBaseHeaderSegmentCell", v30);
    if (!r25) goto label_0x0bc8f0;
    goto label_0x0bc904;
    r26 = DYMsg(objc_getClass("UIButton"), @selector(class));
    r27 = DYCallSDK(objc_opt_isKindOfClass, arg0, r26, @"AWEProfileBaseHeaderSegmentCell", v30);
    if (!(r27 & 1)) goto label_0x0bc8b8;
    r28 = DYCallSDK(objc_getAssociatedObject, arg0, g_data_0x88b328, @"AWEProfileBaseHeaderSegmentCell", v30);
    r29 = DYCallSDK(objc_getAssociatedObject, arg0, g_data_0x88b330, @"AWEProfileBaseHeaderSegmentCell", v30);
    if (!r28) goto label_0x0bcb84;
    goto label_0x0bcb98;
    r30 = DYMsg(objc_getClass("UIImageView"), @selector(class));
    r31 = DYCallSDK(objc_opt_isKindOfClass, arg0, r30, @"AWEProfileBaseHeaderSegmentCell", v30);
    if (!(r31 & 1)) goto label_0x0bcf68;
    r32 = DYMsg(arg0, @selector(bounds));
    if (0.24 <= 0.5) goto label_0x0bcce0;
    r33 = DYMsg(arg0, @selector(bounds));
    if (0.88 <= 0.5) goto label_0x0bcce0;
    r34 = DYMsg(arg0, @selector(bounds));
    goto label_0x0bcd00;

label_0x0bc8f0: ;
    r35 = DYMsg(arg0, @selector(textColor));
    r36 = DYMsg(arg0, @selector(traitCollection));
    r37 = DYMsg(r35, @selector(resolvedColorWithTraitCollection:), r36);
    r38 = hook_or_fn_0x13f7c0(r37, &local_0x88, r36);
    if (!arg1) goto label_0x0bc974;
    if (d1 < 0.3) goto label_0x0bcaa4;
    if (d0 >= 0.7) goto label_0x0bc9a4;
    goto label_0x0bcaa4;
    if (0.7 < 0.25) goto label_0x0bcaa4;
    if (d0 > 0.52) goto label_0x0bcaa4;
    if (!((0.7 <= 0.65) ? DYVal(0x5c0000 ) : DYVal(v9))) goto label_0x0bcaa4;
    if (r25) goto label_0x0bc9ec;
    r39 = DYMsg(arg0, @selector(textColor));
    if (!r39) goto label_0x0bc9ec;
    r40 = DYMsg(arg0, @selector(textColor));
    r41 = DYCallSDK(objc_setAssociatedObject, arg0, g_data_0x88b328, r40, 1);

label_0x0bc9ec: ;
    r42 = DYMsg(arg0, @selector(textColor));
    r43 = DYMsg(r42, @selector(isEqual:), ((0.7 <= 0.65) ? DYVal(0x5c0000 ) : DYVal(v9)));
    if ((r43 & 1)) goto label_0x0bca10;
    r44 = DYMsg(arg0, @selector(setTextColor:), ((0.7 <= 0.65) ? DYVal(0x5c0000 ) : DYVal(v9)));

label_0x0bca10: ;
    r45 = DYMsg(arg0, @selector(attributedText));
    r46 = DYMsg(r45, @selector(length));
    if (!r46) goto label_0x0bcb6c;
    r47 = DYMsg(arg0, @selector(attributedText));
    r48 = DYMsg(r47, @selector(attribute:atIndex:effectiveRange:), DYVal(NSForegroundColorAttributeName), 0, 0);
    r49 = DYMsg(r48, @selector(isEqual:), ((0.7 <= 0.65) ? DYVal(0x5c0000 ) : DYVal(v9)));
    if ((r49 & 1)) goto label_0x0bca9c;
    r50 = DYMsg(arg0, @selector(attributedText));
    r51 = DYMsg(r50, @selector(mutableCopy));
    r52 = DYMsg(r51, @selector(length));
    r53 = DYMsg(r51, @selector(addAttribute:value:range:), DYVal(NSForegroundColorAttributeName), ((0.7 <= 0.65) ? DYVal(0x5c0000 ) : DYVal(v9)), 0);
    r54 = DYMsg(arg0, @selector(setAttributedText:), r51);
    goto label_0x0bcb6c;

label_0x0bcaa4: ;
    if (!r25) goto label_0x0bcb68;
    r55 = DYMsg(arg0, @selector(textColor));
    r56 = DYMsg(r55, @selector(isEqual:), r25);
    if ((r56 & 1)) goto label_0x0bcad0;
    r57 = DYMsg(arg0, @selector(setTextColor:), r25);

label_0x0bcad0: ;
    r58 = DYMsg(arg0, @selector(attributedText));
    r59 = DYMsg(r58, @selector(length));
    if (!r59) goto label_0x0bcb60;
    r60 = DYMsg(arg0, @selector(attributedText));
    r61 = DYMsg(r60, @selector(attribute:atIndex:effectiveRange:), DYVal(NSForegroundColorAttributeName), 0, 0);
    r62 = DYMsg(r61, @selector(isEqual:), r25);
    if ((r62 & 1)) goto label_0x0bcb5c;
    r63 = DYMsg(arg0, @selector(attributedText));
    r64 = DYMsg(r63, @selector(mutableCopy));
    r65 = DYMsg(r64, @selector(length));
    r66 = DYMsg(r64, @selector(addAttribute:value:range:), DYVal(NSForegroundColorAttributeName), r25, 0);
    r67 = DYMsg(arg0, @selector(setAttributedText:), r64);

label_0x0bcb60: ;
    r68 = DYCallSDK(objc_setAssociatedObject, arg0, r51[0x328], 0, 1);

label_0x0bcb68: ;
    goto label_0x0bcfcc;

label_0x0bcb84: ;
    r69 = DYMsg(arg0, @selector(currentTitleColor));

label_0x0bcb98: ;
    r70 = DYMsg(arg0, @selector(traitCollection));
    r71 = DYMsg(r69, @selector(resolvedColorWithTraitCollection:), r70);
    r72 = hook_or_fn_0x13f7c0(r71, &local_0x88, r70);
    if (!r63) goto label_0x0bcc0c;
    if (d1 < 0.3) goto label_0x0bccac;
    if (d0 >= 0.7) goto label_0x0bcc40;
    goto label_0x0bccac;
    if (0.7 < 0.25) goto label_0x0bccac;
    if (d0 > 0.52) goto label_0x0bccac;
    if (!((0.7 <= 0.65) ? DYVal(0x5c0000 ) : DYVal(v9))) goto label_0x0bccac;
    if (r35) goto label_0x0bcc90;
    r73 = DYMsg(arg0, @selector(currentTitleColor));
    if (!r73) goto label_0x0bcc90;
    r74 = DYMsg(arg0, @selector(currentTitleColor));
    r75 = DYCallSDK(objc_setAssociatedObject, arg0, g_data_0x88b328, r74, 1);

label_0x0bcc90: ;
    r76 = DYMsg(arg0, @selector(setTitleColor:forState:), ((0.7 <= 0.65) ? DYVal(0x5c0000 ) : DYVal(v9)), 0);
    r77 = DYMsg(arg0, @selector(setTitleColor:forState:), ((0.7 <= 0.65) ? DYVal(0x5c0000 ) : DYVal(v9)), 4);
    goto label_0x0bccd0;

label_0x0bccac: ;
    if (!r35) goto label_0x0bcccc;
    r78 = DYMsg(arg0, @selector(setTitleColor:forState:), r35, 0);
    r79 = DYCallSDK(objc_setAssociatedObject, arg0, g_data_0x88b328, 0, 1);

label_0x0bcccc: ;

label_0x0bccd0: ;
    if (!DYVal(NSForegroundColorAttributeName)) goto label_0x0bcdf8;
    goto label_0x0bce0c;

label_0x0bcce0: ;
    r80 = DYMsg(arg0, @selector(image));
    r81 = DYMsg(r80, @selector(size));

label_0x0bcd00: ;
    if (d9 > 0.0) goto label_0x0bcfcc;
    if (d8 > 0.0) goto label_0x0bcfcc;
    r82 = DYMsg(arg0, @selector(image));
    if (!r82) goto label_0x0bcfcc;
    r83 = DYCallSDK(objc_getAssociatedObject, arg0, g_data_0x88b330);
    r84 = DYCallSDK(objc_getAssociatedObject, arg0, g_data_0x88b338);
    r85 = DYMsg(arg0, @selector(image));
    if (!r84) goto label_0x0bcff4;
    if (!r63) goto label_0x0bd014;
    if (r85 == r84) goto label_0x0bcdb0;
    r86 = DYMsg(arg0, @selector(setImage:), r84);

label_0x0bcdb0: ;
    r87 = DYCallSDK(objc_setAssociatedObject, arg0, g_data_0x88b338, 0, 1);
    if (!r83) goto label_0x0bcb74;
    r88 = DYMsg(arg0, @selector(tintColor));
    r89 = DYMsg(r88, @selector(isEqual:), r83);
    if ((r89 & 1)) goto label_0x0bcde8;
    r90 = DYMsg(arg0, @selector(setTintColor:), r83);

label_0x0bcde8: ;
    r91 = DYCallSDK(objc_setAssociatedObject, arg0, g_data_0x88b330, 0, 1);
    goto label_0x0bcb74;

label_0x0bcdf8: ;
    r92 = DYMsg(arg0, @selector(tintColor));
    r93 = DYMsg(arg0, @selector(traitCollection));
    r94 = DYMsg(r92, @selector(resolvedColorWithTraitCollection:), r93);
    r95 = hook_or_fn_0x13f7c0(r94, &local_0x80, r93);
    if (!r63) goto label_0x0bce74;
    if (d1 < 0.3) goto label_0x0bcf08;
    if (d0 >= 0.7) goto label_0x0bce90;
    goto label_0x0bcf08;
    if (0.7 < 0.25) goto label_0x0bcf08;
    if (d0 > 0.52) goto label_0x0bcf08;
    if (!r21) goto label_0x0bcf08;
    if (r89) goto label_0x0bcedc;
    r96 = DYMsg(arg0, @selector(tintColor));
    if (!r96) goto label_0x0bcedc;
    r97 = DYMsg(arg0, @selector(tintColor));
    r98 = DYCallSDK(objc_setAssociatedObject, arg0, g_data_0x88b330, r97, 1);

label_0x0bcedc: ;
    r99 = DYMsg(arg0, @selector(tintColor));
    r100 = DYMsg(r99, @selector(isEqual:), r21);
    if ((r100 & 1)) goto label_0x0bcf44;
    r101 = DYMsg(arg0, @selector(setTintColor:), r21);
    goto label_0x0bcf44;

label_0x0bcf08: ;
    if (!r89) goto label_0x0bcf40;
    r102 = DYMsg(arg0, @selector(tintColor));
    r103 = DYMsg(r102, @selector(isEqual:), r89);
    if ((r103 & 1)) goto label_0x0bcf34;
    r104 = DYMsg(arg0, @selector(setTintColor:), r89);

label_0x0bcf34: ;
    r105 = DYCallSDK(objc_setAssociatedObject, arg0, g_data_0x88b330, 0, 1);

label_0x0bcf40: ;

label_0x0bcf68: ;
    if (!r83) goto label_0x0bcfd0;
    r106 = DYMsg(arg0, @selector(subviews));
    r107 = DYMsg(r106, @selector(countByEnumeratingWithState:objects:count:), &local_0x40, &local_0x90, 16);
    if (!r107) goto label_0x0bcfcc;

label_0x0bcf94: ;
    if ((*DYVal(v8)) == (*DYVal(v8))) goto label_0x0bcfa4;
    r108 = DYCallSDK(objc_enumerationMutation, r106);
    r109 = hook_or_fn_0x0bc660((*DYVal(v8))[0], r63, (r83 - 1));
    if ((0 + 1) < r107) goto label_0x0bcf98;
    r110 = DYMsg(r106, @selector(countByEnumeratingWithState:objects:count:), &local_0x40, &local_0x90, 16);
    if (r110) goto label_0x0bcf94;
    if (stack_chk_guard != (*DYVal(v8))) goto label_0x0bd13c;
    return arg0;

label_0x0bcff4: ;
    r111 = DYMsg(v0, @selector(renderingMode));
    if (r111 != 2) goto label_0x0bd080;
    if (!(0 + 1)) goto label_0x0bd140;
    goto label_0x0bd154;

label_0x0bd014: ;
    r112 = DYMsg(v0, @selector(renderingMode));
    if (r112 == 2) goto label_0x0bd054;
    r113 = DYMsg(arg0, @selector(image));
    r114 = DYMsg(r113, @selector(imageWithRenderingMode:), 2);
    r115 = DYMsg(arg0, @selector(setImage:), r114);

label_0x0bd054: ;
    r116 = DYMsg(arg0, @selector(tintColor));
    r117 = DYMsg(r116, @selector(isEqual:), r22);
    if ((r117 & 1)) goto label_0x0bcb74;
    r118 = DYMsg(arg0, @selector(setTintColor:), r22);
    goto label_0x0bcb74;

label_0x0bd080: ;
    if (d9 > 24) goto label_0x0bcb74;
    if (r63) goto label_0x0bcb74;
    if (d8 > 24) goto label_0x0bcb74;
    r119 = DYMsg(arg0, @selector(image));
    r120 = DYCallSDK(objc_setAssociatedObject, arg0, g_data_0x88b338, r119, 1);
    if ((0 + 1)) goto label_0x0bd100;
    r121 = DYMsg(arg0, @selector(tintColor));
    if (!r121) goto label_0x0bd100;
    r122 = DYMsg(arg0, @selector(tintColor));
    r123 = DYCallSDK(objc_setAssociatedObject, arg0, g_data_0x88b330, r122, 1);

label_0x0bd100: ;
    r124 = DYMsg(arg0, @selector(image));
    r125 = DYMsg(r124, @selector(imageWithRenderingMode:), 2);
    r126 = DYMsg(arg0, @selector(setImage:), r125);
    r127 = DYMsg(arg0, @selector(setTintColor:), r22);
    goto label_0x0bd29c;

label_0x0bd13c: ;

label_0x0bd140: ;
    r128 = DYMsg(arg0, @selector(tintColor));
    r129 = DYMsg(arg0, @selector(traitCollection));
    r130 = DYMsg(r128, @selector(resolvedColorWithTraitCollection:), r129);
    r131 = hook_or_fn_0x13f7c0(r130, &local_0x88, r129);
    if (!r63) goto label_0x0bd1c0;
    if (d1 < 0.3) goto label_0x0bd254;
    if (d0 >= 0.7) goto label_0x0bd1dc;
    goto label_0x0bd254;
    if (0.7 < 0.25) goto label_0x0bd254;
    if (d0 > 0.52) goto label_0x0bd254;
    if (!r21) goto label_0x0bd254;
    if ((0 + 1)) goto label_0x0bd228;
    r132 = DYMsg(arg0, @selector(tintColor));
    if (!r132) goto label_0x0bd228;
    r133 = DYMsg(arg0, @selector(tintColor));
    r134 = DYCallSDK(objc_setAssociatedObject, arg0, g_data_0x88b330, r133, 1);

label_0x0bd228: ;
    r135 = DYMsg(arg0, @selector(tintColor));
    r136 = DYMsg(r135, @selector(isEqual:), r21);
    if ((r136 & 1)) goto label_0x0bd290;
    r137 = DYMsg(arg0, @selector(setTintColor:), r21);
    goto label_0x0bd290;

label_0x0bd254: ;
    if (!(0 + 1)) goto label_0x0bd28c;
    r138 = DYMsg(arg0, @selector(tintColor));
    r139 = DYMsg(r138, @selector(isEqual:), (0 + 1));
    if ((r139 & 1)) goto label_0x0bd280;
    r140 = DYMsg(arg0, @selector(setTintColor:), (0 + 1));

label_0x0bd280: ;
    r141 = DYCallSDK(objc_setAssociatedObject, arg0, g_data_0x88b330, 0, 1);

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
    r1 = DYMsg(arg0, @selector(layer));
    r2 = DYMsg(r1, @selector(mask));
    if (!arg1) goto label_0x0bd45c;
    if (!r2) goto label_0x0bd314;
    r3 = DYCallSDK(objc_getAssociatedObject, r2, g_data_0x88b318, v30, arg3);
    r4 = DYMsg(r3, @selector(boolValue));
    if ((r4 & 1)) goto label_0x0bd428;

label_0x0bd314: ;
    r5 = DYCallSDK(objc_getAssociatedObject, arg0, g_data_0x88b320);
    if (r5) goto label_0x0bd3e0;
    r6 = DYMsg(arg0, @selector(isHidden));
    r7 = DYMsg(objc_getClass("NSNumber"), @selector(numberWithBool:), r6);
    r8 = DYMsg(arg0, @selector(alpha));
    r9 = DYMsg(objc_getClass("NSNumber"), @selector(numberWithDouble:), d0);
    r10 = DYMsg(arg0, @selector(isUserInteractionEnabled));
    r11 = DYMsg(objc_getClass("NSNumber"), @selector(numberWithBool:), r10);
    r12 = DYMsg(objc_getClass("NSDictionary"), @selector(dictionaryWithObjects:forKeys:count:), &local_0x20, &local_0x8, 3);
    r13 = DYCallSDK(objc_setAssociatedObject, arg0, g_data_0x88b320, r12, 1);

label_0x0bd3e0: ;
    r14 = DYMsg(objc_getClass("CALayer"), @selector(layer));
    r15 = DYMsg(r14, @selector(setFrame:), CGRectMake(d0, d1, d2, d3));
    r16 = DYCallSDK(objc_setAssociatedObject, r14, g_data_0x88b318, kCFBooleanTrue, 1);
    r17 = DYMsg(arg0, @selector(layer));
    r18 = DYMsg(r17, @selector(setMask:), r14);
    r19 = DYMsg(arg0, @selector(isHidden));
    if ((r19 & 1)) goto label_0x0bd434;
    r20 = DYMsg(arg0, @selector(setHidden:), 1);
    r21 = DYMsg(arg0, @selector(alpha));
    if (d0 <= 0.001) goto label_0x0bd44c;
    r22 = DYMsg(arg0, @selector(setAlpha:), 0.0);
    r23 = DYMsg(arg0, @selector(isUserInteractionEnabled));
    if (!r23) goto label_0x0bd580;
    r24 = DYMsg(arg0, @selector(setUserInteractionEnabled:), 0);
    goto label_0x0bd580;

label_0x0bd45c: ;
    if (!r2) goto label_0x0bd550;
    r25 = DYCallSDK(objc_getAssociatedObject, r2, g_data_0x88b318);
    r26 = DYMsg(r25, @selector(boolValue));
    if (!r26) goto label_0x0bd550;
    r27 = DYMsg(arg0, @selector(layer));
    r28 = DYMsg(r27, @selector(setMask:), 0);
    r29 = DYCallSDK(objc_getAssociatedObject, arg0, g_data_0x88b320, 0);
    r30 = DYCallSDK(objc_setAssociatedObject, arg0, g_data_0x88b320, 0, 1);
    r31 = DYMsg(objc_getClass("NSDictionary"), @selector(class));
    r32 = DYCallSDK(objc_opt_isKindOfClass, r29, r31, 0, 1);
    if (!(r32 & 1)) goto label_0x0bd540;
    r33 = DYMsg(r29, @selector(objectForKeyedSubscript:), @"h");
    r34 = DYMsg(r33, @selector(boolValue));
    r35 = DYMsg(arg0, @selector(setHidden:), r34);
    r36 = DYMsg(r29, @selector(objectForKeyedSubscript:), @"a");
    r37 = DYMsg(r36, @selector(doubleValue));
    r38 = DYMsg(arg0, @selector(setAlpha:), d0);
    r39 = DYMsg(r29, @selector(objectForKeyedSubscript:), @"u");
    r40 = DYMsg(r39, @selector(boolValue));
    r41 = DYMsg(arg0, @selector(setUserInteractionEnabled:), r40);
    goto label_0x0bd54c;
    r42 = DYMsg(arg0, @selector(setHidden:), 0);
    r43 = DYMsg(arg0, @selector(setAlpha:), 1);
    r44 = DYMsg(arg0, @selector(setUserInteractionEnabled:), 1);

label_0x0bd550: ;
    r45 = DYCallSDK(objc_getAssociatedObject, arg0, g_data_0x88b2a0);
    r46 = DYMsg(r45, @selector(boolValue));
    if (!r46) goto label_0x0bd580;
    r47 = DYCallSDK(objc_setAssociatedObject, arg0, g_data_0x88b2a0, 0, 1);
    r48 = DYMsg(arg0, @selector(setAlpha:), 1);
    if (stack_chk_guard != stack_chk_guard) goto label_0x0bd598;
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
    r1 = DYMsg(arg0, @selector(containsString:), @"AWETabContainerSectionCell");
    if (!(r1 & 1)) goto label_0x0bd5c4;
    goto label_0x0bd5d4;

label_0x0bd5c4: ;
    r2 = DYMsg(arg0, @selector(containsString:), @"AWETabContentItemContainerCell");
    return r2;

label_0x0bd5d4: ;
    return (DYVal)DYVal();
}

// [0x0bd5e4..0x0bd63c]
DYVal hook_or_fn_0x0bd5e4(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2;
    double d0 = 0.0;
    if (!arg0) goto label_0x0bd60c;
    r1 = DYMsg(arg0, @selector(isLightBackdrop));
    if (!(r1 & 1)) goto label_0x0bd614;
    goto label_0x0bd62c;

label_0x0bd60c: ;
    goto label_0x0bd62c;

label_0x0bd614: ;
    r2 = DYMsg(arg0, @selector(bodyLuminance));
    return (d0 >= 0.35);

label_0x0bd62c: ;
    return (DYVal)DYVal();
}

// [0x0bd63c..0x0bd7bc] // Refs: UICollectionReusableView
DYVal hook_or_fn_0x0bd63c(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12, r13, r14, r15, r16;
    DYVal r17, r18;
    double d3 = 0.0;
    r1 = DYMsg(arg0[0x20], @selector(clearSystemBackgroundAndDecorationsOnRow:), arg0[0x28]);
    if (!(arg0[0x40] & 1)) goto label_0x0bd680;
    r2 = DYMsg(arg0[0x28], @selector(contentView));
    goto label_0x0bd684;
    r3 = DYMsg(arg0[0x20], @selector(clearCardContentBackgroundsInView:depth:), r2, 12);
    if ((arg0[0x41] & 1)) goto label_0x0bd6d4;
    r4 = DYMsg(arg0[0x30], @selector(containsString:), @"Filter");
    if ((r4 & 1)) goto label_0x0bd6d4;
    r5 = DYMsg(arg0[0x30], @selector(containsString:), @"Tag");
    if ((r5 & 1)) goto label_0x0bd6d4;
    r6 = DYMsg(arg0[0x30], @selector(containsString:), @"Category");
    if (!r6) goto label_0x0bd7a4;

label_0x0bd6d4: ;
    r7 = DYMsg(arg0[0x20], @selector(userHomeVC));
    r8 = DYMsg(r7, @selector(viewIfLoaded));
    r9 = DYMsg(arg0[0x28], @selector(superview));
    if (!r9) goto label_0x0bd790;

label_0x0bd718: ;
    if (r9 > r8) goto label_0x0bd790;
    r10 = DYMsg(arg0[0x20], @selector(isInsideTKKSManagedView:), r9);
    if ((r10 & 1)) goto label_0x0bd790;
    r11 = DYMsg(arg0[0x20], @selector(isProtectedProfileMediaView:), r9);
    if ((r11 & 1)) goto label_0x0bd790;
    r12 = DYMsg(r9, @selector(bounds));
    if (d3 <= 88) goto label_0x0bd764;
    r13 = DYMsg(objc_getClass("UICollectionReusableView"), @selector(class));
    r14 = DYCallSDK(objc_opt_isKindOfClass, r9, r13, r9);
    if (!(r14 & 1)) goto label_0x0bd790;

label_0x0bd764: ;
    r15 = DYMsg(arg0[0x20], @selector(lockClearNeutralBgOnView:), r9);
    r16 = DYMsg(r9, @selector(superview));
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
    r1 = DYMsg(arg0, @selector(isHidden));
    if ((r1 & 1)) goto label_0x0bd998;
    r2 = DYMsg(objc_getClass("TKKSGlassCardView"), @selector(class));
    r3 = DYCallSDK(objc_opt_isKindOfClass, arg0, r2, arg2, v30);
    if ((r3 & 1)) goto label_0x0bd998;
    r4 = DYMsg(arg0, @selector(class));
    r5 = DYCallSDK(NSStringFromClass, r4, r2, arg2, v30);
    r6 = DYMsg(r5, @selector(isEqualToString:), @"AWEProfileBaseHeaderSegmentCell");
    if ((r6 & 1)) goto label_0x0bd994;
    r7 = DYMsg(r5, @selector(containsString:), @"PrivateEntranceStackView");
    if ((r7 & 1)) goto label_0x0bd994;
    r8 = DYMsg(objc_getClass("UILabel"), @selector(class));
    r9 = DYCallSDK(objc_opt_isKindOfClass, arg0, r8, @"PrivateEntranceStackView", v30);
    if (!(r9 & 1)) goto label_0x0bd854;
    if (arg1 != 2) goto label_0x0bd8ac;
    r10 = DYMsg(arg0, @selector(layer));
    r11 = DYMsg(r10, @selector(setShadowOpacity:), @"PrivateEntranceStackView");
    goto label_0x0bd988;
    r12 = DYMsg(arg0, @selector(subviews));
    r13 = DYMsg(r12, @selector(countByEnumeratingWithState:objects:count:), &local_0x0, &local_0x48, 16);
    if (!r13) goto label_0x0bd8a4;

label_0x0bd874: ;
    if ((*DYVal(v8)) == @selector(iconOnlyMode)) goto label_0x0bd884;
    r14 = DYCallSDK(objc_enumerationMutation, r12);
    r15 = hook_or_fn_0x0bd7bc((*DYVal(v8))[0], r10, (arg2 - 1));
    if ((0 + 1) < r13) goto label_0x0bd878;
    r16 = DYMsg(r12, @selector(countByEnumeratingWithState:objects:count:), &local_0x0, &local_0x48, 16);
    if (r16) goto label_0x0bd874;

label_0x0bd8a4: ;
    goto label_0x0bd990;
    r17 = DYMsg(objc_getClass("UIColor"), @selector(colorWithRed:green:blue:alpha:), v2, v3, v4, v5);
    r18 = DYMsg(r17, @selector(CGColor));
    r19 = DYMsg(arg0, @selector(layer));
    r20 = DYMsg(r19, @selector(setShadowColor:), r18);
    r21 = DYMsg(arg0, @selector(layer));
    r22 = DYMsg(r21, @selector(setShadowOpacity:), r18);
    r23 = DYMsg(arg0, @selector(layer));
    r24 = DYMsg(r23, @selector(setShadowRadius:), r18);
    r25 = DYMsg(arg0, @selector(layer));
    r26 = DYMsg(r25, @selector(setShadowOffset:), r18);
    r27 = DYMsg(arg0, @selector(layer));
    r28 = DYMsg(r27, @selector(setMasksToBounds:), 0);

label_0x0bd990: ;
    if (stack_chk_guard != v8) goto label_0x0bd9ac;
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
    r1 = DYCallSDK(objc_setAssociatedObject, arg0[0x20], g_data_0x88b2b0, kCFBooleanTrue, 1);
    r2 = DYMsg(arg0[0x20], @selector(setOpaque:), 0);
    r3 = DYMsg(r2, @selector(clearCardContentBackgroundsInView:depth:), 0, 14);
    r4 = DYMsg(arg0[0x28], @selector(userHomeVC));
    r5 = DYMsg(r4, @selector(viewIfLoaded));
    r6 = DYMsg(arg0[0x20], @selector(superview));
    if (!r6) goto label_0x0bda68;

label_0x0bda1c: ;
    if (r6 > r5) goto label_0x0bda68;
    r7 = DYMsg(arg0[0x28], @selector(isInsideTKKSManagedView:), r6);
    if ((r7 & 1)) goto label_0x0bda68;
    r8 = DYMsg(arg0[0x28], @selector(isProtectedProfileMediaView:), r6);
    if ((r8 & 1)) goto label_0x0bda68;
    r9 = DYMsg(arg0[0x28], @selector(lockClearNeutralBgOnView:), r6);
    r10 = DYMsg(r6, @selector(superview));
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
    r1 = DYCallSDK(objc_setAssociatedObject, arg0[0x20], g_data_0x88b2b0, kCFBooleanTrue, 1);
    r2 = DYMsg(objc_getClass("UIColor"), @selector(clearColor));
    r3 = DYMsg(arg0[0x20], @selector(setBackgroundColor:), r2);
    r4 = DYMsg(objc_getClass("UIColor"), @selector(clearColor));
    r5 = DYMsg(r4, @selector(CGColor));
    r6 = DYMsg(arg0[0x20], @selector(layer));
    r7 = DYMsg(r6, @selector(setBackgroundColor:), r5);
    r8 = DYMsg(arg0[0x20], @selector(setOpaque:), 0);
    r9 = DYMsg(objc_getClass("UICollectionView"), @selector(class));
    r10 = DYCallSDK(objc_opt_isKindOfClass, arg0[0x20], r9, 0, 1);
    if (!(r10 & 1)) goto label_0x0bdb90;
    r11 = DYMsg(arg0[0x20], @selector(backgroundView));
    if (!r11) goto label_0x0bdb8c;
    r12 = DYMsg(arg0[0x20], @selector(backgroundView));
    r13 = DYCallSDK(objc_setAssociatedObject, r12, g_data_0x88b2b0, kCFBooleanTrue, 1);
    r14 = DYMsg(objc_getClass("UIColor"), @selector(clearColor));
    r15 = DYMsg(arg0[0x20], @selector(backgroundView));
    r16 = DYMsg(r15, @selector(setBackgroundColor:), r14);
    r17 = DYMsg(arg0[0x20], @selector(backgroundView));
    r18 = DYMsg(r17, @selector(setHidden:), 1);

label_0x0bdb90: ;
    r19 = DYCallSDK(objc_getAssociatedObject, arg0[0x20], g_data_0x88b2f0);
    if (!r19) goto label_0x0bdbc0;
    r20 = DYMsg(r19, @selector(removeFromSuperview));
    r21 = DYCallSDK(objc_setAssociatedObject, arg0[0x20], g_data_0x88b2f0, 0, 1);

label_0x0bdbc0: ;
    r22 = DYMsg(arg0[0x28], @selector(userHomeVC));
    r23 = DYMsg(r22, @selector(viewIfLoaded));
    r24 = DYMsg(arg0[0x20], @selector(superview));
    if (!r24) goto label_0x0bdde4;

label_0x0bdc18: ;
    if (r24 > r23) goto label_0x0bdde4;
    r25 = DYMsg(arg0[0x28], @selector(isInsideTKKSManagedView:), r24);
    if ((r25 & 1)) goto label_0x0bdde4;
    r26 = DYMsg(arg0[0x28], @selector(isProtectedProfileMediaView:), r24);
    if ((r26 & 1)) goto label_0x0bdde4;
    r27 = DYMsg(r24, @selector(bounds));
    if (d3 <= 88) goto label_0x0bdc5c;
    r28 = DYMsg(objc_getClass("UICollectionReusableView"), @selector(class));
    r29 = DYCallSDK(objc_opt_isKindOfClass, r24, r28, r24);
    if (!(r29 & 1)) goto label_0x0bdde4;
    r30 = DYMsg(arg0[0x28], @selector(lockClearNeutralBgOnView:), r24);
    r31 = DYMsg(objc_getClass("UICollectionViewCell"), @selector(class));
    r32 = DYCallSDK(objc_opt_isKindOfClass, r24, r31, r24);
    if ((r32 & 1)) goto label_0x0bdc84;
    r33 = DYMsg(objc_getClass("UICollectionReusableView"), @selector(class));
    r34 = DYCallSDK(objc_opt_isKindOfClass, r24, r33, r24);
    if (!(r34 & 1)) goto label_0x0bdc8c;
    r35 = DYMsg(arg0[0x28], @selector(clearSystemBackgroundAndDecorationsOnRow:), r24);

label_0x0bdc8c: ;
    r36 = DYMsg(r24, @selector(superview));
    if (!r36) goto label_0x0bddc4;
    r37 = DYMsg(r24, @selector(frame));
    r38 = DYCallSDK(CGRectIsEmpty, r37);
    if ((r38 & 1)) goto label_0x0bddc4;
    r39 = DYMsg(r24, @selector(superview));
    r40 = DYMsg(r39, @selector(subviews));
    r41 = DYMsg(r40, @selector(countByEnumeratingWithState:objects:count:), &local_0xa0, (v29 - 0x100), 16);
    if (!r41) goto label_0x0bddb0;

label_0x0bdcf8: ;
    if ((*DYVal(v8)) == (*DYVal(v8))) goto label_0x0bdd08;
    r42 = DYCallSDK(objc_enumerationMutation, r40);

label_0x0bdd08: ;
    if (v8[0] == r24) goto label_0x0bdd98;
    r43 = DYMsg(arg0[0x28], @selector(isInsideTKKSManagedView:), v8[0]);
    if ((r43 & 1)) goto label_0x0bdd98;
    r44 = DYMsg(v8[0], @selector(class));
    r45 = DYCallSDK(NSStringFromClass, r44, v8[0]);
    r46 = DYMsg(r45, @selector(containsString:), @"AWEBaseListSectionBackgroundView");
    if ((r46 & 1)) goto label_0x0bdd50;
    r47 = DYMsg(r45, @selector(containsString:), @"_UISystemBackgroundView");
    if (!r47) goto label_0x0bdd94;
    r48 = DYMsg(v8[0], @selector(frame));
    r49 = DYMsg(r24, @selector(frame));
    r50 = DYCallSDK(CGRectIntersectsRect, r49, @"_UISystemBackgroundView");
    if (!r50) goto label_0x0bdd94;
    r51 = DYCallSDK(objc_setAssociatedObject, v8[0], g_data_0x88b2b0, kCFBooleanTrue, 1);
    r52 = DYMsg(objc_getClass("UIColor"), @selector(clearColor));
    r53 = DYMsg(v8[0], @selector(setBackgroundColor:), r52);
    r54 = DYMsg(v8[0], @selector(setHidden:), 1);
    if ((0 + 1) < r41) goto label_0x0bdcfc;
    r55 = DYMsg(r40, @selector(countByEnumeratingWithState:objects:count:), &local_0xa0, (v29 - 0x100), 16);
    if (r55) goto label_0x0bdcf8;

label_0x0bddc4: ;
    r56 = DYMsg(r24, @selector(superview));
    if (r56) goto label_0x0bdc18;

label_0x0bdde4: ;
    r57 = DYMsg(objc_getClass("UICollectionView"), @selector(class));
    r58 = DYCallSDK(objc_opt_isKindOfClass, arg0[0x20], r57);
    if (!(r58 & 1)) goto label_0x0bdec8;
    r59 = DYMsg(arg0[0x20], @selector(visibleCells));
    r60 = DYMsg(r59, @selector(countByEnumeratingWithState:objects:count:), &local_0x60, &local_0x160, 16);
    if (!r60) goto label_0x0bdebc;

label_0x0bde20: ;
    if ((*DYVal(v8)) == @selector(iconOnlyMode)) goto label_0x0bde30;
    r61 = DYCallSDK(objc_enumerationMutation, r59);

label_0x0bde30: ;
    r62 = DYMsg(arg0[0x28], @selector(clearSystemBackgroundAndDecorationsOnRow:), v8[0]);
    r63 = DYMsg(v8[0], @selector(contentView));
    r64 = DYMsg(arg0[0x28], @selector(clearCardContentBackgroundsInView:depth:), r63, 8);
    r65 = DYMsg(v8[0], @selector(contentView));
    r66 = hook_or_fn_0x0bc660(r65, arg0[0x38], 8, 8);
    r67 = DYMsg(v8[0], @selector(contentView));
    r68 = hook_or_fn_0x0bd7bc(r67, arg0[0x30], 8, 8);
    if ((0 + 1) < r60) goto label_0x0bde24;
    r69 = DYMsg(r59, @selector(countByEnumeratingWithState:objects:count:), &local_0x60, &local_0x160, 16);
    if (r69) goto label_0x0bde20;
    goto label_0x0bdf48;
    r70 = DYMsg(arg0[0x20], @selector(subviews));
    r71 = DYMsg(r70, @selector(countByEnumeratingWithState:objects:count:), &local_0x20, &local_0xe0, 16);
    if (!r71) goto label_0x0bdf48;

label_0x0bdef0: ;

label_0x0bdef4: ;
    if ((*DYVal(v8)) == (*DYVal(v8))) goto label_0x0bdf04;
    r72 = DYCallSDK(objc_enumerationMutation, r70);

label_0x0bdf04: ;
    r73 = DYMsg(arg0[0x28], @selector(clearCardContentBackgroundsInView:depth:), v8[0], 8);
    r74 = hook_or_fn_0x0bc660(v8[0], arg0[0x38], 8, 8);
    r75 = hook_or_fn_0x0bd7bc(v8[0], arg0[0x30], 8, 8);
    if ((0 + 1) < r71) goto label_0x0bdef4;
    r76 = DYMsg(r70, @selector(countByEnumeratingWithState:objects:count:), &local_0x20, &local_0xe0, 16);
    if (r76) goto label_0x0bdef0;
    if (stack_chk_guard != v8) goto label_0x0bdf6c;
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
    r1 = DYMsg(arg0[0x20], @selector(clearSystemBackgroundAndDecorationsOnRow:), arg0[0x28]);
    r2 = DYCallSDK(objc_getAssociatedObject, arg0[0x28], g_data_0x88a328, arg0[0x28], arg3);
    if (!r2) goto label_0x0bdfc4;
    r3 = DYMsg(r2, @selector(removeFromSuperview));
    r4 = DYCallSDK(objc_setAssociatedObject, arg0[0x28], g_data_0x88a328, 0, 1);
    r5 = DYMsg(arg0[0x30], @selector(subviews));
    r6 = DYMsg(r5, @selector(countByEnumeratingWithState:objects:count:), &local_0x0, &local_0x48, 16);
    if (!r6) goto label_0x0be018;

label_0x0bdfe4: ;
    if ((*DYVal(v8)) == (*stack_chk_guard)) goto label_0x0bdff4;
    r7 = DYCallSDK(objc_enumerationMutation, r5);
    r8 = DYMsg(arg0[0x20], @selector(clearCardContentBackgroundsInView:depth:), (*DYVal(v8))[0], 12);
    if ((0 + 1) < r6) goto label_0x0bdfe8;
    r9 = DYMsg(r5, @selector(countByEnumeratingWithState:objects:count:), &local_0x0, &local_0x48, 16);
    if (r9) goto label_0x0bdfe4;
    r10 = hook_or_fn_0x0bc660(arg0[0x30], arg0[0x38], 10, &local_0x48);
    if (stack_chk_guard != (*DYVal(v8))) goto label_0x0be03c;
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
    r1 = DYMsg(objc_getClass("TKKSRuntime"), @selector(safePerformVoid:selectorName:), arg0[0x20], @"p_updateTitleContent");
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
    r1 = DYMsg(objc_getClass("NSNumber"), @selector(numberWithBool:), arg1);
    r2 = DYCallSDK(objc_setAssociatedObject, arg0, g_data_0x88b2e8, r1, 1);
    r3 = DYMsg(objc_getClass("NSNumber"), @selector(numberWithInteger:), arg2);
    r4 = DYCallSDK(objc_setAssociatedObject, arg0, g_data_0x88b2d8, r3, 1);
    r5 = DYMsg(objc_getClass("TKKSRuntime"), @selector(safeObjectFrom:selectors:), arg0, @[@"redDot"]);
    r6 = DYMsg(objc_getClass("TKKSRuntime"), @selector(safeObjectFrom:selectors:), arg0, @[@"label"]);
    r7 = DYMsg(objc_getClass("TKKSRuntime"), @selector(safeObjectFrom:selectors:), arg0, @[@"titleDecorationView"]);
    r8 = DYMsg(arg0, @selector(backgroundColor));
    r9 = DYMsg(objc_getClass("UIColor"), @selector(clearColor));
    if (r8 == r9) goto label_0x0be1b4;
    r10 = DYMsg(objc_getClass("UIColor"), @selector(clearColor));
    r11 = DYMsg(arg0, @selector(setBackgroundColor:), r10);

label_0x0be1b4: ;
    r12 = DYMsg(objc_getClass("UIColor"), @selector(clearColor));
    r13 = DYMsg(r12, @selector(CGColor));
    r14 = DYMsg(arg0, @selector(layer));
    r15 = DYMsg(r14, @selector(setBackgroundColor:), r13);
    r16 = DYMsg(arg0, @selector(layer));
    r17 = DYMsg(r16, @selector(setBorderWidth:), 0.0);
    r18 = DYMsg(objc_getClass("UICollectionViewCell"), @selector(class));
    r19 = DYCallSDK(objc_opt_isKindOfClass, arg0, r18, r13);
    if (!(r19 & 1)) goto label_0x0be22c;
    r20 = DYMsg(arg0, @selector(contentView));
    goto label_0x0be234;

label_0x0be234: ;
    r21 = DYCallSDK(objc_getAssociatedObject, arg0, g_data_0x88b2a8);
    if (r21) goto label_0x0be2a4;
    r22 = DYMsg(DYMsg(objc_getClass("UIView"), @selector(alloc)), @selector(initWithFrame:), CGRectMake(d0, d1, d2, d3));
    r23 = DYMsg(r22, @selector(setUserInteractionEnabled:), 0);
    r24 = DYMsg(r22, @selector(layer));
    r25 = DYMsg(r24, @selector(setCornerCurve:), DYVal(kCACornerCurveContinuous));
    r26 = DYCallSDK(objc_setAssociatedObject, r22, g_data_0x88b2a8, kCFBooleanTrue, 1);
    r27 = DYCallSDK(objc_setAssociatedObject, arg0, g_data_0x88b2a8, r22, 1);

label_0x0be2a4: ;
    r28 = DYMsg(r22, @selector(superview));
    if (r28 == v0) goto label_0x0be2d0;
    r29 = DYMsg(v0, @selector(insertSubview:atIndex:), r22, 0);
    goto label_0x0be310;

label_0x0be2d0: ;
    r30 = DYMsg(v0, @selector(subviews));
    r31 = DYMsg(r30, @selector(firstObject));
    if (r31 == r22) goto label_0x0be310;
    r32 = DYMsg(v0, @selector(sendSubviewToBack:), r22);
    r33 = DYMsg(v0, @selector(subviews));
    r34 = DYMsg(r33, @selector(countByEnumeratingWithState:objects:count:), &local_0xb0, &local_0x170, 16);
    if (!r34) goto label_0x0be524;

label_0x0be340: ;
    if ((*DYVal(v8)) == (*DYVal(v8))) goto label_0x0be354;
    r35 = DYCallSDK(objc_enumerationMutation, r33);

label_0x0be354: ;
    if (v8[0] == r5) goto label_0x0be50c;
    r36 = DYMsg(v8[0], @selector(backgroundColor));
    r37 = DYMsg(objc_getClass("UIColor"), @selector(clearColor));
    if (r36 == r37) goto label_0x0be3bc;
    r38 = DYMsg(objc_getClass("UIColor"), @selector(clearColor));
    r39 = DYMsg(v8[0], @selector(setBackgroundColor:), r38);

label_0x0be3bc: ;
    r40 = DYMsg(objc_getClass("UIColor"), @selector(clearColor));
    r41 = DYMsg(r40, @selector(CGColor));
    r42 = DYMsg(v8[0], @selector(layer));
    r43 = DYMsg(r42, @selector(setBackgroundColor:), r41);
    r44 = DYMsg(v8[0], @selector(layer));
    r45 = DYMsg(r44, @selector(setBorderWidth:), 0.0);
    r46 = DYMsg(v8[0], @selector(subviews));
    r47 = DYMsg(r46, @selector(countByEnumeratingWithState:objects:count:), &local_0x70, &local_0xf0, 16);
    if (!r47) goto label_0x0be500;

label_0x0be438: ;

label_0x0be43c: ;
    if ((*DYVal(v8)) == (*DYVal(v8))) goto label_0x0be44c;
    r48 = DYCallSDK(objc_enumerationMutation, r46);

label_0x0be44c: ;
    if (v8[0] == r5) goto label_0x0be4e8;
    r49 = DYMsg(v8[0], @selector(backgroundColor));
    r50 = DYMsg(objc_getClass("UIColor"), @selector(clearColor));
    if (r49 == r50) goto label_0x0be4b0;
    r51 = DYMsg(objc_getClass("UIColor"), @selector(clearColor));
    r52 = DYMsg(v8[0], @selector(setBackgroundColor:), r51);

label_0x0be4b0: ;
    r53 = DYMsg(objc_getClass("UIColor"), @selector(clearColor));
    r54 = DYMsg(r53, @selector(CGColor));
    r55 = DYMsg(v8[0], @selector(layer));
    r56 = DYMsg(r55, @selector(setBackgroundColor:), r54);
    if ((0 + 1) < r47) goto label_0x0be43c;
    r57 = DYMsg(r46, @selector(countByEnumeratingWithState:objects:count:), &local_0x70, &local_0xf0, 16);
    if (r57) goto label_0x0be438;
    if ((0 + 1) < r54) goto label_0x0be348;
    r58 = DYMsg(r33, @selector(countByEnumeratingWithState:objects:count:), &local_0xb0, &local_0x170, 16);
    if (r58) goto label_0x0be340;
    r59 = DYMsg(objc_getClass("UIView"), @selector(class));
    r60 = DYCallSDK(objc_opt_isKindOfClass, r7, r59, &local_0xb0, &local_0x170);
    if (!(r60 & 1)) goto label_0x0be590;
    r61 = DYMsg(objc_getClass("UIColor"), @selector(clearColor));
    r62 = DYMsg(r7, @selector(setBackgroundColor:), r61);
    r63 = DYMsg(objc_getClass("UIColor"), @selector(clearColor));
    r64 = DYMsg(r63, @selector(CGColor));
    r65 = DYMsg(r7, @selector(layer));
    r66 = DYMsg(r65, @selector(setBackgroundColor:), r64);

label_0x0be590: ;
    r67 = DYMsg(v0, @selector(backgroundColor));
    r68 = DYMsg(objc_getClass("UIColor"), @selector(clearColor));
    if (r67 == r68) goto label_0x0be5e4;
    r69 = DYMsg(objc_getClass("UIColor"), @selector(clearColor));
    r70 = DYMsg(v0, @selector(setBackgroundColor:), r69);

label_0x0be5e4: ;
    r71 = DYMsg(objc_getClass("UIColor"), @selector(clearColor));
    r72 = DYMsg(r71, @selector(CGColor));
    r73 = DYMsg(v0, @selector(layer));
    r74 = DYMsg(r73, @selector(setBackgroundColor:), r72);
    r75 = DYMsg(v0, @selector(layer));
    r76 = DYMsg(r75, @selector(setCornerRadius:), 0.0);
    r77 = DYMsg(v0, @selector(setClipsToBounds:), 0);
    r78 = DYMsg(v0, @selector(bounds));
    r79 = DYCallSDK(CGRectGetWidth, r78, 0);
    r80 = DYMsg(v0, @selector(bounds));
    r81 = DYCallSDK(CGRectGetHeight, r80, 0);
    if (!arg1) goto label_0x0be7a0;
    if (d8 <= 8) goto label_0x0be7a0;
    r82 = DYMsg(r22, @selector(frame));
    r83 = DYCallSDK(CGRectEqualToRect, r82, 0);
    if ((r83 & 1)) goto label_0x0be6d0;
    r84 = DYMsg(r22, @selector(setFrame:), CGRectMake(0.0, 24, 33, d3));

label_0x0be6d0: ;
    r85 = DYMsg(r22, @selector(layer));
    r86 = DYMsg(r85, @selector(cornerRadius));
    if (d11 <= 0.2) goto label_0x0be71c;
    r87 = DYMsg(r22, @selector(layer));
    r88 = DYMsg(r87, @selector(setCornerRadius:), 0.2);
    r89 = DYMsg(objc_getClass("TKKSConfig"), @selector(shared));
    r90 = DYMsg(r89, @selector(textColorForZone:), 4);
    if (!r90) goto label_0x0be7e4;
    r91 = hook_or_fn_0x13f7c0(r90, 0, 4);
    if (arg2 != 2) goto label_0x0be7ec;
    if (0.2 <= 0.72) goto label_0x0be7ec;
    r92 = DYMsg(objc_getClass("UIColor"), @selector(colorWithRed:green:blue:alpha:), 4, v3, v4, v5);
    goto label_0x0be82c;
    r93 = DYMsg(r22, @selector(setHidden:), 1);
    r94 = DYMsg(r22, @selector(layer));
    r95 = DYMsg(r94, @selector(setBorderWidth:), 0.0);
    r96 = DYMsg(r22, @selector(layer));
    r97 = DYMsg(r96, @selector(setShadowOpacity:), 1);
    goto label_0x0be9cc;

label_0x0be7e4: ;

label_0x0be7ec: ;
    r98 = DYMsg(objc_getClass("UIColor"), @selector(colorWithWhite:alpha:), v2, v3);

label_0x0be82c: ;
    r99 = DYMsg(r22, @selector(backgroundColor));
    r100 = DYMsg(r99, @selector(isEqual:), r98);
    if ((r100 & 1)) goto label_0x0be854;
    r101 = DYMsg(r22, @selector(setBackgroundColor:), r98);

label_0x0be854: ;
    r102 = DYMsg(r22, @selector(layer));
    r103 = DYMsg(r102, @selector(setBorderWidth:), 1);
    r104 = DYMsg(objc_getClass("UIColor"), @selector(colorWithWhite:alpha:), v2, v3);
    r105 = DYMsg(r104, @selector(CGColor));
    r106 = DYMsg(r22, @selector(layer));
    r107 = DYMsg(r106, @selector(setBorderColor:), r105);
    if ((arg2 - 1) > 1) goto label_0x0be998;
    r108 = DYMsg(objc_getClass("UIColor"), @selector(colorWithRed:green:blue:alpha:), r105, v3, v4, v5);
    r109 = DYMsg(r108, @selector(CGColor));
    r110 = DYMsg(r22, @selector(layer));
    r111 = DYMsg(r110, @selector(setShadowColor:), r109);
    r112 = DYMsg(r22, @selector(layer));
    r113 = DYMsg(r112, @selector(setShadowOpacity:), r109);
    r114 = DYMsg(r22, @selector(layer));
    r115 = DYMsg(r114, @selector(setShadowRadius:), r109);
    r116 = DYMsg(r22, @selector(layer));
    r117 = DYMsg(r116, @selector(setShadowOffset:), r109);
    goto label_0x0be9b0;

label_0x0be998: ;
    r118 = DYMsg(r22, @selector(layer));
    r119 = DYMsg(r118, @selector(setShadowOpacity:), v2);

label_0x0be9b0: ;
    r120 = DYMsg(r22, @selector(setHidden:), 0);
    if (!(arg1 & 1)) goto label_0x0be9f4;
    r121 = hook_or_fn_0x0bf31c(arg2, 0);
    goto label_0x0bea10;

label_0x0be9f4: ;
    r122 = hook_or_fn_0x0bf29c(arg2);

label_0x0bea10: ;
    r123 = hook_or_fn_0x13eb58(r122, 4);
    r124 = DYMsg(objc_getClass("UILabel"), @selector(class));
    r125 = DYCallSDK(objc_opt_isKindOfClass, r6, r124);
    if (!(r125 & 1)) goto label_0x0bf148;
    r126 = DYMsg(r6, @selector(backgroundColor));
    r127 = DYMsg(objc_getClass("UIColor"), @selector(clearColor));
    if (r126 == r127) goto label_0x0bea88;
    r128 = DYMsg(objc_getClass("UIColor"), @selector(clearColor));
    r129 = DYMsg(r6, @selector(setBackgroundColor:), r128);

label_0x0bea88: ;
    r130 = DYMsg(objc_getClass("UIColor"), @selector(clearColor));
    r131 = DYMsg(r130, @selector(CGColor));
    r132 = DYMsg(r6, @selector(layer));
    r133 = DYMsg(r132, @selector(setBackgroundColor:), r131);
    r134 = DYMsg(r6, @selector(textColor));
    r135 = DYMsg(r134, @selector(isEqual:), r123);
    if ((r135 & 1)) goto label_0x0beae4;
    r136 = DYMsg(r6, @selector(setTextColor:), r123);
    if (!r6) goto label_0x0bec14;
    r137 = DYMsg(objc_getClass("TKKSConfig"), @selector(shared));
    r138 = DYMsg(r137, @selector(hasCustomFont));
    if (!r138) goto label_0x0beb20;
    r139 = DYMsg(r137, @selector(customFontPostScriptName));
    goto label_0x0beb24;

label_0x0beb20: ;
    r140 = DYMsg(r137, @selector(fontScaleForZone:), 4);
    r141 = DYCallSDK(objc_getAssociatedObject, r6, 0x88bdf0, 4);
    if (!r141) goto label_0x0beb5c;

label_0x0beb50: ;
    goto label_0x0bebb0;

label_0x0beb5c: ;
    r142 = DYMsg(r6, @selector(font));
    if (!r142) goto label_0x0beb98;
    r143 = DYMsg(r6, @selector(font));
    r144 = DYCallSDK(objc_setAssociatedObject, r6, 0x88bdf0, r143, 1);
    if (r143) goto label_0x0beb50;

label_0x0beb98: ;
    r145 = DYMsg(r6, @selector(font));
    r146 = hook_or_fn_0x13ec8c(r145, 0);
    if (!1) goto label_0x0bebd0;

label_0x0bebd0: ;
    if (!r146) goto label_0x0bebfc;
    r147 = DYMsg(r6, @selector(font));
    r148 = hook_or_fn_0x13ed68(r147, r146);
    if ((r148 & 1)) goto label_0x0bebfc;
    r149 = DYMsg(r6, @selector(setFont:), r146);
    r150 = DYMsg(r6, @selector(attributedText));
    r151 = DYMsg(r150, @selector(length));
    if (!r151) goto label_0x0bee1c;
    r152 = DYMsg(r6, @selector(attributedText));
    r153 = DYMsg(r152, @selector(attribute:atIndex:effectiveRange:), DYVal(NSForegroundColorAttributeName), 0, 0);
    r154 = DYMsg(r6, @selector(attributedText));
    r155 = DYMsg(r154, @selector(attribute:atIndex:effectiveRange:), DYVal(NSFontAttributeName), 0, 0);
    r156 = DYMsg(r153, @selector(isEqual:), r123);
    r157 = DYMsg(r6, @selector(font));
    if (!r157) goto label_0x0bed54;
    if (!r155) goto label_0x0bed5c;
    r158 = DYMsg(r155, @selector(fontName));
    r159 = DYMsg(r6, @selector(font));
    r160 = DYMsg(r159, @selector(fontName));
    r161 = DYMsg(r158, @selector(isEqualToString:), r160);
    if (!r161) goto label_0x0bed6c;
    r162 = DYMsg(r155, @selector(pointSize));
    r163 = DYMsg(r6, @selector(font));
    r164 = DYMsg(r163, @selector(pointSize));
    goto label_0x0bed70;

label_0x0bed54: ;
    goto label_0x0bed80;
    goto label_0x0bed94;

label_0x0bed6c: ;

label_0x0bed80: ;
    if (!(v8 & 1)) goto label_0x0bee10;

label_0x0bed94: ;
    r165 = DYMsg(r6, @selector(attributedText));
    r166 = DYMsg(r165, @selector(mutableCopy));
    r167 = DYMsg(r166, @selector(length));
    if ((r156 & 1)) goto label_0x0bedd4;
    r168 = DYMsg(r166, @selector(addAttribute:value:range:), DYVal(NSForegroundColorAttributeName), r123, 0);

label_0x0bedd4: ;
    if (!1) goto label_0x0bee00;
    r169 = DYMsg(r6, @selector(font));
    r170 = DYMsg(r166, @selector(addAttribute:value:range:), DYVal(NSFontAttributeName), r169, 0);

label_0x0bee00: ;
    r171 = DYMsg(r6, @selector(setAttributedText:), r166);

label_0x0bee1c: ;
    if (arg2 != 2) goto label_0x0bee44;
    r172 = DYMsg(r6, @selector(layer));
    r173 = DYMsg(r172, @selector(setShadowOpacity:), v2);
    goto label_0x0bef68;

label_0x0bee44: ;
    r174 = DYMsg(objc_getClass("UIColor"), @selector(colorWithRed:green:blue:alpha:), v2, v3, v4, v5);
    r175 = DYMsg(r174, @selector(CGColor));
    r176 = DYMsg(r6, @selector(layer));
    r177 = DYMsg(r176, @selector(setShadowColor:), r175);
    r178 = DYMsg(r6, @selector(layer));
    if (arg2 != 1) goto label_0x0beef0;
    r179 = DYMsg(r178, @selector(setShadowOpacity:), r175);
    goto label_0x0bef1c;

label_0x0beef0: ;
    r180 = DYMsg(r178, @selector(setShadowOpacity:), v2);

label_0x0bef1c: ;
    r181 = DYMsg(r6, @selector(layer));
    r182 = DYMsg(r181, @selector(setShadowRadius:), v2);
    r183 = DYMsg(r6, @selector(layer));
    r184 = DYMsg(r183, @selector(setShadowOffset:), v2);
    r185 = DYMsg(r6, @selector(layer));
    r186 = DYMsg(r185, @selector(setMasksToBounds:), 0);

label_0x0bef68: ;
    r187 = DYMsg(r6, @selector(superview));
    if (!r187) goto label_0x0bf140;
    if (d8 <= 8) goto label_0x0bf144;
    if (d9 <= 8) goto label_0x0bf148;
    r188 = DYMsg(r6, @selector(setTextAlignment:), 1);
    r189 = DYMsg(r6, @selector(superview));
    r190 = DYMsg(v0, @selector(bounds));
    r191 = DYMsg(v0, @selector(convertRect:toView:), r189, v3);
    r192 = DYMsg(objc_getClass("UIView"), @selector(class));
    r193 = DYCallSDK(objc_opt_isKindOfClass, r7, r192, r189);
    if (!(r193 & 1)) goto label_0x0bf02c;
    r194 = DYMsg(r7, @selector(isHidden));
    if ((r194 & 1)) goto label_0x0bf02c;
    r195 = DYMsg(r7, @selector(alpha));
    if (d0 <= 0.02) goto label_0x0bf02c;
    r196 = DYMsg(r7, @selector(frame));
    r197 = DYCallSDK(CGRectGetWidth, r196, r192, r189);
    if (d0 <= 1) goto label_0x0bf02c;
    r198 = DYMsg(r7, @selector(superview));
    if (r198 == r189) goto label_0x0bf1b4;
    r199 = DYCallSDK(CGRectGetWidth, r198, r192, r189);
    r200 = DYCallSDK(CGRectGetHeight, r199, r192, r189);
    r201 = DYMsg(r6, @selector(sizeThatFits:), r189);
    r202 = DYCallSDK(CGRectGetWidth, r201, r192, r189);
    r203 = DYCallSDK(CGRectGetHeight, r202, r192, r189);
    if (d12 <= 4) goto label_0x0bf144;
    r204 = DYCallSDK(CGRectGetMinX, r203, r192, r189);
    r205 = DYCallSDK(CGRectGetWidth, r204, r192, r189);
    r206 = DYCallSDK(CGRectGetMinY, r205, r192, r189);
    r207 = DYCallSDK(CGRectGetHeight, r206, r192, r189);
    r208 = DYMsg(r6, @selector(frame));
    r209 = DYMsg(r6, @selector(frame));
    r210 = DYMsg(r6, @selector(frame));
    r211 = DYCallSDK(CGRectEqualToRect, r210, r192, r189);
    if ((r211 & 1)) goto label_0x0bf10c;
    r212 = DYMsg(r6, @selector(setFrame:), CGRectMake(((((4 - d12) * 0.5) - 2) * 0.5), 0.5, d2, d3));
    r213 = DYMsg(objc_getClass("UIView"), @selector(class));
    r214 = DYCallSDK(objc_opt_isKindOfClass, r5, r213, r189);
    if (!(r214 & 1)) goto label_0x0bf144;
    r215 = DYMsg(r5, @selector(isHidden));
    if ((r215 & 1)) goto label_0x0bf144;
    r216 = DYMsg(r5, @selector(superview));
    if (r216 == r189) goto label_0x0bf180;
    goto label_0x0bf144;

label_0x0bf140: ;
    if (stack_chk_guard != v8) goto label_0x0bf298;
    return arg0;

label_0x0bf180: ;
    if (d10 <= 0.5) goto label_0x0bf144;
    r217 = DYMsg(r5, @selector(frame));
    r218 = DYCallSDK(CGRectOffset, r217);
    r219 = DYMsg(r5, @selector(setFrame:), CGRectMake(0.5, d1, d2, d3));
    goto label_0x0bf144;
    r220 = DYMsg(r6, @selector(frame));
    r221 = DYMsg(r7, @selector(frame));
    r222 = DYCallSDK(CGRectUnion, r221);
    r223 = DYCallSDK(CGRectGetMidX, r222);
    r224 = DYCallSDK(CGRectGetMidX, r223);
    r225 = DYCallSDK(CGRectGetMidY, r224);
    r226 = DYCallSDK(CGRectGetMidY, r225);
    if (((d8 - d10) - (d12 - 0.5)) <= 0.5) goto label_0x0bf144;
    r227 = DYMsg(r6, @selector(frame));
    r228 = DYCallSDK(CGRectOffset, r227);
    r229 = DYMsg(r6, @selector(setFrame:), CGRectMake(((d8 - d10) - (d12 - 0.5)), d1, 0.5, d3));
    r230 = DYMsg(r7, @selector(frame));
    r231 = DYCallSDK(CGRectOffset, r230);
    r232 = DYMsg(r7, @selector(setFrame:), CGRectMake(((d8 - d10) - (d12 - 0.5)), d1, 0.5, d3));
    r233 = DYMsg(objc_getClass("UIView"), @selector(class));
    r234 = DYCallSDK(objc_opt_isKindOfClass, r5, r233);
    if (!(r234 & 1)) goto label_0x0bf144;
    r235 = DYMsg(r5, @selector(isHidden));
    if ((r235 & 1)) goto label_0x0bf144;
    r236 = DYMsg(r5, @selector(superview));
    if (r236 != r189) goto label_0x0bf290;
    r237 = DYMsg(r5, @selector(frame));
    r238 = DYCallSDK(CGRectOffset, r237, r233);
    r239 = DYMsg(r5, @selector(setFrame:), CGRectMake(((d8 - d10) - (d12 - 0.5)), d1, 0.5, d3));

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
    r1 = DYMsg(objc_getClass("UIColor"), @selector(colorWithRed:green:blue:alpha:), arg2, arg3, v4, v5);
    goto label_0x0bf314;

label_0x0bf2f0: ;
    goto label_0x0bf304;

label_0x0bf2fc: ;

label_0x0bf304: ;
    r2 = DYMsg(v0, @selector(colorWithWhite:alpha:), v2, v3);

label_0x0bf314: ;
    return v0;
}

// [0x0bf31c..0x0bf37c] // Refs: UIColor
DYVal hook_or_fn_0x0bf31c(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2;
    DYVal v0, v4, v5;
    if (arg0 != 2) goto label_0x0bf368;
    r1 = DYMsg(objc_getClass("UIColor"), @selector(colorWithRed:green:blue:alpha:), arg2, arg3, v4, v5);
    goto label_0x0bf374;

label_0x0bf368: ;
    r2 = DYMsg(v0, @selector(whiteColor));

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
    r1 = DYMsg(arg0[0x20], @selector(clearSystemBackgroundAndDecorationsOnRow:), arg0[0x28]);
    r2 = DYMsg(arg0[0x28], @selector(layer));
    r3 = DYMsg(r2, @selector(setBorderWidth:), 0.0);
    r4 = DYMsg(arg0[0x28], @selector(contentView));
    r5 = DYMsg(r4, @selector(layer));
    r6 = DYMsg(r5, @selector(setBorderWidth:), 0.0);
    r7 = DYMsg(arg0[0x28], @selector(contentView));
    r8 = DYMsg(r7, @selector(layer));
    r9 = DYMsg(r8, @selector(setCornerRadius:), 0.0);
    r10 = DYMsg(arg0[0x28], @selector(contentView));
    r11 = DYMsg(r10, @selector(setClipsToBounds:), 0);
    r12 = DYMsg(arg0[0x28], @selector(superview));
    if (!r12) goto label_0x0bf5a0;
    r13 = DYMsg(arg0[0x28], @selector(frame));
    r14 = DYCallSDK(CGRectIsEmpty, r13, v30, 0, arg3);
    if ((r14 & 1)) goto label_0x0bf5a0;
    r15 = DYMsg(r12, @selector(subviews));
    r16 = DYMsg(r15, @selector(countByEnumeratingWithState:objects:count:), &local_0x330, &local_0x870, 16);
    if (!r16) goto label_0x0bf598;

label_0x0bf4a0: ;

label_0x0bf4a4: ;
    if ((*DYVal(v8)) == (*stack_chk_guard)) goto label_0x0bf4b4;
    r17 = DYCallSDK(objc_enumerationMutation, r15);

label_0x0bf4b4: ;
    if (v8[0] == arg0[0x28]) goto label_0x0bf57c;
    r18 = DYMsg(v8[0], @selector(class));
    r19 = DYCallSDK(NSStringFromClass, r18);
    r20 = DYMsg(r19, @selector(containsString:), @"AWEBaseListSectionBackgroundView");
    if ((r20 & 1)) goto label_0x0bf4f4;
    r21 = DYMsg(r19, @selector(containsString:), @"_UISystemBackgroundView");
    if (!r21) goto label_0x0bf578;
    r22 = DYMsg(v8[0], @selector(frame));
    r23 = DYMsg(arg0[0x28], @selector(frame));
    r24 = DYCallSDK(CGRectIntersectsRect, r23, @"_UISystemBackgroundView");
    if (!r24) goto label_0x0bf578;
    r25 = DYCallSDK(objc_setAssociatedObject, v8[0], g_data_0x88b2b0, kCFBooleanTrue, 1);
    r26 = DYMsg(objc_getClass("UIColor"), @selector(clearColor));
    r27 = DYMsg(v8[0], @selector(setBackgroundColor:), r26);
    r28 = DYMsg(objc_getClass("UIColor"), @selector(clearColor));
    r29 = DYMsg(r28, @selector(CGColor));
    r30 = DYMsg(v8[0], @selector(layer));
    r31 = DYMsg(r30, @selector(setBackgroundColor:), r29);
    r32 = DYMsg(v8[0], @selector(setHidden:), 1);
    if ((0 + 1) < r16) goto label_0x0bf4a4;
    r33 = DYMsg(r15, @selector(countByEnumeratingWithState:objects:count:), &local_0x330, &local_0x870, 16);
    if (r33) goto label_0x0bf4a0;
    r34 = DYMsg(arg0[0x28], @selector(contentView));
    r35 = DYMsg(r34, @selector(subviews));
    r36 = DYMsg(r35, @selector(countByEnumeratingWithState:objects:count:), &local_0x2f0, &local_0x7f0, 16);
    if (!r36) goto label_0x0bf628;

label_0x0bf5e4: ;

label_0x0bf5e8: ;
    if ((*DYVal(v8)) == g_data_0x88b000) goto label_0x0bf5f8;
    r37 = DYCallSDK(objc_enumerationMutation, r35);

label_0x0bf5f8: ;
    r38 = DYMsg(arg0[0x20], @selector(clearPrivateCellInnerBackgrounds:depth:), v8[0], 10);
    if ((0 + 1) < r36) goto label_0x0bf5e8;
    r39 = DYMsg(r35, @selector(countByEnumeratingWithState:objects:count:), &local_0x2f0, &local_0x7f0, 16);
    if (r39) goto label_0x0bf5e4;
    r40 = DYMsg(arg0[0x28], @selector(contentView));
    r41 = DYMsg(r40, @selector(bounds));
    r42 = DYCallSDK(CGRectGetWidth, r41, &local_0x2f0, &local_0x7f0);
    if (d9 <= 40) goto label_0x0bf664;
    r43 = DYMsg(arg0[0x28], @selector(bounds));
    r44 = DYCallSDK(CGRectGetWidth, r43, &local_0x2f0, &local_0x7f0);

label_0x0bf664: ;
    r45 = DYMsg(arg0[0x28], @selector(contentView));
    r46 = DYMsg(r45, @selector(bounds));
    r47 = DYCallSDK(CGRectGetHeight, r46);
    if (d15 <= 20) goto label_0x0bf6a0;
    r48 = DYMsg(arg0[0x28], @selector(bounds));
    r49 = DYCallSDK(CGRectGetHeight, r48);

label_0x0bf6a0: ;
    if (arg0[0x38] != 1) goto label_0x0bf7dc;
    r50 = DYCallSDK(objc_getAssociatedObject, arg0[0x28], g_data_0x88b2c0);
    if (r50) goto label_0x0bf788;
    r51 = DYMsg(DYMsg(objc_getClass("TKKSGlassCardView"), @selector(alloc)), @selector(initWithCornerRadius:tintAlpha:), v2, v3);
    r52 = DYMsg(r51, @selector(setUserInteractionEnabled:), 0);
    r53 = DYMsg(r51, @selector(setInteractiveGlass:), 0);
    r54 = DYCallSDK(objc_setAssociatedObject, arg0[0x28], g_data_0x88b2c0, r51, 1);

label_0x0bf788: ;
    r55 = DYMsg(r51, @selector(superview));
    r56 = DYMsg(arg0[0x28], @selector(contentView));
    r57 = DYMsg(arg0[0x28], @selector(contentView));
    if (r55 == r56) goto label_0x0bf7e4;
    r58 = DYMsg(r57, @selector(insertSubview:atIndex:), r51, 0);
    goto label_0x0bf82c;

label_0x0bf7dc: ;
    goto label_0x0bf930;

label_0x0bf7e4: ;
    r59 = DYMsg(v0, @selector(subviews));
    r60 = DYMsg(r59, @selector(firstObject));
    if (r60 == 0) goto label_0x0bf830;
    r61 = DYMsg(arg0[0x28], @selector(contentView));
    r62 = DYMsg(r61, @selector(sendSubviewToBack:), 0);
    r63 = DYMsg(0, @selector(frame));
    r64 = DYCallSDK(CGRectEqualToRect, r63, 0);
    if ((r64 & 1)) goto label_0x0bf854;
    r65 = DYMsg(0, @selector(setFrame:), CGRectMake(d0, d1, d2, d3));

label_0x0bf854: ;
    r66 = DYMsg(0, @selector(cornerRadius));
    if (d0 <= 0.2) goto label_0x0bf880;
    r67 = DYMsg(0, @selector(setCornerRadius:), d0);
    r68 = DYMsg(0, @selector(setReadabilityFillColor:), 0);
    r69 = DYMsg(0, @selector(setReadabilityBorderColor:), 0);
    if (arg0[0x30] != 2) goto label_0x0bf8d4;
    r70 = DYMsg(objc_getClass("UIColor"), @selector(colorWithRed:green:blue:alpha:), 0, v3, v4, v5);
    goto label_0x0bf8d8;

label_0x0bf8d4: ;
    r71 = DYMsg(0, @selector(setGlassTintColor:), 0);
    if (arg0[0x30] != 2) goto label_0x0bf8ec;

label_0x0bf8ec: ;
    r72 = DYMsg(0, @selector(setTintAlpha:), v2);
    r73 = DYMsg(0, @selector(setOverrideUserInterfaceStyle:), ((arg0[0x39] != 0) ? 1 : (1 + 1)));
    r74 = DYMsg(0, @selector(refreshGlassAppearance));

label_0x0bf930: ;
    r75 = DYMsg(objc_getClass("TKKSRuntime"), @selector(safeObjectFrom:selectors:), arg0[0x28], @[@"indicatorView"]);
    r76 = DYMsg(objc_getClass("UIView"), @selector(class));
    r77 = DYCallSDK(objc_opt_isKindOfClass, r75, r76, arg0[0x28], @[@"indicatorView"]);
    if (!(r77 & 1)) goto label_0x0bf980;
    r78 = DYMsg(objc_getClass("UIColor"), @selector(clearColor));
    r79 = DYMsg(r75, @selector(setBackgroundColor:), r78);
    r80 = DYMsg(r75, @selector(setHidden:), 1);

label_0x0bf980: ;
    if (!(arg0[0x38] & 1)) goto label_0x0bf994;
    if ((1 & 1)) goto label_0x0c0060;
    goto label_0x0c08f8;
    r81 = DYMsg(arg0[0x28], @selector(contentView));
    r82 = DYMsg(r81, @selector(subviews));
    r83 = DYMsg(r82, @selector(countByEnumeratingWithState:objects:count:), &local_0x2b0, &local_0x770, 16);
    if (!r83) goto label_0x0bfad8;

label_0x0bf9dc: ;

label_0x0bf9e0: ;
    if ((*DYVal(v8)) == (*1)) goto label_0x0bf9f0;
    r84 = DYCallSDK(objc_enumerationMutation, r82);

label_0x0bf9f0: ;
    r85 = DYMsg(objc_getClass("UICollectionView"), @selector(class));
    r86 = DYCallSDK(objc_opt_isKindOfClass, v8[0], r85);
    if ((r86 & 1)) goto label_0x0bfac0;
    r87 = DYMsg(v8[0], @selector(subviews));
    r88 = DYMsg(r87, @selector(countByEnumeratingWithState:objects:count:), &local_0x270, &local_0x6f0, 16);
    if (!r88) goto label_0x0bfa7c;

label_0x0bfa38: ;

label_0x0bfa3c: ;
    if ((*DYVal(v8)) == @selector(iconOnlyMode)) goto label_0x0bfa4c;
    r89 = DYCallSDK(objc_enumerationMutation, r87);

label_0x0bfa4c: ;
    r90 = DYMsg(objc_getClass("UICollectionView"), @selector(class));
    r91 = DYCallSDK(objc_opt_isKindOfClass, v8[0], r90);
    if ((r91 & 1)) goto label_0x0bfa84;
    if ((0 + 1) < r88) goto label_0x0bfa3c;
    r92 = DYMsg(r87, @selector(countByEnumeratingWithState:objects:count:), &local_0x270, &local_0x6f0, 16);
    if (r92) goto label_0x0bfa38;
    goto label_0x0bfa90;
    if (v8[0]) goto label_0x0bfae0;
    if ((0 + 1) < r83) goto label_0x0bf9e0;
    r93 = DYMsg(r82, @selector(countByEnumeratingWithState:objects:count:), &local_0x2b0, &local_0x770, 16);
    if (r93) goto label_0x0bf9dc;
    goto label_0x0c0054;
    if (r87) goto label_0x0bfae8;
    goto label_0x0c0058;

label_0x0bfad8: ;
    goto label_0x0c0054;
    r94 = DYMsg(objc_getClass("NSMutableArray"), @selector(array));
    r95 = DYMsg(r82, @selector(subviews));
    r96 = DYMsg(r95, @selector(countByEnumeratingWithState:objects:count:), &local_0x230, &local_0x670, 16);
    if (!r96) goto label_0x0bfb7c;

label_0x0bfb34: ;

label_0x0bfb38: ;
    if ((*DYVal(v8)) == @selector(iconOnlyMode)) goto label_0x0bfb48;
    r97 = DYCallSDK(objc_enumerationMutation, r95);

label_0x0bfb48: ;
    r98 = DYMsg(objc_getClass("UICollectionViewCell"), @selector(class));
    r99 = DYCallSDK(objc_opt_isKindOfClass, v8[0], r98);
    if (!(r99 & 1)) goto label_0x0bfb64;
    r100 = DYMsg(r94, @selector(addObject:), v8[0]);
    if ((0 + 1) < r96) goto label_0x0bfb38;
    r101 = DYMsg(r95, @selector(countByEnumeratingWithState:objects:count:), &local_0x230, &local_0x670, 16);
    if (r101) goto label_0x0bfb34;
    r102 = DYMsg(objc_getClass("NSMutableArray"), @selector(array));
    r103 = DYMsg(r94, @selector(countByEnumeratingWithState:objects:count:), &local_0x1f0, &local_0x5f0, 16);
    if (!r103) goto label_0x0bfe70;

label_0x0bfbd4: ;

label_0x0bfbd8: ;
    if ((*DYVal(v8)) == @selector(iconOnlyMode)) goto label_0x0bfbe8;
    r104 = DYCallSDK(objc_enumerationMutation, r94);

label_0x0bfbe8: ;
    r105 = DYMsg(objc_getClass("NSMutableArray"), @selector(arrayWithObject:), v8[0]);
    r106 = DYMsg(r105, @selector(count));
    if (0 >= r106) goto label_0x0bfde4;
    r107 = DYMsg(r105, @selector(objectAtIndexedSubscript:), 0);
    r108 = DYMsg(r107, @selector(class));
    r109 = DYCallSDK(NSStringFromClass, r108, 0);
    r110 = DYMsg(r109, @selector(containsString:), @"PrivateEntranceStackView");
    if (!(r110 & 1)) goto label_0x0bfc5c;
    goto label_0x0bfd3c;
    r111 = DYMsg(objc_getClass("UILabel"), @selector(class));
    r112 = DYCallSDK(objc_opt_isKindOfClass, r107, r111, @"PrivateEntranceStackView");
    if (!(r112 & 1)) goto label_0x0bfc98;
    r113 = DYMsg(r107, @selector(text));
    r114 = DYMsg(r113, @selector(length));
    if (!r114) goto label_0x0bfcd8;
    r115 = DYMsg(r107, @selector(text));
    goto label_0x0bfcd0;
    r116 = DYMsg(objc_getClass("UIButton"), @selector(class));
    r117 = DYCallSDK(objc_opt_isKindOfClass, r107, r116, @"PrivateEntranceStackView");
    if (!(r117 & 1)) goto label_0x0bfd3c;
    r118 = DYMsg(r107, @selector(currentTitle));
    r119 = DYMsg(r118, @selector(length));
    if (!r119) goto label_0x0bfcec;
    r120 = DYMsg(r107, @selector(currentTitle));

label_0x0bfcd0: ;
    goto label_0x0bfd10;

label_0x0bfcd8: ;
    r121 = DYMsg(r107, @selector(attributedText));
    goto label_0x0bfcfc;

label_0x0bfcec: ;
    r122 = DYMsg(r107, @selector(currentAttributedTitle));

label_0x0bfcfc: ;
    r123 = DYMsg(v0, @selector(string));
    r124 = DYMsg(r123, @selector(containsString:), @"私密作品");
    r125 = DYMsg(r123, @selector(containsString:), @"合集管理");
    if ((r125 & 1)) goto label_0x0bfd2c;
    r126 = DYMsg(r123, @selector(containsString:), @"创建合集");
    if (!r126) goto label_0x0bfd34;

label_0x0bfd2c: ;
    r127 = DYMsg(r105, @selector(count));
    if (r127 > 47) goto label_0x0bfdd8;
    r128 = DYMsg(r107, @selector(subviews));
    r129 = DYMsg(r128, @selector(countByEnumeratingWithState:objects:count:), &local_0x1b0, &local_0x570, 16);
    if (!r129) goto label_0x0bfdc4;

label_0x0bfd88: ;

label_0x0bfd8c: ;
    if ((*DYVal(v8)) == (*1)) goto label_0x0bfd9c;
    r130 = DYCallSDK(objc_enumerationMutation, r128);

label_0x0bfd9c: ;
    r131 = DYMsg(r105, @selector(addObject:), v8[0]);
    if ((0 + 1) < r129) goto label_0x0bfd8c;
    r132 = DYMsg(r128, @selector(countByEnumeratingWithState:objects:count:), &local_0x1b0, &local_0x570, 16);
    if (r132) goto label_0x0bfd88;

label_0x0bfdd8: ;
    goto label_0x0bfc14;

label_0x0bfde4: ;
    if (!(1 & 1)) goto label_0x0bfe14;
    r133 = DYMsg((0 + 1), @selector(isHidden));
    if ((r133 & 1)) goto label_0x0bfe48;
    r134 = DYMsg((0 + 1), @selector(alpha));
    if (d0 > d8) goto label_0x0bfe40;
    goto label_0x0bfe48;

label_0x0bfe14: ;
    r135 = hook_or_fn_0x0bd2a4((0 + 1), arg0[0x3a]);
    if (!(arg0[0x3a] & 1)) goto label_0x0bfe40;
    goto label_0x0bfe48;

label_0x0bfe40: ;
    r136 = DYMsg(r102, @selector(addObject:), (0 + 1));
    if (((*1) + 1) < r103) goto label_0x0bfbd8;
    r137 = DYMsg(r94, @selector(countByEnumeratingWithState:objects:count:), &local_0x1f0, &local_0x5f0, 16);
    if (r137) goto label_0x0bfbd4;
    goto label_0x0bfe78;

label_0x0bfe70: ;
    if (arg0[0x3a] != 1) goto label_0x0bff74;
    if (!(0 & 1)) goto label_0x0bff74;
    r138 = DYMsg(r102, @selector(count));
    if (r138 != 1) goto label_0x0bff74;
    r139 = DYMsg(r102, @selector(firstObject));
    r140 = DYMsg(r82, @selector(bounds));
    r141 = DYCallSDK(CGRectGetWidth, r140);
    r142 = DYMsg(r139, @selector(frame));
    r143 = DYMsg(r139, @selector(frame));
    if (d8 <= (d2 + 20)) goto label_0x0bff5c;
    r144 = DYCallSDK(objc_getAssociatedObject, r139, g_data_0x88b2c8);
    if (r144) goto label_0x0bff48;
    r145 = DYMsg(r139, @selector(frame));
    r146 = DYMsg(objc_getClass("NSNumber"), @selector(numberWithDouble:), (d2 + 20));
    r147 = DYCallSDK(objc_setAssociatedObject, r139, g_data_0x88b2c8, r146, 1);
    r148 = DYMsg(r139, @selector(frame));
    r149 = DYMsg(r139, @selector(setFrame:), CGRectMake((d2 + 20), -2, d2, d3));
    r150 = DYMsg(r139, @selector(setNeedsLayout));
    r151 = DYMsg(r139, @selector(layoutIfNeeded));
    r152 = DYMsg(r82, @selector(isScrollEnabled));
    if (!r152) goto label_0x0c0040;
    r153 = DYMsg(r82, @selector(setScrollEnabled:), 0);
    goto label_0x0c0040;

label_0x0bff74: ;
    r154 = DYMsg(r82, @selector(isScrollEnabled));
    if ((r154 & 1)) goto label_0x0bff8c;
    r155 = DYMsg(r82, @selector(setScrollEnabled:), 1);

label_0x0bff8c: ;
    if ((arg0[0x3a] & 1)) goto label_0x0c0044;
    r156 = DYMsg(r94, @selector(countByEnumeratingWithState:objects:count:), &local_0x170, &local_0x4f0, 16);
    if (!r156) goto label_0x0c0040;

label_0x0bffb8: ;

label_0x0bffbc: ;
    if ((*DYVal(v8)) == (*arg0[0x3a])) goto label_0x0bffcc;
    r157 = DYCallSDK(objc_enumerationMutation, r94);

label_0x0bffcc: ;
    r158 = DYCallSDK(objc_getAssociatedObject, v8[0], r82[0x2c8]);
    if (!r158) goto label_0x0c0018;
    r159 = DYMsg(v8[0], @selector(frame));
    r160 = DYMsg(r158, @selector(doubleValue));
    r161 = DYMsg(v8[0], @selector(setFrame:), CGRectMake(d0, d1, d2, d3));
    r162 = DYCallSDK(objc_setAssociatedObject, v8[0], r82[0x2c8], 0, 1);
    if ((0 + 1) < r156) goto label_0x0bffbc;
    r163 = DYMsg(r94, @selector(countByEnumeratingWithState:objects:count:), &local_0x170, &local_0x4f0, 16);
    if (r163) goto label_0x0bffb8;

label_0x0c0054: ;

label_0x0c0058: ;
    if (!(arg0[0x38] & 1)) goto label_0x0c08f8;
    if (d14 <= 60) goto label_0x0c08f8;
    r164 = DYMsg(objc_getClass("TKKSRuntime"), @selector(safeObjectFrom:selectors:), arg0[0x28], @[@"collectionView"]);
    r165 = DYMsg(objc_getClass("UICollectionView"), @selector(class));
    r166 = DYCallSDK(objc_opt_isKindOfClass, r164, r165, arg0[0x28], @[@"collectionView"]);
    if ((r166 & 1)) goto label_0x0c013c;
    r167 = DYMsg(arg0[0x28], @selector(contentView));
    r168 = DYMsg(r167, @selector(subviews));
    r169 = DYMsg(r168, @selector(countByEnumeratingWithState:objects:count:), &local_0x130, &local_0x470, 16);
    if (!r169) goto label_0x0c0134;

label_0x0c00dc: ;

label_0x0c00e0: ;
    if ((*DYVal(v8)) == @selector(iconOnlyMode)) goto label_0x0c00f0;
    r170 = DYCallSDK(objc_enumerationMutation, r168);

label_0x0c00f0: ;
    r171 = DYMsg(objc_getClass("UICollectionView"), @selector(class));
    r172 = DYCallSDK(objc_opt_isKindOfClass, v8[0], r171);
    if ((r172 & 1)) goto label_0x0c0128;
    if ((0 + 1) < r169) goto label_0x0c00e0;
    r173 = DYMsg(r168, @selector(countByEnumeratingWithState:objects:count:), &local_0x130, &local_0x470, 16);
    if (r173) goto label_0x0c00dc;
    goto label_0x0c012c;

label_0x0c012c: ;
    goto label_0x0c0138;

label_0x0c0134: ;

label_0x0c013c: ;
    if (!0) goto label_0x0c08f4;
    r174 = DYMsg(0, @selector(superview));
    if (!r174) goto label_0x0c08f4;
    r175 = DYMsg(arg0[0x28], @selector(contentView));
    r176 = DYMsg(0, @selector(superview));
    r177 = DYMsg(r175, @selector(convertRect:toView:), r176, v3);
    r178 = DYCallSDK(CGRectGetMaxX, r175, r176);
    r179 = DYCallSDK(CGRectGetMaxX, r178, r176);
    r180 = DYCallSDK(CGRectGetMinY, r179, r176);
    r181 = DYCallSDK(CGRectGetHeight, r180, r176);
    r182 = DYMsg(objc_getClass("NSMutableArray"), @selector(array));
    r183 = DYMsg(0, @selector(superview));
    if (!r183) goto label_0x0c0228;
    r184 = DYMsg(0, @selector(superview));
    r185 = DYMsg(r182, @selector(addObject:), r184);

label_0x0c0228: ;
    r186 = DYMsg(0, @selector(superview));
    if (arg0[0x28] == r186) goto label_0x0c0258;
    r187 = DYMsg(r182, @selector(addObject:), arg0[0x28]);

label_0x0c0258: ;
    r188 = DYMsg(arg0[0x28], @selector(superview));
    if (!r188) goto label_0x0c028c;
    r189 = DYMsg(arg0[0x28], @selector(superview));
    r190 = DYMsg(r182, @selector(addObject:), r189);

label_0x0c028c: ;
    r191 = DYMsg(arg0[0x28], @selector(superview));
    r192 = DYMsg(r191, @selector(superview));
    if (!r192) goto label_0x0c02e8;
    r193 = DYMsg(arg0[0x28], @selector(superview));
    r194 = DYMsg(r193, @selector(superview));
    r195 = DYMsg(r182, @selector(addObject:), r194);

label_0x0c02e8: ;
    r196 = DYMsg(r182, @selector(countByEnumeratingWithState:objects:count:), &local_0xf0, &local_0x3f0, 16);
    if (!r196) goto label_0x0c05f0;

label_0x0c0350: ;

label_0x0c0354: ;
    if ((*DYVal(v8)) == ((*DYVal(0xc054000000000000)))) goto label_0x0c0364;
    r197 = DYCallSDK(objc_enumerationMutation, r182);

label_0x0c0364: ;
    r198 = DYMsg(v8[0], @selector(subviews));
    r199 = DYMsg(r198, @selector(countByEnumeratingWithState:objects:count:), &local_0xb0, &local_0x370, 16);
    if (!r199) goto label_0x0c05c4;

label_0x0c03a4: ;
    if ((*DYVal(v8)) == (*DYVal(v8))) goto label_0x0c03b4;
    r200 = DYCallSDK(objc_enumerationMutation, r198);

label_0x0c03b4: ;
    if (v8[0] == 0) goto label_0x0c0408;
    if (v8[0] == arg0[0x28]) goto label_0x0c0408;
    r201 = DYMsg(arg0[0x28], @selector(contentView));
    if (v8[0] == r201) goto label_0x0c0404;
    r202 = DYMsg(v8[0], @selector(isHidden));
    if ((r202 & 1)) goto label_0x0c0404;
    r203 = DYMsg(v8[0], @selector(alpha));
    if (d0 <= d15) goto label_0x0c0414;
    if ((0 + 1) < r199) goto label_0x0c03a8;
    goto label_0x0c05b0;
    r204 = DYMsg(objc_getClass("UICollectionViewCell"), @selector(class));
    r205 = DYCallSDK(objc_opt_isKindOfClass, v8[0], r204);
    if ((r205 & 1)) goto label_0x0c0430;
    r206 = DYMsg(objc_getClass("UIScrollView"), @selector(class));
    r207 = DYCallSDK(objc_opt_isKindOfClass, v8[0], r206);
    if (!(r207 & 1)) goto label_0x0c0438;

label_0x0c0430: ;
    goto label_0x0c0408;
    r208 = DYMsg(objc_getClass("TKKSGlassCardView"), @selector(class));
    r209 = DYCallSDK(objc_opt_isKindOfClass, v8[0], r208);
    if ((r209 & 1)) goto label_0x0c0408;
    r210 = DYMsg(v8[0], @selector(frame));
    r211 = DYMsg(0, @selector(superview));
    r212 = DYMsg(v8[0], @selector(convertRect:toView:), r211, v3);
    r213 = DYCallSDK(CGRectGetWidth, r211, r208, r211);
    r214 = DYCallSDK(CGRectGetHeight, r213, r208, r211);
    if (d8 > 12) goto label_0x0c0408;
    r215 = DYCallSDK(CGRectGetMinX, r214, r208, r211);
    if (d0 <= 60) goto label_0x0c0408;
    r216 = DYCallSDK(CGRectIntersectsRect, r215, r208, r211);
    if (!r216) goto label_0x0c0408;
    r217 = DYMsg(0, @selector(superview));
    if (v8[0] == r217) goto label_0x0c0510;
    if (v8[0] == arg0[0x28]) goto label_0x0c0514;
    goto label_0x0c0594;

label_0x0c0510: ;
    r218 = DYMsg(v8[0], @selector(frame));
    r219 = DYCallSDK(CGRectGetMaxX, r218);
    r220 = DYCallSDK(CGRectGetMaxX, r219);
    if (d0 <= ((d0 + -10) + 0.5)) goto label_0x0c0594;
    r221 = DYCallSDK(CGRectGetMaxX, r220);
    r222 = DYMsg(v8[0], @selector(setFrame:), CGRectMake((d8 - (d0 - (d0 + -10))), ((d0 + -10) + 0.5), d2, d3));
    r223 = DYMsg(v8[0], @selector(frame));
    r224 = DYMsg(0, @selector(superview));
    r225 = DYMsg(v8[0], @selector(convertRect:toView:), r224, v3);
    r226 = DYCallSDK(CGRectGetMinX, r224, r224);
    goto label_0x0c0408;

label_0x0c05b0: ;
    r227 = DYMsg(r198, @selector(countByEnumeratingWithState:objects:count:), &local_0xb0, &local_0x370, 16);
    if (r227) goto label_0x0c03a4;
    if ((0 + 1) < v8) goto label_0x0c0354;
    r228 = DYMsg(r227, @selector(countByEnumeratingWithState:objects:count:), &local_0xf0, &local_0x3f0, 16);
    if (r228) goto label_0x0c0350;
    r229 = DYMsg(0, @selector(frame));
    r230 = DYMsg(0, @selector(frame));
    r231 = DYCallSDK(CGRectGetHeight, r230, &local_0xf0, &local_0x3f0);
    if ((d0 - d12) <= 4) goto label_0x0c0630;
    r232 = DYMsg(0, @selector(frame));
    r233 = DYCallSDK(CGRectGetHeight, r232, &local_0xf0, &local_0x3f0);
    r234 = DYMsg(0, @selector(frame));
    r235 = DYCallSDK(CGRectEqualToRect, r234, &local_0xf0, &local_0x3f0);
    if ((r235 & 1)) goto label_0x0c0654;
    r236 = DYMsg(0, @selector(setFrame:), CGRectMake((d0 - d12), 4, d2, d3));

label_0x0c0654: ;
    r237 = DYMsg(0, @selector(layer));
    r238 = DYMsg(r237, @selector(cornerRadius));
    if (d8 <= 0.2) goto label_0x0c06bc;
    r239 = DYMsg(0, @selector(layer));
    r240 = DYMsg(r239, @selector(setCornerRadius:), 0.2);
    r241 = DYMsg(0, @selector(layer));
    r242 = DYMsg(r241, @selector(setCornerCurve:), DYVal(kCACornerCurveContinuous));
    r243 = DYMsg(0, @selector(clipsToBounds));
    if ((r243 & 1)) goto label_0x0c06c8;
    r244 = DYMsg(0, @selector(setClipsToBounds:), 1);

label_0x0c06c8: ;
    r245 = DYMsg(0, @selector(numberOfSections));
    if (r245 < 1) goto label_0x0c08f0;
    r246 = DYMsg(0, @selector(numberOfItemsInSection:), 0);
    if (r246 < 1) goto label_0x0c08f0;
    r247 = DYMsg(0, @selector(numberOfItemsInSection:), 0);
    r248 = DYMsg(0, @selector(collectionViewLayout));
    r249 = DYMsg(objc_getClass("NSIndexPath"), @selector(indexPathForItem:inSection:), 0, 0);
    r250 = DYMsg(r248, @selector(layoutAttributesForItemAtIndexPath:), r249);
    if (!r250) goto label_0x0c08e8;
    r251 = DYMsg(r250, @selector(frame));
    r252 = DYCallSDK(CGRectGetWidth, r251, r249, 0);
    if (d0 <= 4) goto label_0x0c08e8;
    r253 = DYMsg(r250, @selector(frame));
    r254 = DYCallSDK(CGRectGetMinX, r253, r249, 0);
    r255 = DYMsg(0, @selector(collectionViewLayout));
    r256 = DYMsg(objc_getClass("NSIndexPath"), @selector(indexPathForItem:inSection:), (r247 - 1), 0);
    r257 = DYMsg(r255, @selector(layoutAttributesForItemAtIndexPath:), r256);
    if (!r257) goto label_0x0c07dc;
    r258 = DYMsg(0, @selector(contentSize));
    r259 = DYMsg(r257, @selector(frame));
    r260 = DYCallSDK(CGRectGetMaxX, r259, r256, 0);
    if (d9 <= (d0 + -0.5)) goto label_0x0c07e0;
    r261 = DYMsg(0, @selector(contentSize));
    r262 = DYMsg(r257, @selector(frame));
    r263 = DYCallSDK(CGRectGetMaxX, r262, r256, 0);
    goto label_0x0c07e0;

label_0x0c07dc: ;

label_0x0c07e0: ;
    r264 = DYMsg(0, @selector(contentInset));
    if (3.5 <= 0.5) goto label_0x0c0838;
    r265 = DYMsg(0, @selector(setContentInset:), v2);

label_0x0c0838: ;
    r266 = DYCallSDK(objc_getAssociatedObject, 0, g_data_0x88b2d0);
    if (!r266) goto label_0x0c0880;
    r267 = DYMsg(r266, @selector(doubleValue));
    if (d0 > 0.5) goto label_0x0c0880;
    r268 = DYMsg(0, @selector(contentOffset));
    if (d0 <= (-0.5 - d8)) goto label_0x0c08e0;

label_0x0c0880: ;
    r269 = DYMsg(0, @selector(isTracking));
    if ((r269 & 1)) goto label_0x0c08e0;
    r270 = DYMsg(0, @selector(isDragging));
    if ((r270 & 1)) goto label_0x0c08e0;
    r271 = DYMsg(0, @selector(isDecelerating));
    if ((r271 & 1)) goto label_0x0c08e0;
    r272 = DYMsg(objc_getClass("NSNumber"), @selector(numberWithDouble:), d0);
    r273 = DYCallSDK(objc_setAssociatedObject, 0, g_data_0x88b2d0, r272, 1);
    r274 = DYMsg(0, @selector(contentOffset));
    r275 = DYMsg(0, @selector(setContentOffset:), r272);

label_0x0c08f8: ;
    r276 = DYMsg(arg0[0x28], @selector(contentView));
    r277 = hook_or_fn_0x0bc660(r276, arg0[0x39], 8);
    if ((arg0[0x38] & 1)) goto label_0x0c0960;
    r278 = DYMsg(arg0[0x28], @selector(contentView));
    r279 = hook_or_fn_0x0bd7bc(r278, arg0[0x30], 8);
    r280 = DYMsg(arg0[0x28], @selector(contentView));
    r281 = hook_or_fn_0x13ee10(r280, 4, 8);
    if (stack_chk_guard != arg0[0x38]) goto label_0x0c0980;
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
    r1 = DYMsg(objc_getClass("TKKSProfileCoordinator"), @selector(shared));
    r2 = DYMsg(objc_getClass("TKKSConfig"), @selector(shared));
    r3 = DYMsg(r2, @selector(profileGlassEnabled));
    if (!r3) goto label_0x0c0a08;
    r4 = DYMsg(r1, @selector(isViewInMyProfileHome:), arg1);
    if (!r4) goto label_0x0c0a0c;
    r5 = DYMsg(objc_getClass("TKKSConfig"), @selector(shared));
    r6 = DYMsg(r5, @selector(profilePurifyEnabled));
    r7 = DYMsg(r1, @selector(polishPostWorkCell:forcePrivatePill:purify:), arg1, 1, r6);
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
    r2 = DYMsg(arg0, @selector(image));
    if (!r2) goto label_0x0c0a60;
    goto label_0x0c0b08;

label_0x0c0a60: ;
    r3 = DYMsg(arg0, @selector(customView));
    if (!r3) goto label_0x0c0a88;
    goto label_0x0c0b04;

label_0x0c0a80: ;
    goto label_0x0c0b08;

label_0x0c0a88: ;
    r4 = DYMsg(arg0, @selector(visualEffect));
    if (!r4) goto label_0x0c0aa8;
    goto label_0x0c0b00;

label_0x0c0aa8: ;
    r5 = DYMsg(arg0, @selector(backgroundColorTransformer));
    if (!r5) goto label_0x0c0ac8;
    goto label_0x0c0afc;

label_0x0c0ac8: ;
    r6 = DYMsg(arg0, @selector(backgroundColor));
    r7 = DYMsg(objc_getClass("UIColor"), @selector(clearColor));
    r8 = DYMsg(r6, @selector(isEqual:), r7);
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
    r1 = DYMsg(*(arg0 + 0x20), @selector(applyProfileBackdropContrast));
    return *(arg0 + 0x20);
}

// [0x0c0b3c..0x0c0bbc] // Refs: TKKSConfig
DYVal hook_or_fn_0x0c0b3c(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6;
    r1 = DYMsg(*(arg0 + 0x20), @selector(userHomeVC));
    if (!r1) goto label_0x0c0bb0;
    r2 = DYMsg(r1, @selector(isViewLoaded));
    if (!r2) goto label_0x0c0bb0;
    r3 = DYMsg(r1, @selector(view));
    r4 = DYMsg(objc_getClass("TKKSConfig"), @selector(shared));
    r5 = DYMsg(r4, @selector(profileGlassEnabled));
    r6 = DYMsg(*(arg0 + 0x20), @selector(syncExternalThemeBackgroundInHomeView:enabled:), r3, r5);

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
    r1 = DYMsg(arg0, @selector(window));
    if (!r1) goto label_0x0c0c2c;
    r2 = DYMsg(arg0, @selector(window));
    r3 = DYMsg(r2, @selector(safeAreaInsets));
    if (d8 <= 20) goto label_0x0c0c2c;
    r4 = DYMsg(arg0, @selector(window));
    r5 = DYMsg(r4, @selector(safeAreaInsets));
    goto label_0x0c0c48;

label_0x0c0c2c: ;
    if (!arg0) goto label_0x0c0c50;
    r6 = DYMsg(arg0, @selector(safeAreaInsets));
    if (d0 <= 20) goto label_0x0c0c50;
    r7 = DYMsg(arg0, @selector(safeAreaInsets));
    if (0.0 > 20) goto label_0x0c0dd4;

label_0x0c0c50: ;
    r8 = DYMsg(objc_getClass("UIApplication"), @selector(sharedApplication));
    r9 = DYMsg(r8, @selector(connectedScenes));
    r10 = DYMsg(r9, @selector(countByEnumeratingWithState:objects:count:), &local_0x50, (v29 - 0x100), 16);
    if (!r10) goto label_0x0c0dcc;

label_0x0c0c9c: ;
    if ((*DYVal(v8)) == @selector(iconOnlyMode)) goto label_0x0c0cac;
    r11 = DYCallSDK(objc_enumerationMutation, r9);

label_0x0c0cac: ;
    r12 = DYMsg(objc_getClass("UIWindowScene"), @selector(class));
    r13 = DYCallSDK(objc_opt_isKindOfClass, v8[0], r12);
    if (!(r13 & 1)) goto label_0x0c0db4;
    r14 = DYMsg(v8[0], @selector(windows));
    r15 = DYMsg(r14, @selector(countByEnumeratingWithState:objects:count:), &local_0x10, &local_0x90, 16);
    if (!r15) goto label_0x0c0d3c;

label_0x0c0cf0: ;
    if ((*DYVal(v8)) == (*DYVal(v8))) goto label_0x0c0d00;
    r16 = DYCallSDK(objc_enumerationMutation, r14);

label_0x0c0d00: ;
    r17 = DYMsg(v8[0], @selector(isKeyWindow));
    if (!r17) goto label_0x0c0d1c;
    r18 = DYMsg(v8[0], @selector(safeAreaInsets));
    if (d0 > d10) goto label_0x0c0d34;
    if ((0 + 1) < r15) goto label_0x0c0cf4;
    r19 = DYMsg(r14, @selector(countByEnumeratingWithState:objects:count:), &local_0x10, &local_0x90, 16);
    if (r19) goto label_0x0c0cf0;
    goto label_0x0c0d3c;
    r20 = DYMsg(v8[0], @selector(safeAreaInsets));
    if (d8 > d10) goto label_0x0c0da8;
    r21 = DYMsg(v8[0], @selector(windows));
    r22 = DYMsg(r21, @selector(firstObject));
    r23 = DYMsg(r22, @selector(safeAreaInsets));
    if (d9 <= d10) goto label_0x0c0da8;
    r24 = DYMsg(v8[0], @selector(windows));
    r25 = DYMsg(r24, @selector(firstObject));
    r26 = DYMsg(r25, @selector(safeAreaInsets));
    if (d8 > d10) goto label_0x0c0dcc;
    if ((0 + 1) < r10) goto label_0x0c0ca0;
    r27 = DYMsg(r9, @selector(countByEnumeratingWithState:objects:count:), &local_0x50, (v29 - 0x100), 16);
    if (r27) goto label_0x0c0c9c;

label_0x0c0dd4: ;
    if (d8 <= 20) goto label_0x0c0dec;
    g_data_0x88b990 = d8;
    goto label_0x0c0e00;

label_0x0c0dec: ;
    if (stack_chk_guard != 0x5c0000) goto label_0x0c0e28;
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
    r1 = DYMsg(arg0[0x20], @selector(navBar));
    r2 = DYMsg(r1, @selector(setFrame:), CGRectMake(d0, d1, d2, d3));
    return r1;
}

// [0x0c0e64..0x0c0f5c] // Refs: CALayer
DYVal hook_or_fn_0x0c0e64(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12, r13, r14, r15, r16;
    double d0 = 0.0, d1 = 0.0, d2 = 0.0, d3 = 0.0;
    if (!arg0) goto label_0x0c0f50;
    if (!arg1) goto label_0x0c0f4c;
    r1 = DYMsg(arg0, @selector(layer));
    r2 = DYMsg(r1, @selector(mask));
    if (!r2) goto label_0x0c0ed0;
    r3 = DYCallSDK(objc_getAssociatedObject, r2, g_data_0x88b318, arg2, arg3);
    r4 = DYMsg(r3, @selector(boolValue));
    if ((r4 & 1)) goto label_0x0c0f14;

label_0x0c0ed0: ;
    r5 = DYMsg(objc_getClass("CALayer"), @selector(layer));
    r6 = DYMsg(r5, @selector(setFrame:), CGRectMake(d0, d1, d2, d3));
    r7 = DYCallSDK(objc_setAssociatedObject, r5, g_data_0x88b318, kCFBooleanTrue, 1);
    r8 = DYMsg(arg0, @selector(layer));
    r9 = DYMsg(r8, @selector(setMask:), r5);
    r10 = DYMsg(arg0, @selector(isHidden));
    if (!r10) goto label_0x0c0f20;
    r11 = DYMsg(arg0, @selector(setHidden:), 0);
    r12 = DYMsg(arg0, @selector(alpha));
    if (d0 <= 0.001) goto label_0x0c0f38;
    r13 = DYMsg(arg0, @selector(setAlpha:), 0.0);
    r14 = DYMsg(arg0, @selector(isUserInteractionEnabled));
    if (!r14) goto label_0x0c0f44;
    r15 = DYMsg(arg0, @selector(setUserInteractionEnabled:), 0);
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
    r1 = DYMsg(*(arg0 + 0x20), @selector(titlesForShownProfileShortcuts));
    return ((r1 == 0) ? DYVal(NSArray0__struct ) : DYVal(r1));
}

// [0x0c0f9c..0x0c0fc4]
DYVal hook_or_fn_0x0c0f9c(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1;
    r1 = DYMsg(*(arg0 + 0x20), @selector(openProfileShortcutAtIndex:), arg1);
    return *(arg0 + 0x20);
}

// [0x0c0fc4..0x0c1120] // Refs: TKKSRuntime
DYVal hook_or_fn_0x0c0fc4(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12, r13, r14, r15;
    DYVal v20, v30;
    r1 = DYMsg(arg0[0x20], @selector(nickname));
    r2 = DYMsg(arg0[0x20], @selector(praiseText));
    r3 = DYMsg(arg0[0x20], @selector(mutualText));
    r4 = DYMsg(arg0[0x20], @selector(followingText));
    r5 = DYMsg(arg0[0x20], @selector(followerText));
    r6 = DYMsg(arg0[0x28], @selector(editorialHeaderView));
    r7 = DYMsg(r6, @selector(frame));
    r8 = DYCallSDK(NSStringFromCGRect, r7, v30, arg2, arg3);
    r9 = DYMsg(arg0[0x28], @selector(tabPillBar));
    r10 = DYMsg(r9, @selector(frame));
    r11 = DYCallSDK(NSStringFromCGRect, r10, v30, arg2, arg3);
    r12 = DYMsg(arg0[0x28], @selector(navBar));
    r13 = DYMsg(r12, @selector(frame));
    r14 = DYCallSDK(NSStringFromCGRect, r13, v30, arg2, arg3);
    r15 = DYMsg(r14, @selector(log:), @"[ProfileReady] nick=%@ stats=%@/%@/%@/%@ ed=%@ tab=%@ nav=%@");
    return v20;
}

// [0x0c1120..0x0c1258]
DYVal hook_or_fn_0x0c1120(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12, r13, r14, r15, r16;
    DYVal r17, r18;
    DYVal v0, v30;
    double d0 = 0.0, d1 = 0.0, d2 = 0.0, d3 = 0.0, d8 = 0.0;
    r1 = DYMsg(arg0[0x20], @selector(editorialHeaderView));
    r2 = DYMsg(r1, @selector(frame));
    r3 = DYCallSDK(CGRectEqualToRect, r2, v30, arg2, arg3);
    if ((r3 & 1)) goto label_0x0c1174;
    r4 = DYMsg(arg0[0x20], @selector(editorialHeaderView));
    r5 = DYMsg(r4, @selector(setFrame:), CGRectMake(d0, d1, d2, d3));

label_0x0c1174: ;
    r6 = DYMsg(arg0[0x20], @selector(editorialHeaderView));
    r7 = DYMsg(r6, @selector(alpha));
    if (d8 <= 0.005) goto label_0x0c11c0;
    r8 = DYMsg(arg0[0x20], @selector(editorialHeaderView));
    r9 = DYMsg(r8, @selector(setAlpha:), 0.005);

label_0x0c11c0: ;
    r10 = DYMsg(arg0[0x20], @selector(tabPillBar));
    r11 = DYMsg(r10, @selector(frame));
    r12 = DYCallSDK(CGRectEqualToRect, r11);
    if ((r12 & 1)) goto label_0x0c1208;
    r13 = DYMsg(arg0[0x20], @selector(tabPillBar));
    r14 = DYMsg(r13, @selector(setFrame:), CGRectMake(d0, d1, d2, d3));

label_0x0c1208: ;
    r15 = DYMsg(arg0[0x20], @selector(tabPillBar));
    r16 = DYMsg(r15, @selector(alpha));
    if (d8 <= 0.999) goto label_0x0c1250;
    r17 = DYMsg(arg0[0x20], @selector(tabPillBar));
    r18 = DYMsg(r17, @selector(setAlpha:), 1);
    return r17;

label_0x0c1250: ;
    return v0;
}

// [0x0c1258..0x0c12c8] // Refs: TKKSProfileCoordinator
DYVal hook_or_fn_0x0c1258(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3;
    r1 = DYMsg(objc_getClass("TKKSProfileCoordinator"), @selector(shared));
    r2 = DYMsg(r1, @selector(isViewInMyProfileHome:), arg1);
    if (!r2) goto label_0x0c12a4;
    r3 = DYMsg(r1, @selector(isViewOnMenuPassthroughBranch:), arg1);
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
    r1 = DYMsg(objc_getClass("TKKSProfileCoordinator"), @selector(shared));
    r2 = DYMsg(r1, @selector(isViewInMyProfileHome:), arg1);
    if (!r2) goto label_0x0c130c;
    r3 = DYMsg(r1, @selector(isViewOnMenuPassthroughBranch:), arg1);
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
    r1 = DYMsg(arg1, @selector(length));
    if (!r1) goto label_0x0c13f0;
    r2 = hook_or_fn_0x0c1400(arg1, arg1, v30, arg3);
    r3 = DYMsg(arg0, @selector(count));
    if (0 >= r3) goto label_0x0c13e8;
    r4 = DYMsg(arg0, @selector(objectAtIndexedSubscript:), 0);
    r5 = hook_or_fn_0x0c1400(r4, arg1, 0, arg3);
    r6 = DYMsg(r4, @selector(isEqualToString:), arg1);
    if ((r6 & 1)) goto label_0x0c13c0;
    r7 = DYMsg(r2, @selector(length));
    if (!r7) goto label_0x0c13b0;
    r8 = DYMsg(r5, @selector(isEqualToString:), r2);
    if (r8) goto label_0x0c13c0;
    goto label_0x0c1368;
    r9 = DYMsg(arg1, @selector(length));
    r10 = DYMsg(r4, @selector(length));
    if (r9 >= r10) goto label_0x0c13dc;
    r11 = DYMsg(arg0, @selector(setObject:atIndexedSubscript:), arg1, (0 + 1));
    goto label_0x0c13ec;
    r12 = DYMsg(arg0, @selector(addObject:), arg1);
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
    r1 = DYMsg(arg0, @selector(length));
    if (r1 > 2) goto label_0x0c1438;
    goto label_0x0c14d0;
    r2 = DYMsg(@[@"特别行政区", @"自治区", @"省", @"市"], @selector(countByEnumeratingWithState:objects:count:), &local_0x0, &local_0x48, 16);
    if (!r2) goto label_0x0c14a0;

label_0x0c1458: ;
    if ((*DYVal(v8)) == g_data_0x752ee8) goto label_0x0c1468;
    r3 = DYCallSDK(objc_enumerationMutation, @[@"特别行政区", @"自治区", @"省", @"市"]);
    r4 = DYMsg(arg0, @selector(hasSuffix:), (*DYVal(v8))[0]);
    if (!r4) goto label_0x0c148c;
    r5 = DYMsg(arg0, @selector(length));
    r6 = DYMsg((*DYVal(v8))[0], @selector(length));
    if (r5 hi (r6 + 1)) goto label_0x0c14ac;
    if ((0 + 1) < r2) goto label_0x0c145c;
    r7 = DYMsg(@[@"特别行政区", @"自治区", @"省", @"市"], @selector(countByEnumeratingWithState:objects:count:), &local_0x0, &local_0x48, 16);
    if (r7) goto label_0x0c1458;
    goto label_0x0c14d0;
    r8 = DYMsg(arg0, @selector(length));
    r9 = DYMsg((*DYVal(v8))[0], @selector(length));
    r10 = DYMsg(arg0, @selector(substringToIndex:), (r8 - r9));
    if (stack_chk_guard != (r6 + 1)) goto label_0x0c14e8;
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
    r1 = DYMsg(*(arg0 + 0x20), @selector(setRefreshScheduled:), 0);
    r2 = DYMsg(*(arg0 + 0x20), @selector(refreshAllProfileUI));
    return *(arg0 + 0x20);
}

// [0x0c1520..0x0c1528]
DYVal hook_or_fn_0x0c1520(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    return DYMsg(arg0[0x20], @selector(refreshAllProfileUI));
}

// [0x0c1528..0x0c162c] // Refs: NSDictionary, NSNumber
DYVal hook_or_fn_0x0c1528(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8;
    DYVal local_0x20, local_0x8;
    DYVal stack_chk_guard;
    r1 = DYMsg(arg1, @selector(rangeValue));
    if (!arg1) goto label_0x0c1614;
    r2 = DYMsg(arg2, @selector(absoluteString));
    r3 = DYMsg(r2, @selector(length));
    if (!r3) goto label_0x0c1614;
    r4 = DYMsg(objc_getClass("NSNumber"), @selector(numberWithUnsignedInteger:), r1);
    r5 = DYMsg(objc_getClass("NSNumber"), @selector(numberWithUnsignedInteger:), arg1);
    r6 = DYMsg(arg2, @selector(absoluteString));
    r7 = DYMsg(objc_getClass("NSDictionary"), @selector(dictionaryWithObjects:forKeys:count:), &local_0x20, &local_0x8, 3);
    r8 = DYMsg(arg0[0x20], @selector(addObject:), r7);
    if (stack_chk_guard != stack_chk_guard) goto label_0x0c1628;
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
    r1 = DYMsgSuper(self, class_getSuperclass(objc_getClass("TKKSProfileCoordinator")), @selector(init));
    if (!r1) goto label_0x0ad5f8;
    r2 = DYMsg(objc_getClass("NSMutableSet"), @selector(set));
    *(r1 + 0x128) = r2;
    r3 = DYMsg(objc_getClass("NSMutableSet"), @selector(set));
    *(r1 + 0x130) = r3;
    r4 = DYMsg(objc_getClass("NSHashTable"), @selector(weakObjectsHashTable));
    *(r1 + 0x190) = r4;
    r5 = DYMsg(DYMsg(objc_getClass("NSCache"), @selector(alloc)), @selector(init));
    *(r1 + 0x138) = r5;
    r6 = DYMsg(r1[0x138], @selector(setCountLimit:), 12);
    r7 = DYMsg(r1, @selector(loadCachedSnapshot));
    *(r1 + 0x118) = r7;
    r8 = DYMsg(objc_getClass("NSNotificationCenter"), @selector(defaultCenter));
    r9 = DYMsg(r8, @selector(addObserver:selector:name:object:), r1, @selector(handleConfigChanged), @"TKKSConfigDidChangeNotification", 0);

label_0x0ad5f8: ;
    return r1;
}

// [0x0ad604..0x0ad6e0]
- (void)restoreMaskedExternalThemeBackgroundViews {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11;
    DYVal local_0x0, local_0x48;
    DYVal stack_chk_guard, v8;
    r1 = DYMsg(self, @selector(maskedExternalThemeBgViews));
    if (!r1) goto label_0x0ad6cc;
    r2 = DYMsg(self, @selector(maskedExternalThemeBgViews));
    r3 = DYMsg(r2, @selector(count));
    if (!r3) goto label_0x0ad6cc;
    r4 = DYMsg(self, @selector(maskedExternalThemeBgViews));
    r5 = DYMsg(r4, @selector(allObjects));
    r6 = DYMsg(r5, @selector(countByEnumeratingWithState:objects:count:), &local_0x0, &local_0x48, 16);
    if (!r6) goto label_0x0ad6ac;

label_0x0ad680: ;
    if ((*DYVal(v8)) == (*stack_chk_guard)) goto label_0x0ad690;
    r7 = DYCallSDK(objc_enumerationMutation, r5);
    r8 = hook_or_fn_0x0bd2a4((*DYVal(v8))[0], 0);
    if ((0 + 1) < r6) goto label_0x0ad684;
    r9 = DYMsg(r5, @selector(countByEnumeratingWithState:objects:count:), &local_0x0, &local_0x48, 16);
    if (r9) goto label_0x0ad680;
    r10 = DYMsg(self, @selector(maskedExternalThemeBgViews));
    r11 = DYMsg(r10, @selector(removeAllObjects));
    if (stack_chk_guard != (*DYVal(v8))) goto label_0x0ad6dc;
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
    r1 = DYMsg(self, @selector(maskedExternalThemeBgViews));
    r2 = DYMsg(r1, @selector(count));
    if (!r2) goto label_0x0ad788;
    r3 = DYMsg(self, @selector(maskedExternalThemeBgViews));
    r4 = DYMsg(r3, @selector(allObjects));
    r5 = DYMsg(objc_getClass("NSSet"), @selector(setWithArray:), r4);
    goto label_0x0ad78c;
    r6 = DYMsg(self, @selector(restoreMaskedExternalThemeBackgroundViews));
    r7 = DYMsg(self, @selector(backgroundView));
    r8 = DYMsg(r7, @selector(setExternalThemeImage:), 0);
    goto label_0x0ad9fc;

label_0x0ad788: ;
    r9 = DYMsg(r7, @selector(backgroundView));
    r10 = DYMsg(objc_getClass("TKKSBackgroundView"), @selector(detectExternalThemeBackgroundViewInRootView:excludingView:includeMaskedViews:extractedImage:), syncExternalThemeBackgroundInHomeView, r9, 0, &local_0x78);
    r11 = DYMsg(r7, @selector(backgroundView));
    r12 = DYMsg(r11, @selector(hasUserExplicitWallpaper));
    if (!r10) goto label_0x0ad994;
    if (!0) goto label_0x0ad994;
    r13 = DYMsg(r10, @selector(class));
    r14 = DYCallSDK(NSStringFromClass, r13, syncExternalThemeBackgroundInHomeView, r9);
    r15 = DYMsg(0, @selector(size));
    r16 = DYMsg(0, @selector(size));
    r17 = DYMsg(objc_getClass("NSString"), @selector(stringWithFormat:), @"%@:%.0fx%.0.0f:exp=%d");
    r18 = DYMsg(r7, @selector(lastLoggedExternalProfileBgSignature));
    r19 = DYMsg(r18, @selector(isEqualToString:), r17);
    if ((r19 & 1)) goto label_0x0ad890;
    r20 = DYMsg(r7, @selector(setLastLoggedExternalProfileBgSignature:), r17);
    r21 = DYMsg(objc_getClass("TKKSRuntime"), @selector(log:), @"[ExternalTheme] scope=profile matched=%@");

label_0x0ad890: ;
    r22 = DYMsg(r7, @selector(backgroundView));
    r23 = DYMsg(r22, @selector(setExternalThemeImage:), 0);
    if (r10 == syncExternalThemeBackgroundInHomeView) goto label_0x0ad9e8;
    r24 = DYMsg(r10, @selector(isDescendantOfView:), syncExternalThemeBackgroundInHomeView);
    if (w8 != 1) goto label_0x0ad9e8;
    r25 = DYMsg(r7, @selector(maskedExternalThemeBgViews));
    r26 = DYMsg(r25, @selector(allObjects));
    r27 = DYMsg(r26, @selector(countByEnumeratingWithState:objects:count:), &local_0x30, &local_0x80, 16);
    if (!r27) goto label_0x0ad964;

label_0x0ad908: ;
    if ((*DYVal(v8)) == (*DYVal(v8))) goto label_0x0ad918;
    r28 = DYCallSDK(objc_enumerationMutation, r26);

label_0x0ad918: ;
    if (v8[0] == r10) goto label_0x0ad94c;
    r29 = hook_or_fn_0x0bd2a4(v8[0], 0);
    r30 = DYMsg(r7, @selector(maskedExternalThemeBgViews));
    r31 = DYMsg(r30, @selector(removeObject:), v8[0]);
    if ((0 + 1) < r27) goto label_0x0ad90c;
    r32 = DYMsg(r26, @selector(countByEnumeratingWithState:objects:count:), &local_0x30, &local_0x80, 16);
    if (r32) goto label_0x0ad908;
    r33 = hook_or_fn_0x0bd2a4(r10, 1, &local_0x30, &local_0x80);
    r34 = DYMsg(r7, @selector(maskedExternalThemeBgViews));
    r35 = DYMsg(r34, @selector(addObject:), r10);
    goto label_0x0ad9ec;
    r36 = DYMsg(r34, @selector(restoreMaskedExternalThemeBackgroundViews));
    r37 = DYMsg(r34, @selector(lastLoggedExternalProfileBgSignature));
    r38 = DYMsg(r37, @selector(length));
    if (!r38) goto label_0x0ad9cc;
    r39 = DYMsg(r34, @selector(setLastLoggedExternalProfileBgSignature:), 0);
    r40 = DYMsg(objc_getClass("TKKSRuntime"), @selector(log:), @"[ExternalTheme] scope=profile cleared");

label_0x0ad9cc: ;
    r41 = DYMsg(r34, @selector(backgroundView));
    r42 = DYMsg(r41, @selector(setExternalThemeImage:), 0);
    goto label_0x0ad9ec;
    r43 = DYMsg(r34, @selector(restoreMaskedExternalThemeBackgroundViews));

label_0x0ad9fc: ;
    if (stack_chk_guard != v8) goto label_0x0ada14;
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
    r1 = DYMsg(objc_getClass("NSUserDefaults"), @selector(standardUserDefaults));
    r2 = DYMsg(r1, @selector(dictionaryForKey:), @"tkks.profile.cachedSnap.v1");
    r3 = DYMsg(objc_getClass("NSDictionary"), @selector(class));
    r4 = DYCallSDK(objc_opt_isKindOfClass, r2, r3, @"tkks.profile.cachedSnap.v1");
    if (!(r4 & 1)) goto label_0x0adb20;
    r5 = DYMsg(r2, @selector(objectForKeyedSubscript:), @"nickname");
    r6 = DYMsg(objc_getClass("NSString"), @selector(class));
    r7 = DYCallSDK(objc_opt_isKindOfClass, r5, r6, @"nickname");
    if (!(r7 & 1)) goto label_0x0adb20;
    r8 = DYMsg(DYMsg(objc_getClass("TKKSProfileSnapshot"), @selector(alloc)), @selector(init));
    r9 = DYMsg(r2, @selector(objectForKeyedSubscript:), @"nickname");
    r10 = DYMsg(r8, @selector(setNickname:), r9);
    r11 = DYMsg(r2, @selector(objectForKeyedSubscript:), @"douyinID");
    r12 = DYMsg(objc_getClass("NSString"), @selector(class));
    r13 = DYCallSDK(objc_opt_isKindOfClass, r11, r12, @"douyinID");
    if (!(r13 & 1)) goto label_0x0adb28;
    r14 = DYMsg(r2, @selector(objectForKeyedSubscript:), @"douyinID");
    goto label_0x0adb30;

label_0x0adb20: ;
    goto label_0x0ae0e8;

label_0x0adb28: ;
    r15 = DYMsg(0, @selector(setDouyinID:), @"");
    if (!(r13 & 1)) goto label_0x0adb40;
    r16 = DYMsg(r2, @selector(objectForKeyedSubscript:), @"signature");
    r17 = DYMsg(objc_getClass("NSString"), @selector(class));
    r18 = DYCallSDK(objc_opt_isKindOfClass, r16, r17, @"signature");
    if (!(r18 & 1)) goto label_0x0adb8c;
    r19 = DYMsg(r2, @selector(objectForKeyedSubscript:), @"signature");
    goto label_0x0adb94;

label_0x0adb8c: ;
    r20 = DYMsg(0, @selector(setSignature:), @"");
    if (!(r18 & 1)) goto label_0x0adba4;
    r21 = DYMsg(objc_getClass("NSMutableDictionary"), @selector(dictionary));
    r22 = DYMsg(r2, @selector(objectForKeyedSubscript:), @"signatureLinks");
    r23 = DYMsg(objc_getClass("NSArray"), @selector(class));
    r24 = DYCallSDK(objc_opt_isKindOfClass, r22, r23, @"signatureLinks");
    if (!(r24 & 1)) goto label_0x0adc10;
    r25 = DYMsg(r2, @selector(objectForKeyedSubscript:), @"signatureLinks");
    goto label_0x0adc14;

label_0x0adc10: ;

label_0x0adc14: ;
    r26 = DYMsg(0, @selector(countByEnumeratingWithState:objects:count:), &local_0x40, &local_0x80, 16);
    if (!r26) goto label_0x0addb4;

label_0x0adc3c: ;
    if ((*DYVal(v8)) == (*DYVal(v8))) goto label_0x0adc4c;
    r27 = DYCallSDK(objc_enumerationMutation, 0);

label_0x0adc4c: ;
    r28 = DYMsg(objc_getClass("NSDictionary"), @selector(class));
    r29 = DYCallSDK(objc_opt_isKindOfClass, v8[0], r28);
    if (!(r29 & 1)) goto label_0x0add9c;
    r30 = DYMsg(v8[0], @selector(objectForKeyedSubscript:), @"loc");
    r31 = DYMsg(v8[0], @selector(objectForKeyedSubscript:), @"len");
    r32 = DYMsg(v8[0], @selector(objectForKeyedSubscript:), @"url");
    r33 = DYMsg(objc_getClass("NSNumber"), @selector(class));
    r34 = DYCallSDK(objc_opt_isKindOfClass, r30, r33, @"url");
    if (!(r34 & 1)) goto label_0x0add90;
    r35 = DYMsg(objc_getClass("NSNumber"), @selector(class));
    r36 = DYCallSDK(objc_opt_isKindOfClass, r31, r35, @"url");
    if (!(r36 & 1)) goto label_0x0add90;
    r37 = DYMsg(objc_getClass("NSString"), @selector(class));
    r38 = DYCallSDK(objc_opt_isKindOfClass, r32, r37, @"url");
    if (!(r38 & 1)) goto label_0x0add90;
    r39 = DYMsg(r32, @selector(length));
    if (!r39) goto label_0x0add90;
    r40 = DYMsg(r30, @selector(unsignedIntegerValue));
    r41 = DYMsg(r31, @selector(unsignedIntegerValue));
    r42 = DYMsg(objc_getClass("NSURL"), @selector(URLWithString:), r32);
    if (!r42) goto label_0x0add88;
    if (!r41) goto label_0x0add88;
    r43 = DYMsg(0, @selector(signature));
    r44 = DYMsg(r43, @selector(length));
    if ((r41 + r40) > v9) goto label_0x0add88;
    r45 = DYMsg(objc_getClass("NSValue"), @selector(valueWithRange:), r40);
    r46 = DYMsg(r21, @selector(setObject:forKeyedSubscript:), r42, r45);
    if ((0 + 1) < r26) goto label_0x0adc40;
    r47 = DYMsg(0, @selector(countByEnumeratingWithState:objects:count:), &local_0x40, &local_0x80, 16);
    if (r47) goto label_0x0adc3c;
    r48 = DYMsg(r21, @selector(copy));
    r49 = DYMsg(0, @selector(setSignatureLinks:), r48);
    r50 = DYMsg(r2, @selector(objectForKeyedSubscript:), @"locationText");
    r51 = DYMsg(objc_getClass("NSString"), @selector(class));
    r52 = DYCallSDK(objc_opt_isKindOfClass, r50, r51, @"locationText", &local_0x80);
    if (!(r52 & 1)) goto label_0x0ade24;
    r53 = DYMsg(r2, @selector(objectForKeyedSubscript:), @"locationText");
    goto label_0x0ade2c;

label_0x0ade24: ;
    r54 = DYMsg(0, @selector(setLocationText:), @"");
    if (!(r52 & 1)) goto label_0x0ade3c;
    r55 = DYMsg(r2, @selector(objectForKeyedSubscript:), @"avatarURL");
    r56 = DYMsg(objc_getClass("NSString"), @selector(class));
    r57 = DYCallSDK(objc_opt_isKindOfClass, r55, r56, @"avatarURL");
    if (!(r57 & 1)) goto label_0x0ade88;
    r58 = DYMsg(r2, @selector(objectForKeyedSubscript:), @"avatarURL");
    goto label_0x0ade8c;

label_0x0ade88: ;
    r59 = DYMsg(0, @selector(setAvatarURL:), 0);
    if (!(r57 & 1)) goto label_0x0ade9c;
    r60 = DYMsg(r2, @selector(objectForKeyedSubscript:), @"coverURL");
    r61 = DYMsg(objc_getClass("NSString"), @selector(class));
    r62 = DYCallSDK(objc_opt_isKindOfClass, r60, r61, @"coverURL");
    if (!(r62 & 1)) goto label_0x0adee8;
    r63 = DYMsg(r2, @selector(objectForKeyedSubscript:), @"coverURL");
    goto label_0x0adeec;

label_0x0adee8: ;
    r64 = DYMsg(0, @selector(setCoverURL:), 0);
    if (!(r62 & 1)) goto label_0x0adefc;
    r65 = DYMsg(r2, @selector(objectForKeyedSubscript:), @"praiseText");
    r66 = DYMsg(objc_getClass("NSString"), @selector(class));
    r67 = DYCallSDK(objc_opt_isKindOfClass, r65, r66, @"praiseText");
    if (!(r67 & 1)) goto label_0x0adf48;
    r68 = DYMsg(r2, @selector(objectForKeyedSubscript:), @"praiseText");
    goto label_0x0adf4c;
    r69 = DYMsg(0, @selector(setPraiseText:), @"0");
    if (!(r67 & 1)) goto label_0x0adf5c;
    r70 = DYMsg(r2, @selector(objectForKeyedSubscript:), @"mutualText");
    r71 = DYMsg(objc_getClass("NSString"), @selector(class));
    r72 = DYCallSDK(objc_opt_isKindOfClass, r70, r71, @"mutualText");
    if (!(r72 & 1)) goto label_0x0adfa8;
    r73 = DYMsg(r2, @selector(objectForKeyedSubscript:), @"mutualText");
    goto label_0x0adfac;
    r74 = DYMsg(0, @selector(setMutualText:), @"0");
    if (!(r72 & 1)) goto label_0x0adfbc;
    r75 = DYMsg(r2, @selector(objectForKeyedSubscript:), @"followingText");
    r76 = DYMsg(objc_getClass("NSString"), @selector(class));
    r77 = DYCallSDK(objc_opt_isKindOfClass, r75, r76, @"followingText");
    if (!(r77 & 1)) goto label_0x0ae008;
    r78 = DYMsg(r2, @selector(objectForKeyedSubscript:), @"followingText");
    goto label_0x0ae00c;
    r79 = DYMsg(0, @selector(setFollowingText:), @"0");
    if (!(r77 & 1)) goto label_0x0ae01c;
    r80 = DYMsg(r2, @selector(objectForKeyedSubscript:), @"followerText");
    r81 = DYMsg(objc_getClass("NSString"), @selector(class));
    r82 = DYCallSDK(objc_opt_isKindOfClass, r80, r81, @"followerText");
    if (!(r82 & 1)) goto label_0x0ae068;
    r83 = DYMsg(r2, @selector(objectForKeyedSubscript:), @"followerText");
    goto label_0x0ae06c;
    r84 = DYMsg(0, @selector(setFollowerText:), @"0");
    if (!(r82 & 1)) goto label_0x0ae07c;
    r85 = DYMsg(r2, @selector(objectForKeyedSubscript:), @"visitorCount");
    r86 = DYCallSDK(objc_opt_respondsToSelector, r85, @selector(integerValue), @"visitorCount");
    if (!(r86 & 1)) goto label_0x0ae0c8;
    r87 = DYMsg(r2, @selector(objectForKeyedSubscript:), @"visitorCount");
    r88 = DYMsg(r87, @selector(integerValue));
    goto label_0x0ae0cc;

label_0x0ae0c8: ;

label_0x0ae0cc: ;
    r89 = DYMsg(0, @selector(setVisitorCount:), v2);
    if (!(r86 & 1)) goto label_0x0ae0dc;
    if (stack_chk_guard != v8) goto label_0x0ae100;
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
    r1 = DYMsg(saveCachedSnapshotIfReal, @selector(nickname));
    r2 = DYMsg(r1, @selector(length));
    if (!r2) goto label_0x0ae450;
    r3 = DYMsg(saveCachedSnapshotIfReal, @selector(nickname));
    r4 = DYMsg(r3, @selector(isEqualToString:), @"抖音用户");
    if ((r4 & 1)) goto label_0x0ae454;
    r5 = DYMsg(objc_getClass("NSMutableDictionary"), @selector(dictionary));
    r6 = DYMsg(saveCachedSnapshotIfReal, @selector(nickname));
    r7 = DYMsg(r5, @selector(setObject:forKeyedSubscript:), ((r6 == 0) ? DYVal(@"" ) : DYVal(r6)), @"nickname");
    r8 = DYMsg(saveCachedSnapshotIfReal, @selector(douyinID));
    r9 = DYMsg(r5, @selector(setObject:forKeyedSubscript:), ((r8 == 0) ? DYVal(@"" ) : DYVal(r8)), @"douyinID");
    r10 = DYMsg(saveCachedSnapshotIfReal, @selector(signature));
    r11 = DYMsg(r5, @selector(setObject:forKeyedSubscript:), ((r10 == 0) ? DYVal(@"" ) : DYVal(r10)), @"signature");
    r12 = DYMsg(saveCachedSnapshotIfReal, @selector(signatureLinks));
    r13 = DYMsg(r12, @selector(count));
    if (!r13) goto label_0x0ae2a0;
    r14 = DYMsg(saveCachedSnapshotIfReal, @selector(signatureLinks));
    r15 = DYMsg(r14, @selector(count));
    r16 = DYMsg(objc_getClass("NSMutableArray"), @selector(arrayWithCapacity:), r15);
    r17 = DYMsg(saveCachedSnapshotIfReal, @selector(signatureLinks));
    r18 = DYMsg(r17, @selector(enumerateKeysAndObjectsUsingBlock:), &local_0x8);
    r19 = DYMsg(r16, @selector(count));
    if (!r19) goto label_0x0ae298;
    r20 = DYMsg(r5, @selector(setObject:forKeyedSubscript:), r16, @"signatureLinks");

label_0x0ae2a0: ;
    r21 = DYMsg(saveCachedSnapshotIfReal, @selector(locationText));
    r22 = DYMsg(r5, @selector(setObject:forKeyedSubscript:), ((r21 == 0) ? DYVal(@"" ) : DYVal(r21)), @"locationText");
    r23 = DYMsg(saveCachedSnapshotIfReal, @selector(avatarURL));
    r24 = DYMsg(r23, @selector(length));
    if (!r24) goto label_0x0ae308;
    r25 = DYMsg(saveCachedSnapshotIfReal, @selector(avatarURL));
    r26 = DYMsg(r5, @selector(setObject:forKeyedSubscript:), r25, @"avatarURL");

label_0x0ae308: ;
    r27 = DYMsg(saveCachedSnapshotIfReal, @selector(coverURL));
    r28 = DYMsg(r27, @selector(length));
    if (!r28) goto label_0x0ae348;
    r29 = DYMsg(saveCachedSnapshotIfReal, @selector(coverURL));
    r30 = DYMsg(r5, @selector(setObject:forKeyedSubscript:), r29, @"coverURL");

label_0x0ae348: ;
    r31 = DYMsg(saveCachedSnapshotIfReal, @selector(praiseText));
    r32 = DYMsg(r5, @selector(setObject:forKeyedSubscript:), ((r31 == 0) ? DYVal(@"0" ) : DYVal(r31)), @"praiseText");
    r33 = DYMsg(saveCachedSnapshotIfReal, @selector(mutualText));
    r34 = DYMsg(r5, @selector(setObject:forKeyedSubscript:), ((r33 == 0) ? DYVal(@"0" ) : DYVal(r33)), @"mutualText");
    r35 = DYMsg(saveCachedSnapshotIfReal, @selector(followingText));
    r36 = DYMsg(r5, @selector(setObject:forKeyedSubscript:), ((r35 == 0) ? DYVal(@"0" ) : DYVal(r35)), @"followingText");
    r37 = DYMsg(saveCachedSnapshotIfReal, @selector(followerText));
    r38 = DYMsg(r5, @selector(setObject:forKeyedSubscript:), ((r37 == 0) ? DYVal(@"0" ) : DYVal(r37)), @"followerText");
    r39 = DYMsg(saveCachedSnapshotIfReal, @selector(visitorCount));
    r40 = DYMsg(objc_getClass("NSNumber"), @selector(numberWithInteger:), ((r37 == 0) ? DYVal(@"0" ) : DYVal(r37)));
    r41 = DYMsg(r5, @selector(setObject:forKeyedSubscript:), r40, @"visitorCount");
    r42 = DYMsg(objc_getClass("NSUserDefaults"), @selector(standardUserDefaults));
    r43 = DYMsg(r42, @selector(setObject:forKey:), r5, @"tkks.profile.cachedSnap.v1");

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
    r1 = DYCallSDK(dispatch_async, dispatch_main_q, &local_0x8);
    return;
}

// [0x0ae48c..0x0ae568]
- (BOOL)isUnderUserHomeVC:(id)isUnderUserHomeVC {
    DYVal r1, r2, r3, r4, r5, r6, r7;
    DYVal v30;
    if (!isUnderUserHomeVC) goto label_0x0ae524;
    r1 = DYMsg(isUnderUserHomeVC, @selector(class));
    r2 = DYCallSDK(NSStringFromClass, r1, v30, isUnderUserHomeVC);
    r3 = DYMsg(r2, @selector(containsString:), @"UserDetail");
    r4 = DYMsg(self, @selector(userHomeVC));
    if (r3) goto label_0x0ae52c;
    if (isUnderUserHomeVC == r4) goto label_0x0ae540;
    r5 = DYMsg(r2, @selector(isEqualToString:), @"AWEUserHomeViewControllerV2");
    if ((r5 & 1)) goto label_0x0ae54c;
    r6 = DYMsg(isUnderUserHomeVC, @selector(parentViewController));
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
    r1 = DYMsg(underVC, @selector(class));
    r2 = DYCallSDK(NSStringFromClass, r1, v30, findChildVCOfClassName, underVC);
    r3 = DYMsg(r2, @selector(isEqualToString:), findChildVCOfClassName);
    if (!r3) goto label_0x0ae5bc;
    goto label_0x0ae628;
    r4 = DYMsg(underVC, @selector(childViewControllers));
    r5 = DYMsg(r4, @selector(countByEnumeratingWithState:objects:count:), &local_0x0, &local_0x48, 16);
    if (!r5) goto label_0x0ae618;

label_0x0ae5dc: ;
    if ((*DYVal(v8)) == (*stack_chk_guard)) goto label_0x0ae5ec;
    r6 = DYCallSDK(objc_enumerationMutation, r4);
    r7 = DYMsg(self, @selector(findChildVCOfClassName:underVC:depth:), findChildVCOfClassName, (*DYVal(v8))[0], (depth - 1));
    if (r7) goto label_0x0ae624;
    if ((0 + 1) < r5) goto label_0x0ae5e0;
    r8 = DYMsg(r4, @selector(countByEnumeratingWithState:objects:count:), &local_0x0, &local_0x48, 16);
    if (r8) goto label_0x0ae5dc;
    goto label_0x0ae628;
    if (stack_chk_guard != (*DYVal(v8))) goto label_0x0ae644;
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
    r1 = DYMsg(inView, @selector(class));
    r2 = DYCallSDK(NSStringFromClass, r1, v30, findSubviewOfClassNameContaining, inView);
    r3 = DYMsg(r2, @selector(containsString:), findSubviewOfClassNameContaining);
    if (!r3) goto label_0x0ae6a0;
    goto label_0x0ae70c;
    r4 = DYMsg(inView, @selector(subviews));
    r5 = DYMsg(r4, @selector(countByEnumeratingWithState:objects:count:), &local_0x0, &local_0x48, 16);
    if (!r5) goto label_0x0ae6fc;

label_0x0ae6c0: ;
    if ((*DYVal(v8)) == (*stack_chk_guard)) goto label_0x0ae6d0;
    r6 = DYCallSDK(objc_enumerationMutation, r4);
    r7 = DYMsg(self, @selector(findSubviewOfClassNameContaining:inView:depth:), findSubviewOfClassNameContaining, (*DYVal(v8))[0], (depth - 1));
    if (r7) goto label_0x0ae708;
    if ((0 + 1) < r5) goto label_0x0ae6c4;
    r8 = DYMsg(r4, @selector(countByEnumeratingWithState:objects:count:), &local_0x0, &local_0x48, 16);
    if (r8) goto label_0x0ae6c0;
    goto label_0x0ae70c;
    if (stack_chk_guard != (*DYVal(v8))) goto label_0x0ae728;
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
    r1 = DYMsg(self, @selector(isUnderUserHomeVC:), isMyProfileHeaderVC);
    if (!r1) goto label_0x0ae76c;
    r2 = DYMsg(self, @selector(setHeaderContainerVC:), isMyProfileHeaderVC);
    goto label_0x0ae834;

label_0x0ae764: ;
    goto label_0x0ae834;

label_0x0ae76c: ;
    r3 = DYMsg(0, @selector(userHomeVC));
    if (!r3) goto label_0x0ae81c;
    r4 = DYMsg(objc_getClass("TKKSRuntime"), @selector(safeObjectFrom:selectors:), r3, @[@"tabListViewController", @"currentTabListViewController"]);
    r5 = DYMsg(objc_getClass("TKKSRuntime"), @selector(safeObjectFrom:selectors:), r4, @[@"headerViewController"]);
    if (r5 == isMyProfileHeaderVC) goto label_0x0ae80c;
    r6 = DYMsg(r3, @selector(isViewLoaded));
    if (!r6) goto label_0x0ae824;
    r7 = DYMsg(isMyProfileHeaderVC, @selector(isViewLoaded));
    if (!r7) goto label_0x0ae824;
    r8 = DYMsg(isMyProfileHeaderVC, @selector(view));
    r9 = DYMsg(r3, @selector(view));
    r10 = DYMsg(r8, @selector(isDescendantOfView:), r9);
    if (!r10) goto label_0x0ae824;
    r11 = DYMsg(0, @selector(setHeaderContainerVC:), isMyProfileHeaderVC);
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
    r1 = DYMsg(self, @selector(mySegmentView));
    if (isMySegmentView == r1) goto label_0x0ae8f8;
    r2 = DYMsg(self, @selector(userHomeVC));
    if (!r2) goto label_0x0ae900;
    r3 = DYMsg(objc_getClass("TKKSRuntime"), @selector(safeObjectFrom:selectors:), r2, @[@"tabListViewController", @"currentTabListViewController"]);
    r4 = DYMsg(objc_getClass("TKKSRuntime"), @selector(safeObjectFrom:selectors:), r3, @[@"segmentView"]);
    if (r4 != isMySegmentView) goto label_0x0ae8e4;
    r5 = DYMsg(self, @selector(setMySegmentView:), r4);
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
    r1 = DYMsg(self, @selector(enforceNativeSilenceDuringScroll));
    r2 = DYMsg(self, @selector(refreshScheduled));
    if ((r2 & 1)) goto label_0x0ae97c;
    r3 = DYMsg(self, @selector(setRefreshScheduled:), 1);
    *(v29 - 0x18) = /* weak */ self;
    r4 = DYCallSDK(dispatch_time, 0, 0x1c9c380, 1);
    r5 = DYCallSDK(dispatch_after, r4, dispatch_main_q, &local_0x0);

label_0x0ae97c: ;
    return;
}

// [0x0ae984..0x0ae9fc]
- (id)profilePagerTabHelperForList:(id)profilePagerTabHelperForList {
    DYVal r1, r2, r3, r4;
    r1 = DYMsg(objc_getClass("TKKSRuntime"), @selector(safeObjectFrom:selectors:), profilePagerTabHelperForList, @[@"dataSource"]);
    r2 = DYCallSDK(NSSelectorFromString, @"tabListItemForTabListViewController:atIndex:", profilePagerTabHelperForList, @[@"dataSource"]);
    r3 = DYCallSDK(objc_opt_respondsToSelector, r1, r2, profilePagerTabHelperForList, @[@"dataSource"]);
    if (!(r3 & 1)) goto label_0x0ae9e8;
    r4 = DYMsg(objc_getClass("TKKSRuntime"), @selector(safeObjectFrom:selectors:), r1, @[@"tabHelper"]);
    goto label_0x0ae9ec;

label_0x0ae9e8: ;
    return 0;

label_0x0ae9ec: ;
    return (id)DYVal();
}

// [0x0ae9fc..0x0aea80]
- (BOOL)hasMappedProfileTabs {
    DYVal r1, r2, r3, r4, r5;
    r1 = DYMsg(objc_getClass("TKKSConfig"), @selector(shared));
    r2 = DYMsg(r1, @selector(profileGlassEnabled));
    if (!r2) goto label_0x0aea60;
    r3 = DYMsg(self, @selector(mappedProfileTabList));
    if (!r3) goto label_0x0aea68;
    r4 = DYMsg(self, @selector(visibleProfileTabTypes));
    r5 = DYMsg(r4, @selector(count));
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
    r1 = DYMsg(objc_getClass("NSString"), @selector(class));
    r2 = DYCallSDK(objc_opt_isKindOfClass, urlStringFromAWEURLModel, r1, urlStringFromAWEURLModel);
    if (!(r2 & 1)) goto label_0x0aeabc;
    goto label_0x0aec04;

label_0x0aeabc: ;
    r3 = DYMsg(objc_getClass("NSURL"), @selector(class));
    r4 = DYCallSDK(objc_opt_isKindOfClass, urlStringFromAWEURLModel, r3);
    if (!(r4 & 1)) goto label_0x0aeae4;
    r5 = DYMsg(urlStringFromAWEURLModel, @selector(absoluteString));
    goto label_0x0aec04;

label_0x0aeae4: ;
    r6 = DYMsg(objc_getClass("NSArray"), @selector(class));
    r7 = DYCallSDK(objc_opt_isKindOfClass, urlStringFromAWEURLModel, r6);
    if (!(r7 & 1)) goto label_0x0aeb58;
    r8 = DYMsg(urlStringFromAWEURLModel, @selector(countByEnumeratingWithState:objects:count:), &local_0x0, &local_0x48, 16);
    if (!r8) goto label_0x0aeb4c;

label_0x0aeb0c: ;
    if ((*DYVal(v8)) == (*DYVal(v8))) goto label_0x0aeb1c;
    r9 = DYCallSDK(objc_enumerationMutation, urlStringFromAWEURLModel);
    r10 = DYMsg(self, @selector(urlStringFromAWEURLModel:), (*DYVal(v8))[0]);
    r11 = DYMsg(r10, @selector(length));
    if (r11) goto label_0x0aebc8;
    if ((0 + 1) < r8) goto label_0x0aeb10;
    r12 = DYMsg(urlStringFromAWEURLModel, @selector(countByEnumeratingWithState:objects:count:), &local_0x0, &local_0x48, 16);
    if (r12) goto label_0x0aeb0c;

label_0x0aeb50: ;
    goto label_0x0aec04;
    r13 = DYMsg(objc_getClass("TKKSRuntime"), @selector(safeObjectFrom:selectors:), urlStringFromAWEURLModel, @[@"originURLList", @"URLList", @"urlList"]);
    r14 = DYMsg(r12[0xc48], @selector(class));
    r15 = DYCallSDK(objc_opt_isKindOfClass, r13, r14, urlStringFromAWEURLModel, @[@"originURLList", @"URLList", @"urlList"]);
    if (!(r15 & 1)) goto label_0x0aebc0;
    r16 = DYMsg(r13, @selector(count));
    if (!r16) goto label_0x0aebc0;
    r17 = DYMsg(r13, @selector(firstObject));
    r18 = DYMsg(DYVal(0)[0xb88], @selector(class));
    r19 = DYCallSDK(objc_opt_isKindOfClass, r17, r18, urlStringFromAWEURLModel, @[@"originURLList", @"URLList", @"urlList"]);
    if (!(r19 & 1)) goto label_0x0aebd0;
    goto label_0x0aebf8;

label_0x0aebc0: ;
    goto label_0x0aebfc;

label_0x0aebc8: ;
    goto label_0x0aec00;
    r20 = DYMsg((*DYVal(v8))[0xf68], @selector(class));
    r21 = DYCallSDK(objc_opt_isKindOfClass, r17, r20);
    if (!(r21 & 1)) goto label_0x0aebf4;
    r22 = DYMsg(r17, @selector(absoluteString));
    goto label_0x0aebf8;

label_0x0aebf4: ;

label_0x0aebfc: ;

label_0x0aec00: ;
    if (stack_chk_guard != v8) goto label_0x0aec1c;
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
    r1 = DYMsg(v0, @selector(stringWithFormat:), v2);
    return r1;
}

// [0x0aecb4..0x0aedb4]
- (NSInteger)extractDigitsFromView:(id)extractDigitsFromView {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12, r13;
    DYVal local_0x0, local_0x48;
    DYVal stack_chk_guard, v0, v8;
    if (!extractDigitsFromView) goto label_0x0aed88;
    r1 = DYMsg(objc_getClass("UIButton"), @selector(class));
    r2 = DYCallSDK(objc_opt_isKindOfClass, extractDigitsFromView, r1, extractDigitsFromView);
    if (!(r2 & 1)) goto label_0x0aed00;
    r3 = DYMsg(extractDigitsFromView, @selector(currentTitle));
    r4 = DYMsg(self, @selector(firstIntegerInString:), r3);
    if (r4 > 0) goto label_0x0aed98;
    r5 = DYMsg(objc_getClass("UILabel"), @selector(class));
    r6 = DYCallSDK(objc_opt_isKindOfClass, extractDigitsFromView, r5, r3);
    if (!(r6 & 1)) goto label_0x0aed30;
    r7 = DYMsg(extractDigitsFromView, @selector(text));
    r8 = DYMsg(self, @selector(firstIntegerInString:), r7);
    if (r8 > 0) goto label_0x0aed98;
    r9 = DYMsg(extractDigitsFromView, @selector(subviews));
    r10 = DYMsg(r9, @selector(countByEnumeratingWithState:objects:count:), &local_0x0, &local_0x48, 16);
    if (!r10) goto label_0x0aed80;

label_0x0aed4c: ;
    if ((*DYVal(v8)) == @selector(iconOnlyMode)) goto label_0x0aed5c;
    r11 = DYCallSDK(objc_enumerationMutation, r9);
    r12 = DYMsg(self, @selector(extractDigitsFromView:), (*DYVal(v8))[0]);
    if (r12 > 0) goto label_0x0aed90;
    if ((0 + 1) < r10) goto label_0x0aed50;
    r13 = DYMsg(r9, @selector(countByEnumeratingWithState:objects:count:), &local_0x0, &local_0x48, 16);
    if (r13) goto label_0x0aed4c;

label_0x0aed80: ;
    goto label_0x0aed94;

label_0x0aed88: ;
    goto label_0x0aed98;

label_0x0aed90: ;
    if (stack_chk_guard != v8) goto label_0x0aedb0;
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
    r1 = DYMsg(firstIntegerInString, @selector(length));
    if (!r1) goto label_0x0aee34;
    r2 = DYMsg(objc_getClass("NSCharacterSet"), @selector(decimalDigitCharacterSet));
    r3 = DYMsg(objc_getClass("NSScanner"), @selector(scannerWithString:), firstIntegerInString);
    r4 = DYMsg(r3, @selector(scanUpToCharactersFromSet:intoString:), r2, 0);
    r5 = DYMsg(r3, @selector(scanInteger:), &local_0x8);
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
    r1 = DYMsg(self, @selector(userHomeVC));
    r2 = DYMsg(objc_getClass("TKKSRuntime"), @selector(safeObjectFrom:selectors:), r1, @[@"userModel"]);
    if (r2) goto label_0x0aeeec;
    r3 = DYMsg(self, @selector(headerContainerVC));
    if (!r3) goto label_0x0aeee8;
    r4 = DYMsg(self, @selector(headerContainerVC));
    r5 = DYMsg(objc_getClass("TKKSRuntime"), @selector(safeObjectFrom:selectors:), r4, @[@"user"]);
    goto label_0x0aeeec;

label_0x0aeee8: ;

label_0x0aeeec: ;
    r6 = DYMsg(DYMsg(objc_getClass("TKKSProfileSnapshot"), @selector(alloc)), @selector(init));
    r7 = DYMsg(objc_getClass("TKKSRuntime"), @selector(safeStringFrom:selectors:), 0, @[@"nickname"]);
    r8 = DYMsg(r6, @selector(setNickname:), ((r7 == 0) ? DYVal(@"抖音用户" ) : DYVal(r7)));
    r9 = DYMsg(objc_getClass("TKKSRuntime"), @selector(safeStringFrom:selectors:), 0, @[@"customID", @"uniqueID"]);
    r10 = DYMsg(objc_getClass("TKKSRuntime"), @selector(safeStringFrom:selectors:), 0, @[@"shortID"]);
    r11 = DYMsg(r9, @selector(length));
    r12 = DYMsg(r6, @selector(setDouyinID:), ((r11 == 0) ? ((r10 == 0) ? DYVal(@"" ) : DYVal(r10)) : r9));
    r13 = DYMsg(objc_getClass("TKKSRuntime"), @selector(safeStringFrom:selectors:), 0, @[@"signature", @"profileSignature"]);
    if (!r13) goto label_0x0aefe4;
    r14 = DYMsg(objc_getClass("NSCharacterSet"), @selector(whitespaceAndNewlineCharacterSet));
    r15 = DYMsg(r13, @selector(stringByTrimmingCharactersInSet:), r14);
    r16 = DYMsg(r15, @selector(length));
    if (!r16) goto label_0x0af344;
    r17 = DYMsg(r6, @selector(setSignature:), r13);
    r18 = DYMsg(objc_getClass("TKKSRuntime"), @selector(safeObjectFrom:selectors:), 0, @[@"signatureExtra"]);
    r19 = DYMsg(r13, @selector(length));
    if (!r19) goto label_0x0af324;
    r20 = DYMsg(objc_getClass("NSArray"), @selector(class));
    r21 = DYCallSDK(objc_opt_isKindOfClass, r18, r20, 0, @[@"signatureExtra"]);
    if (!(r21 & 1)) goto label_0x0af324;
    r22 = DYMsg(objc_getClass("NSMutableDictionary"), @selector(dictionary));
    r23 = DYMsg(objc_getClass("NSCharacterSet"), @selector(characterSetWithCharactersInString:), @"0123456789");
    r24 = DYMsg(r23, @selector(invertedSet));
    r25 = DYMsg(r18, @selector(countByEnumeratingWithState:objects:count:), &local_0x70, &local_0xc0, 16);
    if (!r25) goto label_0x0af2fc;

label_0x0af0bc: ;
    if ((*DYVal(v8)) == @selector(iconOnlyMode)) goto label_0x0af0cc;
    r26 = DYCallSDK(objc_enumerationMutation, r18);

label_0x0af0cc: ;
    r27 = DYMsg(objc_getClass("TKKSRuntime"), @selector(safeIntegerFrom:selectors:defaultValue:), v8[0], @[@"type"], -1);
    if (!r27) goto label_0x0af0f0;
    if ((0 + 1) < r25) goto label_0x0af0c0;
    goto label_0x0af2e8;
    r28 = DYMsg(objc_getClass("TKKSRuntime"), @selector(safeIntegerFrom:selectors:defaultValue:), v8[0], @[@"start"], -1);
    r29 = DYMsg(objc_getClass("TKKSRuntime"), @selector(safeIntegerFrom:selectors:defaultValue:), v8[0], @[@"end"], -1);
    if (((r28 >> 63) & 1)) goto label_0x0af0e4;
    if ((0 + 1) <= r25) goto label_0x0af0e4;
    r30 = DYMsg(r13, @selector(length));
    if (r29 > r30) goto label_0x0af0e4;
    r31 = DYMsg(objc_getClass("TKKSRuntime"), @selector(safeStringFrom:selectors:), v8[0], @[@"userId"]);
    r32 = DYMsg(objc_getClass("TKKSRuntime"), @selector(safeStringFrom:selectors:), v8[0], @[@"secUserID"]);
    r33 = DYMsg(r31, @selector(length));
    if (!r33) goto label_0x0af1a4;
    r34 = DYMsg(r31, @selector(isEqualToString:), @"0");
    if ((r34 & 1)) goto label_0x0af1a4;
    r35 = DYMsg(r31, @selector(rangeOfCharacterFromSet:), r24);
    if (r35 != 9223372036854775807) goto label_0x0af1a4;
    goto label_0x0af1b0;
    r36 = DYMsg(r32, @selector(length));
    if (!r36) goto label_0x0af2d8;

label_0x0af1b0: ;
    r37 = DYMsg(DYMsg(objc_getClass("NSURLComponents"), @selector(alloc)), @selector(init));
    r38 = DYMsg(r37, @selector(setScheme:), @"aweme");
    r39 = DYMsg(r37, @selector(setHost:), @"user");
    if (!0) goto label_0x0af208;
    r40 = DYMsg(@"/profile/", @selector(stringByAppendingString:), r31);

label_0x0af208: ;
    r41 = DYMsg(r37, @selector(setPath:), v2);
    if (!0) goto label_0x0af218;
    r42 = DYMsg(r32, @selector(length));
    if (!r42) goto label_0x0af274;
    r43 = DYMsg(objc_getClass("NSURLQueryItem"), @selector(queryItemWithName:value:), @"sec_uid", r32);
    r44 = DYMsg(objc_getClass("NSArray"), @selector(arrayWithObjects:count:), &local_0xb8, 1);
    r45 = DYMsg(r37, @selector(setQueryItems:), r44);

label_0x0af274: ;
    r46 = DYMsg(r37, @selector(URL));
    if (!r46) goto label_0x0af2d0;
    r47 = DYMsg(r37, @selector(URL));
    r48 = DYMsg(objc_getClass("NSValue"), @selector(valueWithRange:), r28);
    r49 = DYMsg(r22, @selector(setObject:forKeyedSubscript:), r47, r48);
    goto label_0x0af0e4;

label_0x0af2e8: ;
    r50 = DYMsg(r18, @selector(countByEnumeratingWithState:objects:count:), &local_0x70, &local_0xc0, 16);
    if (r50) goto label_0x0af0bc;
    r51 = DYMsg(r22, @selector(copy));
    goto label_0x0af328;
    r52 = DYMsg(r6, @selector(setSignatureLinks:), NSDictionary0__struct);
    goto label_0x0af360;

label_0x0af344: ;
    r53 = DYMsg(r6, @selector(setSignature:), @"");
    r54 = DYMsg(r6, @selector(setSignatureLinks:), NSDictionary0__struct);

label_0x0af360: ;
    r55 = DYMsg(objc_getClass("TKKSRuntime"), @selector(safeBoolFrom:selectors:defaultValue:), 0, @[@"hideLocation"], 0);
    r56 = DYMsg(objc_getClass("NSCharacterSet"), @selector(whitespaceAndNewlineCharacterSet));
    r57 = DYMsg(objc_getClass("TKKSRuntime"), @selector(safeStringFrom:selectors:), 0, @[@"city"]);
    r58 = DYMsg(r57, @selector(stringByTrimmingCharactersInSet:), r56);
    r59 = DYMsg(objc_getClass("TKKSRuntime"), @selector(safeStringFrom:selectors:), 0, @[@"district"]);
    r60 = DYMsg(r59, @selector(stringByTrimmingCharactersInSet:), r56);
    r61 = DYMsg(objc_getClass("TKKSRuntime"), @selector(safeStringFrom:selectors:), 0, @[@"province"]);
    r62 = DYMsg(r61, @selector(stringByTrimmingCharactersInSet:), r56);
    r63 = DYMsg(objc_getClass("TKKSRuntime"), @selector(safeStringFrom:selectors:), 0, @[@"country", @"countryName"]);
    r64 = DYMsg(r63, @selector(stringByTrimmingCharactersInSet:), r56);
    r65 = DYMsg(objc_getClass("TKKSRuntime"), @selector(safeStringFrom:selectors:), 0, @[@"displayLocation", @"location"]);
    r66 = DYMsg(r65, @selector(stringByTrimmingCharactersInSet:), r56);
    r67 = DYMsg(objc_getClass("NSMutableArray"), @selector(array));
    if ((r55 & 1)) goto label_0x0af58c;
    r68 = DYMsg(r62, @selector(length));
    if (r68) goto label_0x0af4b4;
    r69 = DYMsg(r58, @selector(length));
    if (!r69) goto label_0x0af540;

label_0x0af4b4: ;
    r70 = DYMsg(r64, @selector(length));
    if (!r70) goto label_0x0af558;
    if (!1) goto label_0x0af550;
    r71 = DYMsg(r64, @selector(length));
    if (!r71) goto label_0x0af54c;
    r72 = DYMsg(r64, @selector(isEqualToString:), @"中国");
    if ((r72 & 1)) goto label_0x0af538;
    r73 = DYMsg(r64, @selector(isEqualToString:), @"中国大陆");
    if ((r73 & 1)) goto label_0x0af538;
    r74 = DYMsg(r64, @selector(isEqualToString:), @"中国内地");
    if ((r74 & 1)) goto label_0x0af538;
    r75 = DYMsg(r64, @selector(isEqualToString:), @"中华人民共和国");
    if ((r75 & 1)) goto label_0x0af538;
    r76 = DYMsg(r64, @selector(lowercaseString));
    r77 = DYMsg(r76, @selector(isEqualToString:), @"china");
    if (!(r77 & 1)) goto label_0x0af934;
    goto label_0x0af558;
    r78 = DYMsg(r60, @selector(length));
    goto label_0x0af4b8;
    r79 = hook_or_fn_0x0c1330(r67, r64, @"china");
    r80 = hook_or_fn_0x0c1330(r67, r62, @"china");
    r81 = hook_or_fn_0x0c1330(r67, r58, @"china");
    r82 = hook_or_fn_0x0c1330(r67, r60, @"china");
    r83 = DYMsg(r67, @selector(count));
    if (r83) goto label_0x0af58c;
    r84 = DYMsg(r66, @selector(length));
    if (!r84) goto label_0x0af58c;
    r85 = DYMsg(r67, @selector(addObject:), r66);
    r86 = DYMsg(r67, @selector(count));
    if (r86) goto label_0x0af628;
    r87 = DYMsg(objc_getClass("TKKSRuntime"), @selector(safeStringFrom:selectors:), 0, @[@"ipLocation", @"iplocation"]);
    r88 = DYMsg(r87, @selector(stringByTrimmingCharactersInSet:), r56);
    r89 = DYMsg(r88, @selector(length));
    if (!r89) goto label_0x0af624;
    r90 = DYMsg(r88, @selector(containsString:), @"IP");
    if ((r90 & 1)) goto label_0x0af5ec;
    r91 = DYMsg(r88, @selector(containsString:), @"属地");
    if (!r91) goto label_0x0af5f8;
    goto label_0x0af61c;

label_0x0af5f8: ;
    r92 = DYMsg(objc_getClass("NSString"), @selector(stringWithFormat:), @"IP：%@");
    r93 = DYMsg(r67, @selector(addObject:), r92);

label_0x0af628: ;
    r94 = DYMsg(r67, @selector(componentsJoinedByString:), @" · ");
    r95 = DYMsg(r6, @selector(setLocationText:), r94);
    r96 = DYMsg(objc_getClass("TKKSRuntime"), @selector(safeObjectFrom:selectors:), 0, @[@"avatarLarger", @"avatar300", @"avatarMedium", @"avatarThumb"]);
    r97 = DYMsg(self, @selector(urlStringFromAWEURLModel:), r96);
    r98 = DYMsg(r6, @selector(setAvatarURL:), r97);
    r99 = DYMsg(objc_getClass("TKKSRuntime"), @selector(safeObjectFrom:selectors:), 0, @[@"profileCover", @"whiteProfileCover"]);
    r100 = DYMsg(self, @selector(urlStringFromAWEURLModel:), r99);
    r101 = DYMsg(r6, @selector(setCoverURL:), r100);
    r102 = DYMsg(objc_getClass("TKKSRuntime"), @selector(safeStringFrom:selectors:), 0, @[@"totalFavoriteStr"]);
    r103 = DYMsg(objc_getClass("TKKSRuntime"), @selector(safeIntegerFrom:selectors:defaultValue:), 0, @[@"favoritedCount"], 0);
    r104 = DYMsg(r102, @selector(length));
    if (r104) goto label_0x0af730;
    r105 = DYMsg(self, @selector(formatCountNumber:), r103);
    r106 = DYMsg(r6, @selector(setPraiseText:), r105);
    if (r104) goto label_0x0af744;

label_0x0af744: ;
    r107 = DYMsg(self, @selector(mutualComponent));
    r108 = DYMsg(objc_getClass("TKKSRuntime"), @selector(safeIntegerFrom:selectors:defaultValue:), r107, @[@"mutualCount"], -1);
    if (!((r108 >> 63) & 1)) goto label_0x0af79c;
    r109 = DYMsg(objc_getClass("TKKSRuntime"), @selector(safeIntegerFrom:selectors:defaultValue:), 0, @[@"friendsCount", @"friendCount"], 0);
    r110 = DYMsg(self, @selector(formatCountNumber:), r109);
    r111 = DYMsg(r6, @selector(setMutualText:), r110);
    r112 = DYMsg(objc_getClass("TKKSRuntime"), @selector(safeIntegerFrom:selectors:defaultValue:), 0, @[@"followingCount"], 0);
    r113 = DYMsg(self, @selector(formatCountNumber:), r112);
    r114 = DYMsg(r6, @selector(setFollowingText:), r113);
    r115 = DYMsg(objc_getClass("TKKSRuntime"), @selector(safeStringFrom:selectors:), 0, @[@"followerCountStr", @"allFollowersCountStr"]);
    r116 = DYMsg(objc_getClass("TKKSRuntime"), @selector(safeIntegerFrom:selectors:defaultValue:), 0, @[@"followerCount"], 0);
    r117 = DYMsg(r115, @selector(length));
    if (r117) goto label_0x0af844;
    r118 = DYMsg(self, @selector(formatCountNumber:), r116);

label_0x0af844: ;
    r119 = DYMsg(r6, @selector(setFollowerText:), r118);
    if (r117) goto label_0x0af858;
    r120 = DYMsg(objc_getClass("TKKSRuntime"), @selector(safeIntegerFrom:selectors:defaultValue:), 0, @[@"profileVisitorCount"], 0);
    if (r120 > 0) goto label_0x0af8d0;
    r121 = DYMsg(self, @selector(visitorItemController));
    if (!r121) goto label_0x0af8d0;
    r122 = DYMsg(self, @selector(visitorItemController));
    r123 = DYMsg(objc_getClass("TKKSRuntime"), @selector(safeObjectFrom:selectors:), r122, @[@"visitorButton"]);
    r124 = DYMsg(self, @selector(extractDigitsFromView:), r123);

label_0x0af8d0: ;
    r125 = DYMsg(r6, @selector(setVisitorCount:), v2);
    if (stack_chk_guard != v8) goto label_0x0af950;
    return r6;

label_0x0af934: ;
    r126 = DYMsg(r102, @selector(isEqualToString:), @"cn");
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
    r1 = DYMsg(self, @selector(editorialHeaderView));
    if (r1) goto label_0x0af9d0;
    r2 = DYMsg(DYMsg(objc_getClass("TKKSProfileEditorialHeaderView"), @selector(alloc)), @selector(initWithFrame:), CGRectMake(d0, d1, d2, d3));
    r3 = DYMsg(self, @selector(setEditorialHeaderView:), r2);
    r4 = DYMsg(self, @selector(editorialHeaderView));
    r5 = DYMsg(r4, @selector(setTag:), 0xbdf77);
    r6 = DYMsg(self, @selector(editorialHeaderView));
    r7 = DYMsg(r6, @selector(setDelegate:), self);
    r8 = DYMsg(objc_getClass("TKKSConfig"), @selector(shared));
    r9 = DYMsg(r8, @selector(profileMode));
    r10 = DYMsg(self, @selector(editorialHeaderView));
    r11 = DYMsg(r10, @selector(setProfileMode:), r9);
    r12 = DYMsg(r8, @selector(visibleProfileComponents));
    r13 = DYMsg(self, @selector(editorialHeaderView));
    r14 = DYMsg(r13, @selector(setVisibleComponents:), r12);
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
    r1 = DYMsg(self, @selector(prepareProfileHeader));
    r2 = DYMsg(self, @selector(lastSnapshot));
    if (!r2) goto label_0x0afa78;
    goto label_0x0afa8c;

label_0x0afa78: ;
    r3 = DYMsg(self, @selector(buildSnapshot));
    r4 = DYMsg(self, @selector(editorialHeaderView));
    r5 = DYMsg(r4, @selector(applySnapshot:), r3);
    r6 = DYMsg(editorialHeaderHeightForVC, @selector(isViewLoaded));
    if (!(r6 & 1)) goto label_0x0afacc;
    r7 = DYMsg(editorialHeaderHeightForVC, @selector(view));
    goto label_0x0afadc;

label_0x0afacc: ;
    r8 = DYMsg(objc_getClass("UIScreen"), @selector(mainScreen));
    r9 = DYMsg(r8, @selector(bounds));
    if (d8 <= 100) goto label_0x0afb04;
    r10 = DYMsg(objc_getClass("UIScreen"), @selector(mainScreen));
    r11 = DYMsg(r10, @selector(bounds));
    r12 = DYMsg(editorialHeaderHeightForVC, @selector(isViewLoaded));
    if (!r12) goto label_0x0afb28;
    r13 = DYMsg(editorialHeaderHeightForVC, @selector(view));
    goto label_0x0afb68;

label_0x0afb28: ;
    r14 = DYMsg(self, @selector(userHomeVC));
    r15 = DYMsg(r14, @selector(isViewLoaded));
    if (!r15) goto label_0x0afb70;
    r16 = DYMsg(self, @selector(userHomeVC));
    r17 = DYMsg(r16, @selector(view));

label_0x0afb68: ;
    goto label_0x0afb78;

label_0x0afb70: ;

label_0x0afb78: ;
    r18 = hook_or_fn_0x0c0bbc(0);
    if (!0) goto label_0x0afb90;

label_0x0afb90: ;
    r19 = DYMsg(self, @selector(editorialHeaderView));
    r20 = DYMsg(r19, @selector(preferredHeightForWidth:safeAreaTop:), v2, v3);
    return d0;

label_0x0afa8c: ;
label_0x0afadc: ;
label_0x0afb04: ;
    return (double)DYVal();
}

// [0x0afbcc..0x0afbe4]
- (double)reportedNativeHeaderHeightForVC:(id)reportedNativeHeaderHeightForVC {
    DYVal r1;
    r1 = DYMsg(self, @selector(editorialHeaderHeightForVC:), reportedNativeHeaderHeightForVC);
    return (reportedNativeHeaderHeightForVC + 16);
}

// [0x0afbe4..0x0afca0]
- (BOOL)isViewInMyProfileHome:(id)isViewInMyProfileHome {
    DYVal r1, r2, r3, r4, r5, r6, r7;
    if (!isViewInMyProfileHome) goto label_0x0afc74;
    r1 = DYMsg(objc_getClass("TKKSConfig"), @selector(shared));
    r2 = DYMsg(r1, @selector(profileGlassEnabled));
    if (!r2) goto label_0x0afc74;
    r3 = DYMsg(self, @selector(userHomeVC));
    if (!r3) goto label_0x0afc7c;
    r4 = DYMsg(r3, @selector(isViewLoaded));
    if (!r4) goto label_0x0afc7c;
    r5 = DYMsg(r3, @selector(view));
    if (isViewInMyProfileHome == r5) goto label_0x0afc84;
    r6 = DYMsg(r3, @selector(view));
    r7 = DYMsg(isViewInMyProfileHome, @selector(isDescendantOfView:), r6);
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
    r1 = DYMsg(self, @selector(cachedSideBarEntranceView));
    if (!r1) goto label_0x0afcf8;
    if (isViewOnMenuPassthroughBranch == r1) goto label_0x0afce8;
    r2 = DYMsg(r1, @selector(isDescendantOfView:), isViewOnMenuPassthroughBranch);
    if ((r2 & 1)) goto label_0x0afce8;
    r3 = DYMsg(isViewOnMenuPassthroughBranch, @selector(isDescendantOfView:), r1);
    if (!(r3 & 1)) goto label_0x0afcf8;

label_0x0afce8: ;
    goto label_0x0afd38;

label_0x0afcf0: ;
    goto label_0x0afd3c;
    r4 = DYMsg(isViewOnMenuPassthroughBranch, @selector(class));
    r5 = DYCallSDK(NSStringFromClass, r4);
    r6 = DYMsg(r5, @selector(containsString:), @"AWELeftSideBarEntranceView");
    if (!(r6 & 1)) goto label_0x0afd24;
    goto label_0x0afd34;

label_0x0afd24: ;
    r7 = DYMsg(r5, @selector(containsString:), @"AWEUserHomeMoreButton");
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
    r1 = DYMsg(dynamicallySilenceNavViewClassIfNeeded, @selector(class));
    if (!r1) goto label_0x0afef0;
    r2 = DYMsg(objc_getClass("UIView"), @selector(class));
    if (r1 == r2) goto label_0x0afef0;
    r3 = DYMsg(objc_getClass("UIControl"), @selector(class));
    if (r1 == r3) goto label_0x0afef0;
    r4 = DYMsg(objc_getClass("UIButton"), @selector(class));
    if (r1 == r4) goto label_0x0afef0;
    r5 = DYCallSDK(NSStringFromClass, r1, v30, dynamicallySilenceNavViewClassIfNeeded);
    r6 = DYMsg(r5, @selector(length));
    if (!r6) goto label_0x0afeec;
    r7 = DYMsg(self, @selector(hookedNavViewClasses));
    r8 = DYMsg(r7, @selector(containsObject:), r5);
    if ((r8 & 1)) goto label_0x0afeec;
    r9 = DYMsg(r5, @selector(containsString:), @"AWELeftSideBarEntranceView");
    if ((r9 & 1)) goto label_0x0afeec;
    r10 = DYMsg(r5, @selector(containsString:), @"AWEUserHomeMoreButton");
    if ((r10 & 1)) goto label_0x0afeec;
    r11 = DYMsg(self, @selector(hookedNavViewClasses));
    r12 = DYMsg(r11, @selector(addObject:), r5);
    r13 = DYMsg(objc_getClass("TKKSRuntime"), @selector(hookInstanceMethod:selector:withBlock:), r1, @selector(setAlpha:), &local_0x48);
    *(&local_0x70 + 0x18) = r13;
    r14 = DYMsg(objc_getClass("TKKSRuntime"), @selector(hookInstanceMethod:selector:withBlock:), r1, @selector(setHidden:), &local_0x0);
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
    r1 = DYMsg(objc_getClass("TKKSConfig"), @selector(shared));
    r2 = DYMsg(r1, @selector(profileGlassEnabled));
    if (!r2) goto label_0x0b0010;
    r3 = DYMsg(self, @selector(userHomeVC));
    if (!r3) goto label_0x0b0004;
    r4 = DYMsg(r3, @selector(isViewLoaded));
    if (!r4) goto label_0x0b0004;
    r5 = DYMsg(self, @selector(headerContainerVC));
    r6 = DYMsg(r5, @selector(isViewLoaded));
    if (!r6) goto label_0x0affb8;
    r7 = DYMsg(self, @selector(headerContainerVC));
    r8 = DYMsg(r7, @selector(view));
    r9 = hook_or_fn_0x0c0e64(r8, 1);

label_0x0affb8: ;
    r10 = DYMsg(self, @selector(mySegmentView));
    r11 = DYMsg(self, @selector(hasMappedProfileTabs));
    r12 = hook_or_fn_0x0bc1a4(r10, r11);
    r13 = DYMsg(r3, @selector(view));
    r14 = DYMsg(self, @selector(configureNativeNavContainersForEnabled:inRootView:), 1, r13);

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
    r1 = DYMsg(self, @selector(userHomeVC));
    if (!r1) goto label_0x0b0220;
    r2 = DYMsg(r1, @selector(isViewLoaded));
    if (!r2) goto label_0x0b0220;
    r3 = DYMsg(objc_getClass("TKKSConfig"), @selector(shared));
    r4 = DYMsg(r3, @selector(profileGlassEnabled));
    if (!r4) goto label_0x0b0220;
    r5 = DYMsg(self, @selector(editorialHeaderView));
    if (!r5) goto label_0x0b0220;
    r6 = DYMsg(self, @selector(tabPillBar));
    if (!r6) goto label_0x0b0220;
    r7 = DYMsg(self, @selector(enforceNativeSilenceDuringScroll));
    r8 = DYMsg(r1, @selector(view));
    r9 = DYMsg(r8, @selector(bounds));
    if (d8 > 10) goto label_0x0b0220;
    r10 = DYMsg(r1, @selector(view));
    r11 = hook_or_fn_0x0c0bbc(r10, v30, tabListVC, scrollView);
    r12 = DYMsg(self, @selector(headerContainerVC));
    r13 = DYMsg(self, @selector(editorialHeaderHeightForVC:), ((r12 == 0) ? DYVal(r1 ) : DYVal(r12)));
    r14 = DYCallSDK(NSSelectorFromString, @"headerFrame", v30, ((r12 == 0) ? DYVal(r1 ) : DYVal(r12)), scrollView);
    if (!tabListVC) goto label_0x0b0164;
    r15 = DYCallSDK(objc_opt_respondsToSelector, tabListVC, r14, ((r12 == 0) ? DYVal(r1 ) : DYVal(r12)), scrollView);
    if (!(r15 & 1)) goto label_0x0b0164;
    r16 = DYMsg(tabListVC, r14, ((r12 == 0) ? DYVal(r1 ) : DYVal(r12)));
    goto label_0x0b0184;

label_0x0b0164: ;
    if (!scrollView) goto label_0x0b0180;
    r17 = DYMsg(scrollView, @selector(contentOffset));
    r18 = DYMsg(scrollView, @selector(contentInset));
    goto label_0x0b0184;

label_0x0b0180: ;
    r19 = DYMsg(objc_getClass("UIView"), @selector(performWithoutAnimation:), &local_0x0);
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
    r1 = DYMsg(self, @selector(userHomeVC));
    if (!r1) goto label_0x0b232c;
    r2 = DYMsg(r1, @selector(isViewLoaded));
    if (!r2) goto label_0x0b232c;
    r3 = DYMsg(objc_getClass("TKKSConfig"), @selector(shared));
    r4 = DYMsg(r3, @selector(profileGlassEnabled));
    if ((r4 & 1)) goto label_0x0b02a4;
    r5 = DYMsg(self, @selector(clearProfileTabMapping));

label_0x0b02a4: ;
    r6 = DYMsg(objc_getClass("TKKSRuntime"), @selector(safeObjectFrom:selectors:), r1, @[@"tabListViewController", @"currentTabListViewController"]);
    r7 = DYMsg(self, @selector(headerContainerVC));
    if (r7) goto label_0x0b02f8;
    r8 = DYMsg(objc_getClass("TKKSRuntime"), @selector(safeObjectFrom:selectors:), r6, @[@"headerViewController"]);
    if (!r8) goto label_0x0b0af4;
    r9 = DYMsg(self, @selector(isMyProfileHeaderVC:), r8);
    if (!r9) goto label_0x0b0314;
    r10 = DYMsg(self, @selector(setHeaderContainerVC:), r8);

label_0x0b0314: ;

label_0x0b0318: ;
    r11 = DYMsg(self, @selector(myProfileVC));
    if (r11) goto label_0x0b0388;
    r12 = DYMsg(objc_getClass("TKKSRuntime"), @selector(safeObjectFrom:selectors:), r8, @[@"myProfileVC"]);
    if (r12) goto label_0x0b0374;
    r13 = DYMsg(self, @selector(findChildVCOfClassName:underVC:depth:), @"AWEProfileHeaderMyProfileViewController", r1, 6);
    r14 = DYMsg(self, @selector(setMyProfileVC:), r13);
    if (r12) goto label_0x0b0384;

label_0x0b0388: ;
    if (!r4) goto label_0x0b03bc;
    r15 = DYMsg(objc_getClass("UIColor"), @selector(clearColor));
    r16 = DYMsg(r1, @selector(view));
    r17 = DYMsg(r16, @selector(setBackgroundColor:), r15);

label_0x0b03bc: ;
    r18 = DYMsg(self, @selector(backgroundView));
    if (r18) goto label_0x0b0460;
    r19 = DYMsg(r1, @selector(view));
    r20 = DYMsg(r19, @selector(bounds));
    r21 = DYMsg(DYMsg(objc_getClass("TKKSBackgroundView"), @selector(alloc)), @selector(initWithFrame:), CGRectMake(d0, d1, d2, d3));
    r22 = DYMsg(self, @selector(setBackgroundView:), r21);
    r23 = DYMsg(self, @selector(backgroundView));
    r24 = DYMsg(r23, @selector(setWallpaperScope:), 2);
    r25 = DYMsg(self, @selector(backgroundView));
    r26 = DYMsg(r25, @selector(setTag:), 0xbdf75);
    r27 = DYMsg(self, @selector(backgroundView));
    r28 = DYMsg(r27, @selector(setAutoresizingMask:), 18);

label_0x0b0460: ;
    r29 = DYMsg(self, @selector(backgroundView));
    r30 = DYMsg(r29, @selector(onBackdropLuminanceChanged));
    if (r30) goto label_0x0b04f4;
    *&local_0x1d8 = /* weak */ self;
    r31 = DYMsg(self, @selector(backgroundView));
    r32 = DYMsg(r31, @selector(setOnBackdropLuminanceChanged:), &local_0x1b0);

label_0x0b04f4: ;
    r33 = DYMsg(self, @selector(backgroundView));
    r34 = DYMsg(r33, @selector(onRequestExternalThemeSync));
    if (!(r34 == 0)) goto label_0x0b0584;
    *&local_0x1d8 = /* weak */ self;
    r35 = DYMsg(self, @selector(backgroundView));
    r36 = DYMsg(r35, @selector(setOnRequestExternalThemeSync:), &local_0x188);

label_0x0b0584: ;
    r37 = DYMsg(self, @selector(backgroundView));
    r38 = DYMsg(r37, @selector(superview));
    r39 = DYMsg(r1, @selector(view));
    if (((r38 == r39) & 1)) goto label_0x0b062c;
    r40 = DYMsg(r1, @selector(view));
    r41 = DYMsg(r40, @selector(bounds));
    r42 = DYMsg(self, @selector(backgroundView));
    r43 = DYMsg(r42, @selector(setFrame:), CGRectMake(d0, d1, d2, d3));
    r44 = DYMsg(r1, @selector(view));
    r45 = DYMsg(self, @selector(backgroundView));
    r46 = DYMsg(r44, @selector(insertSubview:atIndex:), r45, 0);
    goto label_0x0b0724;

label_0x0b062c: ;
    r47 = DYMsg(self, @selector(backgroundView));
    r48 = DYMsg(r47, @selector(frame));
    r49 = DYMsg(r1, @selector(view));
    r50 = DYMsg(r49, @selector(bounds));
    r51 = DYCallSDK(CGRectEqualToRect, r50);
    if ((r51 & 1)) goto label_0x0b069c;
    r52 = DYMsg(r1, @selector(view));
    r53 = DYMsg(r52, @selector(bounds));
    r54 = DYMsg(self, @selector(backgroundView));
    r55 = DYMsg(r54, @selector(setFrame:), CGRectMake(d0, d1, d2, d3));

label_0x0b069c: ;
    r56 = DYMsg(r1, @selector(view));
    r57 = DYMsg(r56, @selector(subviews));
    r58 = DYMsg(r57, @selector(firstObject));
    r59 = DYMsg(self, @selector(backgroundView));
    if (((r58 == r59) & 1)) goto label_0x0b072c;
    r60 = DYMsg(r1, @selector(view));
    r61 = DYMsg(self, @selector(backgroundView));
    r62 = DYMsg(r60, @selector(sendSubviewToBack:), r61);

label_0x0b072c: ;
    r63 = DYMsg(self, @selector(backgroundView));
    r64 = DYMsg(r63, @selector(isHidden));
    if ((r4 & 1)) goto label_0x0b0768;
    r65 = DYMsg(self, @selector(backgroundView));
    r66 = DYMsg(r65, @selector(setHidden:), v2);

label_0x0b0768: ;
    r67 = DYMsg(self, @selector(navBar));
    if (!(r67 == 0)) goto label_0x0b07e4;
    r68 = DYMsg(DYMsg(objc_getClass("TKKSProfileNavBar"), @selector(alloc)), @selector(initWithFrame:), CGRectMake(d0, d1, d2, d3));
    r69 = DYMsg(self, @selector(setNavBar:), r68);
    r70 = DYMsg(self, @selector(navBar));
    r71 = DYMsg(r70, @selector(setTag:), (0xbdf75 + 1));
    r72 = DYMsg(self, @selector(navBar));
    r73 = DYMsg(r72, @selector(setDelegate:), self);

label_0x0b07e4: ;
    r74 = DYMsg(self, @selector(navBar));
    r75 = DYMsg(r74, @selector(superview));
    r76 = DYMsg(r1, @selector(view));
    if (((r75 == r76) & 1)) goto label_0x0b0858;
    r77 = DYMsg(r1, @selector(view));
    r78 = DYMsg(self, @selector(navBar));
    r79 = DYMsg(r77, @selector(addSubview:), r78);

label_0x0b0858: ;
    r80 = DYMsg(r1, @selector(view));
    r81 = hook_or_fn_0x0c0bbc(r80);
    r82 = DYMsg(r1, @selector(view));
    r83 = DYMsg(r82, @selector(bounds));
    r84 = DYMsg(self, @selector(navBar));
    r85 = DYMsg(r84, @selector(frame));
    r86 = DYCallSDK(CGRectEqualToRect, r85);
    if ((r86 & 1)) goto label_0x0b0908;
    r87 = DYMsg(objc_getClass("UIView"), @selector(performWithoutAnimation:), &local_0x140);

label_0x0b0908: ;
    r88 = DYMsg(self, @selector(navBar));
    r89 = DYMsg(r88, @selector(isHidden));
    if ((r4 & 1)) goto label_0x0b0944;
    r90 = DYMsg(self, @selector(navBar));
    r91 = DYMsg(r90, @selector(setHidden:), v2);

label_0x0b0944: ;
    if (!r4) goto label_0x0b0ab8;
    r92 = hook_or_fn_0x0bc53c(r1);
    if (!r92) goto label_0x0b0ab8;
    r93 = DYMsg(r1, @selector(navigationController));
    r94 = DYMsg(r93, @selector(viewControllers));
    r95 = DYMsg(r94, @selector(count));
    if (!(r95 > 1)) goto label_0x0b0ab8;
    r96 = DYMsg(self, @selector(pushedBackButton));
    if (!(r96 == 0)) goto label_0x0b0a6c;
    r97 = DYMsg(objc_getClass("UIButton"), @selector(buttonWithType:), 1);
    r98 = DYMsg(r97, @selector(setTag:), 0x16153);
    r99 = DYMsg(r97, @selector(layer));
    r100 = DYMsg(r99, @selector(setCornerRadius:), 18);
    r101 = DYMsg(r97, @selector(setClipsToBounds:), 1);
    r102 = DYMsg(objc_getClass("UIImageSymbolConfiguration"), @selector(configurationWithPointSize:weight:), 6, v3);
    r103 = DYMsg(objc_getClass("UIImage"), @selector(systemImageNamed:withConfiguration:), @"chevron.left", r102);
    r104 = DYMsg(r97, @selector(setImage:forState:), r103, 0);
    r105 = DYMsg(r97, @selector(addTarget:action:forControlEvents:), self, @selector(handlePushedSelfDetailBack), 64);
    r106 = DYMsg(self, @selector(setPushedBackButton:), r97);

label_0x0b0a6c: ;
    r107 = DYMsg(self, @selector(backgroundView));
    r108 = DYMsg(r107, @selector(hasActiveBackdropImage));
    if (!(r108 & 1)) goto label_0x0b0b28;
    r109 = DYMsg(self, @selector(backgroundView));
    r110 = DYMsg(r109, @selector(topLuminance));
    goto label_0x0b0b4c;

label_0x0b0ab8: ;
    r111 = DYMsg(self, @selector(pushedBackButton));
    if (!r111) goto label_0x0b0ae8;
    r112 = DYMsg(self, @selector(pushedBackButton));
    r113 = DYMsg(r112, @selector(setHidden:), 1);

label_0x0b0ae8: ;
    if (r4) goto label_0x0b0d00;
    goto label_0x0b0d4c;

label_0x0b0af4: ;
    r114 = DYMsg(self, @selector(findChildVCOfClassName:underVC:depth:), @"AWEProfileHeaderContainerViewController", 0x5c0000, 5);
    if (r114) goto label_0x0b0300;
    goto label_0x0b0318;

label_0x0b0b28: ;
    r115 = DYMsg(r1, @selector(traitCollection));
    r116 = DYMsg(r115, @selector(userInterfaceStyle));

label_0x0b0b4c: ;
    if (!((r116 == 2) & 1)) goto label_0x0b0b74;
    r117 = DYMsg(objc_getClass("UIColor"), @selector(colorWithWhite:alpha:), v2, v3);
    goto label_0x0b0b98;

label_0x0b0b74: ;
    r118 = DYMsg(v8[0xbb0], @selector(colorWithWhite:alpha:), v2, v3);

label_0x0b0b98: ;
    r119 = DYMsg(self, @selector(pushedBackButton));
    r120 = DYMsg(r119, @selector(setTintColor:), r118);
    if (!(1 & 1)) goto label_0x0b0bdc;
    r121 = DYMsg(objc_getClass("UIColor"), @selector(colorWithWhite:alpha:), r118, v3);
    goto label_0x0b0bfc;
    r122 = DYMsg(objc_getClass("UIColor"), @selector(colorWithWhite:alpha:), r118, v3);

label_0x0b0bfc: ;
    r123 = DYMsg(self, @selector(pushedBackButton));
    r124 = DYMsg(r123, @selector(setBackgroundColor:), v0);
    r125 = DYMsg(self, @selector(pushedBackButton));
    r126 = DYMsg(r125, @selector(setFrame:), CGRectMake(12, (d8 + 8), 36, d3));
    r127 = DYMsg(self, @selector(pushedBackButton));
    r128 = DYMsg(r127, @selector(superview));
    r129 = DYMsg(r1, @selector(view));
    if (((r128 == r129) & 1)) goto label_0x0b0cb8;
    r130 = DYMsg(r1, @selector(view));
    r131 = DYMsg(self, @selector(pushedBackButton));
    r132 = DYMsg(r130, @selector(addSubview:), r131);

label_0x0b0cb8: ;
    r133 = DYMsg(self, @selector(pushedBackButton));
    r134 = DYMsg(r133, @selector(setHidden:), 0);
    r135 = DYMsg(r1, @selector(view));
    r136 = DYMsg(self, @selector(pushedBackButton));
    r137 = DYMsg(r135, @selector(bringSubviewToFront:), r136);

label_0x0b0d00: ;
    r138 = DYMsg(r3, @selector(profileTopMistEnabled));
    if (!r138) goto label_0x0b0d4c;
    r139 = DYMsg(self, @selector(topFeatherMist));
    if (!(r139 == 0)) goto label_0x0b0d44;
    r140 = DYMsg(DYMsg(objc_getClass("TKKSFeatherMistView"), @selector(alloc)), @selector(initWithBottom:), 0);
    r141 = DYMsg(self, @selector(setTopFeatherMist:), r140);

label_0x0b0d44: ;
    goto label_0x0b0d50;

label_0x0b0d4c: ;

label_0x0b0d50: ;
    r142 = DYMsg(self, @selector(topFeatherMist));
    if (!r142) goto label_0x0b0fd8;
    r143 = DYMsg(self, @selector(topFeatherMist));
    r144 = DYMsg(r143, @selector(setHidden:), v2);
    if (!0) goto label_0x0b0fd8;
    r145 = DYMsg(r1, @selector(view));
    r146 = DYMsg(r145, @selector(bounds));
    r147 = DYMsg(r3, @selector(profileTopMistRange));
    r148 = DYMsg(self, @selector(topFeatherMist));
    r149 = DYMsg(r148, @selector(frame));
    r150 = DYCallSDK(CGRectEqualToRect, r149);
    if ((r150 & 1)) goto label_0x0b0de8;
    r151 = DYMsg(self, @selector(topFeatherMist));
    r152 = DYMsg(r151, @selector(setFrame:), CGRectMake(0.0, 0.0, d2, d3));

label_0x0b0de8: ;
    r153 = DYMsg(self, @selector(backgroundView));
    r154 = DYMsg(r153, @selector(hasActiveBackdropImage));
    r155 = DYMsg(self, @selector(topFeatherMist));
    r156 = DYMsg(r155, @selector(setHasWallpaper:), r154);
    r157 = DYMsg(self, @selector(backgroundView));
    r158 = DYMsg(r157, @selector(hasActiveBackdropImage));
    if (!r158) goto label_0x0b0e60;
    r159 = DYMsg(self, @selector(backgroundView));
    r160 = DYMsg(r159, @selector(topLuminance));
    goto label_0x0b0e7c;

label_0x0b0e60: ;
    r161 = DYMsg(r1, @selector(traitCollection));
    r162 = DYMsg(r161, @selector(userInterfaceStyle));

label_0x0b0e7c: ;
    r163 = DYMsg(self, @selector(topFeatherMist));
    r164 = DYMsg(r163, @selector(setLightBackdrop:), (r162 != 2));
    r165 = DYMsg(r3, @selector(profileTopMistIntensity));
    r166 = DYMsg(self, @selector(topFeatherMist));
    r167 = DYMsg(r166, @selector(setIntensity:), (r162 != 2));
    r168 = DYMsg(self, @selector(topFeatherMist));
    r169 = DYMsg(r168, @selector(refreshAppearance));
    r170 = DYMsg(self, @selector(navBar));
    r171 = DYMsg(r170, @selector(superview));
    r172 = DYMsg(r1, @selector(view));
    if ((r171 == r172)) goto label_0x0b0f94;
    r173 = DYMsg(self, @selector(topFeatherMist));
    r174 = DYMsg(r173, @selector(superview));
    r175 = DYMsg(r1, @selector(view));
    if (((r174 == r175) & 1)) goto label_0x0b0fd8;
    r176 = DYMsg(r1, @selector(view));
    r177 = DYMsg(self, @selector(topFeatherMist));
    r178 = DYMsg(r176, @selector(addSubview:), r177);
    goto label_0x0b0fd0;

label_0x0b0f94: ;
    r179 = DYMsg(r1, @selector(view));
    r180 = DYMsg(self, @selector(topFeatherMist));
    r181 = DYMsg(self, @selector(navBar));
    r182 = DYMsg(r179, @selector(insertSubview:belowSubview:), r180, r181);

label_0x0b0fd8: ;
    if (!r4) goto label_0x0b102c;
    r183 = DYMsg(r3, @selector(profileBottomMistEnabled));
    if (!r183) goto label_0x0b102c;
    r184 = DYMsg(self, @selector(bottomFeatherMist));
    if (!(r184 == 0)) goto label_0x0b1024;
    r185 = DYMsg(DYMsg(objc_getClass("TKKSFeatherMistView"), @selector(alloc)), @selector(initWithBottom:), 1);
    r186 = DYMsg(self, @selector(setBottomFeatherMist:), r185);

label_0x0b1024: ;
    goto label_0x0b1030;

label_0x0b102c: ;

label_0x0b1030: ;
    r187 = DYMsg(self, @selector(bottomFeatherMist));
    if (!r187) goto label_0x0b12ec;
    r188 = DYMsg(self, @selector(bottomFeatherMist));
    r189 = DYMsg(r188, @selector(setHidden:), v2);
    if (!0) goto label_0x0b12ec;
    r190 = DYMsg(r3, @selector(profileBottomMistRange));
    r191 = DYMsg(r1, @selector(view));
    r192 = DYMsg(r191, @selector(bounds));
    r193 = DYMsg(r1, @selector(view));
    r194 = DYMsg(r193, @selector(bounds));
    r195 = DYMsg(self, @selector(bottomFeatherMist));
    r196 = DYMsg(r195, @selector(frame));
    r197 = DYCallSDK(CGRectEqualToRect, r196);
    if ((r197 & 1)) goto label_0x0b10fc;
    r198 = DYMsg(self, @selector(bottomFeatherMist));
    r199 = DYMsg(r198, @selector(setFrame:), CGRectMake(0.0, d1, d2, d3));

label_0x0b10fc: ;
    r200 = DYMsg(self, @selector(backgroundView));
    r201 = DYMsg(r200, @selector(hasActiveBackdropImage));
    r202 = DYMsg(self, @selector(bottomFeatherMist));
    r203 = DYMsg(r202, @selector(setHasWallpaper:), r201);
    r204 = DYMsg(self, @selector(backgroundView));
    r205 = DYMsg(r204, @selector(hasActiveBackdropImage));
    if (!r205) goto label_0x0b1174;
    r206 = DYMsg(self, @selector(backgroundView));
    r207 = DYMsg(r206, @selector(bodyLuminance));
    goto label_0x0b1190;

label_0x0b1174: ;
    r208 = DYMsg(r1, @selector(traitCollection));
    r209 = DYMsg(r208, @selector(userInterfaceStyle));

label_0x0b1190: ;
    r210 = DYMsg(self, @selector(bottomFeatherMist));
    r211 = DYMsg(r210, @selector(setLightBackdrop:), (r209 != 2));
    r212 = DYMsg(r3, @selector(profileBottomMistIntensity));
    r213 = DYMsg(self, @selector(bottomFeatherMist));
    r214 = DYMsg(r213, @selector(setIntensity:), (r209 != 2));
    r215 = DYMsg(self, @selector(bottomFeatherMist));
    r216 = DYMsg(r215, @selector(refreshAppearance));
    r217 = DYMsg(self, @selector(navBar));
    r218 = DYMsg(r217, @selector(superview));
    r219 = DYMsg(r1, @selector(view));
    if ((r218 == r219)) goto label_0x0b12a8;
    r220 = DYMsg(self, @selector(bottomFeatherMist));
    r221 = DYMsg(r220, @selector(superview));
    r222 = DYMsg(r1, @selector(view));
    if (((r221 == r222) & 1)) goto label_0x0b12ec;
    r223 = DYMsg(r1, @selector(view));
    r224 = DYMsg(self, @selector(bottomFeatherMist));
    r225 = DYMsg(r223, @selector(addSubview:), r224);
    goto label_0x0b12e4;

label_0x0b12a8: ;
    r226 = DYMsg(r1, @selector(view));
    r227 = DYMsg(self, @selector(bottomFeatherMist));
    r228 = DYMsg(self, @selector(navBar));
    r229 = DYMsg(r226, @selector(insertSubview:belowSubview:), r227, r228);
    r230 = DYMsg(objc_getClass("NSUserDefaults"), @selector(standardUserDefaults));
    r231 = DYMsg(r230, @selector(boolForKey:), @"DYInsProfileHideMixBar");
    r232 = DYMsg(self, @selector(lastAppliedHideMixBarState));
    if (r232 == ((r231 == 0) ? 1 : (1 + 1))) goto label_0x0b156c;
    r233 = DYMsg(self, @selector(lastAppliedHideMixBarState));
    r234 = DYMsg(self, @selector(setLastAppliedHideMixBarState:), ((r231 == 0) ? 1 : (1 + 1)));
    if (((r233 == 0) & 1)) goto label_0x0b156c;
    r235 = DYMsg(r1, @selector(view));
    r236 = DYMsg(objc_getClass("NSMutableArray"), @selector(arrayWithObject:), r235);
    r237 = DYMsg(r236, @selector(count));
    if (!r237) goto label_0x0b1568;
    if (0 > 0x18f) goto label_0x0b1568;
    r238 = DYMsg(r236, @selector(firstObject));
    r239 = DYMsg(r236, @selector(removeObjectAtIndex:), 0);
    r240 = DYMsg(objc_getClass("UICollectionView"), @selector(class));
    r241 = DYCallSDK(objc_opt_isKindOfClass, r238, r240, 0, r228);
    if (!(r241 & 1)) goto label_0x0b14c0;
    r242 = DYMsg(r238, @selector(visibleCells));
    r243 = DYMsg(r242, @selector(countByEnumeratingWithState:objects:count:), &local_0x100, (v29 - 0x100), 16);
    if (!r243) goto label_0x0b14b8;

label_0x0b1408: ;

label_0x0b140c: ;
    if ((*DYVal(v8)) == @selector(iconOnlyMode)) goto label_0x0b141c;
    r244 = DYCallSDK(objc_enumerationMutation, r242);

label_0x0b141c: ;
    r245 = DYMsg(v8[0], @selector(class));
    r246 = DYCallSDK(NSStringFromClass, r245);
    r247 = DYMsg(r246, @selector(containsString:), @"Mix");
    if ((r247 & 1)) goto label_0x0b1454;
    r248 = DYMsg(r246, @selector(containsString:), @"Horizontal");
    if (!r248) goto label_0x0b1468;

label_0x0b1454: ;
    r249 = DYMsg(v8[0], @selector(setHidden:), r231);
    r250 = DYMsg(v8[0], @selector(setAlpha:), d0);
    if ((0 + 1) < r243) goto label_0x0b140c;
    r251 = DYMsg(r242, @selector(countByEnumeratingWithState:objects:count:), &local_0x100, (v29 - 0x100), 16);
    if (r251) goto label_0x0b1408;
    if (!(1 & 1)) goto label_0x0b14bc;
    r252 = DYMsg(r238, @selector(collectionViewLayout));
    r253 = DYMsg(r252, @selector(invalidateLayout));
    r254 = DYMsg(r238, @selector(performBatchUpdates:completion:), 0, 0);
    goto label_0x0b14bc;
    r255 = DYMsg(r238, @selector(subviews));
    r256 = DYMsg(r255, @selector(countByEnumeratingWithState:objects:count:), &local_0xc0, &local_0x1e0, 16);
    if (!r256) goto label_0x0b1524;

label_0x0b14ec: ;
    if ((*DYVal(v8)) == (*DYVal(v8))) goto label_0x0b14fc;
    r257 = DYCallSDK(objc_enumerationMutation, r255);

label_0x0b14fc: ;
    r258 = DYMsg(r236, @selector(addObject:), v8[0]);
    if ((0 + 1) < r256) goto label_0x0b14f0;
    r259 = DYMsg(r255, @selector(countByEnumeratingWithState:objects:count:), &local_0xc0, &local_0x1e0, 16);
    if (r259) goto label_0x0b14ec;
    goto label_0x0b1388;
    if (w1 != 1) goto label_0x0b23a4;
    r260 = DYCallSDK(objc_begin_catch, r238, &local_0xc0, &local_0x1e0);
    r261 = DYMsg(r238, @selector(setNeedsLayout));
    r262 = DYMsg(r238, @selector(layoutIfNeeded));
    r263 = DYCallSDK(objc_end_catch, r260, &local_0xc0, &local_0x1e0);
    goto label_0x0b14bc;

label_0x0b156c: ;
    r264 = DYMsg(r1, @selector(view));
    r265 = DYMsg(self, @selector(configureNativeNavContainersForEnabled:inRootView:), r4, r264);
    r266 = DYMsg(self, @selector(buildSnapshot));
    r267 = DYMsg(r266, @selector(nickname));
    r268 = DYMsg(r267, @selector(isEqualToString:), @"抖音用户");
    if (!r268) goto label_0x0b15e0;
    r269 = DYMsg(r266, @selector(douyinID));
    r270 = DYMsg(r269, @selector(length));
    goto label_0x0b15e4;

label_0x0b15e0: ;
    r271 = DYMsg(self, @selector(lastSnapshot));
    if (!w8) goto label_0x0b1628;
    r272 = DYMsg(self, @selector(lastSnapshot));
    goto label_0x0b163c;
    r273 = DYMsg(self, @selector(setLastSnapshot:), r272);
    if ((0 & 1)) goto label_0x0b163c;
    r274 = DYMsg(self, @selector(saveCachedSnapshotIfReal:), r272);

label_0x0b163c: ;
    if (!r4) goto label_0x0b16a8;
    r275 = DYMsg(self, @selector(backgroundView));
    r276 = DYMsg(r275, @selector(setWallpaperScope:), 2);
    r277 = DYMsg(r3, @selector(profileBackgroundMode));
    if (r277 != 1) goto label_0x0b16d4;
    r278 = DYMsg(r272, @selector(coverURL));
    r279 = DYMsg(r278, @selector(length));
    if (!r279) goto label_0x0b16e0;
    r280 = DYMsg(r272, @selector(coverURL));
    goto label_0x0b16e8;

label_0x0b16a8: ;
    r281 = DYMsg(r1, @selector(view));
    r282 = DYMsg(self, @selector(syncExternalThemeBackgroundInHomeView:enabled:), r281, 0);
    r283 = DYMsg(r1, @selector(setNeedsStatusBarAppearanceUpdate));
    goto label_0x0b1794;

label_0x0b16d4: ;
    goto label_0x0b16e8;

label_0x0b16e0: ;

label_0x0b16e8: ;
    r284 = DYMsg(self, @selector(backgroundView));
    r285 = DYMsg(r284, @selector(setOverrideWallpaperURL:), 0);
    if (!0) goto label_0x0b170c;

label_0x0b170c: ;
    if (r277 != 1) goto label_0x0b1718;

label_0x0b1718: ;
    r286 = DYMsg(self, @selector(backgroundView));
    r287 = DYMsg(r286, @selector(reloadFromConfig));
    r288 = DYMsg(r1, @selector(view));
    r289 = DYMsg(self, @selector(syncExternalThemeBackgroundInHomeView:enabled:), r288, 1);
    r290 = DYMsg(self, @selector(navBar));
    r291 = DYMsg(r272, @selector(visitorCount));
    r292 = DYMsg(r290, @selector(updateVisitorCount:), r291);
    r293 = DYMsg(self, @selector(navBar));
    r294 = DYMsg(r293, @selector(refreshAppearance));
    r295 = DYMsg(self, @selector(applyProfileBackdropContrast));

label_0x0b1794: ;
    if ((1 & 1)) goto label_0x0b1848;
    r296 = DYMsg(r8, @selector(isViewLoaded));
    if (!r296) goto label_0x0b1848;
    r297 = DYMsg(objc_getClass("TKKSRuntime"), @selector(safeObjectFrom:selectors:), r8, @[@"headerView"]);
    r298 = DYMsg(objc_getClass("TKKSRuntime"), @selector(safeObjectFrom:selectors:), r297, @[@"bgCornerView"]);
    r299 = DYMsg(objc_getClass("TKKSRuntime"), @selector(safeObjectFrom:selectors:), r8, @[@"headerBackgroundView"]);
    r300 = hook_or_fn_0x0bd2a4(r298, r4, r8, @[@"headerBackgroundView"]);
    r301 = hook_or_fn_0x0bd2a4(r299, r4, r8, @[@"headerBackgroundView"]);
    r302 = DYMsg(r8, @selector(view));
    r303 = hook_or_fn_0x0c0e64(r302, r4, r8, @[@"headerBackgroundView"]);
    r304 = DYMsg(objc_getClass("TKKSRuntime"), @selector(safeObjectFrom:selectors:), r6, @[@"segmentView"]);
    r305 = DYMsg(self, @selector(setMySegmentView:), r304);
    r306 = DYMsg(self, @selector(prepareProfileHeader));
    r307 = DYMsg(self, @selector(editorialHeaderView));
    r308 = DYMsg(r307, @selector(superview));
    r309 = DYMsg(r1, @selector(view));
    if (((r308 == r309) & 1)) goto label_0x0b18ec;
    r310 = DYMsg(r1, @selector(view));
    r311 = DYMsg(self, @selector(editorialHeaderView));
    r312 = DYMsg(r310, @selector(addSubview:), r311);

label_0x0b18ec: ;
    r313 = DYMsg(self, @selector(editorialHeaderView));
    r314 = DYMsg(r313, @selector(setHidden:), v2);
    r315 = DYMsg(self, @selector(tabPillBar));
    if (!(r315 == 0)) goto label_0x0b1980;
    r316 = DYMsg(DYMsg(objc_getClass("TKKSProfileTabPillBar"), @selector(alloc)), @selector(initWithFrame:), CGRectMake(d0, d1, d2, d3));
    r317 = DYMsg(self, @selector(setTabPillBar:), r316);
    r318 = DYMsg(self, @selector(tabPillBar));
    r319 = DYMsg(r318, @selector(setTag:), (0xbdf75 + 3));
    r320 = DYMsg(self, @selector(tabPillBar));
    r321 = DYMsg(r320, @selector(setDelegate:), self);

label_0x0b1980: ;
    r322 = DYMsg(self, @selector(tabPillBar));
    r323 = DYMsg(r322, @selector(superview));
    r324 = DYMsg(r1, @selector(view));
    if (((r323 == r324) & 1)) goto label_0x0b19f4;
    r325 = DYMsg(r1, @selector(view));
    r326 = DYMsg(self, @selector(tabPillBar));
    r327 = DYMsg(r325, @selector(addSubview:), r326);

label_0x0b19f4: ;
    if (!r4) goto label_0x0b1c44;
    r328 = DYMsg(self, @selector(profileShortcutsVisible));
    r329 = DYMsg(self, @selector(shortcutsView));
    if (!r328) goto label_0x0b1cac;
    if (!(r329 == 0)) goto label_0x0b1b34;
    r330 = DYMsg(r1, @selector(view));
    r331 = DYMsg(r330, @selector(bounds));
    r332 = DYMsg(DYMsg(objc_getClass("TKKSProfileShortcutsView"), @selector(alloc)), @selector(initWithFrame:), CGRectMake(d0, d1, d2, d3));
    r333 = DYMsg(self, @selector(setShortcutsView:), r332);
    r334 = DYMsg(self, @selector(shortcutsView));
    r335 = DYMsg(r334, @selector(setTag:), (0xbdf75 + 4));
    *&local_0x1d8 = /* weak */ self;
    r336 = DYMsg(self, @selector(shortcutsView));
    r337 = DYMsg(r336, @selector(setShortcutTitlesProvider:), &local_0x98);
    r338 = DYMsg(self, @selector(shortcutsView));
    r339 = DYMsg(r338, @selector(setOnSelectShortcutAtIndex:), &local_0x70);

label_0x0b1b34: ;
    r340 = DYMsg(self, @selector(shortcutsView));
    r341 = DYMsg(r340, @selector(superview));
    r342 = DYMsg(r1, @selector(view));
    if (((r341 == r342) & 1)) goto label_0x0b1bf4;
    r343 = DYMsg(self, @selector(shortcutsView));
    r344 = DYMsg(r343, @selector(collapseShortcuts));
    r345 = DYMsg(r1, @selector(view));
    r346 = DYMsg(r345, @selector(bounds));
    r347 = DYMsg(self, @selector(shortcutsView));
    r348 = DYMsg(r347, @selector(setFrame:), CGRectMake(d0, d1, d2, d3));
    r349 = DYMsg(r1, @selector(view));
    r350 = DYMsg(self, @selector(shortcutsView));
    r351 = DYMsg(r349, @selector(addSubview:), r350);

label_0x0b1bf4: ;
    r352 = DYMsg(self, @selector(shortcutsView));
    r353 = DYMsg(r352, @selector(setHidden:), 0);
    r354 = DYMsg(self, @selector(shortcutsView));
    r355 = DYMsg(self, @selector(backgroundView));
    r356 = DYMsg(r355, @selector(isLightBackdrop));
    r357 = DYMsg(r354, @selector(applyShortcutsLightBackdrop:), r356);
    goto label_0x0b1ccc;

label_0x0b1c44: ;
    r358 = DYMsg(self, @selector(shortcutsView));
    r359 = DYMsg(r358, @selector(collapseShortcuts));
    r360 = DYMsg(self, @selector(shortcutsView));
    r361 = DYMsg(r360, @selector(setHidden:), 1);
    r362 = DYMsg(self, @selector(shortcutsView));
    r363 = DYMsg(r362, @selector(removeFromSuperview));
    r364 = DYMsg(self, @selector(setLastAppliedHeaderHeight:), 1);
    if (!r6) goto label_0x0b22c4;
    r365 = DYMsg(objc_getClass("TKKSRuntime"), @selector(safePerformVoid:selectorName:), r6, @"updateHeader");
    goto label_0x0b22c4;

label_0x0b1cac: ;
    r366 = DYMsg(r362, @selector(collapseShortcuts));
    r367 = DYMsg(self, @selector(shortcutsView));
    r368 = DYMsg(r367, @selector(setHidden:), 1);
    r369 = DYMsg(self, @selector(editorialHeaderView));
    r370 = DYMsg(r369, @selector(applySnapshot:), r272);
    r371 = DYMsg(self, @selector(editorialHeaderView));
    r372 = DYMsg(r371, @selector(refreshAppearance));
    r373 = DYMsg(self, @selector(applyProfileTabVisibilityForList:), r6);
    r374 = DYMsg(self, @selector(tabPillBar));
    r375 = DYMsg(r374, @selector(refreshAppearance));
    r376 = DYMsg(self, @selector(applyProfileBackdropContrast));
    r377 = DYMsg(self, @selector(findNativeNavContainerInHomeView));
    r378 = DYMsg(objc_getClass("NSMutableArray"), @selector(array));
    r379 = DYMsg(self, @selector(editorialHeaderView));
    r380 = DYMsg(r379, @selector(superview));
    r381 = DYMsg(r1, @selector(view));
    if (!(r380 == r381)) goto label_0x0b1db8;
    r382 = DYMsg(self, @selector(editorialHeaderView));
    r383 = DYMsg(r378, @selector(addObject:), r382);

label_0x0b1db8: ;
    r384 = DYMsg(self, @selector(tabPillBar));
    r385 = DYMsg(r384, @selector(superview));
    r386 = DYMsg(r1, @selector(view));
    if (!(r385 == r386)) goto label_0x0b1e1c;
    r387 = DYMsg(self, @selector(tabPillBar));
    r388 = DYMsg(r378, @selector(addObject:), r387);

label_0x0b1e1c: ;
    if (!r377) goto label_0x0b1e88;
    r389 = DYMsg(r377, @selector(superview));
    r390 = DYMsg(r1, @selector(view));
    if (r389 == r390) goto label_0x0b1e58;
    goto label_0x0b1e88;

label_0x0b1e58: ;
    r391 = DYMsg(self, @selector(navBar));
    r392 = DYMsg(r391, @selector(passthroughMenuTap));
    if (!r392) goto label_0x0b1e88;
    r393 = DYMsg(r378, @selector(addObject:), r377);

label_0x0b1e88: ;
    r394 = DYMsg(self, @selector(navBar));
    r395 = DYMsg(r394, @selector(superview));
    r396 = DYMsg(r1, @selector(view));
    if (!(r395 == r396)) goto label_0x0b1eec;
    r397 = DYMsg(self, @selector(navBar));
    r398 = DYMsg(r378, @selector(addObject:), r397);

label_0x0b1eec: ;
    r399 = DYMsg(self, @selector(shortcutsView));
    if (!r399) goto label_0x0b1f6c;
    r400 = DYMsg(self, @selector(shortcutsView));
    r401 = DYMsg(r400, @selector(superview));
    r402 = DYMsg(r1, @selector(view));
    if (!(r401 == r402)) goto label_0x0b1f6c;
    r403 = DYMsg(self, @selector(shortcutsView));
    r404 = DYMsg(r378, @selector(addObject:), r403);

label_0x0b1f6c: ;
    r405 = DYMsg(r1, @selector(view));
    r406 = DYMsg(r405, @selector(subviews));
    r407 = DYMsg(r406, @selector(count));
    r408 = DYMsg(r378, @selector(count));
    if (r407 < r408) goto label_0x0b1ffc;
    r409 = DYMsg(r406, @selector(count));
    r410 = DYMsg(r378, @selector(count));
    r411 = DYMsg(r378, @selector(count));
    if (0 >= r411) goto label_0x0b20a4;
    r412 = DYMsg(r406, @selector(objectAtIndexedSubscript:), (r409 - r410));
    r413 = DYMsg(r378, @selector(objectAtIndexedSubscript:), 0);
    if (((r412 == r413) & 1)) goto label_0x0b1fb0;

label_0x0b1ffc: ;
    r414 = DYMsg(r378, @selector(count));
    if (0 >= r414) goto label_0x0b20a4;
    r415 = DYMsg(r378, @selector(objectAtIndexedSubscript:), 0);
    r416 = DYMsg(r1, @selector(view));
    r417 = DYMsg(r416, @selector(subviews));
    r418 = DYMsg(r417, @selector(count));
    r419 = DYMsg(r378, @selector(count));
    if (r418 < r419) goto label_0x0b2068;
    r420 = DYMsg(r417, @selector(count));
    r421 = DYMsg(r378, @selector(count));
    r422 = DYMsg(r417, @selector(indexOfObjectIdenticalTo:), r415);
    if (r422 == ((r420 + 0) - r421)) goto label_0x0b2094;
    r423 = DYMsg(r1, @selector(view));
    r424 = DYMsg(r423, @selector(bringSubviewToFront:), r415);
    goto label_0x0b2000;
    r425 = DYMsg(objc_getClass("UIViewController"), @selector(class));
    r426 = DYCallSDK(objc_opt_isKindOfClass, r6, r425, r415);
    if (!(r426 & 1)) goto label_0x0b226c;
    r427 = DYMsg(r6, @selector(isViewLoaded));
    if (!r427) goto label_0x0b2100;
    r428 = DYMsg(objc_getClass("UIColor"), @selector(clearColor));
    r429 = DYMsg(r6, @selector(view));
    r430 = DYMsg(r429, @selector(setBackgroundColor:), r428);
    r431 = DYMsg(objc_getClass("TKKSRuntime"), @selector(safeObjectFrom:selectors:), r6, @[@"topBackgroundView"]);
    r432 = DYMsg(objc_getClass("TKKSRuntime"), @selector(safeObjectFrom:selectors:), r6, @[@"topContainerView"]);
    r433 = DYMsg(objc_getClass("TKKSRuntime"), @selector(safeObjectFrom:selectors:), r6, @[@"segmentPlaceholderView"]);
    r434 = DYMsg(objc_getClass("UIColor"), @selector(clearColor));
    r435 = DYMsg(r431, @selector(setBackgroundColor:), r434);
    r436 = DYMsg(objc_getClass("UIColor"), @selector(clearColor));
    r437 = DYMsg(r432, @selector(setBackgroundColor:), r436);
    r438 = DYMsg(objc_getClass("UIColor"), @selector(clearColor));
    r439 = DYMsg(r433, @selector(setBackgroundColor:), r438);
    r440 = DYMsg(objc_getClass("TKKSRuntime"), @selector(safeObjectFrom:selectors:), r6, @[@"pageViewController"]);
    r441 = DYMsg(r440, @selector(isViewLoaded));
    if (!r441) goto label_0x0b2228;
    r442 = DYMsg(objc_getClass("UIColor"), @selector(clearColor));
    r443 = DYMsg(r440, @selector(view));
    r444 = DYMsg(r443, @selector(setBackgroundColor:), r442);
    r445 = DYMsg(r440, @selector(view));
    r446 = DYMsg(self, @selector(clearContainerBackgroundsInView:maxDepth:), r445, 3);
    r447 = DYMsg(objc_getClass("TKKSRuntime"), @selector(safeObjectFrom:selectors:), r6, @[@"selectedItemViewController"]);
    if (!r447) goto label_0x0b2254;
    r448 = DYMsg(self, @selector(styleChildListViewController:), r447);

label_0x0b226c: ;
    r449 = DYMsg(self, @selector(reportedNativeHeaderHeightForVC:), ((1 != 0) ? DYVal(r1 ) : DYVal(r8)));
    r450 = DYMsg(self, @selector(lastAppliedHeaderHeight));
    if (d0 <= 2) goto label_0x0b22b8;
    r451 = DYMsg(self, @selector(setLastAppliedHeaderHeight:), ((1 != 0) ? DYVal(r1 ) : DYVal(r8)));
    if (!r6) goto label_0x0b22b8;
    r452 = DYMsg(objc_getClass("TKKSRuntime"), @selector(safePerformVoid:selectorName:), r6, @"updateHeader");

label_0x0b22b8: ;
    r453 = DYMsg(self, @selector(syncScrollLayoutWithTabListVC:scrollView:), r6, 0);
    if (g_data_0x88b980 != -1) goto label_0x0b2344;

label_0x0b2304: ;
    if (stack_chk_guard != v8) goto label_0x0b2358;
    return;

label_0x0b2344: ;
    r454 = DYCallSDK(dispatch_once, 0x88b980, &local_0x40);
    goto label_0x0b2304;

label_0x0b2358: ;
    r455 = DYCallSDK(objc_end_catch);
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
    r1 = DYMsg(self, @selector(moreFuncItemController));
    r2 = DYMsg(objc_getClass("TKKSRuntime"), @selector(safeObjectFrom:selectors:), r1, @[@"p_sidebarEntranceView"]);
    r3 = DYMsg(objc_getClass("TKKSConfig"), @selector(shared));
    r4 = DYMsg(r3, @selector(hiddenProfileElements));
    r5 = DYMsg(inRootView, @selector(subviews));
    r6 = DYMsg(r5, @selector(countByEnumeratingWithState:objects:count:), &local_0x70, (v29 - 0x100), 16);
    if (!r6) goto label_0x0b26cc;

label_0x0b248c: ;
    if ((*DYVal(v8)) == @selector(iconOnlyMode)) goto label_0x0b249c;
    r7 = DYCallSDK(objc_enumerationMutation, r5);

label_0x0b249c: ;
    r8 = DYMsg(v8[0], @selector(tag));
    if (r8 == (0xbdf75 + 1)) goto label_0x0b26b0;
    r9 = DYMsg(v8[0], @selector(tag));
    if (r9 == 0xbdf75) goto label_0x0b26b0;
    r10 = DYMsg(v8[0], @selector(tag));
    if (r10 == (0xbdf75 + 2)) goto label_0x0b26b0;
    r11 = DYMsg(v8[0], @selector(tag));
    if (r11 == (0xbdf75 + 3)) goto label_0x0b26b0;
    r12 = DYMsg(v8[0], @selector(class));
    r13 = DYCallSDK(NSStringFromClass, r12);
    r14 = DYMsg(r13, @selector(containsString:), @"ProfileNavigation");
    if ((r14 & 1)) goto label_0x0b2518;
    r15 = DYMsg(r13, @selector(containsString:), @"UserHomeNav");
    if (!r15) goto label_0x0b2644;

label_0x0b2518: ;
    if (!(configureNativeNavContainersForEnabled & 1)) goto label_0x0b2638;
    if (((r4 >> 3) & 1)) goto label_0x0b2678;
    if (!r2) goto label_0x0b253c;
    r16 = DYMsg(r2, @selector(isDescendantOfView:), v8[0]);
    if ((r16 & 1)) goto label_0x0b25a4;

label_0x0b253c: ;
    r17 = DYMsg(self, @selector(findSubviewOfClassNameContaining:inView:depth:), @"AWELeftSideBarEntranceView", v8[0], 8);
    if (r17) goto label_0x0b2588;
    r18 = DYMsg(self, @selector(findSubviewOfClassNameContaining:inView:depth:), @"AWEUserHomeMoreButton", v8[0], 8);
    if (r17) goto label_0x0b2598;
    if (!r18) goto label_0x0b2688;
    r19 = DYMsg(r18, @selector(isDescendantOfView:), v8[0]);
    if (!r19) goto label_0x0b268c;
    r20 = DYMsg(self, @selector(setCachedSideBarEntranceView:), r18);
    r21 = hook_or_fn_0x0bd2a4(v8[0], 0, r18, v8[0]);
    r22 = DYMsg(objc_getClass("UIColor"), @selector(clearColor));
    r23 = DYMsg(v8[0], @selector(setBackgroundColor:), r22);
    r24 = DYMsg(self, @selector(hideSiblingsKeepingBranchTo:inContainer:), r18, v8[0]);
    r25 = hook_or_fn_0x0bd2a4(r18, 0, r18, v8[0]);
    r26 = DYMsg(r18, @selector(isHidden));
    if (!r26) goto label_0x0b25fc;
    r27 = DYMsg(r18, @selector(setHidden:), 0);

label_0x0b25fc: ;
    r28 = DYCallSDK(objc_setAssociatedObject, r18, g_data_0x88b2a0, kCFBooleanTrue, 1);
    r29 = DYMsg(r18, @selector(alpha));
    if ((d0 + d9) <= d10) goto label_0x0b2624;
    r30 = DYMsg(r18, @selector(setAlpha:), (d0 + d9));
    r31 = DYMsg(r18, @selector(isUserInteractionEnabled));
    if (!(r31 & 1)) goto label_0x0b2698;
    goto label_0x0b26a4;
    r32 = DYMsg(self, @selector(restoreAlphaRecursivelyInView:), v8[0]);
    goto label_0x0b26ac;

label_0x0b2644: ;
    r33 = DYMsg(r13, @selector(containsString:), @"ProfileBannerBGCover");
    if ((r33 & 1)) goto label_0x0b266c;
    r34 = DYMsg(r13, @selector(containsString:), @"ProfileCover");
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
    r37 = DYMsg(r18, @selector(setUserInteractionEnabled:), 1);
    if ((0 + 1) < r6) goto label_0x0b2490;
    r38 = DYMsg(r5, @selector(countByEnumeratingWithState:objects:count:), &local_0x70, (v29 - 0x100), 16);
    if (r38) goto label_0x0b248c;
    goto label_0x0b26d4;

label_0x0b26cc: ;
    r39 = DYMsg(self, @selector(addFriendItemController));
    if (r39) goto label_0x0b2710;
    r40 = DYMsg(objc_getClass("NSNull"), @selector(null));

label_0x0b2710: ;
    r41 = DYMsg(self, @selector(visitorItemController));
    if (r41) goto label_0x0b2740;
    r42 = DYMsg(objc_getClass("NSNull"), @selector(null));

label_0x0b2740: ;
    r43 = DYMsg(self, @selector(searchItemController));
    if (r43) goto label_0x0b2770;
    r44 = DYMsg(objc_getClass("NSNull"), @selector(null));

label_0x0b2770: ;
    r45 = DYMsg(objc_getClass("NSArray"), @selector(arrayWithObjects:count:), &local_0x138, 3);
    if (r43) goto label_0x0b2798;
    if (r41) goto label_0x0b27a4;
    if (r39) goto label_0x0b27b0;
    r46 = DYMsg(r45, @selector(countByEnumeratingWithState:objects:count:), &local_0x30, &local_0xb8, 16);
    if (!r46) goto label_0x0b286c;

label_0x0b27d8: ;
    if ((*DYVal(v8)) == @selector(iconOnlyMode)) goto label_0x0b27e8;
    r47 = DYCallSDK(objc_enumerationMutation, r45);

label_0x0b27e8: ;
    r48 = DYMsg(objc_getClass("NSNull"), @selector(null));
    if (v8[0] == r48) goto label_0x0b2854;
    r49 = DYMsg(objc_getClass("TKKSRuntime"), @selector(safeObjectFrom:selectors:), v8[0], @[@"navigationItemView", @"visitorButton", @"addFriendButton"]);
    if (!r49) goto label_0x0b2850;
    r50 = DYMsg(r49, @selector(isDescendantOfView:), inRootView);
    if (!r50) goto label_0x0b2850;
    r51 = DYMsg(self, @selector(isViewOnMenuPassthroughBranch:), r49);
    if ((r51 & 1)) goto label_0x0b2850;
    r52 = hook_or_fn_0x0bd2a4(r49, configureNativeNavContainersForEnabled, r49, @[@"navigationItemView", @"visitorButton", @"addFriendButton"]);
    if ((0 + 1) < r46) goto label_0x0b27dc;
    r53 = DYMsg(r45, @selector(countByEnumeratingWithState:objects:count:), &local_0x30, &local_0xb8, 16);
    if (r53) goto label_0x0b27d8;
    r54 = DYMsg(self, @selector(navBar));
    r55 = DYMsg(r54, @selector(passthroughMenuTap));
    if (r53 == r55) goto label_0x0b28c8;
    r56 = DYMsg(self, @selector(navBar));
    r57 = DYMsg(r56, @selector(setPassthroughMenuTap:), r53);
    if (stack_chk_guard != configureNativeNavContainersForEnabled) goto label_0x0b28e8;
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
    r1 = DYMsg(objc_getClass("UIColor"), @selector(clearColor));
    r2 = DYMsg(inContainer, @selector(setBackgroundColor:), r1);
    r3 = DYMsg(inContainer, @selector(isHidden));
    if (!r3) goto label_0x0b293c;
    r4 = DYMsg(inContainer, @selector(setHidden:), 0);
    r5 = DYMsg(inContainer, @selector(alpha));
    if (hideSiblingsKeepingBranchTo <= 0.999) goto label_0x0b2954;
    r6 = DYMsg(inContainer, @selector(setAlpha:), 1);
    r7 = DYMsg(inContainer, @selector(isUserInteractionEnabled));
    if ((r7 & 1)) goto label_0x0b2964;
    r8 = DYMsg(inContainer, @selector(setUserInteractionEnabled:), 1);
    r9 = DYMsg(inContainer, @selector(subviews));
    r10 = DYMsg(r9, @selector(countByEnumeratingWithState:objects:count:), &local_0x0, &local_0x40, 16);
    if (!r10) goto label_0x0b2a3c;

label_0x0b29a4: ;
    if ((*DYVal(v8)) == g_data_0x5c0000) goto label_0x0b29b4;
    r11 = DYCallSDK(objc_enumerationMutation, r9);
    if ((*DYVal(v8))[0] == hideSiblingsKeepingBranchTo) goto label_0x0b29dc;
    r12 = DYMsg(hideSiblingsKeepingBranchTo, @selector(isDescendantOfView:), (*DYVal(v8))[0]);
    if (!r12) goto label_0x0b2a20;
    r13 = DYMsg(self, @selector(hideSiblingsKeepingBranchTo:inContainer:), hideSiblingsKeepingBranchTo, (*DYVal(v8))[0]);
    goto label_0x0b2a28;
    r14 = DYMsg((*DYVal(v8))[0], @selector(isHidden));
    if (!r14) goto label_0x0b29e8;
    r15 = DYMsg((*DYVal(v8))[0], @selector(setHidden:), 0);

label_0x0b29e8: ;
    r16 = DYCallSDK(objc_setAssociatedObject, (*DYVal(v8))[0], g_data_0x88b2a0, kCFBooleanTrue, 1);
    r17 = DYMsg((*DYVal(v8))[0], @selector(alpha));
    if ((d0 + d9) <= d10) goto label_0x0b2a0c;
    r18 = DYMsg((*DYVal(v8))[0], @selector(setAlpha:), (d0 + d9));
    r19 = DYMsg((*DYVal(v8))[0], @selector(isUserInteractionEnabled));
    if ((r19 & 1)) goto label_0x0b2a28;
    r20 = DYMsg((*DYVal(v8))[0], @selector(setUserInteractionEnabled:), 1);
    goto label_0x0b2a28;

label_0x0b2a20: ;
    r21 = hook_or_fn_0x0bd2a4((*DYVal(v8))[0], 1);
    if ((0 + 1) < r10) goto label_0x0b29a8;
    r22 = DYMsg(r9, @selector(countByEnumeratingWithState:objects:count:), &local_0x0, &local_0x40, 16);
    if (r22) goto label_0x0b29a4;
    if (stack_chk_guard != v8) goto label_0x0b2a58;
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
    r2 = DYMsg(restoreAlphaRecursivelyInView, @selector(subviews));
    r3 = DYMsg(r2, @selector(countByEnumeratingWithState:objects:count:), &local_0x0, &local_0x48, 16);
    if (!r3) goto label_0x0b2ac8;

label_0x0b2a9c: ;
    if ((*DYVal(v8)) == (*stack_chk_guard)) goto label_0x0b2aac;
    r4 = DYCallSDK(objc_enumerationMutation, r2);
    r5 = DYMsg(self, @selector(restoreAlphaRecursivelyInView:), (*DYVal(v8))[0]);
    if ((0 + 1) < r3) goto label_0x0b2aa0;
    r6 = DYMsg(r2, @selector(countByEnumeratingWithState:objects:count:), &local_0x0, &local_0x48, 16);
    if (r6) goto label_0x0b2a9c;
    if (stack_chk_guard != (*DYVal(v8))) goto label_0x0b2ae0;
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
    r1 = DYMsg(isInsideTKKSManagedView, @selector(tag));
    if (r1 == 0xbdf75) goto label_0x0b2bc8;
    r2 = DYMsg(isInsideTKKSManagedView, @selector(tag));
    if (r2 == (0xbdf75 + 1)) goto label_0x0b2bc8;
    r3 = DYMsg(isInsideTKKSManagedView, @selector(tag));
    if (r3 == (0xbdf75 + 2)) goto label_0x0b2bc8;
    r4 = DYMsg(isInsideTKKSManagedView, @selector(tag));
    if (r4 == (0xbdf75 + 3)) goto label_0x0b2bc8;
    r5 = DYMsg(isInsideTKKSManagedView, @selector(tag));
    if (r5 == (0xbdf75 + 4)) goto label_0x0b2bc8;
    r6 = DYCallSDK(objc_getAssociatedObject, isInsideTKKSManagedView, g_data_0x88b2a8, isInsideTKKSManagedView);
    if (r6) goto label_0x0b2bc8;
    r7 = DYMsg(isInsideTKKSManagedView, @selector(class));
    r8 = DYCallSDK(NSStringFromClass, r7, g_data_0x88b2a8, isInsideTKKSManagedView);
    r9 = DYMsg(r8, @selector(hasPrefix:), @"TKKS");
    if ((r9 & 1)) goto label_0x0b2bc8;
    r10 = DYMsg(isInsideTKKSManagedView, @selector(superview));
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
    return DYMsg(self, @selector(isNearWhiteOrLightGrayColor:forView:), isNearWhiteOrLightGrayColor, 0);
}

// [0x0b2bec..0x0b2f14]
- (BOOL)isNearWhiteOrLightGrayColor:(id)isNearWhiteOrLightGrayColor forView:(id)forView {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11;
    DYVal local_0x10, local_0x18, local_0x20, local_0x28, local_0x8;
    DYVal v0;
    double d0 = 0.0, d2 = 0.0, d3 = 0.0, d4 = 0.0, d5 = 0.0, d8 = 0.0;
    if (!isNearWhiteOrLightGrayColor) goto label_0x0b2d50;
    r1 = DYMsg(objc_getClass("UIColor"), @selector(clearColor));
    if (isNearWhiteOrLightGrayColor == r1) goto label_0x0b2d50;
    if (!forView) goto label_0x0b2c7c;
    r2 = DYMsg(forView, @selector(traitCollection));
    if (!r2) goto label_0x0b2c7c;
    r3 = DYMsg(forView, @selector(traitCollection));
    r4 = DYMsg(isNearWhiteOrLightGrayColor, @selector(resolvedColorWithTraitCollection:), r3);
    if (!r4) goto label_0x0b2eec;

label_0x0b2c7c: ;
    r5 = DYMsg(objc_getClass("UIColor"), @selector(clearColor));
    if (r4 == r5) goto label_0x0b2eec;
    r6 = DYMsg(r4, @selector(getRed:green:blue:alpha:), &local_0x28, &local_0x20, &local_0x18, &local_0x10);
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
    r7 = DYMsg(r4, @selector(getWhite:alpha:), &local_0x8, &local_0x10);
    if (!r7) goto label_0x0b2d94;
    if (d0 < 0.04) goto label_0x0b2eec;
    if (0.04 <= 0.78) goto label_0x0b2e14;

label_0x0b2d8c: ;
    goto label_0x0b2ef0;
    r8 = DYMsg(r4, @selector(CGColor));
    if (!r8) goto label_0x0b2ef0;
    r9 = DYCallSDK(CGColorGetAlpha, r8);
    if (d8 > 0.04) goto label_0x0b2eec;
    r10 = DYCallSDK(CGColorGetNumberOfComponents, r8);
    r11 = DYCallSDK(CGColorGetComponents, r8);
    if (!r11) goto label_0x0b2eec;
    if (r10 != 2) goto label_0x0b2e38;
    if ((*DYVal(r11)) > 0.78) goto label_0x0b2d8c;
    if (d8 < 0.82) goto label_0x0b2eec;
    goto label_0x0b2ef0;

label_0x0b2e14: ;

label_0x0b2e30: ;
    goto label_0x0b2ef0;

label_0x0b2e38: ;
    if (r10 < 4) goto label_0x0b2eec;
    if ((*DYVal(v0)) <= 0.78) goto label_0x0b2e9c;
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
    r1 = DYMsg(isVibrantActionButton, @selector(backgroundColor));
    if (!r1) goto label_0x0b2f74;
    r2 = DYMsg(objc_getClass("UIColor"), @selector(clearColor));
    if (r1 == r2) goto label_0x0b2f74;
    goto label_0x0b2fe0;

label_0x0b2f6c: ;
    goto label_0x0b30a0;

label_0x0b2f74: ;
    r3 = DYMsg(isVibrantActionButton, @selector(layer));
    r4 = DYMsg(r3, @selector(backgroundColor));
    if (!r1) goto label_0x0b2fa0;
    if (r4) goto label_0x0b2fa4;
    goto label_0x0b2fe0;

label_0x0b2fa0: ;
    if (!r4) goto label_0x0b30b0;

label_0x0b2fa4: ;
    r5 = DYMsg(isVibrantActionButton, @selector(layer));
    r6 = DYMsg(r5, @selector(backgroundColor));
    r7 = DYMsg(objc_getClass("UIColor"), @selector(colorWithCGColor:), r6);
    if (!r7) goto label_0x0b308c;

label_0x0b2fe0: ;
    r8 = DYMsg(objc_getClass("UIColor"), @selector(clearColor));
    if (r7 == r8) goto label_0x0b308c;
    r9 = DYMsg(isVibrantActionButton, @selector(traitCollection));
    r10 = DYMsg(r7, @selector(resolvedColorWithTraitCollection:), r9);
    r11 = DYMsg(r10, @selector(getRed:green:blue:alpha:), &local_0x18, &local_0x10, &local_0x8, &local_0x0);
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
    r1 = DYMsg(objc_getClass("TKKSGlassCardView"), @selector(class));
    r2 = DYCallSDK(objc_opt_isKindOfClass, isProtectedProfileMediaView, r1, isProtectedProfileMediaView);
    if ((r2 & 1)) goto label_0x0b30f0;
    r3 = DYMsg(objc_getClass("TKKSBackgroundView"), @selector(class));
    r4 = DYCallSDK(objc_opt_isKindOfClass, isProtectedProfileMediaView, r3, isProtectedProfileMediaView);
    if (!(r4 & 1)) goto label_0x0b3100;

label_0x0b30f0: ;
    goto label_0x0b31ac;

label_0x0b30f8: ;
    goto label_0x0b31ac;
    r5 = DYMsg(isProtectedProfileMediaView, @selector(class));
    r6 = DYCallSDK(NSStringFromClass, r5);
    r7 = DYMsg(r6, @selector(containsString:), @"MKMap");
    if ((r7 & 1)) goto label_0x0b31a4;
    r8 = DYMsg(r6, @selector(containsString:), @"AMap");
    if ((r8 & 1)) goto label_0x0b31a4;
    r9 = DYMsg(r6, @selector(containsString:), @"MAMap");
    if ((r9 & 1)) goto label_0x0b31a4;
    r10 = DYMsg(r6, @selector(containsString:), @"BDMap");
    if ((r10 & 1)) goto label_0x0b31a4;
    r11 = DYMsg(r6, @selector(containsString:), @"BMKMap");
    if ((r11 & 1)) goto label_0x0b31a4;
    r12 = DYMsg(r6, @selector(containsString:), @"QMap");
    if ((r12 & 1)) goto label_0x0b31a4;
    r13 = DYMsg(r6, @selector(containsString:), @"GMSMap");
    if ((r13 & 1)) goto label_0x0b31a4;
    r14 = DYMsg(r6, @selector(containsString:), @"POIMap");
    if ((r14 & 1)) goto label_0x0b31a4;
    r15 = DYMsg(r6, @selector(containsString:), @"AWEPOIMap");
    if (!(r15 & 1)) goto label_0x0b31bc;

label_0x0b31a4: ;
    return 1;

label_0x0b31bc: ;
    r16 = DYMsg(r6, @selector(containsString:), @"MapView");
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
    r1 = DYMsg(viewContainsKeyword, @selector(length));
    if (((depth >> 63) & 1)) goto label_0x0b335c;
    if (!r1) goto label_0x0b335c;
    r2 = DYMsg(objc_getClass("UILabel"), @selector(class));
    r3 = DYCallSDK(objc_opt_isKindOfClass, inView, r2, viewContainsKeyword, inView);
    if (!(r3 & 1)) goto label_0x0b3240;
    r4 = DYMsg(inView, @selector(text));
    r5 = DYMsg(r4, @selector(length));
    if (!r5) goto label_0x0b3280;
    r6 = DYMsg(inView, @selector(text));
    goto label_0x0b3278;
    r7 = DYMsg(objc_getClass("UIButton"), @selector(class));
    r8 = DYCallSDK(objc_opt_isKindOfClass, inView, r7, viewContainsKeyword, inView);
    if (!(r8 & 1)) goto label_0x0b32e4;
    r9 = DYMsg(inView, @selector(currentTitle));
    r10 = DYMsg(r9, @selector(length));
    if (!r10) goto label_0x0b3294;
    r11 = DYMsg(inView, @selector(currentTitle));

label_0x0b3278: ;
    goto label_0x0b32b8;

label_0x0b3280: ;
    r12 = DYMsg(inView, @selector(attributedText));
    goto label_0x0b32a4;

label_0x0b3294: ;
    r13 = DYMsg(inView, @selector(currentAttributedTitle));

label_0x0b32a4: ;
    r14 = DYMsg(v0, @selector(string));
    r15 = DYMsg(r14, @selector(length));
    if (!r15) goto label_0x0b32dc;
    r16 = DYMsg(r14, @selector(containsString:), viewContainsKeyword);
    if (!r16) goto label_0x0b32dc;
    goto label_0x0b3354;

label_0x0b32e4: ;
    if (!depth) goto label_0x0b3348;
    r17 = DYMsg(inView, @selector(subviews));
    r18 = DYMsg(r17, @selector(countByEnumeratingWithState:objects:count:), &local_0x0, &local_0x48, 16);
    if (!r18) goto label_0x0b3344;

label_0x0b3308: ;
    if ((*DYVal(v8)) == (*DYVal(v8))) goto label_0x0b3318;
    r19 = DYCallSDK(objc_enumerationMutation, r17);

label_0x0b3318: ;
    r20 = DYMsg(self, @selector(viewContainsKeyword:inView:depth:), viewContainsKeyword, v8[0], (depth - 1));
    if ((r20 & 1)) goto label_0x0b3350;
    if ((0 + 1) < r18) goto label_0x0b330c;
    r21 = DYMsg(r17, @selector(countByEnumeratingWithState:objects:count:), &local_0x0, &local_0x48, 16);
    if (r21) goto label_0x0b3308;

label_0x0b3348: ;
    goto label_0x0b335c;

label_0x0b3350: ;

label_0x0b3354: ;
    if (stack_chk_guard != v8) goto label_0x0b3378;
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
    r1 = DYMsg(hasAncestorClassContaining, @selector(length));
    if (!r1) goto label_0x0b3414;
    r2 = DYMsg(forView, @selector(superview));

label_0x0b33c0: ;
    if ((r2 < 0) != 1) goto label_0x0b341c;
    r3 = DYMsg(r2, @selector(class));
    r4 = DYCallSDK(NSStringFromClass, r3);
    r5 = DYMsg(r4, @selector(containsString:), hasAncestorClassContaining);
    if ((r5 & 1)) goto label_0x0b341c;
    r6 = DYMsg(r2, @selector(superview));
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
    r1 = DYMsg(containsLynxCanvasInView, @selector(class));
    r2 = DYCallSDK(NSStringFromClass, r1, v30, containsLynxCanvasInView, depth);
    r3 = DYMsg(r2, @selector(containsString:), @"BDXView");
    if ((r3 & 1)) goto label_0x0b3490;
    r4 = DYMsg(r2, @selector(containsString:), @"LynxView");
    if (!(r4 & 1)) goto label_0x0b34b0;

label_0x0b3490: ;
    if (stack_chk_guard != v8) goto label_0x0b3528;
    return 1;

label_0x0b34b0: ;
    if (!depth) goto label_0x0b3520;
    r5 = DYMsg(containsLynxCanvasInView, @selector(subviews));
    r6 = DYMsg(r5, @selector(countByEnumeratingWithState:objects:count:), &local_0x0, &local_0x48, 16);
    if (!r6) goto label_0x0b3518;

label_0x0b34d8: ;
    if ((*DYVal(v8)) == (*DYVal(v8))) goto label_0x0b34e8;
    r7 = DYCallSDK(objc_enumerationMutation, r5);
    r8 = DYMsg(self, @selector(containsLynxCanvasInView:depth:), (*DYVal(v8))[0], (depth - 1));
    if ((r8 & 1)) goto label_0x0b3514;
    if ((0 + 1) < r6) goto label_0x0b34dc;
    r9 = DYMsg(r5, @selector(countByEnumeratingWithState:objects:count:), &local_0x0, &local_0x48, 16);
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
    r1 = DYMsg(self, @selector(isInsideTKKSManagedView:), lockClearNeutralBgOnView);
    if ((r1 & 1)) goto label_0x0b3af8;
    r2 = DYMsg(self, @selector(isProtectedProfileMediaView:), lockClearNeutralBgOnView);
    if ((r2 & 1)) goto label_0x0b3af8;
    r3 = DYMsg(self, @selector(isVibrantActionButton:), lockClearNeutralBgOnView);
    if ((r3 & 1)) goto label_0x0b3af8;
    r4 = DYMsg(lockClearNeutralBgOnView, @selector(class));
    r5 = DYCallSDK(NSStringFromClass, r4, v30, lockClearNeutralBgOnView);
    r6 = DYMsg(r5, @selector(containsString:), @"AWEBaseListSectionBackgroundView");
    if ((r6 & 1)) goto label_0x0b35a8;
    r7 = DYMsg(r5, @selector(containsString:), @"_UISystemBackgroundView");
    if (!r7) goto label_0x0b3604;

label_0x0b35a8: ;
    r8 = DYCallSDK(objc_setAssociatedObject, lockClearNeutralBgOnView, g_data_0x88b2b0, kCFBooleanTrue, 1);
    r9 = DYMsg(objc_getClass("UIColor"), @selector(clearColor));
    r10 = DYMsg(lockClearNeutralBgOnView, @selector(setBackgroundColor:), r9);
    r11 = DYMsg(objc_getClass("UIColor"), @selector(clearColor));
    r12 = DYMsg(r11, @selector(CGColor));
    r13 = DYMsg(lockClearNeutralBgOnView, @selector(layer));
    r14 = DYMsg(r13, @selector(setBackgroundColor:), r12);
    r15 = DYMsg(lockClearNeutralBgOnView, @selector(setHidden:), 1);
    goto label_0x0b3af4;

label_0x0b3604: ;
    r16 = DYMsg(lockClearNeutralBgOnView, @selector(backgroundColor));
    r17 = DYMsg(self, @selector(isNearWhiteOrLightGrayColor:forView:), r16, lockClearNeutralBgOnView);
    if (!r17) goto label_0x0b364c;
    r18 = DYCallSDK(objc_setAssociatedObject, lockClearNeutralBgOnView, r12[0x2b0], kCFBooleanTrue, 1);
    r19 = DYMsg(objc_getClass("UIColor"), @selector(clearColor));
    r20 = DYMsg(lockClearNeutralBgOnView, @selector(setBackgroundColor:), r19);

label_0x0b364c: ;
    r21 = DYMsg(lockClearNeutralBgOnView, @selector(layer));
    r22 = DYMsg(r21, @selector(backgroundColor));
    if (!r22) goto label_0x0b36dc;
    r23 = DYMsg(objc_getClass("UIColor"), @selector(colorWithCGColor:), r22);
    r24 = DYMsg(self, @selector(isNearWhiteOrLightGrayColor:forView:), r23, lockClearNeutralBgOnView);
    if (!r24) goto label_0x0b36d8;
    r25 = DYCallSDK(objc_setAssociatedObject, lockClearNeutralBgOnView, r12[0x2b0], kCFBooleanTrue, 1);
    r26 = DYMsg(objc_getClass("UIColor"), @selector(clearColor));
    r27 = DYMsg(r26, @selector(CGColor));
    r28 = DYMsg(lockClearNeutralBgOnView, @selector(layer));
    r29 = DYMsg(r28, @selector(setBackgroundColor:), r27);
    r30 = hook_or_fn_0x038560(r23, 15, 0, 0);
    if (!r30) goto label_0x0b37d4;
    r31 = DYMsg(objc_getClass("UIButton"), @selector(class));
    r32 = DYCallSDK(objc_opt_isKindOfClass, lockClearNeutralBgOnView, r31, 0, 0);
    if (!(r32 & 1)) goto label_0x0b37d4;
    r33 = DYMsg(lockClearNeutralBgOnView, @selector(configuration));
    if (!r33) goto label_0x0b37cc;
    r34 = DYMsg(r33, @selector(background));
    r35 = DYMsg(lockClearNeutralBgOnView, @selector(tintColor));
    r36 = DYMsg(r34, @selector(resolvedBackgroundColorForTintColor:), r35);
    r37 = DYMsg(self, @selector(isNearWhiteOrLightGrayColor:forView:), r36, lockClearNeutralBgOnView);
    if (!r37) goto label_0x0b37c4;
    r38 = DYMsg(r33, @selector(copy));
    r39 = DYMsg(objc_getClass("UIColor"), @selector(clearColor));
    r40 = DYMsg(r38, @selector(background));
    r41 = DYMsg(r40, @selector(setBackgroundColor:), r39);
    r42 = DYMsg(r38, @selector(background));
    r43 = DYMsg(r42, @selector(setBackgroundColorTransformer:), 0);
    r44 = DYMsg(lockClearNeutralBgOnView, @selector(setConfiguration:), r38);
    goto label_0x0b37cc;

label_0x0b37c4: ;

label_0x0b37d4: ;
    r45 = DYMsg(lockClearNeutralBgOnView, @selector(layer));
    r46 = DYMsg(r45, @selector(sublayers));
    r47 = DYMsg(objc_getClass("CAGradientLayer"), @selector(class));
    r48 = DYCallSDK(objc_opt_isKindOfClass, r45, r47);
    if ((r48 & 1)) goto label_0x0b3810;
    r49 = DYMsg(objc_getClass("CAShapeLayer"), @selector(class));
    r50 = DYCallSDK(objc_opt_isKindOfClass, r45, r49);
    if (!(r50 & 1)) goto label_0x0b3854;

label_0x0b3810: ;
    if (!r46) goto label_0x0b3828;
    r51 = DYMsg(r46, @selector(arrayByAddingObject:), r45);
    goto label_0x0b3844;

label_0x0b3828: ;
    r52 = DYMsg(objc_getClass("NSArray"), @selector(arrayWithObjects:count:), (v29 - 0x88), 1);

label_0x0b3844: ;

label_0x0b3854: ;
    r53 = DYMsg(v0, @selector(countByEnumeratingWithState:objects:count:), &local_0x70, &local_0x138, 16);
    if (!r53) goto label_0x0b3ab8;

label_0x0b388c: ;
    if ((*DYVal(v8)) == (*DYVal(v8))) goto label_0x0b389c;
    r54 = DYCallSDK(objc_enumerationMutation, v0);

label_0x0b389c: ;
    if (v8[0] == r45) goto label_0x0b38c4;
    r55 = DYMsg(v8[0], @selector(delegate));
    if (r55) goto label_0x0b3a98;
    r56 = DYMsg(v8[0], @selector(bounds));
    if (d2 > d8) goto label_0x0b3a98;
    r57 = DYMsg(v8[0], @selector(bounds));
    if (d3 > d9) goto label_0x0b3a98;
    r58 = DYMsg(objc_getClass("CAShapeLayer"), @selector(class));
    r59 = DYCallSDK(objc_opt_isKindOfClass, v8[0], r58);
    if (!(r59 & 1)) goto label_0x0b3948;
    r60 = DYMsg(v8[0], @selector(fillColor));
    if (!r60) goto label_0x0b3a94;
    r61 = DYMsg(v8[0], @selector(fillColor));
    r62 = DYMsg(objc_getClass("UIColor"), @selector(colorWithCGColor:), r61);
    r63 = DYMsg(self, @selector(isNearWhiteOrLightGrayColor:forView:), r62, lockClearNeutralBgOnView);
    if (!r63) goto label_0x0b3a90;
    r64 = DYMsg(objc_getClass("UIColor"), @selector(clearColor));
    r65 = DYMsg(r64, @selector(CGColor));
    r66 = DYMsg(v8[0], @selector(setFillColor:), r65);
    goto label_0x0b3a90;
    r67 = DYMsg(objc_getClass("CAGradientLayer"), @selector(class));
    r68 = DYCallSDK(objc_opt_isKindOfClass, v8[0], r67, r65, lockClearNeutralBgOnView);
    if (!(r68 & 1)) goto label_0x0b3a18;
    r69 = DYMsg(v8[0], @selector(colors));
    r70 = DYMsg(r69, @selector(countByEnumeratingWithState:objects:count:), &local_0x30, &local_0xb8, 16);
    if (!r70) goto label_0x0b3a7c;

label_0x0b3990: ;
    if ((*DYVal(v8)) == @selector(iconOnlyMode)) goto label_0x0b39a0;
    r71 = DYCallSDK(objc_enumerationMutation, r69);

label_0x0b39a0: ;
    if (!v8[0]) goto label_0x0b39e8;
    r72 = DYCallSDK(CGColorGetAlpha, v8[0]);
    if (d0 > d10) goto label_0x0b39e8;
    r73 = DYMsg(objc_getClass("UIColor"), @selector(colorWithCGColor:), v8[0]);
    r74 = DYMsg(self, @selector(isNearWhiteOrLightGrayColor:forView:), r73, lockClearNeutralBgOnView);
    if (!r74) goto label_0x0b3a7c;
    if ((0 + 1) < r70) goto label_0x0b3994;
    r75 = DYMsg(r69, @selector(countByEnumeratingWithState:objects:count:), &local_0x30, &local_0xb8, 16);
    if (r75) goto label_0x0b3990;
    if (!(1 & 1)) goto label_0x0b3a80;
    r76 = DYMsg(v8[0], @selector(setColors:), 0);
    goto label_0x0b3a80;

label_0x0b3a18: ;
    r77 = DYMsg(v8[0], @selector(backgroundColor));
    if (!r77) goto label_0x0b3a98;
    r78 = DYMsg(v8[0], @selector(backgroundColor));
    r79 = DYMsg(lockClearNeutralBgOnView[0xbb0], @selector(colorWithCGColor:), r78);
    r80 = DYMsg(r75, @selector(isNearWhiteOrLightGrayColor:forView:), r79, @selector(iconOnlyMode));
    if (!r80) goto label_0x0b3a98;
    r81 = DYMsg(lockClearNeutralBgOnView[0xbb0], @selector(clearColor));
    r82 = DYMsg(r81, @selector(CGColor));
    r83 = DYMsg(v8[0], @selector(setBackgroundColor:), r82);
    goto label_0x0b3a94;

label_0x0b3a80: ;

label_0x0b3a90: ;

label_0x0b3a98: ;
    if ((0 + 1) < r53) goto label_0x0b3890;
    r84 = DYMsg(self, @selector(countByEnumeratingWithState:objects:count:), &local_0x70, &local_0x138, 16);
    if (r84) goto label_0x0b388c;
    if (!(1 & 1)) goto label_0x0b3ae8;
    r85 = DYMsg(lockClearNeutralBgOnView, @selector(isOpaque));
    if (!r85) goto label_0x0b3ae8;
    r86 = DYMsg(objc_getClass("UIImageView"), @selector(class));
    r87 = DYCallSDK(objc_opt_isKindOfClass, lockClearNeutralBgOnView, r86, &local_0x70, &local_0x138);
    if ((r87 & 1)) goto label_0x0b3ae8;
    r88 = DYMsg(objc_getClass("UILabel"), @selector(class));
    r89 = DYCallSDK(objc_opt_isKindOfClass, lockClearNeutralBgOnView, r88, &local_0x70, &local_0x138);
    if ((r89 & 1)) goto label_0x0b3ae8;
    r90 = DYMsg(lockClearNeutralBgOnView, @selector(setOpaque:), 0);
    if (stack_chk_guard != @selector(iconOnlyMode)) goto label_0x0b3b10;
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
    DYMsg(self, @selector(lockClearNeutralBgOnView:), clearNeutralLayerFillOnView);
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
    r1 = DYMsg(self, @selector(isInsideTKKSManagedView:), clearSystemBackgroundAndDecorationsOnRow);
    if ((r1 & 1)) goto label_0x0b3f24;
    r2 = DYMsg(self, @selector(isProtectedProfileMediaView:), clearSystemBackgroundAndDecorationsOnRow);
    if ((r2 & 1)) goto label_0x0b3f24;
    r3 = DYCallSDK(objc_setAssociatedObject, clearSystemBackgroundAndDecorationsOnRow, g_data_0x88b2b0, kCFBooleanTrue, 1);
    r4 = DYMsg(clearSystemBackgroundAndDecorationsOnRow, @selector(backgroundColor));
    r5 = DYMsg(objc_getClass("UIColor"), @selector(clearColor));
    if (r4 == r5) goto label_0x0b3ba0;
    r6 = DYMsg(objc_getClass("UIColor"), @selector(clearColor));
    r7 = DYMsg(clearSystemBackgroundAndDecorationsOnRow, @selector(setBackgroundColor:), r6);

label_0x0b3ba0: ;
    r8 = DYMsg(objc_getClass("UIColor"), @selector(clearColor));
    r9 = DYMsg(r8, @selector(CGColor));
    r10 = DYMsg(clearSystemBackgroundAndDecorationsOnRow, @selector(layer));
    r11 = DYMsg(r10, @selector(setBackgroundColor:), r9);
    r12 = DYMsg(clearSystemBackgroundAndDecorationsOnRow, @selector(setOpaque:), 0);
    r13 = DYMsg(objc_getClass("UITableViewCell"), @selector(class));
    r14 = DYCallSDK(objc_opt_isKindOfClass, clearSystemBackgroundAndDecorationsOnRow, r13, 0);
    if ((r14 & 1)) goto label_0x0b3bf4;
    r15 = DYMsg(objc_getClass("UICollectionViewCell"), @selector(class));
    r16 = DYCallSDK(objc_opt_isKindOfClass, clearSystemBackgroundAndDecorationsOnRow, r15, 0);
    if (!(r16 & 1)) goto label_0x0b3f38;
    r17 = DYMsg(clearSystemBackgroundAndDecorationsOnRow, @selector(backgroundView));
    if (!r17) goto label_0x0b3c94;
    r18 = DYMsg(clearSystemBackgroundAndDecorationsOnRow, @selector(backgroundView));
    r19 = DYMsg(objc_getClass("TKKSGlassCardView"), @selector(class));
    r20 = DYCallSDK(objc_opt_isKindOfClass, r18, r19, 0);
    if ((r20 & 1)) goto label_0x0b3c94;
    r21 = DYMsg(clearSystemBackgroundAndDecorationsOnRow, @selector(backgroundView));
    r22 = DYCallSDK(objc_setAssociatedObject, r21, g_data_0x88b2b0, kCFBooleanTrue, 1);
    r23 = DYMsg(objc_getClass("UIColor"), @selector(clearColor));
    r24 = DYMsg(clearSystemBackgroundAndDecorationsOnRow, @selector(backgroundView));
    r25 = DYMsg(r24, @selector(setBackgroundColor:), r23);
    r26 = DYMsg(clearSystemBackgroundAndDecorationsOnRow, @selector(backgroundView));
    r27 = DYMsg(r26, @selector(setHidden:), 1);

label_0x0b3c94: ;
    r28 = DYMsg(clearSystemBackgroundAndDecorationsOnRow, @selector(selectedBackgroundView));
    if (!r28) goto label_0x0b3cf4;
    r29 = DYMsg(clearSystemBackgroundAndDecorationsOnRow, @selector(selectedBackgroundView));
    r30 = DYCallSDK(objc_setAssociatedObject, r29, g_data_0x88b2b0, kCFBooleanTrue, 1);
    r31 = DYMsg(objc_getClass("UIColor"), @selector(clearColor));
    r32 = DYMsg(clearSystemBackgroundAndDecorationsOnRow, @selector(selectedBackgroundView));
    r33 = DYMsg(r32, @selector(setBackgroundColor:), r31);

label_0x0b3cf4: ;
    r34 = DYMsg(clearSystemBackgroundAndDecorationsOnRow, @selector(backgroundConfiguration));
    r35 = hook_or_fn_0x0c0a1c(r34);
    if (!(r35 & 1)) goto label_0x0b3d34;

label_0x0b3d14: ;
    r36 = DYMsg(objc_getClass("UIBackgroundConfiguration"), @selector(clearConfiguration));
    r37 = DYMsg(clearSystemBackgroundAndDecorationsOnRow, @selector(setBackgroundConfiguration:), r36);

label_0x0b3d34: ;
    r38 = DYMsg(clearSystemBackgroundAndDecorationsOnRow, @selector(contentView));
    if (!r38) goto label_0x0b3de4;
    r39 = DYCallSDK(objc_setAssociatedObject, r38, g_data_0x88b2b0, kCFBooleanTrue, 1);
    r40 = DYMsg(r38, @selector(backgroundColor));
    r41 = DYMsg(objc_getClass("UIColor"), @selector(clearColor));
    if (r40 == r41) goto label_0x0b3da8;
    r42 = DYMsg(objc_getClass("UIColor"), @selector(clearColor));
    r43 = DYMsg(r38, @selector(setBackgroundColor:), r42);

label_0x0b3da8: ;
    r44 = DYMsg(objc_getClass("UIColor"), @selector(clearColor));
    r45 = DYMsg(r44, @selector(CGColor));
    r46 = DYMsg(r38, @selector(layer));
    r47 = DYMsg(r46, @selector(setBackgroundColor:), r45);
    r48 = DYMsg(r38, @selector(setOpaque:), 0);
    r49 = DYMsg(clearSystemBackgroundAndDecorationsOnRow, @selector(subviews));
    r50 = DYMsg(r49, @selector(countByEnumeratingWithState:objects:count:), &local_0x20, &local_0x60, 16);
    if (!r50) goto label_0x0b3f18;

label_0x0b3e10: ;
    if ((*DYVal(v8)) == (*DYVal(v8))) goto label_0x0b3e20;
    r51 = DYCallSDK(objc_enumerationMutation, r49);

label_0x0b3e20: ;
    if (v8[0] == r38) goto label_0x0b3ef0;
    r52 = DYMsg(objc_getClass("TKKSGlassCardView"), @selector(class));
    r53 = DYCallSDK(objc_opt_isKindOfClass, v8[0], r52);
    if ((r53 & 1)) goto label_0x0b3ef0;
    r54 = DYMsg(v8[0], @selector(class));
    r55 = DYCallSDK(NSStringFromClass, r54, r52);
    r56 = DYMsg(r55, @selector(containsString:), @"_UISystemBackgroundView");
    if ((r56 & 1)) goto label_0x0b3e78;
    r57 = DYMsg(r55, @selector(containsString:), @"AWEBaseListSectionBackgroundView");
    if ((r57 & 1)) goto label_0x0b3e78;
    r58 = DYMsg(r55, @selector(containsString:), @"CellBackgroundView");
    if (!r58) goto label_0x0b3efc;
    r59 = DYCallSDK(objc_setAssociatedObject, v8[0], g_data_0x88b2b0, kCFBooleanTrue, 1);
    r60 = DYMsg(objc_getClass("UIColor"), @selector(clearColor));
    r61 = DYMsg(v8[0], @selector(setBackgroundColor:), r60);
    r62 = DYMsg(objc_getClass("UIColor"), @selector(clearColor));
    r63 = DYMsg(r62, @selector(CGColor));
    r64 = DYMsg(v8[0], @selector(layer));
    r65 = DYMsg(r64, @selector(setBackgroundColor:), r63);
    r66 = DYMsg(v8[0], @selector(setHidden:), 1);
    if ((0 + 1) < r50) goto label_0x0b3e14;
    goto label_0x0b3f0c;

label_0x0b3efc: ;
    r67 = DYMsg(self, @selector(lockClearNeutralBgOnView:), v8[0]);
    goto label_0x0b3eec;
    r68 = DYMsg(r49, @selector(countByEnumeratingWithState:objects:count:), &local_0x20, &local_0x60, 16);
    if (r68) goto label_0x0b3e10;
    if (stack_chk_guard != v8) goto label_0x0b4010;
    return;
    r69 = DYMsg(objc_getClass("UITableViewHeaderFooterView"), @selector(class));
    r70 = DYCallSDK(objc_opt_isKindOfClass, clearSystemBackgroundAndDecorationsOnRow, r69, &local_0x20, &local_0x60);
    if (!(r70 & 1)) goto label_0x0b4008;
    r71 = DYMsg(clearSystemBackgroundAndDecorationsOnRow, @selector(backgroundView));
    if (!r71) goto label_0x0b3fe4;
    r72 = DYMsg(clearSystemBackgroundAndDecorationsOnRow, @selector(backgroundView));
    r73 = DYMsg(objc_getClass("TKKSGlassCardView"), @selector(class));
    r74 = DYCallSDK(objc_opt_isKindOfClass, r72, r73, &local_0x20, &local_0x60);
    if ((r74 & 1)) goto label_0x0b3fe4;
    r75 = DYMsg(clearSystemBackgroundAndDecorationsOnRow, @selector(backgroundView));
    r76 = DYCallSDK(objc_setAssociatedObject, r75, g_data_0x88b2b0, kCFBooleanTrue, 1);
    r77 = DYMsg(objc_getClass("UIColor"), @selector(clearColor));
    r78 = DYMsg(clearSystemBackgroundAndDecorationsOnRow, @selector(backgroundView));
    r79 = DYMsg(r78, @selector(setBackgroundColor:), r77);
    r80 = DYMsg(clearSystemBackgroundAndDecorationsOnRow, @selector(backgroundView));
    r81 = DYMsg(r80, @selector(setHidden:), 1);

label_0x0b3fe4: ;
    r82 = DYMsg(clearSystemBackgroundAndDecorationsOnRow, @selector(backgroundConfiguration));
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
    r1 = DYMsg(self, @selector(isInsideTKKSManagedView:), clearContainerBackgroundsInView);
    if ((r1 & 1)) goto label_0x0b40fc;
    r2 = DYMsg(self, @selector(isProtectedProfileMediaView:), clearContainerBackgroundsInView);
    if ((r2 & 1)) goto label_0x0b40fc;
    r3 = DYMsg(self, @selector(isVibrantActionButton:), clearContainerBackgroundsInView);
    if ((r3 & 1)) goto label_0x0b40fc;
    r4 = DYMsg(objc_getClass("UIImageView"), @selector(class));
    r5 = DYCallSDK(objc_opt_isKindOfClass, clearContainerBackgroundsInView, r4, clearContainerBackgroundsInView, maxDepth);
    if ((r5 & 1)) goto label_0x0b40fc;
    r6 = DYMsg(objc_getClass("UIVisualEffectView"), @selector(class));
    r7 = DYCallSDK(objc_opt_isKindOfClass, clearContainerBackgroundsInView, r6, clearContainerBackgroundsInView, maxDepth);
    if ((r7 & 1)) goto label_0x0b40fc;
    r8 = DYMsg(objc_getClass("UILabel"), @selector(class));
    r9 = DYCallSDK(objc_opt_isKindOfClass, clearContainerBackgroundsInView, r8, clearContainerBackgroundsInView, maxDepth);
    if ((r9 & 1)) goto label_0x0b40fc;
    r10 = DYMsg(clearContainerBackgroundsInView, @selector(class));
    r11 = DYCallSDK(NSStringFromClass, r10, r8, clearContainerBackgroundsInView, maxDepth);
    r12 = DYMsg(r11, @selector(containsString:), @"AWEBaseListSectionBackgroundView");
    if ((r12 & 1)) goto label_0x0b40a0;
    r13 = DYMsg(r11, @selector(containsString:), @"_UISystemBackgroundView");
    if (!r13) goto label_0x0b4110;
    r14 = DYCallSDK(objc_setAssociatedObject, clearContainerBackgroundsInView, g_data_0x88b2b0, kCFBooleanTrue, 1);
    r15 = DYMsg(objc_getClass("UIColor"), @selector(clearColor));
    r16 = DYMsg(clearContainerBackgroundsInView, @selector(setBackgroundColor:), r15);
    r17 = DYMsg(objc_getClass("UIColor"), @selector(clearColor));
    r18 = DYMsg(r17, @selector(CGColor));
    r19 = DYMsg(clearContainerBackgroundsInView, @selector(layer));
    r20 = DYMsg(r19, @selector(setBackgroundColor:), r18);
    r21 = DYMsg(clearContainerBackgroundsInView, @selector(setHidden:), 1);
    if (stack_chk_guard != 0x88b000) goto label_0x0b43f0;
    return;

label_0x0b4110: ;
    r22 = DYMsg(r11, @selector(containsString:), @"BDXView");
    if ((r22 & 1)) goto label_0x0b4130;
    r23 = DYMsg(r11, @selector(containsString:), @"LynxView");
    if (!r23) goto label_0x0b41dc;
    r24 = DYCallSDK(objc_setAssociatedObject, clearContainerBackgroundsInView, g_data_0x88b2b0, kCFBooleanTrue, 1);
    r25 = DYMsg(clearContainerBackgroundsInView, @selector(setOpaque:), 0);
    r26 = DYMsg(clearContainerBackgroundsInView, @selector(backgroundColor));
    r27 = DYMsg(r17, @selector(isNearWhiteOrLightGrayColor:forView:), r26, clearContainerBackgroundsInView);
    if (!r27) goto label_0x0b4174;
    r28 = DYMsg(objc_getClass("UIColor"), @selector(clearColor));
    r29 = DYMsg(clearContainerBackgroundsInView, @selector(setBackgroundColor:), r28);
    r30 = DYMsg(r17, @selector(lockClearNeutralBgOnView:), clearContainerBackgroundsInView);

label_0x0b417c: ;
    if (!r18) goto label_0x0b40f8;
    r31 = DYMsg(clearContainerBackgroundsInView, @selector(subviews));
    r32 = DYMsg(r31, @selector(countByEnumeratingWithState:objects:count:), &local_0x0, &local_0x40, 16);
    if (!r32) goto label_0x0b41d4;

label_0x0b41a4: ;
    if ((*DYVal(v8)) == (*DYVal(v8))) goto label_0x0b41b4;
    r33 = DYCallSDK(objc_enumerationMutation, r31);
    r34 = DYMsg(r17, @selector(clearContainerBackgroundsInView:maxDepth:), (*DYVal(v8))[0], (r18 - 1));
    if ((0 + 1) < r32) goto label_0x0b41a8;
    r35 = DYMsg(r31, @selector(countByEnumeratingWithState:objects:count:), &local_0x0, &local_0x40, 16);
    if (r35) goto label_0x0b41a4;
    goto label_0x0b40f8;
    r36 = DYMsg(objc_getClass("UITableView"), @selector(class));
    r37 = DYCallSDK(objc_opt_isKindOfClass, clearContainerBackgroundsInView, r36, &local_0x0, &local_0x40);
    if (!(r37 & 1)) goto label_0x0b42dc;
    r38 = DYCallSDK(objc_setAssociatedObject, clearContainerBackgroundsInView, g_data_0x88b2b0, kCFBooleanTrue, 1);
    r39 = DYMsg(objc_getClass("UIColor"), @selector(clearColor));
    r40 = DYMsg(clearContainerBackgroundsInView, @selector(setBackgroundColor:), r39);
    r41 = DYMsg(objc_getClass("UIColor"), @selector(clearColor));
    r42 = DYMsg(r41, @selector(CGColor));
    r43 = DYMsg(clearContainerBackgroundsInView, @selector(layer));
    r44 = DYMsg(r43, @selector(setBackgroundColor:), r42);
    r45 = DYMsg(clearContainerBackgroundsInView, @selector(backgroundView));
    if (!r45) goto label_0x0b42c4;
    r46 = DYMsg(clearContainerBackgroundsInView, @selector(backgroundView));
    r47 = DYCallSDK(objc_setAssociatedObject, r46, g_data_0x88b2b0, kCFBooleanTrue, 1);
    r48 = DYMsg(objc_getClass("UIColor"), @selector(clearColor));
    r49 = DYMsg(clearContainerBackgroundsInView, @selector(backgroundView));
    r50 = DYMsg(r49, @selector(setBackgroundColor:), r48);
    r51 = DYMsg(clearContainerBackgroundsInView, @selector(backgroundView));
    r52 = DYMsg(r51, @selector(setHidden:), 1);

label_0x0b42c4: ;
    r53 = DYMsg(clearContainerBackgroundsInView, @selector(separatorStyle));
    if (!r53) goto label_0x0b43e8;
    r54 = DYMsg(clearContainerBackgroundsInView, @selector(setSeparatorStyle:), 0);
    goto label_0x0b43e8;
    r55 = DYMsg(objc_getClass("UIScrollView"), @selector(class));
    r56 = DYCallSDK(objc_opt_isKindOfClass, clearContainerBackgroundsInView, r55, 0);
    if ((r56 & 1)) goto label_0x0b42fc;
    r57 = DYMsg(objc_getClass("UICollectionView"), @selector(class));
    r58 = DYCallSDK(objc_opt_isKindOfClass, clearContainerBackgroundsInView, r57, 0);
    if (!(r58 & 1)) goto label_0x0b4174;

label_0x0b42fc: ;
    r59 = DYCallSDK(objc_setAssociatedObject, clearContainerBackgroundsInView, g_data_0x88b2b0, kCFBooleanTrue, 1);
    r60 = DYMsg(objc_getClass("UIColor"), @selector(clearColor));
    r61 = DYMsg(clearContainerBackgroundsInView, @selector(setBackgroundColor:), r60);
    r62 = DYMsg(objc_getClass("UIColor"), @selector(clearColor));
    r63 = DYMsg(r62, @selector(CGColor));
    r64 = DYMsg(clearContainerBackgroundsInView, @selector(layer));
    r65 = DYMsg(r64, @selector(setBackgroundColor:), r63);
    r66 = DYMsg(objc_getClass("UICollectionView"), @selector(class));
    r67 = DYCallSDK(objc_opt_isKindOfClass, clearContainerBackgroundsInView, r66, r63, 1);
    if (!(r67 & 1)) goto label_0x0b417c;
    r68 = DYMsg(clearContainerBackgroundsInView, @selector(backgroundView));
    if (!r68) goto label_0x0b43e8;
    r69 = DYMsg(clearContainerBackgroundsInView, @selector(backgroundView));
    r70 = DYCallSDK(objc_setAssociatedObject, r69, g_data_0x88b2b0, kCFBooleanTrue, 1);
    r71 = DYMsg(objc_getClass("UIColor"), @selector(clearColor));
    r72 = DYMsg(clearContainerBackgroundsInView, @selector(backgroundView));
    r73 = DYMsg(r72, @selector(setBackgroundColor:), r71);
    r74 = DYMsg(clearContainerBackgroundsInView, @selector(backgroundView));
    r75 = DYMsg(r74, @selector(setHidden:), 1);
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
    r1 = DYMsg(styleChildListViewController, @selector(isViewLoaded));
    if (!r1) goto label_0x0b4524;
    r2 = DYMsg(objc_getClass("TKKSConfig"), @selector(shared));
    r3 = DYMsg(r2, @selector(profileGlassEnabled));
    if (!r3) goto label_0x0b4524;
    r4 = DYMsg(styleChildListViewController, @selector(view));
    r5 = DYCallSDK(objc_setAssociatedObject, r4, g_data_0x88b2b0, kCFBooleanTrue, 1);
    r6 = DYMsg(objc_getClass("UIColor"), @selector(clearColor));
    r7 = DYMsg(styleChildListViewController, @selector(view));
    r8 = DYMsg(r7, @selector(setBackgroundColor:), r6);
    r9 = DYMsg(objc_getClass("UIColor"), @selector(clearColor));
    r10 = DYMsg(r9, @selector(CGColor));
    r11 = DYMsg(styleChildListViewController, @selector(view));
    r12 = DYMsg(r11, @selector(layer));
    r13 = DYMsg(r12, @selector(setBackgroundColor:), r10);
    r14 = DYMsg(styleChildListViewController, @selector(view));
    r15 = DYMsg(self, @selector(clearContainerBackgroundsInView:maxDepth:), r14, 16);
    r16 = DYMsg(objc_getClass("TKKSConfig"), @selector(shared));
    r17 = DYMsg(r16, @selector(profilePurifyEnabled));
    r18 = DYMsg(styleChildListViewController, @selector(view));
    r19 = DYMsg(self, @selector(inspectAndPolishCollectionViewsIn:purify:depth:), r18, r17, 16);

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
    r1 = DYMsg(objc_getClass("UILabel"), @selector(class));
    r2 = DYCallSDK(objc_opt_isKindOfClass, viewContainsPurifiableMarketingText, r1, viewContainsPurifiableMarketingText, depth);
    if (!(r2 & 1)) goto label_0x0b45a8;
    r3 = DYMsg(viewContainsPurifiableMarketingText, @selector(text));
    r4 = DYMsg(r3, @selector(length));
    if (!r4) goto label_0x0b45f8;
    r5 = DYMsg(r3, @selector(containsString:), @"去发布");
    if ((r5 & 1)) goto label_0x0b45ec;
    r6 = DYMsg(r3, @selector(containsString:), @"分享计划");
    if ((r6 & 1)) goto label_0x0b45ec;
    goto label_0x0b45e4;
    r7 = DYMsg(objc_getClass("UIButton"), @selector(class));
    r8 = DYCallSDK(objc_opt_isKindOfClass, viewContainsPurifiableMarketingText, r7, @"创作灵感", depth);
    if (!(r8 & 1)) goto label_0x0b45fc;
    r9 = DYMsg(viewContainsPurifiableMarketingText, @selector(currentTitle));
    r10 = DYMsg(r9, @selector(length));
    if (!r10) goto label_0x0b45f8;
    r11 = DYMsg(r9, @selector(containsString:), @"去发布");
    if ((r11 & 1)) goto label_0x0b45ec;
    r12 = DYMsg(r9, @selector(containsString:), @"发作品");
    if (!r12) goto label_0x0b45f8;
    goto label_0x0b465c;

label_0x0b45fc: ;
    if (!depth) goto label_0x0b4658;
    r13 = DYMsg(viewContainsPurifiableMarketingText, @selector(subviews));
    r14 = DYMsg(r13, @selector(countByEnumeratingWithState:objects:count:), &local_0x0, &local_0x48, 16);
    if (!r14) goto label_0x0b4654;

label_0x0b4620: ;
    if ((*DYVal(v8)) == (*DYVal(v8))) goto label_0x0b4630;
    r15 = DYCallSDK(objc_enumerationMutation, r13);
    r16 = DYMsg(self, @selector(viewContainsPurifiableMarketingText:depth:), (*DYVal(v8))[0], (depth - 1));
    if ((r16 & 1)) goto label_0x0b45ec;
    if ((0 + 1) < r14) goto label_0x0b4624;
    r17 = DYMsg(r13, @selector(countByEnumeratingWithState:objects:count:), &local_0x0, &local_0x48, 16);
    if (r17) goto label_0x0b4620;

label_0x0b4658: ;
    if (stack_chk_guard != v8) goto label_0x0b4674;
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
    r1 = DYMsg(dynamicallyHookPrivateCellClassIfNeeded, @selector(class));
    if (!r1) goto label_0x0b4768;
    r2 = DYMsg(objc_getClass("UICollectionViewCell"), @selector(class));
    if (r1 == r2) goto label_0x0b4768;
    r3 = DYCallSDK(NSStringFromClass, r1, v30, dynamicallyHookPrivateCellClassIfNeeded);
    r4 = DYMsg(r3, @selector(length));
    if (!r4) goto label_0x0b4764;
    r5 = DYMsg(self, @selector(hookedPrivateCellClasses));
    r6 = DYMsg(r5, @selector(containsObject:), r3);
    if ((r6 & 1)) goto label_0x0b4764;
    r7 = DYMsg(self, @selector(hookedPrivateCellClasses));
    r8 = DYMsg(r7, @selector(addObject:), r3);
    r9 = DYMsg(objc_getClass("TKKSRuntime"), @selector(hookInstanceMethod:selector:withBlock:), r1, @selector(layoutSubviews), &local_0x8);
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
    r1 = DYMsg(objc_getClass("UILabel"), @selector(class));
    r2 = DYCallSDK(objc_opt_isKindOfClass, clearPrivateCellInnerBackgrounds, r1, clearPrivateCellInnerBackgrounds, depth);
    if ((r2 & 1)) goto label_0x0b48e8;
    r3 = DYMsg(self, @selector(isInsideTKKSManagedView:), clearPrivateCellInnerBackgrounds);
    if ((r3 & 1)) goto label_0x0b48e8;
    r4 = DYMsg(clearPrivateCellInnerBackgrounds, @selector(class));
    r5 = DYCallSDK(NSStringFromClass, r4, r1, clearPrivateCellInnerBackgrounds, depth);
    r6 = DYMsg(r5, @selector(isEqualToString:), @"AWEProfileBaseHeaderSegmentCell");
    if ((r6 & 1)) goto label_0x0b48e4;
    r7 = DYMsg(r5, @selector(containsString:), @"PrivateEntranceStackView");
    if (!r7) goto label_0x0b4800;
    r8 = DYCallSDK(objc_setAssociatedObject, clearPrivateCellInnerBackgrounds, g_data_0x88b2b0, kCFBooleanTrue, 1);
    goto label_0x0b4894;
    r9 = DYMsg(clearPrivateCellInnerBackgrounds, @selector(bounds));
    if (d2 > 0.0) goto label_0x0b4850;
    if (d3 > 0.0) goto label_0x0b4850;
    r10 = DYMsg(r5, @selector(containsString:), @"RedPoint");
    if ((r10 & 1)) goto label_0x0b48e4;
    r11 = DYMsg(r5, @selector(containsString:), @"Badge");
    if ((r11 & 1)) goto label_0x0b48e4;
    r12 = DYMsg(r5, @selector(containsString:), @"Dot");
    if ((r12 & 1)) goto label_0x0b48e4;
    r13 = DYMsg(objc_getClass("UIVisualEffectView"), @selector(class));
    r14 = DYCallSDK(objc_opt_isKindOfClass, clearPrivateCellInnerBackgrounds, r13, @"Dot", 1);
    if ((r14 & 1)) goto label_0x0b4888;
    r15 = DYMsg(r5, @selector(containsString:), @"TriangleBorderView");
    if ((r15 & 1)) goto label_0x0b4888;
    r16 = DYMsg(r5, @selector(containsString:), @"_UISystemBackgroundView");
    if ((r16 & 1)) goto label_0x0b4888;
    r17 = DYMsg(r5, @selector(containsString:), @"AWEBaseListSectionBackgroundView");
    if (!r17) goto label_0x0b4900;

label_0x0b4888: ;
    r18 = DYCallSDK(objc_setAssociatedObject, clearPrivateCellInnerBackgrounds, g_data_0x88b2b0, kCFBooleanTrue, 1);
    r19 = DYMsg(clearPrivateCellInnerBackgrounds, @selector(setHidden:), 1);

label_0x0b4894: ;
    r20 = DYMsg(objc_getClass("UIColor"), @selector(clearColor));
    r21 = DYMsg(clearPrivateCellInnerBackgrounds, @selector(setBackgroundColor:), r20);
    r22 = DYMsg(objc_getClass("UIColor"), @selector(clearColor));
    r23 = DYMsg(r22, @selector(CGColor));
    r24 = DYMsg(clearPrivateCellInnerBackgrounds, @selector(layer));
    r25 = DYMsg(r24, @selector(setBackgroundColor:), r23);

label_0x0b48e0: ;
    if (stack_chk_guard != v8) goto label_0x0b4e50;
    return;
    r26 = DYMsg(objc_getClass("UIImageView"), @selector(class));
    r27 = DYCallSDK(objc_opt_isKindOfClass, clearPrivateCellInnerBackgrounds, r26);
    if (!(r27 & 1)) goto label_0x0b4998;
    r28 = DYMsg(clearPrivateCellInnerBackgrounds, @selector(backgroundColor));
    r29 = DYMsg(r22, @selector(isNearWhiteOrLightGrayColor:forView:), r28, clearPrivateCellInnerBackgrounds);
    if (!r29) goto label_0x0b4980;
    r30 = DYCallSDK(objc_setAssociatedObject, clearPrivateCellInnerBackgrounds, g_data_0x88b2b0, kCFBooleanTrue, 1);
    r31 = DYMsg(objc_getClass("UIColor"), @selector(clearColor));
    r32 = DYMsg(clearPrivateCellInnerBackgrounds, @selector(setBackgroundColor:), r31);
    r33 = DYMsg(objc_getClass("UIColor"), @selector(clearColor));
    r34 = DYMsg(r33, @selector(CGColor));
    r35 = DYMsg(clearPrivateCellInnerBackgrounds, @selector(layer));
    r36 = DYMsg(r35, @selector(setBackgroundColor:), r34);
    r37 = DYMsg(clearPrivateCellInnerBackgrounds, @selector(bounds));
    r38 = DYCallSDK(CGRectGetWidth, r37, g_data_0x88b2b0, r34, 1);
    if (d0 <= 120) goto label_0x0b48e4;
    r39 = DYMsg(clearPrivateCellInnerBackgrounds, @selector(setHidden:), 1);
    goto label_0x0b48e4;
    r40 = DYMsg(objc_getClass("UICollectionViewCell"), @selector(class));
    r41 = DYCallSDK(objc_opt_isKindOfClass, clearPrivateCellInnerBackgrounds, r40, 1, 1);
    if (!(r41 & 1)) goto label_0x0b49ac;
    r42 = DYMsg(r33, @selector(clearSystemBackgroundAndDecorationsOnRow:), clearPrivateCellInnerBackgrounds);

label_0x0b49ac: ;
    r43 = DYMsg(r5, @selector(containsString:), @"TouchableView");
    if (!r43) goto label_0x0b49e4;
    r44 = DYCallSDK(objc_setAssociatedObject, clearPrivateCellInnerBackgrounds, g_data_0x88b2b8, kCFBooleanTrue, 1);
    r45 = DYCallSDK(NSSelectorFromString, @"setDisableBgColorChange:", g_data_0x88b2b8, kCFBooleanTrue, 1);
    r46 = DYCallSDK(objc_opt_respondsToSelector, clearPrivateCellInnerBackgrounds, r45, kCFBooleanTrue, 1);
    if (!(r46 & 1)) goto label_0x0b49e4;
    r47 = DYMsg(clearPrivateCellInnerBackgrounds, r45, 1);

label_0x0b49e4: ;
    r48 = DYCallSDK(objc_setAssociatedObject, clearPrivateCellInnerBackgrounds, g_data_0x88b2b0, kCFBooleanTrue, 1);
    r49 = DYMsg(clearPrivateCellInnerBackgrounds, @selector(backgroundColor));
    if (!r49) goto label_0x0b4a50;
    r50 = DYMsg(clearPrivateCellInnerBackgrounds, @selector(backgroundColor));
    r51 = DYMsg(objc_getClass("UIColor"), @selector(clearColor));
    if (r50 == r51) goto label_0x0b4a50;
    r52 = DYMsg(objc_getClass("UIColor"), @selector(clearColor));
    r53 = DYMsg(clearPrivateCellInnerBackgrounds, @selector(setBackgroundColor:), r52);

label_0x0b4a50: ;
    r54 = DYMsg(objc_getClass("UIColor"), @selector(clearColor));
    r55 = DYMsg(r54, @selector(CGColor));
    r56 = DYMsg(clearPrivateCellInnerBackgrounds, @selector(layer));
    r57 = DYMsg(r56, @selector(setBackgroundColor:), r55);
    r58 = DYMsg(clearPrivateCellInnerBackgrounds, @selector(isOpaque));
    if (!r58) goto label_0x0b4a90;
    r59 = DYMsg(clearPrivateCellInnerBackgrounds, @selector(setOpaque:), 0);

label_0x0b4a90: ;
    r60 = DYMsg(clearPrivateCellInnerBackgrounds, @selector(layer));
    r61 = DYMsg(r60, @selector(borderWidth));
    if (d8 <= 0.0) goto label_0x0b4ae4;
    r62 = DYMsg(clearPrivateCellInnerBackgrounds, @selector(layer));
    r63 = DYMsg(r62, @selector(setBorderWidth:), 0.0);
    r64 = DYMsg(clearPrivateCellInnerBackgrounds, @selector(layer));
    r65 = DYMsg(r64, @selector(setBorderColor:), 0);

label_0x0b4ae4: ;
    r66 = DYMsg(clearPrivateCellInnerBackgrounds, @selector(layer));
    r67 = DYMsg(r66, @selector(shadowOpacity));
    if (d8 <= 0.0) goto label_0x0b4b24;
    r68 = DYMsg(clearPrivateCellInnerBackgrounds, @selector(layer));
    r69 = DYMsg(r68, @selector(setShadowOpacity:), v2);

label_0x0b4b24: ;
    r70 = hook_or_fn_0x038560(15, 0, 0);
    if (!r70) goto label_0x0b4c48;
    r71 = DYMsg(objc_getClass("UIButton"), @selector(class));
    r72 = DYCallSDK(objc_opt_isKindOfClass, clearPrivateCellInnerBackgrounds, r71, 0, 0);
    if (!(r72 & 1)) goto label_0x0b4c48;
    r73 = DYMsg(clearPrivateCellInnerBackgrounds, @selector(configuration));
    if (!r73) goto label_0x0b4c44;
    r74 = DYMsg(clearPrivateCellInnerBackgrounds, @selector(configuration));
    r75 = DYMsg(r74, @selector(background));
    r76 = DYMsg(r75, @selector(backgroundColor));
    if (!r76) goto label_0x0b4c38;
    r77 = DYMsg(clearPrivateCellInnerBackgrounds, @selector(configuration));
    r78 = DYMsg(r77, @selector(background));
    r79 = DYMsg(r78, @selector(backgroundColor));
    r80 = DYMsg(r33, @selector(isNearWhiteOrLightGrayColor:forView:), r79, clearPrivateCellInnerBackgrounds);
    if (!r80) goto label_0x0b4c44;
    r81 = DYMsg(clearPrivateCellInnerBackgrounds, @selector(configuration));
    r82 = DYMsg(r81, @selector(copy));
    r83 = DYMsg(objc_getClass("UIColor"), @selector(clearColor));
    r84 = DYMsg(r82, @selector(background));
    r85 = DYMsg(r84, @selector(setBackgroundColor:), r83);
    r86 = DYMsg(clearPrivateCellInnerBackgrounds, @selector(setConfiguration:), r82);
    goto label_0x0b4c40;
    r87 = DYMsg(clearPrivateCellInnerBackgrounds, @selector(layer));
    r88 = DYMsg(r87, @selector(sublayers));
    r89 = DYMsg(r88, @selector(countByEnumeratingWithState:objects:count:), &local_0x60, (v29 - 0xf0), 16);
    if (!r89) goto label_0x0b4de0;

label_0x0b4c80: ;
    if ((*DYVal(v8)) == (*DYVal(r80))) goto label_0x0b4c90;
    r90 = DYCallSDK(objc_enumerationMutation, r88);

label_0x0b4c90: ;
    r91 = DYMsg(v8[0], @selector(delegate));
    if (r91) goto label_0x0b4dc8;
    r92 = DYMsg(objc_getClass("CAShapeLayer"), @selector(class));
    r93 = DYCallSDK(objc_opt_isKindOfClass, v8[0], r92);
    if (!(r93 & 1)) goto label_0x0b4d38;
    r94 = DYMsg(objc_getClass("UIControl"), @selector(class));
    r95 = DYCallSDK(objc_opt_isKindOfClass, clearPrivateCellInnerBackgrounds, r94);
    if (!(r95 & 1)) goto label_0x0b4d04;
    r96 = DYMsg(v8[0], @selector(fillColor));
    if (!r96) goto label_0x0b4d2c;
    r97 = DYMsg(v8[0], @selector(fillColor));
    r98 = DYMsg(objc_getClass("UIColor"), @selector(colorWithCGColor:), r97);
    r99 = DYMsg(r33, @selector(isNearWhiteOrLightGrayColor:forView:), r98, clearPrivateCellInnerBackgrounds);
    if (!r99) goto label_0x0b4d2c;
    r100 = DYMsg(objc_getClass("UIColor"), @selector(clearColor));
    r101 = DYMsg(r100, @selector(CGColor));
    r102 = DYMsg(v8[0], @selector(setFillColor:), r101);
    r103 = DYMsg(v8[0], @selector(setHidden:), 1);

label_0x0b4d2c: ;

label_0x0b4d30: ;
    goto label_0x0b4dc8;
    r104 = DYMsg(objc_getClass("CAGradientLayer"), @selector(class));
    r105 = DYCallSDK(objc_opt_isKindOfClass, v8[0], r104);
    if (!(r105 & 1)) goto label_0x0b4d64;
    r106 = DYMsg(objc_getClass("UIControl"), @selector(class));
    r107 = DYCallSDK(objc_opt_isKindOfClass, clearPrivateCellInnerBackgrounds, r106);
    if (!(r107 & 1)) goto label_0x0b4d5c;
    r108 = DYMsg(v8[0], @selector(bounds));
    if (d2 <= 100) goto label_0x0b4dc8;
    r109 = DYMsg(v8[0], @selector(setHidden:), 1);
    goto label_0x0b4dc8;

label_0x0b4d64: ;
    r110 = DYMsg(v8[0], @selector(backgroundColor));
    if (!r110) goto label_0x0b4dc8;
    r111 = DYMsg(v8[0], @selector(backgroundColor));
    r112 = DYMsg(objc_getClass("UIColor"), @selector(colorWithCGColor:), r111);
    r113 = DYMsg(r33, @selector(isNearWhiteOrLightGrayColor:forView:), r112, clearPrivateCellInnerBackgrounds);
    if (!r113) goto label_0x0b4dc8;
    r114 = DYMsg(objc_getClass("UIColor"), @selector(clearColor));
    r115 = DYMsg(r114, @selector(CGColor));
    r116 = DYMsg(v8[0], @selector(setBackgroundColor:), r115);
    goto label_0x0b4d30;
    if ((0 + 1) < r89) goto label_0x0b4c84;
    r117 = DYMsg(r88, @selector(countByEnumeratingWithState:objects:count:), &local_0x60, (v29 - 0xf0), 16);
    if (r117) goto label_0x0b4c80;
    if (!r34) goto label_0x0b48e4;
    r118 = DYMsg(clearPrivateCellInnerBackgrounds, @selector(subviews));
    r119 = DYMsg(r118, @selector(countByEnumeratingWithState:objects:count:), &local_0x20, &local_0xa0, 16);
    if (!r119) goto label_0x0b4e48;

label_0x0b4e14: ;
    if ((*DYVal(v8)) == @selector(iconOnlyMode)) goto label_0x0b4e24;
    r120 = DYCallSDK(objc_enumerationMutation, r118);

label_0x0b4e24: ;
    r121 = DYMsg(r33, @selector(clearPrivateCellInnerBackgrounds:depth:), v8[0], (r34 - 1));
    if ((0 + 1) < r119) goto label_0x0b4e18;
    r122 = DYMsg(r118, @selector(countByEnumeratingWithState:objects:count:), &local_0x20, &local_0xa0, 16);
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
    r1 = DYMsg(objc_getClass("TKKSConfig"), @selector(shared));
    r2 = DYMsg(r1, @selector(profileGlassEnabled));
    if (!r2) goto label_0x0b4ef0;
    r3 = DYMsg(polishPostWorkCell, @selector(class));
    r4 = DYCallSDK(NSStringFromClass, r3, v30, polishPostWorkCell, forcePrivatePill);
    r5 = hook_or_fn_0x0bd59c(r4, v30, polishPostWorkCell, forcePrivatePill);
    if (!r5) goto label_0x0b4ec4;
    r6 = DYMsg(self, @selector(clearSystemBackgroundAndDecorationsOnRow:), polishPostWorkCell);
    goto label_0x0b4eec;

label_0x0b4ec4: ;
    r7 = DYMsg(r4, @selector(containsString:), @"SwitchLoading");
    if ((r7 & 1)) goto label_0x0b4ee4;
    r8 = DYMsg(r4, @selector(containsString:), @"LoadingCollectionViewCell");
    if (!r8) goto label_0x0b4f08;

label_0x0b4ee8: ;
    r9 = hook_or_fn_0x0bd2a4();

label_0x0b4ef0: ;
    return;
    r10 = DYMsg(polishPostWorkCell, @selector(bounds));
    r11 = DYMsg(r4, @selector(containsString:), @"PlaceHolder");
    if ((r11 & 1)) goto label_0x0b4f60;
    r12 = DYMsg(r4, @selector(containsString:), @"Empty");
    if ((r12 & 1)) goto label_0x0b4f60;
    r13 = DYMsg(r4, @selector(containsString:), @"Guide");
    if ((r13 & 1)) goto label_0x0b4f60;
    r14 = DYMsg(r4, @selector(containsString:), @"Recommend");
    if ((r14 & 1)) goto label_0x0b4f60;
    r15 = DYMsg(r4, @selector(containsString:), @"Contribution");
    if (!(r15 & 1)) goto label_0x0b514c;

label_0x0b4f60: ;

label_0x0b4f64: ;
    if (forcePrivatePill) goto label_0x0b4fa0;
    if (d9 <= 200) goto label_0x0b4fa0;
    r16 = DYMsg(polishPostWorkCell, @selector(contentView));
    r17 = DYMsg(self, @selector(viewContainsPurifiableMarketingText:depth:), r16, 4);

label_0x0b4fa0: ;
    if (!(v8 & 1)) goto label_0x0b4fb0;
    goto label_0x0b4ee8;
    r18 = DYMsg(r4, @selector(isEqualToString:), @"AWEProfileBaseHeaderCell");
    if (!(forcePrivatePill & 1)) goto label_0x0b503c;
    r19 = DYMsg(self, @selector(dynamicallyHookPrivateCellClassIfNeeded:), polishPostWorkCell);
    r20 = DYMsg(self, @selector(backgroundView));
    r21 = hook_or_fn_0x0bd5e4(r20, purify, polishPostWorkCell);
    r22 = DYMsg(objc_getClass("UIView"), @selector(performWithoutAnimation:), &local_0x0);

label_0x0b5034: ;
    goto label_0x0b4eec;
    if (d9 <= 200) goto label_0x0b5094;
    if ((r18 & 1)) goto label_0x0b4fc0;

label_0x0b5060: ;
    if (d9 < 180) goto label_0x0b50f0;
    if (d8 > 74) goto label_0x0b50f0;
    r23 = DYMsg(self, @selector(polishDynamicProfileReusableView:), polishPostWorkCell);
    goto label_0x0b4eec;

label_0x0b5094: ;
    r24 = DYMsg(r4, @selector(containsString:), @"Mix");
    if ((r24 & 1)) goto label_0x0b4fc0;
    r25 = DYMsg(r4, @selector(containsString:), @"Private");
    if ((r25 & 1)) goto label_0x0b4fc0;
    r26 = DYMsg(polishPostWorkCell, @selector(contentView));
    r27 = DYMsg(self, @selector(viewContainsKeyword:inView:depth:), @"私密作品", r26, 6);
    if ((r27 & 1)) goto label_0x0b4fc0;
    if (r18) goto label_0x0b4fc0;
    goto label_0x0b5060;

label_0x0b50f0: ;
    r28 = DYMsg(objc_getClass("UIScreen"), @selector(mainScreen));
    r29 = DYMsg(r28, @selector(bounds));
    r30 = DYCallSDK(CGRectGetWidth, r29);
    if (d9 <= 260) goto label_0x0b5160;
    if (d8 <= r26[0x9d8]) goto label_0x0b5160;
    r31 = DYMsg(self, @selector(polishProfileTableCell:isHeader:), polishPostWorkCell, 0);
    goto label_0x0b4eec;

label_0x0b514c: ;
    r32 = DYMsg(r4, @selector(containsString:), @"MixCreateTip");
    goto label_0x0b4f64;

label_0x0b5160: ;
    if (d9 <= 80) goto label_0x0b4eec;
    if (d9 <= d10) goto label_0x0b4eec;
    r33 = DYMsg(objc_getClass("TKKSConfig"), @selector(shared));
    r34 = DYMsg(r33, @selector(profileGridGlassEnabled));
    if (r34) goto label_0x0b5234;
    r35 = DYMsg(objc_getClass("TKKSConfig"), @selector(shared));
    r36 = DYMsg(r35, @selector(profileGridGlowEnabled));
    if ((r36 & 1)) goto label_0x0b4eec;
    r37 = DYMsg(polishPostWorkCell, @selector(contentView));
    r38 = DYMsg(r37, @selector(layer));
    r39 = DYMsg(r38, @selector(setCornerRadius:), 14);
    r40 = DYMsg(polishPostWorkCell, @selector(contentView));
    r41 = DYMsg(r40, @selector(layer));
    r42 = DYMsg(r41, @selector(setCornerCurve:), DYVal(kCACornerCurveContinuous));
    r43 = DYMsg(polishPostWorkCell, @selector(contentView));
    r44 = DYMsg(r43, @selector(setClipsToBounds:), 1);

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
    r1 = DYMsg(refreshNativeSubTabSegmentsInView, @selector(class));
    r2 = DYCallSDK(NSStringFromClass, r1, v30, refreshNativeSubTabSegmentsInView, tone);
    r3 = DYMsg(r2, @selector(isEqualToString:), @"AWEProfileBaseHeaderSegmentCell");
    if (!r3) goto label_0x0b52e0;
    r4 = DYCallSDK(objc_getAssociatedObject, refreshNativeSubTabSegmentsInView, g_data_0x88b2d8, @"AWEProfileBaseHeaderSegmentCell", tone);
    if (!r4) goto label_0x0b52ac;
    r5 = DYMsg(r4, @selector(integerValue));
    if (r5 == tone) goto label_0x0b539c;

label_0x0b52ac: ;
    r6 = DYCallSDK(objc_setAssociatedObject, refreshNativeSubTabSegmentsInView, g_data_0x88b2e0, kCFBooleanTrue, 1);
    r7 = DYCallSDK(objc_getAssociatedObject, refreshNativeSubTabSegmentsInView, g_data_0x88b2e8, kCFBooleanTrue, 1);
    if (!r7) goto label_0x0b5344;
    r8 = DYMsg(r7, @selector(boolValue));
    goto label_0x0b5354;
    r9 = DYMsg(refreshNativeSubTabSegmentsInView, @selector(subviews));
    r10 = DYMsg(r9, @selector(countByEnumeratingWithState:objects:count:), &local_0x0, &local_0x78, 16);
    if (!r10) goto label_0x0b533c;

label_0x0b5304: ;
    if ((*DYVal(v8)) == (*DYVal(v8))) goto label_0x0b5314;
    r11 = DYCallSDK(objc_enumerationMutation, r9);
    r12 = DYMsg(r4, @selector(refreshNativeSubTabSegmentsInView:tone:depth:), (*DYVal(v8))[0], tone, (depth - 1));
    if ((0 + 1) < r10) goto label_0x0b5308;
    r13 = DYMsg(r9, @selector(countByEnumeratingWithState:objects:count:), &local_0x0, &local_0x78, 16);
    if (r13) goto label_0x0b5304;

label_0x0b533c: ;
    goto label_0x0b53a0;
    r14 = DYMsg(objc_getClass("TKKSRuntime"), @selector(safeBoolFrom:selectors:defaultValue:), refreshNativeSubTabSegmentsInView, @[@"isSelected"], 0);

label_0x0b5354: ;
    r15 = DYMsg(objc_getClass("UIView"), @selector(performWithoutAnimation:), &local_0x40);

label_0x0b539c: ;

label_0x0b53a0: ;
    if (stack_chk_guard != v8) goto label_0x0b53b8;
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
    r1 = DYMsg(objc_getClass("TKKSConfig"), @selector(shared));
    r2 = DYMsg(r1, @selector(profileGlassEnabled));
    if (!r2) goto label_0x0b5660;
    r3 = DYMsg(self, @selector(backgroundView));
    if (!r3) goto label_0x0b5660;
    r4 = DYMsg(self, @selector(backgroundView));
    r5 = DYMsg(r4, @selector(isLightBackdrop));
    r6 = DYMsg(self, @selector(backgroundView));
    r7 = DYMsg(r6, @selector(isTopLightBackdrop));
    r8 = DYMsg(self, @selector(backgroundView));
    r9 = DYMsg(r8, @selector(bodyLuminance));
    r10 = DYMsg(self, @selector(backgroundView));
    r11 = hook_or_fn_0x0bd5e4(r10, v30);
    r12 = DYMsg(self, @selector(backgroundView));
    r13 = DYMsg(objc_getClass("TKKSTabBarHook"), @selector(refreshGlassDockForPageBackdrop:light:), r12, r5);
    r14 = DYMsg(self, @selector(navBar));
    r15 = DYMsg(r14, @selector(setOverrideUserInterfaceStyle:), ((r7 != 0) ? 1 : (1 + 1)));
    r16 = DYMsg(self, @selector(editorialHeaderView));
    r17 = DYMsg(r16, @selector(setOverrideUserInterfaceStyle:), ((r5 != 0) ? 1 : (1 + 1)));
    r18 = DYMsg(self, @selector(tabPillBar));
    r19 = DYMsg(r18, @selector(setOverrideUserInterfaceStyle:), ((r5 != 0) ? 1 : (1 + 1)));
    r20 = DYMsg(self, @selector(navBar));
    r21 = DYMsg(r20, @selector(setLightBackdrop:), r7);
    r22 = DYMsg(self, @selector(editorialHeaderView));
    r23 = DYMsg(r22, @selector(setBackdropLuminance:), r7);
    r24 = DYMsg(self, @selector(editorialHeaderView));
    r25 = DYMsg(r24, @selector(setLightBackdrop:), r5);
    r26 = DYMsg(self, @selector(tabPillBar));
    r27 = DYMsg(r26, @selector(setBackdropLuminance:), r5);
    r28 = DYMsg(self, @selector(tabPillBar));
    r29 = DYMsg(r28, @selector(setLightBackdrop:), r5);
    r30 = DYMsg(self, @selector(shortcutsView));
    r31 = DYMsg(r30, @selector(applyShortcutsLightBackdrop:), r5);
    r32 = DYMsg(self, @selector(userHomeVC));
    if (!r32) goto label_0x0b5654;
    r33 = DYMsg(r32, @selector(isViewLoaded));
    if (!r33) goto label_0x0b5654;
    r34 = DYMsg(r32, @selector(setNeedsStatusBarAppearanceUpdate));
    r35 = DYMsg(r32, @selector(view));
    r36 = DYMsg(self, @selector(clearContainerBackgroundsInView:maxDepth:), r35, 10);
    r37 = DYMsg(r32, @selector(view));
    r38 = DYMsg(objc_getClass("TKKSConfig"), @selector(shared));
    r39 = DYMsg(r38, @selector(profilePurifyEnabled));
    r40 = DYMsg(self, @selector(inspectAndPolishCollectionViewsIn:purify:depth:), r37, r39, 12);
    r41 = DYMsg(r32, @selector(view));
    r42 = DYMsg(self, @selector(refreshNativeSubTabSegmentsInView:tone:depth:), r41, r11, 10);

label_0x0b5654: ;
    return;

label_0x0b5660: ;
    return;
}

// [0x0b5668..0x0b5794]
- (id)userForProfileShortcuts {
    DYVal r1, r2, r3, r4, r5, r6, r7;
    r1 = DYMsg(objc_getClass("TKKSRuntime"), @selector(safeObjectFrom:selectors:), NSClassFromString(@"AWEUserService"), @[@"sharedService"]);
    r2 = DYMsg(objc_getClass("TKKSRuntime"), @selector(safeObjectFrom:selectors:), r1, @[@"currentLoginUser"]);
    if (!r2) goto label_0x0b56e0;
    goto label_0x0b5780;

label_0x0b56e0: ;
    r3 = DYMsg(self, @selector(userHomeVC));
    r4 = DYMsg(objc_getClass("TKKSRuntime"), @selector(safeObjectFrom:selectors:), r3, @[@"userModel", @"user"]);
    r5 = DYMsg(self, @selector(headerContainerVC));
    r6 = DYMsg(objc_getClass("TKKSRuntime"), @selector(safeObjectFrom:selectors:), r5, @[@"context"]);
    if (!r4) goto label_0x0b5758;
    goto label_0x0b5778;

label_0x0b5758: ;
    r7 = DYMsg(objc_getClass("TKKSRuntime"), @selector(safeObjectFrom:selectors:), r6, @[@"userModel"]);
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
    r1 = DYMsg(objc_getClass("NSMutableArray"), @selector(array));
    r2 = DYMsg(objc_getClass("NSMutableArray"), @selector(array));
    r3 = DYMsg(self, @selector(userForProfileShortcuts));
    r4 = DYCallSDK(NSSelectorFromString, @"showExtensionAreaCardList:", v30);
    if (!r3) goto label_0x0b5978;
    r5 = DYCallSDK(objc_opt_respondsToSelector, DYCallSDK(NSClassFromString, @"AWEProfileExtensionAreaHelper"), r4);
    if (!(r5 & 1)) goto label_0x0b5978;
    r6 = DYMsg(DYCallSDK(NSClassFromString, @"AWEProfileExtensionAreaHelper"), r4, r3);
    r7 = DYMsg(objc_getClass("TKKSRuntime"), @selector(safeObjectFrom:selectors:), r3, @[@"profileExpandCardInfoModel"]);
    r8 = DYMsg(objc_getClass("TKKSRuntime"), @selector(safeObjectFrom:selectors:), r7, @[@"showMoreCard"]);
    r9 = DYMsg(objc_getClass("TKKSRuntime"), @selector(safeIntegerFrom:selectors:defaultValue:), r8, @[@"cardType"], 9223372036854775807);
    r10 = DYMsg(objc_getClass("NSArray"), @selector(class));
    r11 = DYCallSDK(objc_opt_isKindOfClass, r6, r10, r8, @[@"cardType"]);
    if (!(r11 & 1)) goto label_0x0b596c;
    r12 = DYMsg(r6, @selector(countByEnumeratingWithState:objects:count:), &local_0x40, &local_0x80, 16);
    if (!r12) goto label_0x0b595c;

label_0x0b58b8: ;
    if ((*DYVal(v8)) == @selector(iconOnlyMode)) goto label_0x0b58cc;
    r13 = DYCallSDK(objc_enumerationMutation, r6);
    r14 = DYMsg(objc_getClass("TKKSRuntime"), @selector(safeStringFrom:selectors:), (*DYVal(v8))[0], @[@"title"]);
    r15 = DYMsg(objc_getClass("TKKSRuntime"), @selector(safeIntegerFrom:selectors:defaultValue:), (*DYVal(v8))[0], @[@"cardType"], 9223372036854775807);
    r16 = DYMsg(r14, @selector(length));
    if (!r16) goto label_0x0b593c;
    if (((r9 == 9223372036854775807) & 1)) goto label_0x0b593c;
    r17 = DYMsg(r14, @selector(isEqualToString:), @"全部功能");
    if ((r17 & 1)) goto label_0x0b593c;
    r18 = DYMsg(r1, @selector(addObject:), (*DYVal(v8))[0]);
    r19 = DYMsg(r2, @selector(addObject:), r14);
    if ((0 + 1) < r12) goto label_0x0b58c0;
    r20 = DYMsg(r6, @selector(countByEnumeratingWithState:objects:count:), &local_0x40, &local_0x80, 16);
    if (r20) goto label_0x0b58b8;

label_0x0b5978: ;
    r21 = DYMsg(r20, @selector(setShownShortcutModels:), r1);
    r22 = DYMsg(r6, @selector(count));
    r23 = DYMsg(objc_getClass("TKKSRuntime"), @selector(log:), @"[ProfileTools] Synced %lu profile shortcuts");
    if (stack_chk_guard != v8) goto label_0x0b59c0;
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
    r1 = DYMsg(objc_getClass("TKKSRuntime"), @selector(safeIntegerFrom:selectors:defaultValue:), openNativePinnedProfileCard, @[@"cardType"], 9223372036854775807);
    r2 = DYMsg(self, @selector(nativeShortcutsContainer));
    if (!context) goto label_0x0b5b40;
    r3 = DYMsg(objc_getClass("TKKSRuntime"), @selector(safeObjectFrom:selectors:), r2, @[@"profileContext"]);
    if (r3 != context) goto label_0x0b5b40;
    r4 = DYMsg(objc_getClass("TKKSRuntime"), @selector(safeObjectFrom:selectors:), r2, @[@"context"]);
    r5 = DYMsg(objc_getClass("TKKSRuntime"), @selector(safeObjectFrom:selectors:), r4, @[@"dataSource"]);
    r6 = DYMsg(objc_getClass("TKKSRuntime"), @selector(safeObjectFrom:selectors:), r2, @[@"viewHolder"]);
    r7 = DYCallSDK(NSSelectorFromString, @"indexPathWithCardType:", v30, r2, @[@"viewHolder"]);
    r8 = DYCallSDK(NSSelectorFromString, @"cardDidClickAtIndexPath:", v30, r2, @[@"viewHolder"]);
    if (r1 == 9223372036854775807) goto label_0x0b5b30;
    r9 = DYCallSDK(objc_opt_respondsToSelector, r5, r7, r2, @[@"viewHolder"]);
    if (!(r9 & 1)) goto label_0x0b5b30;
    r10 = DYCallSDK(objc_opt_respondsToSelector, r6, r8, r2, @[@"viewHolder"]);
    if (!(r10 & 1)) goto label_0x0b5b30;
    r11 = DYMsg(r5, r7, r1);
    r12 = DYMsg(objc_getClass("NSIndexPath"), @selector(class));
    r13 = DYCallSDK(objc_opt_isKindOfClass, r11, r12, r1, @[@"viewHolder"]);
    if (!(r13 & 1)) goto label_0x0b5b2c;
    r14 = DYMsg(r6, r8, r11);
    goto label_0x0b5cc4;

label_0x0b5b40: ;
    r15 = DYMsg(self, @selector(nativeShortcutsPageHost));
    r16 = DYMsg(objc_getClass("TKKSRuntime"), @selector(safeObjectFrom:selectors:), r15, @[@"profileContext"]);
    if (r16 == context) goto label_0x0b5b84;

label_0x0b5b84: ;
    r17 = DYMsg(objc_getClass("TKKSRuntime"), @selector(safeObjectFrom:selectors:), NSClassFromString(@"AWEProfileKMPCardEntryBridge"), @[@"sharedBridge"]);
    r18 = DYCallSDK(NSSelectorFromString, @"createSessionForCardModel:userModel:index:listSize:eventExtra:currentPage:pageHost:", DYCallSDK(NSClassFromString, @"AWEProfileKMPCardEntryBridge"), @[@"sharedBridge"]);
    if (!user) goto label_0x0b5c64;
    r19 = DYCallSDK(objc_opt_respondsToSelector, r17, r18, DYCallSDK(NSClassFromString, @"AWEProfileKMPCardEntryBridge"), @[@"sharedBridge"]);
    if (!(r19 & 1)) goto label_0x0b5c64;
    r20 = DYMsg(self, @selector(shownShortcutModels));
    r21 = DYMsg(r20, @selector(count));
    r22 = DYMsg(r17, r18, openNativePinnedProfileCard);
    r23 = DYCallSDK(NSSelectorFromString, @"prepareClickForCardModel:pageHost:", r18, openNativePinnedProfileCard, user);
    if (!0) goto label_0x0b5c40;
    if (!r22) goto label_0x0b5c40;
    r24 = DYCallSDK(objc_opt_respondsToSelector, r17, r23, openNativePinnedProfileCard, user);
    if (!(r24 & 1)) goto label_0x0b5c40;
    r25 = DYMsg(r17, r23, openNativePinnedProfileCard);

label_0x0b5c40: ;
    r26 = DYMsg(objc_getClass("TKKSRuntime"), @selector(safeBoolFrom:selectors:defaultValue:), r22, @[@"handleClick"], 0);
    if (!(r26 & 1)) goto label_0x0b5c64;
    goto label_0x0b5ccc;

label_0x0b5c64: ;
    r27 = DYMsg(objc_getClass("TKKSRuntime"), @selector(safeStringFrom:selectors:), openNativePinnedProfileCard, @[@"schema"]);
    r28 = DYCallSDK(NSSelectorFromString, @"transferToURLString:", openNativePinnedProfileCard, @[@"schema"]);
    r29 = DYMsg(r27, @selector(length));
    if (!r29) goto label_0x0b5cc0;
    r30 = DYCallSDK(objc_opt_respondsToSelector, DYCallSDK(NSClassFromString, @"AWERouter"), r28, openNativePinnedProfileCard, @[@"schema"]);
    if (!(r30 & 1)) goto label_0x0b5cc0;
    r31 = DYMsg(DYCallSDK(NSClassFromString, @"AWERouter"), r28, r27);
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
    r1 = DYMsg(self, @selector(userHomeVC));
    r2 = DYMsg(self, @selector(profileShortcutsVisible));
    if (!r2) goto label_0x0b5f24;
    r3 = DYMsg(r1, @selector(viewIfLoaded));
    r4 = DYMsg(r3, @selector(window));
    if (!r4) goto label_0x0b5f20;
    r5 = DYMsg(objc_getClass("TKKSConfig"), @selector(shared));
    r6 = DYMsg(r5, @selector(profileGlassEnabled));
    if (!r6) goto label_0x0b5f24;
    r7 = DYMsg(objc_getClass("TKKSRuntime"), @selector(safeObjectFrom:selectors:), r1, @[@"profileContext"]);
    if (openProfileShortcutAtIndex != 9223372036854775807) goto label_0x0b5e1c;
    r8 = DYMsg(self, @selector(allFunctionsCard));
    r9 = DYMsg(objc_getClass("TKKSRuntime"), @selector(safeObjectFrom:selectors:), r8, @[@"cardView"]);
    r10 = DYMsg(objc_getClass("UIView"), @selector(class));
    r11 = DYCallSDK(objc_opt_isKindOfClass, r9, r10, r8, @[@"cardView"]);
    if (!(r11 & 1)) goto label_0x0b5eac;
    r12 = DYMsg(r1, @selector(view));
    r13 = DYMsg(r9, @selector(isDescendantOfView:), r12);
    if (!(r13 & 1)) goto label_0x0b5ea8;
    r14 = DYMsg(objc_getClass("TKKSRuntime"), @selector(safePerformVoid:selectorName:), r8, @"cardDidClicked");
    if (!(r14 & 1)) goto label_0x0b5eac;
    goto label_0x0b5f10;

label_0x0b5e1c: ;
    r15 = DYMsg(r9, @selector(shownShortcutModels));
    r16 = DYMsg(r15, @selector(count));
    if (r8 >= r16) goto label_0x0b5f20;
    r17 = DYMsg(r9, @selector(shownShortcutModels));
    r18 = DYMsg(r17, @selector(objectAtIndexedSubscript:), r8);
    r19 = DYMsg(r9, @selector(userForProfileShortcuts));
    r20 = DYMsg(r9, @selector(openNativePinnedProfileCard:user:index:context:), r18, r19, r8, r7);
    r21 = DYMsg(objc_getClass("TKKSRuntime"), @selector(log:), @"[ProfileTools] Pinned shortcut opened=%d");
    goto label_0x0b5f20;
    r22 = DYCallSDK(NSSelectorFromString, @"transferToAllCardPageWithEditing:entranceType:entranceSubType:extraQueryParams:profileContext:", @"[ProfileTools] Pinned shortcut opened=%d", r19);
    if (!DYCallSDK(NSClassFromString, @"AWEProfileExtensionAreaHelper")) goto label_0x0b5f18;
    r23 = DYCallSDK(class_getClassMethod, DYCallSDK(NSClassFromString, @"AWEProfileExtensionAreaHelper"), r22, @"[ProfileTools] Pinned shortcut opened=%d", r19);
    if (!r7) goto label_0x0b5f18;
    if (!r23) goto label_0x0b5f18;
    r24 = DYCallSDK(method_getNumberOfArguments, r23, r22, @"[ProfileTools] Pinned shortcut opened=%d", r19);
    if (r24 != 7) goto label_0x0b5f18;
    r25 = DYMsg(DYCallSDK(NSClassFromString, @"AWEProfileExtensionAreaHelper"), r22, 0);

label_0x0b5f10: ;
    r26 = DYMsg(objc_getClass("TKKSRuntime"), @selector(log:), v2);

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
    r1 = DYMsg(self, @selector(isInsideTKKSManagedView:), clearCardContentBackgroundsInView);
    if ((r1 & 1)) goto label_0x0b600c;
    r2 = DYMsg(self, @selector(isProtectedProfileMediaView:), clearCardContentBackgroundsInView);
    if ((r2 & 1)) goto label_0x0b600c;
    r3 = DYMsg(self, @selector(isVibrantActionButton:), clearCardContentBackgroundsInView);
    if ((r3 & 1)) goto label_0x0b600c;
    r4 = DYMsg(objc_getClass("UILabel"), @selector(class));
    r5 = DYCallSDK(objc_opt_isKindOfClass, clearCardContentBackgroundsInView, r4, clearCardContentBackgroundsInView, depth);
    if ((r5 & 1)) goto label_0x0b600c;
    r6 = DYMsg(clearCardContentBackgroundsInView, @selector(class));
    r7 = DYCallSDK(NSStringFromClass, r6, r4, clearCardContentBackgroundsInView, depth);
    r8 = DYMsg(r7, @selector(containsString:), @"AWEBaseListSectionBackgroundView");
    if ((r8 & 1)) goto label_0x0b5fb0;
    r9 = DYMsg(r7, @selector(containsString:), @"_UISystemBackgroundView");
    if (!r9) goto label_0x0b6020;
    r10 = DYCallSDK(objc_setAssociatedObject, clearCardContentBackgroundsInView, g_data_0x88b2b0, kCFBooleanTrue, 1);
    r11 = DYMsg(objc_getClass("UIColor"), @selector(clearColor));
    r12 = DYMsg(clearCardContentBackgroundsInView, @selector(setBackgroundColor:), r11);
    r13 = DYMsg(objc_getClass("UIColor"), @selector(clearColor));
    r14 = DYMsg(r13, @selector(CGColor));
    r15 = DYMsg(clearCardContentBackgroundsInView, @selector(layer));
    r16 = DYMsg(r15, @selector(setBackgroundColor:), r14);
    r17 = DYMsg(clearCardContentBackgroundsInView, @selector(setHidden:), 1);
    if (stack_chk_guard != 0x88b000) goto label_0x0b61d8;
    return;
    r18 = DYMsg(objc_getClass("UIVisualEffectView"), @selector(class));
    r19 = DYCallSDK(objc_opt_isKindOfClass, clearCardContentBackgroundsInView, r18, 1, 1);
    if (!(r19 & 1)) goto label_0x0b604c;
    r20 = DYCallSDK(objc_setAssociatedObject, clearCardContentBackgroundsInView, g_data_0x88b2b0, kCFBooleanTrue, 1);
    r21 = DYMsg(objc_getClass("UIColor"), @selector(clearColor));
    r22 = DYMsg(clearCardContentBackgroundsInView, @selector(setBackgroundColor:), r21);
    goto label_0x0b6000;
    r23 = DYMsg(objc_getClass("UIImageView"), @selector(class));
    r24 = DYCallSDK(objc_opt_isKindOfClass, clearCardContentBackgroundsInView, r23, r21, 1);
    if (!(r24 & 1)) goto label_0x0b60d0;
    r25 = DYMsg(clearCardContentBackgroundsInView, @selector(backgroundColor));
    r26 = DYMsg(r21, @selector(isNearWhiteOrLightGrayColor:forView:), r25, clearCardContentBackgroundsInView);
    if (!r26) goto label_0x0b6008;
    r27 = DYCallSDK(objc_setAssociatedObject, clearCardContentBackgroundsInView, g_data_0x88b2b0, kCFBooleanTrue, 1);
    r28 = DYMsg(objc_getClass("UIColor"), @selector(clearColor));
    r29 = DYMsg(clearCardContentBackgroundsInView, @selector(setBackgroundColor:), r28);
    r30 = DYMsg(objc_getClass("UIColor"), @selector(clearColor));
    r31 = DYMsg(r30, @selector(CGColor));
    r32 = DYMsg(clearCardContentBackgroundsInView, @selector(layer));
    r33 = DYMsg(r32, @selector(setBackgroundColor:), r31);
    goto label_0x0b61d0;
    r34 = DYMsg(objc_getClass("UITableViewCell"), @selector(class));
    r35 = DYCallSDK(objc_opt_isKindOfClass, clearCardContentBackgroundsInView, r34, r31, 1);
    if ((r35 & 1)) goto label_0x0b60f4;
    r36 = DYMsg(objc_getClass("UICollectionViewCell"), @selector(class));
    r37 = DYCallSDK(objc_opt_isKindOfClass, clearCardContentBackgroundsInView, r36, r31, 1);
    if ((r37 & 1)) goto label_0x0b60f4;
    r38 = DYMsg(objc_getClass("UITableViewHeaderFooterView"), @selector(class));
    r39 = DYCallSDK(objc_opt_isKindOfClass, clearCardContentBackgroundsInView, r38, r31, 1);
    if (!(r39 & 1)) goto label_0x0b60fc;
    r40 = DYMsg(r30, @selector(clearSystemBackgroundAndDecorationsOnRow:), clearCardContentBackgroundsInView);
    r41 = DYMsg(r30, @selector(lockClearNeutralBgOnView:), clearCardContentBackgroundsInView);
    r42 = DYMsg(clearCardContentBackgroundsInView, @selector(layer));
    r43 = DYMsg(r42, @selector(borderWidth));
    if (clearCardContentBackgroundsInView <= 0.0) goto label_0x0b6174;
    r44 = DYMsg(clearCardContentBackgroundsInView, @selector(bounds));
    if (d8 <= 120) goto label_0x0b6178;
    r45 = DYMsg(objc_getClass("UIControl"), @selector(class));
    r46 = DYCallSDK(objc_opt_isKindOfClass, clearCardContentBackgroundsInView, r45, clearCardContentBackgroundsInView, 1);
    if ((r46 & 1)) goto label_0x0b6178;
    r47 = DYMsg(clearCardContentBackgroundsInView, @selector(layer));
    r48 = DYMsg(r47, @selector(setBorderWidth:), 0.0);
    r49 = DYMsg(clearCardContentBackgroundsInView, @selector(layer));
    r50 = DYMsg(r49, @selector(setBorderColor:), 0);

label_0x0b6178: ;
    if (!r31) goto label_0x0b6008;
    r51 = DYMsg(clearCardContentBackgroundsInView, @selector(subviews));
    r52 = DYMsg(r51, @selector(countByEnumeratingWithState:objects:count:), &local_0x0, &local_0x48, 16);
    if (!r52) goto label_0x0b61cc;

label_0x0b619c: ;
    if ((*DYVal(v8)) == (*DYVal(v8))) goto label_0x0b61ac;
    r53 = DYCallSDK(objc_enumerationMutation, r51);
    r54 = DYMsg(r30, @selector(clearCardContentBackgroundsInView:depth:), (*DYVal(v8))[0], (r31 - 1));
    if ((0 + 1) < r52) goto label_0x0b61a0;
    r55 = DYMsg(r51, @selector(countByEnumeratingWithState:objects:count:), &local_0x0, &local_0x48, 16);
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
    r1 = DYMsg(objc_getClass("TKKSConfig"), @selector(shared));
    r2 = DYMsg(r1, @selector(profileGlassEnabled));
    if (!r2) goto label_0x0b62d4;
    r3 = DYMsg(self, @selector(isInsideTKKSManagedView:), polishProfileTableCell);
    if ((r3 & 1)) goto label_0x0b62d4;
    r4 = DYMsg(self, @selector(isProtectedProfileMediaView:), polishProfileTableCell);
    if ((r4 & 1)) goto label_0x0b62d4;
    r5 = DYMsg(objc_getClass("UITableViewCell"), @selector(class));
    r6 = DYCallSDK(objc_opt_isKindOfClass, polishProfileTableCell, r5, polishProfileTableCell, isHeader);
    if ((r6 & 1)) goto label_0x0b6250;
    r7 = DYMsg(objc_getClass("UICollectionViewCell"), @selector(class));
    r8 = DYCallSDK(objc_opt_isKindOfClass, polishProfileTableCell, r7, polishProfileTableCell, isHeader);
    if ((r8 & 1)) goto label_0x0b6250;
    r9 = DYMsg(objc_getClass("UITableViewHeaderFooterView"), @selector(class));
    r10 = DYCallSDK(objc_opt_isKindOfClass, polishProfileTableCell, r9, polishProfileTableCell, isHeader);
    if (!(r10 & 1)) goto label_0x0b6264;

label_0x0b6250: ;
    r11 = DYMsg(polishProfileTableCell, @selector(contentView));

label_0x0b6264: ;
    r12 = DYMsg(self, @selector(backgroundView));
    r13 = hook_or_fn_0x0bd5e4(r12);
    r14 = DYMsg(objc_getClass("UIView"), @selector(performWithoutAnimation:), &local_0x0);

label_0x0b62d4: ;
    return;
}

// [0x0b62ec..0x0b6390]
- (void)polishProfileSubtabBackground:(id)polishProfileSubtabBackground {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12, r13;
    r1 = DYMsg(self, @selector(isInsideTKKSManagedView:), polishProfileSubtabBackground);
    if ((r1 & 1)) goto label_0x0b6384;
    r2 = DYMsg(self, @selector(isProtectedProfileMediaView:), polishProfileSubtabBackground);
    if ((r2 & 1)) goto label_0x0b6384;
    r3 = DYMsg(objc_getClass("UIScrollView"), @selector(class));
    r4 = DYCallSDK(objc_opt_isKindOfClass, polishProfileSubtabBackground, r3, polishProfileSubtabBackground);
    if (!(r4 & 1)) goto label_0x0b6328;
    r5 = DYMsg(self, @selector(polishDynamicProfileScrollView:), polishProfileSubtabBackground);
    goto label_0x0b6384;
    r6 = DYMsg(polishProfileSubtabBackground, @selector(class));
    r7 = DYCallSDK(NSStringFromClass, r6, r3, polishProfileSubtabBackground);
    r8 = DYMsg(r7, @selector(containsString:), @"AWEBaseListSectionBackgroundView");
    if (!r8) goto label_0x0b6350;
    r9 = DYMsg(self, @selector(lockClearNeutralBgOnView:), polishProfileSubtabBackground);
    goto label_0x0b6380;

label_0x0b6350: ;
    r10 = hook_or_fn_0x0bd59c(r7);
    if (!r10) goto label_0x0b6368;
    r11 = DYMsg(self, @selector(clearSystemBackgroundAndDecorationsOnRow:), polishProfileSubtabBackground);
    goto label_0x0b6380;

label_0x0b6368: ;
    r12 = DYMsg(r7, @selector(containsString:), @"Header");
    r13 = DYMsg(self, @selector(polishProfileTableCell:isHeader:), polishProfileSubtabBackground, r12);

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
    r1 = DYMsg(objc_getClass("TKKSConfig"), @selector(shared));
    r2 = DYMsg(r1, @selector(profileGlassEnabled));
    if (!r2) goto label_0x0b6780;
    r3 = DYMsg(self, @selector(isInsideTKKSManagedView:), polishProfileTableView);
    if ((r3 & 1)) goto label_0x0b6780;
    r4 = DYMsg(self, @selector(isProtectedProfileMediaView:), polishProfileTableView);
    if ((r4 & 1)) goto label_0x0b6780;
    r5 = DYCallSDK(objc_setAssociatedObject, polishProfileTableView, g_data_0x88b2b0, kCFBooleanTrue, 1);
    r6 = DYMsg(objc_getClass("UIColor"), @selector(clearColor));
    r7 = DYMsg(polishProfileTableView, @selector(setBackgroundColor:), r6);
    r8 = DYMsg(objc_getClass("UIColor"), @selector(clearColor));
    r9 = DYMsg(r8, @selector(CGColor));
    r10 = DYMsg(polishProfileTableView, @selector(layer));
    r11 = DYMsg(r10, @selector(setBackgroundColor:), r9);
    r12 = DYMsg(polishProfileTableView, @selector(backgroundView));
    if (!r12) goto label_0x0b64b8;
    r13 = DYMsg(polishProfileTableView, @selector(backgroundView));
    r14 = DYCallSDK(objc_setAssociatedObject, r13, g_data_0x88b2b0, kCFBooleanTrue, 1);
    r15 = DYMsg(objc_getClass("UIColor"), @selector(clearColor));
    r16 = DYMsg(polishProfileTableView, @selector(backgroundView));
    r17 = DYMsg(r16, @selector(setBackgroundColor:), r15);
    r18 = DYMsg(polishProfileTableView, @selector(backgroundView));
    r19 = DYMsg(r18, @selector(setHidden:), 1);

label_0x0b64b8: ;
    r20 = DYMsg(polishProfileTableView, @selector(separatorStyle));
    if (!r20) goto label_0x0b64cc;
    r21 = DYMsg(polishProfileTableView, @selector(setSeparatorStyle:), 0);

label_0x0b64cc: ;
    r22 = DYMsg(self, @selector(userHomeVC));
    r23 = DYMsg(r22, @selector(viewIfLoaded));
    r24 = DYMsg(polishProfileTableView, @selector(superview));
    if (!r24) goto label_0x0b6554;

label_0x0b6508: ;
    if (r24 > r23) goto label_0x0b6554;
    r25 = DYMsg(self, @selector(isInsideTKKSManagedView:), r24);
    if ((r25 & 1)) goto label_0x0b6554;
    r26 = DYMsg(self, @selector(isProtectedProfileMediaView:), r24);
    if ((r26 & 1)) goto label_0x0b6554;
    r27 = DYMsg(self, @selector(lockClearNeutralBgOnView:), r24);
    r28 = DYMsg(r24, @selector(superview));
    if (r28) goto label_0x0b6508;

label_0x0b6554: ;
    r29 = DYMsg(polishProfileTableView, @selector(tableHeaderView));
    if (!r29) goto label_0x0b65ac;
    r30 = DYMsg(polishProfileTableView, @selector(tableHeaderView));
    r31 = DYMsg(self, @selector(clearContainerBackgroundsInView:maxDepth:), r30, 12);
    r32 = DYMsg(polishProfileTableView, @selector(tableHeaderView));
    r33 = DYMsg(self, @selector(polishProfileTableCell:isHeader:), r32, 1);

label_0x0b65ac: ;
    r34 = DYMsg(polishProfileTableView, @selector(tableFooterView));
    if (!r34) goto label_0x0b65e8;
    r35 = DYMsg(polishProfileTableView, @selector(tableFooterView));
    r36 = DYMsg(self, @selector(clearContainerBackgroundsInView:maxDepth:), r35, 10);
    r37 = DYMsg(polishProfileTableView, @selector(visibleCells));
    r38 = DYMsg(r37, @selector(countByEnumeratingWithState:objects:count:), &local_0x50, (v29 - 0xf0), 16);
    if (!r38) goto label_0x0b6648;

label_0x0b6610: ;
    if ((*DYVal(v8)) == (*DYVal(v8))) goto label_0x0b6620;
    r39 = DYCallSDK(objc_enumerationMutation, r37);

label_0x0b6620: ;
    r40 = DYMsg(self, @selector(polishProfileTableCell:isHeader:), v8[0], 0);
    if ((0 + 1) < r38) goto label_0x0b6614;
    r41 = DYMsg(r37, @selector(countByEnumeratingWithState:objects:count:), &local_0x50, (v29 - 0xf0), 16);
    if (r41) goto label_0x0b6610;
    r42 = DYMsg(polishProfileTableView, @selector(numberOfSections));

label_0x0b6664: ;
    if (((v8 < 16) ? DYVal(v8 ) : DYVal(16)) == 0) goto label_0x0b66c4;
    r43 = DYMsg(polishProfileTableView, @selector(headerViewForSection:), 0);
    if (!r43) goto label_0x0b6690;
    r44 = DYMsg(self, @selector(polishProfileTableCell:isHeader:), r43, 1);
    r45 = DYMsg(polishProfileTableView, @selector(footerViewForSection:), 0);
    if (!r45) goto label_0x0b66b4;
    r46 = DYMsg(self, @selector(clearContainerBackgroundsInView:maxDepth:), r45, 8);
    goto label_0x0b6664;
    r47 = DYMsg(polishProfileTableView, @selector(subviews));
    r48 = DYMsg(r47, @selector(countByEnumeratingWithState:objects:count:), &local_0x10, &local_0x90, 16);
    if (!r48) goto label_0x0b6774;

label_0x0b66fc: ;
    if ((*DYVal(v8)) == (*DYVal(v8))) goto label_0x0b670c;
    r49 = DYCallSDK(objc_enumerationMutation, r47);
    r50 = DYMsg(objc_getClass("UITableViewCell"), @selector(class));
    r51 = DYCallSDK(objc_opt_isKindOfClass, (*DYVal(v8))[0], r50);
    if ((r51 & 1)) goto label_0x0b6760;
    r52 = DYMsg(self, @selector(isInsideTKKSManagedView:), (*DYVal(v8))[0]);
    if ((r52 & 1)) goto label_0x0b6760;
    r53 = DYMsg((*DYVal(v8))[0], @selector(bounds));
    if (d2 <= d8) goto label_0x0b6760;
    r54 = DYMsg((*DYVal(v8))[0], @selector(bounds));
    if (d3 < d9) goto label_0x0b6760;
    r55 = DYMsg((*DYVal(v8))[0], @selector(bounds));
    if (d3 > 120) goto label_0x0b6760;
    r56 = DYMsg(self, @selector(clearCardContentBackgroundsInView:depth:), (*DYVal(v8))[0], 10);
    if ((0 + 1) < r48) goto label_0x0b6700;
    r57 = DYMsg(r47, @selector(countByEnumeratingWithState:objects:count:), &local_0x10, &local_0x90, 16);
    if (r57) goto label_0x0b66fc;
    if (stack_chk_guard != (*DYVal(v8))) goto label_0x0b6798;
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
    DYMsg(self, @selector(polishHorizontalFilterStripView:), polishHorizontalFilterStripCollectionView);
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
    r1 = DYMsg(objc_getClass("TKKSConfig"), @selector(shared));
    r2 = DYMsg(r1, @selector(profileGlassEnabled));
    if (!r2) goto label_0x0b6894;
    r3 = DYMsg(self, @selector(isInsideTKKSManagedView:), polishHorizontalFilterStripView);
    if ((r3 & 1)) goto label_0x0b6894;
    r4 = DYMsg(self, @selector(isProtectedProfileMediaView:), polishHorizontalFilterStripView);
    if ((r4 & 1)) goto label_0x0b6894;
    r5 = DYMsg(polishHorizontalFilterStripView, @selector(bounds));
    if (d2 > 180) goto label_0x0b6894;
    r6 = DYMsg(self, @selector(hasAncestorClassContaining:forView:maxHops:), @"AWEProfileBaseHeaderCell", polishHorizontalFilterStripView, 4);
    if ((r6 & 1)) goto label_0x0b6840;
    r7 = DYMsg(self, @selector(hasAncestorClassContaining:forView:maxHops:), @"AWEProfileMixCollectionViewCell", polishHorizontalFilterStripView, 4);
    if ((r7 & 1)) goto label_0x0b6840;
    r8 = DYMsg(self, @selector(hasAncestorClassContaining:forView:maxHops:), @"TKKSGlassCardView", polishHorizontalFilterStripView, 4);
    if (!r8) goto label_0x0b68a0;
    r9 = DYCallSDK(objc_setAssociatedObject, polishHorizontalFilterStripView, g_data_0x88b2b0, kCFBooleanTrue, 1);
    r10 = DYMsg(objc_getClass("UIColor"), @selector(clearColor));
    r11 = DYMsg(polishHorizontalFilterStripView, @selector(setBackgroundColor:), r10);
    r12 = DYMsg(objc_getClass("UIColor"), @selector(clearColor));
    r13 = DYMsg(r12, @selector(CGColor));
    r14 = DYMsg(polishHorizontalFilterStripView, @selector(layer));
    r15 = DYMsg(r14, @selector(setBackgroundColor:), r13);

label_0x0b6894: ;
    return;
    r16 = DYMsg(objc_getClass("UICollectionView"), @selector(class));
    r17 = DYCallSDK(objc_opt_isKindOfClass, polishHorizontalFilterStripView, r16);
    if (!(r17 & 1)) goto label_0x0b690c;
    r18 = DYMsg(polishHorizontalFilterStripView, @selector(collectionViewLayout));
    r19 = DYMsg(objc_getClass("UICollectionViewFlowLayout"), @selector(class));
    r20 = DYCallSDK(objc_opt_isKindOfClass, r18, r19);
    if (!(r20 & 1)) goto label_0x0b6908;
    r21 = DYMsg(polishHorizontalFilterStripView, @selector(collectionViewLayout));
    r22 = DYMsg(r21, @selector(scrollDirection));
    if (r22 != 1) goto label_0x0b690c;
    goto label_0x0b69bc;

label_0x0b6908: ;
    r23 = DYMsg(polishHorizontalFilterStripView, @selector(class));
    r24 = DYCallSDK(NSStringFromClass, r23);
    r25 = DYMsg(polishHorizontalFilterStripView, @selector(contentSize));
    if (d0 <= (d9 * 0.35)) goto label_0x0b6948;
    r26 = DYMsg(polishHorizontalFilterStripView, @selector(contentSize));
    if ((d9 * 0.35) ls (d8 + 12)) goto label_0x0b69b8;
    r27 = DYMsg(polishHorizontalFilterStripView, @selector(bounds));
    if (d3 > 56) goto label_0x0b6968;
    r28 = DYMsg(polishHorizontalFilterStripView, @selector(bounds));
    if (d2 > 240) goto label_0x0b69b8;

label_0x0b6968: ;
    r29 = DYMsg(r24, @selector(containsString:), @"Filter");
    if ((r29 & 1)) goto label_0x0b69b8;
    r30 = DYMsg(r24, @selector(containsString:), @"Tag");
    if ((r30 & 1)) goto label_0x0b69b8;
    r31 = DYMsg(r24, @selector(containsString:), @"Category");
    if ((r31 & 1)) goto label_0x0b69b8;
    r32 = DYMsg(r24, @selector(containsString:), @"Segment");
    if ((r32 & 1)) goto label_0x0b69b8;
    r33 = DYMsg(r24, @selector(containsString:), @"Tab");
    if (!(r33 & 1)) goto label_0x0b6a24;

label_0x0b69bc: ;
    r34 = DYMsg(r12, @selector(backgroundView));
    r35 = hook_or_fn_0x0bd5e4(r34);
    r36 = DYMsg(objc_getClass("UIView"), @selector(performWithoutAnimation:), &local_0x0);
    goto label_0x0b6890;

label_0x0b6a24: ;
    r37 = DYMsg(objc_getClass("UIView"), @selector(containsString:), @"Label");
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
    r1 = DYMsg(objc_getClass("TKKSConfig"), @selector(shared));
    r2 = DYMsg(r1, @selector(profileGlassEnabled));
    if (!r2) goto label_0x0b6b38;
    r3 = DYMsg(self, @selector(isInsideTKKSManagedView:), sweepProfileLynxOrDitoContainer);
    if ((r3 & 1)) goto label_0x0b6b38;
    r4 = DYMsg(self, @selector(isProtectedProfileMediaView:), sweepProfileLynxOrDitoContainer);
    if ((r4 & 1)) goto label_0x0b6b38;
    r5 = DYCallSDK(CACurrentMediaTime, r4, v30, sweepProfileLynxOrDitoContainer);
    r6 = DYCallSDK(objc_getAssociatedObject, sweepProfileLynxOrDitoContainer, g_data_0x88b2f8, sweepProfileLynxOrDitoContainer);
    if (!r6) goto label_0x0b6ab8;
    r7 = DYMsg(r6, @selector(doubleValue));
    if ((d8 - sweepProfileLynxOrDitoContainer) > 0.18) goto label_0x0b6b34;

label_0x0b6ab8: ;
    r8 = DYMsg(objc_getClass("NSNumber"), @selector(numberWithDouble:), d0);
    r9 = DYCallSDK(objc_setAssociatedObject, sweepProfileLynxOrDitoContainer, g_data_0x88b2f8, r8, 1);
    r10 = DYMsg(self, @selector(backgroundView));
    r11 = hook_or_fn_0x0bd5e4(r10, g_data_0x88b2f8, r8, 1);
    r12 = DYMsg(objc_getClass("UIView"), @selector(performWithoutAnimation:), &local_0x8);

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
    r1 = DYMsg(objc_getClass("TKKSConfig"), @selector(shared));
    r2 = DYMsg(r1, @selector(profileGlassEnabled));
    if (!r2) goto label_0x0b6c1c;
    r3 = DYMsg(self, @selector(isInsideTKKSManagedView:), polishDynamicProfileReusableView);
    if ((r3 & 1)) goto label_0x0b6c1c;
    r4 = DYMsg(self, @selector(isProtectedProfileMediaView:), polishDynamicProfileReusableView);
    if ((r4 & 1)) goto label_0x0b6c1c;
    r5 = DYMsg(polishDynamicProfileReusableView, @selector(class));
    r6 = DYCallSDK(NSStringFromClass, r5, v30, polishDynamicProfileReusableView);
    r7 = DYMsg(r6, @selector(containsString:), @"AWEBaseListSectionBackgroundView");
    if ((r7 & 1)) goto label_0x0b6bc0;
    r8 = DYMsg(r6, @selector(containsString:), @"_UISystemBackgroundView");
    if (!r8) goto label_0x0b6c34;
    r9 = DYCallSDK(objc_setAssociatedObject, polishDynamicProfileReusableView, g_data_0x88b2b0, kCFBooleanTrue, 1);
    r10 = DYMsg(objc_getClass("UIColor"), @selector(clearColor));
    r11 = DYMsg(polishDynamicProfileReusableView, @selector(setBackgroundColor:), r10);
    r12 = DYMsg(objc_getClass("UIColor"), @selector(clearColor));
    r13 = DYMsg(r12, @selector(CGColor));
    r14 = DYMsg(polishDynamicProfileReusableView, @selector(layer));
    r15 = DYMsg(r14, @selector(setBackgroundColor:), r13);
    r16 = DYMsg(polishDynamicProfileReusableView, @selector(setHidden:), 1);

label_0x0b6c1c: ;
    return;
    r17 = DYMsg(r6, @selector(isEqualToString:), @"AWEProfileBaseHeaderCell");
    if ((r17 & 1)) goto label_0x0b6c18;
    r18 = DYMsg(r6, @selector(isEqualToString:), @"AWEProfileBaseHeaderSegmentCell");
    if ((r18 & 1)) goto label_0x0b6c18;
    r19 = hook_or_fn_0x0bd59c(r6, v30, @"AWEProfileBaseHeaderSegmentCell");
    if ((r19 & 1)) goto label_0x0b6c18;
    r20 = DYMsg(polishDynamicProfileReusableView, @selector(bounds));
    if (d2 > 20) goto label_0x0b6c18;
    r21 = DYMsg(objc_getClass("UICollectionViewCell"), @selector(class));
    r22 = DYCallSDK(objc_opt_isKindOfClass, polishDynamicProfileReusableView, r21, @"AWEProfileBaseHeaderSegmentCell");
    r23 = DYMsg(r6, @selector(containsString:), @"Mix");
    if ((r23 & 1)) goto label_0x0b6ca4;
    r24 = DYMsg(r6, @selector(containsString:), @"Private");
    if (!(r24 & 1)) goto label_0x0b6d10;
    if (d9 <= 200) goto label_0x0b6cf8;
    if (!r13) goto label_0x0b6cf8;
    if (d8 > 36) goto label_0x0b6cf8;
    r25 = DYMsg(r14[0xd70], @selector(shared));
    r26 = DYMsg(r25, @selector(profilePurifyEnabled));
    r27 = DYMsg(r12, @selector(polishPostWorkCell:forcePrivatePill:purify:), polishDynamicProfileReusableView, 1, r26);

label_0x0b6cf0: ;
    goto label_0x0b6c18;
    r28 = DYMsg(r12, @selector(clearSystemBackgroundAndDecorationsOnRow:), polishDynamicProfileReusableView);
    r29 = DYMsg(r12, @selector(clearPrivateCellInnerBackgrounds:depth:), polishDynamicProfileReusableView, 10);
    goto label_0x0b6c18;
    if (d9 > 200) goto label_0x0b6d48;
    r30 = DYMsg(r12, @selector(viewContainsKeyword:inView:depth:), @"私密作品", polishDynamicProfileReusableView, 6);
    if (r30) goto label_0x0b6ca4;

label_0x0b6d48: ;
    r31 = DYMsg(r6, @selector(containsString:), @"Footprint");
    if ((r31 & 1)) goto label_0x0b6dc8;
    r32 = DYMsg(r6, @selector(containsString:), @"POI");
    if ((r32 & 1)) goto label_0x0b6dc8;
    r33 = DYMsg(r6, @selector(containsString:), @"Dito");
    if ((r33 & 1)) goto label_0x0b6dc8;
    r34 = DYMsg(r6, @selector(containsString:), @"OriginalSoundTrack");
    if ((r34 & 1)) goto label_0x0b6dc8;
    r35 = DYMsg(r6, @selector(containsString:), @"Music");
    if ((r35 & 1)) goto label_0x0b6dc8;
    r36 = DYMsg(r6, @selector(containsString:), @"Filter");
    if ((r36 & 1)) goto label_0x0b6dc8;
    r37 = DYMsg(r6, @selector(containsString:), @"Category");
    if ((r37 & 1)) goto label_0x0b6dc8;
    r38 = DYMsg(r6, @selector(containsString:), @"Tag");
    if (!(r38 & 1)) goto label_0x0b6ed8;

label_0x0b6dc8: ;

label_0x0b6dcc: ;
    if (d9 > 235) goto label_0x0b6e08;
    if (d9 < 70) goto label_0x0b6e08;
    if ((v8 & 1)) goto label_0x0b6e08;
    if (d8 >= 95) goto label_0x0b6c18;

label_0x0b6e08: ;
    if ((v8 & 1)) goto label_0x0b6e54;
    if (!((d8 < 24) ? 0 : (d9 > 220))) goto label_0x0b6c18;

label_0x0b6e54: ;
    r39 = DYMsg(r12, @selector(backgroundView));
    r40 = hook_or_fn_0x0bd5e4(r39);
    r41 = DYMsg(objc_getClass("UIView"), @selector(performWithoutAnimation:), &local_0x8);
    goto label_0x0b6cf0;

label_0x0b6ed8: ;
    r42 = DYMsg(r6, @selector(containsString:), @"Label");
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
    r1 = DYMsg(objc_getClass("TKKSConfig"), @selector(shared));
    r2 = DYMsg(r1, @selector(profileGlassEnabled));
    if (!r2) goto label_0x0b70d0;
    r3 = DYMsg(self, @selector(isInsideTKKSManagedView:), polishDynamicProfileScrollView);
    if ((r3 & 1)) goto label_0x0b70d0;
    r4 = DYMsg(self, @selector(isProtectedProfileMediaView:), polishDynamicProfileScrollView);
    if ((r4 & 1)) goto label_0x0b70d0;
    r5 = DYCallSDK(objc_setAssociatedObject, polishDynamicProfileScrollView, g_data_0x88b2b0, kCFBooleanTrue, 1);
    r6 = DYMsg(polishDynamicProfileScrollView, @selector(backgroundColor));
    r7 = DYMsg(objc_getClass("UIColor"), @selector(clearColor));
    if (r6 == r7) goto label_0x0b6f84;
    r8 = DYMsg(objc_getClass("UIColor"), @selector(clearColor));
    r9 = DYMsg(polishDynamicProfileScrollView, @selector(setBackgroundColor:), r8);

label_0x0b6f84: ;
    r10 = DYMsg(objc_getClass("UIColor"), @selector(clearColor));
    r11 = DYMsg(r10, @selector(CGColor));
    r12 = DYMsg(polishDynamicProfileScrollView, @selector(layer));
    r13 = DYMsg(r12, @selector(setBackgroundColor:), r11);
    r14 = DYMsg(polishDynamicProfileScrollView, @selector(setOpaque:), 0);
    r15 = DYMsg(polishDynamicProfileScrollView, @selector(bounds));
    if (d2 <= 180) goto label_0x0b70c8;
    r16 = DYCallSDK(CACurrentMediaTime, r15, 0);
    r17 = DYCallSDK(objc_getAssociatedObject, polishDynamicProfileScrollView, g_data_0x88b2f8, 0);
    if (!r17) goto label_0x0b7010;
    r18 = DYMsg(r17, @selector(doubleValue));
    if ((d8 - 72) > 0.25) goto label_0x0b70c0;

label_0x0b7010: ;
    r19 = DYMsg(objc_getClass("NSNumber"), @selector(numberWithDouble:), d0);
    r20 = DYCallSDK(objc_setAssociatedObject, polishDynamicProfileScrollView, g_data_0x88b2f8, r19, 1);
    r21 = DYMsg(self, @selector(userHomeVC));
    r22 = DYMsg(r21, @selector(viewIfLoaded));
    r23 = DYMsg(polishDynamicProfileScrollView, @selector(superview));
    if (!r23) goto label_0x0b70b8;

label_0x0b706c: ;
    if (r23 > r22) goto label_0x0b70b8;
    r24 = DYMsg(self, @selector(isInsideTKKSManagedView:), r23);
    if ((r24 & 1)) goto label_0x0b70b8;
    r25 = DYMsg(self, @selector(isProtectedProfileMediaView:), r23);
    if ((r25 & 1)) goto label_0x0b70b8;
    r26 = DYMsg(self, @selector(lockClearNeutralBgOnView:), r23);
    r27 = DYMsg(r23, @selector(superview));
    if (r27) goto label_0x0b706c;
    goto label_0x0b70d0;
    r28 = DYMsg(self, @selector(polishHorizontalFilterStripView:), polishDynamicProfileScrollView);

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
    r1 = DYMsg(objc_getClass("TKKSGlassCardView"), @selector(class));
    r2 = DYCallSDK(objc_opt_isKindOfClass, inspectAndPolishCollectionViewsIn, r1, inspectAndPolishCollectionViewsIn, purify);
    if ((r2 & 1)) goto label_0x0b75a0;
    r3 = DYMsg(self, @selector(isProtectedProfileMediaView:), inspectAndPolishCollectionViewsIn);
    if ((r3 & 1)) goto label_0x0b75a0;
    r4 = DYMsg(self, @selector(backgroundView));
    if (!r4) goto label_0x0b7168;
    r5 = DYMsg(self, @selector(backgroundView));
    r6 = DYMsg(r5, @selector(isLightBackdrop));
    goto label_0x0b716c;

label_0x0b7168: ;
    r7 = DYMsg(objc_getClass("UITableView"), @selector(class));
    r8 = DYCallSDK(objc_opt_isKindOfClass, inspectAndPolishCollectionViewsIn, r7);
    if (!(r8 & 1)) goto label_0x0b7188;
    r9 = DYMsg(self, @selector(polishProfileTableView:), inspectAndPolishCollectionViewsIn);
    goto label_0x0b75a0;
    r10 = DYMsg(objc_getClass("UICollectionView"), @selector(class));
    r11 = DYCallSDK(objc_opt_isKindOfClass, inspectAndPolishCollectionViewsIn, r10, inspectAndPolishCollectionViewsIn);
    if (!(r11 & 1)) goto label_0x0b7328;
    r12 = DYMsg(objc_getClass("UIColor"), @selector(clearColor));
    r13 = DYMsg(inspectAndPolishCollectionViewsIn, @selector(setBackgroundColor:), r12);
    r14 = DYMsg(objc_getClass("UIColor"), @selector(clearColor));
    r15 = DYMsg(r14, @selector(CGColor));
    r16 = DYMsg(inspectAndPolishCollectionViewsIn, @selector(layer));
    r17 = DYMsg(r16, @selector(setBackgroundColor:), r15);
    r18 = DYMsg(inspectAndPolishCollectionViewsIn, @selector(bounds));
    if (d2 <= 220) goto label_0x0b73b8;
    r19 = DYMsg(inspectAndPolishCollectionViewsIn, @selector(visibleCells));
    r20 = DYMsg(r19, @selector(countByEnumeratingWithState:objects:count:), &local_0xa0, (v29 - 0xf0), 16);
    if (!r20) goto label_0x0b72c8;

label_0x0b724c: ;
    if ((*DYVal(v8)) == ((*DYVal(0x404e000000000000)))) goto label_0x0b725c;
    r21 = DYCallSDK(objc_enumerationMutation, r19);

label_0x0b725c: ;
    r22 = DYMsg(self, @selector(polishPostWorkCell:forcePrivatePill:purify:), v8[0], 0, purify);
    r23 = DYMsg(v8[0], @selector(bounds));
    if (d2 <= d9) goto label_0x0b7290;
    if (d2 > d8) goto label_0x0b72b0;

label_0x0b7290: ;
    r24 = DYMsg(v8[0], @selector(contentView));
    r25 = hook_or_fn_0x0bc660(r24, 0, 8);
    if ((0 + 1) < r20) goto label_0x0b7250;
    r26 = DYMsg(r19, @selector(countByEnumeratingWithState:objects:count:), &local_0xa0, (v29 - 0xf0), 16);
    if (r26) goto label_0x0b724c;
    r27 = DYMsg(inspectAndPolishCollectionViewsIn, @selector(backgroundView));
    if (!r27) goto label_0x0b73ec;
    r28 = DYMsg(inspectAndPolishCollectionViewsIn, @selector(backgroundView));
    r29 = DYMsg(self, @selector(viewContainsPurifiableMarketingText:depth:), r28, 5);
    r30 = DYMsg(inspectAndPolishCollectionViewsIn, @selector(backgroundView));
    if (!r29) goto label_0x0b73c4;
    r31 = hook_or_fn_0x0bd2a4(r30, purify, r28, 5);
    goto label_0x0b73e8;
    r32 = DYMsg(inspectAndPolishCollectionViewsIn, @selector(bounds));
    if (d2 <= 180) goto label_0x0b752c;
    r33 = DYMsg(inspectAndPolishCollectionViewsIn, @selector(bounds));
    if (d3 <= 100) goto label_0x0b752c;
    r34 = DYMsg(inspectAndPolishCollectionViewsIn, @selector(class));
    r35 = DYCallSDK(NSStringFromClass, r34, purify, r28, 5);
    r36 = DYMsg(r35, @selector(containsString:), @"Empty");
    if ((r36 & 1)) goto label_0x0b7398;
    r37 = DYMsg(inspectAndPolishCollectionViewsIn, @selector(class));
    r38 = DYCallSDK(NSStringFromClass, r37, purify, @"Empty", 5);
    r39 = DYMsg(r38, @selector(containsString:), @"Guide");
    if (!r39) goto label_0x0b7524;
    r40 = DYMsg(self, @selector(viewContainsPurifiableMarketingText:depth:), inspectAndPolishCollectionViewsIn, 4);
    if (!(r36 & 1)) goto label_0x0b750c;
    if (r40) goto label_0x0b7518;
    goto label_0x0b752c;
    r41 = DYMsg(self, @selector(polishHorizontalFilterStripCollectionView:), inspectAndPolishCollectionViewsIn);
    goto label_0x0b7504;
    r42 = DYMsg(self, @selector(clearNeutralLayerFillOnView:), r36);
    r43 = DYMsg(inspectAndPolishCollectionViewsIn, @selector(backgroundView));
    r44 = hook_or_fn_0x0bc660(r43, 0, 5, 4);
    r45 = DYMsg(inspectAndPolishCollectionViewsIn, @selector(subviews));
    r46 = DYMsg(r45, @selector(countByEnumeratingWithState:objects:count:), &local_0x60, &local_0x160, 16);
    if (!r46) goto label_0x0b74fc;

label_0x0b742c: ;
    if ((*DYVal(v8)) == ((*DYVal(0x4059000000000000)))) goto label_0x0b743c;
    r47 = DYCallSDK(objc_enumerationMutation, r45);
    r48 = DYMsg(objc_getClass("UICollectionViewCell"), @selector(class));
    r49 = DYCallSDK(objc_opt_isKindOfClass, (*DYVal(v8))[0], r48);
    r50 = DYMsg((*DYVal(v8))[0], @selector(bounds));
    if (!(r49 & 1)) goto label_0x0b7490;
    if (d2 <= 80) goto label_0x0b747c;
    if (d2 <= d8) goto label_0x0b747c;

label_0x0b747c: ;
    if (depth < 2) goto label_0x0b74e4;
    if (w8) goto label_0x0b74d4;
    goto label_0x0b74e4;

label_0x0b7490: ;
    if (d2 <= d9) goto label_0x0b74c4;
    r51 = DYMsg((*DYVal(v8))[0], @selector(bounds));
    if (d3 <= 100) goto label_0x0b74c4;
    r52 = DYMsg(self, @selector(viewContainsPurifiableMarketingText:depth:), (*DYVal(v8))[0], 5);
    if (!r52) goto label_0x0b74c4;
    r53 = hook_or_fn_0x0bd2a4((*DYVal(v8))[0], purify, (*DYVal(v8))[0], 5);
    goto label_0x0b74e4;

label_0x0b74c4: ;
    r54 = hook_or_fn_0x0bc660((*DYVal(v8))[0], 0, 5);
    if (depth < 2) goto label_0x0b74e4;
    r55 = DYMsg(self, @selector(inspectAndPolishCollectionViewsIn:purify:depth:), (*DYVal(v8))[0], purify, (depth - 1));
    if ((0 + 1) < r46) goto label_0x0b7430;
    r56 = DYMsg(r45, @selector(countByEnumeratingWithState:objects:count:), &local_0x60, &local_0x160, 16);
    if (r56) goto label_0x0b742c;

label_0x0b7504: ;
    goto label_0x0b759c;
    if (!(r56 & 1)) goto label_0x0b752c;

label_0x0b7518: ;
    r57 = hook_or_fn_0x0bd2a4(inspectAndPolishCollectionViewsIn, purify);
    goto label_0x0b75a0;
    r58 = DYMsg(inspectAndPolishCollectionViewsIn, @selector(subviews));
    r59 = DYMsg(r58, @selector(countByEnumeratingWithState:objects:count:), &local_0x20, &local_0xe0, 16);
    if (!r59) goto label_0x0b7598;

label_0x0b7558: ;
    if ((*DYVal(v8)) == (*DYVal(v8))) goto label_0x0b7568;
    r60 = DYCallSDK(objc_enumerationMutation, r58);

label_0x0b7568: ;
    r61 = DYMsg(self, @selector(inspectAndPolishCollectionViewsIn:purify:depth:), v8[0], purify, (depth - 1));
    if ((0 + 1) < r59) goto label_0x0b755c;
    r62 = DYMsg(r58, @selector(countByEnumeratingWithState:objects:count:), &local_0x20, &local_0xe0, 16);
    if (r62) goto label_0x0b7558;

label_0x0b7598: ;

label_0x0b759c: ;
    if (stack_chk_guard != v8) goto label_0x0b75b8;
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
    r1 = DYMsg(openAWERouterURL, @selector(length));
    if (!r1) goto label_0x0b7618;
    r2 = DYCallSDK(NSSelectorFromString, @"transferToURLString:", openAWERouterURL);
    if (!DYCallSDK(NSClassFromString, @"AWERouter")) goto label_0x0b761c;
    r3 = DYCallSDK(objc_opt_respondsToSelector, DYCallSDK(NSClassFromString, @"AWERouter"), r2, openAWERouterURL);
    if (!(r3 & 1)) goto label_0x0b7618;
    r4 = DYMsg(DYCallSDK(NSClassFromString, @"AWERouter"), r2, openAWERouterURL);
    r5 = DYMsg(objc_getClass("TKKSRuntime"), @selector(log:), @"[ProfileRouter] %@ -> %d");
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
    r1 = DYMsg(findButtonContainingText, @selector(length));
    if (!r1) goto label_0x0b773c;
    r2 = DYMsg(objc_getClass("UIButton"), @selector(class));
    r3 = DYCallSDK(objc_opt_isKindOfClass, inView, r2, findButtonContainingText, inView);
    if (!(r3 & 1)) goto label_0x0b769c;
    r4 = DYMsg(inView, @selector(currentTitle));
    r5 = DYMsg(r4, @selector(length));
    if (!r5) goto label_0x0b7698;
    r6 = DYMsg(r4, @selector(containsString:), findButtonContainingText);
    if (!r6) goto label_0x0b7698;
    goto label_0x0b7758;
    r7 = DYMsg(inView, @selector(subviews));
    r8 = DYMsg(r7, @selector(countByEnumeratingWithState:objects:count:), &local_0x10, &local_0x50, 16);
    if (!r8) goto label_0x0b7738;

label_0x0b76bc: ;
    if ((*DYVal(v8)) == @selector(iconOnlyMode)) goto label_0x0b76cc;
    r9 = DYCallSDK(objc_enumerationMutation, r7);
    r10 = DYMsg(objc_getClass("UILabel"), @selector(class));
    r11 = DYCallSDK(objc_opt_isKindOfClass, (*DYVal(v8))[0], r10);
    if (!(r11 & 1)) goto label_0x0b770c;
    r12 = DYMsg((*DYVal(v8))[0], @selector(text));
    r13 = DYMsg(r12, @selector(containsString:), findButtonContainingText);
    if (!r13) goto label_0x0b770c;
    r14 = DYMsg(objc_getClass("UIControl"), @selector(class));
    r15 = DYCallSDK(objc_opt_isKindOfClass, inView, r14, findButtonContainingText);
    if ((r15 & 1)) goto label_0x0b774c;
    r16 = DYMsg(self, @selector(findButtonContainingText:inView:), findButtonContainingText, (*DYVal(v8))[0]);
    if (r16) goto label_0x0b7744;
    if ((0 + 1) < r8) goto label_0x0b76c0;
    r17 = DYMsg(r7, @selector(countByEnumeratingWithState:objects:count:), &local_0x10, &local_0x50, 16);
    if (r17) goto label_0x0b76bc;

label_0x0b773c: ;
    goto label_0x0b7758;

label_0x0b7744: ;
    goto label_0x0b7754;
    if (stack_chk_guard != v8) goto label_0x0b7774;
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
    r1 = DYMsg(self, @selector(userHomeVC));
    if (!r1) goto label_0x0b786c;
    r2 = DYMsg(r1, @selector(isViewLoaded));
    if (!r2) goto label_0x0b786c;
    r3 = DYMsg(r1, @selector(view));
    r4 = DYMsg(r3, @selector(subviews));
    r5 = DYMsg(r4, @selector(countByEnumeratingWithState:objects:count:), &local_0x0, &local_0x40, 16);
    if (!r5) goto label_0x0b7864;

label_0x0b77f8: ;
    if ((*DYVal(v8)) == (*stack_chk_guard)) goto label_0x0b7808;
    r6 = DYCallSDK(objc_enumerationMutation, r4);
    r7 = DYMsg((*DYVal(v8))[0], @selector(tag));
    if (r7 == (0xbdf75 + 1)) goto label_0x0b7850;
    r8 = DYMsg((*DYVal(v8))[0], @selector(tag));
    if (r8 == 0xbdf75) goto label_0x0b7850;
    r9 = DYMsg((*DYVal(v8))[0], @selector(class));
    r10 = DYCallSDK(NSStringFromClass, r9);
    r11 = DYMsg(r10, @selector(containsString:), @"ProfileNavigation");
    if ((r11 & 1)) goto label_0x0b7874;
    r12 = DYMsg(r10, @selector(containsString:), @"UserHomeNav");
    if ((r12 & 1)) goto label_0x0b7874;
    if ((0 + 1) < r5) goto label_0x0b77fc;
    r13 = DYMsg(r4, @selector(countByEnumeratingWithState:objects:count:), &local_0x0, &local_0x40, 16);
    if (r13) goto label_0x0b77f8;

label_0x0b7864: ;
    goto label_0x0b787c;

label_0x0b786c: ;
    goto label_0x0b7880;
    if (stack_chk_guard != v8) goto label_0x0b7898;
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
    r1 = DYMsg(self, @selector(findSubviewOfClassNameContaining:inView:depth:), triggerNativeViewMatchingClassKeyword, inRoot, 6);
    if (!r1) goto label_0x0b78d4;
    r2 = DYMsg(self, @selector(fireTapOnNativeView:), r1);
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
    r1 = DYMsg(objc_getClass("UIControl"), @selector(class));
    r2 = DYCallSDK(objc_opt_isKindOfClass, fireTapOnNativeView, r1, fireTapOnNativeView);
    if (!(r2 & 1)) goto label_0x0b795c;
    r3 = DYMsg(fireTapOnNativeView, @selector(allTargets));
    r4 = DYMsg(r3, @selector(count));
    if (!r4) goto label_0x0b7958;
    r5 = DYMsg(fireTapOnNativeView, @selector(sendActionsForControlEvents:), 64);
    goto label_0x0b7b78;

label_0x0b7950: ;
    goto label_0x0b7b78;

label_0x0b7958: ;
    r6 = DYMsg(fireTapOnNativeView, @selector(gestureRecognizers));
    r7 = DYMsg(r6, @selector(countByEnumeratingWithState:objects:count:), &local_0xb0, (v29 - 0xe0), 16);
    if (!r7) goto label_0x0b7adc;

label_0x0b799c: ;

label_0x0b79a0: ;
    if ((*DYVal(v8)) == (*DYVal(r7))) goto label_0x0b79b0;
    r8 = DYCallSDK(objc_enumerationMutation, r6);

label_0x0b79b0: ;
    r9 = DYMsg(objc_getClass("UITapGestureRecognizer"), @selector(class));
    r10 = DYCallSDK(objc_opt_isKindOfClass, v8[0], r9);
    if (!(r10 & 1)) goto label_0x0b7ab8;
    r11 = DYMsg(v8[0], @selector(valueForKey:), @"_targets");
    r12 = DYMsg(objc_getClass("NSArray"), @selector(class));
    r13 = DYCallSDK(objc_opt_isKindOfClass, r11, r12, @"_targets");
    if (!(r13 & 1)) goto label_0x0b7ab4;
    r14 = DYMsg(r11, @selector(countByEnumeratingWithState:objects:count:), &local_0x70, &local_0x170, 16);
    if (!r14) goto label_0x0b7ab0;

label_0x0b7a1c: ;
    if ((*DYVal(v8)) == @selector(iconOnlyMode)) goto label_0x0b7a2c;
    r15 = DYCallSDK(objc_enumerationMutation, r11);

label_0x0b7a2c: ;
    r16 = DYMsg(v8[0], @selector(valueForKey:), @"_target");
    r17 = DYMsg(v8[0], @selector(class));
    r18 = DYCallSDK(class_getInstanceVariable, r17, "_action", @"_target");
    if (!r18) goto label_0x0b7a70;
    r19 = DYCallSDK(ivar_getOffset, r18, "_action", @"_target");
    if (!r16) goto label_0x0b7a70;
    if (!v8[0][r19]) goto label_0x0b7a70;
    r20 = DYCallSDK(objc_opt_respondsToSelector, r16, v8[0][r19], @"_target");
    if ((r20 & 1)) goto label_0x0b7b50;
    if ((0 + 1) < r14) goto label_0x0b7a20;
    goto label_0x0b7aa0;
    goto label_0x0b7a8c;
    goto label_0x0b7a8c;

label_0x0b7a8c: ;
    if (w1 != 1) goto label_0x0b7b98;
    r21 = DYCallSDK(objc_begin_catch);
    r22 = DYCallSDK(objc_end_catch, r21);
    goto label_0x0b7a70;
    r23 = DYMsg(r11, @selector(countByEnumeratingWithState:objects:count:), &local_0x70, &local_0x170, 16);
    if (r23) goto label_0x0b7a1c;

label_0x0b7ab8: ;
    if ((0 + 1) < r7) goto label_0x0b79a0;
    r24 = DYMsg(r6, @selector(countByEnumeratingWithState:objects:count:), &local_0xb0, (v29 - 0xe0), 16);
    if (r24) goto label_0x0b799c;
    r25 = DYMsg(fireTapOnNativeView, @selector(subviews));
    r26 = DYMsg(r25, @selector(countByEnumeratingWithState:objects:count:), &local_0x30, &local_0xf0, 16);
    if (!r26) goto label_0x0b7b44;

label_0x0b7b08: ;
    if ((*DYVal(v8)) == (*DYVal(r24))) goto label_0x0b7b18;
    r27 = DYCallSDK(objc_enumerationMutation, r25);

label_0x0b7b18: ;
    r28 = DYMsg(self, @selector(fireTapOnNativeView:), v8[0]);
    if ((r28 & 1)) goto label_0x0b7b6c;
    if ((0 + 1) < r26) goto label_0x0b7b0c;
    r29 = DYMsg(r25, @selector(countByEnumeratingWithState:objects:count:), &local_0x30, &local_0xf0, 16);
    if (r29) goto label_0x0b7b08;
    goto label_0x0b7b74;
    r30 = DYMsg(0, r25, v8[0]);
    goto label_0x0b7b70;

label_0x0b7b70: ;

label_0x0b7b74: ;
    if (stack_chk_guard != v8) goto label_0x0b7b94;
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
    r1 = DYMsg(self, @selector(userHomeVC));
    r2 = DYMsg(r1, @selector(navigationController));
    r3 = DYMsg(r2, @selector(viewControllers));
    r4 = DYMsg(r3, @selector(count));
    if (r4 < 2) goto label_0x0b7c10;
    r5 = DYMsg(r1, @selector(navigationController));
    r6 = DYMsg(r5, @selector(popViewControllerAnimated:), 1);
    goto label_0x0b7c2c;

label_0x0b7c10: ;
    r7 = DYMsg(v0, @selector(presentingViewController));
    if (!r7) goto label_0x0b7c2c;
    r8 = DYMsg(r1, @selector(dismissViewControllerAnimated:completion:), 1, 0);

label_0x0b7c2c: ;
    return;
}

// [0x0b7c38..0x0b7d04]
- (void)profileNavBarDidTapDress {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8;
    r1 = DYMsg(self, @selector(userHomeVC));
    r2 = hook_or_fn_0x0bc53c(r1);
    if (!(r2 & 1)) goto label_0x0b7ccc;
    r3 = DYMsg(self, @selector(userHomeVC));
    r4 = DYMsg(r3, @selector(navigationController));
    r5 = DYMsg(r4, @selector(viewControllers));
    r6 = DYMsg(r5, @selector(count));
    if (r6 < 2) goto label_0x0b7cd0;
    DYMsg(self, @selector(handlePushedSelfDetailBack));
    return;

label_0x0b7cd0: ;
    r7 = DYMsg(self, @selector(userHomeVC));
    if (!r7) goto label_0x0b7cf8;
    r8 = DYMsg(objc_getClass("TKKSSettingsViewController"), @selector(presentFromViewController:), r7);

label_0x0b7cf8: ;
    return;

label_0x0b7ccc: ;
    return;
}

// [0x0b7d04..0x0b7dbc]
- (void)profileNavBarDidTapAddFriend {
    DYVal r1, r2, r3, r4, r5, r6, r7;
    r1 = DYMsg(self, @selector(addFriendItemController));
    r2 = DYMsg(objc_getClass("TKKSRuntime"), @selector(safeObjectFrom:selectors:), r1, @[@"addFriendButton"]);
    r3 = DYMsg(objc_getClass("TKKSRuntime"), @selector(safePerform:selectorName:withObject:), r1, @"addFriendButtonClicked:", r2);
    if ((r3 & 1)) goto label_0x0b7dac;
    r4 = DYMsg(self, @selector(fireTapOnNativeView:), r2);
    if ((r4 & 1)) goto label_0x0b7dac;
    r5 = DYMsg(self, @selector(findNativeNavContainerInHomeView));
    r6 = DYMsg(self, @selector(triggerNativeViewMatchingClassKeyword:inRoot:), @"AddFriend", r5);
    if ((r6 & 1)) goto label_0x0b7dac;
    r7 = DYMsg(self, @selector(openAWERouterURL:), @"aweme://add_friends");
    return;

label_0x0b7dac: ;
    return;
}

// [0x0b7dbc..0x0b7e68]
- (void)profileNavBarDidTapVisitor {
    DYVal r1, r2, r3, r4, r5, r6, r7;
    r1 = DYMsg(self, @selector(visitorItemController));
    r2 = DYMsg(objc_getClass("TKKSRuntime"), @selector(safePerformVoid:selectorName:), r1, @"visitorButtonClicked");
    if ((r2 & 1)) goto label_0x0b7e5c;
    r3 = DYMsg(objc_getClass("TKKSRuntime"), @selector(safeObjectFrom:selectors:), r1, @[@"visitorButton"]);
    r4 = DYMsg(self, @selector(fireTapOnNativeView:), r3);
    if ((r4 & 1)) goto label_0x0b7e58;
    r5 = DYMsg(self, @selector(findNativeNavContainerInHomeView));
    r6 = DYMsg(self, @selector(triggerNativeViewMatchingClassKeyword:inRoot:), @"VisitorButton", r5);
    if ((r6 & 1)) goto label_0x0b7e58;
    r7 = DYMsg(self, @selector(openAWERouterURL:), @"aweme://profile/visitor");

label_0x0b7e5c: ;
    return;

label_0x0b7e58: ;
    return;
}

// [0x0b7e68..0x0b7eac]
- (void)profileNavBarDidTapStar {
    DYVal r1, r2, r3;
    r1 = DYMsg(self, @selector(userForProfileShortcuts));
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
    r1 = DYMsg(self, @selector(searchItemController));
    r2 = DYMsg(objc_getClass("TKKSRuntime"), @selector(safePerformVoid:selectorName:), r1, @"searchButtonClicked");
    if (!r2) goto label_0x0b7f00;
    r3 = DYMsg(objc_getClass("TKKSRuntime"), @selector(log:), @"[ProfileNav] Search triggered via controller");
    goto label_0x0b7fa0;

label_0x0b7f00: ;
    r4 = DYMsg(v0, @selector(safeObjectFrom:selectors:), r1, @[@"searchBtn", @"searchItemView", @"searchBar"]);
    r5 = DYMsg(self, @selector(fireTapOnNativeView:), r4);
    if (!r5) goto label_0x0b7f38;
    r6 = DYMsg(objc_getClass("TKKSRuntime"), @selector(log:), @"[ProfileNav] Search triggered via controller view");
    goto label_0x0b7f9c;

label_0x0b7f38: ;
    r7 = DYMsg(self, @selector(findNativeNavContainerInHomeView));
    r8 = DYMsg(self, @selector(triggerNativeViewMatchingClassKeyword:inRoot:), @"SearchButton", r7);
    if ((r8 & 1)) goto label_0x0b7f74;
    r9 = DYMsg(self, @selector(triggerNativeViewMatchingClassKeyword:inRoot:), @"Search", r7);
    if (!r9) goto label_0x0b7f88;

label_0x0b7f74: ;
    r10 = DYMsg(objc_getClass("TKKSRuntime"), @selector(log:), @"[ProfileNav] Search triggered via navContainer scan");
    goto label_0x0b7f98;

label_0x0b7f88: ;
    r11 = DYMsg(self, @selector(openAWERouterURL:), @"aweme://search");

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
    r1 = DYMsg(self, @selector(sideBarEntranceAbility));
    r2 = DYCallSDK(NSSelectorFromString, @"openLeftSideBar", v30);
    if (!r1) goto label_0x0b8014;
    r3 = DYCallSDK(objc_opt_respondsToSelector, r1, r2);
    if (!(r3 & 1)) goto label_0x0b8014;
    r4 = DYMsg(r1, r2, v2);
    r5 = DYMsg(objc_getClass("TKKSRuntime"), @selector(log:), @"[ProfileNav] openLeftSideBar via AbilityImpl -> %d");
    if ((r4 & 1)) goto label_0x0b8180;

label_0x0b8014: ;
    r6 = DYMsg(self, @selector(moreFuncItemController));
    r7 = DYMsg(@[@"p_sidebarEntranceView", @"homeMoreBtn", @"moreFuncItemView"], @selector(countByEnumeratingWithState:objects:count:), &local_0x90, &local_0x160, 16);
    if (!r7) goto label_0x0b80e4;

label_0x0b8058: ;

label_0x0b805c: ;
    if ((*DYVal(v8)) == (*DYVal(v8))) goto label_0x0b806c;
    r8 = DYCallSDK(objc_enumerationMutation, @[@"p_sidebarEntranceView", @"homeMoreBtn", @"moreFuncItemView"]);

label_0x0b806c: ;
    r9 = DYMsg(objc_getClass("NSArray"), @selector(arrayWithObjects:count:), &local_0x158, 1);
    r10 = DYMsg(objc_getClass("TKKSRuntime"), @selector(safeObjectFrom:selectors:), r6, r9);
    if (!r10) goto label_0x0b80c4;
    r11 = DYMsg(self, @selector(fireTapOnNativeView:), r10);
    if (r11) goto label_0x0b8148;
    if ((0 + 1) < r7) goto label_0x0b805c;
    r12 = DYMsg(@[@"p_sidebarEntranceView", @"homeMoreBtn", @"moreFuncItemView"], @selector(countByEnumeratingWithState:objects:count:), &local_0x90, &local_0x160, 16);
    if (r12) goto label_0x0b8058;

label_0x0b80e4: ;
    r13 = DYMsg(self, @selector(findNativeNavContainerInHomeView));
    r14 = DYMsg(self, @selector(triggerNativeViewMatchingClassKeyword:inRoot:), @"SideBar", r13);
    if ((r14 & 1)) goto label_0x0b8134;
    r15 = DYMsg(self, @selector(triggerNativeViewMatchingClassKeyword:inRoot:), @"HomeMoreButton", r13);
    if ((r15 & 1)) goto label_0x0b8134;
    r16 = DYMsg(self, @selector(triggerNativeViewMatchingClassKeyword:inRoot:), @"MoreButton", r13);
    if (!r16) goto label_0x0b8198;
    r17 = DYMsg(objc_getClass("TKKSRuntime"), @selector(log:), @"[ProfileNav] Menu triggered via navContainer scan");
    goto label_0x0b8174;
    r18 = DYMsg(r13, @selector(class));
    r19 = DYCallSDK(NSStringFromClass, r18, @"[ProfileNav] Menu triggered via navContainer scan", r13);
    r20 = DYMsg(objc_getClass("TKKSRuntime"), @selector(log:), @"[ProfileNav] Menu triggered via %@ (%@)");

label_0x0b8174: ;
    if (stack_chk_guard != v8) goto label_0x0b84f4;
    return;

label_0x0b8198: ;
    r21 = DYMsg(objc_getClass("NSMutableArray"), @selector(array));
    if (!r13) goto label_0x0b81cc;
    r22 = DYMsg(objc_getClass("NSMutableArray"), @selector(arrayWithObject:), r13);
    goto label_0x0b81d8;

label_0x0b81cc: ;
    r23 = DYMsg(v0, @selector(array));

label_0x0b81d8: ;
    r24 = DYMsg(v0, @selector(count));
    if (!r24) goto label_0x0b8398;
    r25 = DYMsg(v0, @selector(firstObject));
    r26 = DYMsg(v0, @selector(removeObjectAtIndex:), 0);
    r27 = DYMsg(objc_getClass("UIControl"), @selector(class));
    r28 = DYCallSDK(objc_opt_isKindOfClass, r25, r27, 0);
    if (!(r28 & 1)) goto label_0x0b8244;
    r29 = DYMsg(r25, @selector(allTargets));
    r30 = DYMsg(r29, @selector(count));
    goto label_0x0b8248;

label_0x0b8244: ;
    r31 = DYMsg(r25, @selector(gestureRecognizers));
    r32 = DYMsg(r31, @selector(countByEnumeratingWithState:objects:count:), &local_0x50, &local_0xd8, 16);
    if (!r32) goto label_0x0b82b0;

label_0x0b8274: ;
    if ((*DYVal(v8)) == (*DYVal(v8))) goto label_0x0b8284;
    r33 = DYCallSDK(objc_enumerationMutation, r31);
    r34 = DYMsg(objc_getClass("UITapGestureRecognizer"), @selector(class));
    r35 = DYCallSDK(objc_opt_isKindOfClass, (*DYVal(v8))[0], r34);
    if ((r35 & 1)) goto label_0x0b82c4;
    if ((0 + 1) < r32) goto label_0x0b8278;
    r36 = DYMsg(r31, @selector(countByEnumeratingWithState:objects:count:), &local_0x50, &local_0xd8, 16);
    if (r36) goto label_0x0b8274;
    if (!0) goto label_0x0b8370;
    goto label_0x0b82cc;

label_0x0b82cc: ;
    r37 = DYMsg(r25, @selector(bounds));
    if (d2 <= d13) goto label_0x0b8374;
    r38 = DYMsg(r25, @selector(bounds));
    r39 = DYMsg(r25, @selector(convertRect:toView:), r13, v3);
    r40 = DYMsg(r25, @selector(class));
    r41 = DYCallSDK(NSStringFromClass, r40, r13);
    r42 = DYMsg(objc_getClass("NSString"), @selector(stringWithFormat:), @"%@(x=%.0.0f,ctrl=%d,gr=%d)");
    r43 = DYMsg(r21, @selector(addObject:), r42);
    r44 = DYCallSDK(CGRectGetMaxX, r41, r42);
    if (d0 <= d8) goto label_0x0b8374;
    r45 = DYCallSDK(CGRectGetMaxX, r44, r42);
    goto label_0x0b8374;

label_0x0b8370: ;

label_0x0b8374: ;
    r46 = DYMsg(r25, @selector(subviews));
    r47 = DYMsg(v0, @selector(addObjectsFromArray:), r46);
    goto label_0x0b81f0;

label_0x0b8398: ;
    if (!r25) goto label_0x0b83f4;
    r48 = DYMsg(objc_getClass("TKKSRuntime"), @selector(fireTapOnNativeView:), r25);
    if (!r48) goto label_0x0b83f4;
    r49 = DYMsg(r25, @selector(class));
    r50 = DYCallSDK(NSStringFromClass, r49, r25);
    r51 = DYMsg(r21, @selector(componentsJoinedByString:), @",");
    r52 = DYMsg(objc_getClass("TKKSRuntime"), @selector(log:), @"[ProfileNav] Menu triggered via rightmost %@ | all=[%@]");
    goto label_0x0b8454;

label_0x0b83f4: ;
    r53 = DYMsg(r50, @selector(profileSideBarComponent));
    r54 = DYMsg(objc_getClass("TKKSRuntime"), @selector(safePerform:selectorName:withObject:), r53, @"openSidebarBySchema:", @"");
    if (!r54) goto label_0x0b845c;
    r55 = DYMsg(r21, @selector(componentsJoinedByString:), @",");
    r56 = DYMsg(objc_getClass("TKKSRuntime"), @selector(log:), @"[ProfileNav] Menu triggered via openSidebarBySchema | all=[%@]");

label_0x0b8454: ;
    goto label_0x0b84e0;

label_0x0b845c: ;
    if (!r6) goto label_0x0b8478;
    r57 = DYMsg(r6, @selector(class));
    r58 = DYCallSDK(NSStringFromClass, r57);
    goto label_0x0b8480;

label_0x0b8478: ;

label_0x0b8480: ;
    if (!r1) goto label_0x0b84a0;
    r59 = DYMsg(r1, @selector(class));
    r60 = DYCallSDK(NSStringFromClass, r59);
    goto label_0x0b84a8;

label_0x0b84a0: ;
    r61 = DYMsg(r21, @selector(componentsJoinedByString:), @",");
    r62 = DYMsg(objc_getClass("TKKSRuntime"), @selector(log:), @"[ProfileNav] Menu fallback failed | ctrl=%@ ability=%@ navDump=[%@]");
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
    r1 = DYMsg(findTappableEditViewContainingText, @selector(length));
    if (!r1) goto label_0x0b859c;
    r2 = DYMsg(inView, @selector(class));
    r3 = DYCallSDK(NSStringFromClass, r2, v30, findTappableEditViewContainingText, inView);
    r4 = DYMsg(((r3 == 0) ? DYVal(@"" ) : DYVal(r3)), @selector(hasPrefix:), @"TKKS");
    if ((r4 & 1)) goto label_0x0b8784;
    r5 = DYMsg(objc_getClass("UIButton"), @selector(class));
    r6 = DYCallSDK(objc_opt_isKindOfClass, inView, r5, @"TKKS", inView);
    if (!(r6 & 1)) goto label_0x0b85a8;
    r7 = DYMsg(inView, @selector(currentTitle));
    r8 = DYMsg(r7, @selector(length));
    if (!r8) goto label_0x0b85a4;
    r9 = DYMsg(r7, @selector(containsString:), findTappableEditViewContainingText);
    if (!r9) goto label_0x0b85a4;
    goto label_0x0b8794;

label_0x0b859c: ;
    goto label_0x0b8798;
    r10 = DYMsg(objc_getClass("UILabel"), @selector(class));
    r11 = DYCallSDK(objc_opt_isKindOfClass, inView, r10);
    if (!(r11 & 1)) goto label_0x0b8718;
    r12 = DYMsg(inView, @selector(text));
    r13 = DYMsg(r12, @selector(length));
    if (!r13) goto label_0x0b8714;
    r14 = DYMsg(r12, @selector(containsString:), findTappableEditViewContainingText);
    if (!r14) goto label_0x0b8714;

label_0x0b85f0: ;
    if (0 > 3) goto label_0x0b870c;
    if (!inView) goto label_0x0b870c;
    r15 = DYMsg(inView, @selector(class));
    r16 = DYCallSDK(NSStringFromClass, r15);
    r17 = DYMsg(((r16 == 0) ? DYVal(@"" ) : DYVal(r16)), @selector(hasPrefix:), @"TKKS");
    if ((r17 & 1)) goto label_0x0b87b4;
    r18 = DYMsg(objc_getClass("UIControl"), @selector(class));
    r19 = DYCallSDK(objc_opt_isKindOfClass, inView, r18, @"TKKS");
    if ((r19 & 1)) goto label_0x0b87bc;
    r20 = DYMsg(inView, @selector(gestureRecognizers));
    r21 = DYMsg(r20, @selector(countByEnumeratingWithState:objects:count:), &local_0x60, (v29 - 0xe0), 16);
    if (!r21) goto label_0x0b86b0;

label_0x0b8670: ;
    if ((*DYVal(v8)) == (*DYVal(v8))) goto label_0x0b8680;
    r22 = DYCallSDK(objc_enumerationMutation, r20);

label_0x0b8680: ;
    r23 = DYMsg(objc_getClass("UITapGestureRecognizer"), @selector(class));
    r24 = DYCallSDK(objc_opt_isKindOfClass, v8[0], r23);
    if ((r24 & 1)) goto label_0x0b86e8;
    if ((0 + 1) < r21) goto label_0x0b8674;
    r25 = DYMsg(r20, @selector(countByEnumeratingWithState:objects:count:), &local_0x60, (v29 - 0xe0), 16);
    if (r25) goto label_0x0b8670;
    r26 = DYMsg((0 + 1), @selector(superview));
    goto label_0x0b85f0;

label_0x0b86e8: ;
    goto label_0x0b8790;
    r27 = DYMsg(inView, @selector(subviews));
    r28 = DYMsg(r27, @selector(countByEnumeratingWithState:objects:count:), &local_0x20, &local_0xa0, 16);
    if (!r28) goto label_0x0b8780;

label_0x0b8740: ;
    if ((*DYVal(v8)) == (*DYVal(v8))) goto label_0x0b8750;
    r29 = DYCallSDK(objc_enumerationMutation, r27);

label_0x0b8750: ;
    r30 = DYMsg(self, @selector(findTappableEditViewContainingText:inView:), findTappableEditViewContainingText, v8[0]);
    if (r30) goto label_0x0b878c;
    if ((0 + 1) < r28) goto label_0x0b8744;
    r31 = DYMsg(r27, @selector(countByEnumeratingWithState:objects:count:), &local_0x20, &local_0xa0, 16);
    if (r31) goto label_0x0b8740;

label_0x0b8784: ;
    goto label_0x0b8794;

label_0x0b8790: ;
    if (stack_chk_guard != v8) goto label_0x0b87c8;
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
    r1 = DYMsg(self, @selector(headerContainerVC));
    r2 = DYMsg(objc_getClass("TKKSRuntime"), @selector(safeObjectFrom:selectors:), r1, @[@"myProfileVC"]);
    r3 = DYMsg(objc_getClass("NSMutableArray"), @selector(array));
    r4 = DYMsg(self, @selector(headerContainerVC));
    r5 = DYMsg(r4, @selector(isViewLoaded));
    if (!r5) goto label_0x0b88a0;
    r6 = DYMsg(self, @selector(headerContainerVC));
    r7 = DYMsg(r6, @selector(view));
    if (!r7) goto label_0x0b88a4;
    r8 = DYMsg(self, @selector(headerContainerVC));
    r9 = DYMsg(r8, @selector(view));
    r10 = DYMsg(r3, @selector(addObject:), r9);
    r11 = DYMsg(r2, @selector(isViewLoaded));
    if (!r11) goto label_0x0b88dc;
    r12 = DYMsg(r2, @selector(view));
    if (!r12) goto label_0x0b88dc;
    r13 = DYMsg(r2, @selector(view));
    r14 = DYMsg(r3, @selector(addObject:), r13);

label_0x0b88dc: ;
    r15 = DYMsg(self, @selector(userHomeVC));
    r16 = DYMsg(r15, @selector(isViewLoaded));
    if (!r16) goto label_0x0b8950;
    r17 = DYMsg(self, @selector(userHomeVC));
    r18 = DYMsg(r17, @selector(view));
    if (!r18) goto label_0x0b8954;
    r19 = DYMsg(self, @selector(userHomeVC));
    r20 = DYMsg(r19, @selector(view));
    r21 = DYMsg(r3, @selector(addObject:), r20);
    r22 = DYMsg(r3, @selector(countByEnumeratingWithState:objects:count:), &local_0x50, (v29 - 0xe0), 16);
    if (!r22) goto label_0x0b8a20;

label_0x0b897c: ;
    if ((*DYVal(v8)) == (*DYVal(v8))) goto label_0x0b898c;
    r23 = DYCallSDK(objc_enumerationMutation, r3);

label_0x0b898c: ;
    r24 = DYMsg(@[@"编辑资料", @"编辑主页", @"编辑"], @selector(countByEnumeratingWithState:objects:count:), &local_0x10, &local_0x90, 16);
    if (!r24) goto label_0x0b89fc;

label_0x0b89a8: ;
    if ((*DYVal(v8)) == (*DYVal(v8))) goto label_0x0b89b8;
    r25 = DYCallSDK(objc_enumerationMutation, @[@"编辑资料", @"编辑主页", @"编辑"]);
    r26 = DYMsg(self, @selector(findTappableEditViewContainingText:inView:), (*DYVal(v8))[0], v8[0]);
    if (!r26) goto label_0x0b89e4;
    r27 = DYMsg(self, @selector(fireTapOnNativeView:), r26);
    if ((r27 & 1)) goto label_0x0b8a78;
    if ((0 + 1) < r24) goto label_0x0b89ac;
    r28 = DYMsg(@[@"编辑资料", @"编辑主页", @"编辑"], @selector(countByEnumeratingWithState:objects:count:), &local_0x10, &local_0x90, 16);
    if (r28) goto label_0x0b89a8;
    if ((0 + 1) < r22) goto label_0x0b8980;
    r29 = DYMsg(r3, @selector(countByEnumeratingWithState:objects:count:), &local_0x50, (v29 - 0xe0), 16);
    if (r29) goto label_0x0b897c;
    r30 = DYMsg(self, @selector(openAWERouterURL:), @"aweme://profile_edit");
    if ((r30 & 1)) goto label_0x0b8a84;
    r31 = DYMsg(self, @selector(openAWERouterURL:), @"snssdk1128://profile_edit");
    if ((r31 & 1)) goto label_0x0b8a84;
    r32 = DYMsg(self, @selector(openAWERouterURL:), @"aweme://user/profile/edit");
    if ((r32 & 1)) goto label_0x0b8a84;
    r33 = DYMsg(self, @selector(openAWERouterURL:), @"aweme://profile/edit");
    if ((r33 & 1)) goto label_0x0b8a84;
    r34 = DYMsg(objc_getClass("TKKSRuntime"), @selector(log:), @"[ProfileEdit] No native edit button or router available");
    goto label_0x0b8a84;
    if (stack_chk_guard != (*DYVal(v8))) goto label_0x0b8aa0;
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
    DYMsg(self, @selector(profileHeaderDidTapEditProfile));
    return;
}

// [0x0b8aa8..0x0b8e58]
- (void)profileHeaderDidTapAvatarPlus {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12, r13, r14, r15, r16;
    DYVal r17, r18, r19, r20, r21, r22, r23, r24, r25, r26, r27, r28, r29, r30, r31, r32;
    DYVal r33, r34, r35, r36, r37, r38, r39, r40, r41;
    DYVal local_0x30, local_0x70;
    DYVal cond, stack_chk_guard, v0, v8;
    r1 = DYMsg(self, @selector(nativeStoryPublishController));
    if (!r1) goto label_0x0b8b00;
    r2 = DYMsg(objc_getClass("TKKSRuntime"), @selector(safePerformVoid:selectorName:), r1, @"handleCustomTapAction");
    if (!r2) goto label_0x0b8b00;
    r3 = DYMsg(objc_getClass("TKKSRuntime"), @selector(log:), @"[ProfileAvatarPlus] Triggered captured objc_getClass("AWEProfileAvatarStoryPublishController")");
    goto label_0x0b8e40;

label_0x0b8b00: ;
    r4 = DYMsg(self, @selector(headerContainerVC));
    r5 = DYMsg(r4, @selector(isViewLoaded));
    if (!(r5 & 1)) goto label_0x0b8b2c;
    r6 = DYMsg(self, @selector(headerContainerVC));
    goto label_0x0b8b3c;

label_0x0b8b2c: ;
    r7 = DYMsg(self, @selector(userHomeVC));

label_0x0b8b3c: ;
    r8 = DYMsg(v0, @selector(view));
    r9 = DYMsg(self, @selector(findSubviewOfClassNameContaining:inView:depth:), @"AWEProfileAvatarCollectionViewCell", r8, 10);
    if (!r9) goto label_0x0b8cd8;
    r10 = DYMsg(objc_getClass("TKKSRuntime"), @selector(safeObjectFrom:selectors:), r9, @[@"delegate"]);
    r11 = DYMsg(objc_getClass("TKKSRuntime"), @selector(safeObjectFrom:selectors:), r10, @[@"subControllerManager"]);
    r12 = DYMsg(objc_getClass("TKKSRuntime"), @selector(safeObjectFrom:selectors:), r11, @[@"subControllers"]);
    r13 = DYMsg(objc_getClass("NSDictionary"), @selector(class));
    r14 = DYCallSDK(objc_opt_isKindOfClass, r12, r13, r11, @[@"subControllers"]);
    if (!(r14 & 1)) goto label_0x0b8c0c;
    r15 = DYMsg(r12, @selector(allValues));
    goto label_0x0b8c20;
    r16 = DYMsg(objc_getClass("NSArray"), @selector(class));
    r17 = DYCallSDK(objc_opt_isKindOfClass, r12, r16, r11, @[@"subControllers"]);
    r18 = DYMsg(((cond != 0) ? DYVal(r12 ) : DYVal(0)), @selector(countByEnumeratingWithState:objects:count:), &local_0x30, &local_0x70, 16);
    if (!r18) goto label_0x0b8cb8;

label_0x0b8c4c: ;
    if ((*DYVal(v8)) == @selector(iconOnlyMode)) goto label_0x0b8c5c;
    r19 = DYCallSDK(objc_enumerationMutation, ((cond != 0) ? DYVal(r12 ) : DYVal(0)));

label_0x0b8c5c: ;
    r20 = DYMsg(v8[0], @selector(class));
    r21 = DYCallSDK(NSStringFromClass, r20);
    r22 = DYMsg(r21, @selector(containsString:), @"AvatarStoryPublishController");
    if (!r22) goto label_0x0b8ca0;
    r23 = DYMsg(self, @selector(setNativeStoryPublishController:), v8[0]);
    r24 = DYMsg(objc_getClass("TKKSRuntime"), @selector(safePerformVoid:selectorName:), v8[0], @"handleCustomTapAction");
    if (r24) goto label_0x0b8d98;
    if ((0 + 1) < r18) goto label_0x0b8c50;
    r25 = DYMsg(((cond != 0) ? DYVal(r12 ) : DYVal(0)), @selector(countByEnumeratingWithState:objects:count:), &local_0x30, &local_0x70, 16);
    if (r25) goto label_0x0b8c4c;
    r26 = DYCallSDK(NSSelectorFromString, @"defaultCenter", &local_0x30, &local_0x70);
    if (!DYCallSDK(NSClassFromString, @"HTSServiceCenter")) goto label_0x0b8e28;
    r27 = DYCallSDK(objc_opt_respondsToSelector, DYCallSDK(NSClassFromString, @"HTSServiceCenter"), r26, &local_0x30, &local_0x70);
    if (!(r27 & 1)) goto label_0x0b8e28;
    r28 = DYMsg(DYCallSDK(NSClassFromString, @"HTSServiceCenter"), r26, &local_0x30);
    r29 = DYCallSDK(objc_getProtocol, "AWEStory25CameraService", r26, &local_0x30, &local_0x70);
    r30 = DYCallSDK(NSSelectorFromString, @"getProtocolService:", r26, &local_0x30, &local_0x70);
    if (!r29) goto label_0x0b8d54;
    r31 = DYCallSDK(objc_opt_respondsToSelector, r28, r30, &local_0x30, &local_0x70);
    if (!(r31 & 1)) goto label_0x0b8d54;
    r32 = DYMsg(r28, r30, r29);
    if (r32) goto label_0x0b8dcc;

label_0x0b8d54: ;
    r33 = DYCallSDK(NSSelectorFromString, @"getService:");
    if (!DYCallSDK(NSClassFromString, @"_TtC17AWEStorySwiftImpl20Story25CameraService")) goto label_0x0b8dcc;
    r34 = DYCallSDK(objc_opt_respondsToSelector, r28, r33);
    if (!(r34 & 1)) goto label_0x0b8dc8;
    r35 = DYMsg(r28, r33, DYCallSDK(NSClassFromString, @"_TtC17AWEStorySwiftImpl20Story25CameraService"));
    goto label_0x0b8dcc;
    r36 = DYMsg(objc_getClass("TKKSRuntime"), @selector(log:), @"[ProfileAvatarPlus] Triggered scanned AvatarStoryPublishController");
    goto label_0x0b8e38;

label_0x0b8dc8: ;

label_0x0b8dcc: ;
    r37 = DYCallSDK(NSSelectorFromString, @"enterStory25SocialCameraWithShootWay:enterFrom:");
    if (!0) goto label_0x0b8e1c;
    r38 = DYCallSDK(objc_opt_respondsToSelector, 0, r37);
    if (!(r38 & 1)) goto label_0x0b8e1c;
    r39 = DYMsg(0, r37, @"personal_homepage_profile_photo");
    r40 = DYMsg(objc_getClass("TKKSRuntime"), @selector(log:), @"[ProfileAvatarPlus] Triggered objc_getClass("AWEStory25CameraService") directly");
    goto label_0x0b8e38;

label_0x0b8e28: ;
    r41 = DYMsg(objc_getClass("TKKSRuntime"), @selector(log:), @"[ProfileAvatarPlus] No native story publish entry available");
    if (stack_chk_guard != v8) goto label_0x0b8e54;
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
    r1 = DYMsg(objc_getClass("NSNull"), @selector(null));
    r2 = DYMsg(objc_getClass("NSArray"), @selector(arrayWithObjects:count:), (v29 - 0xa8), 1);
    r3 = DYMsg(objc_getClass("NSDictionary"), @selector(dictionaryWithObjects:forKeys:count:), (v29 - 0x90), (v29 - 0xa0), 2);
    r4 = DYMsg(objc_getClass("NSNull"), @selector(null));
    r5 = DYMsg(objc_getClass("NSArray"), @selector(arrayWithObjects:count:), (v29 - 0xd0), 1);
    r6 = DYMsg(objc_getClass("NSDictionary"), @selector(dictionaryWithObjects:forKeys:count:), (v29 - 0xb8), (v29 - 0xc8), 2);
    r7 = DYMsg(objc_getClass("NSNull"), @selector(null));
    r8 = DYMsg(objc_getClass("NSArray"), @selector(arrayWithObjects:count:), (v29 - 0x100), 2);
    r9 = DYMsg(objc_getClass("NSDictionary"), @selector(dictionaryWithObjects:forKeys:count:), (v29 - 0xe0), (v29 - 0xf0), 2);
    r10 = DYMsg(objc_getClass("NSArray"), @selector(arrayWithObjects:count:), (v29 - 0x80), 4);
    r11 = DYMsg(r10, @selector(countByEnumeratingWithState:objects:count:), &local_0x40, &local_0x90, 16);
    if (!r11) goto label_0x0b92d0;

label_0x0b9054: ;
    if ((*DYVal(v8)) == g_data_0x802a58) goto label_0x0b9068;
    r12 = DYCallSDK(objc_enumerationMutation, r10);

label_0x0b9068: ;
    r13 = DYMsg(v8[0], @selector(objectForKeyedSubscript:), @"sel");
    r14 = DYCallSDK(NSSelectorFromString, r13, @"sel");
    r15 = DYCallSDK(objc_opt_respondsToSelector, invokeQuickSwitchOnTarget, r14, @"sel");
    if (!(r15 & 1)) goto label_0x0b9248;
    r16 = DYMsg(v8[0], @selector(objectForKeyedSubscript:), @"args");
    r17 = DYCallSDK(NSSelectorFromString, r13, r14, @"args");
    if (!invokeQuickSwitchOnTarget) goto label_0x0b9234;
    if (!r17) goto label_0x0b9234;
    r18 = DYCallSDK(objc_opt_respondsToSelector, invokeQuickSwitchOnTarget, r17, @"args");
    if (!(r18 & 1)) goto label_0x0b9234;
    r19 = DYMsg(invokeQuickSwitchOnTarget, @selector(methodSignatureForSelector:), r17);
    if (!r19) goto label_0x0b9234;
    r20 = DYMsg(objc_getClass("NSInvocation"), @selector(invocationWithMethodSignature:), r19);
    r21 = DYMsg(r20, @selector(setTarget:), invokeQuickSwitchOnTarget);
    r22 = DYMsg(r20, @selector(setSelector:), r17);
    r23 = DYMsg(r19, @selector(numberOfArguments));

label_0x0b911c: ;
    if (2 >= r23) goto label_0x0b9258;
    r24 = DYMsg(r19, @selector(getArgumentTypeAtIndex:), 2);
    if (!r24) goto label_0x0b925c;
    if (((*DYVal(r24)) - 0x23) > 48) goto label_0x0b9178;
    if (((*DYVal(r24)) - 0x23) != 48) goto label_0x0b919c;
    if (((*DYVal(r24)) - 0x23) != 48) goto label_0x0b91ac;
    if (((*DYVal(r24)) - 0x23) != 48) goto label_0x0b91a4;

label_0x0b9178: ;
    if ((w8 - 0x63) > 16) goto label_0x0b925c;
    return ((0xb919c + (DYVal(0x5c2191)[(w8 - 0x63)] << 2)))();

label_0x0b919c: ;
    goto label_0x0b9228;

label_0x0b91a4: ;
    goto label_0x0b9228;

label_0x0b91ac: ;
    r25 = DYMsg(r16, @selector(count));
    if (0 >= r25) goto label_0x0b9214;
    r26 = DYMsg(r16, @selector(objectAtIndexedSubscript:), 0);
    r27 = DYMsg(objc_getClass("NSNull"), @selector(null));

label_0x0b9214: ;
    r28 = DYMsg(r20, @selector(setArgument:atIndex:), &local_0x88, 2);
    goto label_0x0b922c;
    r29 = DYMsg(r20, @selector(setArgument:atIndex:), &local_0x88, 2);

label_0x0b922c: ;
    goto label_0x0b911c;
    if ((0 + 1) < r19) goto label_0x0b905c;
    goto label_0x0b9294;
    r30 = DYMsg(r20, @selector(invoke));
    if ((2 + 1) >= r23) goto label_0x0b92ac;
    goto label_0x0b9248;
    r31 = DYMsg(r10, @selector(countByEnumeratingWithState:objects:count:), &local_0x40, &local_0x90, 16);
    if (r31) goto label_0x0b9054;
    goto label_0x0b92d8;
    r32 = DYMsg(objc_getClass("TKKSRuntime"), @selector(log:), @"[AccountSwitch] 通过 %@ -> %@ 拉起账号切换");
    goto label_0x0b92dc;

label_0x0b92d0: ;

label_0x0b92d8: ;

label_0x0b92dc: ;
    if (stack_chk_guard != v8) goto label_0x0b9308;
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
    if (!DYCallSDK(NSClassFromString, @"HTSServiceCenter")) goto label_0x0b9568;
    r1 = DYCallSDK(NSSelectorFromString, @"defaultCenter", v30);
    r2 = DYCallSDK(objc_opt_respondsToSelector, DYCallSDK(NSClassFromString, @"HTSServiceCenter"), r1);
    if (!(r2 & 1)) goto label_0x0b9568;
    r3 = DYMsg(DYCallSDK(NSClassFromString, @"HTSServiceCenter"), r1, v2);
    if (!r3) goto label_0x0b9568;
    r4 = DYMsg(@[@"AWEAccountService", @"AWEUserService", @"AWEUserAccountService", @"AWEKmpCJAccountService", @"AWEProfileQuickSwitchAccountProtocol"], @selector(countByEnumeratingWithState:objects:count:), &local_0xa0, (v29 - 0xe0), 16);
    if (!r4) goto label_0x0b94b8;

label_0x0b9384: ;
    if ((*DYVal(v8)) == (*stack_chk_guard)) goto label_0x0b93a0;
    r5 = DYCallSDK(objc_enumerationMutation, @[@"AWEAccountService", @"AWEUserService", @"AWEUserAccountService", @"AWEKmpCJAccountService", @"AWEProfileQuickSwitchAccountProtocol"]);

label_0x0b93a0: ;
    r6 = DYMsg(v8[0], @selector(UTF8String));
    r7 = DYCallSDK(objc_getProtocol, r6);
    if (!r7) goto label_0x0b9498;
    r8 = DYMsg(@[@"getProtocolService:", @"serviceWithProtocol:", @"getServiceWithProtocol:", @"protocolService:"], @selector(countByEnumeratingWithState:objects:count:), &local_0x60, &local_0x160, 16);
    if (!r8) goto label_0x0b948c;

label_0x0b93e0: ;
    if ((*DYVal(v8)) == (*DYVal(v8))) goto label_0x0b93f0;
    r9 = DYCallSDK(objc_enumerationMutation, @[@"getProtocolService:", @"serviceWithProtocol:", @"getServiceWithProtocol:", @"protocolService:"]);

label_0x0b93f0: ;
    r10 = DYCallSDK(NSSelectorFromString, v8[0]);
    r11 = DYCallSDK(objc_opt_respondsToSelector, r3, r10);
    if (!(r11 & 1)) goto label_0x0b9420;
    r12 = DYMsg(r3, r10, r7);
    if (r12) goto label_0x0b9440;
    if ((0 + 1) < r8) goto label_0x0b93e4;
    r13 = DYMsg(@[@"getProtocolService:", @"serviceWithProtocol:", @"getServiceWithProtocol:", @"protocolService:"], @selector(countByEnumeratingWithState:objects:count:), &local_0x60, &local_0x160, 16);
    if (r13) goto label_0x0b93e0;
    goto label_0x0b9480;

label_0x0b9440: ;
    r14 = DYMsg(objc_getClass("NSString"), @selector(stringWithFormat:), @"协议 %@");
    r15 = DYMsg(self, @selector(invokeQuickSwitchOnTarget:label:), v0, r14);
    if ((r15 & 1)) goto label_0x0b9584;

label_0x0b9480: ;
    goto label_0x0b9490;

label_0x0b948c: ;
    if ((0 + 1) < r4) goto label_0x0b938c;
    r16 = DYMsg(@[@"AWEAccountService", @"AWEUserService", @"AWEUserAccountService", @"AWEKmpCJAccountService", @"AWEProfileQuickSwitchAccountProtocol"], @selector(countByEnumeratingWithState:objects:count:), &local_0xa0, (v29 - 0xe0), 16);
    if (r16) goto label_0x0b9384;
    r17 = DYMsg(@[@"AWEAccountServiceImpl", @"AWEKmpCJAccountServiceImpl", @"AWEUserServiceImpl"], @selector(countByEnumeratingWithState:objects:count:), &local_0x20, &local_0xe0, 16);
    if (!r17) goto label_0x0b9560;

label_0x0b94e4: ;
    if ((*DYVal(v8)) == (*DYVal(v8))) goto label_0x0b94f4;
    r18 = DYCallSDK(objc_enumerationMutation, @[@"AWEAccountServiceImpl", @"AWEKmpCJAccountServiceImpl", @"AWEUserServiceImpl"]);

label_0x0b94f4: ;
    if (!DYCallSDK(NSClassFromString, v8[0])) goto label_0x0b9548;
    r19 = DYCallSDK(NSSelectorFromString, @"getService:");
    r20 = DYCallSDK(objc_opt_respondsToSelector, r3, r19);
    if (!(r20 & 1)) goto label_0x0b9548;
    r21 = DYMsg(r3, r19, DYCallSDK(NSClassFromString, v8[0]));
    if (!r21) goto label_0x0b9544;
    r22 = DYMsg(self, @selector(invokeQuickSwitchOnTarget:label:), r21, v8[0]);
    if ((r22 & 1)) goto label_0x0b9588;
    if ((0 + 1) < r17) goto label_0x0b94e8;
    r23 = DYMsg(@[@"AWEAccountServiceImpl", @"AWEKmpCJAccountServiceImpl", @"AWEUserServiceImpl"], @selector(countByEnumeratingWithState:objects:count:), &local_0x20, &local_0xe0, 16);
    if (r23) goto label_0x0b94e4;

label_0x0b9560: ;
    goto label_0x0b9590;

label_0x0b9568: ;
    if (stack_chk_guard != v8) goto label_0x0b9598;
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
    r1 = DYMsg(objc_getClass("TKKSConfig"), @selector(shared));
    r2 = DYMsg(r1, @selector(profileGlassEnabled));
    if (!r2) goto label_0x0b96dc;
    r3 = DYMsg(self, @selector(findNativeNavContainerInHomeView));
    if (r3) goto label_0x0b9644;
    r4 = DYMsg(self, @selector(userHomeVC));
    r5 = DYMsg(r4, @selector(isViewLoaded));
    if (!(r5 & 1)) goto label_0x0b9638;
    r6 = DYMsg(self, @selector(userHomeVC));
    r7 = DYMsg(r6, @selector(view));
    goto label_0x0b9640;
    r8 = DYMsg(@[@"QuickSwitchAccount", @"AccountQuickSwitch", @"SwitchAccount", @"AccountSwitch", @"AccountEntry", @"MultiAccount"], @selector(countByEnumeratingWithState:objects:count:), &local_0x10, &local_0x58, 16);
    if (!r8) goto label_0x0b96a8;

label_0x0b9668: ;
    if ((*DYVal(v8)) == @selector(iconOnlyMode)) goto label_0x0b9678;
    r9 = DYCallSDK(objc_enumerationMutation, @[@"QuickSwitchAccount", @"AccountQuickSwitch", @"SwitchAccount", @"AccountSwitch", @"AccountEntry", @"MultiAccount"]);

label_0x0b9678: ;
    r10 = DYMsg(self, @selector(triggerNativeViewMatchingClassKeyword:inRoot:), v8[0], 0);
    if (r10) goto label_0x0b96c4;
    if ((0 + 1) < r8) goto label_0x0b966c;
    r11 = DYMsg(@[@"QuickSwitchAccount", @"AccountQuickSwitch", @"SwitchAccount", @"AccountSwitch", @"AccountEntry", @"MultiAccount"], @selector(countByEnumeratingWithState:objects:count:), &local_0x10, &local_0x58, 16);
    if (r11) goto label_0x0b9668;

label_0x0b96a8: ;
    r12 = DYMsg(self, @selector(invokeNativeQuickSwitchService));
    if ((r12 & 1)) goto label_0x0b96d8;
    goto label_0x0b96d4;

label_0x0b96d4: ;
    r13 = DYMsg(v0, @selector(log:), v2);
    if (stack_chk_guard != v8) goto label_0x0b96fc;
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
    r1 = DYMsg(objc_getClass("TKKSConfig"), @selector(shared));
    r2 = DYMsg(r1, @selector(profileGlassEnabled));
    if (!r2) goto label_0x0b97e0;
    r3 = DYMsg(profileHeaderDidTapMentionURL, @selector(absoluteString));
    r4 = DYMsg(r3, @selector(length));
    if (!r4) goto label_0x0b97e4;
    r5 = DYMsg(objc_getClass("NSProcessInfo"), @selector(processInfo));
    r6 = DYMsg(r5, @selector(systemUptime));
    r7 = DYMsg(profileHeaderDidTapMentionURL, @selector(absoluteString));
    r8 = DYMsg(self, @selector(openAWERouterURL:), r7);
    r9 = DYMsg(profileHeaderDidTapMentionURL, @selector(absoluteString));
    r10 = DYMsg(objc_getClass("TKKSRuntime"), @selector(log:), @"[ProfileBio] Own profile mention opened=%d delay=%.0fms url=%@");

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
    r1 = DYMsg(objc_getClass("TKKSRuntime"), @selector(safeObjectFrom:selectors:), captureSocialStatisticComponentsFromSectionController, @[@"components"]);
    r2 = DYMsg(objc_getClass("NSDictionary"), @selector(class));
    r3 = DYCallSDK(objc_opt_isKindOfClass, r1, r2, captureSocialStatisticComponentsFromSectionController, @[@"components"]);
    if (!(r3 & 1)) goto label_0x0b9860;
    r4 = DYMsg(r1, @selector(allValues));
    goto label_0x0b9878;
    r5 = DYMsg(objc_getClass("NSArray"), @selector(class));
    r6 = DYCallSDK(objc_opt_isKindOfClass, r4, r5, captureSocialStatisticComponentsFromSectionController, @[@"components"]);
    if (!(r6 & 1)) goto label_0x0b9874;
    goto label_0x0b9878;

label_0x0b9874: ;
    r7 = DYMsg(0, @selector(countByEnumeratingWithState:objects:count:), &local_0x10, &local_0x50, 16);
    if (!r7) goto label_0x0b9940;

label_0x0b98a4: ;
    if ((*DYVal(v8)) == (*DYVal(v8))) goto label_0x0b98b4;
    r8 = DYCallSDK(objc_enumerationMutation, 0);

label_0x0b98b4: ;
    r9 = DYMsg(v8[0], @selector(class));
    r10 = DYCallSDK(NSStringFromClass, r9);
    r11 = DYMsg(r10, @selector(containsString:), @"PraiseComponent");
    if (!r11) goto label_0x0b98e4;
    r12 = DYMsg(self, @selector(setPraiseComponent:), v8[0]);
    goto label_0x0b9928;
    r13 = DYMsg(r10, @selector(containsString:), @"MutualComponent");
    if (!r13) goto label_0x0b98f8;
    r14 = DYMsg(self, @selector(setMutualComponent:), v8[0]);
    goto label_0x0b9928;
    r15 = DYMsg(r10, @selector(containsString:), @"FollowComponent");
    if (!r15) goto label_0x0b990c;
    r16 = DYMsg(self, @selector(setFollowComponent:), v8[0]);
    goto label_0x0b9928;

label_0x0b990c: ;
    r17 = DYMsg(r10, @selector(containsString:), @"FansComponent");
    if (!r17) goto label_0x0b9928;
    r18 = DYMsg(self, @selector(setFansComponent:), v8[0]);
    if ((0 + 1) < r7) goto label_0x0b98a8;
    r19 = DYMsg(0, @selector(countByEnumeratingWithState:objects:count:), &local_0x10, &local_0x50, 16);
    if (r19) goto label_0x0b98a4;
    if (stack_chk_guard != v8) goto label_0x0b995c;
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
    r1 = DYMsg(self, @selector(socialStatisticSectionController));
    if (!r1) goto label_0x0b99b0;
    r2 = DYMsg(self, @selector(socialStatisticSectionController));
    r3 = DYMsg(self, @selector(captureSocialStatisticComponentsFromSectionController:), r2);

label_0x0b99b0: ;
    if (profileHeaderDidTapStatAtIndex > 3) goto label_0x0b9cd8;
    ((0xb99d0 + (DYVal(0x5c21a2)[profileHeaderDidTapStatAtIndex] << 2)))();
    return;
    r4 = DYMsg(self, @selector(praiseComponent));
    goto label_0x0b9a4c;
    r5 = DYMsg(self, @selector(followComponent));
    goto label_0x0b9a4c;
    r6 = DYMsg(self, @selector(fansComponent));
    goto label_0x0b9a4c;
    r7 = DYMsg(self, @selector(mutualComponent));

label_0x0b9a4c: ;

label_0x0b9a50: ;
    r8 = DYMsg(self, @selector(socialStatisticSectionController));
    r9 = DYCallSDK(NSSelectorFromString, @"socialStatisticCellDidClickItemId:");
    if (!r8) goto label_0x0b9adc;
    if (!r7) goto label_0x0b9adc;
    r10 = DYCallSDK(objc_opt_respondsToSelector, r8, r9);
    if (!(r10 & 1)) goto label_0x0b9adc;
    r11 = DYMsg(objc_getClass("TKKSRuntime"), @selector(safeIntegerFrom:selectors:defaultValue:), r7, @[@"itemId"], -1);
    if (((r11 >> 63) & 1)) goto label_0x0b9adc;
    r12 = DYMsg(r8, r9, r11);
    r13 = DYMsg(r7, @selector(class));
    r14 = DYCallSDK(NSStringFromClass, r13, r9, r11, @[@"itemId"]);
    r15 = DYMsg(objc_getClass("TKKSRuntime"), @selector(log:), @"[ProfileStat] Triggered secCtrl socialStatisticCellDidClickItemId:%ld for index=%ld (%@)");
    goto label_0x0ba07c;

label_0x0b9adc: ;
    r16 = DYMsg(self, @selector(mySocialStatisticView));
    if (!r16) goto label_0x0b9c54;

label_0x0b9afc: ;
    r17 = DYMsg(@"互关", @selector(length));
    if (!r17) goto label_0x0b9cd0;
    r18 = DYMsg(objc_getClass("TKKSRuntime"), @selector(safeObjectFrom:selectors:), r16, @[@"titleLabels"]);
    r19 = DYMsg(objc_getClass("TKKSRuntime"), @selector(safeObjectFrom:selectors:), r16, @[@"itemOrder"]);
    r20 = DYMsg(objc_getClass("TKKSRuntime"), @selector(safeObjectFrom:selectors:), r16, @[@"itemContainers"]);
    r21 = DYMsg(objc_getClass("TKKSRuntime"), @selector(safeObjectFrom:selectors:), r16, @[@"itemClickHandler"]);
    r22 = DYMsg(objc_getClass("NSDictionary"), @selector(class));
    r23 = DYCallSDK(objc_opt_isKindOfClass, r18, r22, r16, @[@"itemClickHandler"]);
    if (!(r23 & 1)) goto label_0x0b9cec;
    r24 = DYMsg(r18, @selector(countByEnumeratingWithState:objects:count:), &local_0x80, &local_0xc0, 16);
    if (!r24) goto label_0x0b9d98;

label_0x0b9bd0: ;
    if ((*DYVal(v8)) == @selector(iconOnlyMode)) goto label_0x0b9be0;
    r25 = DYCallSDK(objc_enumerationMutation, r18);

label_0x0b9be0: ;
    r26 = DYMsg(r18, @selector(objectForKeyedSubscript:), v8[0]);
    r27 = DYMsg(objc_getClass("UILabel"), @selector(class));
    r28 = DYCallSDK(objc_opt_isKindOfClass, r26, r27, v8[0]);
    if (!(r28 & 1)) goto label_0x0b9c24;
    r29 = DYMsg(r26, @selector(text));
    r30 = DYMsg(r29, @selector(containsString:), @"互关");
    if (r30) goto label_0x0b9d70;
    if ((0 + 1) < r24) goto label_0x0b9bd4;
    r31 = DYMsg(r18, @selector(countByEnumeratingWithState:objects:count:), &local_0x80, &local_0xc0, 16);
    if (r31) goto label_0x0b9bd0;
    goto label_0x0b9e08;

label_0x0b9c54: ;
    r32 = DYMsg(r18, @selector(headerContainerVC));
    r33 = DYMsg(r32, @selector(isViewLoaded));
    if (!r33) goto label_0x0b9d60;
    r34 = DYMsg(r18, @selector(headerContainerVC));
    r35 = DYMsg(r34, @selector(view));
    r36 = DYMsg(r18, @selector(findSubviewOfClassNameContaining:inView:depth:), @"SocialStatisticView", r35, 10);
    if (!r36) goto label_0x0b9db8;
    goto label_0x0b9afc;

label_0x0b9cd0: ;
    goto label_0x0b9ee4;

label_0x0b9cd8: ;
    goto label_0x0b9a50;

label_0x0b9cec: ;
    r37 = DYMsg(objc_getClass("NSArray"), @selector(class));
    r38 = DYCallSDK(objc_opt_isKindOfClass, r18, r37);
    if (!(r38 & 1)) goto label_0x0b9d8c;
    r39 = DYMsg(r18, @selector(count));
    if (0 >= r39) goto label_0x0b9da4;
    r40 = DYMsg(r18, @selector(objectAtIndexedSubscript:), 0);
    r41 = DYMsg(DYVal(0)[0xbf8], @selector(class));
    r42 = DYCallSDK(objc_opt_isKindOfClass, r40, r41, 0);
    if (!(r42 & 1)) goto label_0x0b9d54;
    r43 = DYMsg(r40, @selector(text));
    r44 = DYMsg(r43, @selector(containsString:), @"互关");
    if (r44) goto label_0x0ba098;
    goto label_0x0b9d0c;

label_0x0b9d60: ;
    goto label_0x0b9ee4;

label_0x0b9d70: ;
    r45 = DYCallSDK(objc_opt_respondsToSelector, r44, @selector(integerValue));
    if (!(r45 & 1)) goto label_0x0b9dc8;
    r46 = DYMsg(r44, @selector(integerValue));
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
    r47 = DYMsg(objc_getClass("NSDictionary"), @selector(class));
    r48 = DYCallSDK(objc_opt_isKindOfClass, r20, r47);
    if (!(r48 & 1)) goto label_0x0b9dfc;
    r49 = DYMsg(r20, @selector(objectForKeyedSubscript:), r34);
    goto label_0x0b9e00;

label_0x0b9dfc: ;

label_0x0b9e00: ;

label_0x0b9e08: ;

label_0x0b9e0c: ;
    if (!(0 + 1)) goto label_0x0b9e50;
    if (((-1 >> 63) & 1)) goto label_0x0b9e50;
    r50 = DYCallSDK(objc_opt_respondsToSelector, (0 + 1), @"互关");
    if (!(r50 & 1)) goto label_0x0b9e50;
    r51 = DYMsg((0 + 1), @"互关", -1);
    goto label_0x0b9ea8;

label_0x0b9e50: ;
    if (((-1 >> 63) & 1)) goto label_0x0b9e88;
    if (!r21) goto label_0x0b9e88;
    r52 = (r21[0x10])(r21, -1);
    r53 = DYMsg(objc_getClass("TKKSRuntime"), @selector(log:), @"[ProfileStat] Triggered statView.itemClickHandler(%ld) for %@");
    goto label_0x0b9eac;

label_0x0b9e88: ;
    if (!0) goto label_0x0b9ec4;
    r54 = DYMsg(self, @selector(fireTapOnNativeView:), 0);
    if (!r54) goto label_0x0b9ec4;

label_0x0b9ea8: ;
    r55 = DYMsg(v0, @selector(log:), v2);
    goto label_0x0ba074;

label_0x0b9ee4: ;
    if (!r7) goto label_0x0b9f34;
    r56 = DYMsg(objc_getClass("TKKSRuntime"), @selector(safePerformVoid:selectorName:), r7, @"onClick");
    if (!r56) goto label_0x0b9f34;
    r57 = DYMsg(r7, @selector(class));
    r58 = DYCallSDK(NSStringFromClass, r57, r7, @"onClick");

label_0x0b9f2c: ;
    r59 = DYMsg(v0, @selector(log:), v2);
    goto label_0x0ba074;

label_0x0b9f34: ;
    r60 = DYMsg(r58, @selector(headerContainerVC));
    r61 = DYMsg(r60, @selector(isViewLoaded));
    if (!r61) goto label_0x0b9fc4;
    r62 = DYMsg(0, @selector(length));
    if (!r62) goto label_0x0b9fc8;
    r63 = DYMsg(r58, @selector(headerContainerVC));
    r64 = DYMsg(r63, @selector(view));
    r65 = DYMsg(r58, @selector(findButtonContainingText:inView:), 0, r64);
    if (!r65) goto label_0x0b9fc4;
    r66 = DYMsg(r58, @selector(fireTapOnNativeView:), r65);
    if (!r66) goto label_0x0b9fc4;
    goto label_0x0b9f2c;

label_0x0b9fc8: ;
    if (!(0 + 1)) goto label_0x0b9ff8;
    r67 = DYMsg((0 + 1), @selector(class));
    r68 = DYCallSDK(NSStringFromClass, r67);
    if (!(0 & 1)) goto label_0x0ba004;

label_0x0b9fec: ;
    goto label_0x0ba018;

label_0x0b9ff8: ;
    if ((0 & 1)) goto label_0x0b9fec;
    r69 = DYMsg(0, @selector(class));
    r70 = DYCallSDK(NSStringFromClass, r69);

label_0x0ba018: ;
    if (!r7) goto label_0x0ba038;
    r71 = DYMsg(r7, @selector(class));
    r72 = DYCallSDK(NSStringFromClass, r71);
    goto label_0x0ba040;

label_0x0ba038: ;

label_0x0ba040: ;
    r73 = DYMsg(objc_getClass("TKKSRuntime"), @selector(log:), @"[ProfileStat] Tap unresolved for index=%ld (%@) | secCtrl=%@ statView=%@ comp=%@");
    if (!r7) goto label_0x0ba064;

label_0x0ba064: ;
    if ((0 & 1)) goto label_0x0ba06c;

label_0x0ba06c: ;
    if (!(0 + 1)) goto label_0x0ba078;

label_0x0ba078: ;

label_0x0ba07c: ;
    if (stack_chk_guard != v8) goto label_0x0ba154;
    return;

label_0x0ba098: ;
    r74 = DYMsg(r58[0xc48], @selector(class));
    r75 = DYCallSDK(objc_opt_isKindOfClass, r34, r74);
    if (!(r75 & 1)) goto label_0x0ba0e8;
    r76 = DYMsg(r34, @selector(count));
    if (0 >= r76) goto label_0x0ba0f8;
    r77 = DYMsg(r34, @selector(objectAtIndexedSubscript:), 0);
    r78 = DYCallSDK(objc_opt_respondsToSelector, r77, @selector(integerValue), 0);
    if (!(r78 & 1)) goto label_0x0ba100;
    r79 = DYMsg(r77, @selector(integerValue));
    goto label_0x0ba104;

label_0x0ba0e8: ;
    goto label_0x0ba10c;

label_0x0ba0f8: ;
    goto label_0x0ba10c;

label_0x0ba100: ;

label_0x0ba10c: ;
    r80 = DYMsg(r79[0xc48], @selector(class));
    r81 = DYCallSDK(objc_opt_isKindOfClass, 0, r80);
    if (!(r81 & 1)) goto label_0x0ba148;
    r82 = DYMsg(0, @selector(count));
    if (0 >= r82) goto label_0x0ba148;
    r83 = DYMsg(0, @selector(objectAtIndexedSubscript:), 0);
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
    r1 = DYMsg(objc_getClass("TKKSConfig"), @selector(shared));
    r2 = DYMsg(r1, @selector(profileGlassEnabled));
    if (!r2) goto label_0x0ba2cc;
    r3 = DYMsg(objc_getClass("TKKSRuntime"), @selector(safeObjectFrom:selectors:), clearPageViewControllerBackgrounds, @[@"pageViewController"]);
    r4 = DYMsg(objc_getClass("UIViewController"), @selector(class));
    r5 = DYCallSDK(objc_opt_isKindOfClass, r3, r4, clearPageViewControllerBackgrounds, @[@"pageViewController"]);
    if (!(r5 & 1)) goto label_0x0ba2c8;
    r6 = DYMsg(r3, @selector(isViewLoaded));
    if (!r6) goto label_0x0ba234;
    r7 = DYMsg(r3, @selector(view));
    r8 = DYCallSDK(objc_setAssociatedObject, r7, g_data_0x88b2b0, kCFBooleanTrue, 1);
    r9 = DYMsg(objc_getClass("UIColor"), @selector(clearColor));
    r10 = DYMsg(r3, @selector(view));
    r11 = DYMsg(r10, @selector(setBackgroundColor:), r9);
    r12 = DYMsg(r3, @selector(view));
    r13 = DYMsg(self, @selector(clearContainerBackgroundsInView:maxDepth:), r12, 12);

label_0x0ba234: ;
    r14 = DYMsg(objc_getClass("TKKSRuntime"), @selector(safeObjectFrom:selectors:), r3, @[@"scrollView", @"contentScrollView"]);
    r15 = DYMsg(objc_getClass("UIView"), @selector(class));
    r16 = DYCallSDK(objc_opt_isKindOfClass, r14, r15, r3, @[@"scrollView", @"contentScrollView"]);
    if (!(r16 & 1)) goto label_0x0ba278;
    r17 = DYMsg(objc_getClass("UIColor"), @selector(clearColor));
    r18 = DYMsg(r14, @selector(setBackgroundColor:), r17);
    r19 = DYMsg(r3, @selector(childViewControllers));
    r20 = DYMsg(r19, @selector(countByEnumeratingWithState:objects:count:), &local_0x0, &local_0x48, 16);
    if (!r20) goto label_0x0ba2c0;

label_0x0ba294: ;
    if ((*DYVal(v8)) == @selector(iconOnlyMode)) goto label_0x0ba2a4;
    r21 = DYCallSDK(objc_enumerationMutation, r19);
    r22 = DYMsg(self, @selector(styleChildListViewController:), (*DYVal(v8))[0]);
    if ((0 + 1) < r20) goto label_0x0ba298;
    r23 = DYMsg(r19, @selector(countByEnumeratingWithState:objects:count:), &local_0x0, &local_0x48, 16);
    if (r23) goto label_0x0ba294;
    if (stack_chk_guard != (*DYVal(v8))) goto label_0x0ba2e0;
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
    r1 = DYMsg(self, @selector(profilePagerTabHelperForList:), profileTabTypesForList);
    r2 = DYMsg(objc_getClass("TKKSRuntime"), @selector(safeObjectFrom:selectors:), r1, @[@"tabArray"]);
    r3 = DYMsg(objc_getClass("TKKSRuntime"), @selector(safeObjectFrom:selectors:), profileTabTypesForList, @[@"pageViewController"]);
    r4 = DYMsg(objc_getClass("TKKSRuntime"), @selector(safeIntegerFrom:selectors:defaultValue:), r3, @[@"numberOfViewControllers"], 0);
    if (r4 < 1) goto label_0x0ba488;
    r5 = DYMsg(objc_getClass("NSArray"), @selector(class));
    r6 = DYCallSDK(objc_opt_isKindOfClass, r2, r5, r3, @[@"numberOfViewControllers"]);
    if (!(r6 & 1)) goto label_0x0ba488;
    r7 = DYMsg(r2, @selector(count));
    if (r7 != r4) goto label_0x0ba488;
    r8 = DYMsg(r2, @selector(count));
    r9 = DYMsg(objc_getClass("NSMutableArray"), @selector(arrayWithCapacity:), r8);
    r10 = DYMsg(r2, @selector(countByEnumeratingWithState:objects:count:), &local_0x20, &local_0x60, 16);
    if (!r10) goto label_0x0ba478;

label_0x0ba3dc: ;

label_0x0ba3e0: ;
    if ((*DYVal(v8)) == @selector(iconOnlyMode)) goto label_0x0ba3f0;
    r11 = DYCallSDK(objc_enumerationMutation, r2);

label_0x0ba3f0: ;
    r12 = DYMsg(objc_getClass("TKKSRuntime"), @selector(safeIntegerFrom:selectors:defaultValue:), v8[0], @[@"profileTabType"], 9223372036854775807);
    if (r12 hi @selector(iconOnlyMode)) goto label_0x0ba4d8;
    r13 = DYMsg(objc_getClass("NSNumber"), @selector(numberWithInteger:), r12);
    r14 = DYMsg(r9, @selector(containsObject:), r13);
    if ((r14 & 1)) goto label_0x0ba4d8;
    r15 = DYMsg(objc_getClass("NSNumber"), @selector(numberWithInteger:), r12);
    r16 = DYMsg(r9, @selector(addObject:), r15);
    if ((0 + 1) < r10) goto label_0x0ba3e0;
    r17 = DYMsg(r2, @selector(countByEnumeratingWithState:objects:count:), &local_0x20, &local_0x60, 16);
    if (r17) goto label_0x0ba3dc;
    goto label_0x0ba4e8;

label_0x0ba488: ;
    if (!0) goto label_0x0ba4b0;
    if (!models) goto label_0x0ba4a0;
    *models = r2;

label_0x0ba4a0: ;
    if (!r14) goto label_0x0ba4ac;
    *r14 = r15;
    if (stack_chk_guard != v8) goto label_0x0ba4f4;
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
    r1 = DYMsg(self, @selector(setMappedProfileTabList:), 0);
    r2 = DYMsg(self, @selector(setNativeProfileTabTypes:), 0);
    r3 = DYMsg(self, @selector(setVisibleProfileTabTypes:), 0);
    r4 = DYMsg(self, @selector(setPendingSelectedTabIndex:), -1);
    r5 = DYMsg(self, @selector(setPendingSelectedTabUntil:), -1);
    r6 = DYMsg(self, @selector(tabPillBar));
    r7 = DYMsg(r6, @selector(setHidden:), 1);
    r8 = DYMsg(self, @selector(configureFilteredProfilePager:), 0);
    r9 = DYMsg(self, @selector(mySegmentView));
    r10 = hook_or_fn_0x0bc1a4(r9, 0, 0);
    return;
}

// [0x0ba570..0x0ba5d0]
- (void)logProfileTabMapping:(id)logProfileTabMapping {
    DYVal r1, r2, r3, r4;
    r1 = DYMsg(self, @selector(lastResolvedTabTitleSignature));
    r2 = DYMsg(logProfileTabMapping, @selector(isEqualToString:), r1);
    if ((r2 & 1)) goto label_0x0ba5c4;
    r3 = DYMsg(self, @selector(setLastResolvedTabTitleSignature:), logProfileTabMapping);
    r4 = DYMsg(objc_getClass("TKKSRuntime"), @selector(log:), @"[ProfileTab] %@");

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
    r1 = DYMsg(self, @selector(profileTabTypesForList:models:helper:), applyProfileTabVisibilityForList, &local_0xc8, &local_0xc0);
    r2 = DYMsg(r1, @selector(count));
    if (!r2) goto label_0x0ba950;
    r3 = DYMsg(objc_getClass("TKKSConfig"), @selector(shared));
    r4 = DYMsg(r3, @selector(hiddenProfileTabTitles));
    r5 = DYMsg(objc_getClass("NSMutableArray"), @selector(array));
    r6 = DYMsg(objc_getClass("NSMutableArray"), @selector(array));
    r7 = DYCallSDK(NSSelectorFromString, @"tabStructModelWithType:", v30, applyProfileTabVisibilityForList, &local_0xc8);
    r8 = DYMsg(r1, @selector(count));
    if (0 >= r8) goto label_0x0ba968;
    r9 = DYMsg(r1, @selector(objectAtIndexedSubscript:), 0);
    r10 = DYMsg(r1, @selector(objectAtIndexedSubscript:), 0);
    r11 = hook_or_fn_0x0bc090(r10, v30, 0, &local_0xc8);
    r12 = DYMsg(r11, @selector(length));
    if (r12) goto label_0x0ba734;
    r13 = DYCallSDK(objc_opt_respondsToSelector, self, r7, 0, &local_0xc8);
    if (!(r13 & 1)) goto label_0x0ba734;
    r14 = DYMsg(r9, @selector(integerValue));
    r15 = DYMsg(self, r7, r14);
    r16 = hook_or_fn_0x0bc090(r15, r7, r14, &local_0xc8);
    r17 = DYMsg(r16, @selector(length));
    if (!r17) goto label_0x0ba9b8;
    if (0) goto label_0x0ba750;
    r18 = DYMsg(r4, @selector(countByEnumeratingWithState:objects:count:), &local_0xd0, (v29 - 0xf0), 16);
    if (!r18) goto label_0x0ba900;

label_0x0ba774: ;
    if ((*DYVal(v8)) == @selector(iconOnlyMode)) goto label_0x0ba784;
    r19 = DYCallSDK(objc_enumerationMutation, r4);

label_0x0ba784: ;
    r20 = DYMsg(r16, @selector(isEqualToString:), v8[0]);
    if ((r20 & 1)) goto label_0x0ba92c;
    r21 = DYMsg(r16, @selector(hasPrefix:), v8[0]);
    if (!r21) goto label_0x0ba8e8;
    r22 = DYMsg(v8[0], @selector(length));
    r23 = DYMsg(r16, @selector(substringFromIndex:), r22);
    r24 = DYMsg(objc_getClass("NSCharacterSet"), @selector(whitespaceAndNewlineCharacterSet));
    r25 = DYMsg(r23, @selector(stringByTrimmingCharactersInSet:), r24);
    r26 = DYMsg(r25, @selector(hasPrefix:), @"(");
    if (!r26) goto label_0x0ba810;
    r27 = DYMsg(r25, @selector(hasSuffix:), @")");
    if ((r27 & 1)) goto label_0x0ba838;

label_0x0ba810: ;
    r28 = DYMsg(r25, @selector(hasPrefix:), @"（");
    if (!r28) goto label_0x0ba858;
    r29 = DYMsg(r25, @selector(hasSuffix:), @"）");
    if (!r29) goto label_0x0ba858;
    r30 = DYMsg(r25, @selector(length));
    r31 = DYMsg(r25, @selector(substringWithRange:), 1);
    r32 = DYMsg(r31, @selector(hasSuffix:), @"万");
    if ((r32 & 1)) goto label_0x0ba88c;
    r33 = DYMsg(r31, @selector(hasSuffix:), @"亿");
    if ((r33 & 1)) goto label_0x0ba88c;
    r34 = DYMsg(r31, @selector(hasSuffix:), @"+");
    if (!r34) goto label_0x0ba8ac;
    r35 = DYMsg(r31, @selector(length));
    r36 = DYMsg(r31, @selector(substringToIndex:), (r35 - 1));

label_0x0ba8ac: ;
    r37 = DYMsg(objc_getClass("NSScanner"), @selector(scannerWithString:), r36);
    r38 = DYMsg(r37, @selector(scanDouble:), 0);
    if (!r38) goto label_0x0ba8e0;
    r39 = DYMsg(r37, @selector(isAtEnd));
    if ((r39 & 1)) goto label_0x0ba924;
    if ((0 + 1) < r18) goto label_0x0ba778;
    r40 = DYMsg(r4, @selector(countByEnumeratingWithState:objects:count:), &local_0xd0, (v29 - 0xf0), 16);
    if (r40) goto label_0x0ba774;
    r41 = DYMsg(r5, @selector(addObject:), r16);
    r42 = DYMsg(r6, @selector(addObject:), r9);
    goto label_0x0ba93c;
    goto label_0x0ba6a8;
    r43 = DYMsg(r9, @selector(clearProfileTabMapping));
    r44 = DYMsg(r9, @selector(logProfileTabMapping:), @"Native tabs shown while the pager mapping is unavailable");
    goto label_0x0bad54;
    r45 = DYMsg(r5, @selector(count));
    if (r45) goto label_0x0ba990;
    r46 = DYMsg(r45, @selector(addObject:), @"Native tabs shown while the pager mapping is unavailable");
    r47 = DYMsg((0 + 1), @selector(firstObject));
    r48 = DYMsg(r6, @selector(addObject:), r47);
    r49 = DYMsg((0 + 1), @selector(mappedProfileTabList));
    if (r49 == applyProfileTabVisibilityForList) goto label_0x0ba9dc;
    goto label_0x0baa00;

label_0x0ba9b8: ;
    r50 = DYMsg(r49, @selector(clearProfileTabMapping));
    r51 = DYMsg(r49, @selector(logProfileTabMapping:), @"Native tabs shown while a page title is unavailable");

label_0x0ba9d4: ;
    goto label_0x0bad38;

label_0x0ba9dc: ;
    r52 = DYMsg(applyProfileTabVisibilityForList, @selector(nativeProfileTabTypes));
    r53 = DYMsg(r52, @selector(isEqualToArray:), (0 + 1));
    if ((r53 & 1)) goto label_0x0baa14;

label_0x0baa00: ;
    r54 = DYMsg(applyProfileTabVisibilityForList, @selector(setPendingSelectedTabIndex:), -1);
    r55 = DYMsg(applyProfileTabVisibilityForList, @selector(setPendingSelectedTabUntil:), -1);
    r56 = DYMsg(applyProfileTabVisibilityForList, @selector(setMappedProfileTabList:), applyProfileTabVisibilityForList);
    r57 = DYMsg(applyProfileTabVisibilityForList, @selector(setNativeProfileTabTypes:), (0 + 1));
    r58 = DYMsg(applyProfileTabVisibilityForList, @selector(setVisibleProfileTabTypes:), r6);
    r59 = DYMsg(applyProfileTabVisibilityForList, @selector(tabPillBar));
    r60 = DYMsg(r59, @selector(setHidden:), 0);
    r61 = DYMsg(applyProfileTabVisibilityForList, @selector(mySegmentView));
    r62 = hook_or_fn_0x0bc1a4(r61, 1, 0);
    r63 = DYMsg(r5, @selector(componentsJoinedByString:), @"|");
    r64 = DYMsg(objc_getClass("NSString"), @selector(stringWithFormat:), @"native=%@ visible=%@ titles=%@");
    r65 = DYMsg(applyProfileTabVisibilityForList, @selector(logProfileTabMapping:), r64);
    r66 = DYMsg(objc_getClass("TKKSRuntime"), @selector(safeObjectFrom:selectors:), applyProfileTabVisibilityForList, @[@"pageViewController"]);
    r67 = DYMsg(r6, @selector(count));
    r68 = DYMsg((0 + 1), @selector(count));
    if (r67 >= r68) goto label_0x0bab18;
    r69 = DYMsg(objc_getClass("TKKSRuntime"), @selector(safeObjectFrom:selectors:), r66, @[@"scrollView"]);
    goto label_0x0bab20;

label_0x0bab18: ;
    r70 = DYMsg(objc_getClass("UIScrollView"), @selector(class));
    r71 = DYCallSDK(objc_opt_isKindOfClass, 0, r70);
    if ((r71 & 1)) goto label_0x0bab38;
    r72 = DYMsg((0 + 1), @selector(configureFilteredProfilePager:), 0);
    r73 = DYMsg(objc_getClass("TKKSRuntime"), @selector(safeIntegerFrom:selectors:defaultValue:), applyProfileTabVisibilityForList, @[@"selectedIndex"], -1);
    r74 = DYMsg((0 + 1), @selector(pendingSelectedTabIndex));
    if (((r74 >> 63) & 1)) goto label_0x0bab80;
    r75 = DYCallSDK(CACurrentMediaTime, r74, r70, applyProfileTabVisibilityForList, @[@"selectedIndex"]);
    r76 = DYMsg((0 + 1), @selector(pendingSelectedTabUntil));
    if (d8 <= d0) goto label_0x0bab80;
    r77 = DYMsg((0 + 1), @selector(pendingSelectedTabIndex));

label_0x0bab80: ;
    if (((r77 >> 63) & 1)) goto label_0x0babc4;
    r78 = DYMsg(r1, @selector(count));
    if (r77 >= r78) goto label_0x0babc4;
    r79 = DYMsg(r1, @selector(objectAtIndexedSubscript:), r77);
    if (!r79) goto label_0x0babc4;
    r80 = DYMsg(r6, @selector(indexOfObject:), r79);
    goto label_0x0babcc;

label_0x0babc4: ;

label_0x0babcc: ;
    r81 = DYMsg(v0, @selector(tabPillBar));
    r82 = DYMsg(r81, @selector(updateWithTitles:selectedIndex:), r5, ((9223372036854775807 == 9223372036854775807) ? DYVal(0 ) : DYVal(9223372036854775807)));
    if (r67 >= r68) goto label_0x0bad2c;
    if (!0) goto label_0x0ba9d4;
    if (9223372036854775807 != 9223372036854775807) goto label_0x0ba9d4;
    r83 = DYMsg(9223372036854775807, @selector(tabPillBar));
    r84 = DYMsg(r83, @selector(window));
    if (!r84) goto label_0x0bad38;
    r85 = DYMsg(9223372036854775807, @selector(setDidAutoJumpFromHiddenProfileTab:), 1);
    r86 = DYMsg(9223372036854775807, @selector(setDidHydrateColdStartMergedTab:), 0);
    r87 = DYCallSDK(CACurrentMediaTime, r86, 0, ((9223372036854775807 == 9223372036854775807) ? DYVal(0 ) : DYVal(9223372036854775807)));
    r88 = DYMsg(9223372036854775807, @selector(setColdStartMergedTabGuardUntil:), 0);
    r89 = DYMsg(r6, @selector(firstObject));
    r90 = DYMsg(9223372036854775807, @selector(openProfileTabType:animateWhenAdjacent:), r89, 0);
    *(v29 - 0xf0) = /* weak */ 9223372036854775807;
    r91 = DYCallSDK(dispatch_time, 0, 0x10b07600, r89, 0);
    r92 = DYCallSDK(dispatch_after, r91, dispatch_main_q, &local_0x98, 0);
    r93 = DYCallSDK(dispatch_time, 0, 0x32a9f880, &local_0x98, 0);
    r94 = DYCallSDK(dispatch_after, r93, dispatch_main_q, &local_0x70, 0);
    goto label_0x0bad38;

label_0x0bad2c: ;
    if (stack_chk_guard != v8) goto label_0x0bad78;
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
    if (!DYCallSDK(NSClassFromString, @"AWEProfileMergedTabContainerViewController")) goto label_0x0badb8;
    r1 = DYCallSDK(objc_opt_isKindOfClass, findMergedTabVCIn, DYCallSDK(NSClassFromString, @"AWEProfileMergedTabContainerViewController"), findMergedTabVCIn, depth);
    if ((r1 & 1)) goto label_0x0badc4;
    r2 = DYCallSDK(NSSelectorFromString, @"reloadTabItemsIfNeededWithLanding:", DYCallSDK(NSClassFromString, @"AWEProfileMergedTabContainerViewController"), findMergedTabVCIn, depth);
    r3 = DYCallSDK(objc_opt_respondsToSelector, findMergedTabVCIn, r2, findMergedTabVCIn, depth);
    if (!(r3 & 1)) goto label_0x0badd0;
    goto label_0x0bae3c;
    r4 = DYMsg(findMergedTabVCIn, @selector(childViewControllers));
    r5 = DYMsg(r4, @selector(countByEnumeratingWithState:objects:count:), &local_0x0, &local_0x48, 16);
    if (!r5) goto label_0x0bae2c;

label_0x0badec: ;
    if ((*DYVal(v8)) == (*stack_chk_guard)) goto label_0x0badfc;
    r6 = DYCallSDK(objc_enumerationMutation, r4);
    r7 = DYMsg(self, @selector(findMergedTabVCIn:depth:), (*DYVal(v8))[0], (depth + 1));
    if (r7) goto label_0x0bae38;
    if ((0 + 1) < r5) goto label_0x0badf0;
    r8 = DYMsg(r4, @selector(countByEnumeratingWithState:objects:count:), &local_0x0, &local_0x48, 16);
    if (r8) goto label_0x0badec;
    goto label_0x0bae3c;
    if (stack_chk_guard != (*DYVal(v8))) goto label_0x0bae54;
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
    r1 = DYMsg(objc_getClass("UICollectionView"), @selector(class));
    r2 = DYCallSDK(objc_opt_isKindOfClass, resetHeaderBarInsetCacheInView, r1, resetHeaderBarInsetCacheInView, depth);
    if (!(r2 & 1)) goto label_0x0baeb8;
    r3 = DYCallSDK(objc_getAssociatedObject, resetHeaderBarInsetCacheInView, g_data_0x88b2d0, resetHeaderBarInsetCacheInView, depth);
    if (!r3) goto label_0x0baeb8;
    r4 = DYCallSDK(objc_setAssociatedObject, resetHeaderBarInsetCacheInView, g_data_0x88b2d0, 0, 1);
    r5 = DYMsg(resetHeaderBarInsetCacheInView, @selector(subviews));
    r6 = DYMsg(r5, @selector(countByEnumeratingWithState:objects:count:), &local_0x0, &local_0x48, 16);
    if (!r6) goto label_0x0baf08;

label_0x0baed4: ;
    if ((*DYVal(v8)) == @selector(iconOnlyMode)) goto label_0x0baee4;
    r7 = DYCallSDK(objc_enumerationMutation, r5);
    r8 = DYMsg(self, @selector(resetHeaderBarInsetCacheInView:depth:), (*DYVal(v8))[0], (depth + 1));
    if ((0 + 1) < r6) goto label_0x0baed8;
    r9 = DYMsg(r5, @selector(countByEnumeratingWithState:objects:count:), &local_0x0, &local_0x48, 16);
    if (r9) goto label_0x0baed4;
    if (stack_chk_guard != (*DYVal(v8))) goto label_0x0baf20;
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
    r1 = DYMsg(objc_getClass("TKKSConfig"), @selector(shared));
    r2 = DYMsg(r1, @selector(profileGlassEnabled));
    if (!r2) goto label_0x0bb1ec;
    r3 = DYMsg(self, @selector(userHomeVC));
    r4 = DYMsg(r3, @selector(isViewLoaded));
    if (!r4) goto label_0x0bb1f0;
    r5 = DYMsg(self, @selector(userHomeVC));
    r6 = DYMsg(objc_getClass("TKKSRuntime"), @selector(safeObjectFrom:selectors:), r5, @[@"tabListViewController", @"currentTabListViewController"]);
    if (!r6) goto label_0x0bb1ec;
    r7 = DYMsg(objc_getClass("TKKSRuntime"), @selector(safeIntegerFrom:selectors:defaultValue:), r6, @[@"selectedIndex"], -1);
    if (((r7 >> 63) & 1)) goto label_0x0bb1ec;
    r8 = DYCallSDK(NSSelectorFromString, @"itemViewControllerAtIndex:", v30, r6, @[@"selectedIndex"]);
    r9 = DYCallSDK(objc_opt_respondsToSelector, r6, r8, r6, @[@"selectedIndex"]);
    if (!(r9 & 1)) goto label_0x0bb1ec;
    r10 = DYMsg(r6, r8, r7);
    r11 = DYMsg(objc_getClass("UIViewController"), @selector(class));
    r12 = DYCallSDK(objc_opt_isKindOfClass, r10, r11, r7, @[@"selectedIndex"]);
    if (!(r12 & 1)) goto label_0x0bb1e8;
    r13 = DYMsg(self, @selector(findMergedTabVCIn:depth:), r10, 0);
    if (!r13) goto label_0x0bb1e4;
    r14 = DYMsg(objc_getClass("TKKSRuntime"), @selector(safeObjectFrom:selectors:), r13, @[@"tabItems"]);
    r15 = DYMsg(objc_getClass("NSArray"), @selector(class));
    r16 = DYCallSDK(objc_opt_isKindOfClass, r14, r15, r13, @[@"tabItems"]);
    if (!(r16 & 1)) goto label_0x0bb054;
    r17 = DYMsg(r14, @selector(count));
    goto label_0x0bb058;

label_0x0bb054: ;
    r18 = DYCallSDK(NSSelectorFromString, @"reloadTabItemsIfNeededWithLanding:");
    r19 = DYCallSDK(NSSelectorFromString, @"reloadTabItemsWithLanding:");
    r20 = DYCallSDK(NSSelectorFromString, @"refreshTabItems");
    r21 = DYCallSDK(objc_opt_respondsToSelector, r13, r18);
    if (!(r21 & 1)) goto label_0x0bb098;
    r22 = DYMsg(r13, r18, landing);

label_0x0bb098: ;
    r23 = DYMsg(objc_getClass("TKKSRuntime"), @selector(safeObjectFrom:selectors:), r13, @[@"tabItems"]);
    r24 = DYMsg(objc_getClass("NSArray"), @selector(class));
    r25 = DYCallSDK(objc_opt_isKindOfClass, r23, r24, r13, @[@"tabItems"]);
    if (!(r25 & 1)) goto label_0x0bb0cc;
    r26 = DYMsg(r23, @selector(count));
    goto label_0x0bb0d0;

label_0x0bb0cc: ;

label_0x0bb0d0: ;
    if (!landing) goto label_0x0bb10c;
    if (v0 != 0) goto label_0x0bb10c;
    r27 = DYCallSDK(objc_opt_respondsToSelector, r13, r19);
    if (!(r27 & 1)) goto label_0x0bb0f4;
    r28 = DYMsg(r13, r19, 1);
    goto label_0x0bb10c;

label_0x0bb0f4: ;
    r29 = DYCallSDK(objc_opt_respondsToSelector, r13, r20);
    if (!(r29 & 1)) goto label_0x0bb10c;
    r30 = DYMsg(r13, r20, v2);

label_0x0bb10c: ;
    r31 = DYMsg(objc_getClass("TKKSRuntime"), @selector(safeObjectFrom:selectors:), r13, @[@"tabItems"]);
    r32 = DYMsg(objc_getClass("NSArray"), @selector(class));
    r33 = DYCallSDK(objc_opt_isKindOfClass, r31, r32, r13, @[@"tabItems"]);
    if (!(r33 & 1)) goto label_0x0bb1d8;
    r34 = DYMsg(r31, @selector(count));
    if (r34 <= 0) goto label_0x0bb19c;
    r35 = DYMsg(self, @selector(setDidHydrateColdStartMergedTab:), 1);
    r36 = DYMsg(r13, @selector(view));
    r37 = DYMsg(self, @selector(resetHeaderBarInsetCacheInView:depth:), r36, 0);
    r38 = DYMsg(self, @selector(styleChildListViewController:), r13);
    r39 = DYMsg(objc_getClass("TKKSRuntime"), @selector(log:), @"[ProfileMergedTab] %@ hydrated tabItems (%lu -> %lu)");
    goto label_0x0bb1d8;

label_0x0bb19c: ;
    if (!r34) goto label_0x0bb1d8;
    r40 = DYMsg(reason, @selector(isEqualToString:), @"fullUserUpdate");
    if (!r40) goto label_0x0bb1d8;
    r41 = DYMsg(r13, @selector(view));
    r42 = DYMsg(self, @selector(resetHeaderBarInsetCacheInView:depth:), r41, 0);
    r43 = DYMsg(self, @selector(styleChildListViewController:), r13);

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
    r1 = DYMsg(self, @selector(filteredProfilePager));
    if (r1 == configureFilteredProfilePager) goto label_0x0bb3e8;
    if (!r1) goto label_0x0bb29c;
    r2 = DYMsg(self, @selector(profileTabSwipeLeft));
    r3 = DYMsg(r1, @selector(removeGestureRecognizer:), r2);
    r4 = DYMsg(self, @selector(profileTabSwipeRight));
    r5 = DYMsg(r1, @selector(removeGestureRecognizer:), r4);
    r6 = DYMsg(self, @selector(profilePagerPanWasEnabled));
    if (!r6) goto label_0x0bb29c;
    r7 = DYMsg(r1, @selector(isScrollEnabled));
    if (!r7) goto label_0x0bb29c;
    r8 = DYMsg(r1, @selector(panGestureRecognizer));
    r9 = DYMsg(r8, @selector(setEnabled:), 1);
    r10 = DYMsg(self, @selector(setFilteredProfilePager:), configureFilteredProfilePager);
    if (!configureFilteredProfilePager) goto label_0x0bb428;
    r11 = DYMsg(self, @selector(profileTabSwipeLeft));
    if (r11) goto label_0x0bb374;
    r12 = DYMsg(DYMsg(objc_getClass("UISwipeGestureRecognizer"), @selector(alloc)), @selector(initWithTarget:action:), self, @selector(handleProfileTabSwipe:));
    r13 = DYMsg(self, @selector(setProfileTabSwipeLeft:), r12);
    r14 = DYMsg(self, @selector(profileTabSwipeLeft));
    r15 = DYMsg(r14, @selector(setDirection:), 2);
    r16 = DYMsg(self, @selector(profileTabSwipeLeft));
    r17 = DYMsg(r16, @selector(setDelegate:), self);
    r18 = DYMsg(DYMsg(objc_getClass("UISwipeGestureRecognizer"), @selector(alloc)), @selector(initWithTarget:action:), self, @selector(handleProfileTabSwipe:));
    r19 = DYMsg(self, @selector(setProfileTabSwipeRight:), r18);
    r20 = DYMsg(self, @selector(profileTabSwipeRight));
    r21 = DYMsg(r20, @selector(setDirection:), 1);
    r22 = DYMsg(self, @selector(profileTabSwipeRight));
    r23 = DYMsg(r22, @selector(setDelegate:), self);

label_0x0bb374: ;
    r24 = DYMsg(configureFilteredProfilePager, @selector(panGestureRecognizer));
    r25 = DYMsg(r24, @selector(isEnabled));
    r26 = DYMsg(self, @selector(setProfilePagerPanWasEnabled:), r25);
    r27 = DYMsg(configureFilteredProfilePager, @selector(panGestureRecognizer));
    r28 = DYMsg(r27, @selector(setEnabled:), 0);
    r29 = DYMsg(self, @selector(profileTabSwipeLeft));
    r30 = DYMsg(configureFilteredProfilePager, @selector(addGestureRecognizer:), r29);
    r31 = DYMsg(self, @selector(profileTabSwipeRight));
    r32 = DYMsg(configureFilteredProfilePager, @selector(addGestureRecognizer:), r31);
    goto label_0x0bb424;

label_0x0bb3e8: ;
    r33 = DYMsg(configureFilteredProfilePager, @selector(panGestureRecognizer));
    r34 = DYMsg(r33, @selector(isEnabled));
    if (!r34) goto label_0x0bb428;
    r35 = DYMsg(r31, @selector(setProfilePagerPanWasEnabled:), 1);
    r36 = DYMsg(configureFilteredProfilePager, @selector(panGestureRecognizer));
    r37 = DYMsg(r36, @selector(setEnabled:), 0);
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
    r1 = DYMsg(self, @selector(filteredProfilePager));
    r2 = DYMsg(gestureRecognizer, @selector(view));
    if (r2 != r1) goto label_0x0bb4b4;
    r3 = DYMsg(r1, @selector(isScrollEnabled));
    if (!r3) goto label_0x0bb4b4;
    r4 = DYMsg(self, @selector(profilePagerPanWasEnabled));
    if (!r4) goto label_0x0bb4b4;
    r5 = DYMsg(self, @selector(visibleProfileTabTypes));
    r6 = DYMsg(r5, @selector(count));
    if (r6 >= 2) goto label_0x0bb4d4;

label_0x0bb4b4: ;
    return 0;

label_0x0bb4d4: ;
    r7 = DYMsg(0, @selector(hasMappedProfileTabs));
    if (!r7) goto label_0x0bb4bc;
    r8 = DYMsg(shouldReceiveTouch, @selector(view));

label_0x0bb508: ;
    if (!r8) goto label_0x0bb4b8;
    if (r8 == r1) goto label_0x0bb4b8;
    r9 = DYMsg(objc_getClass("UIControl"), @selector(class));
    r10 = DYCallSDK(objc_opt_isKindOfClass, r8, r9);
    if ((r10 & 1)) goto label_0x0bb4b4;
    r11 = DYMsg(objc_getClass("UIScrollView"), @selector(class));
    r12 = DYCallSDK(objc_opt_isKindOfClass, r8, r11);
    if (!(r12 & 1)) goto label_0x0bb570;
    r13 = DYMsg(r8, @selector(isScrollEnabled));
    if (!r13) goto label_0x0bb56c;
    r14 = DYMsg(r8, @selector(alwaysBounceHorizontal));
    if ((r14 & 1)) goto label_0x0bb58c;
    r15 = DYMsg(r8, @selector(contentSize));
    r16 = DYMsg(r8, @selector(bounds));
    r17 = DYCallSDK(CGRectGetWidth, r16, r11);
    if (d8 > (d0 + d9)) goto label_0x0bb58c;

label_0x0bb570: ;
    r18 = DYMsg(r8, @selector(superview));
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
    r1 = DYMsg(handleProfileTabSwipe, @selector(state));
    if (r1 != 3) goto label_0x0bb6c8;
    r2 = DYMsg(self, @selector(mappedProfileTabList));
    r3 = DYMsg(objc_getClass("TKKSRuntime"), @selector(safeIntegerFrom:selectors:defaultValue:), r2, @[@"selectedIndex"], -1);
    r4 = DYMsg(self, @selector(pendingSelectedTabIndex));
    if (((r4 >> 63) & 1)) goto label_0x0bb608;
    r5 = DYCallSDK(CACurrentMediaTime, r4, v30, r2, @[@"selectedIndex"]);
    r6 = DYMsg(self, @selector(pendingSelectedTabUntil));
    if (d8 <= handleProfileTabSwipe) goto label_0x0bb608;
    r7 = DYMsg(self, @selector(pendingSelectedTabIndex));

label_0x0bb608: ;
    if (((r7 >> 63) & 1)) goto label_0x0bb6c4;
    r8 = DYMsg(self, @selector(nativeProfileTabTypes));
    r9 = DYMsg(r8, @selector(count));
    if (r7 >= r9) goto label_0x0bb6c4;
    r10 = DYMsg(self, @selector(nativeProfileTabTypes));
    r11 = DYMsg(r10, @selector(objectAtIndexedSubscript:), r7);
    r12 = DYMsg(self, @selector(visibleProfileTabTypes));
    r13 = DYMsg(r12, @selector(indexOfObject:), r11);
    if (r13 == 9223372036854775807) goto label_0x0bb6c0;
    r14 = DYMsg(handleProfileTabSwipe, @selector(direction));
    r15 = DYMsg(handleProfileTabSwipe, @selector(view));
    r16 = DYMsg(r15, @selector(effectiveUserInterfaceLayoutDirection));
    r17 = DYMsg(self, @selector(profileTabPillBarDidSelectIndex:), ((9223372036854775807 == 0) ? (r13 - 1) : (r13 + 1)));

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
    r1 = DYMsg(self, @selector(hasMappedProfileTabs));
    if (!r1) goto label_0x0bb774;
    if (((updateProfileTabSelectionForNativeIndex >> 63) & 1)) goto label_0x0bb77c;
    r2 = DYMsg(self, @selector(nativeProfileTabTypes));
    r3 = DYMsg(r2, @selector(count));
    if (updateProfileTabSelectionForNativeIndex >= r3) goto label_0x0bb77c;
    r4 = DYMsg(self, @selector(nativeProfileTabTypes));
    r5 = DYMsg(r4, @selector(objectAtIndexedSubscript:), updateProfileTabSelectionForNativeIndex);
    r6 = DYMsg(self, @selector(visibleProfileTabTypes));
    r7 = DYMsg(r6, @selector(indexOfObject:), r5);
    if (r7 != 9223372036854775807) goto label_0x0bb794;
    r8 = DYMsg(self, @selector(scheduleRefreshUI));
    goto label_0x0bb7b0;

label_0x0bb774: ;
    return;

label_0x0bb77c: ;
    DYMsg(self, @selector(scheduleRefreshUI));
    return;

label_0x0bb794: ;
    r9 = DYMsg(v0, @selector(tabPillBar));
    r10 = DYMsg(r9, @selector(setSelectedIndex:animated:), r7, animated);

label_0x0bb7b0: ;
    return;
}

// [0x0bb7bc..0x0bb834]
- (void)profileTabPillBarDidSelectIndex:(NSInteger)profileTabPillBarDidSelectIndex {
    DYVal r1, r2, r3, r4, r5;
    if (((profileTabPillBarDidSelectIndex >> 63) & 1)) goto label_0x0bb82c;
    r1 = DYMsg(self, @selector(visibleProfileTabTypes));
    r2 = DYMsg(r1, @selector(count));
    if (profileTabPillBarDidSelectIndex >= r2) goto label_0x0bb82c;
    r3 = DYMsg(self, @selector(visibleProfileTabTypes));
    r4 = DYMsg(r3, @selector(objectAtIndexedSubscript:), profileTabPillBarDidSelectIndex);
    r5 = DYMsg(self, @selector(openProfileTabType:animateWhenAdjacent:), r4, 1);
    return;

label_0x0bb82c: ;
    return;
}

// [0x0bb834..0x0bba5c]
- (void)openProfileTabType:(id)openProfileTabType animateWhenAdjacent:(BOOL)animateWhenAdjacent {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12, r13, r14, r15, r16;
    DYVal r17, r18, r19, r20, r21, r22, r23, r24, r25, r26, r27, r28, r29, r30, r31, r32;
    DYVal local_0x8;
    r1 = DYMsg(self, @selector(userHomeVC));
    r2 = DYMsg(objc_getClass("TKKSRuntime"), @selector(safeObjectFrom:selectors:), r1, @[@"tabListViewController", @"currentTabListViewController"]);
    r3 = DYMsg(self, @selector(hasMappedProfileTabs));
    if (!r3) goto label_0x0bb8b0;
    r4 = DYMsg(self, @selector(mappedProfileTabList));
    if (r4 == r2) goto label_0x0bba3c;

label_0x0bb8b4: ;
    r5 = DYCallSDK(NSSelectorFromString, @"indexForVCType:");
    r6 = DYCallSDK(NSSelectorFromString, @"scrollToItemAtIndex:animated:");
    r7 = DYMsg(0, @selector(count));
    if (!r7) goto label_0x0bba20;
    r8 = DYCallSDK(objc_opt_respondsToSelector, 0, r5);
    if (!(r8 & 1)) goto label_0x0bba20;
    r9 = DYCallSDK(objc_opt_respondsToSelector, r2, r6);
    if (!(r9 & 1)) goto label_0x0bba20;
    r10 = openProfileTabType.integerValue;
    r11 = DYMsg(0, r5, r10);
    if (((r11 >> 63) & 1)) goto label_0x0bba20;
    r12 = DYMsg(0, @selector(count));
    if (r11 >= r12) goto label_0x0bba20;
    r13 = DYMsg(0, @selector(objectAtIndexedSubscript:), r11);
    r14 = DYMsg(r13, @selector(isEqualToNumber:), openProfileTabType);
    if (!(r14 & 1)) goto label_0x0bba20;
    r15 = DYMsg(objc_getClass("TKKSRuntime"), @selector(safeIntegerFrom:selectors:defaultValue:), r2, @[@"selectedIndex"], -1);
    r16 = DYMsg(self, @selector(nativeProfileTabTypes));
    r17 = DYMsg(r16, @selector(isEqualToArray:), 0);
    if (!animateWhenAdjacent) goto label_0x0bb9a0;
    if (!r17) goto label_0x0bb9a0;
    r18 = DYMsg(self, @selector(filteredProfilePager));

label_0x0bb9a0: ;
    r19 = DYMsg(self, @selector(setPendingSelectedTabIndex:), r11);
    r20 = DYCallSDK(CACurrentMediaTime, r19, r11);
    r21 = DYMsg(self, @selector(setPendingSelectedTabUntil:), r11);
    r22 = DYMsg(r2, r6, r11);
    if ((r17 & 1)) goto label_0x0bb9d8;
    r23 = DYMsg(self, @selector(scheduleRefreshUI));
    r24 = DYMsg(self, @selector(clearPageViewControllerBackgrounds:), r2);
    r25 = DYCallSDK(NSSelectorFromString, @"itemViewControllerAtIndex:", r6, r2, (r18 == 0));
    r26 = DYCallSDK(objc_opt_respondsToSelector, r2, r25, r2, (r18 == 0));
    if (!(r26 & 1)) goto label_0x0bba24;
    r27 = DYMsg(r2, r25, r11);
    r28 = DYMsg(objc_getClass("UIViewController"), @selector(class));
    r29 = DYCallSDK(objc_opt_isKindOfClass, r27, r28, r11, (r18 == 0));
    if (!(r29 & 1)) goto label_0x0bba18;
    r30 = DYMsg(self, @selector(styleChildListViewController:), r27);
    goto label_0x0bba24;
    r31 = DYMsg(self, @selector(scheduleRefreshUI));
    return;
    r32 = DYMsg(self, @selector(profileTabTypesForList:models:helper:), r2, 0, &local_0x8);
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


// [0x0c162c..0x0c1678]
+ (id)shared {
    DYVal r1;
    if (g_data_0x88d048 != -1) goto label_0x0c1660;

label_0x0c1648: ;
    return g_data_0x88d040;

label_0x0c1660: ;
    r1 = DYCallSDK(dispatch_once, 0x88d048, __global_block_0x0c1678);
    goto label_0x0c1648;
    return (id)DYVal();
}

@end
