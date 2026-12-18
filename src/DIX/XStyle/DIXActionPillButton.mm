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
    r1 = DY_SDK_CALL(CGAffineTransformMakeScale, arg0, arg1, arg2, arg3);
    r2 = [arg0[0x20] setTransform:&local_0x0];
    r3 = [arg0[0x20] setAlpha:0.0];
    return r3;
}

// [0x4a3308..0x4a330c]
DYVal hook_or_fn_0x4a3308(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    return [arg0[0x20] removeFromSuperview];
}

// [0x4a330c..0x4a333c]
DYVal hook_or_fn_0x4a330c(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4;
    DYVal local_0x0;
    r1 = [arg0[0x20] setCenter:arg2];
    r2 = DY_SDK_CALL(CGAffineTransformMakeScale, r1, arg1, arg2, arg3);
    r3 = [arg0[0x20] setTransform:&local_0x0];
    r4 = [arg0[0x20] setAlpha:0.0];
    return r4;
}

// [0x4a333c..0x4a3340]
DYVal hook_or_fn_0x4a333c(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    return [arg0[0x20] removeFromSuperview];
}

// [0x4a3340..0x4a3384]
DYVal hook_or_fn_0x4a3340(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3;
    DYVal local_0x0;
    r1 = [arg0[0x20] favPill];
    r2 = [(id)r1 iconIV];
    r3 = [(id)r2 setTransform:&local_0x0];
    return r1;
}

// [0x4a3384..0x4a33f0]
DYVal hook_or_fn_0x4a3384(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3;
    DYVal v0;
    r1 = [(id)*(arg0 + 0x20) interactionVC];
    if (!r1) goto label_0x4a33e8;
    r2 = [(id)*(arg0 + 0x20) interactionVC];
    r3 = [(id)*(arg0 + 0x20) syncWithInteractionVC:r2 force:1];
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
    r1 = [(id)*(arg0 + 0x20) isDigged];
    if (!r1) goto label_0x4a3498;
    r2 = [(id)*(arg0 + 0x20) likePill];
    r3 = [(id)r2 iconIV];
    r4 = [UIView transitionWithView:r3 duration:0x500000 options:&local_0x8 animations:0 completion:v6];

label_0x4a3498: ;
    return v0;
    r5 = __Unwind_Resume(v0);
    return (DYVal)DYVal();
}

// [0x4a34a8..0x4a34d0]
DYVal hook_or_fn_0x4a34a8(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1;
    r1 = [(id)*(arg0 + 0x20) updateLikePillVisualWithPreset:-1];
    return *(arg0 + 0x20);
}

// [0x4a34d0..0x4a36d4] // Refs: UIImpactFeedbackGenerator
DYVal hook_or_fn_0x4a34d0(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12, r13, r14, r15, r16;
    DYVal r17, r18, r19;
    DYVal local_0x30, local_0x58, local_0x8;
    if (!*(arg0 + 0x20)) goto label_0x4a36c0;
    r1 = [[UIImpactFeedbackGenerator alloc] initWithStyle:0];
    r2 = [(id)r1 impactOccurred];
    r3 = [(id)*(arg0 + 0x20) nativeLikeBtn];
    r4 = [(id)*(arg0 + 0x20) freshNativeButtonForSlot:0 fallback:r3 targetVC:&local_0x58];
    if (!0) goto label_0x4a3588;
    r5 = [(id)*(arg0 + 0x20) interactionVC];
    if (0 == r5) goto label_0x4a3588;
    r6 = hook_or_fn_0x494254(0, @"model", 0, r3);
    if (!r6) goto label_0x4a35b8;
    goto label_0x4a35cc;

label_0x4a3588: ;
    r7 = [(id)*(arg0 + 0x20) currentAwemeModel];
    if (0) goto label_0x4a35d0;
    r8 = [(id)*(arg0 + 0x20) interactionVC];
    goto label_0x4a35d8;

label_0x4a35b8: ;
    r9 = [(id)*(arg0 + 0x20) currentAwemeModel];
    r10 = hook_or_fn_0x4a295c(r4, 0, 0, r9);
    if (0) goto label_0x4a35ec;

label_0x4a35ec: ;
    r11 = [(id)*(arg0 + 0x20) setIsDigged:arg0[0x28]];
    if (arg0[0x28] != 1) goto label_0x4a3674;
    r12 = [(id)*(arg0 + 0x20) likePill];
    r13 = [(id)r12 iconIV];
    r14 = hook_or_fn_0x42240c(r13, &local_0x30, arg0[0x28]);
    goto label_0x4a3680;
    r15 = [(&local_0x30 + 0x20) setLikedPresetIdx:-1];
    r16 = [(id)*(arg0 + 0x20) updateLikePillVisualWithPreset:-1];
    r17 = DY_SDK_CALL(dispatch_time, 0, 0x11e1a300, -1);
    r18 = DY_SDK_CALL(dispatch_after, r17, dispatch_main_q, &local_0x8);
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
    r1 = [(id)*(arg0 + 0x20) commitLikeHeartPreset:arg1];
    return *(arg0 + 0x20);
}

