// ============================================================================
//  DAIMiniAppAdSkip.mm
//  Subsystem : DAI / Core
//  Hierarchy : DAIMiniAppAdSkip : NSObject
//  Layout    : Binary Class @ 0x883658 | Instance Size: 8 bytes
//  Members   : 0 ivars, 0 properties, 2 methods, 37 helper/hook funcs
//  Class Refs: DAIConfig, DAILiveLocalGift, HTSLivePayGrade, HTSLiveUser_PayGrade, NSArray, NSData, NSDate, NSDictionary (+7 more)
// ============================================================================

#import "DYinsHeaders.h"
#import "HostAppHeaders.h"

#pragma mark - Associated Static Helpers, Block Callbacks & Hook Replacements

// [0x1c01a8..0x1c02e8] // Refs: DAILiveLocalGift
DYVal hook_or_fn_0x1c01a8(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9;
    DYVal v4;
    r1 = DYMsg(objc_getClass("DAILiveLocalGift"), @selector(isCurrentlyActive));
    if (!r1) goto label_0x1c0238;
    r2 = DYCallSDK(os_unfair_lock_lock, 0x88bfa4, arg1, arg2, arg3);
    g_data_0x88d6a0 = (g_data_0x88d6a0 + 1);
    r3 = DYCallSDK(os_unfair_lock_unlock, 0x88bfa4, arg1, arg2, arg3);
    r4 = hook_or_fn_0x1ba994(arg3, @"gift", arg2, arg3);
    if (!r4) goto label_0x1c0268;
    goto label_0x1c0284;

label_0x1c0238: ;
    if (!arg0[0x20][0x8][0x18]) goto label_0x1c02cc;
    r5 = (arg0[0x20][0x8][0x18])(arg1, arg0[0x28], arg2, arg3);
    goto label_0x1c02cc;

label_0x1c0268: ;
    r6 = hook_or_fn_0x1ba994(arg3, @"giftModel");
    r7 = hook_or_fn_0x1badf0(arg2, @"giftModel");
    r8 = hook_or_fn_0x1ba994(arg3, @"toUser");
    r9 = hook_or_fn_0x1b9be8(r6, r7, ((v4 > 1) ? v4 : (0 + 1)), r8);
    return arg1;

label_0x1c0284: ;
label_0x1c02cc: ;
    return (DYVal)DYVal();
}

// [0x1c02e8..0x1c038c] // Refs: DAILiveLocalGift, NSDictionary
DYVal hook_or_fn_0x1c02e8(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8;
    r1 = DYMsg(objc_getClass("DAILiveLocalGift"), @selector(isCurrentlyActive));
    if (!r1) goto label_0x1c035c;
    r2 = DYCallSDK(os_unfair_lock_lock, 0x88bfa4, arg1, arg2, arg3);
    g_data_0x88d6a0 = (g_data_0x88d6a0 + 1);
    r3 = DYCallSDK(os_unfair_lock_unlock, 0x88bfa4, arg1, arg2, arg3);
    r4 = DYMsg(objc_getClass("NSDictionary"), @selector(class));
    r5 = DYCallSDK(objc_opt_isKindOfClass, arg2, r4, arg2, arg3);
    if (!(r5 & 1)) goto label_0x1c036c;
    r6 = DYMsg(arg2, @selector(objectForKeyedSubscript:), @"gift_id");
    r7 = hook_or_fn_0x1badf0(r6, r4, @"gift_id", arg3);
    goto label_0x1c0370;
    if (!r7[0x20][0x8][0x18]) goto label_0x1c0378;
    return (r7[0x20][0x8][0x18])(arg1, r7[0x28], arg2, arg3);
    goto label_0x1c0378;

label_0x1c036c: ;

label_0x1c0370: ;
    r8 = hook_or_fn_0x1b9be8(0, 0, 1, 0);
    return arg1;

label_0x1c035c: ;
label_0x1c0378: ;
    return (DYVal)DYVal();
}

// [0x1c038c..0x1c0460] // Refs: NSArray
DYVal hook_or_fn_0x1c038c(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9;
    DYVal local_0x0, local_0x48;
    DYVal stack_chk_guard, v30, v8;
    (*DYVal(0x88d5f8)) = /* weak */ arg1;
    if (!arg0[0x20][0x8][0x18]) goto label_0x1c03d4;
    r1 = (arg0[0x20][0x8][0x18])(arg1, arg0[0x28], v30, arg3);
    goto label_0x1c03d8;

label_0x1c03d4: ;
    r2 = DYMsg(objc_getClass("NSArray"), @selector(class));
    r3 = DYCallSDK(objc_opt_isKindOfClass, 0, r2);
    if (!(r3 & 1)) goto label_0x1c0444;
    r4 = DYMsg(0, @selector(count));
    if (!r4) goto label_0x1c0444;
    r5 = DYMsg(g_data_0x88d660, @selector(count));
    if (r5 > 4) goto label_0x1c0444;
    r6 = DYMsg(0, @selector(countByEnumeratingWithState:objects:count:), &local_0x0, &local_0x48, 16);
    if (!r6) goto label_0x1c0440;

label_0x1c0410: ;
    if ((*DYVal(v8)) == g_data_0x88d000) goto label_0x1c0420;
    r7 = DYCallSDK(objc_enumerationMutation, 0);
    r8 = hook_or_fn_0x1baa24((*DYVal(v8))[0], 0);
    if ((0 + 1) < r6) goto label_0x1c0414;
    r9 = DYMsg(0, @selector(countByEnumeratingWithState:objects:count:), &local_0x0, &local_0x48, 16);
    if (r9) goto label_0x1c0410;
    if (stack_chk_guard != (*DYVal(v8))) goto label_0x1c045c;
    return 0;

label_0x1c045c: ;

label_0x1c03d8: ;
label_0x1c0414: ;
label_0x1c0420: ;
label_0x1c0440: ;
label_0x1c0444: ;
    return (DYVal)DYVal();
}

// [0x1c0460..0x1c075c] // Refs: DAIConfig, DAILiveLocalGift, NSArray, NSMutableArray
DYVal hook_or_fn_0x1c0460(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12, r13, r14, r15, r16;
    DYVal r17, r18, r19, r20, r21, r22, r23, r24, r25, r26, r27, r28, r29, r30, r31, r32;
    DYVal r33, r34;
    DYVal local_0x40, local_0x80;
    DYVal stack_chk_guard, v30, v8, w1;
    if (!arg0[0x20][0x8][0x18]) goto label_0x1c04a8;
    r1 = (arg0[0x20][0x8][0x18])(arg1, arg0[0x28], v30, arg3);
    goto label_0x1c04ac;

label_0x1c04a8: ;
    r2 = DYMsg(objc_getClass("DAILiveLocalGift"), @selector(isCurrentlyActive));
    if (!r2) goto label_0x1c070c;
    r3 = DYMsg(objc_getClass("DAIConfig"), @selector(shared));
    r4 = DYMsg(r3, @selector(liveLocalSyncRankEnabled));
    if (r4 < 0) goto label_0x1c0708;
    r5 = DYMsg(objc_getClass("NSArray"), @selector(class));
    r6 = DYCallSDK(objc_opt_isKindOfClass, 0, r5);
    if (!(r6 & 1)) goto label_0x1c0708;
    r7 = DYMsg(0, @selector(count));
    if (!r7) goto label_0x1c070c;
    r8 = DYMsg(0, @selector(firstObject));
    if (!r8) goto label_0x1c0744;
    r9 = DYCallSDK(objc_opt_respondsToSelector, r8, @selector(copyWithZone:));
    if (!(r9 & 1)) goto label_0x1c0744;
    r10 = DYMsg(r8, @selector(copy));
    if (!r10) goto label_0x1c0744;
    r11 = hook_or_fn_0x1bbdec(r10, @selector(copyWithZone:));
    if (!r11) goto label_0x1c0550;
    r12 = hook_or_fn_0x1bb10c(r10, @"user", r11);

label_0x1c0550: ;
    r13 = hook_or_fn_0x1bb10c(r10, @"rank", 0x801270);
    r14 = DYMsg(objc_getClass("NSNumber"), @selector(numberWithLongLong:), g_data_0x88d680);
    r15 = hook_or_fn_0x1bb10c(r10, @"score", r14);
    r16 = DYMsg(objc_getClass("NSString"), @selector(stringWithFormat:), @"%lld 钻");
    r17 = hook_or_fn_0x1bb10c(r10, @"gapDescription", r16);
    r18 = DYMsg(objc_getClass("NSMutableArray"), @selector(arrayWithObject:), r10);
    r19 = hook_or_fn_0x1bbdf4(r18, @"gapDescription", r10);
    r20 = hook_or_fn_0x1ba994(r19, @"userID", r10);
    r21 = hook_or_fn_0x1bae30(r20, @"userID", r10);
    r22 = DYMsg(0, @selector(countByEnumeratingWithState:objects:count:), &local_0x40, &local_0x80, 16);
    if (!r22) goto label_0x1c06ec;

label_0x1c0630: ;
    if ((*DYVal(v8)) == @selector(iconOnlyMode)) goto label_0x1c0640;
    r23 = DYCallSDK(objc_enumerationMutation, 0);

label_0x1c0640: ;
    r24 = hook_or_fn_0x1ba994(v8[0], @"user");
    r25 = hook_or_fn_0x1ba994(r24, @"id_p");
    if (r25) goto label_0x1c0690;
    r26 = hook_or_fn_0x1ba994(r24, @"userID");

label_0x1c0690: ;
    r27 = hook_or_fn_0x1bae30();
    if (!(r25 == 0)) goto label_0x1c06b0;
    r28 = DYMsg(r21, @selector(length));
    if (!r28) goto label_0x1c06c4;
    r29 = DYMsg(r27, @selector(isEqualToString:), r21);
    if ((r29 & 1)) goto label_0x1c06cc;

label_0x1c06c4: ;
    r30 = DYMsg(r18, @selector(addObject:), v8[0]);
    if ((0 + 1) < r22) goto label_0x1c0634;
    r31 = DYMsg(0, @selector(countByEnumeratingWithState:objects:count:), &local_0x40, &local_0x80, 16);
    if (r31) goto label_0x1c0630;
    goto label_0x1c0748;
    if (stack_chk_guard != v8) goto label_0x1c0730;
    return 0;

label_0x1c0730: ;
    if (w1 != 1) goto label_0x1c0758;
    r32 = DYCallSDK(objc_begin_catch);
    r33 = DYCallSDK(objc_end_catch, r32);

label_0x1c0744: ;
    if (1) goto label_0x1c070c;
    goto label_0x1c0714;

label_0x1c0758: ;
    r34 = __Unwind_Resume();

label_0x1c04ac: ;
label_0x1c0634: ;
label_0x1c06b0: ;
label_0x1c06cc: ;
label_0x1c06ec: ;
label_0x1c0708: ;
label_0x1c070c: ;
label_0x1c0714: ;
label_0x1c0748: ;
    return (DYVal)DYVal();
}

// [0x1c075c..0x1c07bc] // Refs: DAILiveLocalGift
DYVal hook_or_fn_0x1c075c(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2;
    r1 = DYMsg(objc_getClass("DAILiveLocalGift"), @selector(isWealthLevelActive));
    return (g_data_0x88b630)(0x88b630, arg1, arg2, arg3);
    if (!r1) goto label_0x1c0794;
    if ((g_data_0x88b630 & 1)) goto label_0x1c0794;
    r2 = hook_or_fn_0x1c2b04(arg1, arg1, arg2, arg3);
    if (!(r2 & 1)) goto label_0x1c0794;
    goto label_0x1c07ac;
    if (!DYVal(1)[0x20][0x8][0x18]) goto label_0x1c07a8;
    return (DYVal(1)[0x20][0x8][0x18])(arg1, DYVal(1)[0x28], arg2, arg3);
    goto label_0x1c07ac;

label_0x1c07a8: ;
    return 0;

label_0x1c0794: ;
label_0x1c07ac: ;
    return (DYVal)DYVal();
}

// [0x1c07bc..0x1c0b88] // Refs: DAIConfig, DAILiveLocalGift, HTSLivePayGrade, HTSLiveUser_PayGrade
DYVal hook_or_fn_0x1c07bc(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12, r13, r14, r15, r16;
    DYVal r17, r18, r19, r20, r21, r22, r23, r24, r25, r26, r27, r28, r29, r30, r31, r32;
    DYVal r33, r34, r35, r36, r37, r38, r39, r40, r41, r42, r43, r44;
    DYVal local_0x30, local_0x70;
    DYVal stack_chk_guard, v0, v30, v8, w1;
    if (!arg0[0x20][0x8][0x18]) goto label_0x1c0804;
    r1 = (arg0[0x20][0x8][0x18])(arg1, arg0[0x28], v30, arg3);
    goto label_0x1c0808;

label_0x1c0804: ;
    r2 = DYMsg(objc_getClass("DAILiveLocalGift"), @selector(isWealthLevelActive));
    return (g_data_0x88b630)(0x88b630);
    if (!r2) goto label_0x1c0b34;
    if ((g_data_0x88b630 & 1)) goto label_0x1c0b34;
    r3 = hook_or_fn_0x1c2b04(arg1);
    if (!r3) goto label_0x1c0b34;
    g_data_0x88b630 = 1;
    r4 = DYMsg(objc_getClass("DAIConfig"), @selector(shared));
    r5 = DYMsg(r4, @selector(liveLocalWealthLevel));
    if (!0) goto label_0x1c0878;
    r6 = DYCallSDK(objc_opt_respondsToSelector, 0, @selector(copyWithZone:));
    if (!(r6 & 1)) goto label_0x1c0878;
    r7 = DYMsg(0, @selector(copy));
    if (r7) goto label_0x1c08a4;

label_0x1c0878: ;
    if (DYCallSDK(NSClassFromString, @"HTSLiveUser_PayGrade")) goto label_0x1c0898;
    if (!DYCallSDK(NSClassFromString, @"HTSLivePayGrade")) goto label_0x1c0b7c;

label_0x1c0898: ;
    r8 = DYMsg(DYMsg(v0, @selector(alloc)), @selector(init));
    if (!r8) goto label_0x1c0b24;

label_0x1c08a4: ;
    r9 = hook_or_fn_0x1bbfd8(r5);
    r10 = DYMsg(@[@"newImIconWithLevel", @"imIconWithLevel", @"newLiveIcon", @"liveIcon", @"icon"], @selector(countByEnumeratingWithState:objects:count:), &local_0x30, &local_0x70, 16);
    if (!r10) goto label_0x1c09b0;

label_0x1c08dc: ;
    if (g_data_0x85e000 == (*DYVal(v8))) goto label_0x1c08f4;
    r11 = DYCallSDK(objc_enumerationMutation, @[@"newImIconWithLevel", @"imIconWithLevel", @"newLiveIcon", @"liveIcon", @"icon"]);

label_0x1c08f4: ;
    r12 = hook_or_fn_0x1ba994(r8, v8[0]);
    if (!r12) goto label_0x1c093c;
    r13 = DYCallSDK(objc_opt_respondsToSelector, r12, @selector(copyWithZone:));
    if (!(r13 & 1)) goto label_0x1c093c;
    r14 = DYMsg(r12, @selector(copy));
    r15 = hook_or_fn_0x1c27dc(r14, r5);
    r16 = hook_or_fn_0x1bb10c(r8, v8[0], r14);
    goto label_0x1c097c;

label_0x1c093c: ;
    if (!r9) goto label_0x1c097c;
    r17 = DYMsg(v8[0], @selector(isEqualToString:), @"newImIconWithLevel");
    if ((r17 & 1)) goto label_0x1c0968;
    r18 = DYMsg(v8[0], @selector(isEqualToString:), @"newLiveIcon");
    if (!r18) goto label_0x1c097c;
    r19 = DYMsg(r9, @selector(copy));
    r20 = hook_or_fn_0x1bb10c(r8, v8[0], r19);
    if ((0 + 1) < r10) goto label_0x1c08e8;
    goto label_0x1c09a0;
    if (v8[0] != 1) goto label_0x1c0b84;
    r21 = DYCallSDK(objc_begin_catch, r12, v8[0], r19);
    r22 = DYCallSDK(objc_end_catch, r21, v8[0], r19);
    goto label_0x1c097c;
    r23 = DYMsg(@[@"newImIconWithLevel", @"imIconWithLevel", @"newLiveIcon", @"liveIcon", @"icon"], @selector(countByEnumeratingWithState:objects:count:), &local_0x30, &local_0x70, 16);
    if (r23) goto label_0x1c08dc;

label_0x1c09b0: ;
    r24 = DYMsg(objc_getClass("NSNumber"), @selector(numberWithInteger:), r5);
    r25 = hook_or_fn_0x1bb10c(r8, @"level", r24);
    r26 = DYMsg(objc_getClass("NSNumber"), @selector(numberWithInteger:), r5);
    r27 = hook_or_fn_0x1bb10c(r8, @"gradeLevel", r26);
    r28 = DYMsg(objc_getClass("NSNumber"), @selector(numberWithLongLong:), (((*DYVal(v8)) > 0x186a0) ? (*DYVal(v8)) : 0x186a0));
    r29 = hook_or_fn_0x1bb10c(r8, @"score", r28);
    r30 = DYMsg(objc_getClass("NSNumber"), @selector(numberWithLongLong:), (((*DYVal(v8)) > 0x186a0) ? (*DYVal(v8)) : 0x186a0));
    r31 = hook_or_fn_0x1bb10c(r8, @"totalDiamondCount", r30);
    r32 = DYMsg(objc_getClass("NSNumber"), @selector(numberWithLongLong:), r30);
    r33 = hook_or_fn_0x1bb10c(r8, @"thisGradeMinDiamond", r32);
    r34 = DYMsg(objc_getClass("NSNumber"), @selector(numberWithLongLong:), ((*DYVal(v8)) + 0x186a0));
    r35 = hook_or_fn_0x1bb10c(r8, @"thisGradeMaxDiamond", r34);
    r36 = DYMsg(objc_getClass("NSNumber"), @selector(numberWithLongLong:), ((*DYVal(v8)) + 0x186a0));
    r37 = hook_or_fn_0x1bb10c(r8, @"nextDiamond", r36);
    r38 = DYMsg(objc_getClass("NSString"), @selector(stringWithFormat:), @"%ld级");
    r39 = hook_or_fn_0x1bb10c(r8, @"gradeDescribe", r38);
    (*DYVal(0x88b630)) = 0;
    if (r8) goto label_0x1c0b38;
    if (stack_chk_guard != 0x88b630) goto label_0x1c0b54;
    return 0;

label_0x1c0b54: ;
    if (w1 != 1) goto label_0x1c0b84;
    r40 = DYCallSDK(objc_begin_catch);
    r41 = DYCallSDK(objc_end_catch, r40);
    goto label_0x1c0878;
    if (w1 != 1) goto label_0x1c0b84;
    r42 = DYCallSDK(objc_begin_catch, r41);
    r43 = DYCallSDK(objc_end_catch, r42);

label_0x1c0b7c: ;
    goto label_0x1c0b24;

label_0x1c0b84: ;
    r44 = __Unwind_Resume();

label_0x1c0808: ;
label_0x1c08e8: ;
label_0x1c0968: ;
label_0x1c097c: ;
label_0x1c09a0: ;
label_0x1c0b24: ;
label_0x1c0b34: ;
label_0x1c0b38: ;
    return (DYVal)DYVal();
}

