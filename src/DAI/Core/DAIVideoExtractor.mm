// ============================================================================
//  DAIVideoExtractor.mm
//  Subsystem : DAI / Core
//  Hierarchy : DAIVideoExtractor : NSObject
//  Layout    : Binary Class @ 0x888f18 | Instance Size: 8 bytes
//  Members   : 0 ivars, 0 properties, 3 methods, 54 helper/hook funcs
//  Pref Keys : DYInsExtra_JokerAutoRestore, DYInsExtra_JokerEnabled, DYInsExtra_JokerPickTarget, DYInsExtra_JokerPullRestore, DYInsExtra_JokerRestoreNow, DYInsExtra_LiveGiftRareVault, DYInsExtra_LiveGiftReset, DYInsExtra_LiveGiftSyncRank (+4 more)
//  Class Refs: DAIAutoSpark, DAIConfig, DAIConfirmGuard, DAIJokerProfile, DAILiveLocalGift, DAIMiniAppAdSkip, DAIRecallGuard, DAITheme (+7 more)
// ============================================================================

#import "DYinsHeaders.h"
#import "HostAppHeaders.h"

#pragma mark - Associated Static Helpers, Block Callbacks & Hook Replacements

// [0x1d30d4..0x1d30ec]
DYVal hook_or_fn_0x1d30d4(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    *(arg0[0x28][0x8] + 0x18) = arg0[0x28][0x8][0x18];
    return (arg0[0x20][0x10])(arg0[0x20], arg0[0x20][0x10], arg2, arg3);
}

// [0x1d30ec..0x1d319c] // Refs: UIView
DYVal hook_or_fn_0x1d30ec(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5;
    DYVal local_0x0, local_0x30;
    DYVal v5, v6;
    if (!arg0[0x38][0x8][0x28]) goto label_0x1d311c;
    r1 = DYMsg(arg0[0x38][0x8][0x28], @selector(invalidate));
    *(arg0[0x38][0x8] + 0x28) = 0;

label_0x1d311c: ;
    r2 = DYMsg(arg0[0x20], @selector(view));
    r3 = DYMsg(r2, @selector(setUserInteractionEnabled:), 0);
    r4 = DYMsg(objc_getClass("UIView"), @selector(animateWithDuration:delay:options:animations:completion:), 0, &local_0x30, &local_0x0, v5, v6);
    return arg1;
    r5 = __Unwind_Resume(arg1, (arg0 + 0x40), 0, &local_0x30);
    return (DYVal)DYVal();
}

// [0x1d319c..0x1d31a4]
DYVal hook_or_fn_0x1d319c(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal v8;
    return (v8[0x10])(v8, arg1, v8[0x10], arg3);
}

// [0x1d31a4..0x1d31ac]
DYVal hook_or_fn_0x1d31a4(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal v8;
    return (v8[0x10])(v8, arg1, v8[0x10], arg3);
}

// [0x1d31ac..0x1d31f4]
DYVal hook_or_fn_0x1d31ac(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1;
    *(arg0[0x28][0x8] + 0x18) = (arg0[0x28][0x8][0x18] - 1);
    if (arg0[0x28][0x8][0x18] > 0) goto label_0x1d31e8;
    *(arg0[0x28][0x8] + 0x18) = 0;
    r1 = DYMsg(arg1, @selector(invalidate));
    *(arg0[0x30][0x8] + 0x28) = 0;
    return (arg0[0x20][0x10])(arg0[0x20], arg0[0x20][0x10], arg2, arg3);

label_0x1d31e8: ;
    return (DYVal)DYVal();
}

// [0x1d31f4..0x1d3278] // Refs: UIView
DYVal hook_or_fn_0x1d31f4(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1;
    DYVal local_0x0;
    DYVal v5, v6, v7;
    r1 = DYMsg(objc_getClass("UIView"), @selector(animateWithDuration:delay:usingSpringWithDamping:initialSpringVelocity:options:animations:completion:), arg2, &local_0x0, 0, v5, v6, v7, 0x5c0000);
    return arg0[0x20];
}

// [0x1d3278..0x1d32a4]
DYVal hook_or_fn_0x1d3278(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3;
    DYVal local_0x0;
    r1 = DYMsg(arg0[0x20], @selector(setAlpha:), 1);
    r2 = DYMsg(arg0[0x28], @selector(setAlpha:), 1);
    r3 = DYMsg(arg0[0x28], @selector(setTransform:), &local_0x0);
    return r3;
}

// [0x1d32a4..0x1d32c4]
DYVal hook_or_fn_0x1d32a4(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2;
    r1 = __Block_object_assign((arg0 + 0x20), arg1[0x20], 7, arg3);
    r2 = __Block_object_assign((arg0 + 0x28), arg1[0x28], 8, arg3);
    return __Block_object_assign((arg0 + 0x30), arg1[0x30], 8, arg3);
}

// [0x1d32c4..0x1d32ec]
DYVal hook_or_fn_0x1d32c4(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1;
    r1 = __Block_object_assign((arg0 + 0x38), arg1[0x38], 8, arg3);
    return DYCallSDK(objc_copyWeak, (arg0 + 0x40), (arg1 + 0x40), 8, arg3);
}

// [0x1d32ec..0x1d3314]
DYVal hook_or_fn_0x1d32ec(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1;
    r1 = __Block_object_dispose(arg0[0x38], 8, arg2, arg3);
    return arg0[0x20];
}

