// ============================================================================
//  DAIRecallArchiveViewController.mm
//  Subsystem : DAI / Core
//  Hierarchy : DAIRecallArchiveViewController : UIViewController <UITableViewDataSource, UITableViewDelegate>
//  Layout    : Binary Class @ 0x8834f0 | Instance Size: 24 bytes
//  Members   : 2 ivars, 6 properties, 17 methods, 27 helper/hook funcs
//  Pref Keys : dai_v45_recall_archive_list, dai_v45_recall_content_cache
//  Class Refs: DAIConfig, DAIInsDialogAction, DAITheme, DAIVideoExtractor, DKPromptContent, NSArray, NSDictionary, NSLayoutConstraint (+14 more)
// ============================================================================

#import "DYinsHeaders.h"
#import "HostAppHeaders.h"

#pragma mark - Associated Static Helpers, Block Callbacks & Hook Replacements

// [0x1c4294..0x1c46ac] // Refs: DAIConfig, NSArray, NSNull, TKKSChatBackingState
DYVal hook_or_fn_0x1c4294(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12, r13, r14, r15, r16;
    DYVal r17, r18, r19, r20, r21, r22, r23, r24, r25, r26, r27, r28, r29, r30, r31, r32;
    DYVal r33, r34, r36, r37, r38, r39, r40, r41, r42, r43, r44, tmp35;
    DYVal local_0x10, local_0x50, local_0x70;
    DYVal stack_chk_guard, v29, v8, v9, w1, w8;
    r1 = DYMsg(objc_getClass("DAIConfig"), @selector(shared));
    r2 = DYMsg(r1, @selector(miniAppAdSkipEnabled));
    if (!r2) goto label_0x1c467c;
    if (!objc_getClass("TKKSChatBackingState")) goto label_0x1c4674;
    r3 = hook_or_fn_0x1c46ac(*(arg0 + 0x20), *(arg0 + 0x28), arg2, arg3);
    r4 = hook_or_fn_0x1c485c(r3, *(arg0 + 0x28), arg2, arg3);
    if (r3) goto label_0x1c4330;
    r5 = DYMsg(objc_getClass("NSNull"), @selector(null));

label_0x1c4330: ;
    if (r4) goto label_0x1c4350;
    r6 = DYMsg(objc_getClass("NSNull"), @selector(null));

label_0x1c4350: ;
    if (*(arg0 + 0x28)) goto label_0x1c4370;
    r7 = DYMsg(objc_getClass("NSNull"), @selector(null));

label_0x1c4370: ;
    if (*(arg0 + 0x20)) goto label_0x1c4394;
    r8 = DYMsg(objc_getClass("NSNull"), @selector(null));

label_0x1c4394: ;
    r9 = DYMsg(objc_getClass("NSArray"), @selector(arrayWithObjects:count:), &local_0x50, 4);
    if (!(*(arg0 + 0x20) == 0)) goto label_0x1c43c8;

label_0x1c43c8: ;
    if (*(arg0 + 0x28)) goto label_0x1c43d0;

label_0x1c43d0: ;
    if (r4) goto label_0x1c43dc;

label_0x1c43dc: ;
    if (r3) goto label_0x1c43e8;
    r10 = DYMsg(r9, @selector(countByEnumeratingWithState:objects:count:), &local_0x10, &local_0x70, 16);
    if (!r10) goto label_0x1c44b4;

label_0x1c43fc: ;
    if ((*DYVal(v8)) == (*DYVal(r3))) goto label_0x1c440c;
    r11 = DYCallSDK(objc_enumerationMutation, r9);

label_0x1c440c: ;
    r12 = DYMsg(objc_getClass("NSNull"), @selector(null));
    if (((v8[0] == r12) & 1)) goto label_0x1c449c;
    r13 = DYCallSDK(NSSelectorFromString, @"close");
    r14 = DYMsg(v8[0], @selector(class));
    r15 = DYCallSDK(class_getInstanceMethod, r14, r13);
    if (!r15) goto label_0x1c449c;
    r16 = DYCallSDK(method_getNumberOfArguments, r15, r13);
    if (r16 != 2) goto label_0x1c449c;
    r17 = DYCallSDK(method_getReturnType, r15, (v29 - 0x90), 16);
    if (w8 != 0x76) goto label_0x1c449c;
    r18 = DYMsg(v8[0], r13, 16);
    goto label_0x1c4508;
    if (r13 != 1) goto label_0x1c46a8;
    r19 = DYCallSDK(objc_begin_catch, r18, r13, 16);
    r20 = DYCallSDK(objc_end_catch, r19, r13, 16);
    if ((0 + 1) < r10) goto label_0x1c4400;
    r21 = DYMsg(r9, @selector(countByEnumeratingWithState:objects:count:), &local_0x10, &local_0x70, 16);
    if (r21) goto label_0x1c43fc;
    r22 = DYMsg(objc_getClass("UIViewController"), @selector(class));
    r23 = DYCallSDK(objc_opt_isKindOfClass, r3, r22, &local_0x10, &local_0x70);
    if (!(((0 + 1) != r10) ? @selector(iconOnlyMode) : v9)) goto label_0x1c4520;
    r24 = DYMsg((((0 + 1) != r10) ? @selector(iconOnlyMode) : v9), @selector(presentingViewController));
    if (((r24 == 0) & 1)) goto label_0x1c4520;
    r25 = DYMsg((((0 + 1) != r10) ? @selector(iconOnlyMode) : v9), @selector(dismissViewControllerAnimated:completion:), 0, 0);

label_0x1c4508: ;
    goto label_0x1c4524;
    if (w1 != 1) goto label_0x1c46a8;
    r26 = DYCallSDK(objc_begin_catch);
    r27 = DYCallSDK(objc_end_catch, r26);

label_0x1c4520: ;

label_0x1c4524: ;
    if (((*(arg0 + 0x20) == 0) & 1)) goto label_0x1c4540;
    goto label_0x1c4560;

label_0x1c4540: ;
    r28 = hook_or_fn_0x1c301c(((*(arg0 + 0x28) == 0) ? r4 : *(arg0 + 0x28)));
    if (!r28) goto label_0x1c45b8;
    r29 = DYCallSDK(NSSelectorFromString, @"videoAd:didClickCloseWithInfo:");
    r30 = DYCallSDK(objc_opt_respondsToSelector, r28, r29);
    if (!(r30 & 1)) goto label_0x1c45b8;
    r31 = DYCallSDK(NSSelectorFromString, @"videoAd:didClickCloseWithInfo:", r29);
    r32 = DYMsg(r28, @selector(class));
    r33 = DYCallSDK(class_getInstanceMethod, r32, r31);
    if (!r33) goto label_0x1c45b8;
    r34 = DYCallSDK(method_getNumberOfArguments, r33, r31);
    if ((((r34 == 4) ? 0 : (0 + 1)) & 1)) goto label_0x1c45b8;
    tmp35 = ((*(arg0 + 0x28) == 0) ? ((((r34 == 4) ? 0 : (0 + 1)) == 0) ? v9 : ((r34 == 4) ? 0 : (0 + 1))) : *(arg0 + 0x28));
    r36 = DYMsg(r28, r31, tmp35);

label_0x1c45b8: ;
    r37 = hook_or_fn_0x1c4998(*(arg0 + 0x20), *(arg0 + 0x28), ((v8 == 0) ? DYVal(v9 ) : DYVal(v8)));
    r38 = DYMsg(objc_getClass("DAIConfig"), @selector(shared));
    r39 = DYMsg(r38, @selector(miniAppAdSkipShowToast));
    if (!r39) goto label_0x1c465c;
    r40 = DYMsg(@"已秒过小程序激励视频", @selector(length));
    if (((r40 == 0) & 1)) goto label_0x1c4660;
    r41 = DYCallSDK(dispatch_async, dispatch_main_q, (v29 - 0x90), ((v8 == 0) ? DYVal(v9 ) : DYVal(v8)));
    if (stack_chk_guard != &hook_or_fn_0x1c4a74) goto label_0x1c468c;
    return *(arg0 + 0x20);

label_0x1c468c: ;
    if (w1 != 1) goto label_0x1c46a8;
    r42 = DYCallSDK(objc_begin_catch);
    r43 = DYCallSDK(objc_end_catch, r42);
    goto label_0x1c45b8;

label_0x1c46a8: ;
    r44 = __Unwind_Resume();

label_0x1c43e8: ;
label_0x1c4400: ;
label_0x1c449c: ;
label_0x1c44b4: ;
label_0x1c4560: ;
label_0x1c465c: ;
label_0x1c4660: ;
label_0x1c4674: ;
label_0x1c467c: ;
    return (DYVal)DYVal();
}