// [0x1c0b88..0x1c0bf4] // Refs: DAIConfig, DAILiveLocalGift
DYVal hook_or_fn_0x1c0b88(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4;
    r1 = DYMsg(objc_getClass("DAILiveLocalGift"), @selector(isWealthLevelActive));
    if (!r1) goto label_0x1c0bcc;
    r2 = hook_or_fn_0x1c2b04(arg1, arg1, arg2, arg3);
    if (!r2) goto label_0x1c0bcc;
    r3 = DYMsg(objc_getClass("DAIConfig"), @selector(shared));
    r4 = DYMsg(r3, @selector(liveLocalWealthLevel));
    goto label_0x1c0be4;
    if (!r4[0x20][0x8][0x18]) goto label_0x1c0be0;
    return (r4[0x20][0x8][0x18])(arg1, r4[0x28], arg2, arg3);
    goto label_0x1c0be4;

label_0x1c0be0: ;
    return 0;

label_0x1c0bcc: ;
label_0x1c0be4: ;
    return (DYVal)DYVal();
}

// [0x1c0bf4..0x1c0c54] // Refs: DAIConfig, DAILiveLocalGift
DYVal hook_or_fn_0x1c0bf4(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3;
    r1 = DYMsg(objc_getClass("DAILiveLocalGift"), @selector(isWealthLevelActive));
    if (!r1) goto label_0x1c0c2c;
    r2 = DYMsg(objc_getClass("DAIConfig"), @selector(shared));
    r3 = DYMsg(r2, @selector(liveLocalWealthLevel));
    goto label_0x1c0c44;
    if (!r3[0x20][0x8][0x18]) goto label_0x1c0c40;
    return (r3[0x20][0x8][0x18])(arg1, r3[0x28], arg2, arg3);
    goto label_0x1c0c44;

label_0x1c0c40: ;
    return 0;

label_0x1c0c2c: ;
label_0x1c0c44: ;
    return (DYVal)DYVal();
}

// [0x1c0c54..0x1c0cc8] // Refs: DAIConfig, DAILiveLocalGift
DYVal hook_or_fn_0x1c0c54(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3;
    DYVal v22;
    r1 = DYMsg(objc_getClass("DAILiveLocalGift"), @selector(isWealthLevelActive));
    if (!r1) goto label_0x1c0ca0;
    r2 = DYMsg(objc_getClass("DAIConfig"), @selector(shared));
    r3 = DYMsg(r2, @selector(liveLocalWealthLevel));
    goto label_0x1c0cb8;
    if (!((v22 > 0x186a0) ? DYVal(v22 ) : DYVal(0x186a0))[0x20][0x8][0x18]) goto label_0x1c0cb4;
    return (((v22 > 0x186a0) ? DYVal(v22 ) : DYVal(0x186a0))[0x20][0x8][0x18])(arg1, ((v22 > 0x186a0) ? DYVal(v22 ) : DYVal(0x186a0))[0x28], arg2, arg3);
    goto label_0x1c0cb8;

label_0x1c0cb4: ;
    return 0;

label_0x1c0ca0: ;
label_0x1c0cb8: ;
    return (DYVal)DYVal();
}

// [0x1c0cc8..0x1c0d60] // Refs: DAIConfig, DAILiveLocalGift, NSString
DYVal hook_or_fn_0x1c0cc8(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5;
    r1 = DYMsg(objc_getClass("DAILiveLocalGift"), @selector(isWealthLevelActive));
    if (!r1) goto label_0x1c0d28;
    r2 = DYMsg(objc_getClass("DAIConfig"), @selector(shared));
    r3 = DYMsg(r2, @selector(liveLocalWealthLevel));
    r4 = DYMsg(objc_getClass("NSString"), @selector(stringWithFormat:), @"%ld级");
    goto label_0x1c0d50;
    if (!r4[0x20][0x8][0x18]) goto label_0x1c0d48;
    r5 = (r4[0x20][0x8][0x18])(arg1, r4[0x28], @"%ld级", arg3);
    goto label_0x1c0d50;

label_0x1c0d48: ;
    return @"";

label_0x1c0d28: ;
label_0x1c0d50: ;
    return (DYVal)DYVal();
}

// [0x1c0d60..0x1c0da8] // Refs: DAILiveLocalGift
DYVal hook_or_fn_0x1c0d60(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1;
    r1 = DYMsg(objc_getClass("DAILiveLocalGift"), @selector(isWealthLevelActive));
    if (!(r1 & 1)) goto label_0x1c0d80;
    goto label_0x1c0d98;
    if (!DYVal(1)[0x20][0x8][0x18]) goto label_0x1c0d94;
    return (DYVal(1)[0x20][0x8][0x18])(arg1, DYVal(1)[0x28], arg2, arg3);
    goto label_0x1c0d98;

label_0x1c0d94: ;
    return 0;

label_0x1c0d80: ;
label_0x1c0d98: ;
    return (DYVal)DYVal();
}

// [0x1c0da8..0x1c0e90] // Refs: DAIConfig, DAILiveLocalGift
DYVal hook_or_fn_0x1c0da8(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11;
    if (!arg0[0x20][0x8][0x18]) goto label_0x1c0de0;
    r1 = (arg0[0x20][0x8][0x18])(arg1, arg0[0x28], arg2, arg3);
    goto label_0x1c0de4;

label_0x1c0de0: ;
    r2 = DYMsg(objc_getClass("DAILiveLocalGift"), @selector(isWealthLevelActive));
    return (g_data_0x88b630)(0x88b630);
    if (!r2) goto label_0x1c0e70;
    if ((g_data_0x88b630 & 1)) goto label_0x1c0e70;
    g_data_0x88b630 = 1;
    r3 = DYMsg(objc_getClass("DAIConfig"), @selector(shared));
    r4 = DYMsg(r3, @selector(liveLocalWealthLevel));
    if (!0) goto label_0x1c0e54;
    r5 = DYCallSDK(objc_opt_respondsToSelector, 0, @selector(copyWithZone:));
    if (!(r5 & 1)) goto label_0x1c0e54;
    r6 = DYMsg(0, @selector(copy));
    if (!r6) goto label_0x1c0e54;
    r7 = hook_or_fn_0x1c27dc(r6, r4);
    g_data_0x88b630 = 0;
    goto label_0x1c0e78;
    if (r4 != 1) goto label_0x1c0e8c;
    r8 = DYCallSDK(objc_begin_catch, r7, r4);
    r9 = DYCallSDK(objc_end_catch, r8, r4);

label_0x1c0e54: ;
    r10 = hook_or_fn_0x1bbfd8(r4);
    g_data_0x88b630 = 0;
    if (r10) goto label_0x1c0e78;
    return 0;

label_0x1c0e8c: ;
    r11 = __Unwind_Resume();

label_0x1c0de4: ;
label_0x1c0e70: ;
label_0x1c0e78: ;
    return (DYVal)DYVal();
}

// [0x1c0e90..0x1c0ef0] // Refs: DAIConfig, DAILiveLocalGift
DYVal hook_or_fn_0x1c0e90(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3;
    r1 = DYMsg(objc_getClass("DAILiveLocalGift"), @selector(isWealthLevelActive));
    if (!r1) goto label_0x1c0ec8;
    r2 = DYMsg(objc_getClass("DAIConfig"), @selector(shared));
    r3 = DYMsg(r2, @selector(liveLocalWealthLevel));
    goto label_0x1c0ee0;
    if (!r3[0x20][0x8][0x18]) goto label_0x1c0edc;
    return (r3[0x20][0x8][0x18])(arg1, r3[0x28], arg2, arg3);
    goto label_0x1c0ee0;

label_0x1c0edc: ;
    return 0;

label_0x1c0ec8: ;
label_0x1c0ee0: ;
    return (DYVal)DYVal();
}

// [0x1c0ef0..0x1c0fd8] // Refs: DAIConfig, DAILiveLocalGift, NSString
DYVal hook_or_fn_0x1c0ef0(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9;
    if (!arg0[0x20][0x8][0x18]) goto label_0x1c0f28;
    r1 = (arg0[0x20][0x8][0x18])(arg1, arg0[0x28], arg2, arg3);
    goto label_0x1c0f2c;

label_0x1c0f28: ;
    r2 = DYMsg(objc_getClass("DAILiveLocalGift"), @selector(isWealthLevelActive));
    return (g_data_0x88b630)(0x88b630);
    if (!r2) goto label_0x1c0f8c;
    if ((g_data_0x88b630 & 1)) goto label_0x1c0f8c;
    g_data_0x88b630 = 1;
    r3 = DYMsg(objc_getClass("DAIConfig"), @selector(shared));
    r4 = DYMsg(r3, @selector(liveLocalWealthLevel));
    r5 = DYMsg(objc_getClass("NSString"), @selector(class));
    r6 = DYCallSDK(objc_opt_isKindOfClass, 0, r5);
    if (!(r6 & 1)) goto label_0x1c0f98;
    r7 = hook_or_fn_0x1c26ac(0, r4);
    goto label_0x1c0fc0;
    goto label_0x1c0fc4;

label_0x1c0f98: ;
    if (!0) goto label_0x1c0fac;
    r8 = hook_or_fn_0x1c27dc(0, 0);
    goto label_0x1c0fc0;

label_0x1c0fac: ;
    r9 = hook_or_fn_0x1bbfd8(0);

label_0x1c0fc0: ;
    g_data_0x88b630 = 0;
    return r9;

label_0x1c0f2c: ;
label_0x1c0f8c: ;
label_0x1c0fc4: ;
    return (DYVal)DYVal();
}

// [0x1c0fd8..0x1c1240] // Refs: DAIConfig, DAILiveLocalGift, NSData
DYVal hook_or_fn_0x1c0fd8(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12, r13, r14, r15, r16;
    DYVal r17, r18, r19, r20;
    DYVal v10, v9, w8;
    return (g_data_0x88b648)(0x88b648, arg1, arg2, arg3);
    if ((g_data_0x88b648 & 1)) goto label_0x1c1200;
    r1 = DYMsg(objc_getClass("DAILiveLocalGift"), @selector(isWealthLevelActive));
    if (!r1) goto label_0x1c1200;
    r2 = DYMsg(objc_getClass("NSData"), @selector(class));
    r3 = DYCallSDK(objc_opt_isKindOfClass, arg2, r2, arg2, arg3);
    if (!(r3 & 1)) goto label_0x1c1200;
    r4 = DYMsg(arg2, @selector(bytes));
    r5 = DYMsg(arg2, @selector(length));
    if (!r4) goto label_0x1c109c;
    if (r5 < 16) goto label_0x1c109c;
    r6 = DYCallSDK(memmem, r4, r5, "\"msg_id\"", 8);
    if (r6) goto label_0x1c1098;
    r7 = DYCallSDK(memmem, r4, r5, "\"chat_id\"", 9);
    if (r7) goto label_0x1c1098;
    r8 = DYCallSDK(memmem, r4, r5, "\"comment_id\"", 12);
    if (!r8) goto label_0x1c11e4;

label_0x1c1098: ;

label_0x1c109c: ;
    if (!r4) goto label_0x1c1200;

label_0x1c10a0: ;
    if (!w8) goto label_0x1c1200;
    if ((r5 - 16) > v9) goto label_0x1c1200;
    r9 = DYCallSDK(memmem, r4, r5, "pay_grade", 9);
    if (r9) goto label_0x1c112c;
    r10 = DYCallSDK(memmem, r4, r5, "grade_level", 11);
    if (r10) goto label_0x1c112c;
    r11 = DYCallSDK(memmem, r4, r5, "honor_level", 11);
    if (r11) goto label_0x1c112c;
    r12 = DYCallSDK(memmem, r4, r5, "badge_image_list", 16);
    if (r12) goto label_0x1c112c;
    r13 = DYCallSDK(memmem, r4, r5, "public_area_badge", 17);
    if (!r13) goto label_0x1c1200;
    g_data_0x88b648 = 1;
    if (!arg0[0x20][0x8][0x18]) goto label_0x1c11d8;
    r14 = (arg0[0x20][0x8][0x18])(arg1, arg0[0x28], arg2, 17);
    if (!r14) goto label_0x1c11dc;
    r15 = hook_or_fn_0x1c17e4(r14, arg0[0x28], arg2, 17);
    r16 = DYMsg(objc_getClass("DAIConfig"), @selector(shared));
    r17 = DYMsg(r16, @selector(liveLocalWealthLevel));
    r18 = hook_or_fn_0x1c1940(r14, r15, ((v10 == 0) ? DYVal(@"" ) : DYVal(v10)), ((0x88d650 == 0) ? DYVal(@"" ) : DYVal(0x88d650)));
    if (!r18) goto label_0x1c11d0;
    g_data_0x88d6a8 = (g_data_0x88d6a8 + 1);
    goto label_0x1c11dc;

label_0x1c11d8: ;

label_0x1c11dc: ;
    g_data_0x88b648 = 0;
    goto label_0x1c122c;

label_0x1c11e4: ;
    r19 = DYCallSDK(memmem, r17, r5, "\"display_text\"", 14);
    if (r17) goto label_0x1c10a0;
    if (!r16[0x20][0x8][0x18]) goto label_0x1c1228;
    r20 = (r16[0x20][0x8][0x18])(arg1, r16[0x28], arg2, r15);
    goto label_0x1c122c;

label_0x1c1228: ;
    return 0;

label_0x1c112c: ;
label_0x1c11d0: ;
label_0x1c1200: ;
label_0x1c122c: ;
    return (DYVal)DYVal();
}

