// ============================================================================
//  DY778FansCheckinRosterRefresh.mm
//  Subsystem : DY778 / Fans
//  Hierarchy : DY778FansCheckinRosterRefresh : NSObject
//  Layout    : Binary Class @ 0x8840a8 | Instance Size: 96 bytes
//  Members   : 12 ivars, 12 properties, 29 methods, 33 helper/hook funcs
//  Pref Keys : DY778.AccountScopeChanged, DYInsSparkPreferencesChangedNotification
//  Class Refs: DY778FansCheckinBatch, DY778FansCheckinRunner, DY778RadarNetwork, NSArray, NSCalendar, NSData, NSDate, NSDateFormatter (+18 more)
// ============================================================================

#import "DYinsHeaders.h"
#import "HostAppHeaders.h"

#pragma mark - Associated Static Helpers, Block Callbacks & Hook Replacements

// [0x227260..0x2272b4]
DYVal hook_or_fn_0x227260(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2;
    r1 = __Block_object_assign((arg0 + 0x58), arg1[0x58], 7, arg3);
    r2 = __Block_object_assign((arg0 + 0x60), arg1[0x60], 7, arg3);
    return DYCallSDK(objc_copyWeak, (arg0 + 0x68), (arg1 + 0x68), 7, arg3);
}

// [0x2272b4..0x2272fc]
DYVal hook_or_fn_0x2272b4(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    return arg0[0x20];
}

// [0x2272fc..0x2273f0]
DYVal hook_or_fn_0x2272fc(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11;
    return (arg0[0x38][0x10])(arg0[0x38], arg1, arg2, arg3);
    if (!arg0[0x38]) goto label_0x2273dc;
    r1 = DYMsg(*(arg0 + 0x40), @selector(phase));
    r2 = DYMsg(r1, @selector(isEqual:), @"queued");
    if (!r2) goto label_0x2273dc;
    r3 = hook_or_fn_0x2250fc(arg0[0x20], arg1, @"queued", arg3);
    r4 = DYMsg(r3, @selector(objectForKeyedSubscript:), @"attempts");
    r5 = DYMsg(r4, @selector(mutableCopy));
    r6 = DYMsg(r5, @selector(objectForKeyedSubscript:), arg0[0x28]);
    r7 = DYMsg(r6, @selector(isEqual:), arg0[0x30]);
    if ((r7 & 1)) goto label_0x2273cc;
    r8 = DYMsg(*(arg0 + 0x40), @selector(setPhase:), @"submit");
    r9 = DYMsg(r5, @selector(setObject:forKeyedSubscript:), @"submit", arg3);
    r10 = DYMsg(r3, @selector(setObject:forKeyedSubscript:), r5, @"attempts");
    r11 = hook_or_fn_0x225628(arg0[0x20], r3, r5, @"attempts");

label_0x2273cc: ;
    goto label_0x2273e0;

label_0x2273dc: ;
    return 0;

label_0x2273e0: ;
    return (DYVal)DYVal();
}

// [0x2273f0..0x227d10] // Refs: NSDate, NSURL
DYVal hook_or_fn_0x2273f0(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12, r13, r14, r15, r16;
    DYVal r17, r18, r19, r20, r21, r22, r23, r24, r25, r26, r27, r28, r29, r30, r31, r32;
    DYVal r33, r34, r35, r36, r37, r38, r39, r40, r41, r42, r43, r44, r45, r46, r47, r48;
    DYVal r49, r50, r51, r52, r53, r54, r55, r56, r57, r58, r59, r60, r61, r62, r63, r64;
    DYVal r65, r66, r67, r68, r69, r70, r71, r72, r73, r74, r75, r76, r77, r78, r79, r80;
    DYVal r81, r82, r83, r84, r85;
    DYVal local_0x50, local_0x90;
    DYVal cond, stack_chk_guard, v0, v30, v8;
    double d0 = 0.0, d8 = 0.0;
    return (arg0[0x30][0x10])(arg0[0x30], arg1, arg2, v30);
    if (!arg0[0x30]) goto label_0x2276c8;
    r1 = DYMsg(*(arg0 + 0x40), @selector(phase));
    r2 = DYMsg(r1, @selector(isEqual:), @"queued");
    if (!r2) goto label_0x22745c;

label_0x227454: ;
    r3 = (v8)();
    goto label_0x2276c8;
    r4 = DYMsg(*(arg0 + 0x40), @selector(phase));
    r5 = DYMsg(r4, @selector(isEqual:), @"submit");
    if (!r5) goto label_0x2276c8;
    r6 = DYMsg(*(arg0 + 0x40), @selector(setPhase:), @"finished");
    if (!arg2) goto label_0x2274e4;

label_0x2274a8: ;
    r7 = hook_or_fn_0x22a318(arg1);
    r8 = DYMsg(r7, @selector(objectForKeyedSubscript:), @"status_code");
    if (!r8) goto label_0x227644;
    goto label_0x227660;

label_0x2274e4: ;
    r9 = DYMsg(arg0[0x20], @selector(objectForKeyedSubscript:), @"url");
    r10 = DYMsg(arg0[0x20], @selector(objectForKeyedSubscript:), @"parameters");
    r11 = hook_or_fn_0x229cfc(r9, @"parameters");
    if (!r11) goto label_0x2276ec;
    r12 = DYMsg(@"POST", @selector(uppercaseString));
    r13 = DYMsg(r12, @selector(isEqual:), @"POST");
    if (!r13) goto label_0x2276e8;
    r14 = DYMsg(r11, @selector(host));
    r15 = DYMsg(r14, @selector(lowercaseString));
    r16 = DYMsg(r15, @selector(isEqual:), @"fandom.starplaylet.com");
    if (!r16) goto label_0x227700;
    r17 = DYMsg(r11, @selector(path));
    r18 = DYMsg(r17, @selector(stringByDeletingLastPathComponent));
    r19 = DYMsg(r18, @selector(isEqual:), @"/ent/fandom");
    if (!r19) goto label_0x227728;
    r20 = DYMsg(r11, @selector(path));
    r21 = DYMsg(r20, @selector(lastPathComponent));
    r22 = DYMsg(r21, @selector(isEqual:), @"join");
    if (!r22) goto label_0x227748;
    r23 = DYMsg(objc_getClass("NSURL"), @selector(class));
    r24 = DYCallSDK(objc_opt_isKindOfClass, r21, r23, @"join");
    if (!(r24 & 1)) goto label_0x2277a4;
    r25 = DYMsg(r21, @selector(absoluteString));
    goto label_0x2277b4;

label_0x227644: ;
    r26 = DYMsg(r21, @selector(objectForKeyedSubscript:), @"statusCode");
    if (arg2) goto label_0x2276b4;
    if (!r26) goto label_0x2276b4;
    r27 = DYMsg(r26, @selector(description));
    r28 = DYMsg(r27, @selector(isEqual:), @"0");
    r29 = (arg0[0x38][0x10])(arg0[0x38], ((cond != 0) ? DYVal(@"unconfirmed" ) : DYVal(@"skipped")), ((cond != 0) ? DYVal(@"未取得今日成功回执，请核对官方结果；今日不重复提交" ) : DYVal(@"官方未接受免费签到，已跳过")));
    if (stack_chk_guard != arg0[0x38][0x10]) goto label_0x227d0c;
    return arg1;
    goto label_0x22777c;

label_0x227718: ;

label_0x22771c: ;
    goto label_0x22777c;
    goto label_0x227770;
    if (!0) goto label_0x2274a8;
    goto label_0x227454;

label_0x2277a4: ;
    r30 = hook_or_fn_0x22a150(r21);

label_0x2277b4: ;
    r31 = DYMsg(v0, @selector(componentsSeparatedByString:), @"?");
    r32 = DYMsg(r31, @selector(firstObject));
    r33 = DYMsg(r32, @selector(hasSuffix:), @"/ent/fandom/join/");
    if (!r33) goto label_0x22771c;
    r34 = hook_or_fn_0x22a318(arg1, @"/ent/fandom/join/");
    r35 = hook_or_fn_0x22b944(r34, @"/ent/fandom/join/");
    r36 = DYMsg(r35, @selector(objectForKeyedSubscript:), @"qiandao_text");
    if (r36) goto label_0x22788c;
    r37 = DYMsg(r35, @selector(objectForKeyedSubscript:), @"qiandaoText");

label_0x22788c: ;
    r38 = hook_or_fn_0x22a1ac(r37);
    if (r36) goto label_0x2278a8;
    r39 = hook_or_fn_0x22b9d0(r34);
    if (!r39) goto label_0x22799c;
    r40 = hook_or_fn_0x22bac0(r35);
    if (!r40) goto label_0x2278d0;
    r41 = hook_or_fn_0x22b9d0(r35);
    if (!r41) goto label_0x22799c;

label_0x2278d0: ;
    r42 = DYMsg(r38, @selector(objectForKeyedSubscript:), @"timestamp");
    r43 = hook_or_fn_0x22bf4c(r42, @"timestamp");
    if (!r43) goto label_0x227998;
    r44 = DYMsg(r38, @selector(objectForKeyedSubscript:), @"timestamp");
    r45 = DYMsg(r44, @selector(doubleValue));
    if (d0 <= 0.0) goto label_0x227994;
    r46 = DYMsg(r38, @selector(objectForKeyedSubscript:), @"continues_sign_days");
    if (!r46) goto label_0x2279ac;
    r47 = DYMsg(r38, @selector(objectForKeyedSubscript:), @"continues_sign_days");
    r48 = hook_or_fn_0x22bf4c(r47, @"continues_sign_days");
    if (!r48) goto label_0x227cc0;
    r49 = DYMsg(r38, @selector(objectForKeyedSubscript:), @"continues_sign_days");
    r50 = DYMsg(r49, @selector(doubleValue));
    if (d8 >= 0.0) goto label_0x2279c4;
    goto label_0x227cdc;
    goto label_0x227718;
    r51 = DYMsg(r10, @selector(objectForKeyedSubscript:), @"business_id");
    r52 = hook_or_fn_0x22bb20(r51, @"business_id");
    r53 = hook_or_fn_0x22bf8c(r52, @"business_id");
    if (!r53) goto label_0x227cb8;
    r54 = DYMsg(r10, @selector(count));
    if (r54 != 5) goto label_0x227cb8;
    r55 = DYMsg(r53, @selector(objectForKeyedSubscript:), @"parameters");
    r56 = DYMsg(r55, @selector(countByEnumeratingWithState:objects:count:), &local_0x50, &local_0x90, 16);
    if (!r56) goto label_0x227afc;

label_0x227a40: ;

label_0x227a48: ;
    if ((*DYVal(v8)) == (*DYVal(v8))) goto label_0x227a58;
    r57 = DYCallSDK(objc_enumerationMutation, r55);

label_0x227a58: ;
    r58 = DYMsg(r10, @selector(objectForKeyedSubscript:), v8[0]);
    r59 = hook_or_fn_0x22a150(r58, v8[0]);
    r60 = DYMsg(r53, @selector(objectForKeyedSubscript:), @"parameters");
    r61 = DYMsg(r60, @selector(objectForKeyedSubscript:), v8[0]);
    r62 = hook_or_fn_0x22a150(r61, v8[0]);
    r63 = DYMsg(r59, @selector(isEqual:), r62);
    if (!r63) goto label_0x227ce4;
    if ((0 + 1) < r56) goto label_0x227a48;
    r64 = DYMsg(r55, @selector(countByEnumeratingWithState:objects:count:), &local_0x50, &local_0x90, 16);
    if (r64) goto label_0x227a40;
    r65 = hook_or_fn_0x22b944(arg1, &local_0x50, &local_0x90);
    r66 = DYMsg(r65, @selector(objectForKeyedSubscript:), @"businessId");
    if (!r66) goto label_0x227b68;
    r67 = DYMsg(r65, @selector(objectForKeyedSubscript:), @"businessId");
    r68 = hook_or_fn_0x22bb20(r67, @"businessId", &local_0x90);
    r69 = DYMsg(r68, @selector(isEqual:), r52);
    if (!r69) goto label_0x227ce4;
    r70 = DYMsg(r65, @selector(objectForKeyedSubscript:), @"business_id");
    if (!r70) goto label_0x227bc0;
    r71 = DYMsg(r65, @selector(objectForKeyedSubscript:), @"business_id");
    r72 = hook_or_fn_0x22bb20(r71, @"business_id", &local_0x90);
    r73 = DYMsg(r72, @selector(isEqual:), r52);
    if (!r73) goto label_0x227ce4;

label_0x227bc0: ;
    r74 = DYMsg(r65, @selector(objectForKeyedSubscript:), @"qiandao_text");
    if (r74) goto label_0x227c08;
    r75 = DYMsg(r65, @selector(objectForKeyedSubscript:), @"qiandaoText");

label_0x227c08: ;
    r76 = hook_or_fn_0x22a1ac(r75);
    r77 = DYMsg(r76, @selector(objectForKeyedSubscript:), @"timestamp");
    r78 = hook_or_fn_0x22c0fc(r77, @"timestamp");
    r79 = DYMsg(objc_getClass("NSDate"), @selector(dateWithTimeIntervalSince1970:), @"timestamp");
    if (r74) goto label_0x227c58;
    r80 = hook_or_fn_0x229c48(r79, @"timestamp");
    r81 = hook_or_fn_0x229c48(arg0[0x28], @"timestamp");
    r82 = DYMsg(r80, @selector(isEqual:), r81);
    if (!r82) goto label_0x227d00;
    r83 = DYMsg(r53, @selector(mutableCopy));
    r84 = hook_or_fn_0x229c48(arg0[0x28], r81);
    r85 = DYMsg(r83, @selector(setObject:forKeyedSubscript:), r84, @"verified_day");
    goto label_0x227d04;

label_0x227cb8: ;
    goto label_0x227cec;

label_0x227cdc: ;
    goto label_0x227cf4;

label_0x227ce4: ;

label_0x227cf4: ;
    goto label_0x22777c;

label_0x227d00: ;
    goto label_0x227ce8;

label_0x227d0c: ;

label_0x22745c: ;
label_0x227660: ;
label_0x2276b4: ;
label_0x2276c8: ;
label_0x2276e8: ;
label_0x2276ec: ;
label_0x227700: ;
label_0x227728: ;
label_0x227748: ;
label_0x227770: ;
label_0x22777c: ;
label_0x2278a8: ;
label_0x227994: ;
label_0x227998: ;
label_0x22799c: ;
label_0x2279ac: ;
label_0x2279c4: ;
label_0x227afc: ;
label_0x227b68: ;
label_0x227c58: ;
label_0x227cc0: ;
label_0x227ce8: ;
label_0x227cec: ;
label_0x227d04: ;
    return (DYVal)DYVal();
}

