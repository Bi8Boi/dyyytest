// ============================================================================
//  DY778SeatAudienceReading.mm
//  Subsystem : DY778 / Core
//  Hierarchy : DY778SeatAudienceReading : NSObject
//  Layout    : Binary Class @ 0x886bc8 | Instance Size: 112 bytes
//  Members   : 15 ivars, 5 properties, 13 methods, 39 helper/hook funcs
//  Class Refs: DY778SeatAudienceState, HTSLiveRoom, IESLiveDIManager, IESLiveInteractDynamicContainerComponent, IESLiveMediaMultiLinkerInfoView, IESLiveMultiLinkerInfoView, NSArray, NSDictionary (+10 more)
// ============================================================================

#import "DYinsHeaders.h"
#import "HostAppHeaders.h"

#pragma mark - Associated Static Helpers, Block Callbacks & Hook Replacements

// [0x346598..0x346648]
DYVal hook_or_fn_0x346598(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6, r7;
    DYVal v30, v5;
    if (!*(arg0 + 0x38)) goto label_0x346634;
    r1 = DYMsg(*(arg0 + 0x30), @selector(isCurrent));
    if (!r1) goto label_0x346634;
    r2 = DYMsg(*(arg0 + 0x30), @selector(readings));
    r3 = DYMsg(*(arg0 + 0x38), @selector(roomID));
    r4 = DYMsg(r2, @selector(objectForKeyedSubscript:), r3);
    if (r4 != *(arg0 + 0x38)) goto label_0x346634;
    r5 = DYCallSDK(CACurrentMediaTime, r2, v30, r3, arg3);
    r6 = DYMsg(*(arg0 + 0x38), @selector(finish:room:error:at:), *(arg0 + 0x40), r2, arg0, v5);
    if (!r6) goto label_0x346634;
    r7 = DYMsg(*(arg0 + 0x30), @selector(refresh));
    return *(arg0 + 0x30);

label_0x346634: ;
    return (DYVal)DYVal();
}

// [0x346648..0x346800] // Refs: DY778SeatAudienceState, NSMutableDictionary
DYVal hook_or_fn_0x346648(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12, r13, r14, r15, r16;
    DYVal r17, r18, r19, r20, r21, r22, r23, r24, r25, r26, r27, r28;
    DYVal v2;
    double d0 = 0.0, d8 = 0.0;
    if (!arg0) goto label_0x346744;
    r1 = DYMsg(arg1, @selector(length));
    if (!r1) goto label_0x346688;
    (*DYVal(0x88ed60)) = /* weak */ arg0;
    r2 = DYMsg(arg1, @selector(copy));
    g_data_0x88ed68 = r2;

label_0x346688: ;
    if (g_data_0x88bea1 != 1) goto label_0x346744;
    r3 = DYCallSDK(objc_getAssociatedObject, arg0, 0x88bea2);
    if (!(g_data_0x88bea0 & 1)) goto label_0x346734;
    r4 = hook_or_fn_0x190cc4(@"seatAudience.enabled", 0x88bea2);
    if (!r4) goto label_0x346734;
    r5 = DYMsg(arg1, @selector(length));
    if (!r5) goto label_0x346734;
    r6 = hook_or_fn_0x302d00(arg0, arg1);
    if (!(r6 & 1)) goto label_0x346734;
    r7 = hook_or_fn_0x191df0(r6, arg1);
    r8 = DYMsg(r3, @selector(roomID));
    r9 = DYMsg(r8, @selector(isEqual:), arg1);
    if (!(r9 & 1)) goto label_0x346754;
    r10 = DYMsg(r3, @selector(accountID));
    r11 = DYMsg(r10, @selector(isEqual:), ((r7 == 0) ? DYVal(@"" ) : DYVal(r7)));
    if (!(r11 & 1)) goto label_0x346758;
    goto label_0x3467cc;

label_0x346734: ;
    if (!r3) goto label_0x346744;
    r12 = hook_or_fn_0x346800(arg0);
    return arg0;

label_0x346758: ;
    r13 = hook_or_fn_0x346800(arg0);
    r14 = DYMsg(objc_getClass("DY778SeatAudienceState"), @selector(new));
    r15 = DYMsg(r14, @selector(setOwner:), arg0);
    r16 = DYMsg(r14, @selector(setRoomID:), arg1);
    r17 = DYMsg(r14, @selector(setAccountID:), ((r7 == 0) ? DYVal(@"" ) : DYVal(r7)));
    r18 = DYMsg(objc_getClass("NSMutableDictionary"), @selector(new));
    r19 = DYMsg(r14, @selector(setBadges:), r18);
    r20 = DYMsg(objc_getClass("NSMutableDictionary"), @selector(new));
    r21 = DYMsg(r14, @selector(setReadings:), r20);
    r22 = DYCallSDK(objc_setAssociatedObject, arg0, 0x88bea2, r14, 1);
    r23 = DYMsg(g_data_0x88ed70, @selector(addObject:), r14);

label_0x3467cc: ;
    r24 = DYCallSDK(CACurrentMediaTime);
    r25 = DYMsg(r14, @selector(layoutAt));
    if (d8 > d0) goto label_0x3467f8;
    r26 = DYCallSDK(CACurrentMediaTime, r25);
    r27 = DYMsg(r14, @selector(setLayoutAt:), v2);
    r28 = DYMsg(r14, @selector(refresh));
    goto label_0x346740;

label_0x346740: ;
label_0x346744: ;
label_0x346754: ;
label_0x3467f8: ;
    return (DYVal)DYVal();
}

// [0x346800..0x34686c]
DYVal hook_or_fn_0x346800(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4;
    if (!arg0) goto label_0x346860;
    if (!g_data_0x88bea1) goto label_0x346860;
    r1 = DYCallSDK(objc_getAssociatedObject, arg0, 0x88bea2, arg2, arg3);
    if (!r1) goto label_0x34685c;
    r2 = DYMsg(r1, @selector(clear));
    r3 = DYMsg(g_data_0x88ed70, @selector(removeObject:), r1);
    r4 = DYCallSDK(objc_setAssociatedObject, arg0, 0x88bea2, 0, 1);

label_0x346860: ;
    return arg0;

label_0x34685c: ;
    return (DYVal)DYVal();
}

// [0x34686c..0x346994] // Refs: NSThread
DYVal hook_or_fn_0x34686c(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10;
    DYVal local_0x0, local_0x28, local_0x30, local_0x70;
    DYVal stack_chk_guard, v30, v8;
    r1 = DYMsg(objc_getClass("NSThread"), @selector(isMainThread));
    if (!(r1 & 1)) goto label_0x346968;
    if (!(g_data_0x88bea0 & 1)) goto label_0x346958;
    r2 = hook_or_fn_0x190cc4(@"seatAudience.enabled", arg1, arg2, arg3);
    if (!r2) goto label_0x346958;
    r3 = DYMsg(g_data_0x88ed70, @selector(allObjects));
    r4 = DYMsg(r3, @selector(countByEnumeratingWithState:objects:count:), &local_0x30, &local_0x70, 16);
    if (!r4) goto label_0x346954;

label_0x3468e8: ;
    if ((*DYVal(v8)) == g_data_0x88e000) goto label_0x3468f8;
    r5 = DYCallSDK(objc_enumerationMutation, r3);

label_0x3468f8: ;
    r6 = DYMsg(v8[0], @selector(updatePending));
    if ((r6 & 1)) goto label_0x346940;
    r7 = DYMsg(v8[0], @selector(setUpdatePending:), 1);
    *&local_0x28 = /* weak */ v8[0];
    r8 = DYCallSDK(dispatch_time, 0, 0x4c4b400, 1);
    r9 = DYCallSDK(dispatch_after, r8, dispatch_main_q, &local_0x0);
    if ((0 + 1) < r4) goto label_0x3468ec;
    r10 = DYMsg(r3, @selector(countByEnumeratingWithState:objects:count:), &local_0x30, &local_0x70, 16);
    if (r10) goto label_0x3468e8;
    if (stack_chk_guard != v8) goto label_0x346990;
    return r3;
    if (stack_chk_guard != v8) goto label_0x346990;
    return DYCallSDK(dispatch_async, dispatch_main_q, __global_block_0x3469bc, v30, &local_0x70);

label_0x346990: ;

label_0x3468ec: ;
label_0x346940: ;
label_0x346954: ;
label_0x346958: ;
label_0x346968: ;
    return (DYVal)DYVal();
}

// [0x346994..0x3469bc]
DYVal hook_or_fn_0x346994(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2;
    r1 = DYMsg(*(arg0 + 0x20), @selector(setUpdatePending:), 0);
    r2 = DYMsg(*(arg0 + 0x20), @selector(refresh));
    return *(arg0 + 0x20);
}

// [0x3469bc..0x3469c0] // GlobalBlock struct @ 0x747d30
DYVal __global_block_invoke_0x3469bc(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    return hook_or_fn_0x34686c(arg0, arg1, arg2, arg3);
}

