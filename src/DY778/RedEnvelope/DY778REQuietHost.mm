// ============================================================================
//  DY778REQuietHost.mm
//  Subsystem : DY778 / RedEnvelope
//  Hierarchy : DY778REQuietHost : UIViewController
//  Layout    : Binary Class @ 0x886998 | Instance Size: 8 bytes
//  Members   : 0 ivars, 0 properties, 3 methods, 15 helper/hook funcs
//  Class Refs: CALayer, CATransaction, NSArray, NSAttributedString, NSCharacterSet, NSDecimalNumber, NSDictionary, NSJSONSerialization (+8 more)
// ============================================================================

#import "DYinsHeaders.h"
#import "HostAppHeaders.h"

#pragma mark - Associated Static Helpers, Block Callbacks & Hook Replacements

// [0x336ec4..0x33705c] // Refs: NSDecimalNumber, NSNumber, NSString
DYVal hook_or_fn_0x336ec4(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12, r13, r14, r15, r16;
    DYVal r17;
    DYVal local_0x10, local_0x28;
    DYVal v30, w1;
    double d0 = 0.0, d8 = 0.0;
    r1 = [NSNumber class];
    r2 = DY_SDK_CALL(objc_opt_isKindOfClass, arg0, r1, v30, arg3);
    if (!(r2 & 1)) goto label_0x336f04;
    r3 = [kCFBooleanTrue class];
    r4 = DY_SDK_CALL(objc_opt_isKindOfClass, arg0, r3, v30, arg3);
    if (!(r4 & 1)) goto label_0x336f24;

label_0x336f04: ;
    return 0;
    r5 = [(id)arg0 objCType];
    if ((*r5) != 0x42) goto label_0x336f3c;
    if (!r5[0x1]) goto label_0x336f04;
    r6 = [(id)arg0 doubleValue];
    if (r5[0x1] > 9218868437227405311) goto label_0x336f08;
    if (d8 != 0.0) goto label_0x336f08;
    r7 = [(id)arg0 longLongValue];
    *arg1 = r7;
    if (((r7 >> 63) & 1)) goto label_0x336f08;
    if (d8 != d0) goto label_0x336f08;
    r8 = [NSDecimalNumber class];
    r9 = DY_SDK_CALL(objc_opt_isKindOfClass, arg0, r8);
    if (!(r9 & 1)) goto label_0x337030;
    if (!arg0) goto label_0x336fb8;
    r10 = [(id)arg0 decimalValue];
    goto label_0x336fc0;

label_0x336fb8: ;

label_0x336fc0: ;
    r11 = [NSString stringWithFormat:@"%lld"];
    r12 = [NSDecimalNumber decimalNumberWithString:r11];
    if (!r12) goto label_0x337010;
    r13 = [(id)r12 decimalValue];
    goto label_0x337018;

label_0x337010: ;
    r14 = DY_SDK_CALL(NSDecimalCompare, &local_0x28, &local_0x10);
    if (r14) goto label_0x336f04;

label_0x337030: ;
    goto label_0x336f08;
    goto label_0x337044;
    goto label_0x337044;
    goto label_0x337044;

label_0x337044: ;
    if (w1 != 1) goto label_0x337058;
    r15 = DY_SDK_CALL(objc_begin_catch);
    r16 = DY_SDK_CALL(objc_end_catch, r15);
    goto label_0x336f04;

label_0x337058: ;
    r17 = __Unwind_Resume();

label_0x336f08: ;
label_0x336f24: ;
label_0x336f3c: ;
label_0x337018: ;
    return (DYVal)DYVal();
}

// [0x33705c..0x3374d4] // Refs: NSArray, NSDictionary, NSJSONSerialization, NSMutableArray
DYVal hook_or_fn_0x33705c(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12, r13, r14, r15, r16;
    DYVal r17, r18, r19, r20, r21, r22, r23, r24, r25, r26, r27, r28, r29, r30, r31, r32;
    DYVal r33, r34, r35, r36, r37, r38, r39, r40, r41, r42, r43, r44, r45, r46, r47, r48;
    DYVal r49, r50, r51, r52;
    DYVal local_0x138, local_0x1b8, local_0x20, local_0x238, local_0x68, local_0x70, local_0xb0, local_0xf0;
    DYVal stack_chk_guard, v29, v8;
    r1 = [NSMutableArray array];
    if (arg0) goto label_0x3370b8;
    r2 = [NSNull null];

label_0x3370b8: ;
    r3 = hook_or_fn_0x336af8(@"info");
    if (r3) goto label_0x3370ec;
    r4 = [NSNull null];

label_0x3370ec: ;
    r5 = hook_or_fn_0x336af8(arg0, @"meta");
    if (r5) goto label_0x337124;
    r6 = [NSNull null];

label_0x337124: ;
    r7 = [NSArray arrayWithObjects:(v29 - 0xf8) count:3];
    if (r5) goto label_0x33714c;
    if (r3) goto label_0x337158;
    if (arg0) goto label_0x337168;
    r8 = [(id)r7 countByEnumeratingWithState:&local_0xf0 objects:(v29 - 0xe0) count:16];
    if (!r8) goto label_0x337250;

label_0x337188: ;

label_0x33718c: ;
    if ((*v8) == @selector(iconOnlyMode)) goto label_0x33719c;
    r9 = DY_SDK_CALL(objc_enumerationMutation, r7);

label_0x33719c: ;
    r10 = [@[@"title", @"text", @"titleDesc", @"beforeUnpackDesc"] countByEnumeratingWithState:&local_0xb0 objects:&local_0x238 count:16];
    if (!r10) goto label_0x337238;

label_0x3371c0: ;
    if ((*v8) == (*v8)) goto label_0x3371d0;
    r11 = DY_SDK_CALL(objc_enumerationMutation, @[@"title", @"text", @"titleDesc", @"beforeUnpackDesc"]);

label_0x3371d0: ;
    r12 = hook_or_fn_0x336af8(v8[0], v8[0]);
    r13 = hook_or_fn_0x3374d4(r12, v8[0]);
    r14 = [(id)r13 UTF8String];
    r15 = hook_or_fn_0x337584(r14, v8[0]);
    if (!r15) goto label_0x337218;
    r16 = [(id)r1 containsObject:r13];
    if ((r16 & 1)) goto label_0x337218;
    r17 = [(id)r1 addObject:r13];
    if ((0 + 1) < r10) goto label_0x3371c4;
    r18 = [@[@"title", @"text", @"titleDesc", @"beforeUnpackDesc"] countByEnumeratingWithState:&local_0xb0 objects:&local_0x238 count:16];
    if (r18) goto label_0x3371c0;
    if ((0 + 1) < r8) goto label_0x33718c;
    r19 = [(id)r7 countByEnumeratingWithState:&local_0xf0 objects:(v29 - 0xe0) count:16];
    if (r19) goto label_0x337188;
    r20 = hook_or_fn_0x336af8(arg0, @"descriptionListArray", &local_0xf0, (v29 - 0xe0));
    r21 = [NSArray class];
    r22 = DY_SDK_CALL(objc_opt_isKindOfClass, r20, r21, &local_0xf0, (v29 - 0xe0));
    if (!(r22 & 1)) goto label_0x337358;
    r23 = [(id)r20 count];
    if (r23 hi 64) goto label_0x337358;
    r24 = [(id)r20 countByEnumeratingWithState:&local_0x70 objects:&local_0x1b8 count:16];
    if (!r24) goto label_0x337350;

label_0x3372b4: ;
    if ((*v8) == @selector(iconOnlyMode)) goto label_0x3372c4;
    r25 = DY_SDK_CALL(objc_enumerationMutation, r20);

label_0x3372c4: ;
    r26 = [NSString class];
    r27 = DY_SDK_CALL(objc_opt_isKindOfClass, v8[0], r26);
    if ((r27 & 1)) goto label_0x3372f4;
    r28 = hook_or_fn_0x336af8(v8[0], @"text");

label_0x3372f4: ;
    r29 = hook_or_fn_0x3374d4(r28);
    if ((r27 & 1)) goto label_0x337310;
    r30 = [(id)r29 UTF8String];
    r31 = hook_or_fn_0x337584(r30);
    if (!r31) goto label_0x337330;
    r32 = [(id)r1 containsObject:r29];
    if ((r32 & 1)) goto label_0x337330;
    r33 = [(id)r1 addObject:r29];
    if ((0 + 1) < r24) goto label_0x3372b8;
    r34 = [(id)r20 countByEnumeratingWithState:&local_0x70 objects:&local_0x1b8 count:16];
    if (r34) goto label_0x3372b4;

label_0x337358: ;
    r35 = hook_or_fn_0x336af8(arg0, @"bizExtra");
    r36 = [NSString class];
    r37 = DY_SDK_CALL(objc_opt_isKindOfClass, r35, r36);
    if (!(r37 & 1)) goto label_0x3373c8;
    r38 = [(id)r35 length];
    if (r38 hi 0x10000) goto label_0x3373c8;
    r39 = [(id)r35 dataUsingEncoding:4];
    r40 = [NSJSONSerialization JSONObjectWithData:r39 options:0 error:0];

label_0x3373c8: ;
    r41 = hook_or_fn_0x337734(r40, r1, 0, &local_0x68);
    r42 = [NSDictionary class];
    r43 = DY_SDK_CALL(objc_opt_isKindOfClass, arg0, r42, 0, &local_0x68);
    if (!(r43 & 1)) goto label_0x337400;
    r44 = hook_or_fn_0x337734(arg0, r1, 0, &local_0x68);
    r45 = [(id)r1 count];
    if (!r45) goto label_0x33747c;
    r46 = [(id)r1 countByEnumeratingWithState:&local_0x20 objects:&local_0x138 count:16];
    if (!r46) goto label_0x337468;

label_0x337428: ;
    if ((*v8) == (*512)) goto label_0x337438;
    r47 = DY_SDK_CALL(objc_enumerationMutation, r1);
    r48 = [(*v8)[0] UTF8String];
    r49 = hook_or_fn_0x3379b0(r48);
    if (!r49) goto label_0x337478;
    if ((0 + 1) < r46) goto label_0x33742c;
    r50 = [(id)r1 countByEnumeratingWithState:&local_0x20 objects:&local_0x138 count:16];
    if (r50) goto label_0x337428;
    goto label_0x3374a8;
    r51 = [(id)r1 count];
    if (!r51) goto label_0x3374a4;
    r52 = [(id)r1 componentsJoinedByString:@"；"];
    goto label_0x3374a8;

label_0x3374a4: ;
    if ((*stack_chk_guard) != v8) goto label_0x3374d0;
    return 0;

label_0x3374d0: ;

label_0x33714c: ;
label_0x337158: ;
label_0x337168: ;
label_0x3371c4: ;
label_0x337218: ;
label_0x337238: ;
label_0x337250: ;
label_0x3372b8: ;
label_0x337310: ;
label_0x337330: ;
label_0x337350: ;
label_0x337400: ;
label_0x33742c: ;
label_0x337438: ;
label_0x337468: ;
label_0x337478: ;
label_0x33747c: ;
label_0x3374a8: ;
    return (DYVal)DYVal();
}

