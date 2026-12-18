// ============================================================================
//  DY778FansQueryController.mm
//  Subsystem : DY778 / Fans
//  Hierarchy : DY778FansQueryController : DY778LAPage
//  Layout    : Binary Class @ 0x8844b8 | Instance Size: 112 bytes
//  Members   : 17 ivars, 17 properties, 63 methods, 58 helper/hook funcs
//  Pref Keys : DY778.AccountScopeChanged, DYInsSparkPreferencesChangedNotification
//  Class Refs: AWENetworkService, AWESearchUserManager, DAIInsDialogAction, DAITheme, DY778FansQuerySession, DY778FansRedirector, DY778FansResult, DY778FansRowCell (+23 more)
// ============================================================================

#import "DYinsHeaders.h"
#import "HostAppHeaders.h"

#pragma mark - Associated Static Helpers, Block Callbacks & Hook Replacements

// [0x24f038..0x24f088]
DYVal hook_or_fn_0x24f038(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2;
    DYVal v0, v5;
    r1 = [arg0[0x20] terminal];
    if (!r1) goto label_0x24f080;
    r2 = [arg0[0x20] generation];
    if (r2 != arg0[0x40]) goto label_0x24f080;
    return [(id)r1 searchLibraryHandle:arg2 cursor:arg3 page:(arg0[0x48] + 1) completion:v5];

label_0x24f080: ;
    return v0;
}

// [0x24f088..0x24f128] // Refs: NSNumber, NSScanner, NSString
DYVal hook_or_fn_0x24f088(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8;
    DYVal local_0x8;
    r1 = [NSNumber class];
    r2 = DY_SDK_CALL(objc_opt_isKindOfClass, arg0, r1, arg2, arg3);
    if (!(r2 & 1)) goto label_0x24f0c0;
    r3 = [(id)arg0 integerValue];
    goto label_0x24f118;
    r4 = [NSString class];
    r5 = DY_SDK_CALL(objc_opt_isKindOfClass, arg0, r4, arg2, arg3);
    if (!(r5 & 1)) goto label_0x24f114;
    r6 = [NSScanner scannerWithString:arg0];
    r7 = [(id)r6 scanInteger:&local_0x8];
    if (!r7) goto label_0x24f10c;
    r8 = [(id)r6 isAtEnd];
    goto label_0x24f118;

label_0x24f114: ;
    return 0;

label_0x24f0c0: ;
label_0x24f10c: ;
label_0x24f118: ;
    return (DYVal)DYVal();
}

// [0x24f128..0x24f1e0] // Refs: NSString
DYVal hook_or_fn_0x24f128(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6, r7;
    DYVal local_0x0, local_0x48;
    DYVal stack_chk_guard, v8;
    r1 = [NSString class];
    r2 = DY_SDK_CALL(objc_opt_isKindOfClass, arg0, r1, arg2, arg3);
    if (!(r2 & 1)) goto label_0x24f1b4;
    r3 = [(id)arg0 lowercaseString];
    r4 = [@[@"too many requests", @"rate limit", @"rate_limit", @"risk control", @"risk_control", @"操作频繁", @"操作过于频繁", @"请求频繁", @"请求过于频繁", @"搜索频繁", @"搜索过于频繁", @"访问频繁", /* +5 more */] countByEnumeratingWithState:&local_0x0 objects:&local_0x48 count:16];
    if (!r4) goto label_0x24f1ac;

label_0x24f17c: ;
    if ((*v8) == @selector(iconOnlyMode)) goto label_0x24f18c;
    r5 = DY_SDK_CALL(objc_enumerationMutation, @[@"too many requests", @"rate limit", @"rate_limit", @"risk control", @"risk_control", @"操作频繁", @"操作过于频繁", @"请求频繁", @"请求过于频繁", @"搜索频繁", @"搜索过于频繁", @"访问频繁", /* +5 more */]);
    r6 = [(id)r3 containsString:(*v8)[0]];
    if ((r6 & 1)) goto label_0x24f1bc;
    if ((0 + 1) < r4) goto label_0x24f180;
    r7 = [@[@"too many requests", @"rate limit", @"rate_limit", @"risk control", @"risk_control", @"操作频繁", @"操作过于频繁", @"请求频繁", @"请求过于频繁", @"搜索频繁", @"搜索过于频繁", @"访问频繁", /* +5 more */] countByEnumeratingWithState:&local_0x0 objects:&local_0x48 count:16];
    if (r7) goto label_0x24f17c;

label_0x24f1ac: ;
    goto label_0x24f1c0;

label_0x24f1b4: ;
    goto label_0x24f1c4;

label_0x24f1bc: ;
    if ((*stack_chk_guard) != v8) goto label_0x24f1dc;
    return 1;

label_0x24f1dc: ;

label_0x24f180: ;
label_0x24f18c: ;
label_0x24f1c0: ;
label_0x24f1c4: ;
    return (DYVal)DYVal();
}

// [0x24f1e0..0x24f250] // Refs: NSError
DYVal hook_or_fn_0x24f1e0(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3;
    r1 = [NSError class];
    r2 = DY_SDK_CALL(objc_opt_isKindOfClass, arg2, r1, arg2, arg3);
    if (!arg2) goto label_0x24f228;
    if ((r2 & 1)) goto label_0x24f228;
    r3 = hook_or_fn_0x313cb0(502, @"抖音搜索回调格式不可识别。", arg2, arg3);
    goto label_0x24f230;

label_0x24f230: ;
    return (arg0[0x20][0x10])(arg0[0x20], arg1, arg2);
    return arg1;

label_0x24f228: ;
    return (DYVal)DYVal();
}

// [0x24f250..0x24f474]
DYVal hook_or_fn_0x24f250(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12, r13, r14, r15, r16;
    DYVal r17;
    DYVal local_0x10;
    DYVal v29, v3, v30;
    r1 = hook_or_fn_0x24ea1c(arg1, arg2, arg2, v30);
    r2 = [arg0[0x20] stopSearchForError:r1 completion:arg0[0x38]];
    if ((r2 & 1)) goto label_0x24f2d8;
    if (!r1) goto label_0x24f29c;
    goto label_0x24f2c8;

label_0x24f29c: ;
    r3 = hook_or_fn_0x30eb58(arg1, arg0[0x28], (v29 - 0x58));
    if (!r1) goto label_0x24f2e8;

label_0x24f2c8: ;
    return (arg0[0x38][0x10])(arg0[0x38], 0, r1);
    return arg1;

label_0x24f2e8: ;
    r4 = [(id)r3 objectForKeyedSubscript:@"profile"];
    r5 = [(id)r4 objectForKeyedSubscript:@"uid"];
    r6 = hook_or_fn_0x246c80(r5, @"uid");
    if (!r6) goto label_0x24f334;
    r7 = [(id)r5 loadLibraryProfile:r4 handle:v3 completion:arg0[0x38]];
    goto label_0x24f468;

label_0x24f334: ;
    r8 = hook_or_fn_0x30dfd4(arg1);
    r9 = [(id)r8 objectForKeyedSubscript:@"cursor"];
    if (arg0[0x40] hi 1) goto label_0x24f430;
    r10 = [(id)r8 objectForKeyedSubscript:@"more"];
    r11 = [(id)r10 boolValue];
    if (!(r11 & 1)) goto label_0x24f42c;
    r12 = [(id)r9 longLongValue];
    r13 = [arg0[0x30] longLongValue];
    if (r12 <= r13) goto label_0x24f430;
    r14 = [arg0[0x20] generation];
    r15 = DY_SDK_CALL(dispatch_time, 0, 0x77359400, @"more");
    r16 = DY_SDK_CALL(dispatch_after, r15, dispatch_main_q, &local_0x10);
    goto label_0x24f45c;

label_0x24f430: ;
    r17 = hook_or_fn_0x246dd8(404, @"未精确匹配到该抖音号，可改用用户 UID 或主页分享链接。");
    return (arg0[0x38][0x10])(arg0[0x38], 0, r17);

label_0x24f45c: ;
    goto label_0x24f2d4;

label_0x24f2d4: ;
label_0x24f2d8: ;
label_0x24f42c: ;
label_0x24f468: ;
    return (DYVal)DYVal();
}

// [0x24f474..0x24f500]
DYVal hook_or_fn_0x24f474(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4;
    DYVal v0;
    r1 = [arg0[0x20] terminal];
    if (!r1) goto label_0x24f4f8;
    r2 = [arg0[0x20] generation];
    if (r2 != arg0[0x48]) goto label_0x24f4f8;
    r3 = [(id)r1 objectForKeyedSubscript:@"searchID"];
    r4 = [(id)r1 searchLibraryRaw:r2 cursor:arg0[0x48] searchID:r3 page:(arg0[0x50] + 1) completion:arg0[0x40]];
    return r3;

label_0x24f4f8: ;
    return v0;
}

// [0x24f500..0x24f790] // Refs: NSString
DYVal hook_or_fn_0x24f500(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1;
    DYVal local_0x4;
    DYVal stack_chk_guard, v10, v8, v9;
    return ((0x24f530 + (0x5c22b8[(arg0 - 2)] << 2)))(arg0, arg1, arg2, arg3);

label_0x24f540: ;
    if (v8 == 24) goto label_0x24f678;
    v10[v8] = v9[v8];
    goto label_0x24f540;

label_0x24f568: ;
    if (v8 == 14) goto label_0x24f580;
    v10[v8] = v9[v8];
    goto label_0x24f568;
    goto label_0x24f774;

label_0x24f5a0: ;
    if (v8 == 29) goto label_0x24f5b8;
    v10[v8] = v9[v8];
    goto label_0x24f5a0;
    goto label_0x24f774;

label_0x24f5d8: ;
    if (v8 == 22) goto label_0x24f6c0;
    v10[v8] = v9[v8];
    goto label_0x24f5d8;

label_0x24f600: ;
    if (v8 == 33) goto label_0x24f6f8;
    v10[v8] = v9[v8];
    goto label_0x24f600;

label_0x24f628: ;
    if (v8 == 36) goto label_0x24f640;
    v10[v8] = v9[v8];
    goto label_0x24f628;
    goto label_0x24f774;

label_0x24f660: ;
    if (v8 == 25) goto label_0x24f688;
    v10[v8] = v9[v8];
    goto label_0x24f660;
    goto label_0x24f774;
    goto label_0x24f774;

label_0x24f6a8: ;
    if (v8 == 22) goto label_0x24f6c0;
    v10[v8] = v9[v8];
    goto label_0x24f6a8;
    goto label_0x24f774;

label_0x24f6e0: ;
    if (v8 == 33) goto label_0x24f6f8;
    v10[v8] = v9[v8];
    goto label_0x24f6e0;
    goto label_0x24f774;

label_0x24f718: ;
    if (v8 == 23) goto label_0x24f730;
    v10[v8] = v9[v8];
    goto label_0x24f718;
    goto label_0x24f774;

label_0x24f750: ;
    if (v8 == 30) goto label_0x24f768;
    v10[v8] = v9[v8];
    goto label_0x24f750;
    r1 = [[NSString alloc] initWithBytes:&local_0x4 length:30 encoding:4];
    if ((*stack_chk_guard) != @selector(iconOnlyMode)) goto label_0x24f78c;
    return r1;

label_0x24f78c: ;

label_0x24f580: ;
label_0x24f5b8: ;
label_0x24f640: ;
label_0x24f678: ;
label_0x24f688: ;
label_0x24f6c0: ;
label_0x24f6f8: ;
label_0x24f730: ;
label_0x24f768: ;
label_0x24f774: ;
    return (DYVal)DYVal();
}

// [0x24f790..0x24fa1c]
DYVal hook_or_fn_0x24f790(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12, r13, r14, r15, r16;
    DYVal r17, r18, r19, r20, r21, r22;
    DYVal local_0x20, local_0x68, local_0x70;
    DYVal stack_chk_guard, v30, v8;
    r1 = hook_or_fn_0x2465d8(arg1, @"user", arg2, v30);
    if (!r1) goto label_0x24f7d4;
    goto label_0x24f7f0;
    r2 = hook_or_fn_0x2465d8(arg1, @"data", arg2, v30);
    if (!arg2) goto label_0x24f808;
    goto label_0x24f8a4;

label_0x24f808: ;
    r3 = hook_or_fn_0x23e2a8(((r2 == 0) ? arg1 : r2));
    if (!r3) goto label_0x24f884;
    r4 = hook_or_fn_0x23ea8c(arg0[0x30][0x20], r3);
    if (!r4) goto label_0x24f884;
    r5 = [(id)r3 objectForKeyedSubscript:@"uid"];
    r6 = hook_or_fn_0x246c80(r5, r3, @"uid");
    if (!(r6 & 1)) goto label_0x24f884;
    r7 = [arg0[0x30][0x28] length];
    if (!r7) goto label_0x24f8d8;
    r8 = hook_or_fn_0x30f548(arg1, r3, @"uid", &local_0x68);
    goto label_0x24f8e0;

label_0x24f884: ;
    r9 = hook_or_fn_0x246dd8(409, @"主播资料与查询对象不一致。");
    return (arg0[0x30][0x30][0x10])(arg0[0x30][0x30], 0, r9);
    if (0) goto label_0x24f8b8;

label_0x24f8b4: ;
    if ((*stack_chk_guard) != v8) goto label_0x24fa18;
    return arg1;

label_0x24f8d8: ;

label_0x24f8e0: ;
    r10 = [arg0[0x30][0x30][0x28] length];
    if (!r10) goto label_0x24f900;
    if (0) goto label_0x24f900;
    return (arg0[0x30][0x30][0x30][0x10])(arg0[0x30][0x30][0x30], 0, 0);
    goto label_0x24fa10;

label_0x24f900: ;
    r11 = [arg0[0x30][0x30][0x20] mutableCopy];
    r12 = [(id)r3 countByEnumeratingWithState:&local_0x20 objects:&local_0x70 count:16];
    if (!r12) goto label_0x24f9a8;

label_0x24f930: ;
    if ((*v8) == (*v8)) goto label_0x24f940;
    r13 = DY_SDK_CALL(objc_enumerationMutation, r3);
    r14 = [(id)r3 objectForKeyedSubscript:(*v8)[0]];
    r15 = hook_or_fn_0x246b88(r14, (*v8)[0]);
    r16 = [(id)r15 length];
    if (!r16) goto label_0x24f990;
    r17 = [(id)r3 objectForKeyedSubscript:(*v8)[0]];
    r18 = [(id)r11 setObject:r17 forKeyedSubscript:(*v8)[0]];
    if ((0 + 1) < r12) goto label_0x24f934;
    r19 = [(id)r3 countByEnumeratingWithState:&local_0x20 objects:&local_0x70 count:16];
    if (r19) goto label_0x24f930;
    r20 = [(id)r19 objectForKeyedSubscript:@"lookupHandles"];
    if (!r20) goto label_0x24f9f4;
    r21 = [(id)r19 objectForKeyedSubscript:@"lookupHandles"];
    r22 = [(id)r11 setObject:r21 forKeyedSubscript:@"lookupHandles"];

label_0x24f9f4: ;
    return (v8[0x30][0x10])(v8[0x30], r11, 0);

label_0x24fa10: ;
    goto label_0x24f8b4;

label_0x24fa18: ;

label_0x24f7d4: ;
label_0x24f7f0: ;
label_0x24f8a4: ;
label_0x24f8b8: ;
label_0x24f934: ;
label_0x24f940: ;
label_0x24f990: ;
label_0x24f9a8: ;
    return (DYVal)DYVal();
}

