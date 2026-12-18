// ============================================================================
//  TKKSUserDetailHook.mm
//  Subsystem : TKKS / Profile
//  Hierarchy : TKKSUserDetailHook : NSObject
//  Layout    : Binary Class @ 0x8813a8 | Instance Size: 8 bytes
//  Members   : 0 ivars, 0 properties, 23 methods, 36 helper/hook funcs
//  Class Refs: AWEProfileAvatarCollectionViewCellV2, AWEProfileAvatarSectionControllerV2, AWEProfileBannerBGCoverView, AWEProfileHeaderAgeAndLocationCollectionViewCell, AWEProfileHeaderFollowAreaSectionControllerV2, AWEProfileHeaderFollowAreaViewV2, AWEProfileMixCollectionViewCell, AWEProfileNavBackItemController (+19 more)
// ============================================================================

#import "DYinsHeaders.h"
#import "HostAppHeaders.h"

#pragma mark - Associated Static Helpers, Block Callbacks & Hook Replacements

// [0x0ede20..0x0edf34] // Refs: UIButton, UILabel
DYVal hook_or_fn_0x0ede20(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12, r13, r14;
    DYVal local_0x0, local_0x48;
    DYVal stack_chk_guard, v30, v8;
    if (!arg0) goto label_0x0edf00;
    r1 = DYMsg(objc_getClass("UIButton"), @selector(class));
    r2 = DYCallSDK(objc_opt_isKindOfClass, arg0, r1, v30, arg3);
    if (!(r2 & 1)) goto label_0x0ede64;
    r3 = DYMsg(arg0, @selector(currentTitle));
    r4 = DYMsg(r3, @selector(length));
    if (r4) goto label_0x0edf18;
    r5 = DYMsg(objc_getClass("UILabel"), @selector(class));
    r6 = DYCallSDK(objc_opt_isKindOfClass, arg0, r5, v30, arg3);
    if (!(r6 & 1)) goto label_0x0ede8c;
    r7 = DYMsg(arg0, @selector(text));
    r8 = DYMsg(r7, @selector(length));
    if (r8) goto label_0x0edf18;

label_0x0ede8c: ;
    if (!arg1) goto label_0x0edf00;
    r9 = DYMsg(arg0, @selector(subviews));
    r10 = DYMsg(r9, @selector(countByEnumeratingWithState:objects:count:), &local_0x0, &local_0x48, 16);
    if (!r10) goto label_0x0edf0c;

label_0x0edeb8: ;
    if ((*DYVal(v8)) == (*DYVal(v8))) goto label_0x0edec8;
    r11 = DYCallSDK(objc_enumerationMutation, r9);
    r12 = hook_or_fn_0x0ede20((*DYVal(v8))[0], (arg1 - 1));
    r13 = DYMsg(r12, @selector(length));
    if (r13) goto label_0x0edf14;
    if ((0 + 1) < r10) goto label_0x0edebc;
    r14 = DYMsg(r9, @selector(countByEnumeratingWithState:objects:count:), &local_0x0, &local_0x48, 16);
    if (r14) goto label_0x0edeb8;
    goto label_0x0edf14;

label_0x0edf00: ;
    goto label_0x0edf18;

label_0x0edf0c: ;
    if (stack_chk_guard != v8) goto label_0x0edf30;
    return @"";

label_0x0edf30: ;

label_0x0ede64: ;
label_0x0edebc: ;
label_0x0edec8: ;
label_0x0edf14: ;
label_0x0edf18: ;
    return (DYVal)DYVal();
}

// [0x0edf34..0x0edf88]
DYVal hook_or_fn_0x0edf34(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2;
    if (!*(arg0 + 0x20)) goto label_0x0edf7c;
    r1 = DYMsg(*(arg0 + 0x20), @selector(extensionPopover));
    if (r1 != *(arg0 + 0x28)) goto label_0x0edf7c;
    r2 = DYMsg(*(arg0 + 0x20), @selector(setExtensionPopover:), 0);

label_0x0edf7c: ;
    return *(arg0 + 0x20);
}

// [0x0edf88..0x0edfb0]
DYVal hook_or_fn_0x0edf88(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1;
    r1 = DYMsg(*(arg0 + 0x20), @selector(openExtensionCardAtIndex:), arg1);
    return *(arg0 + 0x20);
}

// [0x0edfb0..0x0edfd0]
DYVal hook_or_fn_0x0edfb0(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1;
    r1 = DYMsg(*(arg0 + 0x20), @selector(refreshAllDetailUI));
    return *(arg0 + 0x20);
}

// [0x0edfd0..0x0edff0]
DYVal hook_or_fn_0x0edfd0(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1;
    r1 = DYMsg(*(arg0 + 0x20), @selector(refreshAllDetailUI));
    return *(arg0 + 0x20);
}

// [0x0edff0..0x0ee014]
DYVal hook_or_fn_0x0edff0(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1;
    r1 = DYMsg(*(arg0 + 0x20), @selector(dismissViewControllerAnimated:completion:), 1, 0);
    return *(arg0 + 0x20);
}

// [0x0ee014..0x0ee068] // Refs: TKKSUserDetailHook
DYVal hook_or_fn_0x0ee014(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3;
    if (!arg0[0x20][0x8][0x18]) goto label_0x0ee030;
    return (arg0[0x20][0x8][0x18])(arg1, @selector(layoutSubviews), arg2, arg3);
    r1 = DYMsg(objc_getClass("TKKSUserDetailHook"), @selector(coordinatorForView:), arg1);
    if (!r1) goto label_0x0ee058;
    r2 = DYMsg(r1, @selector(isEnabled));
    if (!r2) goto label_0x0ee058;
    r3 = DYMsg(r1, @selector(polishIndividualMixChipCell:), arg1);
    return arg1;

label_0x0ee030: ;
label_0x0ee058: ;
    return (DYVal)DYVal();
}

// [0x0efa34..0x0efab4] // Refs: TKKSUserDetailHook, UIView
DYVal hook_or_fn_0x0efa34(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5;
    if (!arg0[0x20][0x8][0x18]) goto label_0x0efa68;
    r1 = (arg0[0x20][0x8][0x18])(arg1, arg0[0x28], arg2, arg3);
    goto label_0x0efa6c;

label_0x0efa68: ;
    r2 = DYMsg(objc_getClass("UIView"), @selector(class));
    r3 = DYCallSDK(objc_opt_isKindOfClass, 0, r2);
    if (!(r3 & 1)) goto label_0x0efaa4;
    r4 = DYMsg(objc_getClass("TKKSUserDetailHook"), @selector(coordinatorForView:), 0);
    if (!r4) goto label_0x0efaa0;
    r5 = DYMsg(r4, @selector(setBackItemController:), arg1);
    return 0;

label_0x0efa6c: ;
label_0x0efaa0: ;
label_0x0efaa4: ;
    return (DYVal)DYVal();
}

// [0x0efab4..0x0efb04] // Refs: TKKSUserDetailHook
DYVal hook_or_fn_0x0efab4(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3;
    if (!arg0[0x20][0x8][0x18]) goto label_0x0efad0;
    return (arg0[0x20][0x8][0x18])(arg1, @selector(layoutSubviews), arg2, arg3);
    r1 = DYMsg(objc_getClass("TKKSUserDetailHook"), @selector(coordinatorForView:), arg1);
    if (!r1) goto label_0x0efaf4;
    r2 = DYMsg(r1, @selector(isEnabled));
    if (!r2) goto label_0x0efaf4;
    r3 = hook_or_fn_0x0efe10(arg1, 1, arg1, arg3);
    return arg1;

label_0x0efad0: ;
label_0x0efaf4: ;
    return (DYVal)DYVal();
}

// [0x0efb04..0x0efbf8] // Refs: TKKSUserDetailHook
DYVal hook_or_fn_0x0efb04(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11;
    if (!arg0[0x20][0x8][0x18]) goto label_0x0efb40;
    return (arg0[0x20][0x8][0x18])(arg1, arg0[0x28], arg2, arg3);
    r1 = DYMsg(objc_getClass("TKKSUserDetailHook"), @selector(coordinatorForView:), arg1);
    if (!r1) goto label_0x0efbdc;
    r2 = DYMsg(r1, @selector(isEnabled));
    if (!r2) goto label_0x0efbdc;
    r3 = hook_or_fn_0x0eff90(arg2, arg0[0x28], arg1, arg3);
    r4 = DYMsg(r3, @selector(length));
    if (!r4) goto label_0x0efbcc;
    r5 = DYMsg(r1, @selector(setHarvestedCoverURL:), r3);
    r6 = DYMsg(r1, @selector(backdropView));
    r7 = DYMsg(r1, @selector(lastSnapshot));
    r8 = DYMsg(r7, @selector(avatarURL));
    r9 = DYMsg(r6, @selector(applyCoverURL:fallbackAvatarURL:), r3, r8);
    r10 = DYMsg(r1, @selector(harvestCoverFromBannerView:), arg1);
    r11 = hook_or_fn_0x0efe10(arg1, 1, arg1, r8);
    return arg1;

label_0x0efb40: ;
label_0x0efbcc: ;
label_0x0efbdc: ;
    return (DYVal)DYVal();
}

// [0x0efbf8..0x0efcd0] // Refs: TKKSUserDetailHook
DYVal hook_or_fn_0x0efbf8(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11;
    DYVal v30;
    if (!arg0[0x20][0x8][0x18]) goto label_0x0efc20;
    return (arg0[0x20][0x8][0x18])(arg1, arg0[0x28], arg2, v30);
    r1 = DYMsg(objc_getClass("TKKSUserDetailHook"), @selector(coordinatorForView:), arg1);
    if (!r1) goto label_0x0efcbc;
    r2 = DYMsg(r1, @selector(isEnabled));
    if (!r2) goto label_0x0efcbc;
    r3 = hook_or_fn_0x0eff90(arg2, arg0[0x28], arg1, v30);
    r4 = DYMsg(r3, @selector(length));
    if (!r4) goto label_0x0efcac;
    r5 = DYMsg(r1, @selector(setHarvestedCoverURL:), r3);
    r6 = DYMsg(r1, @selector(backdropView));
    r7 = DYMsg(r1, @selector(lastSnapshot));
    r8 = DYMsg(r7, @selector(avatarURL));
    r9 = DYMsg(r6, @selector(applyCoverURL:fallbackAvatarURL:), r3, r8);
    r10 = DYMsg(r1, @selector(harvestCoverFromBannerView:), arg1);
    r11 = hook_or_fn_0x0efe10(arg1, 1, arg1, r8);
    return arg1;

label_0x0efc20: ;
label_0x0efcac: ;
label_0x0efcbc: ;
    return (DYVal)DYVal();
}

// [0x0efcd0..0x0efd64] // Refs: TKKSUserDetailHook, UIImage
DYVal hook_or_fn_0x0efcd0(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8;
    if (!arg0[0x20][0x8][0x18]) goto label_0x0efcf4;
    return (arg0[0x20][0x8][0x18])(arg1, arg0[0x28], arg2, arg3);
    r1 = DYMsg(objc_getClass("TKKSUserDetailHook"), @selector(coordinatorForView:), arg1);
    if (!r1) goto label_0x0efd50;
    r2 = DYMsg(r1, @selector(isEnabled));
    if (!r2) goto label_0x0efd50;
    r3 = DYMsg(objc_getClass("UIImage"), @selector(class));
    r4 = DYCallSDK(objc_opt_isKindOfClass, arg2, r3, arg1, arg3);
    if (!(r4 & 1)) goto label_0x0efd4c;
    r5 = DYMsg(r1, @selector(setHarvestedCoverImage:), arg2);
    r6 = DYMsg(r1, @selector(backdropView));
    r7 = DYMsg(r6, @selector(applyDirectCoverImage:), arg2);
    r8 = hook_or_fn_0x0efe10(arg1, 1, arg2, arg3);
    return arg1;

label_0x0efcf4: ;
label_0x0efd4c: ;
label_0x0efd50: ;
    return (DYVal)DYVal();
}

