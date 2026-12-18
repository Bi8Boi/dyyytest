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
    r1 = NSUserDefaults.standardUserDefaults;
    r2 = [(id)r1 objectForKey:@"fansCheckin.accounts"];
    r3 = hook_or_fn_0x227e98(r2, v30, @"fansCheckin.accounts", arg3);
    r4 = [(id)r3 objectForKeyedSubscript:((arg0 == 0) ? @"" : arg0)];
    r5 = hook_or_fn_0x227e98(r4, v30, ((arg0 == 0) ? @"" : arg0), arg3);
    r6 = [(id)r5 mutableCopy];
    r7 = [@[@"templates", @"results", @"attempts", @"contexts"] countByEnumeratingWithState:&local_0xe0 objects:(v29 - 0xe0) count:16];
    if (!r7) goto label_0x22522c;

label_0x2251c8: ;

label_0x2251cc: ;
    if ((*v8) == g_data_0x752ee8) goto label_0x2251dc;
    r8 = DY_SDK_CALL(objc_enumerationMutation, @[@"templates", @"results", @"attempts", @"contexts"]);

label_0x2251dc: ;
    r9 = [(id)r6 objectForKeyedSubscript:v8[0]];
    r10 = hook_or_fn_0x227e98(r9, v8[0]);
    r11 = [(id)r6 setObject:r10 forKeyedSubscript:v8[0]];
    if ((0 + 1) < r7) goto label_0x2251cc;
    r12 = [@[@"templates", @"results", @"attempts", @"contexts"] countByEnumeratingWithState:&local_0xe0 objects:(v29 - 0xe0) count:16];
    if (r12) goto label_0x2251c8;
    r13 = [@[@"entries", @"selected", @"hiddenMembers"] countByEnumeratingWithState:&local_0xa0 objects:&local_0x220 count:16];
    if (!r13) goto label_0x2252c0;

label_0x22525c: ;

label_0x225260: ;
    if ((*v8) == (*v8)) goto label_0x225270;
    r14 = DY_SDK_CALL(objc_enumerationMutation, @[@"entries", @"selected", @"hiddenMembers"]);

label_0x225270: ;
    r15 = [(id)r6 objectForKeyedSubscript:v8[0]];
    r16 = [NSArray class];
    r17 = DY_SDK_CALL(objc_opt_isKindOfClass, r15, r16, v8[0]);
    if ((r17 & 1)) goto label_0x2252a8;
    r18 = [(id)r6 setObject:NSArray0__struct forKeyedSubscript:v8[0]];
    if ((0 + 1) < r13) goto label_0x225260;
    r19 = [@[@"entries", @"selected", @"hiddenMembers"] countByEnumeratingWithState:&local_0xa0 objects:&local_0x220 count:16];
    if (r19) goto label_0x22525c;
    r20 = [NSMutableArray new];
    r21 = [(id)r6 objectForKeyedSubscript:@"entries"];
    r22 = [(id)r21 countByEnumeratingWithState:&local_0x60 objects:&local_0x1a0 count:16];
    if (!r22) goto label_0x225434;

label_0x225304: ;
    if ((*v8) == @selector(iconOnlyMode)) goto label_0x225314;
    r23 = DY_SDK_CALL(objc_enumerationMutation, r21);
    r24 = [NSDictionary class];
    r25 = DY_SDK_CALL(objc_opt_isKindOfClass, (*v8)[0], r24);
    if (!(r25 & 1)) goto label_0x2253ec;
    r26 = [(*v8)[0] objectForKeyedSubscript:@"uid"];
    r27 = [NSString class];
    r28 = DY_SDK_CALL(objc_opt_isKindOfClass, r26, r27, @"uid");
    if (!(r28 & 1)) goto label_0x2253e8;
    r29 = [(*v8)[0] objectForKeyedSubscript:@"name"];
    r30 = [NSString class];
    r31 = DY_SDK_CALL(objc_opt_isKindOfClass, r29, r30, @"name");
    if (!(r31 & 1)) goto label_0x2253e4;
    r32 = [(*v8)[0] objectForKeyedSubscript:@"uid"];
    r33 = [(id)r32 length];
    if (!r33) goto label_0x2253f8;
    r34 = [(*v8)[0] objectForKeyedSubscript:@"name"];
    r35 = [(id)r34 length];
    if (r35 hi 0x78) goto label_0x225408;
    r36 = [(id)r20 count];
    if (@selector(iconOnlyMode) hi 0x3e7) goto label_0x2253ec;
    r37 = [(id)r20 addObject:(*v8)[0]];
    goto label_0x2253ec;
    if ((0 + 1) < r22) goto label_0x225308;
    goto label_0x225424;
    goto label_0x22541c;

label_0x22541c: ;
    goto label_0x2253ec;
    r38 = [(id)r21 countByEnumeratingWithState:&local_0x60 objects:&local_0x1a0 count:16];
    if (r38) goto label_0x225304;
    r39 = [(id)r6 setObject:r20 forKeyedSubscript:@"entries"];
    r40 = [NSMutableDictionary new];
    r41 = [(id)r6 objectForKeyedSubscript:@"results"];
    r42 = [(id)r41 countByEnumeratingWithState:&local_0x20 objects:&local_0x120 count:16];
    if (!r42) goto label_0x22552c;

label_0x225484: ;
    if ((*v8) == @selector(iconOnlyMode)) goto label_0x225494;
    r43 = DY_SDK_CALL(objc_enumerationMutation, r41);
    r44 = [NSString class];
    r45 = DY_SDK_CALL(objc_opt_isKindOfClass, (*v8)[0], r44);
    if (!(r45 & 1)) goto label_0x225514;
    r46 = [(id)r6 objectForKeyedSubscript:@"results"];
    r47 = [(id)r46 objectForKeyedSubscript:(*v8)[0]];
    r48 = [NSDictionary class];
    r49 = DY_SDK_CALL(objc_opt_isKindOfClass, r47, r48, (*v8)[0]);
    if (!(r49 & 1)) goto label_0x225514;
    r50 = [(id)r6 objectForKeyedSubscript:@"results"];
    r51 = [(id)r50 objectForKeyedSubscript:(*v8)[0]];
    r52 = [(id)r40 setObject:r51 forKeyedSubscript:(*v8)[0]];
    if ((0 + 1) < r42) goto label_0x225488;
    r53 = [(id)r41 countByEnumeratingWithState:&local_0x20 objects:&local_0x120 count:16];
    if (r53) goto label_0x225484;
    r54 = [(id)r6 setObject:r40 forKeyedSubscript:@"results"];
    r55 = [(id)r6 objectForKeyedSubscript:@"minutes"];
    r56 = [NSNumber class];
    r57 = DY_SDK_CALL(objc_opt_isKindOfClass, r55, r56, @"minutes", @"results");
    if (!(r57 & 1)) goto label_0x2255b0;
    r58 = [(id)r6 objectForKeyedSubscript:@"minutes"];
    r59 = [(id)r58 integerValue];
    if (((r59 >> 63) & 1)) goto label_0x2255ac;
    r60 = [(id)r6 objectForKeyedSubscript:@"minutes"];
    r61 = [(id)r60 integerValue];
    if (r61 > 0x59f) goto label_0x2255b4;
    goto label_0x2255c8;