// [0x24fa1c..0x24fb3c] // Refs: NSArray
DYVal hook_or_fn_0x24fa1c(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12;
    DYVal local_0x0;
    DYVal stack_chk_guard, v0, v2, v30;
    r1 = hook_or_fn_0x2465d8(arg1, @"data", arg2, v30);
    r2 = hook_or_fn_0x2465d8(r1, @"club_info", arg2, v30);
    r3 = hook_or_fn_0x2466bc(r2, @[@"name", @"club_name"], arg2, v30);
    r4 = hook_or_fn_0x246b88(r3, @[@"name", @"club_name"], arg2, v30);
    if (arg2) goto label_0x24fb18;
    r5 = [(id)r4 length];
    if (!r5) goto label_0x24fb18;
    r6 = [arg0[0x20] clubs];
    r7 = [(id)r6 firstObject];
    r8 = [(id)r7 mutableCopy];
    r9 = [(id)r8 setObject:r4 forKeyedSubscript:@"clubName"];
    r10 = [NSArray arrayWithObjects:&local_0x0 count:1];
    r11 = [arg0[0x20] setClubs:r10];

label_0x24fb18: ;
    r12 = [(id)v0 finishLiveResult:v2 anchor:arg0[0x30]];
    if ((*stack_chk_guard) != (*stack_chk_guard)) goto label_0x24fb38;
    return r4;

label_0x24fb38: ;
    return (DYVal)DYVal();
}

// [0x24fb3c..0x250224] // Refs: DY778FansResult, NSArray, NSDictionary, NSMutableArray
DYVal hook_or_fn_0x24fb3c(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12, r13, r14, r15, r16;
    DYVal r17, r18, r19, r20, r21, r22, r23, r24, r25, r26, r27, r28, r29, r30, r31, r32;
    DYVal r33, r34, r35, r36, r37, r38, r39, r40, r41, r42, r43, r44, r45, r46, r47, r48;
    DYVal r49, r50, r51, r52, r53, r54, r55, r56, r57, r58, r59, r60;
    DYVal local_0x120, local_0x128, local_0x130, local_0x88, local_0xe0;
    DYVal stack_chk_guard, v0, v2, v29, v30, v8;
    r1 = hook_or_fn_0x2465d8(arg1, @"data", arg2, v30);
    r2 = hook_or_fn_0x2466bc(r1, @[@"club_user_list", @"user_list", @"members"], arg2, v30);
    if (arg2) goto label_0x250054;
    r3 = [NSArray class];
    r4 = DY_SDK_CALL(objc_opt_isKindOfClass, r2, r3, arg2, v30);
    if (!(r4 & 1)) goto label_0x250054;
    r5 = [NSMutableArray array];
    r6 = [(id)r2 countByEnumeratingWithState:&local_0xe0 objects:(v29 - 0xe0) count:16];
    if (!r6) goto label_0x25007c;

label_0x24fbf8: ;

label_0x24fbfc: ;
    if ((*v8) == @selector(iconOnlyMode)) goto label_0x24fc0c;
    r7 = DY_SDK_CALL(objc_enumerationMutation, r2);

label_0x24fc0c: ;
    if (0 hi 0x63) goto label_0x250080;
    r8 = hook_or_fn_0x2466bc(v8[0], @[@"user_info", @"user"]);
    r9 = hook_or_fn_0x23e2a8(((r8 == 0) ? v8[0] : r8), @[@"user_info", @"user"]);
    if (!r9) goto label_0x24ffd4;
    r10 = [(id)r9 objectForKeyedSubscript:@"uid"];
    if (r10) goto label_0x24fc90;
    r11 = [(id)r9 objectForKeyedSubscript:@"secUID"];
    r12 = [(id)r5 addObject:r11];
    if (r10) goto label_0x24fc9c;

label_0x24fc9c: ;
    r13 = [arg0[0x28] person];
    r14 = hook_or_fn_0x23ea8c(r13, r9);
    if (!r14) goto label_0x24fcfc;
    r15 = hook_or_fn_0x2466bc(v8[0], @[@"user_fansclub_info", @"user_fans_club_info", @"fans_club"]);
    if (!r15) goto label_0x24fd04;
    goto label_0x24fd2c;
    goto label_0x24ffd4;

label_0x24fd04: ;
    r16 = hook_or_fn_0x2465d8(((r8 == 0) ? v8[0] : r8), @"fans_club");
    r17 = hook_or_fn_0x2465d8(((r16 == 0) ? r15 : r16), @"data");
    r18 = [NSDictionary class];
    r19 = DY_SDK_CALL(objc_opt_isKindOfClass, r17, r18);
    if (!(r19 & 1)) goto label_0x24fd6c;
    r20 = [NSDictionary class];
    r21 = DY_SDK_CALL(objc_opt_isKindOfClass, r17, r20);
    if (!(r21 & 1)) goto label_0x24ffcc;
    r22 = [(id)r17 mutableCopy];
    r23 = hook_or_fn_0x2466bc(r17, @[@"anchor_id", @"anchor_uid"]);
    r24 = hook_or_fn_0x246b88(r23, @[@"anchor_id", @"anchor_uid"]);
    r25 = hook_or_fn_0x246c80(r24, @[@"anchor_id", @"anchor_uid"]);
    if (!r25) goto label_0x24fde4;
    r26 = [arg0[0x30] objectForKeyedSubscript:@"uid"];
    r27 = [(id)r24 isEqual:r26];
    if (!r27) goto label_0x25000c;

label_0x24fde4: ;
    r28 = [arg0[0x30] objectForKeyedSubscript:@"uid"];
    r29 = [(id)r5 setObject:r28 forKeyedSubscript:@"anchor_id"];
    r30 = [(id)r5 objectForKeyedSubscript:@"club_name"];
    r31 = hook_or_fn_0x246b88(r30, @"club_name", @"anchor_id");
    r32 = [(id)r31 length];
    if (r32) goto label_0x24fea8;
    r33 = hook_or_fn_0x2465d8(r30, @"club_info", @"club_name", @"anchor_id");
    r34 = hook_or_fn_0x2466bc(r33, @[@"name", @"club_name"], @"club_name", @"anchor_id");
    r35 = hook_or_fn_0x246b88(r34, @[@"name", @"club_name"], @"club_name", @"anchor_id");
    r36 = [(id)r5 setObject:r35 forKeyedSubscript:@"club_name"];

label_0x24fea8: ;
    r37 = [(id)r9 objectForKeyedSubscript:@"uid"];
    r38 = [(id)r9 objectForKeyedSubscript:@"secUID"];
    r39 = [NSDictionary dictionaryWithObjects:&local_0x128 forKeys:&local_0x120 count:1];
    r40 = [NSDictionary dictionaryWithObjects:(v29 - 0xf8) forKeys:&local_0x130 count:3];
    r41 = [arg0[0x28] person];
    r42 = [DY778FansResult fromUser:r40 target:r41 anchor:arg0[0x30] error:0];
    r43 = [(id)r37 merge:r42 into:r41];
    r44 = [(id)r43 hasBadge:r42 anchor:arg0[0x30]];
    if (!r44) goto label_0x24fff4;
    r45 = [(id)r44 completeBadge:r42 anchor:arg0[0x30]];
    goto label_0x24fff8;

label_0x24ffdc: ;
    if ((0 + 1) < r6) goto label_0x24fbfc;
    goto label_0x250040;

label_0x24fff4: ;

label_0x24fff8: ;
    goto label_0x250014;

label_0x25000c: ;
    if (!3) goto label_0x24ffdc;
    if (3 != 3) goto label_0x25017c;
    goto label_0x24ffdc;

label_0x250040: ;
    r46 = [(id)r42 countByEnumeratingWithState:&local_0xe0 objects:(v29 - 0xe0) count:16];
    if (r46) goto label_0x24fbf8;
    goto label_0x250080;
    r47 = [(id)r46 completeBadge:&local_0xe0 anchor:arg0[0x30]];
    if ((*stack_chk_guard) != arg0) goto label_0x250220;
    return 3;

label_0x25007c: ;
    r48 = [(id)r40 componentsJoinedByString:@"|"];
    r49 = hook_or_fn_0x2466bc(arg0, @[@"has_more", @"hasMore"], @"|");
    r50 = hook_or_fn_0x2466bc(arg0, @[@"next_offset", @"offset", @"cursor"], @"|");
    r51 = hook_or_fn_0x246c08(r50, @[@"next_offset", @"offset", @"cursor"], @"|");
    if (!r51) goto label_0x250100;
    r52 = [(id)r51 unsignedIntegerValue];
    goto label_0x250110;

label_0x250100: ;
    r53 = [(id)r42 count];

label_0x250110: ;
    if (!0) goto label_0x25015c;
    r54 = [(id)r42 count];
    if (!r54) goto label_0x25015c;
    r55 = [(id)r48 isEqual:arg0[0x38]];
    if ((r55 & 1)) goto label_0x25015c;
    if (!r49) goto label_0x25013c;
    r56 = [(id)r49 boolValue];
    if (!r56) goto label_0x25015c;

label_0x25013c: ;
    if ((r53 + arg0[0x40]) ls arg0[0x40]) goto label_0x25015c;
    if (arg0[0x48] < 2) goto label_0x250188;
    r57 = [(id)v0 completeBadge:v2 anchor:arg0[0x30]];

label_0x250160: ;
    goto label_0x250058;

label_0x25017c: ;
    goto label_0x25016c;

label_0x250188: ;
    r58 = [arg0[0x20] generation];
    r59 = DY_SDK_CALL(dispatch_time, 0, 0x26be3680);
    r60 = DY_SDK_CALL(dispatch_after, r59, dispatch_main_q, &local_0x88);
    goto label_0x250160;

label_0x250220: ;

label_0x24fc90: ;
label_0x24fcfc: ;
label_0x24fd2c: ;
label_0x24fd6c: ;
label_0x24ffcc: ;
label_0x24ffd4: ;
label_0x250014: ;
label_0x250054: ;
label_0x250058: ;
label_0x250080: ;
label_0x25015c: ;
label_0x25016c: ;
    return (DYVal)DYVal();
}

// [0x250224..0x250280]
DYVal hook_or_fn_0x250224(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2;
    DYVal v0, v4, v6, v8;
    r1 = [arg0[0x20] terminal];
    if (!r1) goto label_0x250278;
    r2 = [arg0[0x20] generation];
    if (r2 != arg0[0x40]) goto label_0x250278;
    return [(id)r1 members:arg2 anchor:arg3 offset:v4 page:(v8 + 1) previous:v6];

label_0x250278: ;
    return v0;
}

// [0x250280..0x250308] // Refs: DY778FansResult
DYVal hook_or_fn_0x250280(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5;
    DYVal v0, v2, v3, v4;
    if (!arg2) goto label_0x2502a4;
    goto label_0x2502c0;
    r1 = [DY778FansResult fromProfileResponse:arg1 target:arg3 anchor:v4 error:0];
    r2 = [(id)r1 merge:r1 into:arg3];
    r3 = [(id)r2 hasStrongBadge:r1 anchor:arg0[0x28]];
    if ((r3 & 1)) goto label_0x2502f0;
    if (!arg0[0x28]) goto label_0x2502f0;
    r4 = [(id)r3 members:arg0[0x38] anchor:arg0[0x28] offset:0 page:0 previous:@""];
    goto label_0x2502f4;

label_0x2502f0: ;
    r5 = [(id)v0 completeBadge:v2 anchor:v3];
    return arg1;

label_0x2502a4: ;
label_0x2502c0: ;
label_0x2502f4: ;
    return (DYVal)DYVal();
}

// [0x250308..0x2504f4] // Refs: DY778FansResult
DYVal hook_or_fn_0x250308(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12, r13;
    DYVal local_0x10;
    DYVal v0, v2, v3, v4;
    if (!arg2) goto label_0x250330;
    goto label_0x250370;

label_0x250330: ;
    r1 = [DY778FansResult fromUser:arg1 target:v3 anchor:v4 error:0];
    if (r1) goto label_0x250370;
    r2 = [DY778FansResult fromProfileResponse:arg1 target:v3 anchor:v4 error:0];
    r3 = [(id)r2 merge:r2 into:v3];
    if (!arg0[0x28]) goto label_0x2503c8;
    r4 = [(id)r3 hasStrongBadge:r2 anchor:arg0[0x28]];
    if (!(r4 & 1)) goto label_0x250394;

label_0x250384: ;
    r5 = [(id)v0 completeBadge:v2 anchor:arg0[0x28]];
    goto label_0x2504e0;

label_0x250394: ;
    if (arg0[0x28]) goto label_0x2503b4;
    r6 = [arg0[0x38] level];
    if (r6) goto label_0x250384;

label_0x2503b4: ;
    if (arg0[0x40] != 1) goto label_0x250420;
    goto label_0x2504d4;

label_0x2503c8: ;
    r7 = [arg0[0x30] partialResult];
    if (!r7) goto label_0x25037c;
    r8 = [arg0[0x38] level];
    if (!r8) goto label_0x25037c;
    r9 = [arg0[0x30] partialResult];
    return (r9[0x10])(r9, arg0[0x38]);
    goto label_0x25037c;

label_0x250420: ;
    r10 = hook_or_fn_0x2568a8();
    if (!r10) goto label_0x2504d4;
    r11 = [arg0[0x30] cardParams:arg0[0x20] anchor:arg0[0x28]];
    r12 = [arg0[0x30] web:((arg0[0x28] == 0) ? @"user" : @"card") params:r11 reply:&local_0x10];
    goto label_0x2504e0;

label_0x2504d4: ;
    r13 = [(id)v0 nativeCard:arg0[0x20] anchor:v3 result:v4];
    return arg1;

label_0x250370: ;
label_0x25037c: ;
label_0x2504e0: ;
    return (DYVal)DYVal();
}

// [0x2504f4..0x2505e8] // Refs: DY778FansResult
DYVal hook_or_fn_0x2504f4(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8;
    DYVal v0, v2, v3;
    if (!arg2) goto label_0x25051c;
    goto label_0x25057c;

label_0x25051c: ;
    if (!arg0[0x20]) goto label_0x25054c;
    r1 = [DY778FansResult fromProfileResponse:arg1 target:arg0[0x28] anchor:arg0[0x20] error:0];
    goto label_0x25057c;
    r2 = hook_or_fn_0x2465d8(arg1, @"data", arg1, arg0[0x28]);
    r3 = [(id)r1 fromUser:r2 target:arg0[0x28] error:0];
    r4 = [(id)r2 merge:r3 into:arg0[0x28]];
    r5 = [(id)r4 hasStrongBadge:r3 anchor:arg0[0x20]];
    if (!(r5 & 1)) goto label_0x2505a0;

label_0x250590: ;
    r6 = [(id)v0 completeBadge:v2 anchor:arg0[0x20]];
    goto label_0x2505b4;

label_0x2505a0: ;
    if (!arg0[0x20]) goto label_0x2505c8;

label_0x2505a8: ;
    r7 = [(id)v0 nativeCard:v2 anchor:v3 result:arg0[0x38]];
    return arg1;

label_0x2505c8: ;
    r8 = [arg0[0x38] level];
    if (r8) goto label_0x250590;
    goto label_0x2505a8;

label_0x25054c: ;
label_0x25057c: ;
label_0x2505b4: ;
    return (DYVal)DYVal();
}