// [0x3374d4..0x337584] // Refs: NSAttributedString, NSCharacterSet
DYVal hook_or_fn_0x3374d4(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6, r7;
    r1 = [NSAttributedString class];
    r2 = DY_SDK_CALL(objc_opt_isKindOfClass, arg0, r1, arg2, arg3);
    if (!(r2 & 1)) goto label_0x337518;
    r3 = [(id)arg0 string];

label_0x337518: ;
    r4 = hook_or_fn_0x337efc(r3);
    r5 = [NSCharacterSet whitespaceAndNewlineCharacterSet];
    r6 = [(id)r4 componentsSeparatedByCharactersInSet:r5];
    r7 = [(id)r6 componentsJoinedByString:@""];
    return r7;
}

// [0x337584..0x337734]
DYVal hook_or_fn_0x337584(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12, r13, r14, r15, r16;
    DYVal r17, r18, r19, r20, r21, r22, r23, r24, r25, r26, r27, r28, r29, r30, r31;
    DYVal v0;
    if (!arg0) goto label_0x337720;
    if (!(*arg0)) goto label_0x337714;
    r1 = hook_or_fn_0x337a90(arg0, "抢", arg2, arg3);
    if ((r1 & 1)) goto label_0x337714;
    r2 = hook_or_fn_0x3379b0(arg0, "抢", arg2, arg3);
    if ((*arg0) != 0xe6) goto label_0x3375d8;
    if (!r2) goto label_0x3375d8;
    if (arg0[0x1] != 0x8a) goto label_0x3375d8;
    if (arg0[0x2] == 0xa2) goto label_0x337714;

label_0x3375d8: ;
    r3 = hook_or_fn_0x337a90(arg0, "抢红包");
    if ((r3 & 1)) goto label_0x337714;
    r4 = hook_or_fn_0x337a90(arg0, "立即抢");
    if ((r4 & 1)) goto label_0x337714;
    r5 = hook_or_fn_0x337a90(arg0, "领取");
    if ((r5 & 1)) goto label_0x337714;
    r6 = hook_or_fn_0x337a90(arg0, "立即领取");
    if ((r6 & 1)) goto label_0x337714;
    r7 = hook_or_fn_0x337a90(arg0, "领取红包");
    if ((r7 & 1)) goto label_0x337714;
    r8 = hook_or_fn_0x337a90(arg0, "免费领取");
    if ((r8 & 1)) goto label_0x337714;
    r9 = hook_or_fn_0x337a90(arg0, "免费无条件领取");
    if ((r9 & 1)) goto label_0x337714;
    r10 = hook_or_fn_0x337aa8(arg0, 0);
    if (((r10 >> 8) & 1)) goto label_0x337714;
    r11 = DY_SDK_CALL(strstr, arg0, "需在直播间");
    if (r11) goto label_0x33766c;
    r12 = DY_SDK_CALL(strstr, arg0, "需要在直播间");
    if (!r12) goto label_0x33769c;
    r13 = DY_SDK_CALL(strstr, arg0, "灯牌");
    if (r13) goto label_0x33769c;
    r14 = DY_SDK_CALL(strstr, arg0, "粉丝");
    if (r14) goto label_0x33769c;
    r15 = DY_SDK_CALL(strstr, arg0, "钻");
    if (r15) goto label_0x33769c;
    r16 = DY_SDK_CALL(strstr, arg0, "关注");
    if (r16) goto label_0x33769c;
    r17 = DY_SDK_CALL(strstr, arg0, "条件");
    if (r17) goto label_0x33769c;
    r18 = DY_SDK_CALL(strstr, arg0, "等级");
    if (!r18) goto label_0x337718;
    r19 = DY_SDK_CALL(strstr, arg0, "条件");
    if (r19) goto label_0x33770c;
    r20 = DY_SDK_CALL(strstr, arg0, "要求");
    if (r20) goto label_0x33770c;
    r21 = DY_SDK_CALL(strstr, arg0, "需");
    if (r21) goto label_0x33770c;
    r22 = DY_SDK_CALL(strstr, arg0, "需要");
    if (r22) goto label_0x33770c;
    r23 = DY_SDK_CALL(strstr, arg0, "粉丝团");
    if (r23) goto label_0x33770c;
    r24 = DY_SDK_CALL(strstr, arg0, "灯牌");
    if (r24) goto label_0x33770c;
    r25 = DY_SDK_CALL(strstr, arg0, "关注后");
    if (r25) goto label_0x33770c;
    r26 = DY_SDK_CALL(strstr, arg0, "等级");
    if (r26) goto label_0x33770c;
    r27 = DY_SDK_CALL(strstr, arg0, "门槛");
    if (r27) goto label_0x33770c;
    r28 = DY_SDK_CALL(strstr, arg0, "口令");
    if (r28) goto label_0x33770c;
    r29 = DY_SDK_CALL(strstr, arg0, "任务");
    if (r29) goto label_0x33770c;
    r30 = DY_SDK_CALL(strstr, arg0, "付费");
    if (!r30) goto label_0x337724;

label_0x33770c: ;
    goto label_0x337718;

label_0x337714: ;

label_0x337718: ;

label_0x337720: ;
    return v0;
    r31 = DY_SDK_CALL(strstr, arg0, "送礼");
    goto label_0x337718;

label_0x33766c: ;
label_0x33769c: ;
label_0x337724: ;
    return (DYVal)DYVal();
}

