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
    r1 = [UIButton class];
    r2 = DY_SDK_CALL(objc_opt_isKindOfClass, arg0, r1, v30, arg3);
    if (!(r2 & 1)) goto label_0x0ede64;
    r3 = [(id)arg0 currentTitle];
    r4 = [(id)r3 length];
    if (r4) goto label_0x0edf18;
    r5 = [UILabel class];
    r6 = DY_SDK_CALL(objc_opt_isKindOfClass, arg0, r5, v30, arg3);
    if (!(r6 & 1)) goto label_0x0ede8c;
    r7 = [(id)arg0 text];
    r8 = [(id)r7 length];
    if (r8) goto label_0x0edf18;

label_0x0ede8c: ;
    if (!arg1) goto label_0x0edf00;
    r9 = [(id)arg0 subviews];
    r10 = [(id)r9 countByEnumeratingWithState:&local_0x0 objects:&local_0x48 count:16];
    if (!r10) goto label_0x0edf0c;

label_0x0edeb8: ;
    if ((*v8) == (*v8)) goto label_0x0edec8;
    r11 = DY_SDK_CALL(objc_enumerationMutation, r9);
    r12 = hook_or_fn_0x0ede20((*v8)[0], (arg1 - 1));
    r13 = [(id)r12 length];
    if (r13) goto label_0x0edf14;
    if ((0 + 1) < r10) goto label_0x0edebc;
    r14 = [(id)r9 countByEnumeratingWithState:&local_0x0 objects:&local_0x48 count:16];
    if (r14) goto label_0x0edeb8;
    goto label_0x0edf14;

label_0x0edf00: ;
    goto label_0x0edf18;

label_0x0edf0c: ;
    if ((*stack_chk_guard) != v8) goto label_0x0edf30;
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
    r1 = [(id)*(arg0 + 0x20) extensionPopover];
    if (r1 != *(arg0 + 0x28)) goto label_0x0edf7c;
    r2 = [(id)*(arg0 + 0x20) setExtensionPopover:0];

label_0x0edf7c: ;
    return *(arg0 + 0x20);
}

// [0x0edf88..0x0edfb0]
DYVal hook_or_fn_0x0edf88(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1;
    r1 = [(id)*(arg0 + 0x20) openExtensionCardAtIndex:arg1];
    return *(arg0 + 0x20);
}

// [0x0edfb0..0x0edfd0]
DYVal hook_or_fn_0x0edfb0(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1;
    r1 = [(id)*(arg0 + 0x20) refreshAllDetailUI];
    return *(arg0 + 0x20);
}

// [0x0edfd0..0x0edff0]
DYVal hook_or_fn_0x0edfd0(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1;
    r1 = [(id)*(arg0 + 0x20) refreshAllDetailUI];
    return *(arg0 + 0x20);
}

// [0x0edff0..0x0ee014]
DYVal hook_or_fn_0x0edff0(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1;
    r1 = [(id)*(arg0 + 0x20) dismissViewControllerAnimated:1 completion:0];
    return *(arg0 + 0x20);
}

