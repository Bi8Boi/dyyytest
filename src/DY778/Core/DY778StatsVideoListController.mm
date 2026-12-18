// ============================================================================
//  DY778StatsVideoListController.mm
//  Subsystem : DY778 / Core
//  Hierarchy : DY778StatsVideoListController : DY778RadarTableController
//  Layout    : Binary Class @ 0x883ea0 | Instance Size: 24 bytes
//  Members   : 2 ivars, 2 properties, 13 methods, 26 helper/hook funcs
//  Class Refs: AWEAwemeModel, DY778StatsEditGestureTarget, NSArray, NSDate, NSDictionary, NSMutableArray, NSMutableDictionary, NSMutableSet (+7 more)
// ============================================================================

#import "DYinsHeaders.h"
#import "HostAppHeaders.h"

#pragma mark - Associated Static Helpers, Block Callbacks & Hook Replacements

// [0x21a1f8..0x21a278]
DYVal hook_or_fn_0x21a1f8(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6;
    r1 = hook_or_fn_0x21a5a8(arg0, arg1, arg2, arg3);
    r2 = hook_or_fn_0x219f24(arg0, arg1, arg2, arg3);
    r3 = hook_or_fn_0x21a5dc(r2, arg1, arg2, arg3);
    r4 = hook_or_fn_0x21a850(r2, @"diggCount", arg2, arg3);
    if (!r4) goto label_0x21a25c;
    r5 = DYMsg(r4, @selector(longLongValue));
    r6 = (g_data_0x88e270)(arg0, arg1, r5, arg3);
    return arg0;

label_0x21a25c: ;
    return (DYVal)DYVal();
}

// [0x21a278..0x21a524] // Refs: NSString, NSThread, UIControl
DYVal hook_or_fn_0x21a278(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12, r13, r14, r15, r16;
    DYVal r17, r18, r19, r20, r21, r22, r23, r24, r25, r26, r27, r28, r29, r30, r31, r32;
    DYVal r33, r34;
    DYVal local_0x8;
    r1 = hook_or_fn_0x21a524(arg0, arg1, 0x88b510, 6);
    if (!r1) goto label_0x21a500;
    r2 = hook_or_fn_0x21a5a8(arg0, arg1, 0x88b510, 6);
    if (!r1[0x10]) goto label_0x21a2c8;
    r3 = DYCallSDK(strcmp, r1[0x10], "commentCount", 0x88b510, 6);
    if (!r3) goto label_0x21a31c;

label_0x21a2c8: ;
    r4 = hook_or_fn_0x219f24(arg0);
    r5 = hook_or_fn_0x21ab00(r4, &local_0x8);
    goto label_0x21a4fc;

label_0x21a31c: ;
    return (r1[0x18])(arg0, arg1);
    r6 = hook_or_fn_0x219f24(arg0, arg1);
    r7 = hook_or_fn_0x21a5dc(r6, arg1);
    r8 = DYMsg(objc_getClass("NSThread"), @selector(isMainThread));
    if (!r8) goto label_0x21a4f8;
    r9 = hook_or_fn_0x219f24(arg0, arg1);
    r10 = hook_or_fn_0x21a850(r9, @"commentCount");
    r11 = hook_or_fn_0x190d78(arg0, @"commentButton");
    r12 = hook_or_fn_0x190d78(r11, @"labelString");
    if (!r10) goto label_0x21a4ec;
    r13 = DYMsg(objc_getClass("UIControl"), @selector(class));
    r14 = DYCallSDK(objc_opt_isKindOfClass, r11, r13);
    if (!(r14 & 1)) goto label_0x21a4ec;
    r15 = DYMsg(objc_getClass("NSString"), @selector(class));
    r16 = DYCallSDK(objc_opt_isKindOfClass, r12, r15);
    if (!(r16 & 1)) goto label_0x21a4ec;
    r17 = DYMsg(r12, @selector(length));
    if (!r17) goto label_0x21a4ec;
    r18 = hook_or_fn_0x190d78(r11, @"guideAnimating");
    r19 = hook_or_fn_0x21aaa8(r18, @"guideAnimating");
    if ((r19 & 1)) goto label_0x21a4ec;
    if (g_data_0x88e290 != -1) goto label_0x21a50c;

label_0x21a414: ;
    r20 = DYMsg(r12, @selector(length));
    r21 = DYMsg(g_data_0x88e288, @selector(firstMatchInString:options:range:), r12, 0, 0);
    r22 = hook_or_fn_0x190d78(arg0, @"commentButtonLabelString", r12, 0);
    if (r21) goto label_0x21a464;
    r23 = DYMsg(r12, @selector(isEqual:), r22);
    if (!r23) goto label_0x21a4e8;

label_0x21a464: ;
    r24 = DYCallSDK(NSSelectorFromString, @"showStringFromNumber:");
    r25 = DYCallSDK(NSSelectorFromString, @"setLabelString:");
    r26 = DYMsg(arg0, @selector(class));
    r27 = hook_or_fn_0x219408(r26, r24, 64, "@");
    if (!r27) goto label_0x21a4e8;
    r28 = DYMsg(r11, @selector(class));
    r29 = hook_or_fn_0x219408(r28, r25, 118, "@");
    if (!r29) goto label_0x21a4e8;
    r30 = DYMsg(arg0, r24, r10);
    r31 = DYMsg(objc_getClass("NSString"), @selector(class));
    r32 = DYCallSDK(objc_opt_isKindOfClass, r30, r31, r10, "@");
    if (!(r32 & 1)) goto label_0x21a4e4;
    r33 = DYMsg(r11, r25, r30);

label_0x21a4f8: ;

label_0x21a4fc: ;
    return arg0;

label_0x21a50c: ;
    r34 = DYCallSDK(dispatch_once, 0x88e290, __global_block_0x21ae5c);
    goto label_0x21a414;

label_0x21a4e4: ;
label_0x21a4e8: ;
label_0x21a4ec: ;
label_0x21a500: ;
    return (DYVal)DYVal();
}

// [0x21a524..0x21a5a8]
DYVal hook_or_fn_0x21a524(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3;
    DYVal v0;
    r1 = DYMsg(arg0, @selector(class));

label_0x21a544: ;
    if (!v0) goto label_0x21a594;
    if (!arg3) goto label_0x21a58c;

label_0x21a558: ;
    if (!arg2[0x18]) goto label_0x21a580;
    if (v0 != DYCallSDK(objc_getClass, (*DYVal(arg2)))) goto label_0x21a580;
    r2 = DYCallSDK(sel_registerName, arg2[0x8]);
    if (arg1 == r2) goto label_0x21a598;

label_0x21a580: ;
    if ((arg3 - 1)) goto label_0x21a558;
    r3 = DYCallSDK(class_getSuperclass, v0);
    goto label_0x21a544;

label_0x21a594: ;
    return 0;

label_0x21a58c: ;
label_0x21a598: ;
    return (DYVal)DYVal();
}