// [0x4a36fc..0x4a3768]
DYVal hook_or_fn_0x4a36fc(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3;
    DYVal v0;
    r1 = [(id)*(arg0 + 0x20) interactionVC];
    if (!r1) goto label_0x4a3760;
    r2 = [(id)*(arg0 + 0x20) interactionVC];
    r3 = [(id)*(arg0 + 0x20) syncWithInteractionVC:r2 force:1];
    return *(arg0 + 0x20);

label_0x4a3760: ;
    return v0;
}

// [0x4a3768..0x4a379c]
DYVal hook_or_fn_0x4a3768(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2;
    r1 = [(id)*(arg0 + 0x20) setIsReposted:0];
    r2 = [(id)*(arg0 + 0x20) updateRepostPillVisual];
    return *(arg0 + 0x20);
}

// [0x4a379c..0x4a3874] // Refs: UIColor
DYVal hook_or_fn_0x4a379c(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11;
    DYVal v0;
    r1 = [arg0[0x20] followPillBtn];
    r2 = [arg0[0x20] isFollowed];
    r3 = [(id)r1 setTitle:((r2 != 0) ? @"已关注" : @"关注") forState:0];
    r4 = [arg0[0x20] followPillBtn];
    r5 = [arg0[0x20] isFollowed];
    if (!r5) goto label_0x4a3820;
    r6 = [UIColor colorWithWhite:((r2 != 0) ? @"已关注" : @"关注") alpha:0];
    goto label_0x4a382c;

label_0x4a3820: ;
    r7 = [(id)v0 whiteColor];
    r8 = [(id)r4 setTitleColor:r7 forState:0];
    r9 = [arg0[0x20] isFollowed];
    r10 = [arg0[0x20] followGlass];
    r11 = [(id)r10 setAlpha:0.72];
    return r10;

label_0x4a382c: ;
    return (DYVal)DYVal();
}

// [0x4a3874..0x4a389c]
DYVal hook_or_fn_0x4a3874(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1;
    r1 = [(id)*(arg0 + 0x20) executeNativeFollowToggle:arg0[0x28]];
    return *(arg0 + 0x20);
}

// [0x4a389c..0x4a38c0]
DYVal hook_or_fn_0x4a389c(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1;
    r1 = [(id)*(arg0 + 0x20) applyXAvatarRingState];
    return *(arg0 + 0x20);
}

// [0x4a38c0..0x4a3930] // Refs: NSMutableParagraphStyle, NSParagraphStyle
DYVal hook_or_fn_0x4a38c0(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6;
    r1 = [NSParagraphStyle class];
    r2 = DY_SDK_CALL(objc_opt_isKindOfClass, arg1, r1, arg2, arg3);
    if (!(r2 & 1)) goto label_0x4a38f8;
    r3 = [(id)arg1 mutableCopy];
    goto label_0x4a3904;

label_0x4a38f8: ;
    r4 = [NSMutableParagraphStyle new];
    r5 = [(id)r4 setLineBreakMode:0];
    r6 = [arg0[0x20] addAttribute:(*NSParagraphStyleAttributeName) value:r4 range:arg2];
    return arg1;

label_0x4a3904: ;
    return (DYVal)DYVal();
}