// [0x3469c0..0x346bb0] // Refs: IESLiveInteractDynamicContainerComponent, NSMethodSignature
DYVal hook_or_fn_0x3469c0(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12, r13, r14, r15, r16;
    DYVal r17;
    DYVal local_0x40, local_0x78, local_0x8;
    DYVal v0, v29, v30;
    r1 = DYCallSDK(NSSelectorFromString, arg0, arg1, arg2, v30);
    r2 = DYCallSDK(class_getInstanceMethod, DYCallSDK(NSClassFromString, @"IESLiveInteractDynamicContainerComponent"), r1, arg2, v30);
    if (!r2) goto label_0x346b94;
    r3 = DYCallSDK(method_getTypeEncoding, r2, r1, arg2, v30);
    r4 = DYMsg(objc_getClass("NSMethodSignature"), @selector(signatureWithObjCTypes:), r3);
    r5 = DYMsg(r4, @selector(numberOfArguments));
    if (r5 != (arg1 + 2)) goto label_0x346b90;
    r6 = DYMsg(r4, @selector(methodReturnType));
    if ((*DYVal(r6)) != 0x76) goto label_0x346b90;

label_0x346a44: ;
    if (!arg1) goto label_0x346a70;
    r7 = DYMsg(r4, @selector(getArgumentTypeAtIndex:), (0 + 2));
    if ((*DYVal(r7)) != 64) goto label_0x346b90;
    if (!r7[0x1]) goto label_0x346a44;
    goto label_0x346b90;
    if (arg1 == 1) goto label_0x346ad8;
    if (arg1 != 2) goto label_0x346b18;
    r8 = DYCallSDK(imp_implementationWithBlock, &local_0x78, (0 + 2));
    goto label_0x346b54;
    r9 = DYCallSDK(imp_implementationWithBlock, &local_0x40, (0 + 2));
    goto label_0x346b54;

label_0x346b18: ;
    r10 = DYCallSDK(imp_implementationWithBlock, &local_0x8);
    r11 = hook_or_fn_0x190c48(DYCallSDK(NSClassFromString, @"IESLiveInteractDynamicContainerComponent"), r1, r10, ((v29 - 0x70) + 0x18));
    if ((r11 & 1)) goto label_0x346b6c;
    r12 = DYCallSDK(imp_removeBlock, r10, r1, r10, ((v29 - 0x70) + 0x18));

label_0x346b6c: ;
    r13 = DYMsg(@"连线主播人数 / ", @selector(stringByAppendingString:), arg0);
    r14 = hook_or_fn_0x19213c(r13, r11, arg0);
    r15 = __Block_object_dispose((v29 - 0x70), 8, arg0);
    return arg0;
    goto label_0x346ba4;

label_0x346ba4: ;
    r16 = __Block_object_dispose((v29 - 0x70), 8);
    r17 = __Unwind_Resume(v0, 8);

label_0x346a70: ;
label_0x346ad8: ;
label_0x346b54: ;
label_0x346b90: ;
label_0x346b94: ;
    return (DYVal)DYVal();
}

// [0x346bb0..0x346cfc] // GlobalBlock struct @ 0x747d90
DYVal __global_block_invoke_0x346bb0(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12, r13, r14, r15, r16;
    DYVal local_0x0, local_0x48;
    DYVal stack_chk_guard, v8;
    r1 = DYMsg(arg1, @selector(userInfo));
    r2 = DYMsg(r1, @selector(objectForKeyedSubscript:), @"key");
    r3 = DYMsg(r2, @selector(length));
    if (!r3) goto label_0x346c08;
    r4 = DYMsg(r2, @selector(hasPrefix:), @"seatAudience.");
    if (!r4) goto label_0x346ce0;
    r5 = hook_or_fn_0x190cc4(@"seatAudience.enabled", arg1, @"seatAudience.", arg3);
    if (!(r5 & 1)) goto label_0x346c70;
    r6 = DYMsg(g_data_0x88ed70, @selector(allObjects));
    r7 = DYMsg(r6, @selector(count));
    if (r7) goto label_0x346cd8;
    if (!(*DYVal(0x88ed60))) goto label_0x346cd8;
    r8 = hook_or_fn_0x302d00((*DYVal(0x88ed60)), g_data_0x88ed68, @"seatAudience.", arg3);
    if (!r8) goto label_0x346cdc;
    r9 = hook_or_fn_0x346648((*DYVal(0x88ed60)), g_data_0x88ed68, @"seatAudience.", arg3);
    goto label_0x346cd0;
    r10 = DYMsg(g_data_0x88ed70, @selector(allObjects));
    r11 = DYMsg(r10, @selector(countByEnumeratingWithState:objects:count:), &local_0x0, &local_0x48, 16);
    if (!r11) goto label_0x346cd0;

label_0x346c90: ;
    if ((*DYVal(v8)) == g_data_0x88e000) goto label_0x346ca0;
    r12 = DYCallSDK(objc_enumerationMutation, r10);
    r13 = DYMsg((*DYVal(v8))[0], @selector(owner));
    r14 = hook_or_fn_0x346800(r13);
    if ((0 + 1) < r11) goto label_0x346c94;
    r15 = DYMsg(r10, @selector(countByEnumeratingWithState:objects:count:), &local_0x0, &local_0x48, 16);
    if (r15) goto label_0x346c90;
    goto label_0x346ce0;

label_0x346cdc: ;
    r16 = hook_or_fn_0x34686c();
    if (stack_chk_guard != v8) goto label_0x346cf8;
    return r1;

label_0x346cf8: ;

label_0x346c08: ;
label_0x346c70: ;
label_0x346c94: ;
label_0x346ca0: ;
label_0x346cd0: ;
label_0x346cd8: ;
label_0x346ce0: ;
    return (DYVal)DYVal();
}

// [0x346cfc..0x346d0c] // GlobalBlock struct @ 0x747d70
DYVal __global_block_invoke_0x346cfc(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    g_data_0x88bea0 = 1;
    return arg0;
}

// [0x346d0c..0x346da4] // GlobalBlock struct @ 0x747d50
DYVal __global_block_invoke_0x346d0c(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6;
    DYVal local_0x0, local_0x48;
    DYVal stack_chk_guard, v8;
    g_data_0x88bea0 = 0;
    r1 = DYMsg(g_data_0x88ed70, @selector(allObjects));
    r2 = DYMsg(r1, @selector(countByEnumeratingWithState:objects:count:), &local_0x0, &local_0x48, 16);
    if (!r2) goto label_0x346d8c;

label_0x346d4c: ;
    if ((*DYVal(v8)) == g_data_0x88e000) goto label_0x346d5c;
    r3 = DYCallSDK(objc_enumerationMutation, r1);
    r4 = DYMsg((*DYVal(v8))[0], @selector(owner));
    r5 = hook_or_fn_0x346800(r4);
    if ((0 + 1) < r2) goto label_0x346d50;
    r6 = DYMsg(r1, @selector(countByEnumeratingWithState:objects:count:), &local_0x0, &local_0x48, 16);
    if (r6) goto label_0x346d4c;
    if (stack_chk_guard != (*DYVal(v8))) goto label_0x346da0;
    return r1;

label_0x346da0: ;

label_0x346d50: ;
label_0x346d5c: ;
label_0x346d8c: ;
    return (DYVal)DYVal();
}

// [0x346da4..0x346df0]
DYVal hook_or_fn_0x346da4(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2;
    DYVal v23, v8;
    r1 = (v8[0x8][0x18])(arg1, v23, arg2, arg3);
    r2 = hook_or_fn_0x346e68(arg1, arg0[0x30], arg2, arg3);
    return arg1;
}

// [0x346df0..0x346e2c]
DYVal hook_or_fn_0x346df0(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2;
    DYVal v22, v8;
    r1 = (v8[0x8][0x18])(arg1, v22, arg2, arg3);
    r2 = hook_or_fn_0x346e68(arg1, arg0[0x30], arg2, arg3);
    return arg1;
}

// [0x346e2c..0x346e68]
DYVal hook_or_fn_0x346e2c(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2;
    DYVal v21, v8;
    r1 = (v8[0x8][0x18])(arg1, v21, arg2, arg3);
    r2 = hook_or_fn_0x346e68(arg1, arg0[0x30], arg2, arg3);
    return arg1;
}

// [0x346e68..0x346f64] // Refs: NSThread
DYVal hook_or_fn_0x346e68(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10;
    DYVal local_0x0, local_0x48, local_0x78;
    DYVal stack_chk_guard, v0, v2, v8;
    r1 = DYMsg(objc_getClass("NSThread"), @selector(isMainThread));
    if (!(r1 & 1)) goto label_0x346ea8;
    if (!arg1) goto label_0x346edc;
    r2 = DYMsg(g_data_0x88ed78, @selector(removeObject:), arg0);
    goto label_0x346ee0;
    r3 = DYCallSDK(dispatch_async, dispatch_main_q, &local_0x48, arg0, arg3);
    goto label_0x346f40;

label_0x346edc: ;
    r4 = DYMsg(v0, @selector(addObject:), v2);
    r5 = DYMsg(g_data_0x88ed70, @selector(allObjects));
    r6 = DYMsg(r5, @selector(countByEnumeratingWithState:objects:count:), &local_0x0, &local_0x78, 16);
    if (!r6) goto label_0x346f38;

label_0x346f04: ;
    if ((*DYVal(v8)) == g_data_0x88e000) goto label_0x346f14;
    r7 = DYCallSDK(objc_enumerationMutation, r5);
    r8 = DYMsg((*DYVal(v8))[0], @selector(setProvider:), 0);
    if ((0 + 1) < r6) goto label_0x346f08;
    r9 = DYMsg(r5, @selector(countByEnumeratingWithState:objects:count:), &local_0x0, &local_0x78, 16);
    if (r9) goto label_0x346f04;
    r10 = hook_or_fn_0x34686c(r5, &local_0x0, &local_0x78);
    if (stack_chk_guard != (*DYVal(v8))) goto label_0x346f60;
    return arg0;

label_0x346f60: ;

label_0x346ea8: ;
label_0x346ee0: ;
label_0x346f08: ;
label_0x346f14: ;
label_0x346f38: ;
label_0x346f40: ;
    return (DYVal)DYVal();
}

