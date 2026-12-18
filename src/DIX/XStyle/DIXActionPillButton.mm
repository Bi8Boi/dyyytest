// ============================================================================
//  DIXActionPillButton.mm
//  Subsystem : DIX / XStyle
//  Hierarchy : DIXActionPillButton : UIControl
//  Layout    : Binary Class @ 0x8890d0 | Instance Size: 64 bytes
//  Members   : 8 ivars, 8 properties, 24 methods, 31 helper/hook funcs
//  Pref Keys : DYInsXCtrl_iconAdjust_size
//  Class Refs: AVAssetImageGenerator, AVURLAsset, AWEPlayInteractionDescriptionLabel, NSCharacterSet, NSDictionary, NSMutableArray, NSMutableData, NSMutableParagraphStyle (+10 more)
// ============================================================================

#import "DYinsHeaders.h"
#import "HostAppHeaders.h"

#pragma mark - Associated Static Helpers, Block Callbacks & Hook Replacements

// [0x4a32c4..0x4a3308]
DYVal hook_or_fn_0x4a32c4(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3;
    DYVal local_0x0;
    r1 = DYCallSDK(CGAffineTransformMakeScale, arg0, arg1, arg2, arg3);
    r2 = DYMsg(arg0[0x20], @selector(setTransform:), &local_0x0);
    r3 = DYMsg(arg0[0x20], @selector(setAlpha:), 0.0);
    return r3;
}

// [0x4a3308..0x4a330c]
DYVal hook_or_fn_0x4a3308(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    return DYMsg(arg0[0x20], @selector(removeFromSuperview));
}

// [0x4a330c..0x4a333c]
DYVal hook_or_fn_0x4a330c(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4;
    DYVal local_0x0;
    r1 = DYMsg(arg0[0x20], @selector(setCenter:), arg2);
    r2 = DYCallSDK(CGAffineTransformMakeScale, r1, arg1, arg2, arg3);
    r3 = DYMsg(arg0[0x20], @selector(setTransform:), &local_0x0);
    r4 = DYMsg(arg0[0x20], @selector(setAlpha:), 0.0);
    return r4;
}

// [0x4a333c..0x4a3340]
DYVal hook_or_fn_0x4a333c(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    return DYMsg(arg0[0x20], @selector(removeFromSuperview));
}

// [0x4a3340..0x4a3384]
DYVal hook_or_fn_0x4a3340(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3;
    DYVal local_0x0;
    r1 = DYMsg(arg0[0x20], @selector(favPill));
    r2 = DYMsg(r1, @selector(iconIV));
    r3 = DYMsg(r2, @selector(setTransform:), &local_0x0);
    return r1;
}

// [0x4a3384..0x4a33f0]
DYVal hook_or_fn_0x4a3384(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3;
    DYVal v0;
    r1 = DYMsg(*(arg0 + 0x20), @selector(interactionVC));
    if (!r1) goto label_0x4a33e8;
    r2 = DYMsg(*(arg0 + 0x20), @selector(interactionVC));
    r3 = DYMsg(*(arg0 + 0x20), @selector(syncWithInteractionVC:force:), r2, 1);
    return *(arg0 + 0x20);

label_0x4a33e8: ;
    return v0;
}

// [0x4a33f0..0x4a34a8] // Refs: UIView
DYVal hook_or_fn_0x4a33f0(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5;
    DYVal local_0x8;
    DYVal v0, v6;
    if (!*(arg0 + 0x20)) goto label_0x4a3498;
    r1 = DYMsg(*(arg0 + 0x20), @selector(isDigged));
    if (!r1) goto label_0x4a3498;
    r2 = DYMsg(*(arg0 + 0x20), @selector(likePill));
    r3 = DYMsg(r2, @selector(iconIV));
    r4 = DYMsg(objc_getClass("UIView"), @selector(transitionWithView:duration:options:animations:completion:), r3, 0x500000, &local_0x8, 0, v6);

label_0x4a3498: ;
    return v0;
    r5 = __Unwind_Resume(v0);
    return (DYVal)DYVal();
}

// [0x4a34a8..0x4a34d0]
DYVal hook_or_fn_0x4a34a8(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1;
    r1 = DYMsg(*(arg0 + 0x20), @selector(updateLikePillVisualWithPreset:), -1);
    return *(arg0 + 0x20);
}

