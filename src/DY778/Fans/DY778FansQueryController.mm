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
    r1 = DYMsg(arg0[0x20], @selector(terminal));
    if (!r1) goto label_0x24f080;
    r2 = DYMsg(arg0[0x20], @selector(generation));
    if (r2 != arg0[0x40]) goto label_0x24f080;
    return DYMsg(r1, @selector(searchLibraryHandle:cursor:page:completion:), arg2, arg3, (arg0[0x48] + 1), v5);

label_0x24f080: ;
    return v0;
}

// [0x24f088..0x24f128] // Refs: NSNumber, NSScanner, NSString
DYVal hook_or_fn_0x24f088(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8;
    DYVal local_0x8;
    r1 = DYMsg(objc_getClass("NSNumber"), @selector(class));
    r2 = DYCallSDK(objc_opt_isKindOfClass, arg0, r1, arg2, arg3);
    if (!(r2 & 1)) goto label_0x24f0c0;
    r3 = DYMsg(arg0, @selector(integerValue));
    goto label_0x24f118;
    r4 = DYMsg(objc_getClass("NSString"), @selector(class));
    r5 = DYCallSDK(objc_opt_isKindOfClass, arg0, r4, arg2, arg3);
    if (!(r5 & 1)) goto label_0x24f114;
    r6 = DYMsg(objc_getClass("NSScanner"), @selector(scannerWithString:), arg0);
    r7 = DYMsg(r6, @selector(scanInteger:), &local_0x8);
    if (!r7) goto label_0x24f10c;
    r8 = DYMsg(r6, @selector(isAtEnd));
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
    r1 = DYMsg(objc_getClass("NSString"), @selector(class));
    r2 = DYCallSDK(objc_opt_isKindOfClass, arg0, r1, arg2, arg3);
    if (!(r2 & 1)) goto label_0x24f1b4;
    r3 = DYMsg(arg0, @selector(lowercaseString));
    r4 = DYMsg(@[@"too many requests", @"rate limit", @"rate_limit", @"risk control", @"risk_control", @"操作频繁", @"操作过于频繁", @"请求频繁", @"请求过于频繁", @"搜索频繁", @"搜索过于频繁", @"访问频繁", /* +5 more */], @selector(countByEnumeratingWithState:objects:count:), &local_0x0, &local_0x48, 16);
    if (!r4) goto label_0x24f1ac;

label_0x24f17c: ;
    if ((*DYVal(v8)) == @selector(iconOnlyMode)) goto label_0x24f18c;
    r5 = DYCallSDK(objc_enumerationMutation, @[@"too many requests", @"rate limit", @"rate_limit", @"risk control", @"risk_control", @"操作频繁", @"操作过于频繁", @"请求频繁", @"请求过于频繁", @"搜索频繁", @"搜索过于频繁", @"访问频繁", /* +5 more */]);
    r6 = DYMsg(r3, @selector(containsString:), (*DYVal(v8))[0]);
    if ((r6 & 1)) goto label_0x24f1bc;
    if ((0 + 1) < r4) goto label_0x24f180;
    r7 = DYMsg(@[@"too many requests", @"rate limit", @"rate_limit", @"risk control", @"risk_control", @"操作频繁", @"操作过于频繁", @"请求频繁", @"请求过于频繁", @"搜索频繁", @"搜索过于频繁", @"访问频繁", /* +5 more */], @selector(countByEnumeratingWithState:objects:count:), &local_0x0, &local_0x48, 16);
    if (r7) goto label_0x24f17c;

label_0x24f1ac: ;
    goto label_0x24f1c0;

label_0x24f1b4: ;
    goto label_0x24f1c4;

label_0x24f1bc: ;
    if (stack_chk_guard != v8) goto label_0x24f1dc;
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
    r1 = DYMsg(objc_getClass("NSError"), @selector(class));
    r2 = DYCallSDK(objc_opt_isKindOfClass, arg2, r1, arg2, arg3);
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
    r2 = DYMsg(arg0[0x20], @selector(stopSearchForError:completion:), r1, arg0[0x38]);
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
    r4 = DYMsg(r3, @selector(objectForKeyedSubscript:), @"profile");
    r5 = DYMsg(r4, @selector(objectForKeyedSubscript:), @"uid");
    r6 = hook_or_fn_0x246c80(r5, @"uid");
    if (!r6) goto label_0x24f334;
    r7 = DYMsg(r5, @selector(loadLibraryProfile:handle:completion:), r4, v3, arg0[0x38]);
    goto label_0x24f468;

label_0x24f334: ;
    r8 = hook_or_fn_0x30dfd4(arg1);
    r9 = DYMsg(r8, @selector(objectForKeyedSubscript:), @"cursor");
    if (arg0[0x40] > 1) goto label_0x24f430;
    r10 = DYMsg(r8, @selector(objectForKeyedSubscript:), @"more");
    r11 = DYMsg(r10, @selector(boolValue));
    if (!(r11 & 1)) goto label_0x24f42c;
    r12 = DYMsg(r9, @selector(longLongValue));
    r13 = DYMsg(arg0[0x30], @selector(longLongValue));
    if (r12 <= r13) goto label_0x24f430;
    r14 = DYMsg(arg0[0x20], @selector(generation));
    r15 = DYCallSDK(dispatch_time, 0, 0x77359400, @"more");
    r16 = DYCallSDK(dispatch_after, r15, dispatch_main_q, &local_0x10);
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
    r1 = DYMsg(arg0[0x20], @selector(terminal));
    if (!r1) goto label_0x24f4f8;
    r2 = DYMsg(arg0[0x20], @selector(generation));
    if (r2 != arg0[0x48]) goto label_0x24f4f8;
    r3 = DYMsg(r1, @selector(objectForKeyedSubscript:), @"searchID");
    r4 = DYMsg(r1, @selector(searchLibraryRaw:cursor:searchID:page:completion:), r2, arg0[0x48], r3, (arg0[0x50] + 1), arg0[0x40]);
    return r3;

label_0x24f4f8: ;
    return v0;
}

// [0x24f500..0x24f790] // Refs: NSString
DYVal hook_or_fn_0x24f500(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1;
    DYVal local_0x4;
    DYVal stack_chk_guard, v10, v8, v9;
    return ((0x24f530 + (DYVal(0x5c22b8)[(arg0 - 2)] << 2)))(arg0, arg1, arg2, arg3);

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
    r1 = DYMsg(DYMsg(objc_getClass("NSString"), @selector(alloc)), @selector(initWithBytes:length:encoding:), &local_0x4, 30, 4);
    if (stack_chk_guard != @selector(iconOnlyMode)) goto label_0x24f78c;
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
    r3 = hook_or_fn_0x23e2a8(((r2 == 0) ? DYVal(arg1 ) : DYVal(r2)));
    if (!r3) goto label_0x24f884;
    r4 = hook_or_fn_0x23ea8c(arg0[0x30][0x20], r3);
    if (!r4) goto label_0x24f884;
    r5 = DYMsg(r3, @selector(objectForKeyedSubscript:), @"uid");
    r6 = hook_or_fn_0x246c80(r5, r3, @"uid");
    if (!(r6 & 1)) goto label_0x24f884;
    r7 = DYMsg(arg0[0x30][0x28], @selector(length));
    if (!r7) goto label_0x24f8d8;
    r8 = hook_or_fn_0x30f548(arg1, r3, @"uid", &local_0x68);
    goto label_0x24f8e0;

label_0x24f884: ;
    r9 = hook_or_fn_0x246dd8(409, @"主播资料与查询对象不一致。");
    return (arg0[0x30][0x30][0x10])(arg0[0x30][0x30], 0, r9);
    if (0) goto label_0x24f8b8;

label_0x24f8b4: ;
    if (stack_chk_guard != v8) goto label_0x24fa18;
    return arg1;

label_0x24f8d8: ;

label_0x24f8e0: ;
    r10 = DYMsg(arg0[0x30][0x30][0x28], @selector(length));
    if (!r10) goto label_0x24f900;
    if (0) goto label_0x24f900;
    return (arg0[0x30][0x30][0x30][0x10])(arg0[0x30][0x30][0x30], 0, 0);
    goto label_0x24fa10;

label_0x24f900: ;
    r11 = DYMsg(arg0[0x30][0x30][0x20], @selector(mutableCopy));
    r12 = DYMsg(r3, @selector(countByEnumeratingWithState:objects:count:), &local_0x20, &local_0x70, 16);
    if (!r12) goto label_0x24f9a8;

label_0x24f930: ;
    if ((*DYVal(v8)) == (*DYVal(v8))) goto label_0x24f940;
    r13 = DYCallSDK(objc_enumerationMutation, r3);
    r14 = DYMsg(r3, @selector(objectForKeyedSubscript:), (*DYVal(v8))[0]);
    r15 = hook_or_fn_0x246b88(r14, (*DYVal(v8))[0]);
    r16 = DYMsg(r15, @selector(length));
    if (!r16) goto label_0x24f990;
    r17 = DYMsg(r3, @selector(objectForKeyedSubscript:), (*DYVal(v8))[0]);
    r18 = DYMsg(r11, @selector(setObject:forKeyedSubscript:), r17, (*DYVal(v8))[0]);
    if ((0 + 1) < r12) goto label_0x24f934;
    r19 = DYMsg(r3, @selector(countByEnumeratingWithState:objects:count:), &local_0x20, &local_0x70, 16);
    if (r19) goto label_0x24f930;
    r20 = DYMsg(r19, @selector(objectForKeyedSubscript:), @"lookupHandles");
    if (!r20) goto label_0x24f9f4;
    r21 = DYMsg(r19, @selector(objectForKeyedSubscript:), @"lookupHandles");
    r22 = DYMsg(r11, @selector(setObject:forKeyedSubscript:), r21, @"lookupHandles");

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
    r5 = DYMsg(r4, @selector(length));
    if (!r5) goto label_0x24fb18;
    r6 = DYMsg(arg0[0x20], @selector(clubs));
    r7 = DYMsg(r6, @selector(firstObject));
    r8 = DYMsg(r7, @selector(mutableCopy));
    r9 = DYMsg(r8, @selector(setObject:forKeyedSubscript:), r4, @"clubName");
    r10 = DYMsg(objc_getClass("NSArray"), @selector(arrayWithObjects:count:), &local_0x0, 1);
    r11 = DYMsg(arg0[0x20], @selector(setClubs:), r10);

label_0x24fb18: ;
    r12 = DYMsg(v0, @selector(finishLiveResult:anchor:), v2, arg0[0x30]);
    if (stack_chk_guard != stack_chk_guard) goto label_0x24fb38;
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
    r3 = DYMsg(objc_getClass("NSArray"), @selector(class));
    r4 = DYCallSDK(objc_opt_isKindOfClass, r2, r3, arg2, v30);
    if (!(r4 & 1)) goto label_0x250054;
    r5 = DYMsg(objc_getClass("NSMutableArray"), @selector(array));
    r6 = DYMsg(r2, @selector(countByEnumeratingWithState:objects:count:), &local_0xe0, (v29 - 0xe0), 16);
    if (!r6) goto label_0x25007c;

label_0x24fbf8: ;

label_0x24fbfc: ;
    if ((*DYVal(v8)) == @selector(iconOnlyMode)) goto label_0x24fc0c;
    r7 = DYCallSDK(objc_enumerationMutation, r2);

label_0x24fc0c: ;
    if (0 > 0x63) goto label_0x250080;
    r8 = hook_or_fn_0x2466bc(v8[0], @[@"user_info", @"user"]);
    r9 = hook_or_fn_0x23e2a8(((r8 == 0) ? DYVal(v8[0] ) : DYVal(r8)), @[@"user_info", @"user"]);
    if (!r9) goto label_0x24ffd4;
    r10 = DYMsg(r9, @selector(objectForKeyedSubscript:), @"uid");
    if (r10) goto label_0x24fc90;
    r11 = DYMsg(r9, @selector(objectForKeyedSubscript:), @"secUID");
    r12 = DYMsg(r5, @selector(addObject:), r11);
    if (r10) goto label_0x24fc9c;

label_0x24fc9c: ;
    r13 = DYMsg(arg0[0x28], @selector(person));
    r14 = hook_or_fn_0x23ea8c(r13, r9);
    if (!r14) goto label_0x24fcfc;
    r15 = hook_or_fn_0x2466bc(v8[0], @[@"user_fansclub_info", @"user_fans_club_info", @"fans_club"]);
    if (!r15) goto label_0x24fd04;
    goto label_0x24fd2c;
    goto label_0x24ffd4;

label_0x24fd04: ;
    r16 = hook_or_fn_0x2465d8(((r8 == 0) ? DYVal(v8[0] ) : DYVal(r8)), @"fans_club");
    r17 = hook_or_fn_0x2465d8(((r16 == 0) ? DYVal(r15 ) : DYVal(r16)), @"data");
    r18 = DYMsg(objc_getClass("NSDictionary"), @selector(class));
    r19 = DYCallSDK(objc_opt_isKindOfClass, r17, r18);
    if (!(r19 & 1)) goto label_0x24fd6c;
    r20 = DYMsg(objc_getClass("NSDictionary"), @selector(class));
    r21 = DYCallSDK(objc_opt_isKindOfClass, r17, r20);
    if (!(r21 & 1)) goto label_0x24ffcc;
    r22 = DYMsg(r17, @selector(mutableCopy));
    r23 = hook_or_fn_0x2466bc(r17, @[@"anchor_id", @"anchor_uid"]);
    r24 = hook_or_fn_0x246b88(r23, @[@"anchor_id", @"anchor_uid"]);
    r25 = hook_or_fn_0x246c80(r24, @[@"anchor_id", @"anchor_uid"]);
    if (!r25) goto label_0x24fde4;
    r26 = DYMsg(arg0[0x30], @selector(objectForKeyedSubscript:), @"uid");
    r27 = DYMsg(r24, @selector(isEqual:), r26);
    if (!r27) goto label_0x25000c;

label_0x24fde4: ;
    r28 = DYMsg(arg0[0x30], @selector(objectForKeyedSubscript:), @"uid");
    r29 = DYMsg(r5, @selector(setObject:forKeyedSubscript:), r28, @"anchor_id");
    r30 = DYMsg(r5, @selector(objectForKeyedSubscript:), @"club_name");
    r31 = hook_or_fn_0x246b88(r30, @"club_name", @"anchor_id");
    r32 = DYMsg(r31, @selector(length));
    if (r32) goto label_0x24fea8;
    r33 = hook_or_fn_0x2465d8(r30, @"club_info", @"club_name", @"anchor_id");
    r34 = hook_or_fn_0x2466bc(r33, @[@"name", @"club_name"], @"club_name", @"anchor_id");
    r35 = hook_or_fn_0x246b88(r34, @[@"name", @"club_name"], @"club_name", @"anchor_id");
    r36 = DYMsg(r5, @selector(setObject:forKeyedSubscript:), r35, @"club_name");

label_0x24fea8: ;
    r37 = DYMsg(r9, @selector(objectForKeyedSubscript:), @"uid");
    r38 = DYMsg(r9, @selector(objectForKeyedSubscript:), @"secUID");
    r39 = DYMsg(objc_getClass("NSDictionary"), @selector(dictionaryWithObjects:forKeys:count:), &local_0x128, &local_0x120, 1);
    r40 = DYMsg(objc_getClass("NSDictionary"), @selector(dictionaryWithObjects:forKeys:count:), (v29 - 0xf8), &local_0x130, 3);
    r41 = DYMsg(arg0[0x28], @selector(person));
    r42 = DYMsg(objc_getClass("DY778FansResult"), @selector(fromUser:target:anchor:error:), r40, r41, arg0[0x30], 0);
    r43 = DYMsg(r37, @selector(merge:into:), r42, r41);
    r44 = DYMsg(r43, @selector(hasBadge:anchor:), r42, arg0[0x30]);
    if (!r44) goto label_0x24fff4;
    r45 = DYMsg(r44, @selector(completeBadge:anchor:), r42, arg0[0x30]);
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
    r46 = DYMsg(r42, @selector(countByEnumeratingWithState:objects:count:), &local_0xe0, (v29 - 0xe0), 16);
    if (r46) goto label_0x24fbf8;
    goto label_0x250080;
    r47 = DYMsg(r46, @selector(completeBadge:anchor:), &local_0xe0, arg0[0x30]);
    if (stack_chk_guard != arg0) goto label_0x250220;
    return 3;

label_0x25007c: ;
    r48 = DYMsg(r40, @selector(componentsJoinedByString:), @"|");
    r49 = hook_or_fn_0x2466bc(arg0, @[@"has_more", @"hasMore"], @"|");
    r50 = hook_or_fn_0x2466bc(arg0, @[@"next_offset", @"offset", @"cursor"], @"|");
    r51 = hook_or_fn_0x246c08(r50, @[@"next_offset", @"offset", @"cursor"], @"|");
    if (!r51) goto label_0x250100;
    r52 = DYMsg(r51, @selector(unsignedIntegerValue));
    goto label_0x250110;

label_0x250100: ;
    r53 = DYMsg(r42, @selector(count));

label_0x250110: ;
    if (!0) goto label_0x25015c;
    r54 = DYMsg(r42, @selector(count));
    if (!r54) goto label_0x25015c;
    r55 = DYMsg(r48, @selector(isEqual:), arg0[0x38]);
    if ((r55 & 1)) goto label_0x25015c;
    if (!r49) goto label_0x25013c;
    r56 = DYMsg(r49, @selector(boolValue));
    if (!r56) goto label_0x25015c;

label_0x25013c: ;
    if ((r53 + arg0[0x40]) <= arg0[0x40]) goto label_0x25015c;
    if (arg0[0x48] < 2) goto label_0x250188;
    r57 = DYMsg(v0, @selector(completeBadge:anchor:), v2, arg0[0x30]);

label_0x250160: ;
    goto label_0x250058;

label_0x25017c: ;
    goto label_0x25016c;

label_0x250188: ;
    r58 = DYMsg(arg0[0x20], @selector(generation));
    r59 = DYCallSDK(dispatch_time, 0, 0x26be3680);
    r60 = DYCallSDK(dispatch_after, r59, dispatch_main_q, &local_0x88);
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
    r1 = DYMsg(arg0[0x20], @selector(terminal));
    if (!r1) goto label_0x250278;
    r2 = DYMsg(arg0[0x20], @selector(generation));
    if (r2 != arg0[0x40]) goto label_0x250278;
    return DYMsg(r1, @selector(members:anchor:offset:page:previous:), arg2, arg3, v4, (v8 + 1), v6);

label_0x250278: ;
    return v0;
}

