// ============================================================================
//  DILiveMysteryRosterVC.mm
//  Subsystem : DI / Live
//  Hierarchy : DILiveMysteryRosterVC : DY778RadarTableController
//  Layout    : Binary Class @ 0x883a90 | Instance Size: 16 bytes
//  Members   : 1 ivars, 1 properties, 13 methods, 16 helper/hook funcs
//  Pref Keys : DYInsLiveMysteryDataChangedNotification
//  Class Refs: AWERouter, DAIInsDialogAction, DAITheme, DKPromptContent, NSArray, NSCharacterSet, NSDictionary, NSError (+8 more)
// ============================================================================

#import "DYinsHeaders.h"
#import "HostAppHeaders.h"

#pragma mark - Associated Static Helpers, Block Callbacks & Hook Replacements

// [0x1fe4d4..0x1febfc] // Refs: DAIInsDialogAction, DAITheme, NSMutableArray, NSString
DYVal hook_or_fn_0x1fe4d4(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12, r13, r14, r15, r16;
    DYVal r17, r18, r19, r20, r21, r22, r23, r24, r25, r26, r27, r28, r29, r30, r31, r32;
    DYVal r33, r34, r35, r36, r37, r38, r39, r40, r41, r42, r43, r44, r45, r46, r47, r48;
    DYVal r49, r50, r51, r52, r53, r54, r55, r56, r57, r58, r59, r60, r61, r62, r63, r64;
    DYVal r65, r66, r67, r68, r69, r70, r71, r72;
    DYVal local_0x18, local_0x40, local_0x68;
    DYVal v2, v29, v8, v9;
    if (!arg0) goto label_0x1fe504;
    if (arg1) goto label_0x1fe518;
    goto label_0x1febe8;

label_0x1fe504: ;
    r1 = hook_or_fn_0x19161c();
    if (!arg1) goto label_0x1febe8;

label_0x1fe518: ;
    if (!r1) goto label_0x1febe8;
    r2 = DYMsg(arg1, @selector(secUid));
    r3 = DYMsg(r2, @selector(length));
    if (!r3) goto label_0x1fe540;
    goto label_0x1fe560;

label_0x1fe540: ;
    r4 = DYMsg(arg1, @selector(uid));
    r5 = DYMsg(r4, @selector(length));
    r6 = DYMsg(arg1, @selector(realNickname));
    r7 = DYMsg(r6, @selector(length));
    r8 = DYMsg(objc_getClass("NSMutableArray"), @selector(array));
    r9 = DYMsg(arg1, @selector(displayAlias));
    r10 = DYMsg(r9, @selector(length));
    if (!r10) goto label_0x1fe5cc;
    r11 = DYMsg(arg1, @selector(displayAlias));
    goto label_0x1fe5d4;

label_0x1fe5cc: ;

label_0x1fe5d4: ;
    r12 = DYMsg(objc_getClass("NSString"), @selector(stringWithFormat:), @"马甲：%@");
    r13 = DYMsg(r8, @selector(addObject:), r12);
    if (!r10) goto label_0x1fe604;
    if (!r7) goto label_0x1fe648;
    r14 = DYMsg(arg1, @selector(realNickname));
    r15 = DYMsg(objc_getClass("NSString"), @selector(stringWithFormat:), @"真实昵称：%@");
    r16 = DYMsg(r8, @selector(addObject:), r15);
    goto label_0x1fe668;

label_0x1fe648: ;
    if (!((r5 != 0) & 1)) goto label_0x1fe65c;
    goto label_0x1fe664;

label_0x1fe65c: ;
    r17 = DYMsg(r8, @selector(addObject:), @"状态：服务端已完全脱敏，无可读真实标识");

label_0x1fe668: ;
    r18 = DYMsg(arg1, @selector(douyinId));
    r19 = DYMsg(r18, @selector(length));
    if (!r19) goto label_0x1fe6bc;
    r20 = DYMsg(arg1, @selector(douyinId));
    r21 = DYMsg(objc_getClass("NSString"), @selector(stringWithFormat:), @"抖音号：%@");
    r22 = DYMsg(r8, @selector(addObject:), r21);
    r23 = DYMsg(arg1, @selector(followerCount));
    if (r23 < 1) goto label_0x1fe780;
    r24 = DYMsg(arg1, @selector(followerCount));
    if (r24 < 1) goto label_0x1fe700;
    if (r24 < 0x5f5e100) goto label_0x1fe70c;
    goto label_0x1fe744;

label_0x1fe700: ;
    goto label_0x1fe758;

label_0x1fe70c: ;
    if (v9 < 0x271) goto label_0x1fe738;
    goto label_0x1fe744;

label_0x1fe738: ;

label_0x1fe744: ;
    r25 = DYMsg(v8, @selector(stringWithFormat:), v2);

label_0x1fe758: ;
    r26 = DYMsg(objc_getClass("NSString"), @selector(stringWithFormat:), @"粉丝数：%@");
    r27 = DYMsg(r8, @selector(addObject:), r26);

label_0x1fe780: ;
    r28 = DYMsg(arg1, @selector(ipLocation));
    r29 = DYMsg(r28, @selector(length));
    if (!r29) goto label_0x1fe7d4;
    r30 = DYMsg(arg1, @selector(ipLocation));
    r31 = DYMsg(objc_getClass("NSString"), @selector(stringWithFormat:), @"IP 属地：%@");
    r32 = DYMsg(r8, @selector(addObject:), r31);

label_0x1fe7d4: ;
    r33 = DYMsg(arg1, @selector(consumeLevel));
    if (r33 < 1) goto label_0x1fe810;
    r34 = DYMsg(arg1, @selector(consumeLevel));
    r35 = DYMsg(objc_getClass("NSString"), @selector(stringWithFormat:), @"财富等级：Lv.%ld");
    r36 = DYMsg(r8, @selector(addObject:), r35);

label_0x1fe810: ;
    r37 = DYMsg(arg1, @selector(aliasHistory));
    r38 = DYMsg(r37, @selector(count));
    if (r38 < 2) goto label_0x1fe89c;
    r39 = DYMsg(arg1, @selector(aliasHistory));
    r40 = DYMsg(r39, @selector(array));
    r41 = DYMsg(r40, @selector(componentsJoinedByString:), @" / ");
    r42 = DYMsg(objc_getClass("NSString"), @selector(stringWithFormat:), @"本场马甲历史：%@");
    r43 = DYMsg(r8, @selector(addObject:), r42);
    r44 = DYMsg(objc_getClass("NSMutableArray"), @selector(array));
    if (!(r5 != 0)) goto label_0x1fea04;
    r45 = DYMsg(arg1, @selector(uid));
    r46 = DYMsg(r45, @selector(copy));
    r47 = DYMsg(arg1, @selector(secUid));
    r48 = DYMsg(r47, @selector(copy));
    r49 = DYMsg(objc_getClass("DAIInsDialogAction"), @selector(actionWithTitle:style:handler:), @"打开真实主页", 0, (v29 - 0x98));
    r50 = DYMsg(r44, @selector(addObject:), r49);
    r51 = DYMsg(arg1, @selector(recordKey));
    r52 = DYMsg(r51, @selector(copy));
    r53 = DYMsg(objc_getClass("DAIInsDialogAction"), @selector(actionWithTitle:style:handler:), @"重新反查资料", 1, &local_0x68);
    r54 = DYMsg(r44, @selector(addObject:), r53);

label_0x1fea04: ;
    r55 = DYMsg(arg1, @selector(douyinId));
    r56 = DYMsg(r55, @selector(length));
    if (!r56) goto label_0x1fea94;
    r57 = DYMsg(arg1, @selector(douyinId));
    r58 = DYMsg(r57, @selector(copy));
    r59 = DYMsg(objc_getClass("DAIInsDialogAction"), @selector(actionWithTitle:style:handler:), @"复制抖音号", 1, &local_0x40);
    r60 = DYMsg(r44, @selector(addObject:), r59);

label_0x1fea94: ;
    r61 = DYMsg(arg1, @selector(secUid));
    r62 = DYMsg(r61, @selector(length));
    if (!r62) goto label_0x1feb1c;
    r63 = DYMsg(arg1, @selector(secUid));
    r64 = DYMsg(r63, @selector(copy));
    r65 = DYMsg(objc_getClass("DAIInsDialogAction"), @selector(actionWithTitle:style:handler:), @"复制 sec_uid", 1, &local_0x18);
    r66 = DYMsg(r44, @selector(addObject:), r65);

label_0x1feb1c: ;
    r67 = DYMsg(objc_getClass("DAIInsDialogAction"), @selector(actionWithTitle:style:handler:), @"关闭", 3, 0);
    r68 = DYMsg(r44, @selector(addObject:), r67);
    if (!r7) goto label_0x1feb88;
    r69 = DYMsg(arg1, @selector(realNickname));
    goto label_0x1febac;

label_0x1feb88: ;
    r70 = DYMsg(arg1, @selector(displayAlias));

label_0x1febac: ;
    r71 = DYMsg(r8, @selector(componentsJoinedByString:), @"\n");
    r72 = DYMsg(objc_getClass("DAITheme"), @selector(presentInsActionsDialogFromViewController:symbolName:title:message:actions:), r1, (((r5 != 0) != 0) ? @"person.text.rectangle" : @"eye.slash"), ((r70 == 0) ? DYVal(@"神秘人资料" ) : DYVal(r70)), r71, r44);
    return arg0;

label_0x1fe560: ;
label_0x1fe604: ;
label_0x1fe664: ;
label_0x1fe6bc: ;
label_0x1fe89c: ;
label_0x1febe8: ;
    return (DYVal)DYVal();
}