// [0x1d3314..0x1d3348]
DYVal hook_or_fn_0x1d3314(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4;
    DYVal local_0x0;
    r1 = DYMsg(arg0[0x20], @selector(setAlpha:), 0.0);
    r2 = DYMsg(arg0[0x28], @selector(setAlpha:), 0.0);
    r3 = DYCallSDK(CGAffineTransformMakeScale, r2, arg1, arg2, arg3);
    r4 = DYMsg(arg0[0x28], @selector(setTransform:), &local_0x0);
    return r4;
}

// [0x1d3348..0x1d3370]
DYVal hook_or_fn_0x1d3348(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1;
    r1 = DYMsg(*(arg0 + 0x28), @selector(dismissViewControllerAnimated:completion:), 0, arg0[0x20]);
    return *(arg0 + 0x28);
}

// [0x1d3370..0x1d33a0]
DYVal hook_or_fn_0x1d3370(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2;
    r1 = __Block_object_assign((arg0 + 0x28), arg1[0x28], 8, arg3);
    r2 = __Block_object_assign((arg0 + 0x30), arg1[0x30], 8, arg3);
    return DYCallSDK(objc_copyWeak, (arg0 + 0x48), (arg1 + 0x48), 8, arg3);
}

// [0x1d33a0..0x1d33cc]
DYVal hook_or_fn_0x1d33a0(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2;
    r1 = __Block_object_dispose(arg0[0x30], 8, arg2, arg3);
    r2 = __Block_object_dispose(arg0[0x28], 8, arg2, arg3);
    return arg0[0x20];
}

// [0x1d33cc..0x1d34ac]
DYVal hook_or_fn_0x1d33cc(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8;
    DYVal v0;
    r1 = DYMsg(*(arg0 + 0x20), @selector(navigationController));
    if (!r1) goto label_0x1d3468;
    r2 = DYMsg(*(arg0 + 0x20), @selector(navigationController));
    r3 = DYMsg(r2, @selector(viewControllers));
    r4 = DYMsg(r3, @selector(count));
    if (r4 < 2) goto label_0x1d346c;
    r5 = DYMsg(*(arg0 + 0x20), @selector(navigationController));
    r6 = DYMsg(r5, @selector(popViewControllerAnimated:), 1);
    goto label_0x1d3498;
    r7 = DYMsg(*(*(arg0 + 0x20) + 0x20), @selector(presentingViewController));
    if (!r7) goto label_0x1d34a4;
    r8 = DYMsg(*(*(arg0 + 0x20) + 0x20), @selector(dismissViewControllerAnimated:completion:), 1, 0);

label_0x1d3498: ;
    return *(*(arg0 + 0x20) + 0x20);

label_0x1d34a4: ;
    return v0;

label_0x1d3468: ;
label_0x1d346c: ;
    return (DYVal)DYVal();
}

// [0x1d38f4..0x1d3a9c] // Refs: UINavigationController, UITabBarController
DYVal hook_or_fn_0x1d38f4(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12, r13, r14, r15, r16;
    DYVal r17, r18, r19, r20, r21, r22, r23, r24;
    DYVal local_0x0, local_0x40;
    DYVal stack_chk_guard, v30, v8;
    if (!arg0) goto label_0x1d3a7c;
    r1 = DYMsg(arg0, @selector(presentedViewController));
    if (!r1) goto label_0x1d3970;
    r2 = DYMsg(arg0, @selector(presentedViewController));
    r3 = DYMsg(r2, @selector(isBeingDismissed));
    if ((r3 & 1)) goto label_0x1d3970;
    r4 = DYMsg(arg0, @selector(presentedViewController));
    r5 = hook_or_fn_0x1d38f4(r4, arg1, arg2, v30);

label_0x1d3970: ;
    r6 = DYMsg(objc_getClass("UITabBarController"), @selector(class));
    r7 = DYCallSDK(objc_opt_isKindOfClass, arg0, r6);
    if (!(r7 & 1)) goto label_0x1d3998;
    r8 = DYMsg(arg0, @selector(selectedViewController));
    goto label_0x1d39bc;

label_0x1d3998: ;
    r9 = DYMsg(objc_getClass("UINavigationController"), @selector(class));
    r10 = DYCallSDK(objc_opt_isKindOfClass, arg0, r9);
    if (!(r10 & 1)) goto label_0x1d39cc;
    r11 = DYMsg(arg0, @selector(topViewController));

label_0x1d39bc: ;
    r12 = hook_or_fn_0x1d38f4(arg1, arg2);
    r13 = DYMsg(arg0, @selector(childViewControllers));
    r14 = DYMsg(r13, @selector(countByEnumeratingWithState:objects:count:), &local_0x0, &local_0x40, 16);
    if (!r14) goto label_0x1d3a4c;

label_0x1d39ec: ;
    if ((*DYVal(v8)) == (*DYVal(v8))) goto label_0x1d39fc;
    r15 = DYCallSDK(objc_enumerationMutation, r13);
    r16 = DYMsg((*DYVal(v8))[0], @selector(isViewLoaded));
    if (!r16) goto label_0x1d3a38;
    r17 = DYMsg((*DYVal(v8))[0], @selector(view));
    r18 = hook_or_fn_0x1d3d70(r17, arg1);
    if (!r18) goto label_0x1d3a38;
    r19 = hook_or_fn_0x1d38f4((*DYVal(v8))[0], arg1, arg2);
    if ((0 + 1) < r14) goto label_0x1d39f0;
    r20 = DYMsg(r13, @selector(countByEnumeratingWithState:objects:count:), &local_0x0, &local_0x40, 16);
    if (r20) goto label_0x1d39ec;
    r21 = DYMsg(arg0, @selector(isViewLoaded));
    if (!r21) goto label_0x1d3a7c;
    r22 = DYMsg(arg0, @selector(view));
    r23 = hook_or_fn_0x1d3d70(r22, arg1, &local_0x0, &local_0x40);
    if (!r23) goto label_0x1d3a7c;
    r24 = DYMsg(arg2, @selector(addObject:), arg0);
    if (stack_chk_guard != (*DYVal(v8))) goto label_0x1d3a98;
    return arg0;

label_0x1d3a98: ;

label_0x1d39cc: ;
label_0x1d39f0: ;
label_0x1d39fc: ;
label_0x1d3a38: ;
label_0x1d3a4c: ;
label_0x1d3a7c: ;
    return (DYVal)DYVal();
}