label_0x2255b4: ;
    r62 = [(id)r6 setObject:0x8015a0 forKeyedSubscript:@"minutes"];
    r63 = [(id)r6 objectForKeyedSubscript:@"enabled"];
    r64 = [NSNumber class];
    r65 = DY_SDK_CALL(objc_opt_isKindOfClass, r63, r64, @"enabled", @"minutes");
    if ((r65 & 1)) goto label_0x225600;
    r66 = [(id)r6 setObject:kCFBooleanFalse forKeyedSubscript:@"enabled"];
    if ((*stack_chk_guard) != v8) goto label_0x225624;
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
    r1 = [(id)arg0 length];
    if (!r1) goto label_0x2256d0;
    r2 = NSUserDefaults.standardUserDefaults;
    r3 = [(id)r2 objectForKey:@"fansCheckin.accounts"];
    r4 = hook_or_fn_0x227e98(r3, arg1, @"fansCheckin.accounts", arg3);
    r5 = [(id)r4 mutableCopy];
    r6 = [(id)r5 setObject:arg1 forKeyedSubscript:arg0];
    r7 = hook_or_fn_0x191c70(@"fansCheckin.accounts", r5, arg1, arg0);
    r8 = NSNotificationCenter.defaultCenter;
    r9 = [(id)r8 postNotificationName:@"DY778FansCheckinChanged" object:0];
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
    r2 = [(id)*(arg0 + 0x48) batch];
    if (r2 != arg0[0x28]) goto label_0x225808;
    r3 = [arg0[0x28] current];
    if ((r3 & 1)) goto label_0x225760;
    goto label_0x225808;
    r4 = [(id)r1 objectForKeyedSubscript:@"enabled"];
    r5 = [(id)r4 boolValue];
    if (!r5) goto label_0x225808;

label_0x225760: ;
    r6 = hook_or_fn_0x227df0(r1, arg0[0x30]);
    if (!r6) goto label_0x225808;
    if (!*(arg0 + 0x48)) goto label_0x225808;
    r7 = [(id)*(arg0 + 0x48) epoch];
    if (r7 != arg0[0x50]) goto label_0x225808;
    r8 = [(id)*(arg0 + 0x48) owner];
    r9 = [(id)r8 isEqual:arg0[0x38]];
    if (!r9) goto label_0x225804;
    r10 = hook_or_fn_0x211eb8(arg0[0x20], arg0[0x58], arg0[0x38]);
    if (!r10) goto label_0x225804;
    r11 = [NSDate date];
    r12 = hook_or_fn_0x229c48(r11, arg0[0x58], arg0[0x38]);
    r13 = [(id)r12 isEqual:arg0[0x40]];
    if (!r13) goto label_0x225824;
    r14 = UIApplication.sharedApplication;
    r15 = [(id)r14 applicationState];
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
    r1 = [(id)arg1 isEqual:@"success"];
    if (!r1) goto label_0x2258b8;
    r2 = [(id)*(arg0 + 0x48) phase];
    r3 = [(id)r2 isEqual:@"finished"];
    goto label_0x2258bc;

label_0x2258b8: ;
    r4 = [(id)*(arg0 + 0x48) setOwner:0];
    r5 = [(id)*(arg0 + 0x48) setPhase:0];
    r6 = [(id)*(arg0 + 0x48) setJobBatch:0];
    r7 = hook_or_fn_0x2250fc(arg0[0x20], 0);
    r8 = [(id)r7 objectForKeyedSubscript:@"results"];
    r9 = [(id)r8 mutableCopy];
    r10 = [NSDictionary dictionaryWithObjects:(v29 - 0x78) forKeys:(v29 - 0x90) count:3];
    r11 = [(id)r10 mutableCopy];
    r12 = [(id)arg1 isEqual:@"calendar_retry"];
    if (!r12) goto label_0x2259ac;
    r13 = [NSDate date];
    r14 = [(id)r13 timeIntervalSince1970];
    r15 = [NSNumber numberWithDouble:(d0 + 300)];
    r16 = [(id)r11 setObject:r15 forKeyedSubscript:@"retry_after"];

label_0x2259ac: ;
    r17 = [(id)r9 setObject:r11 forKeyedSubscript:arg0[0x30]];
    r18 = [(id)r7 setObject:r9 forKeyedSubscript:@"results"];
    r19 = hook_or_fn_0x225628(arg0[0x20], r7, r9, @"results");
    if (!arg0[0x38]) goto label_0x2259f0;
    if (!0) goto label_0x225aa0;
    r20 = [arg0[0x38] signedCount];
    r21 = [arg0[0x38] setSignedCount:(r20 + 1)];
    goto label_0x225b64;

label_0x2259f0: ;
    r22 = [(id)r7 objectForKeyedSubscript:@"entries"];
    r23 = [(id)r22 countByEnumeratingWithState:&local_0x70 objects:&local_0xb0 count:16];
    if (!r23) goto label_0x225a94;

label_0x225a34: ;
    if ((*v8) == (*v8)) goto label_0x225a44;
    r24 = DY_SDK_CALL(objc_enumerationMutation, r22);

label_0x225a44: ;
    r25 = [v8[0] objectForKeyedSubscript:@"uid"];
    r26 = [(id)r25 isEqual:arg0[0x30]];
    if (r26) goto label_0x225ac8;
    if ((0 + 1) < r23) goto label_0x225a38;
    r27 = [(id)r22 countByEnumeratingWithState:&local_0x70 objects:&local_0xb0 count:16];
    if (r27) goto label_0x225a34;

label_0x225a94: ;
    goto label_0x225af0;

label_0x225aa0: ;
    r28 = [(id)arg1 isEqual:@"success"];
    if (!r28) goto label_0x225bd0;
    r29 = [arg0[0x38] alreadyCount];
    r30 = [arg0[0x38] setAlreadyCount:(r29 + 1)];
    goto label_0x225b64;

label_0x225ac8: ;
    r31 = [v8[0] objectForKeyedSubscript:@"name"];
    r32 = [(id)arg1 isEqual:@"success"];
    if (!r32) goto label_0x225b20;
    r33 = [(id)r31 stringByAppendingString:@"粉丝团已签到"];
    goto label_0x225b40;

label_0x225b20: ;
    r34 = [NSString stringWithFormat:@"%@：%@"];

label_0x225b40: ;
    r35 = hook_or_fn_0x192894(@"fansCheckin", v0, 0, 0);
    r36 = DY_SDK_CALL(dispatch_time, 0, 0xb2d05e00, 0, 0);
    r37 = DY_SDK_CALL(dispatch_after, r36, dispatch_main_q, &local_0x40, 0);
    if ((*stack_chk_guard) != arg0[0x50]) goto label_0x225c0c;
    return arg1;

label_0x225bd0: ;
    r38 = [(id)arg1 isEqual:@"skipped"];
    if (!r38) goto label_0x225bf8;
    r39 = [arg0[0x38] skippedCount];
    r40 = [arg0[0x38] setSkippedCount:(r39 + 1)];
    goto label_0x225b64;

label_0x225bf8: ;
    r41 = [arg0[0x38] unconfirmedCount];
    r42 = [arg0[0x38] setUnconfirmedCount:(r41 + 1)];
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
    r1 = [(id)*(arg0 + 0x68) phase];
    r2 = [(id)r1 isEqual:@"calendar"];
    if (!r2) goto label_0x225ee0;
    r3 = [(id)*(arg0 + 0x68) setPhase:@"verified"];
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
    r10 = [(id)r5 objectForKeyedSubscript:@"businessId"];
    if (!r10) goto label_0x225d6c;
    r11 = [(id)r5 objectForKeyedSubscript:@"businessId"];
    r12 = hook_or_fn_0x22bb20(r11, @"businessId");
    r13 = [(id)r12 isEqual:*(arg0 + 0x68)];
    if (r13) goto label_0x225d6c;
    goto label_0x225e48;