// [0x1c46ac..0x1c485c] // Refs: NSArray, NSNull, UIViewController
DYVal hook_or_fn_0x1c46ac(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12, r13;
    DYVal local_0x10, local_0x50, local_0x90;
    DYVal stack_chk_guard, v0, v29, v8;
    if (arg0) goto label_0x1c46f0;
    r1 = DYMsg(objc_getClass("NSNull"), @selector(null));

label_0x1c46f0: ;
    if (arg1) goto label_0x1c4710;
    r2 = DYMsg(objc_getClass("NSNull"), @selector(null));

label_0x1c4710: ;
    r3 = DYMsg(objc_getClass("NSArray"), @selector(arrayWithObjects:count:), (v29 - 0xf0), 2);
    if (!arg1) goto label_0x1c4840;
    if (!arg0) goto label_0x1c4848;

label_0x1c4738: ;
    r4 = DYMsg(r3, @selector(countByEnumeratingWithState:objects:count:), &local_0x50, (v29 - 0xe0), 16);
    if (!r4) goto label_0x1c4808;

label_0x1c4758: ;
    if ((*DYVal(v8)) == (*DYVal(v8))) goto label_0x1c4768;
    r5 = DYCallSDK(objc_enumerationMutation, r3);

label_0x1c4768: ;
    r6 = DYMsg(objc_getClass("NSNull"), @selector(null));
    if (v8[0] == r6) goto label_0x1c47f0;
    r7 = DYMsg(@[@"videoAdViewController", @"adRewardedVideoController", @"rewardVideoController", @"rewardedVideoController", @"adViewController", @"videoAd"], @selector(countByEnumeratingWithState:objects:count:), &local_0x10, &local_0x90, 16);
    if (!r7) goto label_0x1c47dc;

label_0x1c47a0: ;
    if ((*DYVal(v8)) == (*DYVal(v8))) goto label_0x1c47b0;
    r8 = DYCallSDK(objc_enumerationMutation, @[@"videoAdViewController", @"adRewardedVideoController", @"rewardVideoController", @"rewardedVideoController", @"adViewController", @"videoAd"]);
    r9 = hook_or_fn_0x1c4b04(v8[0], (*DYVal(v8))[0]);
    if (r9) goto label_0x1c481c;
    if ((0 + 1) < r7) goto label_0x1c47a4;
    r10 = DYMsg(@[@"videoAdViewController", @"adRewardedVideoController", @"rewardVideoController", @"rewardedVideoController", @"adViewController", @"videoAd"], @selector(countByEnumeratingWithState:objects:count:), &local_0x10, &local_0x90, 16);
    if (r10) goto label_0x1c47a0;
    r11 = DYMsg(objc_getClass("UIViewController"), @selector(class));
    r12 = DYCallSDK(objc_opt_isKindOfClass, v8[0], r11, &local_0x10, &local_0x90);
    if ((r12 & 1)) goto label_0x1c4850;
    if ((0 + 1) < r4) goto label_0x1c475c;
    r13 = DYMsg(r3, @selector(countByEnumeratingWithState:objects:count:), &local_0x50, (v29 - 0xe0), 16);
    if (r13) goto label_0x1c4758;
    goto label_0x1c4824;

label_0x1c481c: ;
    if (stack_chk_guard != v8) goto label_0x1c4858;
    return v0;
    if (arg0) goto label_0x1c4738;
    goto label_0x1c4738;
    goto label_0x1c4820;

label_0x1c4858: ;

label_0x1c475c: ;
label_0x1c47a4: ;
label_0x1c47b0: ;
label_0x1c47dc: ;
label_0x1c47f0: ;
label_0x1c4808: ;
label_0x1c4820: ;
label_0x1c4824: ;
label_0x1c4840: ;
label_0x1c4848: ;
label_0x1c4850: ;
    return (DYVal)DYVal();
}

// [0x1c485c..0x1c4998] // Refs: DAIVideoExtractor, UINavigationController
DYVal hook_or_fn_0x1c485c(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12, r13;
    r1 = DYMsg(objc_getClass("DAIVideoExtractor"), @selector(activeKeyWindow));
    r2 = DYMsg(r1, @selector(rootViewController));
    if (!r2) goto label_0x1c4984;

label_0x1c48a8: ;
    if (0 > 15) goto label_0x1c4984;
    r3 = DYMsg(r2, @selector(class));
    r4 = DYCallSDK(NSStringFromClass, r3);
    r5 = hook_or_fn_0x1c2e78(((r4 == 0) ? DYVal(@"" ) : DYVal(r4)));
    if (!r5) goto label_0x1c48e0;

label_0x1c48e0: ;
    r6 = DYMsg(r2, @selector(presentedViewController));
    if (!r6) goto label_0x1c491c;
    r7 = DYMsg(r2, @selector(presentedViewController));
    if (!r7) goto label_0x1c4984;
    goto label_0x1c48a8;

label_0x1c491c: ;
    r8 = DYMsg(objc_getClass("UINavigationController"), @selector(class));
    r9 = DYCallSDK(objc_opt_isKindOfClass, r7, r8);
    if (!(r9 & 1)) goto label_0x1c4984;
    r10 = DYMsg(r7, @selector(topViewController));
    if (!r10) goto label_0x1c4980;
    if (r10 == r7) goto label_0x1c4980;
    r11 = DYMsg(r10, @selector(class));
    r12 = DYCallSDK(NSStringFromClass, r11, r8);
    r13 = hook_or_fn_0x1c2e78(((r12 == 0) ? DYVal(@"" ) : DYVal(r12)), r8);
    if (!r13) goto label_0x1c4980;
    return r10;

label_0x1c4980: ;
label_0x1c4984: ;
    return (DYVal)DYVal();
}

// [0x1c4998..0x1c4a74]
DYVal hook_or_fn_0x1c4998(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4;
    DYVal local_0x0;
    DYVal stack_chk_guard, v30;
    r1 = DYCallSDK(CACurrentMediaTime, arg2, arg1, arg2, v30);

label_0x1c49fc: ;
    if (0 == 24) goto label_0x1c4a38;
    if (!&local_0x0[0]) goto label_0x1c4a30;
    r2 = hook_or_fn_0x1c3d2c(&local_0x0[0], 0x5c2817);
    r3 = hook_or_fn_0x1c3d2c(&local_0x0[0], 0x5c2816);
    r4 = hook_or_fn_0x1c3d2c(&local_0x0[0], 0x5c2815);

label_0x1c4a30: ;
    goto label_0x1c49fc;

label_0x1c4a38: ;

label_0x1c4a40: ;
    if ((16 - 8) != -8) goto label_0x1c4a40;
    if (stack_chk_guard != stack_chk_guard) goto label_0x1c4a70;
    return arg0;

label_0x1c4a70: ;
    return (DYVal)DYVal();
}