// [0x227d10..0x227d38]
DYVal hook_or_fn_0x227d10(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2;
    r1 = __Block_object_assign((arg0 + 0x30), arg1[0x30], 7, arg3);
    r2 = __Block_object_assign((arg0 + 0x38), arg1[0x38], 7, arg3);
    return DYCallSDK(objc_copyWeak, (arg0 + 0x40), (arg1 + 0x40), 7, arg3);
}

// [0x227d38..0x227d64]
DYVal hook_or_fn_0x227d38(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1;
    r1 = __Block_object_assign((arg0 + 0x40), arg1[0x40], 7, arg3);
    return DYCallSDK(objc_copyWeak, (arg0 + 0x48), (arg1 + 0x48), 7, arg3);
}

// [0x227d64..0x227d90]
DYVal hook_or_fn_0x227d64(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    return arg0[0x20];
}

// [0x227d90..0x227dc4]
DYVal hook_or_fn_0x227d90(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1;
    DYVal v0;
    r1 = DYMsg(arg0[0x20], @selector(epoch));
    if (r1 != arg0[0x28]) goto label_0x227dbc;
    return DYMsg(arg0[0x20], @selector(tick));

label_0x227dbc: ;
    return v0;
}

// [0x227dc4..0x227df0]
DYVal hook_or_fn_0x227dc4(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    return DYCallSDK(objc_copyWeak, (arg0 + 0x48), (arg1 + 0x48), arg2, arg3);
}

// [0x227df0..0x227e98]
DYVal hook_or_fn_0x227df0(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6;
    r1 = DYMsg(arg1, @selector(length));
    if (!r1) goto label_0x227e74;
    r2 = DYMsg(arg0, @selector(objectForKeyedSubscript:), @"selected");
    r3 = DYMsg(r2, @selector(containsObject:), arg1);
    if (!r3) goto label_0x227e7c;
    r4 = DYMsg(arg0, @selector(objectForKeyedSubscript:), @"entries");
    r5 = DYMsg(r4, @selector(valueForKey:), @"uid");
    r6 = DYMsg(r5, @selector(containsObject:), arg1);
    goto label_0x227e80;

label_0x227e74: ;
    goto label_0x227e84;

label_0x227e7c: ;
    return 0;

label_0x227e80: ;
label_0x227e84: ;
    return (DYVal)DYVal();
}

// [0x227e98..0x227ed4] // Refs: NSDictionary
DYVal hook_or_fn_0x227e98(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2;
    DYVal cond;
    r1 = DYMsg(objc_getClass("NSDictionary"), @selector(class));
    r2 = DYCallSDK(objc_opt_isKindOfClass, arg0, r1, arg2, arg3);
    return ((cond != 0) ? DYVal(arg0 ) : DYVal(NSDictionary0__struct));
}

// [0x227ed4..0x227f94]
DYVal hook_or_fn_0x227ed4(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6;
    r1 = DYMsg(*(arg0 + 0x28), @selector(batch));
    if (r1 == arg0[0x20]) goto label_0x227f2c;
    return arg2;

label_0x227f2c: ;
    if (!arg1) goto label_0x227f50;
    r2 = DYMsg(arg0[0x20], @selector(current));
    if (!(r2 & 1)) goto label_0x227f78;
    r3 = DYMsg(arg0[0x20], @selector(setRosterReady:), 1);
    r4 = DYMsg(*(arg0 + 0x28), @selector(tick));
    goto label_0x227f1c;

label_0x227f50: ;
    r5 = DYMsg(@"补签暂停 · ", @selector(stringByAppendingString:), ((arg2 == 0) ? DYVal(@"名单读取未完成" ) : DYVal(arg2)));
    goto label_0x227f80;

label_0x227f78: ;
    r6 = DYMsg(*(arg0 + 0x28), @selector(finishBatch:), @"账号或日期已变化，请重新补签");
    if ((arg1 & 1)) goto label_0x227f1c;
    goto label_0x227f1c;

label_0x227f1c: ;
label_0x227f80: ;
    return (DYVal)DYVal();
}

// [0x227f94..0x228238] // Keys: DY778.AccountScopeChanged | Refs: DY778FansCheckinRosterRefresh, NSMutableArray, NSMutableDictionary, NSMutableSet
DYVal hook_or_fn_0x227f94(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12, r13, r14, r15, r16;
    DYVal r17, r18, r19, r20, r21, r22, r23, r24, r25, r26, r27, r28, r29, r30, r31, r32;
    DYVal r33, r34, r35, r36, r37, r38, r39, r40, r41;
    DYVal local_0x8;
    DYVal v30;
    r1 = DYMsg(objc_getClass("NSThread"), @selector(isMainThread));
    if (!(r1 & 1)) goto label_0x227ffc;
    r2 = hook_or_fn_0x211eb8(arg0, arg1, arg2, v30);
    if (!r2) goto label_0x227fe0;
    r3 = DYMsg(objc_getClass("UIApplication"), @selector(sharedApplication));
    r4 = DYMsg(r3, @selector(applicationState));
    if (!r4) goto label_0x228050;

label_0x227fe0: ;
    if (!arg2) goto label_0x228040;
    r5 = (arg2[0x10])(arg2, 0, @"账号已改变或应用不在前台，请重新刷新");
    goto label_0x228040;
    r6 = DYCallSDK(dispatch_async, dispatch_main_q, &local_0x8, @"账号已改变或应用不在前台，请重新刷新");

label_0x22803c: ;
    return arg0;

label_0x228050: ;
    r7 = DYMsg(g_data_0x88bb20, @selector(current));
    if (!r7) goto label_0x2280b8;
    r8 = DYMsg(g_data_0x88bb20, @selector(account));
    r9 = DYMsg(r8, @selector(isEqual:), arg0);
    if (!(r9 & 1)) goto label_0x2280b4;
    r10 = DYMsg(g_data_0x88bb20, @selector(generation));
    if (r10 != arg1) goto label_0x2280b8;
    if (!arg2) goto label_0x228040;
    r11 = DYMsg(g_data_0x88bb20, @selector(completions));
    r12 = DYMsg(arg2, @selector(copy));
    r13 = DYMsg(r11, @selector(addObject:), r12);
    goto label_0x22822c;

label_0x2280b8: ;
    r14 = DYMsg(g_data_0x88bb20, @selector(cancel));
    r15 = DYMsg(objc_getClass("DY778FansCheckinRosterRefresh"), @selector(new));
    r16 = DYMsg(r15, @selector(setAccount:), arg0);
    r17 = DYMsg(r15, @selector(setGeneration:), r12);
    r18 = DYMsg(objc_getClass("NSUUID"), @selector(UUID));
    r19 = DYMsg(r18, @selector(UUIDString));
    r20 = DYMsg(@"fans-roster.", @selector(stringByAppendingString:), r19);
    r21 = DYMsg(r15, @selector(setOwner:), r20);
    r22 = DYMsg(objc_getClass("NSMutableArray"), @selector(new));
    r23 = DYMsg(r15, @selector(setCompletions:), r22);
    r24 = DYMsg(objc_getClass("NSMutableSet"), @selector(new));
    r25 = DYMsg(r15, @selector(setSeenMembers:), r24);
    r26 = DYMsg(objc_getClass("NSMutableSet"), @selector(new));
    r27 = DYMsg(r15, @selector(setSeenPages:), r26);
    r28 = DYMsg(objc_getClass("NSMutableSet"), @selector(new));
    r29 = DYMsg(r15, @selector(setRevoked:), r28);
    r30 = DYMsg(objc_getClass("NSMutableDictionary"), @selector(new));
    r31 = DYMsg(r15, @selector(setConfirmed:), r30);
    g_data_0x88bb20 = r15;
    if (!arg2) goto label_0x2281bc;
    r32 = DYMsg(r15, @selector(completions));
    r33 = DYMsg(arg2, @selector(copy));
    r34 = DYMsg(r32, @selector(addObject:), r33);
    r35 = DYMsg(objc_getClass("NSNotificationCenter"), @selector(defaultCenter));
    r36 = DYMsg(r35, @selector(addObserver:selector:name:object:), r15, @selector(cancel), @"DY778.AccountScopeChanged", 0);
    r37 = DYMsg(r35, @selector(addObserver:selector:name:object:), r15, @selector(cancel), DYVal(UIApplicationWillResignActiveNotification), 0);
    r38 = hook_or_fn_0x2250fc(arg0, r15, @selector(cancel));
    r39 = DYMsg(r38, @selector(setObject:forKeyedSubscript:), @{@"message": @"正在分页读取官方已有粉丝团名单", @"state": @"loading"}, @"roster_refresh");
    r40 = hook_or_fn_0x225628(arg0, r38, @{@"message": @"正在分页读取官方已有粉丝团名单", @"state": @"loading"}, @"roster_refresh");
    r41 = DYMsg(r15, @selector(next));
    goto label_0x22803c;

label_0x227ffc: ;
label_0x228040: ;
label_0x2280b4: ;
label_0x2281bc: ;
label_0x22822c: ;
    return (DYVal)DYVal();
}

// [0x228238..0x228248]
DYVal hook_or_fn_0x228238(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    return hook_or_fn_0x227f94(arg0[0x20], arg1, arg2, arg3);
}

// [0x228878..0x22889c]
DYVal hook_or_fn_0x228878(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1;
    r1 = DYMsg(*(arg0 + 0x20), @selector(current));
    return r1;
}