label_0x225d6c: ;
    r14 = [(id)r5 objectForKeyedSubscript:@"businessType"];
    if (!r14) goto label_0x225de8;
    r15 = [(id)r5 objectForKeyedSubscript:@"businessType"];
    r16 = hook_or_fn_0x22a150(r15, @"businessType");
    r17 = [(id)r16 isEqual:@"4"];
    if (!r10) goto label_0x225de0;

label_0x225de0: ;
    if ((r17 & 1)) goto label_0x225dfc;
    goto label_0x2261dc;

label_0x225de8: ;
    if (!r10) goto label_0x225dfc;
    r18 = [(id)r5 objectForKeyedSubscript:@"business_id"];
    if (!r18) goto label_0x22616c;
    r19 = [(id)r5 objectForKeyedSubscript:@"business_id"];
    r20 = hook_or_fn_0x22bb20(r19, @"business_id");
    r21 = [(id)r20 isEqual:*(arg0 + 0x68)];
    if (r21) goto label_0x22616c;

label_0x225e70: ;
    r22 = [@{@"reason": @"calendar_unverified", @"state": @"unknown"} objectForKeyedSubscript:@"state"];
    r23 = [(id)r22 isEqual:@"already"];
    if (!r23) goto label_0x225eac;
    goto label_0x225ed4;

label_0x225eac: ;
    r24 = [(id)r22 isEqual:@"blocked"];
    if (!r24) goto label_0x225efc;

label_0x225ed4: ;
    r25 = (v8)();
    if ((*stack_chk_guard) != v8) goto label_0x226cd8;
    return arg1;

label_0x225efc: ;
    r26 = [(id)r22 isEqual:@"eligible"];
    if (!(r26 & 1)) goto label_0x225f80;
    r27 = hook_or_fn_0x2250fc(arg0[0x38], @"eligible");
    r28 = [(id)r27 objectForKeyedSubscript:@"attempts"];
    r29 = [(id)r28 objectForKeyedSubscript:arg0[0x20]];
    r30 = [(id)r29 isEqual:arg0[0x40]];
    if (!r30) goto label_0x225fe8;
    goto label_0x225ed4;

label_0x225f80: ;
    if (arg0[0x30]) goto label_0x225fc4;
    r31 = [((arg2 == 0) ? @"日历未返回可核验的当日状态" : @"日历请求失败") stringByAppendingString:@"，5 分钟后在前台重试"];

label_0x225fc4: ;
    r32 = (arg0[0x60][0x10])(arg0[0x60], @"calendar_retry", r31);
    if (arg0[0x30]) goto label_0x225fe0;
    goto label_0x225ed8;
    r33 = [(id)*(r31 + 0x68) setPhase:@"queued"];
    r34 = [r31[0x48] objectForKeyedSubscript:@"url"];
    r35 = [r31[0x48] objectForKeyedSubscript:@"parameters"];
    r36 = hook_or_fn_0x2f5878(r34, @"POST", r35, r30);
    goto label_0x225ed8;

label_0x22616c: ;
    r37 = [(id)r35 objectForKeyedSubscript:@"business_type"];
    if (!r37) goto label_0x2261e4;
    r38 = [(id)r35 objectForKeyedSubscript:@"business_type"];
    r39 = hook_or_fn_0x22a150(r38, @"business_type");
    r40 = [(id)r39 isEqual:@"4"];
    if (!@{@"reason": @"calendar_unverified", @"state": @"unknown"}) goto label_0x2261d8;

label_0x2261d8: ;
    if ((r40 & 1)) goto label_0x2261f8;
    goto label_0x226c5c;

label_0x2261e4: ;
    if (!@{@"reason": @"calendar_unverified", @"state": @"unknown"}) goto label_0x2261f8;

label_0x2261f8: ;
    r41 = hook_or_fn_0x229c48(r1);
    r42 = [(id)r5 objectForKeyedSubscript:@"extra"];
    r43 = hook_or_fn_0x22a1ac(r42, @"extra");
    r44 = [(id)r43 objectForKeyedSubscript:@"now"];
    if (!r44) goto label_0x2262f8;
    r45 = [(id)r43 objectForKeyedSubscript:@"now"];
    r46 = hook_or_fn_0x22c0fc(r45, @"now");
    tmp47 = ((r40 != 0x7ff0000000000000) ? ((v8 != 0) ? ((v8 >= 0) ? 0 : ((v9 - 1) < 4503599627370495)) : (0 + 1)) : (0 + 1));
    if ((((r40 <= 0x7ff0000000000000) ? tmp47 : (0 + 1)) & 1)) goto label_0x226320;
    r48 = [NSDate dateWithTimeIntervalSince1970:@"now"];
    r49 = hook_or_fn_0x229c48(r48, @"now");
    r50 = [(id)r49 isEqual:r41];
    if (!r50) goto label_0x226320;

label_0x2262f8: ;
    r51 = [(id)r5 objectForKeyedSubscript:@"query_end_date"];
    if (!r51) goto label_0x226328;
    goto label_0x22634c;
    goto label_0x226c54;

label_0x226328: ;
    r52 = [(id)r5 objectForKeyedSubscript:@"queryEndDate"];
    if (!r52) goto label_0x2263cc;

label_0x22634c: ;
    r53 = hook_or_fn_0x22c0fc(r52);
    tmp54 = ((v8 != 0x7ff0000000000000) ? ((v8 != 0) ? ((v8 >= 0) ? 0 : ((v9 - 1) < 4503599627370495)) : (0 + 1)) : (0 + 1));
    if ((((v8 <= 0x7ff0000000000000) ? tmp54 : (0 + 1)) & 1)) goto label_0x2263bc;
    r55 = [NSDate dateWithTimeIntervalSince1970:v2];
    r56 = hook_or_fn_0x229c48(r55);
    r57 = [(id)r56 compare:@{@"reason": @"calendar_unverified", @"state": @"unknown"}];
    if (r57 != 1) goto label_0x2263c4;
    goto label_0x226c50;

label_0x2263c4: ;
    goto label_0x2263d4;

label_0x2263cc: ;

label_0x2263d4: ;
    r58 = [(id)r5 objectForKeyedSubscript:@"months"];
    if (!r58) goto label_0x226400;
    goto label_0x226420;

label_0x226400: ;
    r59 = [(id)r5 objectForKeyedSubscript:@"monthsArray"];
    r60 = [NSArray class];
    r61 = DY_SDK_CALL(objc_opt_isKindOfClass, r59, r60, @"monthsArray");
    if (!(r61 & 1)) goto label_0x226c4c;
    if (!r59) goto label_0x226c4c;
    r62 = [(id)r59 count];
    if (r62 hi 24) goto label_0x226c4c;
    r63 = [NSCalendar currentCalendar];
    r64 = [(id)r63 components:12 fromDate:r1];
    r65 = [(id)r59 countByEnumeratingWithState:&local_0x2c0 objects:(v29 - 0xf0) count:16];
    if (!r65) goto label_0x22662c;