// [0x4a3930..0x4a39d8]
DYVal hook_or_fn_0x4a3930(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6;
    DYVal v0, v30;
    double d0 = 0.0;
    r1 = DY_SDK_CALL(CGRectInset, arg0, v30, arg2, arg3);
    r2 = DY_SDK_CALL(CGRectContainsPoint, r1, v30, arg2, arg3);
    if (!r2) goto label_0x4a39d0;
    r3 = DY_SDK_CALL(CGRectGetMinX, r2, v30, arg2, arg3);
    r4 = DY_SDK_CALL(CGRectGetMaxX, r3, v30, arg2, arg3);
    r5 = DY_SDK_CALL(CGRectGetMinY, r4, v30, arg2, arg3);
    r6 = DY_SDK_CALL(CGRectGetMaxY, r5, v30, arg2, arg3);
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
    r1 = DY_SDK_CALL(objc_opt_isKindOfClass, arg0, g_data_0x890f98);
    if ((r1 & 1)) goto label_0x4a3a50;
    r2 = [(id)arg0 class];
    r3 = DY_SDK_CALL(NSStringFromClass, r2, g_data_0x890f98);
    r4 = [(id)r3 isEqualToString:@"AWEPlayInteractionDescriptionLabel"];
    if (!r4) goto label_0x4a3a5c;
    goto label_0x4a3ac4;
    r5 = [(id)arg0 subviews];
    r6 = [(id)r5 countByEnumeratingWithState:&local_0x0 objects:&local_0x48 count:16];
    if (!r6) goto label_0x4a3ab4;

label_0x4a3a78: ;
    if ((*v8) == g_data_0x890000) goto label_0x4a3a88;
    r7 = DY_SDK_CALL(objc_enumerationMutation, r5);
    r8 = hook_or_fn_0x4a39d8((*v8)[0], (arg1 + 1));
    if (r8) goto label_0x4a3ac0;
    if ((0 + 1) < r6) goto label_0x4a3a7c;
    r9 = [(id)r5 countByEnumeratingWithState:&local_0x0 objects:&local_0x48 count:16];
    if (r9) goto label_0x4a3a78;
    goto label_0x4a3ac4;
    if ((*stack_chk_guard) != (*v8)) goto label_0x4a3af4;
    return r5;

label_0x4a3adc: ;
    r10 = DY_SDK_CALL(dispatch_once, 0x890fa0, __global_block_0x4a3c4c);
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
    r1 = [arg0[0x20] length];
    if ((arg2 + arg3) hi r1) goto label_0x4a3c40;
    r2 = [arg0[0x20] string];
    r3 = [(id)r2 substringWithRange:arg2];
    r4 = [NSCharacterSet whitespaceAndNewlineCharacterSet];
    r5 = [(id)r3 stringByTrimmingCharactersInSet:r4];
    r6 = [(id)r5 length];
    if (!r6) goto label_0x4a3c3c;
    r7 = [(id)r5 hasPrefix:@"#"];
    if ((r7 & 1)) goto label_0x4a3ba8;
    r8 = [(id)r5 hasPrefix:@"@"];
    if (!(r8 & 1)) goto label_0x4a3bc0;
    r9 = [(id)r5 substringFromIndex:1];
    goto label_0x4a3bc8;

label_0x4a3bc8: ;
    r10 = [arg0[0x28] isMention];
    if (!r10) goto label_0x4a3be8;
    r11 = [(id)r5 hasPrefix:@"@"];
    if ((r11 & 1)) goto label_0x4a3c00;
    goto label_0x4a3bf8;
    r12 = [(id)r5 hasPrefix:@"#"];
    if ((r12 & 1)) goto label_0x4a3c00;
    r13 = [(id)r5 hasPrefix:@"@"];
    if ((r13 & 1)) goto label_0x4a3c38;

label_0x4a3c00: ;
    r14 = [(id)r5 isEqualToString:arg0[0x30]];
    if ((r14 & 1)) goto label_0x4a3c18;
    r15 = [(id)r5 isEqualToString:arg0[0x38]];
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
    g_data_0x890f98 = DY_SDK_CALL(NSClassFromString, @"AWEPlayInteractionDescriptionLabel");
    return DY_SDK_CALL(NSClassFromString, @"AWEPlayInteractionDescriptionLabel");
}

