// ============================================================================
//  DY778LampWeakHost.mm
//  Subsystem : DY778 / Core
//  Hierarchy : DY778LampWeakHost : NSObject
//  Layout    : Binary Class @ 0x884738 | Instance Size: 16 bytes
//  Members   : 1 ivars, 1 properties, 3 methods, 37 helper/hook funcs
//  Pref Keys : DYInsCommentGlass
//  Class Refs: HTSLiveRoomGiftManager, IESLiveDIManager, IESLiveGiftListRequestParams, IESLiveGiveGiftConfiguration, IESLiveSendGiftAPIImpl, NSArray, NSData, NSDate (+15 more)
// ============================================================================

#import "DYinsHeaders.h"
#import "HostAppHeaders.h"

#pragma mark - Associated Static Helpers, Block Callbacks & Hook Replacements

// [0x25f858..0x25f87c]
DYVal hook_or_fn_0x25f858(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1;
    r1 = DYMsg(*(arg0 + 0x20), @selector(readSnapshot:), 1);
    return *(arg0 + 0x20);
}

// [0x25f87c..0x25f8a0]
DYVal hook_or_fn_0x25f87c(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1;
    r1 = DYMsg(*(arg0 + 0x20), @selector(readSnapshot:), 0);
    return *(arg0 + 0x20);
}

// [0x25f8a0..0x25f8c4]
DYVal hook_or_fn_0x25f8a0(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1;
    r1 = DYMsg(*(arg0 + 0x20), @selector(start));
    return *(arg0 + 0x20);
}

// [0x25f8c4..0x25f98c]
DYVal hook_or_fn_0x25f8c4(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11;
    r1 = DYMsg(*(arg0 + 0x20), @selector(current));
    if (!(r1 & 1)) goto label_0x25f968;
    r2 = DYMsg(*(arg0 + 0x20), @selector(owner));
    r3 = DYMsg(*(arg0 + 0x20), @selector(room));
    r4 = hook_or_fn_0x2613c8(r2, r3, arg2, arg3);
    r5 = DYMsg(r4, @selector(objectForKeyedSubscript:), @"anchor");
    r6 = DYMsg(*(arg0 + 0x20), @selector(anchor));
    r7 = DYMsg(r5, @selector(isEqual:), r6);
    if (!(r7 & 1)) goto label_0x25f970;
    r8 = DYMsg(*(arg0 + 0x20), @selector(setContext:), r4);
    r9 = DYMsg(*(arg0 + 0x20), @selector(readSnapshot:), 0);
    goto label_0x25f97c;
    r10 = DYMsg(*(arg0 + 0x20), @selector(cancel));
    goto label_0x25f980;

label_0x25f970: ;
    r11 = DYMsg(*(arg0 + 0x20), @selector(finish:), @"主播信息已变化，未继续操作");

label_0x25f980: ;
    return *(arg0 + 0x20);

label_0x25f968: ;
label_0x25f97c: ;
    return (DYVal)DYVal();
}

// [0x25f98c..0x25f9f0]
DYVal hook_or_fn_0x25f98c(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6;
    if (!*(arg0 + 0x20)) goto label_0x25f9e4;
    r1 = DYMsg(*(arg0 + 0x20), @selector(finished));
    if ((r1 & 1)) goto label_0x25f9e4;
    r2 = DYMsg(*(arg0 + 0x20), @selector(serial));
    if (r2 != arg0[0x28]) goto label_0x25f9e4;
    r3 = DYMsg(*(arg0 + 0x20), @selector(current));
    if (!(r3 & 1)) goto label_0x25f9e0;
    r4 = DYMsg(*(arg0 + 0x20), @selector(submitted));
    r5 = DYMsg(*(arg0 + 0x20), @selector(finish:), ((r4 != 0) ? DYVal(@"结果暂未确认，请到官方灯牌页核对，本日不重复提交" ) : DYVal(@"读取超时，本次未操作")));
    goto label_0x25f9e4;
    r6 = DYMsg(*(arg0 + 0x20), @selector(cancel));

label_0x25f9e4: ;
    return *(arg0 + 0x20);

label_0x25f9e0: ;
    return (DYVal)DYVal();
}

// [0x25f9f0..0x25f9f8]
DYVal hook_or_fn_0x25f9f0(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    return DYMsg(arg0[0x20], @selector(scopeValid));
}

// [0x25f9f8..0x25fa1c]
DYVal hook_or_fn_0x25f9f8(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1;
    r1 = hook_or_fn_0x190cc4(@"lamp.autoRenew", arg1, arg2, arg3);
    return ((r1 != 0) ? DYVal(2 ) : DYVal(0));
}

// [0x25fa1c..0x25fb1c] // Refs: NSDate, NSDateFormatter, NSLocale, NSTimeZone
DYVal hook_or_fn_0x25fa1c(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9;
    DYVal v23;
    r1 = DYMsg(objc_getClass("NSDate"), @selector(date));
    r2 = DYMsg(r1, @selector(timeIntervalSince1970));
    if (!g_data_0x88e570) goto label_0x25fa80;
    if (g_data_0x88e578 == v23) goto label_0x25fb08;

label_0x25fa80: ;
    r3 = DYMsg(objc_getClass("NSDateFormatter"), @selector(new));
    r4 = DYMsg(DYMsg(objc_getClass("NSLocale"), @selector(alloc)), @selector(initWithLocaleIdentifier:), @"en_US_POSIX");
    r5 = DYMsg(r3, @selector(setLocale:), r4);
    r6 = DYMsg(objc_getClass("NSTimeZone"), @selector(timeZoneWithName:), @"Asia/Shanghai");
    r7 = DYMsg(r3, @selector(setTimeZone:), r6);
    r8 = DYMsg(r3, @selector(setDateFormat:), @"yyyy-MM-dd");
    r9 = DYMsg(r3, @selector(stringFromDate:), r1);
    g_data_0x88e570 = r9;
    g_data_0x88e578 = v23;
    return g_data_0x88e570;

label_0x25fb08: ;
    return (DYVal)DYVal();
}

// [0x25fb1c..0x25fbd4] // Refs: NSThread
DYVal hook_or_fn_0x25fb1c(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9;
    DYVal local_0x0, local_0x28;
    r1 = DYMsg(objc_getClass("NSThread"), @selector(isMainThread));
    if (!(r1 & 1)) goto label_0x25fb78;
    if (!arg0) goto label_0x25fba4;
    r2 = DYCallSDK(objc_getAssociatedObject, arg0, 0x88be5b, arg2, arg3);
    r3 = DYMsg(r2, @selector(run));
    r4 = DYMsg(r3, @selector(cancel));
    r5 = DYCallSDK(objc_setAssociatedObject, arg0, 0x88be5b, 0, 1);
    goto label_0x25fbb8;
    *&local_0x28 = /* weak */ arg0;
    r6 = hook_or_fn_0x25dc78(&local_0x0, &local_0x28, 0, 1);
    goto label_0x25fbbc;

label_0x25fba4: ;
    r7 = DYMsg(0, @selector(run));
    r8 = DYMsg(r7, @selector(cancel));
    return arg0;
    r9 = __Unwind_Resume(arg0);

label_0x25fb78: ;
label_0x25fbb8: ;
label_0x25fbbc: ;
    return (DYVal)DYVal();
}

// [0x25fbd4..0x25fbf8]
DYVal hook_or_fn_0x25fbd4(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1;
    r1 = hook_or_fn_0x25fb1c(*(arg0 + 0x20), arg1, arg2, arg3);
    return *(arg0 + 0x20);
}

// [0x25fbf8..0x25fd88] // Refs: NSFileManager
DYVal hook_or_fn_0x25fbf8(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9;
    DYVal local_0x8;
    r1 = DYMsg(objc_getClass("NSFileManager"), @selector(defaultManager));
    r2 = DYMsg(r1, @selector(URLsForDirectory:inDomains:), 14, 1);
    r3 = DYMsg(r2, @selector(firstObject));
    r4 = DYMsg(r3, @selector(URLByAppendingPathComponent:isDirectory:), @"DY778", 1);
    r5 = hook_or_fn_0x25fd88(r4, arg1, @"DY778", 1);
    if (r5 != 1) goto label_0x25fd10;
    goto label_0x25fd14;

label_0x25fd10: ;
    r6 = DYCallSDK(dispatch_async, dispatch_main_q, &local_0x8);
    return r4;
    if (&local_0x8 != 1) goto label_0x25fd84;
    r7 = DYCallSDK(objc_begin_catch, r4, &local_0x8);
    r8 = DYCallSDK(objc_end_catch, r7, &local_0x8);
    goto label_0x25fd14;

label_0x25fd84: ;
    r9 = __Unwind_Resume();

label_0x25fd14: ;
    return (DYVal)DYVal();
}