// [0x0ee014..0x0ee068] // Refs: TKKSUserDetailHook
DYVal hook_or_fn_0x0ee014(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3;
    if (!arg0[0x20][0x8][0x18]) goto label_0x0ee030;
    return (arg0[0x20][0x8][0x18])(arg1, @selector(layoutSubviews), arg2, arg3);
    r1 = [TKKSUserDetailHook coordinatorForView:arg1];
    if (!r1) goto label_0x0ee058;
    r2 = [(id)r1 isEnabled];
    if (!r2) goto label_0x0ee058;
    r3 = [(id)r1 polishIndividualMixChipCell:arg1];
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
    r2 = [UIView class];
    r3 = DY_SDK_CALL(objc_opt_isKindOfClass, 0, r2);
    if (!(r3 & 1)) goto label_0x0efaa4;
    r4 = [TKKSUserDetailHook coordinatorForView:0];
    if (!r4) goto label_0x0efaa0;
    r5 = [(id)r4 setBackItemController:arg1];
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
    r1 = [TKKSUserDetailHook coordinatorForView:arg1];
    if (!r1) goto label_0x0efaf4;
    r2 = [(id)r1 isEnabled];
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
    r1 = [TKKSUserDetailHook coordinatorForView:arg1];
    if (!r1) goto label_0x0efbdc;
    r2 = [(id)r1 isEnabled];
    if (!r2) goto label_0x0efbdc;
    r3 = hook_or_fn_0x0eff90(arg2, arg0[0x28], arg1, arg3);
    r4 = [(id)r3 length];
    if (!r4) goto label_0x0efbcc;
    r5 = [(id)r1 setHarvestedCoverURL:r3];
    r6 = [(id)r1 backdropView];
    r7 = [(id)r1 lastSnapshot];
    r8 = [(id)r7 avatarURL];
    r9 = [(id)r6 applyCoverURL:r3 fallbackAvatarURL:r8];
    r10 = [(id)r1 harvestCoverFromBannerView:arg1];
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
    r1 = [TKKSUserDetailHook coordinatorForView:arg1];
    if (!r1) goto label_0x0efcbc;
    r2 = [(id)r1 isEnabled];
    if (!r2) goto label_0x0efcbc;
    r3 = hook_or_fn_0x0eff90(arg2, arg0[0x28], arg1, v30);
    r4 = [(id)r3 length];
    if (!r4) goto label_0x0efcac;
    r5 = [(id)r1 setHarvestedCoverURL:r3];
    r6 = [(id)r1 backdropView];
    r7 = [(id)r1 lastSnapshot];
    r8 = [(id)r7 avatarURL];
    r9 = [(id)r6 applyCoverURL:r3 fallbackAvatarURL:r8];
    r10 = [(id)r1 harvestCoverFromBannerView:arg1];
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
    r1 = [TKKSUserDetailHook coordinatorForView:arg1];
    if (!r1) goto label_0x0efd50;
    r2 = [(id)r1 isEnabled];
    if (!r2) goto label_0x0efd50;
    r3 = [UIImage class];
    r4 = DY_SDK_CALL(objc_opt_isKindOfClass, arg2, r3, arg1, arg3);
    if (!(r4 & 1)) goto label_0x0efd4c;
    r5 = [(id)r1 setHarvestedCoverImage:arg2];
    r6 = [(id)r1 backdropView];
    r7 = [(id)r6 applyDirectCoverImage:arg2];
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
    r1 = [TKKSUserDetailHook coordinatorForView:arg1];
    if (!r1) goto label_0x0efdac;
    r2 = [(id)r1 isEnabled];
    if (!r2) goto label_0x0efdac;
    r3 = [(id)r1 harvestCoverFromBannerView:arg1];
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
    r1 = [TKKSUserDetailHook coordinatorForView:arg1];
    if (!r1) goto label_0x0efe00;
    r2 = [(id)r1 isEnabled];
    if (!r2) goto label_0x0efe00;
    r3 = [(id)r1 polishIndividualMixChipCell:arg1];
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
    r1 = [(id)arg0 tag];
    if ((r1 - 0xf1000) == 0x206) goto label_0x0eff84;
    r2 = [(id)arg0 layer];
    r3 = [(id)r2 mask];
    if (!r3) goto label_0x0efe90;
    r4 = DY_SDK_CALL(objc_getAssociatedObject, r3, g_data_0x88a5a0, arg2, arg3);
    r5 = [(id)r4 boolValue];
    if ((r5 & 1)) goto label_0x0efedc;

label_0x0efe90: ;
    r6 = CALayer.layer;
    r7 = [(id)r6 setFrame:CGRectMake(d0, d1, d2, d3)];
    r8 = DY_SDK_CALL(objc_setAssociatedObject, r6, g_data_0x88a5a0, kCFBooleanTrue, 1);
    r9 = [(id)arg0 layer];
    r10 = [(id)r9 setMask:r6];
    r11 = [(id)arg0 isHidden];
    if ((r11 & 1)) goto label_0x0efee8;
    r12 = [(id)arg0 setHidden:1];
    r13 = [(id)arg0 alpha];
    if (d0 <= 0.001) goto label_0x0eff00;
    r14 = [(id)arg0 setAlpha:0.0];
    r15 = [(id)arg0 isUserInteractionEnabled];
    if ((r15 & 1)) goto label_0x0eff78;
    goto label_0x0eff80;

label_0x0eff0c: ;
    r16 = [(id)v0 layer];
    r17 = [(id)r16 mask];
    if (!r17) goto label_0x0eff70;
    r18 = DY_SDK_CALL(objc_getAssociatedObject, r17, g_data_0x88a5a0);
    r19 = [(id)r18 boolValue];
    if (!r19) goto label_0x0eff70;
    r20 = [(id)arg0 layer];
    r21 = [(id)r20 setMask:0];
    r22 = [(id)arg0 setHidden:0];
    r23 = [(id)arg0 setAlpha:1];

label_0x0eff78: ;
    r24 = [(id)arg0 setUserInteractionEnabled:v2];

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
    r1 = [NSString class];
    r2 = DY_SDK_CALL(objc_opt_isKindOfClass, arg0, r1, arg2, arg3);
    if (!(r2 & 1)) goto label_0x0effe4;
    r3 = [(id)arg0 hasPrefix:@"http://"];
    if ((r3 & 1)) goto label_0x0effdc;
    r4 = [(id)arg0 hasPrefix:@"https://"];
    if (!r4) goto label_0x0f00a0;

label_0x0effdc: ;
    goto label_0x0f00a4;

label_0x0effe4: ;
    r5 = [NSURL class];
    r6 = DY_SDK_CALL(objc_opt_isKindOfClass, arg0, r5);
    if (!(r6 & 1)) goto label_0x0f0034;
    r7 = [(id)arg0 absoluteString];
    r8 = [(id)r7 hasPrefix:@"http://"];
    if ((r8 & 1)) goto label_0x0f002c;
    r9 = [(id)r7 hasPrefix:@"https://"];
    if (!r9) goto label_0x0f00e4;

label_0x0f002c: ;
    goto label_0x0f00e8;
    r10 = [NSArray class];
    r11 = DY_SDK_CALL(objc_opt_isKindOfClass, arg0, r10);
    if (!(r11 & 1)) goto label_0x0f00b0;
    r12 = [(id)arg0 countByEnumeratingWithState:&local_0x0 objects:&local_0x48 count:16];
    if (!r12) goto label_0x0f0094;

label_0x0f0054: ;
    if ((*v8) == @selector(iconOnlyMode)) goto label_0x0f0064;
    r13 = DY_SDK_CALL(objc_enumerationMutation, arg0);
    r14 = hook_or_fn_0x0eff90((*v8)[0]);
    r15 = [(id)r14 length];
    if (r15) goto label_0x0f00a8;
    if ((0 + 1) < r12) goto label_0x0f0058;
    r16 = [(id)arg0 countByEnumeratingWithState:&local_0x0 objects:&local_0x48 count:16];
    if (r16) goto label_0x0f0054;

label_0x0f0098: ;
    goto label_0x0f00f4;

label_0x0f00a0: ;

label_0x0f00a8: ;
    goto label_0x0f00f0;
    r17 = [TKKSRuntime safeObjectFrom:arg0 selectors:@[@"originURLList", @"URLList", @"urlList", @"coverURL", @"coverUrl"]];
    r18 = hook_or_fn_0x0eff90(r17, arg0, @[@"originURLList", @"URLList", @"urlList", @"coverURL", @"coverUrl"]);
    goto label_0x0f00ec;

label_0x0f00e4: ;

label_0x0f00ec: ;

label_0x0f00f0: ;
    if ((*stack_chk_guard) != v8) goto label_0x0f010c;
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
    r1 = [TKKSRuntime safeObjectFrom:arg1 selectors:@[@"viewController"]];
    r2 = [TKKSUserDetailHook coordinatorForVC:r1];
    if (r2) goto label_0x0f01b0;
    r3 = [UIView class];
    r4 = DY_SDK_CALL(objc_opt_isKindOfClass, arg2, r3, r1, @[@"viewController"]);
    r5 = [TKKSUserDetailHook coordinatorForView:((cond != 0) ? arg2 : 0)];
    if (!r5) goto label_0x0f01f8;
    r6 = [(id)r5 setFollowSectionController:arg1];
    r7 = [TKKSRuntime safeObjectFrom:arg2 selectors:@[@"followAreaView"]];
    r8 = [UIView class];
    r9 = DY_SDK_CALL(objc_opt_isKindOfClass, r7, r8, arg2, @[@"followAreaView"]);
    if (!(r9 & 1)) goto label_0x0f01f0;
    r10 = [(id)r5 captureFollowAreaView:r7];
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
    r1 = [TKKSRuntime safeObjectFrom:arg1 selectors:@[@"viewController"]];
    r2 = [TKKSUserDetailHook coordinatorForVC:r1];
    if (!r2) goto label_0x0f02f0;
    r3 = [(id)r2 setFollowSectionController:arg1];
    r4 = [TKKSRuntime safeObjectFrom:arg1 selectors:@[@"currentCell"]];
    r5 = [TKKSRuntime safeObjectFrom:r4 selectors:@[@"followAreaView"]];
    r6 = [UIView class];
    r7 = DY_SDK_CALL(objc_opt_isKindOfClass, r5, r6, r4, @[@"followAreaView"]);
    if (!(r7 & 1)) goto label_0x0f02e8;
    r8 = [(id)r2 captureFollowAreaView:r5];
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
    r1 = [TKKSUserDetailHook coordinatorForView:arg1];
    if (!r1) goto label_0x0f0358;
    r2 = [(id)r1 captureFollowAreaView:arg1];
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
    r1 = [TKKSUserDetailHook coordinatorForView:arg1];
    if (!r1) goto label_0x0f03b0;
    r2 = [(id)r1 harvestTagsFromAgeLocationCell:arg1];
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
    r1 = [TKKSUserDetailHook coordinatorForView:arg1];
    if (!r1) goto label_0x0f0400;
    r2 = [(id)r1 harvestTagsFromAgeLocationCell:arg1];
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
    r1 = [UIView class];
    r2 = DY_SDK_CALL(objc_opt_isKindOfClass, arg2, r1, arg2, arg3);
    if (!(r2 & 1)) goto label_0x0f0488;
    r3 = [TKKSUserDetailHook coordinatorForView:arg2];
    if (!r3) goto label_0x0f0484;
    r4 = [(id)r3 setNativeAvatarSectionController:arg1];
    r5 = [(id)r3 setNativeAvatarCell:arg2];
    r6 = [(id)r3 harvestAvatarFromNativeCell:arg2];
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
    r1 = [TKKSUserDetailHook coordinatorForView:arg1];
    if (!r1) goto label_0x0f054c;
    r2 = [(id)r1 nativeAvatarCell];
    if (r2 == arg1) goto label_0x0f04f8;
    r3 = [(id)r1 setNativeAvatarCell:arg1];
    r4 = [TKKSRuntime safeObjectFrom:arg1 selectors:@[@"delegate"]];
    if (!r4) goto label_0x0f0540;
    r5 = [(id)r1 nativeAvatarSectionController];
    if (r5 == r4) goto label_0x0f0540;
    r6 = [(id)r1 setNativeAvatarSectionController:r4];
    r7 = [(id)r1 harvestAvatarFromNativeCell:arg1];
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
    r1 = [TKKSUserDetailHook findOrCreateCoordinatorForDetailVC:arg1];
    if (!r1) goto label_0x0f05a4;
    r2 = [(id)r1 isEnabled];
    if (!r2) goto label_0x0f05a4;
    r3 = [(id)r1 refreshAllDetailUI];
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
    r1 = [TKKSUserDetailHook findOrCreateCoordinatorForDetailVC:arg1];
    if (!r1) goto label_0x0f0600;
    r2 = [(id)r1 isEnabled];
    if (!r2) goto label_0x0f0600;
    r3 = [(id)r1 refreshAllDetailUI];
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
    r1 = [TKKSUserDetailHook findOrCreateCoordinatorForDetailVC:arg1];
    if (!r1) goto label_0x0f095c;
    r2 = [(id)r1 isEnabled];
    if (!r2) goto label_0x0f095c;
    r3 = [(id)r1 refreshAllDetailUI];
    r4 = [(id)r1 lastSnapshot];
    r5 = [(id)r4 userID];
    if (!g_data_0x88d178) goto label_0x0f08c8;
    r6 = [NSProcessInfo processInfo];
    r7 = [(id)r6 systemUptime];
    if ((d0 - d1) <= 30) goto label_0x0f06dc;
    g_data_0x88d178 = 0;
    goto label_0x0f08c4;

label_0x0f06dc: ;
    r8 = [(id)g_data_0x88d178 path];
    r9 = [(id)r8 hasPrefix:@"/profile/"];
    if (!r9) goto label_0x0f0718;
    r10 = [(id)g_data_0x88d178 lastPathComponent];
    goto label_0x0f071c;

label_0x0f0718: ;
    r11 = [0 length];
    if (!r11) goto label_0x0f0738;
    r12 = [0 isEqualToString:r5];
    if ((r12 & 1)) goto label_0x0f0894;
    r13 = [0 length];
    if (r13) goto label_0x0f08c0;
    r14 = [TKKSRuntime safeObjectFrom:arg1 selectors:@[@"getUserModel", @"user"]];
    r15 = [TKKSRuntime safeStringFrom:r14 selectors:@[@"secUserID", @"secUid"]];
    r16 = [(id)r15 length];
    if (!r16) goto label_0x0f086c;
    r17 = [NSURLComponents componentsWithURL:g_data_0x88d178 resolvingAgainstBaseURL:0];
    r18 = [(id)r17 queryItems];
    r19 = [(id)r18 countByEnumeratingWithState:&local_0x70 objects:&local_0xb0 count:16];
    if (!r19) goto label_0x0f0854;

label_0x0f07d0: ;

label_0x0f07d4: ;
    if ((*v8) == @selector(iconOnlyMode)) goto label_0x0f07e4;
    r20 = DY_SDK_CALL(objc_enumerationMutation, r18);

label_0x0f07e4: ;
    r21 = [v8[0] name];
    r22 = [(id)r21 isEqualToString:@"sec_uid"];
    if (!(r22 & 1)) goto label_0x0f0838;
    r23 = [v8[0] value];
    r24 = [(id)r23 isEqualToString:@"sec_uid"];
    if ((r24 & 1)) goto label_0x0f0878;
    goto label_0x0f083c;
    if ((0 + 1) < r19) goto label_0x0f07d4;
    r25 = [(id)r18 countByEnumeratingWithState:&local_0x70 objects:&local_0xb0 count:16];
    if (r25) goto label_0x0f07d0;
    goto label_0x0f08c0;
    goto label_0x0f08c0;

label_0x0f0894: ;
    g_data_0x88d178 = 0;
    r26 = [TKKSRuntime log:@"[ProfileBio] Target appeared in %.0fms"];

label_0x0f08c0: ;

label_0x0f08c4: ;
    r27 = [(id)r1 fullUserLoaded];
    if ((r27 & 1)) goto label_0x0f095c;
    r28 = [(id)r1 lastLoadedUserID];
    r29 = [(id)r28 copy];
    *&local_0xb0 = /* weak */ r1;
    r30 = DY_SDK_CALL(dispatch_time, 0, 0x26be3680);
    r31 = DY_SDK_CALL(dispatch_after, r30, dispatch_main_q, &local_0x40);
    if ((*stack_chk_guard) != &hook_or_fn_0x0f0c5c) goto label_0x0f0974;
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
    r1 = [TKKSUserDetailHook findOrCreateCoordinatorForDetailVC:arg1];
    if (!r1) goto label_0x0f09c0;
    r2 = [(id)r1 dismissExtensionPopoverAnimated:0];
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
    r1 = [TKKSUserDetailHook findOrCreateCoordinatorForDetailVC:arg1];
    if (!r1) goto label_0x0f0a28;
    r2 = [(id)r1 isEnabled];
    if (!r2) goto label_0x0f0a28;
    r3 = [(id)r1 enforceNativeSilence];
    r4 = [(id)r1 syncScrollWithTabListVC:0 scrollView:0];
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
    r1 = [TKKSUserDetailHook findOrCreateCoordinatorForDetailVC:arg1];
    if (!r1) goto label_0x0f0b84;
    r2 = [(id)r1 isEnabled];
    if (!r2) goto label_0x0f0b84;
    r3 = [TKKSRuntime safeStringFrom:arg2 selectors:@[@"userID", @"uid"]];
    r4 = [(id)r3 length];
    if (!r4) goto label_0x0f0b28;
    r5 = [(id)r1 lastLoadedUserID];
    r6 = [(id)r3 isEqualToString:r5];
    if ((r6 & 1)) goto label_0x0f0b28;
    r7 = [(id)r1 setLastLoadedUserID:r3];
    r8 = [(id)r1 setFullUserLoaded:0];
    r9 = [(id)r1 setDidSyncSegmentAfterLoad:0];
    r10 = [(id)r1 setHarvestedNativeTags:NSArray0__struct];
    r11 = [(id)r1 setHarvestedCoverURL:0];
    r12 = [(id)r1 setHarvestedCoverImage:0];
    r13 = [(id)r1 setHarvestedAvatarImage:0];
    r14 = [(id)r1 setNativeExtensionContainer:0];
    r15 = [(id)r1 setNativeExtensionPageHost:0];
    r16 = [(id)r1 setExtensionCardModels:NSArray0__struct];
    r17 = [(id)r1 dismissExtensionPopoverAnimated:0];

label_0x0f0b28: ;
    r18 = [TKKSRuntime safeIntegerFrom:arg2 selectors:@[@"totalFavorited", @"favoritedCount"] defaultValue:0];
    if (r18 > 0) goto label_0x0f0b70;
    r19 = [TKKSRuntime safeIntegerFrom:arg2 selectors:@[@"followingCount"] defaultValue:0];
    if (r19 > 0) goto label_0x0f0b70;
    r20 = [TKKSRuntime safeIntegerFrom:arg2 selectors:@[@"displayedFollowerCount", @"followerCount", @"fansCount"] defaultValue:0];
    if (r20 <= 0) goto label_0x0f0b98;
    r21 = [(id)r1 setFullUserLoaded:1];

label_0x0f0b78: ;
    r22 = [(id)r1 scheduleRefreshUI];
    return arg1;

label_0x0f0b98: ;
    r23 = [TKKSRuntime safeIntegerFrom:arg2 selectors:@[@"awemeCount", @"totalAwemeCount"] defaultValue:0];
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
    r1 = [TKKSUserDetailHook findOrCreateCoordinatorForDetailVC:arg1];
    if (!r1) goto label_0x0f0c28;
    r2 = [(id)r1 isEnabled];
    if (!r2) goto label_0x0f0c28;
    r3 = [(id)r1 backdropView];
    if (!r3) goto label_0x0f0c28;
    r4 = [(id)r1 backdropView];
    r5 = [(id)r4 isTopLightBackdrop];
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
    r1 = [(id)*(arg0 + 0x28) fullUserLoaded];
    if ((r1 & 1)) goto label_0x0f0cb8;
    if (!arg0[0x20]) goto label_0x0f0cac;
    r2 = [(id)*(arg0 + 0x28) lastLoadedUserID];
    r3 = [arg0[0x20] isEqualToString:r2];
    if (!r3) goto label_0x0f0cb8;
    r4 = [(id)*(arg0 + 0x28) setFullUserLoaded:1];
    r5 = [(id)*(arg0 + 0x28) scheduleRefreshUI];

label_0x0f0cb8: ;
    return *(arg0 + 0x28);

label_0x0f0cac: ;
    return (DYVal)DYVal();
}