// [0x4a34d0..0x4a36d4] // Refs: UIImpactFeedbackGenerator
DYVal hook_or_fn_0x4a34d0(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12, r13, r14, r15, r16;
    DYVal r17, r18, r19;
    DYVal local_0x30, local_0x58, local_0x8;
    if (!*(arg0 + 0x20)) goto label_0x4a36c0;
    r1 = DYMsg(DYMsg(objc_getClass("UIImpactFeedbackGenerator"), @selector(alloc)), @selector(initWithStyle:), 0);
    r2 = DYMsg(r1, @selector(impactOccurred));
    r3 = DYMsg(*(arg0 + 0x20), @selector(nativeLikeBtn));
    r4 = DYMsg(*(arg0 + 0x20), @selector(freshNativeButtonForSlot:fallback:targetVC:), 0, r3, &local_0x58);
    if (!0) goto label_0x4a3588;
    r5 = DYMsg(*(arg0 + 0x20), @selector(interactionVC));
    if (0 == r5) goto label_0x4a3588;
    r6 = hook_or_fn_0x494254(0, @"model", 0, r3);
    if (!r6) goto label_0x4a35b8;
    goto label_0x4a35cc;

label_0x4a3588: ;
    r7 = DYMsg(*(arg0 + 0x20), @selector(currentAwemeModel));
    if (0) goto label_0x4a35d0;
    r8 = DYMsg(*(arg0 + 0x20), @selector(interactionVC));
    goto label_0x4a35d8;

label_0x4a35b8: ;
    r9 = DYMsg(*(arg0 + 0x20), @selector(currentAwemeModel));
    r10 = hook_or_fn_0x4a295c(r4, 0, 0, r9);
    if (0) goto label_0x4a35ec;

label_0x4a35ec: ;
    r11 = DYMsg(*(arg0 + 0x20), @selector(setIsDigged:), arg0[0x28]);
    if (arg0[0x28] != 1) goto label_0x4a3674;
    r12 = DYMsg(*(arg0 + 0x20), @selector(likePill));
    r13 = DYMsg(r12, @selector(iconIV));
    r14 = hook_or_fn_0x42240c(r13, &local_0x30, arg0[0x28]);
    goto label_0x4a3680;
    r15 = DYMsg((&local_0x30 + 0x20), @selector(setLikedPresetIdx:), -1);
    r16 = DYMsg(*(arg0 + 0x20), @selector(updateLikePillVisualWithPreset:), -1);
    r17 = DYCallSDK(dispatch_time, 0, 0x11e1a300, -1);
    r18 = DYCallSDK(dispatch_after, r17, dispatch_main_q, &local_0x8);
    return *(arg0 + 0x20);
    r19 = __Unwind_Resume(*(arg0 + 0x20), dispatch_main_q, &local_0x8);

label_0x4a35cc: ;
label_0x4a35d0: ;
label_0x4a35d8: ;
label_0x4a3674: ;
label_0x4a3680: ;
label_0x4a36c0: ;
    return (DYVal)DYVal();
}

// [0x4a36d4..0x4a36fc]
DYVal hook_or_fn_0x4a36d4(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1;
    r1 = DYMsg(*(arg0 + 0x20), @selector(commitLikeHeartPreset:), arg1);
    return *(arg0 + 0x20);
}

// [0x4a36fc..0x4a3768]
DYVal hook_or_fn_0x4a36fc(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3;
    DYVal v0;
    r1 = DYMsg(*(arg0 + 0x20), @selector(interactionVC));
    if (!r1) goto label_0x4a3760;
    r2 = DYMsg(*(arg0 + 0x20), @selector(interactionVC));
    r3 = DYMsg(*(arg0 + 0x20), @selector(syncWithInteractionVC:force:), r2, 1);
    return *(arg0 + 0x20);

label_0x4a3760: ;
    return v0;
}

// [0x4a3768..0x4a379c]
DYVal hook_or_fn_0x4a3768(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2;
    r1 = DYMsg(*(arg0 + 0x20), @selector(setIsReposted:), 0);
    r2 = DYMsg(*(arg0 + 0x20), @selector(updateRepostPillVisual));
    return *(arg0 + 0x20);
}

// [0x4a379c..0x4a3874] // Refs: UIColor
DYVal hook_or_fn_0x4a379c(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11;
    DYVal v0;
    r1 = DYMsg(arg0[0x20], @selector(followPillBtn));
    r2 = DYMsg(arg0[0x20], @selector(isFollowed));
    r3 = DYMsg(r1, @selector(setTitle:forState:), ((r2 != 0) ? DYVal(@"已关注" ) : DYVal(@"关注")), 0);
    r4 = DYMsg(arg0[0x20], @selector(followPillBtn));
    r5 = DYMsg(arg0[0x20], @selector(isFollowed));
    if (!r5) goto label_0x4a3820;
    r6 = DYMsg(objc_getClass("UIColor"), @selector(colorWithWhite:alpha:), ((r2 != 0) ? DYVal(@"已关注" ) : DYVal(@"关注")), 0);
    goto label_0x4a382c;

label_0x4a3820: ;
    r7 = DYMsg(v0, @selector(whiteColor));
    r8 = DYMsg(r4, @selector(setTitleColor:forState:), r7, 0);
    r9 = DYMsg(arg0[0x20], @selector(isFollowed));
    r10 = DYMsg(arg0[0x20], @selector(followGlass));
    r11 = DYMsg(r10, @selector(setAlpha:), 0.72);
    return r10;

label_0x4a382c: ;
    return (DYVal)DYVal();
}

// [0x4a3874..0x4a389c]
DYVal hook_or_fn_0x4a3874(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1;
    r1 = DYMsg(*(arg0 + 0x20), @selector(executeNativeFollowToggle:), arg0[0x28]);
    return *(arg0 + 0x20);
}

// [0x4a389c..0x4a38c0]
DYVal hook_or_fn_0x4a389c(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1;
    r1 = DYMsg(*(arg0 + 0x20), @selector(applyXAvatarRingState));
    return *(arg0 + 0x20);
}

// [0x4a38c0..0x4a3930] // Refs: NSMutableParagraphStyle, NSParagraphStyle
DYVal hook_or_fn_0x4a38c0(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6;
    r1 = DYMsg(objc_getClass("NSParagraphStyle"), @selector(class));
    r2 = DYCallSDK(objc_opt_isKindOfClass, arg1, r1, arg2, arg3);
    if (!(r2 & 1)) goto label_0x4a38f8;
    r3 = DYMsg(arg1, @selector(mutableCopy));
    goto label_0x4a3904;

label_0x4a38f8: ;
    r4 = DYMsg(objc_getClass("NSMutableParagraphStyle"), @selector(new));
    r5 = DYMsg(r4, @selector(setLineBreakMode:), 0);
    r6 = DYMsg(arg0[0x20], @selector(addAttribute:value:range:), DYVal(NSParagraphStyleAttributeName), r4, arg2);
    return arg1;

label_0x4a3904: ;
    return (DYVal)DYVal();
}