// [0x1c1240..0x1c12c4]
DYVal hook_or_fn_0x1c1240(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3;
    if (!arg0[0x20][0x8][0x18]) goto label_0x1c12b0;
    r1 = (arg0[0x20][0x8][0x18])(arg1, arg0[0x28], arg2, arg3);
    if (!r1) goto label_0x1c12b4;
    (*DYVal(0x88d600)) = /* weak */ r1;
    if (g_data_0x88d640) goto label_0x1c12b4;
    r2 = DYMsg(r1, @selector(class));
    r3 = DYCallSDK(NSStringFromClass, r2, r1, arg2, arg3);
    g_data_0x88d640 = r3;
    goto label_0x1c12b4;

label_0x1c12b0: ;
    return 0;

label_0x1c12b4: ;
    return (DYVal)DYVal();
}

// [0x1c12c4..0x1c13bc] // GlobalBlock struct @ 0x7400f0 | Refs: NSMutableArray
DYVal __global_block_invoke_0x1c12c4(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11;
    DYVal local_0x0, local_0x2c;
    r1 = DYCallSDK(objc_copyClassList, &local_0x2c, arg1, arg2, arg3);
    r2 = DYMsg(objc_getClass("NSMutableArray"), @selector(array));
    if (!r1) goto label_0x1c138c;

label_0x1c1324: ;
    if (0 >= 0) goto label_0x1c1388;
    r3 = DYCallSDK(class_getName, r1[0]);
    if (!r3) goto label_0x1c1380;
    r4 = DYCallSDK(strncmp, r3, "IESLive", 7);
    if (!r4) goto label_0x1c1354;
    r5 = DYCallSDK(strncmp, r3, "HTSLive", 7);
    if (r5) goto label_0x1c1380;
    r6 = DYCallSDK(strstr, r3, "GiftPanel", 7);
    if (r6) goto label_0x1c1378;
    r7 = DYCallSDK(strstr, r3, "GiftModule", 7);
    if (r7) goto label_0x1c1378;
    r8 = DYCallSDK(strstr, r3, "GiveGift", 7);
    if (!r8) goto label_0x1c1380;

label_0x1c1378: ;
    r9 = DYMsg(r2, @selector(addObject:), r1[0]);

label_0x1c1380: ;
    goto label_0x1c1324;
    r10 = DYCallSDK(free, r1);
    r11 = DYCallSDK(dispatch_async, dispatch_main_q, &local_0x0);
    return r2;

label_0x1c1354: ;
label_0x1c1388: ;
label_0x1c138c: ;
    return (DYVal)DYVal();
}

// [0x1c13bc..0x1c1740] // Refs: NSMutableSet, NSString
DYVal hook_or_fn_0x1c13bc(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12, r13, r14, r15, r16;
    DYVal r17, r18, r19, r20, r21, r22, r23, r24, r25, r26, r27, r28, r29, r30, r31, r32;
    DYVal r33, r34, r35, r36;
    DYVal local_0x100, local_0x140, local_0x180, local_0x200, local_0x40, local_0x70, local_0xb0, local_0xe0;
    DYVal stack_chk_guard, v10, v29, v8;
    r1 = DYMsg(objc_getClass("NSMutableSet"), @selector(set));
    r2 = DYMsg(arg0[0x20], @selector(countByEnumeratingWithState:objects:count:), &local_0x140, (v29 - 0xf0), 16);
    if (!r2) goto label_0x1c1700;

label_0x1c1438: ;

label_0x1c143c: ;
    if ((*DYVal(v8)) == (*DYVal(r2))) goto label_0x1c1454;
    r3 = DYCallSDK(objc_enumerationMutation, arg0[0x20]);

label_0x1c1454: ;
    if (0 > 13) goto label_0x1c1700;
    r4 = DYCallSDK(class_getName, DYVal(0)[v10]);
    if (!r4) goto label_0x1c16dc;
    r5 = DYMsg(objc_getClass("NSString"), @selector(stringWithUTF8String:), r4);
    r6 = DYMsg(@[@"hidePanel", @"hideGiftPanel", @"dismissGiftPanel", @"closeGiftPanel", @"hideGiftView", @"dismissPanel"], @selector(countByEnumeratingWithState:objects:count:), &local_0x100, &local_0x200, 16);
    if (!r6) goto label_0x1c15b4;

label_0x1c14b8: ;

label_0x1c14bc: ;
    if ((*DYVal(v8)) == @selector(iconOnlyMode)) goto label_0x1c14d4;
    r7 = DYCallSDK(objc_enumerationMutation, @[@"hidePanel", @"hideGiftPanel", @"dismissGiftPanel", @"closeGiftPanel", @"hideGiftView", @"dismissPanel"]);

label_0x1c14d4: ;
    r8 = DYCallSDK(NSSelectorFromString, v8[0]);
    r9 = DYCallSDK(class_getInstanceMethod, DYVal(0)[v10], r8);
    if (!r9) goto label_0x1c1590;
    r10 = DYMsg(objc_getClass("NSString"), @selector(stringWithFormat:), @"%@|%@");
    r11 = DYMsg(r1, @selector(containsObject:), r10);
    if ((r11 & 1)) goto label_0x1c158c;
    r12 = DYCallSDK(method_getImplementation, r9, r8, r10);
    r13 = DYCallSDK(imp_implementationWithBlock, &local_0xb0, r8, r10);
    r14 = hook_or_fn_0x1cb920(DYVal(0)[v10], r8, 0, 118);
    if (!r14) goto label_0x1c1584;
    *(&local_0xe0 + 0x18) = r14;
    r15 = DYMsg(r1, @selector(addObject:), r10);
    r16 = hook_or_fn_0x1bda28(r5, v8[0], @"(防送礼关栏)", 118);
    goto label_0x1c1588;
    r17 = DYCallSDK(imp_removeBlock, r13, v8[0], @"(防送礼关栏)", 118);
    r18 = __Block_object_dispose(&local_0xe0, 8, @"(防送礼关栏)", 118);
    if ((0 + 1) < r6) goto label_0x1c14bc;
    r19 = DYMsg(@[@"hidePanel", @"hideGiftPanel", @"dismissGiftPanel", @"closeGiftPanel", @"hideGiftView", @"dismissPanel"], @selector(countByEnumeratingWithState:objects:count:), &local_0x100, &local_0x200, 16);
    if (r19) goto label_0x1c14b8;
    r20 = DYMsg(@[@"hidePanel:", @"hideGiftPanel:", @"hidePanelWithAnimated:", @"hideGiftPanelWithAnimated:", @"dismissPanelWithAnimated:"], @selector(countByEnumeratingWithState:objects:count:), &local_0x70, &local_0x180, 16);
    if (!r20) goto label_0x1c16d8;

label_0x1c15dc: ;
    if ((*DYVal(v8)) == (*(0 + 1))) goto label_0x1c15f4;
    r21 = DYCallSDK(objc_enumerationMutation, @[@"hidePanel:", @"hideGiftPanel:", @"hidePanelWithAnimated:", @"hideGiftPanelWithAnimated:", @"dismissPanelWithAnimated:"]);

label_0x1c15f4: ;
    r22 = DYCallSDK(NSSelectorFromString, v8[0]);
    r23 = DYCallSDK(class_getInstanceMethod, DYVal(0)[v10], r22);
    if (!r23) goto label_0x1c16b4;
    r24 = DYMsg(objc_getClass("NSString"), @selector(stringWithFormat:), @"%@|%@");
    r25 = DYMsg(r1, @selector(containsObject:), r24);
    if ((r25 & 1)) goto label_0x1c16b0;
    r26 = DYCallSDK(method_getImplementation, r23, r22, r24);
    r27 = DYCallSDK(imp_implementationWithBlock, &local_0x40, r22, r24);
    r28 = hook_or_fn_0x1cb920(DYVal(0)[v10], r22, 0, 118);
    if (!r28) goto label_0x1c16a8;
    *(&local_0xe0 + 0x18) = r28;
    r29 = DYMsg(r1, @selector(addObject:), r24);
    r30 = hook_or_fn_0x1bda28(r5, v8[0], @"(防送礼关栏)", 118);
    goto label_0x1c16ac;
    r31 = DYCallSDK(imp_removeBlock, r27, v8[0], @"(防送礼关栏)", 118);
    r32 = __Block_object_dispose(&local_0xe0, 8, @"(防送礼关栏)", 118);
    if ((0 + 1) < r20) goto label_0x1c15e0;
    r33 = DYMsg(@[@"hidePanel:", @"hideGiftPanel:", @"hidePanelWithAnimated:", @"hideGiftPanelWithAnimated:", @"dismissPanelWithAnimated:"], @selector(countByEnumeratingWithState:objects:count:), &local_0x70, &local_0x180, 16);
    if (r33) goto label_0x1c15dc;

label_0x1c16dc: ;
    if ((v10 + 1) < v8) goto label_0x1c143c;
    r34 = DYMsg(arg0[0x20], @selector(countByEnumeratingWithState:objects:count:), &local_0x140, (v29 - 0xf0), 16);
    if (r34) goto label_0x1c1438;
    if (stack_chk_guard != r34) goto label_0x1c171c;
    return r1;

label_0x1c171c: ;
    goto label_0x1c172c;
    goto label_0x1c172c;
    goto label_0x1c172c;

label_0x1c172c: ;
    r35 = __Block_object_dispose(&local_0xe0, 8);
    goto label_0x1c173c;
    r36 = __Unwind_Resume(r35, 8);

label_0x1c1584: ;
label_0x1c1588: ;
label_0x1c158c: ;
label_0x1c1590: ;
label_0x1c15b4: ;
label_0x1c15e0: ;
label_0x1c16a8: ;
label_0x1c16ac: ;
label_0x1c16b0: ;
label_0x1c16b4: ;
label_0x1c16d8: ;
label_0x1c1700: ;
label_0x1c173c: ;
    return (DYVal)DYVal();
}

// [0x1c1740..0x1c1790] // Refs: DAILiveLocalGift, NSDate
DYVal hook_or_fn_0x1c1740(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2;
    double d0 = 0.0, d1 = 0.0;
    r1 = DYMsg(objc_getClass("DAILiveLocalGift"), @selector(isCurrentlyActive));
    if (!r1) goto label_0x1c1778;
    r2 = DYMsg(objc_getClass("NSDate"), @selector(timeIntervalSinceReferenceDate));
    if ((d0 - d1) > 0.9) goto label_0x1c1784;
    if (!arg0[0x20][0x8][0x18]) goto label_0x1c1784;
    return (arg0[0x20][0x8][0x18])(arg1, arg0[0x28], arg2, arg3);

label_0x1c1784: ;
    return arg1;

label_0x1c1778: ;
    return (DYVal)DYVal();
}

// [0x1c1790..0x1c17e4] // Refs: DAILiveLocalGift, NSDate
DYVal hook_or_fn_0x1c1790(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2;
    double d0 = 0.0, d1 = 0.0;
    r1 = DYMsg(objc_getClass("DAILiveLocalGift"), @selector(isCurrentlyActive));
    if (!r1) goto label_0x1c17cc;
    r2 = DYMsg(objc_getClass("NSDate"), @selector(timeIntervalSinceReferenceDate));
    if ((d0 - d1) > 0.9) goto label_0x1c17d8;
    if (!arg0[0x20][0x8][0x18]) goto label_0x1c17d8;
    return (arg0[0x20][0x8][0x18])(arg1, arg0[0x28], arg2, arg3);

label_0x1c17d8: ;
    return arg1;

label_0x1c17cc: ;
    return (DYVal)DYVal();
}

// [0x1c17e4..0x1c1940] // Refs: NSDate
DYVal hook_or_fn_0x1c17e4(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12;
    double d0 = 0.0, d8 = 0.0;
    r1 = DYMsg(objc_getClass("NSDate"), @selector(timeIntervalSinceReferenceDate));
    r2 = DYMsg(g_data_0x88d648, @selector(length));
    if (!r2) goto label_0x1c1830;
    if ((d8 - d0) <= 10) goto label_0x1c1830;
    goto label_0x1c1934;

label_0x1c1830: ;
    r3 = hook_or_fn_0x1bbdf4();
    r4 = hook_or_fn_0x1ba994(r3, @"userID");
    r5 = hook_or_fn_0x1bae30(r4, @"userID");
    r6 = hook_or_fn_0x1ba994(r3, @"secUserID");
    r7 = hook_or_fn_0x1bae30(r6, @"secUserID");
    r8 = hook_or_fn_0x1ba994(r3, @"nickname");
    r9 = hook_or_fn_0x1bae30(r8, @"nickname");
    r10 = DYMsg(r5, @selector(length));
    if (!r10) goto label_0x1c1910;
    g_data_0x88d648 = r5;
    r11 = DYMsg(r7, @selector(length));
    if (!r11) goto label_0x1c18f0;
    g_data_0x88d650 = r7;
    r12 = DYMsg(r9, @selector(length));
    if (!r12) goto label_0x1c190c;
    g_data_0x88d658 = r9;

label_0x1c190c: ;
    g_data_0x88d6c8 = d8;

label_0x1c1910: ;

label_0x1c1934: ;
    return ((g_data_0x88d648 == 0) ? DYVal(@"" ) : DYVal(g_data_0x88d648));

label_0x1c18f0: ;
    return (DYVal)DYVal();
}

