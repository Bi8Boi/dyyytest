// ============================================================================
//  DY778PreviewFormatter.mm
//  Subsystem : DY778 / Core
//  Hierarchy : DY778PreviewFormatter : NSObject
//  Layout    : Binary Class @ 0x885fc0 | Instance Size: 8 bytes
//  Members   : 0 ivars, 0 properties, 2 methods, 10 helper/hook funcs
//  Class Refs: NSArray, NSCalendar, NSData, NSDateFormatter, NSDictionary, NSJSONSerialization, NSLocale, NSMutableArray (+5 more)
// ============================================================================

#import "DYinsHeaders.h"
#import "HostAppHeaders.h"

#pragma mark - Associated Static Helpers, Block Callbacks & Hook Replacements

// [0x2eb064..0x2eb0a4]
DYVal hook_or_fn_0x2eb064(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    double d0 = 0.0, d1 = 0.0;
    if (d0 != 86400) goto label_0x2eb094;
    return 0;

label_0x2eb094: ;
    return (d1 == d0);
}

// [0x2eb0a4..0x2eb0d4]
DYVal hook_or_fn_0x2eb0a4(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2;
    r1 = DYMsg(*(arg0 + 0x20), @selector(setTimer:), 0);
    r2 = DYMsg(*(arg0 + 0x20), @selector(tick));
    return *(arg0 + 0x20);
}

// [0x2eb0d4..0x2eb174] // Refs: NSThread
DYVal hook_or_fn_0x2eb0d4(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10;
    r1 = DYMsg(objc_getClass("NSThread"), @selector(isMainThread));
    if (!r1) goto label_0x2eb168;
    r2 = DYMsg(g_data_0x88e870, @selector(host));
    if (r2 != arg0) goto label_0x2eb168;
    r3 = DYMsg(g_data_0x88e870, @selector(stop));
    r4 = DYMsg(g_data_0x88e870, @selector(panels));
    r5 = DYMsg(r4, @selector(removeAllObjects));
    r6 = DYMsg(g_data_0x88e870, @selector(setRoundEndedAt:), 0);
    r7 = DYMsg(g_data_0x88e870, @selector(setEnteredAt:), 0);
    r8 = DYMsg(g_data_0x88e870, @selector(setHost:), 0);
    r9 = DYMsg(g_data_0x88e870, @selector(setStatus:), @"等待进入直播间");
    r10 = DYMsg(g_data_0x88e870, @selector(notify));

label_0x2eb168: ;
    return arg0;
}

// [0x2eb174..0x2eb19c]
DYVal hook_or_fn_0x2eb174(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    double d0 = 0.0, d1 = 0.0;
    return ((d1 >= d0) ? 0x5c0000 : (0 + 1));
}

// [0x2eb19c..0x2eb2a4] // Refs: NSArray, NSData, NSDictionary, NSJSONSerialization
DYVal hook_or_fn_0x2eb19c(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12, r13, r14, r15;
    r1 = DYMsg(objc_getClass("NSData"), @selector(class));
    r2 = DYCallSDK(objc_opt_isKindOfClass, arg0, r1, arg2, arg3);
    if (!(r2 & 1)) goto label_0x2eb1f0;
    r3 = DYMsg(arg0, @selector(length));
    if (r3 > 0x200000) goto label_0x2eb290;
    r4 = DYMsg(objc_getClass("NSJSONSerialization"), @selector(JSONObjectWithData:options:error:), arg0, 0, 0);
    goto label_0x2eb23c;
    r5 = DYMsg(objc_getClass("NSString"), @selector(class));
    r6 = DYCallSDK(objc_opt_isKindOfClass, arg0, r5, arg0, 0);
    if (!(r6 & 1)) goto label_0x2eb244;
    r7 = DYMsg(arg0, @selector(length));
    if (r7 > 0x200000) goto label_0x2eb290;
    r8 = DYMsg(arg0, @selector(dataUsingEncoding:), 4);
    r9 = DYMsg(objc_getClass("NSJSONSerialization"), @selector(JSONObjectWithData:options:error:), r8, 0, 0);
    r10 = DYMsg(objc_getClass("NSArray"), @selector(class));
    r11 = DYCallSDK(objc_opt_isKindOfClass, r9, r10, r8, 0);
    if (!(r11 & 1)) goto label_0x2eb27c;
    r12 = DYMsg(r9, @selector(count));
    if (r12 != 1) goto label_0x2eb28c;
    r13 = DYMsg(r9, @selector(firstObject));
    r14 = DYMsg(objc_getClass("NSDictionary"), @selector(class));
    r15 = DYCallSDK(objc_opt_isKindOfClass, r13, r14, r8, 0);
    goto label_0x2eb294;

label_0x2eb290: ;
    return 0;

label_0x2eb1f0: ;
label_0x2eb23c: ;
label_0x2eb244: ;
label_0x2eb27c: ;
label_0x2eb28c: ;
label_0x2eb294: ;
    return (DYVal)DYVal();
}