// [0x25fd88..0x2604dc] // Refs: NSArray, NSData, NSDate, NSDictionary
DYVal hook_or_fn_0x25fd88(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12, r13, r14, r15, r16;
    DYVal r17, r18, r19, r20, r21, r22, r23, r24, r25, r26, r27, r28, r29, r30, r31, r32;
    DYVal r33, r34, r35, r36, r37, r38, r39, r40, r41, r42, r43, r44, r45, r46, r47, r48;
    DYVal r49, r50, r51, r52, r53, r54, r55, r56;
    DYVal local_0x100, local_0x120, local_0x90, local_0x98, local_0xa0, local_0xe8, local_0xf0, local_0xf8;
    DYVal stack_chk_guard, v10, v29, v5, v8, w6;
    double d0 = 0.0, d8 = 0.0, d9 = 0.0;
    r1 = hook_or_fn_0x260984(arg1, arg1, arg2, arg3);
    r2 = DYMsg(r1, @selector(longLongValue));
    if (!r2) goto label_0x25fe20;
    r3 = hook_or_fn_0x260984(arg2, arg1, arg2, arg3);
    r4 = DYMsg(r3, @selector(longLongValue));
    if (!r4) goto label_0x25fe14;
    r5 = DYMsg(arg3, @selector(length));
    if (r5 != 10) goto label_0x25fe14;
    goto label_0x25fe18;

label_0x25fe14: ;
    goto label_0x25fe24;

label_0x25fe20: ;
    if (!arg0) goto label_0x2604a0;
    if ((1 & 1)) goto label_0x2604a0;
    r6 = DYMsg(v5, @selector(length));
    if (!r6) goto label_0x2604a0;
    r7 = DYMsg(arg0, @selector(URLByAppendingPathComponent:), @"lamp-attempts.json");
    r8 = DYMsg(objc_getClass("NSFileManager"), @selector(defaultManager));
    r9 = DYMsg(r8, @selector(createDirectoryAtURL:withIntermediateDirectories:attributes:error:), arg0, 1, 0, &local_0xf8);
    if (!r9) goto label_0x25ff80;
    r10 = DYMsg(objc_getClass("NSFileManager"), @selector(defaultManager));
    r11 = DYMsg(r7, @selector(path));
    r12 = DYMsg(r10, @selector(fileExistsAtPath:), r11);
    if (!r12) goto label_0x25ff8c;
    r13 = DYMsg(objc_getClass("NSFileManager"), @selector(defaultManager));
    r14 = DYMsg(r7, @selector(path));
    r15 = DYMsg(r13, @selector(attributesOfItemAtPath:error:), r14, &local_0xf0);
    if (!r15) goto label_0x25ffcc;
    r16 = DYMsg(r15, @selector(objectForKeyedSubscript:), DYVal(NSFileSize));
    r17 = DYMsg(r16, @selector(unsignedLongLongValue));
    if (r17 <= 0x100000) goto label_0x25ffe0;
    goto label_0x260490;

label_0x25ff80: ;
    goto label_0x260498;

label_0x25ff8c: ;

label_0x25ffa0: ;
    r18 = DYMsg(objc_getClass("NSArray"), @selector(class));
    r19 = DYCallSDK(objc_opt_isKindOfClass, NSArray0__struct, r18);
    if (!(r19 & 1)) goto label_0x25ffc4;
    r20 = NSArray0__struct.count;
    if (r20 <= 0x1000) goto label_0x260050;

label_0x25ffc4: ;
    goto label_0x260484;

label_0x25ffcc: ;
    goto label_0x260490;

label_0x25ffe0: ;
    r21 = DYMsg(r7, @selector(path));
    r22 = DYMsg(objc_getClass("NSData"), @selector(dataWithContentsOfFile:), r21);
    if (!r22) goto label_0x2602d0;
    r23 = DYMsg(objc_getClass("NSJSONSerialization"), @selector(JSONObjectWithData:options:error:), r22, 0, &local_0xe8);
    goto label_0x25ffa0;

label_0x260050: ;
    r24 = DYMsg(objc_getClass("NSString"), @selector(stringWithFormat:), @"%@/%@/%@/%ld");
    r25 = DYMsg(objc_getClass("NSMutableArray"), @selector(new));
    r26 = DYMsg(objc_getClass("NSDate"), @selector(date));
    r27 = DYMsg(r26, @selector(timeIntervalSince1970));
    r28 = DYMsg(r23, @selector(countByEnumeratingWithState:objects:count:), &local_0xa0, (v29 - 0x100), 16);
    if (!r28) goto label_0x2602ec;

label_0x2600e4: ;

label_0x2600e8: ;
    if ((*DYVal(v8)) == @selector(iconOnlyMode)) goto label_0x260104;
    r29 = DYCallSDK(objc_enumerationMutation, r23);

label_0x260104: ;
    r30 = DYMsg(objc_getClass("NSDictionary"), @selector(class));
    r31 = DYCallSDK(objc_opt_isKindOfClass, v8[v10], r30);
    if (!(r31 & 1)) goto label_0x260334;
    r32 = DYMsg(v8[v10], @selector(objectForKeyedSubscript:), @"key");
    r33 = DYMsg(objc_getClass("NSString"), @selector(class));
    r34 = DYCallSDK(objc_opt_isKindOfClass, r32, r33, @"key");
    if (!(r34 & 1)) goto label_0x260330;
    r35 = DYMsg(v8[v10], @selector(objectForKeyedSubscript:), @"day");
    r36 = DYMsg(objc_getClass("NSString"), @selector(class));
    r37 = DYCallSDK(objc_opt_isKindOfClass, r35, r36, @"day");
    if (!(r37 & 1)) goto label_0x26032c;
    r38 = DYMsg(v8[v10], @selector(objectForKeyedSubscript:), @"at");
    r39 = DYMsg(objc_getClass("NSNumber"), @selector(class));
    r40 = DYCallSDK(objc_opt_isKindOfClass, r38, r39, @"at");
    if (!(r40 & 1)) goto label_0x260340;
    r41 = DYMsg(v8[v10], @selector(objectForKeyedSubscript:), @"key");
    r42 = DYMsg(r41, @selector(isEqual:), r24);
    if (!r42) goto label_0x26022c;
    if (!w6) goto label_0x260348;
    r43 = DYMsg(v8[v10], @selector(objectForKeyedSubscript:), @"reservation");
    r44 = DYMsg(r43, @selector(isEqual:), v5);
    if (!(r44 & 1)) goto label_0x260360;
    goto label_0x2602a8;

label_0x26022c: ;
    if ((w6 & 1)) goto label_0x260298;
    r45 = DYMsg(v8[v10], @selector(objectForKeyedSubscript:), @"day");
    r46 = DYMsg(r45, @selector(isEqual:), arg3);
    if (!r46) goto label_0x260268;
    goto label_0x260298;

label_0x260268: ;
    r47 = DYMsg(v8[v10], @selector(objectForKeyedSubscript:), @"at");
    r48 = DYMsg(r47, @selector(doubleValue));
    if ((d8 - d0) <= d9) goto label_0x2602a0;

label_0x260298: ;
    r49 = DYMsg(r25, @selector(addObject:), v8[v10]);

label_0x2602a0: ;

label_0x2602a8: ;
    if ((v10 + 1) < r28) goto label_0x2600e8;
    r50 = DYMsg(NSArray0__struct, @selector(countByEnumeratingWithState:objects:count:), &local_0xa0, (v29 - 0x100), 16);
    if (r50) goto label_0x2600e4;
    goto label_0x2602f0;

label_0x2602d0: ;
    goto label_0x260488;

label_0x2602ec: ;
    if (!w6) goto label_0x26030c;
    if ((0 & 1)) goto label_0x26030c;
    goto label_0x26047c;

label_0x26030c: ;
    if ((w6 & 1)) goto label_0x2603f4;
    r51 = DYMsg(r25, @selector(count));
    if (r51 <= 0xfff) goto label_0x260370;
    goto label_0x26047c;

label_0x260334: ;
    goto label_0x260358;

label_0x260340: ;
    goto label_0x26034c;

label_0x260348: ;

label_0x26034c: ;

label_0x260358: ;
    goto label_0x260478;

label_0x260360: ;
    goto label_0x260478;

label_0x260370: ;
    r52 = DYMsg(objc_getClass("NSNumber"), @selector(numberWithDouble:), d0);
    r53 = DYMsg(objc_getClass("NSDictionary"), @selector(dictionaryWithObjects:forKeys:count:), &local_0x120, &local_0x100, 4);
    r54 = DYMsg(0, @selector(addObject:), r53);

label_0x2603f4: ;
    r55 = DYMsg(objc_getClass("NSJSONSerialization"), @selector(dataWithJSONObject:options:error:), 0, 0, &local_0x98);
    if (!r55) goto label_0x260468;
    r56 = DYMsg(r55, @selector(writeToURL:options:error:), arg3, 1, &local_0x90);
    goto label_0x260474;

label_0x260468: ;

label_0x260474: ;

label_0x260484: ;

label_0x260498: ;
    if (stack_chk_guard != v8) goto label_0x2604d8;
    return -1;

label_0x2604d8: ;

label_0x25fe18: ;
label_0x25fe24: ;
label_0x2602f0: ;
label_0x26032c: ;
label_0x260330: ;
label_0x260478: ;
label_0x26047c: ;
label_0x260488: ;
label_0x260490: ;
label_0x2604a0: ;
    return (DYVal)DYVal();
}

// [0x2604dc..0x260574]
DYVal hook_or_fn_0x2604dc(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1;
    DYVal local_0x0;
    r1 = DYCallSDK(dispatch_async, g_data_0x88e580, &local_0x0, arg2, arg3);
    return arg0[0x20];
}

// [0x260574..0x260580]
DYVal hook_or_fn_0x260574(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    return (arg0[0x20][0x10])(arg0[0x20], arg1, arg2, arg0[0x20][0x10]);
}

// [0x260580..0x260598]
DYVal hook_or_fn_0x260580(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal v8;
    return hook_or_fn_0x25fd88(v8, arg1, arg2, arg3);
}

// [0x260598..0x2605c4] // GlobalBlock struct @ 0x744ac0
DYVal __global_block_invoke_0x260598(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1;
    r1 = DYCallSDK(dispatch_queue_create, "com.dy778.lamp.journal", 0, arg2, arg3);
    g_data_0x88e580 = r1;
    return g_data_0x88e580;
}

// [0x2605c4..0x26085c] // Keys: DYInsCommentGlass | Refs: NSHashTable, UIDevice
DYVal hook_or_fn_0x2605c4(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12, r13, r14, r15, r16;
    DYVal r17, r18, r19, r20, r21, r22, r23, r24, r25, r26, r27, r28, r29, r30, r31, r32;
    DYVal r33, r34;
    DYVal local_0x0, local_0x48;
    DYVal stack_chk_guard, v8;
    double d0 = 0.0, d8 = 0.0;
    r1 = DYMsg(objc_getClass("UIDevice"), @selector(currentDevice));
    r2 = DYMsg(r1, @selector(userInterfaceIdiom));
    if (!arg0) goto label_0x2607dc;
    if (r2 != 1) goto label_0x2607dc;
    r3 = DYCallSDK(objc_getAssociatedObject, arg0, 0x88be5c, arg2, arg3);
    r4 = hook_or_fn_0x02b0e4(r3, 0x88be5c, arg2, arg3);
    if (!r4) goto label_0x260720;
    r5 = DKPrefBool(@"DYInsCommentGlass", 0x88be5c, arg2, arg3);
    if (!r5) goto label_0x260720;
    r6 = DYMsg(arg0, @selector(viewIfLoaded));
    r7 = DYMsg(r6, @selector(window));
    if (!r7) goto label_0x260728;
    r8 = DYMsg(r6, @selector(bounds));
    r9 = DYCallSDK(CGRectGetHeight, r8, 0x88be5c, arg2, arg3);
    r10 = DYMsg(r6, @selector(bounds));
    r11 = DYCallSDK(CGRectGetWidth, r10, 0x88be5c, arg2, arg3);
    if (d8 <= d0) goto label_0x260728;
    r12 = DYCallSDK(objc_opt_respondsToSelector, arg0, @selector(isLandscape), arg2, arg3);
    if (!(r12 & 1)) goto label_0x260728;
    r13 = DYMsg(arg0, @selector(isLandscape));
    if ((r13 & 1)) goto label_0x260728;
    r14 = DYCallSDK(objc_opt_respondsToSelector, arg0, @selector(isEmbeddedLandscape), arg2, arg3);
    if (!(r14 & 1)) goto label_0x260728;
    r15 = DYMsg(arg0, @selector(isEmbeddedLandscape));
    if ((r15 & 1)) goto label_0x260728;
    r16 = DYCallSDK(objc_opt_respondsToSelector, arg0, @selector(isEmbeddedVC), arg2, arg3);
    if (!(r16 & 1)) goto label_0x260728;
    r17 = DYMsg(arg0, @selector(isEmbeddedVC));
    if ((r17 & 1)) goto label_0x26072c;
    r18 = DYCallSDK(object_getClass, arg0, @selector(isEmbeddedVC), arg2, arg3);
    r19 = DYCallSDK(class_getInstanceVariable, r18, "$__lazy_storage_$_backgroundMaskView", arg2, arg3);
    if (!r19) goto label_0x260710;
    r20 = DYCallSDK(ivar_getOffset, r19, "$__lazy_storage_$_backgroundMaskView", arg2, arg3);
    if (((r20 >> 63) & 1)) goto label_0x260710;
    r21 = DYCallSDK(class_getInstanceSize, r18, "$__lazy_storage_$_backgroundMaskView", arg2, arg3);
    if ((r20 + 8) <= r21) goto label_0x2607f0;

label_0x260710: ;
    goto label_0x260730;

label_0x260720: ;
    goto label_0x260734;

label_0x26072c: ;

label_0x260734: ;
    if (!r3) goto label_0x260754;
    if (r3 == 0) goto label_0x260754;
    r22 = hook_or_fn_0x02d0ac(r3);

label_0x260754: ;
    if (!0) goto label_0x260788;
    r23 = DYMsg(0, @selector(bounds));
    r24 = hook_or_fn_0x02d0ac(0);
    r25 = hook_or_fn_0x02d268(0);
    if (0.0 == 0.0) goto label_0x260788;
    r26 = hook_or_fn_0x02d0ac(0);

label_0x260788: ;
    r27 = DYCallSDK(objc_setAssociatedObject, arg0, 0x88be5c, 0, 1);
    if (!0) goto label_0x2607d0;
    if (g_data_0x88e590) goto label_0x2607c8;
    r28 = DYMsg(objc_getClass("NSHashTable"), @selector(weakObjectsHashTable));
    g_data_0x88e590 = r28;
    r29 = DYMsg(g_data_0x88e590, @selector(addObject:), arg0);
    goto label_0x2607d4;
    r30 = DYMsg(r29, @selector(removeObject:), arg0);
    if (stack_chk_guard != g_data_0x88e590) goto label_0x260858;
    return arg0;

label_0x2607f0: ;
    r31 = DYMsg(0x88e000, @selector(subviews));
    r32 = DYMsg(r31, @selector(countByEnumeratingWithState:objects:count:), &local_0x0, &local_0x48, 16);
    if (!r32) goto label_0x260844;

label_0x260814: ;
    if ((*DYVal(v8)) == (*DYVal(v8))) goto label_0x260824;
    r33 = DYCallSDK(objc_enumerationMutation, r31);
    if ((*DYVal(v8))[0] == arg0[r20]) goto label_0x26084c;
    if ((0 + 1) < r32) goto label_0x260818;
    r34 = DYMsg(r31, @selector(countByEnumeratingWithState:objects:count:), &local_0x0, &local_0x48, 16);
    if (r34) goto label_0x260814;

label_0x260844: ;
    goto label_0x260850;
    goto label_0x260714;

label_0x260858: ;

label_0x260714: ;
label_0x260728: ;
label_0x260730: ;
label_0x2607c8: ;
label_0x2607d0: ;
label_0x2607d4: ;
label_0x2607dc: ;
label_0x260818: ;
label_0x260824: ;
label_0x26084c: ;
label_0x260850: ;
    return (DYVal)DYVal();
}

