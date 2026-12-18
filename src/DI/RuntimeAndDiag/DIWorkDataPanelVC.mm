// ============================================================================
//  DIWorkDataPanelVC.mm
//  Subsystem : DI / RuntimeAndDiag
//  Hierarchy : DIWorkDataPanelVC : UIViewController <UIGestureRecognizerDelegate>
//  Layout    : Binary Class @ 0x8875f0 | Instance Size: 320 bytes
//  Members   : 41 ivars, 45 properties, 100 methods, 54 helper/hook funcs
//  Pref Keys : DYInsCustomParseEnabled, DYInsCustomParseURL, DYInsWorkDataAPIKey, DYInsWorkDataAPIURL
//  Class Refs: CAGradientLayer, CAShapeLayer, DIInsParsedResult, DIInsParsedStream, DIWorkDataAPIConfigVC, DIWorkDataWindow, DKMediaCandidate, DKMediaSaveItem (+39 more)
// ============================================================================

#import "DYinsHeaders.h"
#import "HostAppHeaders.h"

#pragma mark - Associated Static Helpers, Block Callbacks & Hook Replacements

// [0x3aac98..0x3aad38] // Refs: NSData, NSDictionary, NSJSONSerialization, NSMutableDictionary
DYVal hook_or_fn_0x3aac98(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8;
    r1 = hook_or_fn_0x3aad98(arg0, arg1, arg2, arg3);
    r2 = DYMsg(objc_getClass("NSData"), @selector(dataWithContentsOfFile:), r1);
    r3 = DYMsg(r2, @selector(length));
    if (!r3) goto label_0x3aad10;
    r4 = DYMsg(objc_getClass("NSJSONSerialization"), @selector(JSONObjectWithData:options:error:), r2, 0, 0);
    r5 = DYMsg(objc_getClass("NSDictionary"), @selector(class));
    r6 = DYCallSDK(objc_opt_isKindOfClass, r4, r5, r2, 0);
    if (!(r6 & 1)) goto label_0x3aad0c;
    r7 = DYMsg(r4, @selector(mutableCopy));
    goto label_0x3aad28;

label_0x3aad10: ;
    r8 = DYMsg(objc_getClass("NSMutableDictionary"), @selector(dictionary));
    return r8;

label_0x3aad0c: ;
label_0x3aad28: ;
    return (DYVal)DYVal();
}

// [0x3aad38..0x3aad98] // Refs: NSJSONSerialization
DYVal hook_or_fn_0x3aad38(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4;
    r1 = DYMsg(objc_getClass("NSJSONSerialization"), @selector(dataWithJSONObject:options:error:), ((arg0 == 0) ? DYVal(NSDictionary0__struct ) : DYVal(arg0)), 0, 0);
    r2 = DYMsg(r1, @selector(length));
    if (!r2) goto label_0x3aad8c;
    r3 = hook_or_fn_0x3aad98(r2, arg1, ((arg0 == 0) ? DYVal(NSDictionary0__struct ) : DYVal(arg0)), 0);
    r4 = DYMsg(r1, @selector(writeToFile:atomically:), r3, 1);

label_0x3aad8c: ;
    return r1;
}

// [0x3aad98..0x3aadf0]
DYVal hook_or_fn_0x3aad98(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3;
    r1 = DYCallSDK(NSSearchPathForDirectoriesInDomains, 9, 1, 1, arg3);
    r2 = DYMsg(r1, @selector(firstObject));
    r3 = DYMsg(r2, @selector(stringByAppendingPathComponent:), @"DYins_CustomParseConfig.json");
    return r3;
}

// [0x3aadf0..0x3aae54]
DYVal hook_or_fn_0x3aadf0(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6;
    DYVal local_0x0;
    r1 = DYMsg(arg0[0x20], @selector(dimView));
    r2 = DYMsg(r1, @selector(setAlpha:), 1);
    r3 = DYMsg(arg0[0x20], @selector(cardGlass));
    r4 = DYMsg(r3, @selector(setAlpha:), 1);
    r5 = DYMsg(arg0[0x20], @selector(cardGlass));
    r6 = DYMsg(r5, @selector(setTransform:), &local_0x0);
    return r5;
}

// [0x3aae54..0x3ab008] // Refs: UIButton, UIFont, UIImage, UIImageSymbolConfiguration
DYVal hook_or_fn_0x3aae54(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12, r13, r14, r15, r16;
    DYVal r17, r18, r19, r20, r21, r22;
    DYVal v4, v5, v6;
    double d0 = 0.0, d2 = 0.0;
    r1 = DYMsg(objc_getClass("UIButton"), @selector(buttonWithType:), 1);
    r2 = DYMsg(r1, @selector(setFrame:), CGRectMake(d0, 0.0, d2, 44));
    r3 = DYMsg(r1, @selector(setBackgroundColor:), arg3);
    r4 = DYMsg(r1, @selector(layer));
    r5 = DYMsg(r4, @selector(setCornerRadius:), 22);
    r6 = DYMsg(r1, @selector(layer));
    r7 = DYMsg(r6, @selector(setBorderWidth:), 0.7);
    if (!v5) goto label_0x3aaf34;
    r8 = DYMsg(v5, @selector(CGColor));
    r9 = DYMsg(r1, @selector(layer));
    r10 = DYMsg(r9, @selector(setBorderColor:), r8);
    r11 = DYMsg(r1, @selector(setTintColor:), v4);
    r12 = DYMsg(r1, @selector(setTitleColor:forState:), v4, 0);
    r13 = DYMsg(objc_getClass("UIFont"), @selector(systemFontOfSize:weight:), v4, 0);
    r14 = DYMsg(r1, @selector(titleLabel));
    r15 = DYMsg(r14, @selector(setFont:), r13);
    r16 = DYMsg(r1, @selector(setTitle:forState:), arg1, 0);
    r17 = DYMsg(arg2, @selector(length));
    if (!r17) goto label_0x3aafe8;
    r18 = DYMsg(objc_getClass("UIImageSymbolConfiguration"), @selector(configurationWithPointSize:weight:), 6, 0);
    r19 = DYMsg(objc_getClass("UIImage"), @selector(systemImageNamed:withConfiguration:), arg2, r18);
    r20 = DYMsg(r1, @selector(setImage:forState:), r19, 0);
    r21 = DYMsg(r1, @selector(setImageEdgeInsets:), r19);

label_0x3aafe8: ;
    r22 = DYMsg(r1, @selector(addTarget:action:forControlEvents:), arg0[0x20], v6, 64);
    return r1;

label_0x3aaf34: ;
    return (DYVal)DYVal();
}

// [0x3ab008..0x3ab010]
DYVal hook_or_fn_0x3ab008(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    return DYMsg(arg0[0x20], @selector(layoutCard));
}

// [0x3ab010..0x3ab018]
DYVal hook_or_fn_0x3ab010(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    return DYMsg(arg0[0x20], @selector(layoutCard));
}

// [0x3aecc4..0x3aed30]
DYVal hook_or_fn_0x3aecc4(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6, r7;
    DYVal local_0x0;
    r1 = DYMsg(arg0[0x20], @selector(dimView));
    r2 = DYMsg(r1, @selector(setAlpha:), 0.0);
    r3 = DYMsg(arg0[0x20], @selector(cardGlass));
    r4 = DYMsg(r3, @selector(setAlpha:), 0.0);
    r5 = DYCallSDK(CGAffineTransformMakeScale, r3, arg1, arg2, arg3);
    r6 = DYMsg(arg0[0x20], @selector(cardGlass));
    r7 = DYMsg(r6, @selector(setTransform:), &local_0x0);
    return r6;
}

// [0x3aed30..0x3aed6c] // GlobalBlock struct @ 0x749aa8
DYVal __global_block_invoke_0x3aed30(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2;
    DYVal v0;
    if (!g_data_0x88bc40) goto label_0x3aed64;
    r1 = DYMsg(g_data_0x88bc40, @selector(setHidden:), 1);
    r2 = DYMsg(g_data_0x88bc40, @selector(setRootViewController:), 0);
    g_data_0x88bc40 = 0;
    return g_data_0x88bc40;

label_0x3aed64: ;
    return v0;
}

// [0x3aed6c..0x3aedf4] // Refs: UIImpactFeedbackGenerator, UIPasteboard
DYVal hook_or_fn_0x3aed6c(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6, r7;
    r1 = DYMsg(arg0, @selector(length));
    if (!r1) goto label_0x3aede0;
    r2 = DYMsg(objc_getClass("UIPasteboard"), @selector(generalPasteboard));
    r3 = DYMsg(r2, @selector(setString:), arg0);
    r4 = DYMsg(DYMsg(objc_getClass("UIImpactFeedbackGenerator"), @selector(alloc)), @selector(initWithStyle:), 0);
    r5 = DYMsg(r4, @selector(impactOccurred));
    r6 = DYMsg(arg1, @selector(length));
    r7 = hook_or_fn_0x3aaaf4(((r6 == 0) ? DYVal(@"已复制" ) : DYVal(arg1)), 2, arg2, arg3);
    return arg0;

label_0x3aede0: ;
    return (DYVal)DYVal();
}

// [0x3aedf4..0x3aee18]
DYVal hook_or_fn_0x3aedf4(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1;
    r1 = DYMsg(*(arg0 + 0x20), @selector(queryRemotePlayCountIfConfiguredWithTopPrompt:), 1);
    return *(arg0 + 0x20);
}

// [0x3aee18..0x3aee70]
DYVal hook_or_fn_0x3aee18(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1;
    DYVal local_0x0;
    r1 = DYCallSDK(dispatch_async, dispatch_main_q, &local_0x0, arg2, arg3);
    return arg0;
}

// [0x3aee70..0x3aef90] // Refs: DIWorkDataAPIConfigVC, DIWorkDataWindow, UIColor
DYVal hook_or_fn_0x3aee70(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12, r13, r14, r15, r16;
    r1 = hook_or_fn_0x3aef90(arg0[0x20], arg1, arg2, arg3);
    if (!arg0[0x20]) goto label_0x3aeea8;
    goto label_0x3aeec0;

label_0x3aeea8: ;
    r2 = DYMsg(r1, @selector(windowScene));
    if (!r2) goto label_0x3aef84;

label_0x3aeec0: ;
    if (!g_data_0x88bc48) goto label_0x3aeeec;
    r3 = DYMsg(g_data_0x88bc48, @selector(setAllowKeyInput:), 0);
    r4 = DYMsg(g_data_0x88bc48, @selector(setHidden:), 1);
    r5 = DYMsg(g_data_0x88bc48, @selector(setRootViewController:), 0);
    g_data_0x88bc48 = 0;
    r6 = DYMsg(DYMsg(objc_getClass("DIWorkDataWindow"), @selector(alloc)), @selector(initWithWindowScene:), r2);
    r7 = DYMsg(r6, @selector(setAllowKeyInput:), 1);
    r8 = DYMsg(r6, @selector(setWindowLevel:), 1);
    r9 = DYMsg(objc_getClass("UIColor"), @selector(clearColor));
    r10 = DYMsg(r6, @selector(setBackgroundColor:), r9);
    r11 = DYMsg(objc_getClass("DIWorkDataAPIConfigVC"), @selector(new));
    r12 = DYMsg(r11, @selector(setTargetScene:), r2);
    r13 = DYMsg(r11, @selector(setPreviousKeyWindow:), r1);
    r14 = DYMsg(r11, @selector(setOnSaved:), arg0[0x28]);
    r15 = DYMsg(r6, @selector(setRootViewController:), r11);
    g_data_0x88bc48 = r6;
    r16 = DYMsg(r6, @selector(makeKeyAndVisible));

label_0x3aef84: ;
    return r1;

label_0x3aeeec: ;
    return (DYVal)DYVal();
}

// [0x3aef90..0x3af1bc] // Refs: UIApplication, UIWindowScene
DYVal hook_or_fn_0x3aef90(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12, r13, r14, r15, r16;
    DYVal r17, r18, r19, r20, r21, r22, r23, r24, r25;
    DYVal local_0x0, local_0x100, local_0x180, local_0x200, local_0x40, local_0x80, local_0xc0;
    DYVal stack_chk_guard, v29, v8;
    double d0 = 0.0, d8 = 0.0;
    if (!arg0) goto label_0x3af094;
    r1 = DYMsg(arg0, @selector(windows));
    r2 = DYMsg(r1, @selector(countByEnumeratingWithState:objects:count:), &local_0xc0, (v29 - 0xf0), 16);
    if (!r2) goto label_0x3af01c;

label_0x3aefd8: ;

label_0x3aefdc: ;
    if ((*DYVal(v8)) == (*stack_chk_guard)) goto label_0x3aefec;
    r3 = DYCallSDK(objc_enumerationMutation, r1);

label_0x3aefec: ;
    r4 = DYMsg(v8[0], @selector(isKeyWindow));
    if (!r4) goto label_0x3af004;
    r5 = DYMsg(v8[0], @selector(isHidden));
    if (!r5) goto label_0x3af188;
    if ((0 + 1) < r2) goto label_0x3aefdc;
    r6 = DYMsg(r1, @selector(countByEnumeratingWithState:objects:count:), &local_0xc0, (v29 - 0xf0), 16);
    if (r6) goto label_0x3aefd8;
    r7 = DYMsg(arg0, @selector(windows));
    r8 = DYMsg(r7, @selector(countByEnumeratingWithState:objects:count:), &local_0x80, &local_0x200, 16);
    if (!r8) goto label_0x3af090;

label_0x3af04c: ;
    if ((*DYVal(v8)) == (*DYVal(v8))) goto label_0x3af05c;
    r9 = DYCallSDK(objc_enumerationMutation, r7);

label_0x3af05c: ;
    r10 = DYMsg(v8[0], @selector(isHidden));
    if ((r10 & 1)) goto label_0x3af078;
    r11 = DYMsg(v8[0], @selector(windowLevel));
    if (d0 == d8) goto label_0x3af188;
    if ((0 + 1) < r8) goto label_0x3af050;
    r12 = DYMsg(r7, @selector(countByEnumeratingWithState:objects:count:), &local_0x80, &local_0x200, 16);
    if (r12) goto label_0x3af04c;
    r13 = DYMsg(objc_getClass("UIApplication"), @selector(sharedApplication));
    r14 = DYMsg(r13, @selector(connectedScenes));
    r15 = DYMsg(r14, @selector(countByEnumeratingWithState:objects:count:), &local_0x40, &local_0x180, 16);
    if (!r15) goto label_0x3af180;

label_0x3af0d8: ;
    if ((*DYVal(v8)) == @selector(iconOnlyMode)) goto label_0x3af0e8;
    r16 = DYCallSDK(objc_enumerationMutation, r14);
    r17 = DYMsg(objc_getClass("UIWindowScene"), @selector(class));
    r18 = DYCallSDK(objc_opt_isKindOfClass, (*DYVal(v8))[0], r17);
    if (!(r18 & 1)) goto label_0x3af168;
    r19 = DYMsg((*DYVal(v8))[0], @selector(windows));
    r20 = DYMsg(r19, @selector(countByEnumeratingWithState:objects:count:), &local_0x0, &local_0x100, 16);
    if (!r20) goto label_0x3af160;

label_0x3af124: ;
    if ((*DYVal(v8)) == (*(*DYVal(v8)))) goto label_0x3af134;
    r21 = DYCallSDK(objc_enumerationMutation, r19);
    r22 = DYMsg((*DYVal(v8))[0], @selector(isKeyWindow));
    if (!r22) goto label_0x3af148;
    r23 = DYMsg((*DYVal(v8))[0], @selector(isHidden));
    if (!r23) goto label_0x3af190;
    if ((0 + 1) < r20) goto label_0x3af128;
    r24 = DYMsg(r19, @selector(countByEnumeratingWithState:objects:count:), &local_0x0, &local_0x100, 16);
    if (r24) goto label_0x3af124;
    if ((0 + 1) < r15) goto label_0x3af0dc;
    r25 = DYMsg(r14, @selector(countByEnumeratingWithState:objects:count:), &local_0x40, &local_0x180, 16);
    if (r25) goto label_0x3af0d8;

label_0x3af180: ;
    goto label_0x3af198;
    goto label_0x3af198;
    if (stack_chk_guard != v8) goto label_0x3af1b8;
    return 0;

label_0x3af1b8: ;

label_0x3af004: ;
label_0x3af01c: ;
label_0x3af050: ;
label_0x3af078: ;
label_0x3af090: ;
label_0x3af094: ;
label_0x3af0dc: ;
label_0x3af0e8: ;
label_0x3af128: ;
label_0x3af134: ;
label_0x3af148: ;
label_0x3af160: ;
label_0x3af168: ;
label_0x3af188: ;
label_0x3af190: ;
label_0x3af198: ;
    return (DYVal)DYVal();
}

// [0x3af1bc..0x3af310] // Refs: NSMutableArray, NSString
DYVal hook_or_fn_0x3af1bc(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12, r13, r14, r15, r16;
    DYVal v1, v3;
    r1 = DYMsg(objc_getClass("NSMutableArray"), @selector(array));
    r2 = DYMsg(arg1, @selector(length));
    if (r2) goto label_0x3af284;
    r3 = DYMsg(arg2, @selector(length));
    if (!r3) goto label_0x3af284;
    r4 = DYMsg(objc_getClass("NSString"), @selector(stringWithFormat:), @"https://api.tikhub.io/api/v1/douyin/app/v3/fetch_video_statistics?aweme_ids=%@");
    r5 = DYMsg(r1, @selector(addObject:), r4);
    r6 = DYMsg(objc_getClass("NSString"), @selector(stringWithFormat:), @"https://api.tikhub.dev/api/v1/douyin/app/v3/fetch_video_statistics?aweme_ids=%@");
    r7 = DYMsg(r1, @selector(addObject:), r6);
    r8 = DYMsg(objc_getClass("NSString"), @selector(stringWithFormat:), @"https://api.tikhub.io/api/v1/douyin/app/v3/fetch_one_video?aweme_id=%@");
    r9 = DYMsg(r1, @selector(addObject:), r8);
    r10 = DYMsg(objc_getClass("NSString"), @selector(stringWithFormat:), @"https://api.tikhub.dev/api/v1/douyin/app/v3/fetch_one_video?aweme_id=%@");
    goto label_0x3af2e4;
    r11 = DYMsg(arg1, @selector(length));
    if (!r11) goto label_0x3af2f0;
    r12 = hook_or_fn_0x3afb40(arg1, arg0, @"https://api.tikhub.dev/api/v1/douyin/app/v3/fetch_one_video?aweme_id=%@", arg3);
    r13 = DYMsg(arg2, @selector(length));
    if (!r13) goto label_0x3af2e0;
    r14 = DYMsg(r12, @selector(containsString:), @"{key}");
    if (!r14) goto label_0x3af2e0;
    r15 = DYMsg(r12, @selector(stringByReplacingOccurrencesOfString:withString:), @"{key}", arg2);
    goto label_0x3af2e4;

label_0x3af2e0: ;
    r16 = DYMsg(r1, @selector(addObject:), r15);
    goto label_0x3af2f4;

label_0x3af2f0: ;

label_0x3af2f4: ;
    *arg3 = 0;
    return r1;

label_0x3af284: ;
label_0x3af2e4: ;
    return (DYVal)DYVal();
}

// [0x3af310..0x3af314]
DYVal hook_or_fn_0x3af310(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    *(arg0 + 0x28) = arg1[0x28];
    *(arg1 + 0x28) = 0;
    return arg0;
}

// [0x3af314..0x3af318]
DYVal hook_or_fn_0x3af314(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    return arg0[0x28];
}

// [0x3af318..0x3af360]
DYVal hook_or_fn_0x3af318(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal v0, v8;
    if (!(arg0[0x28][0x8][0x18] & 1)) goto label_0x3af32c;
    return arg0;

label_0x3af32c: ;
    *(v8 + 0x18) = 1;
    if (!v0[0x30][0x8][0x28]) goto label_0x3af350;
    return DYMsg(v0[0x30][0x8][0x28], @selector(dismiss));

label_0x3af350: ;
    return hook_or_fn_0x02e578(@"di_work_data_load", v0[0x20]);
}

// [0x3af360..0x3af364]
DYVal hook_or_fn_0x3af360(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    return arg0[0x20][0x8][0x18];
}

// [0x3af364..0x3af4c8]
DYVal hook_or_fn_0x3af364(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12, r13, r14, r15, r16;
    DYVal r17;
    DYVal v0;
    if (!arg0[0x28][0x8][0x28]) goto label_0x3af38c;
    r1 = DYMsg(arg0[0x28][0x8][0x28], @selector(dismiss));
    goto label_0x3af3a0;

label_0x3af38c: ;
    if (arg0[0x38] != 1) goto label_0x3af3a0;
    r2 = hook_or_fn_0x02e578(@"di_work_data_load", arg0[0x20]);
    if (!*(arg0 + 0x30)) goto label_0x3af4bc;
    r3 = DYMsg(*(arg0 + 0x30), @selector(setQueryingRemote:), 0);
    if (arg1 < 1) goto label_0x3af4a0;
    r4 = DYMsg(*(arg0 + 0x30), @selector(setPlayCount:), arg1);
    r5 = DYMsg(*(arg0 + 0x30), @selector(setRemoteFailed:), 0);
    if (!arg2) goto label_0x3af4ac;
    r6 = hook_or_fn_0x3af844(arg2, @[@"digg_count", @"diggCount"], 0);
    r7 = hook_or_fn_0x3af844(arg2, @[@"comment_count", @"commentCount"], 0);
    r8 = hook_or_fn_0x3af844(arg2, @[@"collect_count", @"collectCount", @"favorite_count", @"favoriteCount"], 0);
    r9 = hook_or_fn_0x3af844(arg2, @[@"share_count", @"shareCount"], 0);
    r10 = hook_or_fn_0x3af844(arg2, @[@"download_count", @"downloadCount"], 0);
    if (!r6) goto label_0x3af450;
    r11 = DYMsg(*(arg0 + 0x30), @selector(setDiggCount:), r6);

label_0x3af450: ;
    if (!r7) goto label_0x3af464;
    r12 = DYMsg(*(arg0 + 0x30), @selector(setCommentCount:), r7);

label_0x3af464: ;
    if (!r8) goto label_0x3af478;
    r13 = DYMsg(*(arg0 + 0x30), @selector(setCollectCount:), r8);

label_0x3af478: ;
    if (!r9) goto label_0x3af48c;
    r14 = DYMsg(*(arg0 + 0x30), @selector(setShareCount:), r9);

label_0x3af48c: ;
    if (!r10) goto label_0x3af4ac;
    r15 = DYMsg(*(arg0 + 0x30), @selector(setDownloadCount:), r10);
    goto label_0x3af4a8;

label_0x3af4a0: ;
    r16 = DYMsg(v0, @selector(setRemoteFailed:), 1);
    r17 = DYMsg(*(arg0 + 0x30), @selector(refreshStatGridValues));

label_0x3af4bc: ;
    return arg2;

label_0x3af3a0: ;
label_0x3af4a8: ;
label_0x3af4ac: ;
    return (DYVal)DYVal();
}

// [0x3af4c8..0x3af6fc] // Refs: NSMutableURLRequest, NSURL, NSURLSession
DYVal hook_or_fn_0x3af4c8(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12, r13, r14, r15, r16;
    DYVal r17;
    DYVal local_0x0, local_0x50;
    DYVal v4;
    if (!v4) goto label_0x3af50c;
    r1 = (v4[0x10])(v4, arg1, arg2, arg3);
    if ((r1 & 1)) goto label_0x3af6e4;
    r2 = DYMsg(arg0, @selector(count));
    if (arg1 >= r2) goto label_0x3af5ac;
    r3 = DYMsg(arg0, @selector(objectAtIndexedSubscript:), arg1);
    r4 = DYMsg(objc_getClass("NSURL"), @selector(URLWithString:), r3);
    if (!r4) goto label_0x3af5f0;
    r5 = DYMsg(objc_getClass("NSMutableURLRequest"), @selector(requestWithURL:cachePolicy:timeoutInterval:), r4, 1, v4);
    r6 = DYMsg(r5, @selector(setValue:forHTTPHeaderField:), @"application/json, */*", @"Accept");
    r7 = DYMsg(arg2, @selector(length));
    if (!r7) goto label_0x3af650;
    r8 = DYMsg(arg2, @selector(lowercaseString));
    r9 = DYMsg(r8, @selector(hasPrefix:), @"bearer ");
    if (!r9) goto label_0x3af608;
    goto label_0x3af624;
    r10 = DYCallSDK(dispatch_async, dispatch_main_q, &local_0x50, @"bearer ", @"Accept");
    goto label_0x3af6e0;

label_0x3af5f0: ;
    r11 = hook_or_fn_0x3af4c8(arg0, (arg1 + 1), arg2, arg3);
    goto label_0x3af6e0;

label_0x3af608: ;
    r12 = DYMsg(@"Bearer ", @selector(stringByAppendingString:), arg2);
    r13 = DYMsg(r5, @selector(setValue:forHTTPHeaderField:), r12, @"Authorization");
    if ((arg3 & 1)) goto label_0x3af64c;
    r14 = DYMsg(r5, @selector(setValue:forHTTPHeaderField:), arg2, @"X-API-Key");

label_0x3af650: ;
    r15 = DYMsg(objc_getClass("NSURLSession"), @selector(sharedSession));
    r16 = DYMsg(r15, @selector(dataTaskWithRequest:completionHandler:), r5, &local_0x0);
    r17 = DYMsg(r16, @selector(resume));
    return arg0;

label_0x3af50c: ;
label_0x3af5ac: ;
label_0x3af624: ;
label_0x3af64c: ;
label_0x3af6e0: ;
label_0x3af6e4: ;
    return (DYVal)DYVal();
}

