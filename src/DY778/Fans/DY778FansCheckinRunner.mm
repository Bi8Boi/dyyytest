// ============================================================================
//  DY778FansCheckinRunner.mm
//  Subsystem : DY778 / Fans
//  Hierarchy : DY778FansCheckinRunner : NSObject
//  Layout    : Binary Class @ 0x884058 | Instance Size: 96 bytes
//  Members   : 11 ivars, 11 properties, 33 methods, 5 helper/hook funcs
//  Class Refs: DY778RadarNetwork, NSArray, NSCalendar, NSCharacterSet, NSDate, NSDictionary, NSJSONSerialization, NSMutableArray (+11 more)
// ============================================================================

#import "DYinsHeaders.h"
#import "HostAppHeaders.h"

#pragma mark - Associated Static Helpers, Block Callbacks & Hook Replacements

// [0x2250fc..0x225628] // Refs: NSArray, NSDictionary, NSMutableArray, NSMutableDictionary
DYVal hook_or_fn_0x2250fc(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12, r13, r14, r15, r16;
    DYVal r17, r18, r19, r20, r21, r22, r23, r24, r25, r26, r27, r28, r29, r30, r31, r32;
    DYVal r33, r34, r35, r36, r37, r38, r39, r40, r41, r42, r43, r44, r45, r46, r47, r48;
    DYVal r49, r50, r51, r52, r53, r54, r55, r56, r57, r58, r59, r60, r61, r62, r63, r64;
    DYVal r65, r66;
    DYVal local_0x120, local_0x1a0, local_0x20, local_0x220, local_0x60, local_0xa0, local_0xe0;
    DYVal stack_chk_guard, v29, v30, v8;
    r1 = DYMsg(objc_getClass("NSUserDefaults"), @selector(standardUserDefaults));
    r2 = DYMsg(r1, @selector(objectForKey:), @"fansCheckin.accounts");
    r3 = hook_or_fn_0x227e98(r2, v30, @"fansCheckin.accounts", arg3);
    r4 = DYMsg(r3, @selector(objectForKeyedSubscript:), ((arg0 == 0) ? DYVal(@"" ) : DYVal(arg0)));
    r5 = hook_or_fn_0x227e98(r4, v30, ((arg0 == 0) ? DYVal(@"" ) : DYVal(arg0)), arg3);
    r6 = DYMsg(r5, @selector(mutableCopy));
    r7 = DYMsg(@[@"templates", @"results", @"attempts", @"contexts"], @selector(countByEnumeratingWithState:objects:count:), &local_0xe0, (v29 - 0xe0), 16);
    if (!r7) goto label_0x22522c;

label_0x2251c8: ;

label_0x2251cc: ;
    if ((*DYVal(v8)) == g_data_0x752ee8) goto label_0x2251dc;
    r8 = DYCallSDK(objc_enumerationMutation, @[@"templates", @"results", @"attempts", @"contexts"]);

label_0x2251dc: ;
    r9 = DYMsg(r6, @selector(objectForKeyedSubscript:), v8[0]);
    r10 = hook_or_fn_0x227e98(r9, v8[0]);
    r11 = DYMsg(r6, @selector(setObject:forKeyedSubscript:), r10, v8[0]);
    if ((0 + 1) < r7) goto label_0x2251cc;
    r12 = DYMsg(@[@"templates", @"results", @"attempts", @"contexts"], @selector(countByEnumeratingWithState:objects:count:), &local_0xe0, (v29 - 0xe0), 16);
    if (r12) goto label_0x2251c8;
    r13 = DYMsg(@[@"entries", @"selected", @"hiddenMembers"], @selector(countByEnumeratingWithState:objects:count:), &local_0xa0, &local_0x220, 16);
    if (!r13) goto label_0x2252c0;

label_0x22525c: ;

label_0x225260: ;
    if ((*DYVal(v8)) == (*DYVal(v8))) goto label_0x225270;
    r14 = DYCallSDK(objc_enumerationMutation, @[@"entries", @"selected", @"hiddenMembers"]);

label_0x225270: ;
    r15 = DYMsg(r6, @selector(objectForKeyedSubscript:), v8[0]);
    r16 = DYMsg(objc_getClass("NSArray"), @selector(class));
    r17 = DYCallSDK(objc_opt_isKindOfClass, r15, r16, v8[0]);
    if ((r17 & 1)) goto label_0x2252a8;
    r18 = DYMsg(r6, @selector(setObject:forKeyedSubscript:), NSArray0__struct, v8[0]);
    if ((0 + 1) < r13) goto label_0x225260;
    r19 = DYMsg(@[@"entries", @"selected", @"hiddenMembers"], @selector(countByEnumeratingWithState:objects:count:), &local_0xa0, &local_0x220, 16);
    if (r19) goto label_0x22525c;
    r20 = DYMsg(objc_getClass("NSMutableArray"), @selector(new));
    r21 = DYMsg(r6, @selector(objectForKeyedSubscript:), @"entries");
    r22 = DYMsg(r21, @selector(countByEnumeratingWithState:objects:count:), &local_0x60, &local_0x1a0, 16);
    if (!r22) goto label_0x225434;

label_0x225304: ;
    if ((*DYVal(v8)) == @selector(iconOnlyMode)) goto label_0x225314;
    r23 = DYCallSDK(objc_enumerationMutation, r21);
    r24 = DYMsg(objc_getClass("NSDictionary"), @selector(class));
    r25 = DYCallSDK(objc_opt_isKindOfClass, (*DYVal(v8))[0], r24);
    if (!(r25 & 1)) goto label_0x2253ec;
    r26 = DYMsg((*DYVal(v8))[0], @selector(objectForKeyedSubscript:), @"uid");
    r27 = DYMsg(objc_getClass("NSString"), @selector(class));
    r28 = DYCallSDK(objc_opt_isKindOfClass, r26, r27, @"uid");
    if (!(r28 & 1)) goto label_0x2253e8;
    r29 = DYMsg((*DYVal(v8))[0], @selector(objectForKeyedSubscript:), @"name");
    r30 = DYMsg(objc_getClass("NSString"), @selector(class));
    r31 = DYCallSDK(objc_opt_isKindOfClass, r29, r30, @"name");
    if (!(r31 & 1)) goto label_0x2253e4;
    r32 = DYMsg((*DYVal(v8))[0], @selector(objectForKeyedSubscript:), @"uid");
    r33 = DYMsg(r32, @selector(length));
    if (!r33) goto label_0x2253f8;
    r34 = DYMsg((*DYVal(v8))[0], @selector(objectForKeyedSubscript:), @"name");
    r35 = DYMsg(r34, @selector(length));
    if (r35 > 0x78) goto label_0x225408;
    r36 = DYMsg(r20, @selector(count));
    if (@selector(iconOnlyMode) > 0x3e7) goto label_0x2253ec;
    r37 = DYMsg(r20, @selector(addObject:), (*DYVal(v8))[0]);
    goto label_0x2253ec;
    if ((0 + 1) < r22) goto label_0x225308;
    goto label_0x225424;
    goto label_0x22541c;

label_0x22541c: ;
    goto label_0x2253ec;
    r38 = DYMsg(r21, @selector(countByEnumeratingWithState:objects:count:), &local_0x60, &local_0x1a0, 16);
    if (r38) goto label_0x225304;
    r39 = DYMsg(r6, @selector(setObject:forKeyedSubscript:), r20, @"entries");
    r40 = DYMsg(objc_getClass("NSMutableDictionary"), @selector(new));
    r41 = DYMsg(r6, @selector(objectForKeyedSubscript:), @"results");
    r42 = DYMsg(r41, @selector(countByEnumeratingWithState:objects:count:), &local_0x20, &local_0x120, 16);
    if (!r42) goto label_0x22552c;

label_0x225484: ;
    if ((*DYVal(v8)) == @selector(iconOnlyMode)) goto label_0x225494;
    r43 = DYCallSDK(objc_enumerationMutation, r41);
    r44 = DYMsg(objc_getClass("NSString"), @selector(class));
    r45 = DYCallSDK(objc_opt_isKindOfClass, (*DYVal(v8))[0], r44);
    if (!(r45 & 1)) goto label_0x225514;
    r46 = DYMsg(r6, @selector(objectForKeyedSubscript:), @"results");
    r47 = DYMsg(r46, @selector(objectForKeyedSubscript:), (*DYVal(v8))[0]);
    r48 = DYMsg(objc_getClass("NSDictionary"), @selector(class));
    r49 = DYCallSDK(objc_opt_isKindOfClass, r47, r48, (*DYVal(v8))[0]);
    if (!(r49 & 1)) goto label_0x225514;
    r50 = DYMsg(r6, @selector(objectForKeyedSubscript:), @"results");
    r51 = DYMsg(r50, @selector(objectForKeyedSubscript:), (*DYVal(v8))[0]);
    r52 = DYMsg(r40, @selector(setObject:forKeyedSubscript:), r51, (*DYVal(v8))[0]);
    if ((0 + 1) < r42) goto label_0x225488;
    r53 = DYMsg(r41, @selector(countByEnumeratingWithState:objects:count:), &local_0x20, &local_0x120, 16);
    if (r53) goto label_0x225484;
    r54 = DYMsg(r6, @selector(setObject:forKeyedSubscript:), r40, @"results");
    r55 = DYMsg(r6, @selector(objectForKeyedSubscript:), @"minutes");
    r56 = DYMsg(objc_getClass("NSNumber"), @selector(class));
    r57 = DYCallSDK(objc_opt_isKindOfClass, r55, r56, @"minutes", @"results");
    if (!(r57 & 1)) goto label_0x2255b0;
    r58 = DYMsg(r6, @selector(objectForKeyedSubscript:), @"minutes");
    r59 = DYMsg(r58, @selector(integerValue));
    if (((r59 >> 63) & 1)) goto label_0x2255ac;
    r60 = DYMsg(r6, @selector(objectForKeyedSubscript:), @"minutes");
    r61 = DYMsg(r60, @selector(integerValue));
    if (r61 > 0x59f) goto label_0x2255b4;
    goto label_0x2255c8;

label_0x2255b4: ;
    r62 = DYMsg(r6, @selector(setObject:forKeyedSubscript:), 0x8015a0, @"minutes");
    r63 = DYMsg(r6, @selector(objectForKeyedSubscript:), @"enabled");
    r64 = DYMsg(objc_getClass("NSNumber"), @selector(class));
    r65 = DYCallSDK(objc_opt_isKindOfClass, r63, r64, @"enabled", @"minutes");
    if ((r65 & 1)) goto label_0x225600;
    r66 = DYMsg(r6, @selector(setObject:forKeyedSubscript:), kCFBooleanFalse, @"enabled");
    if (stack_chk_guard != v8) goto label_0x225624;
    return r6;

label_0x225624: ;

label_0x22522c: ;
label_0x2252a8: ;
label_0x2252c0: ;
label_0x225308: ;
label_0x225314: ;
label_0x2253e4: ;
label_0x2253e8: ;
label_0x2253ec: ;
label_0x2253f8: ;
label_0x225408: ;
label_0x225424: ;
label_0x225434: ;
label_0x225488: ;
label_0x225494: ;
label_0x225514: ;
label_0x22552c: ;
label_0x2255ac: ;
label_0x2255b0: ;
label_0x2255c8: ;
label_0x225600: ;
    return (DYVal)DYVal();
}