// [0x0efd64..0x0efdbc] // Refs: TKKSUserDetailHook
DYVal hook_or_fn_0x0efd64(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4;
    if (!arg0[0x20][0x8][0x18]) goto label_0x0efd80;
    return (arg0[0x20][0x8][0x18])(arg1, @selector(layoutSubviews), arg2, arg3);
    r1 = DYMsg(objc_getClass("TKKSUserDetailHook"), @selector(coordinatorForView:), arg1);
    if (!r1) goto label_0x0efdac;
    r2 = DYMsg(r1, @selector(isEnabled));
    if (!r2) goto label_0x0efdac;
    r3 = DYMsg(r1, @selector(harvestCoverFromBannerView:), arg1);
    r4 = hook_or_fn_0x0efe10(arg1, 1, arg1, arg3);
    return arg1;

label_0x0efd80: ;
label_0x0efdac: ;
    return (DYVal)DYVal();
}

// [0x0efdbc..0x0efe10] // Refs: TKKSUserDetailHook
DYVal hook_or_fn_0x0efdbc(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3;
    if (!arg0[0x20][0x8][0x18]) goto label_0x0efdd8;
    return (arg0[0x20][0x8][0x18])(arg1, @selector(layoutSubviews), arg2, arg3);
    r1 = DYMsg(objc_getClass("TKKSUserDetailHook"), @selector(coordinatorForView:), arg1);
    if (!r1) goto label_0x0efe00;
    r2 = DYMsg(r1, @selector(isEnabled));
    if (!r2) goto label_0x0efe00;
    r3 = DYMsg(r1, @selector(polishIndividualMixChipCell:), arg1);
    return arg1;

label_0x0efdd8: ;
label_0x0efe00: ;
    return (DYVal)DYVal();
}

// [0x0efe10..0x0eff90] // Refs: CALayer
DYVal hook_or_fn_0x0efe10(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12, r13, r14, r15, r16;
    DYVal r17, r18, r19, r20, r21, r22, r23, r24;
    DYVal v0, v2;
    double d0 = 0.0, d1 = 0.0, d2 = 0.0, d3 = 0.0;
    if (!arg0) goto label_0x0eff84;
    if (!arg1) goto label_0x0eff0c;
    r1 = DYMsg(arg0, @selector(tag));
    if ((r1 - 0xf1000) == 0x206) goto label_0x0eff84;
    r2 = DYMsg(arg0, @selector(layer));
    r3 = DYMsg(r2, @selector(mask));
    if (!r3) goto label_0x0efe90;
    r4 = DYCallSDK(objc_getAssociatedObject, r3, g_data_0x88a5a0, arg2, arg3);
    r5 = DYMsg(r4, @selector(boolValue));
    if ((r5 & 1)) goto label_0x0efedc;

label_0x0efe90: ;
    r6 = DYMsg(objc_getClass("CALayer"), @selector(layer));
    r7 = DYMsg(r6, @selector(setFrame:), CGRectMake(d0, d1, d2, d3));
    r8 = DYCallSDK(objc_setAssociatedObject, r6, g_data_0x88a5a0, kCFBooleanTrue, 1);
    r9 = DYMsg(arg0, @selector(layer));
    r10 = DYMsg(r9, @selector(setMask:), r6);
    r11 = DYMsg(arg0, @selector(isHidden));
    if ((r11 & 1)) goto label_0x0efee8;
    r12 = DYMsg(arg0, @selector(setHidden:), 1);
    r13 = DYMsg(arg0, @selector(alpha));
    if (d0 <= 0.001) goto label_0x0eff00;
    r14 = DYMsg(arg0, @selector(setAlpha:), 0.0);
    r15 = DYMsg(arg0, @selector(isUserInteractionEnabled));
    if ((r15 & 1)) goto label_0x0eff78;
    goto label_0x0eff80;

label_0x0eff0c: ;
    r16 = DYMsg(v0, @selector(layer));
    r17 = DYMsg(r16, @selector(mask));
    if (!r17) goto label_0x0eff70;
    r18 = DYCallSDK(objc_getAssociatedObject, r17, g_data_0x88a5a0);
    r19 = DYMsg(r18, @selector(boolValue));
    if (!r19) goto label_0x0eff70;
    r20 = DYMsg(arg0, @selector(layer));
    r21 = DYMsg(r20, @selector(setMask:), 0);
    r22 = DYMsg(arg0, @selector(setHidden:), 0);
    r23 = DYMsg(arg0, @selector(setAlpha:), 1);

label_0x0eff78: ;
    r24 = DYMsg(arg0, @selector(setUserInteractionEnabled:), v2);

label_0x0eff84: ;
    return arg0;

label_0x0efedc: ;
label_0x0efee8: ;
label_0x0eff00: ;
label_0x0eff70: ;
label_0x0eff80: ;
    return (DYVal)DYVal();
}

// [0x0eff90..0x0f0110] // Refs: NSArray, NSString, NSURL, TKKSRuntime
DYVal hook_or_fn_0x0eff90(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12, r13, r14, r15, r16;
    DYVal r17, r18;
    DYVal local_0x0, local_0x48;
    DYVal stack_chk_guard, v8;
    if (!arg0) goto label_0x0f0098;
    r1 = DYMsg(objc_getClass("NSString"), @selector(class));
    r2 = DYCallSDK(objc_opt_isKindOfClass, arg0, r1, arg2, arg3);
    if (!(r2 & 1)) goto label_0x0effe4;
    r3 = DYMsg(arg0, @selector(hasPrefix:), @"http://");
    if ((r3 & 1)) goto label_0x0effdc;
    r4 = DYMsg(arg0, @selector(hasPrefix:), @"https://");
    if (!r4) goto label_0x0f00a0;

label_0x0effdc: ;
    goto label_0x0f00a4;

label_0x0effe4: ;
    r5 = DYMsg(objc_getClass("NSURL"), @selector(class));
    r6 = DYCallSDK(objc_opt_isKindOfClass, arg0, r5);
    if (!(r6 & 1)) goto label_0x0f0034;
    r7 = DYMsg(arg0, @selector(absoluteString));
    r8 = DYMsg(r7, @selector(hasPrefix:), @"http://");
    if ((r8 & 1)) goto label_0x0f002c;
    r9 = DYMsg(r7, @selector(hasPrefix:), @"https://");
    if (!r9) goto label_0x0f00e4;

label_0x0f002c: ;
    goto label_0x0f00e8;
    r10 = DYMsg(objc_getClass("NSArray"), @selector(class));
    r11 = DYCallSDK(objc_opt_isKindOfClass, arg0, r10);
    if (!(r11 & 1)) goto label_0x0f00b0;
    r12 = DYMsg(arg0, @selector(countByEnumeratingWithState:objects:count:), &local_0x0, &local_0x48, 16);
    if (!r12) goto label_0x0f0094;

label_0x0f0054: ;
    if ((*DYVal(v8)) == @selector(iconOnlyMode)) goto label_0x0f0064;
    r13 = DYCallSDK(objc_enumerationMutation, arg0);
    r14 = hook_or_fn_0x0eff90((*DYVal(v8))[0]);
    r15 = DYMsg(r14, @selector(length));
    if (r15) goto label_0x0f00a8;
    if ((0 + 1) < r12) goto label_0x0f0058;
    r16 = DYMsg(arg0, @selector(countByEnumeratingWithState:objects:count:), &local_0x0, &local_0x48, 16);
    if (r16) goto label_0x0f0054;

label_0x0f0098: ;
    goto label_0x0f00f4;

label_0x0f00a0: ;

label_0x0f00a8: ;
    goto label_0x0f00f0;
    r17 = DYMsg(objc_getClass("TKKSRuntime"), @selector(safeObjectFrom:selectors:), arg0, @[@"originURLList", @"URLList", @"urlList", @"coverURL", @"coverUrl"]);
    r18 = hook_or_fn_0x0eff90(r17, arg0, @[@"originURLList", @"URLList", @"urlList", @"coverURL", @"coverUrl"]);
    goto label_0x0f00ec;

label_0x0f00e4: ;

label_0x0f00ec: ;

label_0x0f00f0: ;
    if (stack_chk_guard != v8) goto label_0x0f010c;
    return 0;

label_0x0f010c: ;

label_0x0f0034: ;
label_0x0f0058: ;
label_0x0f0064: ;
label_0x0f0094: ;
label_0x0f00a4: ;
label_0x0f00b0: ;
label_0x0f00e8: ;
label_0x0f00f4: ;
    return (DYVal)DYVal();
}

// [0x0f0110..0x0f0210] // Refs: TKKSRuntime, TKKSUserDetailHook, UIView
DYVal hook_or_fn_0x0f0110(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10;
    DYVal cond;
    if (!arg0[0x20][0x8][0x18]) goto label_0x0f0140;
    return (arg0[0x20][0x8][0x18])(arg1, arg0[0x28], arg2, arg3);

label_0x0f0140: ;
    r1 = DYMsg(objc_getClass("TKKSRuntime"), @selector(safeObjectFrom:selectors:), arg1, @[@"viewController"]);
    r2 = DYMsg(objc_getClass("TKKSUserDetailHook"), @selector(coordinatorForVC:), r1);
    if (r2) goto label_0x0f01b0;
    r3 = DYMsg(objc_getClass("UIView"), @selector(class));
    r4 = DYCallSDK(objc_opt_isKindOfClass, arg2, r3, r1, @[@"viewController"]);
    r5 = DYMsg(objc_getClass("TKKSUserDetailHook"), @selector(coordinatorForView:), ((cond != 0) ? DYVal(arg2 ) : DYVal(0)));
    if (!r5) goto label_0x0f01f8;
    r6 = DYMsg(r5, @selector(setFollowSectionController:), arg1);
    r7 = DYMsg(objc_getClass("TKKSRuntime"), @selector(safeObjectFrom:selectors:), arg2, @[@"followAreaView"]);
    r8 = DYMsg(objc_getClass("UIView"), @selector(class));
    r9 = DYCallSDK(objc_opt_isKindOfClass, r7, r8, arg2, @[@"followAreaView"]);
    if (!(r9 & 1)) goto label_0x0f01f0;
    r10 = DYMsg(r5, @selector(captureFollowAreaView:), r7);
    return arg1;

label_0x0f01b0: ;
label_0x0f01f0: ;
label_0x0f01f8: ;
    return (DYVal)DYVal();
}

// [0x0f0210..0x0f0310] // Refs: TKKSRuntime, TKKSUserDetailHook, UIView
DYVal hook_or_fn_0x0f0210(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8;
    if (!arg0[0x20][0x8][0x18]) goto label_0x0f024c;
    return (arg0[0x20][0x8][0x18])(arg1, arg0[0x28], arg2, arg3);
    r1 = DYMsg(objc_getClass("TKKSRuntime"), @selector(safeObjectFrom:selectors:), arg1, @[@"viewController"]);
    r2 = DYMsg(objc_getClass("TKKSUserDetailHook"), @selector(coordinatorForVC:), r1);
    if (!r2) goto label_0x0f02f0;
    r3 = DYMsg(r2, @selector(setFollowSectionController:), arg1);
    r4 = DYMsg(objc_getClass("TKKSRuntime"), @selector(safeObjectFrom:selectors:), arg1, @[@"currentCell"]);
    r5 = DYMsg(objc_getClass("TKKSRuntime"), @selector(safeObjectFrom:selectors:), r4, @[@"followAreaView"]);
    r6 = DYMsg(objc_getClass("UIView"), @selector(class));
    r7 = DYCallSDK(objc_opt_isKindOfClass, r5, r6, r4, @[@"followAreaView"]);
    if (!(r7 & 1)) goto label_0x0f02e8;
    r8 = DYMsg(r2, @selector(captureFollowAreaView:), r5);
    return arg1;

label_0x0f024c: ;
label_0x0f02e8: ;
label_0x0f02f0: ;
    return (DYVal)DYVal();
}

// [0x0f0310..0x0f036c] // Refs: TKKSUserDetailHook
DYVal hook_or_fn_0x0f0310(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2;
    if (!arg0[0x20][0x8][0x18]) goto label_0x0f0338;
    return (arg0[0x20][0x8][0x18])(arg1, arg0[0x28], arg2, arg3);
    r1 = DYMsg(objc_getClass("TKKSUserDetailHook"), @selector(coordinatorForView:), arg1);
    if (!r1) goto label_0x0f0358;
    r2 = DYMsg(r1, @selector(captureFollowAreaView:), arg1);
    return arg1;

label_0x0f0338: ;
label_0x0f0358: ;
    return (DYVal)DYVal();
}