// [0x1c4a74..0x1c4b04] // Refs: DAIVideoExtractor, DKPromptContent
DYVal hook_or_fn_0x1c4a74(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6, r7;
    r1 = DYMsg(objc_getClass("DAIVideoExtractor"), @selector(activeKeyWindow));
    r2 = DYMsg(objc_getClass("DKPromptContent"), @selector(new));
    r3 = DYMsg(r2, @selector(setTone:), 2);
    r4 = DYMsg(r2, @selector(setTitle:), arg0[0x20]);
    r5 = DYMsg(r2, @selector(setSubtitle:), arg0[0x28]);
    r6 = DYMsg(r1, @selector(windowScene));
    r7 = hook_or_fn_0x02e570(r2, r6, @"dyins.miniapp.adskip", arg3);
    return r1;
}

// [0x1c4b04..0x1c4b6c]
DYVal hook_or_fn_0x1c4b04(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6;
    if (!arg0) goto label_0x1c4b54;
    r1 = DYMsg(arg1, @selector(length));
    if (!r1) goto label_0x1c4b54;
    r2 = DYCallSDK(NSSelectorFromString, arg1, arg1, arg2, arg3);
    r3 = DYCallSDK(objc_opt_respondsToSelector, arg0, r2, arg2, arg3);
    if (!(r3 & 1)) goto label_0x1c4b54;
    r4 = DYMsg(arg0, @selector(valueForKey:), arg1);
    goto label_0x1c4b58;
    r5 = DYCallSDK(objc_begin_catch, r4, r2, arg1, arg3);
    r6 = DYCallSDK(objc_end_catch, r5, r2, arg1, arg3);

label_0x1c4b54: ;
    return 0;

label_0x1c4b58: ;
    return (DYVal)DYVal();
}

// [0x1c4b6c..0x1c4b70] // GlobalBlock struct @ 0x7405d8
DYVal __global_block_invoke_0x1c4b6c(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    return arg0;
}

// [0x1c4b70..0x1c4b74] // GlobalBlock struct @ 0x7405b8
DYVal __global_block_invoke_0x1c4b70(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    return arg0;
}

// [0x1c4b74..0x1c4c44] // Refs: NSString
DYVal hook_or_fn_0x1c4b74(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11;
    DYVal v30;
    r1 = DYMsg(arg1, @selector(length));
    if (!arg2) goto label_0x1c4c18;
    if (!r1) goto label_0x1c4c18;
    r2 = DYMsg(arg1, @selector(substringToIndex:), 1);
    r3 = DYMsg(r2, @selector(uppercaseString));
    r4 = DYMsg(arg1, @selector(substringFromIndex:), 1);
    r5 = DYMsg(objc_getClass("NSString"), @selector(stringWithFormat:), @"set%@%@:");
    r6 = DYCallSDK(NSSelectorFromString, r5, arg1, @"set%@%@:", v30);
    r7 = DYCallSDK(objc_opt_respondsToSelector, arg0, r6, @"set%@%@:", v30);
    if (!(r7 & 1)) goto label_0x1c4c14;
    r8 = DYMsg(arg0, @selector(setValue:forKey:), arg2, arg1);
    return arg0;
    if (r6 != 1) goto label_0x1c4c40;
    r9 = DYCallSDK(objc_begin_catch, arg0, r6, arg2, arg1);
    r10 = DYCallSDK(objc_end_catch, r9, r6, arg2, arg1);
    goto label_0x1c4c14;

label_0x1c4c40: ;
    r11 = __Unwind_Resume();

label_0x1c4c14: ;
label_0x1c4c18: ;
    return (DYVal)DYVal();
}

// [0x1c4c44..0x1c4ca8]
DYVal hook_or_fn_0x1c4c44(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3;
    DYVal local_0xc;
    DYVal v8;
    r1 = DYCallSDK(class_copyMethodList, arg0, &local_0xc, arg2, arg3);

label_0x1c4c6c: ;
    if (v8 >= 0) goto label_0x1c4c90;
    r2 = DYCallSDK(method_getName, r1[v8]);
    if (r2 != arg1) goto label_0x1c4c6c;

label_0x1c4c90: ;
    r3 = DYCallSDK(free, r1);
    return (v8 < 0);
}

// [0x1c4ca8..0x1c4d68] // Refs: DAIConfig
DYVal hook_or_fn_0x1c4ca8(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6, r7;
    DYVal local_0x0, local_0x30;
    DYVal v29;
    if (!arg0[0x20][0x8][0x18]) goto label_0x1c4cd0;
    return (arg0[0x20][0x8][0x18])(arg1, arg0[0x28], arg2, arg3);
    r1 = DYMsg(objc_getClass("DAIConfig"), @selector(shared));
    r2 = DYMsg(r1, @selector(miniAppAdSkipEnabled));
    if (!r2) goto label_0x1c4d58;
    r3 = hook_or_fn_0x1c3a48(arg1, arg2, arg2, arg3);
    r4 = hook_or_fn_0x1c5154(arg1, arg2, arg2, arg3);
    if (!r4) goto label_0x1c4d0c;
    r5 = hook_or_fn_0x1c3b0c(arg1, arg2, 0, arg3);
    goto label_0x1c4d58;
    *(v29 - 0x28) = /* weak */ arg1;
    *&local_0x30 = /* weak */ arg2;
    r6 = DYCallSDK(dispatch_time, 0, 0x14dc9380, 0, arg3);
    r7 = DYCallSDK(dispatch_after, r6, dispatch_main_q, &local_0x0, arg3);
    return arg1;

label_0x1c4cd0: ;
label_0x1c4d0c: ;
label_0x1c4d58: ;
    return (DYVal)DYVal();
}

// [0x1c4d68..0x1c4e24] // Refs: DAIConfig
DYVal hook_or_fn_0x1c4d68(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6, r7;
    if (!arg0[0x20][0x8][0x18]) goto label_0x1c4d9c;
    r1 = (arg0[0x20][0x8][0x18])(arg1, arg0[0x28], arg2, arg3);
    goto label_0x1c4da0;

label_0x1c4d9c: ;
    r2 = DYMsg(objc_getClass("DAIConfig"), @selector(shared));
    r3 = DYMsg(r2, @selector(miniAppAdSkipEnabled));
    if (!r3) goto label_0x1c4e10;
    r4 = hook_or_fn_0x1c301c(arg1);
    r5 = hook_or_fn_0x1c3d2c(((r4 == 0) ? DYVal(arg1 ) : DYVal(r4)), 0x5c2815);
    r6 = hook_or_fn_0x1c3d2c(arg1, 0x5c2815);
    r7 = hook_or_fn_0x1c3b0c(((r4 == 0) ? DYVal(arg1 ) : DYVal(r4)), arg1, 0);
    return 1;

label_0x1c4da0: ;
label_0x1c4e10: ;
    return (DYVal)DYVal();
}

// [0x1c4e24..0x1c4eec] // Refs: DAIConfig
DYVal hook_or_fn_0x1c4e24(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6;
    if (!arg0[0x20][0x8][0x18]) goto label_0x1c4e4c;
    return (arg0[0x20][0x8][0x18])(arg1, arg0[0x28], arg2, arg3);
    r1 = DYMsg(objc_getClass("DAIConfig"), @selector(shared));
    r2 = DYMsg(r1, @selector(miniAppAdSkipEnabled));
    if (!r2) goto label_0x1c4edc;
    if (!(arg0[0x30] & 1)) goto label_0x1c4e94;
    r3 = hook_or_fn_0x1c301c(arg1, arg0[0x28], arg2, arg3);
    goto label_0x1c4e9c;

label_0x1c4e9c: ;
    r4 = hook_or_fn_0x1c3d2c(arg1, 0x5c2815);
    r5 = hook_or_fn_0x1c3d2c(((arg0[0x30] != 0) ? DYVal(arg1 ) : DYVal(arg2)), 0x5c2815);
    r6 = hook_or_fn_0x1c3b0c(arg1, ((arg0[0x30] != 0) ? DYVal(arg1 ) : DYVal(arg2)), 0);
    return arg1;

label_0x1c4e4c: ;
label_0x1c4e94: ;
label_0x1c4edc: ;
    return (DYVal)DYVal();
}