// [0x337734..0x3379b0] // Refs: NSArray, NSDictionary, NSString
DYVal hook_or_fn_0x337734(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12, r13, r14, r15, r16;
    DYVal r17, r18, r19, r20, r21, r22, r23, r24, r25, r26, r27, r28, r29, r30, r31, r32;
    DYVal r33;
    DYVal local_0x10, local_0x50, local_0x90;
    DYVal stack_chk_guard, v29, v8;
    if (!arg0) goto label_0x337990;
    if ((*arg3) hi 0) goto label_0x337990;
    *arg3 = ((*arg3) - 1);
    r1 = [NSDictionary class];
    r2 = DY_SDK_CALL(objc_opt_isKindOfClass, arg0, r1, arg2, arg3);
    if (!(r2 & 1)) goto label_0x337924;
    r3 = [(id)arg0 count];
    if (r3 hi (*arg3)) goto label_0x337990;
    r4 = [(id)arg0 countByEnumeratingWithState:&local_0x50 objects:(v29 - 0xe0) count:16];
    if (!r4) goto label_0x33798c;

label_0x3377c0: ;
    if ((*v8) == (*(*arg3))) goto label_0x3377d0;
    r5 = DY_SDK_CALL(objc_enumerationMutation, arg0);

label_0x3377d0: ;
    r6 = [NSString class];
    r7 = DY_SDK_CALL(objc_opt_isKindOfClass, v8[0], r6);
    if (!(r7 & 1)) goto label_0x337908;
    r8 = [(id)arg0 objectForKey:v8[0]];
    r9 = [NSArray class];
    r10 = DY_SDK_CALL(objc_opt_isKindOfClass, r8, r9, v8[0]);
    if ((r10 & 1)) goto label_0x337818;
    r11 = [NSDictionary class];
    r12 = DY_SDK_CALL(objc_opt_isKindOfClass, r8, r11, v8[0]);
    if (!(r12 & 1)) goto label_0x33782c;

label_0x337818: ;
    r13 = hook_or_fn_0x337734(r8, arg1, (arg2 + 1), arg3);
    goto label_0x337904;

label_0x33782c: ;
    r14 = [v8[0] lowercaseString];
    r15 = [(id)r14 stringByReplacingOccurrencesOfString:@"_" withString:@""];
    r16 = [(id)r15 stringByReplacingOccurrencesOfString:@"-" withString:@""];
    r17 = [(id)r16 containsString:@"condition"];
    if ((r17 & 1)) goto label_0x3378bc;
    r18 = [(id)r16 containsString:@"require"];
    if ((r18 & 1)) goto label_0x3378bc;
    r19 = [@[@"text", @"desc", @"description", @"tips", @"label", @"title", @"content", @"subtitle", @"beforeunpackdesc", @"accessibilitylabel", @"arialabel", @"alt"] containsObject:r16];
    if (!r19) goto label_0x3378f8;

label_0x3378bc: ;
    r20 = hook_or_fn_0x3374d4(r8);
    r21 = [(id)r20 length];
    if (r21 hi 0x200) goto label_0x3378f4;
    r22 = [(id)r20 UTF8String];
    r23 = hook_or_fn_0x337584(r22);
    if (!r23) goto label_0x3378f4;
    r24 = [(id)arg1 containsObject:r20];
    if ((r24 & 1)) goto label_0x3378f4;
    r25 = [(id)arg1 addObject:r20];
    if ((0 + 1) < r4) goto label_0x3377c4;
    r26 = [(id)arg0 countByEnumeratingWithState:&local_0x50 objects:(v29 - 0xe0) count:16];
    if (r26) goto label_0x3377c0;
    goto label_0x33798c;
    r27 = [NSArray class];
    r28 = DY_SDK_CALL(objc_opt_isKindOfClass, arg0, r27, &local_0x50, (v29 - 0xe0));
    if (!(r28 & 1)) goto label_0x337990;
    r29 = [(id)arg0 count];
    if (r29 hi 64) goto label_0x337990;
    r30 = [(id)arg0 countByEnumeratingWithState:&local_0x10 objects:&local_0x90 count:16];
    if (!r30) goto label_0x33798c;

label_0x337954: ;
    if ((*v8) == @selector(iconOnlyMode)) goto label_0x337968;
    r31 = DY_SDK_CALL(objc_enumerationMutation, arg0);
    r32 = hook_or_fn_0x337734((*v8)[0], arg1, (arg2 + 1), arg3);
    if ((0 + 1) < r30) goto label_0x33795c;
    r33 = [(id)arg0 countByEnumeratingWithState:&local_0x10 objects:&local_0x90 count:16];
    if (r33) goto label_0x337954;
    if ((*stack_chk_guard) != (*v8)) goto label_0x3379ac;
    return arg0;

label_0x3379ac: ;

label_0x3377c4: ;
label_0x3378f4: ;
label_0x3378f8: ;
label_0x337904: ;
label_0x337908: ;
label_0x337924: ;
label_0x33795c: ;
label_0x337968: ;
label_0x33798c: ;
label_0x337990: ;
    return (DYVal)DYVal();
}

// [0x3379b0..0x337a90]
DYVal hook_or_fn_0x3379b0(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9;
    DYVal v0;
    if (!arg0) goto label_0x337a78;
    if ((*arg0) != 0xe6) goto label_0x3379e0;
    if (arg0[0x1] != 0x8a) goto label_0x3379e0;
    goto label_0x3379e4;

label_0x3379e0: ;

label_0x3379e4: ;
    r1 = hook_or_fn_0x337a90((arg0 + 0), "需1钻");
    if ((r1 & 1)) goto label_0x337a74;
    r2 = hook_or_fn_0x337a90((arg0 + 0), "需支付1钻");
    if ((r2 & 1)) goto label_0x337a74;
    r3 = hook_or_fn_0x337a90((arg0 + 0), "(需1钻)");
    if ((r3 & 1)) goto label_0x337a74;
    r4 = hook_or_fn_0x337a90((arg0 + 0), "(需支付1钻)");
    if ((r4 & 1)) goto label_0x337a74;
    r5 = hook_or_fn_0x337a90((arg0 + 0), "（需1钻）");
    if ((r5 & 1)) goto label_0x337a74;
    r6 = hook_or_fn_0x337a90((arg0 + 0), "（需支付1钻）");
    if ((r6 & 1)) goto label_0x337a74;
    r7 = hook_or_fn_0x337a90((arg0 + 0), "需1钻石");
    if ((r7 & 1)) goto label_0x337a74;
    r8 = hook_or_fn_0x337a90((arg0 + 0), "需支付1钻石");
    if ((r8 & 1)) goto label_0x337a74;
    r9 = hook_or_fn_0x337a90((arg0 + 0), "需1抖钻");
    if (!(r9 & 1)) goto label_0x337a80;

label_0x337a74: ;

label_0x337a78: ;
    return v0;
    return hook_or_fn_0x337a90((arg0 + 0), "需支付1抖钻");

label_0x337a80: ;
    return (DYVal)DYVal();
}

// [0x337a90..0x337aa8]
DYVal hook_or_fn_0x337a90(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1;
    r1 = DY_SDK_CALL(strcmp, arg0, arg1, arg2, arg3);
    return (r1 == 0);
}