// [0x0f0cc4..0x0f0d50] // Refs: NSNotificationCenter, NSOperationQueue
DYVal hook_or_fn_0x0f0cc4(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5;
    r1 = NSNotificationCenter.defaultCenter;
    r2 = [NSOperationQueue mainQueue];
    r3 = [(id)r1 addObserverForName:@"TKKSConfigDidChangeNotification" object:0 queue:r2 usingBlock:__global_block_0x0f0d50];
    r4 = [arg0[0x20] hookUserDetailViewControllers];
    r5 = [arg0[0x20] hookFollowAreaAndProfileMeta];
    return [arg0[0x20] hookDetailNavHelpers];
}

// [0x0f0d50..0x0f0ec8] // GlobalBlock struct @ 0x73da68 | Refs: TKKSConfig
DYVal __global_block_invoke_0x0f0d50(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12, r13, r14, r15, r16;
    DYVal r17, r18, r19, r20, r21, r22, r23, r24;
    DYVal local_0x0, local_0x48;
    DYVal stack_chk_guard, v8;
    r1 = [TKKSConfig shared];
    r2 = [(id)r1 userDetailStyle];
    r3 = hook_or_fn_0x0f0ec8(r1, arg1, arg2, arg3);
    r4 = [(id)r3 allObjects];
    r5 = [(id)r4 countByEnumeratingWithState:&local_0x0 objects:&local_0x48 count:16];
    if (!r5) goto label_0x0f0eb0;

label_0x0f0db4: ;
    if ((*v8) == @selector(iconOnlyMode)) goto label_0x0f0dc4;
    r6 = DY_SDK_CALL(objc_enumerationMutation, r4);
    r7 = [(*v8)[0] backdropView];
    r8 = [(id)r7 setDetailStyle:r2];
    r9 = [(*v8)[0] navBar];
    r10 = [(id)r9 setDetailStyle:r2];
    r11 = [(*v8)[0] headerView];
    r12 = [(id)r11 setDetailStyle:r2];
    r13 = [(*v8)[0] headerView];
    r14 = [(id)r13 setSyncedProfileMode:0];
    r15 = [(*v8)[0] backdropView];
    r16 = [(id)r15 refreshAppearance];
    r17 = [(*v8)[0] navBar];
    r18 = [(id)r17 refreshAppearance];
    r19 = [(*v8)[0] headerView];
    r20 = [(id)r19 refreshAppearance];
    r21 = [(*v8)[0] tabPillBar];
    r22 = [(id)r21 refreshAppearance];
    r23 = [(*v8)[0] refreshAllDetailUI];
    if ((0 + 1) < r5) goto label_0x0f0db8;
    r24 = [(id)r4 countByEnumeratingWithState:&local_0x0 objects:&local_0x48 count:16];
    if (r24) goto label_0x0f0db4;
    if ((*stack_chk_guard) != (*v8)) goto label_0x0f0ec4;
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
    r1 = DY_SDK_CALL(dispatch_once, 0x88d190, __global_block_0x0f0f14);
    goto label_0x0f0ee4;
    return (DYVal)DYVal();
}