// [0x346f64..0x346f74]
DYVal hook_or_fn_0x346f64(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    return hook_or_fn_0x346e68(arg0[0x20], arg0[0x28], arg2, arg3);
}

// [0x3474b4..0x347608] // Refs: HTSLiveRoom, NSDictionary
DYVal hook_or_fn_0x3474b4(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9;
    r1 = DYCallSDK(objc_opt_isKindOfClass, arg0, DYCallSDK(NSClassFromString, @"HTSLiveRoom"), arg2, arg3);
    if (!(r1 & 1)) goto label_0x3474e8;
    goto label_0x3475f8;
    r2 = DYMsg(objc_getClass("NSDictionary"), @selector(class));
    r3 = DYCallSDK(objc_opt_isKindOfClass, arg0, r2, arg2, arg3);
    if (!(r3 & 1)) goto label_0x34751c;
    r4 = DYMsg(arg0, @selector(objectForKeyedSubscript:), @"status");
    if (!r4) goto label_0x347524;
    goto label_0x3475f4;

label_0x34751c: ;
    goto label_0x3475f8;

label_0x347524: ;
    r5 = DYMsg(arg0, @selector(objectForKeyedSubscript:), @"owner");
    if (!r5) goto label_0x34754c;
    goto label_0x3475f0;

label_0x34754c: ;
    r6 = DYMsg(arg0, @selector(objectForKeyedSubscript:), @"ownerUserId");
    if (!r6) goto label_0x347574;
    goto label_0x3475ec;

label_0x347574: ;
    r7 = DYMsg(arg0, @selector(objectForKeyedSubscript:), @"ownerUserID");
    if (!r7) goto label_0x34759c;
    goto label_0x3475e8;

label_0x34759c: ;
    r8 = DYMsg(arg0, @selector(objectForKeyedSubscript:), @"owner_user_id");
    if (!r8) goto label_0x3475c4;
    goto label_0x3475e4;

label_0x3475c4: ;
    r9 = DYMsg(arg0, @selector(objectForKeyedSubscript:), @"isFinished");
    return (r9 != 0);

label_0x3474e8: ;
label_0x3475e4: ;
label_0x3475e8: ;
label_0x3475ec: ;
label_0x3475f0: ;
label_0x3475f4: ;
label_0x3475f8: ;
    return (DYVal)DYVal();
}

// [0x347608..0x347658]
DYVal hook_or_fn_0x347608(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2;
    r1 = DYMsg(arg1, @selector(length));
    if (!r1) goto label_0x347640;
    r2 = hook_or_fn_0x347dd4(arg0, arg1, arg2, arg3);
    goto label_0x347644;

label_0x347640: ;
    return 0;

label_0x347644: ;
    return (DYVal)DYVal();
}

// [0x347658..0x3476fc]
DYVal hook_or_fn_0x347658(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5;
    DYVal local_0x0, local_0x48;
    DYVal stack_chk_guard, v8;
    r1 = DYMsg(@[@"roomID", @"roomIdStr", @"roomId", @"room_id_str", @"room_id", @"idStr", @"id_p", @"id_str", @"id"], @selector(countByEnumeratingWithState:objects:count:), &local_0x0, &local_0x48, 16);
    if (!r1) goto label_0x3476dc;

label_0x347690: ;
    if ((*DYVal(v8)) == (*stack_chk_guard)) goto label_0x3476a0;
    r2 = DYCallSDK(objc_enumerationMutation, @[@"roomID", @"roomIdStr", @"roomId", @"room_id_str", @"room_id", @"idStr", @"id_p", @"id_str", @"id"]);
    r3 = hook_or_fn_0x2f751c(arg0, (*DYVal(v8))[0]);
    r4 = hook_or_fn_0x347d44(r3, (*DYVal(v8))[0]);
    if (r4) goto label_0x3476e0;
    if ((0 + 1) < r1) goto label_0x347694;
    r5 = DYMsg(@[@"roomID", @"roomIdStr", @"roomId", @"room_id_str", @"room_id", @"idStr", @"id_p", @"id_str", @"id"], @selector(countByEnumeratingWithState:objects:count:), &local_0x0, &local_0x48, 16);
    if (r5) goto label_0x347690;

label_0x3476dc: ;
    if (stack_chk_guard != v8) goto label_0x3476f8;
    return 0;

label_0x3476f8: ;

label_0x347694: ;
label_0x3476a0: ;
label_0x3476e0: ;
    return (DYVal)DYVal();
}

// [0x3476fc..0x347844]
DYVal hook_or_fn_0x3476fc(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9;
    DYVal v30, w8;
    r1 = hook_or_fn_0x2f751c(arg0, @"owner", v30, arg3);
    r2 = hook_or_fn_0x347ca0(r1, @"owner", v30, arg3);
    r3 = hook_or_fn_0x2f751c(arg0, @"ownerUserId", v30, arg3);
    r4 = hook_or_fn_0x347d44(r3, @"ownerUserId", v30, arg3);
    if (!r4) goto label_0x34777c;
    goto label_0x3477ec;

label_0x34777c: ;
    r5 = hook_or_fn_0x2f751c(arg0, @"ownerUserID");
    r6 = hook_or_fn_0x347d44(r5, @"ownerUserID");
    if (!r6) goto label_0x3477b8;
    goto label_0x3477e4;

label_0x3477b8: ;
    r7 = hook_or_fn_0x2f751c(arg0, @"owner_user_id");
    r8 = hook_or_fn_0x347d44(r7, @"owner_user_id");
    if (!r2) goto label_0x347818;
    if (!r8) goto label_0x347818;
    r9 = DYMsg(r2, @selector(isEqual:), r8);
    goto label_0x347824;

label_0x347818: ;

label_0x347824: ;
    *arg1 = w8;
    return ((r2 != 0) ? DYVal(r2 ) : DYVal(r8));

label_0x3477e4: ;
label_0x3477ec: ;
    return (DYVal)DYVal();
}

// [0x347844..0x3478bc]
DYVal hook_or_fn_0x347844(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4;
    r1 = hook_or_fn_0x2f751c(arg0, @"isFinished", arg2, arg3);
    r2 = DYMsg(r1, @selector(boolValue));
    if (!(r2 & 1)) goto label_0x347880;
    goto label_0x3478a8;

label_0x347880: ;
    r3 = hook_or_fn_0x2f751c(arg0, @"status");
    r4 = DYMsg(r3, @selector(integerValue));
    return (r4 > 2);

label_0x3478a8: ;
    return (DYVal)DYVal();
}

// [0x3478bc..0x347930]
DYVal hook_or_fn_0x3478bc(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3;
    r1 = hook_or_fn_0x2f751c(arg0, @"status", arg2, arg3);
    r2 = DYMsg(r1, @selector(integerValue));
    if (!arg0) goto label_0x34791c;
    r3 = hook_or_fn_0x347844(arg0, @"status", arg2, arg3);
    goto label_0x347920;

label_0x34791c: ;
    return 0;

label_0x347920: ;
    return (DYVal)DYVal();
}

// [0x347930..0x347b18] // Refs: NSDictionary
DYVal hook_or_fn_0x347930(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12, r13, r14, r15, r16;
    DYVal r17;
    r1 = hook_or_fn_0x2f751c(arg0, @"onlineCountByIM", arg2, arg3);
    r2 = hook_or_fn_0x347b18(r1, @"onlineCountByIM", arg2, arg3);
    r3 = hook_or_fn_0x2f39e0(r2, @"onlineCountByIM", arg2, arg3);
    if (!r3) goto label_0x347998;
    goto label_0x347b04;

label_0x347998: ;
    r4 = hook_or_fn_0x2f751c(arg0, @"stats");
    r5 = hook_or_fn_0x2f751c(r4, @"userCountStr");
    if (r5) goto label_0x3479ec;
    r6 = hook_or_fn_0x2f751c(r4, @"user_count_str");

label_0x3479ec: ;
    r7 = hook_or_fn_0x347b18(r6);
    if (r5) goto label_0x347a08;
    r8 = hook_or_fn_0x2f39e0(r7);
    if (!r8) goto label_0x347a30;
    goto label_0x347afc;

label_0x347a30: ;
    r9 = hook_or_fn_0x2f751c(arg0, @"userCount");
    if (!r9) goto label_0x347a5c;
    goto label_0x347a78;

label_0x347a5c: ;
    r10 = hook_or_fn_0x2f751c(arg0, @"user_count");
    r11 = hook_or_fn_0x2f39e0(r10, @"user_count");
    if (!r11) goto label_0x347ae8;
    r12 = DYMsg(r11, @selector(longLongValue));
    if (r12 > 0) goto label_0x347ad0;
    r13 = DYMsg(objc_getClass("NSDictionary"), @selector(class));
    r14 = DYCallSDK(objc_opt_isKindOfClass, arg0, r13);
    if ((r14 & 1)) goto label_0x347ad0;
    r15 = hook_or_fn_0x2f751c(arg0, @"hasUserCount");
    r16 = DYMsg(r15, @selector(boolValue));
    if (!r16) goto label_0x347ae8;

label_0x347ad0: ;
    r17 = DYMsg(r11, @selector(stringValue));
    goto label_0x347af4;

label_0x347ae8: ;
    return ((r2 == 0) ? DYVal(r7 ) : DYVal(r2));

label_0x347a08: ;
label_0x347a78: ;
label_0x347af4: ;
label_0x347afc: ;
label_0x347b04: ;
    return (DYVal)DYVal();
}