// [0x2505e8..0x25068c] // Refs: DY778FansResult
DYVal hook_or_fn_0x2505e8(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6;
    DYVal cond;
    r1 = [DY778FansResult class];
    r2 = DY_SDK_CALL(objc_opt_isKindOfClass, arg1, r1, arg2, arg3);
    if (!arg2) goto label_0x25062c;
    if (!arg0[0x20]) goto label_0x25067c;
    goto label_0x250668;

label_0x25062c: ;
    r3 = [((cond != 0) ? arg1 : 0) level];
    if (!r3) goto label_0x25064c;
    r4 = hook_or_fn_0x24c718(((cond != 0) ? arg1 : 0));

label_0x25064c: ;
    if (!arg0[0x20][0x20]) goto label_0x25067c;
    r5 = [((cond != 0) ? arg1 : 0) level];

label_0x250668: ;
    r6 = (arg0[0x20][0x20][0x10])(arg0[0x20][0x20], r5);
    if (arg2) goto label_0x25067c;
    return arg1;

label_0x25067c: ;
    return (DYVal)DYVal();
}

// [0x25068c..0x2506fc]
DYVal hook_or_fn_0x25068c(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3;
    if (!arg1) goto label_0x2506bc;
    if (arg2) goto label_0x2506bc;
    r1 = [arg0[0x20] fetchLive:arg1 anchor:0];
    goto label_0x2506ec;

label_0x2506bc: ;
    if (arg2) goto label_0x2506e0;
    r2 = hook_or_fn_0x246dd8(404, @"未取得用户标识");
    r3 = [arg0[0x20] finish:0 error:r2];
    if (arg2) goto label_0x2506ec;
    return arg1;

label_0x2506e0: ;
label_0x2506ec: ;
    return (DYVal)DYVal();
}

// [0x2506fc..0x250914] // Refs: HTSLiveUserAPI, NSArray, NSDictionary
DYVal hook_or_fn_0x2506fc(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12, r13;
    DYVal local_0x30, local_0x48;
    DYVal stack_chk_guard, v29, v8;
    r1 = [DY_SDK_CALL(NSClassFromString, @"HTSLiveUserAPI") new];
    r2 = [arg0[0x20] setNative:r1];
    r3 = [arg0[0x20] native];
    r4 = hook_or_fn_0x2467a4(r3, @"fetchUserInfoWithParams:tintTags:finished:", "v", "@@@");
    if (!(r4 & 1)) goto label_0x2508cc;
    r5 = [(id)r3 cardParams:"v" anchor:arg0[0x30]];
    r6 = [(id)r5 mutableCopy];
    r7 = [(id)r6 objectForKeyedSubscript:@"current_room_id"];
    r8 = [NSDictionary dictionaryWithObjects:(v29 - 0x68) forKeys:&local_0x48 count:6];
    r9 = [(id)r6 addEntriesFromDictionary:r8];
    r10 = [arg0[0x20] native];
    r11 = [NSArray arrayWithObjects:&local_0x30 count:3];
    r12 = hook_or_fn_0x24683c(r10, @"fetchUserInfoWithParams:tintTags:finished:", r11, 3);
    goto label_0x2508ec;

label_0x2508cc: ;
    r13 = hook_or_fn_0x246dd8(503, @"暂时无法读取资料。");
    return (arg1[0x10])(arg1, 0, r13);

label_0x2508ec: ;
    if ((*stack_chk_guard) != v8) goto label_0x250910;
    return arg1;

label_0x250910: ;
    return (DYVal)DYVal();
}

// [0x250914..0x250918]
DYVal hook_or_fn_0x250914(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    return (arg0[0x20][0x10])(arg0[0x20], arg1, arg2, arg0[0x20][0x10]);
}

// [0x250918..0x2509a8] // Refs: DY778FansResult
DYVal hook_or_fn_0x250918(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5;
    DYVal v0, v2, v3, v4;
    if (!arg2) goto label_0x25093c;
    goto label_0x250958;
    r1 = [DY778FansResult fromProfileResponse:arg1 target:arg3 anchor:v4 error:0];
    r2 = [(id)r1 merge:r1 into:arg3];
    r3 = [(id)r2 hasStrongBadge:r1 anchor:arg0[0x28]];
    if (!r3) goto label_0x250984;
    r4 = [arg0[0x30] completeBadge:arg0[0x38] anchor:arg0[0x28]];
    goto label_0x250994;

label_0x250984: ;
    r5 = [(id)v0 nativeUser:v2 anchor:v3 result:arg0[0x38] triedWeb:1];
    return arg1;

label_0x25093c: ;
label_0x250958: ;
label_0x250994: ;
    return (DYVal)DYVal();
}

// [0x2509a8..0x250a08] // Refs: DY778FansWebClient
DYVal hook_or_fn_0x2509a8(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4;
    r1 = [DY778FansWebClient new];
    r2 = [arg0[0x20] setWeb:r1];
    r3 = [arg0[0x20] web];
    r4 = [(id)r3 get:r1 params:arg3 completion:arg1];
    return r3;
}

// [0x250a08..0x250a84] // Refs: NSMutableDictionary
DYVal hook_or_fn_0x250a08(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3;
    r1 = hook_or_fn_0x246e74(arg0, arg1, arg2, arg3);
    if (!g_data_0x88e508) goto label_0x250a48;
    r2 = [(id)r1 isEqual:g_data_0x88e510];
    if ((r2 & 1)) goto label_0x250a6c;
    r3 = [NSMutableDictionary dictionary];
    g_data_0x88e508 = r3;
    g_data_0x88e510 = r1;

label_0x250a6c: ;
    return g_data_0x88e508;

label_0x250a48: ;
    return (DYVal)DYVal();
}

// [0x250a84..0x250d64] // Refs: NSDate, NSDictionary, NSNumber
DYVal hook_or_fn_0x250a84(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12, r13, r14, r15, r16;
    DYVal r17, r18, r19, r20, r21, r22, r23, r24, r25, r26, r27, r28, r29, r30, r31;
    DYVal local_0x20, local_0x60;
    DYVal stack_chk_guard, v29, v30, v8;
    double d0 = 0.0;
    r1 = hook_or_fn_0x2465d8(arg1, @"user", arg2, v30);
    if (r1) goto label_0x250aec;
    r2 = hook_or_fn_0x2465d8(arg1, @"data", arg2, v30);
    r3 = hook_or_fn_0x2465d8(r2, @"user", arg2, v30);

label_0x250aec: ;
    r4 = hook_or_fn_0x23e2a8();
    if (r1) goto label_0x250b08;
    if (!arg2) goto label_0x250b1c;
    goto label_0x250d34;

label_0x250b1c: ;
    r5 = hook_or_fn_0x23ea8c(arg0[0x28][0x20], r4);
    if (!(r5 & 1)) goto label_0x250d14;
    r6 = [arg0[0x28][0x20] mutableCopy];
    r7 = [(id)r4 countByEnumeratingWithState:&local_0x20 objects:&local_0x60 count:16];
    if (!r7) goto label_0x250be4;

label_0x250b68: ;
    if ((*v8) == (*v8)) goto label_0x250b78;
    r8 = DY_SDK_CALL(objc_enumerationMutation, r4);

label_0x250b78: ;
    r9 = [v8[0] isEqual:@"uid"];
    if ((r9 & 1)) goto label_0x250b98;
    r10 = [v8[0] isEqual:@"secUID"];
    if (!r10) goto label_0x250bb4;
    r11 = [(id)r4 objectForKeyedSubscript:v8[0]];
    r12 = [(id)r11 length];
    if (!r12) goto label_0x250bd0;
    r13 = [(id)r4 objectForKeyedSubscript:v8[0]];
    r14 = [(id)r6 setObject:r13 forKeyedSubscript:v8[0]];
    if ((0 + 1) < r7) goto label_0x250b6c;
    r15 = [(id)r4 countByEnumeratingWithState:&local_0x20 objects:&local_0x60 count:16];
    if (r15) goto label_0x250b68;
    r16 = hook_or_fn_0x250a08(r6, &local_0x20, &local_0x60);
    r17 = [(id)r16 count];
    if (r17 < 0xa0) goto label_0x250c0c;
    r18 = [(id)r16 removeAllObjects];

label_0x250c0c: ;
    r19 = [NSDate date];
    r20 = [(id)r19 timeIntervalSince1970];
    r21 = [NSNumber numberWithDouble:d0];
    r22 = [NSDictionary dictionaryWithObjects:(v29 - 0x70) forKeys:(v29 - 0x80) count:2];
    r23 = [(id)r6 objectForKeyedSubscript:@"uid"];
    r24 = hook_or_fn_0x246c80(r23, @"uid", (v29 - 0x80));
    if (!r24) goto label_0x250cb8;
    r25 = [(id)r6 objectForKeyedSubscript:@"uid"];
    r26 = [(id)r16 setObject:r22 forKeyedSubscript:r25];
    r27 = [(id)r6 objectForKeyedSubscript:@"secUID"];
    r28 = hook_or_fn_0x246ce8(r27, @"secUID", r25);
    if (!r28) goto label_0x250cf8;
    r29 = [(id)r6 objectForKeyedSubscript:@"secUID"];
    r30 = [(id)r16 setObject:r22 forKeyedSubscript:r29];
    return (arg0[0x28][0x28][0x10])(arg0[0x28][0x28], r6, 0, r29);
    goto label_0x250d40;

label_0x250d14: ;
    r31 = hook_or_fn_0x246dd8(409, @"返回资料与账号不一致，请重新选择。");
    return (r29[0x28][0x10])(r29[0x28], 0, r31);
    if ((0 + 1)) goto label_0x250d44;
    if ((*stack_chk_guard) != r29[0x28][0x10]) goto label_0x250d60;
    return (*v8);

label_0x250d60: ;

label_0x250b08: ;
label_0x250b6c: ;
label_0x250b98: ;
label_0x250bb4: ;
label_0x250bd0: ;
label_0x250be4: ;
label_0x250cb8: ;
label_0x250cf8: ;
label_0x250d34: ;
label_0x250d40: ;
label_0x250d44: ;
    return (DYVal)DYVal();
}

// [0x250d64..0x250e10]
DYVal hook_or_fn_0x250d64(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6;
    DYVal v4;
    r1 = hook_or_fn_0x2465d8(arg1, @"user", arg2, arg3);
    r2 = hook_or_fn_0x23e2a8(((r1 == 0) ? arg1 : r1), @"user", arg2, arg3);
    if (arg2) goto label_0x250dc8;
    r3 = hook_or_fn_0x23ea8c(arg0[0x20], r2, arg2, arg3);
    if (!r3) goto label_0x250dc8;
    return (arg0[0x38][0x10])(arg0[0x38], arg1, 0, arg3);
    goto label_0x250e00;

label_0x250dc8: ;
    r4 = [arg0[0x28] mutableCopy];
    r5 = [(id)r4 setObject:@"2" forKeyedSubscript:@"publish_video_strategy_type"];
    r6 = [(id)r5 web:@"profile" params:r4 reply:v4];
    return arg1;

label_0x250e00: ;
    return (DYVal)DYVal();
}

// [0x250e10..0x250e14]
DYVal hook_or_fn_0x250e10(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    return [arg0[0x20] finish:arg1 error:arg2];
}

// [0x250e14..0x250e18]
DYVal hook_or_fn_0x250e14(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    return (arg0[0x20][0x10])(arg0[0x20], arg1, arg2, arg0[0x20][0x10]);
}

// [0x250e18..0x250ed4]
DYVal hook_or_fn_0x250e18(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4;
    DYVal local_0x0;
    DYVal v22;
    if (!arg1) goto label_0x250e80;
    if (arg2) goto label_0x250e80;
    if (!v22) goto label_0x250ebc;
    r1 = [(id)arg0 loadAnchor:v22 completion:&local_0x0];
    goto label_0x250eb4;

label_0x250e80: ;
    if (arg2) goto label_0x250ea8;
    r2 = hook_or_fn_0x246dd8(404, @"未找到作者。");
    r3 = [arg0[0x20] finish:0 error:r2];
    if (arg2) goto label_0x250ec4;

label_0x250eb4: ;
    goto label_0x250ec4;
    r4 = [arg0[0x20] fetchLive:arg1 anchor:0];
    return arg1;

label_0x250ea8: ;
label_0x250ebc: ;
label_0x250ec4: ;
    return (DYVal)DYVal();
}

// [0x250ed4..0x250ef8]
DYVal hook_or_fn_0x250ed4(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal v1, v3, v8;
    if (!arg2) goto label_0x250ee8;
    return (arg0[0x28][0x10])(arg0[0x28], 0, arg2, arg0[0x28][0x10]);

label_0x250ee8: ;
    return [(id)v8 loadAnchor:v1 completion:v3];
}

// [0x250ef8..0x250f14]
DYVal hook_or_fn_0x250ef8(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal v0, v1, v8;
    if (!arg2) goto label_0x250f08;
    return [arg0[0x20] finish:0 error:arg2];

label_0x250f08: ;
    return [(id)v0 fetchLive:v8[0x28] anchor:v1];
}

// [0x250f14..0x250f50]
DYVal hook_or_fn_0x250f14(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1;
    DYVal local_0x8;
    DYVal v0, v1;
    if (!arg2) goto label_0x250f20;
    return [arg0[0x20] finish:0 error:arg2];

label_0x250f20: ;
    r1 = [(id)v0 loadAnchor:v1 completion:&local_0x8];
    return r1;
}

// [0x250f50..0x250f54]
DYVal hook_or_fn_0x250f50(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    return [arg0[0x20] finish:arg1 error:arg2];
}

// [0x250f54..0x250f90]
DYVal hook_or_fn_0x250f54(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1;
    DYVal local_0x8;
    DYVal v0, v1;
    if (!arg2) goto label_0x250f60;
    return [arg0[0x20] finish:0 error:arg2];

label_0x250f60: ;
    r1 = [(id)v0 loadAnchor:v1 completion:&local_0x8];
    return r1;
}

// [0x250f90..0x250f94]
DYVal hook_or_fn_0x250f90(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    return [arg0[0x20] finish:arg1 error:arg2];
}