// [0x0f036c..0x0f03c4] // Refs: TKKSUserDetailHook
DYVal hook_or_fn_0x0f036c(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2;
    if (!arg0[0x20][0x8][0x18]) goto label_0x0f0390;
    return (arg0[0x20][0x8][0x18])(arg1, arg0[0x28], arg2, arg3);
    r1 = DYMsg(objc_getClass("TKKSUserDetailHook"), @selector(coordinatorForView:), arg1);
    if (!r1) goto label_0x0f03b0;
    r2 = DYMsg(r1, @selector(harvestTagsFromAgeLocationCell:), arg1);
    return arg1;

label_0x0f0390: ;
label_0x0f03b0: ;
    return (DYVal)DYVal();
}

// [0x0f03c4..0x0f0410] // Refs: TKKSUserDetailHook
DYVal hook_or_fn_0x0f03c4(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2;
    if (!arg0[0x20][0x8][0x18]) goto label_0x0f03e0;
    return (arg0[0x20][0x8][0x18])(arg1, @selector(layoutSubviews), arg2, arg3);
    r1 = DYMsg(objc_getClass("TKKSUserDetailHook"), @selector(coordinatorForView:), arg1);
    if (!r1) goto label_0x0f0400;
    r2 = DYMsg(r1, @selector(harvestTagsFromAgeLocationCell:), arg1);
    return arg1;

label_0x0f03e0: ;
label_0x0f0400: ;
    return (DYVal)DYVal();
}

// [0x0f0410..0x0f049c] // Refs: TKKSUserDetailHook, UIView
DYVal hook_or_fn_0x0f0410(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6;
    if (!arg0[0x20][0x8][0x18]) goto label_0x0f0440;
    return (arg0[0x20][0x8][0x18])(arg1, arg0[0x28], arg2, arg3);
    r1 = DYMsg(objc_getClass("UIView"), @selector(class));
    r2 = DYCallSDK(objc_opt_isKindOfClass, arg2, r1, arg2, arg3);
    if (!(r2 & 1)) goto label_0x0f0488;
    r3 = DYMsg(objc_getClass("TKKSUserDetailHook"), @selector(coordinatorForView:), arg2);
    if (!r3) goto label_0x0f0484;
    r4 = DYMsg(r3, @selector(setNativeAvatarSectionController:), arg1);
    r5 = DYMsg(r3, @selector(setNativeAvatarCell:), arg2);
    r6 = DYMsg(r3, @selector(harvestAvatarFromNativeCell:), arg2);
    return arg1;

label_0x0f0440: ;
label_0x0f0484: ;
label_0x0f0488: ;
    return (DYVal)DYVal();
}

// [0x0f049c..0x0f055c] // Refs: TKKSRuntime, TKKSUserDetailHook
DYVal hook_or_fn_0x0f049c(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6, r7;
    if (!arg0[0x20][0x8][0x18]) goto label_0x0f04bc;
    return (arg0[0x20][0x8][0x18])(arg1, @selector(layoutSubviews), arg2, arg3);
    r1 = DYMsg(objc_getClass("TKKSUserDetailHook"), @selector(coordinatorForView:), arg1);
    if (!r1) goto label_0x0f054c;
    r2 = DYMsg(r1, @selector(nativeAvatarCell));
    if (r2 == arg1) goto label_0x0f04f8;
    r3 = DYMsg(r1, @selector(setNativeAvatarCell:), arg1);
    r4 = DYMsg(objc_getClass("TKKSRuntime"), @selector(safeObjectFrom:selectors:), arg1, @[@"delegate"]);
    if (!r4) goto label_0x0f0540;
    r5 = DYMsg(r1, @selector(nativeAvatarSectionController));
    if (r5 == r4) goto label_0x0f0540;
    r6 = DYMsg(r1, @selector(setNativeAvatarSectionController:), r4);
    r7 = DYMsg(r1, @selector(harvestAvatarFromNativeCell:), arg1);
    return arg1;

label_0x0f04bc: ;
label_0x0f04f8: ;
label_0x0f0540: ;
label_0x0f054c: ;
    return (DYVal)DYVal();
}

// [0x0f055c..0x0f05b4] // Refs: TKKSUserDetailHook
DYVal hook_or_fn_0x0f055c(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3;
    if (!arg0[0x20][0x8][0x18]) goto label_0x0f0580;
    return (arg0[0x20][0x8][0x18])(arg1, @selector(viewDidLoad), arg2, arg3);
    r1 = DYMsg(objc_getClass("TKKSUserDetailHook"), @selector(findOrCreateCoordinatorForDetailVC:), arg1);
    if (!r1) goto label_0x0f05a4;
    r2 = DYMsg(r1, @selector(isEnabled));
    if (!r2) goto label_0x0f05a4;
    r3 = DYMsg(r1, @selector(refreshAllDetailUI));
    return arg1;

label_0x0f0580: ;
label_0x0f05a4: ;
    return (DYVal)DYVal();
}

// [0x0f05b4..0x0f0610] // Refs: TKKSUserDetailHook
DYVal hook_or_fn_0x0f05b4(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3;
    if (!arg0[0x20][0x8][0x18]) goto label_0x0f05dc;
    return (arg0[0x20][0x8][0x18])(arg1, @selector(viewWillAppear:), arg2, arg3);
    r1 = DYMsg(objc_getClass("TKKSUserDetailHook"), @selector(findOrCreateCoordinatorForDetailVC:), arg1);
    if (!r1) goto label_0x0f0600;
    r2 = DYMsg(r1, @selector(isEnabled));
    if (!r2) goto label_0x0f0600;
    r3 = DYMsg(r1, @selector(refreshAllDetailUI));
    return arg1;

label_0x0f05dc: ;
label_0x0f0600: ;
    return (DYVal)DYVal();
}

// [0x0f0610..0x0f0978] // Refs: NSProcessInfo, NSURLComponents, TKKSRuntime, TKKSUserDetailHook
DYVal hook_or_fn_0x0f0610(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12, r13, r14, r15, r16;
    DYVal r17, r18, r19, r20, r21, r22, r23, r24, r25, r26, r27, r28, r29, r30, r31;
    DYVal local_0x40, local_0x70, local_0xb0;
    DYVal stack_chk_guard, v30, v8;
    double d0 = 0.0, d1 = 0.0;
    if (!arg0[0x20][0x8][0x18]) goto label_0x0f0644;
    return (arg0[0x20][0x8][0x18])(arg1, @selector(viewDidAppear:), arg2, v30);
    r1 = DYMsg(objc_getClass("TKKSUserDetailHook"), @selector(findOrCreateCoordinatorForDetailVC:), arg1);
    if (!r1) goto label_0x0f095c;
    r2 = DYMsg(r1, @selector(isEnabled));
    if (!r2) goto label_0x0f095c;
    r3 = DYMsg(r1, @selector(refreshAllDetailUI));
    r4 = DYMsg(r1, @selector(lastSnapshot));
    r5 = DYMsg(r4, @selector(userID));
    if (!g_data_0x88d178) goto label_0x0f08c8;
    r6 = DYMsg(objc_getClass("NSProcessInfo"), @selector(processInfo));
    r7 = DYMsg(r6, @selector(systemUptime));
    if ((d0 - d1) <= 30) goto label_0x0f06dc;
    g_data_0x88d178 = 0;
    goto label_0x0f08c4;

label_0x0f06dc: ;
    r8 = DYMsg(g_data_0x88d178, @selector(path));
    r9 = DYMsg(r8, @selector(hasPrefix:), @"/profile/");
    if (!r9) goto label_0x0f0718;
    r10 = DYMsg(g_data_0x88d178, @selector(lastPathComponent));
    goto label_0x0f071c;

label_0x0f0718: ;
    r11 = DYMsg(0, @selector(length));
    if (!r11) goto label_0x0f0738;
    r12 = DYMsg(0, @selector(isEqualToString:), r5);
    if ((r12 & 1)) goto label_0x0f0894;
    r13 = DYMsg(0, @selector(length));
    if (r13) goto label_0x0f08c0;
    r14 = DYMsg(objc_getClass("TKKSRuntime"), @selector(safeObjectFrom:selectors:), arg1, @[@"getUserModel", @"user"]);
    r15 = DYMsg(objc_getClass("TKKSRuntime"), @selector(safeStringFrom:selectors:), r14, @[@"secUserID", @"secUid"]);
    r16 = DYMsg(r15, @selector(length));
    if (!r16) goto label_0x0f086c;
    r17 = DYMsg(objc_getClass("NSURLComponents"), @selector(componentsWithURL:resolvingAgainstBaseURL:), g_data_0x88d178, 0);
    r18 = DYMsg(r17, @selector(queryItems));
    r19 = DYMsg(r18, @selector(countByEnumeratingWithState:objects:count:), &local_0x70, &local_0xb0, 16);
    if (!r19) goto label_0x0f0854;

label_0x0f07d0: ;

label_0x0f07d4: ;
    if ((*DYVal(v8)) == @selector(iconOnlyMode)) goto label_0x0f07e4;
    r20 = DYCallSDK(objc_enumerationMutation, r18);

label_0x0f07e4: ;
    r21 = DYMsg(v8[0], @selector(name));
    r22 = DYMsg(r21, @selector(isEqualToString:), @"sec_uid");
    if (!(r22 & 1)) goto label_0x0f0838;
    r23 = DYMsg(v8[0], @selector(value));
    r24 = DYMsg(r23, @selector(isEqualToString:), @"sec_uid");
    if ((r24 & 1)) goto label_0x0f0878;
    goto label_0x0f083c;
    if ((0 + 1) < r19) goto label_0x0f07d4;
    r25 = DYMsg(r18, @selector(countByEnumeratingWithState:objects:count:), &local_0x70, &local_0xb0, 16);
    if (r25) goto label_0x0f07d0;
    goto label_0x0f08c0;
    goto label_0x0f08c0;

label_0x0f0894: ;
    g_data_0x88d178 = 0;
    r26 = DYMsg(objc_getClass("TKKSRuntime"), @selector(log:), @"[ProfileBio] Target appeared in %.0fms");

label_0x0f08c0: ;

label_0x0f08c4: ;
    r27 = DYMsg(r1, @selector(fullUserLoaded));
    if ((r27 & 1)) goto label_0x0f095c;
    r28 = DYMsg(r1, @selector(lastLoadedUserID));
    r29 = DYMsg(r28, @selector(copy));
    *&local_0xb0 = /* weak */ r1;
    r30 = DYCallSDK(dispatch_time, 0, 0x26be3680);
    r31 = DYCallSDK(dispatch_after, r30, dispatch_main_q, &local_0x40);
    if (stack_chk_guard != &hook_or_fn_0x0f0c5c) goto label_0x0f0974;
    return arg1;

label_0x0f0974: ;

label_0x0f0644: ;
label_0x0f071c: ;
label_0x0f0738: ;
label_0x0f0838: ;
label_0x0f083c: ;
label_0x0f0854: ;
label_0x0f086c: ;
label_0x0f0878: ;
label_0x0f08c8: ;
label_0x0f095c: ;
    return (DYVal)DYVal();
}

// [0x0f0978..0x0f09d0] // Refs: TKKSUserDetailHook
DYVal hook_or_fn_0x0f0978(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2;
    if (!arg0[0x20][0x8][0x18]) goto label_0x0f09a0;
    return (arg0[0x20][0x8][0x18])(arg1, @selector(viewWillDisappear:), arg2, arg3);
    r1 = DYMsg(objc_getClass("TKKSUserDetailHook"), @selector(findOrCreateCoordinatorForDetailVC:), arg1);
    if (!r1) goto label_0x0f09c0;
    r2 = DYMsg(r1, @selector(dismissExtensionPopoverAnimated:), 0);
    return arg1;

label_0x0f09a0: ;
label_0x0f09c0: ;
    return (DYVal)DYVal();
}

