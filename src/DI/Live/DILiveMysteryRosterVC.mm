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
    r2 = [(id)arg1 secUid];
    r3 = [(id)r2 length];
    if (!r3) goto label_0x1fe540;
    goto label_0x1fe560;

label_0x1fe540: ;
    r4 = [(id)arg1 uid];
    r5 = [(id)r4 length];
    r6 = [(id)arg1 realNickname];
    r7 = [(id)r6 length];
    r8 = [NSMutableArray array];
    r9 = [(id)arg1 displayAlias];
    r10 = [(id)r9 length];
    if (!r10) goto label_0x1fe5cc;
    r11 = [(id)arg1 displayAlias];
    goto label_0x1fe5d4;

label_0x1fe5cc: ;

label_0x1fe5d4: ;
    r12 = [NSString stringWithFormat:@"马甲：%@"];
    r13 = [(id)r8 addObject:r12];
    if (!r10) goto label_0x1fe604;
    if (!r7) goto label_0x1fe648;
    r14 = [(id)arg1 realNickname];
    r15 = [NSString stringWithFormat:@"真实昵称：%@"];
    r16 = [(id)r8 addObject:r15];
    goto label_0x1fe668;

label_0x1fe648: ;
    if (!((r5 != 0) & 1)) goto label_0x1fe65c;
    goto label_0x1fe664;

label_0x1fe65c: ;
    r17 = [(id)r8 addObject:@"状态：服务端已完全脱敏，无可读真实标识"];

label_0x1fe668: ;
    r18 = [(id)arg1 douyinId];
    r19 = [(id)r18 length];
    if (!r19) goto label_0x1fe6bc;
    r20 = [(id)arg1 douyinId];
    r21 = [NSString stringWithFormat:@"抖音号：%@"];
    r22 = [(id)r8 addObject:r21];
    r23 = [(id)arg1 followerCount];
    if (r23 < 1) goto label_0x1fe780;
    r24 = [(id)arg1 followerCount];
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
    r25 = [(id)v8 stringWithFormat:v2];

label_0x1fe758: ;
    r26 = [NSString stringWithFormat:@"粉丝数：%@"];
    r27 = [(id)r8 addObject:r26];

label_0x1fe780: ;
    r28 = [(id)arg1 ipLocation];
    r29 = [(id)r28 length];
    if (!r29) goto label_0x1fe7d4;
    r30 = [(id)arg1 ipLocation];
    r31 = [NSString stringWithFormat:@"IP 属地：%@"];
    r32 = [(id)r8 addObject:r31];

label_0x1fe7d4: ;
    r33 = [(id)arg1 consumeLevel];
    if (r33 < 1) goto label_0x1fe810;
    r34 = [(id)arg1 consumeLevel];
    r35 = [NSString stringWithFormat:@"财富等级：Lv.%ld"];
    r36 = [(id)r8 addObject:r35];

label_0x1fe810: ;
    r37 = [(id)arg1 aliasHistory];
    r38 = [(id)r37 count];
    if (r38 < 2) goto label_0x1fe89c;
    r39 = [(id)arg1 aliasHistory];
    r40 = [(id)r39 array];
    r41 = [(id)r40 componentsJoinedByString:@" / "];
    r42 = [NSString stringWithFormat:@"本场马甲历史：%@"];
    r43 = [(id)r8 addObject:r42];
    r44 = [NSMutableArray array];
    if (!(r5 != 0)) goto label_0x1fea04;
    r45 = [(id)arg1 uid];
    r46 = [(id)r45 copy];
    r47 = [(id)arg1 secUid];
    r48 = [(id)r47 copy];
    r49 = [DAIInsDialogAction actionWithTitle:@"打开真实主页" style:0 handler:(v29 - 0x98)];
    r50 = [(id)r44 addObject:r49];
    r51 = [(id)arg1 recordKey];
    r52 = [(id)r51 copy];
    r53 = [DAIInsDialogAction actionWithTitle:@"重新反查资料" style:1 handler:&local_0x68];
    r54 = [(id)r44 addObject:r53];