// [0x250f94..0x251184]
DYVal hook_or_fn_0x250f94(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12, r13, r14, r15, r16;
    DYVal r17;
    DYVal local_0x18;
    DYVal v0, v30, v8;
    r1 = hook_or_fn_0x24ea1c(arg1, arg2, arg2, v30);
    r2 = [arg0[0x20] stopSearchForError:r1 completion:arg0[0x38]];
    if ((r2 & 1)) goto label_0x251174;
    if (r1) goto label_0x250fd0;
    r3 = [(id)r2 acceptSearch:arg1 handle:arg0[0x38] completion:arg0[0x38]];
    if ((r3 & 1)) goto label_0x251174;
    r4 = hook_or_fn_0x2465d8(arg1, @"data", arg1, arg0[0x38]);
    r5 = hook_or_fn_0x2465d8(arg1, @"cursor", arg1, arg0[0x38]);
    if (r5) goto label_0x251018;
    r6 = hook_or_fn_0x2465d8(r4, @"cursor", arg1, arg0[0x38]);

label_0x251018: ;
    r7 = hook_or_fn_0x246c08(r6);
    if (r5) goto label_0x251034;
    r8 = hook_or_fn_0x2465d8(arg1, @"has_more");
    if (r8) goto label_0x251070;
    r9 = hook_or_fn_0x2465d8(r4, @"has_more");
    r10 = [(id)r9 boolValue];
    if (r8) goto label_0x251080;
    if (r1) goto label_0x251130;
    if ((arg0[0x40] < 2) != 1) goto label_0x251130;
    r11 = [(id)r7 longLongValue];
    r12 = [arg0[0x30] longLongValue];
    if (r11 <= r12) goto label_0x251130;
    r13 = [arg0[0x20] generation];
    r14 = DY_SDK_CALL(dispatch_time, 0, 0x77359400);
    r15 = DY_SDK_CALL(dispatch_after, r14, dispatch_main_q, &local_0x18);
    goto label_0x25116c;

label_0x251130: ;
    if (arg0[0x48] != 1) goto label_0x251150;
    r16 = [arg0[0x20] finishSearch:arg0[0x38] error:r1];
    goto label_0x25116c;

label_0x251150: ;
    r17 = [(id)v0 searchWeb:arg0[0x28] route:(v8 + 1) cursor:@(9007199261256542) page:0 completion:arg0[0x38]];
    return arg1;

label_0x250fd0: ;
label_0x251034: ;
label_0x251070: ;
label_0x251080: ;
label_0x25116c: ;
label_0x251174: ;
    return (DYVal)DYVal();
}

// [0x251184..0x2511e0]
DYVal hook_or_fn_0x251184(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2;
    DYVal v0, v4, v6, v8;
    r1 = [arg0[0x20] terminal];
    if (!r1) goto label_0x2511d8;
    r2 = [arg0[0x20] generation];
    if (r2 != arg0[0x40]) goto label_0x2511d8;
    return [(id)r1 searchWeb:arg2 route:arg3 cursor:v4 page:(v8 + 1) completion:v6];

label_0x2511d8: ;
    return v0;
}

// [0x2511e0..0x2512a4] // Refs: NSArray, NSNumber
DYVal hook_or_fn_0x2511e0(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4;
    DYVal local_0x28;
    DYVal stack_chk_guard;
    r1 = [arg0[0x20] search];
    r2 = [NSNumber numberWithInt:(arg0[0x38] == 0)];
    r3 = [NSArray arrayWithObjects:&local_0x28 count:4];
    r4 = hook_or_fn_0x24683c(r1, @"fetchUsersWithKeyword:cursor:isPullToRefresh:completion:", r3, 4);
    if ((*stack_chk_guard) != @selector(iconOnlyMode)) goto label_0x2512a0;
    return arg1;

label_0x2512a0: ;
    return (DYVal)DYVal();
}

// [0x2512a4..0x2514ec]
DYVal hook_or_fn_0x2512a4(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12, r13, r14, r15, r16;
    DYVal r17, r18, r19, r20, r21;
    DYVal local_0x10;
    DYVal v0, v2, v30;
    r1 = hook_or_fn_0x24ea1c(arg1, arg2, arg2, v30);
    r2 = [arg0[0x20] stopSearchForError:r1 completion:arg0[0x38]];
    if ((r2 & 1)) goto label_0x2514dc;
    if (r1) goto label_0x2512e0;
    r3 = [(id)r2 acceptSearch:arg1 handle:arg0[0x38] completion:arg0[0x38]];
    if ((r3 & 1)) goto label_0x2514dc;
    r4 = hook_or_fn_0x2465d8(arg1, @"data", arg1, arg0[0x38]);
    r5 = hook_or_fn_0x2465d8(arg1, @"cursor", arg1, arg0[0x38]);
    if (!r5) goto label_0x25131c;
    goto label_0x251370;
    r6 = hook_or_fn_0x2465d8(r4, @"cursor", arg1, arg0[0x38]);
    if (!r6) goto label_0x251344;
    goto label_0x25136c;

label_0x251344: ;
    r7 = [arg0[0x20] search];
    r8 = hook_or_fn_0x2465d8(r7, @"cursor");
    r9 = hook_or_fn_0x2465d8(arg1, @"has_more");
    if (!r9) goto label_0x25139c;
    goto label_0x2513f4;
    r10 = hook_or_fn_0x2465d8(r4, @"has_more");
    if (!r10) goto label_0x2513c4;
    goto label_0x2513f0;

label_0x2513c4: ;
    r11 = [arg0[0x20] search];
    r12 = hook_or_fn_0x2465d8(r11, @"hasMore");
    if (r1) goto label_0x2514c4;
    if (arg0[0x40] hi 1) goto label_0x2514c4;
    r13 = [(id)r12 boolValue];
    if (!r13) goto label_0x2514c4;
    r14 = hook_or_fn_0x246c08(r8, @"hasMore");
    r15 = [(id)r14 longLongValue];
    r16 = hook_or_fn_0x246c08(arg0[0x30], @"hasMore");
    r17 = [(id)r16 longLongValue];
    if (r15 <= r17) goto label_0x2514c4;
    r18 = [arg0[0x20] generation];
    r19 = DY_SDK_CALL(dispatch_time, 0, 0x77359400);
    r20 = DY_SDK_CALL(dispatch_after, r19, dispatch_main_q, &local_0x10);
    goto label_0x2514d0;

label_0x2514c4: ;
    r21 = [(id)v0 searchWeb:v2 route:0 cursor:@(9007199261256542) page:0 completion:arg0[0x38]];
    return arg1;

label_0x2512e0: ;
label_0x25131c: ;
label_0x25136c: ;
label_0x251370: ;
label_0x25139c: ;
label_0x2513f0: ;
label_0x2513f4: ;
label_0x2514d0: ;
label_0x2514dc: ;
    return (DYVal)DYVal();
}

// [0x2514ec..0x25153c]
DYVal hook_or_fn_0x2514ec(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2;
    DYVal v0, v5;
    r1 = [arg0[0x20] terminal];
    if (!r1) goto label_0x251534;
    r2 = [arg0[0x20] generation];
    if (r2 != arg0[0x40]) goto label_0x251534;
    return [(id)r1 searchHandle:arg2 cursor:arg3 page:(arg0[0x48] + 1) completion:v5];

label_0x251534: ;
    return v0;
}

// [0x25153c..0x251540]
DYVal hook_or_fn_0x25153c(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    return (arg0[0x20][0x10])(arg0[0x20], arg1, arg2, arg0[0x20][0x10]);
}

// [0x251540..0x251590] // GlobalBlock struct @ 0x744500
DYVal __global_block_invoke_0x251540(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3;
    r1 = hook_or_fn_0x23efbc(arg1, arg1, arg2, arg3);
    r2 = hook_or_fn_0x23efbc(arg2, arg1, arg2, arg3);
    r3 = [(id)r1 compare:r2];
    return r3;
}

// [0x251590..0x25160c] // Refs: DY778FansRedirector, NSURL
DYVal hook_or_fn_0x251590(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5;
    r1 = [DY778FansRedirector new];
    r2 = [arg0[0x20] setRedirector:r1];
    r3 = [arg0[0x20] redirector];
    r4 = [NSURL URLWithString:arg0[0x28]];
    r5 = [(id)r3 open:r4 completion:arg1];
    return r3;
}

// [0x25160c..0x251700]
DYVal hook_or_fn_0x25160c(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6, r7;
    DYVal v0, v3;
    r1 = [arg0[0x20] setRedirector:0];
    if (!arg1) goto label_0x251694;
    r2 = [(id)arg1 absoluteString];
    r3 = hook_or_fn_0x240114(r2, 0, 0, arg3);
    if (arg2) goto label_0x251698;
    if (!r3) goto label_0x251698;
    r4 = [(id)r3 objectForKeyedSubscript:@"kind"];
    r5 = [(id)r4 isEqual:@"url"];
    if (!r5) goto label_0x2516e0;
    goto label_0x2516ac;

label_0x251694: ;

label_0x251698: ;
    if (!arg2) goto label_0x2516ac;
    goto label_0x2516cc;

label_0x2516ac: ;
    r6 = hook_or_fn_0x246dd8(404, @"链接中没有可识别的作者或作品，请重新复制分享链接。");
    return (arg0[0x28][0x28][0x10])(arg0[0x28][0x28], 0, r6);
    if (!1) goto label_0x2516ec;
    goto label_0x2516ec;

label_0x2516e0: ;
    r7 = [(id)v0 resolveParsed:0 completion:v3];
    return arg1;

label_0x2516cc: ;
label_0x2516ec: ;
    return (DYVal)DYVal();
}

// [0x251700..0x251864] // Refs: AWESearchUserManager
DYVal hook_or_fn_0x251700(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12, r13, r14, r15, r16;
    DYVal r17;
    DYVal v0, v2, v6;
    r1 = hook_or_fn_0x24ea1c(arg1, arg2, arg2, arg3);
    r2 = [arg0[0x20] stopSearchForError:r1 completion:arg0[0x30]];
    if ((r2 & 1)) goto label_0x251854;
    if (r1) goto label_0x251754;
    r3 = [(id)r2 acceptSearch:arg1 handle:arg0[0x30] completion:arg0[0x30]];
    if ((r3 & 1)) goto label_0x251854;
    r4 = [DY_SDK_CALL(NSClassFromString, @"AWESearchUserManager") new];
    r5 = [arg0[0x20] setSearch:r4];
    r6 = [arg0[0x20] search];
    r7 = hook_or_fn_0x2467a4(r6, @"fetchUsersWithKeyword:cursor:isPullToRefresh:completion:", "v", "@@B@");
    if (!(r7 & 1)) goto label_0x25184c;
    r8 = [arg0[0x20] search];
    r9 = hook_or_fn_0x246754(r8, @"count", 0x8016f0, "@@B@");
    r10 = [arg0[0x20] search];
    r11 = hook_or_fn_0x246754(r10, @"cursor", @(9007199261256542), "@@B@");
    r12 = [arg0[0x20] search];
    r13 = hook_or_fn_0x246754(r12, @"searchSource", @"normal_search", "@@B@");
    r14 = [arg0[0x20] search];
    r15 = hook_or_fn_0x246754(r14, @"initialSearchSource", @"normal_search", "@@B@");
    r16 = [(id)r14 searchHandle:@"normal_search" cursor:@(9007199261256542) page:0 completion:arg0[0x30]];
    goto label_0x251854;

label_0x25184c: ;
    r17 = [(id)v0 searchWeb:v2 route:0 cursor:@(9007199261256542) page:0 completion:v6];
    return arg1;

label_0x251754: ;
label_0x251854: ;
    return (DYVal)DYVal();
}

// [0x251864..0x25192c]
DYVal hook_or_fn_0x251864(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4;
    r1 = hook_or_fn_0x2466bc(arg1, @[@"aweme_detail", @"awemeDetail"], arg2, arg3);
    r2 = hook_or_fn_0x2465d8(r1, @"author", arg2, arg3);
    r3 = hook_or_fn_0x23e2a8(r2, @"author", arg2, arg3);
    if (!arg2) goto label_0x2518d8;
    goto label_0x251908;

label_0x2518d8: ;
    if (!r3) goto label_0x2518e8;
    goto label_0x251908;

label_0x2518e8: ;
    r4 = hook_or_fn_0x246dd8(404, @"作品不可用或未返回作者信息。");

label_0x251908: ;
    return (arg0[0x20][0x10])(arg0[0x20], r3, r4);
    if (!1) goto label_0x251918;
    return arg2;

label_0x251918: ;
    return (DYVal)DYVal();
}

// [0x25192c..0x251a40] // Refs: AWENetworkService, NSArray
DYVal hook_or_fn_0x25192c(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5;
    DYVal local_0x28;
    DYVal stack_chk_guard, v8;
    r1 = hook_or_fn_0x2467a4(DY_SDK_CALL(NSClassFromString, @"AWENetworkService"), @"getWithURLString:params:timeout:completion:", "@", "@@d@");
    if (!(r1 & 1)) goto label_0x251a04;
    r2 = [NSArray arrayWithObjects:&local_0x28 count:4];
    r3 = hook_or_fn_0x24683c(DY_SDK_CALL(NSClassFromString, @"AWENetworkService"), @"getWithURLString:params:timeout:completion:", r2, 4);
    r4 = [arg0[0x20] setTask:r3];
    goto label_0x251a24;

label_0x251a04: ;
    r5 = hook_or_fn_0x246dd8(503, @"当前抖音版本不支持资料查询。");
    return (arg1[0x10])(arg1, 0, r5);

label_0x251a24: ;
    if ((*stack_chk_guard) != v8) goto label_0x251a3c;
    return arg1;

label_0x251a3c: ;
    return (DYVal)DYVal();
}

// [0x251a40..0x251b20] // Refs: NSNull
DYVal hook_or_fn_0x251a40(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6, r7;
    if (arg2) goto label_0x251b08;
    r1 = hook_or_fn_0x2466bc(arg1, @[@"status_code", @"statusCode"], arg2, arg3);
    r2 = hook_or_fn_0x246c08(r1, @[@"status_code", @"statusCode"], arg2, arg3);
    r3 = [(id)r2 longLongValue];
    if (!r3) goto label_0x251abc;
    r4 = [(id)r2 integerValue];
    r5 = hook_or_fn_0x246dd8(r4, @"抖音暂未返回可用资料，请稍后重试。", arg2, arg3);
    if (arg1) goto label_0x251ac4;
    goto label_0x251ae4;

label_0x251abc: ;
    if (!arg1) goto label_0x251ae4;

label_0x251ac4: ;
    r6 = [NSNull null];
    if (arg1 != r6) goto label_0x251b04;

label_0x251ae4: ;
    r7 = hook_or_fn_0x246dd8(502, @"抖音返回了空数据。");
    return (arg0[0x20][0x10])(arg0[0x20], arg1, r7);
    return arg1;

label_0x251b04: ;
label_0x251b08: ;
    return (DYVal)DYVal();
}

// [0x251b20..0x251ba0]
DYVal hook_or_fn_0x251b20(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1;
    DYVal local_0x0;
    r1 = DY_SDK_CALL(dispatch_async, dispatch_main_q, &local_0x0, arg2, arg3);
    return (&local_0x0 + 0x38);
}