// [0x0f09d0..0x0f0a38] // Refs: TKKSUserDetailHook
DYVal hook_or_fn_0x0f09d0(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4;
    if (!arg0[0x20][0x8][0x18]) goto label_0x0f09f4;
    return (arg0[0x20][0x8][0x18])(arg1, @selector(viewDidLayoutSubviews), arg2, arg3);
    r1 = DYMsg(objc_getClass("TKKSUserDetailHook"), @selector(findOrCreateCoordinatorForDetailVC:), arg1);
    if (!r1) goto label_0x0f0a28;
    r2 = DYMsg(r1, @selector(isEnabled));
    if (!r2) goto label_0x0f0a28;
    r3 = DYMsg(r1, @selector(enforceNativeSilence));
    r4 = DYMsg(r1, @selector(syncScrollWithTabListVC:scrollView:), 0, 0);
    return arg1;

label_0x0f09f4: ;
label_0x0f0a28: ;
    return (DYVal)DYVal();
}

// [0x0f0a38..0x0f0bb8] // Refs: TKKSRuntime, TKKSUserDetailHook
DYVal hook_or_fn_0x0f0a38(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12, r13, r14, r15, r16;
    DYVal r17, r18, r19, r20, r21, r22, r23;
    if (!arg0[0x20][0x8][0x18]) goto label_0x0f0a64;
    return (arg0[0x20][0x8][0x18])(arg1, arg0[0x28], arg2, arg3);
    r1 = DYMsg(objc_getClass("TKKSUserDetailHook"), @selector(findOrCreateCoordinatorForDetailVC:), arg1);
    if (!r1) goto label_0x0f0b84;
    r2 = DYMsg(r1, @selector(isEnabled));
    if (!r2) goto label_0x0f0b84;
    r3 = DYMsg(objc_getClass("TKKSRuntime"), @selector(safeStringFrom:selectors:), arg2, @[@"userID", @"uid"]);
    r4 = DYMsg(r3, @selector(length));
    if (!r4) goto label_0x0f0b28;
    r5 = DYMsg(r1, @selector(lastLoadedUserID));
    r6 = DYMsg(r3, @selector(isEqualToString:), r5);
    if ((r6 & 1)) goto label_0x0f0b28;
    r7 = DYMsg(r1, @selector(setLastLoadedUserID:), r3);
    r8 = DYMsg(r1, @selector(setFullUserLoaded:), 0);
    r9 = DYMsg(r1, @selector(setDidSyncSegmentAfterLoad:), 0);
    r10 = DYMsg(r1, @selector(setHarvestedNativeTags:), NSArray0__struct);
    r11 = DYMsg(r1, @selector(setHarvestedCoverURL:), 0);
    r12 = DYMsg(r1, @selector(setHarvestedCoverImage:), 0);
    r13 = DYMsg(r1, @selector(setHarvestedAvatarImage:), 0);
    r14 = DYMsg(r1, @selector(setNativeExtensionContainer:), 0);
    r15 = DYMsg(r1, @selector(setNativeExtensionPageHost:), 0);
    r16 = DYMsg(r1, @selector(setExtensionCardModels:), NSArray0__struct);
    r17 = DYMsg(r1, @selector(dismissExtensionPopoverAnimated:), 0);

label_0x0f0b28: ;
    r18 = DYMsg(objc_getClass("TKKSRuntime"), @selector(safeIntegerFrom:selectors:defaultValue:), arg2, @[@"totalFavorited", @"favoritedCount"], 0);
    if (r18 > 0) goto label_0x0f0b70;
    r19 = DYMsg(objc_getClass("TKKSRuntime"), @selector(safeIntegerFrom:selectors:defaultValue:), arg2, @[@"followingCount"], 0);
    if (r19 > 0) goto label_0x0f0b70;
    r20 = DYMsg(objc_getClass("TKKSRuntime"), @selector(safeIntegerFrom:selectors:defaultValue:), arg2, @[@"displayedFollowerCount", @"followerCount", @"fansCount"], 0);
    if (r20 <= 0) goto label_0x0f0b98;
    r21 = DYMsg(r1, @selector(setFullUserLoaded:), 1);

label_0x0f0b78: ;
    r22 = DYMsg(r1, @selector(scheduleRefreshUI));
    return arg1;

label_0x0f0b98: ;
    r23 = DYMsg(objc_getClass("TKKSRuntime"), @selector(safeIntegerFrom:selectors:defaultValue:), arg2, @[@"awemeCount", @"totalAwemeCount"], 0);
    if ((arg3 & 1)) goto label_0x0f0b70;
    if (r23 >= 1) goto label_0x0f0b70;
    goto label_0x0f0b78;

label_0x0f0a64: ;
label_0x0f0b70: ;
label_0x0f0b84: ;
    return (DYVal)DYVal();
}

// [0x0f0bb8..0x0f0c5c] // Refs: TKKSUserDetailHook
DYVal hook_or_fn_0x0f0bb8(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5;
    r1 = DYMsg(objc_getClass("TKKSUserDetailHook"), @selector(findOrCreateCoordinatorForDetailVC:), arg1);
    if (!r1) goto label_0x0f0c28;
    r2 = DYMsg(r1, @selector(isEnabled));
    if (!r2) goto label_0x0f0c28;
    r3 = DYMsg(r1, @selector(backdropView));
    if (!r3) goto label_0x0f0c28;
    r4 = DYMsg(r1, @selector(backdropView));
    r5 = DYMsg(r4, @selector(isTopLightBackdrop));
    goto label_0x0f0c48;
    if (!((r5 != 0) ? 3 : (0 + 1))[0x20][0x8][0x18]) goto label_0x0f0c44;
    return (((r5 != 0) ? 3 : (0 + 1))[0x20][0x8][0x18])(arg1, @selector(preferredStatusBarStyle), arg1, arg3);
    goto label_0x0f0c48;

label_0x0f0c44: ;
    return 0;

label_0x0f0c28: ;
label_0x0f0c48: ;
    return (DYVal)DYVal();
}

// [0x0f0c5c..0x0f0cc4]
DYVal hook_or_fn_0x0f0c5c(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5;
    if (!*(arg0 + 0x28)) goto label_0x0f0cb8;
    r1 = DYMsg(*(arg0 + 0x28), @selector(fullUserLoaded));
    if ((r1 & 1)) goto label_0x0f0cb8;
    if (!arg0[0x20]) goto label_0x0f0cac;
    r2 = DYMsg(*(arg0 + 0x28), @selector(lastLoadedUserID));
    r3 = DYMsg(arg0[0x20], @selector(isEqualToString:), r2);
    if (!r3) goto label_0x0f0cb8;
    r4 = DYMsg(*(arg0 + 0x28), @selector(setFullUserLoaded:), 1);
    r5 = DYMsg(*(arg0 + 0x28), @selector(scheduleRefreshUI));

label_0x0f0cb8: ;
    return *(arg0 + 0x28);

label_0x0f0cac: ;
    return (DYVal)DYVal();
}

// [0x0f0cc4..0x0f0d50] // Refs: NSNotificationCenter, NSOperationQueue
DYVal hook_or_fn_0x0f0cc4(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5;
    r1 = DYMsg(objc_getClass("NSNotificationCenter"), @selector(defaultCenter));
    r2 = DYMsg(objc_getClass("NSOperationQueue"), @selector(mainQueue));
    r3 = DYMsg(r1, @selector(addObserverForName:object:queue:usingBlock:), @"TKKSConfigDidChangeNotification", 0, r2, __global_block_0x0f0d50);
    r4 = DYMsg(arg0[0x20], @selector(hookUserDetailViewControllers));
    r5 = DYMsg(arg0[0x20], @selector(hookFollowAreaAndProfileMeta));
    return DYMsg(arg0[0x20], @selector(hookDetailNavHelpers));
}

// [0x0f0d50..0x0f0ec8] // GlobalBlock struct @ 0x73da68 | Refs: TKKSConfig
DYVal __global_block_invoke_0x0f0d50(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12, r13, r14, r15, r16;
    DYVal r17, r18, r19, r20, r21, r22, r23, r24;
    DYVal local_0x0, local_0x48;
    DYVal stack_chk_guard, v8;
    r1 = DYMsg(objc_getClass("TKKSConfig"), @selector(shared));
    r2 = DYMsg(r1, @selector(userDetailStyle));
    r3 = hook_or_fn_0x0f0ec8(r1, arg1, arg2, arg3);
    r4 = DYMsg(r3, @selector(allObjects));
    r5 = DYMsg(r4, @selector(countByEnumeratingWithState:objects:count:), &local_0x0, &local_0x48, 16);
    if (!r5) goto label_0x0f0eb0;

label_0x0f0db4: ;
    if ((*DYVal(v8)) == @selector(iconOnlyMode)) goto label_0x0f0dc4;
    r6 = DYCallSDK(objc_enumerationMutation, r4);
    r7 = DYMsg((*DYVal(v8))[0], @selector(backdropView));
    r8 = DYMsg(r7, @selector(setDetailStyle:), r2);
    r9 = DYMsg((*DYVal(v8))[0], @selector(navBar));
    r10 = DYMsg(r9, @selector(setDetailStyle:), r2);
    r11 = DYMsg((*DYVal(v8))[0], @selector(headerView));
    r12 = DYMsg(r11, @selector(setDetailStyle:), r2);
    r13 = DYMsg((*DYVal(v8))[0], @selector(headerView));
    r14 = DYMsg(r13, @selector(setSyncedProfileMode:), 0);
    r15 = DYMsg((*DYVal(v8))[0], @selector(backdropView));
    r16 = DYMsg(r15, @selector(refreshAppearance));
    r17 = DYMsg((*DYVal(v8))[0], @selector(navBar));
    r18 = DYMsg(r17, @selector(refreshAppearance));
    r19 = DYMsg((*DYVal(v8))[0], @selector(headerView));
    r20 = DYMsg(r19, @selector(refreshAppearance));
    r21 = DYMsg((*DYVal(v8))[0], @selector(tabPillBar));
    r22 = DYMsg(r21, @selector(refreshAppearance));
    r23 = DYMsg((*DYVal(v8))[0], @selector(refreshAllDetailUI));
    if ((0 + 1) < r5) goto label_0x0f0db8;
    r24 = DYMsg(r4, @selector(countByEnumeratingWithState:objects:count:), &local_0x0, &local_0x48, 16);
    if (r24) goto label_0x0f0db4;
    if (stack_chk_guard != (*DYVal(v8))) goto label_0x0f0ec4;
    return r4;

label_0x0f0ec4: ;

label_0x0f0db8: ;
label_0x0f0dc4: ;
label_0x0f0eb0: ;
    return (DYVal)DYVal();
}

// [0x0f0ec8..0x0f0f14]
DYVal hook_or_fn_0x0f0ec8(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1;
    if (g_data_0x88d190 != -1) goto label_0x0f0efc;

label_0x0f0ee4: ;
    return g_data_0x88d188;

label_0x0f0efc: ;
    r1 = DYCallSDK(dispatch_once, 0x88d190, __global_block_0x0f0f14);
    goto label_0x0f0ee4;
    return (DYVal)DYVal();
}

// [0x0f0f14..0x0f0f48] // GlobalBlock struct @ 0x73dbd8 | Refs: NSHashTable
DYVal __global_block_invoke_0x0f0f14(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1;
    r1 = DYMsg(objc_getClass("NSHashTable"), @selector(weakObjectsHashTable));
    g_data_0x88d188 = r1;
    return g_data_0x88d188;
}

// [0x0f0f48..0x0f0f98]
DYVal hook_or_fn_0x0f0f48(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4;
    if (!*(arg0 + 0x20)) goto label_0x0f0f8c;
    r1 = DYMsg(*(arg0 + 0x20), @selector(isEnabled));
    if (!r1) goto label_0x0f0f8c;
    r2 = DYMsg(*(arg0 + 0x20), @selector(extensionCardModels));
    r3 = DYMsg(r2, @selector(count));
    if (r3) goto label_0x0f0f8c;
    r4 = DYMsg(*(arg0 + 0x20), @selector(scheduleRefreshUI));

label_0x0f0f8c: ;
    return *(arg0 + 0x20);
}

#pragma mark - @implementation TKKSUserDetailHook

@implementation TKKSUserDetailHook