// [0x4a3930..0x4a39d8]
DYVal hook_or_fn_0x4a3930(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6;
    DYVal v0, v30;
    double d0 = 0.0;
    r1 = DYCallSDK(CGRectInset, arg0, v30, arg2, arg3);
    r2 = DYCallSDK(CGRectContainsPoint, r1, v30, arg2, arg3);
    if (!r2) goto label_0x4a39d0;
    r3 = DYCallSDK(CGRectGetMinX, r2, v30, arg2, arg3);
    r4 = DYCallSDK(CGRectGetMaxX, r3, v30, arg2, arg3);
    r5 = DYCallSDK(CGRectGetMinY, r4, v30, arg2, arg3);
    r6 = DYCallSDK(CGRectGetMaxY, r5, v30, arg2, arg3);
    if (((arg0[0x40] - (arg0[0x38] - d0)) * (arg0[0x40] - (arg0[0x38] - d0))) <= arg0[0x28][0x8][0x18]) goto label_0x4a39d0;
    *(arg0[0x28][0x8] + 0x18) = ((arg0[0x40] - (arg0[0x38] - d0)) * (arg0[0x40] - (arg0[0x38] - d0)));
    *(arg0[0x30][0x8] + 0x28) = arg0[0x20];
    return arg0[0x30][0x8][0x28];

label_0x4a39d0: ;
    return v0;
}

// [0x4a39d8..0x4a3af8]
DYVal hook_or_fn_0x4a39d8(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10;
    DYVal local_0x0, local_0x48;
    DYVal stack_chk_guard, v8;
    if (!arg0) goto label_0x4a3ac4;
    if (arg1 > 14) goto label_0x4a3ac4;
    if (g_data_0x890fa0 != -1) goto label_0x4a3adc;

label_0x4a3a14: ;
    if (!g_data_0x890f98) goto label_0x4a3a28;
    r1 = DYCallSDK(objc_opt_isKindOfClass, arg0, g_data_0x890f98);
    if ((r1 & 1)) goto label_0x4a3a50;
    r2 = DYMsg(arg0, @selector(class));
    r3 = DYCallSDK(NSStringFromClass, r2, g_data_0x890f98);
    r4 = DYMsg(r3, @selector(isEqualToString:), @"AWEPlayInteractionDescriptionLabel");
    if (!r4) goto label_0x4a3a5c;
    goto label_0x4a3ac4;
    r5 = DYMsg(arg0, @selector(subviews));
    r6 = DYMsg(r5, @selector(countByEnumeratingWithState:objects:count:), &local_0x0, &local_0x48, 16);
    if (!r6) goto label_0x4a3ab4;

label_0x4a3a78: ;
    if ((*DYVal(v8)) == g_data_0x890000) goto label_0x4a3a88;
    r7 = DYCallSDK(objc_enumerationMutation, r5);
    r8 = hook_or_fn_0x4a39d8((*DYVal(v8))[0], (arg1 + 1));
    if (r8) goto label_0x4a3ac0;
    if ((0 + 1) < r6) goto label_0x4a3a7c;
    r9 = DYMsg(r5, @selector(countByEnumeratingWithState:objects:count:), &local_0x0, &local_0x48, 16);
    if (r9) goto label_0x4a3a78;
    goto label_0x4a3ac4;
    if (stack_chk_guard != (*DYVal(v8))) goto label_0x4a3af4;
    return r5;

label_0x4a3adc: ;
    r10 = DYCallSDK(dispatch_once, 0x890fa0, __global_block_0x4a3c4c);
    goto label_0x4a3a14;

label_0x4a3af4: ;

label_0x4a3a28: ;
label_0x4a3a50: ;
label_0x4a3a5c: ;
label_0x4a3a7c: ;
label_0x4a3a88: ;
label_0x4a3ab4: ;
label_0x4a3ac0: ;
label_0x4a3ac4: ;
    return (DYVal)DYVal();
}

// [0x4a3af8..0x4a3afc]
DYVal hook_or_fn_0x4a3af8(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    return arg0;
}

// [0x4a3afc..0x4a3b00]
DYVal hook_or_fn_0x4a3afc(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    return arg0;
}