// [0x4a3c70..0x4a3c94]
DYVal hook_or_fn_0x4a3c70(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1;
    r1 = [(id)*(arg0 + 0x20) handleCommentTap];
    return *(arg0 + 0x20);
}

// [0x4a3c94..0x4a3cb8]
DYVal hook_or_fn_0x4a3c94(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1;
    r1 = [(id)*(arg0 + 0x20) handleRepostTap];
    return *(arg0 + 0x20);
}

// [0x4a3cb8..0x4a3cdc]
DYVal hook_or_fn_0x4a3cb8(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1;
    r1 = [(id)*(arg0 + 0x20) handleLikeTap];
    return *(arg0 + 0x20);
}

// [0x4a3cdc..0x4a3d00]
DYVal hook_or_fn_0x4a3cdc(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1;
    r1 = [(id)*(arg0 + 0x20) handleFavTap];
    return *(arg0 + 0x20);
}

// [0x4a3d00..0x4a3d24]
DYVal hook_or_fn_0x4a3d00(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1;
    r1 = [(id)*(arg0 + 0x20) handleShareTap];
    return *(arg0 + 0x20);
}

// [0x4a46e0..0x4a474c] // Keys: DYInsXCtrl_iconAdjust_size | Refs: NSUserDefaults
DYVal hook_or_fn_0x4a46e0(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3;
    r1 = NSUserDefaults.standardUserDefaults;
    r2 = [(id)r1 objectForKey:@"DYInsXCtrl_iconAdjust_size"];
    if (!r2) goto label_0x4a4738;
    r3 = [(id)r1 doubleForKey:@"DYInsXCtrl_iconAdjust_size"];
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
    r1 = [arg0[0x20] setTransform:&local_0x0];
    return r1;
}