// [0x0f0f14..0x0f0f48] // GlobalBlock struct @ 0x73dbd8 | Refs: NSHashTable
DYVal __global_block_invoke_0x0f0f14(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1;
    r1 = [NSHashTable weakObjectsHashTable];
    g_data_0x88d188 = r1;
    return g_data_0x88d188;
}

// [0x0f0f48..0x0f0f98]
DYVal hook_or_fn_0x0f0f48(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4;
    if (!*(arg0 + 0x20)) goto label_0x0f0f8c;
    r1 = [(id)*(arg0 + 0x20) isEnabled];
    if (!r1) goto label_0x0f0f8c;
    r2 = [(id)*(arg0 + 0x20) extensionCardModels];
    r3 = [(id)r2 count];
    if (r3) goto label_0x0f0f8c;
    r4 = [(id)*(arg0 + 0x20) scheduleRefreshUI];

label_0x0f0f8c: ;
    return *(arg0 + 0x20);
}

#pragma mark - @implementation TKKSUserDetailHook

@implementation TKKSUserDetailHook

// [0x0ee068..0x0ee148]
+ (id)findOrCreateCoordinatorForDetailVC:(id)findOrCreateCoordinatorForDetailVC {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8;
    if (!findOrCreateCoordinatorForDetailVC) goto label_0x0ee0e8;
    r1 = [findOrCreateCoordinatorForDetailVC class];
    r2 = hook_or_fn_0x0f1090(r1, findOrCreateCoordinatorForDetailVC);
    if (!r2) goto label_0x0ee0e8;
    r3 = [TKKSRuntime safeBoolFrom:findOrCreateCoordinatorForDetailVC selectors:@[@"isCurrentUser", @"isCurrentUserProfilePage"] defaultValue:0];
    if (r3) goto label_0x0ee0e4;
    r4 = [TKKSRuntime safeObjectFrom:findOrCreateCoordinatorForDetailVC selectors:@[@"getUserModel", @"user"]];
    if (!r4) goto label_0x0ee0fc;
    r5 = [TKKSRuntime safeBoolFrom:r4 selectors:@[@"isMe", @"isCurrentUser"] defaultValue:0];
    if (!(r5 & 1)) goto label_0x0ee0fc;

label_0x0ee0e8: ;
    return 0;
    r6 = DY_SDK_CALL(objc_getAssociatedObject, findOrCreateCoordinatorForDetailVC, g_data_0x88a598);
    if (r6) goto label_0x0ee0ec;
    r7 = [[TKKSUserDetailCoordinator alloc] initWithDetailVC:findOrCreateCoordinatorForDetailVC];
    r8 = DY_SDK_CALL(objc_setAssociatedObject, findOrCreateCoordinatorForDetailVC, g_data_0x88a598, r7, 1);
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
    if (0 hi 7) goto label_0x0ee1bc;
    if (!coordinatorForVC) goto label_0x0ee1bc;
    r1 = [coordinatorForVC class];
    r2 = hook_or_fn_0x0f1090(r1);
    if (r2) goto label_0x0ee1a8;
    r3 = [coordinatorForVC parentViewController];
    goto label_0x0ee16c;
    r4 = [self findOrCreateCoordinatorForDetailVC:r3];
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
    if (0 hi 23) goto label_0x0ee250;
    if (!coordinatorForView) goto label_0x0ee250;
    r1 = [UIViewController class];
    r2 = DY_SDK_CALL(objc_opt_isKindOfClass, coordinatorForView, r1);
    if (!(r2 & 1)) goto label_0x0ee22c;
    r3 = [self coordinatorForVC:coordinatorForView];
    if (r3) goto label_0x0ee24c;

label_0x0ee22c: ;
    r4 = [coordinatorForView nextResponder];
    goto label_0x0ee1f8;

label_0x0ee24c: ;
    return v0;

label_0x0ee250: ;
    return (id)DYVal();
}

// [0x0ee264..0x0ee2a8]
+ (BOOL)isActiveForCoordinator:(id)isActiveForCoordinator {
    DYVal r1, r2, r3;
    r1 = [TKKSUserDetailCoordinator class];
    r2 = DY_SDK_CALL(objc_opt_isKindOfClass, isActiveForCoordinator, r1, isActiveForCoordinator);
    if (!(r2 & 1)) goto label_0x0ee294;
    r3 = [isActiveForCoordinator isEnabled];
    goto label_0x0ee298;

label_0x0ee294: ;
    return 0;

label_0x0ee298: ;
    return (BOOL)DYVal();
}

// [0x0ee2a8..0x0ee308]
+ (double)reportedHeaderHeightForHeaderVC:(id)reportedHeaderHeightForHeaderVC fallback:(double)fallback {
    DYVal r1, r2, r3, r4;
    r1 = [self coordinatorForVC:reportedHeaderHeightForHeaderVC];
    if (!r1) goto label_0x0ee2f4;
    r2 = [(id)r1 isEnabled];
    if (!r2) goto label_0x0ee2f4;
    r3 = [(id)r1 setHeaderContainerVC:reportedHeaderHeightForHeaderVC];
    r4 = [(id)r1 reportedHeaderHeight];
    return reportedHeaderHeightForHeaderVC;

label_0x0ee2f4: ;
    return (double)DYVal();
}