// [0x4a3b00..0x4a3c4c] // Refs: NSCharacterSet
DYVal hook_or_fn_0x4a3b00(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12, r13, r14, r15;
    DYVal v4;
    if (!arg1) goto label_0x4a3c40;
    if (!arg3) goto label_0x4a3c40;
    r1 = DYMsg(arg0[0x20], @selector(length));
    if ((arg2 + arg3) > r1) goto label_0x4a3c40;
    r2 = DYMsg(arg0[0x20], @selector(string));
    r3 = DYMsg(r2, @selector(substringWithRange:), arg2);
    r4 = DYMsg(objc_getClass("NSCharacterSet"), @selector(whitespaceAndNewlineCharacterSet));
    r5 = DYMsg(r3, @selector(stringByTrimmingCharactersInSet:), r4);
    r6 = DYMsg(r5, @selector(length));
    if (!r6) goto label_0x4a3c3c;
    r7 = DYMsg(r5, @selector(hasPrefix:), @"#");
    if ((r7 & 1)) goto label_0x4a3ba8;
    r8 = DYMsg(r5, @selector(hasPrefix:), @"@");
    if (!(r8 & 1)) goto label_0x4a3bc0;
    r9 = DYMsg(r5, @selector(substringFromIndex:), 1);
    goto label_0x4a3bc8;

label_0x4a3bc8: ;
    r10 = DYMsg(arg0[0x28], @selector(isMention));
    if (!r10) goto label_0x4a3be8;
    r11 = DYMsg(r5, @selector(hasPrefix:), @"@");
    if ((r11 & 1)) goto label_0x4a3c00;
    goto label_0x4a3bf8;
    r12 = DYMsg(r5, @selector(hasPrefix:), @"#");
    if ((r12 & 1)) goto label_0x4a3c00;
    r13 = DYMsg(r5, @selector(hasPrefix:), @"@");
    if ((r13 & 1)) goto label_0x4a3c38;

label_0x4a3c00: ;
    r14 = DYMsg(r5, @selector(isEqualToString:), arg0[0x30]);
    if ((r14 & 1)) goto label_0x4a3c18;
    r15 = DYMsg(r5, @selector(isEqualToString:), arg0[0x38]);
    if (!r15) goto label_0x4a3c38;

label_0x4a3c18: ;
    *(arg0[0x40][0x8] + 0x28) = arg1;
    *v4 = 1;

label_0x4a3c40: ;
    return arg1;

label_0x4a3ba8: ;
label_0x4a3bc0: ;
label_0x4a3be8: ;
label_0x4a3bf8: ;
label_0x4a3c38: ;
label_0x4a3c3c: ;
    return (DYVal)DYVal();
}

// [0x4a3c4c..0x4a3c70] // GlobalBlock struct @ 0x74f7b0 | Refs: AWEPlayInteractionDescriptionLabel
DYVal __global_block_invoke_0x4a3c4c(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    g_data_0x890f98 = DYCallSDK(NSClassFromString, @"AWEPlayInteractionDescriptionLabel");
    return DYCallSDK(NSClassFromString, @"AWEPlayInteractionDescriptionLabel");
}

// [0x4a3c70..0x4a3c94]
DYVal hook_or_fn_0x4a3c70(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1;
    r1 = DYMsg(*(arg0 + 0x20), @selector(handleCommentTap));
    return *(arg0 + 0x20);
}

// [0x4a3c94..0x4a3cb8]
DYVal hook_or_fn_0x4a3c94(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1;
    r1 = DYMsg(*(arg0 + 0x20), @selector(handleRepostTap));
    return *(arg0 + 0x20);
}

// [0x4a3cb8..0x4a3cdc]
DYVal hook_or_fn_0x4a3cb8(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1;
    r1 = DYMsg(*(arg0 + 0x20), @selector(handleLikeTap));
    return *(arg0 + 0x20);
}

// [0x4a3cdc..0x4a3d00]
DYVal hook_or_fn_0x4a3cdc(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1;
    r1 = DYMsg(*(arg0 + 0x20), @selector(handleFavTap));
    return *(arg0 + 0x20);
}

// [0x4a3d00..0x4a3d24]
DYVal hook_or_fn_0x4a3d00(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1;
    r1 = DYMsg(*(arg0 + 0x20), @selector(handleShareTap));
    return *(arg0 + 0x20);
}

// [0x4a46e0..0x4a474c] // Keys: DYInsXCtrl_iconAdjust_size | Refs: NSUserDefaults
DYVal hook_or_fn_0x4a46e0(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3;
    r1 = DYMsg(objc_getClass("NSUserDefaults"), @selector(standardUserDefaults));
    r2 = DYMsg(r1, @selector(objectForKey:), @"DYInsXCtrl_iconAdjust_size");
    if (!r2) goto label_0x4a4738;
    r3 = DYMsg(r1, @selector(doubleForKey:), @"DYInsXCtrl_iconAdjust_size");
    goto label_0x4a473c;

label_0x4a4738: ;
    return r1;

label_0x4a473c: ;
    return (DYVal)DYVal();
}

// [0x4a474c..0x4a4768]
DYVal hook_or_fn_0x4a474c(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1;
    DYVal local_0x0;
    r1 = DYMsg(arg0[0x20], @selector(setTransform:), &local_0x0);
    return r1;
}

// [0x4a4768..0x4a4794]
DYVal hook_or_fn_0x4a4768(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2;
    DYVal local_0x0;
    r1 = DYCallSDK(CGAffineTransformMakeScale, arg0, arg1, arg2, arg3);
    r2 = DYMsg(arg0[0x20], @selector(setTransform:), &local_0x0);
    return r2;
}