// [0x225628..0x2256e0] // Refs: NSNotificationCenter, NSUserDefaults
DYVal hook_or_fn_0x225628(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9;
    r1 = DYMsg(arg0, @selector(length));
    if (!r1) goto label_0x2256d0;
    r2 = DYMsg(objc_getClass("NSUserDefaults"), @selector(standardUserDefaults));
    r3 = DYMsg(r2, @selector(objectForKey:), @"fansCheckin.accounts");
    r4 = hook_or_fn_0x227e98(r3, arg1, @"fansCheckin.accounts", arg3);
    r5 = DYMsg(r4, @selector(mutableCopy));
    r6 = DYMsg(r5, @selector(setObject:forKeyedSubscript:), arg1, arg0);
    r7 = hook_or_fn_0x191c70(@"fansCheckin.accounts", r5, arg1, arg0);
    r8 = DYMsg(objc_getClass("NSNotificationCenter"), @selector(defaultCenter));
    r9 = DYMsg(r8, @selector(postNotificationName:object:), @"DY778FansCheckinChanged", 0);
    return arg0;

label_0x2256d0: ;
    return (DYVal)DYVal();
}

// [0x2256e0..0x225838] // Refs: NSDate, UIApplication
DYVal hook_or_fn_0x2256e0(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12, r13, r14, r15;
    DYVal v30;
    r1 = hook_or_fn_0x2250fc(arg0[0x20], v30, arg2, arg3);
    if (!arg0[0x28]) goto label_0x225748;
    r2 = DYMsg(*(arg0 + 0x48), @selector(batch));
    if (r2 != arg0[0x28]) goto label_0x225808;
    r3 = DYMsg(arg0[0x28], @selector(current));
    if ((r3 & 1)) goto label_0x225760;
    goto label_0x225808;
    r4 = DYMsg(r1, @selector(objectForKeyedSubscript:), @"enabled");
    r5 = DYMsg(r4, @selector(boolValue));
    if (!r5) goto label_0x225808;

label_0x225760: ;
    r6 = hook_or_fn_0x227df0(r1, arg0[0x30]);
    if (!r6) goto label_0x225808;
    if (!*(arg0 + 0x48)) goto label_0x225808;
    r7 = DYMsg(*(arg0 + 0x48), @selector(epoch));
    if (r7 != arg0[0x50]) goto label_0x225808;
    r8 = DYMsg(*(arg0 + 0x48), @selector(owner));
    r9 = DYMsg(r8, @selector(isEqual:), arg0[0x38]);
    if (!r9) goto label_0x225804;
    r10 = hook_or_fn_0x211eb8(arg0[0x20], arg0[0x58], arg0[0x38]);
    if (!r10) goto label_0x225804;
    r11 = DYMsg(objc_getClass("NSDate"), @selector(date));
    r12 = hook_or_fn_0x229c48(r11, arg0[0x58], arg0[0x38]);
    r13 = DYMsg(r12, @selector(isEqual:), arg0[0x40]);
    if (!r13) goto label_0x225824;
    r14 = DYMsg(objc_getClass("UIApplication"), @selector(sharedApplication));
    r15 = DYMsg(r14, @selector(applicationState));
    goto label_0x225828;

label_0x225808: ;
    return 0;

label_0x225824: ;
    goto label_0x22580c;

label_0x225748: ;
label_0x225804: ;
label_0x22580c: ;
label_0x225828: ;
    return (DYVal)DYVal();
}

// [0x225838..0x225c10] // Refs: NSDate, NSDictionary, NSNumber, NSString
DYVal hook_or_fn_0x225838(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12, r13, r14, r15, r16;
    DYVal r17, r18, r19, r20, r21, r22, r23, r24, r25, r26, r27, r28, r29, r30, r31, r32;
    DYVal r33, r34, r35, r36, r37, r38, r39, r40, r41, r42;
    DYVal local_0x40, local_0x70, local_0xb0;
    DYVal stack_chk_guard, v0, v29, v30, v8;
    double d0 = 0.0;
    return (arg0[0x40][0x10])(arg0[0x40], arg1, arg2, v30);
    if (!arg0[0x40]) goto label_0x225bb8;
    r1 = DYMsg(arg1, @selector(isEqual:), @"success");
    if (!r1) goto label_0x2258b8;
    r2 = DYMsg(*(arg0 + 0x48), @selector(phase));
    r3 = DYMsg(r2, @selector(isEqual:), @"finished");
    goto label_0x2258bc;

label_0x2258b8: ;
    r4 = DYMsg(*(arg0 + 0x48), @selector(setOwner:), 0);
    r5 = DYMsg(*(arg0 + 0x48), @selector(setPhase:), 0);
    r6 = DYMsg(*(arg0 + 0x48), @selector(setJobBatch:), 0);
    r7 = hook_or_fn_0x2250fc(arg0[0x20], 0);
    r8 = DYMsg(r7, @selector(objectForKeyedSubscript:), @"results");
    r9 = DYMsg(r8, @selector(mutableCopy));
    r10 = DYMsg(objc_getClass("NSDictionary"), @selector(dictionaryWithObjects:forKeys:count:), (v29 - 0x78), (v29 - 0x90), 3);
    r11 = DYMsg(r10, @selector(mutableCopy));
    r12 = DYMsg(arg1, @selector(isEqual:), @"calendar_retry");
    if (!r12) goto label_0x2259ac;
    r13 = DYMsg(objc_getClass("NSDate"), @selector(date));
    r14 = DYMsg(r13, @selector(timeIntervalSince1970));
    r15 = DYMsg(objc_getClass("NSNumber"), @selector(numberWithDouble:), (d0 + 300));
    r16 = DYMsg(r11, @selector(setObject:forKeyedSubscript:), r15, @"retry_after");

label_0x2259ac: ;
    r17 = DYMsg(r9, @selector(setObject:forKeyedSubscript:), r11, arg0[0x30]);
    r18 = DYMsg(r7, @selector(setObject:forKeyedSubscript:), r9, @"results");
    r19 = hook_or_fn_0x225628(arg0[0x20], r7, r9, @"results");
    if (!arg0[0x38]) goto label_0x2259f0;
    if (!0) goto label_0x225aa0;
    r20 = DYMsg(arg0[0x38], @selector(signedCount));
    r21 = DYMsg(arg0[0x38], @selector(setSignedCount:), (r20 + 1));
    goto label_0x225b64;

label_0x2259f0: ;
    r22 = DYMsg(r7, @selector(objectForKeyedSubscript:), @"entries");
    r23 = DYMsg(r22, @selector(countByEnumeratingWithState:objects:count:), &local_0x70, &local_0xb0, 16);
    if (!r23) goto label_0x225a94;

label_0x225a34: ;
    if ((*DYVal(v8)) == (*DYVal(v8))) goto label_0x225a44;
    r24 = DYCallSDK(objc_enumerationMutation, r22);

label_0x225a44: ;
    r25 = DYMsg(v8[0], @selector(objectForKeyedSubscript:), @"uid");
    r26 = DYMsg(r25, @selector(isEqual:), arg0[0x30]);
    if (r26) goto label_0x225ac8;
    if ((0 + 1) < r23) goto label_0x225a38;
    r27 = DYMsg(r22, @selector(countByEnumeratingWithState:objects:count:), &local_0x70, &local_0xb0, 16);
    if (r27) goto label_0x225a34;

label_0x225a94: ;
    goto label_0x225af0;

label_0x225aa0: ;
    r28 = DYMsg(arg1, @selector(isEqual:), @"success");
    if (!r28) goto label_0x225bd0;
    r29 = DYMsg(arg0[0x38], @selector(alreadyCount));
    r30 = DYMsg(arg0[0x38], @selector(setAlreadyCount:), (r29 + 1));
    goto label_0x225b64;

label_0x225ac8: ;
    r31 = DYMsg(v8[0], @selector(objectForKeyedSubscript:), @"name");
    r32 = DYMsg(arg1, @selector(isEqual:), @"success");
    if (!r32) goto label_0x225b20;
    r33 = DYMsg(r31, @selector(stringByAppendingString:), @"粉丝团已签到");
    goto label_0x225b40;

label_0x225b20: ;
    r34 = DYMsg(objc_getClass("NSString"), @selector(stringWithFormat:), @"%@：%@");

label_0x225b40: ;
    r35 = hook_or_fn_0x192894(@"fansCheckin", v0, 0, 0);
    r36 = DYCallSDK(dispatch_time, 0, 0xb2d05e00, 0, 0);
    r37 = DYCallSDK(dispatch_after, r36, dispatch_main_q, &local_0x40, 0);
    if (stack_chk_guard != arg0[0x50]) goto label_0x225c0c;
    return arg1;

label_0x225bd0: ;
    r38 = DYMsg(arg1, @selector(isEqual:), @"skipped");
    if (!r38) goto label_0x225bf8;
    r39 = DYMsg(arg0[0x38], @selector(skippedCount));
    r40 = DYMsg(arg0[0x38], @selector(setSkippedCount:), (r39 + 1));
    goto label_0x225b64;

label_0x225bf8: ;
    r41 = DYMsg(arg0[0x38], @selector(unconfirmedCount));
    r42 = DYMsg(arg0[0x38], @selector(setUnconfirmedCount:), (r41 + 1));
    goto label_0x225b64;

label_0x225c0c: ;

label_0x2258bc: ;
label_0x225a38: ;
label_0x225af0: ;
label_0x225b64: ;
label_0x225bb8: ;
    return (DYVal)DYVal();
}