// [0x1febfc..0x1fee8c] // Refs: AWERouter, NSMutableArray, NSString, NSURL
DYVal hook_or_fn_0x1febfc(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12, r13, r14, r15, r16;
    DYVal r17, r18, r19, r20, r21, r22, r23, r24, r25, r26, r27, r28, r29, r30, r31;
    DYVal local_0x10, local_0x50;
    DYVal stack_chk_guard, v0, v2, v8;
    if (!g_data_0x88baf8) goto label_0x1fec30;
    g_data_0x88baf8 = 0;
    r1 = DYMsg(g_data_0x88baf8, @selector(closeAnimated:), 0);

label_0x1fec30: ;
    r2 = hook_or_fn_0x1ff404(g_data_0x88baf8);
    r3 = hook_or_fn_0x1ff340(arg0);
    r4 = DYMsg(r2, @selector(length));
    if (r4) goto label_0x1fec6c;
    r5 = DYMsg(r3, @selector(length));
    if (!r5) goto label_0x1fee70;
    r6 = DYMsg(objc_getClass("NSMutableArray"), @selector(array));
    r7 = DYMsg(r2, @selector(length));
    if (!r7) goto label_0x1feccc;
    r8 = DYMsg(r3, @selector(length));
    if (!r8) goto label_0x1feccc;
    r9 = DYMsg(objc_getClass("NSString"), @selector(stringWithFormat:), @"aweme://user/profile/%@?enter_from=live&pre_page_type=16&sec_uid=%@");
    r10 = DYMsg(r6, @selector(addObject:), r9);
    goto label_0x1fed40;
    r11 = DYMsg(r3, @selector(length));
    if (!r11) goto label_0x1fed10;
    r12 = DYMsg(objc_getClass("NSString"), @selector(stringWithFormat:), @"aweme://user/profile?enter_from=live&sec_uid=%@");
    r13 = DYMsg(r6, @selector(addObject:), r12);
    goto label_0x1fed40;

label_0x1fed10: ;
    r14 = DYMsg(v0, @selector(stringWithFormat:), @"aweme://user/profile/%@?enter_from=live");
    r15 = DYMsg(r6, @selector(addObject:), r14);

label_0x1fed40: ;
    r16 = DYMsg(v0, @selector(stringWithFormat:), v2);
    r17 = DYMsg(r6, @selector(addObject:), r16);
    r18 = DYCallSDK(NSSelectorFromString, @"transferToURLString:", r16);
    if (!DYCallSDK(NSClassFromString, @"AWERouter")) goto label_0x1fede8;
    r19 = DYCallSDK(objc_opt_respondsToSelector, DYCallSDK(NSClassFromString, @"AWERouter"), r18, r16);
    if (!(r19 & 1)) goto label_0x1fede8;
    r20 = DYMsg(r6, @selector(countByEnumeratingWithState:objects:count:), &local_0x10, &local_0x50, 16);
    if (!r20) goto label_0x1fede4;

label_0x1fed98: ;
    if ((*DYVal(v8)) == (*DYVal(v8))) goto label_0x1feda8;
    r21 = DYCallSDK(objc_enumerationMutation, r6);
    r22 = DYMsg(DYCallSDK(NSClassFromString, @"AWERouter"), r18, (*DYVal(v8))[0]);
    if ((r22 & 1)) goto label_0x1fee44;
    if ((0 + 1) < r20) goto label_0x1fed9c;
    goto label_0x1fedd8;
    if (r18 != 1) goto label_0x1fee88;
    r23 = DYCallSDK(objc_begin_catch, r22, r18, (*DYVal(v8))[0]);
    r24 = DYCallSDK(objc_end_catch, r23, r18, (*DYVal(v8))[0]);
    goto label_0x1fedb8;
    r25 = DYMsg(r6, @selector(countByEnumeratingWithState:objects:count:), &local_0x10, &local_0x50, 16);
    if (r25) goto label_0x1fed98;

label_0x1fede8: ;
    r26 = DYMsg(r6, @selector(firstObject));
    r27 = DYMsg(objc_getClass("NSURL"), @selector(URLWithString:), r26);
    if (!r27) goto label_0x1fee48;
    r28 = DYMsg(objc_getClass("UIApplication"), @selector(sharedApplication));
    r29 = DYMsg(r28, @selector(openURL:options:completionHandler:), r27, NSDictionary0__struct, 0);
    goto label_0x1fee48;

label_0x1fee44: ;
    if (stack_chk_guard != v8) goto label_0x1fee84;
    return g_data_0x88baf8;

label_0x1fee70: ;
    r30 = hook_or_fn_0x1fefa4(@"服务端已完全脱敏，无法打开主页", 3);
    goto label_0x1fee50;

label_0x1fee84: ;

label_0x1fee88: ;
    r31 = __Unwind_Resume();

label_0x1fec6c: ;
label_0x1feccc: ;
label_0x1fed9c: ;
label_0x1feda8: ;
label_0x1fedb8: ;
label_0x1fedd8: ;
label_0x1fede4: ;
label_0x1fee48: ;
label_0x1fee50: ;
    return (DYVal)DYVal();
}