// [0x0ee308..0x0ee37c]
+ (void)handleHeaderContainerEvent:(id)handleHeaderContainerEvent {
    DYVal r1, r2, r3, r4, r5, r6, r7;
    r1 = [self coordinatorForVC:handleHeaderContainerEvent];
    if (!r1) goto label_0x0ee36c;
    r2 = [(id)r1 setHeaderContainerVC:handleHeaderContainerEvent];
    r3 = [(id)r1 isEnabled];
    if (!r3) goto label_0x0ee36c;
    r4 = [handleHeaderContainerEvent isViewLoaded];
    if (!r4) goto label_0x0ee368;
    r5 = handleHeaderContainerEvent.view;
    r6 = hook_or_fn_0x0f0f98(r5, 1, handleHeaderContainerEvent);
    r7 = [(id)r1 scheduleRefreshUI];
    return;

label_0x0ee368: ;
label_0x0ee36c: ;
    return;
}

// [0x0ee37c..0x0ee3d8]
+ (void)handleTabListEvent:(id)handleTabListEvent scrollView:(id)scrollView {
    DYVal r1, r2, r3, r4;
    r1 = [self coordinatorForVC:handleTabListEvent];
    if (!r1) goto label_0x0ee3c4;
    r2 = [(id)r1 isEnabled];
    if (!r2) goto label_0x0ee3c4;
    r3 = [(id)r1 setTabListVC:handleTabListEvent];
    r4 = [(id)r1 syncScrollWithTabListVC:handleTabListEvent scrollView:scrollView];
    return;

label_0x0ee3c4: ;
    return;
}

// [0x0ee3d8..0x0ee49c]
+ (void)handleTabListDidScrollToIndex:(NSInteger)handleTabListDidScrollToIndex tabListVC:(id)tabListVC {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11;
    double d8 = 0.0;
    r1 = [self coordinatorForVC:tabListVC];
    if (!r1) goto label_0x0ee48c;
    r2 = [(id)r1 isEnabled];
    if (!r2) goto label_0x0ee48c;
    r3 = [(id)r1 setTabListVC:tabListVC];
    r4 = [(id)r1 pendingSelectedTabIndex];
    if (((r4 >> 63) & 1)) goto label_0x0ee440;
    r5 = DY_SDK_CALL(CACurrentMediaTime, r4, tabListVC, tabListVC);
    r6 = [(id)r1 pendingSelectedTabUntil];
    if (d8 <= handleTabListDidScrollToIndex) goto label_0x0ee440;
    r7 = [(id)r1 pendingSelectedTabIndex];
    if (handleTabListDidScrollToIndex != r7) goto label_0x0ee48c;

label_0x0ee440: ;
    r8 = [(id)r1 tabPillBar];
    r9 = [(id)r8 setSelectedIndex:handleTabListDidScrollToIndex animated:1];
    r10 = [TKKSRuntime safeObjectFrom:tabListVC selectors:@[@"selectedItemViewController"]];
    if (!r10) goto label_0x0ee488;
    r11 = [(id)r1 styleChildListViewController:r10];
    return;

label_0x0ee488: ;
label_0x0ee48c: ;
    return;
}

// [0x0ee49c..0x0ee508]
+ (void)handleSegmentViewLayout:(id)handleSegmentViewLayout {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8;
    r1 = [self coordinatorForView:handleSegmentViewLayout];
    if (!r1) goto label_0x0ee4f8;
    r2 = [(id)r1 isEnabled];
    if (!r2) goto label_0x0ee4f8;
    r3 = [(id)r1 setNativeSegmentView:handleSegmentViewLayout];
    r4 = hook_or_fn_0x0efe10(handleSegmentViewLayout, 1, handleSegmentViewLayout);
    r5 = [(id)r1 fullUserLoaded];
    if (!r5) goto label_0x0ee4f8;
    r6 = [(id)r1 didSyncSegmentAfterLoad];
    if ((r6 & 1)) goto label_0x0ee4f8;
    r7 = [(id)r1 setDidSyncSegmentAfterLoad:1];
    r8 = [(id)r1 scheduleRefreshUI];
    return;

label_0x0ee4f8: ;
    return;
}