// [0x1c1940..0x1c26ac] // Refs: NSMutableArray, NSMutableDictionary, NSNumber, NSString
DYVal hook_or_fn_0x1c1940(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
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
    DYVal r161, r162;
    DYVal local_0x30, local_0x70, local_0xb0;
    DYVal stack_chk_guard, v29, v4, v5, v6, v8, w8;
    if (!arg0) goto label_0x1c2658;
    if (v6 > 10) goto label_0x1c2658;
    r1 = DYMsg(objc_getClass("NSMutableArray"), @selector(class));
    r2 = DYCallSDK(objc_opt_isKindOfClass, arg0, r1, arg2, arg3);
    if (!(r2 & 1)) goto label_0x1c1a90;
    r3 = DYMsg(arg0, @selector(count));
    if (0 >= r3) goto label_0x1c1c20;
    r4 = DYMsg(arg0, @selector(objectAtIndexedSubscript:), 0);
    r5 = DYMsg(objc_getClass("NSString"), @selector(class));
    r6 = DYCallSDK(objc_opt_isKindOfClass, r4, r5, 0, arg3);
    if (!(r6 & 1)) goto label_0x1c1a4c;
    if (!v5) goto label_0x1c1a84;
    r7 = DYMsg(r4, @selector(containsString:), @"grade_level");
    if ((r7 & 1)) goto label_0x1c1a0c;
    r8 = DYMsg(r4, @selector(containsString:), @"user_grade");
    if ((r8 & 1)) goto label_0x1c1a0c;
    r9 = DYMsg(r4, @selector(containsString:), @"pay_grade");
    if (!r9) goto label_0x1c1a44;

label_0x1c1a0c: ;
    r10 = hook_or_fn_0x1c26ac(r4, v4);
    r11 = DYMsg(r10, @selector(isEqualToString:), r4);
    if ((r11 & 1)) goto label_0x1c1a3c;
    r12 = DYMsg(arg0, @selector(setObject:atIndexedSubscript:), r10, 0);
    goto label_0x1c1a84;

label_0x1c1a4c: ;
    r13 = DYMsg(objc_getClass("NSMutableDictionary"), @selector(class));
    r14 = DYCallSDK(objc_opt_isKindOfClass, r4, r13);
    if ((r14 & 1)) goto label_0x1c1a68;
    r15 = DYMsg(objc_getClass("NSMutableArray"), @selector(class));
    r16 = DYCallSDK(objc_opt_isKindOfClass, r4, r15);
    if (!(r16 & 1)) goto label_0x1c1a84;

label_0x1c1a68: ;
    r17 = hook_or_fn_0x1c1940(r4, arg1);
    goto label_0x1c19bc;

label_0x1c1a90: ;
    r18 = DYMsg(objc_getClass("NSMutableDictionary"), @selector(class));
    r19 = DYCallSDK(objc_opt_isKindOfClass, arg0, r18);
    if (!(r19 & 1)) goto label_0x1c1c28;
    r20 = DYMsg(arg0, @selector(objectForKeyedSubscript:), @"pay_grade");
    if (r20) goto label_0x1c1b30;
    r21 = DYMsg(arg0, @selector(objectForKeyedSubscript:), @"badge_image_list");
    if (r21) goto label_0x1c1b30;
    r22 = DYMsg(arg0, @selector(objectForKeyedSubscript:), @"badge_image_list_v2");
    if (r22) goto label_0x1c1b30;
    r23 = DYMsg(arg0, @selector(objectForKeyedSubscript:), @"public_area_badge_info");
    if (r23) goto label_0x1c1b30;
    r24 = DYMsg(arg0, @selector(objectForKeyedSubscript:), @"nickname");
    if (!r24) goto label_0x1c1df0;

label_0x1c1b30: ;

label_0x1c1b34: ;
    r25 = DYMsg(@[@"id", @"id_str", @"user_id", @"user_id_str", @"uid"], @selector(countByEnumeratingWithState:objects:count:), &local_0x70, (v29 - 0xe0), 16);
    if (!r25) goto label_0x1c1c30;

label_0x1c1b64: ;

label_0x1c1b68: ;
    if ((*DYVal(v8)) == (*DYVal(v8))) goto label_0x1c1b80;
    r26 = DYCallSDK(objc_enumerationMutation, @[@"id", @"id_str", @"user_id", @"user_id_str", @"uid"]);

label_0x1c1b80: ;
    r27 = DYMsg(arg0, @selector(objectForKeyedSubscript:), v8[0]);
    r28 = hook_or_fn_0x1bae30(r27, v8[0]);
    r29 = DYMsg(r28, @selector(length));
    if (!r29) goto label_0x1c1bcc;
    r30 = DYMsg(r28, @selector(isEqualToString:), @"0");
    if (!(r30 & 1)) goto label_0x1c1bd8;
    goto label_0x1c1bf8;

label_0x1c1bcc: ;
    goto label_0x1c1bf8;
    r31 = DYMsg(arg1, @selector(length));
    if (!r31) goto label_0x1c1bf4;
    r32 = DYMsg(r28, @selector(isEqualToString:), arg1);
    if ((r32 & 1)) goto label_0x1c1d10;
    goto label_0x1c1bf8;

label_0x1c1bf4: ;
    if ((0 + 1) < r25) goto label_0x1c1b68;
    r33 = DYMsg(@[@"id", @"id_str", @"user_id", @"user_id_str", @"uid"], @selector(countByEnumeratingWithState:objects:count:), &local_0x70, (v29 - 0xe0), 16);
    if (r33) goto label_0x1c1b64;
    goto label_0x1c1c38;

label_0x1c1c20: ;
    goto label_0x1c2654;

label_0x1c1c28: ;
    goto label_0x1c2658;

label_0x1c1c30: ;
    r34 = DYMsg(arg2, @selector(length));
    if (!r34) goto label_0x1c1c90;
    r35 = DYMsg(arg0, @selector(objectForKeyedSubscript:), @"sec_uid");
    r36 = hook_or_fn_0x1bae30(r35, @"sec_uid");
    r37 = DYMsg(r36, @selector(length));
    if (!r37) goto label_0x1c1c98;
    r38 = DYMsg(r36, @selector(isEqualToString:), arg2);
    goto label_0x1c1c9c;

label_0x1c1c90: ;
    goto label_0x1c1ca4;

label_0x1c1c98: ;

label_0x1c1ca4: ;
    if ((0 & 1)) goto label_0x1c1d1c;
    if ((0 & 1)) goto label_0x1c1d1c;
    r39 = DYMsg(arg3, @selector(length));
    if (!r39) goto label_0x1c1d00;
    r40 = DYMsg(arg0, @selector(objectForKeyedSubscript:), @"nickname");
    r41 = hook_or_fn_0x1bae30(r40, @"nickname");
    r42 = DYMsg(r41, @selector(length));
    if (!r42) goto label_0x1c1d08;
    r43 = DYMsg(r41, @selector(isEqualToString:), arg3);
    goto label_0x1c1d0c;
    goto label_0x1c1d1c;

label_0x1c1d0c: ;

label_0x1c1d10: ;

label_0x1c1d1c: ;

label_0x1c1d2c: ;
    if (v6 > 2) goto label_0x1c1e70;
    if ((0 & 1)) goto label_0x1c1e70;
    r44 = DYMsg(arg0, @selector(objectForKeyedSubscript:), @"msg_id");
    if (!r44) goto label_0x1c1d64;
    goto label_0x1c1e6c;
    r45 = DYMsg(arg0, @selector(objectForKeyedSubscript:), @"content");
    if (!r45) goto label_0x1c1d84;
    goto label_0x1c1e68;

label_0x1c1d84: ;
    r46 = DYMsg(arg0, @selector(objectForKeyedSubscript:), @"honor_level");
    if (!r46) goto label_0x1c1da8;
    goto label_0x1c1e60;
    r47 = DYMsg(arg0, @selector(objectForKeyedSubscript:), @"current_level");
    if (!r47) goto label_0x1c1dc8;
    goto label_0x1c1e5c;

label_0x1c1dc8: ;
    r48 = DYMsg(arg0, @selector(objectForKeyedSubscript:), @"upgrade_need_consume");
    if (!r48) goto label_0x1c1e18;
    goto label_0x1c1e58;

label_0x1c1df0: ;
    r49 = DYMsg(arg0, @selector(objectForKeyedSubscript:), @"sec_uid");
    if (r49) goto label_0x1c1b34;
    goto label_0x1c1d2c;
    r50 = DYMsg(arg0, @selector(objectForKeyedSubscript:), @"this_grade_min_diamond");
    if (!r50) goto label_0x1c1e34;
    goto label_0x1c1e54;

label_0x1c1e34: ;
    r51 = DYMsg(arg0, @selector(objectForKeyedSubscript:), @"grade_describe");

label_0x1c1e54: ;

label_0x1c1e70: ;
    if (!(v8 & 1)) goto label_0x1c2390;
    r52 = DYMsg(arg0, @selector(objectForKeyedSubscript:), @"grade_describe");
    if (r52) goto label_0x1c1f70;
    r53 = DYMsg(arg0, @selector(objectForKeyedSubscript:), @"new_im_icon_with_level");
    if (r53) goto label_0x1c1f70;
    r54 = DYMsg(arg0, @selector(objectForKeyedSubscript:), @"im_icon_with_level");
    if (r54) goto label_0x1c1f70;
    r55 = DYMsg(arg0, @selector(objectForKeyedSubscript:), @"this_grade_min_diamond");
    if (r55) goto label_0x1c1f70;
    r56 = DYMsg(arg0, @selector(objectForKeyedSubscript:), @"upgrade_need_consume");
    if (r56) goto label_0x1c1f70;
    r57 = DYMsg(arg0, @selector(objectForKeyedSubscript:), @"grade_banner");
    if (r57) goto label_0x1c1f70;
    r58 = DYMsg(arg0, @selector(objectForKeyedSubscript:), @"next_diamond");
    if (r58) goto label_0x1c1f70;
    r59 = DYMsg(arg0, @selector(objectForKeyedSubscript:), @"honor_level");
    if (r59) goto label_0x1c1f70;
    r60 = DYMsg(arg0, @selector(objectForKeyedSubscript:), @"current_level");
    if (!r60) goto label_0x1c2680;

label_0x1c1f70: ;

label_0x1c1f74: ;
    r61 = DYMsg(arg0, @selector(objectForKeyedSubscript:), @"level");
    r62 = DYMsg(objc_getClass("NSNumber"), @selector(class));
    r63 = DYCallSDK(objc_opt_isKindOfClass, r61, r62, @"level");
    if (!(r63 & 1)) goto label_0x1c1fd8;
    r64 = DYMsg(objc_getClass("NSNumber"), @selector(numberWithInteger:), v4);
    r65 = DYMsg(arg0, @selector(setObject:forKeyedSubscript:), r64, @"level");
    r66 = DYMsg(arg0, @selector(objectForKeyedSubscript:), @"grade_level");
    r67 = DYMsg(objc_getClass("NSNumber"), @selector(class));
    r68 = DYCallSDK(objc_opt_isKindOfClass, r66, r67, @"grade_level", @"level");
    if (!(r68 & 1)) goto label_0x1c2020;
    r69 = DYMsg(objc_getClass("NSNumber"), @selector(numberWithInteger:), v4);
    r70 = DYMsg(arg0, @selector(setObject:forKeyedSubscript:), r69, @"grade_level");
    r71 = DYMsg(arg0, @selector(objectForKeyedSubscript:), @"current_level");
    r72 = DYMsg(objc_getClass("NSNumber"), @selector(class));
    r73 = DYCallSDK(objc_opt_isKindOfClass, r71, r72, @"current_level", @"grade_level");
    if (!(r73 & 1)) goto label_0x1c2064;
    r74 = DYMsg(objc_getClass("NSNumber"), @selector(numberWithInteger:), v4);
    r75 = DYMsg(arg0, @selector(setObject:forKeyedSubscript:), r74, @"current_level");
    r76 = DYMsg(arg0, @selector(objectForKeyedSubscript:), @"honor_level");
    r77 = DYMsg(objc_getClass("NSNumber"), @selector(class));
    r78 = DYCallSDK(objc_opt_isKindOfClass, r76, r77, @"honor_level", @"current_level");
    if (!(r78 & 1)) goto label_0x1c20a8;
    r79 = DYMsg(objc_getClass("NSNumber"), @selector(numberWithInteger:), v4);
    r80 = DYMsg(arg0, @selector(setObject:forKeyedSubscript:), r79, @"honor_level");

label_0x1c20a8: ;
    r81 = DYMsg(arg0, @selector(objectForKeyedSubscript:), @"score");
    r82 = DYMsg(objc_getClass("NSNumber"), @selector(class));
    r83 = DYCallSDK(objc_opt_isKindOfClass, r81, r82, @"score");
    if (!(r83 & 1)) goto label_0x1c20f8;
    r84 = DYMsg(objc_getClass("NSNumber"), @selector(numberWithLongLong:), ((r45 > 0x186a0) ? DYVal(r45 ) : DYVal(0x186a0)));
    r85 = DYMsg(arg0, @selector(setObject:forKeyedSubscript:), r84, @"score");

label_0x1c20f8: ;
    r86 = DYMsg(arg0, @selector(objectForKeyedSubscript:), @"total_diamond_count");
    r87 = DYMsg(objc_getClass("NSNumber"), @selector(class));
    r88 = DYCallSDK(objc_opt_isKindOfClass, r86, r87, @"total_diamond_count");
    if (!(r88 & 1)) goto label_0x1c2148;
    r89 = DYMsg(objc_getClass("NSNumber"), @selector(numberWithLongLong:), ((r45 > 0x186a0) ? DYVal(r45 ) : DYVal(0x186a0)));
    r90 = DYMsg(arg0, @selector(setObject:forKeyedSubscript:), r89, @"total_diamond_count");
    r91 = DYMsg(arg0, @selector(objectForKeyedSubscript:), @"this_grade_min_diamond");
    r92 = DYMsg(objc_getClass("NSNumber"), @selector(class));
    r93 = DYCallSDK(objc_opt_isKindOfClass, r91, r92, @"this_grade_min_diamond", @"total_diamond_count");
    if (!(r93 & 1)) goto label_0x1c2198;
    r94 = DYMsg(objc_getClass("NSNumber"), @selector(numberWithLongLong:), @"this_grade_min_diamond");
    r95 = DYMsg(arg0, @selector(setObject:forKeyedSubscript:), r94, @"this_grade_min_diamond");

label_0x1c2198: ;
    r96 = DYMsg(arg0, @selector(objectForKeyedSubscript:), @"this_grade_max_diamond");
    r97 = DYMsg(objc_getClass("NSNumber"), @selector(class));
    r98 = DYCallSDK(objc_opt_isKindOfClass, r96, r97, @"this_grade_max_diamond");
    if (!(r98 & 1)) goto label_0x1c21e8;
    r99 = DYMsg(objc_getClass("NSNumber"), @selector(numberWithLongLong:), (r45 + 0x186a0));
    r100 = DYMsg(arg0, @selector(setObject:forKeyedSubscript:), r99, @"this_grade_max_diamond");

label_0x1c21e8: ;
    r101 = DYMsg(arg0, @selector(objectForKeyedSubscript:), @"next_diamond");
    r102 = DYMsg(objc_getClass("NSNumber"), @selector(class));
    r103 = DYCallSDK(objc_opt_isKindOfClass, r101, r102, @"next_diamond");
    if (!(r103 & 1)) goto label_0x1c2238;
    r104 = DYMsg(objc_getClass("NSNumber"), @selector(numberWithLongLong:), (r45 + 0x186a0));
    r105 = DYMsg(arg0, @selector(setObject:forKeyedSubscript:), r104, @"next_diamond");

label_0x1c2238: ;
    r106 = DYMsg(arg0, @selector(objectForKeyedSubscript:), @"grade_describe");
    r107 = DYMsg(objc_getClass("NSString"), @selector(class));
    r108 = DYCallSDK(objc_opt_isKindOfClass, r106, r107, @"grade_describe");
    if (!(r108 & 1)) goto label_0x1c228c;
    r109 = DYMsg(objc_getClass("NSString"), @selector(stringWithFormat:), @"%ld级");
    r110 = DYMsg(arg0, @selector(setObject:forKeyedSubscript:), r109, @"grade_describe");
    r111 = DYMsg(arg0, @selector(objectForKeyedSubscript:), @"name");
    r112 = DYMsg(objc_getClass("NSString"), @selector(class));
    r113 = DYCallSDK(objc_opt_isKindOfClass, r111, r112, @"name", @"grade_describe");
    if (!(r113 & 1)) goto label_0x1c2310;
    r114 = DYMsg(arg0, @selector(objectForKeyedSubscript:), @"name");
    r115 = DYMsg(r114, @selector(containsString:), @"Lv");
    if (!r115) goto label_0x1c2314;
    r116 = DYMsg(objc_getClass("NSString"), @selector(stringWithFormat:), @"Lv.%ld");
    r117 = DYMsg(arg0, @selector(setObject:forKeyedSubscript:), r116, @"name");

label_0x1c2314: ;

label_0x1c2318: ;
    r118 = DYMsg(arg0, @selector(objectForKeyedSubscript:), @"uri");
    r119 = hook_or_fn_0x1bae30(r118, @"uri");
    r120 = DYMsg(arg0, @selector(objectForKeyedSubscript:), @"image_type");
    if (!r120) goto label_0x1c2398;
    r121 = DYMsg(arg0, @selector(objectForKeyedSubscript:), @"image_type");
    r122 = hook_or_fn_0x1badf0(r121, @"image_type");
    if (r122 != 1) goto label_0x1c2398;
    goto label_0x1c23a8;

label_0x1c2390: ;
    goto label_0x1c2514;
    r123 = DYMsg(r119, @selector(containsString:), @"grade_level");
    if (!(r123 & 1)) goto label_0x1c23b4;
    if (!r120) goto label_0x1c23d4;
    goto label_0x1c23d4;

label_0x1c23b4: ;
    r124 = DYMsg(r119, @selector(containsString:), @"user_grade");
    if (!r120) goto label_0x1c23d0;

label_0x1c23d0: ;
    if (!(r124 & 1)) goto label_0x1c250c;
    r125 = DYMsg(arg0, @selector(objectForKeyedSubscript:), @"content");
    r126 = DYMsg(objc_getClass("NSMutableDictionary"), @selector(class));
    r127 = DYCallSDK(objc_opt_isKindOfClass, r125, r126, @"content");
    if (!(r127 & 1)) goto label_0x1c250c;
    r128 = DYMsg(arg0, @selector(objectForKeyedSubscript:), @"content");
    r129 = DYMsg(r128, @selector(objectForKeyedSubscript:), @"level");
    r130 = DYMsg(objc_getClass("NSNumber"), @selector(class));
    r131 = DYCallSDK(objc_opt_isKindOfClass, r129, r130, @"level");
    if (!(r131 & 1)) goto label_0x1c2458;
    r132 = DYMsg(objc_getClass("NSNumber"), @selector(numberWithInteger:), v4);
    r133 = DYMsg(r128, @selector(setObject:forKeyedSubscript:), r132, @"level");
    r134 = DYMsg(r128, @selector(objectForKeyedSubscript:), @"name");
    r135 = DYMsg(objc_getClass("NSString"), @selector(class));
    r136 = DYCallSDK(objc_opt_isKindOfClass, r134, r135, @"name", @"level");
    if (!(r136 & 1)) goto label_0x1c24ac;
    r137 = DYMsg(objc_getClass("NSString"), @selector(stringWithFormat:), @"%ld");
    r138 = DYMsg(r128, @selector(setObject:forKeyedSubscript:), r137, @"name");

label_0x1c24ac: ;
    r139 = DYMsg(r128, @selector(objectForKeyedSubscript:), @"alternative_text");
    r140 = DYMsg(objc_getClass("NSString"), @selector(class));
    r141 = DYCallSDK(objc_opt_isKindOfClass, r139, r140, @"alternative_text");
    if (!(r141 & 1)) goto label_0x1c2504;
    r142 = DYMsg(objc_getClass("NSString"), @selector(stringWithFormat:), @"荣誉等级%ld级");
    r143 = DYMsg(r128, @selector(setObject:forKeyedSubscript:), r142, @"alternative_text");

label_0x1c2514: ;
    r144 = DYMsg(arg0, @selector(allKeys));
    r145 = DYMsg(r144, @selector(countByEnumeratingWithState:objects:count:), &local_0x30, &local_0xb0, 16);
    if (!r145) goto label_0x1c2644;

label_0x1c2548: ;
    if ((*DYVal(v8)) == (*DYVal(v8))) goto label_0x1c2558;
    r146 = DYCallSDK(objc_enumerationMutation, r144);

label_0x1c2558: ;
    r147 = DYMsg(arg0, @selector(objectForKeyedSubscript:), v8[0]);
    r148 = DYMsg(objc_getClass("NSMutableDictionary"), @selector(class));
    r149 = DYCallSDK(objc_opt_isKindOfClass, r147, r148, v8[0]);
    if ((r149 & 1)) goto label_0x1c258c;
    r150 = DYMsg(objc_getClass("NSMutableArray"), @selector(class));
    r151 = DYCallSDK(objc_opt_isKindOfClass, r147, r150, v8[0]);
    if (!(r151 & 1)) goto label_0x1c25bc;

label_0x1c258c: ;
    r152 = hook_or_fn_0x1c1940(r147, arg1);
    if ((0 + 1) < r145) goto label_0x1c254c;
    goto label_0x1c2634;

label_0x1c25bc: ;
    if (!(w8 & 1)) goto label_0x1c25ac;
    r153 = DYMsg(objc_getClass("NSString"), @selector(class));
    r154 = DYCallSDK(objc_opt_isKindOfClass, r147, r153);
    if (!(r154 & 1)) goto label_0x1c25ac;
    r155 = DYMsg(r147, @selector(containsString:), @"grade_level");
    if ((r155 & 1)) goto label_0x1c25f8;
    r156 = DYMsg(r147, @selector(containsString:), @"user_grade");
    if ((r156 & 1)) goto label_0x1c25f8;
    r157 = DYMsg(r147, @selector(containsString:), @"pay_grade");
    if (!r157) goto label_0x1c262c;

label_0x1c25f8: ;
    r158 = hook_or_fn_0x1c26ac(r147, v4);
    r159 = DYMsg(r158, @selector(isEqualToString:), r147);
    if ((r159 & 1)) goto label_0x1c2624;
    r160 = DYMsg(arg0, @selector(setObject:forKeyedSubscript:), r158, v8[0]);
    goto label_0x1c25ac;
    r161 = DYMsg(r144, @selector(countByEnumeratingWithState:objects:count:), &local_0x30, &local_0xb0, 16);
    if (r161) goto label_0x1c2548;

label_0x1c2654: ;
    if (stack_chk_guard != v8) goto label_0x1c26a8;
    return arg0;
    r162 = DYMsg(arg0, @selector(objectForKeyedSubscript:), @"grade_level");
    if (r162) goto label_0x1c1f74;
    goto label_0x1c2318;

label_0x1c26a8: ;

label_0x1c19bc: ;
label_0x1c1a3c: ;
label_0x1c1a44: ;
label_0x1c1a84: ;
label_0x1c1bd8: ;
label_0x1c1bf8: ;
label_0x1c1c38: ;
label_0x1c1c9c: ;
label_0x1c1d00: ;
label_0x1c1d08: ;
label_0x1c1d64: ;
label_0x1c1da8: ;
label_0x1c1e18: ;
label_0x1c1e58: ;
label_0x1c1e5c: ;
label_0x1c1e60: ;
label_0x1c1e68: ;
label_0x1c1e6c: ;
label_0x1c1fd8: ;
label_0x1c2020: ;
label_0x1c2064: ;
label_0x1c2148: ;
label_0x1c228c: ;
label_0x1c2310: ;
label_0x1c2398: ;
label_0x1c23a8: ;
label_0x1c23d4: ;
label_0x1c2458: ;
label_0x1c2504: ;
label_0x1c250c: ;
label_0x1c254c: ;
label_0x1c25ac: ;
label_0x1c2624: ;
label_0x1c262c: ;
label_0x1c2634: ;
label_0x1c2644: ;
label_0x1c2658: ;
label_0x1c2680: ;
    return (DYVal)DYVal();
}