// [0x3af6fc..0x3af73c]
DYVal hook_or_fn_0x3af6fc(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal v0;
    if (!arg0[0x20]) goto label_0x3af718;
    return (arg0[0x20][0x10])(arg0[0x20], arg1, arg2, arg3);
    if ((arg0[0x20] & 1)) goto label_0x3af734;

label_0x3af718: ;
    if (!arg0[0x28]) goto label_0x3af734;
    return (arg0[0x28][0x10])(arg0[0x28], 0, 0, arg0[0x28][0x10]);

label_0x3af734: ;
    return v0;
}

// [0x3af73c..0x3af844] // Refs: NSDictionary, NSJSONSerialization
DYVal hook_or_fn_0x3af73c(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6, r7;
    DYVal local_0x0;
    DYVal v8;
    if (!arg0[0x30]) goto label_0x3af76c;
    return (arg0[0x30][0x10])(arg0[0x30], arg1, arg2, arg3);
    if ((arg0[0x30] & 1)) goto label_0x3af830;

label_0x3af76c: ;
    if (arg3) goto label_0x3af818;
    r1 = DYMsg(arg1, @selector(length));
    if (!r1) goto label_0x3af818;
    r2 = DYMsg(objc_getClass("NSJSONSerialization"), @selector(JSONObjectWithData:options:error:), arg1, 0, 0);
    r3 = DYMsg(objc_getClass("NSDictionary"), @selector(class));
    r4 = DYCallSDK(objc_opt_isKindOfClass, r2, r3, arg1, 0);
    if (!(r4 & 1)) goto label_0x3af814;
    r5 = hook_or_fn_0x3af844(r2, @[@"play_count_exact", @"play_count", @"playCount", @"play_count_fuzzy", @"view_count", @"views"], 0, 0);
    if (!r5) goto label_0x3af814;
    r6 = DYCallSDK(dispatch_async, dispatch_main_q, &local_0x0, 0, 0);
    goto label_0x3af830;

label_0x3af818: ;
    r7 = hook_or_fn_0x3af4c8((v8 + 1), arg0[0x38][0x48]);
    return arg1;

label_0x3af814: ;
label_0x3af830: ;
    return (DYVal)DYVal();
}

// [0x3af844..0x3afa54] // Refs: NSArray, NSDictionary
DYVal hook_or_fn_0x3af844(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12, r13, r14, r15, r16;
    DYVal r17, r18, r19;
    DYVal local_0x0, local_0x158, local_0x4f, local_0x50, local_0x90, local_0xd8;
    DYVal stack_chk_guard, v29, v30, v8;
    if (!arg0) goto label_0x3afa30;
    if (arg2 == 7) goto label_0x3afa30;
    r1 = DYMsg(objc_getClass("NSArray"), @selector(class));
    r2 = DYCallSDK(objc_opt_isKindOfClass, arg0, r1, arg2, v30);
    if (!(r2 & 1)) goto label_0x3af8e8;
    r3 = DYMsg(arg0, @selector(countByEnumeratingWithState:objects:count:), &local_0x90, (v29 - 0xd8), 16);
    if (!r3) goto label_0x3afa10;

label_0x3af8a4: ;
    if ((*DYVal(v8)) == @selector(iconOnlyMode)) goto label_0x3af8b4;
    r4 = DYCallSDK(objc_enumerationMutation, arg0);

label_0x3af8b4: ;
    r5 = hook_or_fn_0x3af844(v8[0], arg1, (arg2 + 1));
    if (r5) goto label_0x3afa18;
    if ((0 + 1) < r3) goto label_0x3af8a8;
    r6 = DYMsg(arg0, @selector(countByEnumeratingWithState:objects:count:), &local_0x90, (v29 - 0xd8), 16);
    if (r6) goto label_0x3af8a4;
    goto label_0x3afa10;
    r7 = DYMsg(objc_getClass("NSDictionary"), @selector(class));
    r8 = DYCallSDK(objc_opt_isKindOfClass, arg0, r7, &local_0x90, (v29 - 0xd8));
    if (!(r8 & 1)) goto label_0x3afa20;
    r9 = DYMsg(arg1, @selector(countByEnumeratingWithState:objects:count:), &local_0x50, &local_0x158, 16);
    if (!r9) goto label_0x3af978;

label_0x3af914: ;
    if ((*DYVal(v8)) == @selector(iconOnlyMode)) goto label_0x3af924;
    r10 = DYCallSDK(objc_enumerationMutation, arg1);

label_0x3af924: ;
    r11 = DYMsg(arg0, @selector(objectForKeyedSubscript:), v8[0]);
    r12 = hook_or_fn_0x3afa98(r11, &local_0x4f, v8[0]);
    if (0 > 1) goto label_0x3afa28;
    if ((0 + 1) < r9) goto label_0x3af918;
    r13 = DYMsg(arg1, @selector(countByEnumeratingWithState:objects:count:), &local_0x50, &local_0x158, 16);
    if (r13) goto label_0x3af914;
    r14 = DYMsg(@[@"statistics_list", @"statistics", @"stats", @"data", @"result", @"aweme_detail", @"aweme_list", @"video_info", @"item"], @selector(countByEnumeratingWithState:objects:count:), &local_0x0, &local_0xd8, 16);
    if (!r14) goto label_0x3afa10;

label_0x3af9a4: ;
    if ((*DYVal(v8)) == (*0)) goto label_0x3af9b4;
    r15 = DYCallSDK(objc_enumerationMutation, @[@"statistics_list", @"statistics", @"stats", @"data", @"result", @"aweme_detail", @"aweme_list", @"video_info", @"item"]);
    r16 = DYMsg(arg0, @selector(objectForKeyedSubscript:), (*DYVal(v8))[0]);
    if (!r16) goto label_0x3af9f4;
    r17 = DYMsg(arg0, @selector(objectForKeyedSubscript:), (*DYVal(v8))[0]);
    r18 = hook_or_fn_0x3af844(r17, arg1, (arg2 + 1));
    if (r18) goto label_0x3afa2c;
    if ((0 + 1) < r14) goto label_0x3af9a8;
    r19 = DYMsg(@[@"statistics_list", @"statistics", @"stats", @"data", @"result", @"aweme_detail", @"aweme_list", @"video_info", @"item"], @selector(countByEnumeratingWithState:objects:count:), &local_0x0, &local_0xd8, 16);
    if (r19) goto label_0x3af9a4;

label_0x3afa10: ;
    goto label_0x3afa2c;

label_0x3afa18: ;
    goto label_0x3afa2c;

label_0x3afa20: ;
    goto label_0x3afa30;
    if (stack_chk_guard != v8) goto label_0x3afa50;
    return 0;

label_0x3afa50: ;

label_0x3af8a8: ;
label_0x3af8e8: ;
label_0x3af918: ;
label_0x3af978: ;
label_0x3af9a8: ;
label_0x3af9b4: ;
label_0x3af9f4: ;
label_0x3afa28: ;
label_0x3afa2c: ;
label_0x3afa30: ;
    return (DYVal)DYVal();
}

// [0x3afa54..0x3afa98]
DYVal hook_or_fn_0x3afa54(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal v0;
    if (!arg0[0x28]) goto label_0x3afa70;
    return (arg0[0x28][0x10])(arg0[0x28], arg1, arg2, arg3);
    if ((arg0[0x28] & 1)) goto label_0x3afa90;

label_0x3afa70: ;
    if (!arg0[0x30]) goto label_0x3afa90;
    return (arg0[0x30][0x10])(arg0[0x30], arg0[0x38], arg0[0x20], arg0[0x30][0x10]);

label_0x3afa90: ;
    return v0;
}

// [0x3afa98..0x3afb40] // Refs: NSNumber, NSScanner, NSString
DYVal hook_or_fn_0x3afa98(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8;
    DYVal local_0x8;
    r1 = DYMsg(objc_getClass("NSNumber"), @selector(class));
    r2 = DYCallSDK(objc_opt_isKindOfClass, arg0, r1, arg2, arg3);
    if (!(r2 & 1)) goto label_0x3afad0;
    if (!arg1) goto label_0x3afac4;
    *arg1 = 1;
    r3 = DYMsg(arg0, @selector(longLongValue));
    goto label_0x3afb30;
    r4 = DYMsg(objc_getClass("NSString"), @selector(class));
    r5 = DYCallSDK(objc_opt_isKindOfClass, arg0, r4, arg2, arg3);
    if (!(r5 & 1)) goto label_0x3afb24;
    r6 = DYMsg(arg0, @selector(length));
    if (!r6) goto label_0x3afb24;
    r7 = DYMsg(objc_getClass("NSScanner"), @selector(scannerWithString:), arg0);
    r8 = DYMsg(r7, @selector(scanLongLong:), &local_0x8);
    if (!r8) goto label_0x3afb20;
    if (!arg1) goto label_0x3afb14;
    *arg1 = 1;

label_0x3afb14: ;
    goto label_0x3afb30;

label_0x3afb24: ;
    if (!arg1) goto label_0x3afb30;
    *arg1 = 0;
    return 0;

label_0x3afac4: ;
label_0x3afad0: ;
label_0x3afb20: ;
label_0x3afb30: ;
    return (DYVal)DYVal();
}

// [0x3afb40..0x3afc58] // Refs: NSCharacterSet, NSString
DYVal hook_or_fn_0x3afb40(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10;
    r1 = DYMsg(objc_getClass("NSString"), @selector(stringWithFormat:), @"https://www.douyin.com/video/%@");
    r2 = DYMsg(objc_getClass("NSCharacterSet"), @selector(URLQueryAllowedCharacterSet));
    r3 = DYMsg(r2, @selector(mutableCopy));
    r4 = DYMsg(r3, @selector(removeCharactersInString:), @":/?#[]@!$&'()*+,;=");
    r5 = DYMsg(r1, @selector(stringByAddingPercentEncodingWithAllowedCharacters:), r3);
    r6 = DYMsg(arg0, @selector(containsString:), @"{url}");
    if ((r6 & 1)) goto label_0x3afbe4;
    r7 = DYMsg(arg0, @selector(containsString:), @"{id}");
    if (!r7) goto label_0x3afc24;

label_0x3afbe4: ;
    r8 = DYMsg(arg0, @selector(stringByReplacingOccurrencesOfString:withString:), @"{url}", ((r5 == 0) ? DYVal(r1 ) : DYVal(r5)));
    r9 = DYMsg(r8, @selector(stringByReplacingOccurrencesOfString:withString:), @"{id}", arg1);
    goto label_0x3afc38;
    r10 = DYMsg(arg0, @selector(stringByAppendingString:), ((r5 == 0) ? DYVal(r1 ) : DYVal(r5)));
    return r10;

label_0x3afc24: ;
label_0x3afc38: ;
    return (DYVal)DYVal();
}

// [0x3afc58..0x3afcd4] // Refs: NSString
DYVal hook_or_fn_0x3afc58(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1;
    DYVal v2, v8;
    if (arg0 < 0x5f5e100) goto label_0x3afc8c;
    goto label_0x3afcbc;
    if (arg0 < 0x2710) goto label_0x3afcb8;
    goto label_0x3afcbc;

label_0x3afcbc: ;
    r1 = DYMsg(v8, @selector(stringWithFormat:), v2);
    return r1;

label_0x3afc8c: ;
label_0x3afcb8: ;
    return (DYVal)DYVal();
}

// [0x3afcd4..0x3afdd8] // Keys: DYInsWorkDataAPIKey, DYInsWorkDataAPIURL | Refs: NSCharacterSet, NSUserDefaults
DYVal hook_or_fn_0x3afcd4(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9;
    r1 = DYMsg(objc_getClass("NSUserDefaults"), @selector(standardUserDefaults));
    r2 = DYMsg(r1, @selector(stringForKey:), @"DYInsWorkDataAPIKey");
    r3 = DYMsg(objc_getClass("NSCharacterSet"), @selector(whitespaceAndNewlineCharacterSet));
    r4 = DYMsg(r2, @selector(stringByTrimmingCharactersInSet:), r3);
    r5 = DYMsg(r1, @selector(stringForKey:), @"DYInsWorkDataAPIURL");
    r6 = DYMsg(objc_getClass("NSCharacterSet"), @selector(whitespaceAndNewlineCharacterSet));
    r7 = DYMsg(r5, @selector(stringByTrimmingCharactersInSet:), r6);
    r8 = DYMsg(((r4 == 0) ? DYVal(@"" ) : DYVal(r4)), @selector(length));
    if (!r8) goto label_0x3afdb4;
    goto label_0x3afdc0;
    r9 = DYMsg(((r7 == 0) ? DYVal(@"" ) : DYVal(r7)), @selector(length));
    return (r9 != 0);

label_0x3afdb4: ;
label_0x3afdc0: ;
    return (DYVal)DYVal();
}

// [0x3afdd8..0x3afeac] // Refs: UIView
DYVal hook_or_fn_0x3afdd8(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12, r13;
    double d0 = 0.0, d1 = 0.0, d2 = 0.0, d3 = 0.0;
    r1 = DYMsg(DYMsg(objc_getClass("UIView"), @selector(alloc)), @selector(initWithFrame:), CGRectMake(d0, d1, d2, d3));
    r2 = DYMsg(r1, @selector(setBackgroundColor:), arg0[0x20]);
    r3 = DYMsg(r1, @selector(layer));
    r4 = DYMsg(r3, @selector(setCornerRadius:), 14);
    r5 = DYMsg(r1, @selector(layer));
    r6 = DYMsg(r5, @selector(setCornerCurve:), DYVal(kCACornerCurveContinuous));
    r7 = DYMsg(r1, @selector(layer));
    r8 = DYMsg(r7, @selector(setBorderWidth:), 0.6);
    r9 = DYMsg(arg0[0x28], @selector(CGColor));
    r10 = DYMsg(r1, @selector(layer));
    r11 = DYMsg(r10, @selector(setBorderColor:), r9);
    r12 = DYMsg(arg0[0x30], @selector(scrollContent));
    r13 = DYMsg(r12, @selector(addSubview:), r1);
    return r1;
}

// [0x3afeac..0x3affd0] // Refs: UIButton, UIFont
DYVal hook_or_fn_0x3afeac(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12, r13;
    double d0 = 0.0, d1 = 0.0, d2 = 0.0;
    r1 = DYMsg(objc_getClass("UIButton"), @selector(buttonWithType:), 0);
    r2 = DYMsg(r1, @selector(setFrame:), CGRectMake(d0, d1, d2, 18));
    r3 = DYMsg(r1, @selector(setContentHorizontalAlignment:), 1);
    r4 = DYMsg(r1, @selector(setTitle:forState:), arg1, 0);
    r5 = DYMsg(r1, @selector(setTitleColor:forState:), arg0[0x20], 0);
    r6 = DYMsg(objc_getClass("UIFont"), @selector(monospacedDigitSystemFontOfSize:weight:), arg0[0x20], 0);
    r7 = DYMsg(r1, @selector(titleLabel));
    r8 = DYMsg(r7, @selector(setFont:), r6);
    r9 = DYMsg(r1, @selector(titleLabel));
    r10 = DYMsg(r9, @selector(setLineBreakMode:), 4);
    r11 = DYCallSDK(objc_setAssociatedObject, r1, "copyVal", ((arg2 == 0) ? DYVal(@"" ) : DYVal(arg2)), 3);
    r12 = DYCallSDK(objc_setAssociatedObject, r1, "copyToast", ((arg3 == 0) ? DYVal(@"已复制" ) : DYVal(arg3)), 3);
    r13 = DYMsg(r1, @selector(addTarget:action:forControlEvents:), arg0[0x28], @selector(handleCopyTaggedBtn:), 64);
    return r1;
}

// [0x3affd0..0x3b0058] // Refs: UIImage
DYVal hook_or_fn_0x3affd0(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3;
    DYVal local_0x0;
    if (arg3) goto label_0x3b004c;
    r1 = DYMsg(arg1, @selector(length));
    if (r1 < 64) goto label_0x3b004c;
    r2 = DYMsg(objc_getClass("UIImage"), @selector(imageWithData:), arg1);
    if (!r2) goto label_0x3b0048;
    r3 = DYCallSDK(dispatch_async, dispatch_main_q, &local_0x0, arg1, arg3);
    return arg1;

label_0x3b0048: ;
label_0x3b004c: ;
    return (DYVal)DYVal();
}

// [0x3b0058..0x3b00a0]
DYVal hook_or_fn_0x3b0058(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3;
    r1 = DYMsg(*(arg0 + 0x28), @selector(setLoadedAvatarImage:), arg0[0x20]);
    r2 = DYMsg(*(arg0 + 0x28), @selector(avatarIV));
    r3 = DYMsg(r2, @selector(setImage:), arg0[0x20]);
    return *(arg0 + 0x28);
}

// [0x3b00a0..0x3b0104]
DYVal hook_or_fn_0x3b00a0(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6;
    DYVal local_0x0;
    r1 = DYMsg(arg0[0x20], @selector(dimView));
    r2 = DYMsg(r1, @selector(setAlpha:), 1);
    r3 = DYMsg(arg0[0x20], @selector(cardGlass));
    r4 = DYMsg(r3, @selector(setAlpha:), 1);
    r5 = DYMsg(arg0[0x20], @selector(cardGlass));
    r6 = DYMsg(r5, @selector(setTransform:), &local_0x0);
    return r5;
}

// [0x3b0174..0x3b019c]
DYVal hook_or_fn_0x3b0174(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    if (g_data_0x88bc50 != -1) goto label_0x3b0188;
    return arg0;

label_0x3b0188: ;
    return DYCallSDK(dispatch_once, 0x88bc50, __global_block_0x3b033c);
}

// [0x3b019c..0x3b01f8] // GlobalBlock struct @ 0x749c08 | Keys: DYInsWorkDataAPIKey
DYVal __global_block_invoke_0x3b019c(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2;
    r1 = hook_or_fn_0x4c2910(@"DYInsWorkDataAPIKey", @"作品数据 API Key（TikHub）", @"输入 API Key", 0);
    r2 = DKSettingsAttachOnChangeBlock(r1, __global_block_0x3b01f8, @"输入 API Key", 0);
    return r1;
}

// [0x3b01f8..0x3b0204] // GlobalBlock struct @ 0x749c28 | Keys: DYInsWorkDataAPIKey
DYVal __global_block_invoke_0x3b01f8(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    return hook_or_fn_0x3aaa1c(@"DYInsWorkDataAPIKey", arg1, arg2, arg3);
}

// [0x3b0204..0x3b0260] // GlobalBlock struct @ 0x749bc8 | Keys: DYInsWorkDataAPIURL
DYVal __global_block_invoke_0x3b0204(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2;
    r1 = hook_or_fn_0x4c2910(@"DYInsWorkDataAPIURL", @"作品数据第三方接口地址", @"留空自动走 TikHub", 0);
    r2 = DKSettingsAttachOnChangeBlock(r1, __global_block_0x3b0260, @"留空自动走 TikHub", 0);
    return r1;
}

// [0x3b0260..0x3b026c] // GlobalBlock struct @ 0x749be8 | Keys: DYInsWorkDataAPIURL
DYVal __global_block_invoke_0x3b0260(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    return hook_or_fn_0x3aaa1c(@"DYInsWorkDataAPIURL", arg1, arg2, arg3);
}

// [0x3b026c..0x3b02d8] // GlobalBlock struct @ 0x749b88 | Keys: DYInsCustomParseURL
DYVal __global_block_invoke_0x3b026c(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2;
    r1 = hook_or_fn_0x4c2910(@"DYInsCustomParseURL", @"自定义解析接口地址", @"留空使用内置接口", 0);
    r2 = DKSettingsAttachOnChangeBlock(r1, __global_block_0x3b02d8, @"留空使用内置接口", 0);
    return r1;
}

// [0x3b02d8..0x3b02e4] // GlobalBlock struct @ 0x749ba8 | Keys: DYInsCustomParseURL
DYVal __global_block_invoke_0x3b02d8(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    return hook_or_fn_0x3aaa1c(@"DYInsCustomParseURL", arg1, arg2, arg3);
}

// [0x3b02e4..0x3b0338] // GlobalBlock struct @ 0x749b48 | Keys: DYInsCustomParseEnabled
DYVal __global_block_invoke_0x3b02e4(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2;
    r1 = DKMakeSwitchSettingItem(@"DYInsCustomParseEnabled", @"自定义解析接口", 0, arg3);
    r2 = DKSettingsAttachOnChangeBlock(r1, __global_block_0x3b0338, 0, arg3);
    return r1;
}

// [0x3b0338..0x3b033c] // GlobalBlock struct @ 0x749b68
DYVal __global_block_invoke_0x3b0338(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    return hook_or_fn_0x4b5278(arg0, arg1, arg2, arg3);
}

// [0x3b033c..0x3b05cc] // GlobalBlock struct @ 0x749c48 | Keys: DYInsWorkDataAPIKey | Refs: NSArray, NSCharacterSet, NSString, NSUserDefaults
DYVal __global_block_invoke_0x3b033c(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12, r13, r14, r15, r16;
    DYVal r17, r18, r19, r20, r21, r22, r23, r24, r25, r26, r27, r28, r29, r30, r31, r32;
    DYVal r33;
    DYVal local_0x10, local_0x58, local_0x70;
    DYVal stack_chk_guard, v8;
    r1 = DYMsg(objc_getClass("NSUserDefaults"), @selector(standardUserDefaults));
    r2 = hook_or_fn_0x3aac98(r1, arg1, arg2, arg3);
    r3 = DYMsg(objc_getClass("NSArray"), @selector(arrayWithObjects:count:), &local_0x58, 3);
    r4 = DYMsg(r3, @selector(countByEnumeratingWithState:objects:count:), &local_0x10, &local_0x70, 16);
    if (!r4) goto label_0x3b05ac;

label_0x3b03d0: ;
    if ((*DYVal(v8)) == @selector(iconOnlyMode)) goto label_0x3b03e0;
    r5 = DYCallSDK(objc_enumerationMutation, r3);
    r6 = DYMsg(r1, @selector(stringForKey:), (*DYVal(v8))[0]);
    r7 = DYMsg(objc_getClass("NSCharacterSet"), @selector(whitespaceAndNewlineCharacterSet));
    r8 = DYMsg(r6, @selector(stringByTrimmingCharactersInSet:), r7);
    r9 = DYMsg(((r8 == 0) ? DYVal(@"" ) : DYVal(r8)), @selector(length));
    if (!r9) goto label_0x3b0490;
    r10 = DYMsg(r2, @selector(objectForKeyedSubscript:), (*DYVal(v8))[0]);
    r11 = DYMsg(r10, @selector(isEqualToString:), ((r8 == 0) ? DYVal(@"" ) : DYVal(r8)));
    if ((r11 & 1)) goto label_0x3b0468;
    r12 = DYMsg(r2, @selector(setObject:forKeyedSubscript:), ((r8 == 0) ? DYVal(@"" ) : DYVal(r8)), (*DYVal(v8))[0]);

label_0x3b0468: ;
    r13 = hook_or_fn_0x3b05cc((*DYVal(v8))[0]);
    r14 = DYMsg(r13, @selector(isEqualToString:), ((r8 == 0) ? DYVal(@"" ) : DYVal(r8)));
    if ((r14 & 1)) goto label_0x3b0574;
    r15 = hook_or_fn_0x3aab5c((*DYVal(v8))[0], ((r8 == 0) ? DYVal(@"" ) : DYVal(r8)), ((r8 == 0) ? DYVal(@"" ) : DYVal(r8)));
    goto label_0x3b0574;

label_0x3b0490: ;
    r16 = hook_or_fn_0x3b05cc((*DYVal(v8))[0]);
    r17 = DYMsg(r16, @selector(length));
    if (r17) goto label_0x3b04e4;
    r18 = DYMsg(r2, @selector(objectForKeyedSubscript:), (*DYVal(v8))[0]);
    r19 = DYMsg(objc_getClass("NSString"), @selector(class));
    r20 = DYCallSDK(objc_opt_isKindOfClass, r18, r19, (*DYVal(v8))[0]);
    if (!(r20 & 1)) goto label_0x3b04e4;
    r21 = DYMsg(r2, @selector(objectForKeyedSubscript:), (*DYVal(v8))[0]);
    r22 = DYMsg(objc_getClass("NSCharacterSet"), @selector(whitespaceAndNewlineCharacterSet));
    r23 = DYMsg(r21, @selector(stringByTrimmingCharactersInSet:), r22);
    r24 = DYMsg(r23, @selector(length));
    if (!r24) goto label_0x3b0570;
    r25 = DYMsg(r1, @selector(setObject:forKey:), r23, (*DYVal(v8))[0]);
    r26 = DYMsg(r2, @selector(objectForKeyedSubscript:), (*DYVal(v8))[0]);
    r27 = DYMsg(r26, @selector(isEqualToString:), r23);
    if ((r27 & 1)) goto label_0x3b0548;
    r28 = DYMsg(r2, @selector(setObject:forKeyedSubscript:), r23, (*DYVal(v8))[0]);

label_0x3b0548: ;
    r29 = hook_or_fn_0x3b05cc((*DYVal(v8))[0]);
    r30 = DYMsg(r29, @selector(isEqualToString:), r23);
    if ((r30 & 1)) goto label_0x3b0570;
    r31 = hook_or_fn_0x3aab5c((*DYVal(v8))[0], r23, r23);
    if ((0 + 1) < r4) goto label_0x3b03d4;
    r32 = DYMsg(r3, @selector(countByEnumeratingWithState:objects:count:), &local_0x10, &local_0x70, 16);
    if (r32) goto label_0x3b03d0;
    if (!(1 & 1)) goto label_0x3b05b0;
    r33 = hook_or_fn_0x3aad38(r2, r23, &local_0x10, &local_0x70);
    goto label_0x3b05b0;
    if (stack_chk_guard != 1) goto label_0x3b05c8;
    return r1;

label_0x3b05c8: ;

label_0x3b03d4: ;
label_0x3b03e0: ;
label_0x3b04e4: ;
label_0x3b0570: ;
label_0x3b0574: ;
label_0x3b05ac: ;
label_0x3b05b0: ;
    return (DYVal)DYVal();
}