label_0x1fea04: ;
    r55 = [(id)arg1 douyinId];
    r56 = [(id)r55 length];
    if (!r56) goto label_0x1fea94;
    r57 = [(id)arg1 douyinId];
    r58 = [(id)r57 copy];
    r59 = [DAIInsDialogAction actionWithTitle:@"复制抖音号" style:1 handler:&local_0x40];
    r60 = [(id)r44 addObject:r59];

label_0x1fea94: ;
    r61 = [(id)arg1 secUid];
    r62 = [(id)r61 length];
    if (!r62) goto label_0x1feb1c;
    r63 = [(id)arg1 secUid];
    r64 = [(id)r63 copy];
    r65 = [DAIInsDialogAction actionWithTitle:@"复制 sec_uid" style:1 handler:&local_0x18];
    r66 = [(id)r44 addObject:r65];

label_0x1feb1c: ;
    r67 = [DAIInsDialogAction actionWithTitle:@"关闭" style:3 handler:0];
    r68 = [(id)r44 addObject:r67];
    if (!r7) goto label_0x1feb88;
    r69 = [(id)arg1 realNickname];
    goto label_0x1febac;

label_0x1feb88: ;
    r70 = [(id)arg1 displayAlias];

label_0x1febac: ;
    r71 = [(id)r8 componentsJoinedByString:@"\n"];
    r72 = [DAITheme presentInsActionsDialogFromViewController:r1 symbolName:(((r5 != 0) != 0) ? @"person.text.rectangle" : @"eye.slash") title:((r70 == 0) ? @"神秘人资料" : r70) message:r71 actions:r44];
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
    r1 = [(id)g_data_0x88baf8 closeAnimated:0];

label_0x1fec30: ;
    r2 = hook_or_fn_0x1ff404(g_data_0x88baf8);
    r3 = hook_or_fn_0x1ff340(arg0);
    r4 = [(id)r2 length];
    if (r4) goto label_0x1fec6c;
    r5 = [(id)r3 length];
    if (!r5) goto label_0x1fee70;
    r6 = [NSMutableArray array];
    r7 = [(id)r2 length];
    if (!r7) goto label_0x1feccc;
    r8 = [(id)r3 length];
    if (!r8) goto label_0x1feccc;
    r9 = [NSString stringWithFormat:@"aweme://user/profile/%@?enter_from=live&pre_page_type=16&sec_uid=%@"];
    r10 = [(id)r6 addObject:r9];
    goto label_0x1fed40;
    r11 = [(id)r3 length];
    if (!r11) goto label_0x1fed10;
    r12 = [NSString stringWithFormat:@"aweme://user/profile?enter_from=live&sec_uid=%@"];
    r13 = [(id)r6 addObject:r12];
    goto label_0x1fed40;

label_0x1fed10: ;
    r14 = [(id)v0 stringWithFormat:@"aweme://user/profile/%@?enter_from=live"];
    r15 = [(id)r6 addObject:r14];

label_0x1fed40: ;
    r16 = [(id)v0 stringWithFormat:v2];
    r17 = [(id)r6 addObject:r16];
    r18 = DY_SDK_CALL(NSSelectorFromString, @"transferToURLString:", r16);
    if (!DY_SDK_CALL(NSClassFromString, @"AWERouter")) goto label_0x1fede8;
    r19 = DY_SDK_CALL(objc_opt_respondsToSelector, DY_SDK_CALL(NSClassFromString, @"AWERouter"), r18, r16);
    if (!(r19 & 1)) goto label_0x1fede8;
    r20 = [(id)r6 countByEnumeratingWithState:&local_0x10 objects:&local_0x50 count:16];
    if (!r20) goto label_0x1fede4;