// [0x4a4794..0x4a4b78] // Refs: AVAssetImageGenerator, AVURLAsset, NSDictionary, NSMutableArray
DYVal hook_or_fn_0x4a4794(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12, r13, r14, r15, r16;
    DYVal r17, r18, r19, r20, r21, r22, r23, r24, r25, r26, r27, r28, r29, r30, r31, r32;
    DYVal r33;
    DYVal local_0x10, local_0x50, local_0xa0, local_0xc0;
    DYVal stack_chk_guard, v29, v8;
    double d0 = 0.0;
    if (!arg0) goto label_0x4a4818;
    r1 = DYMsg(objc_getClass("NSDictionary"), @selector(dictionaryWithObjects:forKeys:count:), (v29 - 0x78), (v29 - 0x80), 1);
    r2 = DYMsg(objc_getClass("AVURLAsset"), @selector(URLAssetWithURL:options:), arg0, r1);
    if (!r2) goto label_0x4a4820;
    r3 = DYMsg(r2, @selector(duration));
    goto label_0x4a4828;

label_0x4a4818: ;
    goto label_0x4a4b5c;

label_0x4a4820: ;

label_0x4a4828: ;
    r4 = DYCallSDK(CMTimeGetSeconds, &local_0xa0);
    if (d0 != 0.05) goto label_0x4a4854;
    goto label_0x4a4b58;

label_0x4a4854: ;
    r5 = DYMsg(DYMsg(objc_getClass("AVAssetImageGenerator"), @selector(alloc)), @selector(initWithAsset:), r2);
    r6 = DYMsg(r5, @selector(setAppliesPreferredTrackTransform:), 1);
    r7 = DYMsg(r5, @selector(setMaximumSize:), 1);
    r8 = DYCallSDK(CMTimeMakeWithSeconds, 600, 1);
    r9 = DYMsg(r5, @selector(setRequestedTimeToleranceBefore:), &local_0xa0);
    r10 = DYCallSDK(CMTimeMakeWithSeconds, 600, &local_0xa0);
    r11 = DYMsg(r5, @selector(setRequestedTimeToleranceAfter:), &local_0xa0);
    r12 = DYMsg(objc_getClass("NSMutableArray"), @selector(arrayWithCapacity:), ((((v8 > 2) ? DYVal(v8 ) : DYVal(2)) < 0x4b) ? ((v8 > 2) ? DYVal(v8 ) : DYVal(2)) : 75));

label_0x4a491c: ;
    if (((((v8 > 2) ? DYVal(v8 ) : DYVal(2)) < 0x4b) ? ((v8 > 2) ? DYVal(v8 ) : DYVal(2)) : 75) == 0) goto label_0x4a4964;
    r13 = DYCallSDK(CMTimeMakeWithSeconds, 600);
    r14 = DYMsg(r5, @selector(copyCGImageAtTime:actualTime:error:), &local_0x50, 0, 0);
    if (!r14) goto label_0x4a495c;
    r15 = DYMsg(r12, @selector(addObject:), r14);

label_0x4a495c: ;
    goto label_0x4a491c;
    r16 = DYMsg(r12, @selector(count));
    if (!r16) goto label_0x4a4b2c;
    r17 = DYMsg(objc_getClass("NSMutableData"), @selector(data));
    r18 = DYMsg(r12, @selector(count));
    r19 = DYCallSDK(CGImageDestinationCreateWithData, r17, @"com.compuserve.gif", r18, 0);
    if (!r19) goto label_0x4a4b4c;
    r20 = DYMsg(objc_getClass("NSDictionary"), @selector(dictionaryWithObjects:forKeys:count:), (v29 - 0x98), (v29 - 0xa0), 1);
    r21 = DYMsg(objc_getClass("NSDictionary"), @selector(dictionaryWithObjects:forKeys:count:), (v29 - 0x88), (v29 - 0x90), 1);
    r22 = DYCallSDK(CGImageDestinationSetProperties, r19, r21, (v29 - 0x88), (v29 - 0x90));
    r23 = DYMsg(objc_getClass("NSNumber"), @selector(numberWithDouble:), d0);
    r24 = DYMsg(objc_getClass("NSNumber"), @selector(numberWithDouble:), d0);
    r25 = DYMsg(objc_getClass("NSDictionary"), @selector(dictionaryWithObjects:forKeys:count:), (v29 - 0xc0), (v29 - 0xd0), 2);
    r26 = DYMsg(objc_getClass("NSDictionary"), @selector(dictionaryWithObjects:forKeys:count:), (v29 - 0xa8), (v29 - 0xb0), 1);
    r27 = DYMsg(r12, @selector(countByEnumeratingWithState:objects:count:), &local_0x10, &local_0xc0, 16);
    if (!r27) goto label_0x4a4b00;

label_0x4a4ac8: ;
    if ((*DYVal(v8)) == (*DYVal(kCGImagePropertyGIFUnclampedDelayTime))) goto label_0x4a4ad8;
    r28 = DYCallSDK(objc_enumerationMutation, r12);

label_0x4a4ad8: ;
    r29 = DYCallSDK(CGImageDestinationAddImage, r19, v8[0], r26);
    if ((0 + 1) < r27) goto label_0x4a4acc;
    r30 = DYMsg(r12, @selector(countByEnumeratingWithState:objects:count:), &local_0x10, &local_0xc0, 16);
    if (r30) goto label_0x4a4ac8;
    r31 = DYCallSDK(CGImageDestinationFinalize, r19, v8[0], &local_0x10, &local_0xc0);
    r32 = DYCallSDK(CFRelease, r19, v8[0], &local_0x10, &local_0xc0);
    if (!r31) goto label_0x4a4b34;
    r33 = DYMsg(r17, @selector(length));
    goto label_0x4a4b3c;

label_0x4a4b2c: ;
    goto label_0x4a4b50;

label_0x4a4b34: ;

label_0x4a4b3c: ;
    if (stack_chk_guard != v8) goto label_0x4a4b74;
    return 0;

label_0x4a4b74: ;

label_0x4a4964: ;
label_0x4a4acc: ;
label_0x4a4b00: ;
label_0x4a4b4c: ;
label_0x4a4b50: ;
label_0x4a4b58: ;
label_0x4a4b5c: ;
    return (DYVal)DYVal();
}

#pragma mark - @implementation DIXActionPillButton

@implementation DIXActionPillButton