// [0x26085c..0x2608d8]
DYVal hook_or_fn_0x26085c(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5;
    DYVal local_0x0, local_0x48;
    DYVal stack_chk_guard, v8;
    r1 = DYMsg(g_data_0x88e590, @selector(allObjects));
    r2 = DYMsg(r1, @selector(countByEnumeratingWithState:objects:count:), &local_0x0, &local_0x48, 16);
    if (!r2) goto label_0x2608c0;

label_0x260894: ;
    if ((*DYVal(v8)) == g_data_0x88e000) goto label_0x2608a4;
    r3 = DYCallSDK(objc_enumerationMutation, r1);
    r4 = hook_or_fn_0x2605c4((*DYVal(v8))[0]);
    if ((0 + 1) < r2) goto label_0x260898;
    r5 = DYMsg(r1, @selector(countByEnumeratingWithState:objects:count:), &local_0x0, &local_0x48, 16);
    if (r5) goto label_0x260894;
    if (stack_chk_guard != (*DYVal(v8))) goto label_0x2608d4;
    return r1;

label_0x2608d4: ;

label_0x260898: ;
label_0x2608a4: ;
label_0x2608c0: ;
    return (DYVal)DYVal();
}

// [0x2608d8..0x260984] // Refs: NSDictionary, NSNull
DYVal hook_or_fn_0x2608d8(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9;
    if (!arg0) goto label_0x26096c;
    r1 = DYMsg(objc_getClass("NSNull"), @selector(null));
    if (arg0 == r1) goto label_0x26096c;
    r2 = DYMsg(objc_getClass("NSDictionary"), @selector(class));
    r3 = DYCallSDK(objc_opt_isKindOfClass, arg0, r2, arg2, arg3);
    if (!(r3 & 1)) goto label_0x26093c;
    r4 = DYMsg(arg0, @selector(objectForKeyedSubscript:), arg1);
    goto label_0x26095c;
    r5 = DYCallSDK(NSSelectorFromString, arg1, r2, arg1, arg3);
    r6 = DYCallSDK(objc_opt_respondsToSelector, arg0, r5, arg1, arg3);
    if (!(r6 & 1)) goto label_0x26096c;
    r7 = DYMsg(arg0, @selector(valueForKey:), arg1);

label_0x26095c: ;
    goto label_0x260970;
    r8 = DYCallSDK(objc_begin_catch);
    r9 = DYCallSDK(objc_end_catch, r8);

label_0x26096c: ;
    return 0;

label_0x26093c: ;
label_0x260970: ;
    return (DYVal)DYVal();
}

// [0x260984..0x260aec] // Refs: NSNumber, NSString
DYVal hook_or_fn_0x260984(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12, r13, r14, r15, r16;
    DYVal r17, r18;
    DYVal local_0x8;
    DYVal w9;
    r1 = DYMsg(objc_getClass("NSNumber"), @selector(class));
    r2 = DYCallSDK(objc_opt_isKindOfClass, arg0, r1, arg2, arg3);
    if (!(r2 & 1)) goto label_0x2609cc;
    r3 = DYCallSDK(object_getClass, arg0, r1, arg2, arg3);
    r4 = DYCallSDK(object_getClass, kCFBooleanTrue, r1, arg2, arg3);
    if (r3 == r4) goto label_0x260a78;

label_0x2609cc: ;
    r5 = DYMsg(objc_getClass("NSString"), @selector(class));
    r6 = DYCallSDK(objc_opt_isKindOfClass, arg0, r5);
    if ((r6 & 1)) goto label_0x260a10;
    r7 = DYMsg(objc_getClass("NSNumber"), @selector(class));
    r8 = DYCallSDK(objc_opt_isKindOfClass, arg0, r7);
    if (!(r8 & 1)) goto label_0x260a0c;
    r9 = DYMsg(arg0, @selector(stringValue));
    goto label_0x260a14;

label_0x260a0c: ;
    r10 = DYMsg(0, @selector(length));
    if (!r10) goto label_0x260a60;
    r11 = DYMsg(0, @selector(length));
    if (r11 > 19) goto label_0x260a60;
    r12 = DYMsg(0, @selector(UTF8String));
    if (!r12) goto label_0x260a64;
    r13 = DYCallSDK(strlen, r12);
    r14 = DYMsg(0, @selector(length));
    if (r13 != r14) goto label_0x260a60;

label_0x260a4c: ;
    if (!w9) goto label_0x260a80;
    if ((w9 - 0x3a) >= -10) goto label_0x260a4c;

label_0x260a60: ;
    return 0;

label_0x260a78: ;
    goto label_0x260a68;

label_0x260a80: ;
    r15 = ___error();
    *r15 = 0;
    r16 = DYCallSDK(strtoll, 0, &local_0x8, 10);
    r17 = ___error(r16, &local_0x8, 10);
    if ((*DYVal(r17)) == 34) goto label_0x260a64;
    if ((*0)) goto label_0x260a64;
    if (((r16 >> 63) & 1)) goto label_0x260a64;
    r18 = DYMsg(objc_getClass("NSString"), @selector(stringWithFormat:), @"%lld");
    goto label_0x260a64;

label_0x260a10: ;
label_0x260a14: ;
label_0x260a64: ;
label_0x260a68: ;
    return (DYVal)DYVal();
}

// [0x260aec..0x260ba4] // Refs: NSDictionary, NSJSONSerialization, NSString
DYVal hook_or_fn_0x260aec(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9;
    r1 = DYMsg(objc_getClass("NSDictionary"), @selector(class));
    r2 = DYCallSDK(objc_opt_isKindOfClass, arg0, r1, arg2, arg3);
    if (!(r2 & 1)) goto label_0x260b24;
    goto label_0x260b94;
    r3 = DYMsg(objc_getClass("NSString"), @selector(class));
    r4 = DYCallSDK(objc_opt_isKindOfClass, arg0, r3, arg2, arg3);
    if (!(r4 & 1)) goto label_0x260b40;
    r5 = DYMsg(arg0, @selector(length));
    if (r5 <= 0x4000) goto label_0x260b48;

label_0x260b40: ;
    goto label_0x260b94;

label_0x260b48: ;
    r6 = DYMsg(arg0, @selector(dataUsingEncoding:), 4);
    r7 = DYMsg(objc_getClass("NSJSONSerialization"), @selector(JSONObjectWithData:options:error:), r6, 0, 0);
    r8 = DYMsg(objc_getClass("NSDictionary"), @selector(class));
    r9 = DYCallSDK(objc_opt_isKindOfClass, r7, r8, r6, 0);
    return ((r5 != 0x4000) ? DYVal(r7 ) : DYVal(0));

label_0x260b24: ;
label_0x260b94: ;
    return (DYVal)DYVal();
}

// [0x260ba4..0x260c14] // Refs: NSNumber
DYVal hook_or_fn_0x260ba4(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5;
    DYVal v0;
    r1 = DYMsg(objc_getClass("NSNumber"), @selector(class));
    r2 = DYCallSDK(objc_opt_isKindOfClass, arg0, r1, arg2, arg3);
    if (!(r2 & 1)) goto label_0x260be4;
    r3 = DYMsg(arg0, @selector(doubleValue));
    goto label_0x260c0c;

label_0x260be4: ;
    r4 = hook_or_fn_0x260984(arg0);
    r5 = DYMsg(r4, @selector(isEqual:), @"0");

label_0x260c0c: ;
    return v0;
}

// [0x260c14..0x260da0] // Refs: NSString
DYVal hook_or_fn_0x260c14(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12, r13, r14, r15;
    r1 = DYMsg(arg0, @selector(objectForKeyedSubscript:), @"tasks");
    r2 = DYMsg(objc_getClass("NSString"), @selector(stringWithFormat:), @"%ld");
    r3 = DYMsg(r1, @selector(objectForKeyedSubscript:), r2);
    if (!r3) goto label_0x260d14;
    r4 = DYMsg(r3, @selector(objectForKeyedSubscript:), @"status");
    r5 = DYMsg(r4, @selector(isEqual:), @"3");
    if (!r5) goto label_0x260d1c;
    r6 = DYMsg(r3, @selector(objectForKeyedSubscript:), @"total");
    r7 = DYMsg(r6, @selector(longLongValue));
    if (r7 < 1) goto label_0x260d24;
    r8 = DYMsg(r3, @selector(objectForKeyedSubscript:), @"completed");
    r9 = DYMsg(r8, @selector(longLongValue));
    r10 = DYMsg(r3, @selector(objectForKeyedSubscript:), @"total");
    r11 = DYMsg(r10, @selector(longLongValue));
    if (r9 >= r11) goto label_0x260d2c;
    goto label_0x260d80;

label_0x260d14: ;
    goto label_0x260d90;

label_0x260d1c: ;
    goto label_0x260d8c;

label_0x260d24: ;
    goto label_0x260d88;

label_0x260d2c: ;
    r12 = DYMsg(r3, @selector(objectForKeyedSubscript:), @"remain");
    r13 = DYMsg(r12, @selector(isEqual:), @"0");
    if (!r13) goto label_0x260d78;
    r14 = DYMsg(r3, @selector(objectForKeyedSubscript:), @"button");
    r15 = DYMsg(r14, @selector(isEqual:), @"0");
    goto label_0x260d7c;

label_0x260d78: ;
    return 0;

label_0x260d7c: ;
label_0x260d80: ;
label_0x260d88: ;
label_0x260d8c: ;
label_0x260d90: ;
    return (DYVal)DYVal();
}

// [0x260da0..0x261044] // Refs: NSString
DYVal hook_or_fn_0x260da0(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12, r13, r14, r15, r16;
    DYVal r17, r18, r19, r20, r21, r22, r23, r24, r25;
    r1 = DYMsg(arg0, @selector(objectForKeyedSubscript:), @"member");
    r2 = DYMsg(r1, @selector(boolValue));
    if (arg1 != 1) goto label_0x261034;
    if (!r2) goto label_0x261034;
    r3 = DYMsg(arg0, @selector(objectForKeyedSubscript:), @"status");
    r4 = DYMsg(r3, @selector(isEqual:), @"1");
    if (!r4) goto label_0x261008;
    r5 = DYMsg(arg0, @selector(objectForKeyedSubscript:), @"tasks");
    r6 = DYMsg(objc_getClass("NSString"), @selector(stringWithFormat:), @"%ld");
    r7 = DYMsg(r5, @selector(objectForKeyedSubscript:), r6);
    r8 = DYMsg(r7, @selector(objectForKeyedSubscript:), @"status");
    r9 = DYMsg(r8, @selector(isEqual:), @"2");
    if (!(r9 & 1)) goto label_0x261028;
    r10 = DYMsg(r7, @selector(objectForKeyedSubscript:), @"completed");
    r11 = DYMsg(r10, @selector(isEqual:), @"0");
    if (!r11) goto label_0x261024;
    r12 = DYMsg(r7, @selector(objectForKeyedSubscript:), @"total");
    r13 = DYMsg(r12, @selector(isEqual:), @"1");
    if (!r13) goto label_0x261020;
    r14 = DYMsg(r7, @selector(objectForKeyedSubscript:), @"button");
    r15 = DYMsg(r14, @selector(isEqual:), @"1");
    if (!r15) goto label_0x26101c;
    r16 = DYMsg(r7, @selector(objectForKeyedSubscript:), @"remain");
    r17 = DYMsg(r16, @selector(isEqual:), @"1");
    if (!r17) goto label_0x261018;
    r18 = DYMsg(r7, @selector(objectForKeyedSubscript:), @"source");
    r19 = DYMsg(r18, @selector(isEqual:), @"fansClub");
    if (!r19) goto label_0x261014;
    r20 = DYMsg(r7, @selector(objectForKeyedSubscript:), @"gift");
    r21 = DYMsg(r20, @selector(longLongValue));
    if (r21 < 1) goto label_0x261010;
    r22 = DYMsg(r7, @selector(objectForKeyedSubscript:), @"price");
    r23 = DYMsg(r22, @selector(isEqual:), @"1");
    if (!r23) goto label_0x26102c;
    r24 = DYMsg(arg0, @selector(objectForKeyedSubscript:), @"fansclub_send_gift");
    if (!r24) goto label_0x261030;
    r25 = DYMsg(arg0, @selector(objectForKeyedSubscript:), @"buff");
    if (!r25) goto label_0x26102c;
    goto label_0x261030;

label_0x261008: ;
    goto label_0x261034;

label_0x26102c: ;
    return 0;

label_0x261010: ;
label_0x261014: ;
label_0x261018: ;
label_0x26101c: ;
label_0x261020: ;
label_0x261024: ;
label_0x261028: ;
label_0x261030: ;
label_0x261034: ;
    return (DYVal)DYVal();
}