// [0x22889c..0x228f20] // Refs: NSMutableSet, NSString
DYVal hook_or_fn_0x22889c(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12, r13, r14, r15, r16;
    DYVal r17, r18, r19, r20, r21, r22, r23, r24, r25, r26, r27, r28, r29, r30, r31, r32;
    DYVal r33, r34, r35, r36, r37, r38, r39, r40, r41, r42, r43, r44, r45, r46, r47, r48;
    DYVal r49, r50, r51, r52, r53, r54, r55, r56, r57, r58, r59, r60, r61, r62, r63, r64;
    DYVal r65, r66, r67, r68, r69, r70, r71, r72, r73, r74, r75, r76, r77, r78, r79, r80;
    DYVal local_0x28, local_0x50, local_0x90, local_0xd8;
    DYVal stack_chk_guard, v29, v30, v8;
    if (!*(arg0 + 0x20)) goto label_0x228f00;
    r1 = DYMsg(*(arg0 + 0x20), @selector(current));
    if (!r1) goto label_0x228f00;
    r2 = DYMsg(*(arg0 + 0x20), @selector(offset));
    if (r2 != arg0[0x28]) goto label_0x228f00;
    if (arg2) goto label_0x228970;
    r3 = hook_or_fn_0x22b08c(arg1, arg1, arg2, v30);
    if (!r3) goto label_0x228970;
    r4 = DYMsg(r3, @selector(objectForKeyedSubscript:), @"entries");
    r5 = DYMsg(r3, @selector(objectForKeyedSubscript:), @"has_more");
    r6 = DYMsg(r5, @selector(boolValue));
    r7 = DYMsg(r3, @selector(objectForKeyedSubscript:), @"received_count");
    r8 = DYMsg(r7, @selector(unsignedIntegerValue));
    if (r8 < 51) goto label_0x228984;
    r9 = DYMsg(*(arg0 + 0x20), @selector(finish:message:), 0, @"官方分页数量超出请求范围，已有名单保留");
    goto label_0x228ef8;

label_0x228970: ;
    r10 = DYMsg(*(arg0 + 0x20), @selector(finish:message:), 0, @"官方名单读取失败或格式未知，已有名单保留");
    goto label_0x228f00;

label_0x228984: ;
    r11 = DYMsg(r3, @selector(objectForKeyedSubscript:), @"membership_complete");
    r12 = DYMsg(r11, @selector(boolValue));
    if ((r12 & 1)) goto label_0x2289c0;
    r13 = DYMsg(*(arg0 + 0x20), @selector(setUnresolved:), 1);

label_0x2289c0: ;
    r14 = DYMsg(r4, @selector(countByEnumeratingWithState:objects:count:), &local_0x90, (v29 - 0xe8), 16);
    if (!r14) goto label_0x228a90;

label_0x2289ec: ;
    if ((*DYVal(v8)) == (*DYVal(v8))) goto label_0x2289fc;
    r15 = DYCallSDK(objc_enumerationMutation, r4);

label_0x2289fc: ;
    r16 = DYMsg(v8[0], @selector(objectForKeyedSubscript:), @"uid");
    r17 = DYMsg(*(arg0 + 0x20), @selector(seenMembers));
    r18 = DYMsg(r17, @selector(addObject:), r16);
    r19 = DYMsg(*(arg0 + 0x20), @selector(confirmed));
    r20 = DYMsg(r19, @selector(setObject:forKeyedSubscript:), v8[0], r16);
    r21 = DYMsg(*(arg0 + 0x20), @selector(revoked));
    r22 = DYMsg(r21, @selector(containsObject:), r16);
    if (!r22) goto label_0x228a74;
    r23 = DYMsg(*(arg0 + 0x20), @selector(setUnresolved:), 1);
    if ((0 + 1) < r14) goto label_0x2289f0;
    r24 = DYMsg(r4, @selector(countByEnumeratingWithState:objects:count:), &local_0x90, (v29 - 0xe8), 16);
    if (r24) goto label_0x2289ec;
    r25 = DYMsg(r3, @selector(objectForKeyedSubscript:), @"revoked");
    r26 = DYMsg(r25, @selector(countByEnumeratingWithState:objects:count:), &local_0x50, &local_0xd8, 16);
    if (!r26) goto label_0x228b48;

label_0x228ac8: ;
    if ((*DYVal(v8)) == (*DYVal(v8))) goto label_0x228ad8;
    r27 = DYCallSDK(objc_enumerationMutation, r25);

label_0x228ad8: ;
    r28 = DYMsg(*(arg0 + 0x20), @selector(revoked));
    r29 = DYMsg(r28, @selector(addObject:), v8[0]);
    r30 = DYMsg(*(arg0 + 0x20), @selector(confirmed));
    r31 = DYMsg(r30, @selector(objectForKeyedSubscript:), v8[0]);
    if (!r31) goto label_0x228b30;
    r32 = DYMsg(*(arg0 + 0x20), @selector(setUnresolved:), 1);
    if ((0 + 1) < r26) goto label_0x228acc;
    r33 = DYMsg(r25, @selector(countByEnumeratingWithState:objects:count:), &local_0x50, &local_0xd8, 16);
    if (r33) goto label_0x228ac8;
    r34 = DYMsg(*(arg0 + 0x20), @selector(account));
    r35 = hook_or_fn_0x2250fc(r34, &local_0x50, &local_0xd8);
    r36 = DYMsg(r35, @selector(objectForKeyedSubscript:), @"entries");
    r37 = DYMsg(r36, @selector(valueForKey:), @"uid");
    r38 = DYMsg(objc_getClass("NSMutableSet"), @selector(setWithArray:), r37);
    r39 = DYMsg(r4, @selector(valueForKey:), @"uid");
    r40 = DYMsg(r38, @selector(addObjectsFromArray:), r39);
    r41 = DYMsg(*(arg0 + 0x20), @selector(revoked));
    r42 = DYMsg(r38, @selector(minusSet:), r41);
    r43 = DYMsg(*(arg0 + 0x20), @selector(account));
    r44 = DYMsg(*(arg0 + 0x20), @selector(revoked));
    r45 = DYMsg(r44, @selector(allObjects));
    r46 = hook_or_fn_0x228f20(r43, r4, r45, 0);
    r47 = DYMsg(*(arg0 + 0x20), @selector(pages));
    r48 = DYMsg(*(arg0 + 0x20), @selector(setPages:), (r47 + 1));
    r49 = DYMsg(*(arg0 + 0x20), @selector(offset));
    r50 = DYMsg(*(arg0 + 0x20), @selector(setOffset:), (r49 + 0x32));
    r51 = DYMsg(r38, @selector(count));
    if (r51 < 0x3e9) goto label_0x228c8c;
    r52 = DYMsg(*(arg0 + 0x20), @selector(finish:message:), 0, @"名单达到1000位保存上限，未声明全部导入");
    goto label_0x228ef0;

label_0x228c8c: ;
    r53 = DYMsg(r4, @selector(valueForKey:), @"uid");
    r54 = DYMsg(r53, @selector(sortedArrayUsingSelector:), @selector(compare:));
    r55 = DYMsg(r3, @selector(objectForKeyedSubscript:), @"revoked");
    r56 = DYMsg(r55, @selector(sortedArrayUsingSelector:), @selector(compare:));
    r57 = DYMsg(r54, @selector(componentsJoinedByString:), @",");
    r58 = DYMsg(r56, @selector(componentsJoinedByString:), @",");
    r59 = DYMsg(objc_getClass("NSString"), @selector(stringWithFormat:), @"%@|%@");
    if ((((r8 != 0) ? DYVal(0 ) : DYVal(r6)) & 1)) goto label_0x228d90;
    r60 = DYMsg(r54, @selector(count));
    if (r60) goto label_0x228d6c;
    r61 = DYMsg(r56, @selector(count));
    if (!r61) goto label_0x228da4;

label_0x228d6c: ;
    r62 = DYMsg(*(arg0 + 0x20), @selector(seenPages));
    r63 = DYMsg(r62, @selector(containsObject:), r59);
    if (!r63) goto label_0x228da4;

label_0x228d90: ;
    r64 = DYMsg(*(arg0 + 0x20), @selector(finish:message:), 0, @"官方名单分页未前进，已停止并保留已读取主播；明确退出项已移除");
    goto label_0x228ee4;
    r65 = DYMsg(r54, @selector(count));
    if (r65) goto label_0x228db4;
    r66 = DYMsg(r56, @selector(count));
    if (!r66) goto label_0x228dcc;

label_0x228db4: ;
    r67 = DYMsg(*(arg0 + 0x20), @selector(seenPages));
    r68 = DYMsg(r67, @selector(addObject:), r59);

label_0x228dcc: ;
    if (!(r6 & 1)) goto label_0x228e00;
    r69 = DYCallSDK(dispatch_async, dispatch_main_q, &local_0x28);
    goto label_0x228ee0;

label_0x228e00: ;
    r70 = DYMsg(*(arg0 + 0x20), @selector(unresolved));
    if (!r70) goto label_0x228e18;
    goto label_0x228d98;

label_0x228e18: ;
    r71 = DYMsg(*(arg0 + 0x20), @selector(account));
    r72 = DYMsg(*(arg0 + 0x20), @selector(confirmed));
    r73 = DYMsg(r72, @selector(allValues));
    r74 = DYMsg(*(arg0 + 0x20), @selector(revoked));
    r75 = DYMsg(r74, @selector(allObjects));
    r76 = hook_or_fn_0x228f20(r71, r73, r75, 1);
    r77 = DYMsg(*(arg0 + 0x20), @selector(confirmed));
    r78 = DYMsg(r77, @selector(count));
    r79 = DYMsg(objc_getClass("NSString"), @selector(stringWithFormat:), @"已读完官方名单，当前%lu位已有灯牌主播；已移除失效选择");
    r80 = DYMsg(*(arg0 + 0x20), @selector(finish:message:), 1, r79);

label_0x228ee0: ;

label_0x228ef0: ;
    if (stack_chk_guard != v8) goto label_0x228f1c;
    return arg1;

label_0x228f1c: ;

label_0x2289f0: ;
label_0x228a74: ;
label_0x228a90: ;
label_0x228acc: ;
label_0x228b30: ;
label_0x228b48: ;
label_0x228d98: ;
label_0x228da4: ;
label_0x228ee4: ;
label_0x228ef8: ;
label_0x228f00: ;
    return (DYVal)DYVal();
}