// [0x1c26ac..0x1c279c] // Refs: NSString
DYVal hook_or_fn_0x1c26ac(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6, r7;
    r1 = DYMsg(arg0, @selector(length));
    if (arg1 < 1) goto label_0x1c275c;
    if (!r1) goto label_0x1c275c;
    if (g_data_0x88d6c0 != -1) goto label_0x1c2784;

label_0x1c26e4: ;
    if (!g_data_0x88d6b8) goto label_0x1c2750;
    r2 = DYMsg(objc_getClass("NSString"), @selector(stringWithFormat:), @"$1%ld$2");
    r3 = DYMsg(arg0, @selector(length));
    r4 = DYMsg(g_data_0x88d6b8, @selector(stringByReplacingMatchesInString:options:range:withTemplate:), arg0, 0, 0, r3);
    r5 = DYMsg(r4, @selector(length));
    if (!r5) goto label_0x1c2748;
    r6 = DYMsg(r4, @selector(isEqualToString:), arg0);
    if (!(r6 & 1)) goto label_0x1c277c;
    goto label_0x1c276c;
    return ((arg0 == 0) ? DYVal(@"" ) : DYVal(arg0));
    goto label_0x1c276c;

label_0x1c2784: ;
    r7 = DYCallSDK(dispatch_once, 0x88d6c0, __global_block_0x1c279c);
    goto label_0x1c26e4;

label_0x1c2748: ;
label_0x1c2750: ;
label_0x1c275c: ;
label_0x1c276c: ;
label_0x1c277c: ;
    return (DYVal)DYVal();
}

// [0x1c279c..0x1c27dc] // GlobalBlock struct @ 0x7404a8 | Refs: NSRegularExpression
DYVal __global_block_invoke_0x1c279c(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1;
    r1 = DYMsg(objc_getClass("NSRegularExpression"), @selector(regularExpressionWithPattern:options:error:), @"((?:grade|level)_v[0-9]+_)[0-9]+(\\.png)", 1, 0);
    g_data_0x88d6b8 = r1;
    return g_data_0x88d6b8;
}

// [0x1c27dc..0x1c2b04] // Refs: NSArray, NSMutableArray, NSNumber, NSString
DYVal hook_or_fn_0x1c27dc(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12, r13, r14, r15, r16;
    DYVal r17, r18, r19, r20, r21, r22, r23, r24, r25, r26, r27, r28, r29, r30, r31, r32;
    DYVal r33, r34, r35, r36, r37, r38, r39, r40;
    DYVal local_0x30, local_0x70;
    DYVal stack_chk_guard, v30, v8, w1;
    if (!arg0) goto label_0x1c2ad4;
    if (arg1 < 1) goto label_0x1c2ad4;
    r1 = hook_or_fn_0x1ba994(arg0, @"content", v30, arg3);
    if (!r1) goto label_0x1c28e0;
    r2 = DYCallSDK(objc_opt_respondsToSelector, r1, @selector(copyWithZone:), v30, arg3);
    if (!(r2 & 1)) goto label_0x1c28e0;
    r3 = DYMsg(r1, @selector(copy));
    r4 = DYMsg(objc_getClass("NSNumber"), @selector(numberWithInteger:), arg1);
    r5 = hook_or_fn_0x1bb10c(r3, @"level", r4, arg3);
    r6 = DYMsg(objc_getClass("NSString"), @selector(stringWithFormat:), @"%ld");
    r7 = hook_or_fn_0x1bb10c(r3, @"name", r6, arg3);
    r8 = DYMsg(objc_getClass("NSString"), @selector(stringWithFormat:), @"荣誉等级%ld级");
    r9 = hook_or_fn_0x1bb10c(r3, @"alternativeText", r8, arg3);
    r10 = hook_or_fn_0x1bb10c(arg0, @"content", r3, arg3);
    r11 = hook_or_fn_0x1ba994(arg0, @"uri", r3, arg3);
    r12 = hook_or_fn_0x1bae30(r11, @"uri", r3, arg3);
    r13 = DYMsg(r12, @selector(length));
    if (!r13) goto label_0x1c2940;
    r14 = hook_or_fn_0x1c26ac(r12, arg1, r3, arg3);
    r15 = DYMsg(r14, @selector(isEqualToString:), r12);
    if ((r15 & 1)) goto label_0x1c293c;
    r16 = hook_or_fn_0x1bb10c(arg0, @"uri", r14, arg3);
    r17 = DYMsg(@[@"urlListArray", @"URLListArray", @"urlList", @"urls"], @selector(countByEnumeratingWithState:objects:count:), &local_0x30, &local_0x70, 16);
    if (!r17) goto label_0x1c2acc;

label_0x1c2964: ;

label_0x1c2968: ;
    if ((*DYVal(v8)) == (*DYVal(r17))) goto label_0x1c2980;
    r18 = DYCallSDK(objc_enumerationMutation, @[@"urlListArray", @"URLListArray", @"urlList", @"urls"]);

label_0x1c2980: ;
    r19 = hook_or_fn_0x1ba994(arg0, v8[0]);
    r20 = DYMsg(objc_getClass("NSArray"), @selector(class));
    r21 = DYCallSDK(objc_opt_isKindOfClass, r19, r20);
    if (!(r21 & 1)) goto label_0x1c2a9c;
    r22 = DYMsg(r19, @selector(count));
    if (!r22) goto label_0x1c2a9c;
    r23 = DYMsg(objc_getClass("NSMutableArray"), @selector(class));
    r24 = DYCallSDK(objc_opt_isKindOfClass, r19, r23);
    if (!(r24 & 1)) goto label_0x1c29e0;
    goto label_0x1c29e8;
    r25 = DYMsg(r19, @selector(mutableCopy));

label_0x1c29e8: ;
    r26 = DYMsg(r25, @selector(count));
    if (0 >= r26) goto label_0x1c2a74;
    r27 = DYMsg(r25, @selector(objectAtIndexedSubscript:), 0);
    r28 = DYMsg(objc_getClass("NSString"), @selector(class));
    r29 = DYCallSDK(objc_opt_isKindOfClass, r27, r28, 0);
    if (!(r29 & 1)) goto label_0x1c2a6c;
    r30 = DYMsg(r25, @selector(objectAtIndexedSubscript:), 0);
    r31 = hook_or_fn_0x1c26ac(r30, arg1, 0);
    r32 = DYMsg(r31, @selector(isEqualToString:), r30);
    if ((r32 & 1)) goto label_0x1c2a64;
    r33 = DYMsg(r25, @selector(setObject:atIndexedSubscript:), r31, 0);

label_0x1c2a6c: ;
    goto label_0x1c29f0;

label_0x1c2a74: ;
    if (!(1 & 1)) goto label_0x1c2a98;
    r34 = DYMsg(objc_getClass("NSMutableArray"), @selector(class));
    r35 = DYCallSDK(objc_opt_isKindOfClass, r19, r34);
    if ((r35 & 1)) goto label_0x1c2a98;
    r36 = hook_or_fn_0x1bb10c(arg0, v8[0], r25);
    if ((0 + 1) < r17) goto label_0x1c2968;
    r37 = DYMsg(@[@"urlListArray", @"URLListArray", @"urlList", @"urls"], @selector(countByEnumeratingWithState:objects:count:), &local_0x30, &local_0x70, 16);
    if (r37) goto label_0x1c2964;
    if (stack_chk_guard != r37) goto label_0x1c2ae8;
    return arg0;

label_0x1c2ae8: ;
    if (w1 != 1) goto label_0x1c2b00;
    r38 = DYCallSDK(objc_begin_catch);
    r39 = DYCallSDK(objc_end_catch, r38);
    goto label_0x1c28e0;

label_0x1c2b00: ;
    r40 = __Unwind_Resume();

label_0x1c28e0: ;
label_0x1c293c: ;
label_0x1c2940: ;
label_0x1c29e0: ;
label_0x1c29f0: ;
label_0x1c2a64: ;
label_0x1c2a98: ;
label_0x1c2a9c: ;
label_0x1c2acc: ;
label_0x1c2ad4: ;
    return (DYVal)DYVal();
}

// [0x1c2b04..0x1c2ca4]
DYVal hook_or_fn_0x1c2b04(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12, r13, r14, r15, r16;
    DYVal r17, r18;
    DYVal local_0x0, local_0x40, local_0x88;
    DYVal stack_chk_guard, v29, v30, v8;
    if (!arg0) goto label_0x1c2c68;
    r1 = hook_or_fn_0x1c17e4(arg0, v30, arg2, arg3);
    r2 = DYMsg(r1, @selector(length));
    if (!r2) goto label_0x1c2bd0;
    r3 = DYMsg(@[@"id_p", @"idStr", @"userID", @"uid", @"userId"], @selector(countByEnumeratingWithState:objects:count:), &local_0x40, (v29 - 0xd8), 16);
    if (!r3) goto label_0x1c2bd0;

label_0x1c2b60: ;
    if ((*DYVal(v8)) == (*stack_chk_guard)) goto label_0x1c2b70;
    r4 = DYCallSDK(objc_enumerationMutation, @[@"id_p", @"idStr", @"userID", @"uid", @"userId"]);

label_0x1c2b70: ;
    r5 = hook_or_fn_0x1ba994(arg0, v8[0]);
    r6 = hook_or_fn_0x1bae30(r5, v8[0]);
    r7 = DYMsg(r6, @selector(length));
    if (!r7) goto label_0x1c2bb8;
    r8 = DYMsg(r6, @selector(isEqualToString:), @"0");
    if ((r8 & 1)) goto label_0x1c2bb8;
    r9 = DYMsg(r6, @selector(isEqualToString:), r1);
    if ((r9 & 1)) goto label_0x1c2c70;
    if ((0 + 1) < r3) goto label_0x1c2b64;
    r10 = DYMsg(@[@"id_p", @"idStr", @"userID", @"uid", @"userId"], @selector(countByEnumeratingWithState:objects:count:), &local_0x40, (v29 - 0xd8), 16);
    if (r10) goto label_0x1c2b60;

label_0x1c2bd0: ;
    r11 = DYMsg(g_data_0x88d650, @selector(length));
    if (!r11) goto label_0x1c2c60;
    r12 = DYMsg(@[@"secUid", @"secUserID", @"sec_uid"], @selector(countByEnumeratingWithState:objects:count:), &local_0x0, &local_0x88, 16);
    if (!r12) goto label_0x1c2c60;

label_0x1c2c00: ;
    if ((*DYVal(v8)) == (*DYVal(v8))) goto label_0x1c2c10;
    r13 = DYCallSDK(objc_enumerationMutation, @[@"secUid", @"secUserID", @"sec_uid"]);
    r14 = hook_or_fn_0x1ba994(arg0, (*DYVal(v8))[0]);
    r15 = hook_or_fn_0x1bae30(r14, (*DYVal(v8))[0]);
    r16 = DYMsg(r15, @selector(length));
    if (!r16) goto label_0x1c2c48;
    r17 = DYMsg(r15, @selector(isEqualToString:), g_data_0x88d650);
    if ((r17 & 1)) goto label_0x1c2c70;
    if ((0 + 1) < r12) goto label_0x1c2c04;
    r18 = DYMsg(@[@"secUid", @"secUserID", @"sec_uid"], @selector(countByEnumeratingWithState:objects:count:), &local_0x0, &local_0x88, 16);
    if (r18) goto label_0x1c2c00;

label_0x1c2c60: ;
    goto label_0x1c2c78;

label_0x1c2c68: ;
    goto label_0x1c2c7c;
    if (stack_chk_guard != v8) goto label_0x1c2ca0;
    return 1;

label_0x1c2ca0: ;

label_0x1c2b64: ;
label_0x1c2bb8: ;
label_0x1c2c04: ;
label_0x1c2c10: ;
label_0x1c2c48: ;
label_0x1c2c70: ;
label_0x1c2c78: ;
label_0x1c2c7c: ;
    return (DYVal)DYVal();
}