// [0x1c4eec..0x1c4f60] // Refs: DAIConfig
DYVal hook_or_fn_0x1c4eec(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4;
    r1 = DYMsg(objc_getClass("DAIConfig"), @selector(shared));
    r2 = DYMsg(r1, @selector(miniAppAdSkipEnabled));
    if (!r2) goto label_0x1c4f40;
    r3 = hook_or_fn_0x1c3b0c(arg1, 0, 1, arg3);
    if (!arg0[0x20][0x8][0x18]) goto label_0x1c4f54;
    r4 = (arg0[0x20][0x8][0x18])(arg1, arg0[0x28], 1, arg3);

label_0x1c4f54: ;
    return arg1;

label_0x1c4f40: ;
    return (DYVal)DYVal();
}

// [0x1c4f60..0x1c4fd4] // Refs: DAIConfig
DYVal hook_or_fn_0x1c4f60(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4;
    r1 = DYMsg(objc_getClass("DAIConfig"), @selector(shared));
    r2 = DYMsg(r1, @selector(miniAppAdSkipEnabled));
    if (!r2) goto label_0x1c4fb4;
    r3 = hook_or_fn_0x1c3b0c(arg1, 0, 1, arg3);
    if (!arg0[0x20][0x8][0x18]) goto label_0x1c4fc8;
    r4 = (arg0[0x20][0x8][0x18])(arg1, arg0[0x28], ((arg3 > 35) ? DYVal(arg3 ) : DYVal(35)), arg3);

label_0x1c4fc8: ;
    return arg1;

label_0x1c4fb4: ;
    return (DYVal)DYVal();
}

// [0x1c4fd4..0x1c50c0] // Refs: DAIConfig, NSDictionary
DYVal hook_or_fn_0x1c4fd4(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12;
    r1 = DYMsg(objc_getClass("DAIConfig"), @selector(shared));
    r2 = DYMsg(r1, @selector(miniAppAdSkipEnabled));
    if (!r2) goto label_0x1c5088;
    r3 = hook_or_fn_0x1c3ee0(arg1, arg2, arg2, arg3);
    r4 = DYMsg(objc_getClass("NSDictionary"), @selector(class));
    r5 = DYCallSDK(objc_opt_isKindOfClass, arg3, r4, arg2, arg3);
    if (!(r5 & 1)) goto label_0x1c5070;
    r6 = DYMsg(arg3, @selector(mutableCopy));
    r7 = DYMsg(r6, @selector(setObject:forKeyedSubscript:), kCFBooleanTrue, @"sendReward");
    r8 = DYMsg(r6, @selector(setObject:forKeyedSubscript:), kCFBooleanTrue, @"sendFirstReward");
    r9 = DYMsg(r6, @selector(setObject:forKeyedSubscript:), kCFBooleanTrue, @"isEffective");
    goto label_0x1c5088;

label_0x1c5070: ;
    if (!arg3) goto label_0x1c5084;
    r10 = hook_or_fn_0x1c3d94(arg3);
    goto label_0x1c5088;

label_0x1c5084: ;
    if (!arg0[0x20][0x8][0x18]) goto label_0x1c50a0;
    r11 = (arg0[0x20][0x8][0x18])(arg1, arg0[0x28], arg2, 0);
    r12 = hook_or_fn_0x1c4998(arg1, arg2, 0, 0);
    return arg1;

label_0x1c5088: ;
label_0x1c50a0: ;
    return (DYVal)DYVal();
}

// [0x1c50c0..0x1c50fc]
DYVal hook_or_fn_0x1c50c0(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1;
    if (!arg0[0x20][0x8][0x18]) goto label_0x1c50e4;
    return (arg0[0x20][0x8][0x18])(arg1, arg0[0x28], arg2, arg3);
    r1 = hook_or_fn_0x1c4998(arg1, arg2, 0, arg3);
    return arg1;

label_0x1c50e4: ;
    return (DYVal)DYVal();
}

// [0x1c50fc..0x1c5154] // Refs: DAIConfig
DYVal hook_or_fn_0x1c50fc(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2;
    r1 = DYMsg(objc_getClass("DAIConfig"), @selector(shared));
    r2 = DYMsg(r1, @selector(miniAppAdSkipEnabled));
    if ((r2 & 1)) goto label_0x1c5140;
    if (!arg0[0x20][0x8][0x18]) goto label_0x1c5140;
    return (arg0[0x20][0x8][0x18])(arg1, arg0[0x28], arg2, arg3);
    goto label_0x1c5144;

label_0x1c5140: ;
    return 0;

label_0x1c5144: ;
    return (DYVal)DYVal();
}

// [0x1c5154..0x1c5214] // Refs: UIViewController
DYVal hook_or_fn_0x1c5154(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8;
    r1 = hook_or_fn_0x1c46ac(arg0, arg1, arg2, arg3);
    r2 = DYMsg(objc_getClass("UIViewController"), @selector(class));
    r3 = DYCallSDK(objc_opt_isKindOfClass, r1, r2, arg2, arg3);
    if (!(r3 & 1)) goto label_0x1c51ec;
    r4 = DYMsg(r1, @selector(viewIfLoaded));
    r5 = DYMsg(r4, @selector(window));
    if (r5) goto label_0x1c51bc;
    r6 = DYMsg(r1, @selector(presentingViewController));
    if (!r6) goto label_0x1c51d0;

label_0x1c51bc: ;
    goto label_0x1c5200;

label_0x1c51d0: ;
    r7 = DYMsg(r1, @selector(isBeingPresented));
    if (!(r7 & 1)) goto label_0x1c51ec;
    goto label_0x1c5204;

label_0x1c51ec: ;
    r8 = hook_or_fn_0x1c485c();

label_0x1c5200: ;
    return (r8 != 0);

label_0x1c5204: ;
    return (DYVal)DYVal();
}

// [0x1c5214..0x1c528c] // Refs: DAIConfig, TKKSChatBackingState
DYVal hook_or_fn_0x1c5214(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4;
    DYVal v0;
    r1 = DYMsg(objc_getClass("DAIConfig"), @selector(shared));
    r2 = DYMsg(r1, @selector(miniAppAdSkipEnabled));
    if (!r2) goto label_0x1c5284;
    if (!objc_getClass("TKKSChatBackingState")) goto label_0x1c5274;
    r3 = hook_or_fn_0x1c5154(*(arg0 + 0x20), *(arg0 + 0x28), arg2, arg3);
    if (!r3) goto label_0x1c5274;
    r4 = hook_or_fn_0x1c3b0c(((*(arg0 + 0x20) != 0) ? *(arg0 + 0x20) : *(arg0 + 0x28)), *(arg0 + 0x28), 0, arg3);
    return *(arg0 + 0x20);

label_0x1c5284: ;
    return v0;

label_0x1c5274: ;
    return (DYVal)DYVal();
}

// [0x1c528c..0x1c52c0] // GlobalBlock struct @ 0x740508 | Refs: NSMutableSet
DYVal __global_block_invoke_0x1c528c(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1;
    r1 = DYMsg(objc_getClass("NSMutableSet"), @selector(set));
    g_data_0x88d6d8 = r1;
    return g_data_0x88d6d8;
}