// [0x347b18..0x347c60] // Refs: NSString
DYVal hook_or_fn_0x347b18(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12, r13, r14, r15;
    r1 = DYMsg(objc_getClass("NSString"), @selector(class));
    r2 = DYCallSDK(objc_opt_isKindOfClass, arg0, r1, arg2, arg3);
    if (!(r2 & 1)) goto label_0x347b9c;
    r3 = DYMsg(arg0, @selector(length));
    if (r3 > 32) goto label_0x347b9c;
    r4 = DYMsg(arg0, @selector(containsString:), @",");
    if (!r4) goto label_0x347b9c;
    r5 = DYMsg(arg0, @selector(rangeOfString:options:), @"^[0-9]{1,3}(,[0-9]{3})+$", 1024);
    if (r5 == 9223372036854775807) goto label_0x347b9c;
    r6 = DYMsg(arg0, @selector(stringByReplacingOccurrencesOfString:withString:), @",", @"");

label_0x347b9c: ;
    r7 = hook_or_fn_0x2f39e0(r6);
    if (!r7) goto label_0x347bcc;
    r8 = DYMsg(r7, @selector(stringValue));
    goto label_0x347bf4;

label_0x347bcc: ;
    r9 = DYMsg(r8[0xb88], @selector(class));
    r10 = DYCallSDK(objc_opt_isKindOfClass, r6, r9);
    if (!(r10 & 1)) goto label_0x347bf0;
    r11 = DYMsg(r6, @selector(length));
    if (!r11) goto label_0x347bf0;
    r12 = DYMsg(r6, @selector(length));
    if (r12 <= 32) goto label_0x347c08;

label_0x347bf0: ;
    return 0;

label_0x347c08: ;
    if (g_data_0x88ed88 != -1) goto label_0x347c48;
    r13 = DYMsg(r6, @selector(length));
    r14 = DYMsg(g_data_0x88ed80, @selector(rangeOfFirstMatchInString:options:range:), r6, 0, 0);
    goto label_0x347bf4;

label_0x347c48: ;
    r15 = DYCallSDK(dispatch_once, 0x88ed88, __global_block_0x347c60);
    goto label_0x347c18;

label_0x347bf4: ;
label_0x347c18: ;
    return (DYVal)DYVal();
}

// [0x347c60..0x347ca0] // GlobalBlock struct @ 0x747e40 | Refs: NSRegularExpression
DYVal __global_block_invoke_0x347c60(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1;
    r1 = DYMsg(objc_getClass("NSRegularExpression"), @selector(regularExpressionWithPattern:options:error:), @"^(?:[0-9]+(?:[.][0-9]+)?[万亿千萬億kKwW][+]?|[0-9]+[+])$", 0, 0);
    g_data_0x88ed80 = r1;
    return g_data_0x88ed80;
}

// [0x347ca0..0x347d44]
DYVal hook_or_fn_0x347ca0(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5;
    DYVal local_0x0, local_0x48;
    DYVal stack_chk_guard, v8;
    r1 = DYMsg(@[@"userID", @"idStr", @"id_p", @"id_str", @"id"], @selector(countByEnumeratingWithState:objects:count:), &local_0x0, &local_0x48, 16);
    if (!r1) goto label_0x347d24;

label_0x347cd8: ;
    if ((*DYVal(v8)) == (*stack_chk_guard)) goto label_0x347ce8;
    r2 = DYCallSDK(objc_enumerationMutation, @[@"userID", @"idStr", @"id_p", @"id_str", @"id"]);
    r3 = hook_or_fn_0x2f751c(arg0, (*DYVal(v8))[0]);
    r4 = hook_or_fn_0x347d44(r3, (*DYVal(v8))[0]);
    if (r4) goto label_0x347d28;
    if ((0 + 1) < r1) goto label_0x347cdc;
    r5 = DYMsg(@[@"userID", @"idStr", @"id_p", @"id_str", @"id"], @selector(countByEnumeratingWithState:objects:count:), &local_0x0, &local_0x48, 16);
    if (r5) goto label_0x347cd8;

label_0x347d24: ;
    if (stack_chk_guard != v8) goto label_0x347d40;
    return 0;

label_0x347d40: ;

label_0x347cdc: ;
label_0x347ce8: ;
label_0x347d28: ;
    return (DYVal)DYVal();
}

// [0x347d44..0x347dd4] // Refs: NSNumber
DYVal hook_or_fn_0x347d44(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6;
    r1 = DYMsg(objc_getClass("NSNumber"), @selector(class));
    r2 = DYCallSDK(objc_opt_isKindOfClass, arg0, r1, arg2, arg3);
    if (!(r2 & 1)) goto label_0x347d88;
    r3 = DYMsg(arg0, @selector(objCType));
    if (!(*DYVal(r3))) goto label_0x347dc4;
    if ((*DYVal(r3)) == 0x64) goto label_0x347dc4;
    if ((*DYVal(r3)) == 0x66) goto label_0x347dc4;

label_0x347d88: ;
    r4 = hook_or_fn_0x2f39e0(arg0);
    r5 = DYMsg(r4, @selector(longLongValue));
    if (r5 < 1) goto label_0x347dbc;
    r6 = DYMsg(r4, @selector(stringValue));
    goto label_0x347dc0;

label_0x347dbc: ;
    return 0;

label_0x347dc0: ;
label_0x347dc4: ;
    return (DYVal)DYVal();
}

// [0x347dd4..0x347e94] // Refs: NSHashTable
DYVal hook_or_fn_0x347dd4(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5;
    if (!arg0) goto label_0x347e6c;
    r1 = hook_or_fn_0x3474b4(arg0, arg1, arg2, arg3);
    if (!r1) goto label_0x347e28;
    r2 = hook_or_fn_0x347658(arg0, arg1, arg2, arg3);
    if (!r2) goto label_0x347e28;
    if (!arg1) goto label_0x347e20;
    r3 = DYMsg(r2, @selector(isEqual:), arg1);
    if (!r3) goto label_0x347e74;

label_0x347e20: ;
    goto label_0x347e78;

label_0x347e28: ;
    r4 = DYMsg(objc_getClass("NSHashTable"), @selector(hashTableWithOptions:), 512);
    r5 = hook_or_fn_0x347e94(arg0, arg1, 0, r4);
    goto label_0x347e7c;

label_0x347e6c: ;
    goto label_0x347e80;

label_0x347e74: ;
    return 0;

label_0x347e78: ;
label_0x347e7c: ;
label_0x347e80: ;
    return (DYVal)DYVal();
}