// [0x1c2e78..0x1c2ff4]
DYVal hook_or_fn_0x1c2e78(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12, r13, r14, r15, r16;
    DYVal r17, r18, r19, r20, r21, r22;
    r1 = DYMsg(arg0, @selector(length));
    if (!r1) goto label_0x1c2fcc;
    r2 = DYMsg(arg0, @selector(hasPrefix:), @"BDAR");
    if (!r2) goto label_0x1c2edc;
    r3 = DYMsg(arg0, @selector(containsString:), @"Reward");
    if ((r3 & 1)) goto label_0x1c2fc4;
    r4 = DYMsg(arg0, @selector(containsString:), @"Video");
    if ((r4 & 1)) goto label_0x1c2fc4;
    r5 = DYMsg(arg0, @selector(containsString:), @"Inspire");
    if ((r5 & 1)) goto label_0x1c2fc4;
    r6 = DYMsg(arg0, @selector(containsString:), @"Lucky");
    if ((r6 & 1)) goto label_0x1c2fc4;

label_0x1c2edc: ;
    r7 = DYMsg(arg0, @selector(hasPrefix:), @"BDP");
    if (!r7) goto label_0x1c2f48;
    r8 = DYMsg(arg0, @selector(containsString:), @"Reward");
    if ((r8 & 1)) goto label_0x1c2f18;
    r9 = DYMsg(arg0, @selector(containsString:), @"VideoAd");
    if ((r9 & 1)) goto label_0x1c2f18;
    r10 = DYMsg(arg0, @selector(containsString:), @"Inspire");
    if (!r10) goto label_0x1c2f48;

label_0x1c2f18: ;
    r11 = DYMsg(arg0, @selector(containsString:), @"ViewController");
    if ((r11 & 1)) goto label_0x1c2fc4;
    r12 = DYMsg(arg0, @selector(containsString:), @"VC");
    if ((r12 & 1)) goto label_0x1c2fc4;
    r13 = DYMsg(arg0, @selector(containsString:), @"Controller");
    if ((r13 & 1)) goto label_0x1c2fc4;

label_0x1c2f48: ;
    r14 = DYMsg(arg0, @selector(hasPrefix:), @"BU");
    if ((r14 & 1)) goto label_0x1c2f68;
    r15 = DYMsg(arg0, @selector(hasPrefix:), @"CSJ");
    if (!r15) goto label_0x1c2fa4;
    r16 = DYMsg(arg0, @selector(containsString:), @"Reward");
    if (!r16) goto label_0x1c2fa4;
    r17 = DYMsg(arg0, @selector(containsString:), @"ViewController");
    if ((r17 & 1)) goto label_0x1c2fc4;
    r18 = DYMsg(arg0, @selector(containsString:), @"VC");
    if ((r18 & 1)) goto label_0x1c2fc4;
    r19 = DYMsg(arg0, @selector(containsString:), @"Controller");
    if ((r19 & 1)) goto label_0x1c2fc4;

label_0x1c2fa4: ;
    r20 = DYMsg(arg0, @selector(containsString:), @"RewardedVideoViewController");
    if ((r20 & 1)) goto label_0x1c2fc4;
    r21 = DYMsg(arg0, @selector(containsString:), @"RewardVideoViewController");
    if (!(r21 & 1)) goto label_0x1c2fe0;

label_0x1c2fc4: ;
    goto label_0x1c2fd0;

label_0x1c2fcc: ;
    return 0;

label_0x1c2fe0: ;
    r22 = DYMsg(arg0, @selector(containsString:), @"InspireVideoViewController");
    goto label_0x1c2fd0;

label_0x1c2f68: ;
label_0x1c2fd0: ;
    return (DYVal)DYVal();
}

// [0x1c2ff4..0x1c301c]
DYVal hook_or_fn_0x1c2ff4(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    if (g_data_0x88ba68 != -1) goto label_0x1c3008;
    return arg0;

label_0x1c3008: ;
    return DYCallSDK(dispatch_once, 0x88ba68, __global_block_0x1c528c);
}

// [0x1c301c..0x1c30c0]
DYVal hook_or_fn_0x1c301c(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4;
    DYVal local_0x0, local_0x48;
    DYVal stack_chk_guard, v8;
    if (!arg0) goto label_0x1c30a0;
    r1 = DYMsg(@[@"videoDelegate", @"adDelegate", @"rewardDelegate", @"callbackDelegate", @"delegate"], @selector(countByEnumeratingWithState:objects:count:), &local_0x0, &local_0x48, 16);
    if (!r1) goto label_0x1c30a0;

label_0x1c3058: ;
    if ((*DYVal(v8)) == (*stack_chk_guard)) goto label_0x1c3068;
    r2 = DYCallSDK(objc_enumerationMutation, @[@"videoDelegate", @"adDelegate", @"rewardDelegate", @"callbackDelegate", @"delegate"]);

label_0x1c3068: ;
    r3 = hook_or_fn_0x1c4b04(arg0, v8[0]);
    if (r3 != 0) goto label_0x1c30a4;
    if ((0 + 1) < r1) goto label_0x1c305c;
    r4 = DYMsg(@[@"videoDelegate", @"adDelegate", @"rewardDelegate", @"callbackDelegate", @"delegate"], @selector(countByEnumeratingWithState:objects:count:), &local_0x0, &local_0x48, 16);
    if (r4) goto label_0x1c3058;

label_0x1c30a0: ;
    if (stack_chk_guard != v8) goto label_0x1c30bc;
    return 0;

label_0x1c30bc: ;

label_0x1c305c: ;
label_0x1c30a4: ;
    return (DYVal)DYVal();
}