// [0x250280..0x250308] // Refs: DY778FansResult
DYVal hook_or_fn_0x250280(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5;
    DYVal v0, v2, v3, v4;
    if (!arg2) goto label_0x2502a4;
    goto label_0x2502c0;
    r1 = DYMsg(objc_getClass("DY778FansResult"), @selector(fromProfileResponse:target:anchor:error:), arg1, arg3, v4, 0);
    r2 = DYMsg(r1, @selector(merge:into:), r1, arg3);
    r3 = DYMsg(r2, @selector(hasStrongBadge:anchor:), r1, arg0[0x28]);
    if ((r3 & 1)) goto label_0x2502f0;
    if (!arg0[0x28]) goto label_0x2502f0;
    r4 = DYMsg(r3, @selector(members:anchor:offset:page:previous:), arg0[0x38], arg0[0x28], 0, 0, @"");
    goto label_0x2502f4;

label_0x2502f0: ;
    r5 = DYMsg(v0, @selector(completeBadge:anchor:), v2, v3);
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
    r1 = DYMsg(objc_getClass("DY778FansResult"), @selector(fromUser:target:anchor:error:), arg1, v3, v4, 0);
    if (r1) goto label_0x250370;
    r2 = DYMsg(objc_getClass("DY778FansResult"), @selector(fromProfileResponse:target:anchor:error:), arg1, v3, v4, 0);
    r3 = DYMsg(r2, @selector(merge:into:), r2, v3);
    if (!arg0[0x28]) goto label_0x2503c8;
    r4 = DYMsg(r3, @selector(hasStrongBadge:anchor:), r2, arg0[0x28]);
    if (!(r4 & 1)) goto label_0x250394;

label_0x250384: ;
    r5 = DYMsg(v0, @selector(completeBadge:anchor:), v2, arg0[0x28]);
    goto label_0x2504e0;

label_0x250394: ;
    if (arg0[0x28]) goto label_0x2503b4;
    r6 = DYMsg(arg0[0x38], @selector(level));
    if (r6) goto label_0x250384;

label_0x2503b4: ;
    if (arg0[0x40] != 1) goto label_0x250420;
    goto label_0x2504d4;

label_0x2503c8: ;
    r7 = DYMsg(arg0[0x30], @selector(partialResult));
    if (!r7) goto label_0x25037c;
    r8 = DYMsg(arg0[0x38], @selector(level));
    if (!r8) goto label_0x25037c;
    r9 = DYMsg(arg0[0x30], @selector(partialResult));
    return (r9[0x10])(r9, arg0[0x38]);
    goto label_0x25037c;

label_0x250420: ;
    r10 = hook_or_fn_0x2568a8();
    if (!r10) goto label_0x2504d4;
    r11 = DYMsg(arg0[0x30], @selector(cardParams:anchor:), arg0[0x20], arg0[0x28]);
    r12 = DYMsg(arg0[0x30], @selector(web:params:reply:), ((arg0[0x28] == 0) ? DYVal(@"user" ) : DYVal(@"card")), r11, &local_0x10);
    goto label_0x2504e0;

label_0x2504d4: ;
    r13 = DYMsg(v0, @selector(nativeCard:anchor:result:), arg0[0x20], v3, v4);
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
    r1 = DYMsg(objc_getClass("DY778FansResult"), @selector(fromProfileResponse:target:anchor:error:), arg1, arg0[0x28], arg0[0x20], 0);
    goto label_0x25057c;
    r2 = hook_or_fn_0x2465d8(arg1, @"data", arg1, arg0[0x28]);
    r3 = DYMsg(r1, @selector(fromUser:target:error:), r2, arg0[0x28], 0);
    r4 = DYMsg(r2, @selector(merge:into:), r3, arg0[0x28]);
    r5 = DYMsg(r4, @selector(hasStrongBadge:anchor:), r3, arg0[0x20]);
    if (!(r5 & 1)) goto label_0x2505a0;

label_0x250590: ;
    r6 = DYMsg(v0, @selector(completeBadge:anchor:), v2, arg0[0x20]);
    goto label_0x2505b4;

label_0x2505a0: ;
    if (!arg0[0x20]) goto label_0x2505c8;

label_0x2505a8: ;
    r7 = DYMsg(v0, @selector(nativeCard:anchor:result:), v2, v3, arg0[0x38]);
    return arg1;

label_0x2505c8: ;
    r8 = DYMsg(arg0[0x38], @selector(level));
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
    r1 = DYMsg(objc_getClass("DY778FansResult"), @selector(class));
    r2 = DYCallSDK(objc_opt_isKindOfClass, arg1, r1, arg2, arg3);
    if (!arg2) goto label_0x25062c;
    if (!arg0[0x20]) goto label_0x25067c;
    goto label_0x250668;

label_0x25062c: ;
    r3 = DYMsg(((cond != 0) ? DYVal(arg1 ) : DYVal(0)), @selector(level));
    if (!r3) goto label_0x25064c;
    r4 = hook_or_fn_0x24c718(((cond != 0) ? DYVal(arg1 ) : DYVal(0)));

label_0x25064c: ;
    if (!arg0[0x20][0x20]) goto label_0x25067c;
    r5 = DYMsg(((cond != 0) ? DYVal(arg1 ) : DYVal(0)), @selector(level));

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
    r1 = DYMsg(arg0[0x20], @selector(fetchLive:anchor:), arg1, 0);
    goto label_0x2506ec;

label_0x2506bc: ;
    if (arg2) goto label_0x2506e0;
    r2 = hook_or_fn_0x246dd8(404, @"未取得用户标识");
    r3 = DYMsg(arg0[0x20], @selector(finish:error:), 0, r2);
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
    r1 = DYMsg(DYCallSDK(NSClassFromString, @"HTSLiveUserAPI"), @selector(new));
    r2 = DYMsg(arg0[0x20], @selector(setNative:), r1);
    r3 = DYMsg(arg0[0x20], @selector(native));
    r4 = hook_or_fn_0x2467a4(r3, @"fetchUserInfoWithParams:tintTags:finished:", "v", "@@@");
    if (!(r4 & 1)) goto label_0x2508cc;
    r5 = DYMsg(r3, @selector(cardParams:anchor:), "v", arg0[0x30]);
    r6 = DYMsg(r5, @selector(mutableCopy));
    r7 = DYMsg(r6, @selector(objectForKeyedSubscript:), @"current_room_id");
    r8 = DYMsg(objc_getClass("NSDictionary"), @selector(dictionaryWithObjects:forKeys:count:), (v29 - 0x68), &local_0x48, 6);
    r9 = DYMsg(r6, @selector(addEntriesFromDictionary:), r8);
    r10 = DYMsg(arg0[0x20], @selector(native));
    r11 = DYMsg(objc_getClass("NSArray"), @selector(arrayWithObjects:count:), &local_0x30, 3);
    r12 = hook_or_fn_0x24683c(r10, @"fetchUserInfoWithParams:tintTags:finished:", r11, 3);
    goto label_0x2508ec;

label_0x2508cc: ;
    r13 = hook_or_fn_0x246dd8(503, @"暂时无法读取资料。");
    return (arg1[0x10])(arg1, 0, r13);

label_0x2508ec: ;
    if (stack_chk_guard != v8) goto label_0x250910;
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
    r1 = DYMsg(objc_getClass("DY778FansResult"), @selector(fromProfileResponse:target:anchor:error:), arg1, arg3, v4, 0);
    r2 = DYMsg(r1, @selector(merge:into:), r1, arg3);
    r3 = DYMsg(r2, @selector(hasStrongBadge:anchor:), r1, arg0[0x28]);
    if (!r3) goto label_0x250984;
    r4 = DYMsg(arg0[0x30], @selector(completeBadge:anchor:), arg0[0x38], arg0[0x28]);
    goto label_0x250994;

label_0x250984: ;
    r5 = DYMsg(v0, @selector(nativeUser:anchor:result:triedWeb:), v2, v3, arg0[0x38], 1);
    return arg1;

label_0x25093c: ;
label_0x250958: ;
label_0x250994: ;
    return (DYVal)DYVal();
}