// [0x347e94..0x348110] // Refs: NSArray, NSNull, NSNumber, NSString
DYVal hook_or_fn_0x347e94(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12, r13, r14, r15, r16;
    DYVal r17, r18, r19, r20, r21, r22, r23, r24;
    DYVal local_0x20, local_0x60, local_0xa0;
    DYVal stack_chk_guard, v29, v4, v8, v9;
    if (!arg0) goto label_0x347ee4;
    if (arg2 > 5) goto label_0x347ee4;
    if (!(*DYVal(v4))) goto label_0x347ee0;
    r1 = DYMsg(arg3, @selector(containsObject:), arg0);
    if (!(r1 & 1)) goto label_0x347f04;

label_0x347ee0: ;
    if (stack_chk_guard != v8) goto label_0x34810c;
    return 0;

label_0x347f04: ;
    *v4 = ((*DYVal(v4)) - 1);
    r2 = DYMsg(arg3, @selector(addObject:), arg0);
    r3 = DYMsg(objc_getClass("NSArray"), @selector(class));
    r4 = DYCallSDK(objc_opt_isKindOfClass, arg0, r3, arg0);
    if (!(r4 & 1)) goto label_0x347fa8;
    r5 = DYMsg(arg1, @selector(length));
    if (!r5) goto label_0x347ee0;
    r6 = DYMsg(arg0, @selector(count));
    if (r6 > 24) goto label_0x347ee0;
    r7 = DYMsg(arg0, @selector(countByEnumeratingWithState:objects:count:), &local_0x60, (v29 - 0xe0), 16);
    if (!r7) goto label_0x347fa0;

label_0x347f54: ;
    if ((*DYVal(v8)) == @selector(iconOnlyMode)) goto label_0x347f64;
    r8 = DYCallSDK(objc_enumerationMutation, arg0);

label_0x347f64: ;
    r9 = hook_or_fn_0x347e94(v8[0], arg1, (arg2 + 1), arg3);
    if (r9) goto label_0x348020;
    if ((0 + 1) < r7) goto label_0x347f58;
    r10 = DYMsg(arg0, @selector(countByEnumeratingWithState:objects:count:), &local_0x60, (v29 - 0xe0), 16);
    if (r10) goto label_0x347f54;

label_0x347fa0: ;
    goto label_0x348024;
    r11 = DYMsg(objc_getClass("NSNumber"), @selector(class));
    r12 = DYCallSDK(objc_opt_isKindOfClass, arg0, r11);
    if ((r12 & 1)) goto label_0x347ee0;
    r13 = DYMsg(objc_getClass("NSString"), @selector(class));
    r14 = DYCallSDK(objc_opt_isKindOfClass, arg0, r13);
    if ((r14 & 1)) goto label_0x347ee0;
    r15 = DYMsg(objc_getClass("NSNull"), @selector(null));
    if (arg0 == r15) goto label_0x347ee0;
    r16 = hook_or_fn_0x347658(arg0, r13);
    if (!r16) goto label_0x348030;
    r17 = DYMsg(arg1, @selector(length));
    if (!r17) goto label_0x34800c;
    r18 = DYMsg(r16, @selector(isEqual:), arg1);
    if (!r18) goto label_0x348104;
    r19 = hook_or_fn_0x3474b4(arg0, r13, arg1);
    if (!r19) goto label_0x348030;
    goto label_0x348028;

label_0x348020: ;

label_0x348024: ;
    goto label_0x347ee4;
    r20 = DYMsg(@[@"roomModel", @"roomGuarder", @"room", @"currentRoom", @"roomConfig", @"rawHTSLiveRoomModel", @"rawDataRoomModel", @"rawRoom", @"liveRoom", @"liveRoomModel", @"roomInfo", @"room_info", /* +2 more */], @selector(countByEnumeratingWithState:objects:count:), &local_0x20, &local_0xa0, 16);
    if (!r20) goto label_0x348104;

label_0x348060: ;

label_0x348064: ;
    if ((*DYVal(v8)) == v9) goto label_0x34807c;
    r21 = DYCallSDK(objc_enumerationMutation, @[@"roomModel", @"roomGuarder", @"room", @"currentRoom", @"roomConfig", @"rawHTSLiveRoomModel", @"rawDataRoomModel", @"rawRoom", @"liveRoom", @"liveRoomModel", @"roomInfo", @"room_info", /* +2 more */]);

label_0x34807c: ;
    if (!(*DYVal(v4))) goto label_0x3480f8;
    r22 = hook_or_fn_0x2f751c(arg0, (*DYVal(v4))[0]);
    if (r22 != 0) goto label_0x3480ac;
    goto label_0x3480d8;

label_0x3480ac: ;
    r23 = hook_or_fn_0x347e94(r22, (arg2 + 1), arg3);
    if (r23) goto label_0x3480fc;
    if ((0 + 1) < r20) goto label_0x348064;
    r24 = DYMsg(@[@"roomModel", @"roomGuarder", @"room", @"currentRoom", @"roomConfig", @"rawHTSLiveRoomModel", @"rawDataRoomModel", @"rawRoom", @"liveRoom", @"liveRoomModel", @"roomInfo", @"room_info", /* +2 more */], @selector(countByEnumeratingWithState:objects:count:), &local_0x20, &local_0xa0, 16);
    if (r24) goto label_0x348060;

label_0x3480f8: ;

label_0x3480fc: ;
    goto label_0x348028;

label_0x348104: ;
    goto label_0x348028;

label_0x34810c: ;

label_0x347ee4: ;
label_0x347f58: ;
label_0x347fa8: ;
label_0x34800c: ;
label_0x348028: ;
label_0x348030: ;
label_0x3480d8: ;
    return (DYVal)DYVal();
}

// [0x348110..0x348134]
DYVal hook_or_fn_0x348110(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1;
    DYVal v29;
    r1 = hook_or_fn_0x3476fc(arg0, (v29 - 1), arg2, arg3);
    return r1;
}

// [0x348134..0x3481dc]
DYVal hook_or_fn_0x348134(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5;
    r1 = hook_or_fn_0x2f751c(arg0, @"userID", arg2, arg3);
    r2 = hook_or_fn_0x347d44(r1, @"userID", arg2, arg3);
    r3 = hook_or_fn_0x2f751c(arg0, @"user", arg2, arg3);
    r4 = hook_or_fn_0x347ca0(r3, @"user", arg2, arg3);
    if (!r2) goto label_0x3481b4;
    if (!r4) goto label_0x3481b4;
    r5 = DYMsg(r2, @selector(isEqual:), r4);
    if (!r5) goto label_0x3481c4;

label_0x3481b4: ;
    goto label_0x3481c8;

label_0x3481c4: ;
    return 0;

label_0x3481c8: ;
    return (DYVal)DYVal();
}

// [0x3481dc..0x348608]
DYVal hook_or_fn_0x3481dc(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12, r13, r14, r15, r16;
    DYVal r17, r18, r19, r20, r21, r22, r23, r24, r25, r26, r27, r28, r29, r30, r31, r32;
    DYVal r33, r34, r35;
    DYVal local_0x2f;
    DYVal v0, w8;
    if (!arg3) goto label_0x348208;
    *arg3 = 0;

label_0x348208: ;
    r1 = hook_or_fn_0x348134(arg0);
    if (!r1) goto label_0x34826c;
    r2 = hook_or_fn_0x347658(arg1);
    r3 = DYMsg(r2, @selector(isEqual:), arg2);
    if (!(r3 & 1)) goto label_0x348278;
    r4 = hook_or_fn_0x2f751c(arg0, @"preLink", arg2);
    r5 = DYMsg(r4, @selector(boolValue));
    if (!r5) goto label_0x3482b0;
    goto label_0x348280;

label_0x34826c: ;
    goto label_0x348280;

label_0x348278: ;

label_0x348280: ;
    r6 = hook_or_fn_0x348608(arg3);
    return r6;

label_0x3482b0: ;
    r7 = hook_or_fn_0x2f751c(arg0, @"inWaitingList");
    r8 = DYMsg(r7, @selector(boolValue));
    if (!r8) goto label_0x3482e0;
    goto label_0x348280;

label_0x3482e0: ;
    r9 = hook_or_fn_0x2f751c(arg0, @"room");
    r10 = hook_or_fn_0x2f751c(arg0, @"roomID");
    r11 = hook_or_fn_0x347d44(r10, @"roomID");
    r12 = hook_or_fn_0x347658(r9, @"roomID");
    if (!r12) goto label_0x34834c;
    if (!r11) goto label_0x34834c;
    r13 = DYMsg(r12, @selector(isEqual:), r11);
    if (!(r13 & 1)) goto label_0x34849c;
    r14 = hook_or_fn_0x347dd4(r9, 0, r11);
    r15 = hook_or_fn_0x347658(((r14 == 0) ? DYVal(r9 ) : DYVal(r14)), 0, r11);
    if (!r15) goto label_0x348398;
    if (!r11) goto label_0x348398;
    r16 = DYMsg(r15, @selector(isEqual:), r11);
    if (!(r16 & 1)) goto label_0x3484c0;

label_0x348398: ;
    r17 = hook_or_fn_0x348110(arg1);
    r18 = DYMsg(r1, @selector(isEqual:), r17);
    if (!r18) goto label_0x3483e4;
    r19 = hook_or_fn_0x348608(r6, @"is_viewing_room_owner", r17);
    goto label_0x3485ec;

label_0x3483e4: ;
    if (!((r11 != 0) ? DYVal(r11 ) : DYVal(r15))) goto label_0x3483f8;
    r20 = DYMsg(((r11 != 0) ? DYVal(r11 ) : DYVal(r15)), @selector(isEqual:), arg2);
    if (!r20) goto label_0x3484fc;

label_0x3483f8: ;
    r21 = hook_or_fn_0x2f751c(arg0, @"user");
    r22 = hook_or_fn_0x2f751c(r21, @"currentRoomID");
    r23 = hook_or_fn_0x347d44(r22, @"currentRoomID");
    r24 = hook_or_fn_0x2f751c(arg0, @"isAnchor");
    r25 = DYMsg(r24, @selector(boolValue));
    if (!r25) goto label_0x3484e0;
    if (!r23) goto label_0x3484e0;
    r26 = DYMsg(r23, @selector(isEqual:), arg2);
    if ((r26 & 1)) goto label_0x3484e4;
    goto label_0x3484f4;

label_0x34849c: ;
    r27 = hook_or_fn_0x348608(r19, @"declared_and_embedded_room_conflict");
    goto label_0x3485f8;

label_0x3484c0: ;
    r28 = hook_or_fn_0x348608(r27, @"declared_and_embedded_room_conflict");
    goto label_0x3485f4;
    if (!r23) goto label_0x348578;

label_0x3484f4: ;
    goto label_0x348504;

label_0x3484fc: ;

label_0x348504: ;
    r29 = DYMsg(r23, @selector(isEqual:), arg2);
    if (!r29) goto label_0x34851c;
    goto label_0x348530;

label_0x34851c: ;
    r30 = hook_or_fn_0x347844(r23);
    if (!r30) goto label_0x348548;

label_0x348530: ;
    r31 = hook_or_fn_0x348608(r28);
    goto label_0x3485e4;

label_0x348548: ;
    r32 = hook_or_fn_0x3476fc(r23, &local_0x2f);
    if (w8 != 1) goto label_0x34859c;
    goto label_0x3485cc;

label_0x348578: ;
    r33 = hook_or_fn_0x348608(r31, @"no_room_claimed");
    goto label_0x3485e8;

label_0x34859c: ;
    if (!v0) goto label_0x3485b0;
    r34 = DYMsg(v0, @selector(isEqual:), r1);
    if (!(r34 & 1)) goto label_0x3485c4;

label_0x3485b0: ;
    if (!r33) goto label_0x3485b8;
    *r33 = @"accepted";
    goto label_0x3485e0;

label_0x3485c4: ;

label_0x3485cc: ;
    r35 = hook_or_fn_0x348608(r23);

label_0x3485e8: ;
    goto label_0x348294;

label_0x348294: ;
label_0x34834c: ;
label_0x3484e0: ;
label_0x3484e4: ;
label_0x3485b8: ;
label_0x3485e0: ;
label_0x3485e4: ;
label_0x3485ec: ;
label_0x3485f4: ;
label_0x3485f8: ;
    return (DYVal)DYVal();
}