// [0x3b05cc..0x3b06d0] // Refs: NSDictionary, NSString
DYVal hook_or_fn_0x3b05cc(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5;
    DYVal local_0x0, local_0x30, local_0x8;
    DYVal stack_chk_guard, v8;
    r1 = DYMsg(arg0, @selector(length));
    if (!r1) goto label_0x3b06a4;
    r2 = DYMsg(objc_getClass("NSDictionary"), @selector(dictionaryWithObjects:forKeys:count:), &local_0x30, &local_0x8, 5);
    r3 = DYCallSDK(SecItemCopyMatching, r2, &local_0x0, &local_0x30, &local_0x8);
    if (r3) goto label_0x3b069c;
    if (!0) goto label_0x3b069c;
    r4 = DYMsg(DYMsg(objc_getClass("NSString"), @selector(alloc)), @selector(initWithData:encoding:), 0, 4);
    r5 = DYMsg(r4, @selector(length));
    goto label_0x3b06a8;

label_0x3b06a4: ;
    if (stack_chk_guard != v8) goto label_0x3b06cc;
    return 0;

label_0x3b06cc: ;

label_0x3b069c: ;
label_0x3b06a8: ;
    return (DYVal)DYVal();
}

// [0x3b06d0..0x3b0784] // Keys: DYInsCustomParseURL | Refs: NSCharacterSet, NSString, NSUserDefaults
DYVal hook_or_fn_0x3b06d0(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8;
    r1 = hook_or_fn_0x3b0174(arg0, arg1, arg2, arg3);
    r2 = DYMsg(objc_getClass("NSUserDefaults"), @selector(standardUserDefaults));
    r3 = DYMsg(r2, @selector(stringForKey:), @"DYInsCustomParseURL");
    r4 = DYMsg(objc_getClass("NSString"), @selector(class));
    r5 = DYCallSDK(objc_opt_isKindOfClass, r3, r4, @"DYInsCustomParseURL", arg3);
    if (!(r5 & 1)) goto label_0x3b075c;
    r6 = DYMsg(objc_getClass("NSCharacterSet"), @selector(whitespaceAndNewlineCharacterSet));
    r7 = DYMsg(r3, @selector(stringByTrimmingCharactersInSet:), r6);
    r8 = DYMsg(r7, @selector(length));
    if (r8 < 9) goto label_0x3b0768;
    goto label_0x3b0770;

label_0x3b075c: ;
    goto label_0x3b0774;

label_0x3b0768: ;

label_0x3b0770: ;
    return @"https://black-lab-dd4b.in1996.workers.dev/?apikey=DYYY&url=";

label_0x3b0774: ;
    return (DYVal)DYVal();
}

// [0x3b0784..0x3b0b08] // Refs: DKPromptContent, NSMutableURLRequest, NSURL, NSURLSession
DYVal hook_or_fn_0x3b0784(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12, r13, r14, r15, r16;
    DYVal r17, r18, r19, r20, r21, r22, r23, r24, r25, r26, r27, r28, r29, r30, r31, r32;
    DYVal r33, r34, r35;
    DYVal local_0x10, local_0x68, local_0xa8;
    DYVal v0, v29, v30, v4;
    r1 = hook_or_fn_0x3812a4(arg1, arg1, v30, arg3);
    if (!r1) goto label_0x3b0ad8;
    r2 = hook_or_fn_0x3b06d0(r1, arg1, v30, arg3);
    r3 = hook_or_fn_0x3b0b08(arg0, arg1, v30, arg3);
    r4 = DYMsg(r2, @selector(length));
    if (!r4) goto label_0x3b0ac4;
    r5 = DYMsg(r3, @selector(length));
    if (!r5) goto label_0x3b0ac4;
    r6 = hook_or_fn_0x3aef90(arg1, arg1, v30, arg3);
    if (!r6) goto label_0x3b0ac0;
    if (!arg1) goto label_0x3b0808;
    goto label_0x3b081c;

label_0x3b0808: ;
    r7 = DYMsg(r6, @selector(windowScene));
    r8 = hook_or_fn_0x3afb40(r2, r3);
    r9 = DYMsg(objc_getClass("NSURL"), @selector(URLWithString:), r8);
    if (!r9) goto label_0x3b0a78;
    r10 = DYMsg(objc_getClass("DKPromptContent"), @selector(new));
    r11 = DYMsg(@"正在解析", @selector(length));
    r12 = DYMsg(r10, @selector(setTitle:), @"正在解析");
    r13 = DYMsg(r10, @selector(setTone:), 0);
    r14 = DYMsg(r10, @selector(setProgressMode:), 2);
    r15 = DYMsg(r10, @selector(setProgressText:), @"请求中");
    r16 = DYMsg(r10, @selector(setCardAction:), &local_0x68);
    r17 = hook_or_fn_0x02dd28(r10, r7, @"di_custom_parse");
    *((v29 - 0x98) + 0x28) = r17;
    r18 = hook_or_fn_0x3b0c80(arg0, r7, @"di_custom_parse");
    r19 = DYMsg(objc_getClass("NSMutableURLRequest"), @selector(requestWithURL:cachePolicy:timeoutInterval:), r9, 1, v4);
    r20 = DYMsg(r19, @selector(setValue:forHTTPHeaderField:), @"Mozilla/5.0 (iPhone; CPU iPhone OS 18_0 like Mac OS X) AppleWebKit/605.1.15", @"User-Agent");
    r21 = DYMsg(r19, @selector(setValue:forHTTPHeaderField:), @"application/json, */*", @"Accept");
    r22 = DYMsg(objc_getClass("NSURLSession"), @selector(sharedSession));
    r23 = DYMsg(r22, @selector(dataTaskWithRequest:completionHandler:), r19, &local_0x10);
    g_data_0x749cf0 = r23;
    r24 = DYMsg(g_data_0x749cf0[0x28], @selector(resume));
    r25 = __Block_object_dispose(&local_0xa8, 8, r19, &local_0x10);
    r26 = __Block_object_dispose((v29 - 0xb8), 8, r19, &local_0x10);
    r27 = __Block_object_dispose((v29 - 0x98), 8, r19, &local_0x10);
    goto label_0x3b0ab4;
    r28 = DYMsg(objc_getClass("DKPromptContent"), @selector(new));
    r29 = DYMsg(r28, @selector(setTitle:), @"接口 URL 格式无效");
    r30 = DYMsg(r28, @selector(setTone:), 4);
    r31 = hook_or_fn_0x02e570(r28, r7, @"di_custom_parse", &local_0x10);
    return arg0;
    goto label_0x3b0af0;
    goto label_0x3b0af0;

label_0x3b0af0: ;
    r32 = __Block_object_dispose(&local_0xa8, 8);
    r33 = __Block_object_dispose((v29 - 0xb8), 8);
    r34 = __Block_object_dispose((v29 - 0x98), 8);
    r35 = __Unwind_Resume(v0, 8);

label_0x3b081c: ;
label_0x3b0a78: ;
label_0x3b0ab4: ;
label_0x3b0ac0: ;
label_0x3b0ac4: ;
label_0x3b0ad8: ;
    return (DYVal)DYVal();
}

// [0x3b0b08..0x3b0c10]
DYVal hook_or_fn_0x3b0b08(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9;
    DYVal local_0x0, local_0x40;
    DYVal stack_chk_guard, v8, w1;
    if (!arg0) goto label_0x3b0be8;
    r1 = DYMsg(@[@"itemID", @"awemeID", @"aweme_id", @"awemeId"], @selector(countByEnumeratingWithState:objects:count:), &local_0x0, &local_0x40, 16);
    if (!r1) goto label_0x3b0be8;

label_0x3b0b50: ;
    if ((*DYVal(v8)) == (*stack_chk_guard)) goto label_0x3b0b60;
    r2 = DYCallSDK(objc_enumerationMutation, @[@"itemID", @"awemeID", @"aweme_id", @"awemeId"]);
    r3 = DYMsg(arg0, @selector(valueForKey:), (*DYVal(v8))[0]);
    r4 = hook_or_fn_0x3b3794(r3, (*DYVal(v8))[0]);
    r5 = DYMsg(r4, @selector(length));
    if (r5 < 8) goto label_0x3b0b9c;

label_0x3b0b9c: ;
    if (!(r5 < 8)) goto label_0x3b0bf0;
    if ((0 + 1) < r1) goto label_0x3b0b54;
    goto label_0x3b0bd4;
    goto label_0x3b0bc0;

label_0x3b0bc0: ;
    if (w1 != 1) goto label_0x3b0c0c;
    r6 = DYCallSDK(objc_begin_catch);
    r7 = DYCallSDK(objc_end_catch, r6);
    goto label_0x3b0bb0;
    r8 = DYMsg(@[@"itemID", @"awemeID", @"aweme_id", @"awemeId"], @selector(countByEnumeratingWithState:objects:count:), &local_0x0, &local_0x40, 16);
    if (r8) goto label_0x3b0b50;
    goto label_0x3b0bf0;

label_0x3b0be8: ;
    if (stack_chk_guard != v8) goto label_0x3b0c08;
    return @"";

label_0x3b0c08: ;

label_0x3b0c0c: ;
    r9 = __Unwind_Resume();

label_0x3b0b54: ;
label_0x3b0b60: ;
label_0x3b0bb0: ;
label_0x3b0bd4: ;
label_0x3b0bf0: ;
    return (DYVal)DYVal();
}

// [0x3b0c10..0x3b0c80] // Refs: DKPromptContent
DYVal hook_or_fn_0x3b0c10(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6;
    DYVal v0, v8;
    if (!(arg0[0x28][0x8][0x18] & 1)) goto label_0x3b0c24;
    return arg0;

label_0x3b0c24: ;
    *(v8 + 0x18) = 1;
    r1 = DYMsg(v0[0x30][0x8][0x28], @selector(cancel));
    r2 = DYMsg(objc_getClass("DKPromptContent"), @selector(new));
    r3 = DYMsg(r2, @selector(setTitle:), @"已取消");
    r4 = DYMsg(r2, @selector(setTone:), 5);
    if (!v0[0x38][0x8][0x28]) goto label_0x3b0c6c;
    r5 = DYMsg(v0[0x38][0x8][0x28], @selector(finish:), r2);
    goto label_0x3b0c74;

label_0x3b0c6c: ;
    r6 = hook_or_fn_0x02e578(@"di_custom_parse", v0[0x20]);

label_0x3b0c74: ;
    return r2;
}

// [0x3b0c80..0x3b10a8] // Refs: NSDate, NSMutableDictionary, NSNumber
DYVal hook_or_fn_0x3b0c80(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12, r13, r14, r15, r16;
    DYVal r17, r18, r19, r20, r21, r22, r23, r24, r25, r26, r27, r28, r29, r30, r31, r32;
    DYVal r33, r34, r35, r36, r37, r38, r39, r40, r41, r42, r43, r44, r45, r46, r47;
    DYVal local_0xe, local_0xf;
    DYVal v2, v30, w1;
    if (!arg0) goto label_0x3b0f7c;
    r1 = DYMsg(objc_getClass("NSMutableDictionary"), @selector(dictionary));
    r2 = DYMsg(arg0, @selector(valueForKey:), @"author");
    r3 = DYMsg(r2, @selector(valueForKey:), @"nickname");
    r4 = hook_or_fn_0x3b3794(r3, v30, @"nickname", arg3);
    r5 = DYMsg(r4, @selector(length));
    if (!r5) goto label_0x3b0d08;
    r6 = DYMsg(r1, @selector(setObject:forKeyedSubscript:), r4, @"author");

label_0x3b0d10: ;
    r7 = DYMsg(arg0, @selector(valueForKey:), @"descriptionString");
    r8 = hook_or_fn_0x3b3794(r7, @"descriptionString");
    r9 = DYMsg(r8, @selector(length));
    if (r9) goto label_0x3b0d78;
    r10 = DYMsg(arg0, @selector(valueForKey:), @"desc");
    r11 = hook_or_fn_0x3b3794(r10, @"desc");
    r12 = DYMsg(r11, @selector(length));
    if (!r12) goto label_0x3b0d8c;
    r13 = DYMsg(r1, @selector(setObject:forKeyedSubscript:), r11, @"title");
    r14 = DYMsg(arg0, @selector(valueForKey:), @"createTime");
    r15 = hook_or_fn_0x3afa98(r14, 0, @"createTime", @"title");
    if (((r15 > 0x174876e800) ? DYVal(1000 ) : DYVal(r15)) <= 0x3b9aca00) goto label_0x3b0e30;
    if (g_data_0x88f338 != -1) goto label_0x3b1024;

label_0x3b0de0: ;
    r16 = DYMsg(objc_getClass("NSDate"), @selector(dateWithTimeIntervalSince1970:), v2);
    r17 = DYMsg(g_data_0x88f330, @selector(stringFromDate:), r16);
    r18 = DYMsg(r1, @selector(setObject:forKeyedSubscript:), ((r17 == 0) ? DYVal(@"" ) : DYVal(r17)), @"createTime");
    r19 = DYMsg(arg0, @selector(valueForKey:), @"statistics");
    if (!r19) goto label_0x3b1010;
    r20 = DYMsg(r19, @selector(valueForKey:), @"diggCount");
    r21 = hook_or_fn_0x3afa98(r20, &local_0xf, @"diggCount", @"createTime");
    if (0 != 1) goto label_0x3b0eac;
    r22 = DYMsg(objc_getClass("NSNumber"), @selector(numberWithLongLong:), r21);
    r23 = DYMsg(r1, @selector(setObject:forKeyedSubscript:), r22, @"digg");

label_0x3b0eac: ;
    r24 = DYMsg(r19, @selector(valueForKey:), @"commentCount");
    r25 = hook_or_fn_0x3afa98(r24, &local_0xf, @"commentCount");
    if (0 != 1) goto label_0x3b0f04;
    r26 = DYMsg(objc_getClass("NSNumber"), @selector(numberWithLongLong:), r25);
    r27 = DYMsg(r1, @selector(setObject:forKeyedSubscript:), r26, @"comment");

label_0x3b0f04: ;
    r28 = DYMsg(r19, @selector(valueForKey:), @"collectCount");
    r29 = hook_or_fn_0x3afa98(r28, &local_0xf, @"collectCount");
    if (0 > 1) goto label_0x3b0f90;
    r30 = DYMsg(r19, @selector(valueForKey:), @"favoriteCount");
    r31 = hook_or_fn_0x3afa98(r30, &local_0xe, @"favoriteCount");
    if (0 >= 1) goto label_0x3b0f84;
    if (0) goto label_0x3b0f90;
    goto label_0x3b0fb8;
    goto label_0x3b1014;

label_0x3b0f84: ;

label_0x3b0f90: ;
    r32 = DYMsg(objc_getClass("NSNumber"), @selector(numberWithLongLong:), r31);
    r33 = DYMsg(NSDictionary0__struct, @selector(setObject:forKeyedSubscript:), r32, @"collect");

label_0x3b0fb8: ;
    r34 = DYMsg(r19, @selector(valueForKey:), @"shareCount");
    r35 = hook_or_fn_0x3afa98(r34, &local_0xf, @"shareCount");
    if (1 != 1) goto label_0x3b1010;
    r36 = DYMsg(objc_getClass("NSNumber"), @selector(numberWithLongLong:), r35);
    r37 = DYMsg(NSDictionary0__struct, @selector(setObject:forKeyedSubscript:), r36, @"share");
    return NSDictionary0__struct;

label_0x3b1024: ;
    r38 = DYCallSDK(dispatch_once, 0x88f338, __global_block_0x3b3b00);
    goto label_0x3b0de0;
    goto label_0x3b1054;
    goto label_0x3b1054;
    goto label_0x3b107c;
    goto label_0x3b1054;
    goto label_0x3b1054;
    goto label_0x3b1054;

label_0x3b1054: ;
    if (w1 != 1) goto label_0x3b10a4;
    r39 = DYCallSDK(objc_begin_catch);
    r40 = DYCallSDK(objc_end_catch, r39);
    goto label_0x3b1014;
    if (w1 != 1) goto label_0x3b10a4;
    r41 = DYCallSDK(objc_begin_catch, r40);
    r42 = DYCallSDK(objc_end_catch, r41);
    goto label_0x3b0e30;

label_0x3b107c: ;
    if (w1 != 1) goto label_0x3b10a4;
    r43 = DYCallSDK(objc_begin_catch);
    r44 = DYCallSDK(objc_end_catch, r43);
    goto label_0x3b0d10;
    if (w1 != 1) goto label_0x3b10a4;
    r45 = DYCallSDK(objc_begin_catch, r44);
    r46 = DYCallSDK(objc_end_catch, r45);
    goto label_0x3b0d90;

label_0x3b10a4: ;
    r47 = __Unwind_Resume();

label_0x3b0d08: ;
label_0x3b0d78: ;
label_0x3b0d8c: ;
label_0x3b0d90: ;
label_0x3b0e30: ;
label_0x3b0f7c: ;
label_0x3b1010: ;
label_0x3b1014: ;
    return (DYVal)DYVal();
}

// [0x3b10a8..0x3b1544] // Refs: DIInsParsedStream, NSDictionary, NSJSONSerialization, NSMutableArray
DYVal hook_or_fn_0x3b10a8(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12, r13, r14, r15, r16;
    DYVal r17, r18, r19, r20, r21, r22, r23, r24, r25, r26, r27, r28, r29, r30, r31, r32;
    DYVal r33, r34, r35, r36, r37, r38, r39, r40, r41, r42, r43, r44, r45, r46, r47, r48;
    DYVal r49, r50, r51;
    DYVal local_0x10, local_0x58;
    if ((arg0[0x40][0x8][0x18] & 1)) goto label_0x3b1530;
    if (!arg3) goto label_0x3b113c;
    r1 = DYMsg(arg3, @selector(code));
    if (r1 == -0x3e7) goto label_0x3b1530;
    r2 = DYMsg(arg3, @selector(localizedDescription));
    r3 = DYMsg(objc_getClass("NSString"), @selector(stringWithFormat:), @"网络错误：%@");
    goto label_0x3b14d4;
    r4 = DYMsg(arg1, @selector(length));
    if (!r4) goto label_0x3b11a8;
    r5 = DYMsg(objc_getClass("NSJSONSerialization"), @selector(JSONObjectWithData:options:error:), arg1, 0, &local_0x58);
    if (0) goto label_0x3b12dc;
    if (!r5) goto label_0x3b12dc;
    r6 = hook_or_fn_0x3b15a8(r5, arg0[0x20], arg1, 0);
    if (!r6) goto label_0x3b11b8;
    goto label_0x3b12dc;

label_0x3b11a8: ;
    goto label_0x3b14d4;
    r7 = DYMsg(objc_getClass("NSDictionary"), @selector(class));
    r8 = DYCallSDK(objc_opt_isKindOfClass, r5, r7);
    if (!(r8 & 1)) goto label_0x3b11f0;
    r9 = DYMsg(r5, @selector(objectForKeyedSubscript:), @"msg");
    if (!r9) goto label_0x3b11fc;
    goto label_0x3b124c;

label_0x3b11f0: ;
    goto label_0x3b1274;

label_0x3b11fc: ;
    r10 = DYMsg(r5, @selector(objectForKeyedSubscript:), @"message");
    if (!r10) goto label_0x3b1228;
    goto label_0x3b124c;

label_0x3b1228: ;
    r11 = DYMsg(r5, @selector(objectForKeyedSubscript:), @"error");

label_0x3b124c: ;
    r12 = hook_or_fn_0x3b3794(r11);
    if (!1) goto label_0x3b1268;

label_0x3b1268: ;
    if (r9) goto label_0x3b1270;
    r13 = DYMsg(r12, @selector(length));
    if (!r13) goto label_0x3b12c8;
    r14 = DYMsg(r12, @selector(length));
    if (r14 <= 42) goto label_0x3b12d0;
    r15 = DYMsg(r12, @selector(substringToIndex:), 42);
    r16 = DYMsg(r15, @selector(stringByAppendingString:), @"…");
    goto label_0x3b12d4;

label_0x3b12c8: ;
    if (!0) goto label_0x3b14d4;
    if (arg0[0x50] != 1) goto label_0x3b14d4;
    r17 = DYMsg(0, @selector(streams));
    r18 = DYMsg(r17, @selector(count));
    if (r18) goto label_0x3b14d0;
    r19 = DYMsg(arg0[0x28], @selector(count));
    if (!r19) goto label_0x3b14d4;
    r20 = DYMsg(objc_getClass("NSMutableArray"), @selector(array));
    r21 = DYMsg(arg0[0x28], @selector(objectForKeyedSubscript:), @"videoURL");
    r22 = hook_or_fn_0x3b3794(r21, @"videoURL");
    r23 = DYMsg(r22, @selector(length));
    if (!r23) goto label_0x3b13c8;
    r24 = DYMsg(objc_getClass("DIInsParsedStream"), @selector(new));
    r25 = DYMsg(r24, @selector(setLabel:), @"本地无水印视频");
    r26 = DYMsg(objc_getClass("NSString"), @selector(stringWithFormat:), @"作品 ID %@");
    r27 = DYMsg(r24, @selector(setDetail:), r26);
    r28 = DYMsg(r24, @selector(setUrlString:), r22);
    r29 = DYMsg(r24, @selector(setKind:), 0);
    r30 = DYMsg(r20, @selector(addObject:), r24);

label_0x3b13c8: ;
    r31 = DYMsg(arg0[0x28], @selector(objectForKeyedSubscript:), @"coverURL");
    r32 = hook_or_fn_0x3b3794(r31, @"coverURL");
    r33 = DYMsg(r32, @selector(length));
    if (!r33) goto label_0x3b1440;
    r34 = DYMsg(objc_getClass("DIInsParsedStream"), @selector(new));
    r35 = DYMsg(r34, @selector(setLabel:), @"高清封面");
    r36 = DYMsg(r34, @selector(setDetail:), @"封面图片");
    r37 = DYMsg(r34, @selector(setUrlString:), r32);
    r38 = DYMsg(r34, @selector(setKind:), 1);
    r39 = DYMsg(r20, @selector(addObject:), r34);

label_0x3b1440: ;
    r40 = DYMsg(arg0[0x28], @selector(objectForKeyedSubscript:), @"musicURL");
    r41 = hook_or_fn_0x3b3794(r40, @"musicURL");
    r42 = DYMsg(r41, @selector(length));
    if (!r42) goto label_0x3b14b4;
    r43 = DYMsg(objc_getClass("DIInsParsedStream"), @selector(new));
    r44 = DYMsg(r43, @selector(setLabel:), @"原声音乐");
    r45 = DYMsg(r43, @selector(setDetail:), @"音频直链");
    r46 = DYMsg(r43, @selector(setUrlString:), r41);
    r47 = DYMsg(r43, @selector(setKind:), 4);
    r48 = DYMsg(r20, @selector(addObject:), r43);
    r49 = DYMsg(r20, @selector(count));
    if (!r49) goto label_0x3b14c4;
    r50 = DYMsg(0, @selector(setStreams:), r20);
    r51 = DYCallSDK(dispatch_async, dispatch_main_q, &local_0x10, r20);
    return arg1;

label_0x3b113c: ;
label_0x3b11b8: ;
label_0x3b1270: ;
label_0x3b1274: ;
label_0x3b12d0: ;
label_0x3b12d4: ;
label_0x3b12dc: ;
label_0x3b14b4: ;
label_0x3b14c4: ;
label_0x3b14d0: ;
label_0x3b14d4: ;
label_0x3b1530: ;
    return (DYVal)DYVal();
}

// [0x3b1544..0x3b1570]
DYVal hook_or_fn_0x3b1544(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1;
    r1 = __Block_object_assign((arg0 + 0x40), arg1[0x40], 8, arg3);
    return __Block_object_assign((arg0 + 0x48), arg1[0x48], 8, arg3);
}

// [0x3b1570..0x3b15a8]
DYVal hook_or_fn_0x3b1570(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2;
    r1 = __Block_object_dispose(arg0[0x48], 8, arg2, arg3);
    r2 = __Block_object_dispose(arg0[0x40], 8, arg2, arg3);
    return arg0[0x20];
}