// [0x1fee8c..0x1fef14]
DYVal hook_or_fn_0x1fee8c(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2;
    DYVal local_0x0;
    DYVal v20, v21;
    r1 = hook_or_fn_0x1fefa4(@"正在反查真实资料…", 1, arg2, arg3);
    r2 = hook_or_fn_0x1ff0c8(v20, v21, 0, &local_0x0);
    return arg0[0x30];
}

// [0x1fef14..0x1fef5c] // Refs: UIPasteboard
DYVal hook_or_fn_0x1fef14(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2;
    r1 = DYMsg(objc_getClass("UIPasteboard"), @selector(generalPasteboard));
    r2 = DYMsg(r1, @selector(setString:), arg0[0x20]);
    return hook_or_fn_0x1fefa4(@"已复制抖音号", 2, arg0[0x20], arg3);
}

// [0x1fef5c..0x1fefa4] // Refs: UIPasteboard
DYVal hook_or_fn_0x1fef5c(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2;
    r1 = DYMsg(objc_getClass("UIPasteboard"), @selector(generalPasteboard));
    r2 = DYMsg(r1, @selector(setString:), arg0[0x20]);
    return hook_or_fn_0x1fefa4(@"已复制 sec_uid", 2, arg0[0x20], arg3);
}

// [0x1fefa4..0x1ff004] // Refs: DKPromptContent
DYVal hook_or_fn_0x1fefa4(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5;
    r1 = DYMsg(arg0, @selector(length));
    if (!r1) goto label_0x1feff8;
    r2 = DYMsg(objc_getClass("DKPromptContent"), @selector(new));
    r3 = DYMsg(r2, @selector(setTitle:), arg0);
    r4 = DYMsg(r2, @selector(setTone:), arg1);
    r5 = hook_or_fn_0x02e570(r2, 0, @"live.mystery", arg3);

label_0x1feff8: ;
    return arg0;
}