// [0x261044..0x261240] // Refs: NSDictionary, NSNumber
DYVal hook_or_fn_0x261044(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12, r13, r14, r15, r16;
    DYVal r17;
    DYVal v2;
    r1 = DYMsg(objc_getClass("NSDictionary"), @selector(class));
    r2 = DYCallSDK(objc_opt_isKindOfClass, arg0, r1, arg2, arg3);
    if (!(r2 & 1)) goto label_0x2610a0;
    r3 = DYMsg(arg0, @selector(objectForKeyedSubscript:), @"data_p");
    if (!r3) goto label_0x2610ec;
    goto label_0x26110c;

label_0x2610a0: ;
    r4 = hook_or_fn_0x2608d8(arg0, @"hasData_p");
    r5 = DYMsg(r4, @selector(boolValue));
    if (!r5) goto label_0x2610e4;
    r6 = hook_or_fn_0x2608d8(arg0, @"data_p");
    goto label_0x261110;

label_0x2610e4: ;
    goto label_0x261110;

label_0x2610ec: ;
    r7 = DYMsg(arg0, @selector(objectForKeyedSubscript:), @"data");

label_0x261110: ;
    r8 = hook_or_fn_0x261240(r7, @"userId", @"user_id", @"hasUserId");
    r9 = DYMsg(r8, @selector(isEqual:), arg1);
    if (!r9) goto label_0x2611d4;
    r10 = hook_or_fn_0x261240(r7, @"diamondX10", @"diamond_x10", @"hasDiamondX10");
    r11 = hook_or_fn_0x261240(r7, @"diamond", @"diamond", @"hasDiamond");
    if (!r10) goto label_0x2611dc;
    if (!r11) goto label_0x2611c0;
    r12 = DYMsg(r10, @selector(longLongValue));
    r13 = DYMsg(r11, @selector(longLongValue));
    if (r9 != r13) goto label_0x261220;

label_0x2611c0: ;
    r14 = DYMsg(r10, @selector(longLongValue));
    goto label_0x261208;

label_0x2611d4: ;
    goto label_0x26122c;

label_0x2611dc: ;
    if (!r11) goto label_0x261220;
    r15 = DYMsg(r11, @selector(longLongValue));
    if (r15 > 0xccc000000000000) goto label_0x261220;
    r16 = DYMsg(r11, @selector(longLongValue));

label_0x261208: ;
    r17 = DYMsg(objc_getClass("NSNumber"), @selector(numberWithLongLong:), v2);
    goto label_0x261224;

label_0x261220: ;
    return 0;

label_0x26110c: ;
label_0x261224: ;
label_0x26122c: ;
    return (DYVal)DYVal();
}

// [0x261240..0x2613ac] // Refs: NSDictionary, NSNumber, NSString
DYVal hook_or_fn_0x261240(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12, r13, r14, r15, r16;
    r1 = DYMsg(objc_getClass("NSDictionary"), @selector(class));
    r2 = DYCallSDK(objc_opt_isKindOfClass, arg0, r1, arg2, arg3);
    if (!(r2 & 1)) goto label_0x2612b0;
    r3 = hook_or_fn_0x2608d8(arg0, arg1, arg2, arg3);
    if (!arg2) goto label_0x261328;
    if (r3) goto label_0x261328;
    r4 = hook_or_fn_0x2608d8(arg0, arg2, arg2, arg3);
    goto label_0x261330;
    r5 = hook_or_fn_0x2608d8(arg0, arg3, arg2, arg3);
    r6 = DYMsg(objc_getClass("NSNumber"), @selector(class));
    r7 = DYCallSDK(objc_opt_isKindOfClass, r5, r6, arg2, arg3);
    if (!(r7 & 1)) goto label_0x2612e0;
    r8 = DYMsg(r5, @selector(boolValue));
    if (!r8) goto label_0x261370;
    r9 = hook_or_fn_0x2608d8(arg0, arg1, arg2, arg3);
    r10 = hook_or_fn_0x260984(r9, arg1, arg2, arg3);
    r11 = DYMsg(r5, @selector(boolValue));
    if ((r11 & 1)) goto label_0x261318;
    r12 = DYMsg(r10, @selector(longLongValue));
    if (r12 < 1) goto label_0x261378;
    goto label_0x261350;
    r13 = hook_or_fn_0x260984(r10, arg1, arg2, arg3);
    return r13;

label_0x261370: ;
    goto label_0x261350;
    r14 = hook_or_fn_0x2608d8(arg0, arg1);
    r15 = DYMsg(objc_getClass("NSString"), @selector(class));
    r16 = DYCallSDK(objc_opt_isKindOfClass, r14, r15);
    goto label_0x261320;

label_0x2612b0: ;
label_0x2612e0: ;
label_0x261318: ;
label_0x261320: ;
label_0x261328: ;
label_0x261330: ;
label_0x261350: ;
label_0x261378: ;
    return (DYVal)DYVal();
}

// [0x2613c8..0x2615a4] // Refs: DY778LampWeakHost, NSDictionary
DYVal hook_or_fn_0x2613c8(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12, r13, r14, r15, r16;
    DYVal r17, r18;
    DYVal local_0x30, local_0x8;
    DYVal stack_chk_guard, v30, w1;
    r1 = hook_or_fn_0x2f751c(arg0, @"roomGuarder", v30, arg3);
    r2 = hook_or_fn_0x2f751c(r1, @"roomModel", v30, arg3);
    r3 = hook_or_fn_0x2615a4(r2, arg1, v30, arg3);
    if ((r3 & 1)) goto label_0x26143c;
    r4 = hook_or_fn_0x2f751c(arg0, @"roomModel", v30, arg3);
    r5 = hook_or_fn_0x2615a4(r4, arg1, v30, arg3);
    if ((r5 & 1)) goto label_0x261468;
    r6 = hook_or_fn_0x261624(arg0, arg1, @"IESLiveRoomService", arg3);

label_0x261468: ;
    if (r6) goto label_0x261498;
    r7 = hook_or_fn_0x261624(arg0, arg1, @"IESLiveSendGiftAPI");
    r8 = hook_or_fn_0x2f751c(r7, @"roomModel", @"IESLiveSendGiftAPI");
    r9 = hook_or_fn_0x261ae0(r8, arg1, @"IESLiveSendGiftAPI");
    r10 = hook_or_fn_0x2f751c(r9, @"owner", @"IESLiveSendGiftAPI");
    r11 = hook_or_fn_0x261c98(r10, @"owner", @"IESLiveSendGiftAPI");
    r12 = DYMsg(r11, @selector(length));
    if (!r12) goto label_0x261548;
    if (!r9) goto label_0x261548;
    r13 = DYMsg(objc_getClass("DY778LampWeakHost"), @selector(new));
    r14 = DYMsg(r13, @selector(setOwner:), arg0);
    r15 = DYMsg(objc_getClass("NSDictionary"), @selector(dictionaryWithObjects:forKeys:count:), &local_0x30, &local_0x8, 5);
    if (stack_chk_guard != @selector(iconOnlyMode)) goto label_0x261574;
    return r15;

label_0x261574: ;
    goto label_0x261588;
    goto label_0x261588;
    goto label_0x261588;
    goto label_0x261588;

label_0x261588: ;
    if (w1 != 1) goto label_0x2615a0;
    r16 = DYCallSDK(objc_begin_catch);
    r17 = DYCallSDK(objc_end_catch, r16);
    goto label_0x261558;

label_0x2615a0: ;
    r18 = __Unwind_Resume();

label_0x26143c: ;
label_0x261498: ;
label_0x261548: ;
label_0x261558: ;
    return (DYVal)DYVal();
}

// [0x2615a4..0x261624]
DYVal hook_or_fn_0x2615a4(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4;
    if (!arg0) goto label_0x2615ec;
    r1 = DYMsg(arg1, @selector(length));
    if (!r1) goto label_0x2615ec;
    r2 = hook_or_fn_0x261ae0(arg0, arg1, arg2, arg3);
    if (!r2) goto label_0x2615f4;
    goto label_0x26160c;

label_0x2615ec: ;
    goto label_0x261610;

label_0x2615f4: ;
    r3 = hook_or_fn_0x2f7764(arg0);
    r4 = DYMsg(r3, @selector(isEqual:), arg1);
    return r4;

label_0x26160c: ;
label_0x261610: ;
    return (DYVal)DYVal();
}