// [0x225c10..0x227260] // Refs: NSArray, NSCalendar, NSCharacterSet, NSDate
DYVal hook_or_fn_0x225c10(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12, r13, r14, r15, r16;
    DYVal r17, r18, r19, r20, r21, r22, r23, r24, r25, r26, r27, r28, r29, r30, r31, r32;
    DYVal r33, r34, r35, r36, r37, r38, r39, r40, r41, r42, r43, r44, r45, r46, r48, r49;
    DYVal r50, r51, r52, r53, r55, r56, r57, r58, r59, r60, r61, r62, r63, r64, r65, r66;
    DYVal r67, r68, r69, r70, r71, r72, r73, r74, r75, r76, r77, r78, r79, r80, r81, r82;
    DYVal r83, r84, r85, r86, r87, r88, r89, r90, r91, r92, r93, r94, r95, r96, r97, r98;
    DYVal r99, r100, r101, r102, r103, r104, r105, r106, r107, r108, r109, r110, r111, r112, r113, r114;
    DYVal r115, r116, r117, r118, r119, r120, r121, r122, r125, r126, r127, r128, r129, r130, r131, r132;
    DYVal r133, r134, r135, r136, r137, r138, r139, r140, r141, r142, r144, r145, r146, r147, r148, r149;
    DYVal r150, r151, r152, r153, r154, r155, r156, r157, r158, r159, r160, r161, r162, r163, r164, r165;
    DYVal r166, r167, r168, r169, r170, r171, r172, r173, r174, r175, r176, r177, r178, r179, r180, r181;
    DYVal r182, r183, r184, r185, r186, r187, r188, tmp47, tmp54, tmp123, tmp124, tmp143;
    DYVal local_0x138, local_0x180, local_0x1c0, local_0x200, local_0x240, local_0x280, local_0x2c0, local_0x300, local_0x380, local_0x400, local_0x420, local_0x4a0;
    DYVal local_0x4b0, local_0x530;
    DYVal stack_chk_guard, v2, v29, v30, v8, v9;
    return (arg0[0x58][0x10])(arg0[0x58], arg1, arg2, v30);
    if (!arg0[0x58]) goto label_0x225ee0;
    r1 = DYMsg(*(arg0 + 0x68), @selector(phase));
    r2 = DYMsg(r1, @selector(isEqual:), @"calendar");
    if (!r2) goto label_0x225ee0;
    r3 = DYMsg(*(arg0 + 0x68), @selector(setPhase:), @"verified");
    if (!arg2) goto label_0x225c98;
    goto label_0x225e70;

label_0x225c98: ;
    r4 = hook_or_fn_0x22a318(arg1);
    r5 = hook_or_fn_0x22b944(r4);
    r6 = hook_or_fn_0x22bb20(*(arg0 + 0x68));
    if (!r1) goto label_0x225e50;
    if (!r6) goto label_0x225e50;
    r7 = hook_or_fn_0x22b9d0(r4);
    if (!r7) goto label_0x225e50;
    r8 = hook_or_fn_0x22bac0(r5);
    if (!r8) goto label_0x225d1c;
    r9 = hook_or_fn_0x22b9d0(r5);
    if ((r9 & 1)) goto label_0x225d20;
    goto label_0x225e54;
    r10 = DYMsg(r5, @selector(objectForKeyedSubscript:), @"businessId");
    if (!r10) goto label_0x225d6c;
    r11 = DYMsg(r5, @selector(objectForKeyedSubscript:), @"businessId");
    r12 = hook_or_fn_0x22bb20(r11, @"businessId");
    r13 = DYMsg(r12, @selector(isEqual:), *(arg0 + 0x68));
    if (r13) goto label_0x225d6c;
    goto label_0x225e48;

label_0x225d6c: ;
    r14 = DYMsg(r5, @selector(objectForKeyedSubscript:), @"businessType");
    if (!r14) goto label_0x225de8;
    r15 = DYMsg(r5, @selector(objectForKeyedSubscript:), @"businessType");
    r16 = hook_or_fn_0x22a150(r15, @"businessType");
    r17 = DYMsg(r16, @selector(isEqual:), @"4");
    if (!r10) goto label_0x225de0;

label_0x225de0: ;
    if ((r17 & 1)) goto label_0x225dfc;
    goto label_0x2261dc;

label_0x225de8: ;
    if (!r10) goto label_0x225dfc;
    r18 = DYMsg(r5, @selector(objectForKeyedSubscript:), @"business_id");
    if (!r18) goto label_0x22616c;
    r19 = DYMsg(r5, @selector(objectForKeyedSubscript:), @"business_id");
    r20 = hook_or_fn_0x22bb20(r19, @"business_id");
    r21 = DYMsg(r20, @selector(isEqual:), *(arg0 + 0x68));
    if (r21) goto label_0x22616c;

label_0x225e70: ;
    r22 = DYMsg(@{@"reason": @"calendar_unverified", @"state": @"unknown"}, @selector(objectForKeyedSubscript:), @"state");
    r23 = DYMsg(r22, @selector(isEqual:), @"already");
    if (!r23) goto label_0x225eac;
    goto label_0x225ed4;

label_0x225eac: ;
    r24 = DYMsg(r22, @selector(isEqual:), @"blocked");
    if (!r24) goto label_0x225efc;

label_0x225ed4: ;
    r25 = (v8)();
    if (stack_chk_guard != v8) goto label_0x226cd8;
    return arg1;

label_0x225efc: ;
    r26 = DYMsg(r22, @selector(isEqual:), @"eligible");
    if (!(r26 & 1)) goto label_0x225f80;
    r27 = hook_or_fn_0x2250fc(arg0[0x38], @"eligible");
    r28 = DYMsg(r27, @selector(objectForKeyedSubscript:), @"attempts");
    r29 = DYMsg(r28, @selector(objectForKeyedSubscript:), arg0[0x20]);
    r30 = DYMsg(r29, @selector(isEqual:), arg0[0x40]);
    if (!r30) goto label_0x225fe8;
    goto label_0x225ed4;

label_0x225f80: ;
    if (arg0[0x30]) goto label_0x225fc4;
    r31 = DYMsg(((arg2 == 0) ? DYVal(@"日历未返回可核验的当日状态" ) : DYVal(@"日历请求失败")), @selector(stringByAppendingString:), @"，5 分钟后在前台重试");

label_0x225fc4: ;
    r32 = (arg0[0x60][0x10])(arg0[0x60], @"calendar_retry", r31);
    if (arg0[0x30]) goto label_0x225fe0;
    goto label_0x225ed8;
    r33 = DYMsg(*(r31 + 0x68), @selector(setPhase:), @"queued");
    r34 = DYMsg(r31[0x48], @selector(objectForKeyedSubscript:), @"url");
    r35 = DYMsg(r31[0x48], @selector(objectForKeyedSubscript:), @"parameters");
    r36 = hook_or_fn_0x2f5878(r34, @"POST", r35, r30);
    goto label_0x225ed8;

label_0x22616c: ;
    r37 = DYMsg(r35, @selector(objectForKeyedSubscript:), @"business_type");
    if (!r37) goto label_0x2261e4;
    r38 = DYMsg(r35, @selector(objectForKeyedSubscript:), @"business_type");
    r39 = hook_or_fn_0x22a150(r38, @"business_type");
    r40 = DYMsg(r39, @selector(isEqual:), @"4");
    if (!@{@"reason": @"calendar_unverified", @"state": @"unknown"}) goto label_0x2261d8;

label_0x2261d8: ;
    if ((r40 & 1)) goto label_0x2261f8;
    goto label_0x226c5c;

label_0x2261e4: ;
    if (!@{@"reason": @"calendar_unverified", @"state": @"unknown"}) goto label_0x2261f8;

label_0x2261f8: ;
    r41 = hook_or_fn_0x229c48(r1);
    r42 = DYMsg(r5, @selector(objectForKeyedSubscript:), @"extra");
    r43 = hook_or_fn_0x22a1ac(r42, @"extra");
    r44 = DYMsg(r43, @selector(objectForKeyedSubscript:), @"now");
    if (!r44) goto label_0x2262f8;
    r45 = DYMsg(r43, @selector(objectForKeyedSubscript:), @"now");
    r46 = hook_or_fn_0x22c0fc(r45, @"now");
    tmp47 = ((r40 != 0x7ff0000000000000) ? ((v8 != 0) ? ((v8 >= 0) ? 0 : ((v9 - 1) < 4503599627370495)) : (0 + 1)) : (0 + 1));
    if ((((r40 <= 0x7ff0000000000000) ? tmp47 : (0 + 1)) & 1)) goto label_0x226320;
    r48 = DYMsg(objc_getClass("NSDate"), @selector(dateWithTimeIntervalSince1970:), @"now");
    r49 = hook_or_fn_0x229c48(r48, @"now");
    r50 = DYMsg(r49, @selector(isEqual:), r41);
    if (!r50) goto label_0x226320;

label_0x2262f8: ;
    r51 = DYMsg(r5, @selector(objectForKeyedSubscript:), @"query_end_date");
    if (!r51) goto label_0x226328;
    goto label_0x22634c;
    goto label_0x226c54;

label_0x226328: ;
    r52 = DYMsg(r5, @selector(objectForKeyedSubscript:), @"queryEndDate");
    if (!r52) goto label_0x2263cc;

label_0x22634c: ;
    r53 = hook_or_fn_0x22c0fc(r52);
    tmp54 = ((v8 != 0x7ff0000000000000) ? ((v8 != 0) ? ((v8 >= 0) ? 0 : ((v9 - 1) < 4503599627370495)) : (0 + 1)) : (0 + 1));
    if ((((v8 <= 0x7ff0000000000000) ? tmp54 : (0 + 1)) & 1)) goto label_0x2263bc;
    r55 = DYMsg(objc_getClass("NSDate"), @selector(dateWithTimeIntervalSince1970:), v2);
    r56 = hook_or_fn_0x229c48(r55);
    r57 = DYMsg(r56, @selector(compare:), @{@"reason": @"calendar_unverified", @"state": @"unknown"});
    if (r57 != 1) goto label_0x2263c4;
    goto label_0x226c50;

label_0x2263c4: ;
    goto label_0x2263d4;

label_0x2263cc: ;

label_0x2263d4: ;
    r58 = DYMsg(r5, @selector(objectForKeyedSubscript:), @"months");
    if (!r58) goto label_0x226400;
    goto label_0x226420;

label_0x226400: ;
    r59 = DYMsg(r5, @selector(objectForKeyedSubscript:), @"monthsArray");
    r60 = DYMsg(objc_getClass("NSArray"), @selector(class));
    r61 = DYCallSDK(objc_opt_isKindOfClass, r59, r60, @"monthsArray");
    if (!(r61 & 1)) goto label_0x226c4c;
    if (!r59) goto label_0x226c4c;
    r62 = DYMsg(r59, @selector(count));
    if (r62 > 24) goto label_0x226c4c;
    r63 = DYMsg(objc_getClass("NSCalendar"), @selector(currentCalendar));
    r64 = DYMsg(r63, @selector(components:fromDate:), 12, r1);
    r65 = DYMsg(r59, @selector(countByEnumeratingWithState:objects:count:), &local_0x2c0, (v29 - 0xf0), 16);
    if (!r65) goto label_0x22662c;

label_0x2264a8: ;

label_0x2264ac: ;
    if ((*DYVal(v8)) == (*DYVal(r65))) goto label_0x2264bc;
    r66 = DYCallSDK(objc_enumerationMutation, r59);

label_0x2264bc: ;
    r67 = DYMsg(objc_getClass("NSDictionary"), @selector(class));
    r68 = DYCallSDK(objc_opt_isKindOfClass, v8[0], r67);
    if (!(r68 & 1)) goto label_0x226624;
    r69 = DYMsg(v8[0], @selector(objectForKeyedSubscript:), @"year");
    r70 = hook_or_fn_0x22a150(r69, r67, @"year");
    r71 = DYMsg(r70, @selector(integerValue));
    r72 = DYMsg(v8[0], @selector(objectForKeyedSubscript:), @"year");
    if (!(r72 == 0)) goto label_0x226594;
    if (!1) goto label_0x226548;
    r73 = DYMsg(r64, @selector(year));
    goto label_0x226594;
    r74 = DYMsg(objc_getClass("NSCalendar"), @selector(currentCalendar));
    r75 = hook_or_fn_0x22c0fc(r74, r67, @"year");
    r76 = DYMsg(objc_getClass("NSDate"), @selector(dateWithTimeIntervalSince1970:), @"year");
    r77 = DYMsg(r74, @selector(component:fromDate:), 4, r76);
    r78 = DYMsg(r64, @selector(year));
    if (r77 != r78) goto label_0x2265f8;
    r79 = DYMsg(v8[0], @selector(objectForKeyedSubscript:), @"month");
    r80 = hook_or_fn_0x22a150(r79, r67, @"month", r76);
    r81 = DYMsg(r80, @selector(integerValue));
    r82 = DYMsg(r64, @selector(month));
    if (!(r81 == r82)) goto label_0x2265f8;
    if (0) goto label_0x226624;

label_0x2265f8: ;
    if ((0 + 1) < r65) goto label_0x2264ac;
    r83 = DYMsg(r59, @selector(countByEnumeratingWithState:objects:count:), &local_0x2c0, (v29 - 0xf0), 16);
    if (r83) goto label_0x2264a8;
    goto label_0x226630;

label_0x226624: ;
    goto label_0x226c38;

label_0x22662c: ;
    r84 = DYMsg(0, @selector(objectForKeyedSubscript:), @"month_signed_days");
    r85 = DYMsg(0, @selector(objectForKeyedSubscript:), @"days");
    if (!r85) goto label_0x22667c;
    goto label_0x2266a4;

label_0x22667c: ;
    r86 = DYMsg(0, @selector(objectForKeyedSubscript:), @"daysArray");
    r87 = DYMsg(0, @selector(objectForKeyedSubscript:), @"monthSignedDays");
    if (!r84) goto label_0x226708;
    if (!r87) goto label_0x226708;
    r88 = hook_or_fn_0x22a150(r84, @"monthSignedDays");
    r89 = hook_or_fn_0x22a150(r87, @"monthSignedDays");
    r90 = DYMsg(r88, @selector(isEqual:), r89);
    if (!r90) goto label_0x226760;

label_0x226708: ;
    if (!((r84 != 0) ? DYVal(r84 ) : DYVal(r87))) goto label_0x226750;
    r91 = DYMsg(kCFBooleanTrue, @selector(class));
    r92 = DYCallSDK(objc_opt_isKindOfClass, ((r84 != 0) ? DYVal(r84 ) : DYVal(r87)), r91);
    if (!(r92 & 1)) goto label_0x226768;
    goto label_0x226c28;

label_0x226750: ;
    if (!r86) goto label_0x2267a4;
    goto label_0x226800;
    goto label_0x226c30;

label_0x226768: ;
    r93 = hook_or_fn_0x22a150(((r84 != 0) ? DYVal(r84 ) : DYVal(r87)));
    r94 = DYMsg(r93, @selector(integerValue));
    r95 = DYMsg(r93, @selector(length));
    if (!r95) goto label_0x226798;
    r96 = DYMsg(r93, @selector(length));
    if (r96 <= 2) goto label_0x2267ac;

label_0x226798: ;
    goto label_0x2267ec;

label_0x2267a4: ;
    goto label_0x226968;

label_0x2267ac: ;
    r97 = DYMsg(objc_getClass("NSNumber"), @selector(numberWithInteger:), r94);
    r98 = DYMsg(r97, @selector(stringValue));
    r99 = DYMsg(r93, @selector(isEqual:), r98);
    if (!r99) goto label_0x226c08;
    if (!r86) goto label_0x226960;
    r100 = DYMsg(objc_getClass("NSNull"), @selector(null));
    if ((((r86 == r100) ? r86 : (0 + 1)) & 1)) goto label_0x226958;
    if (((r99 != 0) ? DYVal(r94 ) : DYVal(0))) goto label_0x226958;

label_0x226840: ;
    r101 = DYMsg(0, @selector(objectForKeyedSubscript:), @"year");
    r102 = hook_or_fn_0x22a150(r101, @"year");
    r103 = DYMsg(r64, @selector(year));
    r104 = DYMsg(objc_getClass("NSNumber"), @selector(numberWithInteger:), r103);
    r105 = DYMsg(r104, @selector(stringValue));
    r106 = DYMsg(r102, @selector(isEqual:), r105);
    if (!r106) goto label_0x22691c;
    r107 = DYMsg(0, @selector(objectForKeyedSubscript:), @"month");
    r108 = hook_or_fn_0x22a150(r107, @"month");
    r109 = DYMsg(r64, @selector(month));
    r110 = DYMsg(objc_getClass("NSNumber"), @selector(numberWithInteger:), r109);
    r111 = DYMsg(r110, @selector(stringValue));
    r112 = DYMsg(r108, @selector(isEqual:), r111);
    goto label_0x226920;

label_0x22691c: ;
    if (!1) goto label_0x226944;
    if ((0 & 1)) goto label_0x22694c;
    goto label_0x22696c;

label_0x226944: ;
    if (!0) goto label_0x22696c;

label_0x22694c: ;
    goto label_0x22696c;

label_0x226960: ;
    if (!0) goto label_0x226cd0;

label_0x226968: ;
    r113 = DYMsg(objc_getClass("NSArray"), @selector(class));
    r114 = DYCallSDK(objc_opt_isKindOfClass, 0, r113);
    if (!(r114 & 1)) goto label_0x226c08;
    r115 = DYMsg(0, @selector(count));
    if (r115 > 31) goto label_0x226c2c;
    r116 = DYMsg(objc_getClass("NSMutableSet"), @selector(new));
    r117 = DYMsg(0, @selector(countByEnumeratingWithState:objects:count:), &local_0x280, &local_0x530, 16);
    if (!r117) goto label_0x226c64;

label_0x2269e0: ;

label_0x2269e4: ;
    if ((*DYVal(v8)) == (*DYVal(r117))) goto label_0x2269f4;
    r118 = DYCallSDK(objc_enumerationMutation, 0);

label_0x2269f4: ;
    r119 = DYMsg(objc_getClass("NSDictionary"), @selector(class));
    r120 = DYCallSDK(objc_opt_isKindOfClass, v8[0], r119);
    if (!(r120 & 1)) goto label_0x226c10;
    r121 = DYMsg(v8[0], @selector(objectForKeyedSubscript:), @"date");
    r122 = hook_or_fn_0x22c0fc(r121, r119, @"date");
    tmp123 = ((@selector(iconOnlyMode) != 0) ? ((@selector(iconOnlyMode) >= 0) ? 0 : ((v9 - 1) < 4503599627370495)) : (0 + 1));
    tmp124 = ((@selector(iconOnlyMode) <= 0x7ff0000000000000) ? ((@selector(iconOnlyMode) != 0x7ff0000000000000) ? tmp123 : (0 + 1)) : (0 + 1));
    if ((tmp124 & 1)) goto label_0x226c10;
    r125 = DYMsg(v8[0], @selector(objectForKeyedSubscript:), @"type");
    r126 = hook_or_fn_0x22a150(r125, r119, @"type");
    r127 = DYMsg(@[@"0", @"1", @"2"], @selector(containsObject:), ((r126 == 0) ? DYVal(@"" ) : DYVal(r126)));
    if (!r127) goto label_0x226c10;
    r128 = DYMsg(objc_getClass("NSDate"), @selector(dateWithTimeIntervalSince1970:), ((r126 == 0) ? DYVal(@"" ) : DYVal(r126)));
    r129 = DYMsg(objc_getClass("NSCalendar"), @selector(currentCalendar));
    r130 = DYMsg(r129, @selector(components:fromDate:), 12, r128);
    r131 = hook_or_fn_0x229c48(r128, r119, 12, r128);
    r132 = DYMsg(r130, @selector(year));
    r133 = DYMsg(r64, @selector(year));
    if (r132 != r133) goto label_0x226b4c;
    r134 = DYMsg(r130, @selector(month));
    r135 = DYMsg(r64, @selector(month));
    if (r134 != r135) goto label_0x226b4c;
    r136 = DYMsg(r116, @selector(containsObject:), r131);
    if (!(r136 & 1)) goto label_0x226b74;

label_0x226b4c: ;
    if (!0) goto label_0x226c10;
    if ((0 + 1) < r117) goto label_0x2269e4;
    goto label_0x226bec;

label_0x226b74: ;
    r137 = DYMsg(r116, @selector(addObject:), r131);
    r138 = DYMsg(v8[0], @selector(objectForKeyedSubscript:), @"type");
    r139 = hook_or_fn_0x22a150(r138, @"type");
    r140 = DYMsg(r139, @selector(integerValue));
    if (!(r140 > 0)) goto label_0x226be4;
    r141 = DYMsg(r131, @selector(isEqual:), r41);

label_0x226be4: ;
    goto label_0x226b50;

label_0x226bec: ;
    r142 = DYMsg(0, @selector(countByEnumeratingWithState:objects:count:), &local_0x280, &local_0x530, 16);
    if (r142) goto label_0x2269e0;
    goto label_0x226c6c;
    goto label_0x226c2c;

label_0x226c10: ;

label_0x226c28: ;

label_0x226c2c: ;

label_0x226c5c: ;
    goto label_0x225e58;

label_0x226c64: ;
    tmp143 = ((0 != 0) ? DYVal(@{@"reason") : DYVal(@"calendar_unverified", @"state": @"unknown"} : @{@"reason": @"calendar_today_signed", @"state": @"already"}));
    if (((0 != 0) & 1)) goto label_0x226c20;
    r144 = DYMsg(r5, @selector(objectForKeyedSubscript:), @"biz_extra");
    if (!r144) goto label_0x226cdc;
    goto label_0x226d04;

label_0x226cd0: ;
    goto label_0x226840;

label_0x226cd8: ;

label_0x226cdc: ;
    r145 = DYMsg(r5, @selector(objectForKeyedSubscript:), @"bizExtra");
    r146 = DYMsg(objc_getClass("NSString"), @selector(class));
    r147 = DYCallSDK(objc_opt_isKindOfClass, r145, r146, @"bizExtra");
    if (!(r147 & 1)) goto label_0x226d9c;
    r148 = DYMsg(objc_getClass("NSCharacterSet"), @selector(whitespaceAndNewlineCharacterSet));
    r149 = DYMsg(r145, @selector(stringByTrimmingCharactersInSet:), r148);
    r150 = DYMsg(r149, @selector(length));
    if (r150 > 0x40000) goto label_0x22722c;
    r151 = DYMsg(r149, @selector(length));
    if (!r151) goto label_0x226db0;
    r152 = DYMsg(r149, @selector(dataUsingEncoding:), 4);
    r153 = DYMsg(objc_getClass("NSJSONSerialization"), @selector(JSONObjectWithData:options:error:), r152, 0, 0);
    goto label_0x226db8;

label_0x226d9c: ;
    if (r145) goto label_0x226de0;
    goto label_0x226df4;

label_0x226db0: ;

label_0x226db8: ;
    if (((r151 == 0) & 1)) goto label_0x226dd4;

label_0x226dd4: ;
    if (!NSDictionary0__struct) goto label_0x227228;
    r154 = DYMsg(objc_getClass("NSDictionary"), @selector(class));
    r155 = DYCallSDK(objc_opt_isKindOfClass, NSDictionary0__struct, r154);
    if (!(r155 & 1)) goto label_0x226c18;
    r156 = DYMsg(objc_getClass("NSArray"), @selector(arrayWithObjects:count:), &local_0x4a0, 2);
    r157 = DYMsg(r156, @selector(countByEnumeratingWithState:objects:count:), &local_0x240, &local_0x4b0, 16);
    if (!r157) goto label_0x22721c;

label_0x226e48: ;

label_0x226e4c: ;
    if ((*DYVal(v8)) == (*DYVal(r157))) goto label_0x226e5c;
    r158 = DYCallSDK(objc_enumerationMutation, r156);

label_0x226e5c: ;
    r159 = DYMsg(v8[0], @selector(objectForKeyedSubscript:), @"clubCheckInTask");
    if (r159) goto label_0x226ea8;
    r160 = DYMsg(v8[0], @selector(objectForKeyedSubscript:), @"club_check_in_task");

label_0x226ea8: ;
    r161 = hook_or_fn_0x22a1ac();
    if (!(r159 == 0)) goto label_0x226ec8;
    r162 = DYMsg(r161, @selector(objectForKeyedSubscript:), @"guidance");
    r163 = hook_or_fn_0x22a1ac(r162, @"guidance");
    r164 = DYMsg(r163, @selector(objectForKeyedSubscript:), @"userCheckInInfo");
    if (r164) goto label_0x226f3c;
    r165 = DYMsg(r163, @selector(objectForKeyedSubscript:), @"user_check_in_info");

label_0x226f3c: ;
    r166 = hook_or_fn_0x22a1ac();
    if (!(r164 == 0)) goto label_0x226f5c;
    r167 = DYMsg(objc_getClass("NSArray"), @selector(arrayWithObjects:count:), &local_0x400, 4);
    r168 = DYMsg(r167, @selector(countByEnumeratingWithState:objects:count:), &local_0x200, &local_0x420, 16);
    if (!r168) goto label_0x2271a4;

label_0x226fb8: ;

label_0x226fbc: ;
    if ((*DYVal(v8)) == (*DYVal(r168))) goto label_0x226fcc;
    r169 = DYCallSDK(objc_enumerationMutation, r167);

label_0x226fcc: ;
    r170 = DYMsg(v8[0], @selector(objectForKeyedSubscript:), @"hasCheckedIn");
    r171 = hook_or_fn_0x22bef0(r170, @"hasCheckedIn");
    if (r171) goto label_0x2271cc;
    r172 = DYMsg(v8[0], @selector(objectForKeyedSubscript:), @"has_checked_in");
    r173 = hook_or_fn_0x22bef0(r172, @"has_checked_in");
    if ((r173 & 1)) goto label_0x2271d0;
    r174 = DYMsg(@[@"disable_today_sign", @"disableTodaySign", @"need_gift", @"needGift", @"require_gift", @"requireGift", @"requires_gift", @"requiresGift", @"onTodayGiftCheckIn", @"on_today_gift_check_in"], @selector(countByEnumeratingWithState:objects:count:), &local_0x1c0, &local_0x380, 16);
    if (!r174) goto label_0x2270d4;

label_0x227048: ;

label_0x22704c: ;
    if ((*DYVal(v8)) == (*DYVal(v8))) goto label_0x227064;
    r175 = DYCallSDK(objc_enumerationMutation, @[@"disable_today_sign", @"disableTodaySign", @"need_gift", @"needGift", @"require_gift", @"requireGift", @"requires_gift", @"requiresGift", @"onTodayGiftCheckIn", @"on_today_gift_check_in"]);

label_0x227064: ;
    r176 = DYMsg(v8[0], @selector(objectForKeyedSubscript:), v8[0]);
    if (!r176) goto label_0x2270b0;
    r177 = DYMsg(v8[0], @selector(objectForKeyedSubscript:), v8[0]);
    r178 = DYMsg(@[@(9007199261256542), @"0", @"false"], @selector(containsObject:), r177);
    if (!r178) goto label_0x2271ac;
    if ((0 + 1) < r174) goto label_0x22704c;
    r179 = DYMsg(@[@"disable_today_sign", @"disableTodaySign", @"need_gift", @"needGift", @"require_gift", @"requireGift", @"requires_gift", @"requiresGift", @"onTodayGiftCheckIn", @"on_today_gift_check_in"], @selector(countByEnumeratingWithState:objects:count:), &local_0x1c0, &local_0x380, 16);
    if (r179) goto label_0x227048;
    r180 = DYMsg(@[@"can_check_in", @"canCheckIn", @"can_sign_today", @"canSignToday"], @selector(countByEnumeratingWithState:objects:count:), &local_0x180, &local_0x300, 16);
    if (!r180) goto label_0x227178;

label_0x2270f8: ;

label_0x2270fc: ;
    if ((*DYVal(v8)) == (*DYVal(v8))) goto label_0x227114;
    r181 = DYCallSDK(objc_enumerationMutation, @[@"can_check_in", @"canCheckIn", @"can_sign_today", @"canSignToday"]);

label_0x227114: ;
    r182 = DYMsg(v8[0], @selector(objectForKeyedSubscript:), v8[0]);
    if (!r182) goto label_0x227154;
    r183 = DYMsg(v8[0], @selector(objectForKeyedSubscript:), v8[0]);
    r184 = hook_or_fn_0x22bef0(r183, v8[0]);
    if (!r184) goto label_0x2271bc;
    if ((0 + 1) < r180) goto label_0x2270fc;
    r185 = DYMsg(@[@"can_check_in", @"canCheckIn", @"can_sign_today", @"canSignToday"], @selector(countByEnumeratingWithState:objects:count:), &local_0x180, &local_0x300, 16);
    if (r185) goto label_0x2270f8;

label_0x227178: ;
    if ((v9 + 1) < v8) goto label_0x226fbc;
    r186 = DYMsg(r167, @selector(countByEnumeratingWithState:objects:count:), &local_0x200, &local_0x420, 16);
    if (r186) goto label_0x226fb8;

label_0x2271a4: ;
    goto label_0x2271dc;

label_0x2271ac: ;
    goto label_0x2271dc;

label_0x2271bc: ;
    goto label_0x2271dc;

label_0x2271d0: ;
    if (!0) goto label_0x227230;
    if ((0 + 1) < r157) goto label_0x226e4c;
    r187 = DYMsg(r156, @selector(countByEnumeratingWithState:objects:count:), &local_0x240, &local_0x4b0, 16);
    if (r187) goto label_0x226e48;

label_0x22721c: ;
    goto label_0x227230;

label_0x227228: ;
    goto label_0x226c1c;
    goto label_0x22724c;

label_0x22724c: ;
    goto label_0x22725c;
    r188 = __Unwind_Resume((&local_0x138 + 0x40));

label_0x225d1c: ;
label_0x225d20: ;
label_0x225dfc: ;
label_0x225e48: ;
label_0x225e50: ;
label_0x225e54: ;
label_0x225e58: ;
label_0x225ed8: ;
label_0x225ee0: ;
label_0x225fe0: ;
label_0x225fe8: ;
label_0x2261dc: ;
label_0x226320: ;
label_0x2263bc: ;
label_0x226420: ;
label_0x226548: ;
label_0x226594: ;
label_0x226630: ;
label_0x2266a4: ;
label_0x226760: ;
label_0x2267ec: ;
label_0x226800: ;
label_0x226920: ;
label_0x226958: ;
label_0x22696c: ;
label_0x226b50: ;
label_0x226c08: ;
label_0x226c18: ;
label_0x226c1c: ;
label_0x226c20: ;
label_0x226c30: ;
label_0x226c38: ;
label_0x226c4c: ;
label_0x226c50: ;
label_0x226c54: ;
label_0x226c6c: ;
label_0x226d04: ;
label_0x226de0: ;
label_0x226df4: ;
label_0x226ec8: ;
label_0x226f5c: ;
label_0x2270b0: ;
label_0x2270d4: ;
label_0x227154: ;
label_0x2271cc: ;
label_0x2271dc: ;
label_0x22722c: ;
label_0x227230: ;
label_0x22725c: ;
    return (DYVal)DYVal();
}