label_0x2264a8: ;

label_0x2264ac: ;
    if ((*v8) == (*r65)) goto label_0x2264bc;
    r66 = DY_SDK_CALL(objc_enumerationMutation, r59);

label_0x2264bc: ;
    r67 = [NSDictionary class];
    r68 = DY_SDK_CALL(objc_opt_isKindOfClass, v8[0], r67);
    if (!(r68 & 1)) goto label_0x226624;
    r69 = [v8[0] objectForKeyedSubscript:@"year"];
    r70 = hook_or_fn_0x22a150(r69, r67, @"year");
    r71 = [(id)r70 integerValue];
    r72 = [v8[0] objectForKeyedSubscript:@"year"];
    if (!(r72 == 0)) goto label_0x226594;
    if (!1) goto label_0x226548;
    r73 = [(id)r64 year];
    goto label_0x226594;
    r74 = [NSCalendar currentCalendar];
    r75 = hook_or_fn_0x22c0fc(r74, r67, @"year");
    r76 = [NSDate dateWithTimeIntervalSince1970:@"year"];
    r77 = [(id)r74 component:4 fromDate:r76];
    r78 = [(id)r64 year];
    if (r77 != r78) goto label_0x2265f8;
    r79 = [v8[0] objectForKeyedSubscript:@"month"];
    r80 = hook_or_fn_0x22a150(r79, r67, @"month", r76);
    r81 = [(id)r80 integerValue];
    r82 = [(id)r64 month];
    if (!(r81 == r82)) goto label_0x2265f8;
    if (0) goto label_0x226624;

label_0x2265f8: ;
    if ((0 + 1) < r65) goto label_0x2264ac;
    r83 = [(id)r59 countByEnumeratingWithState:&local_0x2c0 objects:(v29 - 0xf0) count:16];
    if (r83) goto label_0x2264a8;
    goto label_0x226630;

label_0x226624: ;
    goto label_0x226c38;

label_0x22662c: ;
    r84 = [0 objectForKeyedSubscript:@"month_signed_days"];
    r85 = [0 objectForKeyedSubscript:@"days"];
    if (!r85) goto label_0x22667c;
    goto label_0x2266a4;

label_0x22667c: ;
    r86 = [0 objectForKeyedSubscript:@"daysArray"];
    r87 = [0 objectForKeyedSubscript:@"monthSignedDays"];
    if (!r84) goto label_0x226708;
    if (!r87) goto label_0x226708;
    r88 = hook_or_fn_0x22a150(r84, @"monthSignedDays");
    r89 = hook_or_fn_0x22a150(r87, @"monthSignedDays");
    r90 = [(id)r88 isEqual:r89];
    if (!r90) goto label_0x226760;

label_0x226708: ;
    if (!((r84 != 0) ? r84 : r87)) goto label_0x226750;
    r91 = [kCFBooleanTrue class];
    r92 = DY_SDK_CALL(objc_opt_isKindOfClass, ((r84 != 0) ? r84 : r87), r91);
    if (!(r92 & 1)) goto label_0x226768;
    goto label_0x226c28;

label_0x226750: ;
    if (!r86) goto label_0x2267a4;
    goto label_0x226800;
    goto label_0x226c30;

label_0x226768: ;
    r93 = hook_or_fn_0x22a150(((r84 != 0) ? r84 : r87));
    r94 = [(id)r93 integerValue];
    r95 = [(id)r93 length];
    if (!r95) goto label_0x226798;
    r96 = [(id)r93 length];
    if (r96 ls 2) goto label_0x2267ac;

label_0x226798: ;
    goto label_0x2267ec;

label_0x2267a4: ;
    goto label_0x226968;

label_0x2267ac: ;
    r97 = [NSNumber numberWithInteger:r94];
    r98 = [(id)r97 stringValue];
    r99 = [(id)r93 isEqual:r98];
    if (!r99) goto label_0x226c08;
    if (!r86) goto label_0x226960;
    r100 = [NSNull null];
    if ((((r86 == r100) ? r86 : (0 + 1)) & 1)) goto label_0x226958;
    if (((r99 != 0) ? r94 : 0)) goto label_0x226958;

label_0x226840: ;
    r101 = [0 objectForKeyedSubscript:@"year"];
    r102 = hook_or_fn_0x22a150(r101, @"year");
    r103 = [(id)r64 year];
    r104 = [NSNumber numberWithInteger:r103];
    r105 = [(id)r104 stringValue];
    r106 = [(id)r102 isEqual:r105];
    if (!r106) goto label_0x22691c;
    r107 = [0 objectForKeyedSubscript:@"month"];
    r108 = hook_or_fn_0x22a150(r107, @"month");
    r109 = [(id)r64 month];
    r110 = [NSNumber numberWithInteger:r109];
    r111 = [(id)r110 stringValue];
    r112 = [(id)r108 isEqual:r111];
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
    r113 = [NSArray class];
    r114 = DY_SDK_CALL(objc_opt_isKindOfClass, 0, r113);
    if (!(r114 & 1)) goto label_0x226c08;
    r115 = [0 count];
    if (r115 hi 31) goto label_0x226c2c;
    r116 = [NSMutableSet new];
    r117 = [0 countByEnumeratingWithState:&local_0x280 objects:&local_0x530 count:16];
    if (!r117) goto label_0x226c64;

label_0x2269e0: ;

label_0x2269e4: ;
    if ((*v8) == (*r117)) goto label_0x2269f4;
    r118 = DY_SDK_CALL(objc_enumerationMutation, 0);

label_0x2269f4: ;
    r119 = [NSDictionary class];
    r120 = DY_SDK_CALL(objc_opt_isKindOfClass, v8[0], r119);
    if (!(r120 & 1)) goto label_0x226c10;
    r121 = [v8[0] objectForKeyedSubscript:@"date"];
    r122 = hook_or_fn_0x22c0fc(r121, r119, @"date");
    tmp123 = ((@selector(iconOnlyMode) != 0) ? ((@selector(iconOnlyMode) >= 0) ? 0 : ((v9 - 1) < 4503599627370495)) : (0 + 1));
    tmp124 = ((@selector(iconOnlyMode) <= 0x7ff0000000000000) ? ((@selector(iconOnlyMode) != 0x7ff0000000000000) ? tmp123 : (0 + 1)) : (0 + 1));
    if ((tmp124 & 1)) goto label_0x226c10;
    r125 = [v8[0] objectForKeyedSubscript:@"type"];
    r126 = hook_or_fn_0x22a150(r125, r119, @"type");
    r127 = [@[@"0", @"1", @"2"] containsObject:((r126 == 0) ? @"" : r126)];
    if (!r127) goto label_0x226c10;
    r128 = [NSDate dateWithTimeIntervalSince1970:((r126 == 0) ? @"" : r126)];
    r129 = [NSCalendar currentCalendar];
    r130 = [(id)r129 components:12 fromDate:r128];
    r131 = hook_or_fn_0x229c48(r128, r119, 12, r128);
    r132 = [(id)r130 year];
    r133 = [(id)r64 year];
    if (r132 != r133) goto label_0x226b4c;
    r134 = [(id)r130 month];
    r135 = [(id)r64 month];
    if (r134 != r135) goto label_0x226b4c;
    r136 = [(id)r116 containsObject:r131];
    if (!(r136 & 1)) goto label_0x226b74;