// [0x0ee508..0x0ee59c]
+ (void)handleSegmentViewSelectedIndex:(NSInteger)handleSegmentViewSelectedIndex segmentView:(id)segmentView {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9;
    double d8 = 0.0;
    r1 = [self coordinatorForView:segmentView];
    if (!r1) goto label_0x0ee58c;
    r2 = [(id)r1 isEnabled];
    if (!r2) goto label_0x0ee58c;
    r3 = [(id)r1 setNativeSegmentView:segmentView];
    r4 = [(id)r1 pendingSelectedTabIndex];
    if (((r4 >> 63) & 1)) goto label_0x0ee570;
    r5 = DY_SDK_CALL(CACurrentMediaTime, r4, segmentView, segmentView);
    r6 = [(id)r1 pendingSelectedTabUntil];
    if (d8 <= handleSegmentViewSelectedIndex) goto label_0x0ee570;
    r7 = [(id)r1 pendingSelectedTabIndex];
    if (handleSegmentViewSelectedIndex != r7) goto label_0x0ee58c;

label_0x0ee570: ;
    r8 = [(id)r1 tabPillBar];
    r9 = [(id)r8 setSelectedIndex:handleSegmentViewSelectedIndex animated:1];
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
    r1 = [TKKSRuntime safeObjectFrom:handleSocialStatisticSectionController selectors:@[@"viewController"]];
    r2 = [self coordinatorForVC:r1];
    if (!r2) goto label_0x0ee65c;
    r3 = [(id)r2 setSocialStatisticSectionController:handleSocialStatisticSectionController];
    r4 = [TKKSRuntime safeObjectFrom:handleSocialStatisticSectionController selectors:@[@"componentDict", @"components", @"itemComponents"]];
    r5 = [NSDictionary class];
    r6 = DY_SDK_CALL(objc_opt_isKindOfClass, r4, r5, handleSocialStatisticSectionController, @[@"componentDict", @"components", @"itemComponents"]);
    if (!(r6 & 1)) goto label_0x0ee648;
    r7 = [(id)r4 allValues];
    goto label_0x0ee77c;
    r8 = [NSArray class];
    r9 = DY_SDK_CALL(objc_opt_isKindOfClass, r7, r8, handleSocialStatisticSectionController, @[@"componentDict", @"components", @"itemComponents"]);
    if (!(r9 & 1)) goto label_0x0ee778;
    goto label_0x0ee77c;
    r10 = hook_or_fn_0x0f0ec8(r7, r8, handleSocialStatisticSectionController, @[@"componentDict", @"components", @"itemComponents"]);
    r11 = [(id)r10 countByEnumeratingWithState:&local_0x60 objects:(v29 - 0xe0) count:16];
    if (!r11) goto label_0x0ee864;

label_0x0ee680: ;
    if ((*v8) == @selector(iconOnlyMode)) goto label_0x0ee694;
    r12 = DY_SDK_CALL(objc_enumerationMutation, r10);

label_0x0ee694: ;
    r13 = [v8[0] detailVC];
    if (!r13) goto label_0x0ee738;
    r14 = [v8[0] detailVC];
    r15 = [(id)r14 isViewLoaded];
    if (!r15) goto label_0x0ee730;
    r16 = [v8[0] detailVC];
    r17 = [(id)r16 view];
    r18 = [(id)r17 window];
    if (!r18) goto label_0x0ee744;
    goto label_0x0ee734;
    if ((0 + 1) < r11) goto label_0x0ee688;
    goto label_0x0ee754;

label_0x0ee744: ;
    goto label_0x0ee738;

label_0x0ee754: ;
    r19 = [@selector(iconOnlyMode) countByEnumeratingWithState:&local_0x60 objects:(v29 - 0xe0) count:16];
    if (r19) goto label_0x0ee680;
    if (v8[0]) goto label_0x0ee5f8;
    goto label_0x0ee848;

label_0x0ee778: ;
    r20 = [0 countByEnumeratingWithState:&local_0x20 objects:&local_0xa0 count:16];
    if (!r20) goto label_0x0ee834;

label_0x0ee7ac: ;
    if ((*v8) == (*v8)) goto label_0x0ee7bc;
    r21 = DY_SDK_CALL(objc_enumerationMutation, 0);

label_0x0ee7bc: ;
    r22 = [v8[0] class];
    r23 = DY_SDK_CALL(NSStringFromClass, r22);
    r24 = [(id)r23 containsString:@"Praise"];
    if (!r24) goto label_0x0ee7ec;
    r25 = [v8[0] setPraiseComponent:v8[0]];
    goto label_0x0ee81c;
    r26 = [(id)r23 containsString:@"Follow"];
    if (!r26) goto label_0x0ee800;
    r27 = [(id)r23 containsString:@"Fans"];
    if (!(r27 & 1)) goto label_0x0ee814;
    r28 = [(id)r23 containsString:@"Fans"];
    if (!r28) goto label_0x0ee81c;
    r29 = [v8[0] setFansComponent:v8[0]];
    goto label_0x0ee81c;
    r30 = [v8[0] setFollowStatComponent:v8[0]];
    if ((0 + 1) < r20) goto label_0x0ee7b0;
    r31 = [0 countByEnumeratingWithState:&local_0x20 objects:&local_0xa0 count:16];
    if (r31) goto label_0x0ee7ac;
    if ((*stack_chk_guard) != v8) goto label_0x0ee86c;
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
    r1 = [self coordinatorForView:handleSocialStatisticView];
    if (!r1) goto label_0x0ee8a0;
    r2 = [(id)r1 setSocialStatisticView:handleSocialStatisticView];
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
    r2 = [(id)r1 countByEnumeratingWithState:&local_0x10 objects:&local_0x50 count:16];
    if (!r2) goto label_0x0ee9e4;

label_0x0ee8f4: ;
    if ((*v8) == (*(*stack_chk_guard))) goto label_0x0ee904;
    r3 = DY_SDK_CALL(objc_enumerationMutation, r1);
    r4 = [(*v8)[0] detailVC];
    if (!r4) goto label_0x0ee994;
    r5 = [(*v8)[0] detailVC];
    r6 = [(id)r5 isViewLoaded];
    if (!r6) goto label_0x0ee98c;
    r7 = [(*v8)[0] detailVC];
    r8 = [(id)r7 view];
    r9 = [(id)r8 window];
    if (!r9) goto label_0x0ee994;
    goto label_0x0ee990;
    if ((0 + 1) < r2) goto label_0x0ee8f8;
    r10 = [(id)r1 countByEnumeratingWithState:&local_0x10 objects:&local_0x50 count:16];
    if (r10) goto label_0x0ee8f4;
    if (!(0 + 1)) goto label_0x0eea38;
    r11 = [(*(*stack_chk_guard)) class];
    r12 = DY_SDK_CALL(NSStringFromClass, r11, &local_0x10, &local_0x50);
    r13 = [(id)r12 containsString:@"Praise"];
    if (!r13) goto label_0x0ee9ec;
    r14 = [(0 + 1) setPraiseComponent:(*(*stack_chk_guard))];
    goto label_0x0eea30;

label_0x0ee9e4: ;
    goto label_0x0eea34;

label_0x0ee9ec: ;
    r15 = [(id)r12 containsString:@"Follow"];
    if (!r15) goto label_0x0eea0c;
    r16 = [(id)r12 containsString:@"Fans"];
    if (!(r16 & 1)) goto label_0x0eea28;

label_0x0eea0c: ;
    r17 = [(id)r12 containsString:@"Fans"];
    if (!r17) goto label_0x0eea30;
    r18 = [(id)r12 setFansComponent:(*(*stack_chk_guard))];
    goto label_0x0eea30;
    r19 = [(id)r12 setFollowStatComponent:(*(*stack_chk_guard))];
    if ((*stack_chk_guard) != v8) goto label_0x0eea4c;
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
    r1 = [TKKSRuntime safeObjectFrom:handleNavItemController selectors:@[@"searchItemView", @"moreFuncItemView"]];
    r2 = [self coordinatorForView:r1];
    if (!r2) goto label_0x0eead0;
    if (!isSearch) goto label_0x0eeb50;
    r3 = [(id)r2 setSearchItemController:handleNavItemController];
    goto label_0x0eeb54;

label_0x0eead0: ;
    r4 = [TKKSRuntime safeBoolFrom:handleNavItemController selectors:@[@"isCurrentUser"] defaultValue:0];
    if ((r4 & 1)) goto label_0x0eeb58;
    r5 = hook_or_fn_0x0f0ec8(r4, handleNavItemController, @[@"isCurrentUser"]);
    r6 = [(id)r5 countByEnumeratingWithState:&local_0x0 objects:&local_0x40 count:16];
    if (!r6) goto label_0x0eeb74;

label_0x0eeb08: ;
    if ((*v8) == (*v8)) goto label_0x0eeb1c;
    r7 = DY_SDK_CALL(objc_enumerationMutation, r5);
    if ((0 + 1) < r6) goto label_0x0eeb10;
    r8 = [(id)r5 countByEnumeratingWithState:&local_0x0 objects:&local_0x40 count:16];
    if (r8) goto label_0x0eeb08;
    if ((*v8)[0]) goto label_0x0eeac0;
    goto label_0x0eeb58;

label_0x0eeb50: ;
    r9 = [(id)v0 setMoreFuncItemController:v2];
    if ((*stack_chk_guard) != v8) goto label_0x0eeb7c;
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
    r1 = [self coordinatorForVC:handleChildPostWorkVC];
    if (!r1) goto label_0x0eebb8;
    r2 = [(id)r1 isEnabled];
    if (!r2) goto label_0x0eebb8;
    r3 = [(id)r1 styleChildListViewController:handleChildPostWorkVC];
    return;

label_0x0eebb8: ;
    return;
}