// [0x1d3a9c..0x1d3c14]
DYVal hook_or_fn_0x1d3a9c(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11;
    DYVal local_0x0, local_0x40, local_0x88;
    DYVal stack_chk_guard, v29, v30, v8;
    if (!arg0) goto label_0x1d3adc;
    if (arg1 > 4) goto label_0x1d3adc;
    r1 = hook_or_fn_0x1d3c14(arg0, arg1, v30, arg3);
    if (!r1) goto label_0x1d3af4;
    if (stack_chk_guard != stack_chk_guard) goto label_0x1d3c10;
    return arg0;
    r2 = DYMsg(@[@"currentAwemeModel", @"awemeModel", @"currentPlayModel", @"currPlaybackModel", @"currentModel", @"model", @"aweme", @"itemModel"], @selector(countByEnumeratingWithState:objects:count:), &local_0x40, (v29 - 0xd8), 16);
    if (!r2) goto label_0x1d3b6c;

label_0x1d3b18: ;
    if ((*DYVal(v8)) == (*stack_chk_guard)) goto label_0x1d3b28;
    r3 = DYCallSDK(objc_enumerationMutation, @[@"currentAwemeModel", @"awemeModel", @"currentPlayModel", @"currPlaybackModel", @"currentModel", @"model", @"aweme", @"itemModel"]);

label_0x1d3b28: ;
    r4 = hook_or_fn_0x1d3d00(arg0, v8[0]);
    if (!r4) goto label_0x1d3b50;
    r5 = hook_or_fn_0x1d3c14(r4, v8[0]);
    if ((r5 & 1)) goto label_0x1d3adc;
    if ((0 + 1) < r2) goto label_0x1d3b1c;
    r6 = DYMsg(@[@"currentAwemeModel", @"awemeModel", @"currentPlayModel", @"currPlaybackModel", @"currentModel", @"model", @"aweme", @"itemModel"], @selector(countByEnumeratingWithState:objects:count:), &local_0x40, (v29 - 0xd8), 16);
    if (r6) goto label_0x1d3b18;
    r7 = DYMsg(@[@"currentCell", @"currentFeedCell", @"currentPlayVideoViewController", @"playVideoViewController", @"interactionController", @"currentViewController", @"selectedViewController", @"topViewController"], @selector(countByEnumeratingWithState:objects:count:), &local_0x0, &local_0x88, 16);
    if (!r7) goto label_0x1d3c08;

label_0x1d3b8c: ;
    if ((*DYVal(v8)) == (*DYVal(v8))) goto label_0x1d3b9c;
    r8 = DYCallSDK(objc_enumerationMutation, @[@"currentCell", @"currentFeedCell", @"currentPlayVideoViewController", @"playVideoViewController", @"interactionController", @"currentViewController", @"selectedViewController", @"topViewController"]);
    r9 = hook_or_fn_0x1d3d00(arg0, (*DYVal(v8))[0]);
    if (r9 != 0) goto label_0x1d3bc0;
    goto label_0x1d3bf0;

label_0x1d3bc0: ;
    r10 = hook_or_fn_0x1d3a9c(r9, (arg1 + 1));
    if (!r10) goto label_0x1d3be4;
    if (r10) goto label_0x1d3adc;
    if ((0 + 1) < r7) goto label_0x1d3b90;
    r11 = DYMsg(@[@"currentCell", @"currentFeedCell", @"currentPlayVideoViewController", @"playVideoViewController", @"interactionController", @"currentViewController", @"selectedViewController", @"topViewController"], @selector(countByEnumeratingWithState:objects:count:), &local_0x0, &local_0x88, 16);
    if (r11) goto label_0x1d3b8c;

label_0x1d3c08: ;
    goto label_0x1d3adc;

label_0x1d3c10: ;

label_0x1d3adc: ;
label_0x1d3af4: ;
label_0x1d3b1c: ;
label_0x1d3b50: ;
label_0x1d3b6c: ;
label_0x1d3b90: ;
label_0x1d3b9c: ;
label_0x1d3be4: ;
label_0x1d3bf0: ;
    return (DYVal)DYVal();
}