// [0x2eb2a4..0x2eb698] // Refs: NSArray, NSDictionary, NSMutableArray, NSMutableDictionary
DYVal hook_or_fn_0x2eb2a4(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12, r13, r14, r15, r16;
    DYVal r17, r18, r19, r20, r21, r22, r23, r24, r25, r26, r27, r28, r29, r30, r31, r32;
    DYVal r33, r34, r35, r36, r37, r38;
    DYVal local_0x30, local_0x70, local_0x88, local_0xa0;
    DYVal stack_chk_guard, v0, v2, v3, v30, v8;
    r1 = hook_or_fn_0x2eb698(arg0, v30, arg2, arg3);
    r2 = DYMsg(r1, @selector(objectForKeyedSubscript:), @"boxs");
    r3 = DYMsg(objc_getClass("NSArray"), @selector(class));
    r4 = DYCallSDK(objc_opt_isKindOfClass, r2, r3, @"boxs", arg3);
    if (!(r4 & 1)) goto label_0x2eb304;
    r5 = DYMsg(r2, @selector(count));
    if (!r5) goto label_0x2eb304;
    r6 = DYMsg(r2, @selector(count));
    if (r6 <= 64) goto label_0x2eb324;

label_0x2eb304: ;
    if (stack_chk_guard != v8) goto label_0x2eb694;
    return 0;

label_0x2eb324: ;
    r7 = DYMsg(objc_getClass("NSMutableArray"), @selector(new));
    r8 = DYMsg(objc_getClass("NSMutableDictionary"), @selector(new));
    r9 = DYMsg(r2, @selector(count));
    r10 = DYMsg(r2, @selector(countByEnumeratingWithState:objects:count:), &local_0x30, &local_0xa0, 16);
    if (!r10) goto label_0x2eb4d8;

label_0x2eb388: ;
    if ((*DYVal(v8)) == @selector(iconOnlyMode)) goto label_0x2eb3a0;
    r11 = DYCallSDK(objc_enumerationMutation, r2);

label_0x2eb3a0: ;
    r12 = DYMsg(objc_getClass("NSDictionary"), @selector(class));
    r13 = DYCallSDK(objc_opt_isKindOfClass, v8[0], r12);
    if (!(r13 & 1)) goto label_0x2eb570;
    r14 = DYMsg(v8[0], @selector(objectForKeyedSubscript:), @"box_id");
    r15 = hook_or_fn_0x2eb798(r14, r12, @"box_id");
    r16 = DYMsg(v8[0], @selector(objectForKeyedSubscript:), @"status");
    r17 = hook_or_fn_0x2eb798(r16, r12, @"status");
    if (!r15) goto label_0x2eb4b0;
    if (!r17) goto label_0x2eb4b0;
    r18 = DYMsg(r15, @selector(stringValue));
    r19 = DYMsg(r8, @selector(objectForKeyedSubscript:), r18);
    if (!r19) goto label_0x2eb450;
    goto label_0x2eb4a0;

label_0x2eb450: ;
    r20 = DYMsg(r15, @selector(stringValue));
    r21 = DYMsg(r8, @selector(setObject:forKeyedSubscript:), r17, r20);
    r22 = DYMsg(r17, @selector(longLongValue));
    if (r22 != 2) goto label_0x2eb480;
    r23 = DYMsg(r7, @selector(addObject:), r20);
    r24 = DYMsg(r17, @selector(longLongValue));

label_0x2eb4a0: ;
    if ((0 & 1)) goto label_0x2eb570;
    if ((0 + 1) < r10) goto label_0x2eb394;
    r25 = DYMsg(r2, @selector(countByEnumeratingWithState:objects:count:), &local_0x30, &local_0xa0, 16);
    if (r25) goto label_0x2eb388;
    r26 = DYMsg(r8, @selector(objectForKeyedSubscript:), @"0");
    if (!r26) goto label_0x2eb584;
    r27 = DYMsg(r2, @selector(count));
    if (r27 != 8) goto label_0x2eb64c;

label_0x2eb510: ;
    if (1 == 8) goto label_0x2eb584;
    r28 = DYMsg(objc_getClass("NSNumber"), @selector(numberWithUnsignedInteger:), 1);
    r29 = DYMsg(r28, @selector(stringValue));
    r30 = DYMsg(r8, @selector(objectForKeyedSubscript:), r29);
    if (r30) goto label_0x2eb510;
    goto label_0x2eb650;

label_0x2eb570: ;
    goto label_0x2eb67c;

label_0x2eb584: ;
    r31 = DYMsg(objc_getClass("NSNumber"), @selector(numberWithBool:), v2);
    r32 = DYMsg(objc_getClass("NSDictionary"), @selector(dictionaryWithObjects:forKeys:count:), &local_0x88, &local_0x70, 3);
    r33 = DYMsg(r32, @selector(mutableCopy));
    r34 = DYMsg(r1, @selector(objectForKeyedSubscript:), @"total_score");
    if (!r34) goto label_0x2eb674;
    r35 = DYMsg(r1, @selector(objectForKeyedSubscript:), @"total_score");
    r36 = hook_or_fn_0x2eb798(r35, @"total_score", &local_0x70);
    if (!r36) goto label_0x2eb658;
    goto label_0x2eb66c;

label_0x2eb64c: ;

label_0x2eb650: ;
    goto label_0x2eb680;

label_0x2eb658: ;
    if (!((r9 == 8) & 1)) goto label_0x2eb68c;

label_0x2eb66c: ;
    r37 = DYMsg(v0, @selector(setObject:forKeyedSubscript:), v2, v3);
    r38 = DYMsg(r33, @selector(copy));
    goto label_0x2eb308;

label_0x2eb68c: ;
    goto label_0x2eb67c;

label_0x2eb694: ;

label_0x2eb308: ;
label_0x2eb394: ;
label_0x2eb480: ;
label_0x2eb4b0: ;
label_0x2eb4d8: ;
label_0x2eb674: ;
label_0x2eb67c: ;
label_0x2eb680: ;
    return (DYVal)DYVal();
}