// [0x1ff004..0x1ff0c8] // Keys: DYInsLiveMysteryDataChangedNotification | Refs: NSNotificationCenter
DYVal hook_or_fn_0x1ff004(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10;
    if (!arg1) goto label_0x1ff090;
    r1 = DYCallSDK(os_unfair_lock_lock, 0x88bfb0, arg1, arg2, arg3);
    r2 = DYMsg(g_data_0x88e000, @selector(objectForKeyedSubscript:), arg0[0x20]);
    if (r2) goto label_0x1ff044;
    r3 = hook_or_fn_0x200494(arg0[0x28], arg1, arg0[0x20], arg3);
    r4 = DYCallSDK(os_unfair_lock_unlock, 0x88bfb0, arg1, arg0[0x20], arg3);
    r5 = DYMsg(objc_getClass("NSNotificationCenter"), @selector(defaultCenter));
    r6 = DYMsg(r5, @selector(postNotificationName:object:), @"DYInsLiveMysteryDataChangedNotification", 0);
    r7 = hook_or_fn_0x19161c(r5, arg1, @"DYInsLiveMysteryDataChangedNotification", 0);
    r8 = hook_or_fn_0x1fe4d4(r7, arg0[0x28], @"DYInsLiveMysteryDataChangedNotification", 0);
    goto label_0x1ff0b8;

label_0x1ff090: ;
    r9 = DYMsg(arg0[0x28], @selector(localizedDescription));
    r10 = hook_or_fn_0x1fefa4(((r9 == 0) ? DYVal(@"反查失败" ) : DYVal(r9)), 3);
    return arg1;

label_0x1ff044: ;
label_0x1ff0b8: ;
    return (DYVal)DYVal();
}