// [0x348608..0x348634]
DYVal hook_or_fn_0x348608(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    if (!arg0) goto label_0x348630;
    *arg0 = arg1;
    return 0;

label_0x348630: ;
    return (DYVal)DYVal();
}

// [0x348634..0x348740] // Refs: IESLiveDIManager, NSMethodSignature
DYVal hook_or_fn_0x348634(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12, r13;
    DYVal v30;
    r1 = DYCallSDK(NSProtocolFromString, arg0, arg1, v30, arg3);
    r2 = DYCallSDK(NSSelectorFromString, @"objectforProtocol:withContextAtttacher:", arg1, v30, arg3);
    r3 = DYCallSDK(class_getClassMethod, DYCallSDK(NSClassFromString, @"IESLiveDIManager"), r2, v30, arg3);
    if (!arg1) goto label_0x348724;
    if (!r1) goto label_0x348724;
    if (!r3) goto label_0x348724;
    r4 = DYCallSDK(method_getTypeEncoding, r3, r2, v30, arg3);
    r5 = DYMsg(objc_getClass("NSMethodSignature"), @selector(signatureWithObjCTypes:), r4);
    r6 = DYMsg(r5, @selector(numberOfArguments));
    if (r6 != 4) goto label_0x34871c;
    r7 = DYMsg(r5, @selector(methodReturnType));
    if ((*DYVal(r7)) != 64) goto label_0x34871c;
    r8 = DYMsg(r5, @selector(getArgumentTypeAtIndex:), 2);
    if ((*DYVal(r8)) != 64) goto label_0x34871c;
    r9 = DYMsg(r5, @selector(getArgumentTypeAtIndex:), 3);
    if ((*DYVal(r9)) != 64) goto label_0x34871c;
    r10 = DYMsg(DYCallSDK(NSClassFromString, @"IESLiveDIManager"), r2, r1);
    goto label_0x348720;
    if (r2 != 1) goto label_0x34873c;
    r11 = DYCallSDK(objc_begin_catch, r10, r2, r1, arg1);
    r12 = DYCallSDK(objc_end_catch, r11, r2, r1, arg1);

label_0x34871c: ;
    return 0;

label_0x34873c: ;
    r13 = __Unwind_Resume();

label_0x348720: ;
label_0x348724: ;
    return (DYVal)DYVal();
}

// [0x348740..0x348744]
DYVal hook_or_fn_0x348740(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    *(arg0 + 0x28) = arg1[0x28];
    *(arg1 + 0x28) = 0;
    return arg0;
}

// [0x348744..0x348748]
DYVal hook_or_fn_0x348744(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    return arg0[0x28];
}

// [0x348748..0x34886c] // Refs: IESLiveMediaMultiLinkerInfoView, IESLiveMultiLinkerInfoView, NSMutableArray
DYVal hook_or_fn_0x348748(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12;
    double d0 = 0.0;
    if (arg0[0x28][0x8][0x28]) goto label_0x34885c;
    if (!arg0[0x20]) goto label_0x348840;
    if (!(arg0[0x28][0x8] != 0)) goto label_0x348840;
    r1 = DYMsg(objc_getClass("NSMutableArray"), @selector(new));
    r2 = DYMsg(objc_getClass("NSMutableArray"), @selector(arrayWithObject:), arg0[0x20]);
    r3 = DYMsg(r2, @selector(count));
    if (!r3) goto label_0x34883c;
    r4 = DYMsg(r2, @selector(lastObject));
    r5 = DYMsg(r2, @selector(removeLastObject));
    r6 = DYMsg(r4, @selector(isHidden));
    if ((r6 & 1)) goto label_0x348834;
    r7 = DYMsg(r4, @selector(alpha));
    if (d0 > 0.05) goto label_0x348834;
    r8 = DYCallSDK(objc_opt_isKindOfClass, r4, DYCallSDK(NSClassFromString, @"IESLiveMultiLinkerInfoView"), arg0[0x20], arg3);
    if ((r8 & 1)) goto label_0x348810;
    r9 = DYCallSDK(objc_opt_isKindOfClass, r4, DYCallSDK(NSClassFromString, @"IESLiveMediaMultiLinkerInfoView"), arg0[0x20], arg3);
    if (!(r9 & 1)) goto label_0x348818;
    r10 = DYMsg(r1, @selector(addObject:), r4);
    goto label_0x348834;

label_0x348818: ;
    r11 = DYMsg(r4, @selector(subviews));
    r12 = DYMsg(r2, @selector(addObjectsFromArray:), r11);
    goto label_0x3487c8;
    *(arg0[0x28][0x8] + 0x28) = r1;
    return arg0[0x28][0x8][0x28];

label_0x3487c8: ;
label_0x348810: ;
label_0x348834: ;
label_0x34883c: ;
label_0x348840: ;
label_0x34885c: ;
    return (DYVal)DYVal();
}

// [0x34886c..0x348964]
DYVal hook_or_fn_0x34886c(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10;
    if (!arg0) goto label_0x34889c;
    r1 = DYMsg(g_data_0x88edb0, @selector(containsObject:), arg0);
    if (!(r1 & 1)) goto label_0x3488a4;

label_0x34889c: ;
    goto label_0x348950;

label_0x3488a4: ;
    r2 = hook_or_fn_0x2f751c(arg0, @"isPreviewStream");
    r3 = DYMsg(r2, @selector(boolValue));
    if (!(r3 & 1)) goto label_0x3488cc;

label_0x3488c4: ;
    goto label_0x34894c;

label_0x3488cc: ;
    r4 = hook_or_fn_0x2f751c(arg0, @"didUnmount");
    r5 = DYMsg(r4, @selector(boolValue));
    if ((r5 & 1)) goto label_0x34889c;
    r6 = hook_or_fn_0x2f751c(arg0, @"roomModel");
    r7 = hook_or_fn_0x2f7764(r6, @"roomModel");
    if (!r7) goto label_0x34892c;
    r8 = DYMsg(r7, @selector(isEqual:), arg1);
    if (!r8) goto label_0x3488c4;
    r9 = hook_or_fn_0x347608(arg0, arg1, arg1);
    r10 = hook_or_fn_0x3478bc(r9, 1, arg1);
    return r10;

label_0x34892c: ;
label_0x34894c: ;
label_0x348950: ;
    return (DYVal)DYVal();
}

// [0x348964..0x348aa8]
DYVal hook_or_fn_0x348964(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12, r13, r14, r15, r16;
    DYVal r17, r18;
    DYVal v30;
    double d0 = 0.0;
    r1 = DYMsg(arg1, @selector(window));
    if (!r1) goto label_0x348a90;
    r2 = DYMsg(arg0, @selector(window));
    r3 = DYMsg(arg1, @selector(window));
    if (r2 != r3) goto label_0x348a7c;
    r4 = hook_or_fn_0x349990(arg1, arg0, v30, arg3);
    if (!r4) goto label_0x348a7c;
    r5 = DYMsg(arg0, @selector(bounds));
    r6 = DYCallSDK(CGRectIsEmpty, r5, arg0, v30, arg3);
    if ((r6 & 1)) goto label_0x348a90;
    r7 = DYMsg(arg0, @selector(bounds));
    r8 = DYMsg(arg0, @selector(convertRect:toView:), arg1, arg3);
    r9 = DYMsg(arg1, @selector(bounds));
    r10 = DYCallSDK(CGRectIntersectsRect, r9, arg0, arg1, arg3);
    if (!r10) goto label_0x348a90;
    if (!arg0) goto label_0x348a74;
    r11 = DYMsg(arg0, @selector(isHidden));
    if ((r11 & 1)) goto label_0x348a84;
    r12 = DYMsg(arg0, @selector(alpha));
    if (d0 > 0.05) goto label_0x348a84;
    r13 = DYMsg(arg0, @selector(clipsToBounds));
    if (!r13) goto label_0x348a3c;
    r14 = DYMsg(arg0, @selector(bounds));
    r15 = DYMsg(arg0, @selector(convertRect:toView:), arg1, arg3);
    r16 = DYCallSDK(CGRectIntersectsRect, r15, arg0, arg1, arg3);
    if (!r16) goto label_0x348a84;

label_0x348a3c: ;
    r17 = DYMsg(arg1, @selector(window));
    if (arg0 == r17) goto label_0x348a74;
    r18 = DYMsg(arg0, @selector(superview));
    if (r18) goto label_0x348a0c;

label_0x348a74: ;
    goto label_0x348a88;

label_0x348a84: ;
    goto label_0x348a94;

label_0x348a90: ;
    return 0;

label_0x348a0c: ;
label_0x348a7c: ;
label_0x348a88: ;
label_0x348a94: ;
    return (DYVal)DYVal();
}