// [0x1d3c14..0x1d3d00]
DYVal hook_or_fn_0x1d3c14(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12, r13, r14, r15, r16;
    r1 = DYMsg(arg0, @selector(class));
    r2 = DYCallSDK(NSStringFromClass, r1, arg1, arg2, arg3);
    r3 = DYMsg(r2, @selector(containsString:), @"AwemeModel");
    if ((r3 & 1)) goto label_0x1d3c5c;
    r4 = DYMsg(r2, @selector(containsString:), @"FeedItem");
    if (!(r4 & 1)) goto label_0x1d3c64;

label_0x1d3c5c: ;
    goto label_0x1d3cec;

label_0x1d3c64: ;
    r5 = DYCallSDK(NSSelectorFromString, @"descriptionString");
    r6 = DYCallSDK(objc_opt_respondsToSelector, arg0, r5);
    if ((r6 & 1)) goto label_0x1d3c8c;
    r7 = DYCallSDK(NSSelectorFromString, @"desc", r5);
    r8 = DYCallSDK(objc_opt_respondsToSelector, arg0, r7);
    if (!(r8 & 1)) goto label_0x1d3c94;

label_0x1d3c8c: ;
    goto label_0x1d3ca8;

label_0x1d3c94: ;
    r9 = DYCallSDK(NSSelectorFromString, @"itemTitle");
    r10 = DYCallSDK(objc_opt_respondsToSelector, arg0, r9);

label_0x1d3ca8: ;
    r11 = DYCallSDK(NSSelectorFromString, @"video");
    r12 = DYCallSDK(objc_opt_respondsToSelector, arg0, r11);
    if ((r12 & 1)) goto label_0x1d3cd0;
    r13 = DYCallSDK(NSSelectorFromString, @"awemeID", r11);
    r14 = DYCallSDK(objc_opt_respondsToSelector, arg0, r13);
    if (!(r14 & 1)) goto label_0x1d3cd8;

label_0x1d3cd0: ;
    goto label_0x1d3ce8;

label_0x1d3cd8: ;
    r15 = DYCallSDK(NSSelectorFromString, @"itemID");
    r16 = DYCallSDK(objc_opt_respondsToSelector, arg0, r15);

label_0x1d3ce8: ;
    return arg0;

label_0x1d3cec: ;
    return (DYVal)DYVal();
}

// [0x1d3d00..0x1d3d70]
DYVal hook_or_fn_0x1d3d00(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6, r7;
    r1 = DYMsg(arg1, @selector(length));
    if (!r1) goto label_0x1d3d54;
    r2 = DYCallSDK(NSSelectorFromString, arg1, arg1, arg2, arg3);
    r3 = DYCallSDK(objc_opt_respondsToSelector, arg0, r2, arg2, arg3);
    if (!(r3 & 1)) goto label_0x1d3d54;
    r4 = DYMsg(arg0, @selector(valueForKey:), arg1);
    goto label_0x1d3d58;
    if (r2 != 1) goto label_0x1d3d6c;
    r5 = DYCallSDK(objc_begin_catch, r4, r2, arg1, arg3);
    r6 = DYCallSDK(objc_end_catch, r5, r2, arg1, arg3);

label_0x1d3d54: ;
    return 0;

label_0x1d3d6c: ;
    r7 = __Unwind_Resume();

label_0x1d3d58: ;
    return (DYVal)DYVal();
}

// [0x1d3d70..0x1d3e20]
DYVal hook_or_fn_0x1d3d70(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10;
    DYVal v3;
    double d0 = 0.0;
    if (!arg0) goto label_0x1d3dac;
    r1 = DYMsg(arg0, @selector(isHidden));
    if ((r1 & 1)) goto label_0x1d3dac;
    r2 = DYMsg(arg0, @selector(alpha));
    if (d0 <= 0.05) goto label_0x1d3dc4;

label_0x1d3dac: ;
    return 0;

label_0x1d3dc4: ;
    r3 = DYMsg(arg0, @selector(window));
    if (!r3) goto label_0x1d3db0;
    r4 = DYMsg(arg0, @selector(bounds));
    r5 = DYMsg(arg0, @selector(convertRect:toView:), arg1, v3);
    r6 = DYMsg(arg1, @selector(bounds));
    r7 = DYCallSDK(CGRectGetMidX, r6, arg1);
    r8 = DYMsg(arg1, @selector(bounds));
    r9 = DYCallSDK(CGRectGetMidY, r8, arg1);
    r10 = DYCallSDK(CGRectContainsPoint, r9, arg1);
    goto label_0x1d3db0;

label_0x1d3db0: ;
    return (DYVal)DYVal();
}

// [0x1d4108..0x1d4134] // GlobalBlock struct @ 0x741318
DYVal __global_block_invoke_0x1d4108(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1;
    r1 = DYCallSDK(dispatch_time, 0, 0x59682f00, arg2, arg3);
    return DYCallSDK(dispatch_after, r1, dispatch_main_q, __global_block_0x1d4134, arg3);
}

// [0x1d4134..0x1d4180] // GlobalBlock struct @ 0x741338 | Refs: DAIAutoSpark, DAIVideoExtractor
DYVal __global_block_invoke_0x1d4134(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2;
    DYVal v0;
    r1 = hook_or_fn_0x3812a4(arg0, arg1, arg2, arg3);
    if (!r1) goto label_0x1d4178;
    r2 = DYMsg(objc_getClass("DAIVideoExtractor"), @selector(activeKeyWindow));
    if (!r2) goto label_0x1d4178;
    return DYMsg(objc_getClass("DAIAutoSpark"), @selector(checkOnAppActive));

label_0x1d4178: ;
    return v0;
}

// [0x1d4180..0x1d4204] // GlobalBlock struct @ 0x741238
DYVal __global_block_invoke_0x1d4180(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYins_GatedRunModuleBlock("DAIJokerProfile", __global_block_0x1d4240);
    DYins_GatedRunModuleBlock("DAIRecallGuard", __global_block_0x1d4234);
    DYins_GatedRunModuleBlock("DAILiveLocalGift", __global_block_0x1d4228);
    DYins_GatedRunModuleBlock("DAIConfirmGuard", __global_block_0x1d421c);
    DYins_GatedRunModuleBlock("DAIAutoSpark", __global_block_0x1d4210);
    return DYins_GatedRunModuleBlock("DAIMiniAppAdSkip", __global_block_0x1d4204, arg2, arg3);
}