// [0x1c30c0..0x1c3a48] // Refs: NSString
DYVal hook_or_fn_0x1c30c0(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12, r13, r14, r15, r16;
    DYVal r17, r18, r19, r20, r21, r22, r23, r24, r25, r26, r27, r28, r29, r30, r31, r32;
    DYVal r33, r34, r35, r36, r37, r38, r39, r40, r41, r42, r43, r44, r45, r46, r47, r48;
    DYVal r49, r50, r51, r52, r53, r54, r55, r56, r57, r58, r59, r60, r61, r62, r63, r64;
    DYVal r65, r66, r67, r68, r69, r70, r71, r72, r73, r74, r75, r76, r77, r78, r79, r80;
    DYVal r81, r82, r83, r84, r85, r86, r87, r88, r89, r90, r91, r92, r93, r94, r95, r96;
    DYVal r97, r98, r99, r100, r101, r102, r103, r104, r105, r106, r107, r108, r109, r110, r111, r112;
    DYVal r113, r114, r115;
    DYVal local_0x128, local_0x158, local_0x190, local_0x1c0, local_0x20, local_0x200, local_0x230, local_0x250, local_0x290, local_0x310, local_0x320, local_0x330;
    DYVal local_0x50, local_0x80, local_0xc8, local_0xf8;
    DYVal stack_chk_guard, v29, v30, v8, w8, w9;
    if (!arg0) goto label_0x1c39e0;
    r1 = DYCallSDK(class_getName, arg0, v30, arg2, arg3);
    if (!r1) goto label_0x1c39e0;
    if ((*DYVal(r1)) != 0x42) goto label_0x1c3114;
    if (r1[0x1] != 0x44) goto label_0x1c3114;
    if (r1[0x2] == 0x50) goto label_0x1c31d8;

label_0x1c3114: ;
    r2 = DYCallSDK(strncmp, r1, "BDAR", 4);
    if (!r2) goto label_0x1c31d8;
    if ((*DYVal(r1)) == 0x54) goto label_0x1c3178;
    if ((*DYVal(r1)) == 0x49) goto label_0x1c315c;
    if ((*DYVal(r1)) != 0x41) goto label_0x1c3188;
    if (r1[0x1] != 0x57) goto label_0x1c39e0;
    if (r1[0x2] == 0x45) goto label_0x1c31d8;
    goto label_0x1c39e0;

label_0x1c315c: ;
    if (r1[0x1] != 0x45) goto label_0x1c39e0;
    if (r1[0x2] == 0x53) goto label_0x1c31d8;
    goto label_0x1c39e0;

label_0x1c3178: ;
    if (r1[0x1] == 0x54) goto label_0x1c31d8;
    goto label_0x1c39e0;

label_0x1c3188: ;
    if ((*DYVal(r1)) != 0x42) goto label_0x1c31a0;
    if (r1[0x1] == 0x55) goto label_0x1c31d8;
    goto label_0x1c39e0;

label_0x1c31a0: ;
    if ((*DYVal(r1)) == 0x44) goto label_0x1c31cc;
    if ((*DYVal(r1)) != 0x43) goto label_0x1c39e0;
    if (r1[0x1] != 0x53) goto label_0x1c39e0;
    if (r1[0x2] == 0x4a) goto label_0x1c31d8;
    goto label_0x1c39e0;

label_0x1c31cc: ;
    if (r1[0x1] != 0x59) goto label_0x1c39e0;

label_0x1c31d8: ;
    r3 = DYCallSDK(strstr, r1, "Reward");
    if (r3) goto label_0x1c3228;
    r4 = DYCallSDK(strstr, r1, "Inspire");
    if (r4) goto label_0x1c3228;
    r5 = DYCallSDK(strstr, r1, "VideoAd");
    if (r5) goto label_0x1c3228;
    r6 = DYCallSDK(strstr, r1, "LuckyAd");
    if (r6) goto label_0x1c3228;
    r7 = DYCallSDK(strstr, r1, "BDAR");
    if (!r7) goto label_0x1c39e0;
    r8 = DYMsg(objc_getClass("NSString"), @selector(stringWithUTF8String:), r1);
    r9 = DYMsg(@[@"videoAdDidLoadSuccess:", @"luckyRewardedVideoAdDidLoadSuccess:"], @selector(countByEnumeratingWithState:objects:count:), &local_0x250, (v29 - 0xf0), 16);
    if (!r9) goto label_0x1c336c;

label_0x1c328c: ;

label_0x1c3290: ;
    if ((*DYVal(v8)) == @selector(iconOnlyMode)) goto label_0x1c32a0;
    r10 = DYCallSDK(objc_enumerationMutation, @[@"videoAdDidLoadSuccess:", @"luckyRewardedVideoAdDidLoadSuccess:"]);

label_0x1c32a0: ;
    r11 = DYCallSDK(NSSelectorFromString, v8[0]);
    r12 = hook_or_fn_0x1c4c44(arg0, r11);
    if (!r12) goto label_0x1c3350;
    r13 = DYMsg(objc_getClass("NSString"), @selector(stringWithFormat:), @"%@|%@");
    r14 = DYCallSDK(os_unfair_lock_lock, 0x88bfa8, r11, @"%@|%@");
    r15 = DYMsg(g_data_0x88d6d8, @selector(containsObject:), r13);
    r16 = DYCallSDK(os_unfair_lock_unlock, 0x88bfa8, r11, r13);
    if ((r15 & 1)) goto label_0x1c334c;
    r17 = DYCallSDK(imp_implementationWithBlock, &local_0x200, r11, r13);
    r18 = hook_or_fn_0x1cb920(arg0, r11, 0, 118);
    if (!r18) goto label_0x1c3344;
    *(&local_0x230 + 0x18) = r18;
    r19 = DYCallSDK(os_unfair_lock_lock, 0x88bfa8, r11, 0, 118);
    r20 = DYMsg(g_data_0x88d6d8, @selector(addObject:), r13);
    r21 = DYCallSDK(os_unfair_lock_unlock, 0x88bfa8, r11, r13, 118);
    goto label_0x1c3348;
    r22 = DYCallSDK(imp_removeBlock, r17, r11, r13, 118);
    r23 = __Block_object_dispose(&local_0x230, 8, r13, 118);
    if ((0 + 1) < r9) goto label_0x1c3290;
    r24 = DYMsg(@[@"videoAdDidLoadSuccess:", @"luckyRewardedVideoAdDidLoadSuccess:"], @selector(countByEnumeratingWithState:objects:count:), &local_0x250, (v29 - 0xf0), 16);
    if (r24) goto label_0x1c328c;
    r25 = DYMsg(@[@"videoAdDidStartPlay:", @"videoAdPlayDidStart:", @"luckyRewardedVideoAdDidStartPlay:", @"videoAdRenderSuccess:", @"videoAdDidRenderSuccess:", @"videoAdDidShow:", @"videoAdWillShow:", @"videoAdDidBecomeVisible:", @"showAdFromViewController:", @"showFromViewController:", @"showFromRootViewController:", @"presentFromViewController:"], @selector(countByEnumeratingWithState:objects:count:), &local_0x1c0, &local_0x330, 16);
    if (!r25) goto label_0x1c3570;

label_0x1c33b4: ;

label_0x1c33b8: ;
    if ((*DYVal(v8)) == g_data_0x88d000) goto label_0x1c33d0;
    r26 = DYCallSDK(objc_enumerationMutation, @[@"videoAdDidStartPlay:", @"videoAdPlayDidStart:", @"luckyRewardedVideoAdDidStartPlay:", @"videoAdRenderSuccess:", @"videoAdDidRenderSuccess:", @"videoAdDidShow:", @"videoAdWillShow:", @"videoAdDidBecomeVisible:", @"showAdFromViewController:", @"showFromViewController:", @"showFromRootViewController:", @"presentFromViewController:"]);

label_0x1c33d0: ;
    r27 = DYCallSDK(NSSelectorFromString, v8[0]);
    r28 = hook_or_fn_0x1c4c44(arg0, r27);
    if (!(r28 & 1)) goto label_0x1c354c;
    r29 = DYMsg(objc_getClass("NSString"), @selector(stringWithFormat:), @"%@|%@");
    r30 = DYCallSDK(os_unfair_lock_lock, 0x88bfa8, r27, @"%@|%@");
    r31 = DYMsg(g_data_0x88d6d8, @selector(containsObject:), r29);
    r32 = DYCallSDK(os_unfair_lock_unlock, 0x88bfa8, r27, r29);
    if ((r31 & 1)) goto label_0x1c3548;
    r33 = DYMsg(v8[0], @selector(hasPrefix:), @"show");
    if (!(r33 & 1)) goto label_0x1c343c;
    goto label_0x1c3450;

label_0x1c343c: ;
    r34 = DYMsg(1, @selector(hasPrefix:), @"present");
    r35 = DYCallSDK(class_getInstanceMethod, arg0, r27, @"present");
    if (!r35) goto label_0x1c346c;
    r36 = DYCallSDK(method_getReturnType, r35, &local_0x320, 16);

label_0x1c346c: ;
    if (!r34) goto label_0x1c34dc;
    if (0 == 0x63) goto label_0x1c3484;
    if (0 != 0x42) goto label_0x1c34dc;
    r37 = DYCallSDK(imp_implementationWithBlock, &local_0x190);
    r38 = hook_or_fn_0x1cb920(arg0, r27, 0, 0);
    if (!r38) goto label_0x1c3540;
    *(&local_0x230 + 0x18) = r38;
    r39 = DYCallSDK(os_unfair_lock_lock, 0x88bfa8, r27, 0, 0);
    r40 = DYMsg(g_data_0x88d6d8, @selector(addObject:), r29);
    goto label_0x1c3530;
    r41 = DYCallSDK(imp_implementationWithBlock, &local_0x158, r27, r29, 0);
    r42 = hook_or_fn_0x1cb920(arg0, r27, 0, 118);
    if (!r42) goto label_0x1c3538;
    *(&local_0x230 + 0x18) = r42;
    r43 = DYCallSDK(os_unfair_lock_lock, 0x88bfa8, r27, 0, 118);
    r44 = DYMsg(g_data_0x88d6d8, @selector(addObject:), r29);
    r45 = DYCallSDK(os_unfair_lock_unlock, 0x88bfa8, r27, r29, 118);
    goto label_0x1c3544;
    r46 = DYCallSDK(imp_removeBlock, r41, r27, r29, 118);
    goto label_0x1c3544;
    r47 = DYCallSDK(imp_removeBlock, r41, r27, r29, 118);
    r48 = __Block_object_dispose(&local_0x230, 8, r29, 118);
    if ((0 + 1) < r25) goto label_0x1c33b8;
    r49 = DYMsg(@[@"videoAdDidStartPlay:", @"videoAdPlayDidStart:", @"luckyRewardedVideoAdDidStartPlay:", @"videoAdRenderSuccess:", @"videoAdDidRenderSuccess:", @"videoAdDidShow:", @"videoAdWillShow:", @"videoAdDidBecomeVisible:", @"showAdFromViewController:", @"showFromViewController:", @"showFromRootViewController:", @"presentFromViewController:"], @selector(countByEnumeratingWithState:objects:count:), &local_0x1c0, &local_0x330, 16);
    if (r49) goto label_0x1c33b4;
    r50 = DYCallSDK(NSSelectorFromString, @"videoPlayPeriodObserver:duration:", 8, &local_0x1c0, &local_0x330);
    r51 = hook_or_fn_0x1c4c44(arg0, r50, &local_0x1c0, &local_0x330);
    if (!r51) goto label_0x1c3720;
    r52 = DYMsg(objc_getClass("NSString"), @selector(stringWithFormat:), @"%@|videoPlayPeriodObserver:duration:");
    r53 = DYCallSDK(os_unfair_lock_lock, 0x88bfa8, r50, @"%@|videoPlayPeriodObserver:duration:", &local_0x330);
    r54 = DYMsg(g_data_0x88d6d8, @selector(containsObject:), r52);
    r55 = DYCallSDK(os_unfair_lock_unlock, 0x88bfa8, r50, r52, &local_0x330);
    if ((r54 & 1)) goto label_0x1c371c;
    r56 = DYCallSDK(class_getInstanceMethod, arg0, r50, r52, &local_0x330);
    if (!r56) goto label_0x1c371c;
    r57 = DYCallSDK(method_getNumberOfArguments, r56, r50, r52, &local_0x330);
    if (r57 != 4) goto label_0x1c371c;
    r58 = DYCallSDK(method_getArgumentType, r56, 2, &local_0x320, 16);
    r59 = DYCallSDK(method_getArgumentType, r56, 3, &local_0x310, 16);
    if (0 != 0x64) goto label_0x1c3684;
    if (0 != 0x64) goto label_0x1c3684;
    r60 = DYCallSDK(imp_implementationWithBlock, &local_0x128, 3, &local_0x310, 16);
    r61 = hook_or_fn_0x1cb920(arg0, r50, 0, 118);
    if (!r61) goto label_0x1c370c;
    *(&local_0x230 + 0x18) = r61;
    r62 = DYCallSDK(os_unfair_lock_lock, 0x88bfa8, r50, 0, 118);
    r63 = DYMsg(g_data_0x88d6d8, @selector(addObject:), r52);
    goto label_0x1c3704;

label_0x1c3684: ;
    if (w9 != 0x51) goto label_0x1c371c;
    if (w8 != 0x51) goto label_0x1c371c;
    r64 = DYCallSDK(imp_implementationWithBlock, &local_0xf8);
    r65 = hook_or_fn_0x1cb920(arg0, r50, 0, 118);
    if (!r65) goto label_0x1c3714;
    *(&local_0x230 + 0x18) = r65;
    r66 = DYCallSDK(os_unfair_lock_lock, 0x88bfa8, r50, 0, 118);
    r67 = DYMsg(g_data_0x88d6d8, @selector(addObject:), r52);
    r68 = DYCallSDK(os_unfair_lock_unlock, 0x88bfa8, r50, r52, 118);
    goto label_0x1c3718;
    r69 = DYCallSDK(imp_removeBlock, r64, r50, r52, 118);
    goto label_0x1c3718;
    r70 = DYCallSDK(imp_removeBlock, r64, r50, r52, 118);
    r71 = __Block_object_dispose(&local_0x230, 8, r52, 118);
    r72 = DYCallSDK(NSSelectorFromString, @"videoAd:didClickCloseWithInfo:", 8, r52, 118);
    r73 = hook_or_fn_0x1c4c44(arg0, r72, r52, 118);
    if (!r73) goto label_0x1c37e0;
    r74 = DYMsg(objc_getClass("NSString"), @selector(stringWithFormat:), @"%@|videoAd:didClickCloseWithInfo:");
    r75 = DYCallSDK(os_unfair_lock_lock, 0x88bfa8, r72, @"%@|videoAd:didClickCloseWithInfo:", 118);
    r76 = DYMsg(g_data_0x88d6d8, @selector(containsObject:), r74);
    r77 = DYCallSDK(os_unfair_lock_unlock, 0x88bfa8, r72, r74, 118);
    if ((r76 & 1)) goto label_0x1c37dc;
    r78 = DYCallSDK(imp_implementationWithBlock, &local_0xc8, r72, r74, 118);
    r79 = hook_or_fn_0x1cb920(arg0, r72, 0, 118);
    if (!r79) goto label_0x1c37d4;
    *(&local_0x230 + 0x18) = r79;
    r80 = DYCallSDK(os_unfair_lock_lock, 0x88bfa8, r72, 0, 118);
    r81 = DYMsg(g_data_0x88d6d8, @selector(addObject:), r74);
    r82 = DYCallSDK(os_unfair_lock_unlock, 0x88bfa8, r72, r74, 118);
    goto label_0x1c37d8;
    r83 = DYCallSDK(imp_removeBlock, r78, r72, r74, 118);
    r84 = __Block_object_dispose(&local_0x230, 8, r74, 118);
    r85 = DYMsg(@[@"videoAdDidClose:", @"luckyRewardedVideoAdDidClose:"], @selector(countByEnumeratingWithState:objects:count:), &local_0x80, &local_0x290, 16);
    if (!r85) goto label_0x1c3904;

label_0x1c3820: ;
    if ((*DYVal(v8)) == g_data_0x88d000) goto label_0x1c3830;
    r86 = DYCallSDK(objc_enumerationMutation, @[@"videoAdDidClose:", @"luckyRewardedVideoAdDidClose:"]);
    r87 = DYCallSDK(NSSelectorFromString, (*DYVal(v8))[0]);
    r88 = hook_or_fn_0x1c4c44(arg0, r87);
    if (!r88) goto label_0x1c38e8;
    r89 = DYMsg(objc_getClass("NSString"), @selector(stringWithFormat:), @"%@|%@");
    r90 = DYCallSDK(os_unfair_lock_lock, 0x88bfa8, r87, @"%@|%@");
    r91 = DYMsg(g_data_0x88d6d8, @selector(containsObject:), r89);
    r92 = DYCallSDK(os_unfair_lock_unlock, 0x88bfa8, r87, r89);
    if ((r91 & 1)) goto label_0x1c38e4;
    r93 = DYCallSDK(imp_implementationWithBlock, &local_0x50, r87, r89);
    r94 = hook_or_fn_0x1cb920(arg0, r87, 0, 118);
    if (!r94) goto label_0x1c38dc;
    *(&local_0x230 + 0x18) = r94;
    r95 = DYCallSDK(os_unfair_lock_lock, 0x88bfa8, r87, 0, 118);
    r96 = DYMsg(g_data_0x88d6d8, @selector(addObject:), r89);
    r97 = DYCallSDK(os_unfair_lock_unlock, 0x88bfa8, r87, r89, 118);
    goto label_0x1c38e0;
    r98 = DYCallSDK(imp_removeBlock, r93, r87, r89, 118);
    r99 = __Block_object_dispose(&local_0x230, 8, r89, 118);
    if ((0 + 1) < r85) goto label_0x1c3824;
    r100 = DYMsg(@[@"videoAdDidClose:", @"luckyRewardedVideoAdDidClose:"], @selector(countByEnumeratingWithState:objects:count:), &local_0x80, &local_0x290, 16);
    if (r100) goto label_0x1c3820;

label_0x1c3904: ;
    r101 = DYCallSDK(NSSelectorFromString, @"rewardOneMore");
    r102 = hook_or_fn_0x1c4c44(arg0, r101);
    if (!r102) goto label_0x1c39dc;
    r103 = DYMsg(objc_getClass("NSString"), @selector(stringWithFormat:), @"%@|rewardOneMore");
    r104 = DYCallSDK(os_unfair_lock_lock, 0x88bfa8, r101, @"%@|rewardOneMore");
    r105 = DYMsg(g_data_0x88d6d8, @selector(containsObject:), r103);
    r106 = DYCallSDK(os_unfair_lock_unlock, 0x88bfa8, r101, r103);
    if ((r105 & 1)) goto label_0x1c39d8;
    r107 = DYCallSDK(imp_implementationWithBlock, &local_0x20, r101, r103);
    r108 = hook_or_fn_0x1cb920(arg0, r101, 0, 66);
    if (!r108) goto label_0x1c39d0;
    *(&local_0x230 + 0x18) = r108;
    r109 = DYCallSDK(os_unfair_lock_lock, 0x88bfa8, r101, 0, 66);
    r110 = DYMsg(g_data_0x88d6d8, @selector(addObject:), r103);
    r111 = DYCallSDK(os_unfair_lock_unlock, 0x88bfa8, r101, r103, 66);
    goto label_0x1c39d4;
    r112 = DYCallSDK(imp_removeBlock, r107, r101, r103, 66);
    r113 = __Block_object_dispose(&local_0x230, 8, r103, 66);
    if (stack_chk_guard != 0x88d000) goto label_0x1c39f4;
    return r8;

label_0x1c39f4: ;
    goto label_0x1c3a34;
    goto label_0x1c3a34;
    goto label_0x1c3a34;
    goto label_0x1c3a34;
    goto label_0x1c3a34;
    goto label_0x1c3a34;
    goto label_0x1c3a34;
    goto label_0x1c3a34;
    goto label_0x1c3a34;
    goto label_0x1c3a34;
    goto label_0x1c3a34;
    goto label_0x1c3a34;
    goto label_0x1c3a34;
    goto label_0x1c3a34;
    goto label_0x1c3a34;

label_0x1c3a34: ;
    r114 = __Block_object_dispose(&local_0x230, 8);
    goto label_0x1c3a44;
    r115 = __Unwind_Resume(r114, 8);

label_0x1c3228: ;
label_0x1c3344: ;
label_0x1c3348: ;
label_0x1c334c: ;
label_0x1c3350: ;
label_0x1c336c: ;
label_0x1c3450: ;
label_0x1c3484: ;
label_0x1c34dc: ;
label_0x1c3530: ;
label_0x1c3538: ;
label_0x1c3540: ;
label_0x1c3544: ;
label_0x1c3548: ;
label_0x1c354c: ;
label_0x1c3570: ;
label_0x1c3704: ;
label_0x1c370c: ;
label_0x1c3714: ;
label_0x1c3718: ;
label_0x1c371c: ;
label_0x1c3720: ;
label_0x1c37d4: ;
label_0x1c37d8: ;
label_0x1c37dc: ;
label_0x1c37e0: ;
label_0x1c3824: ;
label_0x1c3830: ;
label_0x1c38dc: ;
label_0x1c38e0: ;
label_0x1c38e4: ;
label_0x1c38e8: ;
label_0x1c39d0: ;
label_0x1c39d4: ;
label_0x1c39d8: ;
label_0x1c39dc: ;
label_0x1c39e0: ;
label_0x1c3a44: ;
    return (DYVal)DYVal();
}

// [0x1c3a48..0x1c3b0c]
DYVal hook_or_fn_0x1c3a48(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3;
    DYVal local_0x0;
    DYVal stack_chk_guard;

label_0x1c3a98: ;
    if (0 == 24) goto label_0x1c3ad4;
    if (!&local_0x0[0]) goto label_0x1c3acc;
    r1 = hook_or_fn_0x1c3d2c(&local_0x0[0], 0x5c2817);
    r2 = hook_or_fn_0x1c3d2c(&local_0x0[0], 0x5c2816);
    r3 = hook_or_fn_0x1c3d2c(&local_0x0[0], 0x5c2815);

label_0x1c3acc: ;
    goto label_0x1c3a98;

label_0x1c3ad4: ;

label_0x1c3adc: ;
    if ((16 - 8) != -8) goto label_0x1c3adc;
    if (stack_chk_guard != stack_chk_guard) goto label_0x1c3b08;
    return arg0;

label_0x1c3b08: ;
    return (DYVal)DYVal();
}

// [0x1c3b0c..0x1c3cd0] // Refs: DAIConfig
DYVal hook_or_fn_0x1c3b0c(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12, r13, r14, r15;
    DYVal local_0x40, local_0x48, local_0x8;
    DYVal v30;
    double d0 = 0.0, d8 = 0.0;
    r1 = DYMsg(objc_getClass("DAIConfig"), @selector(shared));
    r2 = DYMsg(r1, @selector(miniAppAdSkipEnabled));
    if (!r2) goto label_0x1c3cc0;
    if (!((arg1 == 0) ? DYVal(arg0 ) : DYVal(arg1))) goto label_0x1c3cbc;
    r3 = DYCallSDK(CACurrentMediaTime, ((arg1 == 0) ? DYVal(arg0 ) : DYVal(arg1)), arg1, arg2, v30);
    if (!arg2) goto label_0x1c3ba4;
    r4 = hook_or_fn_0x1c3cd0(((arg1 == 0) ? DYVal(arg0 ) : DYVal(arg1)), 0x5c2815, arg2, v30);
    r5 = hook_or_fn_0x1c3cd0(arg0, 0x5c2815, arg2, v30);
    if (d0 <= 0.0) goto label_0x1c3ba4;
    if ((d8 - d0) > 0.8) goto label_0x1c3cbc;

label_0x1c3ba4: ;
    r6 = hook_or_fn_0x1c3cd0(((arg1 == 0) ? DYVal(arg0 ) : DYVal(arg1)), 0x5c2817);
    r7 = hook_or_fn_0x1c3cd0(arg0, 0x5c2817);
    if (d0 <= 0.0) goto label_0x1c3be0;
    if ((d8 - d0) > 2.2) goto label_0x1c3cbc;

label_0x1c3be0: ;
    r8 = hook_or_fn_0x1c3d2c(((arg1 == 0) ? DYVal(arg0 ) : DYVal(arg1)), 0x5c2817);
    if (!arg0) goto label_0x1c3c0c;
    if (arg0 == ((arg1 == 0) ? DYVal(arg0 ) : DYVal(arg1))) goto label_0x1c3c0c;
    r9 = hook_or_fn_0x1c3d2c(arg0, 0x5c2817);

label_0x1c3c0c: ;
    r10 = DYMsg(objc_getClass("DAIConfig"), @selector(shared));
    r11 = DYMsg(r10, @selector(miniAppAdSkipMode));
    r12 = hook_or_fn_0x1c3d94(arg0);
    r13 = hook_or_fn_0x1c3d94(arg1);
    *&local_0x48 = /* weak */ arg0;
    *&local_0x40 = /* weak */ arg1;
    r14 = DYCallSDK(dispatch_time, 0, ((r11 == 1) ? DYVal(0x7270e00 ) : DYVal(0x14dc9380)));
    r15 = DYCallSDK(dispatch_after, r14, dispatch_main_q, &local_0x8);
    return arg0;

label_0x1c3cbc: ;
label_0x1c3cc0: ;
    return (DYVal)DYVal();
}