// [0x228f20..0x2295f4] // Refs: NSDictionary, NSMutableArray, NSMutableDictionary
DYVal hook_or_fn_0x228f20(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12, r13, r14, r15, r16;
    DYVal r17, r18, r19, r20, r21, r22, r23, r24, r25, r26, r27, r28, r29, r30, r31, r32;
    DYVal r33, r34, r35, r36, r37, r38, r39, r40, r41, r42, r43, r44, r45, r46, r47, r48;
    DYVal r49, r50, r51, r52, r53, r54, r55, r56, r57, r58, r59, r60, r61, r62, r63, r64;
    DYVal r65, r66, r67, r68, r69, r70, r71, r72;
    DYVal local_0x110, local_0x150, local_0x190, local_0x1d0, local_0x210, local_0x290, local_0x310, local_0x390, local_0x410, local_0x490, local_0x50, local_0x90;
    DYVal local_0xd0;
    DYVal stack_chk_guard, v29, v8;
    r1 = hook_or_fn_0x2250fc(arg0, arg1, arg2, arg3);
    r2 = DYMsg(objc_getClass("NSMutableDictionary"), @selector(new));
    r3 = DYMsg(objc_getClass("NSMutableDictionary"), @selector(new));
    r4 = DYMsg(r1, @selector(objectForKeyedSubscript:), @"entries");
    r5 = DYMsg(r4, @selector(countByEnumeratingWithState:objects:count:), &local_0x190, &local_0x490, 16);
    if (!r5) goto label_0x229048;

label_0x228fc8: ;

label_0x228fcc: ;
    if ((*DYVal(v8)) == (*stack_chk_guard)) goto label_0x228fdc;
    r6 = DYCallSDK(objc_enumerationMutation, r4);

label_0x228fdc: ;
    r7 = DYMsg(objc_getClass("NSDictionary"), @selector(class));
    r8 = DYCallSDK(objc_opt_isKindOfClass, v8[0], r7);
    if (!(r8 & 1)) goto label_0x22902c;
    r9 = DYMsg(v8[0], @selector(objectForKeyedSubscript:), @"uid");
    if (!r9) goto label_0x22902c;
    r10 = DYMsg(v8[0], @selector(objectForKeyedSubscript:), @"uid");
    r11 = DYMsg(r3, @selector(setObject:forKeyedSubscript:), v8[0], r10);
    if ((0 + 1) < r5) goto label_0x228fcc;
    r12 = DYMsg(r4, @selector(countByEnumeratingWithState:objects:count:), &local_0x190, &local_0x490, 16);
    if (r12) goto label_0x228fc8;
    if ((arg3 & 1)) goto label_0x2290e4;
    r13 = DYMsg(r3, @selector(allValues));
    r14 = DYMsg(r13, @selector(countByEnumeratingWithState:objects:count:), &local_0x150, &local_0x410, 16);
    if (!r14) goto label_0x2290e0;

label_0x229088: ;

label_0x22908c: ;
    if ((*DYVal(v8)) == (*DYVal(v8))) goto label_0x22909c;
    r15 = DYCallSDK(objc_enumerationMutation, r13);

label_0x22909c: ;
    r16 = DYMsg(v8[0], @selector(objectForKeyedSubscript:), @"uid");
    r17 = DYMsg(r2, @selector(setObject:forKeyedSubscript:), v8[0], r16);
    if ((0 + 1) < r14) goto label_0x22908c;
    r18 = DYMsg(r13, @selector(countByEnumeratingWithState:objects:count:), &local_0x150, &local_0x410, 16);
    if (r18) goto label_0x229088;
    r19 = DYMsg(arg2, @selector(countByEnumeratingWithState:objects:count:), &local_0x110, &local_0x390, 16);
    if (!r19) goto label_0x229144;

label_0x229108: ;

label_0x22910c: ;
    if ((*DYVal(v8)) == (*DYVal(v8))) goto label_0x22911c;
    r20 = DYCallSDK(objc_enumerationMutation, arg2);

label_0x22911c: ;
    r21 = DYMsg(r2, @selector(removeObjectForKey:), v8[0]);
    if ((0 + 1) < r19) goto label_0x22910c;
    r22 = DYMsg(arg2, @selector(countByEnumeratingWithState:objects:count:), &local_0x110, &local_0x390, 16);
    if (r22) goto label_0x229108;

label_0x229144: ;
    r23 = DYMsg((0 + 1), @selector(countByEnumeratingWithState:objects:count:), &local_0xd0, &local_0x310, 16);
    if (!r23) goto label_0x2293f8;

label_0x229184: ;

label_0x229188: ;
    if ((*DYVal(v8)) == (*DYVal(v8))) goto label_0x229198;
    r24 = DYCallSDK(objc_enumerationMutation, (0 + 1));

label_0x229198: ;
    r25 = DYMsg(v8[0], @selector(objectForKeyedSubscript:), @"uid");
    r26 = DYMsg((*DYVal(v8)), @selector(objectForKeyedSubscript:), @"hiddenMembers");
    r27 = DYMsg(r26, @selector(containsObject:), r25);
    if ((r27 & 1)) goto label_0x2293d0;
    r28 = DYMsg(arg2, @selector(containsObject:), r25);
    if ((r28 & 1)) goto label_0x2293d0;
    r29 = DYMsg(r2, @selector(objectForKeyedSubscript:), r25);
    if (!r29) goto label_0x229208;
    goto label_0x229224;
    r30 = DYMsg((*DYVal(v8)), @selector(count));
    if (r30 > 0x3e7) goto label_0x2293d4;

label_0x229224: ;
    r31 = DYMsg(r3, @selector(objectForKeyedSubscript:), r25);
    if (!r31) goto label_0x2293a0;
    r32 = DYMsg(v8[0], @selector(mutableCopy));
    r33 = DYMsg(v8[0], @selector(objectForKeyedSubscript:), @"uid");
    r34 = DYMsg(v8[0], @selector(objectForKeyedSubscript:), @"name");
    r35 = hook_or_fn_0x2295fc(r34, r33, @"name");
    if (!r35) goto label_0x2292d4;
    r36 = DYMsg(r31, @selector(objectForKeyedSubscript:), @"name");
    r37 = hook_or_fn_0x2295fc(r36, r33, @"name");
    if ((r37 & 1)) goto label_0x2292d8;
    r38 = DYMsg(r31, @selector(objectForKeyedSubscript:), @"name");
    r39 = DYMsg(r32, @selector(setObject:forKeyedSubscript:), r38, @"name");

label_0x2292d8: ;
    r40 = DYMsg(@[@"level", @"lamp_status", @"avatarURLs"], @selector(countByEnumeratingWithState:objects:count:), &local_0x1d0, (v29 - 0xe0), 16);
    if (!r40) goto label_0x229378;

label_0x2292f8: ;

label_0x2292fc: ;
    if ((*DYVal(v8)) == (*DYVal(v8))) goto label_0x22930c;
    r41 = DYCallSDK(objc_enumerationMutation, @[@"level", @"lamp_status", @"avatarURLs"]);

label_0x22930c: ;
    r42 = DYMsg(r32, @selector(objectForKeyedSubscript:), v8[0]);
    if (r42) goto label_0x22935c;
    r43 = DYMsg(r31, @selector(objectForKeyedSubscript:), v8[0]);
    if (!r43) goto label_0x229360;
    r44 = DYMsg(r31, @selector(objectForKeyedSubscript:), v8[0]);
    r45 = DYMsg(r32, @selector(setObject:forKeyedSubscript:), r44, v8[0]);
    if ((0 + 1) < r40) goto label_0x2292fc;
    r46 = DYMsg(@[@"level", @"lamp_status", @"avatarURLs"], @selector(countByEnumeratingWithState:objects:count:), &local_0x1d0, (v29 - 0xe0), 16);
    if (r46) goto label_0x2292f8;
    r47 = DYMsg(r32, @selector(copy));
    goto label_0x2293a8;

label_0x2293a0: ;
    r48 = DYMsg(r2, @selector(setObject:forKeyedSubscript:), v8[0], r25);
    if ((0 + 1) < r23) goto label_0x229188;
    r49 = DYMsg((*DYVal(v8)), @selector(countByEnumeratingWithState:objects:count:), &local_0xd0, &local_0x310, 16);
    if (r49) goto label_0x229184;

label_0x2293f8: ;
    r50 = DYMsg(objc_getClass("NSMutableArray"), @selector(new));
    r51 = DYMsg(r32, @selector(objectForKeyedSubscript:), @"selected");
    r52 = DYMsg(r51, @selector(countByEnumeratingWithState:objects:count:), &local_0x90, &local_0x290, 16);
    if (!r52) goto label_0x229488;

label_0x229438: ;
    if ((*DYVal(v8)) == @selector(iconOnlyMode)) goto label_0x229448;
    r53 = DYCallSDK(objc_enumerationMutation, r51);

label_0x229448: ;
    r54 = DYMsg(r2, @selector(objectForKeyedSubscript:), v8[0]);
    if (!r54) goto label_0x22946c;
    r55 = DYMsg(r50, @selector(addObject:), v8[0]);
    if ((0 + 1) < r52) goto label_0x22943c;
    r56 = DYMsg(r51, @selector(countByEnumeratingWithState:objects:count:), &local_0x90, &local_0x290, 16);
    if (r56) goto label_0x229438;
    r57 = DYMsg(objc_getClass("NSMutableDictionary"), @selector(new));
    r58 = DYMsg(r2, @selector(countByEnumeratingWithState:objects:count:), &local_0x50, &local_0x210, 16);
    if (!r58) goto label_0x2294fc;

label_0x2294ac: ;
    if ((*DYVal(v8)) == @selector(iconOnlyMode)) goto label_0x2294bc;
    r59 = DYCallSDK(objc_enumerationMutation, r2);

label_0x2294bc: ;
    r60 = hook_or_fn_0x22bf8c(v8[0]);
    if (!r60) goto label_0x2294e0;
    r61 = DYMsg(r57, @selector(setObject:forKeyedSubscript:), r60, v8[0]);
    if ((0 + 1) < r58) goto label_0x2294b0;
    r62 = DYMsg(r2, @selector(countByEnumeratingWithState:objects:count:), &local_0x50, &local_0x210, 16);
    if (r62) goto label_0x2294ac;
    r63 = DYMsg(r2, @selector(allValues));
    r64 = DYMsg(r63, @selector(sortedArrayUsingComparator:), __global_block_0x229664);
    r65 = DYMsg(r1, @selector(objectForKeyedSubscript:), @"entries");
    r66 = DYMsg(r64, @selector(isEqual:), r65);
    if (!(r66 & 1)) goto label_0x22957c;
    r67 = DYMsg(r1, @selector(objectForKeyedSubscript:), @"selected");
    r68 = DYMsg(r50, @selector(isEqual:), r67);
    if (!(r68 & 1)) goto label_0x229584;
    goto label_0x2295b8;

label_0x229584: ;
    r69 = DYMsg(r1, @selector(setObject:forKeyedSubscript:), r64, @"entries");
    r70 = DYMsg(r1, @selector(setObject:forKeyedSubscript:), r50, @"selected");
    r71 = DYMsg(r1, @selector(setObject:forKeyedSubscript:), r57, @"templates");
    r72 = hook_or_fn_0x225628(arg0, r1, r57, @"templates");
    if (stack_chk_guard != v8) goto label_0x2295f0;
    return arg0;

label_0x2295f0: ;

label_0x22902c: ;
label_0x229048: ;
label_0x2290e0: ;
label_0x2290e4: ;
label_0x229208: ;
label_0x2292d4: ;
label_0x22935c: ;
label_0x229360: ;
label_0x229378: ;
label_0x2293a8: ;
label_0x2293d0: ;
label_0x2293d4: ;
label_0x22943c: ;
label_0x22946c: ;
label_0x229488: ;
label_0x2294b0: ;
label_0x2294e0: ;
label_0x2294fc: ;
label_0x22957c: ;
label_0x2295b8: ;
    return (DYVal)DYVal();
}

// [0x2295f4..0x2295fc]
DYVal hook_or_fn_0x2295f4(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    return DYMsg(arg0[0x20], @selector(next));
}

// [0x2295fc..0x229664]
DYVal hook_or_fn_0x2295fc(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4;
    r1 = DYMsg(arg0, @selector(length));
    if (!r1) goto label_0x229624;
    r2 = DYMsg(arg0, @selector(isEqual:), arg1);
    if (!(r2 & 1)) goto label_0x22962c;

label_0x229624: ;
    goto label_0x229650;

label_0x22962c: ;
    r3 = DYMsg(@"主播 ", @selector(stringByAppendingString:), arg1);
    r4 = DYMsg(arg0, @selector(isEqual:), r3);
    return r4;

label_0x229650: ;
    return (DYVal)DYVal();
}

// [0x229664..0x2296c0] // GlobalBlock struct @ 0x743ba0
DYVal __global_block_invoke_0x229664(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3;
    r1 = DYMsg(arg1, @selector(objectForKeyedSubscript:), @"name");
    r2 = DYMsg(arg2, @selector(objectForKeyedSubscript:), @"name");
    r3 = DYMsg(r1, @selector(compare:), r2);
    return r3;
}

// [0x2296c0..0x2296e0]
DYVal hook_or_fn_0x2296c0(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1;
    r1 = DYMsg(*(arg0 + 0x20), @selector(tick));
    return *(arg0 + 0x20);
}

// [0x2296e0..0x2297c8] // Keys: DY778.AccountScopeChanged, DYInsSparkPreferencesChangedNotification | Refs: DY778FansCheckinRunner, NSNotificationCenter, NSThread
DYVal hook_or_fn_0x2296e0(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9;
    DYVal v0;
    r1 = DYMsg(objc_getClass("NSThread"), @selector(isMainThread));
    if (!(r1 & 1)) goto label_0x2297b4;
    r2 = hook_or_fn_0x22f570(r1, arg1, arg2, arg3);
    if (g_data_0x88e2b8) goto label_0x2297ac;
    r3 = DYMsg(objc_getClass("DY778FansCheckinRunner"), @selector(new));
    g_data_0x88e2b8 = r3;
    r4 = DYMsg(objc_getClass("NSNotificationCenter"), @selector(defaultCenter));
    r5 = DYMsg(r4, @selector(addObserver:selector:name:object:), g_data_0x88e2b8, @selector(refresh), DYVal(UIApplicationDidBecomeActiveNotification), 0);
    r6 = DYMsg(r4, @selector(addObserver:selector:name:object:), g_data_0x88e2b8, @selector(inactive), DYVal(UIApplicationWillResignActiveNotification), 0);
    r7 = DYMsg(r4, @selector(addObserver:selector:name:object:), g_data_0x88e2b8, @selector(refresh), @"DY778.AccountScopeChanged", 0);
    r8 = DYMsg(r4, @selector(addObserver:selector:name:object:), g_data_0x88e2b8, @selector(refresh), DYVal(UIApplicationSignificantTimeChangeNotification), 0);
    r9 = DYMsg(r4, @selector(addObserver:selector:name:object:), g_data_0x88e2b8, @selector(preferencesChanged), @"DYInsSparkPreferencesChangedNotification", 0);

label_0x2297ac: ;
    return DYMsg(v0, @selector(refresh));
    return DYCallSDK(dispatch_async, dispatch_main_q, __global_block_0x2297c8);

label_0x2297b4: ;
    return (DYVal)DYVal();
}