// [0x0eebc8..0x0eec1c]
+ (void)handlePostWorkCell:(id)handlePostWorkCell isHorizontal:(BOOL)isHorizontal {
    DYVal r1, r2, r3;
    r1 = [self coordinatorForView:handlePostWorkCell];
    if (!r1) goto label_0x0eec0c;
    r2 = [(id)r1 isEnabled];
    if (!r2) goto label_0x0eec0c;
    r3 = [(id)r1 polishPostWorkCell:handlePostWorkCell isHorizontal:isHorizontal];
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
    r1 = [UIView class];
    r2 = DY_SDK_CALL(objc_opt_isKindOfClass, coordinatorForExtensionObject, r1, coordinatorForExtensionObject, headerContext);
    if (!(r2 & 1)) goto label_0x0eec64;
    r3 = [self coordinatorForView:coordinatorForExtensionObject];
    if (r3) goto label_0x0eef20;

label_0x0eec64: ;
    if (!headerContext) goto label_0x0eecc8;
    r4 = [TKKSRuntime safeBoolFrom:headerContext selectors:@[@"isCurrentUser", @"isFromHomePage"] defaultValue:0];
    if ((r4 & 1)) goto label_0x0eecbc;
    r5 = [TKKSRuntime safeObjectFrom:headerContext selectors:@[@"userModel", @"user"]];
    if (!r5) goto label_0x0eecc4;
    r6 = [TKKSRuntime safeBoolFrom:r5 selectors:@[@"isMe", @"isCurrentUser"] defaultValue:0];
    if (!(r6 & 1)) goto label_0x0eecc4;

label_0x0eecbc: ;
    goto label_0x0eef20;

label_0x0eecc8: ;
    r7 = [TKKSRuntime safeObjectFrom:headerContext selectors:@[@"profileContext"]];
    if (!r7) goto label_0x0eecfc;
    goto label_0x0eed1c;

label_0x0eecfc: ;
    r8 = [TKKSRuntime safeObjectFrom:coordinatorForExtensionObject selectors:@[@"profileContext"]];
    r9 = [TKKSRuntime safeObjectFrom:headerContext selectors:@[@"userModel", @"user"]];
    r10 = [TKKSRuntime safeStringFrom:r9 selectors:@[@"userID", @"uid"]];
    r11 = hook_or_fn_0x0f0ec8(r10, r9, @[@"userID", @"uid"]);
    r12 = [(id)r11 countByEnumeratingWithState:&local_0x30 objects:&local_0x70 count:16];
    if (!r12) goto label_0x0eeee8;

label_0x0eed90: ;
    if ((*v8) == (*v8)) goto label_0x0eeda0;
    r13 = DY_SDK_CALL(objc_enumerationMutation, r11);

label_0x0eeda0: ;
    r14 = [v8[0] detailVC];
    if (!r14) goto label_0x0eeed0;
    if (!r8) goto label_0x0eedf0;
    r15 = [TKKSRuntime safeObjectFrom:r14 selectors:@[@"profileContext"]];
    if (r15 == 0) goto label_0x0eeef8;
    r16 = [(id)r10 length];
    if (!r16) goto label_0x0eee8c;
    r17 = [v8[0] lastLoadedUserID];
    r18 = [(id)r17 length];
    if (r18) goto label_0x0eee7c;
    r19 = [TKKSRuntime safeObjectFrom:r14 selectors:@[@"getUserModel", @"user"]];
    r20 = [TKKSRuntime safeStringFrom:r19 selectors:@[@"userID", @"uid"]];
    r21 = [(id)r20 isEqualToString:r10];
    if ((r21 & 1)) goto label_0x0eeef8;
    r22 = [(id)r14 isViewLoaded];
    if (!r22) goto label_0x0eeed0;
    r23 = [(id)r14 view];
    r24 = [(id)r23 window];
    if (!r24) goto label_0x0eeecc;

label_0x0eeecc: ;
    if ((0 + 1) < r12) goto label_0x0eed94;
    r25 = [(id)r11 countByEnumeratingWithState:&local_0x30 objects:&local_0x70 count:16];
    if (r25) goto label_0x0eed90;
    goto label_0x0eef08;

label_0x0eef08: ;
    if ((*stack_chk_guard) != v8) goto label_0x0eef3c;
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
    r1 = [self coordinatorForExtensionObject:handleExtensionAreaContainer headerContext:headerContext];
    if (!r1) goto label_0x0eefb8;
    r2 = [(id)r1 setNativeExtensionContainer:handleExtensionAreaContainer];
    r3 = [(id)r1 isEnabled];
    if (!r3) goto label_0x0eefb8;
    r4 = [(id)r1 scheduleRefreshUI];
    *&local_0x28 = /* weak */ r1;
    r5 = DY_SDK_CALL(dispatch_time, 0, 0x14dc9380, handleExtensionAreaContainer, headerContext);
    r6 = DY_SDK_CALL(dispatch_after, r5, dispatch_main_q, &local_0x0, headerContext);
    return;

label_0x0eefb8: ;
    return;
}