#pragma mark - @implementation DY778FansCheckinRunner

@implementation DY778FansCheckinRunner

// [0x22380c..0x223900]
- (id)currentConfiguration {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8;
    DYVal local_0x0;
    DYVal stack_chk_guard, v30;
    r1 = hook_or_fn_0x21179c(v30);
    r2 = hook_or_fn_0x2250fc(r1);
    r3 = hook_or_fn_0x211e74(r2);
    r4 = DYMsg(objc_getClass("NSNumber"), @selector(numberWithUnsignedInteger:), r3);
    r5 = DYMsg(r2, @selector(objectForKeyedSubscript:), @"enabled");
    r6 = DYMsg(r2, @selector(objectForKeyedSubscript:), @"minutes");
    r7 = DYMsg(r2, @selector(objectForKeyedSubscript:), @"selected");
    r8 = DYMsg(objc_getClass("NSArray"), @selector(arrayWithObjects:count:), &local_0x0, 5);
    if (stack_chk_guard != stack_chk_guard) goto label_0x2238fc;
    return r8;

label_0x2238fc: ;
    return (id)DYVal();
}

// [0x223900..0x223954]
- (void)preferencesChanged {
    DYVal r1, r2, r3;
    r1 = DYMsg(self, @selector(configuration));
    r2 = DYMsg(self, @selector(currentConfiguration));
    r3 = DYMsg(r1, @selector(isEqual:), r2);
    if (!(r3 & 1)) goto label_0x223948;
    return;

label_0x223948: ;
    DYMsg(self, @selector(refresh));
    return;
}