// [0x3b15a8..0x3b3794] // Refs: DIInsParsedResult, NSArray, NSDictionary, NSMutableArray
DYVal hook_or_fn_0x3b15a8(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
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
    DYVal r305, r306, r307, r308, r309, r310, r311;
    DYVal local_0x190, local_0x1d0, local_0x210, local_0x250, local_0x290, local_0x2d0, local_0x318, local_0x34f, local_0x350, local_0x3d0, local_0x450, local_0x4d0;
    DYVal local_0x550, local_0x5d0, local_0x5f0;
    DYVal stack_chk_guard, v10, v29, v30, v8;
    r1 = DYMsg(objc_getClass("NSDictionary"), @selector(class));
    r2 = DYCallSDK(objc_opt_isKindOfClass, arg0, r1, v30, arg3);
    if (!(r2 & 1)) goto label_0x3b1680;
    r3 = DYMsg(arg0, @selector(objectForKeyedSubscript:), @"data");
    r4 = DYMsg(objc_getClass("NSNull"), @selector(null));
    if (r3 == r4) goto label_0x3b1688;
    r5 = DYMsg(objc_getClass("NSDictionary"), @selector(class));
    r6 = DYCallSDK(objc_opt_isKindOfClass, r3, r5, @"data", arg3);
    r7 = DYMsg(((r3 != r4) ? DYVal(r3 ) : DYVal(arg0)), @selector(objectForKeyedSubscript:), @"aweme_detail");
    r8 = DYMsg(objc_getClass("NSDictionary"), @selector(class));
    r9 = DYCallSDK(objc_opt_isKindOfClass, r7, r8, @"aweme_detail", arg3);
    if (!(r9 & 1)) goto label_0x3b1690;
    r10 = DYMsg(((r3 != r4) ? DYVal(r3 ) : DYVal(arg0)), @selector(objectForKeyedSubscript:), @"aweme_detail");
    goto label_0x3b1694;

label_0x3b1680: ;
    goto label_0x3b3770;

label_0x3b1688: ;
    goto label_0x3b3768;

label_0x3b1690: ;
    r11 = DYMsg(objc_getClass("DIInsParsedResult"), @selector(new));
    r12 = DYMsg(arg1, @selector(objectForKeyedSubscript:), @"author");
    r13 = hook_or_fn_0x3b3794(r12, @"author");
    r14 = DYMsg(r11, @selector(setAuthor:), r13);
    r15 = DYMsg(r11, @selector(author));
    r16 = DYMsg(r15, @selector(length));
    if (r16) goto label_0x3b1728;
    r17 = DYMsg(((r3 != r4) ? DYVal(r3 ) : DYVal(arg0)), @selector(objectForKeyedSubscript:), @"author");
    r18 = hook_or_fn_0x3b3794(r17, @"author");
    r19 = DYMsg(r11, @selector(setAuthor:), r18);

label_0x3b1728: ;
    r20 = DYMsg(r11, @selector(author));
    r21 = DYMsg(r20, @selector(length));
    if (r21) goto label_0x3b1804;
    r22 = DYMsg(((r3 != r4) ? DYVal(r3 ) : DYVal(arg0)), @selector(objectForKeyedSubscript:), @"author");
    r23 = DYMsg(objc_getClass("NSDictionary"), @selector(class));
    r24 = DYCallSDK(objc_opt_isKindOfClass, r22, r23, @"author");
    if (!(r24 & 1)) goto label_0x3b1808;
    r25 = DYMsg(((r3 != r4) ? DYVal(r3 ) : DYVal(arg0)), @selector(objectForKeyedSubscript:), @"author");
    r26 = DYMsg(r25, @selector(objectForKeyedSubscript:), @"nickname");
    if (r26) goto label_0x3b17cc;
    r27 = DYMsg(((r3 != r4) ? DYVal(r3 ) : DYVal(arg0)), @selector(objectForKeyedSubscript:), @"author");
    r28 = DYMsg(r27, @selector(objectForKeyedSubscript:), @"name");

label_0x3b17cc: ;
    r29 = hook_or_fn_0x3b3794(r28);
    r30 = DYMsg(r11, @selector(setAuthor:), r29);
    if (r26) goto label_0x3b17fc;

label_0x3b1808: ;
    r31 = DYMsg(arg1, @selector(objectForKeyedSubscript:), @"title");
    r32 = hook_or_fn_0x3b3794(r31, @"title");
    r33 = DYMsg(r11, @selector(setTitle:), r32);
    r34 = DYMsg(r11, @selector(title));
    r35 = DYMsg(r34, @selector(length));
    if (r35) goto label_0x3b190c;
    r36 = DYMsg(((r3 != r4) ? DYVal(r3 ) : DYVal(arg0)), @selector(objectForKeyedSubscript:), @"title");
    if (!r36) goto label_0x3b1888;
    goto label_0x3b18d4;

label_0x3b1888: ;
    r37 = DYMsg(((r3 != r4) ? DYVal(r3 ) : DYVal(arg0)), @selector(objectForKeyedSubscript:), @"desc");
    if (!r37) goto label_0x3b18b4;
    goto label_0x3b18d4;

label_0x3b18b4: ;
    r38 = DYMsg(0, @selector(objectForKeyedSubscript:), @"desc");

label_0x3b18d4: ;
    r39 = hook_or_fn_0x3b3794(r38);
    r40 = DYMsg(r11, @selector(setTitle:), r39);
    if (!1) goto label_0x3b18fc;

label_0x3b18fc: ;
    if (r36) goto label_0x3b1904;
    r41 = DYMsg(arg1, @selector(objectForKeyedSubscript:), @"createTime");
    r42 = hook_or_fn_0x3b3794(r41, @"createTime");
    r43 = DYMsg(r11, @selector(setCreateTime:), r42);
    r44 = DYMsg(r11, @selector(createTime));
    r45 = DYMsg(r44, @selector(length));
    if (r45) goto label_0x3b19bc;
    r46 = DYMsg(((r3 != r4) ? DYVal(r3 ) : DYVal(arg0)), @selector(objectForKeyedSubscript:), @"create_time");
    if (r46) goto label_0x3b1994;
    r47 = DYMsg(((r3 != r4) ? DYVal(r3 ) : DYVal(arg0)), @selector(objectForKeyedSubscript:), @"createTime");

label_0x3b1994: ;
    r48 = hook_or_fn_0x3b3794(r47);
    r49 = DYMsg(r11, @selector(setCreateTime:), r48);
    if (r46) goto label_0x3b19b8;

label_0x3b19bc: ;
    r50 = DYMsg(((r3 != r4) ? DYVal(r3 ) : DYVal(arg0)), @selector(objectForKeyedSubscript:), @"work_type");
    if (r50) goto label_0x3b19f8;
    r51 = DYMsg(((r3 != r4) ? DYVal(r3 ) : DYVal(arg0)), @selector(objectForKeyedSubscript:), @"media_type");

label_0x3b19f8: ;
    r52 = hook_or_fn_0x3b3794(r51);
    r53 = DYMsg(r11, @selector(setWorkType:), r52);
    if (r50) goto label_0x3b1a1c;
    r54 = DYMsg(objc_getClass("NSMutableArray"), @selector(array));
    r55 = DYMsg(((r3 != r4) ? DYVal(r3 ) : DYVal(arg0)), @selector(objectForKeyedSubscript:), @"statistics");
    r56 = DYMsg(objc_getClass("NSDictionary"), @selector(class));
    r57 = DYCallSDK(objc_opt_isKindOfClass, r55, r56, @"statistics");
    if (!(r57 & 1)) goto label_0x3b1a7c;
    r58 = DYMsg(((r3 != r4) ? DYVal(r3 ) : DYVal(arg0)), @selector(objectForKeyedSubscript:), @"statistics");
    goto label_0x3b1b14;

label_0x3b1a7c: ;
    r59 = DYMsg(((r3 != r4) ? DYVal(r3 ) : DYVal(arg0)), @selector(objectForKeyedSubscript:), @"stats");
    r60 = DYMsg(objc_getClass("NSDictionary"), @selector(class));
    r61 = DYCallSDK(objc_opt_isKindOfClass, r59, r60, @"stats");
    if (!(r61 & 1)) goto label_0x3b1ac8;
    r62 = DYMsg(((r3 != r4) ? DYVal(r3 ) : DYVal(arg0)), @selector(objectForKeyedSubscript:), @"stats");
    goto label_0x3b1b10;
    r63 = DYMsg(0, @selector(objectForKeyedSubscript:), @"statistics");
    r64 = DYMsg(objc_getClass("NSDictionary"), @selector(class));
    r65 = DYCallSDK(objc_opt_isKindOfClass, r63, r64, @"statistics");
    if (!(r65 & 1)) goto label_0x3b1b0c;
    r66 = DYMsg(0, @selector(objectForKeyedSubscript:), @"statistics");
    goto label_0x3b1b10;

label_0x3b1b0c: ;
    r67 = DYMsg(((r3 != r4) ? DYVal(r3 ) : DYVal(arg0)), @selector(objectForKeyedSubscript:), @"stats_cn");
    r68 = DYMsg(objc_getClass("NSDictionary"), @selector(class));
    r69 = DYCallSDK(objc_opt_isKindOfClass, r67, r68, @"stats_cn");
    if (!(r69 & 1)) goto label_0x3b1b68;
    r70 = DYMsg(((r3 != r4) ? DYVal(r3 ) : DYVal(arg0)), @selector(objectForKeyedSubscript:), @"stats_cn");
    goto label_0x3b1b6c;

label_0x3b1b68: ;
    r71 = DYMsg(((r3 != r4) ? DYVal(r3 ) : DYVal(arg0)), @selector(objectForKeyedSubscript:), @"play_count_available");
    r72 = DYMsg(objc_getClass("NSNumber"), @selector(class));
    r73 = DYCallSDK(objc_opt_isKindOfClass, r71, r72, @"play_count_available");
    if (!(r73 & 1)) goto label_0x3b1ba8;
    r74 = DYMsg(r71, @selector(boolValue));
    goto label_0x3b1bac;

label_0x3b1ba8: ;

label_0x3b1bac: ;
    r75 = DYMsg(((r3 != r4) ? DYVal(r3 ) : DYVal(arg0)), @selector(objectForKeyedSubscript:), @"play_count");
    if (!r75) goto label_0x3b1be8;
    goto label_0x3b1c6c;

label_0x3b1be8: ;
    r76 = DYMsg(((r3 != r4) ? DYVal(r3 ) : DYVal(arg0)), @selector(objectForKeyedSubscript:), @"playCount");
    if (!r76) goto label_0x3b1c14;
    goto label_0x3b1c6c;

label_0x3b1c14: ;
    r77 = DYMsg(0, @selector(objectForKeyedSubscript:), @"play_count");
    if (!r77) goto label_0x3b1c48;
    goto label_0x3b1c6c;

label_0x3b1c48: ;
    r78 = DYMsg(0, @selector(objectForKeyedSubscript:), @"播放量");

label_0x3b1c6c: ;
    r79 = hook_or_fn_0x3afa98(r78, &local_0x34f);
    if (1) goto label_0x3b1fd4;
    if (1) goto label_0x3b1fdc;

label_0x3b1c84: ;
    if (!r75) goto label_0x3b1fe4;
    if (0 < 1) goto label_0x3b1d00;
    r80 = hook_or_fn_0x3afc58(r79);
    r81 = DYMsg(objc_getClass("NSDictionary"), @selector(dictionaryWithObjects:forKeys:count:), (v29 - 0x70), (v29 - 0x80), 2);
    r82 = DYMsg(1, @selector(addObject:), r81);
    r83 = DYMsg(1, @selector(objectForKeyedSubscript:), @"digg");
    if (!r83) goto label_0x3b1d7c;
    r84 = DYMsg(1, @selector(objectForKeyedSubscript:), @"digg");
    r85 = DYMsg(r84, @selector(longLongValue));
    r86 = hook_or_fn_0x3afc58(r85, @"digg", (v29 - 0x80));
    r87 = DYMsg(objc_getClass("NSDictionary"), @selector(dictionaryWithObjects:forKeys:count:), (v29 - 0x90), (v29 - 0xa0), 2);
    r88 = DYMsg(1, @selector(addObject:), r87);

label_0x3b1d7c: ;
    r89 = DYMsg(1, @selector(objectForKeyedSubscript:), @"comment");
    if (!r89) goto label_0x3b1dfc;
    r90 = DYMsg(1, @selector(objectForKeyedSubscript:), @"comment");
    r91 = DYMsg(r90, @selector(longLongValue));
    r92 = hook_or_fn_0x3afc58(r91, @"comment");
    r93 = DYMsg(objc_getClass("NSDictionary"), @selector(dictionaryWithObjects:forKeys:count:), (v29 - 0xb0), (v29 - 0xc0), 2);
    r94 = DYMsg(1, @selector(addObject:), r93);

label_0x3b1dfc: ;
    r95 = DYMsg(1, @selector(objectForKeyedSubscript:), @"collect");
    if (!r95) goto label_0x3b1e88;
    r96 = DYMsg(1, @selector(objectForKeyedSubscript:), @"collect");
    r97 = DYMsg(r96, @selector(longLongValue));
    r98 = hook_or_fn_0x3afc58(r97, @"collect");
    r99 = DYMsg(objc_getClass("NSDictionary"), @selector(dictionaryWithObjects:forKeys:count:), (v29 - 0xd0), (v29 - 0xe0), 2);
    r100 = DYMsg(1, @selector(addObject:), r99);
    r101 = DYMsg(1, @selector(objectForKeyedSubscript:), @"share");
    if (!r101) goto label_0x3b1f08;
    r102 = DYMsg(1, @selector(objectForKeyedSubscript:), @"share");
    r103 = DYMsg(r102, @selector(longLongValue));
    r104 = hook_or_fn_0x3afc58(r103, @"share", (v29 - 0xe0));
    r105 = DYMsg(objc_getClass("NSDictionary"), @selector(dictionaryWithObjects:forKeys:count:), (v29 - 0xf0), (v29 - 0x100), 2);
    r106 = DYMsg(1, @selector(addObject:), r105);
    r107 = DYMsg(r11, @selector(setStats:), 1);
    r108 = DYMsg(objc_getClass("NSMutableArray"), @selector(array));
    r109 = DYMsg(objc_getClass("NSMutableSet"), @selector(set));
    r110 = DYMsg(((r3 != r4) ? DYVal(r3 ) : DYVal(arg0)), @selector(objectForKeyedSubscript:), @"plove_media");
    r111 = DYMsg(objc_getClass("NSDictionary"), @selector(class));
    r112 = DYCallSDK(objc_opt_isKindOfClass, r110, r111, @"plove_media", (v29 - 0x100));
    if (!(r112 & 1)) goto label_0x3b1fec;
    r113 = DYMsg(((r3 != r4) ? DYVal(r3 ) : DYVal(arg0)), @selector(objectForKeyedSubscript:), @"plove_media");
    goto label_0x3b1ff0;
    if (!1) goto label_0x3b1c84;
    if (@selector(iconOnlyMode)) goto label_0x3b1c88;
    goto label_0x3b1c88;

label_0x3b1fec: ;
    r114 = DYMsg(0, @selector(objectForKeyedSubscript:), @"playback");
    r115 = DYMsg(objc_getClass("NSDictionary"), @selector(class));
    r116 = DYCallSDK(objc_opt_isKindOfClass, r114, r115, @"playback");
    if (!(r116 & 1)) goto label_0x3b2040;
    r117 = DYMsg(0, @selector(objectForKeyedSubscript:), @"playback");
    goto label_0x3b2044;

label_0x3b2040: ;
    r118 = DYMsg(0, @selector(objectForKeyedSubscript:), @"streams");
    r119 = DYMsg(objc_getClass("NSArray"), @selector(class));
    r120 = DYCallSDK(objc_opt_isKindOfClass, r118, r119, @"streams");
    if (!(r120 & 1)) goto label_0x3b209c;
    r121 = DYMsg(0, @selector(objectForKeyedSubscript:), @"streams");
    goto label_0x3b20a0;

label_0x3b209c: ;
    r122 = DYMsg(0, @selector(countByEnumeratingWithState:objects:count:), &local_0x2d0, &local_0x5f0, 16);
    if (!r122) goto label_0x3b2598;

label_0x3b20d8: ;

label_0x3b20e0: ;
    if ((*DYVal(v8)) == (*DYVal(v8))) goto label_0x3b20f0;
    r123 = DYCallSDK(objc_enumerationMutation, 0);

label_0x3b20f0: ;
    r124 = DYMsg(objc_getClass("NSDictionary"), @selector(class));
    r125 = DYCallSDK(objc_opt_isKindOfClass, v8[0], r124);
    if (!(r125 & 1)) goto label_0x3b213c;
    r126 = DYMsg(v8[0], @selector(objectForKeyedSubscript:), @"play_url");
    if (!r126) goto label_0x3b2188;
    goto label_0x3b22b8;
    r127 = DYMsg(DYVal(0)[0xb88], @selector(class));
    r128 = DYCallSDK(objc_opt_isKindOfClass, v8[0], r127, @"play_url");
    if (!(r128 & 1)) goto label_0x3b2560;
    r129 = DYMsg(DYVal(0)[0xb88], @selector(stringWithFormat:), @"视频流 %lu");
    r130 = (DYVal(&local_0x318[0x10]))(&local_0x318, r129, @"", v8[0]);
    goto label_0x3b2558;

label_0x3b2188: ;
    r131 = DYMsg(r129, @selector(objectForKeyedSubscript:), @"playUrl");
    if (!r131) goto label_0x3b21b4;
    goto label_0x3b22b8;

label_0x3b21b4: ;
    r132 = DYMsg(r129, @selector(objectForKeyedSubscript:), @"watch_url");
    if (!r132) goto label_0x3b21e4;
    goto label_0x3b22b8;

label_0x3b21e4: ;
    r133 = DYMsg(r129, @selector(objectForKeyedSubscript:), @"stream_url");
    if (!r133) goto label_0x3b221c;
    goto label_0x3b22b8;

label_0x3b221c: ;
    r134 = DYMsg(r129, @selector(objectForKeyedSubscript:), @"preview_url");
    if (!r134) goto label_0x3b2250;
    goto label_0x3b22b8;

label_0x3b2250: ;
    r135 = DYMsg(r129, @selector(objectForKeyedSubscript:), @"url");
    if (!r135) goto label_0x3b2284;
    goto label_0x3b22b8;

label_0x3b2284: ;
    r136 = DYMsg(r129, @selector(objectForKeyedSubscript:), @"download_url");

label_0x3b22b8: ;
    r137 = hook_or_fn_0x3b3794();
    if (1) goto label_0x3b2310;
    if (1) goto label_0x3b2318;

label_0x3b22d0: ;
    if (1) goto label_0x3b2320;

label_0x3b22d4: ;
    if (1) goto label_0x3b2328;

label_0x3b22d8: ;
    if (1) goto label_0x3b2330;

label_0x3b22dc: ;
    if (!r126) goto label_0x3b2338;
    r138 = DYMsg(r129, @selector(objectForKeyedSubscript:), @"quality");
    if (!r138) goto label_0x3b2340;
    goto label_0x3b23c4;
    if (!1) goto label_0x3b22d0;
    if (!r138) goto label_0x3b22d4;
    if (!1) goto label_0x3b22d8;
    if (!0) goto label_0x3b22dc;
    if (r126) goto label_0x3b22e0;
    goto label_0x3b22e0;

label_0x3b2340: ;
    r139 = DYMsg(r129, @selector(objectForKeyedSubscript:), @"label");
    if (!r139) goto label_0x3b2368;
    goto label_0x3b23c4;

label_0x3b2368: ;
    r140 = DYMsg(r129, @selector(objectForKeyedSubscript:), @"gear_name");
    if (!r140) goto label_0x3b2398;
    goto label_0x3b23c4;

label_0x3b2398: ;
    r141 = DYMsg(r129, @selector(objectForKeyedSubscript:), @"name");

label_0x3b23c4: ;
    r142 = hook_or_fn_0x3b3794();
    if (1) goto label_0x3b256c;
    if (1) goto label_0x3b2574;

label_0x3b23dc: ;
    if (!r138) goto label_0x3b257c;
    r143 = DYMsg(r129, @selector(objectForKeyedSubscript:), @"size");
    if (r143) goto label_0x3b2420;
    r144 = DYMsg(r129, @selector(objectForKeyedSubscript:), @"data_size");
    r145 = hook_or_fn_0x3afa98(r144, 0, @"data_size");
    if (r143) goto label_0x3b2430;
    r146 = DYMsg(r129, @selector(objectForKeyedSubscript:), @"format");
    if (r146) goto label_0x3b2470;
    r147 = DYMsg(r129, @selector(objectForKeyedSubscript:), @"codec");

label_0x3b2470: ;
    r148 = hook_or_fn_0x3b3794();
    if (r146) goto label_0x3b2488;
    r149 = DYMsg(r148, @selector(length));
    r150 = hook_or_fn_0x3b3a78(r145);
    r151 = DYMsg(objc_getClass("NSString"), @selector(stringWithFormat:), @"%@%@%@");
    r152 = DYMsg(r142, @selector(length));
    if (r152) goto label_0x3b2520;
    r153 = DYMsg(objc_getClass("NSString"), @selector(stringWithFormat:), @"视频画质 %lu");
    return (DYVal(&local_0x318[0x10]))(&local_0x318, r153, r151, r137);
    if (r152) goto label_0x3b253c;
    if ((0 + 1) < r122) goto label_0x3b20e0;
    goto label_0x3b2584;
    if (!((r145 != 0) ? DYVal(@" · " ) : DYVal(@""))) goto label_0x3b23dc;
    if (@selector(iconOnlyMode)) goto label_0x3b23e0;
    goto label_0x3b23e0;

label_0x3b2584: ;
    r154 = DYMsg(((r145 != 0) ? DYVal(@" · " ) : DYVal(@"")), @selector(countByEnumeratingWithState:objects:count:), &local_0x2d0, &local_0x5f0, 16);
    if (r154) goto label_0x3b20d8;
    r155 = DYMsg(r108, @selector(count));
    if (r155) goto label_0x3b3104;
    r156 = DYMsg(0, @selector(objectForKeyedSubscript:), @"url");
    if (!r156) goto label_0x3b2658;
    r157 = DYMsg(0, @selector(objectForKeyedSubscript:), @"quality");
    r158 = hook_or_fn_0x3b3794(r157, @"quality", &local_0x5f0);
    r159 = DYMsg(r158, @selector(length));
    r160 = DYMsg(0, @selector(objectForKeyedSubscript:), @"url");
    r161 = hook_or_fn_0x3b3794(r160, @"url", &local_0x5f0);
    return (DYVal(&local_0x318[0x10]))(&local_0x318, ((r159 == 0) ? DYVal(@"主视频流" ) : DYVal(r158)), @"", r161);
    r162 = DYMsg(r108, @selector(count));
    if (r162) goto label_0x3b3104;

label_0x3b2658: ;
    r163 = DYMsg(r152, @selector(objectForKeyedSubscript:), @"video_list");
    r164 = DYMsg(r152, @selector(objectForKeyedSubscript:), @"qualities");
    r165 = DYMsg(r152, @selector(objectForKeyedSubscript:), @"videos");
    r166 = DYMsg(0, @selector(objectForKeyedSubscript:), @"video");
    r167 = DYMsg(objc_getClass("NSDictionary"), @selector(class));
    r168 = DYCallSDK(objc_opt_isKindOfClass, r166, r167, @"video");
    if (!(r168 & 1)) goto label_0x3b2734;
    r169 = DYMsg(0, @selector(objectForKeyedSubscript:), @"video");
    r170 = DYMsg(r169, @selector(objectForKeyedSubscript:), @"bit_rate");
    goto label_0x3b2734;

label_0x3b2734: ;
    r171 = DYMsg(objc_getClass("NSArray"), @selector(arrayWithObjects:count:), &local_0x5d0, 4);
    if (!(r168 & 1)) goto label_0x3b2764;
    r172 = DYMsg(r171, @selector(countByEnumeratingWithState:objects:count:), &local_0x290, &local_0x550, 16);
    if (!r172) goto label_0x3b30f8;

label_0x3b27a0: ;
    if ((*DYVal(v8)) == @selector(iconOnlyMode)) goto label_0x3b27c0;
    r173 = DYCallSDK(objc_enumerationMutation, r171);

label_0x3b27c0: ;
    r174 = DYMsg(objc_getClass("NSArray"), @selector(class));
    r175 = DYCallSDK(objc_opt_isKindOfClass, v8[v10], r174);
    if (!(r175 & 1)) goto label_0x3b30d8;
    r176 = DYMsg(v8[v10], @selector(countByEnumeratingWithState:objects:count:), &local_0x250, &local_0x4d0, 16);
    if (!r176) goto label_0x3b30d0;

label_0x3b2804: ;

label_0x3b280c: ;
    if ((*DYVal(v8)) == @selector(iconOnlyMode)) goto label_0x3b281c;
    r177 = DYCallSDK(objc_enumerationMutation, v8[v10]);

label_0x3b281c: ;
    r178 = DYMsg(objc_getClass("NSDictionary"), @selector(class));
    r179 = DYCallSDK(objc_opt_isKindOfClass, v8[0], r178);
    if (!(r179 & 1)) goto label_0x3b2870;
    r180 = DYMsg(v8[0], @selector(objectForKeyedSubscript:), @"play_url");
    if (!r180) goto label_0x3b28b8;
    goto label_0x3b29e8;
    r181 = DYMsg(DYVal(0)[0xb88], @selector(class));
    r182 = DYCallSDK(objc_opt_isKindOfClass, v8[0], r181, @"play_url");
    if (!(r182 & 1)) goto label_0x3b3094;
    r183 = DYMsg(DYVal(0)[0xb88], @selector(stringWithFormat:), @"视频源 %lu");
    return (DYVal(&local_0x318[0x10]))(&local_0x318, r183, @"", v8[0]);
    goto label_0x3b3090;

label_0x3b28b8: ;
    r184 = DYMsg(r183, @selector(objectForKeyedSubscript:), @"playUrl");
    if (!r184) goto label_0x3b28e8;
    goto label_0x3b29e8;

label_0x3b28e8: ;
    r185 = DYMsg(r183, @selector(objectForKeyedSubscript:), @"watch_url");
    if (!r185) goto label_0x3b291c;
    goto label_0x3b29e8;

label_0x3b291c: ;
    r186 = DYMsg(r183, @selector(objectForKeyedSubscript:), @"stream_url");
    if (!r186) goto label_0x3b2950;
    goto label_0x3b29e8;

label_0x3b2950: ;
    r187 = DYMsg(r183, @selector(objectForKeyedSubscript:), @"video_url");
    if (!r187) goto label_0x3b2984;
    goto label_0x3b29e8;

label_0x3b2984: ;
    r188 = DYMsg(r183, @selector(objectForKeyedSubscript:), @"url");
    if (!r188) goto label_0x3b29b4;
    goto label_0x3b29e8;

label_0x3b29b4: ;
    r189 = DYMsg(r183, @selector(objectForKeyedSubscript:), @"download_url");

label_0x3b29e8: ;
    r190 = hook_or_fn_0x3b3794();
    if (1) goto label_0x3b2b78;
    if (1) goto label_0x3b2b80;

label_0x3b2a00: ;
    if (1) goto label_0x3b2b88;

label_0x3b2a04: ;
    if (1) goto label_0x3b2b90;

label_0x3b2a08: ;
    if (1) goto label_0x3b2b98;

label_0x3b2a0c: ;
    if (!r180) goto label_0x3b2ba0;
    r191 = DYMsg(r190, @selector(length));
    if (r191) goto label_0x3b2ab0;
    r192 = DYMsg(r183, @selector(objectForKeyedSubscript:), @"play_addr");
    r193 = DYMsg(objc_getClass("NSDictionary"), @selector(class));
    r194 = DYCallSDK(objc_opt_isKindOfClass, r192, r193, @"play_addr");
    if (!(r194 & 1)) goto label_0x3b2ab0;
    r195 = DYMsg(r183, @selector(objectForKeyedSubscript:), @"play_addr");
    r196 = DYMsg(r195, @selector(objectForKeyedSubscript:), @"url_list");
    r197 = DYMsg(objc_getClass("NSArray"), @selector(class));
    r198 = DYCallSDK(objc_opt_isKindOfClass, r196, r197, @"url_list");
    if (!(r198 & 1)) goto label_0x3b2aac;
    r199 = DYMsg(r196, @selector(count));
    if (!r199) goto label_0x3b2aac;
    r200 = DYMsg(r196, @selector(firstObject));
    r201 = hook_or_fn_0x3b3794(r200, r197, @"url_list");
    r202 = DYMsg(r201, @selector(length));
    if (r202) goto label_0x3b2b44;
    r203 = DYMsg(r183, @selector(objectForKeyedSubscript:), @"url_list");
    r204 = DYMsg(objc_getClass("NSArray"), @selector(class));
    r205 = DYCallSDK(objc_opt_isKindOfClass, r203, r204, @"url_list");
    if (!(r205 & 1)) goto label_0x3b2b40;
    r206 = DYMsg(r183, @selector(objectForKeyedSubscript:), @"url_list");
    r207 = DYMsg(r206, @selector(count));
    if (!r207) goto label_0x3b2b44;
    r208 = DYMsg(r183, @selector(objectForKeyedSubscript:), @"url_list");
    r209 = DYMsg(r208, @selector(firstObject));
    r210 = hook_or_fn_0x3b3794(r209, r204, @"url_list");

label_0x3b2b44: ;
    r211 = DYMsg(r183, @selector(objectForKeyedSubscript:), @"level");
    if (!r211) goto label_0x3b2ba8;
    goto label_0x3b2cb4;
    if (!r211) goto label_0x3b2a00;
    if (!0) goto label_0x3b2a04;
    if (!0) goto label_0x3b2a08;
    if (!0) goto label_0x3b2a0c;
    if (r208) goto label_0x3b2a10;
    goto label_0x3b2a10;

label_0x3b2ba8: ;
    r212 = DYMsg(r183, @selector(objectForKeyedSubscript:), @"quality");
    if (!r212) goto label_0x3b2bd8;
    goto label_0x3b2cb4;

label_0x3b2bd8: ;
    r213 = DYMsg(r183, @selector(objectForKeyedSubscript:), @"label");
    if (!r213) goto label_0x3b2c0c;
    goto label_0x3b2cb4;

label_0x3b2c0c: ;
    r214 = DYMsg(r183, @selector(objectForKeyedSubscript:), @"gear_name");
    if (!r214) goto label_0x3b2c40;
    goto label_0x3b2cb4;

label_0x3b2c40: ;
    r215 = DYMsg(r183, @selector(objectForKeyedSubscript:), @"definition");
    if (!r215) goto label_0x3b2c78;
    goto label_0x3b2cb4;

label_0x3b2c78: ;
    r216 = DYMsg(r183, @selector(objectForKeyedSubscript:), @"name");

label_0x3b2cb4: ;
    r217 = hook_or_fn_0x3b3794();
    if (1) goto label_0x3b2d08;
    if (1) goto label_0x3b2d10;

label_0x3b2ccc: ;
    if (1) goto label_0x3b2d18;

label_0x3b2cd0: ;
    if (1) goto label_0x3b2d20;

label_0x3b2cd4: ;
    if (!r211) goto label_0x3b2d28;
    r218 = DYMsg(r183, @selector(objectForKeyedSubscript:), @"width");
    if (!r218) goto label_0x3b2d30;
    goto label_0x3b2d94;
    if (!1) goto label_0x3b2ccc;
    if (!r218) goto label_0x3b2cd0;
    if (!0) goto label_0x3b2cd4;
    if (r211) goto label_0x3b2cd8;
    goto label_0x3b2cd8;
    r219 = DYMsg(r183, @selector(objectForKeyedSubscript:), @"play_addr");
    r220 = DYMsg(objc_getClass("NSDictionary"), @selector(class));
    r221 = DYCallSDK(objc_opt_isKindOfClass, r219, r220, @"play_addr");
    if (!(r221 & 1)) goto label_0x3b2d8c;
    r222 = DYMsg(r183, @selector(objectForKeyedSubscript:), @"play_addr");
    r223 = DYMsg(r222, @selector(objectForKeyedSubscript:), @"width");
    goto label_0x3b2d94;

label_0x3b2d8c: ;
    r224 = hook_or_fn_0x3afa98(0, 0);
    if (!0) goto label_0x3b2da8;

label_0x3b2da8: ;
    if (r218) goto label_0x3b2db0;
    r225 = DYMsg(r183, @selector(objectForKeyedSubscript:), @"height");
    if (!r225) goto label_0x3b2de8;
    goto label_0x3b2e5c;

label_0x3b2de8: ;
    r226 = DYMsg(r183, @selector(objectForKeyedSubscript:), @"play_addr");
    r227 = DYMsg(g_data_0x7c2600, @selector(class));
    r228 = DYCallSDK(objc_opt_isKindOfClass, r226, r227, @"play_addr");
    if (!(r228 & 1)) goto label_0x3b2e50;
    r229 = DYMsg(r183, @selector(objectForKeyedSubscript:), @"play_addr");
    r230 = DYMsg(r229, @selector(objectForKeyedSubscript:), @"height");
    goto label_0x3b2e58;

label_0x3b2e50: ;

label_0x3b2e58: ;
    r231 = hook_or_fn_0x3afa98(0);
    if (!0) goto label_0x3b2e70;

label_0x3b2e70: ;
    if (r225) goto label_0x3b2e78;
    r232 = DYMsg(r183, @selector(objectForKeyedSubscript:), @"size");
    if (!r232) goto label_0x3b2ea8;
    goto label_0x3b2f44;

label_0x3b2ea8: ;
    r233 = DYMsg(r183, @selector(objectForKeyedSubscript:), @"data_size");
    if (!r233) goto label_0x3b2ed0;
    goto label_0x3b2f44;
    r234 = DYMsg(r183, @selector(objectForKeyedSubscript:), 0);
    r235 = DYMsg(objc_getClass("NSDictionary"), @selector(class));
    r236 = DYCallSDK(objc_opt_isKindOfClass, r234, r235, 0);
    if (!(r236 & 1)) goto label_0x3b2f34;
    r237 = DYMsg(r183, @selector(objectForKeyedSubscript:), 0);
    r238 = DYMsg(r237, @selector(objectForKeyedSubscript:), @"data_size");
    goto label_0x3b2f44;

label_0x3b2f34: ;
    r239 = hook_or_fn_0x3afa98(0, 0);
    if (!0) goto label_0x3b2f58;

label_0x3b2f58: ;
    if (!1) goto label_0x3b2f60;

label_0x3b2f60: ;
    if (r232) goto label_0x3b2f6c;
    r240 = DYMsg(objc_getClass("NSMutableArray"), @selector(array));
    if (r224 < 1) goto label_0x3b2fb4;
    r241 = DYMsg(objc_getClass("NSString"), @selector(stringWithFormat:), @"%lld×%lld");
    r242 = DYMsg(r240, @selector(addObject:), r241);

label_0x3b2fb4: ;
    r243 = DYMsg(r217, @selector(containsString:), @"MB");
    if ((r243 & 1)) goto label_0x3b2ff0;
    r244 = DYMsg(r217, @selector(containsString:), @"KB");
    if ((r244 & 1)) goto label_0x3b2ff0;
    r245 = DYMsg(r217, @selector(containsString:), @"GB");
    if (!(r245 & 1)) goto label_0x3b30a0;
    r246 = DYMsg(@"", @selector(length));
    if (!r246) goto label_0x3b3000;
    r247 = DYMsg(r240, @selector(addObject:), @"");
    r248 = DYMsg(r217, @selector(length));
    if (r248) goto label_0x3b3038;
    r249 = DYMsg(objc_getClass("NSString"), @selector(stringWithFormat:), @"视频画质 %lu");

label_0x3b3038: ;
    r250 = DYMsg(r240, @selector(componentsJoinedByString:), @" · ");
    return (DYVal(&local_0x318[0x10]))(&local_0x318, r249, r250, r210);
    if (r248) goto label_0x3b3070;
    if ((0 + 1) < r176) goto label_0x3b280c;
    goto label_0x3b30bc;

label_0x3b30a0: ;
    r251 = hook_or_fn_0x3b3a78(r249);
    goto label_0x3b2ff4;

label_0x3b30bc: ;
    r252 = DYMsg(r217, @selector(countByEnumeratingWithState:objects:count:), &local_0x250, &local_0x4d0, 16);
    if (r252) goto label_0x3b2804;

label_0x3b30d8: ;
    if ((v10 + 1) < v8) goto label_0x3b27a4;
    r253 = DYMsg(r171, @selector(countByEnumeratingWithState:objects:count:), &local_0x290, &local_0x550, 16);
    if (r253) goto label_0x3b27a0;

label_0x3b30f8: ;
    r254 = DYMsg(@[@"play_url", @"playUrl", @"watch_url", @"stream_url", @"video_url", @"videoUrl", @"nwm_video_url", @"url"], @selector(countByEnumeratingWithState:objects:count:), &local_0x210, &local_0x450, 16);
    if (!r254) goto label_0x3b31cc;

label_0x3b3144: ;

label_0x3b3148: ;
    if ((*DYVal(v8)) == (*DYVal(v8))) goto label_0x3b3158;
    r255 = DYCallSDK(objc_enumerationMutation, @[@"play_url", @"playUrl", @"watch_url", @"stream_url", @"video_url", @"videoUrl", @"nwm_video_url", @"url"]);

label_0x3b3158: ;
    r256 = DYMsg((0 + 1), @selector(objectForKeyedSubscript:), v8[0]);
    r257 = DYMsg(objc_getClass("NSString"), @selector(class));
    r258 = DYCallSDK(objc_opt_isKindOfClass, r256, r257, v8[0]);
    if (!(r258 & 1)) goto label_0x3b31ac;
    r259 = DYMsg((0 + 1), @selector(objectForKeyedSubscript:), v8[0]);
    return (DYVal(&local_0x318[0x10]))(&local_0x318, @"无水印视频", @"主直链", r259);
    if ((0 + 1) < r254) goto label_0x3b3148;
    r260 = DYMsg(@[@"play_url", @"playUrl", @"watch_url", @"stream_url", @"video_url", @"videoUrl", @"nwm_video_url", @"url"], @selector(countByEnumeratingWithState:objects:count:), &local_0x210, &local_0x450, 16);
    if (r260) goto label_0x3b3144;

label_0x3b31cc: ;
    r261 = DYMsg((0 + 1), @selector(objectForKeyedSubscript:), @"image_list");
    r262 = DYMsg(objc_getClass("NSArray"), @selector(class));
    r263 = DYCallSDK(objc_opt_isKindOfClass, r261, r262, @"image_list");
    if (!(r263 & 1)) goto label_0x3b3220;
    r264 = DYMsg((0 + 1), @selector(objectForKeyedSubscript:), @"image_list");
    goto label_0x3b3274;

label_0x3b3220: ;
    r265 = DYMsg((0 + 1), @selector(objectForKeyedSubscript:), @"images");
    r266 = DYMsg(r264[0xc48], @selector(class));
    r267 = DYCallSDK(objc_opt_isKindOfClass, r265, r266, @"images");
    if (!(r267 & 1)) goto label_0x3b3270;
    r268 = DYMsg((0 + 1), @selector(objectForKeyedSubscript:), @"images");
    goto label_0x3b3274;

label_0x3b3270: ;
    r269 = DYMsg(0, @selector(countByEnumeratingWithState:objects:count:), &local_0x1d0, &local_0x3d0, 16);
    if (!r269) goto label_0x3b3424;

label_0x3b32b4: ;

label_0x3b32b8: ;
    if ((*DYVal(v8)) == (*DYVal(v8))) goto label_0x3b32c8;
    r270 = DYCallSDK(objc_enumerationMutation, 0);

label_0x3b32c8: ;
    r271 = DYMsg(objc_getClass("NSString"), @selector(class));
    r272 = DYCallSDK(objc_opt_isKindOfClass, v8[0], r271);
    if (!(r272 & 1)) goto label_0x3b32e4;
    goto label_0x3b331c;
    r273 = DYMsg(objc_getClass("NSDictionary"), @selector(class));
    r274 = DYCallSDK(objc_opt_isKindOfClass, v8[0], r273);
    if (!(r274 & 1)) goto label_0x3b331c;
    r275 = DYMsg(v8[0], @selector(objectForKeyedSubscript:), @"url");
    if (!r275) goto label_0x3b3324;
    goto label_0x3b3394;
    goto label_0x3b33c4;

label_0x3b3324: ;
    r276 = DYMsg(0, @selector(objectForKeyedSubscript:), @"url_list");
    r277 = DYMsg(objc_getClass("NSArray"), @selector(class));
    r278 = DYCallSDK(objc_opt_isKindOfClass, r276, r277, @"url_list");
    if (!(r278 & 1)) goto label_0x3b3384;
    r279 = DYMsg(0, @selector(objectForKeyedSubscript:), @"url_list");
    r280 = DYMsg(r279, @selector(firstObject));
    goto label_0x3b338c;

label_0x3b3384: ;

label_0x3b338c: ;

label_0x3b3394: ;
    r281 = hook_or_fn_0x3b3794();
    if (!0) goto label_0x3b33b4;

label_0x3b33b4: ;
    if (r275) goto label_0x3b33bc;

label_0x3b33c4: ;
    r282 = DYMsg(0, @selector(count));
    r283 = DYMsg(objc_getClass("NSString"), @selector(stringWithFormat:), @"原图 %lu/%lu");
    return (DYVal(&local_0x318[0x10]))(&local_0x318, r283, @"无水印图片", r281);
    if ((0 + 1) < r269) goto label_0x3b32b8;
    r284 = DYMsg(0, @selector(countByEnumeratingWithState:objects:count:), &local_0x1d0, &local_0x3d0, 16);
    if (r284) goto label_0x3b32b4;
    r285 = DYMsg(r284, @selector(objectForKeyedSubscript:), @"live_photo_videos");
    r286 = DYMsg(objc_getClass("NSArray"), @selector(class));
    r287 = DYCallSDK(objc_opt_isKindOfClass, r285, r286, @"live_photo_videos", &local_0x3d0);
    if (!(r287 & 1)) goto label_0x3b3478;
    r288 = DYMsg(r284, @selector(objectForKeyedSubscript:), @"live_photo_videos");
    goto label_0x3b347c;

label_0x3b3478: ;
    r289 = DYMsg(0, @selector(countByEnumeratingWithState:objects:count:), &local_0x190, &local_0x350, 16);
    if (!r289) goto label_0x3b357c;

label_0x3b34b0: ;

label_0x3b34b4: ;
    if ((*DYVal(v8)) == (*DYVal(v8))) goto label_0x3b34c4;
    r290 = DYCallSDK(objc_enumerationMutation, 0);

label_0x3b34c4: ;
    r291 = DYMsg(objc_getClass("NSString"), @selector(class));
    r292 = DYCallSDK(objc_opt_isKindOfClass, v8[0], r291);
    if (!(r292 & 1)) goto label_0x3b34e0;
    goto label_0x3b3524;
    r293 = DYMsg(objc_getClass("NSDictionary"), @selector(class));
    r294 = DYCallSDK(objc_opt_isKindOfClass, v8[0], r293);
    if (!(r294 & 1)) goto label_0x3b3524;
    r295 = DYMsg(v8[0], @selector(objectForKeyedSubscript:), @"url");
    r296 = hook_or_fn_0x3b3794(r295, r293, @"url");
    goto label_0x3b3528;

label_0x3b3528: ;
    r297 = DYMsg(objc_getClass("NSString"), @selector(stringWithFormat:), @"实况视频 %lu");
    return (DYVal(&local_0x318[0x10]))(&local_0x318, r297, @"Live Photo", r296);
    if ((0 + 1) < r289) goto label_0x3b34b4;
    r298 = DYMsg(0, @selector(countByEnumeratingWithState:objects:count:), &local_0x190, &local_0x350, 16);
    if (r298) goto label_0x3b34b0;
    r299 = DYMsg((0 + 1), @selector(objectForKeyedSubscript:), @"music_url");
    if (!r299) goto label_0x3b35bc;
    goto label_0x3b3610;

label_0x3b35bc: ;
    r300 = DYMsg((0 + 1), @selector(objectForKeyedSubscript:), @"audio_url");
    if (!r300) goto label_0x3b35f0;
    goto label_0x3b3610;

label_0x3b35f0: ;
    r301 = DYMsg((0 + 1), @selector(objectForKeyedSubscript:), @"music");

label_0x3b3610: ;
    r302 = hook_or_fn_0x3b3794(r301);
    if (!1) goto label_0x3b362c;

label_0x3b362c: ;
    if (r299) goto label_0x3b3634;
    r303 = DYMsg(r302, @selector(length));
    if (!r303) goto label_0x3b3660;
    r304 = (DYVal(&local_0x318[0x10]))(&local_0x318, @"原声音乐", @"音频直链", r302);

label_0x3b3660: ;
    r305 = DYMsg((0 + 1), @selector(objectForKeyedSubscript:), @"cover");
    if (r305) goto label_0x3b369c;
    r306 = DYMsg((0 + 1), @selector(objectForKeyedSubscript:), @"cover_url");

label_0x3b369c: ;
    r307 = hook_or_fn_0x3b3794(r306);
    if (r305) goto label_0x3b36b8;
    r308 = DYMsg(r307, @selector(length));
    if (!r308) goto label_0x3b36cc;
    r309 = DYMsg(r108, @selector(count));
    if (!r309) goto label_0x3b36e8;
    r310 = DYMsg(r307, @selector(length));
    if (!r310) goto label_0x3b370c;
    goto label_0x3b36f8;

label_0x3b36e8: ;
    return (DYVal(&local_0x318[0x10]))(&local_0x318, @"作品封面", @"封面图片", r307);

label_0x3b370c: ;
    r311 = DYMsg(1, @selector(setStreams:), (*DYVal(v8)));
    if (stack_chk_guard != v8) goto label_0x3b3790;
    return 1;

label_0x3b3790: ;

label_0x3b1694: ;
label_0x3b17fc: ;
label_0x3b1804: ;
label_0x3b1904: ;
label_0x3b190c: ;
label_0x3b19b8: ;
label_0x3b1a1c: ;
label_0x3b1ac8: ;
label_0x3b1b10: ;
label_0x3b1b14: ;
label_0x3b1b6c: ;
label_0x3b1c88: ;
label_0x3b1d00: ;
label_0x3b1e88: ;
label_0x3b1f08: ;
label_0x3b1fd4: ;
label_0x3b1fdc: ;
label_0x3b1fe4: ;
label_0x3b1ff0: ;
label_0x3b2044: ;
label_0x3b20a0: ;
label_0x3b213c: ;
label_0x3b22e0: ;
label_0x3b2310: ;
label_0x3b2318: ;
label_0x3b2320: ;
label_0x3b2328: ;
label_0x3b2330: ;
label_0x3b2338: ;
label_0x3b23e0: ;
label_0x3b2420: ;
label_0x3b2430: ;
label_0x3b2488: ;
label_0x3b2520: ;
label_0x3b253c: ;
label_0x3b2558: ;
label_0x3b2560: ;
label_0x3b256c: ;
label_0x3b2574: ;
label_0x3b257c: ;
label_0x3b2598: ;
label_0x3b2764: ;
label_0x3b27a4: ;
label_0x3b2870: ;
label_0x3b2a10: ;
label_0x3b2aac: ;
label_0x3b2ab0: ;
label_0x3b2b40: ;
label_0x3b2b78: ;
label_0x3b2b80: ;
label_0x3b2b88: ;
label_0x3b2b90: ;
label_0x3b2b98: ;
label_0x3b2ba0: ;
label_0x3b2cd8: ;
label_0x3b2d08: ;
label_0x3b2d10: ;
label_0x3b2d18: ;
label_0x3b2d20: ;
label_0x3b2d28: ;
label_0x3b2d30: ;
label_0x3b2d94: ;
label_0x3b2db0: ;
label_0x3b2e5c: ;
label_0x3b2e78: ;
label_0x3b2ed0: ;
label_0x3b2f44: ;
label_0x3b2f6c: ;
label_0x3b2ff0: ;
label_0x3b2ff4: ;
label_0x3b3000: ;
label_0x3b3070: ;
label_0x3b3090: ;
label_0x3b3094: ;
label_0x3b30d0: ;
label_0x3b3104: ;
label_0x3b31ac: ;
label_0x3b3274: ;
label_0x3b32e4: ;
label_0x3b331c: ;
label_0x3b33bc: ;
label_0x3b3424: ;
label_0x3b347c: ;
label_0x3b34e0: ;
label_0x3b3524: ;
label_0x3b357c: ;
label_0x3b3634: ;
label_0x3b36b8: ;
label_0x3b36cc: ;
label_0x3b36f8: ;
label_0x3b3768: ;
label_0x3b3770: ;
    return (DYVal)DYVal();
}