// [0x1d4204..0x1d4210] // GlobalBlock struct @ 0x7412f8 | Refs: DAIMiniAppAdSkip
DYVal __global_block_invoke_0x1d4204(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    return DYMsg(objc_getClass("DAIMiniAppAdSkip"), @selector(installIfEnabled));
}

// [0x1d4210..0x1d421c] // GlobalBlock struct @ 0x7412d8 | Refs: DAIAutoSpark
DYVal __global_block_invoke_0x1d4210(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    return DYMsg(objc_getClass("DAIAutoSpark"), @selector(installIMContextCapture));
}

// [0x1d421c..0x1d4228] // GlobalBlock struct @ 0x7412b8 | Refs: DAIConfirmGuard
DYVal __global_block_invoke_0x1d421c(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    return DYMsg(objc_getClass("DAIConfirmGuard"), @selector(installIfNeeded));
}

// [0x1d4228..0x1d4234] // GlobalBlock struct @ 0x741298 | Refs: DAILiveLocalGift
DYVal __global_block_invoke_0x1d4228(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    return DYMsg(objc_getClass("DAILiveLocalGift"), @selector(installIfEnabled));
}

// [0x1d4234..0x1d4240] // GlobalBlock struct @ 0x741278 | Refs: DAIRecallGuard
DYVal __global_block_invoke_0x1d4234(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    return DYMsg(objc_getClass("DAIRecallGuard"), @selector(installIfEnabled));
}

// [0x1d4240..0x1d424c] // GlobalBlock struct @ 0x741258 | Refs: DAIJokerProfile
DYVal __global_block_invoke_0x1d4240(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    return DYMsg(objc_getClass("DAIJokerProfile"), @selector(install));
}

// [0x1d424c..0x1d4260] // GlobalBlock struct @ 0x741218 | Keys: DYInsExtra_MiniAppAdSkipToast
DYVal __global_block_invoke_0x1d424c(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    return DKMakeSwitchSettingItem(@"DYInsExtra_MiniAppAdSkipToast", @"秒过成功顶部轻提示", 0, arg3);
}

// [0x1d4260..0x1d427c] // GlobalBlock struct @ 0x7411f8 | Keys: DYInsExtra_MiniAppAdSkipMode
DYVal __global_block_invoke_0x1d4260(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    return hook_or_fn_0x4c37e0(@"DYInsExtra_MiniAppAdSkipMode", @"小程序广告跳过模式", @[@"稳健秒过", @"极速直过"], arg3);
}

// [0x1d427c..0x1d42d0] // GlobalBlock struct @ 0x7411b8 | Keys: DYInsExtra_MiniAppAdSkipEnabled
DYVal __global_block_invoke_0x1d427c(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2;
    r1 = DKMakeSwitchSettingItem(@"DYInsExtra_MiniAppAdSkipEnabled", @"秒过小程序激励视频", 0, arg3);
    r2 = DKSettingsAttachOnChangeBlock(r1, __global_block_0x1d42d0, 0, arg3);
    return r1;
}

// [0x1d42d0..0x1d430c] // GlobalBlock struct @ 0x7411d8 | Refs: DAIConfig, DAIMiniAppAdSkip
DYVal __global_block_invoke_0x1d42d0(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3;
    r1 = DYMsg(objc_getClass("DAIConfig"), @selector(shared));
    r2 = DYMsg(r1, @selector(miniAppAdSkipEnabled));
    if (!r2) goto label_0x1d4304;
    r3 = DYMsg(objc_getClass("DAIMiniAppAdSkip"), @selector(installIfEnabled));

label_0x1d4304: ;
    return hook_or_fn_0x4b5278();
}

// [0x1d430c..0x1d4360] // GlobalBlock struct @ 0x741178 | Keys: DYInsExtra_JokerRestoreNow
DYVal __global_block_invoke_0x1d430c(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2;
    r1 = hook_or_fn_0x4c2740(@"DYInsExtra_JokerRestoreNow", @"退出伪装并恢复原主页", @"", __global_block_0x1d4360);
    r2 = hook_or_fn_0x4c3218(r1, @"退出伪装并恢复原主页", @"", __global_block_0x1d4360);
    return r1;
}

// [0x1d4360..0x1d4380] // GlobalBlock struct @ 0x741198 | Refs: DAIJokerProfile
DYVal __global_block_invoke_0x1d4360(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1;
    r1 = DYMsg(objc_getClass("DAIJokerProfile"), @selector(restoreOriginalProfileWithToast:), 1);
    return hook_or_fn_0x4b5278(r1, arg1, 1, arg3);
}

// [0x1d4380..0x1d43dc] // GlobalBlock struct @ 0x7410f8 | Keys: DYInsExtra_JokerPickTarget
DYVal __global_block_invoke_0x1d4380(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2;
    r1 = hook_or_fn_0x4c2740(@"DYInsExtra_JokerPickTarget", @"选择伪装目标", @"", __global_block_0x1d4420);
    r2 = hook_or_fn_0x4c3128(r1, __global_block_0x1d43dc, @"", __global_block_0x1d4420);
    return r1;
}