// [0x1ff0c8..0x1ff318] // Refs: NSMutableArray, NSProcessInfo
DYVal hook_or_fn_0x1ff0c8(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12, r13, r14, r15, r16;
    DYVal r17, r18, r19, r20, r21, r22, r23, r24, r25;
    DYVal local_0x48, local_0x78, local_0x8;
    double d0 = 0.0, d8 = 0.0;
    r1 = hook_or_fn_0x1ff318(arg0, arg1, arg2, arg3);
    r2 = hook_or_fn_0x1ff340(arg0, arg1, arg2, arg3);
    r3 = hook_or_fn_0x1ff404(arg1, arg1, arg2, arg3);
    r4 = DYMsg(r2, @selector(length));
    if (!r4) goto label_0x1ff134;
    goto label_0x1ff154;
    r5 = DYMsg(r3, @selector(length));
    if (!r5) goto label_0x1ff30c;
    r6 = DYMsg(@"uid:", @selector(stringByAppendingString:), r3);
    r7 = DYMsg(r6, @selector(length));
    if (!r7) goto label_0x1ff22c;
    r8 = DYMsg(objc_getClass("NSProcessInfo"), @selector(processInfo));
    r9 = DYMsg(r8, @selector(systemUptime));
    r10 = DYCallSDK(os_unfair_lock_lock, 0x88bfb0, arg1, r3, arg3);
    r11 = DYMsg(g_data_0x88dff0, @selector(objectForKeyedSubscript:), r6);
    if (!r11) goto label_0x1ff1f4;
    r12 = DYMsg(r11, @selector(fetchedAt));
    if ((d8 - d0) <= 600) goto label_0x1ff1f4;
    r13 = DYCallSDK(os_unfair_lock_unlock, 0x88bfb0, arg1, r6, arg3);
    r14 = DYCallSDK(dispatch_async, dispatch_main_q, &local_0x48, r6, arg3);
    goto label_0x1ff2ec;

label_0x1ff1f4: ;
    r15 = DYMsg(g_data_0x88dff8, @selector(objectForKeyedSubscript:), r6);
    if (!r15) goto label_0x1ff264;
    r16 = DYMsg(arg3, @selector(copy));
    r17 = DYMsg(r15, @selector(addObject:), r16);
    r18 = DYCallSDK(os_unfair_lock_unlock, 0x88bfb0, r16);
    goto label_0x1ff2ec;
    r19 = DYCallSDK(dispatch_async, dispatch_main_q, &local_0x78, r16);
    goto label_0x1ff2f0;
    r20 = DYMsg(objc_getClass("NSMutableArray"), @selector(array));
    r21 = DYMsg(arg3, @selector(copy));
    r22 = DYMsg(r20, @selector(addObject:), r21);
    r23 = DYMsg(g_data_0x88dff8, @selector(setObject:forKeyedSubscript:), r20, r6);
    r24 = DYCallSDK(os_unfair_lock_unlock, 0x88bfb0, &local_0x78, r20, r6);
    r25 = DYCallSDK(dispatch_async, g_data_0x88e028, &local_0x8, r20, r6);
    return arg3;

label_0x1ff30c: ;
    goto label_0x1ff12c;

label_0x1ff12c: ;
label_0x1ff134: ;
label_0x1ff154: ;
label_0x1ff22c: ;
label_0x1ff264: ;
label_0x1ff2ec: ;
label_0x1ff2f0: ;
    return (DYVal)DYVal();
}

// [0x1ff318..0x1ff340]
DYVal hook_or_fn_0x1ff318(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    if (g_data_0x88bb00 != -1) goto label_0x1ff32c;
    return arg0;

label_0x1ff32c: ;
    return DYCallSDK(dispatch_once, 0x88bb00, __global_block_0x2003b0);
}

// [0x1ff340..0x1ff404] // Refs: NSCharacterSet, NSString
DYVal hook_or_fn_0x1ff340(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9;
    r1 = DYMsg(objc_getClass("NSString"), @selector(class));
    r2 = DYCallSDK(objc_opt_isKindOfClass, arg0, r1, arg2, arg3);
    if (!(r2 & 1)) goto label_0x1ff3dc;
    r3 = DYMsg(objc_getClass("NSCharacterSet"), @selector(whitespaceAndNewlineCharacterSet));
    r4 = DYMsg(arg0, @selector(stringByTrimmingCharactersInSet:), r3);
    r5 = hook_or_fn_0x200284(r4, r1, r3, arg3);
    if ((r5 & 1)) goto label_0x1ff3e8;
    r6 = DYMsg(r4, @selector(length));
    if (r6 < 12) goto label_0x1ff3e8;
    r7 = DYMsg(r4, @selector(length));
    if (r7 > 0x100) goto label_0x1ff3e8;
    r8 = DYMsg(r4, @selector(lowercaseString));
    r9 = DYMsg(r8, @selector(hasPrefix:), @"ms4w");
    if (!r9) goto label_0x1ff3e8;
    goto label_0x1ff3f0;

label_0x1ff3dc: ;
    goto label_0x1ff3f4;

label_0x1ff3e8: ;
    return @"";

label_0x1ff3f0: ;
label_0x1ff3f4: ;
    return (DYVal)DYVal();
}