label_0x226b4c: ;
    if (!0) goto label_0x226c10;
    if ((0 + 1) < r117) goto label_0x2269e4;
    goto label_0x226bec;

label_0x226b74: ;
    r137 = [(id)r116 addObject:r131];
    r138 = [v8[0] objectForKeyedSubscript:@"type"];
    r139 = hook_or_fn_0x22a150(r138, @"type");
    r140 = [(id)r139 integerValue];
    if (!(r140 > 0)) goto label_0x226be4;
    r141 = [(id)r131 isEqual:r41];

label_0x226be4: ;
    goto label_0x226b50;

label_0x226bec: ;
    r142 = [0 countByEnumeratingWithState:&local_0x280 objects:&local_0x530 count:16];
    if (r142) goto label_0x2269e0;
    goto label_0x226c6c;
    goto label_0x226c2c;

label_0x226c10: ;

label_0x226c28: ;

label_0x226c2c: ;

label_0x226c5c: ;
    goto label_0x225e58;

label_0x226c64: ;
    tmp143 = ((0 != 0) ? @{@"reason": @"calendar_unverified", @"state": @"unknown"} : @{@"reason": @"calendar_today_signed", @"state": @"already"});
    if (((0 != 0) & 1)) goto label_0x226c20;
    r144 = [(id)r5 objectForKeyedSubscript:@"biz_extra"];
    if (!r144) goto label_0x226cdc;
    goto label_0x226d04;

label_0x226cd0: ;
    goto label_0x226840;

label_0x226cd8: ;

label_0x226cdc: ;
    r145 = [(id)r5 objectForKeyedSubscript:@"bizExtra"];
    r146 = [NSString class];
    r147 = DY_SDK_CALL(objc_opt_isKindOfClass, r145, r146, @"bizExtra");
    if (!(r147 & 1)) goto label_0x226d9c;
    r148 = [NSCharacterSet whitespaceAndNewlineCharacterSet];
    r149 = [(id)r145 stringByTrimmingCharactersInSet:r148];
    r150 = [(id)r149 length];
    if (r150 hi 0x40000) goto label_0x22722c;
    r151 = [(id)r149 length];
    if (!r151) goto label_0x226db0;
    r152 = [(id)r149 dataUsingEncoding:4];
    r153 = [NSJSONSerialization JSONObjectWithData:r152 options:0 error:0];
    goto label_0x226db8;

label_0x226d9c: ;
    if (r145) goto label_0x226de0;
    goto label_0x226df4;

label_0x226db0: ;

label_0x226db8: ;
    if (((r151 == 0) & 1)) goto label_0x226dd4;

label_0x226dd4: ;
    if (!NSDictionary0__struct) goto label_0x227228;
    r154 = [NSDictionary class];
    r155 = DY_SDK_CALL(objc_opt_isKindOfClass, NSDictionary0__struct, r154);
    if (!(r155 & 1)) goto label_0x226c18;
    r156 = [NSArray arrayWithObjects:&local_0x4a0 count:2];
    r157 = [(id)r156 countByEnumeratingWithState:&local_0x240 objects:&local_0x4b0 count:16];
    if (!r157) goto label_0x22721c;

label_0x226e48: ;

label_0x226e4c: ;
    if ((*v8) == (*r157)) goto label_0x226e5c;
    r158 = DY_SDK_CALL(objc_enumerationMutation, r156);

label_0x226e5c: ;
    r159 = [v8[0] objectForKeyedSubscript:@"clubCheckInTask"];
    if (r159) goto label_0x226ea8;
    r160 = [v8[0] objectForKeyedSubscript:@"club_check_in_task"];

label_0x226ea8: ;
    r161 = hook_or_fn_0x22a1ac();
    if (!(r159 == 0)) goto label_0x226ec8;
    r162 = [(id)r161 objectForKeyedSubscript:@"guidance"];
    r163 = hook_or_fn_0x22a1ac(r162, @"guidance");
    r164 = [(id)r163 objectForKeyedSubscript:@"userCheckInInfo"];
    if (r164) goto label_0x226f3c;
    r165 = [(id)r163 objectForKeyedSubscript:@"user_check_in_info"];

label_0x226f3c: ;
    r166 = hook_or_fn_0x22a1ac();
    if (!(r164 == 0)) goto label_0x226f5c;
    r167 = [NSArray arrayWithObjects:&local_0x400 count:4];
    r168 = [(id)r167 countByEnumeratingWithState:&local_0x200 objects:&local_0x420 count:16];
    if (!r168) goto label_0x2271a4;

label_0x226fb8: ;

label_0x226fbc: ;
    if ((*v8) == (*r168)) goto label_0x226fcc;
    r169 = DY_SDK_CALL(objc_enumerationMutation, r167);

label_0x226fcc: ;
    r170 = [v8[0] objectForKeyedSubscript:@"hasCheckedIn"];
    r171 = hook_or_fn_0x22bef0(r170, @"hasCheckedIn");
    if (r171) goto label_0x2271cc;
    r172 = [v8[0] objectForKeyedSubscript:@"has_checked_in"];
    r173 = hook_or_fn_0x22bef0(r172, @"has_checked_in");
    if ((r173 & 1)) goto label_0x2271d0;
    r174 = [@[@"disable_today_sign", @"disableTodaySign", @"need_gift", @"needGift", @"require_gift", @"requireGift", @"requires_gift", @"requiresGift", @"onTodayGiftCheckIn", @"on_today_gift_check_in"] countByEnumeratingWithState:&local_0x1c0 objects:&local_0x380 count:16];
    if (!r174) goto label_0x2270d4;

label_0x227048: ;

label_0x22704c: ;
    if ((*v8) == (*v8)) goto label_0x227064;
    r175 = DY_SDK_CALL(objc_enumerationMutation, @[@"disable_today_sign", @"disableTodaySign", @"need_gift", @"needGift", @"require_gift", @"requireGift", @"requires_gift", @"requiresGift", @"onTodayGiftCheckIn", @"on_today_gift_check_in"]);

label_0x227064: ;
    r176 = [v8[0] objectForKeyedSubscript:v8[0]];
    if (!r176) goto label_0x2270b0;
    r177 = [v8[0] objectForKeyedSubscript:v8[0]];
    r178 = [@[@(9007199261256542), @"0", @"false"] containsObject:r177];
    if (!r178) goto label_0x2271ac;
    if ((0 + 1) < r174) goto label_0x22704c;
    r179 = [@[@"disable_today_sign", @"disableTodaySign", @"need_gift", @"needGift", @"require_gift", @"requireGift", @"requires_gift", @"requiresGift", @"onTodayGiftCheckIn", @"on_today_gift_check_in"] countByEnumeratingWithState:&local_0x1c0 objects:&local_0x380 count:16];
    if (r179) goto label_0x227048;
    r180 = [@[@"can_check_in", @"canCheckIn", @"can_sign_today", @"canSignToday"] countByEnumeratingWithState:&local_0x180 objects:&local_0x300 count:16];
    if (!r180) goto label_0x227178;

label_0x2270f8: ;

label_0x2270fc: ;
    if ((*v8) == (*v8)) goto label_0x227114;
    r181 = DY_SDK_CALL(objc_enumerationMutation, @[@"can_check_in", @"canCheckIn", @"can_sign_today", @"canSignToday"]);