// [0x251ba0..0x251cf0]
DYVal hook_or_fn_0x251ba0(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12, r13, r14, r15;
    if (!*(arg0 + 0x28)) goto label_0x251ce4;
    r1 = [(id)*(arg0 + 0x28) generation];
    r2 = [(id)*(arg0 + 0x28) operation];
    r3 = [(id)*(arg0 + 0x28) terminal];
    if (arg0[0x38] == r2) goto label_0x251ce4;
    r4 = [(id)*(arg0 + 0x28) task];
    r5 = hook_or_fn_0x24683c(r4, @"cancel", NSArray0__struct, arg3);
    r6 = [(id)*(arg0 + 0x28) redirector];
    r7 = [(id)r6 cancel];
    r8 = [(id)*(arg0 + 0x28) web];
    r9 = [(id)r8 cancel];
    r10 = [(id)*(arg0 + 0x28) native];
    r11 = hook_or_fn_0x251cf0(r10, @"cancel", NSArray0__struct, arg3);
    r12 = [(id)*(arg0 + 0x28) search];
    r13 = hook_or_fn_0x2465d8(r12, @"task", NSArray0__struct, arg3);
    r14 = hook_or_fn_0x24683c(r13, @"cancel", NSArray0__struct, arg3);
    r15 = hook_or_fn_0x246dd8(408, @"请求超时，请稍后重试。", NSArray0__struct, arg3);
    return (arg0[0x20][0x10])(arg0[0x20], 0, r15, arg3);

label_0x251ce4: ;
    return *(arg0 + 0x28);
}

// [0x251cf0..0x251de8] // Refs: NSDictionary
DYVal hook_or_fn_0x251cf0(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11;
    DYVal local_0x0, local_0x48;
    DYVal stack_chk_guard, v8;
    r1 = hook_or_fn_0x2465d8(arg0, @"requestPool", arg2, arg3);
    r2 = [NSDictionary class];
    r3 = DY_SDK_CALL(objc_opt_isKindOfClass, r1, r2, arg2, arg3);
    if (!(r3 & 1)) goto label_0x251dd0;
    r4 = [(id)r1 allValues];
    r5 = [(id)r4 copy];
    r6 = [(id)r5 countByEnumeratingWithState:&local_0x0 objects:&local_0x48 count:16];
    if (!r6) goto label_0x251dcc;

label_0x251d68: ;
    if ((*v8) == @selector(iconOnlyMode)) goto label_0x251d78;
    r7 = DY_SDK_CALL(objc_enumerationMutation, r5);

label_0x251d78: ;
    r8 = hook_or_fn_0x24683c(v8[0], @"cancel", NSArray0__struct);
    r9 = hook_or_fn_0x2465d8(v8[0], @"task", NSArray0__struct);
    r10 = hook_or_fn_0x24683c(r9, @"cancel", NSArray0__struct);
    if ((0 + 1) < r6) goto label_0x251d6c;
    r11 = [(id)r5 countByEnumeratingWithState:&local_0x0 objects:&local_0x48 count:16];
    if (r11) goto label_0x251d68;
    if ((*stack_chk_guard) != v8) goto label_0x251de4;
    return r1;

label_0x251de4: ;

label_0x251d6c: ;
label_0x251dcc: ;
label_0x251dd0: ;
    return (DYVal)DYVal();
}

// [0x251de8..0x251f44]
DYVal hook_or_fn_0x251de8(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12, r13, r14, r15, r16;
    DYVal r17, r18, r19, r20, r21;
    if (!*(arg0 + 0x38)) goto label_0x251f38;
    r1 = [(id)*(arg0 + 0x38) generation];
    r2 = [(id)*(arg0 + 0x38) operation];
    r3 = [(id)*(arg0 + 0x38) terminal];
    if (arg0[0x48] == r2) goto label_0x251f38;
    r4 = [(id)*(arg0 + 0x38) operation];
    r5 = [(id)*(arg0 + 0x38) setOperation:(r4 + 1)];
    r6 = [(id)*(arg0 + 0x38) deadline];
    r7 = [(id)r6 invalidate];
    r8 = [(id)*(arg0 + 0x38) setDeadline:0];
    r9 = [(id)*(arg0 + 0x38) setTask:0];
    r10 = [(id)*(arg0 + 0x38) setNative:0];
    r11 = [(id)*(arg0 + 0x38) account];
    r12 = [(id)*(arg0 + 0x38) accountGeneration];
    r13 = hook_or_fn_0x211eb8(r11, r12, 0, arg3);
    if (!r13) goto label_0x251f1c;
    r14 = [(id)*(arg0 + 0x38) account];
    r15 = hook_or_fn_0x246e74(r14, r12, 0, arg3);
    r16 = [(id)r14 isEqual:r15];
    if (!r16) goto label_0x251f14;
    r17 = [(id)*(arg0 + 0x38) enabledCheck];
    if (!r17) goto label_0x251f14;
    r18 = [(id)*(arg0 + 0x38) enabledCheck];
    return (r18[0x10])(r18, r12, r15, arg3);
    if (!(r18 & 1)) goto label_0x251f20;
    r19 = (r11[0x10])(r11, arg0[0x20], r15, arg3);
    goto label_0x251f38;
    r20 = hook_or_fn_0x246dd8(-999, @"账号或设置已变化，请重新查询。", r15, arg3);
    r21 = [(id)*(arg0 + 0x38) finish:0 error:r20];

label_0x251f38: ;
    return *(arg0 + 0x38);

label_0x251f14: ;
label_0x251f1c: ;
label_0x251f20: ;
    return (DYVal)DYVal();
}

// [0x251f44..0x251f48] // GlobalBlock struct @ 0x7443c0
DYVal __global_block_invoke_0x251f44(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    return hook_or_fn_0x246dcc(arg0, arg1, arg2, arg3);
}

// [0x251f48..0x251f5c]
DYVal hook_or_fn_0x251f48(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    return hook_or_fn_0x24c79c(arg0, arg1, 0, 0);
}

// [0x2549f0..0x254a14]
DYVal hook_or_fn_0x2549f0(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1;
    r1 = [(id)*(arg0 + 0x28) useAnchor:arg0[0x20]];
    return *(arg0 + 0x28);
}

// [0x254a14..0x254ae0]
DYVal hook_or_fn_0x254a14(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9;
    DYVal local_0x0;
    if (!*(arg0 + 0x20)) goto label_0x254ac8;
    r1 = [(id)*(arg0 + 0x20) current];
    if (!r1) goto label_0x254ac8;
    r2 = [(id)arg1 length];
    if (!r2) goto label_0x254ac8;
    r3 = [(id)*(arg0 + 0x20) setBusy:1];
    r4 = [(id)*(arg0 + 0x20) generation];
    r5 = [(id)*(arg0 + 0x20) setGeneration:(r4 + 1)];
    r6 = hook_or_fn_0x192894(@"fans", @"正在查找主播", 1, 0);
    r7 = [(id)*(arg0 + 0x20) service];
    r8 = [(id)r7 resolveInput:arg1 mode:1 completion:&local_0x0];
    return arg1;
    r9 = __Unwind_Resume(arg1, (arg0 + 0x20), arg1, 1);

label_0x254ac8: ;
    return (DYVal)DYVal();
}

// [0x254ae0..0x254c20] // Refs: NSArray
DYVal hook_or_fn_0x254ae0(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12, r13, r14;
    DYVal local_0x0;
    DYVal stack_chk_guard, v30;
    r1 = [(id)*(arg0 + 0x20) current];
    if (!(r1 & 1)) goto label_0x254c00;
    r2 = [(id)*(arg0 + 0x20) generation];
    if (r2 != arg0[0x28]) goto label_0x254c04;
    r3 = [(id)*(arg0 + 0x20) setBusy:0];
    r4 = hook_or_fn_0x1928e4(@"fans", arg1, 0, v30);
    r5 = [(id)arg2 userInfo];
    r6 = [(id)r5 objectForKeyedSubscript:@"DY778FansCandidates"];
    r7 = [NSArray class];
    r8 = DY_SDK_CALL(objc_opt_isKindOfClass, r6, r7, @"DY778FansCandidates", v30);
    if (!(r8 & 1)) goto label_0x254ba4;
    r9 = [(id)r6 count];
    if (!r9) goto label_0x254ba4;
    r10 = [(id)*(arg0 + 0x20) chooseCandidate:r6];
    goto label_0x254bfc;

label_0x254ba4: ;
    if (!arg1) goto label_0x254bd8;
    if (arg2) goto label_0x254bd8;
    r11 = [NSArray arrayWithObjects:&local_0x0 count:1];
    r12 = [(id)*(*(arg0 + 0x20) + 0x20) chooseCandidate:r11];
    goto label_0x254bfc;

label_0x254bd8: ;
    r13 = [(id)arg2 localizedDescription];
    r14 = hook_or_fn_0x192488(((r13 == 0) ? @"暂未找到该主播" : r13));
    if ((*stack_chk_guard) != (*stack_chk_guard)) goto label_0x254c1c;
    return arg1;

label_0x254c1c: ;

label_0x254bfc: ;
label_0x254c00: ;
label_0x254c04: ;
    return (DYVal)DYVal();
}

// [0x254c20..0x254c70]
DYVal hook_or_fn_0x254c20(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3;
    DYVal v0;
    r1 = [(id)*(arg0 + 0x20) current];
    if (!r1) goto label_0x254c68;
    r2 = [(id)*(arg0 + 0x20) setAnchor:0];
    r3 = [(id)*(arg0 + 0x20) query];
    return *(arg0 + 0x20);

label_0x254c68: ;
    return v0;
}

// [0x254c70..0x254c94]
DYVal hook_or_fn_0x254c70(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1;
    r1 = [(id)*(arg0 + 0x28) useAnchor:arg0[0x20]];
    return *(arg0 + 0x28);
}

// [0x254c94..0x254cb8]
DYVal hook_or_fn_0x254c94(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1;
    r1 = [(id)*(arg0 + 0x20) enterAnchor];
    return *(arg0 + 0x20);
}

// [0x254cb8..0x254d28] // Refs: DY778FansQuerySession
DYVal hook_or_fn_0x254cb8(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4;
    DYVal v0;
    r1 = [(id)*(arg0 + 0x28) current];
    if (!r1) goto label_0x254d20;
    r2 = [DY778FansQuerySession sessionWithRecord:arg0[0x20]];
    if (!r2) goto label_0x254d14;
    r3 = [(id)*(arg0 + 0x28) attachSession:r2];
    r4 = [(id)*(arg0 + 0x28) render];

label_0x254d14: ;
    return r2;

label_0x254d20: ;
    return v0;
}

#pragma mark - @implementation DY778FansQueryController

@implementation DY778FansQueryController

// [0x251f5c..0x251f60]
- (NSInteger)analysisTableStyle {
    return 2;
}

// [0x251f60..0x25223c] // Keys: DY778.AccountScopeChanged, DYInsSparkPreferencesChangedNotification
- (void)viewDidLoad {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12, r13, r14, r15, r16;
    DYVal r17, r18, r19, r20, r21, r22, r23, r24, r25, r26, r27, r28, r29, r30, r31, r32;
    DYVal r33, r34, r35, r36, r37, r38, r39, r40, r41, r42, r43;
    r1 = [super viewDidLoad];
    r2 = [self heading];
    r3 = [(id)r2 setText:@"星牌查询"];
    r4 = hook_or_fn_0x191df0(r2, @selector(viewDidLoad), @"星牌查询");
    r5 = [self setAccount:((r4 == 0) ? @"" : r4)];
    r6 = hook_or_fn_0x211e74(r4, @selector(viewDidLoad), ((r4 == 0) ? @"" : r4));
    r7 = [self setAccountGeneration:r6];
    r8 = [DY778FansService new];
    r9 = [self setService:r8];
    r10 = hook_or_fn_0x2c24e4(@"停止", 0, @"控制查询", self);
    r11 = [self setActionPill:r10];
    r12 = [self actions];
    r13 = [self actionPill];
    r14 = [(id)r12 addArrangedSubview:r13];
    r15 = [self addCloseAction];
    r16 = [UIColor clearColor];
    r17 = [self table];
    r18 = [(id)r17 setBackgroundColor:r16];
    r19 = [self table];
    r20 = [(id)r19 setRowHeight:r16];
    r21 = [self table];
    r22 = [(id)r21 setEstimatedRowHeight:r16];
    r23 = [self table];
    r24 = [(id)r23 setSeparatorInset:r16];
    r25 = hook_or_fn_0x038560(r23, 15, 0, 0);
    if (!r25) goto label_0x252114;
    r26 = [self table];
    r27 = [(id)r26 setSectionHeaderTopPadding:0];

label_0x252114: ;
    r28 = [self table];
    r29 = [DY778FansRowCell class];
    r30 = [(id)r28 registerClass:r29 forCellReuseIdentifier:@"relation"];
    r31 = NSNotificationCenter.defaultCenter;
    r32 = [(id)r31 addObserver:self selector:@selector(preferencesChanged) name:@"DYInsSparkPreferencesChangedNotification" object:0];
    r33 = NSNotificationCenter.defaultCenter;
    r34 = [(id)r33 addObserver:self selector:@selector(preferencesChanged) name:@"DY778.AccountScopeChanged" object:0];
    r35 = NSNotificationCenter.defaultCenter;
    r36 = [(id)r35 addObserver:self selector:@selector(preferencesChanged) name:(*UIApplicationDidBecomeActiveNotification) object:0];
    r37 = NSNotificationCenter.defaultCenter;
    r38 = [(id)r37 addObserver:self selector:@selector(sessionChanged:) name:@"DY778FansQuerySessionChanged" object:0];
    r39 = [self person];
    r40 = [self anchor];
    r41 = [DY778FansQuerySession sessionForPerson:r39 anchor:r40];
    r42 = [self attachSession:r41];
    r43 = [self render];
    return;
}

// [0x25223c..0x2522a0]
- (void)dealloc {
    DYVal r1, r2, r3, r4, r5;
    r1 = [self service];
    r2 = [(id)r1 cancel];
    r3 = NSNotificationCenter.defaultCenter;
    r4 = [(id)r3 removeObserver:self];
    r5 = [super dealloc];
    return;
}

// [0x2522a0..0x252338]
- (BOOL)current {
    DYVal r1, r2, r3, r4, r5, r6, r7;
    r1 = [self invalidated];
    if ((r1 & 1)) goto label_0x252318;
    r2 = hook_or_fn_0x190cc4(@"fans.enabled");
    if (!r2) goto label_0x252318;
    r3 = [self account];
    r4 = hook_or_fn_0x191df0(r3);
    r5 = [(id)r3 isEqual:((r4 == 0) ? @"" : r4)];
    if (!r5) goto label_0x252320;
    r6 = [self accountGeneration];
    r7 = hook_or_fn_0x211e74(r6, ((r4 == 0) ? @"" : r4));
    goto label_0x252324;

label_0x252318: ;
    goto label_0x25232c;

label_0x252320: ;

label_0x25232c: ;
    return 0;

label_0x252324: ;
    return (BOOL)DYVal();
}