label_0x1fed98: ;
    if ((*v8) == (*v8)) goto label_0x1feda8;
    r21 = DY_SDK_CALL(objc_enumerationMutation, r6);
    r22 = objc_msgSend(DY_SDK_CALL(NSClassFromString, @"AWERouter"), r18, (*v8)[0]);
    if ((r22 & 1)) goto label_0x1fee44;
    if ((0 + 1) < r20) goto label_0x1fed9c;
    goto label_0x1fedd8;
    if (r18 != 1) goto label_0x1fee88;
    r23 = DY_SDK_CALL(objc_begin_catch, r22, r18, (*v8)[0]);
    r24 = DY_SDK_CALL(objc_end_catch, r23, r18, (*v8)[0]);
    goto label_0x1fedb8;
    r25 = [(id)r6 countByEnumeratingWithState:&local_0x10 objects:&local_0x50 count:16];
    if (r25) goto label_0x1fed98;

label_0x1fede8: ;
    r26 = [(id)r6 firstObject];
    r27 = [NSURL URLWithString:r26];
    if (!r27) goto label_0x1fee48;
    r28 = UIApplication.sharedApplication;
    r29 = [(id)r28 openURL:r27 options:NSDictionary0__struct completionHandler:0];
    goto label_0x1fee48;

label_0x1fee44: ;
    if ((*stack_chk_guard) != v8) goto label_0x1fee84;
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
    r1 = [UIPasteboard generalPasteboard];
    r2 = [(id)r1 setString:arg0[0x20]];
    return hook_or_fn_0x1fefa4(@"已复制抖音号", 2, arg0[0x20], arg3);
}

// [0x1fef5c..0x1fefa4] // Refs: UIPasteboard
DYVal hook_or_fn_0x1fef5c(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2;
    r1 = [UIPasteboard generalPasteboard];
    r2 = [(id)r1 setString:arg0[0x20]];
    return hook_or_fn_0x1fefa4(@"已复制 sec_uid", 2, arg0[0x20], arg3);
}

// [0x1fefa4..0x1ff004] // Refs: DKPromptContent
DYVal hook_or_fn_0x1fefa4(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5;
    r1 = [(id)arg0 length];
    if (!r1) goto label_0x1feff8;
    r2 = [DKPromptContent new];
    r3 = [(id)r2 setTitle:arg0];
    r4 = [(id)r2 setTone:arg1];
    r5 = hook_or_fn_0x02e570(r2, 0, @"live.mystery", arg3);

label_0x1feff8: ;
    return arg0;
}