// [0x21a5a8..0x21a5dc] // Refs: NSThread
DYVal hook_or_fn_0x21a5a8(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2;
    if (!arg0) goto label_0x21a5d0;
    r1 = DYMsg(objc_getClass("NSThread"), @selector(isMainThread));
    if (!r1) goto label_0x21a5d0;
    r2 = DYMsg(g_data_0x88e1e8, @selector(addObject:), arg0);

label_0x21a5d0: ;
    return arg0;
}

// [0x21a5dc..0x21a850] // Refs: NSDate, NSDictionary, NSMutableDictionary, NSNumber
DYVal hook_or_fn_0x21a5dc(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12, r13, r14, r15, r16;
    DYVal r17, r18, r19, r20, r21, r22, r23, r24, r25, r26, r27, r28, r29, r30;
    DYVal local_0x0, local_0x28, local_0x38;
    DYVal stack_chk_guard, v30;
    double d0 = 0.0;
    r1 = DYMsg(objc_getClass("NSThread"), @selector(isMainThread));
    if (!r1) goto label_0x21a838;
    r2 = hook_or_fn_0x191df0(r1, v30, arg2, arg3);
    r3 = hook_or_fn_0x21adb4(arg0, v30, arg2, arg3);
    r4 = hook_or_fn_0x190d78(arg0, @"itemID", arg2, arg3);
    r5 = hook_or_fn_0x191d50(r4, @"itemID", arg2, arg3);
    r6 = DYMsg(r3, @selector(UTF8String));
    r7 = DYMsg(r2, @selector(UTF8String));
    r8 = hook_or_fn_0x218c3c(1, r6, r7, arg3);
    if (!r8) goto label_0x21a82c;
    r9 = DYMsg(r5, @selector(length));
    if (!r9) goto label_0x21a82c;
    r10 = DYMsg(r5, @selector(isEqual:), @"0");
    if ((r10 & 1)) goto label_0x21a82c;
    r11 = DYMsg(g_data_0x88e1f0, @selector(objectForKeyedSubscript:), r2);
    if (r11) goto label_0x21a6b4;
    r12 = DYMsg(objc_getClass("NSMutableDictionary"), @selector(dictionary));
    r13 = DYMsg(g_data_0x88e1f0, @selector(setObject:forKeyedSubscript:), r12, r2);

label_0x21a6b4: ;
    r14 = hook_or_fn_0x190d78(arg0, @"descriptionString");
    r15 = DYMsg(objc_getClass("NSString"), @selector(class));
    r16 = DYCallSDK(objc_opt_isKindOfClass, r14, r15);
    if (!(r16 & 1)) goto label_0x21a6e4;
    r17 = DYMsg(r14, @selector(length));
    if (r17) goto label_0x21a6f0;
    r18 = DYMsg(@"未命名作品", @selector(length));
    if (r18 < 0x79) goto label_0x21a724;
    r19 = DYMsg(@"未命名作品", @selector(rangeOfComposedCharacterSequencesForRange:), 0);
    r20 = DYMsg(@"未命名作品", @selector(substringWithRange:), r19);

label_0x21a724: ;
    r21 = DYMsg(objc_getClass("NSDate"), @selector(date));
    r22 = DYMsg(r21, @selector(timeIntervalSince1970));
    r23 = DYMsg(objc_getClass("NSNumber"), @selector(numberWithDouble:), d0);
    r24 = DYMsg(objc_getClass("NSDictionary"), @selector(dictionaryWithObjects:forKeys:count:), &local_0x38, &local_0x28, 2);
    r25 = DYMsg(r12, @selector(setObject:forKeyedSubscript:), r24, r5);
    r26 = DYMsg(r12, @selector(count));
    if (r26 < 0x1f5) goto label_0x21a824;
    r27 = DYMsg(r12, @selector(allKeys));
    r28 = DYMsg(r27, @selector(sortedArrayUsingComparator:), &local_0x0);
    r29 = DYMsg(r28, @selector(firstObject));
    if (!r29) goto label_0x21a81c;
    r30 = DYMsg(r12, @selector(removeObjectForKey:), r29);
    if (stack_chk_guard != stack_chk_guard) goto label_0x21a84c;
    return arg0;

label_0x21a84c: ;

label_0x21a6e4: ;
label_0x21a6f0: ;
label_0x21a81c: ;
label_0x21a824: ;
label_0x21a82c: ;
label_0x21a838: ;
    return (DYVal)DYVal();
}

// [0x21a850..0x21aaa8] // Refs: NSDictionary, NSNumber
DYVal hook_or_fn_0x21a850(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12, r13, r14, r15, r16;
    DYVal r17, r18, r19, r20, r21, r22, r23, r24, r25, r26;
    DYVal local_0x28;
    DYVal v0, v30;
    r1 = hook_or_fn_0x21adb4(arg0, arg1, v30, arg3);
    r2 = hook_or_fn_0x191df0(r1, arg1, v30, arg3);
    r3 = hook_or_fn_0x190d78(arg0, @"itemID", v30, arg3);
    r4 = hook_or_fn_0x191d50(r3, @"itemID", v30, arg3);
    r5 = DYMsg(r1, @selector(UTF8String));
    r6 = DYMsg(r2, @selector(UTF8String));
    r7 = hook_or_fn_0x218c3c(1, r5, r6, arg3);
    if (!r7) goto label_0x21a8fc;
    r8 = hook_or_fn_0x217724(r2, r5, r6, arg3);
    goto label_0x21a900;

label_0x21a900: ;
    r9 = hook_or_fn_0x2177c4(r2, r4);
    r10 = DYMsg(NSDictionary0__struct, @selector(objectForKeyedSubscript:), @"video");
    r11 = DYMsg(r9, @selector(objectForKeyedSubscript:), @"values");
    r12 = DYMsg(objc_getClass("NSDictionary"), @selector(class));
    r13 = DYCallSDK(objc_opt_isKindOfClass, r10, r12, @"values");
    if (!(r13 & 1)) goto label_0x21a990;
    r14 = DYMsg(r10, @selector(objectForKeyedSubscript:), arg1);
    r15 = hook_or_fn_0x217860(r14, r12, arg1);
    goto label_0x21a994;

label_0x21a990: ;

label_0x21a994: ;
    r16 = DYMsg(objc_getClass("NSDictionary"), @selector(class));
    r17 = DYCallSDK(objc_opt_isKindOfClass, r11, r16);
    if (!(r17 & 1)) goto label_0x21a9d0;
    r18 = DYMsg(r11, @selector(objectForKeyedSubscript:), arg1);
    r19 = hook_or_fn_0x217860(r18, r16, arg1);
    goto label_0x21a9d4;

label_0x21a9d0: ;

label_0x21a9d4: ;
    r20 = hook_or_fn_0x190cc4(@"displayStats.enabled");
    r21 = DYMsg(r9, @selector(objectForKeyedSubscript:), @"original");
    r22 = hook_or_fn_0x21aaa8(r21, @"original");
    r23 = DYMsg(0, @selector(UTF8String));
    r24 = DYMsg(0, @selector(UTF8String));
    if ((r22 & 1)) goto label_0x21aa6c;
    if (!r7) goto label_0x21aa6c;
    if (!r23) goto label_0x21aa30;
    if ((*DYVal(r23))) goto label_0x21aa38;

label_0x21aa30: ;
    if (!v0) goto label_0x21aa6c;

label_0x21aa38: ;
    r25 = hook_or_fn_0x21ae9c(v0, &local_0x28);
    if (r25 != 1) goto label_0x21aa70;
    r26 = DYMsg(objc_getClass("NSNumber"), @selector(numberWithUnsignedLongLong:), 0);
    goto label_0x21aa74;

label_0x21aa70: ;
    return 0;

label_0x21a8fc: ;
label_0x21aa6c: ;
label_0x21aa74: ;
    return (DYVal)DYVal();
}