// [0x4a3d24..0x4a3f6c]
- (id)initWithFrame:(CGRect)frame {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12, r13, r14, r15, r16;
    DYVal r17, r18, r19, r20, r21, r22, r23, r24, r25, r26, r27, r28, r29, r30, r31, r32;
    DYVal r33, r34, r35, r36, r37, r38, r39, r40, r41, r42, r43;
    DYVal v3;
    double d1 = 0.0, d2 = 0.0, d3 = 0.0;
    r1 = DYMsgSuper(self, class_getSuperclass(objc_getClass("DIXActionPillButton")), @selector(initWithFrame:), CGRectMake(frame, d1, d2, d3));
    if (!r1) goto label_0x4a3f60;
    r2 = DYMsg(objc_getClass("UIColor"), @selector(clearColor));
    r3 = DYMsg(r1, @selector(setBackgroundColor:), r2);
    r4 = DYMsg(r1, @selector(setClipsToBounds:), 0);
    r5 = DYMsg(DYMsg(objc_getClass("UIVisualEffectView"), @selector(alloc)), @selector(initWithEffect:), 0);
    ((DIXActionPillButton *)(id)DYVal(r1))->_glassBg = r5;
    r6 = DYMsg(((DIXActionPillButton *)(id)DYVal(r1))->_glassBg, @selector(setUserInteractionEnabled:), 0);
    r7 = DYMsg(((DIXActionPillButton *)(id)DYVal(r1))->_glassBg, @selector(setHidden:), 1);
    r8 = DYMsg(r1, @selector(addSubview:), ((DIXActionPillButton *)(id)DYVal(r1))->_glassBg);
    r9 = DYMsg(DYMsg(objc_getClass("UIImageView"), @selector(alloc)), @selector(initWithFrame:), CGRectMake(0.0, 0.0, 20, 20));
    ((DIXActionPillButton *)(id)DYVal(r1))->_iconIV = r9;
    r10 = DYMsg(((DIXActionPillButton *)(id)DYVal(r1))->_iconIV, @selector(setContentMode:), 1);
    r11 = DYMsg(((DIXActionPillButton *)(id)DYVal(r1))->_iconIV, @selector(setUserInteractionEnabled:), 0);
    r12 = DYMsg(objc_getClass("UIColor"), @selector(blackColor));
    r13 = DYMsg(r12, @selector(CGColor));
    r14 = DYMsg(((DIXActionPillButton *)(id)DYVal(r1))->_iconIV, @selector(layer));
    r15 = DYMsg(r14, @selector(setShadowColor:), r13);
    r16 = DYMsg(((DIXActionPillButton *)(id)DYVal(r1))->_iconIV, @selector(layer));
    r17 = DYMsg(r16, @selector(setShadowOpacity:), r13);
    r18 = DYMsg(((DIXActionPillButton *)(id)DYVal(r1))->_iconIV, @selector(layer));
    r19 = DYMsg(r18, @selector(setShadowRadius:), r13);
    r20 = DYMsg(((DIXActionPillButton *)(id)DYVal(r1))->_iconIV, @selector(layer));
    r21 = DYMsg(r20, @selector(setShadowOffset:), r13);
    r22 = DYMsg(r1, @selector(addSubview:), ((DIXActionPillButton *)(id)DYVal(r1))->_iconIV);
    r23 = DYMsg(DYMsg(objc_getClass("UILabel"), @selector(alloc)), @selector(init));
    ((DIXActionPillButton *)(id)DYVal(r1))->_countLabel = r23;
    r24 = DYMsg(objc_getClass("UIFont"), @selector(monospacedDigitSystemFontOfSize:weight:), ((DIXActionPillButton *)(id)DYVal(r1))->_iconIV, v3);
    r25 = DYMsg(((DIXActionPillButton *)(id)DYVal(r1))->_countLabel, @selector(setFont:), r24);
    r26 = DYMsg(objc_getClass("UIColor"), @selector(colorWithWhite:alpha:), r24, v3);
    r27 = DYMsg(((DIXActionPillButton *)(id)DYVal(r1))->_countLabel, @selector(setTextColor:), r26);
    r28 = DYMsg(((DIXActionPillButton *)(id)DYVal(r1))->_countLabel, @selector(setLineBreakMode:), 2);
    r29 = DYMsg(((DIXActionPillButton *)(id)DYVal(r1))->_countLabel, @selector(setUserInteractionEnabled:), 0);
    r30 = DYMsg(objc_getClass("UIColor"), @selector(blackColor));
    r31 = DYMsg(r30, @selector(CGColor));
    r32 = DYMsg(((DIXActionPillButton *)(id)DYVal(r1))->_countLabel, @selector(layer));
    r33 = DYMsg(r32, @selector(setShadowColor:), r31);
    r34 = DYMsg(((DIXActionPillButton *)(id)DYVal(r1))->_countLabel, @selector(layer));
    r35 = DYMsg(r34, @selector(setShadowOpacity:), r31);
    r36 = DYMsg(((DIXActionPillButton *)(id)DYVal(r1))->_countLabel, @selector(layer));
    r37 = DYMsg(r36, @selector(setShadowRadius:), r31);
    r38 = DYMsg(((DIXActionPillButton *)(id)DYVal(r1))->_countLabel, @selector(layer));
    r39 = DYMsg(r38, @selector(setShadowOffset:), r31);
    r40 = DYMsg(r1, @selector(addSubview:), ((DIXActionPillButton *)(id)DYVal(r1))->_countLabel);
    r41 = DYMsg(r1, @selector(addTarget:action:forControlEvents:), r1, @selector(handlePressDown), 1);
    r42 = DYMsg(r1, @selector(addTarget:action:forControlEvents:), r1, @selector(handlePressUp), 448);
    r43 = DYMsg(r1, @selector(addTarget:action:forControlEvents:), r1, @selector(handleTap), 64);

label_0x4a3f60: ;
    return r1;
}