// [0x337aa8..0x337efc]
DYVal hook_or_fn_0x337aa8(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12, r13, r14, r15, r16;
    DYVal r17, r18, r19, r20, r21, r22, r23, r24, r25, r26, r27, r28, r29, r30, r31, r32;
    DYVal r33, r34, r35, r36, r37, r38, r39, r40, r41, r42, r43, r44, r45, r46, r47, r48;
    DYVal r49, r50, r51, r52, r53, r54, r55, r56, r57, r58, r59, r60, r61, r62, r63, r64;
    DYVal r65;
    DYVal v0;
    if (!arg0) goto label_0x337b04;
    if (!(*arg0)) goto label_0x337b38;
    if (!(arg1 & 1)) goto label_0x337b18;

label_0x337ac8: ;
    r1 = hook_or_fn_0x337a90(arg0, "免费且无需条件");
    if ((r1 & 1)) goto label_0x337af4;
    r2 = hook_or_fn_0x337a90(arg0, "免费无条件领取");
    if ((r2 & 1)) goto label_0x337af4;
    r3 = hook_or_fn_0x337a90(arg0, "免费领取，无需任何条件");
    if (!(r3 & 1)) goto label_0x337b4c;

label_0x337af4: ;

label_0x337afc: ;
    goto label_0x337b40;

label_0x337b04: ;
    goto label_0x337b48;

label_0x337b18: ;
    r4 = hook_or_fn_0x337a90(arg0, "规则");
    if ((r4 & 1)) goto label_0x337b38;
    r5 = hook_or_fn_0x337a90(arg0, "红包规则");
    if (!(r5 & 1)) goto label_0x337ac8;

label_0x337b40: ;
    return v0;

label_0x337b4c: ;
    r6 = hook_or_fn_0x337a90(arg0, "免费");
    if ((r6 & 1)) goto label_0x337b88;
    r7 = hook_or_fn_0x337a90(arg0, "免费红包");
    if ((r7 & 1)) goto label_0x337b88;
    r8 = hook_or_fn_0x337a90(arg0, "免费普通红包");
    if ((r8 & 1)) goto label_0x337b88;
    r9 = hook_or_fn_0x337a90(arg0, "免费领取");
    if (!(r9 & 1)) goto label_0x337b94;

label_0x337b88: ;
    goto label_0x337afc;

label_0x337b94: ;
    r10 = hook_or_fn_0x337a90(arg0, "无需条件");
    if ((r10 & 1)) goto label_0x337be4;
    r11 = hook_or_fn_0x337a90(arg0, "无需任何条件");
    if ((r11 & 1)) goto label_0x337be4;
    r12 = hook_or_fn_0x337a90(arg0, "无需额外条件");
    if ((r12 & 1)) goto label_0x337be4;
    r13 = hook_or_fn_0x337a90(arg0, "无参与条件");
    if ((r13 & 1)) goto label_0x337be4;
    r14 = hook_or_fn_0x337a90(arg0, "无条件领取");
    if (!(r14 & 1)) goto label_0x337bf0;
    goto label_0x337b40;

label_0x337bf0: ;
    r15 = hook_or_fn_0x337a90(arg0, "开奖时需在直播间");
    if ((r15 & 1)) goto label_0x337b38;
    r16 = hook_or_fn_0x337a90(arg0, "开奖时需在直播间内");
    if ((r16 & 1)) goto label_0x337b38;
    r17 = hook_or_fn_0x337a90(arg0, "随机开奖，开奖时需在直播间");
    if ((r17 & 1)) goto label_0x337b38;
    r18 = hook_or_fn_0x337a90(arg0, "随机开奖,开奖时需在直播间");
    if ((r18 & 1)) goto label_0x337b38;
    r19 = hook_or_fn_0x337a90(arg0, "送小心心💞抢红包");
    if ((r19 & 1)) goto label_0x337c90;
    r20 = hook_or_fn_0x337a90(arg0, "送小心心抢红包");
    if ((r20 & 1)) goto label_0x337c90;
    r21 = hook_or_fn_0x337a90(arg0, "送人气票抢红包");
    if ((r21 & 1)) goto label_0x337c90;
    r22 = hook_or_fn_0x337a90(arg0, "送人气票可抢红包");
    if ((r22 & 1)) goto label_0x337c90;
    r23 = hook_or_fn_0x337a90(arg0, "送1个人气票可抢红包");
    if ((r23 & 1)) goto label_0x337c90;
    r24 = hook_or_fn_0x337a90(arg0, "送人气票礼物可抢红包");
    if (!(r24 & 1)) goto label_0x337c98;
    goto label_0x337b40;

label_0x337c98: ;
    r25 = hook_or_fn_0x3379b0(arg0);
    if (!(r25 & 1)) goto label_0x337cac;
    goto label_0x337b40;
    r26 = DY_SDK_CALL(strstr, arg0, "付费");
    if (r26) goto label_0x337d5c;
    r27 = DY_SDK_CALL(strstr, arg0, "支付");
    if (r27) goto label_0x337d5c;
    r28 = DY_SDK_CALL(strstr, arg0, "充值");
    if (r28) goto label_0x337d5c;
    r29 = DY_SDK_CALL(strstr, arg0, "送礼");
    if (r29) goto label_0x337d5c;
    r30 = DY_SDK_CALL(strstr, arg0, "消耗");
    if (r30) goto label_0x337d5c;
    r31 = DY_SDK_CALL(strstr, arg0, "扣除");
    if (r31) goto label_0x337d5c;
    r32 = DY_SDK_CALL(strstr, arg0, "购买");
    if (r32) goto label_0x337d5c;
    r33 = DY_SDK_CALL(strstr, arg0, "花费");
    if (r33) goto label_0x337d5c;
    r34 = DY_SDK_CALL(strstr, arg0, "开通");
    if (r34) goto label_0x337d5c;
    r35 = DY_SDK_CALL(strstr, arg0, "送小心心");
    if (r35) goto label_0x337d5c;
    r36 = DY_SDK_CALL(strstr, arg0, "送人气票");
    if (r36) goto label_0x337d5c;
    r37 = DY_SDK_CALL(strstr, arg0, "赠送人气票");
    if (!r37) goto label_0x337d68;
    goto label_0x337b40;
    r38 = DY_SDK_CALL(strstr, arg0, "需");
    if (!r38) goto label_0x337d98;
    r39 = DY_SDK_CALL(strstr, arg0, "钻");
    if (r39) goto label_0x337d5c;
    r40 = DY_SDK_CALL(strstr, arg0, "抖币");
    if (r40) goto label_0x337d5c;
    r41 = DY_SDK_CALL(strstr, arg0, "人气票");
    if (r41) goto label_0x337d5c;
    r42 = DY_SDK_CALL(strstr, arg0, "粉丝");
    if (r42) goto label_0x337da8;
    r43 = DY_SDK_CALL(strstr, arg0, "灯牌");
    if (!r43) goto label_0x337db4;
    goto label_0x337b40;
    r44 = DY_SDK_CALL(strstr, arg0, "关注");
    if (!r44) goto label_0x337df8;
    if (!(arg1 & 1)) goto label_0x337dcc;
    goto label_0x337b40;
    r45 = hook_or_fn_0x337a90(arg0, "关注");
    if ((r45 & 1)) goto label_0x337df8;
    r46 = hook_or_fn_0x337a90(arg0, "已关注");
    if ((r46 & 1)) goto label_0x337df8;
    r47 = hook_or_fn_0x337a90(arg0, "+关注");
    if (!r47) goto label_0x337dc0;
    r48 = DY_SDK_CALL(strstr, arg0, "任务");
    if (r48) goto label_0x337e48;
    r49 = DY_SDK_CALL(strstr, arg0, "分享");
    if (r49) goto label_0x337e48;
    r50 = DY_SDK_CALL(strstr, arg0, "评论");
    if (r50) goto label_0x337e48;
    r51 = DY_SDK_CALL(strstr, arg0, "口令");
    if (r51) goto label_0x337e48;
    r52 = DY_SDK_CALL(strstr, arg0, "观看满");
    if (r52) goto label_0x337e48;
    r53 = DY_SDK_CALL(strstr, arg0, "邀请");
    if (!r53) goto label_0x337e54;
    goto label_0x337b40;

label_0x337e54: ;
    if ((arg1 & 1)) goto label_0x337ef0;
    r54 = DY_SDK_CALL(strstr, arg0, "条件");
    if (r54) goto label_0x337ef0;
    r55 = DY_SDK_CALL(strstr, arg0, "规则");
    if (r55) goto label_0x337ef0;
    r56 = DY_SDK_CALL(strstr, arg0, "要求");
    if (r56) goto label_0x337ef0;
    r57 = DY_SDK_CALL(strstr, arg0, "需要");
    if (r57) goto label_0x337ef0;
    r58 = DY_SDK_CALL(strstr, arg0, "非免费");
    if (r58) goto label_0x337ef0;
    r59 = DY_SDK_CALL(strstr, arg0, "不免费");
    if (r59) goto label_0x337ef0;
    r60 = DY_SDK_CALL(strstr, arg0, "登录");
    if (r60) goto label_0x337ef0;
    r61 = DY_SDK_CALL(strstr, arg0, "验证");
    if (r61) goto label_0x337ef0;
    r62 = DY_SDK_CALL(strstr, arg0, "认证");
    if (r62) goto label_0x337ef0;
    r63 = DY_SDK_CALL(strstr, arg0, "绑定");
    if (r63) goto label_0x337ef0;
    r64 = DY_SDK_CALL(strstr, arg0, "门槛");
    if (r64) goto label_0x337ef0;
    r65 = DY_SDK_CALL(strstr, arg0, "等级");
    if (!r65) goto label_0x337b38;
    goto label_0x337b40;

label_0x337b38: ;
label_0x337b48: ;
label_0x337be4: ;
label_0x337c90: ;
label_0x337cac: ;
label_0x337d5c: ;
label_0x337d68: ;
label_0x337d98: ;
label_0x337da8: ;
label_0x337db4: ;
label_0x337dc0: ;
label_0x337dcc: ;
label_0x337df8: ;
label_0x337e48: ;
label_0x337ef0: ;
    return (DYVal)DYVal();
}