// [0x1ff004..0x1ff0c8] // Keys: DYInsLiveMysteryDataChangedNotification | Refs: NSNotificationCenter
DYVal hook_or_fn_0x1ff004(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10;
    if (!arg1) goto label_0x1ff090;
    r1 = DY_SDK_CALL(os_unfair_lock_lock, 0x88bfb0, arg1, arg2, arg3);
    r2 = [(id)g_data_0x88e000 objectForKeyedSubscript:arg0[0x20]];
    if (r2) goto label_0x1ff044;
    r3 = hook_or_fn_0x200494(arg0[0x28], arg1, arg0[0x20], arg3);
    r4 = DY_SDK_CALL(os_unfair_lock_unlock, 0x88bfb0, arg1, arg0[0x20], arg3);
    r5 = NSNotificationCenter.defaultCenter;
    r6 = [(id)r5 postNotificationName:@"DYInsLiveMysteryDataChangedNotification" object:0];
    r7 = hook_or_fn_0x19161c(r5, arg1, @"DYInsLiveMysteryDataChangedNotification", 0);
    r8 = hook_or_fn_0x1fe4d4(r7, arg0[0x28], @"DYInsLiveMysteryDataChangedNotification", 0);
    goto label_0x1ff0b8;

label_0x1ff090: ;
    r9 = [arg0[0x28] localizedDescription];
    r10 = hook_or_fn_0x1fefa4(((r9 == 0) ? @"反查失败" : r9), 3);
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
    r4 = [(id)r2 length];
    if (!r4) goto label_0x1ff134;
    goto label_0x1ff154;
    r5 = [(id)r3 length];
    if (!r5) goto label_0x1ff30c;
    r6 = [@"uid:" stringByAppendingString:r3];
    r7 = [(id)r6 length];
    if (!r7) goto label_0x1ff22c;
    r8 = [NSProcessInfo processInfo];
    r9 = [(id)r8 systemUptime];
    r10 = DY_SDK_CALL(os_unfair_lock_lock, 0x88bfb0, arg1, r3, arg3);
    r11 = [(id)g_data_0x88dff0 objectForKeyedSubscript:r6];
    if (!r11) goto label_0x1ff1f4;
    r12 = [(id)r11 fetchedAt];
    if ((d8 - d0) <= 600) goto label_0x1ff1f4;
    r13 = DY_SDK_CALL(os_unfair_lock_unlock, 0x88bfb0, arg1, r6, arg3);
    r14 = DY_SDK_CALL(dispatch_async, dispatch_main_q, &local_0x48, r6, arg3);
    goto label_0x1ff2ec;

label_0x1ff1f4: ;
    r15 = [(id)g_data_0x88dff8 objectForKeyedSubscript:r6];
    if (!r15) goto label_0x1ff264;
    r16 = [(id)arg3 copy];
    r17 = [(id)r15 addObject:r16];
    r18 = DY_SDK_CALL(os_unfair_lock_unlock, 0x88bfb0, r16);
    goto label_0x1ff2ec;
    r19 = DY_SDK_CALL(dispatch_async, dispatch_main_q, &local_0x78, r16);
    goto label_0x1ff2f0;
    r20 = [NSMutableArray array];
    r21 = [(id)arg3 copy];
    r22 = [(id)r20 addObject:r21];
    r23 = [(id)g_data_0x88dff8 setObject:r20 forKeyedSubscript:r6];
    r24 = DY_SDK_CALL(os_unfair_lock_unlock, 0x88bfb0, &local_0x78, r20, r6);
    r25 = DY_SDK_CALL(dispatch_async, g_data_0x88e028, &local_0x8, r20, r6);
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
    return DY_SDK_CALL(dispatch_once, 0x88bb00, __global_block_0x2003b0);
}

// [0x1ff340..0x1ff404] // Refs: NSCharacterSet, NSString
DYVal hook_or_fn_0x1ff340(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9;
    r1 = [NSString class];
    r2 = DY_SDK_CALL(objc_opt_isKindOfClass, arg0, r1, arg2, arg3);
    if (!(r2 & 1)) goto label_0x1ff3dc;
    r3 = [NSCharacterSet whitespaceAndNewlineCharacterSet];
    r4 = [(id)arg0 stringByTrimmingCharactersInSet:r3];
    r5 = hook_or_fn_0x200284(r4, r1, r3, arg3);
    if ((r5 & 1)) goto label_0x1ff3e8;
    r6 = [(id)r4 length];
    if (r6 < 12) goto label_0x1ff3e8;
    r7 = [(id)r4 length];
    if (r7 hi 0x100) goto label_0x1ff3e8;
    r8 = [(id)r4 lowercaseString];
    r9 = [(id)r8 hasPrefix:@"ms4w"];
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
    r2 = [(id)r1 length];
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
    r1 = [NSDictionary dictionaryWithObjects:&local_0x10 forKeys:&local_0x8 count:1];
    r2 = [NSError errorWithDomain:@"DILiveMystery" code:-404 userInfo:r1];
    return (arg0[0x20][0x10])(arg0[0x20], 0, r2, -404);
    if ((*stack_chk_guard) != (*stack_chk_guard)) goto label_0x1ff4e4;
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
    r1 = [NSError errorWithDomain:@"DILiveMystery" code:499 userInfo:0];
    r2 = hook_or_fn_0x1ff630(arg0, 0, r1, 499);
    goto label_0x1ff618;
    r3 = [NSProcessInfo processInfo];
    r4 = [(id)r3 systemUptime];
    g_data_0x88e048 = (d8 + ((d1 + 0.4) - d8));
    r5 = DY_SDK_CALL(dispatch_time, 0, 0, r1, 499);
    r6 = DY_SDK_CALL(dispatch_after, r5, g_data_0x88e028, &local_0x8, 499);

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
    r1 = DY_SDK_CALL(os_unfair_lock_lock, 0x88bfb0, arg1, arg2, v30);
    if (!arg1) goto label_0x1ff6b8;
    r2 = [(id)arg0 length];
    if (!r2) goto label_0x1ff6b8;
    r3 = [(id)g_data_0x88dff0 setObject:arg1 forKeyedSubscript:arg0];
    r4 = [(id)arg1 secUid];
    r5 = [(id)r4 length];
    if (!r5) goto label_0x1ff6a8;
    r6 = [(id)arg1 secUid];
    r7 = [(id)g_data_0x88dff0 setObject:arg1 forKeyedSubscript:r6];

label_0x1ff6a8: ;
    goto label_0x1ff708;

label_0x1ff6b8: ;
    if (!arg2) goto label_0x1ff708;
    g_data_0x88e058 = (((g_data_0x88e058 < 3) ? g_data_0x88e058 : 3) + 1);
    r8 = [NSProcessInfo processInfo];
    r9 = [(id)r8 systemUptime];
    g_data_0x88e050 = (d0 + d8);

label_0x1ff708: ;
    r10 = [(id)g_data_0x88dff8 objectForKeyedSubscript:arg0];
    r11 = [(id)r10 copy];
    r12 = [(id)g_data_0x88dff8 removeObjectForKey:arg0];
    r13 = DY_SDK_CALL(os_unfair_lock_unlock, 0x88bfb0, arg0);
    r14 = [(id)r11 count];
    if (!r14) goto label_0x1ff778;
    r15 = DY_SDK_CALL(dispatch_async, dispatch_main_q, &local_0x8, arg0);
    return arg0;

label_0x1ff778: ;
    return (DYVal)DYVal();
}