// [0x1ff404..0x1ff454]
DYVal hook_or_fn_0x1ff404(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3;
    r1 = hook_or_fn_0x2a1c1c(arg0, arg1, arg2, arg3);
    r2 = DYMsg(r1, @selector(length));
    if (!r2) goto label_0x1ff430;
    r3 = hook_or_fn_0x200284(r1, arg1, arg2, arg3);
    if (!(r3 & 1)) goto label_0x1ff43c;

label_0x1ff430: ;
    goto label_0x1ff444;
    return r1;

label_0x1ff43c: ;
label_0x1ff444: ;
    return (DYVal)DYVal();
}

// [0x1ff454..0x1ff4e8] // Refs: NSDictionary, NSError
DYVal hook_or_fn_0x1ff454(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2;
    DYVal local_0x10, local_0x8;
    DYVal stack_chk_guard;
    r1 = DYMsg(objc_getClass("NSDictionary"), @selector(dictionaryWithObjects:forKeys:count:), &local_0x10, &local_0x8, 1);
    r2 = DYMsg(objc_getClass("NSError"), @selector(errorWithDomain:code:userInfo:), @"DILiveMystery", -404, r1);
    return (arg0[0x20][0x10])(arg0[0x20], 0, r2, -404);
    if (stack_chk_guard != stack_chk_guard) goto label_0x1ff4e4;
    return r1;

label_0x1ff4e4: ;
    return (DYVal)DYVal();
}

// [0x1ff4e8..0x1ff4fc]
DYVal hook_or_fn_0x1ff4e8(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal v8;
    return (v8[0x10])(v8, arg1, 0, v8[0x10]);
}

// [0x1ff4fc..0x1ff514]
DYVal hook_or_fn_0x1ff4fc(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal v8;
    return hook_or_fn_0x1ff514(v8, arg1, arg0[0x30], 0);
}

// [0x1ff514..0x1ff630] // Refs: NSError, NSProcessInfo
DYVal hook_or_fn_0x1ff514(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6;
    DYVal local_0x8;
    DYVal v4;
    double d1 = 0.0, d8 = 0.0;
    if (!v4) goto label_0x1ff56c;
    if (v4 == 0x88b180) goto label_0x1ff56c;
    r1 = DYMsg(objc_getClass("NSError"), @selector(errorWithDomain:code:userInfo:), @"DILiveMystery", 499, 0);
    r2 = hook_or_fn_0x1ff630(arg0, 0, r1, 499);
    goto label_0x1ff618;
    r3 = DYMsg(objc_getClass("NSProcessInfo"), @selector(processInfo));
    r4 = DYMsg(r3, @selector(systemUptime));
    g_data_0x88e048 = (d8 + ((d1 + 0.4) - d8));
    r5 = DYCallSDK(dispatch_time, 0, 0, r1, 499);
    r6 = DYCallSDK(dispatch_after, r5, g_data_0x88e028, &local_0x8, 499);

label_0x1ff618: ;
    return arg0;

label_0x1ff56c: ;
    return (DYVal)DYVal();
}

// [0x1ff630..0x1ff790] // Refs: NSProcessInfo
DYVal hook_or_fn_0x1ff630(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12, r13, r14, r15;
    DYVal local_0x8;
    DYVal v30;
    double d0 = 0.0, d8 = 0.0;
    r1 = DYCallSDK(os_unfair_lock_lock, 0x88bfb0, arg1, arg2, v30);
    if (!arg1) goto label_0x1ff6b8;
    r2 = DYMsg(arg0, @selector(length));
    if (!r2) goto label_0x1ff6b8;
    r3 = DYMsg(g_data_0x88dff0, @selector(setObject:forKeyedSubscript:), arg1, arg0);
    r4 = DYMsg(arg1, @selector(secUid));
    r5 = DYMsg(r4, @selector(length));
    if (!r5) goto label_0x1ff6a8;
    r6 = DYMsg(arg1, @selector(secUid));
    r7 = DYMsg(g_data_0x88dff0, @selector(setObject:forKeyedSubscript:), arg1, r6);

label_0x1ff6a8: ;
    goto label_0x1ff708;

label_0x1ff6b8: ;
    if (!arg2) goto label_0x1ff708;
    g_data_0x88e058 = (((g_data_0x88e058 < 3) ? DYVal(g_data_0x88e058 ) : DYVal(3)) + 1);
    r8 = DYMsg(objc_getClass("NSProcessInfo"), @selector(processInfo));
    r9 = DYMsg(r8, @selector(systemUptime));
    g_data_0x88e050 = (d0 + d8);

label_0x1ff708: ;
    r10 = DYMsg(g_data_0x88dff8, @selector(objectForKeyedSubscript:), arg0);
    r11 = DYMsg(r10, @selector(copy));
    r12 = DYMsg(g_data_0x88dff8, @selector(removeObjectForKey:), arg0);
    r13 = DYCallSDK(os_unfair_lock_unlock, 0x88bfb0, arg0);
    r14 = DYMsg(r11, @selector(count));
    if (!r14) goto label_0x1ff778;
    r15 = DYCallSDK(dispatch_async, dispatch_main_q, &local_0x8, arg0);
    return arg0;

label_0x1ff778: ;
    return (DYVal)DYVal();
}