// [0x337efc..0x337f60] // Refs: NSNumber, NSString
DYVal hook_or_fn_0x337efc(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5;
    r1 = [NSString class];
    r2 = DY_SDK_CALL(objc_opt_isKindOfClass, arg0, r1, arg2, arg3);
    if (!(r2 & 1)) goto label_0x337f24;
    goto label_0x337f50;
    r3 = [NSNumber class];
    r4 = DY_SDK_CALL(objc_opt_isKindOfClass, arg0, r3, arg2, arg3);
    if (!(r4 & 1)) goto label_0x337f48;
    r5 = [(id)arg0 stringValue];
    goto label_0x337f50;

label_0x337f48: ;
    return @"";

label_0x337f24: ;
label_0x337f50: ;
    return (DYVal)DYVal();
}

// [0x337f60..0x338488] // Refs: NSArray, NSString
DYVal hook_or_fn_0x337f60(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12, r13, r14, r15, r16;
    DYVal r17, r18, r19, r20, r21, r22, r23, r24, r25, r26, r27, r28, r29, r30, r31, r32;
    DYVal r33, r34, r35, r36, r37, r38, r39, r40, r41, r42, r43, r44, r45, r46, r47, r48;
    DYVal r49, r50, r51, r52, r53, r54, r55;
    DYVal local_0x170, local_0x30, local_0x70, local_0xb0, local_0xf0;
    DYVal stack_chk_guard, v29, v8;
    double d0 = 0.0;
    r1 = hook_or_fn_0x336af8(arg0, @"info", arg2, arg3);
    r2 = [@[@"isSurpriseGift", @"isCaijingVoucher"] countByEnumeratingWithState:&local_0xb0 objects:(v29 - 0xe0) count:16];
    if (!r2) goto label_0x338030;

label_0x337fd0: ;
    if ((*v8) == (*(*stack_chk_guard))) goto label_0x337fe0;
    r3 = DY_SDK_CALL(objc_enumerationMutation, @[@"isSurpriseGift", @"isCaijingVoucher"]);

label_0x337fe0: ;
    r4 = hook_or_fn_0x336ba8(r1, v8[0]);
    r5 = [(id)r4 boolValue];
    if ((0 + 1) < r2) goto label_0x337fd4;
    r6 = [@[@"isSurpriseGift", @"isCaijingVoucher"] countByEnumeratingWithState:&local_0xb0 objects:(v29 - 0xe0) count:16];
    if (r6) goto label_0x337fd0;
    goto label_0x338034;

label_0x338030: ;

label_0x338034: ;
    r7 = hook_or_fn_0x336af8(r1, @"giftGuide");
    if (r7) goto label_0x338088;
    r8 = hook_or_fn_0x336af8(r1, @"giftName");
    r9 = hook_or_fn_0x337efc(r8, @"giftName");
    r10 = [(id)r9 length];
    if (!r10) goto label_0x3383c0;

label_0x33808c: ;

label_0x338090: ;
    r11 = hook_or_fn_0x336ba8(arg0, @"rushCondition");
    r12 = hook_or_fn_0x336af8(arg0, @"title");
    r13 = hook_or_fn_0x3374d4(r12, @"title");
    r14 = [(id)r13 UTF8String];
    r15 = hook_or_fn_0x337aa8(r14, 0);
    r16 = hook_or_fn_0x338488(r15, 0, r15, 0);
    r17 = hook_or_fn_0x336af8(r1, @"text", r15, 0);
    r18 = hook_or_fn_0x3374d4(r17, @"text", r15, 0);
    r19 = [(id)r18 UTF8String];
    r20 = hook_or_fn_0x337aa8(r19, 0, r15, 0);
    r21 = hook_or_fn_0x338488(r16, 0, r20, 0);
    r22 = hook_or_fn_0x336af8(arg0, @"meta", r20, 0);
    r23 = [@[@"titleDesc", @"beforeUnpackDesc"] countByEnumeratingWithState:&local_0x70 objects:&local_0x170 count:16];
    if (!r23) goto label_0x338204;

label_0x338184: ;
    if ((*v8) == (*v8)) goto label_0x33819c;
    r24 = DY_SDK_CALL(objc_enumerationMutation, @[@"titleDesc", @"beforeUnpackDesc"]);

label_0x33819c: ;
    r25 = hook_or_fn_0x336af8(r22, v8[0]);
    r26 = hook_or_fn_0x3374d4(r25, v8[0]);
    r27 = [(id)r26 UTF8String];
    r28 = hook_or_fn_0x337aa8(r27, 0);
    r29 = hook_or_fn_0x338488(r28, 0, r28, 0);
    if ((0 + 1) < r23) goto label_0x338188;
    r30 = [@[@"titleDesc", @"beforeUnpackDesc"] countByEnumeratingWithState:&local_0x70 objects:&local_0x170 count:16];
    if (r30) goto label_0x338184;

label_0x338204: ;
    r31 = hook_or_fn_0x33705c(arg0);
    r32 = [(id)r31 UTF8String];
    r33 = hook_or_fn_0x337aa8(r32, 1);
    r34 = hook_or_fn_0x338488(r33, 0, r33, 1);
    r35 = hook_or_fn_0x336af8(arg0, @"descriptionListArray", r33, 1);
    r36 = [NSArray class];
    r37 = DY_SDK_CALL(objc_opt_isKindOfClass, r35, r36, r33, 1);
    if (!(r37 & 1)) goto label_0x33827c;
    r38 = [(id)r35 count];
    if (r38 < 0x41) goto label_0x3382c8;

label_0x33827c: ;
    if ((*stack_chk_guard) != 6) goto label_0x338484;
    return arg0;
    r39 = [(id)r35 countByEnumeratingWithState:&local_0x30 objects:&local_0xf0 count:16];
    if (!r39) goto label_0x338404;

label_0x3382f0: ;

label_0x3382f4: ;
    if ((*v8) == (*6)) goto label_0x338304;
    r40 = DY_SDK_CALL(objc_enumerationMutation, r35);

label_0x338304: ;
    r41 = [NSString class];
    r42 = DY_SDK_CALL(objc_opt_isKindOfClass, v8[0], r41);
    if ((r42 & 1)) goto label_0x338338;
    r43 = hook_or_fn_0x336af8(v8[0], @"text");

label_0x338338: ;
    r44 = hook_or_fn_0x3374d4(r43);
    if ((r42 & 1)) goto label_0x338354;
    r45 = [(id)r44 length];
    if (!r45) goto label_0x338394;
    r46 = [(id)r44 UTF8String];
    r47 = hook_or_fn_0x337aa8(r46, 1);
    r48 = hook_or_fn_0x338488(r47, 0, r47, 1);
    goto label_0x3383a0;

label_0x338394: ;
    if ((0 + 1) < r39) goto label_0x3382f4;
    r49 = [(id)r35 countByEnumeratingWithState:&local_0x30 objects:&local_0xf0 count:16];
    if (r49) goto label_0x3382f0;
    goto label_0x338408;

label_0x3383c0: ;
    r50 = hook_or_fn_0x336af8(r44, @"voucherName");
    r51 = hook_or_fn_0x337efc(r50, @"voucherName");
    r52 = [(id)r51 length];
    if (r52) goto label_0x33808c;
    goto label_0x338090;

label_0x338404: ;

label_0x338408: ;
    if (!r11) goto label_0x338468;
    r53 = [(id)r11 doubleValue];
    if (d0 == 0.0) goto label_0x338450;
    if (r50) goto label_0x338450;
    r54 = [(id)r11 doubleValue];
    r55 = [(id)r11 doubleValue];
    goto label_0x33828c;

label_0x338468: ;
    goto label_0x33828c;

label_0x338484: ;

label_0x337fd4: ;
label_0x338088: ;
label_0x338188: ;
label_0x33828c: ;
label_0x3382c8: ;
label_0x338354: ;
label_0x3383a0: ;
label_0x338450: ;
    return (DYVal)DYVal();
}