// [0x223954..0x223c60]
- (void)cancel {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12, r13, r14, r15, r16;
    DYVal r17, r18, r19, r20, r21, r22, r23, r24, r25, r26, r27, r28, r29, r30, r31, r32;
    DYVal r33, r34, r35, r36, r37, r38;
    DYVal local_0x18, local_0x30;
    DYVal stack_chk_guard, v30;
    r1 = DYMsg(self, @selector(epoch));
    r2 = DYMsg(self, @selector(setEpoch:), (r1 + 1));
    r3 = DYMsg(self, @selector(owner));
    r4 = DYMsg(self, @selector(setOwner:), 0);
    if (!r3) goto label_0x223c20;
    r5 = DYMsg(objc_getClass("DY778RadarNetwork"), @selector(shared));
    r6 = DYMsg(r5, @selector(cancelOwner:), r3);
    r7 = DYMsg(self, @selector(jobAccount));
    r8 = hook_or_fn_0x2250fc(r7, v30, r3);
    r9 = DYMsg(r8, @selector(objectForKeyedSubscript:), @"results");
    r10 = DYMsg(r9, @selector(mutableCopy));
    r11 = DYMsg(self, @selector(jobAnchor));
    r12 = DYMsg(r10, @selector(objectForKeyedSubscript:), r11);
    r13 = DYMsg(r12, @selector(objectForKeyedSubscript:), @"day");
    r14 = DYMsg(self, @selector(jobDay));
    r15 = DYMsg(r13, @selector(isEqual:), r14);
    if (!r15) goto label_0x223bb0;
    r16 = DYMsg(self, @selector(jobAnchor));
    r17 = DYMsg(r10, @selector(objectForKeyedSubscript:), r16);
    r18 = DYMsg(r17, @selector(objectForKeyedSubscript:), @"state");
    r19 = DYMsg(r18, @selector(isEqual:), @"pending");
    if (!r19) goto label_0x223c18;
    r20 = DYMsg(r8, @selector(objectForKeyedSubscript:), @"attempts");
    r21 = DYMsg(self, @selector(jobAnchor));
    r22 = DYMsg(r20, @selector(objectForKeyedSubscript:), r21);
    r23 = DYMsg(self, @selector(jobDay));
    r24 = DYMsg(r22, @selector(isEqual:), r23);
    if (!r24) goto label_0x223bc4;
    r25 = DYMsg(self, @selector(jobDay));
    r26 = DYMsg(objc_getClass("NSDictionary"), @selector(dictionaryWithObjects:forKeys:count:), &local_0x30, &local_0x18, 3);
    r27 = DYMsg(self, @selector(jobAnchor));
    r28 = DYMsg(r10, @selector(setObject:forKeyedSubscript:), r26, r27);
    goto label_0x223be4;
    goto label_0x223c18;

label_0x223bc4: ;
    r29 = DYMsg(self, @selector(jobAnchor));
    r30 = DYMsg(r10, @selector(removeObjectForKey:), r29);
    r31 = DYMsg(r8, @selector(setObject:forKeyedSubscript:), r10, @"results");
    r32 = DYMsg(self, @selector(jobAccount));
    r33 = hook_or_fn_0x225628(r32, r8, r10, @"results");
    r34 = DYMsg(self, @selector(setJobAccount:), 0);
    r35 = DYMsg(self, @selector(setJobAnchor:), 0);
    r36 = DYMsg(self, @selector(setJobDay:), 0);
    r37 = DYMsg(self, @selector(setPhase:), 0);
    r38 = DYMsg(self, @selector(setJobBatch:), 0);
    if (stack_chk_guard != stack_chk_guard) goto label_0x223c5c;
    return;

label_0x223c5c: ;

label_0x223bb0: ;
label_0x223be4: ;
label_0x223c18: ;
label_0x223c20: ;
    return;
}