// [0x0eefc8..0x0ef018]
+ (void)handleExtensionAreaKMPHost:(id)handleExtensionAreaKMPHost headerContext:(id)headerContext {
    DYVal r1, r2, r3, r4;
    r1 = [self coordinatorForExtensionObject:handleExtensionAreaKMPHost headerContext:headerContext];
    if (!r1) goto label_0x0ef008;
    r2 = [(id)r1 setNativeExtensionPageHost:handleExtensionAreaKMPHost];
    r3 = [(id)r1 isEnabled];
    if (!r3) goto label_0x0ef008;
    r4 = [(id)r1 scheduleRefreshUI];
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
    r1 = DY_SDK_CALL(dispatch_once, 0x88b9b8, &local_0x8);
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
    r1 = [@[@"AWEUserDetailViewControllerV2", @"AWEUserDetailViewController"] countByEnumeratingWithState:&local_0x230 objects:(v29 - 0xf0) count:16];
    if (!r1) goto label_0x0ef3a8;

label_0x0ef0cc: ;

label_0x0ef10c: ;
    if ((*v8) == (*(*stack_chk_guard))) goto label_0x0ef124;
    r2 = DY_SDK_CALL(objc_enumerationMutation, @[@"AWEUserDetailViewControllerV2", @"AWEUserDetailViewController"]);

label_0x0ef124: ;
    if (!DY_SDK_CALL(NSClassFromString, v8[0])) goto label_0x0ef384;
    r3 = [TKKSRuntime hookInstanceMethod:NSClassFromString(v8[0]) selector:v3 withBlock:&local_0x1e8];
    *(&local_0x210 + 0x18) = r3;
    r4 = [TKKSRuntime hookInstanceMethod:NSClassFromString(v8[0]) selector:v3 withBlock:&local_0x1a0];
    g_data_0x0f05cc = r4;
    r5 = [TKKSRuntime hookInstanceMethod:NSClassFromString(v8[0]) selector:v3 withBlock:&local_0x158];
    *(&local_0x180 + 0x18) = r5;
    r6 = [TKKSRuntime hookInstanceMethod:NSClassFromString(v8[0]) selector:v3 withBlock:&local_0x110];
    *(&local_0x138 + 0x18) = r6;
    r7 = [TKKSRuntime hookInstanceMethod:NSClassFromString(v8[0]) selector:v3 withBlock:&local_0xc8];
    g_data_0x73daa0 = r7;
    r8 = DY_SDK_CALL(NSSelectorFromString, @"p_refreshWithUser:shouldRefreshTab:", DY_SDK_CALL(NSClassFromString, v8[0]));
    r9 = [TKKSRuntime hookInstanceMethod:NSClassFromString(v8[0]) selector:r8 withBlock:&local_0x78];
    g_data_0x73dad0 = r9;
    r10 = [TKKSRuntime hookInstanceMethod:NSClassFromString(v8[0]) selector:r8 withBlock:&local_0x30];
    *(&local_0x58 + 0x18) = r10;
    r11 = __Block_object_dispose(&local_0x58, 8, DY_SDK_CALL(NSClassFromString, v8[0]), r8);
    r12 = __Block_object_dispose(&local_0xa8, 8, DY_SDK_CALL(NSClassFromString, v8[0]), r8);
    r13 = __Block_object_dispose(&local_0xf0, 8, DY_SDK_CALL(NSClassFromString, v8[0]), r8);
    r14 = __Block_object_dispose(&local_0x138, 8, DY_SDK_CALL(NSClassFromString, v8[0]), r8);
    r15 = __Block_object_dispose(&local_0x180, 8, DY_SDK_CALL(NSClassFromString, v8[0]), r8);
    r16 = __Block_object_dispose(&local_0x1c8, 8, DY_SDK_CALL(NSClassFromString, v8[0]), r8);
    r17 = __Block_object_dispose(&local_0x210, 8, DY_SDK_CALL(NSClassFromString, v8[0]), r8);
    if ((0 + 1) < r1) goto label_0x0ef10c;
    r18 = [@[@"AWEUserDetailViewControllerV2", @"AWEUserDetailViewController"] countByEnumeratingWithState:&local_0x230 objects:(v29 - 0xf0) count:16];
    if (r18) goto label_0x0ef0cc;
    if ((*stack_chk_guard) != &local_0x58) goto label_0x0ef3bc;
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
    if (!DY_SDK_CALL(NSClassFromString, @"AWEProfileHeaderFollowAreaSectionControllerV2")) goto label_0x0ef504;
    r1 = DY_SDK_CALL(NSSelectorFromString, @"configCell:index:model:");
    r2 = [TKKSRuntime hookInstanceMethod:NSClassFromString(@"AWEProfileHeaderFollowAreaSectionControllerV2") selector:r1 withBlock:(v29 - 0xb8)];
    *((v29 - 0x88) + 0x18) = r2;
    r3 = DY_SDK_CALL(NSSelectorFromString, @"p_applyRenderModel:previousRenderModel:previousUserID:", DY_SDK_CALL(NSClassFromString, @"AWEProfileHeaderFollowAreaSectionControllerV2"), r1);
    r4 = [TKKSRuntime hookInstanceMethod:NSClassFromString(@"AWEProfileHeaderFollowAreaSectionControllerV2") selector:r3 withBlock:&local_0xe8];
    *((v29 - 0xd8) + 0x18) = r4;
    r5 = __Block_object_dispose((v29 - 0xd8), 8, DY_SDK_CALL(NSClassFromString, @"AWEProfileHeaderFollowAreaSectionControllerV2"), r3);
    r6 = __Block_object_dispose((v29 - 0x88), 8, DY_SDK_CALL(NSClassFromString, @"AWEProfileHeaderFollowAreaSectionControllerV2"), r3);

label_0x0ef504: ;
    if (!DY_SDK_CALL(NSClassFromString, @"AWEProfileHeaderFollowAreaViewV2")) goto label_0x0ef574;
    r7 = DY_SDK_CALL(NSSelectorFromString, @"renderWithRenderModel:animated:");
    r8 = [TKKSRuntime hookInstanceMethod:NSClassFromString(@"AWEProfileHeaderFollowAreaViewV2") selector:r7 withBlock:&local_0xb8];
    *((v29 - 0x88) + 0x18) = r8;
    r9 = __Block_object_dispose((v29 - 0x88), 8, DY_SDK_CALL(NSClassFromString, @"AWEProfileHeaderFollowAreaViewV2"), r7);

label_0x0ef574: ;
    if (!DY_SDK_CALL(NSClassFromString, @"AWEProfileHeaderAgeAndLocationCollectionViewCell")) goto label_0x0ef62c;
    r10 = DY_SDK_CALL(NSSelectorFromString, @"configWithHeaderContext:");
    r11 = [TKKSRuntime hookInstanceMethod:NSClassFromString(@"AWEProfileHeaderAgeAndLocationCollectionViewCell") selector:r10 withBlock:&local_0x88];
    *((v29 - 0x88) + 0x18) = r11;
    r12 = [TKKSRuntime hookInstanceMethod:NSClassFromString(@"AWEProfileHeaderAgeAndLocationCollectionViewCell") selector:@selector(layoutSubviews) withBlock:&local_0x60];
    *((v29 - 0xd8) + 0x18) = r12;
    r13 = __Block_object_dispose((v29 - 0xd8), 8, DY_SDK_CALL(NSClassFromString, @"AWEProfileHeaderAgeAndLocationCollectionViewCell"), @selector(layoutSubviews));
    r14 = __Block_object_dispose((v29 - 0x88), 8, DY_SDK_CALL(NSClassFromString, @"AWEProfileHeaderAgeAndLocationCollectionViewCell"), @selector(layoutSubviews));

label_0x0ef62c: ;
    if (!DY_SDK_CALL(NSClassFromString, @"AWEProfileAvatarSectionControllerV2")) goto label_0x0ef690;
    r15 = DY_SDK_CALL(NSSelectorFromString, @"configCell:index:model:");
    r16 = [TKKSRuntime hookInstanceMethod:NSClassFromString(@"AWEProfileAvatarSectionControllerV2") selector:r15 withBlock:&local_0x30];
    *((v29 - 0x88) + 0x18) = r16;
    r17 = __Block_object_dispose((v29 - 0x88), 8, DY_SDK_CALL(NSClassFromString, @"AWEProfileAvatarSectionControllerV2"), r15);

label_0x0ef690: ;
    if (!DY_SDK_CALL(NSClassFromString, @"AWEProfileAvatarCollectionViewCellV2")) goto label_0x0ef6ec;
    r18 = [TKKSRuntime hookInstanceMethod:NSClassFromString(@"AWEProfileAvatarCollectionViewCellV2") selector:@selector(layoutSubviews) withBlock:&local_0x8];
    *((v29 - 0x88) + 0x18) = r18;
    r19 = __Block_object_dispose((v29 - 0x88), 8, DY_SDK_CALL(NSClassFromString, @"AWEProfileAvatarCollectionViewCellV2"), @selector(layoutSubviews));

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
    if (!DY_SDK_CALL(NSClassFromString, @"AWEProfileNavBackItemController")) goto label_0x0ef7c4;
    r1 = DY_SDK_CALL(NSSelectorFromString, @"navigationItemView");
    r2 = [TKKSRuntime hookInstanceMethod:NSClassFromString(@"AWEProfileNavBackItemController") selector:r1 withBlock:(v29 - 0xb8)];
    *((v29 - 0x88) + 0x18) = r2;
    r3 = __Block_object_dispose((v29 - 0x88), 8, DY_SDK_CALL(NSClassFromString, @"AWEProfileNavBackItemController"), r1);

label_0x0ef7c4: ;
    if (!DY_SDK_CALL(NSClassFromString, @"AWEProfileNavigationPlatformV2ContainerView")) goto label_0x0ef828;
    r4 = [TKKSRuntime hookInstanceMethod:NSClassFromString(@"AWEProfileNavigationPlatformV2ContainerView") selector:@selector(layoutSubviews) withBlock:(v29 - 0xe0)];
    *((v29 - 0x88) + 0x18) = r4;
    r5 = __Block_object_dispose((v29 - 0x88), 8, DY_SDK_CALL(NSClassFromString, @"AWEProfileNavigationPlatformV2ContainerView"), @selector(layoutSubviews));

label_0x0ef828: ;
    if (!DY_SDK_CALL(NSClassFromString, @"AWEProfileBannerBGCoverView")) goto label_0x0ef98c;
    r6 = DY_SDK_CALL(NSSelectorFromString, @"configWithURLList:lightColorList:darkColorList:");
    r7 = [TKKSRuntime hookInstanceMethod:NSClassFromString(@"AWEProfileBannerBGCoverView") selector:r6 withBlock:&local_0x110];
    *((v29 - 0x88) + 0x18) = r7;
    r8 = DY_SDK_CALL(NSSelectorFromString, @"configWithCoverList:", DY_SDK_CALL(NSClassFromString, @"AWEProfileBannerBGCoverView"), r6);
    r9 = [TKKSRuntime hookInstanceMethod:NSClassFromString(@"AWEProfileBannerBGCoverView") selector:r8 withBlock:&local_0xc0];
    *(&local_0xf0 + 0x18) = r9;
    r10 = DY_SDK_CALL(NSSelectorFromString, @"configWithImage:", DY_SDK_CALL(NSClassFromString, @"AWEProfileBannerBGCoverView"), r8);
    r11 = [TKKSRuntime hookInstanceMethod:NSClassFromString(@"AWEProfileBannerBGCoverView") selector:r10 withBlock:&local_0x70];
    *(&local_0xa0 + 0x18) = r11;
    r12 = [TKKSRuntime hookInstanceMethod:NSClassFromString(@"AWEProfileBannerBGCoverView") selector:@selector(layoutSubviews) withBlock:&local_0x28];
    *(&local_0x50 + 0x18) = r12;
    r13 = __Block_object_dispose(&local_0x50, 8, DY_SDK_CALL(NSClassFromString, @"AWEProfileBannerBGCoverView"), @selector(layoutSubviews));
    r14 = __Block_object_dispose(&local_0xa0, 8, DY_SDK_CALL(NSClassFromString, @"AWEProfileBannerBGCoverView"), @selector(layoutSubviews));
    r15 = __Block_object_dispose(&local_0xf0, 8, DY_SDK_CALL(NSClassFromString, @"AWEProfileBannerBGCoverView"), @selector(layoutSubviews));
    r16 = __Block_object_dispose((v29 - 0x88), 8, DY_SDK_CALL(NSClassFromString, @"AWEProfileBannerBGCoverView"), @selector(layoutSubviews));

label_0x0ef98c: ;
    if (!DY_SDK_CALL(NSClassFromString, @"AWEProfileMixCollectionViewCell")) goto label_0x0ef9e8;
    r17 = [TKKSRuntime hookInstanceMethod:NSClassFromString(@"AWEProfileMixCollectionViewCell") selector:@selector(layoutSubviews) withBlock:&local_0x0];
    *((v29 - 0x88) + 0x18) = r17;
    r18 = __Block_object_dispose((v29 - 0x88), 8, DY_SDK_CALL(NSClassFromString, @"AWEProfileMixCollectionViewCell"), @selector(layoutSubviews));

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