// [0x348aa8..0x349124] // Refs: IESLiveMediaMultiLinkerInfoView, NSDictionary, NSMutableOrderedSet, NSString
DYVal hook_or_fn_0x348aa8(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12, r13, r14, r15, r16;
    DYVal r17, r18, r19, r20, r21, r22, r23, r24, r25, r26, r27, r28, r29, r30, r31, r32;
    DYVal r33, r34, r35, r36, r37, r38, r39, r40, r41, r42, r43, r44, r45, r46, r47, r48;
    DYVal r49, r50, r51, r52, r53, r54, r55, r56, r57, r58, r59, r60, r61, r62, r63, r64;
    DYVal r65, r66, r67;
    DYVal local_0x128, local_0x130, local_0x1b0, local_0xa0, local_0xe0;
    DYVal stack_chk_guard, v0, v4, v5, v8, w1;
    r1 = hook_or_fn_0x347658(arg3, arg1, arg2, arg3);
    r2 = hook_or_fn_0x3499e0(arg1, arg2, r1, arg3);
    r3 = hook_or_fn_0x348134(r2, arg2, r1, arg3);
    if (!r3) goto label_0x3490cc;
    r4 = hook_or_fn_0x3481dc(r2, arg3, r1, &local_0x128);
    if (((r4 == 0) & 1)) goto label_0x3490c8;
    r5 = DYMsg(objc_getClass("NSMutableOrderedSet"), @selector(orderedSetWithObject:), r3);
    r6 = hook_or_fn_0x2f751c(arg0, @"uidToRenderKeys", r3, &local_0x128);
    r7 = DYMsg(objc_getClass("NSDictionary"), @selector(class));
    r8 = DYCallSDK(objc_opt_isKindOfClass, r6, r7, r3, &local_0x128);
    if (!(r8 & 1)) goto label_0x348be4;
    r9 = DYMsg(r6, @selector(objectForKeyedSubscript:), r3);
    goto label_0x348be8;

label_0x348be4: ;

label_0x348be8: ;
    r10 = DYMsg(objc_getClass("NSString"), @selector(class));
    r11 = DYCallSDK(objc_opt_isKindOfClass, 0, r10);
    if (!(r11 & 1)) goto label_0x348c14;
    r12 = DYMsg(0, @selector(length));
    if (!r12) goto label_0x348c14;
    r13 = DYMsg(r5, @selector(addObject:), 0);

label_0x348c14: ;
    r14 = hook_or_fn_0x349f70(arg1);
    r15 = DYMsg(r14, @selector(length));
    if (!r15) goto label_0x348c38;
    r16 = DYMsg(r5, @selector(addObject:), r14);

label_0x348c38: ;
    r17 = DYCallSDK(NSSelectorFromString, @"appendKeyWithUserID:");
    r18 = DYMsg(arg0, @selector(methodSignatureForSelector:), r17);
    r19 = DYMsg(r18, @selector(numberOfArguments));
    if (r19 != 3) goto label_0x348cd0;
    r20 = DYMsg(r18, @selector(methodReturnType));
    if ((*DYVal(r20)) != 64) goto label_0x348cd0;
    r21 = DYMsg(r18, @selector(getArgumentTypeAtIndex:), 2);
    if ((*DYVal(r21)) != 64) goto label_0x348cd0;
    r22 = DYMsg(arg0, r17, r3);
    r23 = DYMsg(objc_getClass("NSString"), @selector(class));
    r24 = DYCallSDK(objc_opt_isKindOfClass, r22, r23, r3);
    if (!(r24 & 1)) goto label_0x348ccc;
    r25 = DYMsg(r22, @selector(length));
    if (!r25) goto label_0x348ccc;
    r26 = DYMsg(r5, @selector(addObject:), r22);

label_0x348cd0: ;
    r27 = hook_or_fn_0x349124(arg0, @"containerView");
    r28 = hook_or_fn_0x2f751c(arg0, @"smallViewFrames");
    r29 = hook_or_fn_0x2f751c(arg0, @"infoViewsMap");
    r30 = hook_or_fn_0x2f751c(arg0, @"currentInstance");
    r31 = DYMsg(objc_getClass("NSDictionary"), @selector(class));
    r32 = DYCallSDK(objc_opt_isKindOfClass, r29, r31);
    if (!(r32 & 1)) goto label_0x348d70;
    r33 = DYMsg(r29, @selector(allValues));
    goto label_0x348d74;

label_0x348d70: ;
    r34 = hook_or_fn_0x34a02c(0, arg0);
    if (!(r32 & 1)) goto label_0x348d9c;

label_0x348d9c: ;
    if (r34) goto label_0x348dd4;
    r35 = (v5[0x10])(v5);
    r36 = hook_or_fn_0x34a02c(r35, arg0);

label_0x348dd4: ;
    r37 = hook_or_fn_0x349124(r36, @"scoreView");
    r38 = hook_or_fn_0x349124(r36, @"nameLabel");
    r39 = DYCallSDK(objc_opt_isKindOfClass, r36, DYCallSDK(NSClassFromString, @"IESLiveMediaMultiLinkerInfoView"));
    if (!(r39 & 1)) goto label_0x348e78;
    r40 = hook_or_fn_0x349124(r36, @"focusProfileView");
    r41 = hook_or_fn_0x348964(r40, v4);
    if ((r41 & 1)) goto label_0x348e60;
    r42 = hook_or_fn_0x349124(r36, @"profileView");
    if ((r41 & 1)) goto label_0x348e70;
    goto label_0x348e7c;

label_0x348e78: ;

label_0x348e7c: ;
    r43 = hook_or_fn_0x348964();
    if (!r43) goto label_0x348f40;
    r44 = DYMsg(r5, @selector(countByEnumeratingWithState:objects:count:), &local_0xe0, &local_0x1b0, 16);
    if (!r44) goto label_0x348f3c;

label_0x348eb8: ;

label_0x348ebc: ;
    if ((*DYVal(v8)) == (*DYVal(v8))) goto label_0x348ecc;
    r45 = DYCallSDK(objc_enumerationMutation, r5);

label_0x348ecc: ;
    r46 = DYMsg(objc_getClass("NSDictionary"), @selector(class));
    r47 = DYCallSDK(objc_opt_isKindOfClass, r28, r46);
    if (!(r47 & 1)) goto label_0x348f08;
    r48 = hook_or_fn_0x349ddc(r28, v8[0], r27);
    r49 = DYCallSDK(CGRectIsNull, r48, v8[0], r27);
    if ((r49 & 1)) goto label_0x348f20;
    r50 = DYCallSDK(CGRectIsEmpty, r49, v8[0], r27);
    if (!(r50 & 1)) goto label_0x349058;
    if ((0 + 1) < r44) goto label_0x348ebc;
    r51 = DYMsg(r5, @selector(countByEnumeratingWithState:objects:count:), &local_0xe0, &local_0x1b0, 16);
    if (r51) goto label_0x348eb8;
    r52 = hook_or_fn_0x348634(@"HTSLiveViewHierarchyProvider", ((r30 == 0) ? DYVal(arg0 ) : DYVal(r30)), &local_0xe0, &local_0x1b0);
    r53 = hook_or_fn_0x349124(r52, @"mediaContainer", &local_0xe0, &local_0x1b0);
    r54 = hook_or_fn_0x348964(r53, v4, &local_0xe0, &local_0x1b0);
    if (!r54) goto label_0x349034;
    r55 = DYMsg(@[@"smallViewFramesByUid", @"anchorViewFrames"], @selector(countByEnumeratingWithState:objects:count:), &local_0xa0, &local_0x130, 16);
    if (!r55) goto label_0x349034;

label_0x348fac: ;

label_0x348fb0: ;
    if ((*DYVal(v8)) == (*DYVal(r30))) goto label_0x348fc0;
    r56 = DYCallSDK(objc_enumerationMutation, @[@"smallViewFramesByUid", @"anchorViewFrames"]);

label_0x348fc0: ;
    r57 = hook_or_fn_0x2f751c(arg0, v8[0]);
    r58 = DYMsg(objc_getClass("NSDictionary"), @selector(class));
    r59 = DYCallSDK(objc_opt_isKindOfClass, r57, r58);
    if (!(r59 & 1)) goto label_0x349014;
    r60 = hook_or_fn_0x349ddc(r57, r3, r53);
    r61 = DYCallSDK(CGRectIsNull, r60, r3, r53);
    if ((r61 & 1)) goto label_0x349014;
    r62 = DYCallSDK(CGRectIsEmpty, r61, r3, r53);
    if (!(r62 & 1)) goto label_0x349078;
    if ((0 + 1) < r55) goto label_0x348fb0;
    r63 = DYMsg(@[@"smallViewFramesByUid", @"anchorViewFrames"], @selector(countByEnumeratingWithState:objects:count:), &local_0xa0, &local_0x130, 16);
    if (r63) goto label_0x348fac;

label_0x349034: ;
    if (!r36) goto label_0x349094;
    r64 = DYMsg(r36, @selector(bounds));
    return (v8)(r64);
    goto label_0x349094;

label_0x349058: ;
    return (v0[0x10])(r27);
    goto label_0x349094;

label_0x349078: ;
    return (v0[0x10])(r5);

label_0x3490c8: ;

label_0x3490cc: ;
    if (stack_chk_guard != v8) goto label_0x349108;
    return arg0;

label_0x349108: ;
    if (w1 != 1) goto label_0x349120;
    r65 = DYCallSDK(objc_begin_catch);
    r66 = DYCallSDK(objc_end_catch, r65);
    goto label_0x348cd0;

label_0x349120: ;
    r67 = __Unwind_Resume();

label_0x348ccc: ;
label_0x348d74: ;
label_0x348e60: ;
label_0x348e70: ;
label_0x348f08: ;
label_0x348f20: ;
label_0x348f3c: ;
label_0x348f40: ;
label_0x349014: ;
label_0x349094: ;
    return (DYVal)DYVal();
}