// [0x252338..0x2523a4]
- (void)attachSession:(id)attachSession {
    DYVal r1, r2, r3, r4, r5;
    r1 = [self setSession:attachSession];
    r2 = [attachSession anchor];
    r3 = [self setAnchor:r2];
    r4 = [attachSession entries];
    r5 = [self setLibrarySnapshot:r4];
    [self sessionChanged:0];
    return;
}

// [0x2523a4..0x252504]
- (void)sessionChanged:(id)sessionChanged {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12, r13, r14, r15, r16;
    DYVal r17, r18, r19, r20;
    if (!sessionChanged) goto label_0x2523f0;
    r1 = [sessionChanged object];
    r2 = [self session];
    if (r1 != r2) goto label_0x2524f8;
    r3 = [self current];
    if (!r3) goto label_0x2524f8;
    r4 = [self session];
    r5 = [(id)r4 busy];
    r6 = [self setBusy:r5];
    r7 = [self session];
    r8 = [(id)r7 result];
    r9 = [self setResult:r8];
    r10 = [self session];
    r11 = [(id)r10 status];
    r12 = [self setStatus:r11];
    r13 = [self result];
    if (!r13) goto label_0x2524e8;
    r14 = [self result];
    r15 = [(id)r14 person];
    r16 = [self result];
    r17 = [(id)r16 level];
    r18 = hook_or_fn_0x23242c(r15, r17, r11);

label_0x2524e8: ;
    r19 = [self updateQueryControls];
    r20 = [self queueRender];

label_0x2524f8: ;
    return;

label_0x2523f0: ;
    return;
}

// [0x252504..0x252578]
- (void)pause {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9;
    r1 = [self busy];
    if (!r1) goto label_0x252570;
    r2 = [self generation];
    r3 = [self setGeneration:(r2 + 1)];
    r4 = [self service];
    r5 = [(id)r4 cancel];
    r6 = [self session];
    r7 = [(id)r6 pause];
    r8 = [self sessionChanged:0];
    r9 = hook_or_fn_0x1928e4(@"fans", 0);
    [self render];
    return;

label_0x252570: ;
    return;
}

// [0x252578..0x2526b4]
- (void)preferencesChanged {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12, r13, r14, r15, r16;
    DYVal r17, r18;
    DYVal v30;
    r1 = [self current];
    if (!(r1 & 1)) goto label_0x2525b0;
    r2 = [self anchor];
    if (!r2) goto label_0x25260c;
    return;
    r3 = [self setInvalidated:1];
    r4 = [self generation];
    r5 = [self setGeneration:(r4 + 1)];
    r6 = [self service];
    r7 = [(id)r6 cancel];
    r8 = [self setBusy:0];
    r9 = [self setResult:0];
    r10 = [self setStatus:@"账号或设置已变化，请重开"];
    r11 = hook_or_fn_0x1928e4(@"fans", v30, @"账号或设置已变化，请重开");
    [self render];
    return;

label_0x25260c: ;
    r12 = [self librarySnapshot];
    if (!r12) goto label_0x252694;
    r13 = [self librarySnapshot];
    r14 = hook_or_fn_0x24387c(r13);
    r15 = [self account];
    r16 = hook_or_fn_0x237c00(r15);
    r17 = hook_or_fn_0x24387c(r16);
    r18 = [(id)r14 isEqual:r17];
    if (!(r18 & 1)) goto label_0x25269c;

label_0x252694: ;
    return;
    [self setNeedsLibraryRefresh:1];
    return;

label_0x2525b0: ;
label_0x25269c: ;
    return;
}

// [0x2526b4..0x25274c]
- (void)viewDidAppear:(BOOL)viewDidAppear {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10;
    r1 = [super viewDidAppear:viewDidAppear];
    r2 = [self preferencesChanged];
    r3 = [self render];
    r4 = [self appeared];
    if ((r4 & 1)) goto label_0x25273c;
    r5 = [self setAppeared:1];
    r6 = [self session];
    r7 = [(id)r6 startedAt];
    if (r7) goto label_0x25273c;
    r8 = [self session];
    r9 = [(id)r8 resume];
    r10 = [self sessionChanged:0];
    return;

label_0x25273c: ;
    return;
}

// [0x25274c..0x2527a4]
- (void)queueRender {
    DYVal r1, r2, r3, r4;
    DYVal local_0x0;
    DYVal v29;
    r1 = [self renderPending];
    if ((r1 & 1)) goto label_0x25279c;
    r2 = [self setRenderPending:1];
    *(v29 - 0x18) = /* weak */ self;
    r3 = DY_SDK_CALL(dispatch_time, 0, 0xaba9500, 1);
    r4 = DY_SDK_CALL(dispatch_after, r3, dispatch_main_q, &local_0x0);

label_0x25279c: ;
    return;
}

// [0x2527a4..0x252848]
- (void)query {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10;
    r1 = [self busy];
    if ((r1 & 1)) goto label_0x252840;
    r2 = [self current];
    if (!r2) goto label_0x252840;
    r3 = [self setNeedsLibraryRefresh:0];
    r4 = [self person];
    r5 = [self anchor];
    r6 = [DY778FansQuerySession newSessionForPerson:r4 anchor:r5];
    r7 = [self attachSession:r6];
    r8 = [self session];
    r9 = [(id)r8 resume];
    r10 = [self sessionChanged:0];
    [self render];
    return;

label_0x252840: ;
    return;
}

// [0x252848..0x2528ec]
- (void)refreshPressed {
    DYVal r1, r2, r3, r4, r5, r6, r7;
    r1 = [self busy];
    if (!r1) goto label_0x252874;
    [self pause];
    return;

label_0x252874: ;
    r2 = [self session];
    if (!r2) goto label_0x2528ac;
    r3 = [self session];
    r4 = [(id)r3 complete];
    if (!(r4 & 1)) goto label_0x2528c0;

label_0x2528ac: ;
    [self query];
    return;

label_0x2528c0: ;
    r5 = [self session];
    r6 = [(id)r5 resume];
    r7 = [self sessionChanged:0];
    [self render];
    return;
}

// [0x2528ec..0x252bdc]
- (void)updateQueryControls {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12, r13, r14, r15, r16;
    DYVal r17, r18, r19, r20, r21, r22, r23, r24, r25, r26, r27, r28, r29, r30, r31, r32;
    DYVal r33, r34, r35, r36, r37, r38, r39, r40;
    r1 = [self busy];
    if (!(r1 & 1)) goto label_0x252914;
    goto label_0x252944;

label_0x252914: ;
    r2 = [self session];
    r3 = [(id)r2 complete];

label_0x252944: ;
    r4 = [self actionPill];
    r5 = [(id)r4 setTitle:((r3 != 0) ? @"重查" : @"继续") forState:0];
    r6 = [self current];
    r7 = [self actionPill];
    r8 = [(id)r7 setEnabled:r6];
    r9 = [self busy];
    r10 = [self setSubtitleSpinning:r9];
    r11 = [self current];
    if (!(r11 & 1)) goto label_0x2529d4;
    r12 = [self busy];
    r13 = [self result];
    if (!r12) goto label_0x252a14;
    if (!r13) goto label_0x252aac;
    r14 = [self result];
    r15 = [(id)r14 libraryCompleted];
    goto label_0x252ab0;

label_0x2529d4: ;
    r16 = [self status];
    r17 = [self subtitle];
    r18 = [(id)r17 setText:((r16 == 0) ? @"已失效" : r16)];
    goto label_0x252ba4;
    if (!r16) goto label_0x252b68;
    r19 = [self result];
    r20 = [(id)r19 libraryCompleted];
    r21 = [self result];
    r22 = [(id)r21 libraryTotal];
    r23 = [self visibleRelations];
    r24 = [(id)r23 count];
    r25 = [NSString stringWithFormat:@"已完成 %lu/%lu · 查到 %lu 位主播"];
    r26 = [self subtitle];
    r27 = [(id)r26 setText:r25];
    goto label_0x252ba4;

label_0x252aac: ;
    r28 = [self result];
    if (!r28) goto label_0x252b34;
    r29 = [self result];
    r30 = [(id)r29 libraryTotal];
    if (!r30) goto label_0x252b34;
    r31 = [self visibleRelations];
    r32 = [(id)r31 count];
    r33 = [NSString stringWithFormat:@"核对中 %lu/%lu · 已查到 %lu 位"];
    goto label_0x252b40;

label_0x252b34: ;

label_0x252b40: ;
    r34 = [self subtitle];
    r35 = [(id)r34 setText:@"正在查询…"];
    if (!(1 & 1)) goto label_0x252ba4;
    goto label_0x252bb0;

label_0x252b68: ;
    r36 = [self status];
    r37 = [self subtitle];
    r38 = [(id)r37 setText:((r36 == 0) ? @"准备就绪" : r36)];

label_0x252bb0: ;
    r39 = [self subtitle];
    r40 = hook_or_fn_0x2c9430(r39, 0);
    return;

label_0x252a14: ;
label_0x252ab0: ;
label_0x252ba4: ;
    return;
}

// [0x252bdc..0x252dc0]
- (id)summaryText {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12, r13, r14, r15, r16;
    DYVal r17, r18, r19, r20, r21, r22, r23;
    r1 = [self result];
    if (!r1) goto label_0x252d90;
    r2 = [self result];
    r3 = [(id)r2 libraryCompleted];
    r4 = [self result];
    r5 = [(id)r4 libraryTotal];
    r6 = [self visibleRelations];
    r7 = [(id)r6 count];
    r8 = [NSString stringWithFormat:@"已查 %lu/%lu · 命中 %lu 位"];
    r9 = [NSMutableArray arrayWithObject:r8];
    r10 = [self result];
    r11 = [(id)r10 libraryUnknown];
    if (!r11) goto label_0x252d00;
    r12 = [self result];
    r13 = [(id)r12 libraryUnknown];
    r14 = [NSString stringWithFormat:@"%lu 位待确认"];
    r15 = [(id)r9 addObject:r14];

label_0x252d00: ;
    r16 = [self session];
    r17 = [(id)r16 updatedAt];
    if (!r17) goto label_0x252d70;
    r18 = [self session];
    r19 = [(id)r18 updatedAt];
    r20 = hook_or_fn_0x245550(r19);
    r21 = [(id)r9 addObject:r20];

label_0x252d70: ;
    r22 = [(id)r9 componentsJoinedByString:@" · "];
    goto label_0x252db0;

label_0x252d90: ;
    r23 = [(id)r22 status];
    return ((r23 == 0) ? @"等待查询" : r23);

label_0x252db0: ;
    return (id)DYVal();
}

// [0x252dc0..0x252f9c]
- (id)displayGrade {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12, r13, r14, r15, r16;
    DYVal r17, r18, r19;
    DYVal v8;
    r1 = [self result];
    r2 = [(id)r1 person];
    if (r2) goto label_0x252e10;
    r3 = [self person];

label_0x252e10: ;
    r4 = hook_or_fn_0x24c0f8(r3);
    if (r2) goto label_0x252e2c;
    r5 = [self result];
    r6 = [(id)r5 level];
    if (!r6) goto label_0x252e68;
    goto label_0x252e80;
    r7 = [(id)r4 objectForKeyedSubscript:@"level"];
    r8 = [self result];
    r9 = [(id)r8 minimum];
    r10 = [self result];
    r11 = [(id)r10 maximum];
    if (v8) goto label_0x252f38;
    r12 = [(id)r4 objectForKeyedSubscript:@"level"];
    r13 = [(id)r7 isEqual:r12];
    if (!r13) goto label_0x252f34;
    r14 = [(id)r4 objectForKeyedSubscript:@"minimum"];
    r15 = [(id)r4 objectForKeyedSubscript:@"maximum"];
    goto label_0x252f38;

label_0x252f38: ;
    r16 = [NSMutableDictionary new];
    if (!r7) goto label_0x252f58;
    r17 = [(id)r16 setObject:r7 forKeyedSubscript:@"level"];

label_0x252f58: ;
    if (!0) goto label_0x252f6c;
    r18 = [(id)r16 setObject:0 forKeyedSubscript:@"minimum"];

label_0x252f6c: ;
    if (!0) goto label_0x252f80;
    r19 = [(id)r16 setObject:0 forKeyedSubscript:@"maximum"];
    return r16;

label_0x252e2c: ;
label_0x252e68: ;
label_0x252e80: ;
label_0x252f34: ;
label_0x252f80: ;
    return (id)DYVal();
}

// [0x252f9c..0x2531cc]
- (void)render {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12, r13, r14, r15, r16;
    DYVal r17, r18, r19, r20, r21, r22, r23, r24;
    DYVal local_0x38, local_0x60, local_0xa0;
    DYVal stack_chk_guard, v8;
    r1 = [self result];
    r2 = [(id)r1 libraryRows];
    r3 = [NSMutableArray new];
    r4 = [NSMutableSet new];
    r5 = [((r2 == 0) ? NSArray0__struct : r2) countByEnumeratingWithState:&local_0x60 objects:&local_0xa0 count:16];
    if (!r5) goto label_0x253134;

label_0x253030: ;
    if ((*v8) == @selector(iconOnlyMode)) goto label_0x253044;
    r6 = DY_SDK_CALL(objc_enumerationMutation, ((r2 == 0) ? NSArray0__struct : r2));

label_0x253044: ;
    r7 = [NSDictionary class];
    r8 = DY_SDK_CALL(objc_opt_isKindOfClass, v8[0], r7);
    if (!(r8 & 1)) goto label_0x25311c;
    r9 = [v8[0] objectForKeyedSubscript:@"clubState"];
    r10 = [(id)r9 isEqual:@"joined"];
    if (!r10) goto label_0x253084;
    goto label_0x2530e0;

label_0x253084: ;
    r11 = [v8[0] objectForKeyedSubscript:@"memberState"];
    r12 = [(id)r11 isEqual:@"member"];
    if (!r12) goto label_0x253118;

label_0x2530e0: ;
    r13 = hook_or_fn_0x242f7c(v8[0]);
    r14 = [(id)r13 length];
    if (!r14) goto label_0x253114;
    r15 = [(id)r4 containsObject:r13];
    if ((r15 & 1)) goto label_0x253114;
    r16 = [(id)r4 addObject:r13];
    r17 = [(id)r3 addObject:v8[0]];
    if ((0 + 1) < r5) goto label_0x253038;
    r18 = [((r2 == 0) ? NSArray0__struct : r2) countByEnumeratingWithState:&local_0x60 objects:&local_0xa0 count:16];
    if (r18) goto label_0x253030;
    r19 = [(id)r3 sortUsingComparator:__global_block_0x2430a8];
    r20 = [(id)r3 copy];
    r21 = [self setVisibleRelations:r20];
    r22 = [self updateQueryControls];
    r23 = [self isViewLoaded];
    if (!r23) goto label_0x2531b8;
    r24 = [UIView performWithoutAnimation:&local_0x38];
    if ((*stack_chk_guard) != &hook_or_fn_0x254d28) goto label_0x2531c8;
    return;

label_0x2531c8: ;

label_0x253038: ;
label_0x253114: ;
label_0x253118: ;
label_0x25311c: ;
label_0x253134: ;
label_0x2531b8: ;
    return;
}