// [0x21aaa8..0x21aaf0] // Refs: NSNumber, NSString
DYVal hook_or_fn_0x21aaa8(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5;
    r1 = DYMsg(objc_getClass("NSNumber"), @selector(class));
    r2 = DYCallSDK(objc_opt_isKindOfClass, arg0, r1, arg2, arg3);
    if ((r2 & 1)) goto label_0x21aad0;
    r3 = DYMsg(objc_getClass("NSString"), @selector(class));
    r4 = DYCallSDK(objc_opt_isKindOfClass, arg0, r3, arg2, arg3);
    if (!(r4 & 1)) goto label_0x21aadc;
    r5 = DYMsg(arg0, @selector(boolValue));
    goto label_0x21aae0;

label_0x21aadc: ;
    return 0;

label_0x21aad0: ;
label_0x21aae0: ;
    return (DYVal)DYVal();
}

// [0x21aaf0..0x21ab00]
DYVal hook_or_fn_0x21aaf0(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal v8, v9;
    return (v9[0x18])(v8, arg0[0x30], v9[0x18], arg3);
}

// [0x21ab00..0x21adb4] // Refs: NSMutableDictionary, NSThread
DYVal hook_or_fn_0x21ab00(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12, r13, r14, r15, r16;
    DYVal r17, r18, r19, r20, r21, r22, r23, r24, r25, r26;
    DYVal local_0x10, local_0x50, local_0x90;
    DYVal stack_chk_guard, v0, v29, v30, v8, w1;
    r1 = DYMsg(objc_getClass("NSThread"), @selector(isMainThread));
    if (!arg0) goto label_0x21acb0;
    if (!(r1 & 1)) goto label_0x21acb0;
    r2 = hook_or_fn_0x21a5dc(arg0, arg1, v30, arg3);
    if (!g_data_0x88e258) goto label_0x21acb8;
    r3 = hook_or_fn_0x21adb4(arg0, arg1, v30, arg3);
    r4 = DYMsg(r3, @selector(length));
    if (!r4) goto label_0x21acc0;
    r5 = DYMsg(objc_getClass("NSMutableDictionary"), @selector(dictionary));
    r6 = DYMsg(@[@"diggCount", @"commentCount", @"favoriteCount", @"shareCount", @"playCount"], @selector(countByEnumeratingWithState:objects:count:), &local_0x50, (v29 - 0xe0), 16);
    if (!r6) goto label_0x21abf0;

label_0x21ab9c: ;
    if ((*DYVal(v8)) == @selector(iconOnlyMode)) goto label_0x21abac;
    r7 = DYCallSDK(objc_enumerationMutation, @[@"diggCount", @"commentCount", @"favoriteCount", @"shareCount", @"playCount"]);

label_0x21abac: ;
    r8 = hook_or_fn_0x21a850(arg0, v8[0]);
    if (!r8) goto label_0x21abd4;
    r9 = DYMsg(r5, @selector(setObject:forKeyedSubscript:), r8, v8[0]);
    if ((0 + 1) < r6) goto label_0x21aba0;
    r10 = DYMsg(@[@"diggCount", @"commentCount", @"favoriteCount", @"shareCount", @"playCount"], @selector(countByEnumeratingWithState:objects:count:), &local_0x50, (v29 - 0xe0), 16);
    if (r10) goto label_0x21ab9c;
    r11 = DYMsg(r5, @selector(count));
    if (!r11) goto label_0x21acc8;
    r12 = (g_data_0x88e258)(arg0, @selector(statistics), &local_0x50, (v29 - 0xe0));
    r13 = DYCallSDK(objc_opt_respondsToSelector, r12, @selector(copyWithZone:), &local_0x50, (v29 - 0xe0));
    if (!(r13 & 1)) goto label_0x21acd0;
    r14 = DYMsg(r12, @selector(copy));
    if (!r14) goto label_0x21ace0;
    if (r14 == r12) goto label_0x21ace0;
    r15 = DYMsg(r5, @selector(countByEnumeratingWithState:objects:count:), &local_0x10, &local_0x90, 16);
    if (!r15) goto label_0x21aca0;

label_0x21ac50: ;
    if ((*DYVal(v8)) == g_data_0x85e000) goto label_0x21ac60;
    r16 = DYCallSDK(objc_enumerationMutation, r5);
    r17 = DYMsg(r5, @selector(objectForKeyedSubscript:), (*DYVal(v8))[0]);
    r18 = hook_or_fn_0x190f6c(r14, (*DYVal(v8))[0], r17);
    if (!(r18 & 1)) goto label_0x21acd8;
    if ((0 + 1) < r15) goto label_0x21ac54;
    r19 = DYMsg(r5, @selector(countByEnumeratingWithState:objects:count:), &local_0x10, &local_0x90, 16);
    if (r19) goto label_0x21ac50;
    goto label_0x21ace0;
    return (arg1[0x10])(arg1, (*DYVal(v8))[0], &local_0x10, &local_0x90);
    goto label_0x21ad34;

label_0x21acb8: ;
    goto label_0x21acf4;

label_0x21acc0: ;
    goto label_0x21acf0;

label_0x21acc8: ;
    goto label_0x21ace8;

label_0x21acd0: ;
    goto label_0x21ace4;

label_0x21acdc: ;
    return (g_data_0x88b6f0)(0x88b6f0);
    g_data_0x88b6f0 = (v29 - 0xe0);
    return (arg1[0x10])(arg1);
    g_data_0x88b6f0 = arg1[0x10];
    if (stack_chk_guard != arg1[0x10]) goto label_0x21ad50;
    return arg0;

label_0x21ad50: ;
    goto label_0x21ad94;
    goto label_0x21ad94;
    goto label_0x21ad98;
    if (!w1) goto label_0x21adb0;
    r20 = DYCallSDK(objc_begin_catch, v0);
    g_data_0x88b6f0 = v8;
    r21 = DYCallSDK(objc_exception_rethrow, r20);
    r22 = DYCallSDK(objc_end_catch, r21);
    goto label_0x21adb0;
    if (!w1) goto label_0x21adac;
    r23 = DYCallSDK(objc_terminate, r22);

label_0x21ad94: ;

label_0x21ad98: ;
    if (w1 != 1) goto label_0x21adb0;
    r24 = DYCallSDK(objc_begin_catch, v0);
    r25 = DYCallSDK(objc_end_catch, r24);
    goto label_0x21acdc;

label_0x21adac: ;
    r26 = __Unwind_Resume(v0);

label_0x21aba0: ;
label_0x21abd4: ;
label_0x21abf0: ;
label_0x21ac54: ;
label_0x21ac60: ;
label_0x21aca0: ;
label_0x21acb0: ;
label_0x21acd8: ;
label_0x21ace0: ;
label_0x21ace4: ;
label_0x21ace8: ;
label_0x21acf0: ;
label_0x21acf4: ;
label_0x21ad34: ;
label_0x21adb0: ;
    return (DYVal)DYVal();
}