// [0x2297c8..0x2297cc] // GlobalBlock struct @ 0x743b80
DYVal __global_block_invoke_0x2297c8(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    return hook_or_fn_0x2296e0(arg0, arg1, arg2, arg3);
}

// [0x2297cc..0x229994] // Refs: DY778FansCheckinBatch, NSDate, NSNotificationCenter, NSOrderedSet
DYVal hook_or_fn_0x2297cc(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12, r13, r14, r15, r16;
    DYVal r17, r18, r19, r20, r21, r22, r23, r24, r25, r26;
    DYVal local_0x0;
    DYVal v30;
    r1 = DYMsg(objc_getClass("NSThread"), @selector(isMainThread));
    if (!(r1 & 1)) goto label_0x22993c;
    r2 = hook_or_fn_0x211eb8(arg0, arg1, v30, arg3);
    if (!r2) goto label_0x22996c;
    r3 = DYMsg(objc_getClass("UIApplication"), @selector(sharedApplication));
    r4 = DYMsg(r3, @selector(applicationState));
    if (r4) goto label_0x22996c;
    r5 = DYMsg(g_data_0x88e2b8, @selector(batch));
    if (r5) goto label_0x22996c;
    r6 = hook_or_fn_0x2250fc(arg0, arg1, v30, arg3);
    r7 = DYMsg(r6, @selector(objectForKeyedSubscript:), @"selected");
    r8 = DYMsg(r7, @selector(count));
    if (!r8) goto label_0x229978;
    if (g_data_0x88e2b8) goto label_0x22986c;
    r9 = hook_or_fn_0x2296e0(r8, arg1, @"selected", arg3);

label_0x22986c: ;
    r10 = DYMsg(objc_getClass("DY778FansCheckinBatch"), @selector(new));
    r11 = DYMsg(r10, @selector(setAccount:), arg0);
    r12 = DYMsg(r10, @selector(setGeneration:), arg1);
    r13 = DYMsg(objc_getClass("NSDate"), @selector(date));
    r14 = hook_or_fn_0x229c48(r13, arg1);
    r15 = DYMsg(r10, @selector(setDay:), r14);
    r16 = DYMsg(DYMsg(objc_getClass("NSOrderedSet"), @selector(alloc)), @selector(initWithArray:), r7);
    r17 = DYMsg(r16, @selector(array));
    r18 = DYMsg(r17, @selector(mutableCopy));
    r19 = DYMsg(r10, @selector(setRemaining:), r18);
    r20 = DYMsg(g_data_0x88e2b8, @selector(setBatch:), r10);
    r21 = DYMsg(g_data_0x88e2b8, @selector(scheduleTimer));
    r22 = DYMsg(objc_getClass("NSNotificationCenter"), @selector(defaultCenter));
    r23 = DYMsg(r22, @selector(postNotificationName:object:), @"DY778FansCheckinChanged", 0);
    r24 = DYMsg(g_data_0x88e2b8, @selector(tick));
    goto label_0x22998c;
    r25 = DYCallSDK(dispatch_async, dispatch_main_q, &local_0x0, @"DY778FansCheckinChanged", 0);

label_0x229968: ;
    return arg0;

label_0x229978: ;
    r26 = hook_or_fn_0x192894(@"fansCheckin", @"请先勾选需要补签的主播", 0, 0);

label_0x22998c: ;
    goto label_0x229968;

label_0x22993c: ;
label_0x22996c: ;
    return (DYVal)DYVal();
}

// [0x229994..0x2299a0]
DYVal hook_or_fn_0x229994(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal v8;
    return hook_or_fn_0x2297cc(v8, arg1, arg2, arg3);
}

// [0x2299a0..0x229c0c] // Refs: NSDictionary, NSMutableOrderedSet, NSMutableSet, NSNumber
DYVal hook_or_fn_0x2299a0(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12, r13, r14, r15, r16;
    DYVal r17, r18, r19, r20, r21, r22, r23, r24, r25, r26, r27, r28, r29, r30;
    DYVal local_0x30, local_0x70, local_0xb0;
    DYVal stack_chk_guard, v29, v4, v8;
    r1 = DYMsg(objc_getClass("NSThread"), @selector(isMainThread));
    if (!r1) goto label_0x229bec;
    r2 = DYMsg(arg0, @selector(length));
    if (!r2) goto label_0x229bec;
    r3 = hook_or_fn_0x211eb8(arg0, arg1, arg2, arg3);
    if (arg3 > 0x59f) goto label_0x229bec;
    if (!r3) goto label_0x229bec;
    r4 = hook_or_fn_0x2250fc(arg0, arg1, arg2, arg3);
    r5 = DYMsg(objc_getClass("NSMutableSet"), @selector(new));
    r6 = DYMsg(r4, @selector(objectForKeyedSubscript:), @"entries");
    r7 = DYMsg(r6, @selector(countByEnumeratingWithState:objects:count:), &local_0x70, (v29 - 0xe0), 16);
    if (!r7) goto label_0x229ae0;

label_0x229a58: ;
    if ((*DYVal(v8)) == @selector(iconOnlyMode)) goto label_0x229a68;
    r8 = DYCallSDK(objc_enumerationMutation, r6);

label_0x229a68: ;
    r9 = DYMsg(objc_getClass("NSDictionary"), @selector(class));
    r10 = DYCallSDK(objc_opt_isKindOfClass, v8[0], r9);
    if (!(r10 & 1)) goto label_0x229ac8;
    r11 = DYMsg(v8[0], @selector(objectForKeyedSubscript:), @"uid");
    r12 = DYMsg(objc_getClass("NSString"), @selector(class));
    r13 = DYCallSDK(objc_opt_isKindOfClass, r11, r12, @"uid");
    if (!(r13 & 1)) goto label_0x229ac8;
    r14 = DYMsg(v8[0], @selector(objectForKeyedSubscript:), @"uid");
    r15 = DYMsg(r5, @selector(addObject:), r14);
    if ((0 + 1) < r7) goto label_0x229a5c;
    r16 = DYMsg(r6, @selector(countByEnumeratingWithState:objects:count:), &local_0x70, (v29 - 0xe0), 16);
    if (r16) goto label_0x229a58;
    r17 = DYMsg(objc_getClass("NSMutableOrderedSet"), @selector(new));
    r18 = DYMsg(@selector(iconOnlyMode), @selector(countByEnumeratingWithState:objects:count:), &local_0x30, &local_0xb0, 16);
    if (!r18) goto label_0x229b50;

label_0x229b14: ;
    if ((*DYVal(v8)) == objc_getClass("TKKSChatBackingState")) goto label_0x229b24;
    r19 = DYCallSDK(objc_enumerationMutation, @selector(iconOnlyMode));
    r20 = DYMsg(r5, @selector(containsObject:), (*DYVal(v8))[0]);
    if (!r20) goto label_0x229b38;
    r21 = DYMsg(r17, @selector(addObject:), (*DYVal(v8))[0]);
    if ((0 + 1) < r18) goto label_0x229b18;
    r22 = DYMsg(@selector(iconOnlyMode), @selector(countByEnumeratingWithState:objects:count:), &local_0x30, &local_0xb0, 16);
    if (r22) goto label_0x229b14;
    r23 = DYMsg(r17, @selector(array));
    r24 = DYMsg(r4, @selector(setObject:forKeyedSubscript:), r23, @"selected");
    r25 = DYMsg(objc_getClass("NSNumber"), @selector(numberWithInteger:), arg3);
    r26 = DYMsg(r4, @selector(setObject:forKeyedSubscript:), r25, @"minutes");
    r27 = DYMsg(objc_getClass("NSNumber"), @selector(numberWithBool:), v4);
    r28 = DYMsg(r4, @selector(setObject:forKeyedSubscript:), r27, @"enabled");
    r29 = hook_or_fn_0x225628(@selector(iconOnlyMode), r4, r27, @"enabled");
    r30 = hook_or_fn_0x2296e0(r29, r4, r27, @"enabled");
    if (stack_chk_guard != (*DYVal(v8))) goto label_0x229c08;
    return @selector(iconOnlyMode);

label_0x229c08: ;

label_0x229a5c: ;
label_0x229ac8: ;
label_0x229ae0: ;
label_0x229b18: ;
label_0x229b24: ;
label_0x229b38: ;
label_0x229b50: ;
label_0x229bec: ;
    return (DYVal)DYVal();
}

// [0x229c0c..0x229c48]
DYVal hook_or_fn_0x229c0c(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1;
    DYVal v0;
    r1 = hook_or_fn_0x211eb8(arg0[0x20], arg0[0x38], arg2, arg3);
    if (!r1) goto label_0x229c40;
    return hook_or_fn_0x228f20(r1, arg0[0x38], arg0[0x30], 0);

label_0x229c40: ;
    return v0;
}

// [0x229c48..0x229cfc] // Refs: NSCalendar, NSDateFormatter, NSLocale, NSTimeZone
DYVal hook_or_fn_0x229c48(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9;
    r1 = DYMsg(objc_getClass("NSDateFormatter"), @selector(new));
    r2 = DYMsg(DYMsg(objc_getClass("NSLocale"), @selector(alloc)), @selector(initWithLocaleIdentifier:), @"en_US_POSIX");
    r3 = DYMsg(r1, @selector(setLocale:), r2);
    r4 = DYMsg(DYMsg(objc_getClass("NSCalendar"), @selector(alloc)), @selector(initWithCalendarIdentifier:), DYVal(NSCalendarIdentifierGregorian));
    r5 = DYMsg(r1, @selector(setCalendar:), r4);
    r6 = DYMsg(objc_getClass("NSTimeZone"), @selector(localTimeZone));
    r7 = DYMsg(r1, @selector(setTimeZone:), r6);
    r8 = DYMsg(r1, @selector(setDateFormat:), @"yyyy-MM-dd");
    r9 = DYMsg(r1, @selector(stringFromDate:), arg0);
    return r9;
}