// [0x4a4768..0x4a4794]
DYVal hook_or_fn_0x4a4768(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2;
    DYVal local_0x0;
    r1 = DY_SDK_CALL(CGAffineTransformMakeScale, arg0, arg1, arg2, arg3);
    r2 = [arg0[0x20] setTransform:&local_0x0];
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
    r1 = [NSDictionary dictionaryWithObjects:(v29 - 0x78) forKeys:(v29 - 0x80) count:1];
    r2 = [AVURLAsset URLAssetWithURL:arg0 options:r1];
    if (!r2) goto label_0x4a4820;
    r3 = [(id)r2 duration];
    goto label_0x4a4828;

label_0x4a4818: ;
    goto label_0x4a4b5c;

label_0x4a4820: ;

label_0x4a4828: ;
    r4 = DY_SDK_CALL(CMTimeGetSeconds, &local_0xa0);
    if (d0 != 0.05) goto label_0x4a4854;
    goto label_0x4a4b58;

label_0x4a4854: ;
    r5 = [[AVAssetImageGenerator alloc] initWithAsset:r2];
    r6 = [(id)r5 setAppliesPreferredTrackTransform:1];
    r7 = [(id)r5 setMaximumSize:1];
    r8 = DY_SDK_CALL(CMTimeMakeWithSeconds, 600, 1);
    r9 = [(id)r5 setRequestedTimeToleranceBefore:&local_0xa0];
    r10 = DY_SDK_CALL(CMTimeMakeWithSeconds, 600, &local_0xa0);
    r11 = [(id)r5 setRequestedTimeToleranceAfter:&local_0xa0];
    r12 = [NSMutableArray arrayWithCapacity:((((v8 > 2) ? v8 : 2) < 0x4b) ? ((v8 > 2) ? v8 : 2) : 75)];

label_0x4a491c: ;
    if (((((v8 > 2) ? v8 : 2) < 0x4b) ? ((v8 > 2) ? v8 : 2) : 75) == 0) goto label_0x4a4964;
    r13 = DY_SDK_CALL(CMTimeMakeWithSeconds, 600);
    r14 = [(id)r5 copyCGImageAtTime:&local_0x50 actualTime:0 error:0];
    if (!r14) goto label_0x4a495c;
    r15 = [(id)r12 addObject:r14];

label_0x4a495c: ;
    goto label_0x4a491c;
    r16 = [(id)r12 count];
    if (!r16) goto label_0x4a4b2c;
    r17 = [NSMutableData data];
    r18 = [(id)r12 count];
    r19 = DY_SDK_CALL(CGImageDestinationCreateWithData, r17, @"com.compuserve.gif", r18, 0);
    if (!r19) goto label_0x4a4b4c;
    r20 = [NSDictionary dictionaryWithObjects:(v29 - 0x98) forKeys:(v29 - 0xa0) count:1];
    r21 = [NSDictionary dictionaryWithObjects:(v29 - 0x88) forKeys:(v29 - 0x90) count:1];
    r22 = DY_SDK_CALL(CGImageDestinationSetProperties, r19, r21, (v29 - 0x88), (v29 - 0x90));
    r23 = [NSNumber numberWithDouble:d0];
    r24 = [NSNumber numberWithDouble:d0];
    r25 = [NSDictionary dictionaryWithObjects:(v29 - 0xc0) forKeys:(v29 - 0xd0) count:2];
    r26 = [NSDictionary dictionaryWithObjects:(v29 - 0xa8) forKeys:(v29 - 0xb0) count:1];
    r27 = [(id)r12 countByEnumeratingWithState:&local_0x10 objects:&local_0xc0 count:16];
    if (!r27) goto label_0x4a4b00;

label_0x4a4ac8: ;
    if ((*v8) == (*(*kCGImagePropertyGIFUnclampedDelayTime))) goto label_0x4a4ad8;
    r28 = DY_SDK_CALL(objc_enumerationMutation, r12);

label_0x4a4ad8: ;
    r29 = DY_SDK_CALL(CGImageDestinationAddImage, r19, v8[0], r26);
    if ((0 + 1) < r27) goto label_0x4a4acc;
    r30 = [(id)r12 countByEnumeratingWithState:&local_0x10 objects:&local_0xc0 count:16];
    if (r30) goto label_0x4a4ac8;
    r31 = DY_SDK_CALL(CGImageDestinationFinalize, r19, v8[0], &local_0x10, &local_0xc0);
    r32 = DY_SDK_CALL(CFRelease, r19, v8[0], &local_0x10, &local_0xc0);
    if (!r31) goto label_0x4a4b34;
    r33 = [(id)r17 length];
    goto label_0x4a4b3c;

label_0x4a4b2c: ;
    goto label_0x4a4b50;

label_0x4a4b34: ;

label_0x4a4b3c: ;
    if ((*stack_chk_guard) != v8) goto label_0x4a4b74;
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
    r1 = [super initWithFrame:CGRectMake(frame, d1, d2, d3)];
    if (!r1) goto label_0x4a3f60;
    r2 = [UIColor clearColor];
    r3 = [(id)r1 setBackgroundColor:r2];
    r4 = [(id)r1 setClipsToBounds:0];
    r5 = [[UIVisualEffectView alloc] initWithEffect:0];
    r1->_glassBg = r5;
    r6 = [r1->_glassBg setUserInteractionEnabled:0];
    r7 = [r1->_glassBg setHidden:1];
    r8 = [(id)r1 addSubview:r1->_glassBg];
    r9 = [[UIImageView alloc] initWithFrame:CGRectMake(0.0, 0.0, 20, 20)];
    r1->_iconIV = r9;
    r10 = [r1->_iconIV setContentMode:1];
    r11 = [r1->_iconIV setUserInteractionEnabled:0];
    r12 = [UIColor blackColor];
    r13 = [(id)r12 CGColor];
    r14 = [r1->_iconIV layer];
    r15 = [(id)r14 setShadowColor:r13];
    r16 = [r1->_iconIV layer];
    r17 = [(id)r16 setShadowOpacity:r13];
    r18 = [r1->_iconIV layer];
    r19 = [(id)r18 setShadowRadius:r13];
    r20 = [r1->_iconIV layer];
    r21 = [(id)r20 setShadowOffset:r13];
    r22 = [(id)r1 addSubview:r1->_iconIV];
    r23 = [[UILabel alloc] init];
    r1->_countLabel = r23;
    r24 = [UIFont monospacedDigitSystemFontOfSize:r1->_iconIV weight:v3];
    r25 = [r1->_countLabel setFont:r24];
    r26 = [UIColor colorWithWhite:r24 alpha:v3];
    r27 = [r1->_countLabel setTextColor:r26];
    r28 = [r1->_countLabel setLineBreakMode:2];
    r29 = [r1->_countLabel setUserInteractionEnabled:0];
    r30 = [UIColor blackColor];
    r31 = [(id)r30 CGColor];
    r32 = [r1->_countLabel layer];
    r33 = [(id)r32 setShadowColor:r31];
    r34 = [r1->_countLabel layer];
    r35 = [(id)r34 setShadowOpacity:r31];
    r36 = [r1->_countLabel layer];
    r37 = [(id)r36 setShadowRadius:r31];
    r38 = [r1->_countLabel layer];
    r39 = [(id)r38 setShadowOffset:r31];
    r40 = [(id)r1 addSubview:r1->_countLabel];
    r41 = [(id)r1 addTarget:r1 action:@selector(handlePressDown) forControlEvents:1];
    r42 = [(id)r1 addTarget:r1 action:@selector(handlePressUp) forControlEvents:448];
    r43 = [(id)r1 addTarget:r1 action:@selector(handleTap) forControlEvents:64];

label_0x4a3f60: ;
    return r1;
}