// [0x21adb4..0x21ae5c] // Refs: AWEAwemeModel
DYVal hook_or_fn_0x21adb4(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6;
    if (!DYCallSDK(NSClassFromString, @"AWEAwemeModel")) goto label_0x21ae00;
    r1 = DYCallSDK(objc_opt_isKindOfClass, arg0, DYCallSDK(NSClassFromString, @"AWEAwemeModel"), arg2, arg3);
    if (!(r1 & 1)) goto label_0x21ae00;
    r2 = hook_or_fn_0x190d78(arg0, @"awemeType", arg2, arg3);
    r3 = DYMsg(r2, @selector(integerValue));
    if (r3 != 0x65) goto label_0x21ae14;

label_0x21ae00: ;
    return 0;

label_0x21ae14: ;
    r4 = hook_or_fn_0x190d78(arg0, @"author");
    r5 = hook_or_fn_0x190d78(r4, @"userID");
    r6 = hook_or_fn_0x191d50(r5, @"userID");
    goto label_0x21ae04;

label_0x21ae04: ;
    return (DYVal)DYVal();
}

// [0x21ae5c..0x21ae9c] // GlobalBlock struct @ 0x743950 | Refs: NSRegularExpression
DYVal __global_block_invoke_0x21ae5c(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1;
    r1 = DYMsg(objc_getClass("NSRegularExpression"), @selector(regularExpressionWithPattern:options:error:), @"^[0-9][0-9,.]*(?:万|亿|[kKwW])?\\+?$", 0, 0);
    g_data_0x88e288 = r1;
    return g_data_0x88e288;
}

// [0x21ae9c..0x21af00]
DYVal hook_or_fn_0x21ae9c(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal v1, v10, v11, v8, w9;
    if (!arg0) goto label_0x21aef4;
    if (!(*DYVal(arg0))) goto label_0x21aefc;
    if (!(*DYVal(arg0))) goto label_0x21aeec;

label_0x21aec4: ;
    if ((w9 - 0x30) > 9) goto label_0x21aef4;
    if (v10[v11]) goto label_0x21aec4;

label_0x21aeec: ;
    *v1 = v8;
    return 1;

label_0x21aef4: ;
    return -1;
    return 0;

label_0x21aefc: ;
    return (DYVal)DYVal();
}

// [0x21af00..0x21af98]
DYVal hook_or_fn_0x21af00(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5;
    r1 = DYMsg(arg0[0x20], @selector(objectForKeyedSubscript:), arg1);
    r2 = DYMsg(r1, @selector(objectForKeyedSubscript:), @"time");
    r3 = DYMsg(arg0[0x20], @selector(objectForKeyedSubscript:), arg2);
    r4 = DYMsg(r3, @selector(objectForKeyedSubscript:), @"time");
    r5 = DYMsg(r2, @selector(compare:), r4);
    return r5;
}

// [0x21af98..0x21afac]
DYVal hook_or_fn_0x21af98(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    return (g_data_0x88e260)(arg0[0x20], arg1, arg2, g_data_0x88e260);
}

// [0x21afac..0x21b0bc]
DYVal hook_or_fn_0x21afac(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8;
    DYVal local_0x0, local_0x48;
    DYVal stack_chk_guard, v8;
    if (g_data_0x88e280 != -1) goto label_0x21b0a0;
    r1 = DYMsg(g_data_0x88e278, @selector(countByEnumeratingWithState:objects:count:), &local_0x0, &local_0x48, 16);
    if (!r1) goto label_0x21b058;

label_0x21b000: ;
    if ((*DYVal(v8)) == g_data_0x88e000) goto label_0x21b010;
    r2 = DYCallSDK(objc_enumerationMutation, g_data_0x88e278);
    r3 = DYMsg(arg0, @selector(length));
    r4 = DYMsg((*DYVal(v8))[0], @selector(firstMatchInString:options:range:), ((arg0 == 0) ? DYVal(@"" ) : DYVal(arg0)), 0, 0);
    r5 = DYMsg(r4, @selector(numberOfRanges));
    if (r5 > 1) goto label_0x21b064;
    if ((0 + 1) < r1) goto label_0x21b004;
    r6 = DYMsg(g_data_0x88e278, @selector(countByEnumeratingWithState:objects:count:), &local_0x0, &local_0x48, 16);
    if (r6) goto label_0x21b000;

label_0x21b058: ;
    goto label_0x21b078;
    r7 = DYMsg(r4, @selector(rangeAtIndex:), 1);
    if (stack_chk_guard != v8) goto label_0x21b0b8;
    return r7;

label_0x21b0a0: ;
    r8 = DYCallSDK(dispatch_once, 0x88e280, __global_block_0x21b0bc);
    goto label_0x21afd4;

label_0x21b0b8: ;

label_0x21afd4: ;
label_0x21b004: ;
label_0x21b010: ;
label_0x21b064: ;
label_0x21b078: ;
    return (DYVal)DYVal();
}

// [0x21b0bc..0x21b158] // GlobalBlock struct @ 0x743930 | Refs: NSArray, NSRegularExpression
DYVal __global_block_invoke_0x21b0bc(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3;
    DYVal local_0x8;
    DYVal stack_chk_guard;
    r1 = DYMsg(objc_getClass("NSRegularExpression"), @selector(regularExpressionWithPattern:options:error:), @"^([0-9][0-9,.]*(?:万|亿|[kKwW])?)\\s*(?:条)?评论$", 0, 0);
    r2 = DYMsg(objc_getClass("NSRegularExpression"), @selector(regularExpressionWithPattern:options:error:), @"^(?:全部)?评论\\s*[（(]?\\s*([0-9][0-9,.]*(?:万|亿|[kKwW])?)\\s*[）)]?$", 0, 0);
    r3 = DYMsg(objc_getClass("NSArray"), @selector(arrayWithObjects:count:), &local_0x8, 2);
    g_data_0x88e278 = r3;
    if (stack_chk_guard != stack_chk_guard) goto label_0x21b154;
    return r1;

label_0x21b154: ;
    return (DYVal)DYVal();
}