// [0x2eb698..0x2eb798] // Refs: NSDictionary
DYVal hook_or_fn_0x2eb698(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11;
    r1 = hook_or_fn_0x2eb19c(arg0, arg1, arg2, arg3);
    r2 = DYMsg(objc_getClass("NSDictionary"), @selector(class));
    r3 = DYCallSDK(objc_opt_isKindOfClass, r1, r2, arg2, arg3);
    if (!(r3 & 1)) goto label_0x2eb72c;
    r4 = DYMsg(r1, @selector(objectForKeyedSubscript:), @"status_code");
    r5 = hook_or_fn_0x2eb798(r4, r2, @"status_code", arg3);
    if (!r5) goto label_0x2eb784;
    r6 = DYMsg(r1, @selector(objectForKeyedSubscript:), @"status_code");
    r7 = DYMsg(r6, @selector(longLongValue));
    if (!r7) goto label_0x2eb734;

label_0x2eb72c: ;
    goto label_0x2eb788;

label_0x2eb734: ;
    r8 = DYMsg(r1, @selector(objectForKeyedSubscript:), @"data");
    r9 = DYMsg(objc_getClass("NSDictionary"), @selector(class));
    r10 = DYCallSDK(objc_opt_isKindOfClass, r8, r9, @"data");
    if (!(r10 & 1)) goto label_0x2eb780;
    r11 = DYMsg(r1, @selector(objectForKeyedSubscript:), @"data");
    goto label_0x2eb784;

label_0x2eb780: ;
    return 0;

label_0x2eb784: ;
label_0x2eb788: ;
    return (DYVal)DYVal();
}