// [0x1c52c0..0x1c53f0] // GlobalBlock struct @ 0x7404e8 | Refs: NSMutableArray
DYVal __global_block_invoke_0x1c52c0(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12, r13;
    DYVal local_0x8;
    DYVal v27, v30;
    r1 = hook_or_fn_0x1c2ff4(v30, arg1, arg2, arg3);
    r2 = DYCallSDK(objc_getClassList, 0, 0, arg2, arg3);
    r3 = DYMsg(objc_getClass("NSMutableArray"), @selector(array));
    if (r2 < 1) goto label_0x1c53c4;
    r4 = DYCallSDK(malloc, r3, 0, arg2, arg3);
    if (!r4) goto label_0x1c53c4;
    r5 = DYCallSDK(objc_getClassList, r4, r2, arg2, arg3);

label_0x1c5344: ;
    if (v27 == 0) goto label_0x1c53c0;
    r6 = DYCallSDK(class_getName, r4[0]);
    if (!r6) goto label_0x1c53b8;
    if ((*DYVal(r6)) != 0x42) goto label_0x1c537c;
    if (r6[0x1] != 0x44) goto label_0x1c537c;
    if (r6[0x2] == 0x50) goto label_0x1c53b0;
    r7 = DYCallSDK(strncmp, r6, "BDAR", 4);
    if (!r7) goto label_0x1c53b0;
    r8 = DYCallSDK(strstr, r6, "Reward", 4);
    if (r8) goto label_0x1c53b0;
    r9 = DYCallSDK(strstr, r6, "Inspire", 4);
    if (r9) goto label_0x1c53b0;
    r10 = DYCallSDK(strstr, r6, "VideoAd", 4);
    if (!r10) goto label_0x1c53b8;

label_0x1c53b0: ;
    r11 = DYMsg(r3, @selector(addObject:), r4[0]);

label_0x1c53b8: ;
    goto label_0x1c5344;
    r12 = DYCallSDK(free, r4);
    r13 = DYCallSDK(dispatch_async, dispatch_main_q, &local_0x8);
    return r3;

label_0x1c537c: ;
label_0x1c53c0: ;
label_0x1c53c4: ;
    return (DYVal)DYVal();
}

// [0x1c53f0..0x1c5468]
DYVal hook_or_fn_0x1c53f0(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4;
    DYVal local_0x0, local_0x48;
    DYVal stack_chk_guard, v8;
    r1 = DYMsg(arg0[0x20], @selector(countByEnumeratingWithState:objects:count:), &local_0x0, &local_0x48, 16);
    if (!r1) goto label_0x1c5444;

label_0x1c5418: ;
    if ((*DYVal(v8)) == (*stack_chk_guard)) goto label_0x1c5428;
    r2 = DYCallSDK(objc_enumerationMutation, arg0[0x20]);
    r3 = hook_or_fn_0x1c30c0((*DYVal(v8))[0]);
    if ((0 + 1) < r1) goto label_0x1c541c;
    r4 = DYMsg(arg0[0x20], @selector(countByEnumeratingWithState:objects:count:), &local_0x0, &local_0x48, 16);
    if (r4) goto label_0x1c5418;
    g_data_0x88be16 = 1;
    if (stack_chk_guard != 0x88b000) goto label_0x1c5464;
    return arg0[0x20];

label_0x1c5464: ;

label_0x1c541c: ;
label_0x1c5428: ;
label_0x1c5444: ;
    return (DYVal)DYVal();
}

// [0x1c6124..0x1c615c]
DYVal hook_or_fn_0x1c6124(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2;
    r1 = hook_or_fn_0x1c615c(arg0, arg1, arg2, arg3);
    r2 = DYCallSDK(dispatch_sync, g_data_0x88d6f0, __global_block_0x1c6184, arg2, arg3);
    return DYMsg(arg0[0x20], @selector(reloadRecords));
}

// [0x1c615c..0x1c6184]
DYVal hook_or_fn_0x1c615c(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    if (g_data_0x88ba70 != -1) goto label_0x1c6170;
    return arg0;

label_0x1c6170: ;
    return DYCallSDK(dispatch_once, 0x88ba70, __global_block_0x1c61fc);
}

// [0x1c6184..0x1c61fc] // GlobalBlock struct @ 0x7405f8 | Keys: dai_v45_recall_archive_list, dai_v45_recall_content_cache | Refs: NSUserDefaults
DYVal __global_block_invoke_0x1c6184(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6;
    r1 = DYMsg(objc_getClass("NSUserDefaults"), @selector(standardUserDefaults));
    r2 = DYMsg(r1, @selector(removeObjectForKey:), @"dai_v45_recall_archive_list");
    r3 = DYMsg(objc_getClass("NSUserDefaults"), @selector(standardUserDefaults));
    r4 = DYMsg(r3, @selector(removeObjectForKey:), @"dai_v45_recall_content_cache");
    r5 = DYMsg(g_data_0x88d700, @selector(removeAllObjects));
    r6 = DYMsg(g_data_0x88d708, @selector(removeAllObjects));
    return DYMsg(g_data_0x88d710, @selector(removeAllObjects));
}