// [0x229cfc..0x22a150] // Refs: NSURL, NSURLComponents
DYVal hook_or_fn_0x229cfc(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12, r13, r14, r15, r16;
    DYVal r17, r18, r19, r20, r21, r22, r23, r24, r25, r26, r27, r28, r29, r30, r31, r32;
    DYVal r33, r34, r35, r36, r37, r38, r39, r40, r41, r42, r43, r44, r45, r46, r47;
    DYVal local_0x20, local_0x60;
    DYVal stack_chk_guard, v0, v1, v8;
    r1 = DYMsg(objc_getClass("NSURL"), @selector(class));
    r2 = DYCallSDK(objc_opt_isKindOfClass, arg0, r1, arg2, arg3);
    if (!(r2 & 1)) goto label_0x229d34;
    r3 = DYMsg(arg0, @selector(absoluteString));
    goto label_0x229d44;

label_0x229d34: ;
    r4 = hook_or_fn_0x22a150(arg0);
    r5 = DYMsg(r4, @selector(length));
    if (!r5) goto label_0x229d70;
    r6 = DYMsg(r4, @selector(length));
    if (r6 > 0x4000) goto label_0x229d70;
    r7 = DYMsg(r4, @selector(rangeOfString:), @"://");
    if (r7 != 9223372036854775807) goto label_0x229d90;

label_0x229d70: ;
    if (stack_chk_guard != v8) goto label_0x22a14c;
    return 0;

label_0x229d90: ;
    r8 = DYMsg(r4, @selector(length));
    r9 = DYMsg(r4, @selector(rangeOfString:options:range:), @"/", 0, (v0 + v1));
    if (r9 != 9223372036854775807) goto label_0x229dc0;
    goto label_0x229dd4;
    r10 = DYMsg(r4, @selector(substringFromIndex:), r9);

label_0x229dd4: ;
    r11 = DYMsg(r10, @selector(componentsSeparatedByString:), @"?");
    r12 = DYMsg(r11, @selector(firstObject));
    r13 = DYMsg(r12, @selector(containsString:), @"%");
    if ((r13 & 1)) goto label_0x229e34;
    r14 = DYMsg(r12, @selector(containsString:), @"..");
    if ((r14 & 1)) goto label_0x229e34;
    r15 = DYMsg(r12, @selector(containsString:), @"//");
    if (!(r15 & 1)) goto label_0x229e40;

label_0x229e34: ;
    goto label_0x229d74;

label_0x229e40: ;
    r16 = DYMsg(objc_getClass("NSURLComponents"), @selector(componentsWithString:), r4);
    r17 = DYMsg(r16, @selector(scheme));
    r18 = DYMsg(r17, @selector(lowercaseString));
    r19 = DYMsg(r18, @selector(isEqual:), @"https");
    if (!r19) goto label_0x229ec0;
    r20 = DYMsg(r16, @selector(user));
    r21 = DYMsg(r20, @selector(length));
    if (r21) goto label_0x229eb8;
    r22 = DYMsg(r16, @selector(password));
    r23 = DYMsg(r22, @selector(length));
    if (!r23) goto label_0x229ed4;

label_0x229eb8: ;

label_0x229ebc: ;
    goto label_0x229e38;

label_0x229ed4: ;
    r24 = DYMsg(r16, @selector(port));
    if (!r24) goto label_0x229f28;
    r25 = DYMsg(r16, @selector(port));
    r26 = DYMsg(r25, @selector(integerValue));
    if (r26 == 0x1bb) goto label_0x229f38;
    goto label_0x22a0f4;

label_0x229f38: ;
    r27 = DYMsg(r16, @selector(host));
    r28 = DYMsg(r27, @selector(lowercaseString));
    r29 = DYMsg(r28, @selector(isEqual:), @"fandom.starplaylet.com");
    r30 = DYMsg(@[@"douyin.com", @"amemv.com", @"snssdk.com"], @selector(countByEnumeratingWithState:objects:count:), &local_0x20, &local_0x60, 16);
    if (!r30) goto label_0x22a074;

label_0x229f84: ;
    if ((*DYVal(v8)) == (*DYVal(v8))) goto label_0x229fa0;
    r31 = DYCallSDK(objc_enumerationMutation, @[@"douyin.com", @"amemv.com", @"snssdk.com"]);

label_0x229fa0: ;
    r32 = DYMsg(r16, @selector(host));
    r33 = DYMsg(r32, @selector(lowercaseString));
    r34 = DYMsg(r33, @selector(isEqual:), v8[0]);
    if (!(r34 & 1)) goto label_0x229fdc;
    goto label_0x22a04c;

label_0x229fdc: ;
    r35 = DYMsg(r16, @selector(host));
    r36 = DYMsg(r35, @selector(lowercaseString));
    r37 = DYMsg(@".", @selector(stringByAppendingString:), v8[0]);
    r38 = DYMsg(r36, @selector(hasSuffix:), r37);
    if ((0 + 1) < r30) goto label_0x229f8c;
    r39 = DYMsg(@[@"douyin.com", @"amemv.com", @"snssdk.com"], @selector(countByEnumeratingWithState:objects:count:), &local_0x20, &local_0x60, 16);
    if (r39) goto label_0x229f84;

label_0x22a074: ;
    if (!(1 & 1)) goto label_0x22a0f4;
    r40 = DYMsg(r16, @selector(path));
    r41 = DYMsg(r40, @selector(containsString:), @"..");
    if (r41) goto label_0x229ec4;
    r42 = DYMsg(r16, @selector(path));
    r43 = DYMsg(r42, @selector(containsString:), @"//");
    if ((r43 & 1)) goto label_0x229ec0;
    r44 = DYMsg(r16, @selector(percentEncodedPath));
    r45 = DYMsg(r44, @selector(containsString:), @"%");
    if (!(r45 & 1)) goto label_0x22a104;
    goto label_0x229ebc;

label_0x22a0f4: ;
    goto label_0x229ecc;

label_0x22a104: ;
    r46 = DYMsg(r16, @selector(fragment));
    r47 = DYMsg(r46, @selector(length));
    if (!r47) goto label_0x22a13c;
    goto label_0x229ecc;

label_0x22a13c: ;
    goto label_0x229ecc;

label_0x22a14c: ;

label_0x229d44: ;
label_0x229d74: ;
label_0x229dc0: ;
label_0x229e38: ;
label_0x229ec0: ;
label_0x229ec4: ;
label_0x229ecc: ;
label_0x229f28: ;
label_0x229f8c: ;
label_0x22a04c: ;
    return (DYVal)DYVal();
}

// [0x22a150..0x22a1ac] // Refs: NSNumber, NSString
DYVal hook_or_fn_0x22a150(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5;
    r1 = DYMsg(objc_getClass("NSString"), @selector(class));
    r2 = DYCallSDK(objc_opt_isKindOfClass, arg0, r1, arg2, arg3);
    if ((r2 & 1)) goto label_0x22a198;
    r3 = DYMsg(objc_getClass("NSNumber"), @selector(class));
    r4 = DYCallSDK(objc_opt_isKindOfClass, arg0, r3, arg2, arg3);
    if (!(r4 & 1)) goto label_0x22a194;
    r5 = DYMsg(arg0, @selector(stringValue));
    goto label_0x22a19c;

label_0x22a194: ;
    return 0;

label_0x22a198: ;
label_0x22a19c: ;
    return (DYVal)DYVal();
}

// [0x22a1ac..0x22a318] // Refs: NSArray, NSData, NSDictionary, NSJSONSerialization
DYVal hook_or_fn_0x22a1ac(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12, r13, r14, r15, r16;
    DYVal r17, r18, r19;
    DYVal local_0x0, local_0x48;
    DYVal stack_chk_guard, v8;
    r1 = DYMsg(objc_getClass("NSDictionary"), @selector(class));
    r2 = DYCallSDK(objc_opt_isKindOfClass, arg0, r1, arg2, arg3);
    if (!(r2 & 1)) goto label_0x22a1e4;
    goto label_0x22a2fc;
    r3 = DYMsg(objc_getClass("NSArray"), @selector(class));
    r4 = DYCallSDK(objc_opt_isKindOfClass, arg0, r3, arg2, arg3);
    if (!(r4 & 1)) goto label_0x22a250;
    r5 = DYMsg(arg0, @selector(countByEnumeratingWithState:objects:count:), &local_0x0, &local_0x48, 16);
    if (!r5) goto label_0x22a244;

label_0x22a204: ;
    if ((*DYVal(v8)) == @selector(iconOnlyMode)) goto label_0x22a214;
    r6 = DYCallSDK(objc_enumerationMutation, arg0);
    r7 = hook_or_fn_0x22a1ac((*DYVal(v8))[0]);
    r8 = DYMsg(r7, @selector(count));
    if (r8) goto label_0x22a28c;
    if ((0 + 1) < r5) goto label_0x22a208;
    r9 = DYMsg(arg0, @selector(countByEnumeratingWithState:objects:count:), &local_0x0, &local_0x48, 16);
    if (r9) goto label_0x22a204;
    goto label_0x22a2fc;

label_0x22a250: ;
    r10 = DYMsg(objc_getClass("NSData"), @selector(class));
    r11 = DYCallSDK(objc_opt_isKindOfClass, arg0, r10);
    if ((r11 & 1)) goto label_0x22a298;
    r12 = DYMsg(objc_getClass("NSString"), @selector(class));
    r13 = DYCallSDK(objc_opt_isKindOfClass, arg0, r12);
    if (!(r13 & 1)) goto label_0x22a294;
    r14 = DYMsg(arg0, @selector(dataUsingEncoding:), 4);
    goto label_0x22a29c;

label_0x22a28c: ;
    goto label_0x22a2f8;

label_0x22a294: ;
    r15 = DYMsg(0, @selector(length));
    if (!r15) goto label_0x22a2f0;
    r16 = DYMsg(0, @selector(length));
    if (r16 > 0x200000) goto label_0x22a2f4;
    r17 = DYMsg(objc_getClass("NSJSONSerialization"), @selector(JSONObjectWithData:options:error:), 0, 0, 0);
    r18 = DYMsg((0 + 1)[0xc18], @selector(class));
    r19 = DYCallSDK(objc_opt_isKindOfClass, r17, r18, 0, 0);
    goto label_0x22a2f4;

label_0x22a2f4: ;

label_0x22a2f8: ;
    if (stack_chk_guard != v8) goto label_0x22a314;
    return NSDictionary0__struct;

label_0x22a314: ;

label_0x22a1e4: ;
label_0x22a208: ;
label_0x22a214: ;
label_0x22a244: ;
label_0x22a298: ;
label_0x22a29c: ;
label_0x22a2f0: ;
label_0x22a2fc: ;
    return (DYVal)DYVal();
}

// [0x22a318..0x22a46c]
DYVal hook_or_fn_0x22a318(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8;
    DYVal v30;
    r1 = hook_or_fn_0x22a1ac(arg0, v30, arg2, arg3);
    if (!6) goto label_0x22a438;
    r2 = DYMsg(r1, @selector(objectForKeyedSubscript:), @"status_code");
    if (r2) goto label_0x22a440;
    r3 = DYMsg(r1, @selector(objectForKeyedSubscript:), @"statusCode");
    if (r3) goto label_0x22a444;
    r4 = DYMsg(r1, @selector(objectForKeyedSubscript:), @"response");
    if (!r4) goto label_0x22a3b4;
    goto label_0x22a3fc;

label_0x22a3b4: ;
    r5 = DYMsg(r1, @selector(objectForKeyedSubscript:), @"raw");
    if (!r5) goto label_0x22a3e0;
    goto label_0x22a3fc;

label_0x22a3e0: ;
    r6 = DYMsg(r1, @selector(objectForKeyedSubscript:), @"data");

label_0x22a3fc: ;
    r7 = hook_or_fn_0x22a1ac();
    if (!1) goto label_0x22a414;

label_0x22a414: ;
    if (r4) goto label_0x22a41c;
    r8 = DYMsg(r7, @selector(count));
    if (!r8) goto label_0x22a44c;
    if ((6 - 1)) goto label_0x22a364;
    goto label_0x22a458;

label_0x22a440: ;
    goto label_0x22a454;

label_0x22a454: ;
    return r7;

label_0x22a364: ;
label_0x22a41c: ;
label_0x22a438: ;
label_0x22a444: ;
label_0x22a44c: ;
label_0x22a458: ;
    return (DYVal)DYVal();
}