// [0x261624..0x261ae0] // Refs: IESLiveDIManager, NSArray, NSMutableArray, NSNull
DYVal hook_or_fn_0x261624(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12, r13, r14, r15, r16;
    DYVal r17, r18, r19, r20, r21, r22, r23, r24, r25, r26, r27, r28, r29, r30, r31, r32;
    DYVal r33, r34, r35, r36, r37, r38, r39, r40, r41, r42, r43, r44, r45, r46;
    DYVal local_0x108, local_0x188, local_0x40, local_0x80, local_0xc0;
    DYVal stack_chk_guard, v29, v30, v8;
    r1 = DYCallSDK(NSProtocolFromString, arg2, arg1, arg2, v30);
    if (!arg0) goto label_0x261ab4;
    if (!r1) goto label_0x261ab4;
    r2 = DYMsg(arg1, @selector(length));
    if (!r2) goto label_0x261a98;
    r3 = hook_or_fn_0x261da8(DYCallSDK(NSClassFromString, @"IESLiveDIManager"), @"objectforProtocol:withContextAtttacher:", "@", @[@"@", @"@"]);
    if (!r3) goto label_0x261710;
    r4 = DYCallSDK(NSSelectorFromString, @"objectforProtocol:withContextAtttacher:", @"objectforProtocol:withContextAtttacher:", "@", @[@"@", @"@"]);
    r5 = DYMsg(DYCallSDK(NSClassFromString, @"IESLiveDIManager"), r4, r1);
    if (!r5) goto label_0x26170c;
    r6 = hook_or_fn_0x2615a4(r5, arg1, r1, arg0);
    if ((r6 & 1)) goto label_0x261ab4;
    r7 = DYMsg(arg2, @selector(isEqual:), @"IESLiveGiftModuleGiftManagerInterface");
    if ((r7 & 1)) goto label_0x261ab4;
    r8 = DYMsg(arg2, @selector(isEqual:), @"IESLiveSendGiftAPI");
    if (!r8) goto label_0x26170c;
    r9 = hook_or_fn_0x2f751c(r5, @"roomModel", @"IESLiveSendGiftAPI", arg0);
    if (!r9) goto label_0x261ab4;

label_0x261710: ;
    r10 = DYMsg(objc_getClass("NSMutableArray"), @selector(new));
    r11 = hook_or_fn_0x2f751c(arg0, @"roomConfig");
    if (r11) goto label_0x261760;
    r12 = DYMsg(objc_getClass("NSNull"), @selector(null));

label_0x261760: ;
    r13 = hook_or_fn_0x2f751c(arg0, @"containerContext");
    if (r13) goto label_0x26179c;
    r14 = DYMsg(objc_getClass("NSNull"), @selector(null));

label_0x26179c: ;
    r15 = DYMsg(objc_getClass("NSArray"), @selector(arrayWithObjects:count:), (v29 - 0xf8), 3);
    if (r13) goto label_0x2617c4;
    if (r11) goto label_0x2617d0;
    r16 = DYMsg(r15, @selector(countByEnumeratingWithState:objects:count:), &local_0xc0, (v29 - 0xe0), 16);
    if (!r16) goto label_0x261848;

label_0x2617f0: ;
    if ((*DYVal(v8)) == @selector(iconOnlyMode)) goto label_0x261800;
    r17 = DYCallSDK(objc_enumerationMutation, r15);
    r18 = hook_or_fn_0x2f751c((*DYVal(v8))[0], @"roomDI");
    if (!r18) goto label_0x26182c;
    r19 = DYMsg(r10, @selector(containsObject:), r18);
    if ((r19 & 1)) goto label_0x26182c;
    r20 = DYMsg(r10, @selector(addObject:), r18);
    if ((0 + 1) < r16) goto label_0x2617f4;
    r21 = DYMsg(r15, @selector(countByEnumeratingWithState:objects:count:), &local_0xc0, (v29 - 0xe0), 16);
    if (r21) goto label_0x2617f0;
    r22 = hook_or_fn_0x2f751c(arg0, @"attachingDIContext", &local_0xc0, (v29 - 0xe0));
    r23 = hook_or_fn_0x261da8(DYCallSDK(NSClassFromString, @"IESLiveDIManager"), @"shared", "@", NSArray0__struct);
    if (!r23) goto label_0x261934;
    r24 = DYCallSDK(NSSelectorFromString, @"shared", @"shared", "@", NSArray0__struct);
    r25 = DYMsg(DYCallSDK(NSClassFromString, @"IESLiveDIManager"), r24, "@");
    if (!r22) goto label_0x261900;
    r26 = hook_or_fn_0x261da8(r25, @"aDIForContext:", "@", @[@"@"]);
    if (!r26) goto label_0x261900;
    r27 = DYCallSDK(NSSelectorFromString, @"aDIForContext:", @"aDIForContext:", "@", @[@"@"]);
    r28 = DYMsg(r25, r27, r22);
    if (!r28) goto label_0x2618fc;
    r29 = DYMsg(r10, @selector(containsObject:), r28);
    if ((r29 & 1)) goto label_0x2618fc;
    r30 = DYMsg(r10, @selector(addObject:), r28);

label_0x261900: ;
    r31 = hook_or_fn_0x2f751c(r25, @"currentRoomDI");
    if (!r31) goto label_0x26192c;
    r32 = DYMsg(r10, @selector(containsObject:), r31);
    if ((r32 & 1)) goto label_0x26192c;
    r33 = DYMsg(r10, @selector(addObject:), r31);
    r34 = DYMsg(r10, @selector(countByEnumeratingWithState:objects:count:), &local_0x80, &local_0x188, 16);
    if (!r34) goto label_0x261aa0;

label_0x261968: ;
    if ((*DYVal(v8)) == (*DYVal(v8))) goto label_0x261978;
    r35 = DYCallSDK(objc_enumerationMutation, r10);

label_0x261978: ;
    r36 = DYMsg(@[@"cacheObjectWithProtocol:", @"objectWithProtocol:"], @selector(countByEnumeratingWithState:objects:count:), &local_0x40, &local_0x108, 16);
    if (!r36) goto label_0x261a68;

label_0x2619a4: ;
    if ((*DYVal(v8)) == (*DYVal(v8))) goto label_0x2619bc;
    r37 = DYCallSDK(objc_enumerationMutation, @[@"cacheObjectWithProtocol:", @"objectWithProtocol:"]);

label_0x2619bc: ;
    r38 = hook_or_fn_0x261da8(v8[0], v8[0], "@", @[@"@"]);
    if (!r38) goto label_0x261a48;
    r39 = DYCallSDK(NSSelectorFromString, v8[0], v8[0], "@", @[@"@"]);
    r40 = DYMsg(v8[0], r39, "@");
    if (!r40) goto label_0x261a44;
    r41 = hook_or_fn_0x2615a4(r40, r39, "@", @[@"@"]);
    if ((r41 & 1)) goto label_0x261a8c;
    r42 = DYMsg(arg2, @selector(isEqual:), @"IESLiveGiftModuleGiftManagerInterface");
    if ((r42 & 1)) goto label_0x261a8c;
    r43 = DYMsg(arg2, @selector(isEqual:), @"IESLiveSendGiftAPI");
    if (!r43) goto label_0x261a44;
    r44 = hook_or_fn_0x2f751c(r40, @"roomModel", @"IESLiveSendGiftAPI", @[@"@"]);
    if (!r44) goto label_0x261a8c;
    if ((0 + 1) < r36) goto label_0x2619a8;
    r45 = DYMsg(@[@"cacheObjectWithProtocol:", @"objectWithProtocol:"], @selector(countByEnumeratingWithState:objects:count:), &local_0x40, &local_0x108, 16);
    if (r45) goto label_0x2619a4;

label_0x261a68: ;
    if ((r44 + 1) < v8) goto label_0x26196c;
    r46 = DYMsg(r10, @selector(countByEnumeratingWithState:objects:count:), &local_0x80, &local_0x188, 16);
    if (r46) goto label_0x261968;

label_0x261a8c: ;
    goto label_0x261aa4;

label_0x261a98: ;
    goto label_0x261ab4;

label_0x261aa0: ;
    if (stack_chk_guard != v8) goto label_0x261adc;
    return 0;

label_0x261adc: ;

label_0x26170c: ;
label_0x2617c4: ;
label_0x2617d0: ;
label_0x2617f4: ;
label_0x261800: ;
label_0x26182c: ;
label_0x261848: ;
label_0x2618fc: ;
label_0x26192c: ;
label_0x261934: ;
label_0x26196c: ;
label_0x2619a8: ;
label_0x261a44: ;
label_0x261a48: ;
label_0x261aa4: ;
label_0x261ab4: ;
    return (DYVal)DYVal();
}

// [0x261ae0..0x261c98] // Refs: NSMutableArray
DYVal hook_or_fn_0x261ae0(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12, r13, r14;
    r1 = DYMsg(objc_getClass("NSMutableArray"), @selector(new));

label_0x261b04: ;
    if (!arg0) goto label_0x261c7c;
    if (0 > 4) goto label_0x261c7c;
    r2 = DYMsg(r1, @selector(indexOfObjectIdenticalTo:), arg0);
    if (r2 != 9223372036854775807) goto label_0x261c7c;
    r3 = DYMsg(r1, @selector(addObject:), arg0);
    r4 = hook_or_fn_0x2f751c(arg0, @"roomID", arg0);
    r5 = hook_or_fn_0x261d70(r4, @"roomID", arg0);
    if (!r5) goto label_0x261b60;
    goto label_0x261b8c;

label_0x261b60: ;
    r6 = hook_or_fn_0x2f751c(arg0, @"idStr");
    r7 = hook_or_fn_0x261d70(r6, @"idStr");
    if (!r7) goto label_0x261ba4;
    r8 = DYMsg(r7, @selector(isEqual:), arg1);
    if (!(r8 & 1)) goto label_0x261c78;

label_0x261ba4: ;
    r9 = hook_or_fn_0x2f751c(arg0, @"roomModel");
    if (r9 == 0) goto label_0x261bd8;
    goto label_0x261c54;

label_0x261bd8: ;
    if (!r7) goto label_0x261be8;
    goto label_0x261c10;

label_0x261be8: ;
    r10 = hook_or_fn_0x2f751c(r9, @"id_p");
    r11 = hook_or_fn_0x261d70(r10, @"id_p");

label_0x261c10: ;
    r12 = DYMsg(r11, @selector(isEqual:), arg1);
    if (!r12) goto label_0x261c5c;
    r13 = hook_or_fn_0x2f751c(r9, @"owner", arg1);
    r14 = hook_or_fn_0x261c98(r13, @"owner", arg1);
    if (!r14) goto label_0x261c60;

label_0x261c54: ;
    goto label_0x261c60;

label_0x261c5c: ;
    if (((r9 != 0) & 1)) goto label_0x261b04;
    goto label_0x261c80;

label_0x261c7c: ;
    return 0;

label_0x261b8c: ;
label_0x261c60: ;
label_0x261c78: ;
label_0x261c80: ;
    return (DYVal)DYVal();
}

// [0x261c98..0x261d70]
DYVal hook_or_fn_0x261c98(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6;
    r1 = hook_or_fn_0x2f751c(arg0, @"userID", arg2, arg3);
    r2 = hook_or_fn_0x261d70(r1, @"userID", arg2, arg3);
    if (!r2) goto label_0x261cec;
    goto label_0x261d58;

label_0x261cec: ;
    r3 = hook_or_fn_0x2f751c(arg0, @"idStr");
    r4 = hook_or_fn_0x261d70(r3, @"idStr");
    if (!r4) goto label_0x261d28;
    goto label_0x261d50;
    r5 = hook_or_fn_0x2f751c(arg0, @"id_p");
    r6 = hook_or_fn_0x261d70(r5, @"id_p");
    return r6;

label_0x261d28: ;
label_0x261d50: ;
label_0x261d58: ;
    return (DYVal)DYVal();
}

// [0x261d70..0x261da8]
DYVal hook_or_fn_0x261d70(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2;
    r1 = hook_or_fn_0x260984(arg0, arg1, arg2, arg3);
    r2 = DYMsg(r1, @selector(longLongValue));
    return ((r2 > 0) ? DYVal(r1 ) : DYVal(0));
}

// [0x261da8..0x261df4]
DYVal hook_or_fn_0x261da8(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2;
    DYVal v0;
    if (!arg0) goto label_0x261df0;
    r1 = DYCallSDK(object_getClass, arg0, arg1, arg2, arg3);
    r2 = hook_or_fn_0x261df4(r1, arg1, arg2, arg3);

label_0x261df0: ;
    return v0;
}

// [0x261df4..0x261f28]
DYVal hook_or_fn_0x261df4(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12;
    DYVal local_0x0;
    DYVal cond, stack_chk_guard, v8;
    if (!arg0) goto label_0x261ef0;
    r1 = DYCallSDK(NSSelectorFromString, arg1, arg1, arg2, arg3);
    r2 = DYCallSDK(class_getInstanceMethod, arg0, r1, arg2, arg3);
    if (!r2) goto label_0x261ef0;
    r3 = DYCallSDK(method_getNumberOfArguments, r2, r1, arg2, arg3);
    r4 = DYMsg(arg3, @selector(count));
    if (cond != 0) goto label_0x261eec;
    r5 = DYCallSDK(method_getReturnType, r2, &local_0x0, 80, arg3);
    r6 = DYCallSDK(strchr, arg2, &local_0x0, 80, arg3);
    if (!r6) goto label_0x261eec;
    r7 = DYMsg(arg3, @selector(count));
    if (0 >= r7) goto label_0x261f1c;
    r8 = DYCallSDK(method_getArgumentType, r2, (0 + 2), &local_0x0, 80);
    r9 = DYMsg(arg3, @selector(objectAtIndexedSubscript:), 0);
    r10 = DYMsg(r9, @selector(UTF8String));
    if ((*DYVal(r10)) != 0x42) goto label_0x261ec4;
    if (!r10[0x1]) goto label_0x261edc;

label_0x261ec4: ;
    r11 = DYCallSDK(strcmp, &local_0x0, r10);
    if (r11) goto label_0x261eec;

label_0x261ed4: ;
    goto label_0x261e78;

label_0x261edc: ;
    r12 = DYCallSDK(memchr, "BcC", 4);
    if (r12) goto label_0x261ed4;

label_0x261eec: ;
    if (stack_chk_guard != v8) goto label_0x261f24;
    return 0;

label_0x261f1c: ;
    goto label_0x261ef0;

label_0x261f24: ;

label_0x261e78: ;
label_0x261ef0: ;
    return (DYVal)DYVal();
}

// [0x261f28..0x262064]
DYVal hook_or_fn_0x261f28(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12;
    r1 = hook_or_fn_0x262064(arg0, arg1, arg2, arg3);
    if (!r1) goto label_0x262018;
    r2 = DYMsg(arg0, @selector(objectForKeyedSubscript:), @"roomService");
    r3 = DYMsg(arg0, @selector(objectForKeyedSubscript:), @"room");
    r4 = hook_or_fn_0x261ae0(r2, r3, @"room", arg3);
    r5 = hook_or_fn_0x2f751c(r4, @"owner", @"room", arg3);
    r6 = hook_or_fn_0x2f751c(r5, @"followInfo", @"room", arg3);
    r7 = hook_or_fn_0x2f751c(r6, @"followStatus", @"room", arg3);
    r8 = hook_or_fn_0x260984(r7, @"followStatus", @"room", arg3);
    r9 = hook_or_fn_0x2f751c(r6, @"invalidFollowStatus", @"room", arg3);
    r10 = DYMsg(r9, @selector(boolValue));
    if (!(r10 & 1)) goto label_0x262020;
    goto label_0x262044;

label_0x262018: ;
    goto label_0x262054;
    r11 = DYMsg(r8, @selector(isEqual:), @"1");
    if (!(r11 & 1)) goto label_0x262034;
    goto label_0x262044;

label_0x262034: ;
    r12 = DYMsg(r8, @selector(isEqual:), @"2");
    return r12;

label_0x262020: ;
label_0x262044: ;
label_0x262054: ;
    return (DYVal)DYVal();
}