// [0x1c61fc..0x1c66a8] // GlobalBlock struct @ 0x7406a8 | Keys: dai_v45_recall_archive_list, dai_v45_recall_content_cache | Refs: NSArray, NSDictionary, NSMutableDictionary, NSMutableSet
DYVal __global_block_invoke_0x1c61fc(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12, r13, r14, r15, r16;
    DYVal r17, r18, r19, r20, r21, r22, r23, r24, r25, r26, r27, r28, r29, r30, r31, r32;
    DYVal r33, r34, r35, r36, r37, r38, r39, r40, r41, r42, r43, r44, r45, r46, r47, r48;
    DYVal r49, r50, r51, r52, r53, r54, r55, r56, r57, r58, r59, r60, r61, r62, r63, r64;
    DYVal local_0x130, local_0x1b0, local_0x230, local_0x30, local_0x70, local_0xb0, local_0xf0;
    DYVal stack_chk_guard, v29, v8;
    r1 = DYCallSDK(dispatch_queue_create, "com.hujianjian.recall.state", 0, arg2, arg3);
    g_data_0x88d6f0 = r1;
    r2 = DYMsg(objc_getClass("NSMutableDictionary"), @selector(dictionary));
    g_data_0x88d6f8 = r2;
    r3 = DYMsg(objc_getClass("NSMutableSet"), @selector(set));
    g_data_0x88d700 = r3;
    r4 = DYMsg(objc_getClass("NSMutableSet"), @selector(set));
    g_data_0x88d708 = r4;
    r5 = DYMsg(objc_getClass("NSMutableSet"), @selector(set));
    g_data_0x88d710 = r5;
    r6 = hook_or_fn_0x1c66a8(g_data_0x88d710, 0, arg2, arg3);
    r7 = DYMsg(objc_getClass("NSDictionary"), @selector(dictionaryWithContentsOfFile:), r6);
    r8 = DYMsg(objc_getClass("NSDictionary"), @selector(class));
    r9 = DYCallSDK(objc_opt_isKindOfClass, r7, r8, r6, arg3);
    if (!(r9 & 1)) goto label_0x1c6338;
    r10 = DYMsg(r7, @selector(countByEnumeratingWithState:objects:count:), &local_0xf0, (v29 - 0xe0), 16);
    if (!r10) goto label_0x1c6334;

label_0x1c62d8: ;
    if ((*DYVal(v8)) == (*DYVal(g_data_0x88d710))) goto label_0x1c62e8;
    r11 = DYCallSDK(objc_enumerationMutation, r7);

label_0x1c62e8: ;
    r12 = DYMsg(r7, @selector(objectForKeyedSubscript:), v8[0]);
    r13 = DYMsg(objc_getClass("NSDictionary"), @selector(class));
    r14 = DYCallSDK(objc_opt_isKindOfClass, r12, r13, v8[0]);
    if (!(r14 & 1)) goto label_0x1c6318;
    r15 = DYMsg(g_data_0x88d6f8, @selector(setObject:forKeyedSubscript:), r12, v8[0]);
    if ((0 + 1) < r10) goto label_0x1c62dc;
    r16 = DYMsg(r7, @selector(countByEnumeratingWithState:objects:count:), &local_0xf0, (v29 - 0xe0), 16);
    if (r16) goto label_0x1c62d8;

label_0x1c6338: ;
    r17 = DYMsg(objc_getClass("NSNotificationCenter"), @selector(defaultCenter));
    r18 = DYMsg(r17, @selector(addObserverForName:object:queue:usingBlock:), DYVal(UIApplicationWillResignActiveNotification), 0, 0, __global_block_0x1c6b34);
    r19 = DYMsg(objc_getClass("NSNotificationCenter"), @selector(defaultCenter));
    r20 = DYMsg(r19, @selector(addObserverForName:object:queue:usingBlock:), DYVal(UIApplicationDidEnterBackgroundNotification), 0, 0, __global_block_0x1c6884);
    r21 = DYMsg(objc_getClass("NSUserDefaults"), @selector(standardUserDefaults));
    r22 = DYMsg(r21, @selector(dictionaryForKey:), @"dai_v45_recall_content_cache");
    r23 = DYMsg(objc_getClass("NSDictionary"), @selector(class));
    r24 = DYCallSDK(objc_opt_isKindOfClass, r22, r23, @"dai_v45_recall_content_cache", 0);
    if (!(r24 & 1)) goto label_0x1c6488;
    r25 = DYMsg(r22, @selector(countByEnumeratingWithState:objects:count:), &local_0xb0, &local_0x230, 16);
    if (!r25) goto label_0x1c6484;

label_0x1c640c: ;
    if ((*DYVal(v8)) == DYVal(UIApplicationDidEnterBackgroundNotification)) goto label_0x1c641c;
    r26 = DYCallSDK(objc_enumerationMutation, r22);

label_0x1c641c: ;
    r27 = DYMsg(r22, @selector(objectForKeyedSubscript:), v8[0]);
    r28 = DYMsg(objc_getClass("NSDictionary"), @selector(class));
    r29 = DYCallSDK(objc_opt_isKindOfClass, r27, r28, v8[0]);
    if (!(r29 & 1)) goto label_0x1c6468;
    r30 = DYMsg(g_data_0x88d6f8, @selector(setObject:forKeyedSubscript:), r27, v8[0]);
    r31 = hook_or_fn_0x1c672c(v8[0], g_data_0x88d700, r27, v8[0]);
    r32 = hook_or_fn_0x1c672c(v8[0], g_data_0x88d710, r27, v8[0]);
    if ((0 + 1) < r25) goto label_0x1c6410;
    r33 = DYMsg(r22, @selector(countByEnumeratingWithState:objects:count:), &local_0xb0, &local_0x230, 16);
    if (r33) goto label_0x1c640c;

label_0x1c6488: ;
    r34 = DYMsg(objc_getClass("NSUserDefaults"), @selector(standardUserDefaults));
    r35 = DYMsg(r34, @selector(arrayForKey:), @"dai_v45_recall_archive_list");
    r36 = DYMsg(objc_getClass("NSArray"), @selector(class));
    r37 = DYCallSDK(objc_opt_isKindOfClass, r35, r36, @"dai_v45_recall_archive_list");
    if (!(r37 & 1)) goto label_0x1c6684;
    r38 = DYMsg(r35, @selector(countByEnumeratingWithState:objects:count:), &local_0x70, &local_0x1b0, 16);
    if (!r38) goto label_0x1c667c;

label_0x1c64fc: ;

label_0x1c6504: ;
    if ((*DYVal(v8)) == (*DYVal(v8))) goto label_0x1c6514;
    r39 = DYCallSDK(objc_enumerationMutation, r35);

label_0x1c6514: ;
    r40 = DYMsg(objc_getClass("NSDictionary"), @selector(class));
    r41 = DYCallSDK(objc_opt_isKindOfClass, v8[0], r40);
    if (!(r41 & 1)) goto label_0x1c6664;
    r42 = DYMsg(v8[0], @selector(objectForKeyedSubscript:), @"msgKey");
    r43 = DYMsg(objc_getClass("NSString"), @selector(class));
    r44 = DYCallSDK(objc_opt_isKindOfClass, r42, r43, @"msgKey");
    if (!(r44 & 1)) goto label_0x1c6568;
    r45 = DYMsg(r42, @selector(length));
    if (!r45) goto label_0x1c6568;
    r46 = hook_or_fn_0x1c672c(r42, g_data_0x88d700, @"msgKey");
    r47 = hook_or_fn_0x1c672c(r42, g_data_0x88d710, @"msgKey");

label_0x1c6568: ;
    r48 = DYMsg(v8[0], @selector(objectForKeyedSubscript:), @"allIds");
    r49 = DYMsg(objc_getClass("NSArray"), @selector(class));
    r50 = DYCallSDK(objc_opt_isKindOfClass, r48, r49, @"allIds");
    if (!(r50 & 1)) goto label_0x1c6610;
    r51 = DYMsg(r48, @selector(countByEnumeratingWithState:objects:count:), &local_0x30, &local_0x130, 16);
    if (!r51) goto label_0x1c6600;

label_0x1c65ac: ;
    if ((*DYVal(v8)) == (*DYVal(v8))) goto label_0x1c65bc;
    r52 = DYCallSDK(objc_enumerationMutation, r48);

label_0x1c65bc: ;
    r53 = DYMsg(objc_getClass("NSString"), @selector(class));
    r54 = DYCallSDK(objc_opt_isKindOfClass, v8[0], r53);
    if (!(r54 & 1)) goto label_0x1c65e8;
    r55 = hook_or_fn_0x1c672c(v8[0], g_data_0x88d700);
    r56 = hook_or_fn_0x1c672c(v8[0], g_data_0x88d710);
    if ((0 + 1) < r51) goto label_0x1c65b0;
    r57 = DYMsg(r48, @selector(countByEnumeratingWithState:objects:count:), &local_0x30, &local_0x130, 16);
    if (r57) goto label_0x1c65ac;

label_0x1c6610: ;
    r58 = DYMsg(v8[0], @selector(objectForKeyedSubscript:), @"summary");
    r59 = DYMsg(objc_getClass("NSString"), @selector(class));
    r60 = DYCallSDK(objc_opt_isKindOfClass, r58, r59, @"summary");
    if (!(r60 & 1)) goto label_0x1c6650;
    r61 = DYMsg(r58, @selector(length));
    if (!r61) goto label_0x1c6650;
    r62 = DYMsg(r58, @selector(hasPrefix:), @"[");
    if ((r62 & 1)) goto label_0x1c6650;
    r63 = DYMsg(g_data_0x88d708, @selector(addObject:), r58);
    if ((0 + 1) < r58) goto label_0x1c6504;
    r64 = DYMsg((0 + 1), @selector(countByEnumeratingWithState:objects:count:), &local_0x70, &local_0x1b0, 16);
    if (r64) goto label_0x1c64fc;
    if (stack_chk_guard != 0x88d000) goto label_0x1c66a4;
    return r48;

label_0x1c66a4: ;

label_0x1c62dc: ;
label_0x1c6318: ;
label_0x1c6334: ;
label_0x1c6410: ;
label_0x1c6468: ;
label_0x1c6484: ;
label_0x1c65b0: ;
label_0x1c65e8: ;
label_0x1c6600: ;
label_0x1c6650: ;
label_0x1c6664: ;
label_0x1c667c: ;
label_0x1c6684: ;
    return (DYVal)DYVal();
}

#pragma mark - @implementation DAIRecallArchiveViewController

@implementation DAIRecallArchiveViewController