// [0x22a46c..0x22b08c] // Refs: NSArray, NSDictionary, NSString
DYVal hook_or_fn_0x22a46c(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12, r13, r14, r15, r16;
    DYVal r17, r18, r19, r20, r21, r22, r23, r24, r25, r26, r27, r28, r29, r30, r31, r32;
    DYVal r33, r34, r35, r36, r37, r38, r39, r40, r41, r42, r43, r44, r45, r46, r47, r48;
    DYVal r49, r50, r51, r52, r53, r54, r55, r56, r57, r58, r59, r60, r61, r62, r63, r64;
    DYVal r65, r66, r67, r68, r69, r70, r71, r72, r73, r74, r75, r76, r77, r78, r79, r80;
    DYVal r81, r82, r83, r84, r85, r86, r87, r88, r89, r90, r91, r92, r93, r94, r95, r96;
    DYVal r97, r98, r99, r100, r101, r102, r103;
    DYVal local_0x60, local_0xa0, local_0xe0;
    DYVal stack_chk_guard, v0, v29, v4, v8;
    if (arg3 > 12) goto label_0x22b038;
    if (!(*DYVal(v4))) goto label_0x22b038;
    *v4 = ((*DYVal(v4)) - 1);
    r1 = DYMsg(objc_getClass("NSArray"), @selector(class));
    r2 = DYCallSDK(objc_opt_isKindOfClass, arg0, r1, arg2, arg3);
    if (!(r2 & 1)) goto label_0x22a52c;
    r3 = DYMsg(arg0, @selector(countByEnumeratingWithState:objects:count:), &local_0xa0, (v29 - 0xe0), 16);
    if (!r3) goto label_0x22b034;

label_0x22a4dc: ;
    if ((*DYVal(v8)) == @selector(iconOnlyMode)) goto label_0x22a4ec;
    r4 = DYCallSDK(objc_enumerationMutation, arg0);

label_0x22a4ec: ;
    r5 = hook_or_fn_0x22a46c(v8[0], arg1, arg2, (arg3 + 1));
    if (!(*DYVal(v4))) goto label_0x22b034;
    if ((0 + 1) < r3) goto label_0x22a4e0;
    r6 = DYMsg(arg0, @selector(countByEnumeratingWithState:objects:count:), &local_0xa0, (v29 - 0xe0), 16);
    if (r6) goto label_0x22a4dc;
    goto label_0x22b034;

label_0x22a52c: ;
    r7 = DYMsg(objc_getClass("NSDictionary"), @selector(class));
    r8 = DYCallSDK(objc_opt_isKindOfClass, arg0, r7);
    if (!(r8 & 1)) goto label_0x22b038;
    r9 = DYMsg(arg0, @selector(objectForKeyedSubscript:), @"anchor");
    if (!r9) goto label_0x22a56c;
    goto label_0x22a5ec;

label_0x22a56c: ;
    r10 = DYMsg(arg0, @selector(objectForKeyedSubscript:), @"anchor_info");
    if (!r10) goto label_0x22a598;
    goto label_0x22a5e8;

label_0x22a598: ;
    r11 = DYMsg(arg0, @selector(objectForKeyedSubscript:), @"anchorInfo");
    if (!r11) goto label_0x22a5c4;
    goto label_0x22a5e4;

label_0x22a5c4: ;
    r12 = DYMsg(arg0, @selector(objectForKeyedSubscript:), @"anchor_user");
    r13 = DYMsg(objc_getClass("NSDictionary"), @selector(class));
    r14 = DYCallSDK(objc_opt_isKindOfClass, r12, r13, @"anchor_user");
    if ((r14 & 1)) goto label_0x22a604;

label_0x22a604: ;
    r15 = DYMsg(arg0, @selector(objectForKeyedSubscript:), @"anchor_id");
    if (!r15) goto label_0x22a644;
    goto label_0x22a6a0;
    r16 = DYMsg(arg0, @selector(objectForKeyedSubscript:), @"anchorId");
    if (!r16) goto label_0x22a670;

label_0x22a66c: ;
    goto label_0x22a69c;
    r17 = DYMsg(0, @selector(objectForKeyedSubscript:), @"id_str");
    if (!r17) goto label_0x22aa44;

label_0x22a69c: ;

label_0x22a6a0: ;
    r18 = hook_or_fn_0x22bb20(v0);
    if (!0) goto label_0x22a730;
    if (0) goto label_0x22a734;

label_0x22a6c0: ;
    if (!0) goto label_0x22a6c8;

label_0x22a6c8: ;
    if (!1) goto label_0x22a6d4;

label_0x22a6d4: ;
    if (r15) goto label_0x22a6dc;
    r19 = DYMsg(arg0, @selector(objectForKeyedSubscript:), @"userFansclubInfo");
    r20 = DYMsg(objc_getClass("NSDictionary"), @selector(class));
    r21 = DYCallSDK(objc_opt_isKindOfClass, r19, r20, @"userFansclubInfo");
    if (!(r21 & 1)) goto label_0x22a740;
    r22 = DYMsg(arg0, @selector(objectForKeyedSubscript:), @"userFansclubInfo");
    goto label_0x22a830;

label_0x22a730: ;
    if (!0) goto label_0x22a6c0;
    if (r22) goto label_0x22a6c4;
    goto label_0x22a6c8;

label_0x22a740: ;
    r23 = DYMsg(arg0, @selector(objectForKeyedSubscript:), @"user_fansclub_info");
    r24 = DYMsg(objc_getClass("NSDictionary"), @selector(class));
    r25 = DYCallSDK(objc_opt_isKindOfClass, r23, r24, @"user_fansclub_info");
    if (!(r25 & 1)) goto label_0x22a78c;
    r26 = DYMsg(arg0, @selector(objectForKeyedSubscript:), @"user_fansclub_info");
    goto label_0x22a82c;

label_0x22a78c: ;
    r27 = DYMsg(arg0, @selector(objectForKeyedSubscript:), @"fansclub_info");
    r28 = DYMsg(objc_getClass("NSDictionary"), @selector(class));
    r29 = DYCallSDK(objc_opt_isKindOfClass, r27, r28, @"fansclub_info");
    if (!(r29 & 1)) goto label_0x22a7d8;
    r30 = DYMsg(arg0, @selector(objectForKeyedSubscript:), @"fansclub_info");
    goto label_0x22a828;

label_0x22a7d8: ;
    r31 = DYMsg(arg0, @selector(objectForKeyedSubscript:), @"fans_club");
    r32 = DYMsg(objc_getClass("NSDictionary"), @selector(class));
    r33 = DYCallSDK(objc_opt_isKindOfClass, r31, r32, @"fans_club");
    if (!(r33 & 1)) goto label_0x22a824;
    r34 = DYMsg(arg0, @selector(objectForKeyedSubscript:), @"fans_club");
    goto label_0x22a828;
    r35 = DYMsg(NSDictionary0__struct, @selector(objectForKeyedSubscript:), @"data");
    r36 = DYMsg(objc_getClass("NSDictionary"), @selector(class));
    r37 = DYCallSDK(objc_opt_isKindOfClass, r35, r36, @"data");
    if (!(r37 & 1)) goto label_0x22a880;
    r38 = DYMsg(NSDictionary0__struct, @selector(objectForKeyedSubscript:), @"data");
    goto label_0x22a888;

label_0x22a888: ;
    r39 = DYMsg(NSDictionary0__struct, @selector(objectForKeyedSubscript:), @"anchor_id");
    if (r39) goto label_0x22a8c4;
    r40 = DYMsg(NSDictionary0__struct, @selector(objectForKeyedSubscript:), @"anchorId");

label_0x22a8c4: ;
    r41 = hook_or_fn_0x22bb20(r40);
    if (r39) goto label_0x22a8e0;
    if (!r41) goto label_0x22a934;
    r42 = DYMsg(NSDictionary0__struct, @selector(objectForKeyedSubscript:), @"level");
    r43 = hook_or_fn_0x22a150(r42, @"level");
    r44 = DYMsg(r43, @selector(integerValue));
    if (r44 < 1) goto label_0x22a93c;
    if (!r18) goto label_0x22a944;
    r45 = DYMsg(r18, @selector(isEqual:), r41);
    if ((r45 & 1)) goto label_0x22a94c;
    goto label_0x22a95c;

label_0x22a934: ;
    if ((arg2 & 1)) goto label_0x22a960;
    goto label_0x22a9ac;
    goto label_0x22a958;

label_0x22a95c: ;
    if (!(arg2 & 1)) goto label_0x22a968;

label_0x22a960: ;
    goto label_0x22ab48;
    r46 = DYMsg(r41, @selector(isEqual:), r41);
    if (!r46) goto label_0x22a9ac;
    r47 = DYMsg(NSDictionary0__struct, @selector(objectForKeyedSubscript:), @"level");
    r48 = hook_or_fn_0x22a150(r47, @"level");
    r49 = DYMsg(r48, @selector(integerValue));
    if (r49 <= 0) goto label_0x22a9b0;
    goto label_0x22ab40;

label_0x22a9ac: ;

label_0x22a9b0: ;
    r50 = DYMsg(arg0, @selector(objectForKeyedSubscript:), @"is_joined");
    r51 = hook_or_fn_0x22bef0(r50, @"is_joined");
    if (!(r51 & 1)) goto label_0x22a9e4;
    if (0) goto label_0x22ab40;
    goto label_0x22ab48;

label_0x22a9e4: ;
    r52 = DYMsg(arg0, @selector(objectForKeyedSubscript:), @"has_medal");
    r53 = hook_or_fn_0x22bef0(r52, @"has_medal");
    if (!(r53 & 1)) goto label_0x22aa0c;
    goto label_0x22ab34;

label_0x22aa0c: ;
    r54 = DYMsg(arg0, @selector(objectForKeyedSubscript:), @"fansclub_level");
    if (!r54) goto label_0x22aa70;
    goto label_0x22aaf0;

label_0x22aa44: ;
    r55 = DYMsg(1, @selector(objectForKeyedSubscript:), @"idStr");
    if (!r55) goto label_0x22aa9c;
    goto label_0x22a66c;

label_0x22aa70: ;
    r56 = DYMsg(arg0, @selector(objectForKeyedSubscript:), @"medal_level");
    if (!r56) goto label_0x22aad0;
    goto label_0x22aaf0;

label_0x22aa9c: ;
    r57 = DYMsg(1, @selector(objectForKeyedSubscript:), @"uid");
    if (!r57) goto label_0x22b054;
    goto label_0x22a69c;
    r58 = DYMsg(NSDictionary0__struct, @selector(objectForKeyedSubscript:), @"level");

label_0x22aaf0: ;
    r59 = hook_or_fn_0x22a150(r58);
    r60 = DYMsg(r59, @selector(integerValue));
    if (!1) goto label_0x22ab18;

label_0x22ab18: ;
    if (1) goto label_0x22ab28;
    if (!(0 & 1)) goto label_0x22ab48;

label_0x22ab48: ;
    if (!r41) goto label_0x22af0c;
    if (!(r60 > 0)) goto label_0x22af0c;
    r61 = DYMsg(1, @selector(count));
    if (r61 > 0x3e7) goto label_0x22af0c;
    r62 = DYMsg(arg0, @selector(objectForKeyedSubscript:), @"anchor_name");
    if (!r62) goto label_0x22ab94;
    goto label_0x22abe0;

label_0x22ab94: ;
    r63 = DYMsg(@selector(iconOnlyMode), @selector(objectForKeyedSubscript:), @"nickname");
    if (!r63) goto label_0x22abc0;
    goto label_0x22abe0;

label_0x22abc0: ;
    r64 = DYMsg(arg0, @selector(objectForKeyedSubscript:), @"nickname");

label_0x22abe0: ;
    r65 = hook_or_fn_0x22a150(r64);
    if (!1) goto label_0x22abfc;

label_0x22abfc: ;
    if (r62) goto label_0x22ac04;
    r66 = DYMsg(r65, @selector(length));
    if (r66 < 0x79) goto label_0x22ac30;
    r67 = DYMsg(r65, @selector(substringToIndex:), 120);

label_0x22ac30: ;
    r68 = DYMsg(r67, @selector(length));
    if (r68) goto label_0x22ac74;
    r69 = DYMsg(@"主播 ", @selector(stringByAppendingString:), r41);

label_0x22ac74: ;
    r70 = DYMsg(objc_getClass("NSDictionary"), @selector(dictionaryWithObjects:forKeys:count:), (v29 - 0xf0), (v29 - 0x100), 2);
    r71 = DYMsg(r70, @selector(mutableCopy));
    if (r68) goto label_0x22aca0;
    r72 = DYMsg(@selector(iconOnlyMode), @selector(objectForKeyedSubscript:), @"id_str");
    if (!r72) goto label_0x22accc;
    goto label_0x22ad50;

label_0x22accc: ;
    r73 = DYMsg(0, @selector(objectForKeyedSubscript:), @"idStr");
    if (!r73) goto label_0x22acfc;
    goto label_0x22ad50;

label_0x22acfc: ;
    r74 = DYMsg(0, @selector(objectForKeyedSubscript:), @"uid");
    if (!r74) goto label_0x22ad2c;
    goto label_0x22ad50;

label_0x22ad2c: ;
    r75 = DYMsg(0, @selector(objectForKeyedSubscript:), @"id");

label_0x22ad50: ;
    r76 = hook_or_fn_0x22bb20(r75);
    if (!1) goto label_0x22ad6c;

label_0x22ad6c: ;
    if (!1) goto label_0x22ad74;

label_0x22ad74: ;
    if (r72) goto label_0x22ad80;
    r77 = DYMsg(arg0, @selector(objectForKeyedSubscript:), @"id_str");
    if (!r77) goto label_0x22adac;
    goto label_0x22adf8;

label_0x22adac: ;
    r78 = DYMsg(arg0, @selector(objectForKeyedSubscript:), @"uid");
    if (!r78) goto label_0x22add8;
    goto label_0x22adf8;

label_0x22add8: ;
    r79 = DYMsg(arg0, @selector(objectForKeyedSubscript:), @"id");

label_0x22adf8: ;
    r80 = hook_or_fn_0x22bb20(r79);
    if (!1) goto label_0x22ae14;

label_0x22ae14: ;
    if (r77) goto label_0x22ae1c;

label_0x22ae1c: ;
    r81 = DYMsg(r41, @selector(isEqual:), r76);
    if ((r81 & 1)) goto label_0x22ae40;
    r82 = DYMsg(r41, @selector(isEqual:), r80);
    r83 = hook_or_fn_0x22bbbc(((r82 != 0) ? DYVal(arg0 ) : DYVal(0)), r80);
    r84 = DYMsg(r83, @selector(count));
    if (!r84) goto label_0x22ae74;
    r85 = DYMsg(r71, @selector(setObject:forKeyedSubscript:), r83, @"avatarURLs");
    goto label_0x22aeec;
    r86 = DYMsg(1, @selector(objectForKeyedSubscript:), r41);
    r87 = DYMsg(r86, @selector(objectForKeyedSubscript:), @"avatarURLs");
    if (!r87) goto label_0x22aeec;
    r88 = DYMsg(1, @selector(objectForKeyedSubscript:), r41);
    r89 = DYMsg(r88, @selector(objectForKeyedSubscript:), @"avatarURLs");
    r90 = DYMsg(r71, @selector(setObject:forKeyedSubscript:), r89, @"avatarURLs");
    r91 = DYMsg(1, @selector(setObject:forKeyedSubscript:), r71, r41);
    r92 = DYMsg(arg0, @selector(countByEnumeratingWithState:objects:count:), &local_0x60, &local_0xe0, 16);
    if (!r92) goto label_0x22b01c;

label_0x22af44: ;
    if ((*DYVal(v8)) == (*DYVal(v8))) goto label_0x22af54;
    r93 = DYCallSDK(objc_enumerationMutation, arg0);

label_0x22af54: ;
    r94 = DYMsg(objc_getClass("NSString"), @selector(class));
    r95 = DYCallSDK(objc_opt_isKindOfClass, v8[0], r94);
    if (!(r95 & 1)) goto label_0x22b004;
    r96 = DYMsg(v8[0], @selector(isEqual:), @"user_auto_light_up_list");
    if ((r96 & 1)) goto label_0x22b004;
    r97 = DYMsg(v8[0], @selector(isEqual:), @"userAutoLightUpList");
    if ((r97 & 1)) goto label_0x22b004;
    r98 = DYMsg(v8[0], @selector(isEqual:), @"userAutoLightUpListArray");
    if ((r98 & 1)) goto label_0x22b004;
    r99 = DYMsg(@[@"joined_fansclub_list", @"joined_fans_club_list", @"my_fansclub_list", @"my_fans_club_list", @"medal_list"], @selector(containsObject:), v8[0]);
    r100 = DYMsg(arg0, @selector(objectForKeyedSubscript:), v8[0]);
    r101 = hook_or_fn_0x22a46c(r100, 1, v8[0], (arg2 + 1));
    if (!(*DYVal(v4))) goto label_0x22b01c;
    if ((0 + 1) < r92) goto label_0x22af48;
    r102 = DYMsg(arg0, @selector(countByEnumeratingWithState:objects:count:), &local_0x60, &local_0xe0, 16);
    if (r102) goto label_0x22af44;
    if (stack_chk_guard != (*DYVal(v4))) goto label_0x22b088;
    return arg0;

label_0x22b054: ;
    r103 = DYMsg((*DYVal(v8)), @selector(objectForKeyedSubscript:), @"id");
    goto label_0x22a6a0;

label_0x22b088: ;

label_0x22a4e0: ;
label_0x22a5e4: ;
label_0x22a5e8: ;
label_0x22a5ec: ;
label_0x22a644: ;
label_0x22a670: ;
label_0x22a6c4: ;
label_0x22a6dc: ;
label_0x22a734: ;
label_0x22a824: ;
label_0x22a828: ;
label_0x22a82c: ;
label_0x22a830: ;
label_0x22a880: ;
label_0x22a8e0: ;
label_0x22a93c: ;
label_0x22a944: ;
label_0x22a94c: ;
label_0x22a958: ;
label_0x22a968: ;
label_0x22aad0: ;
label_0x22ab28: ;
label_0x22ab34: ;
label_0x22ab40: ;
label_0x22ac04: ;
label_0x22aca0: ;
label_0x22ad80: ;
label_0x22ae40: ;
label_0x22ae74: ;
label_0x22aeec: ;
label_0x22af0c: ;
label_0x22af48: ;
label_0x22b004: ;
label_0x22b01c: ;
label_0x22b034: ;
label_0x22b038: ;
    return (DYVal)DYVal();
}