// [0x1d43dc..0x1d4420] // GlobalBlock struct @ 0x741158 | Refs: DAIJokerProfile
DYVal __global_block_invoke_0x1d43dc(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2;
    r1 = DYMsg(objc_getClass("DAIJokerProfile"), @selector(activeTargetSummary));
    r2 = DYMsg(r1, @selector(length));
    return ((r2 == 0) ? DYVal(@"输入抖音号/链接" ) : DYVal(r1));
}

// [0x1d4420..0x1d4464] // GlobalBlock struct @ 0x741118 | Refs: DAIJokerProfile
DYVal __global_block_invoke_0x1d4420(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3;
    r1 = hook_or_fn_0x3812a4(arg2, arg1, arg2, arg3);
    if (!(r1 & 1)) goto label_0x1d4454;
    r2 = DYMsg(objc_getClass("DAIJokerProfile"), @selector(promptTargetInputFromViewController:onActivated:), arg2, __global_block_0x1d44a8);
    goto label_0x1d4458;
    r3 = hook_or_fn_0x1d4464(arg2, @"请先完成授权", @"请先在「授权与数据 → 插件授权状态」完成授权。", __global_block_0x1d44a8);

label_0x1d4458: ;
    return arg2;

label_0x1d4454: ;
    return (DYVal)DYVal();
}

// [0x1d4464..0x1d44a8] // Refs: DAITheme
DYVal hook_or_fn_0x1d4464(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1;
    DYVal v0, v9;
    if (!arg0) goto label_0x1d44a4;
    r1 = DYMsg(objc_getClass("DAITheme"), @selector(presentInsDialogFromViewController:symbolName:title:message:primaryButtonTitle:secondaryButtonTitle:onPrimary:onSecondary:), arg0, @"info.circle", arg1, arg2, @"好", 0, @selector(iconOnlyMode), v9);

label_0x1d44a4: ;
    return v0;
}

// [0x1d44a8..0x1d44ac] // GlobalBlock struct @ 0x741138
DYVal __global_block_invoke_0x1d44a8(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    return hook_or_fn_0x4b5278(arg0, arg1, arg2, arg3);
}

// [0x1d44ac..0x1d44c0] // GlobalBlock struct @ 0x7410d8 | Keys: DYInsExtra_JokerAutoRestore
DYVal __global_block_invoke_0x1d44ac(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    return DKMakeSwitchSettingItem(@"DYInsExtra_JokerAutoRestore", @"重启后自动恢复原主页", 0, arg3);
}

// [0x1d44c0..0x1d44d4] // GlobalBlock struct @ 0x7410b8 | Keys: DYInsExtra_JokerPullRestore
DYVal __global_block_invoke_0x1d44c0(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    return DKMakeSwitchSettingItem(@"DYInsExtra_JokerPullRestore", @"主页下拉刷新恢复原主页", 0, arg3);
}

// [0x1d44d4..0x1d452c] // GlobalBlock struct @ 0x741058 | Keys: DYInsExtra_JokerEnabled
DYVal __global_block_invoke_0x1d44d4(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2;
    r1 = hook_or_fn_0x4c33a4(@"DYInsExtra_JokerEnabled", @"启用伪装主页", __global_block_0x1d4548, arg3);
    r2 = DKSettingsAttachOnChangeBlock(r1, __global_block_0x1d452c, __global_block_0x1d4548, arg3);
    return r1;
}

// [0x1d452c..0x1d4548] // GlobalBlock struct @ 0x741098 | Refs: DAIJokerProfile
DYVal __global_block_invoke_0x1d452c(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1;
    r1 = DYMsg(objc_getClass("DAIJokerProfile"), @selector(syncWithConfig));
    return hook_or_fn_0x4b5278(r1, arg1, arg2, arg3);
}

// [0x1d4548..0x1d45a8] // GlobalBlock struct @ 0x741078 | Refs: DAIJokerProfile
DYVal __global_block_invoke_0x1d4548(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1;
    DYVal local_0x8;
    r1 = DYMsg(objc_getClass("DAIJokerProfile"), @selector(presentDisclaimerGateFromViewController:onAccepted:), arg1, &local_0x8);
    return arg2;
}

// [0x1d45a8..0x1d45ac]
DYVal hook_or_fn_0x1d45a8(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    return (arg0[0x20][0x10])(arg0[0x20], arg0[0x20][0x10], arg2, arg3);
}

// [0x1d45ac..0x1d4600] // GlobalBlock struct @ 0x741018 | Keys: DYInsExtra_LiveGiftReset
DYVal __global_block_invoke_0x1d45ac(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2;
    r1 = hook_or_fn_0x4c2740(@"DYInsExtra_LiveGiftReset", @"重置本场贡献与余额", @"", __global_block_0x1d4600);
    r2 = hook_or_fn_0x4c3218(r1, @"重置本场贡献与余额", @"", __global_block_0x1d4600);
    return r1;
}

// [0x1d4600..0x1d4658] // GlobalBlock struct @ 0x741038 | Refs: DAILiveLocalGift
DYVal __global_block_invoke_0x1d4600(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4;
    r1 = DYMsg(objc_getClass("DAILiveLocalGift"), @selector(resetSessionContributionAndBalance));
    r2 = DYMsg(objc_getClass("DAILiveLocalGift"), @selector(refreshGiftStoreDiamondUI));
    r3 = hook_or_fn_0x4b5278(r2, arg1, arg2, arg3);
    r4 = hook_or_fn_0x1d4464(arg2, @"已重置", @"本场本地贡献已清零，虚拟钻石已恢复。", arg3);
    return arg2;
}