// [0x21b158..0x21b228]
DYVal hook_or_fn_0x21b158(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8;
    r1 = hook_or_fn_0x190d78(arg0, @"isCurrentUser", arg2, arg3);
    r2 = DYMsg(r1, @selector(boolValue));
    if (!r2) goto label_0x21b214;
    r3 = hook_or_fn_0x190d78(arg0, @"userModel", arg2, arg3);
    r4 = hook_or_fn_0x190d78(r3, @"userID", arg2, arg3);
    r5 = hook_or_fn_0x191d50(r4, @"userID", arg2, arg3);
    r6 = DYMsg(r5, @selector(length));
    if (r6) goto label_0x21b218;
    r7 = hook_or_fn_0x190d78(arg0, @"userId", arg2, arg3);
    r8 = hook_or_fn_0x191d50(r7, @"userId", arg2, arg3);
    goto label_0x21b218;

label_0x21b214: ;
    return 0;

label_0x21b218: ;
    return (DYVal)DYVal();
}

// [0x21b228..0x21b390] // Refs: NSDictionary, NSNumber, NSString
DYVal hook_or_fn_0x21b228(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12, r13, r14, r15, r16;
    DYVal r17, r18, r19, r20;
    DYVal local_0x8;
    DYVal v30;
    r1 = hook_or_fn_0x191df0(arg1, arg1, v30, arg3);
    r2 = hook_or_fn_0x190cc4(@"displayStats.enabled", arg1, v30, arg3);
    r3 = DYMsg(arg1, @selector(UTF8String));
    r4 = DYMsg(r1, @selector(UTF8String));
    r5 = hook_or_fn_0x218c3c(r2, r3, r4, arg3);
    if (!r5) goto label_0x21b2d0;
    r6 = hook_or_fn_0x217724(r1, r3, r4, arg3);
    r7 = DYMsg(r6, @selector(objectForKeyedSubscript:), @"profile");
    r8 = DYMsg(objc_getClass("NSDictionary"), @selector(class));
    r9 = DYCallSDK(objc_opt_isKindOfClass, r7, r8, @"profile", arg3);
    if (!(r9 & 1)) goto label_0x21b2d8;
    r10 = DYMsg(r7, @selector(objectForKeyedSubscript:), arg0);
    goto label_0x21b2dc;

label_0x21b2d0: ;
    goto label_0x21b37c;

label_0x21b2d8: ;

label_0x21b2dc: ;
    r11 = DYMsg(objc_getClass("NSString"), @selector(class));
    r12 = DYCallSDK(objc_opt_isKindOfClass, 0, r11);
    if ((r12 & 1)) goto label_0x21b300;
    r13 = DYMsg(objc_getClass("NSNumber"), @selector(class));
    r14 = DYCallSDK(objc_opt_isKindOfClass, 0, r13);
    if (!(r14 & 1)) goto label_0x21b36c;
    r15 = DYMsg(objc_getClass("NSString"), @selector(class));
    r16 = DYCallSDK(objc_opt_isKindOfClass, 0, r15);
    if (!(r16 & 1)) goto label_0x21b318;
    goto label_0x21b32c;

label_0x21b318: ;
    r17 = DYMsg(0, @selector(stringValue));

label_0x21b32c: ;
    r18 = DYMsg(r17, @selector(UTF8String));
    r19 = hook_or_fn_0x21ae9c(r18, &local_0x8);
    if (r19 != 1) goto label_0x21b364;
    r20 = DYMsg(objc_getClass("NSNumber"), @selector(numberWithUnsignedLongLong:), 0);
    goto label_0x21b370;

label_0x21b36c: ;
    return 0;

label_0x21b300: ;
label_0x21b364: ;
label_0x21b370: ;
label_0x21b37c: ;
    return (DYVal)DYVal();
}

// [0x21b390..0x21b640] // Refs: NSDictionary, NSNumber, NSThread, UIView
DYVal hook_or_fn_0x21b390(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12, r13, r14, r15, r16;
    DYVal r17, r18, r19, r20, r21, r22, r23, r24, r25, r26, r27, r28, r29, r30, r31, r32;
    DYVal r33, r34;
    DYVal local_0x40, local_0x80;
    DYVal stack_chk_guard, v30, v8;
    r1 = DYMsg(objc_getClass("NSThread"), @selector(isMainThread));
    if (!arg1) goto label_0x21b624;
    if (!r1) goto label_0x21b624;
    r2 = hook_or_fn_0x190d78(arg1, @"socialStatisticView", v30, arg3);
    r3 = hook_or_fn_0x190d78(r2, @"itemContainers", v30, arg3);
    r4 = hook_or_fn_0x190d78(r2, @"countLabels", v30, arg3);
    r5 = hook_or_fn_0x190d78(r2, @"titleLabels", v30, arg3);
    r6 = hook_or_fn_0x190d78(arg0, @"components", v30, arg3);
    r7 = DYMsg(objc_getClass("NSDictionary"), @selector(class));
    r8 = DYCallSDK(objc_opt_isKindOfClass, r3, r7, v30, arg3);
    if (!(r8 & 1)) goto label_0x21b610;
    r9 = DYMsg(objc_getClass("NSDictionary"), @selector(class));
    r10 = DYCallSDK(objc_opt_isKindOfClass, r4, r9, v30, arg3);
    if (!(r10 & 1)) goto label_0x21b610;
    r11 = DYMsg(objc_getClass("NSDictionary"), @selector(class));
    r12 = DYCallSDK(objc_opt_isKindOfClass, r6, r11, v30, arg3);
    if (!(r12 & 1)) goto label_0x21b610;
    r13 = DYCallSDK(NSSelectorFromString, @"p_itemForItemId:", r11, v30, arg3);
    r14 = DYMsg(arg0, @selector(class));
    r15 = hook_or_fn_0x219408(r14, r13, 64, "q");
    if (!r15) goto label_0x21b610;
    r16 = DYMsg(r3, @selector(countByEnumeratingWithState:objects:count:), &local_0x40, &local_0x80, 16);
    if (!r16) goto label_0x21b608;

label_0x21b4c0: ;
    if ((*DYVal(v8)) == @selector(iconOnlyMode)) goto label_0x21b4d4;
    r17 = DYCallSDK(objc_enumerationMutation, r3);

label_0x21b4d4: ;
    r18 = DYMsg(objc_getClass("NSNumber"), @selector(class));
    r19 = DYCallSDK(objc_opt_isKindOfClass, v8[0], r18);
    if (!(r19 & 1)) goto label_0x21b5f0;
    r20 = DYMsg(v8[0], @selector(longLongValue));
    r21 = DYMsg(arg0, r13, r20);
    r22 = DYMsg(r6, @selector(objectForKeyedSubscript:), v8[0]);
    r23 = hook_or_fn_0x2194e8(r22, r21, v8[0]);
    r24 = DYMsg(r4, @selector(objectForKeyedSubscript:), v8[0]);
    r25 = DYMsg(objc_getClass("NSDictionary"), @selector(class));
    r26 = DYCallSDK(objc_opt_isKindOfClass, r5, r25, v8[0]);
    if (!(r26 & 1)) goto label_0x21b56c;
    r27 = DYMsg(r5, @selector(objectForKeyedSubscript:), v8[0]);
    goto label_0x21b570;

label_0x21b56c: ;
    r28 = DYMsg(objc_getClass("UIView"), @selector(class));
    r29 = DYCallSDK(objc_opt_isKindOfClass, r24, r28);
    if (!(r29 & 1)) goto label_0x21b5d0;
    r30 = DYMsg(r3, @selector(objectForKeyedSubscript:), v8[0]);
    r31 = DYMsg(objc_getClass("UIView"), @selector(class));
    r32 = DYCallSDK(objc_opt_isKindOfClass, 0, r31, v8[0]);
    r33 = hook_or_fn_0x21b640(r30, r24, (((*DYVal(v8)) != @selector(iconOnlyMode)) ? 0 : 0), arg0);
    if ((0 + 1) < r16) goto label_0x21b4c8;
    r34 = DYMsg(r3, @selector(countByEnumeratingWithState:objects:count:), &local_0x40, &local_0x80, 16);
    if (r34) goto label_0x21b4c0;
    if (stack_chk_guard != @selector(iconOnlyMode)) goto label_0x21b63c;
    return arg0;

label_0x21b63c: ;

label_0x21b4c8: ;
label_0x21b570: ;
label_0x21b5d0: ;
label_0x21b5f0: ;
label_0x21b608: ;
label_0x21b610: ;
label_0x21b624: ;
    return (DYVal)DYVal();
}