// [0x338488..0x33851c]
DYVal hook_or_fn_0x338488(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal v0, v10, v12, v9, w13, w9;
    if (!(v10 & 1)) goto label_0x3384cc;
    if (!((v9 != 6) ? 0 : w9)) goto label_0x3384d8;
    if ((arg1 & 1)) goto label_0x3384d8;

label_0x3384cc: ;
    if (v12) goto label_0x3384ec;

label_0x3384d0: ;
    goto label_0x338508;

label_0x3384d8: ;
    if (!v12) goto label_0x3384d0;

label_0x3384ec: ;
    if (v12 == 4) goto label_0x338504;
    if (w13) goto label_0x338508;

label_0x338504: ;

label_0x338508: ;
    return v0;
}

// [0x33851c..0x3389a0] // Refs: NSDictionary, NSMutableDictionary, NSNumber
DYVal hook_or_fn_0x33851c(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12, r13, r14, r15, r16;
    DYVal r17, r18, r19, r20, r21, r22, r23, r24, r25, r26, r27, r28, r29, r30, r31, r32;
    DYVal r33, r34, r35, r36, r37, r38, r39, r40, r41, r42;
    DYVal local_0x130, local_0x30, local_0x70, local_0xb0;
    DYVal stack_chk_guard, v29, v30, v8;
    r1 = hook_or_fn_0x336be0(arg0, v30, arg2, arg3);
    r2 = hook_or_fn_0x336ba8(arg0, @"succeed", arg2, arg3);
    if (!r1) goto label_0x33891c;
    if (!r2) goto label_0x33891c;
    r3 = [(id)r2 boolValue];
    r4 = [NSNumber numberWithBool:r3];
    r5 = [NSDictionary dictionaryWithObjects:(v29 - 0xb0) forKeys:(v29 - 0xc0) count:2];
    r6 = [NSMutableDictionary dictionaryWithDictionary:r5];
    r7 = hook_or_fn_0x336ba8(arg0, @"hasBonus", r5, (v29 - 0xc0));
    r8 = hook_or_fn_0x336af8(arg0, @"bonus", r5, (v29 - 0xc0));
    r9 = hook_or_fn_0x336af8(r8, @"boxIdStr", r5, (v29 - 0xc0));
    r10 = hook_or_fn_0x336c88(r9, @"boxIdStr", r5, (v29 - 0xc0));
    r11 = hook_or_fn_0x336ba8(r8, @"hasConsumedGift", r5, (v29 - 0xc0));
    r12 = hook_or_fn_0x336af8(r8, @"consumedGift", r5, (v29 - 0xc0));
    r13 = hook_or_fn_0x336ba8(r12, @"diamondCount", r5, (v29 - 0xc0));
    r14 = hook_or_fn_0x336ba8(r12, @"count", r5, (v29 - 0xc0));
    r15 = hook_or_fn_0x336ba8(r12, @"id_p", r5, (v29 - 0xc0));
    r16 = hook_or_fn_0x336af8(r12, @"name", r5, (v29 - 0xc0));
    r17 = hook_or_fn_0x337efc(r16, @"name", r5, (v29 - 0xc0));
    r18 = [(id)r7 boolValue];
    if (!r18) goto label_0x33879c;
    r19 = [(id)r10 isEqual:r1];
    if (!r19) goto label_0x3387a8;
    r20 = [(id)r11 boolValue];
    if (!r20) goto label_0x3387b0;
    if (!r13) goto label_0x3387b4;
    r21 = [(id)r13 longLongValue];
    if (r21 != 1) goto label_0x3387b4;
    if (!r14) goto label_0x3387b4;
    r22 = [(id)r14 longLongValue];
    if (r22 != 1) goto label_0x3387b4;
    if (!r15) goto label_0x3387b4;
    r23 = [(id)r15 longLongValue];
    if (r23 < 1) goto label_0x338794;
    r24 = [(id)r17 length];
    if (!r24) goto label_0x338794;
    r25 = [(id)r17 length];
    if (r25 ls 0x80) goto label_0x338940;

label_0x338794: ;
    goto label_0x3387b4;

label_0x33879c: ;
    goto label_0x3387ac;

label_0x3387a8: ;

label_0x3387ac: ;

label_0x3387b0: ;
    if (!0) goto label_0x3387ec;
    r26 = [(id)r6 addEntriesFromDictionary:0];

label_0x3387ec: ;
    r27 = [@[@"diamondCount", @"giftId", @"cashCount"] countByEnumeratingWithState:&local_0x70 objects:&local_0x130 count:16];
    if (!r27) goto label_0x33887c;

label_0x338818: ;
    if ((*v8) == (*v8)) goto label_0x338828;
    r28 = DY_SDK_CALL(objc_enumerationMutation, @[@"diamondCount", @"giftId", @"cashCount"]);

label_0x338828: ;
    r29 = hook_or_fn_0x336ba8(arg0, v8[0]);
    r30 = [(id)r2 boolValue];
    if (!r30) goto label_0x338860;
    r31 = [(id)r29 longLongValue];
    if (r31 < 1) goto label_0x338860;
    r32 = [(id)r6 setObject:r29 forKey:v8[0]];
    if ((0 + 1) < r27) goto label_0x33881c;
    r33 = [@[@"diamondCount", @"giftId", @"cashCount"] countByEnumeratingWithState:&local_0x70 objects:&local_0x130 count:16];
    if (r33) goto label_0x338818;
    r34 = [@[@"giftName", @"text"] countByEnumeratingWithState:&local_0x30 objects:&local_0xb0 count:16];
    if (!r34) goto label_0x338914;

label_0x3388a0: ;
    if ((*v8) == (*v8)) goto label_0x3388b0;
    r35 = DY_SDK_CALL(objc_enumerationMutation, @[@"giftName", @"text"]);

label_0x3388b0: ;
    r36 = hook_or_fn_0x336af8(arg0, v8[0]);
    r37 = hook_or_fn_0x337efc(r36, v8[0]);
    r38 = [(id)r37 length];
    if (!r38) goto label_0x3388f8;
    r39 = [(id)r37 length];
    if (r39 hi 0x200) goto label_0x3388f8;
    r40 = [(id)r6 setObject:r37 forKey:v8[0]];
    if ((0 + 1) < r34) goto label_0x3388a4;
    r41 = [@[@"giftName", @"text"] countByEnumeratingWithState:&local_0x30 objects:&local_0xb0 count:16];
    if (r41) goto label_0x3388a0;
    if ((*stack_chk_guard) != v8) goto label_0x33899c;
    return r6;

label_0x338940: ;
    r42 = [NSDictionary dictionaryWithObjects:(v29 - 0x80) forKeys:(v29 - 0xa0) count:4];
    goto label_0x3387b4;

label_0x33899c: ;

label_0x3387b4: ;
label_0x33881c: ;
label_0x338860: ;
label_0x33887c: ;
label_0x3388a4: ;
label_0x3388f8: ;
label_0x338914: ;
label_0x33891c: ;
    return (DYVal)DYVal();
}