// [0x1d4658..0x1d46b4] // GlobalBlock struct @ 0x740fb8 | Keys: DYInsExtra_LiveGiftRareVault
DYVal __global_block_invoke_0x1d4658(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2;
    r1 = hook_or_fn_0x4c2740(@"DYInsExtra_LiveGiftRareVault", @"稀有礼物捕获库", @"", __global_block_0x1d46f4);
    r2 = hook_or_fn_0x4c3128(r1, __global_block_0x1d46b4, @"", __global_block_0x1d46f4);
    return r1;
}

// [0x1d46b4..0x1d46f4] // GlobalBlock struct @ 0x740ff8 | Refs: DAILiveLocalGift, NSString
DYVal __global_block_invoke_0x1d46b4(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2;
    r1 = DYMsg(objc_getClass("DAILiveLocalGift"), @selector(capturedRareGiftCount));
    r2 = DYMsg(objc_getClass("NSString"), @selector(stringWithFormat:), @"%lu 个");
    return r2;
}

// [0x1d46f4..0x1d4700] // GlobalBlock struct @ 0x740fd8 | Refs: DAILiveLocalGift
DYVal __global_block_invoke_0x1d46f4(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    return DYMsg(objc_getClass("DAILiveLocalGift"), @selector(presentRareGiftVaultFromViewController:), arg2);
}

// [0x1d4700..0x1d4714] // GlobalBlock struct @ 0x740f98 | Keys: DYInsExtra_LiveGiftSyncRank
DYVal __global_block_invoke_0x1d4700(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    return DKMakeSwitchSettingItem(@"DYInsExtra_LiveGiftSyncRank", @"同步在线观众榜", 0, arg3);
}

// [0x1d4714..0x1d4770] // GlobalBlock struct @ 0x740f38 | Keys: DYInsExtra_LiveGiftWealthLv
DYVal __global_block_invoke_0x1d4714(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2;
    r1 = hook_or_fn_0x4c2740(@"DYInsExtra_LiveGiftWealthLv", @"财富等级数值", @"", __global_block_0x1d47c8);
    r2 = hook_or_fn_0x4c3128(r1, __global_block_0x1d4770, @"", __global_block_0x1d47c8);
    return r1;
}

// [0x1d4770..0x1d47c8] // GlobalBlock struct @ 0x740f78 | Refs: DAIConfig, NSString
DYVal __global_block_invoke_0x1d4770(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3;
    r1 = DYMsg(objc_getClass("DAIConfig"), @selector(shared));
    r2 = DYMsg(r1, @selector(liveLocalWealthLevel));
    r3 = DYMsg(objc_getClass("NSString"), @selector(stringWithFormat:), @"Lv.%ld");
    return r3;
}

#pragma mark - @implementation DAIVideoExtractor

@implementation DAIVideoExtractor

// [0x1d34ac..0x1d3708]
+ (id)activeKeyWindow {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12, r13, r14, r15, r16;
    DYVal r17, r18, r19, r20, r21, r22, r23, r24, r25;
    DYVal local_0x10, local_0x150, local_0x50, local_0x90, local_0xd0;
    DYVal stack_chk_guard, v29, v8;
    double d0 = 0.0, d8 = 0.0;
    r1 = DYMsg(objc_getClass("UIApplication"), @selector(sharedApplication));
    r2 = DYMsg(r1, @selector(connectedScenes));
    r3 = DYMsg(r2, @selector(countByEnumeratingWithState:objects:count:), &local_0x90, (v29 - 0xf0), 16);
    if (!r3) goto label_0x1d365c;

label_0x1d3510: ;

label_0x1d3514: ;
    if ((*DYVal(v8)) == (*stack_chk_guard)) goto label_0x1d3524;
    r4 = DYCallSDK(objc_enumerationMutation, r2);

label_0x1d3524: ;
    r5 = DYMsg(v8[0], @selector(activationState));
    if (r5) goto label_0x1d3640;
    r6 = DYMsg(objc_getClass("UIWindowScene"), @selector(class));
    r7 = DYCallSDK(objc_opt_isKindOfClass, v8[0], r6);
    if (!(r7 & 1)) goto label_0x1d3640;
    r8 = DYMsg(v8[0], @selector(windows));
    r9 = DYMsg(r8, @selector(countByEnumeratingWithState:objects:count:), &local_0x50, &local_0x150, 16);
    if (!r9) goto label_0x1d35b0;

label_0x1d3570: ;
    if ((*DYVal(v8)) == (*DYVal(v8))) goto label_0x1d3580;
    r10 = DYCallSDK(objc_enumerationMutation, r8);

label_0x1d3580: ;
    r11 = DYMsg(v8[0], @selector(isKeyWindow));
    if (!r11) goto label_0x1d3598;
    r12 = DYMsg(v8[0], @selector(isHidden));
    if (!r12) goto label_0x1d3694;
    if ((0 + 1) < r9) goto label_0x1d3574;
    r13 = DYMsg(r8, @selector(countByEnumeratingWithState:objects:count:), &local_0x50, &local_0x150, 16);
    if (r13) goto label_0x1d3570;
    r14 = DYMsg(v8[0], @selector(windows));
    r15 = DYMsg(r14, @selector(countByEnumeratingWithState:objects:count:), &local_0x10, &local_0xd0, 16);
    if (!r15) goto label_0x1d361c;

label_0x1d35d8: ;
    if ((*DYVal(v8)) == (*DYVal(v8))) goto label_0x1d35e8;
    r16 = DYCallSDK(objc_enumerationMutation, r14);

label_0x1d35e8: ;
    r17 = DYMsg(v8[0], @selector(isHidden));
    if ((r17 & 1)) goto label_0x1d3604;
    r18 = DYMsg(v8[0], @selector(windowLevel));
    if (d0 == d8) goto label_0x1d3624;
    if ((0 + 1) < r15) goto label_0x1d35dc;
    r19 = DYMsg(r14, @selector(countByEnumeratingWithState:objects:count:), &local_0x10, &local_0xd0, 16);
    if (r19) goto label_0x1d35d8;

label_0x1d361c: ;
    goto label_0x1d3630;
    if (!0) goto label_0x1d36fc;
    if ((0 + 1) < r3) goto label_0x1d3514;
    r20 = DYMsg(r2, @selector(countByEnumeratingWithState:objects:count:), &local_0x90, (v29 - 0xf0), 16);
    if (r20) goto label_0x1d3510;
    r21 = DYMsg(objc_getClass("UIApplication"), @selector(sharedApplication));
    r22 = DYMsg(r21, @selector(keyWindow));
    if (!r22) goto label_0x1d36bc;
    goto label_0x1d36a0;
    if (stack_chk_guard != v8) goto label_0x1d3704;
    return r22;

label_0x1d36bc: ;
    r23 = DYMsg(objc_getClass("UIApplication"), @selector(sharedApplication));
    r24 = DYMsg(r23, @selector(windows));
    r25 = DYMsg(r24, @selector(firstObject));
    goto label_0x1d36a0;

label_0x1d36fc: ;
    goto label_0x1d36a0;

label_0x1d3704: ;

label_0x1d3574: ;
label_0x1d3598: ;
label_0x1d35b0: ;
label_0x1d35dc: ;
label_0x1d3604: ;
label_0x1d3624: ;
label_0x1d3630: ;
label_0x1d3640: ;
label_0x1d365c: ;
label_0x1d3694: ;
label_0x1d36a0: ;
    return (id)DYVal();
}