#pragma mark - @implementation DIWorkDataPanelVC

@implementation DIWorkDataPanelVC

// [0x3ab018..0x3ab4c8]
- (void)viewDidLoad {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12, r13, r14, r15, r16;
    DYVal r17, r18, r19, r20, r21, r22, r23, r24, r25, r26, r27, r28, r29, r30, r31, r32;
    DYVal r33, r34, r35, r36, r37, r38, r39, r40, r41, r42, r43, r44, r45, r46, r47, r48;
    DYVal r49, r50, r51, r52, r53, r54, r55, r56, r57, r58, r59, r60, r61, r62, r63, r64;
    DYVal r65, r66, r67;
    DYVal cond, v0, v2, v3, v4, v5, v8;
    double d0 = 0.0, d1 = 0.0, d2 = 0.0, d3 = 0.0;
    r1 = DYMsgSuper(self, class_getSuperclass(objc_getClass("DIWorkDataPanelVC")), @selector(viewDidLoad));
    r2 = DYMsg(objc_getClass("UIColor"), @selector(clearColor));
    r3 = DYMsg(self, @selector(view));
    r4 = DYMsg(r3, @selector(setBackgroundColor:), r2);
    r5 = DYMsg(self, @selector(view));
    r6 = DYMsg(r5, @selector(bounds));
    r7 = DYMsg(DYMsg(objc_getClass("UIView"), @selector(alloc)), @selector(initWithFrame:), CGRectMake(d0, d1, d2, d3));
    r8 = DYMsg(self, @selector(setDimView:), r7);
    r9 = DYMsg(self, @selector(dimView));
    r10 = DYMsg(r9, @selector(setAutoresizingMask:), 18);
    r11 = DYMsg(objc_getClass("UIColor"), @selector(colorWithWhite:alpha:), 18, v3);
    r12 = DYMsg(self, @selector(dimView));
    r13 = DYMsg(r12, @selector(setBackgroundColor:), r11);
    r14 = DYMsg(self, @selector(dimView));
    r15 = DYMsg(r14, @selector(setAlpha:), 0.0);
    r16 = DYMsg(DYMsg(objc_getClass("UITapGestureRecognizer"), @selector(alloc)), @selector(initWithTarget:action:), self, @selector(handleDismiss));
    r17 = DYMsg(r16, @selector(setDelegate:), self);
    r18 = DYMsg(self, @selector(dimView));
    r19 = DYMsg(r18, @selector(addGestureRecognizer:), r16);
    r20 = DYMsg(self, @selector(view));
    r21 = DYMsg(self, @selector(dimView));
    r22 = DYMsg(r20, @selector(addSubview:), r21);
    r23 = hook_or_fn_0x3a8c78(r20, @selector(viewDidLoad), r21, @selector(handleDismiss));
    r24 = DYMsg(self, @selector(view));
    r25 = hook_or_fn_0x457224(r24, @selector(viewDidLoad), r21, @selector(handleDismiss));
    if (cond != 0) goto label_0x3ab1a4;
    goto label_0x3ab25c;

label_0x3ab1a4: ;
    if (v8 >= 3) goto label_0x3ab1d0;
    goto label_0x3ab25c;
    r26 = hook_or_fn_0x038560(26, 0, 0);
    if (!r26) goto label_0x3ab23c;
    r27 = hook_or_fn_0x02b0e4(r26, 26, 0, 0);
    if (!r27) goto label_0x3ab23c;
    r28 = DYMsg(objc_getClass("UIGlassEffect"), @selector(effectWithStyle:), (0 == 4));
    r29 = DYMsg(objc_getClass("UIColor"), @selector(colorWithWhite:alpha:), (0 == 4), 0);
    r30 = DYMsg(r28, @selector(setTintColor:), r29);
    if (r28) goto label_0x3ab258;

label_0x3ab23c: ;
    r31 = DYMsg(objc_getClass("UIBlurEffect"), @selector(effectWithStyle:), 16);

label_0x3ab258: ;
    r32 = DYMsg(DYMsg(objc_getClass("UIVisualEffectView"), @selector(alloc)), @selector(initWithEffect:), r31);
    r33 = DYMsg(self, @selector(setCardGlass:), r32);
    r34 = DYMsg(self, @selector(cardGlass));
    r35 = DYMsg(r34, @selector(layer));
    r36 = DYMsg(r35, @selector(setCornerRadius:), 26);
    r37 = DYMsg(self, @selector(cardGlass));
    r38 = DYMsg(r37, @selector(setClipsToBounds:), 1);
    r39 = DYMsg(self, @selector(cardGlass));
    r40 = DYMsg(r39, @selector(layer));
    r41 = DYMsg(r40, @selector(setCornerCurve:), DYVal(kCACornerCurveContinuous));
    if (!0) goto label_0x3ab308;
    if (!1) goto label_0x3ab338;
    goto label_0x3ab34c;

label_0x3ab308: ;
    r42 = hook_or_fn_0x02b0e4();
    if ((r42 & 1)) goto label_0x3ab44c;
    r43 = DYMsg(self, @selector(cardGlass));
    r44 = hook_or_fn_0x45f55c(r43, 1, (0 == 4));
    goto label_0x3ab448;

label_0x3ab338: ;

label_0x3ab34c: ;
    r45 = DYMsg(v0, @selector(colorWithRed:green:blue:alpha:), v2, v3, v4, v5);
    r46 = DYMsg(self, @selector(cardGlass));
    r47 = DYMsg(r46, @selector(setBackgroundColor:), r45);
    if (!(1 & 1)) goto label_0x3ab3c0;
    r48 = DYMsg(self, @selector(cardGlass));
    r49 = DYMsg(r48, @selector(layer));
    r50 = DYMsg(r49, @selector(setBorderWidth:), 0.5);
    goto label_0x3ab404;

label_0x3ab3c0: ;
    r51 = DYMsg(self, @selector(cardGlass));
    r52 = DYMsg(r51, @selector(layer));
    r53 = DYMsg(r52, @selector(setBorderWidth:), 0.5);

label_0x3ab404: ;
    r54 = DYMsg(v0, @selector(colorWithWhite:alpha:), v2, v3);
    r55 = DYMsg(r54, @selector(CGColor));
    r56 = DYMsg(self, @selector(cardGlass));
    r57 = DYMsg(r56, @selector(layer));
    r58 = DYMsg(r57, @selector(setBorderColor:), r55);

label_0x3ab44c: ;
    r59 = DYMsg(self, @selector(cardGlass));
    r60 = DYMsg(r59, @selector(setAlpha:), 0.0);
    r61 = DYMsg(self, @selector(view));
    r62 = DYMsg(self, @selector(cardGlass));
    r63 = DYMsg(r61, @selector(addSubview:), r62);
    r64 = DYMsg(self, @selector(rebuildCardUI));
    r65 = DYMsg(self, @selector(loadAvatarAsync));
    r66 = DYMsg(self, @selector(skipInitialRemoteQuery));
    if ((r66 & 1)) goto label_0x3ab4b8;
    r67 = DYMsg(self, @selector(queryRemotePlayCountIfConfiguredWithTopPrompt:), 0);
    return;

label_0x3ab1d0: ;
label_0x3ab25c: ;
label_0x3ab448: ;
label_0x3ab4b8: ;
    return;
}