#pragma mark - @implementation DILiveMysteryRosterVC

@implementation DILiveMysteryRosterVC

// [0x1fdfbc..0x1fe02c] // Keys: DYInsLiveMysteryDataChangedNotification
- (void)viewDidLoad {
    DYVal r1, r2, r3, r4, r5;
    r1 = DYMsg(self, @selector(setTitle:), @"本场神秘人");
    r2 = DYMsgSuper(self, class_getSuperclass(objc_getClass("DILiveMysteryRosterVC")), @selector(viewDidLoad));
    r3 = DYMsg(self, @selector(reloadSnapshot));
    r4 = DYMsg(objc_getClass("NSNotificationCenter"), @selector(defaultCenter));
    r5 = DYMsg(r4, @selector(addObserver:selector:name:object:), self, @selector(reloadSnapshot), @"DYInsLiveMysteryDataChangedNotification", 0);
    return;
}

// [0x1fe02c..0x1fe078]
- (void)dealloc {
    DYVal r1, r2, r3;
    r1 = DYMsg(objc_getClass("NSNotificationCenter"), @selector(defaultCenter));
    r2 = DYMsg(r1, @selector(removeObserver:), self);
    r3 = DYMsgSuper(self, class_getSuperclass(objc_getClass("DILiveMysteryRosterVC")), @selector(dealloc));
    return;
}

// [0x1fe078..0x1fe0e8]
- (id)dyinsRightBarButtons {
    DYVal r1, r2;
    DYVal local_0x0;
    DYVal stack_chk_guard;
    r1 = DYMsg(objc_getClass("DAITheme"), @selector(makeTopBarPillButtonWithTitle:target:action:), @"清空", self, @selector(clearTapped));
    r2 = DYMsg(objc_getClass("NSArray"), @selector(arrayWithObjects:count:), &local_0x0, 1);
    if (stack_chk_guard != stack_chk_guard) goto label_0x1fe0e4;
    return r2;

label_0x1fe0e4: ;
    return (id)DYVal();
}

// [0x1fe0e8..0x1fe12c]
- (void)clearTapped {
    DYVal r1, r2, r3, r4, r5, r6, r7;
    r1 = hook_or_fn_0x1ff318(self);
    r2 = DYCallSDK(os_unfair_lock_lock, 0x88bfb0);
    r3 = DYMsg(g_data_0x88e000, @selector(removeAllObjects));
    r4 = DYMsg(g_data_0x88e008, @selector(removeAllObjects));
    r5 = DYMsg(g_data_0x88e010, @selector(removeAllObjects));
    r6 = DYCallSDK(os_unfair_lock_unlock, 0x88bfb0);
    r7 = DYMsg(self, @selector(reloadSnapshot));
    hook_or_fn_0x1fefa4(@"已清空本场神秘人记录", 2);
    return;
}

// [0x1fe12c..0x1fe1d8]
- (void)reloadSnapshot {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10;
    DYVal local_0x8;
    r1 = DYMsg(objc_getClass("NSThread"), @selector(isMainThread));
    if (!(r1 & 1)) goto label_0x1fe1b4;
    r2 = hook_or_fn_0x1ff318(r1);
    r3 = DYCallSDK(os_unfair_lock_lock, 0x88bfb0);
    r4 = DYMsg(g_data_0x88e000, @selector(allValues));
    r5 = DYCallSDK(os_unfair_lock_unlock, 0x88bfb0);
    r6 = DYMsg(r4, @selector(sortedArrayUsingComparator:), __global_block_0x2009a8);
    r7 = DYMsg(self, @selector(setRecords:), r6);
    r8 = DYMsg(self, @selector(tableView));
    r9 = DYMsg(r8, @selector(reloadData));
    return;
    r10 = DYCallSDK(dispatch_async, dispatch_main_q, &local_0x8, r6);
    return;

label_0x1fe1b4: ;
    return;
}