// [0x223c60..0x223d9c]
- (void)finishBatch:(id)finishBatch {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12, r13, r14, r15, r16;
    DYVal r17, r18;
    r1 = DYMsg(self, @selector(batch));
    if (!r1) goto label_0x223d8c;
    r2 = DYMsg(self, @selector(setBatch:), 0);
    r3 = DYMsg(r1, @selector(account));
    r4 = DYMsg(r1, @selector(generation));
    r5 = hook_or_fn_0x211eb8(r3, r4, 0);
    r6 = DYMsg(objc_getClass("NSNotificationCenter"), @selector(defaultCenter));
    r7 = DYMsg(r6, @selector(postNotificationName:object:), @"DY778FansCheckinChanged", 0);
    if (!r5) goto label_0x223d24;
    r8 = DYMsg(objc_getClass("UIApplication"), @selector(sharedApplication));
    r9 = DYMsg(r8, @selector(applicationState));
    if (r9) goto label_0x223d24;
    r10 = DYMsg(r1, @selector(signedCount));
    r11 = hook_or_fn_0x192894(@"fansCheckin", finishBatch, 0, (r10 != 0));

label_0x223d24: ;
    r12 = hook_or_fn_0x21179c();
    r13 = hook_or_fn_0x2250fc(r12);
    r14 = DYMsg(r13, @selector(objectForKeyedSubscript:), @"enabled");
    r15 = DYMsg(r14, @selector(boolValue));
    if ((r15 & 1)) goto label_0x223d8c;
    r16 = DYMsg(self, @selector(timer));
    r17 = DYMsg(r16, @selector(invalidate));
    r18 = DYMsg(self, @selector(setTimer:), 0);
    return;

label_0x223d8c: ;
    return;
}

// [0x223d9c..0x223de0]
- (void)inactive {
    DYVal r1, r2, r3, r4;
    r1 = DYMsg(self, @selector(timer));
    r2 = DYMsg(r1, @selector(invalidate));
    r3 = DYMsg(self, @selector(setTimer:), 0);
    r4 = DYMsg(self, @selector(cancel));
    DYMsg(self, @selector(finishBatch:), @"补签已暂停，请回到前台后重试");
    return;
}

// [0x223de0..0x223ec8]
- (void)scheduleTimer {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9;
    DYVal local_0x0, local_0x28;
    DYVal v0, v4;
    r1 = DYMsg(self, @selector(timer));
    if (r1) goto label_0x223eb0;
    *&local_0x28 = /* weak */ self;
    r2 = DYMsg(objc_getClass("NSTimer"), @selector(timerWithTimeInterval:repeats:block:), 1, &local_0x0, v4);
    r3 = DYMsg(self, @selector(setTimer:), r2);
    r4 = DYMsg(self, @selector(timer));
    r5 = DYMsg(r4, @selector(setTolerance:), r2);
    r6 = DYMsg(objc_getClass("NSRunLoop"), @selector(mainRunLoop));
    r7 = DYMsg(self, @selector(timer));
    r8 = DYMsg(r6, @selector(addTimer:forMode:), r7, DYVal(NSRunLoopCommonModes));

label_0x223eb0: ;
    return;
    goto label_0x223ebc;
    r9 = __Unwind_Resume(v0);

label_0x223ebc: ;
    return;
}

// [0x223ec8..0x223fb8]
- (void)refresh {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12, r13, r14, r15;
    r1 = DYMsg(self, @selector(currentConfiguration));
    r2 = DYMsg(self, @selector(setConfiguration:), r1);
    r3 = DYMsg(self, @selector(batch));
    if (!r3) goto label_0x223f20;
    DYMsg(self, @selector(tick));
    return;
    r4 = DYMsg(self, @selector(cancel));
    r5 = DYMsg(self, @selector(timer));
    r6 = DYMsg(r5, @selector(invalidate));
    r7 = DYMsg(self, @selector(setTimer:), 0);
    r8 = DYMsg(objc_getClass("UIApplication"), @selector(sharedApplication));
    r9 = DYMsg(r8, @selector(applicationState));
    if (!r9) goto label_0x223f64;
    return;

label_0x223f64: ;
    r10 = hook_or_fn_0x21179c();
    r11 = hook_or_fn_0x2250fc(r10);
    r12 = DYMsg(r11, @selector(objectForKeyedSubscript:), @"enabled");
    r13 = DYMsg(r12, @selector(boolValue));
    if (!r13) goto label_0x223fac;
    r14 = DYMsg(self, @selector(scheduleTimer));
    r15 = DYMsg(self, @selector(tick));

label_0x223fac: ;
    return;

label_0x223f20: ;
    return;
}

// [0x223fb8..0x224070]
- (void)loadBatchRoster:(id)loadBatchRoster {
    DYVal r1, r2, r3, r4, r5, r6;
    DYVal local_0x8;
    DYVal v29;
    r1 = DYMsg(loadBatchRoster, @selector(loadingRoster));
    if ((r1 & 1)) goto label_0x224050;
    r2 = DYMsg(loadBatchRoster, @selector(setLoadingRoster:), 1);
    *(v29 - 0x28) = /* weak */ self;
    r3 = DYMsg(loadBatchRoster, @selector(account));
    r4 = DYMsg(loadBatchRoster, @selector(generation));
    r5 = hook_or_fn_0x227f94(r3, r4, &local_0x8);
    return;
    goto label_0x224068;
    r6 = __Unwind_Resume((&local_0x8 + 0x28), r4, &local_0x8);

label_0x224050: ;
label_0x224068: ;
    return;
}