// [0x3389a0..0x338ed4] // Refs: NSDictionary, NSMutableDictionary, NSNumber, NSString
DYVal hook_or_fn_0x3389a0(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r5, r6, r7, r8, r9, r10, r11, r12, r13, r14, r15, r16, r17, r18;
    DYVal r19, r20, r21, r22, r23, r24, r25, r26, r27, r28, r29, r30, r31, r32, r33, r34;
    DYVal r35, r36, r37, r38, r39, r40, r41, r42, r43, r44, r45, r46, r47, r48, r49, r50;
    DYVal r51, r52, r53, r54, r55, r56, r57, r58, r59, r60, r61, r62, r63, r64, r65, r66;
    DYVal r67, r68, r69, r70, r71, tmp3, tmp4;
    DYVal local_0x10, local_0x150, local_0x50, local_0x90, local_0xd0;
    DYVal stack_chk_guard, v29, v30, v8, v9;
    double d0 = 0.0, d8 = 0.0;
    r1 = [NSDictionary class];
    r2 = DY_SDK_CALL(objc_opt_isKindOfClass, arg1, r1, v30, arg3);
    if (!(r2 & 1)) goto label_0x338a00;
    tmp3 = ((@selector(iconOnlyMode) != 0) ? ((@selector(iconOnlyMode) >= 0) ? 0 : ((v9 - 1) < 4503599627370495)) : (0 + 1));
    tmp4 = ((@selector(iconOnlyMode) <= 0x7ff0000000000000) ? ((@selector(iconOnlyMode) != 0x7ff0000000000000) ? tmp3 : (0 + 1)) : (0 + 1));
    if (!(tmp4 & 1)) goto label_0x338a08;

label_0x338a00: ;
    goto label_0x338ea4;
    r5 = [@[@"account", @"room", @"box"] countByEnumeratingWithState:&local_0x90 objects:(v29 - 0xf0) count:16];
    if (!r5) goto label_0x338ab8;

label_0x338a30: ;
    if ((*v8) == (*v8)) goto label_0x338a40;
    r6 = DY_SDK_CALL(objc_enumerationMutation, @[@"account", @"room", @"box"]);

label_0x338a40: ;
    r7 = [(id)arg1 objectForKey:v8[0]];
    r8 = [NSString class];
    r9 = DY_SDK_CALL(objc_opt_isKindOfClass, r7, r8, v8[0]);
    if (!(r9 & 1)) goto label_0x338aec;
    r10 = [(id)r7 UTF8String];
    r11 = hook_or_fn_0x336d00(r10, r8, v8[0]);
    if (!r11) goto label_0x338aec;
    if (!arg0) goto label_0x338a9c;
    r12 = [(id)arg0 objectForKey:v8[0]];
    r13 = [(id)r12 isEqual:r7];
    if (!r13) goto label_0x338aec;
    if ((0 + 1) < r5) goto label_0x338a34;
    r14 = [@[@"account", @"room", @"box"] countByEnumeratingWithState:&local_0x90 objects:(v29 - 0xf0) count:16];
    if (r14) goto label_0x338a30;

label_0x338ab8: ;
    r15 = [(id)arg1 objectForKey:@"status"];
    r16 = hook_or_fn_0x338ed4(r15, @"status");
    if (((r16 >> 63) & 1)) goto label_0x338a00;
    if (!arg0) goto label_0x338af8;
    r17 = [(id)arg0 mutableCopy];
    goto label_0x338b0c;

label_0x338aec: ;
    goto label_0x338ea0;

label_0x338af8: ;
    r18 = [NSMutableDictionary dictionary];

label_0x338b0c: ;
    r19 = [(id)arg0 objectForKey:@"status"];
    r20 = hook_or_fn_0x338ed4(r19, @"status");
    r21 = [@[@"account", @"room", @"box", @"title", @"roomTitle", @"condition", @"status", @"statusText", @"text", @"giftName"] countByEnumeratingWithState:&local_0x50 objects:&local_0x150 count:16];
    if (!r21) goto label_0x338be0;

label_0x338b60: ;
    if ((*v8) == (*v8)) goto label_0x338b70;
    r22 = DY_SDK_CALL(objc_enumerationMutation, @[@"account", @"room", @"box", @"title", @"roomTitle", @"condition", @"status", @"statusText", @"text", @"giftName"]);

label_0x338b70: ;
    if (r16 >= r20) goto label_0x338b88;
    r23 = [@[@"status", @"statusText", @"text", @"giftName"] containsObject:v8[0]];
    if ((r23 & 1)) goto label_0x338bc8;
    r24 = [(id)arg1 objectForKey:v8[0]];
    r25 = [NSString class];
    r26 = DY_SDK_CALL(objc_opt_isKindOfClass, r24, r25, v8[0]);
    if (!(r26 & 1)) goto label_0x338bc4;
    r27 = [(id)r24 length];
    if (!r27) goto label_0x338bc4;
    r28 = [(id)r24 length];
    if (r28 hi 0x400) goto label_0x338bc4;
    r29 = [(id)r7 setObject:r24 forKey:v8[0]];
    if ((0 + 1) < r21) goto label_0x338b64;
    r30 = [@[@"account", @"room", @"box", @"title", @"roomTitle", @"condition", @"status", @"statusText", @"text", @"giftName"] countByEnumeratingWithState:&local_0x50 objects:&local_0x150 count:16];
    if (r30) goto label_0x338b60;

label_0x338be0: ;
    if (r16 < r20) goto label_0x338c7c;
    r31 = [@[@"succeed", @"diamondCount", @"giftId", @"cashCount", @"reason"] countByEnumeratingWithState:&local_0x10 objects:&local_0xd0 count:16];
    if (!r31) goto label_0x338c7c;

label_0x338c14: ;
    if ((*v8) == (*v8)) goto label_0x338c24;
    r32 = DY_SDK_CALL(objc_enumerationMutation, @[@"succeed", @"diamondCount", @"giftId", @"cashCount", @"reason"]);
    r33 = [(id)arg1 objectForKey:(*v8)[0]];
    r34 = [NSNumber class];
    r35 = DY_SDK_CALL(objc_opt_isKindOfClass, r33, r34, (*v8)[0]);
    if (!(r35 & 1)) goto label_0x338c60;
    r36 = [(id)r33 doubleValue];
    if ((*v8) > 9218868437227405311) goto label_0x338c60;
    r37 = [(id)r7 setObject:r33 forKey:(*v8)[0]];
    if ((0 + 1) < r31) goto label_0x338c18;
    r38 = [@[@"succeed", @"diamondCount", @"giftId", @"cashCount", @"reason"] countByEnumeratingWithState:&local_0x10 objects:&local_0xd0 count:16];
    if (r38) goto label_0x338c14;

label_0x338c7c: ;
    r39 = [(id)arg1 objectForKey:@"consumedDiamondCount"];
    r40 = [(id)arg1 objectForKey:@"consumedGiftCount"];
    r41 = [(id)arg1 objectForKey:@"consumedGiftId"];
    r42 = [(id)arg1 objectForKey:@"consumedGiftName"];
    r43 = [NSNumber class];
    r44 = DY_SDK_CALL(objc_opt_isKindOfClass, r39, r43, @"consumedGiftName");
    if (!(r44 & 1)) goto label_0x338da0;
    r45 = [(id)r39 longLongValue];
    if (r45 != 1) goto label_0x338da0;
    r46 = [NSNumber class];
    r47 = DY_SDK_CALL(objc_opt_isKindOfClass, r40, r46, @"consumedGiftName");
    if (!(r47 & 1)) goto label_0x338da0;
    r48 = [(id)r40 longLongValue];
    if (r48 != 1) goto label_0x338da0;
    r49 = [NSNumber class];
    r50 = DY_SDK_CALL(objc_opt_isKindOfClass, r41, r49, @"consumedGiftName");
    if (!(r50 & 1)) goto label_0x338da0;
    r51 = [(id)r41 longLongValue];
    if (r51 < 1) goto label_0x338da0;
    r52 = [NSString class];
    r53 = DY_SDK_CALL(objc_opt_isKindOfClass, r42, r52, @"consumedGiftName");
    if (!(r53 & 1)) goto label_0x338da0;
    r54 = [(id)r42 length];
    if (!r54) goto label_0x338da0;
    r55 = [(id)r42 length];
    if (r55 hi 0x80) goto label_0x338da0;
    r56 = [(id)r7 setObject:0x801f30 forKey:@"consumedDiamondCount"];
    r57 = [(id)r7 setObject:0x801f30 forKey:@"consumedGiftCount"];
    r58 = [(id)r7 setObject:r41 forKey:@"consumedGiftId"];
    r59 = [(id)r7 setObject:r42 forKey:@"consumedGiftName"];

label_0x338da0: ;
    if (!v8[0]) goto label_0x338db8;
    r60 = [(id)r7 isEqualToDictionary:v8[0]];
    if ((r60 & 1)) goto label_0x338e8c;

label_0x338db8: ;
    r61 = [(id)r7 objectForKey:@"created"];
    if (r61) goto label_0x338e60;
    r62 = [(id)arg1 objectForKey:@"created"];
    r63 = [NSNumber class];
    r64 = DY_SDK_CALL(objc_opt_isKindOfClass, r62, r63, @"created");
    if (!(r64 & 1)) goto label_0x338e24;
    r65 = [(id)r62 doubleValue];
    if (v8 > 9218868437227405311) goto label_0x338e24;
    r66 = [(id)r62 doubleValue];
    if (d0 <= 0.0) goto label_0x338e24;
    r67 = [(id)r62 doubleValue];
    if (d0 ls d8) goto label_0x338ec4;

label_0x338e24: ;
    r68 = [NSNumber numberWithDouble:d0];

label_0x338e40: ;
    r69 = [(id)r7 setObject:r68 forKey:@"created"];
    if (!1) goto label_0x338e58;

label_0x338e60: ;
    r70 = [NSNumber numberWithDouble:d0];
    r71 = [1 setObject:r70 forKey:@"updated"];
    if ((*stack_chk_guard) != v8) goto label_0x338ed0;
    return 1;

label_0x338ec4: ;
    goto label_0x338e40;

label_0x338ed0: ;

label_0x338a08: ;
label_0x338a34: ;
label_0x338a9c: ;
label_0x338b64: ;
label_0x338b88: ;
label_0x338bc4: ;
label_0x338bc8: ;
label_0x338c18: ;
label_0x338c24: ;
label_0x338c60: ;
label_0x338e58: ;
label_0x338e8c: ;
label_0x338ea0: ;
label_0x338ea4: ;
    return (DYVal)DYVal();
}