#pragma mark - @implementation DY778FansCheckinRosterRefresh

@implementation DY778FansCheckinRosterRefresh

// [0x228248..0x2282cc]
- (BOOL)current {
    DYVal r1, r2, r3, r4, r5, r6;
    r1 = DYMsg(self, @selector(stopped));
    if ((r1 & 1)) goto label_0x2282c0;
    if (g_data_0x88bb20 != self) goto label_0x2282c0;
    r2 = DYMsg(self, @selector(account));
    r3 = DYMsg(self, @selector(generation));
    r4 = hook_or_fn_0x211eb8(r2, r3);
    if (!r4) goto label_0x2282b8;
    r5 = DYMsg(objc_getClass("UIApplication"), @selector(sharedApplication));
    r6 = DYMsg(r5, @selector(applicationState));
    goto label_0x2282bc;

label_0x2282b8: ;

label_0x2282c0: ;
    return 0;

label_0x2282bc: ;
    return (BOOL)DYVal();
}

// [0x2282cc..0x228580]
- (void)finish:(BOOL)finish message:(id)message {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12, r13, r14, r15, r16;
    DYVal r17, r18, r19, r20, r21, r22, r23, r24, r25, r26, r27, r28, r29, r30, r31;
    DYVal local_0x10, local_0x50;
    DYVal stack_chk_guard, v29, v8;
    r1 = DYMsg(self, @selector(stopped));
    if ((r1 & 1)) goto label_0x228568;
    r2 = DYMsg(self, @selector(setStopped:), 1);
    r3 = DYMsg(objc_getClass("NSNotificationCenter"), @selector(defaultCenter));
    r4 = DYMsg(r3, @selector(removeObserver:), self);
    r5 = DYMsg(objc_getClass("DY778RadarNetwork"), @selector(shared));
    r6 = DYMsg(self, @selector(owner));
    r7 = DYMsg(r5, @selector(cancelOwner:), r6);
    if (g_data_0x88bb20 != self) goto label_0x228364;
    g_data_0x88bb20 = 0;

label_0x228364: ;
    r8 = DYMsg(self, @selector(completions));
    r9 = DYMsg(r8, @selector(copy));
    r10 = DYMsg(self, @selector(setCompletions:), 0);
    r11 = DYMsg(self, @selector(account));
    r12 = DYMsg(self, @selector(generation));
    r13 = hook_or_fn_0x211eb8(r11, r12, 0);
    if (!r13) goto label_0x228518;
    r14 = DYMsg(self, @selector(account));
    r15 = hook_or_fn_0x2250fc(r14, r12, 0);
    r16 = DYMsg(self, @selector(pages));
    r17 = DYMsg(objc_getClass("NSNumber"), @selector(numberWithUnsignedInteger:), r16);
    r18 = DYMsg(self, @selector(seenMembers));
    r19 = DYMsg(r18, @selector(count));
    r20 = DYMsg(objc_getClass("NSNumber"), @selector(numberWithUnsignedInteger:), r19);
    r21 = DYMsg(r15, @selector(objectForKeyedSubscript:), @"entries");
    r22 = DYMsg(r21, @selector(count));
    r23 = DYMsg(objc_getClass("NSNumber"), @selector(numberWithUnsignedInteger:), r22);
    r24 = DYMsg(objc_getClass("NSDictionary"), @selector(dictionaryWithObjects:forKeys:count:), (v29 - 0x88), (v29 - 0xb0), 5);
    r25 = DYMsg(r15, @selector(setObject:forKeyedSubscript:), r24, @"roster_refresh");
    r26 = DYMsg(self, @selector(account));
    r27 = hook_or_fn_0x225628(r26, r15, r24, @"roster_refresh");
    r28 = DYMsg(r9, @selector(countByEnumeratingWithState:objects:count:), &local_0x10, &local_0x50, 16);
    if (!r28) goto label_0x228560;

label_0x228528: ;
    if ((*DYVal(v8)) == @selector(iconOnlyMode)) goto label_0x228538;
    r29 = DYCallSDK(objc_enumerationMutation, r9);
    r30 = ((*DYVal(v8))[0][0x10])((*DYVal(v8))[0], finish, message);
    if ((0 + 1) < r28) goto label_0x22852c;
    r31 = DYMsg(r9, @selector(countByEnumeratingWithState:objects:count:), &local_0x10, &local_0x50, 16);
    if (r31) goto label_0x228528;
    if (stack_chk_guard != (*DYVal(v8))[0][0x10]) goto label_0x22857c;
    return;

label_0x22857c: ;

label_0x228518: ;
label_0x22852c: ;
label_0x228538: ;
label_0x228560: ;
label_0x228568: ;
    return;
}

// [0x228580..0x228590]
- (void)cancel {
    DYMsg(self, @selector(finish:message:), 0, @"名单刷新已取消，保留已知成员；明确退出项已移除");
    return;
}

// [0x228590..0x228770]
- (void)next {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8;
    DYVal local_0x38, local_0x60, local_0x68;
    DYVal stack_chk_guard, v29;
    r1 = DYMsg(self, @selector(current));
    if (!(r1 & 1)) goto label_0x2285f4;
    r2 = DYMsg(self, @selector(pages));
    if (r2 < 20) goto label_0x22861c;
    if (stack_chk_guard != stack_chk_guard) goto label_0x228748;
    DYMsg(self, @selector(finish:message:), 0, @"已达到本轮1000条读取上限，已有名单保留；未声明读取完整");
    return;
    if (stack_chk_guard != stack_chk_guard) goto label_0x228748;
    DYMsg(self, @selector(cancel));
    return;

label_0x22861c: ;
    r3 = DYMsg(self, @selector(offset));
    *&local_0x60 = /* weak */ self;
    r4 = DYMsg(objc_getClass("NSNumber"), @selector(numberWithUnsignedInteger:), r3);
    r5 = DYMsg(objc_getClass("NSDictionary"), @selector(dictionaryWithObjects:forKeys:count:), (v29 - 0x60), &local_0x68, 3);
    r6 = DYMsg(self, @selector(owner));
    r7 = hook_or_fn_0x2f74fc(@"https://webcast.amemv.com/webcast/fansclub/user_auto_light_up_list/", r5, r6, &local_0x38);
    if (stack_chk_guard != &hook_or_fn_0x22889c) goto label_0x228748;
    return;

label_0x228748: ;
    goto label_0x228760;
    goto label_0x22876c;
    r8 = __Unwind_Resume(&local_0x60);

label_0x2285f4: ;
label_0x228760: ;
label_0x22876c: ;
    return;
}

// [0x228770..0x228774]
- (id)account {
    return self->_account;
}

// [0x228774..0x228778]
- (void)setAccount:(id)account {
    self->_account = account;
    return;
}

// [0x228778..0x22877c]
- (id)owner {
    return self->_owner;
}

// [0x22877c..0x228780]
- (void)setOwner:(id)owner {
    self->_owner = owner;
    return;
}

// [0x228780..0x228784]
- (NSUInteger)generation {
    return self->_generation;
}

// [0x228784..0x228788]
- (void)setGeneration:(NSUInteger)generation {
    self->_generation = generation;
    return;
}

// [0x228788..0x22878c]
- (NSUInteger)offset {
    return self->_offset;
}

// [0x22878c..0x228790]
- (void)setOffset:(NSUInteger)offset {
    self->_offset = offset;
    return;
}

// [0x228790..0x228794]
- (NSUInteger)pages {
    return self->_pages;
}

// [0x228794..0x228798]
- (void)setPages:(NSUInteger)pages {
    self->_pages = pages;
    return;
}

// [0x228798..0x22879c]
- (id)seenMembers {
    return self->_seenMembers;
}

// [0x22879c..0x2287b8]
- (void)setSeenMembers:(id)seenMembers {
    self->_seenMembers = seenMembers;
    return;
}

// [0x2287b8..0x2287bc]
- (id)seenPages {
    return self->_seenPages;
}

// [0x2287bc..0x2287d8]
- (void)setSeenPages:(id)seenPages {
    self->_seenPages = seenPages;
    return;
}

// [0x2287d8..0x2287dc]
- (id)revoked {
    return self->_revoked;
}

// [0x2287dc..0x2287f8]
- (void)setRevoked:(id)revoked {
    self->_revoked = revoked;
    return;
}

// [0x2287f8..0x2287fc]
- (id)confirmed {
    return self->_confirmed;
}

// [0x2287fc..0x228818]
- (void)setConfirmed:(id)confirmed {
    self->_confirmed = confirmed;
    return;
}

// [0x228818..0x22881c]
- (BOOL)unresolved {
    return self->_unresolved;
}

// [0x22881c..0x228820]
- (void)setUnresolved:(BOOL)unresolved {
    self->_unresolved = unresolved;
    return;
}

// [0x228820..0x228824]
- (id)completions {
    return self->_completions;
}

// [0x228824..0x228840]
- (void)setCompletions:(id)completions {
    self->_completions = completions;
    return;
}

// [0x228840..0x228844]
- (BOOL)stopped {
    return self->_stopped;
}

// [0x228844..0x228848]
- (void)setStopped:(BOOL)stopped {
    self->_stopped = stopped;
    return;
}


@end