// [0x262064..0x262190]
DYVal hook_or_fn_0x262064(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11;
    r1 = DYMsg(arg0, @selector(objectForKeyedSubscript:), @"roomService");
    r2 = DYMsg(arg0, @selector(objectForKeyedSubscript:), @"room");
    r3 = hook_or_fn_0x261ae0(r1, r2, @"room", arg3);
    if (!r3) goto label_0x262164;
    r4 = hook_or_fn_0x2f751c(r3, @"owner", @"room", arg3);
    r5 = hook_or_fn_0x261c98(r4, @"owner", @"room", arg3);
    r6 = DYMsg(arg0, @selector(objectForKeyedSubscript:), @"anchor");
    r7 = DYMsg(r5, @selector(isEqual:), r6);
    if (!r7) goto label_0x26216c;
    r8 = DYMsg(arg0, @selector(objectForKeyedSubscript:), @"user");
    r9 = hook_or_fn_0x261c98(r8, @"owner", @"user", arg3);
    r10 = DYMsg(arg0, @selector(objectForKeyedSubscript:), @"anchor");
    r11 = DYMsg(r9, @selector(isEqual:), r10);
    goto label_0x262170;

label_0x262164: ;
    goto label_0x26217c;

label_0x26216c: ;
    return 0;

label_0x262170: ;
label_0x26217c: ;
    return (DYVal)DYVal();
}