// [0x3ab4c8..0x3ab50c]
- (BOOL)gestureRecognizer:(id)gestureRecognizer shouldReceiveTouch:(id)shouldReceiveTouch {
    DYVal r1, r2;
    r1 = DYMsg(shouldReceiveTouch, @selector(view));
    r2 = DYMsg(self, @selector(dimView));
    return (r1 == r2);
}

// [0x3ab50c..0x3ab5a4]
- (void)viewDidAppear:(BOOL)viewDidAppear {
    DYVal r1, r2, r3, r4, r5;
    DYVal local_0x30, local_0x8;
    DYVal v5, v6, v7;
    r1 = DYMsgSuper(self, class_getSuperclass(objc_getClass("DIWorkDataPanelVC")), @selector(viewDidAppear:), viewDidAppear);
    r2 = DYCallSDK(CGAffineTransformMakeScale, r1, @selector(viewDidAppear:), viewDidAppear);
    r3 = DYMsg(self, @selector(cardGlass));
    r4 = DYMsg(r3, @selector(setTransform:), &local_0x30);
    r5 = DYMsg(objc_getClass("UIView"), @selector(animateWithDuration:delay:usingSpringWithDamping:initialSpringVelocity:options:animations:completion:), 0x20000, &local_0x8, 0, v5, v6, v7, 0x5c0000);
    return;
}

// [0x3ab5a4..0x3ab6a8]
- (void)loadAvatarAsync {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9;
    DYVal local_0x0, local_0x28;
    r1 = DYMsg(self, @selector(avatarURL));
    r2 = DYMsg(r1, @selector(length));
    if (!r2) goto label_0x3ab688;
    r3 = DYMsg(self, @selector(loadedAvatarImage));
    if (r3) goto label_0x3ab680;
    r4 = DYMsg(self, @selector(avatarURL));
    r5 = DYMsg(objc_getClass("NSURL"), @selector(URLWithString:), r4);
    if (!r5) goto label_0x3ab67c;
    *&local_0x28 = /* weak */ self;
    r6 = DYMsg(objc_getClass("NSURLSession"), @selector(sharedSession));
    r7 = DYMsg(r6, @selector(dataTaskWithURL:completionHandler:), r5, &local_0x0);
    r8 = DYMsg(r7, @selector(resume));

label_0x3ab680: ;
    return;

label_0x3ab688: ;
    return;
    goto label_0x3ab6a0;
    r9 = __Unwind_Resume(r5);

label_0x3ab67c: ;
label_0x3ab6a0: ;
    return;
}