// [0x1d3708..0x1d37f8]
+ (id)topMostViewController {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12;
    r1 = DYMsg(self, @selector(activeKeyWindow));
    r2 = DYMsg(r1, @selector(rootViewController));
    if (!r2) goto label_0x1d37e8;

label_0x1d3748: ;
    r3 = DYMsg(r2, @selector(presentedViewController));
    if (!r3) goto label_0x1d377c;
    r4 = DYMsg(r2, @selector(presentedViewController));
    r5 = DYMsg(r4, @selector(isBeingDismissed));
    if (!(r5 & 1)) goto label_0x1d37cc;

label_0x1d377c: ;
    r6 = DYMsg(objc_getClass("UINavigationController"), @selector(class));
    r7 = DYCallSDK(objc_opt_isKindOfClass, r2, r6);
    if (!(r7 & 1)) goto label_0x1d37a4;
    r8 = DYMsg(r2, @selector(topViewController));
    if (!r8) goto label_0x1d37e8;
    goto label_0x1d37dc;

label_0x1d37a4: ;
    r9 = DYMsg(objc_getClass("UITabBarController"), @selector(class));
    r10 = DYCallSDK(objc_opt_isKindOfClass, r2, r9);
    if (!(r10 & 1)) goto label_0x1d37e8;
    r11 = DYMsg(r2, @selector(selectedViewController));
    if (!r11) goto label_0x1d37e8;
    goto label_0x1d37dc;

label_0x1d37cc: ;
    r12 = DYMsg(r2, @selector(presentedViewController));
    if (r12) goto label_0x1d3748;
    return r12;

label_0x1d37dc: ;
label_0x1d37e8: ;
    return (id)DYVal();
}

// [0x1d37f8..0x1d38f4]
+ (id)currentVisibleAwemeModel {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9;
    DYVal local_0x0, local_0x48;
    DYVal stack_chk_guard, v0, v8;
    r1 = DYMsg(self, @selector(activeKeyWindow));
    if (!r1) goto label_0x1d38c4;
    r2 = DYMsg(r1, @selector(rootViewController));
    if (!r2) goto label_0x1d38c4;
    r3 = DYMsg(objc_getClass("NSMutableArray"), @selector(array));
    r4 = DYMsg(r1, @selector(rootViewController));
    r5 = hook_or_fn_0x1d38f4(r4, r1, r3);
    r6 = DYMsg(r3, @selector(countByEnumeratingWithState:objects:count:), &local_0x0, &local_0x48, 16);
    if (!r6) goto label_0x1d38bc;

label_0x1d3880: ;
    if ((*DYVal(v8)) == @selector(iconOnlyMode)) goto label_0x1d3890;
    r7 = DYCallSDK(objc_enumerationMutation, r3);
    r8 = hook_or_fn_0x1d3a9c((*DYVal(v8))[0], 0);
    if (r8) goto label_0x1d38cc;
    if ((0 + 1) < r6) goto label_0x1d3884;
    r9 = DYMsg(r3, @selector(countByEnumeratingWithState:objects:count:), &local_0x0, &local_0x48, 16);
    if (r9) goto label_0x1d3880;

label_0x1d38bc: ;
    goto label_0x1d38d0;

label_0x1d38c4: ;
    goto label_0x1d38d8;

label_0x1d38cc: ;
    if (stack_chk_guard != v8) goto label_0x1d38f0;
    return v0;

label_0x1d38f0: ;

label_0x1d3884: ;
label_0x1d3890: ;
label_0x1d38d0: ;
label_0x1d38d8: ;
    return (id)DYVal();
}

@end