// [0x2509a8..0x250a08] // Refs: DY778FansWebClient
DYVal hook_or_fn_0x2509a8(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4;
    r1 = DYMsg(objc_getClass("DY778FansWebClient"), @selector(new));
    r2 = DYMsg(arg0[0x20], @selector(setWeb:), r1);
    r3 = DYMsg(arg0[0x20], @selector(web));
    r4 = DYMsg(r3, @selector(get:params:completion:), r1, arg3, arg1);
    return r3;
}

// [0x250a08..0x250a84] // Refs: NSMutableDictionary
DYVal hook_or_fn_0x250a08(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3;
    r1 = hook_or_fn_0x246e74(arg0, arg1, arg2, arg3);
    if (!g_data_0x88e508) goto label_0x250a48;
    r2 = DYMsg(r1, @selector(isEqual:), g_data_0x88e510);
    if ((r2 & 1)) goto label_0x250a6c;
    r3 = DYMsg(objc_getClass("NSMutableDictionary"), @selector(dictionary));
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
    r6 = DYMsg(arg0[0x28][0x20], @selector(mutableCopy));
    r7 = DYMsg(r4, @selector(countByEnumeratingWithState:objects:count:), &local_0x20, &local_0x60, 16);
    if (!r7) goto label_0x250be4;

label_0x250b68: ;
    if ((*DYVal(v8)) == (*DYVal(v8))) goto label_0x250b78;
    r8 = DYCallSDK(objc_enumerationMutation, r4);

label_0x250b78: ;
    r9 = DYMsg(v8[0], @selector(isEqual:), @"uid");
    if ((r9 & 1)) goto label_0x250b98;
    r10 = DYMsg(v8[0], @selector(isEqual:), @"secUID");
    if (!r10) goto label_0x250bb4;
    r11 = DYMsg(r4, @selector(objectForKeyedSubscript:), v8[0]);
    r12 = DYMsg(r11, @selector(length));
    if (!r12) goto label_0x250bd0;
    r13 = DYMsg(r4, @selector(objectForKeyedSubscript:), v8[0]);
    r14 = DYMsg(r6, @selector(setObject:forKeyedSubscript:), r13, v8[0]);
    if ((0 + 1) < r7) goto label_0x250b6c;
    r15 = DYMsg(r4, @selector(countByEnumeratingWithState:objects:count:), &local_0x20, &local_0x60, 16);
    if (r15) goto label_0x250b68;
    r16 = hook_or_fn_0x250a08(r6, &local_0x20, &local_0x60);
    r17 = DYMsg(r16, @selector(count));
    if (r17 < 0xa0) goto label_0x250c0c;
    r18 = DYMsg(r16, @selector(removeAllObjects));

label_0x250c0c: ;
    r19 = DYMsg(objc_getClass("NSDate"), @selector(date));
    r20 = DYMsg(r19, @selector(timeIntervalSince1970));
    r21 = DYMsg(objc_getClass("NSNumber"), @selector(numberWithDouble:), d0);
    r22 = DYMsg(objc_getClass("NSDictionary"), @selector(dictionaryWithObjects:forKeys:count:), (v29 - 0x70), (v29 - 0x80), 2);
    r23 = DYMsg(r6, @selector(objectForKeyedSubscript:), @"uid");
    r24 = hook_or_fn_0x246c80(r23, @"uid", (v29 - 0x80));
    if (!r24) goto label_0x250cb8;
    r25 = DYMsg(r6, @selector(objectForKeyedSubscript:), @"uid");
    r26 = DYMsg(r16, @selector(setObject:forKeyedSubscript:), r22, r25);
    r27 = DYMsg(r6, @selector(objectForKeyedSubscript:), @"secUID");
    r28 = hook_or_fn_0x246ce8(r27, @"secUID", r25);
    if (!r28) goto label_0x250cf8;
    r29 = DYMsg(r6, @selector(objectForKeyedSubscript:), @"secUID");
    r30 = DYMsg(r16, @selector(setObject:forKeyedSubscript:), r22, r29);
    return (arg0[0x28][0x28][0x10])(arg0[0x28][0x28], r6, 0, r29);
    goto label_0x250d40;

label_0x250d14: ;
    r31 = hook_or_fn_0x246dd8(409, @"返回资料与账号不一致，请重新选择。");
    return (r29[0x28][0x10])(r29[0x28], 0, r31);
    if ((0 + 1)) goto label_0x250d44;
    if (stack_chk_guard != r29[0x28][0x10]) goto label_0x250d60;
    return (*DYVal(v8));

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
    r2 = hook_or_fn_0x23e2a8(((r1 == 0) ? DYVal(arg1 ) : DYVal(r1)), @"user", arg2, arg3);
    if (arg2) goto label_0x250dc8;
    r3 = hook_or_fn_0x23ea8c(arg0[0x20], r2, arg2, arg3);
    if (!r3) goto label_0x250dc8;
    return (arg0[0x38][0x10])(arg0[0x38], arg1, 0, arg3);
    goto label_0x250e00;

label_0x250dc8: ;
    r4 = DYMsg(arg0[0x28], @selector(mutableCopy));
    r5 = DYMsg(r4, @selector(setObject:forKeyedSubscript:), @"2", @"publish_video_strategy_type");
    r6 = DYMsg(r5, @selector(web:params:reply:), @"profile", r4, v4);
    return arg1;

label_0x250e00: ;
    return (DYVal)DYVal();
}

// [0x250e10..0x250e14]
DYVal hook_or_fn_0x250e10(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    return DYMsg(arg0[0x20], @selector(finish:error:), arg1, arg2);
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
    r1 = DYMsg(arg0, @selector(loadAnchor:completion:), v22, &local_0x0);
    goto label_0x250eb4;

label_0x250e80: ;
    if (arg2) goto label_0x250ea8;
    r2 = hook_or_fn_0x246dd8(404, @"未找到作者。");
    r3 = DYMsg(arg0[0x20], @selector(finish:error:), 0, r2);
    if (arg2) goto label_0x250ec4;

label_0x250eb4: ;
    goto label_0x250ec4;
    r4 = DYMsg(arg0[0x20], @selector(fetchLive:anchor:), arg1, 0);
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
    return DYMsg(v8, @selector(loadAnchor:completion:), v1, v3);
}

// [0x250ef8..0x250f14]
DYVal hook_or_fn_0x250ef8(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal v0, v1, v8;
    if (!arg2) goto label_0x250f08;
    return DYMsg(arg0[0x20], @selector(finish:error:), 0, arg2);

label_0x250f08: ;
    return DYMsg(v0, @selector(fetchLive:anchor:), v8[0x28], v1);
}

// [0x250f14..0x250f50]
DYVal hook_or_fn_0x250f14(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1;
    DYVal local_0x8;
    DYVal v0, v1;
    if (!arg2) goto label_0x250f20;
    return DYMsg(arg0[0x20], @selector(finish:error:), 0, arg2);

label_0x250f20: ;
    r1 = DYMsg(v0, @selector(loadAnchor:completion:), v1, &local_0x8);
    return r1;
}

// [0x250f50..0x250f54]
DYVal hook_or_fn_0x250f50(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    return DYMsg(arg0[0x20], @selector(finish:error:), arg1, arg2);
}

// [0x250f54..0x250f90]
DYVal hook_or_fn_0x250f54(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1;
    DYVal local_0x8;
    DYVal v0, v1;
    if (!arg2) goto label_0x250f60;
    return DYMsg(arg0[0x20], @selector(finish:error:), 0, arg2);

label_0x250f60: ;
    r1 = DYMsg(v0, @selector(loadAnchor:completion:), v1, &local_0x8);
    return r1;
}

// [0x250f90..0x250f94]
DYVal hook_or_fn_0x250f90(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    return DYMsg(arg0[0x20], @selector(finish:error:), arg1, arg2);
}

// [0x250f94..0x251184]
DYVal hook_or_fn_0x250f94(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12, r13, r14, r15, r16;
    DYVal r17;
    DYVal local_0x18;
    DYVal v0, v30, v8;
    r1 = hook_or_fn_0x24ea1c(arg1, arg2, arg2, v30);
    r2 = DYMsg(arg0[0x20], @selector(stopSearchForError:completion:), r1, arg0[0x38]);
    if ((r2 & 1)) goto label_0x251174;
    if (r1) goto label_0x250fd0;
    r3 = DYMsg(r2, @selector(acceptSearch:handle:completion:), arg1, arg0[0x38], arg0[0x38]);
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
    r10 = DYMsg(r9, @selector(boolValue));
    if (r8) goto label_0x251080;
    if (r1) goto label_0x251130;
    if ((arg0[0x40] < 2) != 1) goto label_0x251130;
    r11 = DYMsg(r7, @selector(longLongValue));
    r12 = DYMsg(arg0[0x30], @selector(longLongValue));
    if (r11 <= r12) goto label_0x251130;
    r13 = DYMsg(arg0[0x20], @selector(generation));
    r14 = DYCallSDK(dispatch_time, 0, 0x77359400);
    r15 = DYCallSDK(dispatch_after, r14, dispatch_main_q, &local_0x18);
    goto label_0x25116c;

label_0x251130: ;
    if (arg0[0x48] != 1) goto label_0x251150;
    r16 = DYMsg(arg0[0x20], @selector(finishSearch:error:), arg0[0x38], r1);
    goto label_0x25116c;

label_0x251150: ;
    r17 = DYMsg(v0, @selector(searchWeb:route:cursor:page:completion:), arg0[0x28], (v8 + 1), @(9007199261256542), 0, arg0[0x38]);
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
    r1 = DYMsg(arg0[0x20], @selector(terminal));
    if (!r1) goto label_0x2511d8;
    r2 = DYMsg(arg0[0x20], @selector(generation));
    if (r2 != arg0[0x40]) goto label_0x2511d8;
    return DYMsg(r1, @selector(searchWeb:route:cursor:page:completion:), arg2, arg3, v4, (v8 + 1), v6);

label_0x2511d8: ;
    return v0;
}

// [0x2511e0..0x2512a4] // Refs: NSArray, NSNumber
DYVal hook_or_fn_0x2511e0(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4;
    DYVal local_0x28;
    DYVal stack_chk_guard;
    r1 = DYMsg(arg0[0x20], @selector(search));
    r2 = DYMsg(objc_getClass("NSNumber"), @selector(numberWithInt:), (arg0[0x38] == 0));
    r3 = DYMsg(objc_getClass("NSArray"), @selector(arrayWithObjects:count:), &local_0x28, 4);
    r4 = hook_or_fn_0x24683c(r1, @"fetchUsersWithKeyword:cursor:isPullToRefresh:completion:", r3, 4);
    if (stack_chk_guard != @selector(iconOnlyMode)) goto label_0x2512a0;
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
    r2 = DYMsg(arg0[0x20], @selector(stopSearchForError:completion:), r1, arg0[0x38]);
    if ((r2 & 1)) goto label_0x2514dc;
    if (r1) goto label_0x2512e0;
    r3 = DYMsg(r2, @selector(acceptSearch:handle:completion:), arg1, arg0[0x38], arg0[0x38]);
    if ((r3 & 1)) goto label_0x2514dc;
    r4 = hook_or_fn_0x2465d8(arg1, @"data", arg1, arg0[0x38]);
    r5 = hook_or_fn_0x2465d8(arg1, @"cursor", arg1, arg0[0x38]);
    if (!r5) goto label_0x25131c;
    goto label_0x251370;
    r6 = hook_or_fn_0x2465d8(r4, @"cursor", arg1, arg0[0x38]);
    if (!r6) goto label_0x251344;
    goto label_0x25136c;

label_0x251344: ;
    r7 = DYMsg(arg0[0x20], @selector(search));
    r8 = hook_or_fn_0x2465d8(r7, @"cursor");
    r9 = hook_or_fn_0x2465d8(arg1, @"has_more");
    if (!r9) goto label_0x25139c;
    goto label_0x2513f4;
    r10 = hook_or_fn_0x2465d8(r4, @"has_more");
    if (!r10) goto label_0x2513c4;
    goto label_0x2513f0;

label_0x2513c4: ;
    r11 = DYMsg(arg0[0x20], @selector(search));
    r12 = hook_or_fn_0x2465d8(r11, @"hasMore");
    if (r1) goto label_0x2514c4;
    if (arg0[0x40] > 1) goto label_0x2514c4;
    r13 = DYMsg(r12, @selector(boolValue));
    if (!r13) goto label_0x2514c4;
    r14 = hook_or_fn_0x246c08(r8, @"hasMore");
    r15 = DYMsg(r14, @selector(longLongValue));
    r16 = hook_or_fn_0x246c08(arg0[0x30], @"hasMore");
    r17 = DYMsg(r16, @selector(longLongValue));
    if (r15 <= r17) goto label_0x2514c4;
    r18 = DYMsg(arg0[0x20], @selector(generation));
    r19 = DYCallSDK(dispatch_time, 0, 0x77359400);
    r20 = DYCallSDK(dispatch_after, r19, dispatch_main_q, &local_0x10);
    goto label_0x2514d0;

label_0x2514c4: ;
    r21 = DYMsg(v0, @selector(searchWeb:route:cursor:page:completion:), v2, 0, @(9007199261256542), 0, arg0[0x38]);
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
    r1 = DYMsg(arg0[0x20], @selector(terminal));
    if (!r1) goto label_0x251534;
    r2 = DYMsg(arg0[0x20], @selector(generation));
    if (r2 != arg0[0x40]) goto label_0x251534;
    return DYMsg(r1, @selector(searchHandle:cursor:page:completion:), arg2, arg3, (arg0[0x48] + 1), v5);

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
    r3 = DYMsg(r1, @selector(compare:), r2);
    return r3;
}