// [0x21b640..0x21b7a4] // Refs: DY778StatsEditGestureTarget, NSThread, UILongPressGestureRecognizer, UIView
DYVal hook_or_fn_0x21b640(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12, r13, r14, r15, r16;
    DYVal r17, r18, r19, r20, r21, r22, r23, r24;
    DYVal v4, v5, v6;
    r1 = DYMsg(objc_getClass("NSThread"), @selector(isMainThread));
    if (!r1) goto label_0x21b784;
    r2 = DYMsg(objc_getClass("UIView"), @selector(class));
    r3 = DYCallSDK(objc_opt_isKindOfClass, arg0, r2, arg2, arg3);
    if (!(r3 & 1)) goto label_0x21b784;
    r4 = DYMsg(arg0, @selector(isUserInteractionEnabled));
    if (!r4) goto label_0x21b784;
    r5 = DYMsg(v4, @selector(length));
    if (!r5) goto label_0x21b784;
    r6 = DYCallSDK(objc_getAssociatedObject, arg0, 0x88bb19, arg2, arg3);
    if (r6) goto label_0x21b744;
    r7 = DYMsg(objc_getClass("DY778StatsEditGestureTarget"), @selector(new));
    r8 = DYMsg(DYMsg(objc_getClass("UILongPressGestureRecognizer"), @selector(alloc)), @selector(initWithTarget:action:), r7, @selector(longPress:));
    r9 = DYMsg(r8, @selector(setMinimumPressDuration:), r7);
    r10 = DYMsg(r8, @selector(setAllowableMovement:), r7);
    r11 = DYMsg(r8, @selector(setNumberOfTouchesRequired:), 1);
    r12 = DYMsg(r8, @selector(setCancelsTouchesInView:), 1);
    r13 = DYMsg(r8, @selector(setDelaysTouchesBegan:), 0);
    r14 = DYMsg(r8, @selector(setDelaysTouchesEnded:), 0);
    r15 = DYMsg(r8, @selector(setDelegate:), r7);
    r16 = DYMsg(arg0, @selector(addGestureRecognizer:), r8);
    r17 = DYCallSDK(objc_setAssociatedObject, arg0, 0x88bb19, r7, 1);
    r18 = DYMsg(r7, @selector(setSource:), arg3);
    r19 = DYMsg(r7, @selector(setView:), arg0);
    r20 = DYMsg(r7, @selector(setNumberView:), arg1);
    r21 = DYMsg(r7, @selector(setTitleView:), arg2);
    r22 = DYMsg(r7, @selector(setField:), v4);
    r23 = DYMsg(r7, @selector(setItemID:), v5);
    r24 = DYMsg(r7, @selector(setLegacy:), v6);
    return arg0;

label_0x21b744: ;
label_0x21b784: ;
    return (DYVal)DYVal();
}

// [0x21b7a4..0x21b7d8]
DYVal hook_or_fn_0x21b7a4(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2;
    r1 = __Block_object_assign((arg0 + 0x48), arg1[0x48], 7, arg3);
    r2 = __Block_object_assign((arg0 + 0x50), arg1[0x50], 7, arg3);
    return DYCallSDK(objc_copyWeak, (arg0 + 0x58), (arg1 + 0x58), 7, arg3);
}

// [0x21b7d8..0x21b80c]
DYVal hook_or_fn_0x21b7d8(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    return arg0[0x20];
}

// [0x21b80c..0x21ba3c] // Refs: NSDictionary
DYVal hook_or_fn_0x21b80c(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12, r13, r14, r15, r16;
    DYVal r17, r18, r19, r20, r21, r22;
    DYVal v4, v8;
    if (!arg0) goto label_0x21ba20;
    if (!arg1) goto label_0x21ba20;
    if (!v4) goto label_0x21b880;
    r1 = DYMsg(@{@"fans": @"fansContainerView", @"follow": @"followContainerView", @"mutual": @"friendContainerView", @"praise": @"praiseContainerView"}, @selector(objectForKeyedSubscript:), arg2);
    r2 = hook_or_fn_0x190d78(arg0, r1, arg2, arg3);
    if (r2 == arg1) goto label_0x21b91c;
    goto label_0x21ba1c;

label_0x21b880: ;
    r3 = hook_or_fn_0x190d78(arg0, @"currentCell");
    r4 = hook_or_fn_0x190d78(r3, @"socialStatisticView");
    r5 = hook_or_fn_0x190d78(r4, @"itemContainers");
    r6 = hook_or_fn_0x190d78(arg0, @"components");
    r7 = DYMsg(objc_getClass("NSDictionary"), @selector(class));
    r8 = DYCallSDK(objc_opt_isKindOfClass, r5, r7);
    if (!(r8 & 1)) goto label_0x21b998;
    r9 = DYMsg(r5, @selector(objectForKeyedSubscript:), arg3);
    if (r9 == arg1) goto label_0x21b934;
    goto label_0x21ba0c;

label_0x21b91c: ;
    r10 = hook_or_fn_0x21ba98(arg0);
    goto label_0x21ba1c;

label_0x21b934: ;
    r11 = DYMsg(r10[0xc18], @selector(class));
    r12 = DYCallSDK(objc_opt_isKindOfClass, r6, r11);
    if (!(r12 & 1)) goto label_0x21b998;
    r13 = DYMsg(r6, @selector(objectForKeyedSubscript:), arg3);
    r14 = DYCallSDK(NSSelectorFromString, @"p_itemForItemId:", r11, arg3);
    r15 = DYMsg(arg0, @selector(class));
    r16 = hook_or_fn_0x219408(r15, r14, 64, "q");
    if (!r16) goto label_0x21b9a0;
    r17 = DYMsg(arg3, @selector(longLongValue));
    r18 = DYMsg(arg0, r14, r17);
    goto label_0x21b9a4;

label_0x21b998: ;
    goto label_0x21ba10;

label_0x21b9a0: ;

label_0x21b9a4: ;
    r19 = hook_or_fn_0x2194e8(r13, v8);
    r20 = DYMsg(r19, @selector(isEqual:), arg2);
    if (!r20) goto label_0x21ba04;
    r21 = hook_or_fn_0x190d78(r13, @"context", arg2);
    r22 = hook_or_fn_0x21b158(r21, @"context", arg2);
    goto label_0x21ba08;

label_0x21ba04: ;
    return 0;

label_0x21ba08: ;
label_0x21ba0c: ;
label_0x21ba10: ;
label_0x21ba1c: ;
label_0x21ba20: ;
    return (DYVal)DYVal();
}