// [0x1c3cd0..0x1c3d2c] // Refs: NSNumber
DYVal hook_or_fn_0x1c3cd0(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4;
    DYVal v0;
    if (!arg0) goto label_0x1c3d1c;
    r1 = DYCallSDK(objc_getAssociatedObject, arg0, arg1, arg2, arg3);
    r2 = DYMsg(objc_getClass("NSNumber"), @selector(class));
    r3 = DYCallSDK(objc_opt_isKindOfClass, r1, r2, arg2, arg3);
    if (!(r3 & 1)) goto label_0x1c3d14;
    r4 = DYMsg(r1, @selector(doubleValue));
    goto label_0x1c3d20;

label_0x1c3d1c: ;

label_0x1c3d20: ;
    return v0;

label_0x1c3d14: ;
    return (DYVal)DYVal();
}

// [0x1c3d2c..0x1c3d94] // Refs: NSNumber
DYVal hook_or_fn_0x1c3d2c(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2;
    double d0 = 0.0, d8 = 0.0;
    if (!arg0) goto label_0x1c3d88;
    if (d8 <= 0.0) goto label_0x1c3d74;
    r1 = DYMsg(objc_getClass("NSNumber"), @selector(numberWithDouble:), d0);
    goto label_0x1c3d78;

label_0x1c3d74: ;
    r2 = DYCallSDK(objc_setAssociatedObject, arg0, arg1, 0, 1);
    if (d8 <= 0.0) goto label_0x1c3d88;

label_0x1c3d88: ;
    return arg0;

label_0x1c3d78: ;
    return (DYVal)DYVal();
}

// [0x1c3d94..0x1c3e2c]
DYVal hook_or_fn_0x1c3d94(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6;
    DYVal v0;
    if (!arg0) goto label_0x1c3e28;
    r1 = hook_or_fn_0x1c4b74(arg0, @"sendReward", kCFBooleanTrue, arg3);
    r2 = hook_or_fn_0x1c4b74(arg0, @"sendFirstReward", kCFBooleanTrue, arg3);
    r3 = hook_or_fn_0x1c4b74(arg0, @"rewardOneMore", kCFBooleanFalse, arg3);
    r4 = hook_or_fn_0x1c4b74(arg0, @"isEffective", kCFBooleanTrue, arg3);
    r5 = hook_or_fn_0x1c4b74(arg0, @"hasRewarded", kCFBooleanTrue, arg3);
    r6 = hook_or_fn_0x1c4b74(arg0, @"disableHostSendReward", kCFBooleanFalse, arg3);
    return arg0;

label_0x1c3e28: ;
    return v0;
}

// [0x1c3e2c..0x1c3ee0] // Refs: DAIConfig, TKKSChatBackingState
DYVal hook_or_fn_0x1c3e2c(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5;
    DYVal local_0x0;
    DYVal v0;
    r1 = DYMsg(objc_getClass("DAIConfig"), @selector(shared));
    r2 = DYMsg(r1, @selector(miniAppAdSkipEnabled));
    if (!r2) goto label_0x1c3ed8;
    if (!objc_getClass("TKKSChatBackingState")) goto label_0x1c3ed0;
    r3 = hook_or_fn_0x1c3ee0(((*(arg0 + 0x20) != 0) ? *(arg0 + 0x20) : *(arg0 + 0x28)), *(arg0 + 0x28), arg2, arg3);
    r4 = DYCallSDK(dispatch_time, 0, *(arg0 + 0x28), arg2, arg3);
    r5 = DYCallSDK(dispatch_after, r4, dispatch_main_q, &local_0x0, arg3);

label_0x1c3ed8: ;
    return v0;

label_0x1c3ed0: ;
    return (DYVal)DYVal();
}

// [0x1c3ee0..0x1c4294] // Refs: NSMutableArray
DYVal hook_or_fn_0x1c3ee0(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12, r13, r14, r15, r16;
    DYVal r17, r18, r19, r20, r21, r22, r23, r24, r25, r26, r27, r28, r29, r30, r31, r32;
    DYVal r33, r34, r35, r36, r37, r38, r39, r40, r41, r42, r43, r44, r45, r46, r47, r48;
    DYVal r49, r50, r51;
    DYVal local_0x130, local_0x30, local_0x70, local_0xb0;
    DYVal stack_chk_guard, v29, v8, w8, w9;
    double d0 = 0.0, d8 = 0.0;
    if (!arg0) goto label_0x1c3f14;
    goto label_0x1c3f38;

label_0x1c3f14: ;
    r1 = hook_or_fn_0x1c301c(arg1);
    if (r1) goto label_0x1c3f38;
    if (!arg1) goto label_0x1c4270;

label_0x1c3f38: ;
    r2 = DYCallSDK(CACurrentMediaTime, ((arg1 == 0) ? DYVal(arg1 ) : DYVal(arg1)));
    r3 = hook_or_fn_0x1c3cd0(((arg1 == 0) ? DYVal(arg1 ) : DYVal(arg1)), 0x5c2816);
    if (d0 <= 0.0) goto label_0x1c3f7c;
    if ((d8 - d0) > 1.8) goto label_0x1c4268;

label_0x1c3f7c: ;
    r4 = hook_or_fn_0x1c3d2c(((arg1 == 0) ? DYVal(arg1 ) : DYVal(arg1)), 0x5c2816);
    if (arg1 == ((arg1 == 0) ? DYVal(arg1 ) : DYVal(arg1))) goto label_0x1c3fac;
    r5 = hook_or_fn_0x1c3d2c(arg1, 0x5c2816);

label_0x1c3fac: ;
    r6 = hook_or_fn_0x1c3d94(arg1);
    r7 = hook_or_fn_0x1c3d94(arg1);
    r8 = DYMsg(objc_getClass("NSMutableArray"), @selector(array));
    r9 = DYMsg(r8, @selector(addObject:), arg1);
    r10 = hook_or_fn_0x1c301c(arg1, arg1);
    if (!r10) goto label_0x1c3ffc;
    r11 = DYMsg(r8, @selector(containsObject:), r10);
    if ((r11 & 1)) goto label_0x1c3ffc;
    r12 = DYMsg(r8, @selector(addObject:), r10);

label_0x1c3ffc: ;
    if (!arg1) goto label_0x1c400c;
    goto label_0x1c4024;

label_0x1c400c: ;
    r13 = hook_or_fn_0x1c46ac(arg1, 0);
    r14 = DYMsg(r8, @selector(countByEnumeratingWithState:objects:count:), &local_0x70, (v29 - 0xf0), 16);
    if (!r14) goto label_0x1c4254;

label_0x1c4054: ;
    if ((*DYVal(v8)) == (*DYVal(v8))) goto label_0x1c4064;
    r15 = DYCallSDK(objc_enumerationMutation, r8);

label_0x1c4064: ;
    r16 = DYCallSDK(NSSelectorFromString, @"videoPlayPeriodObserver:duration:");
    r17 = DYMsg(v8[0], @selector(class));
    r18 = DYCallSDK(class_getInstanceMethod, r17, r16);
    if (!r18) goto label_0x1c4100;
    r19 = DYCallSDK(method_getNumberOfArguments, r18, r16);
    if (r19 != 4) goto label_0x1c4100;
    r20 = DYCallSDK(method_getArgumentType, r18, 2, (v29 - 0x100), 16);
    r21 = DYCallSDK(method_getArgumentType, r18, 3, &local_0x130, 16);
    if (w9 != 0x64) goto label_0x1c40dc;
    if (w8 != 0x64) goto label_0x1c40dc;
    r22 = DYMsg(v8[0], r16, &local_0x130);
    goto label_0x1c4100;

label_0x1c40dc: ;
    if (w9 != 0x51) goto label_0x1c4100;
    if (w8 != 0x51) goto label_0x1c4100;
    r23 = DYMsg(v8[0], r16, 35);
    r24 = DYMsg(@[@"videoAdBecomeEffective:", @"luckyRewardedVideoAdBecomeEffective:"], @selector(countByEnumeratingWithState:objects:count:), &local_0x30, &local_0xb0, 16);
    if (!r24) goto label_0x1c4188;

label_0x1c4118: ;
    if ((*DYVal(v8)) == (*DYVal(v8))) goto label_0x1c4128;
    r25 = DYCallSDK(objc_enumerationMutation, @[@"videoAdBecomeEffective:", @"luckyRewardedVideoAdBecomeEffective:"]);

label_0x1c4128: ;
    r26 = DYCallSDK(NSSelectorFromString, v8[0]);
    r27 = DYMsg(v8[0], @selector(class));
    r28 = DYCallSDK(class_getInstanceMethod, r27, r26);
    if (!r28) goto label_0x1c4158;
    r29 = DYCallSDK(method_getNumberOfArguments, r28, r26);
    if (r29 != 3) goto label_0x1c4158;
    r30 = DYMsg(v8[0], r26, r13);
    if ((0 + 1) < r24) goto label_0x1c411c;
    goto label_0x1c4178;
    if (r26 != 1) goto label_0x1c4290;
    r31 = DYCallSDK(objc_begin_catch, r30, r26, r13);
    r32 = DYCallSDK(objc_end_catch, r31, r26, r13);
    goto label_0x1c4158;
    r33 = DYMsg(@[@"videoAdBecomeEffective:", @"luckyRewardedVideoAdBecomeEffective:"], @selector(countByEnumeratingWithState:objects:count:), &local_0x30, &local_0xb0, 16);
    if (r33) goto label_0x1c4118;

label_0x1c4188: ;
    r34 = DYCallSDK(NSSelectorFromString, @"luckyRewardedVideoAdBecomeEffective:callback:");
    r35 = DYMsg(v8[0], @selector(class));
    r36 = DYCallSDK(class_getInstanceMethod, r35, r34);
    if (!r36) goto label_0x1c41c0;
    r37 = DYCallSDK(method_getNumberOfArguments, r36, r34);
    if (r37 != 4) goto label_0x1c41c0;
    r38 = DYMsg(v8[0], r34, r13);

label_0x1c41c0: ;
    r39 = DYCallSDK(NSSelectorFromString, @"luckyRewardedVideoAdBecomeEffective:extraParams:callback:");
    r40 = DYMsg(v8[0], @selector(class));
    r41 = DYCallSDK(class_getInstanceMethod, r40, r39);
    if (!r41) goto label_0x1c41fc;
    r42 = DYCallSDK(method_getNumberOfArguments, r41, r39);
    if (r42 != 5) goto label_0x1c41fc;
    r43 = DYMsg(v8[0], r39, r13);
    if ((0 + 1) < r14) goto label_0x1c4058;
    goto label_0x1c4244;
    if (r39 != 1) goto label_0x1c4290;
    r44 = DYCallSDK(objc_begin_catch, r43, r39, r13, NSDictionary0__struct);
    r45 = DYCallSDK(objc_end_catch, r44, r39, r13, NSDictionary0__struct);
    goto label_0x1c4100;
    if (r39 != 1) goto label_0x1c4290;
    r46 = DYCallSDK(objc_begin_catch, r45, r39, r13, NSDictionary0__struct);
    r47 = DYCallSDK(objc_end_catch, r46, r39, r13, NSDictionary0__struct);
    goto label_0x1c41fc;
    if (r39 != 1) goto label_0x1c4290;
    r48 = DYCallSDK(objc_begin_catch, r47, r39, r13, NSDictionary0__struct);
    r49 = DYCallSDK(objc_end_catch, r48, r39, r13, NSDictionary0__struct);
    goto label_0x1c41c0;
    r50 = DYMsg(r8, @selector(countByEnumeratingWithState:objects:count:), &local_0x70, (v29 - 0xf0), 16);
    if (r50) goto label_0x1c4054;
    if (stack_chk_guard != v8) goto label_0x1c428c;
    return arg0;

label_0x1c428c: ;

label_0x1c4290: ;
    r51 = __Unwind_Resume();

label_0x1c4024: ;
label_0x1c4058: ;
label_0x1c4100: ;
label_0x1c411c: ;
label_0x1c4158: ;
label_0x1c4178: ;
label_0x1c41fc: ;
label_0x1c4244: ;
label_0x1c4254: ;
label_0x1c4268: ;
label_0x1c4270: ;
    return (DYVal)DYVal();
}

#pragma mark - @implementation DAIMiniAppAdSkip

@implementation DAIMiniAppAdSkip

// [0x1c2ca4..0x1c2cd0]
+ (void)installIfEnabled {
    DYVal r1, r2;
    r1 = DYMsg(objc_getClass("DAIConfig"), @selector(shared));
    r2 = DYMsg(r1, @selector(miniAppAdSkipEnabled));
    return;
}

// [0x1c2cd0..0x1c2e78]
+ (void)handleViewControllerDidAppear:(id)handleViewControllerDidAppear {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12, r13, r14, r15, r16;
    DYVal r17, r18, r19, r20, r21, r22, r23;
    DYVal v8;
    double d0 = 0.0, d1 = 0.0;
    if (!handleViewControllerDidAppear) goto label_0x1c2e6c;
    r1 = DYMsg(objc_getClass("DAIConfig"), @selector(shared));
    r2 = DYMsg(r1, @selector(miniAppAdSkipEnabled));
    if (!r2) goto label_0x1c2e6c;
    r3 = DYMsg(handleViewControllerDidAppear, @selector(class));
    r4 = DYCallSDK(NSStringFromClass, r3, handleViewControllerDidAppear);
    r5 = DYMsg(((r4 == 0) ? DYVal(@"" ) : DYVal(r4)), @selector(hasPrefix:), @"BDP");
    if ((r5 & 1)) goto label_0x1c2d98;
    r6 = DYMsg(((r4 == 0) ? DYVal(@"" ) : DYVal(r4)), @selector(hasPrefix:), @"BDAR");
    if ((r6 & 1)) goto label_0x1c2d98;
    r7 = DYMsg(((r4 == 0) ? DYVal(@"" ) : DYVal(r4)), @selector(hasPrefix:), @"BU");
    if ((r7 & 1)) goto label_0x1c2d98;
    r8 = DYMsg(((r4 == 0) ? DYVal(@"" ) : DYVal(r4)), @selector(hasPrefix:), @"CSJ");
    if ((r8 & 1)) goto label_0x1c2d98;
    r9 = DYMsg(((r4 == 0) ? DYVal(@"" ) : DYVal(r4)), @selector(containsString:), @"Reward");
    if ((r9 & 1)) goto label_0x1c2d98;
    r10 = DYMsg(((r4 == 0) ? DYVal(@"" ) : DYVal(r4)), @selector(containsString:), @"Inspire");
    if ((r10 & 1)) goto label_0x1c2d98;
    r11 = DYMsg(((r4 == 0) ? DYVal(@"" ) : DYVal(r4)), @selector(containsString:), @"VideoAd");
    if (!r11) goto label_0x1c2e68;

label_0x1c2d98: ;
    r12 = DYMsg(objc_getClass("NSDate"), @selector(timeIntervalSinceReferenceDate));
    if (g_data_0x88be16 != 1) goto label_0x1c2dcc;
    if ((d0 - d1) <= 8) goto label_0x1c2e08;

label_0x1c2dcc: ;
    *(v8 + 0x6e0) = d0;
    if ((g_data_0x88be17 & 1)) goto label_0x1c2e08;
    g_data_0x88be17 = 1;
    r13 = DYCallSDK(dispatch_get_global_queue, 17, 0);
    r14 = DYCallSDK(dispatch_async, r13, __global_block_0x1c52c0);

label_0x1c2e08: ;
    r15 = hook_or_fn_0x1c2e78(((r4 == 0) ? DYVal(@"" ) : DYVal(r4)));
    if (!r15) goto label_0x1c2e68;
    r16 = hook_or_fn_0x1c2ff4(r15);
    r17 = hook_or_fn_0x1c301c(handleViewControllerDidAppear);
    r18 = DYMsg(handleViewControllerDidAppear, @selector(class));
    r19 = hook_or_fn_0x1c30c0(r18);
    if (!r17) goto label_0x1c2e4c;
    r20 = DYMsg(r17, @selector(class));
    r21 = hook_or_fn_0x1c30c0(r20);
    goto label_0x1c2e54;

label_0x1c2e4c: ;

label_0x1c2e54: ;
    r22 = hook_or_fn_0x1c3a48(handleViewControllerDidAppear);
    r23 = hook_or_fn_0x1c3b0c(handleViewControllerDidAppear, handleViewControllerDidAppear, 0);

label_0x1c2e6c: ;
    return;

label_0x1c2e68: ;
    return;
}

@end