#pragma mark - @implementation DILiveMysteryRosterVC

@implementation DILiveMysteryRosterVC

// [0x1fdfbc..0x1fe02c] // Keys: DYInsLiveMysteryDataChangedNotification
- (void)viewDidLoad {
    DYVal r1, r2, r3, r4, r5;
    r1 = [self setTitle:@"本场神秘人"];
    r2 = [super viewDidLoad];
    r3 = [self reloadSnapshot];
    r4 = NSNotificationCenter.defaultCenter;
    r5 = [(id)r4 addObserver:self selector:@selector(reloadSnapshot) name:@"DYInsLiveMysteryDataChangedNotification" object:0];
    return;
}

// [0x1fe02c..0x1fe078]
- (void)dealloc {
    DYVal r1, r2, r3;
    r1 = NSNotificationCenter.defaultCenter;
    r2 = [(id)r1 removeObserver:self];
    r3 = [super dealloc];
    return;
}

// [0x1fe078..0x1fe0e8]
- (id)dyinsRightBarButtons {
    DYVal r1, r2;
    DYVal local_0x0;
    DYVal stack_chk_guard;
    r1 = [DAITheme makeTopBarPillButtonWithTitle:@"清空" target:self action:@selector(clearTapped)];
    r2 = [NSArray arrayWithObjects:&local_0x0 count:1];
    if ((*stack_chk_guard) != (*stack_chk_guard)) goto label_0x1fe0e4;
    return r2;

label_0x1fe0e4: ;
    return (id)DYVal();
}

// [0x1fe0e8..0x1fe12c]
- (void)clearTapped {
    DYVal r1, r2, r3, r4, r5, r6, r7;
    r1 = hook_or_fn_0x1ff318(self);
    r2 = DY_SDK_CALL(os_unfair_lock_lock, 0x88bfb0);
    r3 = [(id)g_data_0x88e000 removeAllObjects];
    r4 = [(id)g_data_0x88e008 removeAllObjects];
    r5 = [(id)g_data_0x88e010 removeAllObjects];
    r6 = DY_SDK_CALL(os_unfair_lock_unlock, 0x88bfb0);
    r7 = [self reloadSnapshot];
    hook_or_fn_0x1fefa4(@"已清空本场神秘人记录", 2);
    return;
}