// [0x21ba3c..0x21ba98]
DYVal hook_or_fn_0x21ba3c(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5;
    r1 = hook_or_fn_0x190cc4(@"displayStats.enabled", arg1, arg2, arg3);
    r2 = DYMsg(arg0, @selector(UTF8String));
    r3 = hook_or_fn_0x191df0(arg0, arg1, arg2, arg3);
    r4 = DYMsg(r3, @selector(UTF8String));
    r5 = hook_or_fn_0x218c3c(r1, r2, r4, arg3);
    return r5;
}

// [0x21ba98..0x21bb80]
DYVal hook_or_fn_0x21ba98(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9;
    r1 = hook_or_fn_0x190d78(arg0, @"config", arg2, arg3);
    r2 = hook_or_fn_0x190d78(r1, @"isCurrentUser", arg2, arg3);
    r3 = DYMsg(r2, @selector(boolValue));
    if (!r3) goto label_0x21bb20;
    r4 = hook_or_fn_0x190d78(r1, @"context", arg2, arg3);
    r5 = hook_or_fn_0x21b158(r4, @"context", arg2, arg3);
    r6 = DYMsg(r5, @selector(length));
    if (!r6) goto label_0x21bb28;
    goto label_0x21bb6c;

label_0x21bb20: ;
    goto label_0x21bb70;

label_0x21bb28: ;
    r7 = hook_or_fn_0x190d78(r1, @"currentUser");
    r8 = hook_or_fn_0x190d78(r7, @"userID");
    r9 = hook_or_fn_0x191d50(r8, @"userID");
    return r9;

label_0x21bb6c: ;
label_0x21bb70: ;
    return (DYVal)DYVal();
}

// [0x21c1d4..0x21c304]
DYVal hook_or_fn_0x21c1d4(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10;
    r1 = DYMsg(arg0[0x20], @selector(accountID));
    r2 = DYMsg(g_data_0x88e1f0, @selector(objectForKeyedSubscript:), r1);
    r3 = DYMsg(r2, @selector(objectForKeyedSubscript:), arg1);
    r4 = DYMsg(r3, @selector(objectForKeyedSubscript:), @"time");
    r5 = DYMsg(arg0[0x20], @selector(accountID));
    r6 = DYMsg(g_data_0x88e1f0, @selector(objectForKeyedSubscript:), r5);
    r7 = DYMsg(r6, @selector(objectForKeyedSubscript:), arg2);
    r8 = DYMsg(r7, @selector(objectForKeyedSubscript:), @"time");
    r9 = DYMsg(((r8 == 0) ? DYVal(0x801570 ) : DYVal(r8)), @selector(compare:), ((r4 == 0) ? DYVal(0x801570 ) : DYVal(r4)));
    if (r9) goto label_0x21c2ec;
    r10 = DYMsg(arg1, @selector(compare:), arg2);
    return r10;

label_0x21c2ec: ;
    return (DYVal)DYVal();
}

#pragma mark - @implementation DY778StatsVideoListController

@implementation DY778StatsVideoListController

// [0x21bb80..0x21bbbc]
- (void)viewDidLoad {
    DYVal r1, r2;
    r1 = DYMsgSuper(self, class_getSuperclass(objc_getClass("DY778StatsVideoListController")), @selector(viewDidLoad));
    r2 = DYMsg(self, @selector(setTitle:), @"按作品单独设置");
    return;
}

// [0x21bbbc..0x21bc18]
- (BOOL)accountIsCurrent {
    DYVal r1, r2, r3, r4, r5;
    r1 = DYMsg(self, @selector(accountID));
    r2 = DYMsg(r1, @selector(UTF8String));
    r3 = hook_or_fn_0x191df0(r2);
    r4 = DYMsg(r3, @selector(UTF8String));
    r5 = hook_or_fn_0x218c3c(1, r2, r4);
    return r5;
}

// [0x21bc18..0x21bc60]
- (void)updateTheme {
    DYVal r1, r2, r3, r4;
    r1 = DYMsgSuper(self, class_getSuperclass(objc_getClass("DY778StatsVideoListController")), @selector(updateTheme));
    r2 = DYMsg(self, @selector(isViewLoaded));
    if (!r2) goto label_0x21bc58;
    r3 = DYMsg(self, @selector(accountIsCurrent));
    if ((r3 & 1)) goto label_0x21bc58;
    r4 = DYMsg(self, @selector(refresh));

label_0x21bc58: ;
    return;
}