// [0x0ee068..0x0ee148]
+ (id)findOrCreateCoordinatorForDetailVC:(id)findOrCreateCoordinatorForDetailVC {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8;
    if (!findOrCreateCoordinatorForDetailVC) goto label_0x0ee0e8;
    r1 = DYMsg(findOrCreateCoordinatorForDetailVC, @selector(class));
    r2 = hook_or_fn_0x0f1090(r1, findOrCreateCoordinatorForDetailVC);
    if (!r2) goto label_0x0ee0e8;
    r3 = DYMsg(objc_getClass("TKKSRuntime"), @selector(safeBoolFrom:selectors:defaultValue:), findOrCreateCoordinatorForDetailVC, @[@"isCurrentUser", @"isCurrentUserProfilePage"], 0);
    if (r3) goto label_0x0ee0e4;
    r4 = DYMsg(objc_getClass("TKKSRuntime"), @selector(safeObjectFrom:selectors:), findOrCreateCoordinatorForDetailVC, @[@"getUserModel", @"user"]);
    if (!r4) goto label_0x0ee0fc;
    r5 = DYMsg(objc_getClass("TKKSRuntime"), @selector(safeBoolFrom:selectors:defaultValue:), r4, @[@"isMe", @"isCurrentUser"], 0);
    if (!(r5 & 1)) goto label_0x0ee0fc;

label_0x0ee0e8: ;
    return 0;
    r6 = DYCallSDK(objc_getAssociatedObject, findOrCreateCoordinatorForDetailVC, g_data_0x88a598);
    if (r6) goto label_0x0ee0ec;
    r7 = DYMsg(DYMsg(objc_getClass("TKKSUserDetailCoordinator"), @selector(alloc)), @selector(initWithDetailVC:), findOrCreateCoordinatorForDetailVC);
    r8 = DYCallSDK(objc_setAssociatedObject, findOrCreateCoordinatorForDetailVC, g_data_0x88a598, r7, 1);
    goto label_0x0ee0ec;

label_0x0ee0e4: ;
label_0x0ee0ec: ;
label_0x0ee0fc: ;
    return (id)DYVal();
}

// [0x0ee148..0x0ee1d0]
+ (id)coordinatorForVC:(id)coordinatorForVC {
    DYVal r1, r2, r3, r4;

label_0x0ee16c: ;
    if (0 > 7) goto label_0x0ee1bc;
    if (!coordinatorForVC) goto label_0x0ee1bc;
    r1 = DYMsg(coordinatorForVC, @selector(class));
    r2 = hook_or_fn_0x0f1090(r1);
    if (r2) goto label_0x0ee1a8;
    r3 = DYMsg(coordinatorForVC, @selector(parentViewController));
    goto label_0x0ee16c;
    r4 = DYMsg(self, @selector(findOrCreateCoordinatorForDetailVC:), r3);
    return r4;

label_0x0ee1a8: ;
label_0x0ee1bc: ;
    return (id)DYVal();
}

// [0x0ee1d0..0x0ee264]
+ (id)coordinatorForView:(id)coordinatorForView {
    DYVal r1, r2, r3, r4;
    DYVal v0;

label_0x0ee1f8: ;
    if (0 > 23) goto label_0x0ee250;
    if (!coordinatorForView) goto label_0x0ee250;
    r1 = DYMsg(objc_getClass("UIViewController"), @selector(class));
    r2 = DYCallSDK(objc_opt_isKindOfClass, coordinatorForView, r1);
    if (!(r2 & 1)) goto label_0x0ee22c;
    r3 = DYMsg(self, @selector(coordinatorForVC:), coordinatorForView);
    if (r3) goto label_0x0ee24c;

label_0x0ee22c: ;
    r4 = DYMsg(coordinatorForView, @selector(nextResponder));
    goto label_0x0ee1f8;

label_0x0ee24c: ;
    return v0;

label_0x0ee250: ;
    return (id)DYVal();
}

// [0x0ee264..0x0ee2a8]
+ (BOOL)isActiveForCoordinator:(id)isActiveForCoordinator {
    DYVal r1, r2, r3;
    r1 = DYMsg(objc_getClass("TKKSUserDetailCoordinator"), @selector(class));
    r2 = DYCallSDK(objc_opt_isKindOfClass, isActiveForCoordinator, r1, isActiveForCoordinator);
    if (!(r2 & 1)) goto label_0x0ee294;
    r3 = DYMsg(isActiveForCoordinator, @selector(isEnabled));
    goto label_0x0ee298;

label_0x0ee294: ;
    return 0;

label_0x0ee298: ;
    return (BOOL)DYVal();
}

// [0x0ee2a8..0x0ee308]
+ (double)reportedHeaderHeightForHeaderVC:(id)reportedHeaderHeightForHeaderVC fallback:(double)fallback {
    DYVal r1, r2, r3, r4;
    r1 = DYMsg(self, @selector(coordinatorForVC:), reportedHeaderHeightForHeaderVC);
    if (!r1) goto label_0x0ee2f4;
    r2 = DYMsg(r1, @selector(isEnabled));
    if (!r2) goto label_0x0ee2f4;
    r3 = DYMsg(r1, @selector(setHeaderContainerVC:), reportedHeaderHeightForHeaderVC);
    r4 = DYMsg(r1, @selector(reportedHeaderHeight));
    return reportedHeaderHeightForHeaderVC;

label_0x0ee2f4: ;
    return (double)DYVal();
}

// [0x0ee308..0x0ee37c]
+ (void)handleHeaderContainerEvent:(id)handleHeaderContainerEvent {
    DYVal r1, r2, r3, r4, r5, r6, r7;
    r1 = DYMsg(self, @selector(coordinatorForVC:), handleHeaderContainerEvent);
    if (!r1) goto label_0x0ee36c;
    r2 = DYMsg(r1, @selector(setHeaderContainerVC:), handleHeaderContainerEvent);
    r3 = DYMsg(r1, @selector(isEnabled));
    if (!r3) goto label_0x0ee36c;
    r4 = DYMsg(handleHeaderContainerEvent, @selector(isViewLoaded));
    if (!r4) goto label_0x0ee368;
    r5 = DYMsg(handleHeaderContainerEvent, @selector(view));
    r6 = hook_or_fn_0x0f0f98(r5, 1, handleHeaderContainerEvent);
    r7 = DYMsg(r1, @selector(scheduleRefreshUI));
    return;

label_0x0ee368: ;
label_0x0ee36c: ;
    return;
}

// [0x0ee37c..0x0ee3d8]
+ (void)handleTabListEvent:(id)handleTabListEvent scrollView:(id)scrollView {
    DYVal r1, r2, r3, r4;
    r1 = DYMsg(self, @selector(coordinatorForVC:), handleTabListEvent);
    if (!r1) goto label_0x0ee3c4;
    r2 = DYMsg(r1, @selector(isEnabled));
    if (!r2) goto label_0x0ee3c4;
    r3 = DYMsg(r1, @selector(setTabListVC:), handleTabListEvent);
    r4 = DYMsg(r1, @selector(syncScrollWithTabListVC:scrollView:), handleTabListEvent, scrollView);
    return;

label_0x0ee3c4: ;
    return;
}

// [0x0ee3d8..0x0ee49c]
+ (void)handleTabListDidScrollToIndex:(NSInteger)handleTabListDidScrollToIndex tabListVC:(id)tabListVC {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11;
    double d8 = 0.0;
    r1 = DYMsg(self, @selector(coordinatorForVC:), tabListVC);
    if (!r1) goto label_0x0ee48c;
    r2 = DYMsg(r1, @selector(isEnabled));
    if (!r2) goto label_0x0ee48c;
    r3 = DYMsg(r1, @selector(setTabListVC:), tabListVC);
    r4 = DYMsg(r1, @selector(pendingSelectedTabIndex));
    if (((r4 >> 63) & 1)) goto label_0x0ee440;
    r5 = DYCallSDK(CACurrentMediaTime, r4, tabListVC, tabListVC);
    r6 = DYMsg(r1, @selector(pendingSelectedTabUntil));
    if (d8 <= handleTabListDidScrollToIndex) goto label_0x0ee440;
    r7 = DYMsg(r1, @selector(pendingSelectedTabIndex));
    if (handleTabListDidScrollToIndex != r7) goto label_0x0ee48c;

label_0x0ee440: ;
    r8 = DYMsg(r1, @selector(tabPillBar));
    r9 = DYMsg(r8, @selector(setSelectedIndex:animated:), handleTabListDidScrollToIndex, 1);
    r10 = DYMsg(objc_getClass("TKKSRuntime"), @selector(safeObjectFrom:selectors:), tabListVC, @[@"selectedItemViewController"]);
    if (!r10) goto label_0x0ee488;
    r11 = DYMsg(r1, @selector(styleChildListViewController:), r10);
    return;

label_0x0ee488: ;
label_0x0ee48c: ;
    return;
}

// [0x0ee49c..0x0ee508]
+ (void)handleSegmentViewLayout:(id)handleSegmentViewLayout {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8;
    r1 = DYMsg(self, @selector(coordinatorForView:), handleSegmentViewLayout);
    if (!r1) goto label_0x0ee4f8;
    r2 = DYMsg(r1, @selector(isEnabled));
    if (!r2) goto label_0x0ee4f8;
    r3 = DYMsg(r1, @selector(setNativeSegmentView:), handleSegmentViewLayout);
    r4 = hook_or_fn_0x0efe10(handleSegmentViewLayout, 1, handleSegmentViewLayout);
    r5 = DYMsg(r1, @selector(fullUserLoaded));
    if (!r5) goto label_0x0ee4f8;
    r6 = DYMsg(r1, @selector(didSyncSegmentAfterLoad));
    if ((r6 & 1)) goto label_0x0ee4f8;
    r7 = DYMsg(r1, @selector(setDidSyncSegmentAfterLoad:), 1);
    r8 = DYMsg(r1, @selector(scheduleRefreshUI));
    return;

label_0x0ee4f8: ;
    return;
}

// [0x0ee508..0x0ee59c]
+ (void)handleSegmentViewSelectedIndex:(NSInteger)handleSegmentViewSelectedIndex segmentView:(id)segmentView {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9;
    double d8 = 0.0;
    r1 = DYMsg(self, @selector(coordinatorForView:), segmentView);
    if (!r1) goto label_0x0ee58c;
    r2 = DYMsg(r1, @selector(isEnabled));
    if (!r2) goto label_0x0ee58c;
    r3 = DYMsg(r1, @selector(setNativeSegmentView:), segmentView);
    r4 = DYMsg(r1, @selector(pendingSelectedTabIndex));
    if (((r4 >> 63) & 1)) goto label_0x0ee570;
    r5 = DYCallSDK(CACurrentMediaTime, r4, segmentView, segmentView);
    r6 = DYMsg(r1, @selector(pendingSelectedTabUntil));
    if (d8 <= handleSegmentViewSelectedIndex) goto label_0x0ee570;
    r7 = DYMsg(r1, @selector(pendingSelectedTabIndex));
    if (handleSegmentViewSelectedIndex != r7) goto label_0x0ee58c;

label_0x0ee570: ;
    r8 = DYMsg(r1, @selector(tabPillBar));
    r9 = DYMsg(r8, @selector(setSelectedIndex:animated:), handleSegmentViewSelectedIndex, 1);
    return;

label_0x0ee58c: ;
    return;
}