// [0x4a3f6c..0x4a3fb0]
- (void)handlePressDown {
    DYVal r1;
    DYVal local_0x8;
    DYVal v3;
    r1 = DYMsg(objc_getClass("UIView"), @selector(animateWithDuration:animations:), &local_0x8, v3);
    return;
}

// [0x4a3fb0..0x4a4004]
- (void)handlePressUp {
    DYVal r1;
    DYVal local_0x8;
    DYVal v5, v6, v7;
    r1 = DYMsg(objc_getClass("UIView"), @selector(animateWithDuration:delay:usingSpringWithDamping:initialSpringVelocity:options:animations:completion:), 0, &local_0x8, 0, v5, v6, v7, objc_getClass("UIView"));
    return;
}

// [0x4a4004..0x4a4050]
- (void)handleTap {
    DYVal r1, r2;
    r1 = DYMsg(self, @selector(onTap));
    if (!r1) goto label_0x4a4048;
    r2 = DYMsg(self, @selector(onTap));
    (r2[0x10])(r2, _cmd);
    return;
    return;

label_0x4a4048: ;
    return;
}

// [0x4a4050..0x4a4194]
- (void)configureIcon:(id)configureIcon tint:(id)tint countText:(id)countText iconOnly:(BOOL)iconOnly glassMode:(NSInteger)glassMode {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12, r13, r14, r15, r16;
    DYVal r17, r18;
    r1 = DYMsg(self, @selector(setIconOnlyMode:), iconOnly);
    r2 = DYMsg(self, @selector(glassStyleMode));
    if (r2 == glassMode) goto label_0x4a40a8;
    r3 = DYMsg(self, @selector(setGlassStyleMode:), glassMode);
    r4 = DYMsg(self, @selector(setGlassInitialized:), 0);

label_0x4a40a8: ;
    r5 = DYMsg(self, @selector(glassBg));
    r6 = DYMsg(r5, @selector(setHidden:), (glassMode < 1));
    if (glassMode > 0) goto label_0x4a40e0;
    r7 = DYMsg(self, @selector(setGlassInitialized:), 0);
    r8 = DYMsg(self, @selector(setLastAppliedGlassMode:), 0);

label_0x4a40e0: ;
    if (!configureIcon) goto label_0x4a4100;
    r9 = DYMsg(self, @selector(iconIV));
    r10 = DYMsg(r9, @selector(setImage:), configureIcon);

label_0x4a4100: ;
    if (!tint) goto label_0x4a4120;
    r11 = DYMsg(self, @selector(iconIV));
    r12 = DYMsg(r11, @selector(setTintColor:), tint);

label_0x4a4120: ;
    r13 = DYMsg(self, @selector(countLabel));
    r14 = DYMsg(r13, @selector(setText:), ((((countText != 0) ? iconOnly : (0 + 1)) != 0) ? @"" : countText));
    r15 = DYMsg(((((countText != 0) ? iconOnly : (0 + 1)) != 0) ? @"" : countText), @selector(length));
    r16 = DYMsg(self, @selector(countLabel));
    r17 = DYMsg(r16, @selector(setHidden:), (r15 == 0));
    r18 = DYMsg(self, @selector(setNeedsLayout));
    return;
}

// [0x4a4194..0x4a4248]
- (void)didMoveToWindow {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8;
    r1 = DYMsgSuper(self, class_getSuperclass(objc_getClass("DIXActionPillButton")), @selector(didMoveToWindow));
    r2 = DYMsg(self, @selector(window));
    if (!r2) goto label_0x4a4224;
    r3 = DYMsg(self, @selector(glassStyleMode));
    if (r3 < 1) goto label_0x4a4224;
    r4 = DYMsg(self, @selector(glassBg));
    r5 = DYMsg(r4, @selector(effect));
    if (!r5) goto label_0x4a422c;
    r6 = DYMsg(self, @selector(glassInitialized));
    if (!(r6 & 1)) goto label_0x4a4234;
    goto label_0x4a4240;
    goto label_0x4a4240;
    r7 = DYMsg(self, @selector(setGlassInitialized:), 0);
    r8 = DYMsg(self, @selector(setNeedsLayout));

label_0x4a4240: ;
    return;

label_0x4a4224: ;
label_0x4a422c: ;
label_0x4a4234: ;
    return;
}