// [0x224070..0x224910]
- (void)tick {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12, r13, r14, r15, r16;
    DYVal r17, r18, r19, r20, r21, r22, r23, r24, r25, r26, r27, r28, r29, r30, r31, r32;
    DYVal r33, r34, r35, r36, r37, r38, r39, r40, r41, r42, r43, r44, r45, r46, r47, r48;
    DYVal r49, r50, r51, r52, r53, r54, r55, r56, r57, r58, r59, r60, r61, r62, r63, r64;
    DYVal r65, r66, r67, r68, r69, r70, r71, r72, r73, r74, r75, r76, r77, r78, r79, r80;
    DYVal r81, r82, r83, r84, r85, r86, r87, r88, r89, r90, r91, r92, r93, r94, r95, r96;
    DYVal r97, r98, r99, r100, r101, r102, r103, r104, r105, r106, r107, r108;
    DYVal local_0x70, local_0xb0, local_0xf0;
    DYVal stack_chk_guard, v29, v30, v8;
    double d8 = 0.0, d9 = 0.0;
    r1 = DYMsg(self, @selector(owner));
    if (!r1) goto label_0x224200;
    r2 = DYMsg(self, @selector(jobAccount));
    r3 = hook_or_fn_0x2250fc(r2, v30);
    r4 = DYMsg(self, @selector(jobAccount));
    r5 = DYMsg(self, @selector(jobGeneration));
    r6 = hook_or_fn_0x211eb8(r4, r5);
    if (!r6) goto label_0x2241d0;
    r7 = DYMsg(self, @selector(jobDay));
    r8 = DYMsg(objc_getClass("NSDate"), @selector(date));
    r9 = hook_or_fn_0x229c48(r8, r5);
    r10 = DYMsg(r7, @selector(isEqual:), r9);
    if (!r10) goto label_0x2241c4;
    r11 = DYMsg(self, @selector(jobBatch));
    if (!r11) goto label_0x2241a0;
    r12 = DYMsg(self, @selector(jobBatch));
    r13 = DYMsg(r12, @selector(current));
    if (!(r13 & 1)) goto label_0x2241b8;

label_0x22415c: ;
    r14 = DYMsg(self, @selector(jobAnchor));
    r15 = hook_or_fn_0x227df0(r3, r14);
    if (!(r15 & 1)) goto label_0x2241d4;
    goto label_0x2241fc;
    r16 = DYMsg(r3, @selector(objectForKeyedSubscript:), @"enabled");
    r17 = DYMsg(r16, @selector(boolValue));
    if (r17) goto label_0x22415c;

label_0x2241d4: ;
    r18 = DYMsg(self, @selector(jobBatch));
    r19 = DYMsg(r18, @selector(skippedCount));
    r20 = DYMsg(r18, @selector(setSkippedCount:), (r19 + 1));
    r21 = DYMsg(self, @selector(cancel));

label_0x224200: ;
    r22 = DYMsg(self, @selector(batch));
    if (!r22) goto label_0x224244;
    r23 = DYMsg(self, @selector(batch));
    r24 = DYMsg(r23, @selector(current));
    if ((r24 & 1)) goto label_0x224244;
    r25 = DYMsg(self, @selector(finishBatch:), @"补签已停止，请在当前账号和日期重新执行");

label_0x224244: ;
    r26 = DYMsg(self, @selector(owner));
    if (!r26) goto label_0x224274;
    if (stack_chk_guard != v8) goto label_0x22490c;
    return;
    r27 = DYMsg(objc_getClass("UIApplication"), @selector(sharedApplication));
    r28 = DYMsg(r27, @selector(applicationState));
    if (!r28) goto label_0x2242a4;
    if (stack_chk_guard != @selector(iconOnlyMode)) goto label_0x22490c;
    return;

label_0x2242a4: ;
    r29 = DYMsg(self, @selector(batch));
    if (!r29) goto label_0x2242c8;
    r30 = DYMsg(r29, @selector(rosterReady));
    if (!(r30 & 1)) goto label_0x2243c4;

label_0x2242c8: ;
    r31 = hook_or_fn_0x21179c();
    r32 = hook_or_fn_0x211e74(r31);
    r33 = DYMsg(r31, @selector(length));
    if (!r33) goto label_0x224904;
    r34 = DYMsg(objc_getClass("NSDate"), @selector(date));
    r35 = hook_or_fn_0x2250fc(r31);
    if (!r29) goto label_0x22442c;

label_0x224318: ;
    r36 = DYMsg(r29, @selector(remaining));
    r37 = DYMsg(r36, @selector(count));
    if (!r37) goto label_0x2243d0;
    if (0) goto label_0x2243d0;
    r38 = DYMsg(r29, @selector(remaining));
    r39 = DYMsg(r38, @selector(firstObject));
    r40 = DYMsg(r29, @selector(remaining));
    r41 = DYMsg(r40, @selector(removeObjectAtIndex:), 0);
    r42 = hook_or_fn_0x227df0(r35, r39, 0);
    if (!r42) goto label_0x2243a8;
    r43 = hook_or_fn_0x22bf8c(r39, r39, 0);
    if (!r43) goto label_0x2243a8;
    goto label_0x2243bc;

label_0x2243a8: ;
    r44 = DYMsg(r29, @selector(skippedCount));
    r45 = DYMsg(r29, @selector(setSkippedCount:), (r44 + 1));
    goto label_0x224318;
    r46 = DYMsg(self, @selector(loadBatchRoster:), r29);
    goto label_0x22425c;

label_0x2243d0: ;
    if (0) goto label_0x2248e4;
    r47 = DYMsg(r29, @selector(signedCount));
    r48 = DYMsg(r29, @selector(alreadyCount));
    r49 = DYMsg(r29, @selector(skippedCount));
    r50 = DYMsg(r29, @selector(unconfirmedCount));
    r51 = DYMsg(objc_getClass("NSString"), @selector(stringWithFormat:), @"补签完成 · 已补 %lu · 已签到 %lu · 跳过 %lu · 待核对 %lu");
    r52 = DYMsg(self, @selector(finishBatch:), r51);
    goto label_0x2248f8;
    r53 = DYMsg(r35, @selector(objectForKeyedSubscript:), @"enabled");
    r54 = DYMsg(r53, @selector(boolValue));
    if (!r54) goto label_0x224480;
    r55 = DYMsg(r35, @selector(objectForKeyedSubscript:), @"minutes");
    r56 = DYMsg(r55, @selector(integerValue));
    if (r56 <= 0x59f) goto label_0x224488;
    goto label_0x2248c4;
    r57 = DYMsg(objc_getClass("NSCalendar"), @selector(currentCalendar));
    r58 = DYMsg(r57, @selector(components:fromDate:), 96, r34);
    r59 = DYMsg(r58, @selector(hour));
    r60 = DYMsg(r58, @selector(minute));
    if (@selector(iconOnlyMode) >= NSArray0__struct) goto label_0x2244e4;
    goto label_0x2248bc;

label_0x2244e4: ;
    r61 = DYMsg(objc_getClass("NSMutableSet"), @selector(new));
    r62 = DYMsg(r35, @selector(objectForKeyedSubscript:), @"entries");
    r63 = DYMsg(r62, @selector(countByEnumeratingWithState:objects:count:), &local_0xb0, (v29 - 0xf0), 16);
    if (!r63) goto label_0x2245bc;

label_0x224530: ;

label_0x224534: ;
    if ((*DYVal(v8)) == @selector(iconOnlyMode)) goto label_0x224544;
    r64 = DYCallSDK(objc_enumerationMutation, r62);

label_0x224544: ;
    r65 = DYMsg(objc_getClass("NSDictionary"), @selector(class));
    r66 = DYCallSDK(objc_opt_isKindOfClass, v8[0], r65);
    if (!(r66 & 1)) goto label_0x2245a4;
    r67 = DYMsg(v8[0], @selector(objectForKeyedSubscript:), @"uid");
    r68 = hook_or_fn_0x22bb20(r67, r65, @"uid");
    if (!r68) goto label_0x2245a4;
    r69 = DYMsg(v8[0], @selector(objectForKeyedSubscript:), @"uid");
    r70 = DYMsg(r61, @selector(addObject:), r69);
    if ((0 + 1) < r63) goto label_0x224534;
    r71 = DYMsg(r62, @selector(countByEnumeratingWithState:objects:count:), &local_0xb0, (v29 - 0xf0), 16);
    if (r71) goto label_0x224530;
    r72 = hook_or_fn_0x229c48(r34, r65, &local_0xb0, (v29 - 0xf0));
    r73 = DYMsg(objc_getClass("NSMutableArray"), @selector(new));
    r74 = DYMsg(objc_getClass("NSMutableSet"), @selector(new));
    r75 = DYMsg(r35, @selector(objectForKeyedSubscript:), @"selected");
    r76 = DYMsg(r75, @selector(countByEnumeratingWithState:objects:count:), &local_0x70, &local_0xf0, 16);
    if (!r76) goto label_0x2248a0;

label_0x224620: ;

label_0x224624: ;
    if ((*DYVal(v8)) == @selector(iconOnlyMode)) goto label_0x224634;
    r77 = DYCallSDK(objc_enumerationMutation, r75);

label_0x224634: ;
    r78 = hook_or_fn_0x22bb20(v8[0]);
    if (!r78) goto label_0x224874;
    r79 = DYMsg(r61, @selector(containsObject:), v8[0]);
    if (!r79) goto label_0x224874;
    r80 = DYMsg(r74, @selector(containsObject:), v8[0]);
    if ((r80 & 1)) goto label_0x224878;
    r81 = DYMsg(r74, @selector(addObject:), v8[0]);
    r82 = DYMsg(r35, @selector(objectForKeyedSubscript:), @"results");
    r83 = DYMsg(r82, @selector(objectForKeyedSubscript:), v8[0]);
    r84 = DYMsg(objc_getClass("NSDictionary"), @selector(class));
    r85 = DYCallSDK(objc_opt_isKindOfClass, r83, r84, v8[0]);
    if (!(r85 & 1)) goto label_0x2246e0;
    r86 = DYMsg(r35, @selector(objectForKeyedSubscript:), @"results");
    r87 = DYMsg(r86, @selector(objectForKeyedSubscript:), v8[0]);
    r88 = DYMsg(r87, @selector(objectForKeyedSubscript:), @"day");
    r89 = DYMsg(r88, @selector(isEqual:), r72);
    if (!r89) goto label_0x22480c;
    r90 = DYMsg(r87, @selector(objectForKeyedSubscript:), @"state");
    r91 = DYMsg(r90, @selector(isEqual:), @"skipped");
    if (!(r91 & 1)) goto label_0x224770;
    r92 = DYMsg(r87, @selector(objectForKeyedSubscript:), @"message");
    r93 = DYMsg(r92, @selector(isEqual:), @"无法核验官方今日日历，今日未提交");
    if (!(r93 & 1)) goto label_0x224774;
    goto label_0x2247a8;
    r94 = DYMsg(r87, @selector(objectForKeyedSubscript:), @"state");
    r95 = DYMsg(@[@"success", @"skipped", @"unconfirmed"], @selector(containsObject:), ((r94 == 0) ? DYVal(@"" ) : DYVal(r94)));
    if ((r95 & 1)) goto label_0x224848;
    r96 = DYMsg(r87, @selector(objectForKeyedSubscript:), @"state");
    r97 = DYMsg(r96, @selector(isEqual:), @"calendar_retry");
    if (!(r97 & 1)) goto label_0x224808;
    r98 = DYMsg(r87, @selector(objectForKeyedSubscript:), @"retry_after");
    r99 = DYMsg(r98, @selector(doubleValue));
    r100 = DYMsg(r34, @selector(timeIntervalSince1970));
    if (d8 <= d9) goto label_0x22480c;
    goto label_0x22484c;

label_0x22480c: ;
    r101 = DYMsg(r35, @selector(objectForKeyedSubscript:), @"attempts");
    r102 = DYMsg(r101, @selector(objectForKeyedSubscript:), v8[0]);
    r103 = DYMsg(r102, @selector(isEqual:), r72);
    if (!(r103 & 1)) goto label_0x224854;

label_0x224848: ;

label_0x22484c: ;
    goto label_0x224870;

label_0x224854: ;
    r104 = DYMsg(r73, @selector(addObject:), v8[0]);
    r105 = DYMsg(r73, @selector(count));
    if (r105 >= 0x3e8) goto label_0x224894;

label_0x224870: ;
    if ((0 + 1) < r76) goto label_0x224624;
    r106 = DYMsg(r75, @selector(countByEnumeratingWithState:objects:count:), &local_0x70, &local_0xf0, 16);
    if (r106) goto label_0x224620;
    goto label_0x2248a0;

label_0x2248bc: ;
    r107 = DYMsg(r73, @selector(firstObject));
    if (!r107) goto label_0x2248fc;
    r108 = DYMsg(self, @selector(checkAnchor:account:generation:date:batch:), r107, (0 + 1), v8[0], r34, r29);
    goto label_0x22425c;

label_0x22490c: ;

label_0x2241a0: ;
label_0x2241b8: ;
label_0x2241c4: ;
label_0x2241d0: ;
label_0x2241fc: ;
label_0x22425c: ;
label_0x224274: ;
label_0x2243bc: ;
label_0x2243c4: ;
label_0x22442c: ;
label_0x224480: ;
label_0x224488: ;
label_0x2245a4: ;
label_0x2245bc: ;
label_0x2246e0: ;
label_0x224770: ;
label_0x224774: ;
label_0x2247a8: ;
label_0x224808: ;
label_0x224874: ;
label_0x224878: ;
label_0x224894: ;
label_0x2248a0: ;
label_0x2248c4: ;
label_0x2248e4: ;
label_0x2248f8: ;
label_0x2248fc: ;
label_0x224904: ;
    return;
}