// [0x3ab6a8..0x3ad6a0]
- (void)rebuildCardUI {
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
    DYVal r401, r402, r403, r404, r405, r406, r407, r408;
    DYVal local_0x128, local_0x168, local_0x1b0, local_0x1f8, local_0x210, local_0x228;
    DYVal stack_chk_guard, v0, v2, v29, v3, v5, v8;
    double d2 = 0.0, d3 = 0.0, d8 = 0.0, d9 = 0.0;
    r1 = DYMsg(self, @selector(cardGlass));
    r2 = DYMsg(r1, @selector(contentView));
    r3 = DYMsg(r2, @selector(subviews));
    r4 = DYMsg(r3, @selector(copy));
    r5 = DYMsg(r4, @selector(countByEnumeratingWithState:objects:count:), &local_0x1b0, &local_0x228, 16);
    if (!r5) goto label_0x3ab76c;

label_0x3ab734: ;

label_0x3ab738: ;
    if ((*DYVal(v8)) == (*&local_0x1b0)) goto label_0x3ab748;
    r6 = DYCallSDK(objc_enumerationMutation, r4);

label_0x3ab748: ;
    r7 = DYMsg(v8[0], @selector(removeFromSuperview));
    if ((0 + 1) < r5) goto label_0x3ab738;
    r8 = DYMsg(r4, @selector(countByEnumeratingWithState:objects:count:), &local_0x1b0, &local_0x228, 16);
    if (r8) goto label_0x3ab734;
    r9 = hook_or_fn_0x3a8c78(r4, &local_0x1b0, &local_0x228);
    r10 = DYMsg(self, @selector(view));
    r11 = hook_or_fn_0x457224(r10, &local_0x1b0, &local_0x228);
    if (r9 == 3) goto label_0x3ab828;
    if (((r9 == 3) & 1)) goto label_0x3ab828;
    r12 = DYMsg(objc_getClass("UIColor"), @selector(whiteColor));
    r13 = DYMsg(objc_getClass("UIColor"), @selector(colorWithWhite:alpha:), &local_0x1b0, &local_0x228);
    r14 = DYMsg(objc_getClass("UIColor"), @selector(colorWithWhite:alpha:), &local_0x1b0, &local_0x228);
    goto label_0x3ab898;

label_0x3ab828: ;
    r15 = DYMsg(objc_getClass("UIColor"), @selector(colorWithWhite:alpha:), v2, v3);
    r16 = DYMsg(objc_getClass("UIColor"), @selector(colorWithWhite:alpha:), v2, v3);
    r17 = DYMsg(objc_getClass("UIColor"), @selector(colorWithWhite:alpha:), v2, v3);

label_0x3ab898: ;
    r18 = DYMsg(v0, @selector(colorWithWhite:alpha:), v2, v3);
    r19 = DYMsg(objc_getClass("UIScreen"), @selector(mainScreen));
    r20 = DYMsg(r19, @selector(bounds));
    r21 = DYMsg(self, @selector(view));
    r22 = DYMsg(r21, @selector(safeAreaInsets));
    r23 = DYMsg(self, @selector(view));
    r24 = DYMsg(r23, @selector(safeAreaInsets));
    r25 = DYMsg(DYMsg(objc_getClass("UIView"), @selector(alloc)), @selector(initWithFrame:), CGRectMake(0.0, 0.0, d2, 54));
    r26 = DYMsg(self, @selector(setTopBar:), r25);
    r27 = DYMsg(self, @selector(cardGlass));
    r28 = DYMsg(r27, @selector(contentView));
    r29 = DYMsg(self, @selector(topBar));
    r30 = DYMsg(r28, @selector(addSubview:), r29);
    r31 = DYMsg(DYMsg(objc_getClass("UILabel"), @selector(alloc)), @selector(initWithFrame:), CGRectMake(16, 15, 82, 24));
    r32 = DYMsg(r31, @selector(setText:), @"作品数据");
    r33 = DYMsg(objc_getClass("UIFont"), @selector(systemFontOfSize:weight:), @"作品数据", v3);
    r34 = DYMsg(r31, @selector(setFont:), r33);
    r35 = DYMsg(r31, @selector(setTextColor:), r15);
    r36 = DYMsg(self, @selector(topBar));
    r37 = DYMsg(r36, @selector(addSubview:), r31);
    r38 = DYMsg(objc_getClass("UIButton"), @selector(buttonWithType:), 1);
    r39 = DYMsg(self, @selector(setCloseBtn:), r38);
    r40 = DYMsg(self, @selector(closeBtn));
    r41 = DYMsg(r40, @selector(setFrame:), CGRectMake((d9 + -16), 13, 28, 28));
    r42 = DYMsg(objc_getClass("UIImageSymbolConfiguration"), @selector(configurationWithPointSize:weight:), 5, v3);
    r43 = DYMsg(objc_getClass("UIImage"), @selector(systemImageNamed:withConfiguration:), @"xmark.circle.fill", r42);
    r44 = DYMsg(self, @selector(closeBtn));
    r45 = DYMsg(r44, @selector(setImage:forState:), r43, 0);
    r46 = DYMsg(self, @selector(closeBtn));
    r47 = DYMsg(r46, @selector(setTintColor:), r16);
    r48 = DYMsg(self, @selector(closeBtn));
    r49 = DYMsg(r48, @selector(addTarget:action:forControlEvents:), self, @selector(handleDismiss), 64);
    r50 = DYMsg(self, @selector(topBar));
    r51 = DYMsg(self, @selector(closeBtn));
    r52 = DYMsg(r50, @selector(addSubview:), r51);
    r53 = DYMsg(objc_getClass("UIButton"), @selector(buttonWithType:), 1);
    r54 = DYMsg(self, @selector(setInfoCopyBtn:), r53);
    r55 = DYMsg(self, @selector(closeBtn));
    r56 = DYMsg(r55, @selector(frame));
    r57 = DYCallSDK(CGRectGetMinX, r56, r53, @selector(handleDismiss));
    r58 = DYMsg(self, @selector(infoCopyBtn));
    r59 = DYMsg(r58, @selector(setFrame:), CGRectMake((20 + -8), 12, 28, 30));
    r60 = DYMsg(self, @selector(infoCopyBtn));
    r61 = DYMsg(r60, @selector(setBackgroundColor:), r17);
    r62 = DYMsg(self, @selector(infoCopyBtn));
    r63 = DYMsg(r62, @selector(layer));
    r64 = DYMsg(r63, @selector(setCornerRadius:), 15);
    r65 = DYMsg(self, @selector(infoCopyBtn));
    r66 = DYMsg(r65, @selector(layer));
    r67 = DYMsg(r66, @selector(setBorderWidth:), 15);
    r68 = DYMsg(r18, @selector(CGColor));
    r69 = DYMsg(self, @selector(infoCopyBtn));
    r70 = DYMsg(r69, @selector(layer));
    r71 = DYMsg(r70, @selector(setBorderColor:), r68);
    r72 = DYMsg(self, @selector(infoCopyBtn));
    r73 = DYMsg(r72, @selector(setTintColor:), r15);
    r74 = DYMsg(self, @selector(infoCopyBtn));
    r75 = DYMsg(r74, @selector(setTitleColor:forState:), r15, 0);
    r76 = DYMsg(objc_getClass("UIFont"), @selector(systemFontOfSize:weight:), r15, 0);
    r77 = DYMsg(self, @selector(infoCopyBtn));
    r78 = DYMsg(r77, @selector(titleLabel));
    r79 = DYMsg(r78, @selector(setFont:), r76);
    r80 = DYMsg(self, @selector(infoCopyBtn));
    r81 = DYMsg(objc_getClass("UIImageSymbolConfiguration"), @selector(configurationWithPointSize:weight:), 6, 0);
    r82 = DYMsg(objc_getClass("UIImage"), @selector(systemImageNamed:withConfiguration:), @"doc.on.doc", r81);
    r83 = DYMsg(r80, @selector(setImage:forState:), r82, 0);
    r84 = DYMsg(self, @selector(infoCopyBtn));
    r85 = DYMsg(r84, @selector(setTitle:forState:), @" 复制信息", 0);
    r86 = DYMsg(self, @selector(infoCopyBtn));
    r87 = DYMsg(r86, @selector(addTarget:action:forControlEvents:), self, @selector(handleCopyAllInfo), 64);
    r88 = DYMsg(self, @selector(topBar));
    r89 = DYMsg(self, @selector(infoCopyBtn));
    r90 = DYMsg(r88, @selector(addSubview:), r89);
    r91 = DYMsg(objc_getClass("UIButton"), @selector(buttonWithType:), 1);
    r92 = DYMsg(self, @selector(setDownloadBtn:), r91);
    r93 = DYMsg(self, @selector(infoCopyBtn));
    r94 = DYMsg(r93, @selector(frame));
    r95 = DYCallSDK(CGRectGetMinX, r94, r91, @selector(handleCopyAllInfo));
    r96 = DYMsg(self, @selector(downloadBtn));
    r97 = DYMsg(r96, @selector(setFrame:), CGRectMake((11 + -6), 12, 28, 30));
    r98 = DYMsg(self, @selector(downloadBtn));
    r99 = DYMsg(r98, @selector(setBackgroundColor:), r17);
    r100 = DYMsg(self, @selector(downloadBtn));
    r101 = DYMsg(r100, @selector(layer));
    r102 = DYMsg(r101, @selector(setCornerRadius:), 15);
    r103 = DYMsg(self, @selector(downloadBtn));
    r104 = DYMsg(r103, @selector(layer));
    r105 = DYMsg(r104, @selector(setBorderWidth:), 15);
    r106 = DYMsg(r18, @selector(CGColor));
    r107 = DYMsg(self, @selector(downloadBtn));
    r108 = DYMsg(r107, @selector(layer));
    r109 = DYMsg(r108, @selector(setBorderColor:), r106);
    r110 = DYMsg(self, @selector(downloadBtn));
    r111 = DYMsg(r110, @selector(setTintColor:), r15);
    r112 = DYMsg(self, @selector(downloadBtn));
    r113 = DYMsg(r112, @selector(setTitleColor:forState:), r15, 0);
    r114 = DYMsg(objc_getClass("UIFont"), @selector(systemFontOfSize:weight:), r15, 0);
    r115 = DYMsg(self, @selector(downloadBtn));
    r116 = DYMsg(r115, @selector(titleLabel));
    r117 = DYMsg(r116, @selector(setFont:), r114);
    r118 = DYMsg(self, @selector(downloadBtn));
    r119 = DYMsg(objc_getClass("UIImageSymbolConfiguration"), @selector(configurationWithPointSize:weight:), 6, 0);
    r120 = DYMsg(objc_getClass("UIImage"), @selector(systemImageNamed:withConfiguration:), @"arrow.down.circle", r119);
    r121 = DYMsg(r118, @selector(setImage:forState:), r120, 0);
    r122 = DYMsg(self, @selector(downloadBtn));
    r123 = DYMsg(r122, @selector(setTitle:forState:), @" 下载原画", 0);
    r124 = DYMsg(self, @selector(downloadBtn));
    r125 = DYMsg(r124, @selector(addTarget:action:forControlEvents:), self, @selector(handleDownloadOriginal), 64);
    r126 = DYMsg(self, @selector(topBar));
    r127 = DYMsg(self, @selector(downloadBtn));
    r128 = DYMsg(r126, @selector(addSubview:), r127);
    r129 = DYMsg(DYMsg(objc_getClass("UIScrollView"), @selector(alloc)), @selector(initWithFrame:), CGRectMake(11.5, 12, 28, 30));
    r130 = DYMsg(self, @selector(setScrollView:), r129);
    r131 = DYMsg(self, @selector(scrollView));
    r132 = DYMsg(r131, @selector(setShowsVerticalScrollIndicator:), 0);
    r133 = DYMsg(self, @selector(cardGlass));
    r134 = DYMsg(r133, @selector(contentView));
    r135 = DYMsg(self, @selector(scrollView));
    r136 = DYMsg(r134, @selector(addSubview:), r135);
    r137 = DYMsg(DYMsg(objc_getClass("UIView"), @selector(alloc)), @selector(initWithFrame:), CGRectMake(11.5, 12, 28, 30));
    r138 = DYMsg(self, @selector(setScrollContent:), r137);
    r139 = DYMsg(self, @selector(scrollView));
    r140 = DYMsg(self, @selector(scrollContent));
    r141 = DYMsg(r139, @selector(addSubview:), r140);
    r142 = (DYVal(&local_0x168[0x10]))(&local_0x168, r140, @selector(handleDownloadOriginal));
    r143 = DYMsg(DYMsg(objc_getClass("UIView"), @selector(alloc)), @selector(initWithFrame:), CGRectMake(12, 12, 56, 30));
    r144 = DYMsg(r143, @selector(layer));
    r145 = DYMsg(r144, @selector(setCornerRadius:), 28);
    if (!r143) goto label_0x3ac3a0;
    r146 = DYMsg(r143, @selector(bounds));
    r147 = DYCallSDK(CGRectIsEmpty, r146, r140, @selector(handleDownloadOriginal));
    if ((r147 & 1)) goto label_0x3ac3a0;
    r148 = DYMsg(objc_getClass("CAGradientLayer"), @selector(layer));
    r149 = DYMsg(r143, @selector(bounds));
    r150 = DYMsg(r148, @selector(setFrame:), CGRectMake(28, 12, 56, 30));
    r151 = DYMsg(objc_getClass("UIColor"), @selector(colorWithRed:green:blue:alpha:), r140, @selector(handleDownloadOriginal), 64, v5);
    r152 = DYMsg(r151, @selector(CGColor));
    r153 = DYMsg(objc_getClass("UIColor"), @selector(colorWithRed:green:blue:alpha:), r140, @selector(handleDownloadOriginal), 64, v5);
    r154 = DYMsg(r153, @selector(CGColor));
    r155 = DYMsg(objc_getClass("UIColor"), @selector(colorWithRed:green:blue:alpha:), r140, @selector(handleDownloadOriginal), 64, v5);
    r156 = DYMsg(r155, @selector(CGColor));
    r157 = DYMsg(objc_getClass("UIColor"), @selector(colorWithRed:green:blue:alpha:), r140, @selector(handleDownloadOriginal), 64, v5);
    r158 = DYMsg(r157, @selector(CGColor));
    r159 = DYMsg(objc_getClass("NSArray"), @selector(arrayWithObjects:count:), (v29 - 0xc8), 4);
    r160 = DYMsg(r148, @selector(setColors:), r159);
    r161 = DYMsg(r148, @selector(setStartPoint:), r159);
    r162 = DYMsg(r148, @selector(setEndPoint:), r159);
    r163 = DYMsg(objc_getClass("CAShapeLayer"), @selector(layer));
    r164 = DYMsg(r163, @selector(setLineWidth:), r159);
    r165 = DYMsg(objc_getClass("UIColor"), @selector(clearColor));
    r166 = DYMsg(r165, @selector(CGColor));
    r167 = DYMsg(r163, @selector(setFillColor:), r166);
    r168 = DYMsg(objc_getClass("UIColor"), @selector(blackColor));
    r169 = DYMsg(r168, @selector(CGColor));
    r170 = DYMsg(r163, @selector(setStrokeColor:), r169);
    r171 = DYMsg(r143, @selector(bounds));
    r172 = DYCallSDK(CGRectInset, r171, r169, 4);
    r173 = DYMsg(objc_getClass("UIBezierPath"), @selector(bezierPathWithRoundedRect:cornerRadius:), r169, 4);
    r174 = DYMsg(r173, @selector(CGPath));
    r175 = DYMsg(r163, @selector(setPath:), r174);
    r176 = DYMsg(r148, @selector(setMask:), r163);
    r177 = DYMsg(r143, @selector(layer));
    r178 = DYMsg(r177, @selector(addSublayer:), r148);
    r179 = DYMsg(r142, @selector(addSubview:), r143);
    r180 = DYMsg(DYMsg(objc_getClass("UIImageView"), @selector(alloc)), @selector(initWithFrame:), CGRectMake(3, 3, 50, 30));
    r181 = DYMsg(self, @selector(setAvatarIV:), r180);
    r182 = DYMsg(self, @selector(avatarIV));
    r183 = DYMsg(r182, @selector(layer));
    r184 = DYMsg(r183, @selector(setCornerRadius:), 25);
    r185 = DYMsg(self, @selector(avatarIV));
    r186 = DYMsg(r185, @selector(setClipsToBounds:), 1);
    r187 = DYMsg(self, @selector(avatarIV));
    r188 = DYMsg(r187, @selector(setContentMode:), 2);
    r189 = DYMsg(objc_getClass("UIColor"), @selector(colorWithWhite:alpha:), 2, 4);
    r190 = DYMsg(self, @selector(avatarIV));
    r191 = DYMsg(r190, @selector(setBackgroundColor:), r189);
    r192 = DYMsg(self, @selector(loadedAvatarImage));
    if (!r192) goto label_0x3ac4b0;
    r193 = DYMsg(self, @selector(loadedAvatarImage));
    r194 = DYMsg(self, @selector(avatarIV));
    r195 = DYMsg(r194, @selector(setImage:), r193);

label_0x3ac4b0: ;
    r196 = DYMsg(self, @selector(avatarIV));
    r197 = DYMsg(r143, @selector(addSubview:), r196);
    r198 = DYMsg(objc_getClass("UIButton"), @selector(buttonWithType:), 1);
    r199 = DYMsg(r198, @selector(setFrame:), CGRectMake(9, 74, 62, 22));
    r200 = DYMsg(r198, @selector(setTitle:forState:), @"保存头像", 0);
    r201 = DYMsg(r198, @selector(setTitleColor:forState:), r16, 0);
    r202 = DYMsg(objc_getClass("UIFont"), @selector(systemFontOfSize:weight:), r16, 0);
    r203 = DYMsg(r198, @selector(titleLabel));
    r204 = DYMsg(r203, @selector(setFont:), r202);
    r205 = DYMsg(r198, @selector(addTarget:action:forControlEvents:), self, @selector(handleSaveAvatar), 64);
    r206 = DYMsg(r142, @selector(addSubview:), r198);
    r207 = DYMsg(DYMsg(objc_getClass("UILabel"), @selector(alloc)), @selector(initWithFrame:), CGRectMake(80, 12, 62, 22));
    r208 = DYMsg(self, @selector(nickname));
    r209 = DYMsg(r208, @selector(length));
    if (!r209) goto label_0x3ac5b0;
    r210 = DYMsg(self, @selector(nickname));
    goto label_0x3ac5b8;

label_0x3ac5b0: ;

label_0x3ac5b8: ;
    r211 = DYMsg(self, @selector(workTypeTag));
    r212 = DYMsg(r211, @selector(length));
    if (!r212) goto label_0x3ac5f0;
    r213 = DYMsg(self, @selector(workTypeTag));
    goto label_0x3ac5f8;

label_0x3ac5f0: ;

label_0x3ac5f8: ;
    r214 = DYMsg(objc_getClass("NSString"), @selector(stringWithFormat:), @"%@ [%@]");
    r215 = DYMsg(r207, @selector(setText:), r214);
    if (!r212) goto label_0x3ac62c;
    if (!r209) goto label_0x3ac638;
    r216 = DYMsg(objc_getClass("UIFont"), @selector(systemFontOfSize:weight:), r214, v3);
    r217 = DYMsg(r207, @selector(setFont:), r216);
    r218 = DYMsg(r207, @selector(setTextColor:), r15);
    r219 = DYMsg(r142, @selector(addSubview:), r207);
    r220 = DYMsg(self, @selector(douyinID));
    r221 = DYMsg(r220, @selector(length));
    if (!r221) goto label_0x3ac6ec;
    r222 = DYMsg(self, @selector(douyinID));
    goto label_0x3ac6f4;

label_0x3ac6ec: ;

label_0x3ac6f4: ;
    r223 = DYMsg(objc_getClass("NSString"), @selector(stringWithFormat:), @"抖音号: %@");
    r224 = DYMsg(self, @selector(douyinID));
    r225 = (DYVal(&local_0x128[0x10]))(&local_0x128, r223, r224, @"已复制抖音号");
    r226 = DYMsg(r142, @selector(addSubview:), r225);
    if (!r221) goto label_0x3ac76c;
    r227 = DYMsg(self, @selector(uid));
    r228 = DYMsg(r227, @selector(length));
    if (!r228) goto label_0x3ac7a4;
    r229 = DYMsg(self, @selector(uid));
    goto label_0x3ac7ac;

label_0x3ac7a4: ;

label_0x3ac7ac: ;
    r230 = DYMsg(objc_getClass("NSString"), @selector(stringWithFormat:), @"UID: %@");
    r231 = DYMsg(self, @selector(uid));
    r232 = (DYVal(&local_0x128[0x10]))(&local_0x128, r230, r231, @"已复制 UID");
    r233 = DYMsg(r142, @selector(addSubview:), r232);
    if (!r228) goto label_0x3ac828;

label_0x3ac828: ;
    r234 = DYMsg(self, @selector(secUID));
    r235 = DYMsg(r234, @selector(length));
    r236 = DYMsg(self, @selector(secUID));
    if (r235 <= 18) goto label_0x3ac8a8;
    r237 = DYMsg(r236, @selector(substringToIndex:), 18);
    r238 = DYMsg(objc_getClass("NSString"), @selector(stringWithFormat:), @"secUID: %@… (点按复制)");
    goto label_0x3ac8fc;

label_0x3ac8a8: ;
    r239 = DYMsg(v0, @selector(length));
    if (!r239) goto label_0x3ac8d0;
    r240 = DYMsg(self, @selector(secUID));
    goto label_0x3ac8d8;

label_0x3ac8d0: ;

label_0x3ac8d8: ;
    r241 = DYMsg(objc_getClass("NSString"), @selector(stringWithFormat:), @"secUID: %@");
    if (!r239) goto label_0x3ac900;

label_0x3ac900: ;
    r242 = DYMsg(self, @selector(secUID));
    r243 = (DYVal(&local_0x128[0x10]))(&local_0x128, r241, r242, @"已复制 secUID");
    r244 = DYMsg(r142, @selector(addSubview:), r243);
    r245 = DYMsg(@[@{@"k": @"播放量", @"t": @"play"}, @{@"k": @"点赞量", @"t": @"digg"}, @{@"k": @"评论量", @"t": @"comm"}, @{@"k": @"收藏量", @"t": @"coll"}, @{@"k": @"分享量", @"t": @"share"}, @{@"k": @"下载量", @"t": @"down"}], @selector(count));
    if (0 >= r245) goto label_0x3acdc4;
    r246 = DYMsg(DYMsg(objc_getClass("UIView"), @selector(alloc)), @selector(initWithFrame:), CGRectMake(122, 68, 16, 60));
    r247 = DYMsg(r246, @selector(setBackgroundColor:), r17);
    r248 = DYMsg(r246, @selector(layer));
    r249 = DYMsg(r248, @selector(setCornerRadius:), 13);
    r250 = DYMsg(r246, @selector(layer));
    r251 = DYMsg(r250, @selector(setCornerCurve:), DYVal(kCACornerCurveContinuous));
    r252 = DYMsg(r246, @selector(layer));
    r253 = DYMsg(r252, @selector(setBorderWidth:), 13);
    r254 = DYMsg(r18, @selector(CGColor));
    r255 = DYMsg(r246, @selector(layer));
    r256 = DYMsg(r255, @selector(setBorderColor:), r254);
    r257 = DYMsg(self, @selector(scrollContent));
    r258 = DYMsg(r257, @selector(addSubview:), r246);
    r259 = DYMsg(DYMsg(objc_getClass("UILabel"), @selector(alloc)), @selector(initWithFrame:), CGRectMake(4, 6, 16, 15));
    r260 = DYMsg(@[@{@"k": @"播放量", @"t": @"play"}, @{@"k": @"点赞量", @"t": @"digg"}, @{@"k": @"评论量", @"t": @"comm"}, @{@"k": @"收藏量", @"t": @"coll"}, @{@"k": @"分享量", @"t": @"share"}, @{@"k": @"下载量", @"t": @"down"}], @selector(objectAtIndexedSubscript:), 0);
    r261 = DYMsg(r260, @selector(objectForKeyedSubscript:), @"k");
    r262 = DYMsg(r259, @selector(setText:), r261);
    r263 = DYMsg(objc_getClass("UIFont"), @selector(systemFontOfSize:weight:), r261, @"已复制 secUID");
    r264 = DYMsg(r259, @selector(setFont:), r263);
    r265 = DYMsg(r259, @selector(setTextColor:), r16);
    r266 = DYMsg(r259, @selector(setTextAlignment:), 1);
    r267 = DYMsg(r246, @selector(addSubview:), r259);
    r268 = DYMsg(DYMsg(objc_getClass("UILabel"), @selector(alloc)), @selector(initWithFrame:), CGRectMake(4, 22, 16, 22));
    r269 = DYMsg(objc_getClass("UIFont"), @selector(monospacedDigitSystemFontOfSize:weight:), r259, @"已复制 secUID");
    r270 = DYMsg(r268, @selector(setFont:), r269);
    r271 = DYMsg(r268, @selector(setTextColor:), r15);
    r272 = DYMsg(r268, @selector(setTextAlignment:), 1);
    r273 = DYMsg(r268, @selector(setAdjustsFontSizeToFitWidth:), 1);
    r274 = DYMsg(r268, @selector(setMinimumScaleFactor:), 1);
    r275 = DYMsg(r246, @selector(addSubview:), r268);
    r276 = DYMsg(@[@{@"k": @"播放量", @"t": @"play"}, @{@"k": @"点赞量", @"t": @"digg"}, @{@"k": @"评论量", @"t": @"comm"}, @{@"k": @"收藏量", @"t": @"coll"}, @{@"k": @"分享量", @"t": @"share"}, @{@"k": @"下载量", @"t": @"down"}], @selector(objectAtIndexedSubscript:), 0);
    r277 = DYMsg(r276, @selector(objectForKeyedSubscript:), @"t");
    r278 = DYMsg(r277, @selector(isEqualToString:), @"play");
    if (!r278) goto label_0x3accd4;
    r279 = DYMsg(self, @selector(setPlayValLbl:), r268);
    r280 = DYMsg(DYMsg(objc_getClass("UILabel"), @selector(alloc)), @selector(initWithFrame:), CGRectMake(4, 22, 16, 12));
    r281 = DYMsg(self, @selector(setPlaySubLbl:), r280);
    r282 = DYMsg(objc_getClass("UIFont"), @selector(systemFontOfSize:weight:), r280, @"已复制 secUID");
    r283 = DYMsg(self, @selector(playSubLbl));
    r284 = DYMsg(r283, @selector(setFont:), r282);
    r285 = DYMsg(self, @selector(playSubLbl));
    r286 = DYMsg(r285, @selector(setTextColor:), r16);
    r287 = DYMsg(self, @selector(playSubLbl));
    r288 = DYMsg(r287, @selector(setTextAlignment:), 1);
    r289 = DYMsg(self, @selector(playSubLbl));
    r290 = DYMsg(r246, @selector(addSubview:), r289);
    goto label_0x3acd88;

label_0x3accd4: ;
    r291 = DYMsg(r277, @selector(isEqualToString:), @"digg");
    if (!r291) goto label_0x3accf4;
    r292 = DYMsg(self, @selector(setDiggValLbl:), r268);
    goto label_0x3acd70;

label_0x3accf4: ;
    r293 = DYMsg(r277, @selector(isEqualToString:), @"comm");
    if (!r293) goto label_0x3acd18;
    r294 = DYMsg(self, @selector(setCommValLbl:), r268);
    goto label_0x3acd70;

label_0x3acd18: ;
    r295 = DYMsg(r277, @selector(isEqualToString:), @"coll");
    if (!r295) goto label_0x3acd38;
    r296 = DYMsg(self, @selector(setCollValLbl:), r268);
    goto label_0x3acd70;

label_0x3acd38: ;
    r297 = DYMsg(r277, @selector(isEqualToString:), @"share");
    if (!r297) goto label_0x3acd54;
    r298 = DYMsg(self, @selector(setShareValLbl:), r268);
    goto label_0x3acd70;

label_0x3acd54: ;
    r299 = DYMsg(r277, @selector(isEqualToString:), @"down");
    if (!r299) goto label_0x3acd70;
    r300 = DYMsg(self, @selector(setDownValLbl:), r268);

label_0x3acd70: ;
    r301 = DYCallSDK(objc_setAssociatedObject, r246, "statTag", r277, 3);
    r302 = DYMsg(DYMsg(objc_getClass("UITapGestureRecognizer"), @selector(alloc)), @selector(initWithTarget:action:), self, @selector(handlePlayCellTap));
    r303 = DYMsg(r246, @selector(addGestureRecognizer:), r302);
    goto label_0x3aca00;

label_0x3acdc4: ;
    r304 = DYMsg(self, @selector(refreshStatGridValues));
    r305 = DYMsg(self, @selector(fetchTime));
    r306 = DYMsg(r305, @selector(length));
    if (!r306) goto label_0x3ace0c;
    r307 = DYMsg(self, @selector(fetchTime));
    goto label_0x3ace18;

label_0x3ace0c: ;

label_0x3ace18: ;
    r308 = DYMsg(self, @selector(awemeID));
    r309 = DYMsg(r308, @selector(length));
    if (!r309) goto label_0x3ace54;
    r310 = DYMsg(self, @selector(awemeID));
    goto label_0x3ace60;

label_0x3ace54: ;

label_0x3ace60: ;
    r311 = DYMsg(self, @selector(descText));
    r312 = DYMsg(r311, @selector(length));
    if (!r312) goto label_0x3ace94;
    r313 = DYMsg(self, @selector(descText));
    goto label_0x3ace9c;

label_0x3ace94: ;

label_0x3ace9c: ;
    r314 = DYMsg(self, @selector(ipLocation));
    r315 = DYMsg(r314, @selector(length));
    if (!r315) goto label_0x3aced0;
    r316 = DYMsg(self, @selector(ipLocation));
    goto label_0x3aced8;

label_0x3aced0: ;

label_0x3aced8: ;
    r317 = DYMsg(self, @selector(publishTime));
    r318 = DYMsg(r317, @selector(length));
    if (!r318) goto label_0x3acf0c;
    r319 = DYMsg(self, @selector(publishTime));
    goto label_0x3acf14;

label_0x3acf0c: ;

label_0x3acf14: ;
    r320 = DYMsg(objc_getClass("NSString"), @selector(stringWithFormat:), @"获取时间: %@\n作品ID: %@\n作品文案: %@\n发布属地: %@\n发布时间: %@");
    if (!r318) goto label_0x3acf48;
    if (!r315) goto label_0x3acf54;
    if (!r312) goto label_0x3acf60;
    if (!r309) goto label_0x3acf70;
    if (!r306) goto label_0x3acf88;
    r321 = DYMsg(objc_getClass("NSMutableParagraphStyle"), @selector(new));
    r322 = DYMsg(r321, @selector(setLineSpacing:), @"获取时间: %@\n作品ID: %@\n作品文案: %@\n发布属地: %@\n发布时间: %@");
    r323 = DYMsg(objc_getClass("UIFont"), @selector(systemFontOfSize:weight:), @"获取时间: %@\n作品ID: %@\n作品文案: %@\n发布属地: %@\n发布时间: %@", v3);
    r324 = DYMsg(r15, @selector(colorWithAlphaComponent:), @"获取时间: %@\n作品ID: %@\n作品文案: %@\n发布属地: %@\n发布时间: %@");
    r325 = DYMsg(objc_getClass("NSDictionary"), @selector(dictionaryWithObjects:forKeys:count:), &local_0x210, &local_0x1f8, 3);
    r326 = DYMsg(DYMsg(objc_getClass("NSAttributedString"), @selector(alloc)), @selector(initWithString:attributes:), r320, r325);
    r327 = DYMsg(r326, @selector(boundingRectWithSize:options:context:), 3, 0, 3);
    r328 = (DYVal(&local_0x168[0x10]))(&local_0x168, 3, 0);
    r329 = DYMsg(DYMsg(objc_getClass("UILabel"), @selector(alloc)), @selector(initWithFrame:), CGRectMake(12, 11, d2, d3));
    r330 = DYMsg(r329, @selector(setAttributedText:), r326);
    r331 = DYMsg(r329, @selector(setNumberOfLines:), 0);
    r332 = DYMsg(r328, @selector(addSubview:), r329);
    r333 = DYMsg(DYMsg(objc_getClass("UITapGestureRecognizer"), @selector(alloc)), @selector(initWithTarget:action:), self, @selector(handleCopyAllInfo));
    r334 = DYMsg(r328, @selector(addGestureRecognizer:), r333);
    r335 = (DYVal(&local_0x168[0x10]))(&local_0x168, r333, @selector(handleCopyAllInfo));
    r336 = DYMsg(DYMsg(objc_getClass("UILabel"), @selector(alloc)), @selector(initWithFrame:), CGRectMake(12, 9, d2, 16));
    r337 = DYMsg(r336, @selector(setText:), @"作品链接（点按复制）：");
    r338 = DYMsg(objc_getClass("UIFont"), @selector(systemFontOfSize:weight:), @"作品链接（点按复制）：", @selector(handleCopyAllInfo));
    r339 = DYMsg(r336, @selector(setFont:), r338);
    r340 = DYMsg(r336, @selector(setTextColor:), r16);
    r341 = DYMsg(r335, @selector(addSubview:), r336);
    r342 = DYMsg(DYMsg(objc_getClass("UILabel"), @selector(alloc)), @selector(initWithFrame:), CGRectMake(12, 28, d2, 22));
    r343 = DYMsg(self, @selector(workLink));
    r344 = DYMsg(r343, @selector(length));
    if (!r344) goto label_0x3ad1bc;
    r345 = DYMsg(self, @selector(workLink));
    goto label_0x3ad1c4;

label_0x3ad1bc: ;

label_0x3ad1c4: ;
    r346 = DYMsg(r342, @selector(setText:), @"");
    if (!r344) goto label_0x3ad1d8;
    r347 = DYMsg(objc_getClass("UIFont"), @selector(monospacedDigitSystemFontOfSize:weight:), @"", v3);
    r348 = DYMsg(r342, @selector(setFont:), r347);
    r349 = DYMsg(r342, @selector(setTextColor:), r15);
    r350 = DYMsg(r342, @selector(setLineBreakMode:), 5);
    r351 = DYMsg(r335, @selector(addSubview:), r342);
    r352 = DYMsg(DYMsg(objc_getClass("UITapGestureRecognizer"), @selector(alloc)), @selector(initWithTarget:action:), self, @selector(handleCopyWorkLink));
    r353 = DYMsg(r335, @selector(addGestureRecognizer:), r352);
    r354 = DYMsg(self, @selector(scrollContent));
    r355 = DYMsg(r354, @selector(setFrame:), CGRectMake(0.0, 0.0, d2, d3));
    r356 = DYMsg(self, @selector(scrollView));
    r357 = DYMsg(r356, @selector(setContentSize:), r352);
    r358 = DYMsg(objc_getClass("UIButton"), @selector(buttonWithType:), 1);
    r359 = DYMsg(self, @selector(setBottomConfigBtn:), r358);
    r360 = DYMsg(self, @selector(bottomConfigBtn));
    r361 = DYMsg(r360, @selector(layer));
    r362 = DYMsg(r361, @selector(setCornerRadius:), 14);
    r363 = DYMsg(self, @selector(bottomConfigBtn));
    r364 = DYMsg(r363, @selector(layer));
    r365 = DYMsg(r364, @selector(setCornerCurve:), DYVal(kCACornerCurveContinuous));
    r366 = DYMsg(self, @selector(bottomConfigBtn));
    r367 = DYMsg(r366, @selector(layer));
    r368 = DYMsg(r367, @selector(setBorderWidth:), 14);
    r369 = DYMsg(r18, @selector(CGColor));
    r370 = DYMsg(self, @selector(bottomConfigBtn));
    r371 = DYMsg(r370, @selector(layer));
    r372 = DYMsg(r371, @selector(setBorderColor:), r369);
    r373 = DYMsg(self, @selector(bottomConfigBtn));
    r374 = DYMsg(r373, @selector(setBackgroundColor:), r17);
    r375 = DYMsg(self, @selector(bottomConfigBtn));
    r376 = DYMsg(r375, @selector(setTintColor:), r15);
    r377 = DYMsg(self, @selector(bottomConfigBtn));
    r378 = DYMsg(r377, @selector(setTitleColor:forState:), r15, 0);
    r379 = DYMsg(objc_getClass("UIFont"), @selector(systemFontOfSize:weight:), r15, 0);
    r380 = DYMsg(self, @selector(bottomConfigBtn));
    r381 = DYMsg(r380, @selector(titleLabel));
    r382 = DYMsg(r381, @selector(setFont:), r379);
    r383 = DYMsg(self, @selector(bottomConfigBtn));
    r384 = DYMsg(r383, @selector(titleLabel));
    r385 = DYMsg(r384, @selector(setAdjustsFontSizeToFitWidth:), 1);
    r386 = DYMsg(self, @selector(bottomConfigBtn));
    r387 = DYMsg(r386, @selector(titleLabel));
    r388 = DYMsg(r387, @selector(setMinimumScaleFactor:), 1);
    r389 = DYMsg(self, @selector(bottomConfigBtn));
    r390 = DYMsg(objc_getClass("UIImageSymbolConfiguration"), @selector(configurationWithPointSize:weight:), 6, 0);
    r391 = DYMsg(objc_getClass("UIImage"), @selector(systemImageNamed:withConfiguration:), @"key.fill", r390);
    r392 = DYMsg(r389, @selector(setImage:forState:), r391, 0);
    r393 = DYMsg(self, @selector(bottomConfigBtn));
    r394 = DYMsg(r393, @selector(addTarget:action:forControlEvents:), self, @selector(handleOpenAPIConfig), 64);
    r395 = DYMsg(self, @selector(cardGlass));
    r396 = DYMsg(r395, @selector(contentView));
    r397 = DYMsg(self, @selector(bottomConfigBtn));
    r398 = DYMsg(r396, @selector(addSubview:), r397);
    r399 = DYMsg(self, @selector(refreshBottomConfigButtonTitle));
    r400 = DYMsg(self, @selector(cardGlass));
    r401 = DYMsg(r400, @selector(setFrame:), CGRectMake(((d3 - (d8 + 70)) * 0.5), 0.5, 360, d3));
    if ((r9 - 1) < 3) goto label_0x3ad5c0;
    r402 = hook_or_fn_0x02b0e4(r400, r397, @selector(handleOpenAPIConfig));
    if ((r402 & 1)) goto label_0x3ad5c0;
    r403 = DYMsg(self, @selector(cardGlass));
    r404 = hook_or_fn_0x45f670(r403, r397, @selector(handleOpenAPIConfig));

label_0x3ad5c0: ;
    r405 = DYMsg(self, @selector(scrollView));
    r406 = DYMsg(r405, @selector(setFrame:), CGRectMake(0.0, 54, d2, d3));
    r407 = DYMsg(self, @selector(bottomConfigBtn));
    r408 = DYMsg(r407, @selector(setFrame:), CGRectMake(16, 8, d2, 40));
    if (stack_chk_guard != 0x4044000000000000) goto label_0x3ad69c;
    return;

label_0x3ad69c: ;

label_0x3ab76c: ;
label_0x3ac3a0: ;
label_0x3ac62c: ;
label_0x3ac638: ;
label_0x3ac76c: ;
label_0x3ac8fc: ;
label_0x3aca00: ;
label_0x3acd88: ;
label_0x3acf48: ;
label_0x3acf54: ;
label_0x3acf60: ;
label_0x3acf70: ;
label_0x3acf88: ;
label_0x3ad1d8: ;
    return;
}

// [0x3ad6a0..0x3ad6f0]
- (void)refreshBottomConfigButtonTitle {
    DYVal r1, r3, r4, tmp2;
    r1 = hook_or_fn_0x3afcd4(self);
    tmp2 = ((r1 != 0) ? DYVal(@" 作品数据接口已配置（点此修改 / 清空 / 刷新）" ) : DYVal(@" 填 1 个 TikHub Key 查精确播放量（点此配置 / 获取 Key）"));
    r3 = DYMsg(self, @selector(bottomConfigBtn));
    r4 = DYMsg(r3, @selector(setTitle:forState:), tmp2, 0);
    return;
}

// [0x3ad6f0..0x3ad978]
- (void)refreshStatGridValues {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12, r13, r14, r15, r16;
    DYVal r17, r18, r19, r20, r21, r22, r23, r24, r25, r26, r27, r28, r29, r30, r31, r32;
    DYVal r33, r34, r35, r36, r37, r38, r39;
    DYVal v30;
    r1 = DYMsg(self, @selector(playCount));
    if (r1 < 1) goto label_0x3ad778;
    r2 = DYMsg(self, @selector(playCount));
    r3 = DYMsg(objc_getClass("NSString"), @selector(stringWithFormat:), @"%lld");
    r4 = DYMsg(self, @selector(playValLbl));
    r5 = DYMsg(r4, @selector(setText:), r3);
    r6 = DYMsg(self, @selector(playCount));
    if (r6 < 0x2710) goto label_0x3ad798;
    r7 = DYMsg(self, @selector(playCount));
    r8 = hook_or_fn_0x3afc58(r7, v30, r3);
    goto label_0x3ad7a0;

label_0x3ad778: ;
    r9 = DYMsg(self, @selector(queryingRemote));
    if (!(r9 & 1)) goto label_0x3ad7c8;
    goto label_0x3ad808;

label_0x3ad798: ;

label_0x3ad7a0: ;
    r10 = DYMsg(self, @selector(playSubLbl));
    r11 = DYMsg(r10, @selector(setText:), @"精确播放");
    if (@"TikHub / API" > 0x270f) goto label_0x3ad834;
    goto label_0x3ad838;

label_0x3ad7c8: ;
    r12 = hook_or_fn_0x3afcd4();
    if (!r12) goto label_0x3ad7f8;
    r13 = DYMsg(self, @selector(remoteFailed));
    goto label_0x3ad808;

label_0x3ad7f8: ;

label_0x3ad808: ;
    r14 = DYMsg(self, @selector(playValLbl));
    r15 = DYMsg(r14, @selector(setText:), @"需配 Key");
    r16 = DYMsg(self, @selector(playSubLbl));
    r17 = DYMsg(r16, @selector(setText:), @"点此配置 Key");

label_0x3ad838: ;
    r18 = DYMsg(self, @selector(playSubLbl));
    r19 = DYMsg(r18, @selector(setHidden:), 0);
    r20 = DYMsg(self, @selector(diggCount));
    r21 = DYMsg(objc_getClass("NSString"), @selector(stringWithFormat:), @"%lld");
    r22 = DYMsg(self, @selector(diggValLbl));
    r23 = DYMsg(r22, @selector(setText:), r21);
    r24 = DYMsg(self, @selector(commentCount));
    r25 = DYMsg(objc_getClass("NSString"), @selector(stringWithFormat:), @"%lld");
    r26 = DYMsg(self, @selector(commValLbl));
    r27 = DYMsg(r26, @selector(setText:), r25);
    r28 = DYMsg(self, @selector(collectCount));
    r29 = DYMsg(objc_getClass("NSString"), @selector(stringWithFormat:), @"%lld");
    r30 = DYMsg(self, @selector(collValLbl));
    r31 = DYMsg(r30, @selector(setText:), r29);
    r32 = DYMsg(self, @selector(shareCount));
    r33 = DYMsg(objc_getClass("NSString"), @selector(stringWithFormat:), @"%lld");
    r34 = DYMsg(self, @selector(shareValLbl));
    r35 = DYMsg(r34, @selector(setText:), r33);
    r36 = DYMsg(self, @selector(downloadCount));
    r37 = DYMsg(objc_getClass("NSString"), @selector(stringWithFormat:), @"%lld");
    r38 = DYMsg(self, @selector(downValLbl));
    r39 = DYMsg(r38, @selector(setText:), r37);
    return;

label_0x3ad834: ;
    return;
}