// [0x251590..0x25160c] // Refs: DY778FansRedirector, NSURL
DYVal hook_or_fn_0x251590(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5;
    r1 = DYMsg(objc_getClass("DY778FansRedirector"), @selector(new));
    r2 = DYMsg(arg0[0x20], @selector(setRedirector:), r1);
    r3 = DYMsg(arg0[0x20], @selector(redirector));
    r4 = DYMsg(objc_getClass("NSURL"), @selector(URLWithString:), arg0[0x28]);
    r5 = DYMsg(r3, @selector(open:completion:), r4, arg1);
    return r3;
}

// [0x25160c..0x251700]
DYVal hook_or_fn_0x25160c(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6, r7;
    DYVal v0, v3;
    r1 = DYMsg(arg0[0x20], @selector(setRedirector:), 0);
    if (!arg1) goto label_0x251694;
    r2 = DYMsg(arg1, @selector(absoluteString));
    r3 = hook_or_fn_0x240114(r2, 0, 0, arg3);
    if (arg2) goto label_0x251698;
    if (!r3) goto label_0x251698;
    r4 = DYMsg(r3, @selector(objectForKeyedSubscript:), @"kind");
    r5 = DYMsg(r4, @selector(isEqual:), @"url");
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
    r7 = DYMsg(v0, @selector(resolveParsed:completion:), 0, v3);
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
    r2 = DYMsg(arg0[0x20], @selector(stopSearchForError:completion:), r1, arg0[0x30]);
    if ((r2 & 1)) goto label_0x251854;
    if (r1) goto label_0x251754;
    r3 = DYMsg(r2, @selector(acceptSearch:handle:completion:), arg1, arg0[0x30], arg0[0x30]);
    if ((r3 & 1)) goto label_0x251854;
    r4 = DYMsg(DYCallSDK(NSClassFromString, @"AWESearchUserManager"), @selector(new));
    r5 = DYMsg(arg0[0x20], @selector(setSearch:), r4);
    r6 = DYMsg(arg0[0x20], @selector(search));
    r7 = hook_or_fn_0x2467a4(r6, @"fetchUsersWithKeyword:cursor:isPullToRefresh:completion:", "v", "@@B@");
    if (!(r7 & 1)) goto label_0x25184c;
    r8 = DYMsg(arg0[0x20], @selector(search));
    r9 = hook_or_fn_0x246754(r8, @"count", 0x8016f0, "@@B@");
    r10 = DYMsg(arg0[0x20], @selector(search));
    r11 = hook_or_fn_0x246754(r10, @"cursor", @(9007199261256542), "@@B@");
    r12 = DYMsg(arg0[0x20], @selector(search));
    r13 = hook_or_fn_0x246754(r12, @"searchSource", @"normal_search", "@@B@");
    r14 = DYMsg(arg0[0x20], @selector(search));
    r15 = hook_or_fn_0x246754(r14, @"initialSearchSource", @"normal_search", "@@B@");
    r16 = DYMsg(r14, @selector(searchHandle:cursor:page:completion:), @"normal_search", @(9007199261256542), 0, arg0[0x30]);
    goto label_0x251854;

label_0x25184c: ;
    r17 = DYMsg(v0, @selector(searchWeb:route:cursor:page:completion:), v2, 0, @(9007199261256542), 0, v6);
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
    r1 = hook_or_fn_0x2467a4(DYCallSDK(NSClassFromString, @"AWENetworkService"), @"getWithURLString:params:timeout:completion:", "@", "@@d@");
    if (!(r1 & 1)) goto label_0x251a04;
    r2 = DYMsg(objc_getClass("NSArray"), @selector(arrayWithObjects:count:), &local_0x28, 4);
    r3 = hook_or_fn_0x24683c(DYCallSDK(NSClassFromString, @"AWENetworkService"), @"getWithURLString:params:timeout:completion:", r2, 4);
    r4 = DYMsg(arg0[0x20], @selector(setTask:), r3);
    goto label_0x251a24;

label_0x251a04: ;
    r5 = hook_or_fn_0x246dd8(503, @"当前抖音版本不支持资料查询。");
    return (arg1[0x10])(arg1, 0, r5);

label_0x251a24: ;
    if (stack_chk_guard != v8) goto label_0x251a3c;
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
    r3 = DYMsg(r2, @selector(longLongValue));
    if (!r3) goto label_0x251abc;
    r4 = DYMsg(r2, @selector(integerValue));
    r5 = hook_or_fn_0x246dd8(r4, @"抖音暂未返回可用资料，请稍后重试。", arg2, arg3);
    if (arg1) goto label_0x251ac4;
    goto label_0x251ae4;

label_0x251abc: ;
    if (!arg1) goto label_0x251ae4;

label_0x251ac4: ;
    r6 = DYMsg(objc_getClass("NSNull"), @selector(null));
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
    r1 = DYCallSDK(dispatch_async, dispatch_main_q, &local_0x0, arg2, arg3);
    return (&local_0x0 + 0x38);
}

// [0x251ba0..0x251cf0]
DYVal hook_or_fn_0x251ba0(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12, r13, r14, r15;
    if (!*(arg0 + 0x28)) goto label_0x251ce4;
    r1 = DYMsg(*(arg0 + 0x28), @selector(generation));
    r2 = DYMsg(*(arg0 + 0x28), @selector(operation));
    r3 = DYMsg(*(arg0 + 0x28), @selector(terminal));
    if (arg0[0x38] == r2) goto label_0x251ce4;
    r4 = DYMsg(*(arg0 + 0x28), @selector(task));
    r5 = hook_or_fn_0x24683c(r4, @"cancel", NSArray0__struct, arg3);
    r6 = DYMsg(*(arg0 + 0x28), @selector(redirector));
    r7 = DYMsg(r6, @selector(cancel));
    r8 = DYMsg(*(arg0 + 0x28), @selector(web));
    r9 = DYMsg(r8, @selector(cancel));
    r10 = DYMsg(*(arg0 + 0x28), @selector(native));
    r11 = hook_or_fn_0x251cf0(r10, @"cancel", NSArray0__struct, arg3);
    r12 = DYMsg(*(arg0 + 0x28), @selector(search));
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
    r2 = DYMsg(objc_getClass("NSDictionary"), @selector(class));
    r3 = DYCallSDK(objc_opt_isKindOfClass, r1, r2, arg2, arg3);
    if (!(r3 & 1)) goto label_0x251dd0;
    r4 = DYMsg(r1, @selector(allValues));
    r5 = DYMsg(r4, @selector(copy));
    r6 = DYMsg(r5, @selector(countByEnumeratingWithState:objects:count:), &local_0x0, &local_0x48, 16);
    if (!r6) goto label_0x251dcc;

label_0x251d68: ;
    if ((*DYVal(v8)) == @selector(iconOnlyMode)) goto label_0x251d78;
    r7 = DYCallSDK(objc_enumerationMutation, r5);

label_0x251d78: ;
    r8 = hook_or_fn_0x24683c(v8[0], @"cancel", NSArray0__struct);
    r9 = hook_or_fn_0x2465d8(v8[0], @"task", NSArray0__struct);
    r10 = hook_or_fn_0x24683c(r9, @"cancel", NSArray0__struct);
    if ((0 + 1) < r6) goto label_0x251d6c;
    r11 = DYMsg(r5, @selector(countByEnumeratingWithState:objects:count:), &local_0x0, &local_0x48, 16);
    if (r11) goto label_0x251d68;
    if (stack_chk_guard != v8) goto label_0x251de4;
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
    r1 = DYMsg(*(arg0 + 0x38), @selector(generation));
    r2 = DYMsg(*(arg0 + 0x38), @selector(operation));
    r3 = DYMsg(*(arg0 + 0x38), @selector(terminal));
    if (arg0[0x48] == r2) goto label_0x251f38;
    r4 = DYMsg(*(arg0 + 0x38), @selector(operation));
    r5 = DYMsg(*(arg0 + 0x38), @selector(setOperation:), (r4 + 1));
    r6 = DYMsg(*(arg0 + 0x38), @selector(deadline));
    r7 = DYMsg(r6, @selector(invalidate));
    r8 = DYMsg(*(arg0 + 0x38), @selector(setDeadline:), 0);
    r9 = DYMsg(*(arg0 + 0x38), @selector(setTask:), 0);
    r10 = DYMsg(*(arg0 + 0x38), @selector(setNative:), 0);
    r11 = DYMsg(*(arg0 + 0x38), @selector(account));
    r12 = DYMsg(*(arg0 + 0x38), @selector(accountGeneration));
    r13 = hook_or_fn_0x211eb8(r11, r12, 0, arg3);
    if (!r13) goto label_0x251f1c;
    r14 = DYMsg(*(arg0 + 0x38), @selector(account));
    r15 = hook_or_fn_0x246e74(r14, r12, 0, arg3);
    r16 = DYMsg(r14, @selector(isEqual:), r15);
    if (!r16) goto label_0x251f14;
    r17 = DYMsg(*(arg0 + 0x38), @selector(enabledCheck));
    if (!r17) goto label_0x251f14;
    r18 = DYMsg(*(arg0 + 0x38), @selector(enabledCheck));
    return (r18[0x10])(r18, r12, r15, arg3);
    if (!(r18 & 1)) goto label_0x251f20;
    r19 = (r11[0x10])(r11, arg0[0x20], r15, arg3);
    goto label_0x251f38;
    r20 = hook_or_fn_0x246dd8(-999, @"账号或设置已变化，请重新查询。", r15, arg3);
    r21 = DYMsg(*(arg0 + 0x38), @selector(finish:error:), 0, r20);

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
    r1 = DYMsg(*(arg0 + 0x28), @selector(useAnchor:), arg0[0x20]);
    return *(arg0 + 0x28);
}

