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
    r1 = [(id)*(arg0 + 0x20) setTimer:0];
    r2 = [(id)*(arg0 + 0x20) tick];
    return *(arg0 + 0x20);
}

// [0x2eb0d4..0x2eb174] // Refs: NSThread
DYVal hook_or_fn_0x2eb0d4(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10;
    r1 = [NSThread isMainThread];
    if (!r1) goto label_0x2eb168;
    r2 = [(id)g_data_0x88e870 host];
    if (r2 != arg0) goto label_0x2eb168;
    r3 = [(id)g_data_0x88e870 stop];
    r4 = [(id)g_data_0x88e870 panels];
    r5 = [(id)r4 removeAllObjects];
    r6 = [(id)g_data_0x88e870 setRoundEndedAt:0];
    r7 = [(id)g_data_0x88e870 setEnteredAt:0];
    r8 = [(id)g_data_0x88e870 setHost:0];
    r9 = [(id)g_data_0x88e870 setStatus:@"等待进入直播间"];
    r10 = [(id)g_data_0x88e870 notify];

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
    r1 = [NSData class];
    r2 = DY_SDK_CALL(objc_opt_isKindOfClass, arg0, r1, arg2, arg3);
    if (!(r2 & 1)) goto label_0x2eb1f0;
    r3 = [(id)arg0 length];
    if (r3 hi 0x200000) goto label_0x2eb290;
    r4 = [NSJSONSerialization JSONObjectWithData:arg0 options:0 error:0];
    goto label_0x2eb23c;
    r5 = [NSString class];
    r6 = DY_SDK_CALL(objc_opt_isKindOfClass, arg0, r5, arg0, 0);
    if (!(r6 & 1)) goto label_0x2eb244;
    r7 = [(id)arg0 length];
    if (r7 hi 0x200000) goto label_0x2eb290;
    r8 = [(id)arg0 dataUsingEncoding:4];
    r9 = [NSJSONSerialization JSONObjectWithData:r8 options:0 error:0];
    r10 = [NSArray class];
    r11 = DY_SDK_CALL(objc_opt_isKindOfClass, r9, r10, r8, 0);
    if (!(r11 & 1)) goto label_0x2eb27c;
    r12 = [(id)r9 count];
    if (r12 != 1) goto label_0x2eb28c;
    r13 = [(id)r9 firstObject];
    r14 = [NSDictionary class];
    r15 = DY_SDK_CALL(objc_opt_isKindOfClass, r13, r14, r8, 0);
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
    r2 = [(id)r1 objectForKeyedSubscript:@"boxs"];
    r3 = [NSArray class];
    r4 = DY_SDK_CALL(objc_opt_isKindOfClass, r2, r3, @"boxs", arg3);
    if (!(r4 & 1)) goto label_0x2eb304;
    r5 = [(id)r2 count];
    if (!r5) goto label_0x2eb304;
    r6 = [(id)r2 count];
    if (r6 ls 64) goto label_0x2eb324;

label_0x2eb304: ;
    if ((*stack_chk_guard) != v8) goto label_0x2eb694;
    return 0;

label_0x2eb324: ;
    r7 = [NSMutableArray new];
    r8 = [NSMutableDictionary new];
    r9 = [(id)r2 count];
    r10 = [(id)r2 countByEnumeratingWithState:&local_0x30 objects:&local_0xa0 count:16];
    if (!r10) goto label_0x2eb4d8;

label_0x2eb388: ;
    if ((*v8) == @selector(iconOnlyMode)) goto label_0x2eb3a0;
    r11 = DY_SDK_CALL(objc_enumerationMutation, r2);

label_0x2eb3a0: ;
    r12 = [NSDictionary class];
    r13 = DY_SDK_CALL(objc_opt_isKindOfClass, v8[0], r12);
    if (!(r13 & 1)) goto label_0x2eb570;
    r14 = [v8[0] objectForKeyedSubscript:@"box_id"];
    r15 = hook_or_fn_0x2eb798(r14, r12, @"box_id");
    r16 = [v8[0] objectForKeyedSubscript:@"status"];
    r17 = hook_or_fn_0x2eb798(r16, r12, @"status");
    if (!r15) goto label_0x2eb4b0;
    if (!r17) goto label_0x2eb4b0;
    r18 = [(id)r15 stringValue];
    r19 = [(id)r8 objectForKeyedSubscript:r18];
    if (!r19) goto label_0x2eb450;
    goto label_0x2eb4a0;

label_0x2eb450: ;
    r20 = [(id)r15 stringValue];
    r21 = [(id)r8 setObject:r17 forKeyedSubscript:r20];
    r22 = [(id)r17 longLongValue];
    if (r22 != 2) goto label_0x2eb480;
    r23 = [(id)r7 addObject:r20];
    r24 = [(id)r17 longLongValue];

label_0x2eb4a0: ;
    if ((0 & 1)) goto label_0x2eb570;
    if ((0 + 1) < r10) goto label_0x2eb394;
    r25 = [(id)r2 countByEnumeratingWithState:&local_0x30 objects:&local_0xa0 count:16];
    if (r25) goto label_0x2eb388;
    r26 = [(id)r8 objectForKeyedSubscript:@"0"];
    if (!r26) goto label_0x2eb584;
    r27 = [(id)r2 count];
    if (r27 != 8) goto label_0x2eb64c;

label_0x2eb510: ;
    if (1 == 8) goto label_0x2eb584;
    r28 = [NSNumber numberWithUnsignedInteger:1];
    r29 = [(id)r28 stringValue];
    r30 = [(id)r8 objectForKeyedSubscript:r29];
    if (r30) goto label_0x2eb510;
    goto label_0x2eb650;

label_0x2eb570: ;
    goto label_0x2eb67c;

label_0x2eb584: ;
    r31 = [NSNumber numberWithBool:v2];
    r32 = [NSDictionary dictionaryWithObjects:&local_0x88 forKeys:&local_0x70 count:3];
    r33 = [(id)r32 mutableCopy];
    r34 = [(id)r1 objectForKeyedSubscript:@"total_score"];
    if (!r34) goto label_0x2eb674;
    r35 = [(id)r1 objectForKeyedSubscript:@"total_score"];
    r36 = hook_or_fn_0x2eb798(r35, @"total_score", &local_0x70);
    if (!r36) goto label_0x2eb658;
    goto label_0x2eb66c;

label_0x2eb64c: ;

label_0x2eb650: ;
    goto label_0x2eb680;

label_0x2eb658: ;
    if (!((r9 == 8) & 1)) goto label_0x2eb68c;

label_0x2eb66c: ;
    r37 = [(id)v0 setObject:v2 forKeyedSubscript:v3];
    r38 = [(id)r33 copy];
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
    r2 = [NSDictionary class];
    r3 = DY_SDK_CALL(objc_opt_isKindOfClass, r1, r2, arg2, arg3);
    if (!(r3 & 1)) goto label_0x2eb72c;
    r4 = [(id)r1 objectForKeyedSubscript:@"status_code"];
    r5 = hook_or_fn_0x2eb798(r4, r2, @"status_code", arg3);
    if (!r5) goto label_0x2eb784;
    r6 = [(id)r1 objectForKeyedSubscript:@"status_code"];
    r7 = [(id)r6 longLongValue];
    if (!r7) goto label_0x2eb734;

label_0x2eb72c: ;
    goto label_0x2eb788;

label_0x2eb734: ;
    r8 = [(id)r1 objectForKeyedSubscript:@"data"];
    r9 = [NSDictionary class];
    r10 = DY_SDK_CALL(objc_opt_isKindOfClass, r8, r9, @"data");
    if (!(r10 & 1)) goto label_0x2eb780;
    r11 = [(id)r1 objectForKeyedSubscript:@"data"];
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
    r1 = [NSNumber class];
    r2 = DY_SDK_CALL(objc_opt_isKindOfClass, arg0, r1, arg2, arg3);
    if ((r2 & 1)) goto label_0x2eb7d0;
    r3 = [NSString class];
    r4 = DY_SDK_CALL(objc_opt_isKindOfClass, arg0, r3, arg2, arg3);
    if (!(r4 & 1)) goto label_0x2eb7dc;
    r5 = [kCFBooleanTrue class];
    r6 = DY_SDK_CALL(objc_opt_isKindOfClass, arg0, r5, arg2, arg3);
    if (!(r6 & 1)) goto label_0x2eb7e4;

label_0x2eb7dc: ;
    goto label_0x2eb810;

label_0x2eb7e4: ;
    r7 = [(id)arg0 description];
    r8 = [(id)r7 length];
    if (!r8) goto label_0x2eb808;
    r9 = [(id)r7 length];
    if (r9 ls 19) goto label_0x2eb820;

label_0x2eb808: ;
    return 0;
    r10 = [(id)r7 length];
    if (0 >= r10) goto label_0x2eb86c;
    r11 = [(id)r7 characterAtIndex:0];
    if ((r11 - 0x3a) < -10) goto label_0x2eb808;
    if (0 hi (r11 - 0x3a)) goto label_0x2eb808;
    goto label_0x2eb828;

label_0x2eb86c: ;
    r12 = [NSNumber numberWithUnsignedLongLong:((r11 - 0x3a) - 0x30)];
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
    r1 = [NSDateFormatter new];
    r2 = [[NSLocale alloc] initWithLocaleIdentifier:@"en_US_POSIX"];
    r3 = [(id)r1 setLocale:r2];
    r4 = [[NSCalendar alloc] initWithCalendarIdentifier:(*NSCalendarIdentifierGregorian)];
    r5 = [(id)r1 setCalendar:r4];
    r6 = [NSTimeZone timeZoneForSecondsFromGMT:0x7080];
    r7 = [(id)r1 setTimeZone:r6];
    r8 = [(id)r1 setDateFormat:@"yyyy-MM-dd"];
    r9 = [(id)r1 stringFromDate:arg0];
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
    r1 = DY_SDK_CALL(snprintf, 40);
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
    r2 = [NSString stringWithUTF8String:&local_0x0];
    if ((*stack_chk_guard) != @selector(iconOnlyMode)) goto label_0x2eb994;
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
    r2 = [NSString stringWithUTF8String:&local_0x0];
    if ((*stack_chk_guard) != @selector(iconOnlyMode)) goto label_0x2eb9e8;
    return r2;

label_0x2eb9e8: ;
    return (id)DYVal();
}

@end