// [0x0ee59c..0x0ee870]
+ (void)handleSocialStatisticSectionController:(id)handleSocialStatisticSectionController {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12, r13, r14, r15, r16;
    DYVal r17, r18, r19, r20, r21, r22, r23, r24, r25, r26, r27, r28, r29, r30, r31;
    DYVal local_0x20, local_0x60, local_0xa0;
    DYVal stack_chk_guard, v29, v8;
    r1 = DYMsg(objc_getClass("TKKSRuntime"), @selector(safeObjectFrom:selectors:), handleSocialStatisticSectionController, @[@"viewController"]);
    r2 = DYMsg(self, @selector(coordinatorForVC:), r1);
    if (!r2) goto label_0x0ee65c;
    r3 = DYMsg(r2, @selector(setSocialStatisticSectionController:), handleSocialStatisticSectionController);
    r4 = DYMsg(objc_getClass("TKKSRuntime"), @selector(safeObjectFrom:selectors:), handleSocialStatisticSectionController, @[@"componentDict", @"components", @"itemComponents"]);
    r5 = DYMsg(objc_getClass("NSDictionary"), @selector(class));
    r6 = DYCallSDK(objc_opt_isKindOfClass, r4, r5, handleSocialStatisticSectionController, @[@"componentDict", @"components", @"itemComponents"]);
    if (!(r6 & 1)) goto label_0x0ee648;
    r7 = DYMsg(r4, @selector(allValues));
    goto label_0x0ee77c;
    r8 = DYMsg(objc_getClass("NSArray"), @selector(class));
    r9 = DYCallSDK(objc_opt_isKindOfClass, r7, r8, handleSocialStatisticSectionController, @[@"componentDict", @"components", @"itemComponents"]);
    if (!(r9 & 1)) goto label_0x0ee778;
    goto label_0x0ee77c;
    r10 = hook_or_fn_0x0f0ec8(r7, r8, handleSocialStatisticSectionController, @[@"componentDict", @"components", @"itemComponents"]);
    r11 = DYMsg(r10, @selector(countByEnumeratingWithState:objects:count:), &local_0x60, (v29 - 0xe0), 16);
    if (!r11) goto label_0x0ee864;

label_0x0ee680: ;
    if ((*DYVal(v8)) == @selector(iconOnlyMode)) goto label_0x0ee694;
    r12 = DYCallSDK(objc_enumerationMutation, r10);

label_0x0ee694: ;
    r13 = DYMsg(v8[0], @selector(detailVC));
    if (!r13) goto label_0x0ee738;
    r14 = DYMsg(v8[0], @selector(detailVC));
    r15 = DYMsg(r14, @selector(isViewLoaded));
    if (!r15) goto label_0x0ee730;
    r16 = DYMsg(v8[0], @selector(detailVC));
    r17 = DYMsg(r16, @selector(view));
    r18 = DYMsg(r17, @selector(window));
    if (!r18) goto label_0x0ee744;
    goto label_0x0ee734;
    if ((0 + 1) < r11) goto label_0x0ee688;
    goto label_0x0ee754;

label_0x0ee744: ;
    goto label_0x0ee738;

label_0x0ee754: ;
    r19 = DYMsg(@selector(iconOnlyMode), @selector(countByEnumeratingWithState:objects:count:), &local_0x60, (v29 - 0xe0), 16);
    if (r19) goto label_0x0ee680;
    if (v8[0]) goto label_0x0ee5f8;
    goto label_0x0ee848;

label_0x0ee778: ;
    r20 = DYMsg(0, @selector(countByEnumeratingWithState:objects:count:), &local_0x20, &local_0xa0, 16);
    if (!r20) goto label_0x0ee834;

label_0x0ee7ac: ;
    if ((*DYVal(v8)) == (*DYVal(v8))) goto label_0x0ee7bc;
    r21 = DYCallSDK(objc_enumerationMutation, 0);

label_0x0ee7bc: ;
    r22 = DYMsg(v8[0], @selector(class));
    r23 = DYCallSDK(NSStringFromClass, r22);
    r24 = DYMsg(r23, @selector(containsString:), @"Praise");
    if (!r24) goto label_0x0ee7ec;
    r25 = DYMsg(v8[0], @selector(setPraiseComponent:), v8[0]);
    goto label_0x0ee81c;
    r26 = DYMsg(r23, @selector(containsString:), @"Follow");
    if (!r26) goto label_0x0ee800;
    r27 = DYMsg(r23, @selector(containsString:), @"Fans");
    if (!(r27 & 1)) goto label_0x0ee814;
    r28 = DYMsg(r23, @selector(containsString:), @"Fans");
    if (!r28) goto label_0x0ee81c;
    r29 = DYMsg(v8[0], @selector(setFansComponent:), v8[0]);
    goto label_0x0ee81c;
    r30 = DYMsg(v8[0], @selector(setFollowStatComponent:), v8[0]);
    if ((0 + 1) < r20) goto label_0x0ee7b0;
    r31 = DYMsg(0, @selector(countByEnumeratingWithState:objects:count:), &local_0x20, &local_0xa0, 16);
    if (r31) goto label_0x0ee7ac;
    if (stack_chk_guard != v8) goto label_0x0ee86c;
    return;

label_0x0ee864: ;
    goto label_0x0ee844;

label_0x0ee86c: ;

label_0x0ee5f8: ;
label_0x0ee648: ;
label_0x0ee65c: ;
label_0x0ee688: ;
label_0x0ee730: ;
label_0x0ee734: ;
label_0x0ee738: ;
label_0x0ee77c: ;
label_0x0ee7b0: ;
label_0x0ee7ec: ;
label_0x0ee800: ;
label_0x0ee814: ;
label_0x0ee81c: ;
label_0x0ee834: ;
label_0x0ee844: ;
label_0x0ee848: ;
    return;
}

// [0x0ee870..0x0ee8b0]
+ (void)handleSocialStatisticView:(id)handleSocialStatisticView {
    DYVal r1, r2;
    r1 = DYMsg(self, @selector(coordinatorForView:), handleSocialStatisticView);
    if (!r1) goto label_0x0ee8a0;
    r2 = DYMsg(r1, @selector(setSocialStatisticView:), handleSocialStatisticView);
    return;

label_0x0ee8a0: ;
    return;
}

// [0x0ee8b0..0x0eea50]
+ (void)handleSocialStatisticComponent:(id)handleSocialStatisticComponent itemId:(NSInteger)itemId {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12, r13, r14, r15, r16;
    DYVal r17, r18, r19;
    DYVal local_0x10, local_0x50;
    DYVal stack_chk_guard, v8;
    r1 = hook_or_fn_0x0f0ec8(handleSocialStatisticComponent, handleSocialStatisticComponent, itemId);
    r2 = DYMsg(r1, @selector(countByEnumeratingWithState:objects:count:), &local_0x10, &local_0x50, 16);
    if (!r2) goto label_0x0ee9e4;

label_0x0ee8f4: ;
    if ((*DYVal(v8)) == (*stack_chk_guard)) goto label_0x0ee904;
    r3 = DYCallSDK(objc_enumerationMutation, r1);
    r4 = DYMsg((*DYVal(v8))[0], @selector(detailVC));
    if (!r4) goto label_0x0ee994;
    r5 = DYMsg((*DYVal(v8))[0], @selector(detailVC));
    r6 = DYMsg(r5, @selector(isViewLoaded));
    if (!r6) goto label_0x0ee98c;
    r7 = DYMsg((*DYVal(v8))[0], @selector(detailVC));
    r8 = DYMsg(r7, @selector(view));
    r9 = DYMsg(r8, @selector(window));
    if (!r9) goto label_0x0ee994;
    goto label_0x0ee990;
    if ((0 + 1) < r2) goto label_0x0ee8f8;
    r10 = DYMsg(r1, @selector(countByEnumeratingWithState:objects:count:), &local_0x10, &local_0x50, 16);
    if (r10) goto label_0x0ee8f4;
    if (!(0 + 1)) goto label_0x0eea38;
    r11 = [(*stack_chk_guard) class];
    r12 = DYCallSDK(NSStringFromClass, r11, &local_0x10, &local_0x50);
    r13 = DYMsg(r12, @selector(containsString:), @"Praise");
    if (!r13) goto label_0x0ee9ec;
    r14 = DYMsg((0 + 1), @selector(setPraiseComponent:), (*stack_chk_guard));
    goto label_0x0eea30;

label_0x0ee9e4: ;
    goto label_0x0eea34;

label_0x0ee9ec: ;
    r15 = DYMsg(r12, @selector(containsString:), @"Follow");
    if (!r15) goto label_0x0eea0c;
    r16 = DYMsg(r12, @selector(containsString:), @"Fans");
    if (!(r16 & 1)) goto label_0x0eea28;

label_0x0eea0c: ;
    r17 = DYMsg(r12, @selector(containsString:), @"Fans");
    if (!r17) goto label_0x0eea30;
    r18 = DYMsg(r12, @selector(setFansComponent:), (*stack_chk_guard));
    goto label_0x0eea30;
    r19 = DYMsg(r12, @selector(setFollowStatComponent:), (*stack_chk_guard));
    if (stack_chk_guard != v8) goto label_0x0eea4c;
    return;

label_0x0eea4c: ;

label_0x0ee8f8: ;
label_0x0ee904: ;
label_0x0ee98c: ;
label_0x0ee990: ;
label_0x0ee994: ;
label_0x0eea28: ;
label_0x0eea30: ;
label_0x0eea34: ;
label_0x0eea38: ;
    return;
}

// [0x0eea50..0x0eeb80]
+ (void)handleNavItemController:(id)handleNavItemController itemView:(id)itemView isSearch:(BOOL)isSearch {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9;
    DYVal local_0x0, local_0x40;
    DYVal stack_chk_guard, v0, v2, v8;
    if (!itemView) goto label_0x0eea88;
    goto label_0x0eeaa8;

label_0x0eea88: ;
    r1 = DYMsg(objc_getClass("TKKSRuntime"), @selector(safeObjectFrom:selectors:), handleNavItemController, @[@"searchItemView", @"moreFuncItemView"]);
    r2 = DYMsg(self, @selector(coordinatorForView:), r1);
    if (!r2) goto label_0x0eead0;
    if (!isSearch) goto label_0x0eeb50;
    r3 = DYMsg(r2, @selector(setSearchItemController:), handleNavItemController);
    goto label_0x0eeb54;

label_0x0eead0: ;
    r4 = DYMsg(objc_getClass("TKKSRuntime"), @selector(safeBoolFrom:selectors:defaultValue:), handleNavItemController, @[@"isCurrentUser"], 0);
    if ((r4 & 1)) goto label_0x0eeb58;
    r5 = hook_or_fn_0x0f0ec8(r4, handleNavItemController, @[@"isCurrentUser"]);
    r6 = DYMsg(r5, @selector(countByEnumeratingWithState:objects:count:), &local_0x0, &local_0x40, 16);
    if (!r6) goto label_0x0eeb74;

label_0x0eeb08: ;
    if ((*DYVal(v8)) == (*DYVal(v8))) goto label_0x0eeb1c;
    r7 = DYCallSDK(objc_enumerationMutation, r5);
    if ((0 + 1) < r6) goto label_0x0eeb10;
    r8 = DYMsg(r5, @selector(countByEnumeratingWithState:objects:count:), &local_0x0, &local_0x40, 16);
    if (r8) goto label_0x0eeb08;
    if ((*DYVal(v8))[0]) goto label_0x0eeac0;
    goto label_0x0eeb58;

label_0x0eeb50: ;
    r9 = DYMsg(v0, @selector(setMoreFuncItemController:), v2);
    if (stack_chk_guard != v8) goto label_0x0eeb7c;
    return;

label_0x0eeb74: ;
    goto label_0x0eeb54;

label_0x0eeb7c: ;

label_0x0eeaa8: ;
label_0x0eeac0: ;
label_0x0eeb10: ;
label_0x0eeb1c: ;
label_0x0eeb54: ;
label_0x0eeb58: ;
    return;
}

// [0x0eeb80..0x0eebc8]
+ (void)handleChildPostWorkVC:(id)handleChildPostWorkVC {
    DYVal r1, r2, r3;
    r1 = DYMsg(self, @selector(coordinatorForVC:), handleChildPostWorkVC);
    if (!r1) goto label_0x0eebb8;
    r2 = DYMsg(r1, @selector(isEnabled));
    if (!r2) goto label_0x0eebb8;
    r3 = DYMsg(r1, @selector(styleChildListViewController:), handleChildPostWorkVC);
    return;

label_0x0eebb8: ;
    return;
}

// [0x0eebc8..0x0eec1c]
+ (void)handlePostWorkCell:(id)handlePostWorkCell isHorizontal:(BOOL)isHorizontal {
    DYVal r1, r2, r3;
    r1 = DYMsg(self, @selector(coordinatorForView:), handlePostWorkCell);
    if (!r1) goto label_0x0eec0c;
    r2 = DYMsg(r1, @selector(isEnabled));
    if (!r2) goto label_0x0eec0c;
    r3 = DYMsg(r1, @selector(polishPostWorkCell:isHorizontal:), handlePostWorkCell, isHorizontal);
    return;

label_0x0eec0c: ;
    return;
}