// [0x254a14..0x254ae0]
DYVal hook_or_fn_0x254a14(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9;
    DYVal local_0x0;
    if (!*(arg0 + 0x20)) goto label_0x254ac8;
    r1 = DYMsg(*(arg0 + 0x20), @selector(current));
    if (!r1) goto label_0x254ac8;
    r2 = DYMsg(arg1, @selector(length));
    if (!r2) goto label_0x254ac8;
    r3 = DYMsg(*(arg0 + 0x20), @selector(setBusy:), 1);
    r4 = DYMsg(*(arg0 + 0x20), @selector(generation));
    r5 = DYMsg(*(arg0 + 0x20), @selector(setGeneration:), (r4 + 1));
    r6 = hook_or_fn_0x192894(@"fans", @"正在查找主播", 1, 0);
    r7 = DYMsg(*(arg0 + 0x20), @selector(service));
    r8 = DYMsg(r7, @selector(resolveInput:mode:completion:), arg1, 1, &local_0x0);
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
    r1 = DYMsg(*(arg0 + 0x20), @selector(current));
    if (!(r1 & 1)) goto label_0x254c00;
    r2 = DYMsg(*(arg0 + 0x20), @selector(generation));
    if (r2 != arg0[0x28]) goto label_0x254c04;
    r3 = DYMsg(*(arg0 + 0x20), @selector(setBusy:), 0);
    r4 = hook_or_fn_0x1928e4(@"fans", arg1, 0, v30);
    r5 = DYMsg(arg2, @selector(userInfo));
    r6 = DYMsg(r5, @selector(objectForKeyedSubscript:), @"DY778FansCandidates");
    r7 = DYMsg(objc_getClass("NSArray"), @selector(class));
    r8 = DYCallSDK(objc_opt_isKindOfClass, r6, r7, @"DY778FansCandidates", v30);
    if (!(r8 & 1)) goto label_0x254ba4;
    r9 = DYMsg(r6, @selector(count));
    if (!r9) goto label_0x254ba4;
    r10 = DYMsg(*(arg0 + 0x20), @selector(chooseCandidate:), r6);
    goto label_0x254bfc;

label_0x254ba4: ;
    if (!arg1) goto label_0x254bd8;
    if (arg2) goto label_0x254bd8;
    r11 = DYMsg(objc_getClass("NSArray"), @selector(arrayWithObjects:count:), &local_0x0, 1);
    r12 = DYMsg(*(*(arg0 + 0x20) + 0x20), @selector(chooseCandidate:), r11);
    goto label_0x254bfc;

label_0x254bd8: ;
    r13 = DYMsg(arg2, @selector(localizedDescription));
    r14 = hook_or_fn_0x192488(((r13 == 0) ? DYVal(@"暂未找到该主播" ) : DYVal(r13)));
    if (stack_chk_guard != stack_chk_guard) goto label_0x254c1c;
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
    r1 = DYMsg(*(arg0 + 0x20), @selector(current));
    if (!r1) goto label_0x254c68;
    r2 = DYMsg(*(arg0 + 0x20), @selector(setAnchor:), 0);
    r3 = DYMsg(*(arg0 + 0x20), @selector(query));
    return *(arg0 + 0x20);

label_0x254c68: ;
    return v0;
}

// [0x254c70..0x254c94]
DYVal hook_or_fn_0x254c70(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1;
    r1 = DYMsg(*(arg0 + 0x28), @selector(useAnchor:), arg0[0x20]);
    return *(arg0 + 0x28);
}

// [0x254c94..0x254cb8]
DYVal hook_or_fn_0x254c94(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1;
    r1 = DYMsg(*(arg0 + 0x20), @selector(enterAnchor));
    return *(arg0 + 0x20);
}

// [0x254cb8..0x254d28] // Refs: DY778FansQuerySession
DYVal hook_or_fn_0x254cb8(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4;
    DYVal v0;
    r1 = DYMsg(*(arg0 + 0x28), @selector(current));
    if (!r1) goto label_0x254d20;
    r2 = DYMsg(objc_getClass("DY778FansQuerySession"), @selector(sessionWithRecord:), arg0[0x20]);
    if (!r2) goto label_0x254d14;
    r3 = DYMsg(*(arg0 + 0x28), @selector(attachSession:), r2);
    r4 = DYMsg(*(arg0 + 0x28), @selector(render));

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
    r1 = DYMsgSuper(self, class_getSuperclass(objc_getClass("DY778FansQueryController")), @selector(viewDidLoad));
    r2 = DYMsg(self, @selector(heading));
    r3 = DYMsg(r2, @selector(setText:), @"星牌查询");
    r4 = hook_or_fn_0x191df0(r2, @selector(viewDidLoad), @"星牌查询");
    r5 = DYMsg(self, @selector(setAccount:), ((r4 == 0) ? DYVal(@"" ) : DYVal(r4)));
    r6 = hook_or_fn_0x211e74(r4, @selector(viewDidLoad), ((r4 == 0) ? DYVal(@"" ) : DYVal(r4)));
    r7 = DYMsg(self, @selector(setAccountGeneration:), r6);
    r8 = DYMsg(objc_getClass("DY778FansService"), @selector(new));
    r9 = DYMsg(self, @selector(setService:), r8);
    r10 = hook_or_fn_0x2c24e4(@"停止", 0, @"控制查询", self);
    r11 = DYMsg(self, @selector(setActionPill:), r10);
    r12 = DYMsg(self, @selector(actions));
    r13 = DYMsg(self, @selector(actionPill));
    r14 = DYMsg(r12, @selector(addArrangedSubview:), r13);
    r15 = DYMsg(self, @selector(addCloseAction));
    r16 = DYMsg(objc_getClass("UIColor"), @selector(clearColor));
    r17 = DYMsg(self, @selector(table));
    r18 = DYMsg(r17, @selector(setBackgroundColor:), r16);
    r19 = DYMsg(self, @selector(table));
    r20 = DYMsg(r19, @selector(setRowHeight:), r16);
    r21 = DYMsg(self, @selector(table));
    r22 = DYMsg(r21, @selector(setEstimatedRowHeight:), r16);
    r23 = DYMsg(self, @selector(table));
    r24 = DYMsg(r23, @selector(setSeparatorInset:), r16);
    r25 = hook_or_fn_0x038560(r23, 15, 0, 0);
    if (!r25) goto label_0x252114;
    r26 = DYMsg(self, @selector(table));
    r27 = DYMsg(r26, @selector(setSectionHeaderTopPadding:), 0);

label_0x252114: ;
    r28 = DYMsg(self, @selector(table));
    r29 = DYMsg(objc_getClass("DY778FansRowCell"), @selector(class));
    r30 = DYMsg(r28, @selector(registerClass:forCellReuseIdentifier:), r29, @"relation");
    r31 = DYMsg(objc_getClass("NSNotificationCenter"), @selector(defaultCenter));
    r32 = DYMsg(r31, @selector(addObserver:selector:name:object:), self, @selector(preferencesChanged), @"DYInsSparkPreferencesChangedNotification", 0);
    r33 = DYMsg(objc_getClass("NSNotificationCenter"), @selector(defaultCenter));
    r34 = DYMsg(r33, @selector(addObserver:selector:name:object:), self, @selector(preferencesChanged), @"DY778.AccountScopeChanged", 0);
    r35 = DYMsg(objc_getClass("NSNotificationCenter"), @selector(defaultCenter));
    r36 = DYMsg(r35, @selector(addObserver:selector:name:object:), self, @selector(preferencesChanged), DYVal(UIApplicationDidBecomeActiveNotification), 0);
    r37 = DYMsg(objc_getClass("NSNotificationCenter"), @selector(defaultCenter));
    r38 = DYMsg(r37, @selector(addObserver:selector:name:object:), self, @selector(sessionChanged:), @"DY778FansQuerySessionChanged", 0);
    r39 = DYMsg(self, @selector(person));
    r40 = DYMsg(self, @selector(anchor));
    r41 = DYMsg(objc_getClass("DY778FansQuerySession"), @selector(sessionForPerson:anchor:), r39, r40);
    r42 = DYMsg(self, @selector(attachSession:), r41);
    r43 = DYMsg(self, @selector(render));
    return;
}

// [0x25223c..0x2522a0]
- (void)dealloc {
    DYVal r1, r2, r3, r4, r5;
    r1 = DYMsg(self, @selector(service));
    r2 = DYMsg(r1, @selector(cancel));
    r3 = DYMsg(objc_getClass("NSNotificationCenter"), @selector(defaultCenter));
    r4 = DYMsg(r3, @selector(removeObserver:), self);
    r5 = DYMsgSuper(self, class_getSuperclass(objc_getClass("DY778FansQueryController")), @selector(dealloc));
    return;
}

// [0x2522a0..0x252338]
- (BOOL)current {
    DYVal r1, r2, r3, r4, r5, r6, r7;
    r1 = DYMsg(self, @selector(invalidated));
    if ((r1 & 1)) goto label_0x252318;
    r2 = hook_or_fn_0x190cc4(@"fans.enabled");
    if (!r2) goto label_0x252318;
    r3 = DYMsg(self, @selector(account));
    r4 = hook_or_fn_0x191df0(r3);
    r5 = DYMsg(r3, @selector(isEqual:), ((r4 == 0) ? DYVal(@"" ) : DYVal(r4)));
    if (!r5) goto label_0x252320;
    r6 = DYMsg(self, @selector(accountGeneration));
    r7 = hook_or_fn_0x211e74(r6, ((r4 == 0) ? DYVal(@"" ) : DYVal(r4)));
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
    r1 = DYMsg(self, @selector(setSession:), attachSession);
    r2 = DYMsg(attachSession, @selector(anchor));
    r3 = DYMsg(self, @selector(setAnchor:), r2);
    r4 = DYMsg(attachSession, @selector(entries));
    r5 = DYMsg(self, @selector(setLibrarySnapshot:), r4);
    DYMsg(self, @selector(sessionChanged:), 0);
    return;
}

// [0x2523a4..0x252504]
- (void)sessionChanged:(id)sessionChanged {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12, r13, r14, r15, r16;
    DYVal r17, r18, r19, r20;
    if (!sessionChanged) goto label_0x2523f0;
    r1 = DYMsg(sessionChanged, @selector(object));
    r2 = DYMsg(self, @selector(session));
    if (r1 != r2) goto label_0x2524f8;
    r3 = DYMsg(self, @selector(current));
    if (!r3) goto label_0x2524f8;
    r4 = DYMsg(self, @selector(session));
    r5 = DYMsg(r4, @selector(busy));
    r6 = DYMsg(self, @selector(setBusy:), r5);
    r7 = DYMsg(self, @selector(session));
    r8 = DYMsg(r7, @selector(result));
    r9 = DYMsg(self, @selector(setResult:), r8);
    r10 = DYMsg(self, @selector(session));
    r11 = DYMsg(r10, @selector(status));
    r12 = DYMsg(self, @selector(setStatus:), r11);
    r13 = DYMsg(self, @selector(result));
    if (!r13) goto label_0x2524e8;
    r14 = DYMsg(self, @selector(result));
    r15 = DYMsg(r14, @selector(person));
    r16 = DYMsg(self, @selector(result));
    r17 = DYMsg(r16, @selector(level));
    r18 = hook_or_fn_0x23242c(r15, r17, r11);

label_0x2524e8: ;
    r19 = DYMsg(self, @selector(updateQueryControls));
    r20 = DYMsg(self, @selector(queueRender));

label_0x2524f8: ;
    return;

label_0x2523f0: ;
    return;
}

// [0x252504..0x252578]
- (void)pause {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9;
    r1 = DYMsg(self, @selector(busy));
    if (!r1) goto label_0x252570;
    r2 = DYMsg(self, @selector(generation));
    r3 = DYMsg(self, @selector(setGeneration:), (r2 + 1));
    r4 = DYMsg(self, @selector(service));
    r5 = DYMsg(r4, @selector(cancel));
    r6 = DYMsg(self, @selector(session));
    r7 = DYMsg(r6, @selector(pause));
    r8 = DYMsg(self, @selector(sessionChanged:), 0);
    r9 = hook_or_fn_0x1928e4(@"fans", 0);
    DYMsg(self, @selector(render));
    return;

label_0x252570: ;
    return;
}

// [0x252578..0x2526b4]
- (void)preferencesChanged {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12, r13, r14, r15, r16;
    DYVal r17, r18;
    DYVal v30;
    r1 = DYMsg(self, @selector(current));
    if (!(r1 & 1)) goto label_0x2525b0;
    r2 = DYMsg(self, @selector(anchor));
    if (!r2) goto label_0x25260c;
    return;
    r3 = DYMsg(self, @selector(setInvalidated:), 1);
    r4 = DYMsg(self, @selector(generation));
    r5 = DYMsg(self, @selector(setGeneration:), (r4 + 1));
    r6 = DYMsg(self, @selector(service));
    r7 = DYMsg(r6, @selector(cancel));
    r8 = DYMsg(self, @selector(setBusy:), 0);
    r9 = DYMsg(self, @selector(setResult:), 0);
    r10 = DYMsg(self, @selector(setStatus:), @"账号或设置已变化，请重开");
    r11 = hook_or_fn_0x1928e4(@"fans", v30, @"账号或设置已变化，请重开");
    DYMsg(self, @selector(render));
    return;

label_0x25260c: ;
    r12 = DYMsg(self, @selector(librarySnapshot));
    if (!r12) goto label_0x252694;
    r13 = DYMsg(self, @selector(librarySnapshot));
    r14 = hook_or_fn_0x24387c(r13);
    r15 = DYMsg(self, @selector(account));
    r16 = hook_or_fn_0x237c00(r15);
    r17 = hook_or_fn_0x24387c(r16);
    r18 = DYMsg(r14, @selector(isEqual:), r17);
    if (!(r18 & 1)) goto label_0x25269c;

label_0x252694: ;
    return;
    DYMsg(self, @selector(setNeedsLibraryRefresh:), 1);
    return;

label_0x2525b0: ;
label_0x25269c: ;
    return;
}