// [0x1c5468..0x1c59ac]
- (void)viewDidLoad {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12, r13, r14, r15, r16;
    DYVal r17, r18, r19, r20, r21, r22, r23, r24, r25, r26, r27, r28, r29, r30, r31, r32;
    DYVal r33, r34, r35, r36, r37, r38, r39, r40, r41, r42, r43, r44, r45, r46, r47, r48;
    DYVal r49, r50, r51, r52, r53, r54, r55, r56, r57, r58, r59, r60, r61, r62, r63, r64;
    DYVal r65;
    DYVal stack_chk_guard, v29;
    r1 = DYMsgSuper(self, class_getSuperclass(objc_getClass("DAIRecallArchiveViewController")), @selector(viewDidLoad));
    r2 = DYMsg(objc_getClass("DAITheme"), @selector(canvasBg));
    r3 = DYMsg(self, @selector(view));
    r4 = DYMsg(r3, @selector(setBackgroundColor:), r2);
    r5 = DYMsg(objc_getClass("DAITheme"), @selector(makeTopBarPillButtonWithTitle:target:action:), @"清空", self, @selector(clearAll));
    r6 = DYMsg(objc_getClass("NSArray"), @selector(arrayWithObjects:count:), (v29 - 0x68), 1);
    r7 = DYMsg(objc_getClass("DAITheme"), @selector(buildDYinsTopBarForViewController:title:rightButtons:), self, @"撤回记录", r6);
    r8 = DYMsg(self, @selector(view));
    r9 = DYMsg(r8, @selector(addSubview:), r7);
    r10 = DYMsg(DYMsg(objc_getClass("UITableView"), @selector(alloc)), @selector(initWithFrame:style:), 2, @"撤回记录");
    r11 = DYMsg(self, @selector(setTableView:), r10);
    r12 = DYMsg(self, @selector(tableView));
    r13 = DYMsg(r12, @selector(setTranslatesAutoresizingMaskIntoConstraints:), 0);
    r14 = DYMsg(self, @selector(tableView));
    r15 = DYMsg(r14, @selector(setDataSource:), self);
    r16 = DYMsg(self, @selector(tableView));
    r17 = DYMsg(r16, @selector(setDelegate:), self);
    r18 = DYMsg(objc_getClass("DAITheme"), @selector(canvasBg));
    r19 = DYMsg(self, @selector(tableView));
    r20 = DYMsg(r19, @selector(setBackgroundColor:), r18);
    r21 = DYMsg(objc_getClass("DAITheme"), @selector(separatorColor));
    r22 = DYMsg(self, @selector(tableView));
    r23 = DYMsg(r22, @selector(setSeparatorColor:), r21);
    r24 = DYMsg(self, @selector(view));
    r25 = DYMsg(self, @selector(tableView));
    r26 = DYMsg(r24, @selector(addSubview:), r25);
    r27 = DYMsg(r7, @selector(topAnchor));
    r28 = DYMsg(self, @selector(view));
    r29 = DYMsg(r28, @selector(topAnchor));
    r30 = DYMsg(r27, @selector(constraintEqualToAnchor:), r29);
    r31 = DYMsg(r7, @selector(leadingAnchor));
    r32 = DYMsg(self, @selector(view));
    r33 = DYMsg(r32, @selector(leadingAnchor));
    r34 = DYMsg(r31, @selector(constraintEqualToAnchor:), r33);
    r35 = DYMsg(r7, @selector(trailingAnchor));
    r36 = DYMsg(self, @selector(view));
    r37 = DYMsg(r36, @selector(trailingAnchor));
    r38 = DYMsg(r35, @selector(constraintEqualToAnchor:), r37);
    r39 = DYMsg(r7, @selector(bottomAnchor));
    r40 = DYMsg(self, @selector(view));
    r41 = DYMsg(r40, @selector(safeAreaLayoutGuide));
    r42 = DYMsg(r41, @selector(topAnchor));
    r43 = DYMsg(r39, @selector(constraintEqualToAnchor:constant:), r42, @"撤回记录");
    r44 = DYMsg(self, @selector(tableView));
    r45 = DYMsg(r44, @selector(topAnchor));
    r46 = DYMsg(r7, @selector(bottomAnchor));
    r47 = DYMsg(r45, @selector(constraintEqualToAnchor:), r46);
    r48 = DYMsg(self, @selector(tableView));
    r49 = DYMsg(r48, @selector(leadingAnchor));
    r50 = DYMsg(self, @selector(view));
    r51 = DYMsg(r50, @selector(leadingAnchor));
    r52 = DYMsg(r49, @selector(constraintEqualToAnchor:), r51);
    r53 = DYMsg(self, @selector(tableView));
    r54 = DYMsg(r53, @selector(trailingAnchor));
    r55 = DYMsg(self, @selector(view));
    r56 = DYMsg(r55, @selector(trailingAnchor));
    r57 = DYMsg(r54, @selector(constraintEqualToAnchor:), r56);
    r58 = DYMsg(self, @selector(tableView));
    r59 = DYMsg(r58, @selector(bottomAnchor));
    r60 = DYMsg(self, @selector(view));
    r61 = DYMsg(r60, @selector(bottomAnchor));
    r62 = DYMsg(r59, @selector(constraintEqualToAnchor:), r61);
    r63 = DYMsg(objc_getClass("NSArray"), @selector(arrayWithObjects:count:), (v29 - 0xa8), 8);
    r64 = DYMsg(objc_getClass("NSLayoutConstraint"), @selector(activateConstraints:), r63);
    r65 = DYMsg(self, @selector(reloadRecords));
    if (stack_chk_guard != 0x404b000000000000) goto label_0x1c59a8;
    return;

label_0x1c59a8: ;
    return;
}

// [0x1c59ac..0x1c59f8]
- (void)viewWillAppear:(BOOL)viewWillAppear {
    DYVal r1, r2, r3;
    r1 = DYMsgSuper(self, class_getSuperclass(objc_getClass("DAIRecallArchiveViewController")), @selector(viewWillAppear:), viewWillAppear);
    r2 = DYMsg(self, @selector(navigationController));
    r3 = DYMsg(r2, @selector(setNavigationBarHidden:animated:), 1, viewWillAppear);
    return;
}

// [0x1c59f8..0x1c5a88] // Keys: dai_v45_recall_archive_list
- (void)reloadRecords {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9;
    r1 = DYMsg(objc_getClass("NSUserDefaults"), @selector(standardUserDefaults));
    r2 = DYMsg(r1, @selector(arrayForKey:), @"dai_v45_recall_archive_list");
    r3 = DYMsg(objc_getClass("NSArray"), @selector(class));
    r4 = DYCallSDK(objc_opt_isKindOfClass, r2, r3, @"dai_v45_recall_archive_list");
    if (!(r4 & 1)) goto label_0x1c5a48;
    r5 = DYMsg(r2, @selector(mutableCopy));
    goto label_0x1c5a58;
    r6 = DYMsg(objc_getClass("NSMutableArray"), @selector(array));
    r7 = DYMsg(self, @selector(setItems:), r6);
    r8 = DYMsg(self, @selector(tableView));
    r9 = DYMsg(r8, @selector(reloadData));
    return;

label_0x1c5a48: ;
label_0x1c5a58: ;
    return;
}

// [0x1c5a88..0x1c5b84]
- (void)clearAll {
    DYVal r1, r2, r3, r4, r5, r6;
    DYVal local_0x0, local_0x28;
    DYVal stack_chk_guard;
    r1 = DYMsg(self, @selector(items));
    r2 = DYMsg(r1, @selector(count));
    if (!r2) goto label_0x1c5b70;
    r3 = DYMsg(objc_getClass("DAIInsDialogAction"), @selector(actionWithTitle:style:handler:), @"确认清空", 2, &local_0x0);
    r4 = DYMsg(objc_getClass("DAIInsDialogAction"), @selector(actionWithTitle:style:handler:), @"取消", 3, 0);
    r5 = DYMsg(objc_getClass("NSArray"), @selector(arrayWithObjects:count:), &local_0x28, 2);
    r6 = DYMsg(objc_getClass("DAITheme"), @selector(presentInsActionsDialogFromViewController:symbolName:title:message:actions:), self, @"trash", @"清空撤回记录", @"确定清空所有已留存的撤回记录？", r5);
    if (stack_chk_guard != stack_chk_guard) goto label_0x1c5b80;
    return;

label_0x1c5b80: ;

label_0x1c5b70: ;
    return;
}

// [0x1c5b84..0x1c5b88]
- (NSInteger)numberOfSectionsInTableView:(id)numberOfSectionsInTableView {
    return 1;
}