// [0x0eec1c..0x0eef40]
+ (id)coordinatorForExtensionObject:(id)coordinatorForExtensionObject headerContext:(id)headerContext {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12, r13, r14, r15, r16;
    DYVal r17, r18, r19, r20, r21, r22, r23, r24, r25;
    DYVal local_0x30, local_0x70;
    DYVal stack_chk_guard, v8;
    r1 = DYMsg(objc_getClass("UIView"), @selector(class));
    r2 = DYCallSDK(objc_opt_isKindOfClass, coordinatorForExtensionObject, r1, coordinatorForExtensionObject, headerContext);
    if (!(r2 & 1)) goto label_0x0eec64;
    r3 = DYMsg(self, @selector(coordinatorForView:), coordinatorForExtensionObject);
    if (r3) goto label_0x0eef20;

label_0x0eec64: ;
    if (!headerContext) goto label_0x0eecc8;
    r4 = DYMsg(objc_getClass("TKKSRuntime"), @selector(safeBoolFrom:selectors:defaultValue:), headerContext, @[@"isCurrentUser", @"isFromHomePage"], 0);
    if ((r4 & 1)) goto label_0x0eecbc;
    r5 = DYMsg(objc_getClass("TKKSRuntime"), @selector(safeObjectFrom:selectors:), headerContext, @[@"userModel", @"user"]);
    if (!r5) goto label_0x0eecc4;
    r6 = DYMsg(objc_getClass("TKKSRuntime"), @selector(safeBoolFrom:selectors:defaultValue:), r5, @[@"isMe", @"isCurrentUser"], 0);
    if (!(r6 & 1)) goto label_0x0eecc4;

label_0x0eecbc: ;
    goto label_0x0eef20;

label_0x0eecc8: ;
    r7 = DYMsg(objc_getClass("TKKSRuntime"), @selector(safeObjectFrom:selectors:), headerContext, @[@"profileContext"]);
    if (!r7) goto label_0x0eecfc;
    goto label_0x0eed1c;

label_0x0eecfc: ;
    r8 = DYMsg(objc_getClass("TKKSRuntime"), @selector(safeObjectFrom:selectors:), coordinatorForExtensionObject, @[@"profileContext"]);
    r9 = DYMsg(objc_getClass("TKKSRuntime"), @selector(safeObjectFrom:selectors:), headerContext, @[@"userModel", @"user"]);
    r10 = DYMsg(objc_getClass("TKKSRuntime"), @selector(safeStringFrom:selectors:), r9, @[@"userID", @"uid"]);
    r11 = hook_or_fn_0x0f0ec8(r10, r9, @[@"userID", @"uid"]);
    r12 = DYMsg(r11, @selector(countByEnumeratingWithState:objects:count:), &local_0x30, &local_0x70, 16);
    if (!r12) goto label_0x0eeee8;

label_0x0eed90: ;
    if ((*DYVal(v8)) == (*DYVal(v8))) goto label_0x0eeda0;
    r13 = DYCallSDK(objc_enumerationMutation, r11);

label_0x0eeda0: ;
    r14 = DYMsg(v8[0], @selector(detailVC));
    if (!r14) goto label_0x0eeed0;
    if (!r8) goto label_0x0eedf0;
    r15 = DYMsg(objc_getClass("TKKSRuntime"), @selector(safeObjectFrom:selectors:), r14, @[@"profileContext"]);
    if (r15 == 0) goto label_0x0eeef8;
    r16 = DYMsg(r10, @selector(length));
    if (!r16) goto label_0x0eee8c;
    r17 = DYMsg(v8[0], @selector(lastLoadedUserID));
    r18 = DYMsg(r17, @selector(length));
    if (r18) goto label_0x0eee7c;
    r19 = DYMsg(objc_getClass("TKKSRuntime"), @selector(safeObjectFrom:selectors:), r14, @[@"getUserModel", @"user"]);
    r20 = DYMsg(objc_getClass("TKKSRuntime"), @selector(safeStringFrom:selectors:), r19, @[@"userID", @"uid"]);
    r21 = DYMsg(r20, @selector(isEqualToString:), r10);
    if ((r21 & 1)) goto label_0x0eeef8;
    r22 = DYMsg(r14, @selector(isViewLoaded));
    if (!r22) goto label_0x0eeed0;
    r23 = DYMsg(r14, @selector(view));
    r24 = DYMsg(r23, @selector(window));
    if (!r24) goto label_0x0eeecc;

label_0x0eeecc: ;
    if ((0 + 1) < r12) goto label_0x0eed94;
    r25 = DYMsg(r11, @selector(countByEnumeratingWithState:objects:count:), &local_0x30, &local_0x70, 16);
    if (r25) goto label_0x0eed90;
    goto label_0x0eef08;

label_0x0eef08: ;
    if (stack_chk_guard != v8) goto label_0x0eef3c;
    return v8[0];

label_0x0eef3c: ;

label_0x0eecc4: ;
label_0x0eed1c: ;
label_0x0eed94: ;
label_0x0eedf0: ;
label_0x0eee7c: ;
label_0x0eee8c: ;
label_0x0eeed0: ;
label_0x0eeee8: ;
label_0x0eeef8: ;
label_0x0eef20: ;
    return (id)DYVal();
}

// [0x0eef40..0x0eefc8]
+ (void)handleExtensionAreaContainer:(id)handleExtensionAreaContainer headerContext:(id)headerContext {
    DYVal r1, r2, r3, r4, r5, r6;
    DYVal local_0x0, local_0x28;
    r1 = DYMsg(self, @selector(coordinatorForExtensionObject:headerContext:), handleExtensionAreaContainer, headerContext);
    if (!r1) goto label_0x0eefb8;
    r2 = DYMsg(r1, @selector(setNativeExtensionContainer:), handleExtensionAreaContainer);
    r3 = DYMsg(r1, @selector(isEnabled));
    if (!r3) goto label_0x0eefb8;
    r4 = DYMsg(r1, @selector(scheduleRefreshUI));
    *&local_0x28 = /* weak */ r1;
    r5 = DYCallSDK(dispatch_time, 0, 0x14dc9380, handleExtensionAreaContainer, headerContext);
    r6 = DYCallSDK(dispatch_after, r5, dispatch_main_q, &local_0x0, headerContext);
    return;

label_0x0eefb8: ;
    return;
}

// [0x0eefc8..0x0ef018]
+ (void)handleExtensionAreaKMPHost:(id)handleExtensionAreaKMPHost headerContext:(id)headerContext {
    DYVal r1, r2, r3, r4;
    r1 = DYMsg(self, @selector(coordinatorForExtensionObject:headerContext:), handleExtensionAreaKMPHost, headerContext);
    if (!r1) goto label_0x0ef008;
    r2 = DYMsg(r1, @selector(setNativeExtensionPageHost:), handleExtensionAreaKMPHost);
    r3 = DYMsg(r1, @selector(isEnabled));
    if (!r3) goto label_0x0ef008;
    r4 = DYMsg(r1, @selector(scheduleRefreshUI));
    return;

label_0x0ef008: ;
    return;
}

// [0x0ef018..0x0ef068]
+ (void)installHooks {
    DYVal r1;
    DYVal local_0x8;
    if (g_data_0x88b9b8 != -1) goto label_0x0ef058;

label_0x0ef050: ;
    return;

label_0x0ef058: ;
    r1 = DYCallSDK(dispatch_once, 0x88b9b8, &local_0x8);
    goto label_0x0ef050;
    return;
}

// [0x0ef068..0x0ef428]
+ (void)hookUserDetailViewControllers {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12, r13, r14, r15, r16;
    DYVal r17, r18, r19, r20, r21, r22, r23, r24, r25, r26;
    DYVal local_0x110, local_0x138, local_0x158, local_0x180, local_0x1a0, local_0x1c8, local_0x1e8, local_0x210, local_0x230, local_0x30, local_0x58, local_0x78;
    DYVal local_0xa8, local_0xc8, local_0xf0;
    DYVal stack_chk_guard, v29, v3, v8;
    r1 = DYMsg(@[@"AWEUserDetailViewControllerV2", @"AWEUserDetailViewController"], @selector(countByEnumeratingWithState:objects:count:), &local_0x230, (v29 - 0xf0), 16);
    if (!r1) goto label_0x0ef3a8;

label_0x0ef0cc: ;

label_0x0ef10c: ;
    if ((*DYVal(v8)) == (*stack_chk_guard)) goto label_0x0ef124;
    r2 = DYCallSDK(objc_enumerationMutation, @[@"AWEUserDetailViewControllerV2", @"AWEUserDetailViewController"]);

label_0x0ef124: ;
    if (!DYCallSDK(NSClassFromString, v8[0])) goto label_0x0ef384;
    r3 = DYMsg(objc_getClass("TKKSRuntime"), @selector(hookInstanceMethod:selector:withBlock:), NSClassFromString(v8[0]), v3, &local_0x1e8);
    *(&local_0x210 + 0x18) = r3;
    r4 = DYMsg(objc_getClass("TKKSRuntime"), @selector(hookInstanceMethod:selector:withBlock:), NSClassFromString(v8[0]), v3, &local_0x1a0);
    g_data_0x0f05cc = r4;
    r5 = DYMsg(objc_getClass("TKKSRuntime"), @selector(hookInstanceMethod:selector:withBlock:), NSClassFromString(v8[0]), v3, &local_0x158);
    *(&local_0x180 + 0x18) = r5;
    r6 = DYMsg(objc_getClass("TKKSRuntime"), @selector(hookInstanceMethod:selector:withBlock:), NSClassFromString(v8[0]), v3, &local_0x110);
    *(&local_0x138 + 0x18) = r6;
    r7 = DYMsg(objc_getClass("TKKSRuntime"), @selector(hookInstanceMethod:selector:withBlock:), NSClassFromString(v8[0]), v3, &local_0xc8);
    g_data_0x73daa0 = r7;
    r8 = DYCallSDK(NSSelectorFromString, @"p_refreshWithUser:shouldRefreshTab:", DYCallSDK(NSClassFromString, v8[0]));
    r9 = DYMsg(objc_getClass("TKKSRuntime"), @selector(hookInstanceMethod:selector:withBlock:), NSClassFromString(v8[0]), r8, &local_0x78);
    g_data_0x73dad0 = r9;
    r10 = DYMsg(objc_getClass("TKKSRuntime"), @selector(hookInstanceMethod:selector:withBlock:), NSClassFromString(v8[0]), r8, &local_0x30);
    *(&local_0x58 + 0x18) = r10;
    r11 = __Block_object_dispose(&local_0x58, 8, DYCallSDK(NSClassFromString, v8[0]), r8);
    r12 = __Block_object_dispose(&local_0xa8, 8, DYCallSDK(NSClassFromString, v8[0]), r8);
    r13 = __Block_object_dispose(&local_0xf0, 8, DYCallSDK(NSClassFromString, v8[0]), r8);
    r14 = __Block_object_dispose(&local_0x138, 8, DYCallSDK(NSClassFromString, v8[0]), r8);
    r15 = __Block_object_dispose(&local_0x180, 8, DYCallSDK(NSClassFromString, v8[0]), r8);
    r16 = __Block_object_dispose(&local_0x1c8, 8, DYCallSDK(NSClassFromString, v8[0]), r8);
    r17 = __Block_object_dispose(&local_0x210, 8, DYCallSDK(NSClassFromString, v8[0]), r8);
    if ((0 + 1) < r1) goto label_0x0ef10c;
    r18 = DYMsg(@[@"AWEUserDetailViewControllerV2", @"AWEUserDetailViewController"], @selector(countByEnumeratingWithState:objects:count:), &local_0x230, (v29 - 0xf0), 16);
    if (r18) goto label_0x0ef0cc;
    if (stack_chk_guard != &local_0x58) goto label_0x0ef3bc;
    return;

label_0x0ef3bc: ;
    goto label_0x0ef3f4;
    goto label_0x0ef408;
    goto label_0x0ef3e4;
    goto label_0x0ef404;
    r19 = __Block_object_dispose(&local_0x58, 8);
    r20 = __Block_object_dispose(&local_0xa8, 8);
    goto label_0x0ef3f8;
    goto label_0x0ef3fc;

label_0x0ef3f4: ;
    r21 = __Block_object_dispose(&local_0xf0, 8);

label_0x0ef3fc: ;
    r22 = __Block_object_dispose(&local_0x138, 8);
    r23 = __Block_object_dispose(&local_0x180, 8);

label_0x0ef408: ;
    r24 = __Block_object_dispose(&local_0x1c8, 8);
    r25 = __Block_object_dispose(&local_0x210, 8);
    goto label_0x0ef424;
    goto label_0x0ef410;
    r26 = __Unwind_Resume(r25, 8);

label_0x0ef384: ;
label_0x0ef3a8: ;
label_0x0ef3e4: ;
label_0x0ef3f8: ;
label_0x0ef404: ;
label_0x0ef410: ;
label_0x0ef424: ;
    return;
}