// [0x338ed4..0x338f04]
DYVal hook_or_fn_0x338ed4(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1;
    r1 = [@[@"waiting", @"skipped", @"condition", @"submitted", @"pageWaiting", @"ended", @"missed", @"result", @"won"] indexOfObject:((arg0 == 0) ? @"" : arg0)];
    return ((r1 != 9223372036854775807) ? r1 : 0);
}

// [0x338f04..0x339218] // Refs: NSArray, NSDictionary, NSMutableArray, NSMutableSet
DYVal hook_or_fn_0x338f04(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12, r13, r14, r15, r16;
    DYVal r17, r18, r19, r20, r21, r22, r23, r24, r25, r26, r27, r28, r29, r30, r31, r32;
    DYVal r33, r34, r35, r36;
    DYVal local_0x30, local_0x70;
    DYVal stack_chk_guard, v8;
    double d0 = 0.0, d8 = 0.0, d9 = 0.0;
    r1 = [NSArray class];
    r2 = DY_SDK_CALL(objc_opt_isKindOfClass, arg0, r1, arg2, arg3);
    if (!(r2 & 1)) goto label_0x3391cc;
    r3 = [(id)arg0 count];
    if (@selector(iconOnlyMode) > 9218868437227405311) goto label_0x3391fc;
    if (r3 hi 0x3e8) goto label_0x3391fc;
    r4 = [NSMutableArray array];
    r5 = [NSMutableSet set];
    r6 = [(id)arg0 countByEnumeratingWithState:&local_0x30 objects:&local_0x70 count:16];
    if (!r6) goto label_0x339104;

label_0x338fb0: ;
    if ((*v8) == @selector(iconOnlyMode)) goto label_0x338fc0;
    r7 = DY_SDK_CALL(objc_enumerationMutation, arg0);

label_0x338fc0: ;
    r8 = [NSDictionary class];
    r9 = DY_SDK_CALL(objc_opt_isKindOfClass, v8[0], r8);
    if (!(r9 & 1)) goto label_0x3390f0;
    r10 = [v8[0] objectForKey:@"updated"];
    r11 = [NSNumber class];
    r12 = DY_SDK_CALL(objc_opt_isKindOfClass, r10, r11, @"updated");
    if (!(r12 & 1)) goto label_0x3390ec;
    r13 = [(id)r10 doubleValue];
    if (v8 > 9218868437227405311) goto label_0x3390ec;
    r14 = [(id)r10 doubleValue];
    if (d0 > d9) goto label_0x3390ec;
    r15 = [(id)r10 doubleValue];
    if (d0 > d8) goto label_0x3390ec;
    r16 = [(id)r10 doubleValue];
    r17 = hook_or_fn_0x3389a0(0, v8[0], @"updated");
    if (!r17) goto label_0x3390e8;
    r18 = [(id)r17 objectForKey:@"account"];
    r19 = [(id)r17 objectForKey:@"room"];
    r20 = [(id)r17 objectForKey:@"box"];
    r21 = [(id)r20 stringWithFormat:@"%@/%@/%@"];
    r22 = [(id)r5 containsObject:r21];
    if ((r22 & 1)) goto label_0x3390d8;
    r23 = [(id)r5 addObject:r21];
    r24 = [(id)r4 addObject:r17];
    if ((0 + 1) < r6) goto label_0x338fb4;
    r25 = [(id)arg0 countByEnumeratingWithState:&local_0x30 objects:&local_0x70 count:16];
    if (r25) goto label_0x338fb0;

label_0x339104: ;
    r26 = [(id)r4 count];
    if (1 >= r26) goto label_0x3391d4;
    if (!-1) goto label_0x3391bc;
    r27 = [(id)r4 objectAtIndex:1];
    r28 = [(id)r27 objectForKey:@"updated"];
    r29 = [(id)r28 doubleValue];
    r30 = [(id)r4 objectAtIndex:(1 - 1)];
    r31 = [(id)r30 objectForKey:@"updated"];
    r32 = [(id)r31 doubleValue];
    if (d8 <= d9) goto label_0x3391bc;
    r33 = [(id)r4 exchangeObjectAtIndex:1 withObjectAtIndex:(1 - 1)];
    if ((-1 + 1)) goto label_0x339138;

label_0x3391bc: ;
    goto label_0x33911c;
    goto label_0x3391fc;
    r34 = NSArray0__struct.count;
    if (r34 ls 0xc8) goto label_0x3391f4;
    r35 = NSArray0__struct.count;
    r36 = [NSArray0__struct removeObjectsInRange:200];
    if ((*stack_chk_guard) != v8) goto label_0x339214;
    return NSArray0__struct;

label_0x339214: ;

label_0x338fb4: ;
label_0x3390d8: ;
label_0x3390e8: ;
label_0x3390ec: ;
label_0x3390f0: ;
label_0x33911c: ;
label_0x339138: ;
label_0x3391cc: ;
label_0x3391d4: ;
label_0x3391f4: ;
label_0x3391fc: ;
    return (DYVal)DYVal();
}

#pragma mark - @implementation DY778REQuietHost

@implementation DY778REQuietHost

// [0x339218..0x33921c]
- (BOOL)shouldAutomaticallyForwardAppearanceMethods {
    return 0;
}

// [0x33921c..0x3392d4]
- (void)loadView {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12, r13;
    r1 = [UIView new];
    r2 = [UIColor clearColor];
    r3 = [(id)r1 setBackgroundColor:r2];
    r4 = [(id)r1 setUserInteractionEnabled:0];
    r5 = [(id)r1 setAccessibilityElementsHidden:1];
    r6 = [(id)r1 setClipsToBounds:1];
    r7 = CALayer.layer;
    r8 = [UIColor clearColor];
    r9 = [(id)r8 CGColor];
    r10 = [(id)r7 setBackgroundColor:r9];
    r11 = [(id)r1 layer];
    r12 = [(id)r11 setMask:r7];
    r13 = [self setView:r1];
    return;
}

// [0x3392d4..0x339384]
- (void)viewDidLayoutSubviews {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10;
    double d0 = 0.0, d1 = 0.0, d2 = 0.0, d3 = 0.0;
    r1 = [super viewDidLayoutSubviews];
    r2 = [CATransaction begin];
    r3 = [CATransaction setDisableActions:1];
    r4 = [self view];
    r5 = [(id)r4 bounds];
    r6 = [self view];
    r7 = [(id)r6 layer];
    r8 = [(id)r7 mask];
    r9 = [(id)r8 setFrame:CGRectMake(d0, d1, d2, d3)];
    r10 = [CATransaction commit];
    return;
}

@end