// [0x262190..0x263c18] // Refs: HTSLiveRoomGiftManager, IESLiveGiftListRequestParams, IESLiveGiveGiftConfiguration, IESLiveSendGiftAPIImpl
DYVal hook_or_fn_0x262190(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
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
    DYVal r241, r242, r243, r244;
    DYVal local_0x130, local_0x178, local_0x198, local_0x1b8, local_0x200, local_0x248, local_0x2c8, local_0x348, local_0x350, local_0x3b8, local_0x420, local_0x4a0;
    DYVal local_0x4b0, local_0x4c0, local_0x540, local_0xb0, local_0xf0;
    DYVal stack_chk_guard, v0, v29, v8, v9, w1;
    double d0 = 0.0, d8 = 0.0;
    r1 = hook_or_fn_0x262064(arg0, arg1, arg2, arg3);
    if (!(r1 & 1)) goto label_0x262438;
    r2 = DYMsg(arg2, @selector(objectForKeyedSubscript:), @"type");
    r3 = DYMsg(r2, @selector(integerValue));
    r4 = hook_or_fn_0x260da0(arg1, r3, @"type", arg3);
    r5 = DYMsg(r4, @selector(isEqual:), arg2);
    if (!r5) goto label_0x26244c;
    r6 = DYMsg(arg2, @selector(objectForKeyedSubscript:), @"type");
    r7 = DYMsg(r6, @selector(longLongValue));
    r8 = DYMsg(objc_getClass("NSNumber"), @selector(numberWithLongLong:), r7);
    r9 = DYMsg(objc_getClass("NSDictionary"), @selector(dictionaryWithObjects:forKeys:count:), &local_0x4c0, (v29 - 0xb0), 4);
    r10 = DYMsg(r9, @selector(mutableCopy));
    r11 = DYMsg(arg2, @selector(objectForKeyedSubscript:), @"type");
    r12 = DYMsg(r11, @selector(isEqual:), @"1");
    if (!r12) goto label_0x262340;
    r13 = DYMsg(arg1, @selector(objectForKeyedSubscript:), @"fansclub_send_gift");
    r14 = DYMsg(r10, @selector(setObject:forKeyedSubscript:), r13, @"fansclub_send_gift");
    r15 = DYMsg(r10, @selector(setObject:forKeyedSubscript:), @{@"send_source": @"fansClub"}, @"growth_task");

label_0x262340: ;
    r16 = DYMsg(arg2, @selector(objectForKeyedSubscript:), @"price");
    r17 = DYMsg(r16, @selector(longLongValue));
    r18 = DYMsg(objc_getClass("NSNumber"), @selector(numberWithLongLong:), r17);
    r19 = DYMsg(objc_getClass("NSDictionary"), @selector(dictionaryWithObjects:forKeys:count:), (v29 - 0xf0), &local_0x540, 2);
    r20 = DYMsg(r19, @selector(mutableCopy));
    r21 = DYMsg(arg2, @selector(objectForKeyedSubscript:), @"type");
    r22 = DYMsg(r21, @selector(isEqual:), @"1");
    if (!r22) goto label_0x262430;
    r23 = DYMsg(arg1, @selector(objectForKeyedSubscript:), @"buff");
    r24 = DYMsg(r23, @selector(longLongValue));
    r25 = DYMsg(objc_getClass("NSNumber"), @selector(numberWithLongLong:), r24);
    r26 = DYMsg(r20, @selector(setObject:forKeyedSubscript:), r25, @"buff_level");
    goto label_0x262450;

label_0x262438: ;
    r27 = DYMsg(arg3, @selector(setObject:forKeyedSubscript:), @"context_mismatch", @"reason");

label_0x262444: ;
    goto label_0x263adc;

label_0x26244c: ;
    if (!0) goto label_0x26256c;
    r28 = DYMsg(objc_getClass("NSMutableArray"), @selector(new));
    r29 = hook_or_fn_0x261f28(arg0);
    r30 = DYMsg(objc_getClass("NSNumber"), @selector(numberWithBool:), r29);
    r31 = DYMsg(arg3, @selector(setObject:forKeyedSubscript:), r30, @"followed");
    r32 = DYMsg(arg3, @selector(objectForKeyedSubscript:), @"followed");
    r33 = DYMsg(r32, @selector(boolValue));
    if ((r33 & 1)) goto label_0x2624d4;
    r34 = DYMsg(r28, @selector(addObject:), @"not_followed");

label_0x2624d4: ;
    r35 = DYMsg(arg0, @selector(objectForKeyedSubscript:), @"host");
    r36 = DYMsg(r35, @selector(owner));
    r37 = DYMsg(arg0, @selector(objectForKeyedSubscript:), @"room");
    r38 = hook_or_fn_0x261624(r36, r37, @"IESLiveSendGiftAPI");
    r39 = hook_or_fn_0x263c18(r38, @"sendGiftWithGiftId:config:count:sendType:sendScene:extra:callback:", @"IESLiveSendGiftAPI");
    if (!r38) goto label_0x262580;
    r40 = DYCallSDK(object_getClass, r38, @"sendGiftWithGiftId:config:count:sendType:sendScene:extra:callback:", @"IESLiveSendGiftAPI");
    r41 = DYCallSDK(NSStringFromClass, r40, @"sendGiftWithGiftId:config:count:sendType:sendScene:extra:callback:", @"IESLiveSendGiftAPI");
    goto label_0x262584;

label_0x26256c: ;
    r42 = DYMsg(arg3, @selector(setObject:forKeyedSubscript:), @"task_parameters", @"reason");
    goto label_0x263ad8;

label_0x262584: ;
    r43 = DYMsg(arg3, @selector(setObject:forKeyedSubscript:), @"nil", @"api_service_class");
    if (!r38) goto label_0x26259c;
    r44 = hook_or_fn_0x263db8(r38, @"sendGiftWithGiftId:config:count:sendType:sendScene:extra:callback:", @"nil", @"api_service_class");
    r45 = DYMsg(arg3, @selector(setObject:forKeyedSubscript:), r44, @"api_declared_encoding");
    r46 = hook_or_fn_0x263db8(r39, @"sendGiftWithGiftId:config:count:sendType:sendScene:extra:callback:", r44, @"api_declared_encoding");
    r47 = DYMsg(arg3, @selector(setObject:forKeyedSubscript:), r46, @"api_resolved_encoding");
    if (!r39) goto label_0x26260c;
    r48 = DYCallSDK(object_getClass, r39, @"sendGiftWithGiftId:config:count:sendType:sendScene:extra:callback:", r46, @"api_resolved_encoding");
    r49 = DYCallSDK(NSStringFromClass, r48, @"sendGiftWithGiftId:config:count:sendType:sendScene:extra:callback:", r46, @"api_resolved_encoding");
    goto label_0x262610;

label_0x262610: ;
    r50 = DYMsg(arg3, @selector(setObject:forKeyedSubscript:), @"nil", @"api_target_class");
    if (!r39) goto label_0x2627c0;
    r51 = DYMsg(arg0, @selector(objectForKeyedSubscript:), @"room");
    r52 = hook_or_fn_0x2615a4(r39, r51, @"room", @"api_target_class");
    if ((r52 & 1)) goto label_0x262808;
    r53 = hook_or_fn_0x2f751c(r39, @"roomModel", @"room", @"api_target_class");
    if (r53) goto label_0x262678;
    r54 = DYCallSDK(object_getClass, r39, @"roomModel", @"room", @"api_target_class");
    if (r54 == DYCallSDK(NSClassFromString, @"IESLiveSendGiftAPIImpl")) goto label_0x263b18;

label_0x262678: ;
    r55 = DYMsg(objc_getClass("NSNumber"), @selector(numberWithBool:), 0);
    r56 = DYMsg(arg3, @selector(setObject:forKeyedSubscript:), r55, @"api_private_binding_available");
    if (!(0 & 1)) goto label_0x2627e8;
    r57 = DYMsg(DYCallSDK(NSClassFromString, @"IESLiveSendGiftAPIImpl"), @selector(new));
    r58 = DYMsg(arg0, @selector(objectForKeyedSubscript:), @"roomService");
    r59 = hook_or_fn_0x263e44(r57, @"roomModel", r58, @"api_private_binding_available");
    r60 = DYMsg(@[@"attachingDIContext", @"monitor", @"certifyCenter", @"trackContext", @"sendGiftExtraParams"], @selector(countByEnumeratingWithState:objects:count:), &local_0x130, &local_0x420, 16);
    if (!r60) goto label_0x26278c;

label_0x262714: ;

label_0x262718: ;
    if ((*DYVal(v8)) == (*DYVal(v8))) goto label_0x262728;
    r61 = DYCallSDK(objc_enumerationMutation, @[@"attachingDIContext", @"monitor", @"certifyCenter", @"trackContext", @"sendGiftExtraParams"]);

label_0x262728: ;
    r62 = DYMsg(v8[0], @selector(isEqual:), @"attachingDIContext");
    r63 = hook_or_fn_0x2f751c(((r62 != 0) ? DYVal(v8 ) : DYVal(v9)), v8[0], @"attachingDIContext");
    if (!r63) goto label_0x26276c;
    r64 = hook_or_fn_0x263e44(r57, v8[0], r63);
    if ((0 + 1) < r60) goto label_0x262718;
    r65 = DYMsg(@[@"attachingDIContext", @"monitor", @"certifyCenter", @"trackContext", @"sendGiftExtraParams"], @selector(countByEnumeratingWithState:objects:count:), &local_0x130, &local_0x420, 16);
    if (r65) goto label_0x262714;

label_0x26278c: ;
    if (!(r59 & 1)) goto label_0x2627f8;
    r66 = DYMsg(arg0, @selector(objectForKeyedSubscript:), @"room");
    r67 = hook_or_fn_0x2615a4(r57, r66, @"room");
    if (!(r67 & 1)) goto label_0x2627f8;
    goto label_0x262804;

label_0x2627c0: ;
    r68 = DYMsg(r28, @selector(addObject:), ((r38 == 0) ? DYVal(@"gift_api_missing" ) : DYVal(@"gift_api_signature")));
    goto label_0x262808;

label_0x2627e8: ;
    r69 = DYMsg(r28, @selector(addObject:), @"gift_api_binding");
    goto label_0x262808;

label_0x2627f8: ;
    r70 = DYMsg(r28, @selector(addObject:), @"gift_api_binding");

label_0x262808: ;
    r71 = DYMsg(arg0, @selector(objectForKeyedSubscript:), @"room");
    r72 = hook_or_fn_0x2615a4(0, r71, @"room");
    r73 = DYMsg(objc_getClass("NSNumber"), @selector(numberWithBool:), r72);
    r74 = DYMsg(arg3, @selector(setObject:forKeyedSubscript:), r73, @"api_room_matches");
    r75 = DYMsg(arg0, @selector(objectForKeyedSubscript:), @"user");
    r76 = hook_or_fn_0x261da8(r75, @"userID", "@", NSArray0__struct);
    if ((r76 & 1)) goto label_0x262884;
    r77 = DYMsg(r28, @selector(addObject:), @"recipient_signature");
    r78 = DYMsg(arg0, @selector(objectForKeyedSubscript:), @"room");
    r79 = hook_or_fn_0x261624(r36, r78, @"IESLiveGiftModuleGiftManagerInterface", NSArray0__struct);
    r80 = hook_or_fn_0x263c18(r79, @"totalGiftWithId:", @"IESLiveGiftModuleGiftManagerInterface", NSArray0__struct);
    if (r80) goto label_0x26293c;
    r81 = hook_or_fn_0x261da8(DYCallSDK(NSClassFromString, @"HTSLiveRoomGiftManager"), @"sharedManager", "@", NSArray0__struct);
    if (!r81) goto label_0x262920;
    r82 = DYCallSDK(NSSelectorFromString, @"sharedManager", @"sharedManager", "@", NSArray0__struct);
    r83 = DYMsg(DYCallSDK(NSClassFromString, @"HTSLiveRoomGiftManager"), r82, "@");
    goto label_0x262924;

label_0x262920: ;
    r84 = hook_or_fn_0x263c18(0, @"totalGiftWithId:");

label_0x26293c: ;
    if (!r79) goto label_0x26295c;
    r85 = DYCallSDK(object_getClass, r79);
    r86 = DYCallSDK(NSStringFromClass, r85);
    goto label_0x262960;

label_0x262960: ;
    r87 = DYMsg(arg3, @selector(setObject:forKeyedSubscript:), @"nil", @"manager_service_class");
    if (!r79) goto label_0x262980;
    r88 = hook_or_fn_0x263db8(r79, @"totalGiftWithId:", @"nil", @"manager_service_class");
    r89 = DYMsg(arg3, @selector(setObject:forKeyedSubscript:), r88, @"manager_declared_encoding");
    r90 = hook_or_fn_0x263db8(r84, @"totalGiftWithId:", r88, @"manager_declared_encoding");
    r91 = DYMsg(arg3, @selector(setObject:forKeyedSubscript:), r90, @"manager_resolved_encoding");
    if (!r84) goto label_0x2629f0;
    r92 = DYCallSDK(object_getClass, r84, @"totalGiftWithId:", r90, @"manager_resolved_encoding");
    r93 = DYCallSDK(NSStringFromClass, r92, @"totalGiftWithId:", r90, @"manager_resolved_encoding");
    goto label_0x2629f4;

label_0x2629f4: ;
    r94 = DYMsg(arg3, @selector(setObject:forKeyedSubscript:), @"nil", @"manager_target_class");
    if (!r84) goto label_0x262a0c;

label_0x262a0c: ;
    r95 = hook_or_fn_0x2f751c(r84, @"giftListInterface");
    r96 = DYMsg(objc_getClass("NSNumber"), @selector(numberWithInt:), (r95 != 0));
    r97 = DYMsg(arg3, @selector(setObject:forKeyedSubscript:), r96, @"gift_list_transport_ready");
    r98 = hook_or_fn_0x261da8(r84, @"fetchGiftListWithLinkParams:pageType:completion:", "v", @[@"@", @"@", @"@?"]);
    r99 = DYMsg(objc_getClass("NSNumber"), @selector(numberWithBool:), r98);
    r100 = DYMsg(arg3, @selector(setObject:forKeyedSubscript:), r99, @"gift_list_loader_compatible");
    r101 = hook_or_fn_0x261da8(r84, @"loadLocalGiftMapWithRoom:", "v", @[@"@"]);
    r102 = DYMsg(objc_getClass("NSNumber"), @selector(numberWithBool:), r101);
    r103 = DYMsg(arg3, @selector(setObject:forKeyedSubscript:), r102, @"local_cache_loader_compatible");
    r104 = DYMsg(objc_getClass("NSNumber"), @selector(numberWithInt:), (DYCallSDK(NSClassFromString, @"IESLiveGiftListRequestParams") != 0));
    r105 = DYMsg(arg3, @selector(setObject:forKeyedSubscript:), r104, @"gift_list_params_available");
    if (((r84 != 0) & 1)) goto label_0x262b30;
    r106 = DYMsg(r28, @selector(addObject:), @"gift_manager_missing");

label_0x262b30: ;
    r107 = hook_or_fn_0x2f751c(r84, @"roomModel");
    if (!r107) goto label_0x262b5c;
    goto label_0x262b9c;

label_0x262b5c: ;
    r108 = hook_or_fn_0x2f751c(r84, @"assignee");
    r109 = hook_or_fn_0x2f751c(r108, @"roomService");
    r110 = DYMsg(arg0, @selector(objectForKeyedSubscript:), @"room");
    r111 = hook_or_fn_0x261ae0(r109, r110, @"room");
    if (!(r84 != 0)) goto label_0x262c3c;
    if (!r84) goto label_0x262c48;
    r112 = hook_or_fn_0x2f751c(r111, @"owner", @"room");
    r113 = hook_or_fn_0x261c98(r112, @"owner", @"room");
    r114 = DYMsg(arg0, @selector(objectForKeyedSubscript:), @"anchor");
    r115 = DYMsg(r113, @selector(isEqual:), r114);
    goto label_0x262c4c;

label_0x262c3c: ;
    if (r109) goto label_0x262bec;

label_0x262c48: ;

label_0x262c4c: ;
    r116 = DYMsg(objc_getClass("NSNumber"), @selector(numberWithInt:), (r111 != 0));
    r117 = DYMsg(arg3, @selector(setObject:forKeyedSubscript:), r116, @"manager_room_matches");
    r118 = DYMsg(objc_getClass("NSNumber"), @selector(numberWithBool:), 1);
    r119 = DYMsg(arg3, @selector(setObject:forKeyedSubscript:), r118, @"manager_anchor_matches");
    r120 = DYMsg(arg3, @selector(setObject:forKeyedSubscript:), (((r109 == 0) != 0) ? @"shared.totalGiftWithId" : @"room.totalGiftWithId"), @"gift_cache_path");
    if (!((r84 == 0) & 1)) goto label_0x262d00;
    if (((r84 == 0) & 1)) goto label_0x262d0c;
    goto label_0x262d08;

label_0x262d00: ;
    r121 = DYMsg(r28, @selector(addObject:), @"manager_room_mismatch");

label_0x262d0c: ;
    r122 = DYMsg(arg2, @selector(objectForKeyedSubscript:), @"gift");
    r123 = DYMsg(r122, @selector(longLongValue));
    r124 = DYMsg(objc_getClass("NSNumber"), @selector(numberWithLongLong:), r123);
    if (r122 != 1) goto label_0x262d74;
    r125 = DYCallSDK(NSSelectorFromString, @"totalGiftWithId:", r123);
    r126 = DYMsg(r84, r125, r124);
    goto label_0x262d78;

label_0x262d74: ;

label_0x262d78: ;
    if ((r84 == 0) != 1) goto label_0x262e24;
    r127 = hook_or_fn_0x261da8(r84, @"loadLocalGiftMapWithRoom:", "v", @[@"@"]);
    if (!r127) goto label_0x262e20;
    r128 = DYCallSDK(NSSelectorFromString, @"loadLocalGiftMapWithRoom:", @"loadLocalGiftMapWithRoom:", "v", @[@"@"]);
    r129 = DYMsg(arg0, @selector(objectForKeyedSubscript:), @"roomService");
    r130 = DYMsg(r84, r128, r129);
    r131 = DYCallSDK(NSSelectorFromString, @"totalGiftWithId:", r128, r129, @[@"@"]);
    r132 = DYMsg(r84, r131, r124);
    r133 = DYMsg(arg3, @selector(setObject:forKeyedSubscript:), kCFBooleanTrue, @"local_gift_cache_loaded");
    goto label_0x262e24;

label_0x262e20: ;

label_0x262e24: ;
    if ((r84 == 0) != 1) goto label_0x2632cc;
    r134 = hook_or_fn_0x2f751c(r84, @"giftListInterface");
    r135 = DYMsg(objc_getClass("NSNumber"), @selector(numberWithInt:), (r134 != 0));
    r136 = DYMsg(arg3, @selector(setObject:forKeyedSubscript:), r135, @"gift_list_transport_ready");
    r137 = hook_or_fn_0x261da8(r84, @"fetchGiftListWithLinkParams:pageType:completion:", "v", @[@"@", @"@", @"@?"]);
    if (!r137) goto label_0x2632b8;
    r138 = DYMsg(arg3, @selector(objectForKeyedSubscript:), @"gift_list_transport_ready");
    r139 = DYMsg(r138, @selector(boolValue));
    if (!r139) goto label_0x2632b8;
    r140 = hook_or_fn_0x191df0(r138, @"fetchGiftListWithLinkParams:pageType:completion:", @"gift_list_transport_ready", @[@"@", @"@", @"@?"]);
    r141 = DYMsg(arg0, @selector(objectForKeyedSubscript:), @"room");
    r142 = DYMsg(objc_getClass("NSString"), @selector(stringWithFormat:), @"%@/%@/%@");
    r143 = DYCallSDK(objc_getAssociatedObject, r84, 0x88bb40, @"%@/%@/%@", @[@"@", @"@", @"@?"]);
    r144 = DYMsg(objc_getClass("NSProcessInfo"), @selector(processInfo));
    r145 = DYMsg(r144, @selector(systemUptime));
    r146 = DYMsg(r143, @selector(objectForKeyedSubscript:), @"scope");
    r147 = DYMsg(r146, @selector(isEqual:), r142);
    if (!(r147 & 1)) goto label_0x26300c;
    r148 = DYMsg(r143, @selector(objectForKeyedSubscript:), @"time");
    r149 = DYMsg(r148, @selector(doubleValue));
    if (!((d8 - d0) > 60)) goto label_0x263010;
    r150 = DYMsg(arg3, @selector(setObject:forKeyedSubscript:), kCFBooleanTrue, @"gift_list_load_requested");
    goto label_0x2632b0;
    r151 = DYMsg(DYCallSDK(NSClassFromString, @"IESLiveGiftListRequestParams"), @selector(new));
    r152 = DYMsg(arg0, @selector(objectForKeyedSubscript:), @"roomService");
    r153 = DYMsg(arg0, @selector(objectForKeyedSubscript:), @"roomService");
    r154 = DYMsg(arg0, @selector(objectForKeyedSubscript:), @"user");
    r155 = DYMsg(objc_getClass("NSArray"), @selector(arrayWithObjects:count:), (v29 - 0xf8), 1);
    r156 = DYMsg(objc_getClass("NSDictionary"), @selector(dictionaryWithObjects:forKeys:count:), (v29 - 0xb0), (v29 - 0xf0), 8);
    r157 = DYMsg(r156, @selector(countByEnumeratingWithState:objects:count:), &local_0x540, &local_0x4c0, 16);
    if (!r157) goto label_0x2631ac;

label_0x26314c: ;

label_0x263150: ;
    if ((*DYVal(v8)) == @selector(iconOnlyMode)) goto label_0x263160;
    r158 = DYCallSDK(objc_enumerationMutation, r156);

label_0x263160: ;
    r159 = [(id)r156 objectForKeyedSubscript:@"total_price"[0]];
    r160 = hook_or_fn_0x263e44(r151, @"total_price"[0], r159);
    if (!(r160 & 1)) goto label_0x263290;
    if ((0 + 1) < r157) goto label_0x263150;
    r161 = DYMsg(r156, @selector(countByEnumeratingWithState:objects:count:), &local_0x540, &local_0x4c0, 16);
    if (r161) goto label_0x26314c;
    r162 = hook_or_fn_0x2f751c(r84, @"defaultPageType", &local_0x540, &local_0x4c0);
    r163 = hook_or_fn_0x260984(r162, @"defaultPageType", &local_0x540, &local_0x4c0);
    if (((r163 == 0) & 1)) goto label_0x2632a4;
    r164 = DYMsg(objc_getClass("NSNumber"), @selector(numberWithDouble:), d0);
    r165 = DYMsg(objc_getClass("NSDictionary"), @selector(dictionaryWithObjects:forKeys:count:), &local_0x4b0, &local_0x4a0, 2);
    r166 = DYCallSDK(objc_setAssociatedObject, r84, 0x88bb40, r165, 1);
    r167 = DYCallSDK(NSSelectorFromString, @"fetchGiftListWithLinkParams:pageType:completion:", 0x88bb40, r165, 1);
    r168 = DYMsg(r84, r167, r151);
    r169 = DYMsg(arg3, @selector(setObject:forKeyedSubscript:), kCFBooleanTrue, @"gift_list_load_requested");
    goto label_0x2632a4;

label_0x263290: ;
    r170 = DYMsg(arg3, @selector(setObject:forKeyedSubscript:), r164, @"gift_list_params_missing");

label_0x2632cc: ;
    if (!v0) goto label_0x2632e8;
    r171 = DYCallSDK(object_getClass);
    r172 = DYCallSDK(NSStringFromClass, r171);
    goto label_0x2632ec;

label_0x2632ec: ;
    r173 = DYMsg(arg3, @selector(setObject:forKeyedSubscript:), @"nil", @"gift_class");
    if (!0) goto label_0x263304;

label_0x263304: ;
    r174 = DYMsg(arg2, @selector(objectForKeyedSubscript:), @"type");
    r175 = DYMsg(arg3, @selector(setObject:forKeyedSubscript:), ((r174 == 0) ? DYVal(@"unknown" ) : DYVal(r174)), @"task_type");
    r176 = DYMsg(arg2, @selector(objectForKeyedSubscript:), @"gift");
    r177 = DYMsg(arg3, @selector(setObject:forKeyedSubscript:), ((r176 == 0) ? DYVal(@"unknown" ) : DYVal(r176)), @"expected_gift");
    r178 = DYMsg(arg2, @selector(objectForKeyedSubscript:), @"price");
    r179 = DYMsg(arg3, @selector(setObject:forKeyedSubscript:), ((r178 == 0) ? DYVal(@"unknown" ) : DYVal(r178)), @"quoted_price");
    r180 = hook_or_fn_0x2f751c(0, @"id_p", ((r178 == 0) ? DYVal(@"unknown" ) : DYVal(r178)), @"quoted_price");
    r181 = hook_or_fn_0x261d70(r180, @"id_p", ((r178 == 0) ? DYVal(@"unknown" ) : DYVal(r178)), @"quoted_price");
    r182 = DYMsg(arg3, @selector(setObject:forKeyedSubscript:), ((r181 == 0) ? DYVal(@"unknown" ) : DYVal(r181)), @"native_gift");
    r183 = hook_or_fn_0x2f751c(0, @"diamondCount", ((r181 == 0) ? DYVal(@"unknown" ) : DYVal(r181)), @"native_gift");
    r184 = hook_or_fn_0x260984(r183, @"diamondCount", ((r181 == 0) ? DYVal(@"unknown" ) : DYVal(r181)), @"native_gift");
    r185 = DYMsg(arg3, @selector(setObject:forKeyedSubscript:), ((r184 == 0) ? DYVal(@"unknown" ) : DYVal(r184)), @"native_price");
    if (((0 == 0) & 1)) goto label_0x2634a8;
    r186 = DYMsg(arg3, @selector(objectForKeyedSubscript:), @"native_gift");
    r187 = DYMsg(arg2, @selector(objectForKeyedSubscript:), @"gift");
    r188 = DYMsg(r186, @selector(isEqual:), r187);
    if (!r188) goto label_0x2634b4;
    r189 = DYMsg(arg3, @selector(objectForKeyedSubscript:), @"native_price");
    r190 = DYMsg(r189, @selector(isEqual:), @"1");
    if ((r190 & 1)) goto label_0x2634c0;
    goto label_0x2634bc;

label_0x2634a8: ;
    goto label_0x2634bc;

label_0x2634b4: ;
    r191 = DYMsg(r28, @selector(addObject:), @"gift_id_mismatch");

label_0x2634c0: ;
    r192 = DYMsg(arg0, @selector(objectForKeyedSubscript:), @"user");
    r193 = DYMsg(objc_getClass("NSArray"), @selector(arrayWithObjects:count:), &local_0x348, 1);
    r194 = DYMsg(objc_getClass("NSDictionary"), @selector(dictionaryWithObjects:forKeys:count:), &local_0x3b8, &local_0x350, 13);
    r195 = DYMsg(r194, @selector(mutableCopy));
    if (((0 == 0) & 1)) goto label_0x263640;
    r196 = DYMsg(r192, @selector(setObject:forKeyedSubscript:), &local_0x3b8, @"gift");

label_0x263640: ;
    r197 = DYMsg(0, @selector(objectForKeyedSubscript:), @"buff_level");
    if (!r197) goto label_0x263690;
    r198 = DYMsg(0, @selector(objectForKeyedSubscript:), @"buff_level");
    r199 = DYMsg(r195, @selector(setObject:forKeyedSubscript:), r198, @"buffLevel");

label_0x263690: ;
    r200 = DYMsg(r195, @selector(allKeys));
    r201 = DYMsg(objc_getClass("NSMutableSet"), @selector(setWithArray:), r200);
    r202 = DYMsg(r201, @selector(addObject:), @"gift");
    r203 = DYMsg(objc_getClass("NSMutableArray"), @selector(new));
    r204 = DYMsg(r201, @selector(countByEnumeratingWithState:objects:count:), &local_0xf0, &local_0x2c8, 16);
    if (!r204) goto label_0x2637bc;

label_0x263708: ;

label_0x26370c: ;
    if ((*DYVal(v8)) == @selector(iconOnlyMode)) goto label_0x26371c;
    r205 = DYCallSDK(objc_enumerationMutation, r201);

label_0x26371c: ;
    r206 = DYMsg(v8[0], @selector(substringToIndex:), 1);
    r207 = DYMsg(r206, @selector(uppercaseString));
    r208 = DYMsg(v8[0], @selector(substringFromIndex:), 1);
    r209 = DYMsg(objc_getClass("NSString"), @selector(stringWithFormat:), @"set%@%@:");
    r210 = DYCallSDK(NSSelectorFromString, r209, @"set%@%@:");
    r211 = DYMsg(DYCallSDK(NSClassFromString, @"IESLiveGiveGiftConfiguration"), @selector(instancesRespondToSelector:), r210);
    if ((r211 & 1)) goto label_0x26379c;
    r212 = DYMsg(r203, @selector(addObject:), v8[0]);
    if ((0 + 1) < r204) goto label_0x26370c;
    r213 = DYMsg(r201, @selector(countByEnumeratingWithState:objects:count:), &local_0xf0, &local_0x2c8, 16);
    if (r213) goto label_0x263708;
    r214 = DYMsg(arg3, @selector(setObject:forKeyedSubscript:), r203, @"configuration_missing_fields");
    if (!DYCallSDK(NSClassFromString, @"IESLiveGiveGiftConfiguration")) goto label_0x2637ec;
    r215 = DYMsg(r203, @selector(count));
    if (!r215) goto label_0x2637f8;
    goto label_0x2637f4;

label_0x2637ec: ;
    r216 = DYMsg(r28, @selector(addObject:), @"configuration_missing");

label_0x2637f8: ;
    r217 = DYMsg(arg3, @selector(setObject:forKeyedSubscript:), r28, @"failures");
    r218 = DYMsg(arg3, @selector(setObject:forKeyedSubscript:), kCFBooleanFalse, @"configuration_values_verified");
    r219 = DYMsg(r28, @selector(count));
    if (!r219) goto label_0x26384c;
    r220 = DYMsg(r28, @selector(firstObject));
    r221 = DYMsg(arg3, @selector(setObject:forKeyedSubscript:), r220, @"reason");

label_0x263844: ;
    goto label_0x263aa0;
    r222 = DYMsg(r220, @selector(new));
    if (!r222) goto label_0x263b04;
    r223 = DYMsg(r195, @selector(countByEnumeratingWithState:objects:count:), &local_0xb0, &local_0x248, 16);
    if (!r223) goto label_0x2638dc;

label_0x26387c: ;
    if ((*DYVal(v8)) == (*DYVal(v8))) goto label_0x26388c;
    r224 = DYCallSDK(objc_enumerationMutation, r195);

label_0x26388c: ;
    r225 = DYMsg(r195, @selector(objectForKeyedSubscript:), v8[0]);
    r226 = hook_or_fn_0x263e44(r222, v8[0], r225);
    if (!(r226 & 1)) goto label_0x263a78;
    if ((0 + 1) < r223) goto label_0x263880;
    r227 = DYMsg(r195, @selector(countByEnumeratingWithState:objects:count:), &local_0xb0, &local_0x248, 16);
    if (r227) goto label_0x26387c;
    r228 = DYMsg(arg3, @selector(setObject:forKeyedSubscript:), @"prepared", @"reason");
    r229 = DYMsg(arg3, @selector(setObject:forKeyedSubscript:), kCFBooleanTrue, @"configuration_values_verified");
    r230 = DYMsg(0, @selector(mutableCopy));
    r231 = DYMsg(0, @selector(objectForKeyedSubscript:), @"total_price");
    r232 = DYMsg(objc_getClass("NSDictionary"), @selector(dictionaryWithObjects:forKeys:count:), &local_0x200, &local_0x1b8, 9);
    r233 = DYMsg(r230, @selector(addEntriesFromDictionary:), r232);
    r234 = DYMsg(arg2, @selector(objectForKeyedSubscript:), @"gift");
    r235 = DYMsg(objc_getClass("NSDictionary"), @selector(dictionaryWithObjects:forKeys:count:), &local_0x198, &local_0x178, 4);
    goto label_0x263a9c;

label_0x263a78: ;
    r236 = DYMsg(arg3, @selector(setObject:forKeyedSubscript:), @"configuration_field", @"reason");
    r237 = DYMsg(arg3, @selector(setObject:forKeyedSubscript:), r234, @"field");
    if (stack_chk_guard != v8) goto label_0x263b3c;
    return 0;

label_0x263b04: ;
    r238 = DYMsg(arg3, @selector(setObject:forKeyedSubscript:), @"configuration_missing", @"reason");
    goto label_0x263844;

label_0x263b18: ;
    r239 = hook_or_fn_0x261da8(0, @"setRoomModel:", "v", @[@"@"]);
    goto label_0x26267c;

label_0x263b3c: ;
    goto label_0x263bd4;
    goto label_0x263bd4;
    goto label_0x263bd4;
    goto label_0x263bd4;
    goto label_0x263bd4;
    goto label_0x263bd4;
    goto label_0x263bdc;
    goto label_0x263bdc;
    goto label_0x263bdc;
    goto label_0x263bd4;
    goto label_0x263bd4;
    goto label_0x263bdc;
    goto label_0x263bdc;
    goto label_0x263bd4;
    goto label_0x263bd4;
    goto label_0x263bd4;
    goto label_0x263bd4;
    goto label_0x263bd4;
    goto label_0x263bd4;
    goto label_0x263bd4;
    goto label_0x263bd4;
    goto label_0x263bd4;
    if (w1) goto label_0x263be0;
    goto label_0x263c14;
    goto label_0x263bdc;
    goto label_0x263bdc;
    goto label_0x263bdc;
    goto label_0x263bdc;
    goto label_0x263bd4;
    goto label_0x263bdc;
    goto label_0x263bd4;
    goto label_0x263bdc;
    goto label_0x263bdc;
    goto label_0x263bdc;
    goto label_0x263bd4;
    goto label_0x263bd4;

label_0x263bd4: ;
    goto label_0x263be0;

label_0x263bdc: ;

label_0x263be0: ;
    if (w1 != 1) goto label_0x263c14;
    r240 = DYCallSDK(objc_begin_catch, v0);
    r241 = DYMsg(arg3, @selector(setObject:forKeyedSubscript:), @"native_exception", @"reason");
    r242 = DYCallSDK(objc_end_catch, r240, @"native_exception", @"reason");
    goto label_0x262444;
    r243 = DYCallSDK(objc_end_catch, r242, @"native_exception", @"reason");
    goto label_0x263c14;
    r244 = __Unwind_Resume(r243, @"native_exception", @"reason");

label_0x262430: ;
label_0x262450: ;
label_0x262580: ;
label_0x26259c: ;
label_0x26260c: ;
label_0x26267c: ;
label_0x26276c: ;
label_0x262804: ;
label_0x262884: ;
label_0x262924: ;
label_0x26295c: ;
label_0x262980: ;
label_0x2629f0: ;
label_0x262b9c: ;
label_0x262bec: ;
label_0x262d08: ;
label_0x26300c: ;
label_0x263010: ;
label_0x2631ac: ;
label_0x2632a4: ;
label_0x2632b0: ;
label_0x2632b8: ;
label_0x2632e8: ;
label_0x2634bc: ;
label_0x26379c: ;
label_0x2637bc: ;
label_0x2637f4: ;
label_0x26384c: ;
label_0x263880: ;
label_0x2638dc: ;
label_0x263a9c: ;
label_0x263aa0: ;
label_0x263ad8: ;
label_0x263adc: ;
label_0x263c14: ;
    return (DYVal)DYVal();
}

#pragma mark - @implementation DY778LampWeakHost

@implementation DY778LampWeakHost

// [0x2613ac..0x2613c0]
- (id)owner {
    return self->_owner;
}

// [0x2613c0..0x2613c4]
- (void)setOwner:(id)owner {
    self->_owner = owner;
    return;
}


@end