// [0x2531cc..0x2531d0]
- (NSInteger)numberOfSectionsInTableView:(id)numberOfSectionsInTableView {
    return 4;
}

// [0x2531d0..0x253230]
- (NSInteger)tableView:(id)tableView numberOfRowsInSection:(NSInteger)numberOfRowsInSection {
    DYVal r1, r2;
    if (numberOfRowsInSection == 2) goto label_0x253200;
    goto label_0x253220;

label_0x253200: ;
    r1 = [self visibleRelations];
    r2 = [(id)r1 count];
    return ((r2 hi 1) ? r2 : (0 + 1));

label_0x253220: ;
    return (NSInteger)DYVal();
}

// [0x253230..0x253238]
- (double)tableView:(id)tableView heightForHeaderInSection:(NSInteger)heightForHeaderInSection {
    return 28;
}

// [0x253238..0x2533fc]
- (id)tableView:(id)tableView viewForHeaderInSection:(NSInteger)viewForHeaderInSection {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12, r13, r14, r15, r16;
    DYVal r17, r18, r19, r20, r21;
    DYVal local_0x20;
    DYVal stack_chk_guard;
    r1 = [UIView new];
    r2 = [[UILabel alloc] init];
    r3 = [@[@"当前用户", @"查询范围", @"灯牌与会员", @"汇总与操作"] objectAtIndexedSubscript:viewForHeaderInSection];
    r4 = [(id)r2 setText:r3];
    r5 = [UIFont systemFontOfSize:r3 weight:viewForHeaderInSection];
    r6 = [(id)r2 setFont:r5];
    r7 = [DAITheme secondaryText];
    r8 = [(id)r2 setTextColor:r7];
    r9 = [(id)r2 setTranslatesAutoresizingMaskIntoConstraints:0];
    r10 = [(id)r1 addSubview:r2];
    r11 = [(id)r2 leadingAnchor];
    r12 = [(id)r1 leadingAnchor];
    r13 = [(id)r11 constraintEqualToAnchor:r12 constant:viewForHeaderInSection];
    r14 = [(id)r2 trailingAnchor];
    r15 = [(id)r1 trailingAnchor];
    r16 = [(id)r14 constraintEqualToAnchor:r15 constant:viewForHeaderInSection];
    r17 = [(id)r2 bottomAnchor];
    r18 = [(id)r1 bottomAnchor];
    r19 = [(id)r17 constraintEqualToAnchor:r18 constant:viewForHeaderInSection];
    r20 = [NSArray arrayWithObjects:&local_0x20 count:3];
    r21 = [NSLayoutConstraint activateConstraints:r20];
    if ((*stack_chk_guard) != (*stack_chk_guard)) goto label_0x2533f8;
    return r1;

label_0x2533f8: ;
    return (id)DYVal();
}

// [0x2533fc..0x253914]
- (id)tableView:(id)tableView cellForRowAtIndexPath:(id)cellForRowAtIndexPath {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12, r13, r14, r15, r16;
    DYVal r17, r18, r19, r20, r21, r22, r23, r24, r25, r26, r27, r28, r29, r30, r31, r32;
    DYVal r33, r34, r35, r36, r37, r38, r39, r40, r41, r42, r43, r44, r45, r46, r47, r48;
    DYVal r49, r50, r51;
    r1 = [self result];
    r2 = [(id)r1 person];
    if (!r2) goto label_0x25344c;
    goto label_0x253460;

label_0x25344c: ;
    r3 = [self person];
    r4 = [cellForRowAtIndexPath section];
    if (!r4) goto label_0x2534ac;
    r5 = [cellForRowAtIndexPath section];
    if (r5 != 1) goto label_0x253514;
    r6 = [cellForRowAtIndexPath row];
    if (!r6) goto label_0x253610;

label_0x253498: ;
    r7 = hook_or_fn_0x316648();
    goto label_0x2538fc;
    r8 = [cellForRowAtIndexPath row];
    if (!r8) goto label_0x2535ac;
    r9 = [cellForRowAtIndexPath row];
    if (r9 != 1) goto label_0x253650;
    r10 = [self displayGrade];
    r11 = [(id)r10 objectForKeyedSubscript:@"level"];
    if (!r11) goto label_0x253768;
    r12 = [NSString stringWithFormat:@"Lv.%@"];
    goto label_0x253770;
    r13 = [cellForRowAtIndexPath section];
    if (r13 != 2) goto label_0x253584;
    r14 = [(id)r10 visibleRelations];
    r15 = [(id)r14 count];
    if (!r15) goto label_0x253688;
    r16 = [tableView dequeueReusableCellWithIdentifier:@"relation" forIndexPath:cellForRowAtIndexPath];
    r17 = [(id)r10 visibleRelations];
    r18 = [cellForRowAtIndexPath row];
    r19 = [(id)r17 objectAtIndexedSubscript:r18];
    r20 = [(id)r16 configureRelation:r19];
    goto label_0x25387c;
    r21 = [cellForRowAtIndexPath row];
    if (!r21) goto label_0x2536c4;
    r22 = [cellForRowAtIndexPath row];
    if (r22 != 1) goto label_0x253750;
    goto label_0x253494;

label_0x2535ac: ;
    r23 = [(id)r3 objectForKeyedSubscript:@"handle"];
    r24 = [(id)r23 length];
    if (!r24) goto label_0x253710;
    r25 = [(id)r3 objectForKeyedSubscript:@"handle"];
    r26 = [NSString stringWithFormat:@"抖音号：%@"];
    goto label_0x253714;

label_0x253610: ;
    r27 = [(id)r23 anchor];
    if (!r27) goto label_0x253884;
    r28 = [(id)r23 anchor];
    r29 = hook_or_fn_0x23efbc(r28);
    goto label_0x25388c;
    r30 = [(id)r3 objectForKeyedSubscript:@"signature"];
    r31 = [(id)r30 length];
    if (!r31) goto label_0x2538c0;
    r32 = [(id)r3 objectForKeyedSubscript:@"signature"];
    goto label_0x2538c8;
    r33 = [(id)r30 busy];
    r34 = hook_or_fn_0x316648(((r33 != 0) ? @"正在核对灯牌与会员…" : @"暂未查到灯牌或会员"), 0, @"star.circle", 0);
    r35 = [(id)r34 setSelectionStyle:0];
    goto label_0x2538fc;
    r36 = [(id)r30 busy];
    r37 = [(id)r30 summaryText];
    r38 = hook_or_fn_0x316648(((r36 != 0) ? @"查询进行中" : @"查询汇总"), r37, @"checklist", 0);
    goto label_0x2538b4;

label_0x253710: ;
    r39 = hook_or_fn_0x23efbc(r3);
    r40 = hook_or_fn_0x316648(r39, 0, @"person.crop.circle", 0);
    goto label_0x2538f4;

label_0x253750: ;
    goto label_0x253498;

label_0x253768: ;

label_0x253770: ;
    r41 = [(id)r39 objectForKeyedSubscript:@"minimum"];
    r42 = [(id)r39 objectForKeyedSubscript:@"maximum"];
    r43 = hook_or_fn_0x23fcac(r41, r42, @"maximum");
    r44 = [(id)r43 stringByReplacingOccurrencesOfString:@"等级钻石区间\n" withString:@""];
    r45 = [(id)r44 stringByReplacingOccurrencesOfString:@"\n非实际消费金额" withString:@""];
    r46 = [(id)r45 stringByReplacingOccurrencesOfString:@"\n" withString:@" · "];
    r47 = [NSString stringWithFormat:@"消费等级 %@"];
    r48 = [(id)r46 length];
    r49 = hook_or_fn_0x316648(r47, ((r48 == 0) ? 0 : r46), @"diamond", 0);
    goto label_0x2538b8;

label_0x253884: ;
    r50 = hook_or_fn_0x316ab8(@"查询范围", @"全部主播", @"person.3.fill", 1);

label_0x2538b4: ;

label_0x2538b8: ;
    goto label_0x2538f8;

label_0x2538c0: ;
    r51 = hook_or_fn_0x316648(@"个人简介", @"暂无简介", @"text.alignleft", 0);

label_0x2538f4: ;

label_0x2538f8: ;
    return r51;

label_0x253460: ;
label_0x253494: ;
label_0x2534ac: ;
label_0x253514: ;
label_0x253584: ;
label_0x253650: ;
label_0x253688: ;
label_0x2536c4: ;
label_0x253714: ;
label_0x25387c: ;
label_0x25388c: ;
label_0x2538c8: ;
label_0x2538fc: ;
    return (id)DYVal();
}

// [0x253914..0x253d60]
- (void)tableView:(id)tableView didSelectRowAtIndexPath:(id)didSelectRowAtIndexPath {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12, r13, r14, r15, r16;
    DYVal r17, r18, r19, r20, r21, r22, r23, r24, r25, r26, r27, r28, r29, r30, r31, r32;
    DYVal r33, r34, r35, r36, r37, r38, r39, r40, r41, r42, r43, r44, r45, r46, r47, r48;
    DYVal r49, r50, r51, r52, r53, r54, r55, r56;
    DYVal local_0x40, local_0x80;
    DYVal stack_chk_guard, v30, v8;
    r1 = [tableView deselectRowAtIndexPath:didSelectRowAtIndexPath animated:1];
    r2 = [self current];
    if (!r2) goto label_0x253d48;
    r3 = [didSelectRowAtIndexPath section];
    if (r3) goto label_0x253a0c;
    r4 = [didSelectRowAtIndexPath row];
    if (r4 != 2) goto label_0x253a0c;
    r5 = [self result];
    r6 = [(id)r5 person];
    r7 = [(id)r6 objectForKeyedSubscript:@"signature"];
    r8 = [(id)r7 length];
    if (!r8) goto label_0x253d48;
    r9 = [self result];
    r10 = [(id)r9 person];
    r11 = [(id)r10 objectForKeyedSubscript:@"signature"];
    r12 = [UIPasteboard generalPasteboard];
    r13 = [(id)r12 setString:r11];
    r14 = hook_or_fn_0x192874(@"个人简介已复制", v30, r11, 1);
    goto label_0x253d48;
    r15 = [didSelectRowAtIndexPath section];
    if (r15 != 1) goto label_0x253a20;
    r16 = [didSelectRowAtIndexPath row];
    if (!r16) goto label_0x253d38;
    r17 = [didSelectRowAtIndexPath section];
    if (r17 != 1) goto label_0x253a54;
    r18 = [didSelectRowAtIndexPath row];
    if (r18 != 1) goto label_0x253a54;
    r19 = hook_or_fn_0x23d290(r18, v30, r11, 1);
    r20 = hook_or_fn_0x1912a8(r9, r19, r11, 1);
    goto label_0x253d48;
    r21 = [didSelectRowAtIndexPath section];
    if (r21 != 3) goto label_0x253a78;
    r22 = [didSelectRowAtIndexPath row];
    if (r22 != 1) goto label_0x253a78;
    r23 = [(id)r9 showHistory];
    goto label_0x253d48;
    r24 = [didSelectRowAtIndexPath section];
    if (r24 != 3) goto label_0x253d48;
    r25 = [didSelectRowAtIndexPath row];
    if (r25 != 2) goto label_0x253d48;
    r26 = [(id)r9 result];
    if (!r26) goto label_0x253d48;
    r27 = [(id)r9 result];
    r28 = [(id)r27 person];
    r29 = hook_or_fn_0x23efbc(r28, r19, r11, 1);
    r30 = [NSMutableArray arrayWithObject:r29];
    r31 = [(id)r9 displayGrade];
    r32 = [(id)r31 objectForKeyedSubscript:@"level"];
    if (!r32) goto label_0x253bc8;
    r33 = [(id)r31 objectForKeyedSubscript:@"level"];
    r34 = [(id)r31 objectForKeyedSubscript:@"minimum"];
    r35 = [(id)r31 objectForKeyedSubscript:@"maximum"];
    r36 = hook_or_fn_0x23fcac(r34, r35, @"maximum", 1);
    r37 = [NSString stringWithFormat:@"消费等级 Lv.%@\n%@"];
    r38 = [(id)r30 addObject:r37];

label_0x253bc8: ;
    r39 = [(id)r9 visibleRelations];
    r40 = [(id)r39 countByEnumeratingWithState:&local_0x40 objects:&local_0x80 count:16];
    if (!r40) goto label_0x253cbc;

label_0x253bfc: ;
    if ((*v8) == (*v8)) goto label_0x253c0c;
    r41 = DY_SDK_CALL(objc_enumerationMutation, r39);

label_0x253c0c: ;
    r42 = [v8[0] objectForKeyedSubscript:@"entry"];
    r43 = hook_or_fn_0x23efbc(r42, @"entry");
    r44 = hook_or_fn_0x24341c(v8[0], @"entry");
    r45 = hook_or_fn_0x2435e0(v8[0], @"entry");
    r46 = [NSString stringWithFormat:@"%@\n%@\n%@"];
    r47 = [(id)r30 addObject:r46];
    if ((0 + 1) < r40) goto label_0x253c00;
    r48 = [(id)r39 countByEnumeratingWithState:&local_0x40 objects:&local_0x80 count:16];
    if (r48) goto label_0x253bfc;
    r49 = [(id)r39 summaryText];
    r50 = [(id)r30 addObject:r49];
    r51 = [(id)r30 componentsJoinedByString:@"\n\n"];
    r52 = [UIPasteboard generalPasteboard];
    r53 = [(id)r52 setString:r51];
    r54 = hook_or_fn_0x192874(@"查询结果已复制", r51, &local_0x80);
    goto label_0x253d48;
    r55 = [(id)r52 busy];
    if ((r55 & 1)) goto label_0x253d48;
    r56 = [(id)r52 selectAnchor];
    if ((*stack_chk_guard) != @selector(iconOnlyMode)) goto label_0x253d5c;
    return;

label_0x253d5c: ;

label_0x253a0c: ;
label_0x253a20: ;
label_0x253a54: ;
label_0x253a78: ;
label_0x253c00: ;
label_0x253cbc: ;
label_0x253d38: ;
label_0x253d48: ;
    return;
}