// [0x4a3f6c..0x4a3fb0]
- (void)handlePressDown {
    DYVal r1;
    DYVal local_0x8;
    DYVal v3;
    r1 = [UIView animateWithDuration:&local_0x8 animations:v3];
    return;
}

// [0x4a3fb0..0x4a4004]
- (void)handlePressUp {
    DYVal r1;
    DYVal local_0x8;
    DYVal v5, v6, v7;
    r1 = [UIView animateWithDuration:0 delay:&local_0x8 usingSpringWithDamping:0 initialSpringVelocity:v5 options:v6 animations:v7 completion:UIView];
    return;
}

// [0x4a4004..0x4a4050]
- (void)handleTap {
    DYVal r1, r2;
    r1 = [self onTap];
    if (!r1) goto label_0x4a4048;
    r2 = [self onTap];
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
    r1 = [self setIconOnlyMode:iconOnly];
    r2 = [self glassStyleMode];
    if (r2 == glassMode) goto label_0x4a40a8;
    r3 = [self setGlassStyleMode:glassMode];
    r4 = [self setGlassInitialized:0];

label_0x4a40a8: ;
    r5 = [self glassBg];
    r6 = [(id)r5 setHidden:(glassMode < 1)];
    if (glassMode > 0) goto label_0x4a40e0;
    r7 = [self setGlassInitialized:0];
    r8 = [self setLastAppliedGlassMode:0];

label_0x4a40e0: ;
    if (!configureIcon) goto label_0x4a4100;
    r9 = [self iconIV];
    r10 = [(id)r9 setImage:configureIcon];

label_0x4a4100: ;
    if (!tint) goto label_0x4a4120;
    r11 = [self iconIV];
    r12 = [(id)r11 setTintColor:tint];

label_0x4a4120: ;
    r13 = [self countLabel];
    r14 = [(id)r13 setText:((((countText != 0) ? iconOnly : (0 + 1)) != 0) ? @"" : countText)];
    r15 = [((((countText != 0) ? iconOnly : (0 + 1)) != 0) ? @"" : countText) length];
    r16 = [self countLabel];
    r17 = [(id)r16 setHidden:(r15 == 0)];
    r18 = [self setNeedsLayout];
    return;
}