// [0x1fe1d8..0x1fe1dc]
- (NSInteger)numberOfSectionsInTableView:(id)numberOfSectionsInTableView {
    return 1;
}

// [0x1fe1dc..0x1fe208]
- (NSInteger)tableView:(id)tableView numberOfRowsInSection:(NSInteger)numberOfRowsInSection {
    DYVal r1, r2;
    r1 = DYMsg(self, @selector(records));
    r2 = DYMsg(r1, @selector(count));
    return ((r2 > 1) ? r2 : (0 + 1));
}

// [0x1fe208..0x1fe25c]
- (id)tableView:(id)tableView titleForHeaderInSection:(NSInteger)titleForHeaderInSection {
    DYVal r1, r2, r3;
    r1 = DYMsg(self, @selector(records));
    r2 = DYMsg(r1, @selector(count));
    r3 = DYMsg(objc_getClass("NSString"), @selector(stringWithFormat:), @"本场已捕获 %lu 位");
    return r3;
}

// [0x1fe25c..0x1fe430]
- (id)tableView:(id)tableView cellForRowAtIndexPath:(id)cellForRowAtIndexPath {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12, r13, r14, r15, r16;
    DYVal r17, r18, r19, r20, r21;
    r1 = DYMsg(self, @selector(records));
    r2 = DYMsg(r1, @selector(count));
    if (!r2) goto label_0x1fe320;
    r3 = DYMsg(self, @selector(records));
    r4 = DYMsg(cellForRowAtIndexPath, @selector(row));
    r5 = DYMsg(r3, @selector(objectAtIndexedSubscript:), r4);
    r6 = DYMsg(r5, @selector(realNickname));
    r7 = DYMsg(r6, @selector(length));
    if (!r7) goto label_0x1fe35c;
    r8 = DYMsg(r5, @selector(displayAlias));
    r9 = DYMsg(r5, @selector(realNickname));
    r10 = DYMsg(objc_getClass("NSString"), @selector(stringWithFormat:), @"%@ (%@)");
    goto label_0x1fe370;

label_0x1fe320: ;
    r11 = hook_or_fn_0x200964();
    r12 = hook_or_fn_0x316648(((r11 != 0) ? DYVal(@"当前直播间暂未捕获到神秘人" ) : DYVal(@"请先在直播间工具开启「查看神秘人真实信息」")), 0, @"eye.slash", 0);
    r13 = DYMsg(r12, @selector(setSelectionStyle:), 0);
    goto label_0x1fe420;

label_0x1fe35c: ;
    r14 = DYMsg(r5, @selector(displayAlias));
    r15 = DYMsg(r5, @selector(realNickname));
    r16 = DYMsg(r15, @selector(length));
    if (!r16) goto label_0x1fe398;
    goto label_0x1fe3cc;
    r17 = DYMsg(r5, @selector(state));
    if (r17 != 3) goto label_0x1fe3b0;
    goto label_0x1fe3cc;
    r18 = DYMsg(r5, @selector(state));
    r19 = DYMsg(r5, @selector(realNickname));
    r20 = DYMsg(r19, @selector(length));
    r21 = hook_or_fn_0x316ab8(r14, ((r18 == 1) ? DYVal(@"反查中" ) : DYVal(@"待查")), ((r20 == 0) ? DYVal(@"person.fill.questionmark" ) : DYVal(@"person.crop.circle.badge.checkmark")), 1);
    return r21;

label_0x1fe370: ;
label_0x1fe398: ;
label_0x1fe3b0: ;
label_0x1fe3cc: ;
label_0x1fe420: ;
    return (id)DYVal();
}

// [0x1fe430..0x1fe4b0]
- (void)tableView:(id)tableView didSelectRowAtIndexPath:(id)didSelectRowAtIndexPath {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8;
    r1 = DYMsg(tableView, @selector(deselectRowAtIndexPath:animated:), didSelectRowAtIndexPath, 1);
    r2 = DYMsg(didSelectRowAtIndexPath, @selector(row));
    r3 = DYMsg(self, @selector(records));
    r4 = DYMsg(r3, @selector(count));
    if (r2 >= r4) goto label_0x1fe4a4;
    r5 = DYMsg(self, @selector(records));
    r6 = DYMsg(didSelectRowAtIndexPath, @selector(row));
    r7 = DYMsg(r5, @selector(objectAtIndexedSubscript:), r6);
    r8 = hook_or_fn_0x1fe4d4(self, r7, r6, 1);

label_0x1fe4a4: ;
    return;
}

// [0x1fe4b0..0x1fe4bc]
- (id)records {
    return self->_records;
}

// [0x1fe4bc..0x1fe4c8]
- (void)setRecords:(id)records {
    self->_records = records;
    return;
}


@end