// [0x2526b4..0x25274c]
- (void)viewDidAppear:(BOOL)viewDidAppear {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10;
    r1 = DYMsgSuper(self, class_getSuperclass(objc_getClass("DY778FansQueryController")), @selector(viewDidAppear:), viewDidAppear);
    r2 = DYMsg(self, @selector(preferencesChanged));
    r3 = DYMsg(self, @selector(render));
    r4 = DYMsg(self, @selector(appeared));
    if ((r4 & 1)) goto label_0x25273c;
    r5 = DYMsg(self, @selector(setAppeared:), 1);
    r6 = DYMsg(self, @selector(session));
    r7 = DYMsg(r6, @selector(startedAt));
    if (r7) goto label_0x25273c;
    r8 = DYMsg(self, @selector(session));
    r9 = DYMsg(r8, @selector(resume));
    r10 = DYMsg(self, @selector(sessionChanged:), 0);
    return;

label_0x25273c: ;
    return;
}

// [0x25274c..0x2527a4]
- (void)queueRender {
    DYVal r1, r2, r3, r4;
    DYVal local_0x0;
    DYVal v29;
    r1 = DYMsg(self, @selector(renderPending));
    if ((r1 & 1)) goto label_0x25279c;
    r2 = DYMsg(self, @selector(setRenderPending:), 1);
    *(v29 - 0x18) = /* weak */ self;
    r3 = DYCallSDK(dispatch_time, 0, 0xaba9500, 1);
    r4 = DYCallSDK(dispatch_after, r3, dispatch_main_q, &local_0x0);

label_0x25279c: ;
    return;
}

// [0x2527a4..0x252848]
- (void)query {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10;
    r1 = DYMsg(self, @selector(busy));
    if ((r1 & 1)) goto label_0x252840;
    r2 = DYMsg(self, @selector(current));
    if (!r2) goto label_0x252840;
    r3 = DYMsg(self, @selector(setNeedsLibraryRefresh:), 0);
    r4 = DYMsg(self, @selector(person));
    r5 = DYMsg(self, @selector(anchor));
    r6 = DYMsg(objc_getClass("DY778FansQuerySession"), @selector(newSessionForPerson:anchor:), r4, r5);
    r7 = DYMsg(self, @selector(attachSession:), r6);
    r8 = DYMsg(self, @selector(session));
    r9 = DYMsg(r8, @selector(resume));
    r10 = DYMsg(self, @selector(sessionChanged:), 0);
    DYMsg(self, @selector(render));
    return;

label_0x252840: ;
    return;
}

// [0x252848..0x2528ec]
- (void)refreshPressed {
    DYVal r1, r2, r3, r4, r5, r6, r7;
    r1 = DYMsg(self, @selector(busy));
    if (!r1) goto label_0x252874;
    DYMsg(self, @selector(pause));
    return;

label_0x252874: ;
    r2 = DYMsg(self, @selector(session));
    if (!r2) goto label_0x2528ac;
    r3 = DYMsg(self, @selector(session));
    r4 = DYMsg(r3, @selector(complete));
    if (!(r4 & 1)) goto label_0x2528c0;

label_0x2528ac: ;
    DYMsg(self, @selector(query));
    return;

label_0x2528c0: ;
    r5 = DYMsg(self, @selector(session));
    r6 = DYMsg(r5, @selector(resume));
    r7 = DYMsg(self, @selector(sessionChanged:), 0);
    DYMsg(self, @selector(render));
    return;
}

// [0x2528ec..0x252bdc]
- (void)updateQueryControls {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12, r13, r14, r15, r16;
    DYVal r17, r18, r19, r20, r21, r22, r23, r24, r25, r26, r27, r28, r29, r30, r31, r32;
    DYVal r33, r34, r35, r36, r37, r38, r39, r40;
    r1 = DYMsg(self, @selector(busy));
    if (!(r1 & 1)) goto label_0x252914;
    goto label_0x252944;

label_0x252914: ;
    r2 = DYMsg(self, @selector(session));
    r3 = DYMsg(r2, @selector(complete));

label_0x252944: ;
    r4 = DYMsg(self, @selector(actionPill));
    r5 = DYMsg(r4, @selector(setTitle:forState:), ((r3 != 0) ? DYVal(@"重查" ) : DYVal(@"继续")), 0);
    r6 = DYMsg(self, @selector(current));
    r7 = DYMsg(self, @selector(actionPill));
    r8 = DYMsg(r7, @selector(setEnabled:), r6);
    r9 = DYMsg(self, @selector(busy));
    r10 = DYMsg(self, @selector(setSubtitleSpinning:), r9);
    r11 = DYMsg(self, @selector(current));
    if (!(r11 & 1)) goto label_0x2529d4;
    r12 = DYMsg(self, @selector(busy));
    r13 = DYMsg(self, @selector(result));
    if (!r12) goto label_0x252a14;
    if (!r13) goto label_0x252aac;
    r14 = DYMsg(self, @selector(result));
    r15 = DYMsg(r14, @selector(libraryCompleted));
    goto label_0x252ab0;

label_0x2529d4: ;
    r16 = DYMsg(self, @selector(status));
    r17 = DYMsg(self, @selector(subtitle));
    r18 = DYMsg(r17, @selector(setText:), ((r16 == 0) ? DYVal(@"已失效" ) : DYVal(r16)));
    goto label_0x252ba4;
    if (!r16) goto label_0x252b68;
    r19 = DYMsg(self, @selector(result));
    r20 = DYMsg(r19, @selector(libraryCompleted));
    r21 = DYMsg(self, @selector(result));
    r22 = DYMsg(r21, @selector(libraryTotal));
    r23 = DYMsg(self, @selector(visibleRelations));
    r24 = DYMsg(r23, @selector(count));
    r25 = DYMsg(objc_getClass("NSString"), @selector(stringWithFormat:), @"已完成 %lu/%lu · 查到 %lu 位主播");
    r26 = DYMsg(self, @selector(subtitle));
    r27 = DYMsg(r26, @selector(setText:), r25);
    goto label_0x252ba4;

label_0x252aac: ;
    r28 = DYMsg(self, @selector(result));
    if (!r28) goto label_0x252b34;
    r29 = DYMsg(self, @selector(result));
    r30 = DYMsg(r29, @selector(libraryTotal));
    if (!r30) goto label_0x252b34;
    r31 = DYMsg(self, @selector(visibleRelations));
    r32 = DYMsg(r31, @selector(count));
    r33 = DYMsg(objc_getClass("NSString"), @selector(stringWithFormat:), @"核对中 %lu/%lu · 已查到 %lu 位");
    goto label_0x252b40;

label_0x252b34: ;

label_0x252b40: ;
    r34 = DYMsg(self, @selector(subtitle));
    r35 = DYMsg(r34, @selector(setText:), @"正在查询…");
    if (!(1 & 1)) goto label_0x252ba4;
    goto label_0x252bb0;

label_0x252b68: ;
    r36 = DYMsg(self, @selector(status));
    r37 = DYMsg(self, @selector(subtitle));
    r38 = DYMsg(r37, @selector(setText:), ((r36 == 0) ? DYVal(@"准备就绪" ) : DYVal(r36)));

label_0x252bb0: ;
    r39 = DYMsg(self, @selector(subtitle));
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
    r1 = DYMsg(self, @selector(result));
    if (!r1) goto label_0x252d90;
    r2 = DYMsg(self, @selector(result));
    r3 = DYMsg(r2, @selector(libraryCompleted));
    r4 = DYMsg(self, @selector(result));
    r5 = DYMsg(r4, @selector(libraryTotal));
    r6 = DYMsg(self, @selector(visibleRelations));
    r7 = DYMsg(r6, @selector(count));
    r8 = DYMsg(objc_getClass("NSString"), @selector(stringWithFormat:), @"已查 %lu/%lu · 命中 %lu 位");
    r9 = DYMsg(objc_getClass("NSMutableArray"), @selector(arrayWithObject:), r8);
    r10 = DYMsg(self, @selector(result));
    r11 = DYMsg(r10, @selector(libraryUnknown));
    if (!r11) goto label_0x252d00;
    r12 = DYMsg(self, @selector(result));
    r13 = DYMsg(r12, @selector(libraryUnknown));
    r14 = DYMsg(objc_getClass("NSString"), @selector(stringWithFormat:), @"%lu 位待确认");
    r15 = DYMsg(r9, @selector(addObject:), r14);

label_0x252d00: ;
    r16 = DYMsg(self, @selector(session));
    r17 = DYMsg(r16, @selector(updatedAt));
    if (!r17) goto label_0x252d70;
    r18 = DYMsg(self, @selector(session));
    r19 = DYMsg(r18, @selector(updatedAt));
    r20 = hook_or_fn_0x245550(r19);
    r21 = DYMsg(r9, @selector(addObject:), r20);

label_0x252d70: ;
    r22 = DYMsg(r9, @selector(componentsJoinedByString:), @" · ");
    goto label_0x252db0;

label_0x252d90: ;
    r23 = DYMsg(r22, @selector(status));
    return ((r23 == 0) ? DYVal(@"等待查询" ) : DYVal(r23));

label_0x252db0: ;
    return (id)DYVal();
}