// [0x253d60..0x253fcc]
- (void)showHistory {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12, r13, r14, r15, r16;
    DYVal r17, r18, r19, r20;
    DYVal local_0x20, local_0x50, local_0x98, local_0xa0;
    DYVal stack_chk_guard, v8;
    r1 = [self person];
    r2 = [DY778FansQuerySession historyForPerson:r1];
    r3 = [(id)r2 count];
    if (!r3) goto label_0x253f6c;
    r4 = [NSMutableArray array];
    *&local_0x98 = /* weak */ self;
    r5 = [(id)r2 countByEnumeratingWithState:&local_0x50 objects:&local_0xa0 count:16];
    if (!r5) goto label_0x253f14;

label_0x253df0: ;
    if ((*v8) == @selector(iconOnlyMode)) goto label_0x253e00;
    r6 = DY_SDK_CALL(objc_enumerationMutation, r2);

label_0x253e00: ;
    r7 = [v8[0] objectForKeyedSubscript:@"started"];
    r8 = hook_or_fn_0x245550(r7, @"started");
    r9 = [v8[0] objectForKeyedSubscript:@"complete"];
    r10 = [(id)r9 boolValue];
    r11 = [NSString stringWithFormat:@"%@ · %@"];
    r12 = [DAIInsDialogAction actionWithTitle:r11 style:1 handler:&local_0x20];
    r13 = [(id)r4 addObject:r12];
    r14 = [(id)r4 count];
    if (!((r14 < 12) & 1)) goto label_0x253f14;
    if ((0 + 1) < r5) goto label_0x253df4;
    r15 = [(id)r2 countByEnumeratingWithState:&local_0x50 objects:&local_0xa0 count:16];
    if (r15) goto label_0x253df0;
    r16 = [DAIInsDialogAction actionWithTitle:@"取消" style:3 handler:0];
    r17 = [(id)r4 addObject:r16];
    r18 = [DAITheme presentInsActionsDialogFromViewController:self symbolName:@"clock.arrow.circlepath" title:@"历史查询记录" message:0 actions:r4];
    goto label_0x253f78;

label_0x253f6c: ;
    r19 = hook_or_fn_0x192488(@"暂无历史查询记录");
    if ((*stack_chk_guard) != v8) goto label_0x253f8c;
    return;

label_0x253f8c: ;
    goto label_0x253fb8;
    goto label_0x253fb8;
    goto label_0x253fb8;
    goto label_0x253fb8;
    goto label_0x253fbc;
    goto label_0x253fbc;

label_0x253fb8: ;
    goto label_0x253fc8;
    r20 = __Unwind_Resume(&local_0x98);

label_0x253df4: ;
label_0x253f14: ;
label_0x253f78: ;
label_0x253fbc: ;
label_0x253fc8: ;
    return;
}

// [0x253fcc..0x254018]
- (id)anchorKey {
    DYVal r1, r2;
    r1 = [self account];
    r2 = [@"fans.anchors." stringByAppendingString:((r1 == 0) ? @"" : r1)];
    return r2;
}

// [0x254018..0x25416c]
- (void)useAnchor:(id)useAnchor {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12, r13, r14, r15, r16;
    DYVal r17, r18, r19, r20;
    DYVal local_0x0, local_0x40;
    DYVal stack_chk_guard, v8;
    r1 = [self current];
    if (!useAnchor) goto label_0x254154;
    if (!r1) goto label_0x254154;
    r2 = [self setAnchor:useAnchor];
    r3 = NSUserDefaults.standardUserDefaults;
    r4 = [self anchorKey];
    r5 = [(id)r3 objectForKey:r4];
    r6 = [NSMutableArray arrayWithObject:useAnchor];
    r7 = [NSArray class];
    r8 = DY_SDK_CALL(objc_opt_isKindOfClass, r5, r7, useAnchor);
    if (!(r8 & 1)) goto label_0x254114;
    r9 = [(id)r5 countByEnumeratingWithState:&local_0x0 objects:&local_0x40 count:16];
    if (!r9) goto label_0x254110;

label_0x2540bc: ;
    if ((*v8) == @selector(iconOnlyMode)) goto label_0x2540cc;
    r10 = DY_SDK_CALL(objc_enumerationMutation, r5);
    r11 = [NSDictionary class];
    r12 = DY_SDK_CALL(objc_opt_isKindOfClass, (*v8)[0], r11);
    if (!(r12 & 1)) goto label_0x2540fc;
    r13 = hook_or_fn_0x23ea8c(useAnchor, (*v8)[0]);
    if ((r13 & 1)) goto label_0x2540fc;
    r14 = [(id)r6 count];
    if (r14 hi 7) goto label_0x2540fc;
    r15 = [(id)r6 addObject:(*v8)[0]];
    if ((0 + 1) < r9) goto label_0x2540c0;
    r16 = [(id)r5 countByEnumeratingWithState:&local_0x0 objects:&local_0x40 count:16];
    if (r16) goto label_0x2540bc;

label_0x254114: ;
    r17 = NSUserDefaults.standardUserDefaults;
    r18 = [self anchorKey];
    r19 = [(id)r17 setObject:r6 forKey:r18];
    r20 = [self query];
    if ((*stack_chk_guard) != v8) goto label_0x254168;
    return;

label_0x254168: ;

label_0x2540c0: ;
label_0x2540cc: ;
label_0x2540fc: ;
label_0x254110: ;
label_0x254154: ;
    return;
}

// [0x25416c..0x2544e0]
- (void)selectAnchor {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12, r13, r14, r15, r16;
    DYVal r17, r18, r19, r20, r21, r22, r23, r24, r25, r26, r27, r28;
    DYVal local_0x18, local_0x40, local_0x70, local_0xb0, local_0xd8, local_0xe0;
    DYVal cond, stack_chk_guard, v6, v8;
    r1 = NSUserDefaults.standardUserDefaults;
    r2 = [self anchorKey];
    r3 = [(id)r1 objectForKey:r2];
    r4 = [NSArray class];
    r5 = DY_SDK_CALL(objc_opt_isKindOfClass, r3, r4, r2);
    r6 = [NSMutableArray array];
    *&local_0xd8 = /* weak */ self;
    r7 = [self anchor];
    r8 = [DAIInsDialogAction actionWithTitle:@"主播库全部主播" style:(r7 != 0) handler:&local_0xb0];
    r9 = [(id)r8 addObject:r8];
    r10 = [((cond != 0) ? r3 : NSArray0__struct) countByEnumeratingWithState:&local_0x70 objects:&local_0xe0 count:16];
    if (!r10) goto label_0x2543b4;

label_0x25429c: ;
    if ((*v8) == (*&local_0xb0)) goto label_0x2542ac;
    r11 = DY_SDK_CALL(objc_enumerationMutation, ((cond != 0) ? r3 : NSArray0__struct));

label_0x2542ac: ;
    r12 = [NSDictionary class];
    r13 = DY_SDK_CALL(objc_opt_isKindOfClass, v8[0], r12);
    if (!(r13 & 1)) goto label_0x254398;
    r14 = [v8[0] objectForKeyedSubscript:@"uid"];
    r15 = hook_or_fn_0x246c80(r14, r12, @"uid");
    if (!r15) goto label_0x254398;
    r16 = [(id)r14 anchor];
    if (!r16) goto label_0x254324;
    r17 = [(id)r16 anchor];
    r18 = hook_or_fn_0x23ea8c(r17, v8[0], @"uid");
    goto label_0x254328;

label_0x254324: ;
    r19 = hook_or_fn_0x23efbc(v8[0]);
    r20 = [DAIInsDialogAction actionWithTitle:r19 style:1 handler:&local_0x40];
    r21 = [(id)r20 addObject:r20];
    if ((0 + 1) < r10) goto label_0x2542a0;
    r22 = [((cond != 0) ? r3 : NSArray0__struct) countByEnumeratingWithState:&local_0x70 objects:&local_0xe0 count:16];
    if (r22) goto label_0x25429c;
    r23 = [DAIInsDialogAction actionWithTitle:@"通过抖音号选择主播" style:1 handler:&local_0x18];
    r24 = [(id)r23 addObject:r23];
    r25 = [DAIInsDialogAction actionWithTitle:@"取消" style:3 handler:0];
    r26 = [(id)r25 addObject:r25];
    r27 = [DAITheme presentInsActionsDialogFromViewController:r25 symbolName:@"person.3.fill" title:@"选择查询主播" message:0 actions:v6];
    if ((*stack_chk_guard) != &local_0xb0) goto label_0x254480;
    return;

label_0x254480: ;
    goto label_0x2544c8;
    goto label_0x2544d0;
    goto label_0x2544cc;
    goto label_0x2544d0;
    goto label_0x2544cc;
    goto label_0x2544c8;
    goto label_0x2544cc;
    goto label_0x2544c8;

label_0x2544c8: ;
    goto label_0x2544dc;
    r28 = __Unwind_Resume(&local_0xd8);

label_0x2542a0: ;
label_0x254328: ;
label_0x254398: ;
label_0x2543b4: ;
label_0x2544cc: ;
label_0x2544d0: ;
label_0x2544dc: ;
    return;
}

// [0x2544e0..0x254594]
- (void)enterAnchor {
    DYVal r1, r2;
    DYVal v10, v11, v29;
    *(v29 - 0x28) = /* weak */ self;
    r1 = [DAITheme presentInsInputDialogFromViewController:self symbolName:@"magnifyingglass" title:@"选择主播" message:@"输入主播的完整抖音号" initialText:@"" placeholder:@"主播抖音号" confirmTitle:@"取消" cancelTitle:@"查询" onConfirm:v10 onCancel:v11];
    return;
    r2 = __Unwind_Resume((v29 - 0x28), (v29 - 0x28), self, @"magnifyingglass");
    return;
}

// [0x254594..0x25478c]
- (void)chooseCandidate:(id)chooseCandidate {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12, r13, r14;
    DYVal local_0x20, local_0x50, local_0x98, local_0xa0;
    DYVal stack_chk_guard, v8;
    r1 = [self current];
    if (!r1) goto label_0x254744;
    r2 = [NSMutableArray array];
    *&local_0x98 = /* weak */ self;
    r3 = [chooseCandidate countByEnumeratingWithState:&local_0x50 objects:&local_0xa0 count:16];
    if (!r3) goto label_0x2546ec;

label_0x254608: ;
    if ((*v8) == @selector(iconOnlyMode)) goto label_0x254618;
    r4 = DY_SDK_CALL(objc_enumerationMutation, chooseCandidate);
    r5 = hook_or_fn_0x23efbc((*v8)[0]);
    r6 = [(*v8)[0] objectForKeyedSubscript:@"handle"];
    r7 = [NSString stringWithFormat:@"%@ · %@"];
    r8 = [DAIInsDialogAction actionWithTitle:r7 style:1 handler:&local_0x20];
    r9 = [(id)r2 addObject:r8];
    if ((0 + 1) < r3) goto label_0x25460c;
    r10 = [chooseCandidate countByEnumeratingWithState:&local_0x50 objects:&local_0xa0 count:16];
    if (r10) goto label_0x254608;
    r11 = [DAIInsDialogAction actionWithTitle:@"取消" style:3 handler:0];
    r12 = [(id)r2 addObject:r11];
    r13 = [DAITheme presentInsActionsDialogFromViewController:self symbolName:@"person.crop.circle.badge.checkmark" title:@"核对主播身份" message:0 actions:r2];
    if ((*stack_chk_guard) != @selector(iconOnlyMode)) goto label_0x254758;
    return;

label_0x254758: ;
    goto label_0x254778;
    goto label_0x254778;
    goto label_0x254778;
    goto label_0x254778;
    goto label_0x25477c;

label_0x254778: ;
    goto label_0x254788;
    r14 = __Unwind_Resume(&local_0x98);

label_0x25460c: ;
label_0x254618: ;
label_0x2546ec: ;
label_0x254744: ;
label_0x25477c: ;
label_0x254788: ;
    return;
}

// [0x25478c..0x254798]
- (id)person {
    return self->_person;
}

// [0x254798..0x2547a4]
- (void)setPerson:(id)person {
    self->_person = person;
    return;
}

// [0x2547a4..0x2547b0]
- (id)anchor {
    return self->_anchor;
}

// [0x2547b0..0x2547bc]
- (void)setAnchor:(id)anchor {
    self->_anchor = anchor;
    return;
}

// [0x2547bc..0x2547c8]
- (id)account {
    return self->_account;
}

// [0x2547c8..0x2547d4]
- (void)setAccount:(id)account {
    self->_account = account;
    return;
}

// [0x2547d4..0x2547e0]
- (id)status {
    return self->_status;
}

// [0x2547e0..0x2547ec]
- (void)setStatus:(id)status {
    self->_status = status;
    return;
}

// [0x2547ec..0x2547f8]
- (id)result {
    return self->_result;
}

// [0x2547f8..0x254824]
- (void)setResult:(id)result {
    self->_result = result;
    return;
}

// [0x254824..0x254830]
- (id)service {
    return self->_service;
}

// [0x254830..0x25485c]
- (void)setService:(id)service {
    self->_service = service;
    return;
}

// [0x25485c..0x254868]
- (id)session {
    return self->_session;
}

// [0x254868..0x254894]
- (void)setSession:(id)session {
    self->_session = session;
    return;
}

// [0x254894..0x2548a0]
- (id)visibleRelations {
    return self->_visibleRelations;
}

// [0x2548a0..0x2548ac]
- (void)setVisibleRelations:(id)visibleRelations {
    self->_visibleRelations = visibleRelations;
    return;
}

// [0x2548ac..0x2548b8]
- (id)librarySnapshot {
    return self->_librarySnapshot;
}

// [0x2548b8..0x2548c4]
- (void)setLibrarySnapshot:(id)librarySnapshot {
    self->_librarySnapshot = librarySnapshot;
    return;
}

// [0x2548c4..0x2548d0]
- (id)actionPill {
    return self->_actionPill;
}

// [0x2548d0..0x2548fc]
- (void)setActionPill:(id)actionPill {
    self->_actionPill = actionPill;
    return;
}

// [0x2548fc..0x254908]
- (BOOL)busy {
    return self->_busy;
}

// [0x254908..0x254914]
- (void)setBusy:(BOOL)busy {
    self->_busy = busy;
    return;
}

// [0x254914..0x254920]
- (BOOL)renderPending {
    return self->_renderPending;
}

// [0x254920..0x25492c]
- (void)setRenderPending:(BOOL)renderPending {
    self->_renderPending = renderPending;
    return;
}

// [0x25492c..0x254938]
- (BOOL)invalidated {
    return self->_invalidated;
}

// [0x254938..0x254944]
- (void)setInvalidated:(BOOL)invalidated {
    self->_invalidated = invalidated;
    return;
}

// [0x254944..0x254950]
- (BOOL)needsLibraryRefresh {
    return self->_needsLibraryRefresh;
}

// [0x254950..0x25495c]
- (void)setNeedsLibraryRefresh:(BOOL)needsLibraryRefresh {
    self->_needsLibraryRefresh = needsLibraryRefresh;
    return;
}

// [0x25495c..0x254968]
- (BOOL)appeared {
    return self->_appeared;
}

// [0x254968..0x254974]
- (void)setAppeared:(BOOL)appeared {
    self->_appeared = appeared;
    return;
}

// [0x254974..0x254980]
- (NSUInteger)generation {
    return self->_generation;
}

// [0x254980..0x25498c]
- (void)setGeneration:(NSUInteger)generation {
    self->_generation = generation;
    return;
}

// [0x25498c..0x254998]
- (NSUInteger)accountGeneration {
    return self->_accountGeneration;
}

// [0x254998..0x2549a4]
- (void)setAccountGeneration:(NSUInteger)accountGeneration {
    self->_accountGeneration = accountGeneration;
    return;
}

// [0x2549a4..0x2549f0]
- (void).cxx_destruct {
    // Compiler-synthesized ARC ivar destructor (.cxx_destruct)
    return;
}

@end