label_0x227114: ;
    r182 = [v8[0] objectForKeyedSubscript:v8[0]];
    if (!r182) goto label_0x227154;
    r183 = [v8[0] objectForKeyedSubscript:v8[0]];
    r184 = hook_or_fn_0x22bef0(r183, v8[0]);
    if (!r184) goto label_0x2271bc;
    if ((0 + 1) < r180) goto label_0x2270fc;
    r185 = [@[@"can_check_in", @"canCheckIn", @"can_sign_today", @"canSignToday"] countByEnumeratingWithState:&local_0x180 objects:&local_0x300 count:16];
    if (r185) goto label_0x2270f8;

label_0x227178: ;
    if ((v9 + 1) < v8) goto label_0x226fbc;
    r186 = [(id)r167 countByEnumeratingWithState:&local_0x200 objects:&local_0x420 count:16];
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
    r187 = [(id)r156 countByEnumeratingWithState:&local_0x240 objects:&local_0x4b0 count:16];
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
    r4 = [NSNumber numberWithUnsignedInteger:r3];
    r5 = [(id)r2 objectForKeyedSubscript:@"enabled"];
    r6 = [(id)r2 objectForKeyedSubscript:@"minutes"];
    r7 = [(id)r2 objectForKeyedSubscript:@"selected"];
    r8 = [NSArray arrayWithObjects:&local_0x0 count:5];
    if ((*stack_chk_guard) != (*stack_chk_guard)) goto label_0x2238fc;
    return r8;

label_0x2238fc: ;
    return (id)DYVal();
}

// [0x223900..0x223954]
- (void)preferencesChanged {
    DYVal r1, r2, r3;
    r1 = [self configuration];
    r2 = [self currentConfiguration];
    r3 = [(id)r1 isEqual:r2];
    if (!(r3 & 1)) goto label_0x223948;
    return;

label_0x223948: ;
    [self refresh];
    return;
}

// [0x223954..0x223c60]
- (void)cancel {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12, r13, r14, r15, r16;
    DYVal r17, r18, r19, r20, r21, r22, r23, r24, r25, r26, r27, r28, r29, r30, r31, r32;
    DYVal r33, r34, r35, r36, r37, r38;
    DYVal local_0x18, local_0x30;
    DYVal stack_chk_guard, v30;
    r1 = [self epoch];
    r2 = [self setEpoch:(r1 + 1)];
    r3 = [self owner];
    r4 = [self setOwner:0];
    if (!r3) goto label_0x223c20;
    r5 = [DY778RadarNetwork shared];
    r6 = [(id)r5 cancelOwner:r3];
    r7 = [self jobAccount];
    r8 = hook_or_fn_0x2250fc(r7, v30, r3);
    r9 = [(id)r8 objectForKeyedSubscript:@"results"];
    r10 = [(id)r9 mutableCopy];
    r11 = [self jobAnchor];
    r12 = [(id)r10 objectForKeyedSubscript:r11];
    r13 = [(id)r12 objectForKeyedSubscript:@"day"];
    r14 = [self jobDay];
    r15 = [(id)r13 isEqual:r14];
    if (!r15) goto label_0x223bb0;
    r16 = [self jobAnchor];
    r17 = [(id)r10 objectForKeyedSubscript:r16];
    r18 = [(id)r17 objectForKeyedSubscript:@"state"];
    r19 = [(id)r18 isEqual:@"pending"];
    if (!r19) goto label_0x223c18;
    r20 = [(id)r8 objectForKeyedSubscript:@"attempts"];
    r21 = [self jobAnchor];
    r22 = [(id)r20 objectForKeyedSubscript:r21];
    r23 = [self jobDay];
    r24 = [(id)r22 isEqual:r23];
    if (!r24) goto label_0x223bc4;
    r25 = [self jobDay];
    r26 = [NSDictionary dictionaryWithObjects:&local_0x30 forKeys:&local_0x18 count:3];
    r27 = [self jobAnchor];
    r28 = [(id)r10 setObject:r26 forKeyedSubscript:r27];
    goto label_0x223be4;
    goto label_0x223c18;

label_0x223bc4: ;
    r29 = [self jobAnchor];
    r30 = [(id)r10 removeObjectForKey:r29];
    r31 = [(id)r8 setObject:r10 forKeyedSubscript:@"results"];
    r32 = [self jobAccount];
    r33 = hook_or_fn_0x225628(r32, r8, r10, @"results");
    r34 = [self setJobAccount:0];
    r35 = [self setJobAnchor:0];
    r36 = [self setJobDay:0];
    r37 = [self setPhase:0];
    r38 = [self setJobBatch:0];
    if ((*stack_chk_guard) != (*stack_chk_guard)) goto label_0x223c5c;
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
    r1 = [self batch];
    if (!r1) goto label_0x223d8c;
    r2 = [self setBatch:0];
    r3 = [(id)r1 account];
    r4 = [(id)r1 generation];
    r5 = hook_or_fn_0x211eb8(r3, r4, 0);
    r6 = NSNotificationCenter.defaultCenter;
    r7 = [(id)r6 postNotificationName:@"DY778FansCheckinChanged" object:0];
    if (!r5) goto label_0x223d24;
    r8 = UIApplication.sharedApplication;
    r9 = [(id)r8 applicationState];
    if (r9) goto label_0x223d24;
    r10 = [(id)r1 signedCount];
    r11 = hook_or_fn_0x192894(@"fansCheckin", finishBatch, 0, (r10 != 0));

label_0x223d24: ;
    r12 = hook_or_fn_0x21179c();
    r13 = hook_or_fn_0x2250fc(r12);
    r14 = [(id)r13 objectForKeyedSubscript:@"enabled"];
    r15 = [(id)r14 boolValue];
    if ((r15 & 1)) goto label_0x223d8c;
    r16 = [self timer];
    r17 = [(id)r16 invalidate];
    r18 = [self setTimer:0];
    return;

label_0x223d8c: ;
    return;
}

// [0x223d9c..0x223de0]
- (void)inactive {
    DYVal r1, r2, r3, r4;
    r1 = [self timer];
    r2 = [(id)r1 invalidate];
    r3 = [self setTimer:0];
    r4 = [self cancel];
    [self finishBatch:@"补签已暂停，请回到前台后重试"];
    return;
}