// [0x252dc0..0x252f9c]
- (id)displayGrade {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12, r13, r14, r15, r16;
    DYVal r17, r18, r19;
    DYVal v8;
    r1 = DYMsg(self, @selector(result));
    r2 = DYMsg(r1, @selector(person));
    if (r2) goto label_0x252e10;
    r3 = DYMsg(self, @selector(person));

label_0x252e10: ;
    r4 = hook_or_fn_0x24c0f8(r3);
    if (r2) goto label_0x252e2c;
    r5 = DYMsg(self, @selector(result));
    r6 = DYMsg(r5, @selector(level));
    if (!r6) goto label_0x252e68;
    goto label_0x252e80;
    r7 = DYMsg(r4, @selector(objectForKeyedSubscript:), @"level");
    r8 = DYMsg(self, @selector(result));
    r9 = DYMsg(r8, @selector(minimum));
    r10 = DYMsg(self, @selector(result));
    r11 = DYMsg(r10, @selector(maximum));
    if (v8) goto label_0x252f38;
    r12 = DYMsg(r4, @selector(objectForKeyedSubscript:), @"level");
    r13 = DYMsg(r7, @selector(isEqual:), r12);
    if (!r13) goto label_0x252f34;
    r14 = DYMsg(r4, @selector(objectForKeyedSubscript:), @"minimum");
    r15 = DYMsg(r4, @selector(objectForKeyedSubscript:), @"maximum");
    goto label_0x252f38;

label_0x252f38: ;
    r16 = DYMsg(objc_getClass("NSMutableDictionary"), @selector(new));
    if (!r7) goto label_0x252f58;
    r17 = DYMsg(r16, @selector(setObject:forKeyedSubscript:), r7, @"level");

label_0x252f58: ;
    if (!0) goto label_0x252f6c;
    r18 = DYMsg(r16, @selector(setObject:forKeyedSubscript:), 0, @"minimum");

label_0x252f6c: ;
    if (!0) goto label_0x252f80;
    r19 = DYMsg(r16, @selector(setObject:forKeyedSubscript:), 0, @"maximum");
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
    r1 = DYMsg(self, @selector(result));
    r2 = DYMsg(r1, @selector(libraryRows));
    r3 = DYMsg(objc_getClass("NSMutableArray"), @selector(new));
    r4 = DYMsg(objc_getClass("NSMutableSet"), @selector(new));
    r5 = DYMsg(((r2 == 0) ? DYVal(NSArray0__struct ) : DYVal(r2)), @selector(countByEnumeratingWithState:objects:count:), &local_0x60, &local_0xa0, 16);
    if (!r5) goto label_0x253134;

label_0x253030: ;
    if ((*DYVal(v8)) == @selector(iconOnlyMode)) goto label_0x253044;
    r6 = DYCallSDK(objc_enumerationMutation, ((r2 == 0) ? DYVal(NSArray0__struct ) : DYVal(r2)));

label_0x253044: ;
    r7 = DYMsg(objc_getClass("NSDictionary"), @selector(class));
    r8 = DYCallSDK(objc_opt_isKindOfClass, v8[0], r7);
    if (!(r8 & 1)) goto label_0x25311c;
    r9 = DYMsg(v8[0], @selector(objectForKeyedSubscript:), @"clubState");
    r10 = DYMsg(r9, @selector(isEqual:), @"joined");
    if (!r10) goto label_0x253084;
    goto label_0x2530e0;

label_0x253084: ;
    r11 = DYMsg(v8[0], @selector(objectForKeyedSubscript:), @"memberState");
    r12 = DYMsg(r11, @selector(isEqual:), @"member");
    if (!r12) goto label_0x253118;

label_0x2530e0: ;
    r13 = hook_or_fn_0x242f7c(v8[0]);
    r14 = DYMsg(r13, @selector(length));
    if (!r14) goto label_0x253114;
    r15 = DYMsg(r4, @selector(containsObject:), r13);
    if ((r15 & 1)) goto label_0x253114;
    r16 = DYMsg(r4, @selector(addObject:), r13);
    r17 = DYMsg(r3, @selector(addObject:), v8[0]);
    if ((0 + 1) < r5) goto label_0x253038;
    r18 = DYMsg(((r2 == 0) ? DYVal(NSArray0__struct ) : DYVal(r2)), @selector(countByEnumeratingWithState:objects:count:), &local_0x60, &local_0xa0, 16);
    if (r18) goto label_0x253030;
    r19 = DYMsg(r3, @selector(sortUsingComparator:), __global_block_0x2430a8);
    r20 = DYMsg(r3, @selector(copy));
    r21 = DYMsg(self, @selector(setVisibleRelations:), r20);
    r22 = DYMsg(self, @selector(updateQueryControls));
    r23 = DYMsg(self, @selector(isViewLoaded));
    if (!r23) goto label_0x2531b8;
    r24 = DYMsg(objc_getClass("UIView"), @selector(performWithoutAnimation:), &local_0x38);
    if (stack_chk_guard != &hook_or_fn_0x254d28) goto label_0x2531c8;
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
    r1 = DYMsg(self, @selector(visibleRelations));
    r2 = DYMsg(r1, @selector(count));
    return ((r2 > 1) ? r2 : (0 + 1));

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
    r1 = DYMsg(objc_getClass("UIView"), @selector(new));
    r2 = DYMsg(DYMsg(objc_getClass("UILabel"), @selector(alloc)), @selector(init));
    r3 = DYMsg(@[@"当前用户", @"查询范围", @"灯牌与会员", @"汇总与操作"], @selector(objectAtIndexedSubscript:), viewForHeaderInSection);
    r4 = DYMsg(r2, @selector(setText:), r3);
    r5 = DYMsg(objc_getClass("UIFont"), @selector(systemFontOfSize:weight:), r3, viewForHeaderInSection);
    r6 = DYMsg(r2, @selector(setFont:), r5);
    r7 = DYMsg(objc_getClass("DAITheme"), @selector(secondaryText));
    r8 = DYMsg(r2, @selector(setTextColor:), r7);
    r9 = DYMsg(r2, @selector(setTranslatesAutoresizingMaskIntoConstraints:), 0);
    r10 = DYMsg(r1, @selector(addSubview:), r2);
    r11 = DYMsg(r2, @selector(leadingAnchor));
    r12 = DYMsg(r1, @selector(leadingAnchor));
    r13 = DYMsg(r11, @selector(constraintEqualToAnchor:constant:), r12, viewForHeaderInSection);
    r14 = DYMsg(r2, @selector(trailingAnchor));
    r15 = DYMsg(r1, @selector(trailingAnchor));
    r16 = DYMsg(r14, @selector(constraintEqualToAnchor:constant:), r15, viewForHeaderInSection);
    r17 = DYMsg(r2, @selector(bottomAnchor));
    r18 = DYMsg(r1, @selector(bottomAnchor));
    r19 = DYMsg(r17, @selector(constraintEqualToAnchor:constant:), r18, viewForHeaderInSection);
    r20 = DYMsg(objc_getClass("NSArray"), @selector(arrayWithObjects:count:), &local_0x20, 3);
    r21 = DYMsg(objc_getClass("NSLayoutConstraint"), @selector(activateConstraints:), r20);
    if (stack_chk_guard != stack_chk_guard) goto label_0x2533f8;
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
    r1 = DYMsg(self, @selector(result));
    r2 = DYMsg(r1, @selector(person));
    if (!r2) goto label_0x25344c;
    goto label_0x253460;

label_0x25344c: ;
    r3 = DYMsg(self, @selector(person));
    r4 = DYMsg(cellForRowAtIndexPath, @selector(section));
    if (!r4) goto label_0x2534ac;
    r5 = DYMsg(cellForRowAtIndexPath, @selector(section));
    if (r5 != 1) goto label_0x253514;
    r6 = DYMsg(cellForRowAtIndexPath, @selector(row));
    if (!r6) goto label_0x253610;

label_0x253498: ;
    r7 = hook_or_fn_0x316648();
    goto label_0x2538fc;
    r8 = DYMsg(cellForRowAtIndexPath, @selector(row));
    if (!r8) goto label_0x2535ac;
    r9 = DYMsg(cellForRowAtIndexPath, @selector(row));
    if (r9 != 1) goto label_0x253650;
    r10 = DYMsg(self, @selector(displayGrade));
    r11 = DYMsg(r10, @selector(objectForKeyedSubscript:), @"level");
    if (!r11) goto label_0x253768;
    r12 = DYMsg(objc_getClass("NSString"), @selector(stringWithFormat:), @"Lv.%@");
    goto label_0x253770;
    r13 = DYMsg(cellForRowAtIndexPath, @selector(section));
    if (r13 != 2) goto label_0x253584;
    r14 = DYMsg(r10, @selector(visibleRelations));
    r15 = DYMsg(r14, @selector(count));
    if (!r15) goto label_0x253688;
    r16 = DYMsg(tableView, @selector(dequeueReusableCellWithIdentifier:forIndexPath:), @"relation", cellForRowAtIndexPath);
    r17 = DYMsg(r10, @selector(visibleRelations));
    r18 = DYMsg(cellForRowAtIndexPath, @selector(row));
    r19 = DYMsg(r17, @selector(objectAtIndexedSubscript:), r18);
    r20 = DYMsg(r16, @selector(configureRelation:), r19);
    goto label_0x25387c;
    r21 = DYMsg(cellForRowAtIndexPath, @selector(row));
    if (!r21) goto label_0x2536c4;
    r22 = DYMsg(cellForRowAtIndexPath, @selector(row));
    if (r22 != 1) goto label_0x253750;
    goto label_0x253494;

label_0x2535ac: ;
    r23 = DYMsg(r3, @selector(objectForKeyedSubscript:), @"handle");
    r24 = DYMsg(r23, @selector(length));
    if (!r24) goto label_0x253710;
    r25 = DYMsg(r3, @selector(objectForKeyedSubscript:), @"handle");
    r26 = DYMsg(objc_getClass("NSString"), @selector(stringWithFormat:), @"抖音号：%@");
    goto label_0x253714;

label_0x253610: ;
    r27 = DYMsg(r23, @selector(anchor));
    if (!r27) goto label_0x253884;
    r28 = DYMsg(r23, @selector(anchor));
    r29 = hook_or_fn_0x23efbc(r28);
    goto label_0x25388c;
    r30 = DYMsg(r3, @selector(objectForKeyedSubscript:), @"signature");
    r31 = DYMsg(r30, @selector(length));
    if (!r31) goto label_0x2538c0;
    r32 = DYMsg(r3, @selector(objectForKeyedSubscript:), @"signature");
    goto label_0x2538c8;
    r33 = DYMsg(r30, @selector(busy));
    r34 = hook_or_fn_0x316648(((r33 != 0) ? DYVal(@"正在核对灯牌与会员…" ) : DYVal(@"暂未查到灯牌或会员")), 0, @"star.circle", 0);
    r35 = DYMsg(r34, @selector(setSelectionStyle:), 0);
    goto label_0x2538fc;
    r36 = DYMsg(r30, @selector(busy));
    r37 = DYMsg(r30, @selector(summaryText));
    r38 = hook_or_fn_0x316648(((r36 != 0) ? DYVal(@"查询进行中" ) : DYVal(@"查询汇总")), r37, @"checklist", 0);
    goto label_0x2538b4;

label_0x253710: ;
    r39 = hook_or_fn_0x23efbc(r3);
    r40 = hook_or_fn_0x316648(r39, 0, @"person.crop.circle", 0);
    goto label_0x2538f4;

label_0x253750: ;
    goto label_0x253498;

label_0x253768: ;

label_0x253770: ;
    r41 = DYMsg(r39, @selector(objectForKeyedSubscript:), @"minimum");
    r42 = DYMsg(r39, @selector(objectForKeyedSubscript:), @"maximum");
    r43 = hook_or_fn_0x23fcac(r41, r42, @"maximum");
    r44 = DYMsg(r43, @selector(stringByReplacingOccurrencesOfString:withString:), @"等级钻石区间\n", @"");
    r45 = DYMsg(r44, @selector(stringByReplacingOccurrencesOfString:withString:), @"\n非实际消费金额", @"");
    r46 = DYMsg(r45, @selector(stringByReplacingOccurrencesOfString:withString:), @"\n", @" · ");
    r47 = DYMsg(objc_getClass("NSString"), @selector(stringWithFormat:), @"消费等级 %@");
    r48 = DYMsg(r46, @selector(length));
    r49 = hook_or_fn_0x316648(r47, ((r48 == 0) ? DYVal(0 ) : DYVal(r46)), @"diamond", 0);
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
    r1 = DYMsg(tableView, @selector(deselectRowAtIndexPath:animated:), didSelectRowAtIndexPath, 1);
    r2 = DYMsg(self, @selector(current));
    if (!r2) goto label_0x253d48;
    r3 = DYMsg(didSelectRowAtIndexPath, @selector(section));
    if (r3) goto label_0x253a0c;
    r4 = DYMsg(didSelectRowAtIndexPath, @selector(row));
    if (r4 != 2) goto label_0x253a0c;
    r5 = DYMsg(self, @selector(result));
    r6 = DYMsg(r5, @selector(person));
    r7 = DYMsg(r6, @selector(objectForKeyedSubscript:), @"signature");
    r8 = DYMsg(r7, @selector(length));
    if (!r8) goto label_0x253d48;
    r9 = DYMsg(self, @selector(result));
    r10 = DYMsg(r9, @selector(person));
    r11 = DYMsg(r10, @selector(objectForKeyedSubscript:), @"signature");
    r12 = DYMsg(objc_getClass("UIPasteboard"), @selector(generalPasteboard));
    r13 = DYMsg(r12, @selector(setString:), r11);
    r14 = hook_or_fn_0x192874(@"个人简介已复制", v30, r11, 1);
    goto label_0x253d48;
    r15 = DYMsg(didSelectRowAtIndexPath, @selector(section));
    if (r15 != 1) goto label_0x253a20;
    r16 = DYMsg(didSelectRowAtIndexPath, @selector(row));
    if (!r16) goto label_0x253d38;
    r17 = DYMsg(didSelectRowAtIndexPath, @selector(section));
    if (r17 != 1) goto label_0x253a54;
    r18 = DYMsg(didSelectRowAtIndexPath, @selector(row));
    if (r18 != 1) goto label_0x253a54;
    r19 = hook_or_fn_0x23d290(r18, v30, r11, 1);
    r20 = hook_or_fn_0x1912a8(r9, r19, r11, 1);
    goto label_0x253d48;
    r21 = DYMsg(didSelectRowAtIndexPath, @selector(section));
    if (r21 != 3) goto label_0x253a78;
    r22 = DYMsg(didSelectRowAtIndexPath, @selector(row));
    if (r22 != 1) goto label_0x253a78;
    r23 = DYMsg(r9, @selector(showHistory));
    goto label_0x253d48;
    r24 = DYMsg(didSelectRowAtIndexPath, @selector(section));
    if (r24 != 3) goto label_0x253d48;
    r25 = DYMsg(didSelectRowAtIndexPath, @selector(row));
    if (r25 != 2) goto label_0x253d48;
    r26 = DYMsg(r9, @selector(result));
    if (!r26) goto label_0x253d48;
    r27 = DYMsg(r9, @selector(result));
    r28 = DYMsg(r27, @selector(person));
    r29 = hook_or_fn_0x23efbc(r28, r19, r11, 1);
    r30 = DYMsg(objc_getClass("NSMutableArray"), @selector(arrayWithObject:), r29);
    r31 = DYMsg(r9, @selector(displayGrade));
    r32 = DYMsg(r31, @selector(objectForKeyedSubscript:), @"level");
    if (!r32) goto label_0x253bc8;
    r33 = DYMsg(r31, @selector(objectForKeyedSubscript:), @"level");
    r34 = DYMsg(r31, @selector(objectForKeyedSubscript:), @"minimum");
    r35 = DYMsg(r31, @selector(objectForKeyedSubscript:), @"maximum");
    r36 = hook_or_fn_0x23fcac(r34, r35, @"maximum", 1);
    r37 = DYMsg(objc_getClass("NSString"), @selector(stringWithFormat:), @"消费等级 Lv.%@\n%@");
    r38 = DYMsg(r30, @selector(addObject:), r37);

label_0x253bc8: ;
    r39 = DYMsg(r9, @selector(visibleRelations));
    r40 = DYMsg(r39, @selector(countByEnumeratingWithState:objects:count:), &local_0x40, &local_0x80, 16);
    if (!r40) goto label_0x253cbc;

label_0x253bfc: ;
    if ((*DYVal(v8)) == (*DYVal(v8))) goto label_0x253c0c;
    r41 = DYCallSDK(objc_enumerationMutation, r39);

label_0x253c0c: ;
    r42 = DYMsg(v8[0], @selector(objectForKeyedSubscript:), @"entry");
    r43 = hook_or_fn_0x23efbc(r42, @"entry");
    r44 = hook_or_fn_0x24341c(v8[0], @"entry");
    r45 = hook_or_fn_0x2435e0(v8[0], @"entry");
    r46 = DYMsg(objc_getClass("NSString"), @selector(stringWithFormat:), @"%@\n%@\n%@");
    r47 = DYMsg(r30, @selector(addObject:), r46);
    if ((0 + 1) < r40) goto label_0x253c00;
    r48 = DYMsg(r39, @selector(countByEnumeratingWithState:objects:count:), &local_0x40, &local_0x80, 16);
    if (r48) goto label_0x253bfc;
    r49 = DYMsg(r39, @selector(summaryText));
    r50 = DYMsg(r30, @selector(addObject:), r49);
    r51 = DYMsg(r30, @selector(componentsJoinedByString:), @"\n\n");
    r52 = DYMsg(objc_getClass("UIPasteboard"), @selector(generalPasteboard));
    r53 = DYMsg(r52, @selector(setString:), r51);
    r54 = hook_or_fn_0x192874(@"查询结果已复制", r51, &local_0x80);
    goto label_0x253d48;
    r55 = DYMsg(r52, @selector(busy));
    if ((r55 & 1)) goto label_0x253d48;
    r56 = DYMsg(r52, @selector(selectAnchor));
    if (stack_chk_guard != @selector(iconOnlyMode)) goto label_0x253d5c;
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
    r1 = DYMsg(self, @selector(person));
    r2 = DYMsg(objc_getClass("DY778FansQuerySession"), @selector(historyForPerson:), r1);
    r3 = DYMsg(r2, @selector(count));
    if (!r3) goto label_0x253f6c;
    r4 = DYMsg(objc_getClass("NSMutableArray"), @selector(array));
    *&local_0x98 = /* weak */ self;
    r5 = DYMsg(r2, @selector(countByEnumeratingWithState:objects:count:), &local_0x50, &local_0xa0, 16);
    if (!r5) goto label_0x253f14;

label_0x253df0: ;
    if ((*DYVal(v8)) == @selector(iconOnlyMode)) goto label_0x253e00;
    r6 = DYCallSDK(objc_enumerationMutation, r2);

label_0x253e00: ;
    r7 = DYMsg(v8[0], @selector(objectForKeyedSubscript:), @"started");
    r8 = hook_or_fn_0x245550(r7, @"started");
    r9 = DYMsg(v8[0], @selector(objectForKeyedSubscript:), @"complete");
    r10 = DYMsg(r9, @selector(boolValue));
    r11 = DYMsg(objc_getClass("NSString"), @selector(stringWithFormat:), @"%@ · %@");
    r12 = DYMsg(objc_getClass("DAIInsDialogAction"), @selector(actionWithTitle:style:handler:), r11, 1, &local_0x20);
    r13 = DYMsg(r4, @selector(addObject:), r12);
    r14 = DYMsg(r4, @selector(count));
    if (!((r14 < 12) & 1)) goto label_0x253f14;
    if ((0 + 1) < r5) goto label_0x253df4;
    r15 = DYMsg(r2, @selector(countByEnumeratingWithState:objects:count:), &local_0x50, &local_0xa0, 16);
    if (r15) goto label_0x253df0;
    r16 = DYMsg(objc_getClass("DAIInsDialogAction"), @selector(actionWithTitle:style:handler:), @"取消", 3, 0);
    r17 = DYMsg(r4, @selector(addObject:), r16);
    r18 = DYMsg(objc_getClass("DAITheme"), @selector(presentInsActionsDialogFromViewController:symbolName:title:message:actions:), self, @"clock.arrow.circlepath", @"历史查询记录", 0, r4);
    goto label_0x253f78;

label_0x253f6c: ;
    r19 = hook_or_fn_0x192488(@"暂无历史查询记录");
    if (stack_chk_guard != v8) goto label_0x253f8c;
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
    r1 = DYMsg(self, @selector(account));
    r2 = DYMsg(@"fans.anchors.", @selector(stringByAppendingString:), ((r1 == 0) ? DYVal(@"" ) : DYVal(r1)));
    return r2;
}