#pragma mark - @implementation DY778SeatAudienceReading

@implementation DY778SeatAudienceReading

// [0x346f74..0x346fec]
- (id)initWithUser:(id)user room:(id)room {
    DYVal r1, r2, r3;
    r1 = DYMsgSuper(self, class_getSuperclass(objc_getClass("DY778SeatAudienceReading")), @selector(init));
    if (!r1) goto label_0x346fd8;
    r2 = DYMsg(user, @selector(copy));
    *(r1 + 0x50) = r2;
    r3 = DYMsg(room, @selector(copy));
    *(r1 + 0x58) = r3;
    *(r1 + 0x68) = 0x4014000000000000;
    return r1;

label_0x346fd8: ;
    return (id)DYVal();
}

// [0x346fec..0x34715c]
- (void)observeRoom:(id)observeRoom visibleOwner:(BOOL)visibleOwner at:(double)at {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10;
    DYVal v30;
    double d8 = 0.0;
    if (!observeRoom) goto label_0x34709c;
    if ((self[0x49] & 1)) goto label_0x34709c;
    r1 = hook_or_fn_0x3474b4(observeRoom, v30, observeRoom, visibleOwner);
    if ((r1 & 1)) goto label_0x347048;
    r2 = hook_or_fn_0x347608(observeRoom, self[0x58], observeRoom, visibleOwner);

label_0x347048: ;
    r3 = hook_or_fn_0x347658(((r2 == 0) ? DYVal(observeRoom ) : DYVal(r2)));
    r4 = DYMsg(r3, @selector(isEqual:), self[0x58]);
    if (!r4) goto label_0x34709c;
    r5 = hook_or_fn_0x347844(((r2 == 0) ? DYVal(observeRoom ) : DYVal(r2)), self[0x58]);
    if (!r5) goto label_0x347094;
    *(self + 0x18) = 0;
    *(self + 0x60) = 0;
    goto label_0x34709c;

label_0x347094: ;
    if (!(self[0x48] & 1)) goto label_0x3470a8;

label_0x34709c: ;
    return;

label_0x3470a8: ;
    r6 = hook_or_fn_0x348110(((r2 == 0) ? DYVal(observeRoom ) : DYVal(r2)));
    r7 = DYMsg(r6, @selector(isEqual:), self[0x50]);
    if (!r7) goto label_0x34708c;
    r8 = hook_or_fn_0x3478bc(((r2 == 0) ? DYVal(observeRoom ) : DYVal(r2)), visibleOwner, self[0x50]);
    if (!r8) goto label_0x34709c;
    r9 = hook_or_fn_0x347930(((r2 == 0) ? DYVal(observeRoom ) : DYVal(r2)), visibleOwner, self[0x50]);
    if (*(self + 8) == ((r2 == 0) ? DYVal(observeRoom ) : DYVal(r2))) goto label_0x347138;

label_0x3470fc: ;
    *(self + 8) = /* weak */ ((r2 == 0) ? DYVal(observeRoom ) : DYVal(r2));
    *(self + 0x10) = r9;
    *(self + 0x4a) = 1;
    if (!r9) goto label_0x34708c;
    *(self + 0x18) = r9;
    *(self + 0x20) = (d8 + 28);
    goto label_0x34708c;

label_0x347138: ;
    if (r9 == self[0x10]) goto label_0x347154;
    r10 = DYMsg(r9, @selector(isEqual:), self[0x10]);
    if ((r10 & 1)) goto label_0x34708c;
    goto label_0x3470fc;
    goto label_0x34708c;

label_0x34708c: ;
label_0x347154: ;
    return;
}

// [0x34715c..0x34719c]
- (id)textAt:(double)textAt {
    if (self[0x4a] != 1) goto label_0x347188;
    if (textAt <= self[0x20]) goto label_0x347188;
    goto label_0x34718c;

label_0x347188: ;
    return 0;

label_0x34718c: ;
    return (id)DYVal();
}

// [0x34719c..0x347204]
- (void)setRefreshInterval:(double)refreshInterval {
    DYVal v0;
    double d0 = 0.0;
    if (self[0x68] != refreshInterval) goto label_0x3471d4;

label_0x3471d0: ;
    return;

label_0x3471d4: ;
    *(v0 + 0x68) = d0;
    if (v0[0x40]) goto label_0x3471d0;
    if (v0[0x20] == 0.0) goto label_0x3471d0;
    if (v0[0x28] == 0.0) goto label_0x3471d0;
    *(v0 + 0x28) = (d0 + v0[0x38]);
    return;
}

// [0x347204..0x347268]
- (BOOL)readyAt:(double)readyAt {
    DYVal r1;
    DYVal v0, v5;
    double d8 = 0.0;
    if (!self[0x60]) goto label_0x34723c;
    if (d8 < self[0x30]) goto label_0x34723c;
    r1 = DYMsg(self, @selector(finish:room:error:at:), self[0x60], 0, 0, v5);

label_0x34723c: ;
    if ((self[0x49] & 1)) goto label_0x34724c;
    if (!self[0x60]) goto label_0x347258;

label_0x34724c: ;

label_0x347250: ;
    return v0;

label_0x347258: ;
    goto label_0x347250;
    return (BOOL)DYVal();
}

// [0x347268..0x34729c]
- (void)begin:(id)begin at:(double)at {
    double d8 = 0.0;
    *(self + 0x60) = begin;
    *(self + 0x30) = (d8 + 7);
    return;
}

// [0x34729c..0x34746c]
- (BOOL)finish:(id)finish room:(id)room error:(id)error at:(double)at {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10;
    DYVal local_0xf;
    DYVal v8;
    double d0 = 0.0, d8 = 0.0;
    if (!finish) goto label_0x3472d8;
    if (finish == self[0x60]) goto label_0x3472e0;

label_0x3472d8: ;
    goto label_0x347454;

label_0x3472e0: ;
    *(0 + 0x60) = 0;
    if (!room) goto label_0x34732c;
    if (error) goto label_0x34732c;
    r1 = hook_or_fn_0x3474b4(room);
    if ((r1 & 1)) goto label_0x347330;
    r2 = hook_or_fn_0x347608(room, DYVal(0)[0x58]);
    goto label_0x347330;

label_0x34732c: ;
    if (error) goto label_0x347428;

label_0x347330: ;
    r3 = hook_or_fn_0x347658(((r2 == 0) ? DYVal(room ) : DYVal(r2)));
    r4 = DYMsg(r3, @selector(isEqual:), DYVal(0)[0x58]);
    if (!r4) goto label_0x347428;
    r5 = hook_or_fn_0x3476fc(((r2 == 0) ? DYVal(room ) : DYVal(r2)), &local_0xf, DYVal(0)[0x58]);
    r6 = hook_or_fn_0x347844(((r2 == 0) ? DYVal(room ) : DYVal(r2)), &local_0xf, DYVal(0)[0x58]);
    *(0 + 0x49) = r6;
    if ((r6 & 1)) goto label_0x3473f0;
    if ((v8 & 1)) goto label_0x3473f0;
    if (!r5) goto label_0x347390;
    r7 = DYMsg(r5, @selector(isEqual:), DYVal(0)[0x50]);
    if (!(r7 & 1)) goto label_0x3473f0;

label_0x347390: ;
    r8 = DYMsg(r5, @selector(isEqual:), DYVal(0)[0x50]);
    if (!r8) goto label_0x347424;
    r9 = hook_or_fn_0x3478bc(((r2 == 0) ? DYVal(room ) : DYVal(r2)), 0, DYVal(0)[0x50]);
    if (!r9) goto label_0x347424;
    *(0 + 0x4a) = 1;
    *(0 + 0x48) = 0;
    r10 = hook_or_fn_0x347930(((r2 == 0) ? DYVal(room ) : DYVal(r2)), 0, DYVal(0)[0x50]);
    *(0 + 0x18) = r10;
    *(0 + 0x20) = (d8 + 28);
    goto label_0x347408;

label_0x3473f0: ;
    *(0 + 0x4a) = 0;
    *(0 + 0x48) = 1;
    *(0 + 0x18) = 0;
    if (!DYVal(0)[0x18]) goto label_0x347428;
    *(0 + 0x40) = 0;
    *(0 + 0x38) = d8;
    goto label_0x347448;

label_0x347428: ;
    *(0 + 0x40) = (((DYVal(0)[0x40] + 1) >= 4) ? 4 : (DYVal(0)[0x40] + 1));

label_0x347448: ;
    *(0 + 0x28) = (d8 + d0);
    return 1;

label_0x347408: ;
label_0x347424: ;
label_0x347454: ;
    return (BOOL)DYVal();
}

// [0x34746c..0x347470]
- (id)uid {
    return self->_uid;
}

// [0x347470..0x347474]
- (id)roomID {
    return self->_roomID;
}

// [0x347474..0x347478]
- (id)request {
    return self->_request;
}

// [0x347478..0x347480]
- (BOOL)verifiedLive {
    return self->_verifiedLive;
}

// [0x347480..0x347484]
- (double)refreshInterval {
    return self->_refreshInterval;
}


@end