// [0x0ef428..0x0ef72c]
+ (void)hookFollowAreaAndProfileMeta {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12, r13, r14, r15, r16;
    DYVal r17, r18, r19, r20, r21, r22;
    DYVal local_0x30, local_0x60, local_0x8, local_0x88, local_0xb8, local_0xe8;
    DYVal v0, v29;
    if (!DYCallSDK(NSClassFromString, @"AWEProfileHeaderFollowAreaSectionControllerV2")) goto label_0x0ef504;
    r1 = DYCallSDK(NSSelectorFromString, @"configCell:index:model:");
    r2 = DYMsg(objc_getClass("TKKSRuntime"), @selector(hookInstanceMethod:selector:withBlock:), NSClassFromString(@"AWEProfileHeaderFollowAreaSectionControllerV2"), r1, (v29 - 0xb8));
    *((v29 - 0x88) + 0x18) = r2;
    r3 = DYCallSDK(NSSelectorFromString, @"p_applyRenderModel:previousRenderModel:previousUserID:", DYCallSDK(NSClassFromString, @"AWEProfileHeaderFollowAreaSectionControllerV2"), r1);
    r4 = DYMsg(objc_getClass("TKKSRuntime"), @selector(hookInstanceMethod:selector:withBlock:), NSClassFromString(@"AWEProfileHeaderFollowAreaSectionControllerV2"), r3, &local_0xe8);
    *((v29 - 0xd8) + 0x18) = r4;
    r5 = __Block_object_dispose((v29 - 0xd8), 8, DYCallSDK(NSClassFromString, @"AWEProfileHeaderFollowAreaSectionControllerV2"), r3);
    r6 = __Block_object_dispose((v29 - 0x88), 8, DYCallSDK(NSClassFromString, @"AWEProfileHeaderFollowAreaSectionControllerV2"), r3);

label_0x0ef504: ;
    if (!DYCallSDK(NSClassFromString, @"AWEProfileHeaderFollowAreaViewV2")) goto label_0x0ef574;
    r7 = DYCallSDK(NSSelectorFromString, @"renderWithRenderModel:animated:");
    r8 = DYMsg(objc_getClass("TKKSRuntime"), @selector(hookInstanceMethod:selector:withBlock:), NSClassFromString(@"AWEProfileHeaderFollowAreaViewV2"), r7, &local_0xb8);
    *((v29 - 0x88) + 0x18) = r8;
    r9 = __Block_object_dispose((v29 - 0x88), 8, DYCallSDK(NSClassFromString, @"AWEProfileHeaderFollowAreaViewV2"), r7);

label_0x0ef574: ;
    if (!DYCallSDK(NSClassFromString, @"AWEProfileHeaderAgeAndLocationCollectionViewCell")) goto label_0x0ef62c;
    r10 = DYCallSDK(NSSelectorFromString, @"configWithHeaderContext:");
    r11 = DYMsg(objc_getClass("TKKSRuntime"), @selector(hookInstanceMethod:selector:withBlock:), NSClassFromString(@"AWEProfileHeaderAgeAndLocationCollectionViewCell"), r10, &local_0x88);
    *((v29 - 0x88) + 0x18) = r11;
    r12 = DYMsg(objc_getClass("TKKSRuntime"), @selector(hookInstanceMethod:selector:withBlock:), NSClassFromString(@"AWEProfileHeaderAgeAndLocationCollectionViewCell"), @selector(layoutSubviews), &local_0x60);
    *((v29 - 0xd8) + 0x18) = r12;
    r13 = __Block_object_dispose((v29 - 0xd8), 8, DYCallSDK(NSClassFromString, @"AWEProfileHeaderAgeAndLocationCollectionViewCell"), @selector(layoutSubviews));
    r14 = __Block_object_dispose((v29 - 0x88), 8, DYCallSDK(NSClassFromString, @"AWEProfileHeaderAgeAndLocationCollectionViewCell"), @selector(layoutSubviews));

label_0x0ef62c: ;
    if (!DYCallSDK(NSClassFromString, @"AWEProfileAvatarSectionControllerV2")) goto label_0x0ef690;
    r15 = DYCallSDK(NSSelectorFromString, @"configCell:index:model:");
    r16 = DYMsg(objc_getClass("TKKSRuntime"), @selector(hookInstanceMethod:selector:withBlock:), NSClassFromString(@"AWEProfileAvatarSectionControllerV2"), r15, &local_0x30);
    *((v29 - 0x88) + 0x18) = r16;
    r17 = __Block_object_dispose((v29 - 0x88), 8, DYCallSDK(NSClassFromString, @"AWEProfileAvatarSectionControllerV2"), r15);

label_0x0ef690: ;
    if (!DYCallSDK(NSClassFromString, @"AWEProfileAvatarCollectionViewCellV2")) goto label_0x0ef6ec;
    r18 = DYMsg(objc_getClass("TKKSRuntime"), @selector(hookInstanceMethod:selector:withBlock:), NSClassFromString(@"AWEProfileAvatarCollectionViewCellV2"), @selector(layoutSubviews), &local_0x8);
    *((v29 - 0x88) + 0x18) = r18;
    r19 = __Block_object_dispose((v29 - 0x88), 8, DYCallSDK(NSClassFromString, @"AWEProfileAvatarCollectionViewCellV2"), @selector(layoutSubviews));

label_0x0ef6ec: ;
    return;
    goto label_0x0ef720;
    goto label_0x0ef720;
    goto label_0x0ef708;
    goto label_0x0ef720;

label_0x0ef708: ;
    r20 = __Block_object_dispose((v29 - 0xd8), 8);
    goto label_0x0ef724;
    goto label_0x0ef720;
    goto label_0x0ef720;

label_0x0ef720: ;
    r21 = __Block_object_dispose((v29 - 0x88), 8);
    r22 = __Unwind_Resume(v0, 8);

label_0x0ef724: ;
    return;
}

// [0x0ef72c..0x0efa34]
+ (void)hookDetailNavHelpers {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12, r13, r14, r15, r16;
    DYVal r17, r18, r19, r20, r21, r22, r23;
    DYVal local_0x0, local_0x110, local_0x28, local_0x50, local_0x70, local_0xa0, local_0xc0, local_0xf0;
    DYVal v0, v29;
    if (!DYCallSDK(NSClassFromString, @"AWEProfileNavBackItemController")) goto label_0x0ef7c4;
    r1 = DYCallSDK(NSSelectorFromString, @"navigationItemView");
    r2 = DYMsg(objc_getClass("TKKSRuntime"), @selector(hookInstanceMethod:selector:withBlock:), NSClassFromString(@"AWEProfileNavBackItemController"), r1, (v29 - 0xb8));
    *((v29 - 0x88) + 0x18) = r2;
    r3 = __Block_object_dispose((v29 - 0x88), 8, DYCallSDK(NSClassFromString, @"AWEProfileNavBackItemController"), r1);

label_0x0ef7c4: ;
    if (!DYCallSDK(NSClassFromString, @"AWEProfileNavigationPlatformV2ContainerView")) goto label_0x0ef828;
    r4 = DYMsg(objc_getClass("TKKSRuntime"), @selector(hookInstanceMethod:selector:withBlock:), NSClassFromString(@"AWEProfileNavigationPlatformV2ContainerView"), @selector(layoutSubviews), (v29 - 0xe0));
    *((v29 - 0x88) + 0x18) = r4;
    r5 = __Block_object_dispose((v29 - 0x88), 8, DYCallSDK(NSClassFromString, @"AWEProfileNavigationPlatformV2ContainerView"), @selector(layoutSubviews));

label_0x0ef828: ;
    if (!DYCallSDK(NSClassFromString, @"AWEProfileBannerBGCoverView")) goto label_0x0ef98c;
    r6 = DYCallSDK(NSSelectorFromString, @"configWithURLList:lightColorList:darkColorList:");
    r7 = DYMsg(objc_getClass("TKKSRuntime"), @selector(hookInstanceMethod:selector:withBlock:), NSClassFromString(@"AWEProfileBannerBGCoverView"), r6, &local_0x110);
    *((v29 - 0x88) + 0x18) = r7;
    r8 = DYCallSDK(NSSelectorFromString, @"configWithCoverList:", DYCallSDK(NSClassFromString, @"AWEProfileBannerBGCoverView"), r6);
    r9 = DYMsg(objc_getClass("TKKSRuntime"), @selector(hookInstanceMethod:selector:withBlock:), NSClassFromString(@"AWEProfileBannerBGCoverView"), r8, &local_0xc0);
    *(&local_0xf0 + 0x18) = r9;
    r10 = DYCallSDK(NSSelectorFromString, @"configWithImage:", DYCallSDK(NSClassFromString, @"AWEProfileBannerBGCoverView"), r8);
    r11 = DYMsg(objc_getClass("TKKSRuntime"), @selector(hookInstanceMethod:selector:withBlock:), NSClassFromString(@"AWEProfileBannerBGCoverView"), r10, &local_0x70);
    *(&local_0xa0 + 0x18) = r11;
    r12 = DYMsg(objc_getClass("TKKSRuntime"), @selector(hookInstanceMethod:selector:withBlock:), NSClassFromString(@"AWEProfileBannerBGCoverView"), @selector(layoutSubviews), &local_0x28);
    *(&local_0x50 + 0x18) = r12;
    r13 = __Block_object_dispose(&local_0x50, 8, DYCallSDK(NSClassFromString, @"AWEProfileBannerBGCoverView"), @selector(layoutSubviews));
    r14 = __Block_object_dispose(&local_0xa0, 8, DYCallSDK(NSClassFromString, @"AWEProfileBannerBGCoverView"), @selector(layoutSubviews));
    r15 = __Block_object_dispose(&local_0xf0, 8, DYCallSDK(NSClassFromString, @"AWEProfileBannerBGCoverView"), @selector(layoutSubviews));
    r16 = __Block_object_dispose((v29 - 0x88), 8, DYCallSDK(NSClassFromString, @"AWEProfileBannerBGCoverView"), @selector(layoutSubviews));

label_0x0ef98c: ;
    if (!DYCallSDK(NSClassFromString, @"AWEProfileMixCollectionViewCell")) goto label_0x0ef9e8;
    r17 = DYMsg(objc_getClass("TKKSRuntime"), @selector(hookInstanceMethod:selector:withBlock:), NSClassFromString(@"AWEProfileMixCollectionViewCell"), @selector(layoutSubviews), &local_0x0);
    *((v29 - 0x88) + 0x18) = r17;
    r18 = __Block_object_dispose((v29 - 0x88), 8, DYCallSDK(NSClassFromString, @"AWEProfileMixCollectionViewCell"), @selector(layoutSubviews));

label_0x0ef9e8: ;
    return;
    r19 = __Block_object_dispose(&local_0x50, 8);
    goto label_0x0efa00;
    r20 = __Block_object_dispose(&local_0xa0, 8);
    goto label_0x0efa14;
    goto label_0x0efa28;
    goto label_0x0efa10;

label_0x0efa10: ;
    r21 = __Block_object_dispose(&local_0xf0, 8);
    goto label_0x0efa2c;
    goto label_0x0efa28;
    goto label_0x0efa28;
    goto label_0x0efa28;

label_0x0efa28: ;
    r22 = __Block_object_dispose((v29 - 0x88), 8);
    r23 = __Unwind_Resume(v0, 8);

label_0x0efa00: ;
label_0x0efa14: ;
label_0x0efa2c: ;
    return;
}

@end