// [0x224910..0x225024]
- (void)checkAnchor:(id)checkAnchor account:(id)account generation:(NSUInteger)generation date:(id)date batch:(id)batch {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12, r13, r14, r15, r16;
    DYVal r17, r18, r19, r20, r21, r22, r23, r24, r25, r26, r27, r28, r29, r30, r31, r32;
    DYVal r33, r34, r35, r36, r37, r38, r39, r40, r41, r42, r43, r44, r45;
    DYVal local_0x100;
    DYVal stack_chk_guard, v29, v30;
    r1 = hook_or_fn_0x22bf8c(checkAnchor, v30, checkAnchor, account);
    r2 = hook_or_fn_0x22bf8c(checkAnchor, v30, checkAnchor, account);
    if (!r2) goto label_0x224b3c;
    r3 = DYMsg(objc_getClass("NSDictionary"), @selector(class));
    r4 = DYCallSDK(objc_opt_isKindOfClass, r1, r3, checkAnchor, account);
    if (!(r4 & 1)) goto label_0x224b3c;
    r5 = DYMsg(r1, @selector(objectForKeyedSubscript:), @"version");
    r6 = DYMsg(r5, @selector(isEqual:), @(9007199261256542));
    if (!(r6 & 1)) goto label_0x224b38;
    r7 = DYMsg(r1, @selector(objectForKeyedSubscript:), @"anchor");
    r8 = DYMsg(r7, @selector(isEqual:), checkAnchor);
    if (!r8) goto label_0x224b34;
    r9 = DYMsg(r1, @selector(objectForKeyedSubscript:), @"url");
    r10 = DYMsg(r2, @selector(objectForKeyedSubscript:), @"url");
    r11 = DYMsg(r9, @selector(isEqual:), r10);
    if (!r11) goto label_0x224b18;
    r12 = DYMsg(r1, @selector(objectForKeyedSubscript:), @"method");
    r13 = DYMsg(r12, @selector(isEqual:), @"POST");
    if (!r13) goto label_0x224b24;
    r14 = DYMsg(r1, @selector(objectForKeyedSubscript:), @"parameters");
    r15 = DYMsg(r2, @selector(objectForKeyedSubscript:), @"parameters");
    r16 = DYMsg(r14, @selector(isEqual:), r15);
    if (!r16) goto label_0x224b3c;
    r17 = DYMsg(r2, @selector(objectForKeyedSubscript:), @"url");
    r18 = DYMsg(r2, @selector(objectForKeyedSubscript:), @"parameters");
    r19 = DYMsg(objc_getClass("NSDictionary"), @selector(dictionaryWithObjects:forKeys:count:), (v29 - 0x88), (v29 - 0xa0), 3);
    goto label_0x224b40;
    goto label_0x224b30;

label_0x224b30: ;

label_0x224b3c: ;
    r20 = hook_or_fn_0x22bb20(checkAnchor);
    if (!date) goto label_0x224c04;
    if (!r20) goto label_0x224c04;
    r21 = DYMsg(objc_getClass("NSDictionary"), @selector(dictionaryWithObjects:forKeys:count:), (v29 - 0xb0), (v29 - 0xc0), 2);
    r22 = DYMsg(objc_getClass("NSDictionary"), @selector(dictionaryWithObjects:forKeys:count:), (v29 - 0x88), (v29 - 0xa0), 3);
    if (!0) goto label_0x224fc8;
    if (!r22) goto label_0x224fc8;
    r23 = hook_or_fn_0x229c48(date, (v29 - 0x88), (v29 - 0xa0));
    r24 = DYMsg(objc_getClass("NSUUID"), @selector(UUID));
    r25 = DYMsg(r24, @selector(UUIDString));
    r26 = DYMsg(@"fans-checkin.", @selector(stringByAppendingString:), r25);
    r27 = DYMsg(self, @selector(setOwner:), r26);
    r28 = DYMsg(self, @selector(setJobAccount:), account);
    r29 = DYMsg(self, @selector(setJobAnchor:), checkAnchor);
    r30 = DYMsg(self, @selector(setJobDay:), r23);
    r31 = DYMsg(self, @selector(setPhase:), @"calendar");
    r32 = DYMsg(self, @selector(epoch));
    r33 = DYMsg(self, @selector(setJobGeneration:), generation);
    r34 = DYMsg(self, @selector(setJobBatch:), batch);
    r35 = hook_or_fn_0x2250fc(account, batch, (v29 - 0xa0));
    r36 = DYMsg(r35, @selector(objectForKeyedSubscript:), @"results");
    r37 = DYMsg(r36, @selector(mutableCopy));
    r38 = DYMsg(objc_getClass("NSDictionary"), @selector(dictionaryWithObjects:forKeys:count:), (v29 - 0xd8), (v29 - 0xf0), 3);
    r39 = DYMsg(r37, @selector(setObject:forKeyedSubscript:), r38, checkAnchor);
    r40 = DYMsg(r38, @selector(setObject:forKeyedSubscript:), r38, @"results");
    r41 = hook_or_fn_0x225628(account, r35, r38, @"results");
    *(v29 - 0x88) = /* weak */ self;
    r42 = DYMsg(r22, @selector(objectForKeyedSubscript:), @"url");
    r43 = DYMsg(r22, @selector(objectForKeyedSubscript:), @"parameters");
    r44 = hook_or_fn_0x2f74fc(r42, r43, r26, &local_0x100);
    if (stack_chk_guard != &local_0x100) goto label_0x224ff4;
    return;

label_0x224ff4: ;
    goto label_0x225008;

label_0x225008: ;
    goto label_0x225020;
    r45 = __Unwind_Resume((v29 - 0x88));

label_0x224b18: ;
label_0x224b24: ;
label_0x224b34: ;
label_0x224b38: ;
label_0x224b40: ;
label_0x224c04: ;
label_0x224fc8: ;
label_0x225020: ;
    return;
}

// [0x225024..0x225028]
- (id)timer {
    return self->_timer;
}

// [0x225028..0x225044]
- (void)setTimer:(id)timer {
    self->_timer = timer;
    return;
}

// [0x225044..0x225048]
- (id)owner {
    return self->_owner;
}

// [0x225048..0x22504c]
- (void)setOwner:(id)owner {
    self->_owner = owner;
    return;
}

// [0x22504c..0x225050]
- (NSUInteger)epoch {
    return self->_epoch;
}

// [0x225050..0x225054]
- (void)setEpoch:(NSUInteger)epoch {
    self->_epoch = epoch;
    return;
}

// [0x225054..0x225058]
- (id)jobAccount {
    return self->_jobAccount;
}

// [0x225058..0x22505c]
- (void)setJobAccount:(id)jobAccount {
    self->_jobAccount = jobAccount;
    return;
}

// [0x22505c..0x225060]
- (id)jobAnchor {
    return self->_jobAnchor;
}

// [0x225060..0x225064]
- (void)setJobAnchor:(id)jobAnchor {
    self->_jobAnchor = jobAnchor;
    return;
}

// [0x225064..0x225068]
- (id)jobDay {
    return self->_jobDay;
}

// [0x225068..0x22506c]
- (void)setJobDay:(id)jobDay {
    self->_jobDay = jobDay;
    return;
}

// [0x22506c..0x225070]
- (id)phase {
    return self->_phase;
}

// [0x225070..0x225074]
- (void)setPhase:(id)phase {
    self->_phase = phase;
    return;
}

// [0x225074..0x225078]
- (NSUInteger)jobGeneration {
    return self->_jobGeneration;
}

// [0x225078..0x22507c]
- (void)setJobGeneration:(NSUInteger)jobGeneration {
    self->_jobGeneration = jobGeneration;
    return;
}

// [0x22507c..0x225080]
- (id)batch {
    return self->_batch;
}

// [0x225080..0x22509c]
- (void)setBatch:(id)batch {
    self->_batch = batch;
    return;
}

// [0x22509c..0x2250a0]
- (id)jobBatch {
    return self->_jobBatch;
}

// [0x2250a0..0x2250bc]
- (void)setJobBatch:(id)jobBatch {
    self->_jobBatch = jobBatch;
    return;
}

// [0x2250bc..0x2250c0]
- (id)configuration {
    return self->_configuration;
}

// [0x2250c0..0x2250c4]
- (void)setConfiguration:(id)configuration {
    self->_configuration = configuration;
    return;
}


@end