// [0x1fe12c..0x1fe1d8]
- (void)reloadSnapshot {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10;
    DYVal local_0x8;
    r1 = [NSThread isMainThread];
    if (!(r1 & 1)) goto label_0x1fe1b4;
    r2 = hook_or_fn_0x1ff318(r1);
    r3 = DY_SDK_CALL(os_unfair_lock_lock, 0x88bfb0);
    r4 = [(id)g_data_0x88e000 allValues];
    r5 = DY_SDK_CALL(os_unfair_lock_unlock, 0x88bfb0);
    r6 = [(id)r4 sortedArrayUsingComparator:__global_block_0x2009a8];
    r7 = [self setRecords:r6];
    r8 = [self tableView];
    r9 = [(id)r8 reloadData];
    return;
    r10 = DY_SDK_CALL(dispatch_async, dispatch_main_q, &local_0x8, r6);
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
    r1 = [self records];
    r2 = [(id)r1 count];
    return ((r2 > 1) ? r2 : (0 + 1));
}

// [0x1fe208..0x1fe25c]
- (id)tableView:(id)tableView titleForHeaderInSection:(NSInteger)titleForHeaderInSection {
    DYVal r1, r2, r3;
    r1 = [self records];
    r2 = [(id)r1 count];
    r3 = [NSString stringWithFormat:@"本场已捕获 %lu 位"];
    return r3;
}

// [0x1fe25c..0x1fe430]
- (id)tableView:(id)tableView cellForRowAtIndexPath:(id)cellForRowAtIndexPath {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12, r13, r14, r15, r16;
    DYVal r17, r18, r19, r20, r21;
    r1 = [self records];
    r2 = [(id)r1 count];
    if (!r2) goto label_0x1fe320;
    r3 = [self records];
    r4 = [cellForRowAtIndexPath row];
    r5 = [(id)r3 objectAtIndexedSubscript:r4];
    r6 = [(id)r5 realNickname];
    r7 = [(id)r6 length];
    if (!r7) goto label_0x1fe35c;
    r8 = [(id)r5 displayAlias];
    r9 = [(id)r5 realNickname];
    r10 = [NSString stringWithFormat:@"%@ (%@)"];
    goto label_0x1fe370;

label_0x1fe320: ;
    r11 = hook_or_fn_0x200964();
    r12 = hook_or_fn_0x316648(((r11 != 0) ? @"当前直播间暂未捕获到神秘人" : @"请先在直播间工具开启「查看神秘人真实信息」"), 0, @"eye.slash", 0);
    r13 = [(id)r12 setSelectionStyle:0];
    goto label_0x1fe420;

label_0x1fe35c: ;
    r14 = [(id)r5 displayAlias];
    r15 = [(id)r5 realNickname];
    r16 = [(id)r15 length];
    if (!r16) goto label_0x1fe398;
    goto label_0x1fe3cc;
    r17 = [(id)r5 state];
    if (r17 != 3) goto label_0x1fe3b0;
    goto label_0x1fe3cc;
    r18 = [(id)r5 state];
    r19 = [(id)r5 realNickname];
    r20 = [(id)r19 length];
    r21 = hook_or_fn_0x316ab8(r14, ((r18 == 1) ? @"反查中" : @"待查"), ((r20 == 0) ? @"person.fill.questionmark" : @"person.crop.circle.badge.checkmark"), 1);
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
    r1 = [tableView deselectRowAtIndexPath:didSelectRowAtIndexPath animated:1];
    r2 = [didSelectRowAtIndexPath row];
    r3 = [self records];
    r4 = [(id)r3 count];
    if (r2 >= r4) goto label_0x1fe4a4;
    r5 = [self records];
    r6 = [didSelectRowAtIndexPath row];
    r7 = [(id)r5 objectAtIndexedSubscript:r6];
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

// [0x1fe4c8..0x1fe4d4]
- (void).cxx_destruct {
    // Compiler-synthesized ARC ivar destructor (.cxx_destruct)
    return;
}

@end