// [0x2eb798..0x2eb888] // Refs: NSNumber, NSString
DYVal hook_or_fn_0x2eb798(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12;
    r1 = DYMsg(objc_getClass("NSNumber"), @selector(class));
    r2 = DYCallSDK(objc_opt_isKindOfClass, arg0, r1, arg2, arg3);
    if ((r2 & 1)) goto label_0x2eb7d0;
    r3 = DYMsg(objc_getClass("NSString"), @selector(class));
    r4 = DYCallSDK(objc_opt_isKindOfClass, arg0, r3, arg2, arg3);
    if (!(r4 & 1)) goto label_0x2eb7dc;
    r5 = DYMsg(kCFBooleanTrue, @selector(class));
    r6 = DYCallSDK(objc_opt_isKindOfClass, arg0, r5, arg2, arg3);
    if (!(r6 & 1)) goto label_0x2eb7e4;

label_0x2eb7dc: ;
    goto label_0x2eb810;

label_0x2eb7e4: ;
    r7 = DYMsg(arg0, @selector(description));
    r8 = DYMsg(r7, @selector(length));
    if (!r8) goto label_0x2eb808;
    r9 = DYMsg(r7, @selector(length));
    if (r9 <= 19) goto label_0x2eb820;

label_0x2eb808: ;
    return 0;
    r10 = DYMsg(r7, @selector(length));
    if (0 >= r10) goto label_0x2eb86c;
    r11 = DYMsg(r7, @selector(characterAtIndex:), 0);
    if ((r11 - 0x3a) < -10) goto label_0x2eb808;
    if (0 hi (r11 - 0x3a)) goto label_0x2eb808;
    goto label_0x2eb828;

label_0x2eb86c: ;
    r12 = DYMsg(objc_getClass("NSNumber"), @selector(numberWithUnsignedLongLong:), ((r11 - 0x3a) - 0x30));
    goto label_0x2eb80c;

label_0x2eb7d0: ;
label_0x2eb80c: ;
label_0x2eb810: ;
label_0x2eb820: ;
label_0x2eb828: ;
    return (DYVal)DYVal();
}

// [0x2eb888..0x2eb944] // Refs: NSCalendar, NSDateFormatter, NSLocale, NSTimeZone
DYVal hook_or_fn_0x2eb888(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9;
    r1 = DYMsg(objc_getClass("NSDateFormatter"), @selector(new));
    r2 = DYMsg(DYMsg(objc_getClass("NSLocale"), @selector(alloc)), @selector(initWithLocaleIdentifier:), @"en_US_POSIX");
    r3 = DYMsg(r1, @selector(setLocale:), r2);
    r4 = DYMsg(DYMsg(objc_getClass("NSCalendar"), @selector(alloc)), @selector(initWithCalendarIdentifier:), DYVal(NSCalendarIdentifierGregorian));
    r5 = DYMsg(r1, @selector(setCalendar:), r4);
    r6 = DYMsg(objc_getClass("NSTimeZone"), @selector(timeZoneForSecondsFromGMT:), 0x7080);
    r7 = DYMsg(r1, @selector(setTimeZone:), r6);
    r8 = DYMsg(r1, @selector(setDateFormat:), @"yyyy-MM-dd");
    r9 = DYMsg(r1, @selector(stringFromDate:), arg0);
    return r9;
}

// [0x2eb9ec..0x2ebaa0]
DYVal hook_or_fn_0x2eb9ec(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1;
    DYVal v9;
    double d0 = 0.0, d1 = 0.0, d2 = 0.0;
    if (arg1 < 0x2710) goto label_0x2eba84;
    if (!(arg2 & 1)) goto label_0x2eba84;

label_0x2eba28: ;
    if (!(v9 & 1)) goto label_0x2eba44;
    if ((d0 / d1) >= d2) goto label_0x2eba28;

label_0x2eba44: ;
    goto label_0x2eba90;

label_0x2eba84: ;

label_0x2eba90: ;
    r1 = DYCallSDK(snprintf, 40);
    return r1;
}

#pragma mark - @implementation DY778PreviewFormatter

@implementation DY778PreviewFormatter

// [0x2eb944..0x2eb998]
+ (id)formatViewerCount:(NSInteger)formatViewerCount {
    DYVal r1, r2;
    DYVal local_0x0;
    DYVal stack_chk_guard;
    r1 = hook_or_fn_0x2eb9ec(&local_0x0, formatViewerCount, 1);
    r2 = DYMsg(objc_getClass("NSString"), @selector(stringWithUTF8String:), &local_0x0);
    if (stack_chk_guard != @selector(iconOnlyMode)) goto label_0x2eb994;
    return r2;

label_0x2eb994: ;
    return (id)DYVal();
}

// [0x2eb998..0x2eb9ec]
+ (id)preciseViewerCount:(NSInteger)preciseViewerCount {
    DYVal r1, r2;
    DYVal local_0x0;
    DYVal stack_chk_guard;
    r1 = hook_or_fn_0x2eb9ec(&local_0x0, preciseViewerCount, 0);
    r2 = DYMsg(objc_getClass("NSString"), @selector(stringWithUTF8String:), &local_0x0);
    if (stack_chk_guard != @selector(iconOnlyMode)) goto label_0x2eb9e8;
    return r2;

label_0x2eb9e8: ;
    return (id)DYVal();
}

@end