// [0x4a4248..0x4a4590]
- (void)layoutSubviews {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12, r13, r14, r15, r16;
    DYVal r17, r18, r19, r20, r21, r22, r23, r24, r25, r26, r27, r28, r29, r30, r31, r32;
    DYVal r33, r34, r35, r36, r37, r38, r39, r40, r41, r42, r43, r44, r45, r46;
    DYVal v2, w8;
    double d0 = 0.0, d1 = 0.0, d2 = 0.0, d3 = 0.0, d9 = 0.0;
    r1 = DYMsgSuper(self, class_getSuperclass(objc_getClass("DIXActionPillButton")), @selector(layoutSubviews));
    r2 = DYMsg(self, @selector(bounds));
    r3 = DYCallSDK(CGRectGetWidth, r2, @selector(layoutSubviews));
    r4 = DYMsg(self, @selector(bounds));
    r5 = DYCallSDK(CGRectGetHeight, r4, @selector(layoutSubviews));
    r6 = DYMsg(self, @selector(glassStyleMode));
    if (r6 <= 1) goto label_0x4a43b4;
    r7 = DYMsg(self, @selector(glassBg));
    r8 = DYMsg(r7, @selector(frame));
    r9 = DYMsg(self, @selector(bounds));
    r10 = DYCallSDK(CGRectEqualToRect, r9, @selector(layoutSubviews));
    if ((r10 & 1)) goto label_0x4a42f4;
    r11 = DYMsg(self, @selector(bounds));
    r12 = DYMsg(self, @selector(glassBg));
    r13 = DYMsg(r12, @selector(setFrame:), CGRectMake(10, d1, d2, d3));

label_0x4a42f4: ;
    r14 = DYMsg(self, @selector(window));
    if (!r14) goto label_0x4a43b4;
    r15 = DYMsg(self, @selector(glassInitialized));
    if (w8 != 1) goto label_0x4a4368;
    r16 = DYMsg(self, @selector(lastAppliedGlassMode));
    r17 = DYMsg(self, @selector(glassStyleMode));
    if (r16 != r17) goto label_0x4a4368;
    r18 = DYMsg(self, @selector(glassBg));
    r19 = DYMsg(r18, @selector(effect));
    if (!r19) goto label_0x4a436c;
    goto label_0x4a43b4;

label_0x4a436c: ;
    r20 = DYMsg(self, @selector(glassBg));
    r21 = DYMsg(self, @selector(glassStyleMode));
    r22 = hook_or_fn_0x492394(r20, (r21 == 1), 1);
    r23 = DYMsg(self, @selector(setGlassInitialized:), 1);
    r24 = DYMsg(self, @selector(glassStyleMode));
    r25 = DYMsg(self, @selector(setLastAppliedGlassMode:), r24);

label_0x4a43b4: ;
    r26 = hook_or_fn_0x4a46e0();
    r27 = hook_or_fn_0x4a1940(@"iconAdjust");
    r28 = hook_or_fn_0x4a19e0(@"iconAdjust");
    r29 = hook_or_fn_0x4a1cdc(@"iconAdjust");
    r30 = DYMsg(self, @selector(iconIV));
    r31 = DYMsg(r30, @selector(setAlpha:), d0);
    r32 = DYMsg(self, @selector(countLabel));
    r33 = DYMsg(r32, @selector(isHidden));
    if (!(r33 & 1)) goto label_0x4a4428;
    goto label_0x4a4458;

label_0x4a4428: ;
    r34 = DYMsg(self, @selector(countLabel));
    r35 = DYMsg(r34, @selector(text));
    r36 = DYMsg(r35, @selector(length));
    if (r6 < 1) goto label_0x4a44cc;
    if ((r36 != 0)) goto label_0x4a44cc;
    r37 = DYMsg(self, @selector(iconIV));
    r38 = DYMsg(r37, @selector(setBounds:), v2);
    r39 = DYMsg(self, @selector(iconIV));
    r40 = DYMsg(r39, @selector(setCenter:), v2);
    goto label_0x4a4584;

label_0x4a44cc: ;
    r41 = DYMsg(r39, @selector(iconIV));
    r42 = DYMsg(r41, @selector(setBounds:), v2);
    r43 = DYMsg(r39, @selector(iconIV));
    r44 = DYMsg(r43, @selector(setCenter:), v2);
    if (!(r36 != 0)) goto label_0x4a4588;
    r45 = DYMsg(r39, @selector(countLabel));
    r46 = DYMsg(r45, @selector(setFrame:), CGRectMake(((d9 + -18) * 0.5), 0.5, 6, 18));

label_0x4a4588: ;
    return;

label_0x4a4368: ;
label_0x4a4458: ;
label_0x4a4584: ;
    return;
}

// [0x4a4590..0x4a459c]
- (id)glassBg {
    return self->_glassBg;
}

// [0x4a459c..0x4a45c8]
- (void)setGlassBg:(id)glassBg {
    self->_glassBg = glassBg;
    return;
}

// [0x4a45c8..0x4a45d4]
- (id)iconIV {
    return self->_iconIV;
}

// [0x4a45d4..0x4a4600]
- (void)setIconIV:(id)iconIV {
    self->_iconIV = iconIV;
    return;
}

// [0x4a4600..0x4a460c]
- (id)countLabel {
    return self->_countLabel;
}

// [0x4a460c..0x4a4638]
- (void)setCountLabel:(id)countLabel {
    self->_countLabel = countLabel;
    return;
}

// [0x4a4638..0x4a4644]
- (BOOL)iconOnlyMode {
    return self->_iconOnlyMode;
}

// [0x4a4644..0x4a4650]
- (void)setIconOnlyMode:(BOOL)iconOnlyMode {
    self->_iconOnlyMode = iconOnlyMode;
    return;
}

// [0x4a4650..0x4a465c]
- (NSInteger)glassStyleMode {
    return self->_glassStyleMode;
}

// [0x4a465c..0x4a4668]
- (void)setGlassStyleMode:(NSInteger)glassStyleMode {
    self->_glassStyleMode = glassStyleMode;
    return;
}

// [0x4a4668..0x4a4674]
- (NSInteger)lastAppliedGlassMode {
    return self->_lastAppliedGlassMode;
}

// [0x4a4674..0x4a4680]
- (void)setLastAppliedGlassMode:(NSInteger)lastAppliedGlassMode {
    self->_lastAppliedGlassMode = lastAppliedGlassMode;
    return;
}

// [0x4a4680..0x4a468c]
- (BOOL)glassInitialized {
    return self->_glassInitialized;
}

// [0x4a468c..0x4a4698]
- (void)setGlassInitialized:(BOOL)glassInitialized {
    self->_glassInitialized = glassInitialized;
    return;
}

// [0x4a4698..0x4a46a4]
- (id /* block */)onTap {
    return self->_onTap;
}

// [0x4a46a4..0x4a46b0]
- (void)setOnTap:(id /* block */)onTap {
    self->_onTap = onTap;
    return;
}


@end