// [0x223de0..0x223ec8]
- (void)scheduleTimer {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9;
    DYVal local_0x0, local_0x28;
    DYVal v0, v4;
    r1 = [self timer];
    if (r1) goto label_0x223eb0;
    *&local_0x28 = /* weak */ self;
    r2 = [NSTimer timerWithTimeInterval:1 repeats:&local_0x0 block:v4];
    r3 = [self setTimer:r2];
    r4 = [self timer];
    r5 = [(id)r4 setTolerance:r2];
    r6 = [NSRunLoop mainRunLoop];
    r7 = [self timer];
    r8 = [(id)r6 addTimer:r7 forMode:(*NSRunLoopCommonModes)];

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
    r1 = [self currentConfiguration];
    r2 = [self setConfiguration:r1];
    r3 = [self batch];
    if (!r3) goto label_0x223f20;
    [self tick];
    return;
    r4 = [self cancel];
    r5 = [self timer];
    r6 = [(id)r5 invalidate];
    r7 = [self setTimer:0];
    r8 = UIApplication.sharedApplication;
    r9 = [(id)r8 applicationState];
    if (!r9) goto label_0x223f64;
    return;

label_0x223f64: ;
    r10 = hook_or_fn_0x21179c();
    r11 = hook_or_fn_0x2250fc(r10);
    r12 = [(id)r11 objectForKeyedSubscript:@"enabled"];
    r13 = [(id)r12 boolValue];
    if (!r13) goto label_0x223fac;
    r14 = [self scheduleTimer];
    r15 = [self tick];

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
    r1 = [loadBatchRoster loadingRoster];
    if ((r1 & 1)) goto label_0x224050;
    r2 = [loadBatchRoster setLoadingRoster:1];
    *(v29 - 0x28) = /* weak */ self;
    r3 = [loadBatchRoster account];
    r4 = [loadBatchRoster generation];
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
    r1 = [self owner];
    if (!r1) goto label_0x224200;
    r2 = [self jobAccount];
    r3 = hook_or_fn_0x2250fc(r2, v30);
    r4 = [self jobAccount];
    r5 = [self jobGeneration];
    r6 = hook_or_fn_0x211eb8(r4, r5);
    if (!r6) goto label_0x2241d0;
    r7 = [self jobDay];
    r8 = [NSDate date];
    r9 = hook_or_fn_0x229c48(r8, r5);
    r10 = [(id)r7 isEqual:r9];
    if (!r10) goto label_0x2241c4;
    r11 = [self jobBatch];
    if (!r11) goto label_0x2241a0;
    r12 = [self jobBatch];
    r13 = [(id)r12 current];
    if (!(r13 & 1)) goto label_0x2241b8;

label_0x22415c: ;
    r14 = [self jobAnchor];
    r15 = hook_or_fn_0x227df0(r3, r14);
    if (!(r15 & 1)) goto label_0x2241d4;
    goto label_0x2241fc;
    r16 = [(id)r3 objectForKeyedSubscript:@"enabled"];
    r17 = [(id)r16 boolValue];
    if (r17) goto label_0x22415c;

label_0x2241d4: ;
    r18 = [self jobBatch];
    r19 = [(id)r18 skippedCount];
    r20 = [(id)r18 setSkippedCount:(r19 + 1)];
    r21 = [self cancel];

label_0x224200: ;
    r22 = [self batch];
    if (!r22) goto label_0x224244;
    r23 = [self batch];
    r24 = [(id)r23 current];
    if ((r24 & 1)) goto label_0x224244;
    r25 = [self finishBatch:@"补签已停止，请在当前账号和日期重新执行"];

label_0x224244: ;
    r26 = [self owner];
    if (!r26) goto label_0x224274;
    if ((*stack_chk_guard) != v8) goto label_0x22490c;
    return;
    r27 = UIApplication.sharedApplication;
    r28 = [(id)r27 applicationState];
    if (!r28) goto label_0x2242a4;
    if ((*stack_chk_guard) != @selector(iconOnlyMode)) goto label_0x22490c;
    return;

label_0x2242a4: ;
    r29 = [self batch];
    if (!r29) goto label_0x2242c8;
    r30 = [(id)r29 rosterReady];
    if (!(r30 & 1)) goto label_0x2243c4;

label_0x2242c8: ;
    r31 = hook_or_fn_0x21179c();
    r32 = hook_or_fn_0x211e74(r31);
    r33 = [(id)r31 length];
    if (!r33) goto label_0x224904;
    r34 = [NSDate date];
    r35 = hook_or_fn_0x2250fc(r31);
    if (!r29) goto label_0x22442c;

label_0x224318: ;
    r36 = [(id)r29 remaining];
    r37 = [(id)r36 count];
    if (!r37) goto label_0x2243d0;
    if (0) goto label_0x2243d0;
    r38 = [(id)r29 remaining];
    r39 = [(id)r38 firstObject];
    r40 = [(id)r29 remaining];
    r41 = [(id)r40 removeObjectAtIndex:0];
    r42 = hook_or_fn_0x227df0(r35, r39, 0);
    if (!r42) goto label_0x2243a8;
    r43 = hook_or_fn_0x22bf8c(r39, r39, 0);
    if (!r43) goto label_0x2243a8;
    goto label_0x2243bc;

label_0x2243a8: ;
    r44 = [(id)r29 skippedCount];
    r45 = [(id)r29 setSkippedCount:(r44 + 1)];
    goto label_0x224318;
    r46 = [self loadBatchRoster:r29];
    goto label_0x22425c;

label_0x2243d0: ;
    if (0) goto label_0x2248e4;
    r47 = [(id)r29 signedCount];
    r48 = [(id)r29 alreadyCount];
    r49 = [(id)r29 skippedCount];
    r50 = [(id)r29 unconfirmedCount];
    r51 = [NSString stringWithFormat:@"补签完成 · 已补 %lu · 已签到 %lu · 跳过 %lu · 待核对 %lu"];
    r52 = [self finishBatch:r51];
    goto label_0x2248f8;
    r53 = [(id)r35 objectForKeyedSubscript:@"enabled"];
    r54 = [(id)r53 boolValue];
    if (!r54) goto label_0x224480;
    r55 = [(id)r35 objectForKeyedSubscript:@"minutes"];
    r56 = [(id)r55 integerValue];
    if (r56 ls 0x59f) goto label_0x224488;
    goto label_0x2248c4;
    r57 = [NSCalendar currentCalendar];
    r58 = [(id)r57 components:96 fromDate:r34];
    r59 = [(id)r58 hour];
    r60 = [(id)r58 minute];
    if (@selector(iconOnlyMode) >= NSArray0__struct) goto label_0x2244e4;
    goto label_0x2248bc;

label_0x2244e4: ;
    r61 = [NSMutableSet new];
    r62 = [(id)r35 objectForKeyedSubscript:@"entries"];
    r63 = [(id)r62 countByEnumeratingWithState:&local_0xb0 objects:(v29 - 0xf0) count:16];
    if (!r63) goto label_0x2245bc;

label_0x224530: ;

label_0x224534: ;
    if ((*v8) == @selector(iconOnlyMode)) goto label_0x224544;
    r64 = DY_SDK_CALL(objc_enumerationMutation, r62);

label_0x224544: ;
    r65 = [NSDictionary class];
    r66 = DY_SDK_CALL(objc_opt_isKindOfClass, v8[0], r65);
    if (!(r66 & 1)) goto label_0x2245a4;
    r67 = [v8[0] objectForKeyedSubscript:@"uid"];
    r68 = hook_or_fn_0x22bb20(r67, r65, @"uid");
    if (!r68) goto label_0x2245a4;
    r69 = [v8[0] objectForKeyedSubscript:@"uid"];
    r70 = [(id)r61 addObject:r69];
    if ((0 + 1) < r63) goto label_0x224534;
    r71 = [(id)r62 countByEnumeratingWithState:&local_0xb0 objects:(v29 - 0xf0) count:16];
    if (r71) goto label_0x224530;
    r72 = hook_or_fn_0x229c48(r34, r65, &local_0xb0, (v29 - 0xf0));
    r73 = [NSMutableArray new];
    r74 = [NSMutableSet new];
    r75 = [(id)r35 objectForKeyedSubscript:@"selected"];
    r76 = [(id)r75 countByEnumeratingWithState:&local_0x70 objects:&local_0xf0 count:16];
    if (!r76) goto label_0x2248a0;

label_0x224620: ;

label_0x224624: ;
    if ((*v8) == @selector(iconOnlyMode)) goto label_0x224634;
    r77 = DY_SDK_CALL(objc_enumerationMutation, r75);

label_0x224634: ;
    r78 = hook_or_fn_0x22bb20(v8[0]);
    if (!r78) goto label_0x224874;
    r79 = [(id)r61 containsObject:v8[0]];
    if (!r79) goto label_0x224874;
    r80 = [(id)r74 containsObject:v8[0]];
    if ((r80 & 1)) goto label_0x224878;
    r81 = [(id)r74 addObject:v8[0]];
    r82 = [(id)r35 objectForKeyedSubscript:@"results"];
    r83 = [(id)r82 objectForKeyedSubscript:v8[0]];
    r84 = [NSDictionary class];
    r85 = DY_SDK_CALL(objc_opt_isKindOfClass, r83, r84, v8[0]);
    if (!(r85 & 1)) goto label_0x2246e0;
    r86 = [(id)r35 objectForKeyedSubscript:@"results"];
    r87 = [(id)r86 objectForKeyedSubscript:v8[0]];
    r88 = [(id)r87 objectForKeyedSubscript:@"day"];
    r89 = [(id)r88 isEqual:r72];
    if (!r89) goto label_0x22480c;
    r90 = [(id)r87 objectForKeyedSubscript:@"state"];
    r91 = [(id)r90 isEqual:@"skipped"];
    if (!(r91 & 1)) goto label_0x224770;
    r92 = [(id)r87 objectForKeyedSubscript:@"message"];
    r93 = [(id)r92 isEqual:@"无法核验官方今日日历，今日未提交"];
    if (!(r93 & 1)) goto label_0x224774;
    goto label_0x2247a8;
    r94 = [(id)r87 objectForKeyedSubscript:@"state"];
    r95 = [@[@"success", @"skipped", @"unconfirmed"] containsObject:((r94 == 0) ? @"" : r94)];
    if ((r95 & 1)) goto label_0x224848;
    r96 = [(id)r87 objectForKeyedSubscript:@"state"];
    r97 = [(id)r96 isEqual:@"calendar_retry"];
    if (!(r97 & 1)) goto label_0x224808;
    r98 = [(id)r87 objectForKeyedSubscript:@"retry_after"];
    r99 = [(id)r98 doubleValue];
    r100 = [(id)r34 timeIntervalSince1970];
    if (d8 <= d9) goto label_0x22480c;
    goto label_0x22484c;

label_0x22480c: ;
    r101 = [(id)r35 objectForKeyedSubscript:@"attempts"];
    r102 = [(id)r101 objectForKeyedSubscript:v8[0]];
    r103 = [(id)r102 isEqual:r72];
    if (!(r103 & 1)) goto label_0x224854;

label_0x224848: ;

label_0x22484c: ;
    goto label_0x224870;

label_0x224854: ;
    r104 = [(id)r73 addObject:v8[0]];
    r105 = [(id)r73 count];
    if (r105 >= 0x3e8) goto label_0x224894;

label_0x224870: ;
    if ((0 + 1) < r76) goto label_0x224624;
    r106 = [(id)r75 countByEnumeratingWithState:&local_0x70 objects:&local_0xf0 count:16];
    if (r106) goto label_0x224620;
    goto label_0x2248a0;

label_0x2248bc: ;
    r107 = [(id)r73 firstObject];
    if (!r107) goto label_0x2248fc;
    r108 = [self checkAnchor:r107 account:(0 + 1) generation:v8[0] date:r34 batch:r29];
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
    r3 = [NSDictionary class];
    r4 = DY_SDK_CALL(objc_opt_isKindOfClass, r1, r3, checkAnchor, account);
    if (!(r4 & 1)) goto label_0x224b3c;
    r5 = [(id)r1 objectForKeyedSubscript:@"version"];
    r6 = [(id)r5 isEqual:@(9007199261256542)];
    if (!(r6 & 1)) goto label_0x224b38;
    r7 = [(id)r1 objectForKeyedSubscript:@"anchor"];
    r8 = [(id)r7 isEqual:checkAnchor];
    if (!r8) goto label_0x224b34;
    r9 = [(id)r1 objectForKeyedSubscript:@"url"];
    r10 = [(id)r2 objectForKeyedSubscript:@"url"];
    r11 = [(id)r9 isEqual:r10];
    if (!r11) goto label_0x224b18;
    r12 = [(id)r1 objectForKeyedSubscript:@"method"];
    r13 = [(id)r12 isEqual:@"POST"];
    if (!r13) goto label_0x224b24;
    r14 = [(id)r1 objectForKeyedSubscript:@"parameters"];
    r15 = [(id)r2 objectForKeyedSubscript:@"parameters"];
    r16 = [(id)r14 isEqual:r15];
    if (!r16) goto label_0x224b3c;
    r17 = [(id)r2 objectForKeyedSubscript:@"url"];
    r18 = [(id)r2 objectForKeyedSubscript:@"parameters"];
    r19 = [NSDictionary dictionaryWithObjects:(v29 - 0x88) forKeys:(v29 - 0xa0) count:3];
    goto label_0x224b40;
    goto label_0x224b30;

label_0x224b30: ;

label_0x224b3c: ;
    r20 = hook_or_fn_0x22bb20(checkAnchor);
    if (!date) goto label_0x224c04;
    if (!r20) goto label_0x224c04;
    r21 = [NSDictionary dictionaryWithObjects:(v29 - 0xb0) forKeys:(v29 - 0xc0) count:2];
    r22 = [NSDictionary dictionaryWithObjects:(v29 - 0x88) forKeys:(v29 - 0xa0) count:3];
    if (!0) goto label_0x224fc8;
    if (!r22) goto label_0x224fc8;
    r23 = hook_or_fn_0x229c48(date, (v29 - 0x88), (v29 - 0xa0));
    r24 = [NSUUID UUID];
    r25 = [(id)r24 UUIDString];
    r26 = [@"fans-checkin." stringByAppendingString:r25];
    r27 = [self setOwner:r26];
    r28 = [self setJobAccount:account];
    r29 = [self setJobAnchor:checkAnchor];
    r30 = [self setJobDay:r23];
    r31 = [self setPhase:@"calendar"];
    r32 = [self epoch];
    r33 = [self setJobGeneration:generation];
    r34 = [self setJobBatch:batch];
    r35 = hook_or_fn_0x2250fc(account, batch, (v29 - 0xa0));
    r36 = [(id)r35 objectForKeyedSubscript:@"results"];
    r37 = [(id)r36 mutableCopy];
    r38 = [NSDictionary dictionaryWithObjects:(v29 - 0xd8) forKeys:(v29 - 0xf0) count:3];
    r39 = [(id)r37 setObject:r38 forKeyedSubscript:checkAnchor];
    r40 = [(id)r38 setObject:r38 forKeyedSubscript:@"results"];
    r41 = hook_or_fn_0x225628(account, r35, r38, @"results");
    *(v29 - 0x88) = /* weak */ self;
    r42 = [(id)r22 objectForKeyedSubscript:@"url"];
    r43 = [(id)r22 objectForKeyedSubscript:@"parameters"];
    r44 = hook_or_fn_0x2f74fc(r42, r43, r26, &local_0x100);
    if ((*stack_chk_guard) != &local_0x100) goto label_0x224ff4;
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

// [0x2250c4..0x2250fc]
- (void).cxx_destruct {
    // Compiler-synthesized ARC ivar destructor (.cxx_destruct)
    return;
}

@end