// [0x21bc60..0x21be9c]
- (void)refresh {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12, r13, r14, r15, r16;
    DYVal r17, r18, r19, r20, r21, r22, r23, r24, r25, r26, r27, r28;
    DYVal local_0x18, local_0x40, local_0x98;
    DYVal stack_chk_guard, v30, v8;
    r1 = DYMsg(self, @selector(setVideoIDs:), NSArray0__struct);
    r2 = hook_or_fn_0x191df0(r1, v30, NSArray0__struct);
    r3 = DYMsg(self, @selector(setAccountID:), r2);
    r4 = DYMsg(self, @selector(accountID));
    r5 = DYMsg(r4, @selector(length));
    if (!r5) goto label_0x21bd24;
    r6 = DYMsg(self, @selector(accountID));
    r7 = hook_or_fn_0x217724(r6, v30, r2);
    r8 = DYMsg(r7, @selector(objectForKeyedSubscript:), @"videos");
    r9 = DYMsg(objc_getClass("NSDictionary"), @selector(class));
    r10 = DYCallSDK(objc_opt_isKindOfClass, r8, r9, @"videos");
    if (!(r10 & 1)) goto label_0x21bd3c;
    r11 = DYMsg(r8, @selector(allKeys));
    goto label_0x21bd40;
    r12 = DYMsgSuper(self, class_getSuperclass(objc_getClass("DY778StatsVideoListController")), @selector(refresh));
    goto label_0x21be88;

label_0x21bd3c: ;
    r13 = DYMsg(objc_getClass("NSMutableSet"), @selector(setWithArray:), NSArray0__struct);
    if (!(r10 & 1)) goto label_0x21bd5c;

label_0x21bd5c: ;
    r14 = DYMsg(self, @selector(accountID));
    r15 = DYMsg(g_data_0x88e1f0, @selector(objectForKeyedSubscript:), r14);
    r16 = DYMsg(r15, @selector(allKeys));
    r17 = DYMsg(r13, @selector(addObjectsFromArray:), ((r16 == 0) ? DYVal(NSArray0__struct ) : DYVal(r16)));
    r18 = DYMsg(objc_getClass("NSMutableArray"), @selector(array));
    r19 = DYMsg(r13, @selector(countByEnumeratingWithState:objects:count:), &local_0x40, &local_0x98, 16);
    if (!r19) goto label_0x21be28;

label_0x21bde4: ;
    if ((*DYVal(v8)) == @selector(iconOnlyMode)) goto label_0x21bdf4;
    r20 = DYCallSDK(objc_enumerationMutation, r13);
    r21 = DYMsg(objc_getClass("NSString"), @selector(class));
    r22 = DYCallSDK(objc_opt_isKindOfClass, (*DYVal(v8))[0], r21);
    if (!(r22 & 1)) goto label_0x21be10;
    r23 = DYMsg((*DYVal(v8))[0], @selector(length));
    if (!r23) goto label_0x21be10;
    r24 = DYMsg(r18, @selector(addObject:), (*DYVal(v8))[0]);
    if ((0 + 1) < r19) goto label_0x21bde8;
    r25 = DYMsg(r13, @selector(countByEnumeratingWithState:objects:count:), &local_0x40, &local_0x98, 16);
    if (r25) goto label_0x21bde4;
    r26 = DYMsg(r18, @selector(sortedArrayUsingComparator:), &local_0x18);
    r27 = DYMsg(self, @selector(setVideoIDs:), r26);
    r28 = DYMsgSuper(self, class_getSuperclass(objc_getClass("DY778StatsVideoListController")), @selector(refresh));
    if (stack_chk_guard != @selector(realignDockTools)) goto label_0x21be98;
    return;

label_0x21be98: ;

label_0x21bd24: ;
label_0x21bd40: ;
label_0x21bde8: ;
label_0x21bdf4: ;
label_0x21be10: ;
label_0x21be28: ;
label_0x21be88: ;
    return;
}

// [0x21be9c..0x21bedc]
- (NSInteger)tableView:(id)tableView numberOfRowsInSection:(NSInteger)numberOfRowsInSection {
    DYVal r1, r2, r3;
    DYVal v0;
    r1 = DYMsg(self, @selector(accountIsCurrent));
    if (!r1) goto label_0x21bed0;
    r2 = DYMsg(self, @selector(videoIDs));
    r3 = DYMsg(r2, @selector(count));
    goto label_0x21bed4;

label_0x21bed0: ;

label_0x21bed4: ;
    return v0;
}

// [0x21bedc..0x21bee8]
- (id)tableView:(id)tableView titleForFooterInSection:(NSInteger)titleForFooterInSection {
    return @"这里列出本次打开过的本人作品和已保存配置的作品。点选作品即可设置其显示数字。";
}

// [0x21bee8..0x21c0cc]
- (id)tableView:(id)tableView cellForRowAtIndexPath:(id)cellForRowAtIndexPath {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12, r13, r14, r15, r16;
    DYVal r17, r18, r19, r20, r21;
    r1 = DYMsg(self, @selector(accountIsCurrent));
    if (!(r1 & 1)) goto label_0x21bfc0;
    r2 = DYMsg(cellForRowAtIndexPath, @selector(row));
    r3 = DYMsg(self, @selector(videoIDs));
    r4 = DYMsg(r3, @selector(count));
    if (r2 >= r4) goto label_0x21bfdc;
    r5 = DYMsg(self, @selector(videoIDs));
    r6 = DYMsg(cellForRowAtIndexPath, @selector(row));
    r7 = DYMsg(r5, @selector(objectAtIndexedSubscript:), r6);
    r8 = DYMsg(self, @selector(accountID));
    r9 = hook_or_fn_0x2177c4(r8, r7, r6, cellForRowAtIndexPath);
    r10 = DYMsg(r9, @selector(objectForKeyedSubscript:), @"values");
    r11 = DYMsg(r9, @selector(objectForKeyedSubscript:), @"original");
    r12 = hook_or_fn_0x21aaa8(r11, r7, @"original", cellForRowAtIndexPath);
    if (!(r12 & 1)) goto label_0x21c010;
    goto label_0x21c038;

label_0x21bfc0: ;
    goto label_0x21bff4;

label_0x21bfdc: ;

label_0x21bff4: ;
    r13 = hook_or_fn_0x316648(0);
    r14 = DYMsg(r13, @selector(setSelectionStyle:), 0);
    goto label_0x21c0bc;
    r15 = DYMsg(objc_getClass("NSDictionary"), @selector(class));
    r16 = DYCallSDK(objc_opt_isKindOfClass, r10, r15, 0, 0);
    if (!(r16 & 1)) goto label_0x21c038;
    r17 = DYMsg(r10, @selector(count));
    r18 = DYMsg(r13, @selector(accountID));
    r19 = hook_or_fn_0x218968(r18, r7, 0, 0);
    r20 = DYMsg(objc_getClass("NSString"), @selector(stringWithFormat:), @"%@ · %@");
    r21 = hook_or_fn_0x316648(r19, r20, @"play.rectangle", 1);
    return r21;

label_0x21c010: ;
label_0x21c038: ;
label_0x21c0bc: ;
    return (id)DYVal();
}

// [0x21c0cc..0x21c17c]
- (void)tableView:(id)tableView didSelectRowAtIndexPath:(id)didSelectRowAtIndexPath {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11;
    r1 = DYMsg(tableView, @selector(deselectRowAtIndexPath:animated:), didSelectRowAtIndexPath, 1);
    r2 = DYMsg(self, @selector(accountIsCurrent));
    if (!(r2 & 1)) goto label_0x21c16c;
    r3 = DYMsg(didSelectRowAtIndexPath, @selector(row));
    r4 = DYMsg(self, @selector(videoIDs));
    r5 = DYMsg(r4, @selector(count));
    if (r3 >= r5) goto label_0x21c170;
    r6 = DYMsg(self, @selector(accountID));
    r7 = DYMsg(self, @selector(videoIDs));
    r8 = DYMsg(didSelectRowAtIndexPath, @selector(row));
    r9 = DYMsg(r7, @selector(objectAtIndexedSubscript:), r8);
    r10 = hook_or_fn_0x217d74(self, r6, r9, 0);
    goto label_0x21c170;
    r11 = DYMsg(self, @selector(refresh));

label_0x21c170: ;
    return;

label_0x21c16c: ;
    return;
}

// [0x21c17c..0x21c188]
- (id)accountID {
    return self->_accountID;
}

// [0x21c188..0x21c194]
- (void)setAccountID:(id)accountID {
    self->_accountID = accountID;
    return;
}

// [0x21c194..0x21c1a0]
- (id)videoIDs {
    return self->_videoIDs;
}

// [0x21c1a0..0x21c1ac]
- (void)setVideoIDs:(id)videoIDs {
    self->_videoIDs = videoIDs;
    return;
}


@end