// [0x4a4194..0x4a4248]
- (void)didMoveToWindow {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8;
    r1 = [super didMoveToWindow];
    r2 = [self window];
    if (!r2) goto label_0x4a4224;
    r3 = [self glassStyleMode];
    if (r3 < 1) goto label_0x4a4224;
    r4 = [self glassBg];
    r5 = [(id)r4 effect];
    if (!r5) goto label_0x4a422c;
    r6 = [self glassInitialized];
    if (!(r6 & 1)) goto label_0x4a4234;
    goto label_0x4a4240;
    goto label_0x4a4240;
    r7 = [self setGlassInitialized:0];
    r8 = [self setNeedsLayout];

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
    r1 = [super layoutSubviews];
    r2 = [self bounds];
    r3 = DY_SDK_CALL(CGRectGetWidth, r2, @selector(layoutSubviews));
    r4 = [self bounds];
    r5 = DY_SDK_CALL(CGRectGetHeight, r4, @selector(layoutSubviews));
    r6 = [self glassStyleMode];
    if (r6 <= 1) goto label_0x4a43b4;
    r7 = [self glassBg];
    r8 = [(id)r7 frame];
    r9 = [self bounds];
    r10 = DY_SDK_CALL(CGRectEqualToRect, r9, @selector(layoutSubviews));
    if ((r10 & 1)) goto label_0x4a42f4;
    r11 = [self bounds];
    r12 = [self glassBg];
    r13 = [(id)r12 setFrame:CGRectMake(10, d1, d2, d3)];

label_0x4a42f4: ;
    r14 = [self window];
    if (!r14) goto label_0x4a43b4;
    r15 = [self glassInitialized];
    if (w8 != 1) goto label_0x4a4368;
    r16 = [self lastAppliedGlassMode];
    r17 = [self glassStyleMode];
    if (r16 != r17) goto label_0x4a4368;
    r18 = [self glassBg];
    r19 = [(id)r18 effect];
    if (!r19) goto label_0x4a436c;
    goto label_0x4a43b4;

label_0x4a436c: ;
    r20 = [self glassBg];
    r21 = [self glassStyleMode];
    r22 = hook_or_fn_0x492394(r20, (r21 == 1), 1);
    r23 = [self setGlassInitialized:1];
    r24 = [self glassStyleMode];
    r25 = [self setLastAppliedGlassMode:r24];

label_0x4a43b4: ;
    r26 = hook_or_fn_0x4a46e0();
    r27 = hook_or_fn_0x4a1940(@"iconAdjust");
    r28 = hook_or_fn_0x4a19e0(@"iconAdjust");
    r29 = hook_or_fn_0x4a1cdc(@"iconAdjust");
    r30 = [self iconIV];
    r31 = [(id)r30 setAlpha:d0];
    r32 = [self countLabel];
    r33 = [(id)r32 isHidden];
    if (!(r33 & 1)) goto label_0x4a4428;
    goto label_0x4a4458;

label_0x4a4428: ;
    r34 = [self countLabel];
    r35 = [(id)r34 text];
    r36 = [(id)r35 length];
    if (r6 < 1) goto label_0x4a44cc;
    if ((r36 != 0)) goto label_0x4a44cc;
    r37 = [self iconIV];
    r38 = [(id)r37 setBounds:v2];
    r39 = [self iconIV];
    r40 = [(id)r39 setCenter:v2];
    goto label_0x4a4584;

label_0x4a44cc: ;
    r41 = [(id)r39 iconIV];
    r42 = [(id)r41 setBounds:v2];
    r43 = [(id)r39 iconIV];
    r44 = [(id)r43 setCenter:v2];
    if (!(r36 != 0)) goto label_0x4a4588;
    r45 = [(id)r39 countLabel];
    r46 = [(id)r45 setFrame:CGRectMake(((d9 + -18) * 0.5), 0.5, 6, 18)];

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

// [0x4a46b0..0x4a46e0]
- (void).cxx_destruct {
    // Compiler-synthesized ARC ivar destructor (.cxx_destruct)
    return;
}

@end