// [0x3ad978..0x3adcb0] // Keys: DYInsWorkDataAPIKey, DYInsWorkDataAPIURL
- (void)queryRemotePlayCountIfConfiguredWithTopPrompt:(BOOL)topPrompt {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12, r13, r14, r15, r16;
    DYVal r17, r18, r19, r20, r21, r22, r23, r24, r25, r26, r27, r28, r29, r30, r31, r32;
    DYVal r33, r34;
    DYVal local_0x70, local_0x78, local_0xb0;
    DYVal v0, v29;
    r1 = DYMsg(objc_getClass("NSUserDefaults"), @selector(standardUserDefaults));
    r2 = DYMsg(r1, @selector(stringForKey:), @"DYInsWorkDataAPIURL");
    r3 = DYMsg(objc_getClass("NSCharacterSet"), @selector(whitespaceAndNewlineCharacterSet));
    r4 = DYMsg(r2, @selector(stringByTrimmingCharactersInSet:), r3);
    r5 = DYMsg(r1, @selector(stringForKey:), @"DYInsWorkDataAPIKey");
    r6 = DYMsg(objc_getClass("NSCharacterSet"), @selector(whitespaceAndNewlineCharacterSet));
    r7 = DYMsg(r5, @selector(stringByTrimmingCharactersInSet:), r6);
    r8 = DYMsg(((r4 == 0) ? DYVal(@"" ) : DYVal(r4)), @selector(length));
    if (r8) goto label_0x3ada64;
    r9 = DYMsg(((r7 == 0) ? DYVal(@"" ) : DYVal(r7)), @selector(length));
    if (!r9) goto label_0x3adc6c;

label_0x3ada64: ;
    r10 = DYMsg(self, @selector(awemeID));
    r11 = hook_or_fn_0x3af1bc(r10, ((r4 == 0) ? DYVal(@"" ) : DYVal(r4)), ((r7 == 0) ? DYVal(@"" ) : DYVal(r7)), (v29 - 0x59));
    r12 = DYMsg(r11, @selector(count));
    if (!r12) goto label_0x3adc54;
    r13 = DYMsg(self, @selector(setQueryingRemote:), 1);
    r14 = DYMsg(self, @selector(setRemoteFailed:), 0);
    r15 = DYMsg(self, @selector(refreshStatGridValues));
    r16 = DYMsg(self, @selector(refreshBottomConfigButtonTitle));
    r17 = DYMsg(self, @selector(targetScene));
    if (!topPrompt) goto label_0x3adbb4;
    r18 = DYMsg(objc_getClass("DKPromptContent"), @selector(new));
    r19 = DYMsg(r18, @selector(setTitle:), @"正在解析");
    r20 = DYMsg(r18, @selector(setTone:), 0);
    r21 = DYMsg(r18, @selector(setProgressMode:), 2);
    r22 = DYMsg(r18, @selector(setProgressText:), @"请求中");
    r23 = DYMsg(r18, @selector(setCardAction:), &local_0x78);
    r24 = hook_or_fn_0x02dd28(r18, r17, @"di_work_data_load", (v29 - 0x59));
    *(&local_0xb0 + 0x28) = r24;

label_0x3adbb4: ;
    *&local_0x70 = /* weak */ self;
    r25 = hook_or_fn_0x3af4c8(r11, 0, ((r7 == 0) ? DYVal(@"" ) : DYVal(r7)), self);
    r26 = __Block_object_dispose(&local_0xb0, 8, ((r7 == 0) ? DYVal(@"" ) : DYVal(r7)), self);
    r27 = __Block_object_dispose((v29 - 0x80), 8, ((r7 == 0) ? DYVal(@"" ) : DYVal(r7)), self);
    return;
    r28 = DYMsg(self, @selector(setQueryingRemote:), 0);
    r29 = DYMsg(self, @selector(setRemoteFailed:), 0);
    r30 = DYMsg(self, @selector(refreshStatGridValues));
    r31 = DYMsg(self, @selector(refreshBottomConfigButtonTitle));
    goto label_0x3adc58;
    goto label_0x3adca4;
    goto label_0x3adca0;

label_0x3adca0: ;
    r32 = __Block_object_dispose(&local_0xb0, 8);
    r33 = __Block_object_dispose((v29 - 0x80), 8);
    r34 = __Unwind_Resume(v0, 8);

label_0x3adc54: ;
label_0x3adc58: ;
label_0x3adc6c: ;
label_0x3adca4: ;
    return;
}

// [0x3adcb0..0x3add28]
- (void)handleOpenAPIConfig {
    DYVal r1, r2, r3, r4, r5;
    DYVal local_0x0;
    DYVal v29;
    r1 = DYMsg(DYMsg(objc_getClass("UIImpactFeedbackGenerator"), @selector(alloc)), @selector(initWithStyle:), 0);
    r2 = DYMsg(r1, @selector(impactOccurred));
    *(v29 - 0x18) = /* weak */ self;
    r3 = DYMsg(self, @selector(targetScene));
    r4 = hook_or_fn_0x3aee18(r3, &local_0x0, 0);
    return;
    r5 = __Unwind_Resume((v29 - 0x18), &local_0x0, 0);
    return;
}

// [0x3add28..0x3addac]
- (void)handlePlayCellTap {
    DYVal r1, r2, r3, r4, r5;
    r1 = DYMsg(self, @selector(playCount));
    if (r1 < 1) goto label_0x3add98;
    r2 = DYMsg(self, @selector(playCount));
    r3 = DYMsg(objc_getClass("NSString"), @selector(stringWithFormat:), @"%lld");
    r4 = DYMsg(self, @selector(targetScene));
    r5 = hook_or_fn_0x3aed6c(r3, @"已复制播放量", r4);
    return;

label_0x3add98: ;
    DYMsg(r4, @selector(handleOpenAPIConfig));
    return;
}

// [0x3addac..0x3adf78]
- (void)handleStatCellTap:(id)handleStatCellTap {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12, r13, r14, r15, r16;
    DYVal r17, r18, r19, r20, r21, r22, r23;
    r1 = DYMsg(handleStatCellTap, @selector(view));
    r2 = DYCallSDK(objc_getAssociatedObject, r1, "statTag", handleStatCellTap);
    r3 = DYMsg(r2, @selector(isEqualToString:), @"digg");
    if (!r3) goto label_0x3ade34;
    r4 = DYMsg(self, @selector(diggCount));
    r5 = DYMsg(objc_getClass("NSString"), @selector(stringWithFormat:), @"%lld");
    r6 = DYMsg(self, @selector(targetScene));
    goto label_0x3adf5c;

label_0x3ade34: ;
    r7 = DYMsg(r2, @selector(isEqualToString:), @"comm");
    if (!r7) goto label_0x3ade80;
    r8 = DYMsg(r6, @selector(commentCount));
    r9 = DYMsg(objc_getClass("NSString"), @selector(stringWithFormat:), @"%lld");
    r10 = DYMsg(r6, @selector(targetScene));
    goto label_0x3adf5c;

label_0x3ade80: ;
    r11 = DYMsg(r2, @selector(isEqualToString:), @"coll");
    if (!r11) goto label_0x3adecc;
    r12 = DYMsg(r10, @selector(collectCount));
    r13 = DYMsg(objc_getClass("NSString"), @selector(stringWithFormat:), @"%lld");
    r14 = DYMsg(r10, @selector(targetScene));
    goto label_0x3adf5c;
    r15 = DYMsg(r2, @selector(isEqualToString:), @"share");
    if (!r15) goto label_0x3adf14;
    r16 = DYMsg(r14, @selector(shareCount));
    r17 = DYMsg(objc_getClass("NSString"), @selector(stringWithFormat:), @"%lld");
    r18 = DYMsg(r14, @selector(targetScene));
    goto label_0x3adf5c;

label_0x3adf14: ;
    r19 = DYMsg(r2, @selector(isEqualToString:), @"down");
    if (!r19) goto label_0x3adf6c;
    r20 = DYMsg(r18, @selector(downloadCount));
    r21 = DYMsg(objc_getClass("NSString"), @selector(stringWithFormat:), @"%lld");
    r22 = DYMsg(r18, @selector(targetScene));
    r23 = hook_or_fn_0x3aed6c(r21, @"已复制下载量", r22);

label_0x3adf6c: ;
    return;

label_0x3adecc: ;
label_0x3adf5c: ;
    return;
}

// [0x3adf78..0x3ae000]
- (void)handleCopyTaggedBtn:(id)handleCopyTaggedBtn {
    DYVal r1, r2, r3, r4, r5;
    r1 = DYCallSDK(objc_getAssociatedObject, handleCopyTaggedBtn, "copyVal", handleCopyTaggedBtn);
    r2 = DYCallSDK(objc_getAssociatedObject, handleCopyTaggedBtn, "copyToast", handleCopyTaggedBtn);
    r3 = DYMsg(r1, @selector(length));
    if (!r3) goto label_0x3adff0;
    r4 = DYMsg(self, @selector(targetScene));
    r5 = hook_or_fn_0x3aed6c(r1, r2, r4);
    return;

label_0x3adff0: ;
    return;
}

// [0x3ae000..0x3ae050]
- (void)handleCopyWorkLink {
    DYVal r1, r2, r3;
    r1 = DYMsg(self, @selector(workLink));
    r2 = DYMsg(self, @selector(targetScene));
    r3 = hook_or_fn_0x3aed6c(r1, @"已复制作品链接", r2);
    return;
}

// [0x3ae050..0x3ae2d4]
- (void)handleCopyAllInfo {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12, r13, r14, r15, r16;
    DYVal r17, r18, r19, r20, r21, r22;
    r1 = DYMsg(self, @selector(playCount));
    if (r1 < 1) goto label_0x3ae098;
    r2 = DYMsg(self, @selector(playCount));
    r3 = DYMsg(objc_getClass("NSString"), @selector(stringWithFormat:), @"%lld");
    goto label_0x3ae0a4;

label_0x3ae098: ;

label_0x3ae0a4: ;
    r4 = DYMsg(self, @selector(nickname));
    r5 = DYMsg(self, @selector(workTypeTag));
    r6 = DYMsg(self, @selector(douyinID));
    r7 = DYMsg(self, @selector(uid));
    r8 = DYMsg(self, @selector(secUID));
    r9 = DYMsg(self, @selector(diggCount));
    r10 = DYMsg(self, @selector(commentCount));
    r11 = DYMsg(self, @selector(collectCount));
    r12 = DYMsg(self, @selector(shareCount));
    r13 = DYMsg(self, @selector(downloadCount));
    r14 = DYMsg(self, @selector(fetchTime));
    r15 = DYMsg(self, @selector(awemeID));
    r16 = DYMsg(self, @selector(descText));
    r17 = DYMsg(self, @selector(ipLocation));
    r18 = DYMsg(self, @selector(publishTime));
    r19 = DYMsg(self, @selector(workLink));
    r20 = DYMsg(r19, @selector(stringWithFormat:), @"作者: %@ [%@]\n抖音号: %@\nUID: %@\nsecUID: %@\n播放量: %@ | 点赞: %lld | 评论: %lld | 收藏: %lld | 分享: %lld | 下载: %lld\n获取时间: %@\n作品ID: %@\n作品文案: %@\n发布属地: %@\n发布时间: %@\n作品链接: %@");
    r21 = DYMsg(self, @selector(targetScene));
    r22 = hook_or_fn_0x3aed6c(r20, @"已复制完整作品信息", r21);
    return;
}

// [0x3ae2d4..0x3ae430]
- (void)handleSaveAvatar {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12;
    DYVal local_0x0, local_0x10, local_0x8;
    DYVal stack_chk_guard;
    r1 = DYMsg(self, @selector(avatarURL));
    r2 = DYMsg(r1, @selector(length));
    if (!r2) goto label_0x3ae3f8;
    r3 = DYMsg(self, @selector(avatarURL));
    r4 = DYMsg(objc_getClass("NSArray"), @selector(arrayWithObjects:count:), &local_0x10, 1);
    r5 = DYMsg(objc_getClass("DKMediaCandidate"), @selector(candidateWithURLs:tag:), r4, @"author_avatar");
    r6 = DYMsg(objc_getClass("NSArray"), @selector(arrayWithObjects:count:), &local_0x8, 1);
    r7 = DYMsg(objc_getClass("DKMediaSaveItem"), @selector(itemWithKind:primary:), 1, r6);
    r8 = DYMsg(objc_getClass("NSArray"), @selector(arrayWithObjects:count:), &local_0x0, 1);
    r9 = DYMsg(self, @selector(targetScene));
    r10 = hook_or_fn_0x4e972c(r8, @"作品数据·保存头像", r9, 1);
    if (stack_chk_guard != stack_chk_guard) goto label_0x3ae42c;
    return;

label_0x3ae3f8: ;
    r11 = DYMsg(r9, @selector(targetScene));
    r12 = hook_or_fn_0x3aaaf4(@"未获取到作者头像地址", 3, r11);
    if (stack_chk_guard != stack_chk_guard) goto label_0x3ae42c;
    return;

label_0x3ae42c: ;
    return;
}

// [0x3ae430..0x3ae57c]
- (void)handleDownloadOriginal {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12, r13;
    DYVal local_0x0;
    DYVal stack_chk_guard;
    r1 = DYMsg(self, @selector(aweme));
    if (!r1) goto label_0x3ae4a4;
    r2 = DYMsg(self, @selector(aweme));
    r3 = hook_or_fn_0x4e303c(r2);
    r4 = hook_or_fn_0x4ea7a8(r3);
    if (!(r4 & 1)) goto label_0x3ae4d8;
    r5 = hook_or_fn_0x4ea998(r3, 1);
    goto label_0x3ae518;

label_0x3ae4a4: ;
    r6 = DYMsg(self, @selector(targetScene));
    r7 = hook_or_fn_0x3aaaf4(@"未找到可保存的媒体", 3, r6);
    if (stack_chk_guard != stack_chk_guard) goto label_0x3ae578;
    return;

label_0x3ae4d8: ;
    r8 = hook_or_fn_0x4eab40(r6);
    if (!r8) goto label_0x3ae510;
    r9 = DYMsg(objc_getClass("NSArray"), @selector(arrayWithObjects:count:), &local_0x0, 1);
    goto label_0x3ae514;
    r10 = NSArray0__struct.count;
    r11 = DYMsg(self, @selector(targetScene));
    if (!r10) goto label_0x3ae548;
    r12 = hook_or_fn_0x4e972c(NSArray0__struct, @"作品数据·下载原画", r11, 1);
    goto label_0x3ae55c;

label_0x3ae548: ;
    r13 = hook_or_fn_0x3aaaf4(@"未找到可保存的媒体", 4, r11);
    if (stack_chk_guard != stack_chk_guard) goto label_0x3ae578;
    return;

label_0x3ae578: ;

label_0x3ae510: ;
label_0x3ae514: ;
label_0x3ae518: ;
label_0x3ae55c: ;
    return;
}

// [0x3ae57c..0x3ae5cc]
- (void)handleDismiss {
    DYVal r1;
    DYVal local_0x8;
    DYVal v4;
    r1 = DYMsg(objc_getClass("UIView"), @selector(animateWithDuration:animations:completion:), &local_0x8, __global_block_0x3aed30, v4);
    return;
}

// [0x3ae5cc..0x3ae5e8]
- (id)targetScene {
    return self->_targetScene;
}

// [0x3ae5e8..0x3ae5f8]
- (void)setTargetScene:(id)targetScene {
    self->_targetScene = targetScene;
    return;
}

// [0x3ae5f8..0x3ae604]
- (id)aweme {
    return self->_aweme;
}

// [0x3ae604..0x3ae630]
- (void)setAweme:(id)aweme {
    self->_aweme = aweme;
    return;
}

// [0x3ae630..0x3ae63c]
- (id)awemeID {
    return self->_awemeID;
}

// [0x3ae63c..0x3ae648]
- (void)setAwemeID:(id)awemeID {
    self->_awemeID = awemeID;
    return;
}

// [0x3ae648..0x3ae654]
- (id)workTypeTag {
    return self->_workTypeTag;
}

// [0x3ae654..0x3ae660]
- (void)setWorkTypeTag:(id)workTypeTag {
    self->_workTypeTag = workTypeTag;
    return;
}

// [0x3ae660..0x3ae66c]
- (id)nickname {
    return self->_nickname;
}

// [0x3ae66c..0x3ae678]
- (void)setNickname:(id)nickname {
    self->_nickname = nickname;
    return;
}

// [0x3ae678..0x3ae684]
- (id)douyinID {
    return self->_douyinID;
}

// [0x3ae684..0x3ae690]
- (void)setDouyinID:(id)douyinID {
    self->_douyinID = douyinID;
    return;
}

// [0x3ae690..0x3ae69c]
- (id)uid {
    return self->_uid;
}

// [0x3ae69c..0x3ae6a8]
- (void)setUid:(id)uid {
    self->_uid = uid;
    return;
}

// [0x3ae6a8..0x3ae6b4]
- (id)secUID {
    return self->_secUID;
}

// [0x3ae6b4..0x3ae6c0]
- (void)setSecUID:(id)secUID {
    self->_secUID = secUID;
    return;
}

// [0x3ae6c0..0x3ae6cc]
- (id)avatarURL {
    return self->_avatarURL;
}

// [0x3ae6cc..0x3ae6d8]
- (void)setAvatarURL:(id)avatarURL {
    self->_avatarURL = avatarURL;
    return;
}

// [0x3ae6d8..0x3ae6e4]
- (id)loadedAvatarImage {
    return self->_loadedAvatarImage;
}

// [0x3ae6e4..0x3ae710]
- (void)setLoadedAvatarImage:(id)loadedAvatarImage {
    self->_loadedAvatarImage = loadedAvatarImage;
    return;
}

// [0x3ae710..0x3ae71c]
- (id)fetchTime {
    return self->_fetchTime;
}

// [0x3ae71c..0x3ae728]
- (void)setFetchTime:(id)fetchTime {
    self->_fetchTime = fetchTime;
    return;
}

// [0x3ae728..0x3ae734]
- (id)descText {
    return self->_descText;
}

// [0x3ae734..0x3ae740]
- (void)setDescText:(id)descText {
    self->_descText = descText;
    return;
}

// [0x3ae740..0x3ae74c]
- (id)ipLocation {
    return self->_ipLocation;
}

// [0x3ae74c..0x3ae758]
- (void)setIpLocation:(id)ipLocation {
    self->_ipLocation = ipLocation;
    return;
}

// [0x3ae758..0x3ae764]
- (id)publishTime {
    return self->_publishTime;
}

// [0x3ae764..0x3ae770]
- (void)setPublishTime:(id)publishTime {
    self->_publishTime = publishTime;
    return;
}

// [0x3ae770..0x3ae77c]
- (id)workLink {
    return self->_workLink;
}

// [0x3ae77c..0x3ae788]
- (void)setWorkLink:(id)workLink {
    self->_workLink = workLink;
    return;
}

// [0x3ae788..0x3ae794]
- (NSInteger)playCount {
    return self->_playCount;
}

// [0x3ae794..0x3ae7a0]
- (void)setPlayCount:(NSInteger)playCount {
    self->_playCount = playCount;
    return;
}

// [0x3ae7a0..0x3ae7ac]
- (NSInteger)diggCount {
    return self->_diggCount;
}

// [0x3ae7ac..0x3ae7b8]
- (void)setDiggCount:(NSInteger)diggCount {
    self->_diggCount = diggCount;
    return;
}

// [0x3ae7b8..0x3ae7c4]
- (NSInteger)commentCount {
    return self->_commentCount;
}

// [0x3ae7c4..0x3ae7d0]
- (void)setCommentCount:(NSInteger)commentCount {
    self->_commentCount = commentCount;
    return;
}

// [0x3ae7d0..0x3ae7dc]
- (NSInteger)collectCount {
    return self->_collectCount;
}

// [0x3ae7dc..0x3ae7e8]
- (void)setCollectCount:(NSInteger)collectCount {
    self->_collectCount = collectCount;
    return;
}

// [0x3ae7e8..0x3ae7f4]
- (NSInteger)shareCount {
    return self->_shareCount;
}

// [0x3ae7f4..0x3ae800]
- (void)setShareCount:(NSInteger)shareCount {
    self->_shareCount = shareCount;
    return;
}

// [0x3ae800..0x3ae80c]
- (NSInteger)downloadCount {
    return self->_downloadCount;
}

// [0x3ae80c..0x3ae818]
- (void)setDownloadCount:(NSInteger)downloadCount {
    self->_downloadCount = downloadCount;
    return;
}

// [0x3ae818..0x3ae824]
- (BOOL)queryingRemote {
    return self->_queryingRemote;
}

// [0x3ae824..0x3ae830]
- (void)setQueryingRemote:(BOOL)queryingRemote {
    self->_queryingRemote = queryingRemote;
    return;
}

// [0x3ae830..0x3ae83c]
- (BOOL)remoteFailed {
    return self->_remoteFailed;
}

// [0x3ae83c..0x3ae848]
- (void)setRemoteFailed:(BOOL)remoteFailed {
    self->_remoteFailed = remoteFailed;
    return;
}

// [0x3ae848..0x3ae854]
- (BOOL)skipInitialRemoteQuery {
    return self->_skipInitialRemoteQuery;
}

// [0x3ae854..0x3ae860]
- (void)setSkipInitialRemoteQuery:(BOOL)skipInitialRemoteQuery {
    self->_skipInitialRemoteQuery = skipInitialRemoteQuery;
    return;
}

// [0x3ae860..0x3ae86c]
- (id)dimView {
    return self->_dimView;
}

// [0x3ae86c..0x3ae898]
- (void)setDimView:(id)dimView {
    self->_dimView = dimView;
    return;
}

// [0x3ae898..0x3ae8a4]
- (id)cardGlass {
    return self->_cardGlass;
}

// [0x3ae8a4..0x3ae8d0]
- (void)setCardGlass:(id)cardGlass {
    self->_cardGlass = cardGlass;
    return;
}

// [0x3ae8d0..0x3ae8dc]
- (id)topBar {
    return self->_topBar;
}

// [0x3ae8dc..0x3ae908]
- (void)setTopBar:(id)topBar {
    self->_topBar = topBar;
    return;
}

// [0x3ae908..0x3ae914]
- (id)closeBtn {
    return self->_closeBtn;
}

// [0x3ae914..0x3ae940]
- (void)setCloseBtn:(id)closeBtn {
    self->_closeBtn = closeBtn;
    return;
}

// [0x3ae940..0x3ae94c]
- (id)downloadBtn {
    return self->_downloadBtn;
}

// [0x3ae94c..0x3ae978]
- (void)setDownloadBtn:(id)downloadBtn {
    self->_downloadBtn = downloadBtn;
    return;
}

// [0x3ae978..0x3ae984]
- (id)infoCopyBtn {
    return self->_infoCopyBtn;
}

// [0x3ae984..0x3ae9b0]
- (void)setInfoCopyBtn:(id)infoCopyBtn {
    self->_infoCopyBtn = infoCopyBtn;
    return;
}

// [0x3ae9b0..0x3ae9bc]
- (id)scrollView {
    return self->_scrollView;
}

// [0x3ae9bc..0x3ae9e8]
- (void)setScrollView:(id)scrollView {
    self->_scrollView = scrollView;
    return;
}

// [0x3ae9e8..0x3ae9f4]
- (id)scrollContent {
    return self->_scrollContent;
}

// [0x3ae9f4..0x3aea20]
- (void)setScrollContent:(id)scrollContent {
    self->_scrollContent = scrollContent;
    return;
}

// [0x3aea20..0x3aea2c]
- (id)avatarIV {
    return self->_avatarIV;
}

// [0x3aea2c..0x3aea58]
- (void)setAvatarIV:(id)avatarIV {
    self->_avatarIV = avatarIV;
    return;
}

// [0x3aea58..0x3aea64]
- (id)playValLbl {
    return self->_playValLbl;
}

// [0x3aea64..0x3aea90]
- (void)setPlayValLbl:(id)playValLbl {
    self->_playValLbl = playValLbl;
    return;
}

// [0x3aea90..0x3aea9c]
- (id)playSubLbl {
    return self->_playSubLbl;
}

// [0x3aea9c..0x3aeac8]
- (void)setPlaySubLbl:(id)playSubLbl {
    self->_playSubLbl = playSubLbl;
    return;
}

// [0x3aeac8..0x3aead4]
- (id)diggValLbl {
    return self->_diggValLbl;
}

// [0x3aead4..0x3aeb00]
- (void)setDiggValLbl:(id)diggValLbl {
    self->_diggValLbl = diggValLbl;
    return;
}

// [0x3aeb00..0x3aeb0c]
- (id)commValLbl {
    return self->_commValLbl;
}

// [0x3aeb0c..0x3aeb38]
- (void)setCommValLbl:(id)commValLbl {
    self->_commValLbl = commValLbl;
    return;
}

// [0x3aeb38..0x3aeb44]
- (id)collValLbl {
    return self->_collValLbl;
}

// [0x3aeb44..0x3aeb70]
- (void)setCollValLbl:(id)collValLbl {
    self->_collValLbl = collValLbl;
    return;
}

// [0x3aeb70..0x3aeb7c]
- (id)shareValLbl {
    return self->_shareValLbl;
}

// [0x3aeb7c..0x3aeba8]
- (void)setShareValLbl:(id)shareValLbl {
    self->_shareValLbl = shareValLbl;
    return;
}

// [0x3aeba8..0x3aebb4]
- (id)downValLbl {
    return self->_downValLbl;
}

// [0x3aebb4..0x3aebe0]
- (void)setDownValLbl:(id)downValLbl {
    self->_downValLbl = downValLbl;
    return;
}

// [0x3aebe0..0x3aebec]
- (id)bottomConfigBtn {
    return self->_bottomConfigBtn;
}

// [0x3aebec..0x3aec18]
- (void)setBottomConfigBtn:(id)bottomConfigBtn {
    self->_bottomConfigBtn = bottomConfigBtn;
    return;
}


@end