// [0x1c5b88..0x1c5c08]
- (id)tableView:(id)tableView titleForHeaderInSection:(NSInteger)titleForHeaderInSection {
    DYVal r1, r2, r3, r4, r5;
    r1 = DYMsg(self, @selector(items));
    r2 = DYMsg(r1, @selector(count));
    if (!r2) goto label_0x1c5bf4;
    r3 = DYMsg(self, @selector(items));
    r4 = DYMsg(r3, @selector(count));
    r5 = DYMsg(objc_getClass("NSString"), @selector(stringWithFormat:), @"已留存 %lu 条（轻点复制 · 左滑删除）");
    goto label_0x1c5bf8;

label_0x1c5bf4: ;
    return 0;

label_0x1c5bf8: ;
    return (id)DYVal();
}

// [0x1c5c08..0x1c5c0c]
- (id)tableView:(id)tableView titleForFooterInSection:(NSInteger)titleForFooterInSection {
    return 0;
}

// [0x1c5c0c..0x1c5c38]
- (NSInteger)tableView:(id)tableView numberOfRowsInSection:(NSInteger)numberOfRowsInSection {
    DYVal r1, r2;
    r1 = DYMsg(self, @selector(items));
    r2 = DYMsg(r1, @selector(count));
    return ((r2 > 1) ? r2 : (0 + 1));
}

// [0x1c5c38..0x1c5eb0]
- (id)tableView:(id)tableView cellForRowAtIndexPath:(id)cellForRowAtIndexPath {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12, r13, r14, r15, r16;
    DYVal r17, r18, r19, r20, r21, r22, r23, r24, r25, r26, r27, r28, r29, r30, r31, r32;
    DYVal r33;
    r1 = DYMsg(DYMsg(objc_getClass("UITableViewCell"), @selector(alloc)), @selector(initWithStyle:reuseIdentifier:), 3, 0);
    r2 = DYMsg(objc_getClass("DAITheme"), @selector(styleCell:), r1);
    r3 = DYMsg(self, @selector(items));
    r4 = DYMsg(r3, @selector(count));
    if (!r4) goto label_0x1c5e10;
    r5 = DYMsg(self, @selector(items));
    r6 = DYMsg(cellForRowAtIndexPath, @selector(row));
    r7 = DYMsg(r5, @selector(objectAtIndexedSubscript:), r6);
    r8 = DYMsg(r7, @selector(objectForKeyedSubscript:), @"summary");
    r9 = DYMsg(r1, @selector(textLabel));
    r10 = DYMsg(r9, @selector(setText:), ((r8 == 0) ? DYVal(@"[已撤回消息]" ) : DYVal(r8)));
    r11 = DYMsg(objc_getClass("UIFont"), @selector(systemFontOfSize:weight:), ((r8 == 0) ? DYVal(@"[已撤回消息]" ) : DYVal(r8)), 0);
    r12 = DYMsg(r1, @selector(textLabel));
    r13 = DYMsg(r12, @selector(setFont:), r11);
    r14 = DYMsg(r1, @selector(textLabel));
    r15 = DYMsg(r14, @selector(setNumberOfLines:), 0);
    r16 = DYMsg(r7, @selector(objectForKeyedSubscript:), @"time");
    r17 = DYMsg(r7, @selector(objectForKeyedSubscript:), @"sender");
    r18 = DYMsg(objc_getClass("NSString"), @selector(stringWithFormat:), @"%@ · %@");
    r19 = DYMsg(r1, @selector(detailTextLabel));
    r20 = DYMsg(r19, @selector(setText:), r18);
    r21 = DYMsg(objc_getClass("DAITheme"), @selector(secondaryText));
    r22 = DYMsg(r1, @selector(detailTextLabel));
    r23 = DYMsg(r22, @selector(setTextColor:), r21);
    goto label_0x1c5e9c;
    r24 = DYMsg(r1, @selector(setSelectionStyle:), 0);
    r25 = DYMsg(r1, @selector(textLabel));
    r26 = DYMsg(r25, @selector(setText:), @"暂无撤回记录");
    r27 = DYMsg(objc_getClass("DAITheme"), @selector(secondaryText));
    r28 = DYMsg(r1, @selector(textLabel));
    r29 = DYMsg(r28, @selector(setTextColor:), r27);
    r30 = DYMsg(r1, @selector(detailTextLabel));
    r31 = DYMsg(r30, @selector(setText:), @"开启私信防撤回后，对方撤回的新消息将自动留存并归档于此");
    r32 = DYMsg(r1, @selector(detailTextLabel));
    r33 = DYMsg(r32, @selector(setNumberOfLines:), 0);
    return r1;

label_0x1c5e10: ;
label_0x1c5e9c: ;
    return (id)DYVal();
}

// [0x1c5eb0..0x1c5f9c]
- (void)tableView:(id)tableView didSelectRowAtIndexPath:(id)didSelectRowAtIndexPath {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10;
    DYVal v9;
    r1 = DYMsg(tableView, @selector(deselectRowAtIndexPath:animated:), didSelectRowAtIndexPath, 1);
    r2 = DYMsg(self, @selector(items));
    r3 = DYMsg(r2, @selector(count));
    if (!r3) goto label_0x1c5f90;
    r4 = DYMsg(self, @selector(items));
    r5 = DYMsg(didSelectRowAtIndexPath, @selector(row));
    r6 = DYMsg(r4, @selector(objectAtIndexedSubscript:), r5);
    r7 = DYMsg(r6, @selector(objectForKeyedSubscript:), @"summary");
    r8 = DYMsg(objc_getClass("UIPasteboard"), @selector(generalPasteboard));
    r9 = DYMsg(r8, @selector(setString:), ((r7 == 0) ? DYVal(@"" ) : DYVal(r7)));
    r10 = DYMsg(objc_getClass("DAITheme"), @selector(presentInsDialogFromViewController:symbolName:title:message:primaryButtonTitle:secondaryButtonTitle:onPrimary:onSecondary:), self, @"doc.on.doc", @"已复制原文", ((r7 == 0) ? DYVal(@"" ) : DYVal(r7)), @"好", 0, @selector(iconOnlyMode), v9);

label_0x1c5f90: ;
    return;
}

// [0x1c5f9c..0x1c5fc8]
- (BOOL)tableView:(id)tableView canEditRowAtIndexPath:(id)canEditRowAtIndexPath {
    DYVal r1, r2;
    r1 = DYMsg(self, @selector(items));
    r2 = DYMsg(r1, @selector(count));
    return (r2 != 0);
}

// [0x1c5fc8..0x1c608c] // Keys: dai_v45_recall_archive_list
- (void)tableView:(id)tableView commitEditingStyle:(NSInteger)commitEditingStyle forRowAtIndexPath:(id)forRowAtIndexPath {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11;
    if (commitEditingStyle != 1) goto label_0x1c6080;
    r1 = DYMsg(forRowAtIndexPath, @selector(row));
    r2 = DYMsg(self, @selector(items));
    r3 = DYMsg(r2, @selector(count));
    if (r1 >= r3) goto label_0x1c6080;
    r4 = DYMsg(self, @selector(items));
    r5 = DYMsg(forRowAtIndexPath, @selector(row));
    r6 = DYMsg(r4, @selector(removeObjectAtIndex:), r5);
    r7 = DYMsg(objc_getClass("NSUserDefaults"), @selector(standardUserDefaults));
    r8 = DYMsg(self, @selector(items));
    r9 = DYMsg(r7, @selector(setObject:forKey:), r8, @"dai_v45_recall_archive_list");
    r10 = DYMsg(self, @selector(tableView));
    r11 = DYMsg(r10, @selector(reloadData));

label_0x1c6080: ;
    return;
}

// [0x1c608c..0x1c6098]
- (id)tableView {
    return self->_tableView;
}

// [0x1c6098..0x1c60c4]
- (void)setTableView:(id)tableView {
    self->_tableView = tableView;
    return;
}

// [0x1c60c4..0x1c60d0]
- (id)items {
    return self->_items;
}

// [0x1c60d0..0x1c60fc]
- (void)setItems:(id)items {
    self->_items = items;
    return;
}


@end