// [0x254018..0x25416c]
- (void)useAnchor:(id)useAnchor {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12, r13, r14, r15, r16;
    DYVal r17, r18, r19, r20;
    DYVal local_0x0, local_0x40;
    DYVal stack_chk_guard, v8;
    r1 = DYMsg(self, @selector(current));
    if (!useAnchor) goto label_0x254154;
    if (!r1) goto label_0x254154;
    r2 = DYMsg(self, @selector(setAnchor:), useAnchor);
    r3 = DYMsg(objc_getClass("NSUserDefaults"), @selector(standardUserDefaults));
    r4 = DYMsg(self, @selector(anchorKey));
    r5 = DYMsg(r3, @selector(objectForKey:), r4);
    r6 = DYMsg(objc_getClass("NSMutableArray"), @selector(arrayWithObject:), useAnchor);
    r7 = DYMsg(objc_getClass("NSArray"), @selector(class));
    r8 = DYCallSDK(objc_opt_isKindOfClass, r5, r7, useAnchor);
    if (!(r8 & 1)) goto label_0x254114;
    r9 = DYMsg(r5, @selector(countByEnumeratingWithState:objects:count:), &local_0x0, &local_0x40, 16);
    if (!r9) goto label_0x254110;

label_0x2540bc: ;
    if ((*DYVal(v8)) == @selector(iconOnlyMode)) goto label_0x2540cc;
    r10 = DYCallSDK(objc_enumerationMutation, r5);
    r11 = DYMsg(objc_getClass("NSDictionary"), @selector(class));
    r12 = DYCallSDK(objc_opt_isKindOfClass, (*DYVal(v8))[0], r11);
    if (!(r12 & 1)) goto label_0x2540fc;
    r13 = hook_or_fn_0x23ea8c(useAnchor, (*DYVal(v8))[0]);
    if ((r13 & 1)) goto label_0x2540fc;
    r14 = DYMsg(r6, @selector(count));
    if (r14 > 7) goto label_0x2540fc;
    r15 = DYMsg(r6, @selector(addObject:), (*DYVal(v8))[0]);
    if ((0 + 1) < r9) goto label_0x2540c0;
    r16 = DYMsg(r5, @selector(countByEnumeratingWithState:objects:count:), &local_0x0, &local_0x40, 16);
    if (r16) goto label_0x2540bc;

label_0x254114: ;
    r17 = DYMsg(objc_getClass("NSUserDefaults"), @selector(standardUserDefaults));
    r18 = DYMsg(self, @selector(anchorKey));
    r19 = DYMsg(r17, @selector(setObject:forKey:), r6, r18);
    r20 = DYMsg(self, @selector(query));
    if (stack_chk_guard != v8) goto label_0x254168;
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
    r1 = DYMsg(objc_getClass("NSUserDefaults"), @selector(standardUserDefaults));
    r2 = DYMsg(self, @selector(anchorKey));
    r3 = DYMsg(r1, @selector(objectForKey:), r2);
    r4 = DYMsg(objc_getClass("NSArray"), @selector(class));
    r5 = DYCallSDK(objc_opt_isKindOfClass, r3, r4, r2);
    r6 = DYMsg(objc_getClass("NSMutableArray"), @selector(array));
    *&local_0xd8 = /* weak */ self;
    r7 = DYMsg(self, @selector(anchor));
    r8 = DYMsg(objc_getClass("DAIInsDialogAction"), @selector(actionWithTitle:style:handler:), @"主播库全部主播", (r7 != 0), &local_0xb0);
    r9 = DYMsg(r8, @selector(addObject:), r8);
    r10 = DYMsg(((cond != 0) ? DYVal(r3 ) : DYVal(NSArray0__struct)), @selector(countByEnumeratingWithState:objects:count:), &local_0x70, &local_0xe0, 16);
    if (!r10) goto label_0x2543b4;

label_0x25429c: ;
    if ((*DYVal(v8)) == (*&local_0xb0)) goto label_0x2542ac;
    r11 = DYCallSDK(objc_enumerationMutation, ((cond != 0) ? DYVal(r3 ) : DYVal(NSArray0__struct)));

label_0x2542ac: ;
    r12 = DYMsg(objc_getClass("NSDictionary"), @selector(class));
    r13 = DYCallSDK(objc_opt_isKindOfClass, v8[0], r12);
    if (!(r13 & 1)) goto label_0x254398;
    r14 = DYMsg(v8[0], @selector(objectForKeyedSubscript:), @"uid");
    r15 = hook_or_fn_0x246c80(r14, r12, @"uid");
    if (!r15) goto label_0x254398;
    r16 = DYMsg(r14, @selector(anchor));
    if (!r16) goto label_0x254324;
    r17 = DYMsg(r16, @selector(anchor));
    r18 = hook_or_fn_0x23ea8c(r17, v8[0], @"uid");
    goto label_0x254328;

label_0x254324: ;
    r19 = hook_or_fn_0x23efbc(v8[0]);
    r20 = DYMsg(objc_getClass("DAIInsDialogAction"), @selector(actionWithTitle:style:handler:), r19, 1, &local_0x40);
    r21 = DYMsg(r20, @selector(addObject:), r20);
    if ((0 + 1) < r10) goto label_0x2542a0;
    r22 = DYMsg(((cond != 0) ? DYVal(r3 ) : DYVal(NSArray0__struct)), @selector(countByEnumeratingWithState:objects:count:), &local_0x70, &local_0xe0, 16);
    if (r22) goto label_0x25429c;
    r23 = DYMsg(objc_getClass("DAIInsDialogAction"), @selector(actionWithTitle:style:handler:), @"通过抖音号选择主播", 1, &local_0x18);
    r24 = DYMsg(r23, @selector(addObject:), r23);
    r25 = DYMsg(objc_getClass("DAIInsDialogAction"), @selector(actionWithTitle:style:handler:), @"取消", 3, 0);
    r26 = DYMsg(r25, @selector(addObject:), r25);
    r27 = DYMsg(objc_getClass("DAITheme"), @selector(presentInsActionsDialogFromViewController:symbolName:title:message:actions:), r25, @"person.3.fill", @"选择查询主播", 0, v6);
    if (stack_chk_guard != &local_0xb0) goto label_0x254480;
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
    r1 = DYMsg(objc_getClass("DAITheme"), @selector(presentInsInputDialogFromViewController:symbolName:title:message:initialText:placeholder:confirmTitle:cancelTitle:onConfirm:onCancel:), self, @"magnifyingglass", @"选择主播", @"输入主播的完整抖音号", @"", @"主播抖音号", @"取消", @"查询", v10, v11);
    return;
    r2 = __Unwind_Resume((v29 - 0x28), (v29 - 0x28), self, @"magnifyingglass");
    return;
}

// [0x254594..0x25478c]
- (void)chooseCandidate:(id)chooseCandidate {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12, r13, r14;
    DYVal local_0x20, local_0x50, local_0x98, local_0xa0;
    DYVal stack_chk_guard, v8;
    r1 = DYMsg(self, @selector(current));
    if (!r1) goto label_0x254744;
    r2 = DYMsg(objc_getClass("NSMutableArray"), @selector(array));
    *&local_0x98 = /* weak */ self;
    r3 = DYMsg(chooseCandidate, @selector(countByEnumeratingWithState:objects:count:), &local_0x50, &local_0xa0, 16);
    if (!r3) goto label_0x2546ec;

label_0x254608: ;
    if ((*DYVal(v8)) == @selector(iconOnlyMode)) goto label_0x254618;
    r4 = DYCallSDK(objc_enumerationMutation, chooseCandidate);
    r5 = hook_or_fn_0x23efbc((*DYVal(v8))[0]);
    r6 = DYMsg((*DYVal(v8))[0], @selector(objectForKeyedSubscript:), @"handle");
    r7 = DYMsg(objc_getClass("NSString"), @selector(stringWithFormat:), @"%@ · %@");
    r8 = DYMsg(objc_getClass("DAIInsDialogAction"), @selector(actionWithTitle:style:handler:), r7, 1, &local_0x20);
    r9 = DYMsg(r2, @selector(addObject:), r8);
    if ((0 + 1) < r3) goto label_0x25460c;
    r10 = DYMsg(chooseCandidate, @selector(countByEnumeratingWithState:objects:count:), &local_0x50, &local_0xa0, 16);
    if (r10) goto label_0x254608;
    r11 = DYMsg(objc_getClass("DAIInsDialogAction"), @selector(actionWithTitle:style:handler:), @"取消", 3, 0);
    r12 = DYMsg(r2, @selector(addObject:), r11);
    r13 = DYMsg(objc_getClass("DAITheme"), @selector(presentInsActionsDialogFromViewController:symbolName:title:message:actions:), self, @"person.crop.circle.badge.checkmark", @"核对主播身份", 0, r2);
    if (stack_chk_guard != @selector(iconOnlyMode)) goto label_0x254758;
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


@end
