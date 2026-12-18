// ============================================================================
//  DAISparkFriend.mm
//  Subsystem : DAI / AutoSpark
//  Hierarchy : DAISparkFriend : NSObject
//  Layout    : Binary Class @ 0x883130 | Instance Size: 64 bytes
//  Members   : 7 ivars, 7 properties, 18 methods, 36 helper/hook funcs
//  Pref Keys : DYInsSparkPreferencesChangedNotification
//  Class Refs: AWEIMChatListConsecutiveChatDaysHintProvider, AWEIMMessageTabNaviPlusButtonModel, DY778SparkController, NSArray, NSCharacterSet, NSDictionary, NSHashTable, NSMethodSignature (+12 more)
// ============================================================================

#import "DYinsHeaders.h"
#import "HostAppHeaders.h"

#pragma mark - Associated Static Helpers, Block Callbacks & Hook Replacements

// [0x198258..0x198894] // Refs: AWEIMChatListConsecutiveChatDaysHintProvider, NSArray, NSMutableArray, NSNumber
DYVal hook_or_fn_0x198258(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12, r13, r14, r15, r16;
    DYVal r17, r18, r19, r20, r21, r22, r23, r24, r25, r26, r27, r28, r29, r30, r31, r32;
    DYVal r33, r34, r35, r36, r37, r38, r39, r40, r41, r42, r43, r44, r45, r46, r47, r48;
    DYVal r49, r50, r51, r52, r53, r54, r55;
    DYVal local_0x60, local_0xa0;
    DYVal stack_chk_guard, v30, v8;
    return (g_data_0x88b600)(0x88b600, arg1, arg2, v30);
    r1 = hook_or_fn_0x1978d0(arg1, arg2, (arg0[0x20] != 0), v30);
    if (!g_data_0x88b600) goto label_0x1982b8;
    goto label_0x198870;

label_0x1982b8: ;
    (*DYVal(0x88ba28)) = /* weak */ arg1;
    r2 = hook_or_fn_0x194d7c(arg2, arg1);
    r3 = hook_or_fn_0x196c68(arg2, arg1);
    r4 = hook_or_fn_0x1961ac(r2, r3);
    if (!r4) goto label_0x19831c;
    r5 = hook_or_fn_0x196088(r2, r3);
    if (!arg0[0x20]) goto label_0x198328;
    goto label_0x19833c;
    goto label_0x198864;
    r6 = hook_or_fn_0x1978d0(arg1, arg2, 1);

label_0x19833c: ;
    if (!arg0[0x20]) goto label_0x19835c;
    r7 = hook_or_fn_0x1978d0(arg1, arg2, 0);
    goto label_0x198364;

label_0x198364: ;
    r8 = hook_or_fn_0x190d78(r6, @"consecutiveCountInfoModel");
    r9 = hook_or_fn_0x190d78(r8, @"consecutiveCount");
    if (!r1) goto label_0x198750;
    r10 = hook_or_fn_0x190d78(r1, @"level");
    r11 = DYMsg(objc_getClass("NSString"), @selector(class));
    r12 = DYCallSDK(objc_opt_isKindOfClass, r10, r11);
    if (!(r12 & 1)) goto label_0x1983f8;
    r13 = DYMsg(r10, @selector(length));
    if (!r13) goto label_0x1983f8;
    r14 = DYMsg(r10, @selector(isEqual:), @"disable");
    if (!(r14 & 1)) goto label_0x1987b4;

label_0x1983f8: ;
    r15 = DYCallSDK(NSSelectorFromString, @"sharedInstance");
    r16 = DYCallSDK(NSSelectorFromString, @"chatLevelWithConversation:");
    r17 = DYCallSDK(class_getClassMethod, DYCallSDK(NSClassFromString, @"AWEIMChatListConsecutiveChatDaysHintProvider"), r15);
    r18 = hook_or_fn_0x194f90(r17, 64, "");
    if (!r18) goto label_0x1984a8;
    r19 = DYCallSDK(class_getInstanceMethod, DYCallSDK(NSClassFromString, @"AWEIMChatListConsecutiveChatDaysHintProvider"), r16, "");
    r20 = hook_or_fn_0x194f90(r19, 64, "@");
    if (!r20) goto label_0x1984a8;
    r21 = DYMsg(DYCallSDK(NSClassFromString, @"AWEIMChatListConsecutiveChatDaysHintProvider"), r15, "@");
    r22 = DYMsg(r21, r16, arg2);
    r23 = DYMsg(objc_getClass("NSString"), @selector(class));
    r24 = DYCallSDK(objc_opt_isKindOfClass, r22, r23, arg2);
    if (!(r24 & 1)) goto label_0x1984a0;
    r25 = DYMsg(r22, @selector(length));
    if (!r25) goto label_0x1984a0;
    r26 = DYMsg(r22, @selector(isEqual:), @"disable");
    if (!r26) goto label_0x198804;
    goto label_0x1984ac;

label_0x1984a8: ;

label_0x1984ac: ;
    r27 = hook_or_fn_0x19a4c4(r1, r6);

label_0x1984cc: ;
    if (!arg0[0x20]) goto label_0x198778;
    r28 = hook_or_fn_0x19a9d0(r4);
    if (!(r28 & 1)) goto label_0x1987a4;
    r29 = hook_or_fn_0x19ab10(r6, @"AWEIMCodeGenStreakInfoChatDataModel");
    if (!r29) goto label_0x1987c0;
    if (r6) goto label_0x198538;
    r30 = hook_or_fn_0x19abb8(r29, @"expireTime", 0x8010c0);
    if (!r30) goto label_0x1987f8;

label_0x198538: ;
    r31 = hook_or_fn_0x19a650(r27);
    if ((r31 & 1)) goto label_0x198560;
    r32 = hook_or_fn_0x19a4c4(r1, r6);

label_0x198560: ;
    r33 = hook_or_fn_0x19a600(r6, @"flameInfosModelArray");
    if (!r33) goto label_0x19858c;
    r34 = DYMsg(objc_getClass("NSArray"), @selector(class));
    r35 = DYCallSDK(objc_opt_isKindOfClass, r33, r34);
    if (!(r35 & 1)) goto label_0x1987ec;

label_0x19858c: ;
    r36 = DYMsg(objc_getClass("NSMutableArray"), @selector(array));
    r37 = DYMsg(r33, @selector(countByEnumeratingWithState:objects:count:), &local_0x60, &local_0xa0, 16);
    if (!r37) goto label_0x198618;

label_0x1985c0: ;
    if ((*DYVal(v8)) == @selector(iconOnlyMode)) goto label_0x1985d0;
    r38 = DYCallSDK(objc_enumerationMutation, r33);

label_0x1985d0: ;
    r39 = hook_or_fn_0x19a6f4(v8[0], r4, r32);
    if (r39 == v8[0]) goto label_0x1987d0;
    r40 = DYMsg(r36, @selector(addObject:), r39);
    if ((0 + 1) < r37) goto label_0x1985c4;
    r41 = DYMsg(r33, @selector(countByEnumeratingWithState:objects:count:), &local_0x60, &local_0xa0, 16);
    if (r41) goto label_0x1985c0;
    r42 = hook_or_fn_0x19a6f4(r1, r4, r32, &local_0xa0);
    if (!r42) goto label_0x198820;
    if (r42 == r1) goto label_0x198820;
    r43 = DYMsg(r36, @selector(addObject:), r42);
    r44 = hook_or_fn_0x19a600(r6, @"consecutiveCountInfoModel", r42, &local_0xa0);
    r45 = hook_or_fn_0x19ab10(r44, @"AWEIMCodeGenConsecutiveCountInfoModel", r42, &local_0xa0);
    if (!r45) goto label_0x198738;
    r46 = DYMsg(r4, @selector(objectForKey:), @"days");
    r47 = hook_or_fn_0x19abb8(r45, @"consecutiveCount", r46, &local_0xa0);
    if (!r47) goto label_0x198738;
    if (r44) goto label_0x1986e4;
    r48 = hook_or_fn_0x19abb8(r45, @"expireTime", 0x8010c0, &local_0xa0);
    if (!r48) goto label_0x198738;

label_0x1986e4: ;
    r49 = hook_or_fn_0x19abb8(r29, @"flameInfosModelArray", r36);
    if (!r49) goto label_0x198738;
    r50 = hook_or_fn_0x19abb8(r29, @"consecutiveCountInfoModel", r45);
    if (!r50) goto label_0x198738;
    r51 = hook_or_fn_0x19abb8(r29, @"disableConsecutiveChat", kCFBooleanFalse);
    goto label_0x19882c;
    r52 = DYMsg(objc_getClass("NSNumber"), @selector(class));
    r53 = DYCallSDK(objc_opt_isKindOfClass, r9, r52, kCFBooleanFalse);
    if (!(r53 & 1)) goto label_0x198798;
    r54 = DYMsg(r9, @selector(longLongValue));
    if (r54 <= 0) goto label_0x198798;
    goto label_0x1983a4;
    r55 = hook_or_fn_0x19a6f4(r1, r4, r27);
    goto label_0x198854;
    goto label_0x198858;
    goto label_0x198844;
    goto label_0x1984d0;
    goto label_0x19883c;
    goto label_0x19882c;
    goto label_0x198838;

label_0x1987f8: ;
    goto label_0x19883c;
    goto label_0x1984cc;

label_0x198844: ;
    if (stack_chk_guard != v8) goto label_0x198890;
    return r6;

label_0x198890: ;

label_0x19831c: ;
label_0x198328: ;
label_0x19835c: ;
label_0x1983a4: ;
label_0x1984a0: ;
label_0x1984d0: ;
label_0x1985c4: ;
label_0x198618: ;
label_0x198738: ;
label_0x198750: ;
label_0x198778: ;
label_0x198798: ;
label_0x1987a4: ;
label_0x1987b4: ;
label_0x1987c0: ;
label_0x1987d0: ;
label_0x1987ec: ;
label_0x198804: ;
label_0x198820: ;
label_0x19882c: ;
label_0x198838: ;
label_0x19883c: ;
label_0x198854: ;
label_0x198858: ;
label_0x198864: ;
label_0x198870: ;
    return (DYVal)DYVal();
}

// [0x198894..0x1988dc]
DYVal hook_or_fn_0x198894(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2;
    DYVal v8;
    r1 = hook_or_fn_0x199264(arg1, arg2, arg2, arg3);
    r2 = (v8)(arg1, arg2, arg2, arg3);
    return arg1;
}

// [0x1988dc..0x198918]
DYVal hook_or_fn_0x1988dc(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2;
    DYVal v8;
    r1 = hook_or_fn_0x199264(arg1, arg2, arg2, arg3);
    r2 = (v8)(arg1, arg2, arg2, arg3);
    return arg1;
}

// [0x198918..0x198ad0] // Refs: NSMethodSignature
DYVal hook_or_fn_0x198918(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12;
    DYVal local_0x48, local_0x8;
    DYVal cond, v25, v27, v30, v8;
    if (!arg2) goto label_0x1989a8;
    r1 = DYCallSDK(object_getClass, arg2, arg1, arg2, v30);
    r2 = DYCallSDK(NSStringFromClass, r1, arg1, arg2, v30);
    r3 = DYMsg(r2, @selector(containsString:), @"Block");
    if (!r3) goto label_0x1989a8;
    if (!((arg2[0x8] >> 30) & 1)) goto label_0x1989a8;
    if (!arg2[0x18]) goto label_0x1989a8;
    if (!arg2[0x18][((cond == 0) ? DYVal(16 ) : DYVal(32))]) goto label_0x1989a8;
    r4 = DYMsg(objc_getClass("NSMethodSignature"), @selector(signatureWithObjCTypes:), arg2[0x18][((cond == 0) ? DYVal(16 ) : DYVal(32))]);
    goto label_0x1989ac;

label_0x1989a8: ;
    r5 = DYCallSDK(objc_getAssociatedObject, arg1, 0x88be04);
    if (!r5) goto label_0x198a14;
    if (!0) goto label_0x198a14;
    r6 = DYMsg(0, @selector(numberOfArguments));
    if (r6 != 3) goto label_0x198a14;
    r7 = DYMsg(0, @selector(methodReturnType));
    if ((*DYVal(r7)) != 0x76) goto label_0x198a14;
    r8 = DYMsg(0, @selector(getArgumentTypeAtIndex:), 1);
    if ((*DYVal(r8)) != 64) goto label_0x198a14;
    r9 = DYMsg(0, @selector(getArgumentTypeAtIndex:), 2);
    r10 = DYCallSDK(strcmp, r9, "{CGSize=dd}", 2);
    if (!r10) goto label_0x198a34;

label_0x198a14: ;
    return (v8)(arg1, arg2);
    return arg1;

label_0x198a34: ;
    *&local_0x48 = /* weak */ arg1;
    r11 = (v27)(arg1, v25, &local_0x8);
    goto label_0x198a1c;
    r12 = __Unwind_Resume(&local_0x48, v25, &local_0x8);

label_0x1989ac: ;
label_0x198a1c: ;
    return (DYVal)DYVal();
}

// [0x198ad0..0x198b24]
DYVal hook_or_fn_0x198ad0(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1;
    (*DYVal(0x88d488)) = /* weak */ arg1;
    r1 = (g_data_0x88d4c8)(arg1, arg0[0x20], arg2, arg3);
    return r1;
}

// [0x198b24..0x198ca4] // Refs: NSMutableArray, NSThread
DYVal hook_or_fn_0x198b24(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12, r13, r14, r15, r16;
    DYVal local_0x10, local_0x50;
    DYVal stack_chk_guard, v30, v8;
    return (stack_chk_guard)(arg1, arg1, arg2, v30);
    r1 = DYMsg(objc_getClass("NSThread"), @selector(isMainThread));
    if (!r1) goto label_0x198c88;
    r2 = hook_or_fn_0x190d78(arg1, @"schema", arg2, v30);
    r3 = hook_or_fn_0x1973f0(r2, @"schema", arg2, v30);
    r4 = hook_or_fn_0x196b5c(arg2, r2, r3, v30);
    if (!r4) goto label_0x198c78;
    if (g_data_0x88ba18) goto label_0x198bd4;
    r5 = DYMsg(objc_getClass("NSMutableArray"), @selector(array));
    g_data_0x88ba18 = r5;
    r6 = DYMsg(g_data_0x88ba18, @selector(copy));
    r7 = DYMsg(r6, @selector(countByEnumeratingWithState:objects:count:), &local_0x10, &local_0x50, 16);
    if (!r7) goto label_0x198c4c;

label_0x198bf0: ;
    if ((*DYVal(v8)) == (*DYVal(g_data_0x88ba18))) goto label_0x198c00;
    r8 = DYCallSDK(objc_enumerationMutation, r6);
    r9 = hook_or_fn_0x1951b0((*DYVal(v8))[0]);
    if (!r9) goto label_0x198c2c;
    r10 = hook_or_fn_0x1973f0(r2);
    r11 = hook_or_fn_0x1967dc((*DYVal(v8))[0], r10);
    if (!r11) goto label_0x198c38;

label_0x198c2c: ;
    r12 = DYMsg(g_data_0x88ba18, @selector(removeObjectIdenticalTo:), (*DYVal(v8))[0]);
    if ((0 + 1) < r7) goto label_0x198bf4;
    r13 = DYMsg(r6, @selector(countByEnumeratingWithState:objects:count:), &local_0x10, &local_0x50, 16);
    if (r13) goto label_0x198bf0;
    r14 = DYMsg(g_data_0x88ba18, @selector(addObject:), (*DYVal(g_data_0x88ba18)));
    r15 = DYMsg(g_data_0x88ba18, @selector(count));
    if (r15 < 33) goto label_0x198c78;
    r16 = DYMsg(g_data_0x88ba18, @selector(removeObjectAtIndex:), 0);
    if (stack_chk_guard != v8) goto label_0x198ca0;
    return (0 + 1);

label_0x198ca0: ;

label_0x198bd4: ;
label_0x198bf4: ;
label_0x198c00: ;
label_0x198c38: ;
label_0x198c4c: ;
label_0x198c78: ;
label_0x198c88: ;
    return (DYVal)DYVal();
}

// [0x198ca4..0x198d14]
DYVal hook_or_fn_0x198ca4(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3;
    DYVal v21, v22;
    r1 = (v22)(arg1, v21, arg2, arg3);
    r2 = hook_or_fn_0x195030(arg1, arg2, arg2, arg3);
    r3 = hook_or_fn_0x1957d4(r1, r2, arg2, arg3);
    return r3;
}

// [0x198d14..0x198d90]
DYVal hook_or_fn_0x198d14(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4;
    DYVal v20, v21;
    r1 = (v21)(arg1, v20, arg2, arg3);
    r2 = hook_or_fn_0x190d78(arg1, @"dynamicPatchModel", arg2, arg3);
    r3 = hook_or_fn_0x195030(arg1, r2, arg2, arg3);
    r4 = hook_or_fn_0x1957d4(r1, r3, arg2, arg3);
    return r4;
}

// [0x198d90..0x198ee0] // Refs: NSThread
DYVal hook_or_fn_0x198d90(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12;
    DYVal v30, v8;
    return (v8)(arg1, arg1, arg2, v30);
    r1 = DYMsg(objc_getClass("NSThread"), @selector(isMainThread));
    if (!r1) goto label_0x198ed4;
    r2 = hook_or_fn_0x190d78(arg1, @"hunterContainerView", arg2, v30);
    r3 = hook_or_fn_0x190d78(r2, @"dynamicPatchModel", arg2, v30);
    r4 = hook_or_fn_0x190d78(r3, @"schema", arg2, v30);
    r5 = hook_or_fn_0x196758(r4, @"schema", arg2, v30);
    r6 = hook_or_fn_0x197468(r5, @"schema", arg2, v30);
    if (!r6) goto label_0x198ec4;
    r7 = hook_or_fn_0x190d78(arg1, @"hunterContext", arg2, v30);
    r8 = hook_or_fn_0x190d78(r7, @"bdxContext", arg2, v30);
    r9 = hook_or_fn_0x190d78(r8, @"initialData", arg2, v30);
    r10 = hook_or_fn_0x1957d4(r9, r6, arg2, v30);
    if (!r8) goto label_0x198ea0;
    r11 = DYCallSDK(objc_setAssociatedObject, r8, 0x88be09, r6, 1);

label_0x198ea0: ;
    if (r10 == r9) goto label_0x198eb8;
    r12 = hook_or_fn_0x190f6c(r8, @"initialData", r10);

label_0x198ed4: ;
    return arg1;

label_0x198eb8: ;
label_0x198ec4: ;
    return (DYVal)DYVal();
}

// [0x198ee0..0x198f3c]
DYVal hook_or_fn_0x198ee0(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3;
    DYVal v20, v21;
    r1 = (v21)(arg1, v20, arg2, arg3);
    r2 = hook_or_fn_0x195290(arg1, v20, arg2, arg3);
    r3 = hook_or_fn_0x1957d4(r1, r2, arg2, arg3);
    return r3;
}

// [0x198f3c..0x198fb4]
DYVal hook_or_fn_0x198f3c(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3;
    DYVal v8;
    r1 = hook_or_fn_0x195290(arg1, arg1, arg2, arg3);
    r2 = hook_or_fn_0x1959e8(arg2, r1, arg2, arg3);
    if (!r2) goto label_0x198f9c;
    r3 = hook_or_fn_0x1957d4(arg2, r1, arg2, arg3);
    return (v8)(arg1, r1, r3, arg3);
    return arg1;

label_0x198f9c: ;
    return (DYVal)DYVal();
}

// [0x198fb4..0x199068] // GlobalBlock struct @ 0x73f5f0 | Keys: DYInsSparkPreferencesChangedNotification | Refs: NSNotificationCenter, NSOperationQueue
DYVal __global_block_invoke_0x198fb4(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6;
    r1 = DYMsg(objc_getClass("NSNotificationCenter"), @selector(defaultCenter));
    r2 = DYMsg(objc_getClass("NSOperationQueue"), @selector(mainQueue));
    r3 = DYMsg(r1, @selector(addObserverForName:object:queue:usingBlock:), @"DYInsSparkPreferencesChangedNotification", 0, r2, __global_block_0x19906c);
    r4 = DYMsg(objc_getClass("NSNotificationCenter"), @selector(defaultCenter));
    r5 = DYMsg(objc_getClass("NSOperationQueue"), @selector(mainQueue));
    r6 = DYMsg(r4, @selector(addObserverForName:object:queue:usingBlock:), DYVal(UIApplicationDidBecomeActiveNotification), 0, r5, __global_block_0x199068);
    return r4;
}

// [0x199068..0x19906c] // GlobalBlock struct @ 0x73f630
DYVal __global_block_invoke_0x199068(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    return hook_or_fn_0x194938(arg0, arg1, arg2, arg3);
}

// [0x19906c..0x1990cc] // GlobalBlock struct @ 0x73f610
DYVal __global_block_invoke_0x19906c(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5;
    r1 = DYMsg(arg1, @selector(userInfo));
    r2 = DYMsg(r1, @selector(objectForKeyedSubscript:), @"key");
    r3 = DYMsg(r2, @selector(length));
    if (!r3) goto label_0x1990bc;
    r4 = DYMsg(r2, @selector(hasPrefix:), @"spark.");
    if (!r4) goto label_0x1990c0;

label_0x1990bc: ;
    r5 = hook_or_fn_0x194938();

label_0x1990c0: ;
    return r2;
}

// [0x1990cc..0x199264]
DYVal hook_or_fn_0x1990cc(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12, r13, r14, r15, r16;
    DYVal v30;
    r1 = hook_or_fn_0x190d78(*(arg0 + 0x30), @"conversation", v30, arg3);
    r2 = DYCallSDK(objc_getAssociatedObject, *(arg0 + 0x30), 0x88be04, v30, arg3);
    r3 = DYMsg(arg0[0x20], @selector(objectForKeyedSubscript:), @"account");
    r4 = DYMsg(r3, @selector(UTF8String));
    r5 = DYMsg(arg0[0x20], @selector(objectForKeyedSubscript:), @"conversation");
    r6 = DYMsg(r5, @selector(UTF8String));
    r7 = hook_or_fn_0x194d7c(r1, 0x88be04, @"conversation", arg3);
    r8 = DYMsg(r7, @selector(UTF8String));
    r9 = hook_or_fn_0x196c68(r1, 0x88be04, @"conversation", arg3);
    r10 = DYMsg(r9, @selector(UTF8String));
    r11 = hook_or_fn_0x196014(r4, r6, r8, r10);
    r12 = DYMsg(arg0[0x20], @selector(objectForKeyedSubscript:), @"generation");
    r13 = DYMsg(r12, @selector(unsignedLongLongValue));
    r14 = DYMsg(r2, @selector(objectForKeyedSubscript:), @"generation");
    r15 = DYMsg(r14, @selector(unsignedLongLongValue));
    if (!r11) goto label_0x19924c;
    if (r13 != r15) goto label_0x19924c;
    r16 = (arg0[0x28][0x10])(arg0[0x28], arg1, @"generation", r10);
    return arg1;

label_0x19924c: ;
    return (DYVal)DYVal();
}

// [0x199264..0x1993d0] // Refs: NSDictionary, NSHashTable, NSNumber
DYVal hook_or_fn_0x199264(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12;
    DYVal local_0x20, local_0x8;
    DYVal stack_chk_guard, v30, v9, w9;
    r1 = hook_or_fn_0x194d7c(arg1, arg1, v30, arg3);
    r2 = hook_or_fn_0x196c68(arg1, arg1, v30, arg3);

label_0x1992b0: ;
    if (w9) goto label_0x1992b0;
    r3 = DYMsg(objc_getClass("NSNumber"), @selector(numberWithUnsignedLongLong:), (v9 + 1));
    r4 = DYMsg(objc_getClass("NSDictionary"), @selector(dictionaryWithObjects:forKeys:count:), &local_0x20, &local_0x8, 3);
    r5 = DYCallSDK(objc_setAssociatedObject, arg0, 0x88be04, r4, 769);
    r6 = hook_or_fn_0x1963e8(r5, 0x88be04, r4, 769);
    r7 = DYCallSDK(objc_sync_enter, r6, 0x88be04, r4, 769);
    if (g_data_0x88d470) goto label_0x199384;
    r8 = DYMsg(objc_getClass("NSHashTable"), @selector(weakObjectsHashTable));
    g_data_0x88d470 = r8;
    r9 = DYMsg(g_data_0x88d470, @selector(addObject:), arg0);
    r10 = DYCallSDK(objc_sync_exit, r6, 0x88be04, arg0, 769);
    if (stack_chk_guard != stack_chk_guard) goto label_0x1993b8;
    return arg0;

label_0x1993b8: ;
    r11 = DYCallSDK(objc_sync_exit, r6);
    goto label_0x1993cc;
    r12 = __Unwind_Resume(r11);

label_0x199384: ;
label_0x1993cc: ;
    return (DYVal)DYVal();
}

// [0x1993d0..0x1993d4] // GlobalBlock struct @ 0x73f5d0
DYVal __global_block_invoke_0x1993d0(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    return hook_or_fn_0x1979a0(arg0, arg1, arg2, arg3);
}

// [0x1993d4..0x1995b0] // Refs: NSArray, NSNull
DYVal hook_or_fn_0x1993d4(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12, r13, r14, r15, r16;
    DYVal r17, r18, r19;
    DYVal local_0x10, local_0x50, local_0x60;
    DYVal stack_chk_guard, v8;
    r1 = hook_or_fn_0x190d78(arg0, @"conversation", arg2, arg3);
    r2 = hook_or_fn_0x190d78(arg0, @"con", arg2, arg3);
    r3 = hook_or_fn_0x196c68(r1, @"con", arg2, arg3);
    r4 = hook_or_fn_0x196c68(r2, @"con", arg2, arg3);
    r5 = DYMsg(r3, @selector(length));
    if (!r5) goto label_0x199450;
    r6 = DYMsg(r4, @selector(length));
    if (!r6) goto label_0x199450;
    r7 = DYMsg(r3, @selector(isEqual:), r4);
    if (!r7) goto label_0x1995a4;

label_0x199450: ;
    r8 = hook_or_fn_0x191df0();
    if (r1) goto label_0x199488;
    r9 = DYMsg(objc_getClass("NSNull"), @selector(null));

label_0x199488: ;
    if (r2) goto label_0x1994a8;
    r10 = DYMsg(objc_getClass("NSNull"), @selector(null));

label_0x1994a8: ;
    r11 = DYMsg(objc_getClass("NSArray"), @selector(arrayWithObjects:count:), &local_0x50, 2);
    if (!r2) goto label_0x199594;
    if (!r1) goto label_0x19959c;
    r12 = DYMsg(r11, @selector(countByEnumeratingWithState:objects:count:), &local_0x10, &local_0x60, 16);
    if (!r12) goto label_0x199530;

label_0x1994e0: ;
    if ((*DYVal(v8)) == @selector(iconOnlyMode)) goto label_0x1994f0;
    r13 = DYCallSDK(objc_enumerationMutation, r11);
    r14 = hook_or_fn_0x1974b0((*DYVal(v8))[0]);
    r15 = DYMsg(r14, @selector(length));
    if (!r15) goto label_0x199514;
    r16 = DYMsg(r14, @selector(isEqual:), r8);
    if (!r16) goto label_0x199558;
    if ((0 + 1) < r12) goto label_0x1994e4;
    r17 = DYMsg(r11, @selector(countByEnumeratingWithState:objects:count:), &local_0x10, &local_0x60, 16);
    if (r17) goto label_0x1994e0;
    r18 = DYMsg(r4, @selector(length));
    if (r18) goto label_0x199550;
    r19 = DYMsg(r3, @selector(length));
    goto label_0x199568;
    if (stack_chk_guard != (*DYVal(v8))) goto label_0x1995ac;
    return 0;
    if (r1) goto label_0x1994cc;
    goto label_0x1994cc;

label_0x1995a4: ;
    goto label_0x19956c;

label_0x1995ac: ;

label_0x1994cc: ;
label_0x1994e4: ;
label_0x1994f0: ;
label_0x199514: ;
label_0x199530: ;
label_0x199550: ;
label_0x199558: ;
label_0x199568: ;
label_0x19956c: ;
label_0x199594: ;
label_0x19959c: ;
    return (DYVal)DYVal();
}

// [0x1995b0..0x199844] // Refs: NSString
DYVal hook_or_fn_0x1995b0(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12, r13, r14, r15, r16;
    DYVal r17, r18, r19, r20, r21, r22, r23, r24, r25, r26;
    DYVal local_0x17;
    DYVal stack_chk_guard, v30;
    r1 = hook_or_fn_0x194d7c(arg1, arg1, v30, arg3);
    r2 = hook_or_fn_0x196c68(arg1, arg1, v30, arg3);
    r3 = DYMsg(r2, @selector(UTF8String));
    r4 = DYMsg(r1, @selector(UTF8String));
    r5 = hook_or_fn_0x197648(r3, r4, &local_0x17, arg3);
    if (!r5) goto label_0x199680;
    r6 = DYMsg(objc_getClass("NSString"), @selector(stringWithUTF8String:), &local_0x17);
    r7 = hook_or_fn_0x190d78(arg0, @"conversation", &local_0x17, arg3);
    r8 = hook_or_fn_0x190d78(arg0, @"peerUser", &local_0x17, arg3);
    if (!r8) goto label_0x199688;
    goto label_0x1996a4;

label_0x199680: ;
    goto label_0x199820;

label_0x199688: ;
    r9 = hook_or_fn_0x190d78(r7, @"peerUser");
    r10 = hook_or_fn_0x190d78(r9, @"uid");
    r11 = hook_or_fn_0x191d50(r10, @"uid");
    if (!r11) goto label_0x1996e4;
    goto label_0x199710;

label_0x1996e4: ;
    r12 = hook_or_fn_0x190d78(r9, @"userID");
    r13 = hook_or_fn_0x191d50(r12, @"userID");
    r14 = hook_or_fn_0x190d78(((r7 == 0) ? DYVal(arg1 ) : DYVal(r7)), @"peerUserID");
    r15 = hook_or_fn_0x191d50(r14, @"peerUserID");
    r16 = DYMsg(r13, @selector(isEqual:), @"0");
    if (!r16) goto label_0x199760;

label_0x199760: ;
    r17 = DYMsg(r15, @selector(isEqual:), @"0");
    if (!r17) goto label_0x199780;

label_0x199780: ;
    r18 = hook_or_fn_0x196c68(arg1);
    r19 = DYMsg(r18, @selector(UTF8String));
    r20 = DYMsg(r1, @selector(UTF8String));
    r21 = DYMsg(0, @selector(UTF8String));
    r22 = hook_or_fn_0x1975c8(r19, r20, 0, r21);
    if (!r22) goto label_0x199804;
    r23 = DYMsg(r18, @selector(UTF8String));
    r24 = DYMsg(r1, @selector(UTF8String));
    r25 = DYMsg(0, @selector(UTF8String));
    r26 = hook_or_fn_0x1975c8(r23, r24, 0, r25);
    if (!r26) goto label_0x199804;
    goto label_0x199808;

label_0x199804: ;
    if (stack_chk_guard != stack_chk_guard) goto label_0x199840;
    return 0;

label_0x199840: ;

label_0x1996a4: ;
label_0x199710: ;
label_0x199808: ;
label_0x199820: ;
    return (DYVal)DYVal();
}

// [0x199844..0x1998e8] // Refs: NSNumber
DYVal hook_or_fn_0x199844(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6, r7;
    r1 = hook_or_fn_0x190d78(arg0, @"con", arg2, arg3);
    r2 = hook_or_fn_0x190d78(((r1 == 0) ? DYVal(arg0 ) : DYVal(r1)), @"type", arg2, arg3);
    r3 = DYMsg(objc_getClass("NSNumber"), @selector(class));
    r4 = DYCallSDK(objc_opt_isKindOfClass, r2, r3, arg2, arg3);
    if (!(r4 & 1)) goto label_0x1998cc;
    r5 = DYMsg(r2, @selector(unsignedIntegerValue));
    if (r5 != 2) goto label_0x1998cc;
    r6 = hook_or_fn_0x194d7c(arg0, r3, arg2, arg3);
    r7 = DYMsg(r6, @selector(length));
    goto label_0x1998d0;

label_0x1998cc: ;
    return 0;

label_0x1998d0: ;
    return (DYVal)DYVal();
}

// [0x1998e8..0x199b10] // Refs: DY778SparkController, NSString, UIViewController
DYVal hook_or_fn_0x1998e8(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12, r13, r14, r15, r16;
    DYVal r17, r18, r19, r20, r21, r22, r23, r24, r25, r26, r27, r28, r29;
    r1 = hook_or_fn_0x190d78(*(arg0 + 0x38), @"context", arg2, arg3);
    r2 = hook_or_fn_0x1993d4(r1, @"context", arg2, arg3);
    r3 = DYMsg(arg0[0x20], @selector(UTF8String));
    r4 = DYMsg(arg0[0x28], @selector(UTF8String));
    r5 = hook_or_fn_0x191df0(r4, @"context", arg2, arg3);
    r6 = DYMsg(r5, @selector(UTF8String));
    r7 = hook_or_fn_0x196c68(r2, @"context", arg2, arg3);
    r8 = DYMsg(r7, @selector(UTF8String));
    r9 = hook_or_fn_0x196014(r3, r4, r6, r8);
    if (!r9) goto label_0x1999c8;
    r10 = hook_or_fn_0x194d7c(r2, r4, r6, r8);
    r11 = DYMsg(arg0[0x20], @selector(isEqual:), r10);
    if (!r11) goto label_0x1999c4;
    if (arg0[0x40] != 1) goto label_0x1999ec;
    r12 = hook_or_fn_0x199844(r2, r4, r10, r8);
    goto label_0x199a0c;

label_0x1999d0: ;
    r13 = hook_or_fn_0x192488(@"会话信息已变化，请重新打开聊天信息页");
    return r1;

label_0x1999ec: ;
    r14 = hook_or_fn_0x1995b0(r1, r2);
    r15 = DYMsg(arg0[0x30], @selector(isEqual:), r14);
    if (!(r15 & 1)) goto label_0x1999d0;
    r16 = DYMsg(objc_getClass("DY778SparkController"), @selector(new));
    r17 = DYMsg(r16, @selector(setAccount:), arg0[0x20]);
    r18 = DYMsg(r16, @selector(setConversation:), arg0[0x28]);
    if (!(arg0[0x40] & 1)) goto label_0x199a60;
    r19 = hook_or_fn_0x190d78(r2, @"name", arg0[0x28]);
    goto label_0x199a94;

label_0x199a60: ;
    r20 = hook_or_fn_0x190d78(r1, @"peerUser");
    r21 = hook_or_fn_0x190d78(r20, @"nickname");
    r22 = DYMsg(objc_getClass("NSString"), @selector(class));
    r23 = DYCallSDK(objc_opt_isKindOfClass, r21, r22);
    if (!(r23 & 1)) goto label_0x199aa8;
    r24 = DYMsg(r16, @selector(setPersonName:), r21);

label_0x199aa8: ;
    r25 = hook_or_fn_0x190d78(r1, @"hostViewController");
    r26 = DYMsg(objc_getClass("UIViewController"), @selector(class));
    r27 = DYCallSDK(objc_opt_isKindOfClass, r25, r26);
    if ((r27 & 1)) goto label_0x199af0;
    r28 = hook_or_fn_0x19161c(r27, r26);
    r29 = hook_or_fn_0x1912a8(r28, r16);
    if ((r27 & 1)) goto label_0x199b00;
    goto label_0x1999dc;

label_0x1999c4: ;
label_0x1999c8: ;
label_0x1999dc: ;
label_0x199a0c: ;
label_0x199a94: ;
label_0x199af0: ;
label_0x199b00: ;
    return (DYVal)DYVal();
}

// [0x199b10..0x199ba0] // Refs: NSDictionary
DYVal hook_or_fn_0x199b10(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8;
    r1 = DYMsg(arg0, @selector(length));
    if (!r1) goto label_0x199b80;
    r2 = hook_or_fn_0x191df0(r1, arg1, arg2, arg3);
    r3 = DYMsg(arg0, @selector(isEqual:), r2);
    if (!r3) goto label_0x199b90;
    r4 = hook_or_fn_0x1948e0(r2, arg1, r2, arg3);
    r5 = DYMsg(r4, @selector(objectForKeyedSubscript:), arg0);
    r6 = DYMsg(objc_getClass("NSDictionary"), @selector(class));
    r7 = DYCallSDK(objc_opt_isKindOfClass, r5, r6, arg0, arg3);
    if (!(r7 & 1)) goto label_0x199b88;
    r8 = DYMsg(r5, @selector(count));
    goto label_0x199b8c;

label_0x199b80: ;
    goto label_0x199b90;

label_0x199b88: ;
    return 0;

label_0x199b8c: ;
label_0x199b90: ;
    return (DYVal)DYVal();
}

// [0x199ba0..0x199c40] // Refs: NSMethodSignature
DYVal hook_or_fn_0x199ba0(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6;
    DYVal cond;
    if (!arg0) goto label_0x199c28;
    r1 = DYCallSDK(method_getTypeEncoding, arg0, arg1, arg2, arg3);
    r2 = DYMsg(objc_getClass("NSMethodSignature"), @selector(signatureWithObjCTypes:), r1);
    r3 = DYMsg(r2, @selector(methodReturnType));
    if (cond != 0) goto label_0x199c1c;
    r4 = DYMsg(r2, @selector(numberOfArguments));
    r5 = DYCallSDK(strlen, arg2, arg1, r1, arg3);
    if (r4 != (r5 + 2)) goto label_0x199c1c;

label_0x199c04: ;
    if (!arg2[0]) goto label_0x199c38;
    r6 = DYMsg(r2, @selector(getArgumentTypeAtIndex:), (0 + 2));
    if ((*DYVal(r6)) == arg2[0]) goto label_0x199c04;

label_0x199c1c: ;
    goto label_0x199c2c;

label_0x199c28: ;

label_0x199c2c: ;
    return 0;

label_0x199c38: ;
    goto label_0x199c20;

label_0x199c20: ;
    return (DYVal)DYVal();
}

// [0x199c40..0x19a300] // Refs: AWEIMMessageTabNaviPlusButtonModel, NSArray, NSMethodSignature, NSMutableArray
DYVal hook_or_fn_0x199c40(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12, r13, r14, r15, r16;
    DYVal r17, r18, r19, r20, r21, r22, r23, r24, r25, r26, r27, r28, r29, r30, r31, r32;
    DYVal r33, r34, r35, r36, r37, r38, r39, r40, r41, r42, r43, r44, r45, r46, r47, r48;
    DYVal r49, r50, r51, r52, r53, r54, r55, r56, r57, r58, r59, r60, r61, r62, r63, r64;
    DYVal r65, r66, r67, r68, r69, r70, r71;
    DYVal local_0x28, local_0x58, local_0x60, local_0xa0;
    DYVal stack_chk_guard, v1, v3, v30, v8;
    if (!g_data_0x88d4d0) goto label_0x19a298;
    r1 = DYMsg(objc_getClass("NSThread"), @selector(isMainThread));
    if (!r1) goto label_0x19a27c;
    r2 = DYMsg(objc_getClass("NSArray"), @selector(class));
    r3 = DYCallSDK(objc_opt_isKindOfClass, arg2, r2, arg2, v30);
    if (!(r3 & 1)) goto label_0x19a27c;
    r4 = DYMsg(arg2, @selector(count));
    if (!r4) goto label_0x19a27c;
    r5 = hook_or_fn_0x191df0(arg2, r2, arg2, v30);
    r6 = hook_or_fn_0x190d78(arg0, @"context", arg2, v30);
    r7 = hook_or_fn_0x190d78(r6, @"hostViewController", arg2, v30);
    r8 = DYMsg(objc_getClass("UIViewController"), @selector(class));
    r9 = DYCallSDK(objc_opt_isKindOfClass, r7, r8, arg2, v30);
    if (!(r9 & 1)) goto label_0x199d48;
    r10 = DYMsg(r7, @selector(isViewLoaded));
    if (!r10) goto label_0x199d50;
    r11 = DYMsg(r7, @selector(view));
    r12 = DYMsg(r11, @selector(window));
    goto label_0x199d54;

label_0x199d48: ;
    goto label_0x199d58;

label_0x199d50: ;
    r13 = DYMsg(r5, @selector(length));
    if (!r13) goto label_0x199f7c;
    if (!0) goto label_0x199f7c;
    r14 = hook_or_fn_0x190cc4(@"spark.enabled");
    if ((r14 & 1)) goto label_0x199d88;
    r15 = hook_or_fn_0x199b10(r5);
    if (!(r15 & 1)) goto label_0x199f7c;

label_0x199d88: ;
    if (!DYCallSDK(NSClassFromString, @"AWEIMMessageTabNaviPlusButtonModel")) goto label_0x199f7c;
    r16 = DYMsg(arg2, @selector(countByEnumeratingWithState:objects:count:), &local_0x60, &local_0xa0, 16);
    if (!r16) goto label_0x199e70;

label_0x199dd8: ;
    if ((*DYVal(v8)) == (*DYCallSDK(NSClassFromString, @"AWEIMMessageTabNaviPlusButtonModel"))) goto label_0x199de8;
    r17 = DYCallSDK(objc_enumerationMutation, arg2);

label_0x199de8: ;
    r18 = hook_or_fn_0x190d78(v8[0], @"title");
    r19 = DYMsg(objc_getClass("NSString"), @selector(class));
    r20 = DYCallSDK(objc_opt_isKindOfClass, r18, r19);
    if (!(r20 & 1)) goto label_0x199e54;
    r21 = DYMsg(r18, @selector(containsString:), @"火花");
    if (!r21) goto label_0x199e54;
    r22 = hook_or_fn_0x190d78(v8[0], @"image", @"火花");
    r23 = DYMsg(objc_getClass("UIImage"), @selector(class));
    r24 = DYCallSDK(objc_opt_isKindOfClass, r22, r23, @"火花");
    if ((r24 & 1)) goto label_0x199f88;
    if ((0 + 1) < r16) goto label_0x199ddc;
    r25 = DYMsg(arg2, @selector(countByEnumeratingWithState:objects:count:), &local_0x60, &local_0xa0, 16);
    if (r25) goto label_0x199dd8;
    r26 = DYMsg(objc_getClass("UIImage"), @selector(class));
    r27 = DYCallSDK(NSSelectorFromString, @"dux_iconNamed:size:color:", r23, &local_0x60, &local_0xa0);
    r28 = DYCallSDK(class_getClassMethod, r26, r27, &local_0x60, &local_0xa0);
    if (!r28) goto label_0x199fa8;
    r29 = DYCallSDK(method_getTypeEncoding, r28, r27, &local_0x60, &local_0xa0);
    r30 = DYMsg(objc_getClass("NSMethodSignature"), @selector(signatureWithObjCTypes:), r29);
    r31 = DYMsg(r30, @selector(methodReturnType));
    if ((*DYVal(r31)) != 64) goto label_0x199fa4;
    r32 = DYMsg(r30, @selector(numberOfArguments));
    if (r32 != 5) goto label_0x199fa4;
    r33 = DYMsg(r30, @selector(getArgumentTypeAtIndex:), 2);
    if ((*DYVal(r33)) != 64) goto label_0x199fa4;
    r34 = DYMsg(r30, @selector(getArgumentTypeAtIndex:), 3);
    r35 = DYCallSDK(strcmp, r34, "{CGSize=dd}", 3, &local_0xa0);
    if (r35) goto label_0x199fa4;
    r36 = DYMsg(r30, @selector(getArgumentTypeAtIndex:), 4);
    if ((*DYVal(r36)) != 64) goto label_0x199fa4;
    r37 = DYMsg(r26, r27, @"ic_fire_outlined_20");
    r38 = DYMsg(objc_getClass("UIImage"), @selector(class));
    r39 = DYCallSDK(objc_opt_isKindOfClass, r37, r38, @"ic_fire_outlined_20", @"TextReverse");
    if (!(r39 & 1)) goto label_0x199f6c;
    r40 = DYMsg(r37, @selector(imageWithRenderingMode:), 2);
    if (!(r39 & 1)) goto label_0x199fa8;
    goto label_0x199ffc;
    goto label_0x19a268;
    r41 = DYMsg(r37, @selector(imageWithRenderingMode:), 2);
    goto label_0x199ff4;

label_0x199fa8: ;
    r42 = DYMsg(objc_getClass("UIImageSymbolConfiguration"), @selector(configurationWithPointSize:weight:), 4, v3);
    r43 = DYMsg(objc_getClass("UIImage"), @selector(systemImageNamed:withConfiguration:), @"arrow.counterclockwise", r42);
    r44 = DYMsg(r43, @selector(imageWithRenderingMode:), 2);
    if (!r44) goto label_0x19a0f4;
    r45 = DYMsg(DYMsg(DYCallSDK(NSClassFromString, @"AWEIMMessageTabNaviPlusButtonModel"), @selector(alloc)), @selector(init));
    if (!r45) goto label_0x19a100;
    *&local_0x58 = /* weak */ 0;
    r46 = hook_or_fn_0x19a404(r45, @"setTitle:", @"恢复火花显示", r42);
    if (!r46) goto label_0x19a240;
    r47 = hook_or_fn_0x19a404(r45, @"setImage:", r44, r42);
    if (!r47) goto label_0x19a240;
    r48 = DYCallSDK(NSSelectorFromString, @"__buttonTitleColor", @"setImage:", r44, r42);
    r49 = DYCallSDK(object_getClass, arg0, @"setImage:", r44, r42);
    r50 = DYCallSDK(class_getInstanceMethod, r49, r48, r44, r42);
    r51 = hook_or_fn_0x199ba0(r50, 64, "", r42);
    if (!r51) goto label_0x19a10c;
    r52 = DYMsg(arg0, r48, "");
    r53 = DYMsg(objc_getClass("UIColor"), @selector(class));
    r54 = DYCallSDK(objc_opt_isKindOfClass, r52, r53, "", r42);
    goto label_0x19a110;
    goto label_0x19a264;
    goto label_0x19a260;

label_0x19a10c: ;
    r55 = hook_or_fn_0x19a404(r45, @"setTitleColor:", 0);
    if (!r55) goto label_0x19a23c;
    r56 = hook_or_fn_0x19a404(r45, @"setHandler:", &local_0x28);
    if (!r56) goto label_0x19a238;
    r57 = hook_or_fn_0x19a404(r45, @"setIdentifier:", @"dy778.spark.restore-display");
    if (!(r57 & 1)) goto label_0x19a240;
    r58 = DYCallSDK(objc_setAssociatedObject, r45, 0x88be0b, kCFBooleanTrue, 1);
    r59 = DYMsg(arg2, @selector(count));
    r60 = DYMsg(objc_getClass("NSMutableArray"), @selector(arrayWithCapacity:), (r59 + 1));
    r61 = DYMsg(arg2, @selector(countByEnumeratingWithState:objects:count:), &local_0x60, &local_0xa0, 16);
    if (!r61) goto label_0x19a21c;

label_0x19a1c8: ;
    if ((*DYVal(v8)) == @selector(iconOnlyMode)) goto label_0x19a1d8;
    r62 = DYCallSDK(objc_enumerationMutation, arg2);

label_0x19a1d8: ;
    r63 = DYCallSDK(objc_getAssociatedObject, v8[0], 0x88be0b);
    if (!(r63 == 0)) goto label_0x19a204;
    r64 = DYMsg(r60, @selector(addObject:), v8[0]);
    if ((0 + 1) < r61) goto label_0x19a1cc;
    r65 = DYMsg(arg2, @selector(countByEnumeratingWithState:objects:count:), &local_0x60, &local_0xa0, 16);
    if (r65) goto label_0x19a1c8;
    r66 = DYMsg(r60, @selector(addObject:), r45);
    r67 = DYMsg(r60, @selector(copy));
    goto label_0x19a248;

label_0x19a27c: ;
    r68 = (g_data_0x88d4d0)(arg0, arg1, arg2);
    if (stack_chk_guard != g_data_0x88d4d0) goto label_0x19a2b0;
    return arg0;

label_0x19a2b0: ;
    goto label_0x19a2c8;
    goto label_0x19a2c8;
    goto label_0x19a2c8;
    goto label_0x19a2c8;
    goto label_0x19a2e4;
    goto label_0x19a2e8;
    goto label_0x19a2e4;
    r69 = __Unwind_Resume(&local_0x58);

label_0x19a2e8: ;
    if (v1 != 1) goto label_0x19a2e0;
    r70 = DYCallSDK(objc_begin_catch, r69);
    r71 = DYCallSDK(objc_end_catch, r70);
    goto label_0x19a27c;

label_0x199d54: ;
label_0x199d58: ;
label_0x199ddc: ;
label_0x199e54: ;
label_0x199e70: ;
label_0x199f6c: ;
label_0x199f7c: ;
label_0x199f88: ;
label_0x199fa4: ;
label_0x199ff4: ;
label_0x199ffc: ;
label_0x19a0f4: ;
label_0x19a100: ;
label_0x19a110: ;
label_0x19a1cc: ;
label_0x19a204: ;
label_0x19a21c: ;
label_0x19a238: ;
label_0x19a23c: ;
label_0x19a240: ;
label_0x19a248: ;
label_0x19a260: ;
label_0x19a264: ;
label_0x19a268: ;
label_0x19a298: ;
label_0x19a2c8: ;
label_0x19a2e0: ;
label_0x19a2e4: ;
    return (DYVal)DYVal();
}

// [0x19a300..0x19a404] // Refs: NSThread
DYVal hook_or_fn_0x19a300(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11;
    r1 = DYMsg(objc_getClass("NSThread"), @selector(isMainThread));
    if (!r1) goto label_0x19a3d8;
    r2 = DYMsg(arg0[0x20], @selector(length));
    if (!r2) goto label_0x19a3d8;
    r3 = hook_or_fn_0x191df0(r2, arg1, arg2, arg3);
    r4 = DYMsg(arg0[0x20], @selector(isEqual:), r3);
    if (!(r4 & 1)) goto label_0x19a3d8;
    if (!*(arg0 + 0x28)) goto label_0x19a3e4;
    r5 = DYMsg(*(arg0 + 0x28), @selector(isViewLoaded));
    if (!r5) goto label_0x19a3e4;
    r6 = DYMsg(*(arg0 + 0x28), @selector(view));
    r7 = DYMsg(r6, @selector(window));
    if (!r7) goto label_0x19a3e4;
    r8 = hook_or_fn_0x199b10(arg0[0x20], arg1, r3, arg3);
    if (!(r8 & 1)) goto label_0x19a3f8;
    r9 = hook_or_fn_0x192fe4(*(arg0 + 0x28), @"恢复火花显示？", @"清除当前账号所有聊天的火花自定义，恢复抖音原始显示；不会更改真实火花或其他账号配置。", @"恢复显示");
    goto label_0x19a3e4;

label_0x19a3d8: ;
    r10 = hook_or_fn_0x192488(@"账号已切换，请重新打开菜单");
    return *(arg0 + 0x28);

label_0x19a3f8: ;
    r11 = hook_or_fn_0x194c48(arg0[0x20]);
    goto label_0x19a3e4;

label_0x19a3e4: ;
    return (DYVal)DYVal();
}

// [0x19a404..0x19a45c]
DYVal hook_or_fn_0x19a404(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5;
    r1 = DYCallSDK(NSSelectorFromString, arg1, arg1, arg2, arg3);
    r2 = DYCallSDK(object_getClass, arg0, arg1, arg2, arg3);
    r3 = DYCallSDK(class_getInstanceMethod, r2, r1, arg2, arg3);
    r4 = hook_or_fn_0x199ba0(r3, 118, "@", arg3);
    if (!r4) goto label_0x19a448;
    r5 = DYMsg(arg0, r1, arg2);
    return r4;

label_0x19a448: ;
    return (DYVal)DYVal();
}

// [0x19a45c..0x19a4c4]
DYVal hook_or_fn_0x19a45c(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3;
    r1 = hook_or_fn_0x191df0(arg0, arg1, arg2, arg3);
    r2 = DYMsg(arg0[0x20], @selector(isEqual:), r1);
    if (!(r2 & 1)) goto label_0x19a4a8;
    r3 = hook_or_fn_0x199b10(arg0[0x20], arg1, r1, arg3);
    if (!(r3 & 1)) goto label_0x19a4b4;
    return hook_or_fn_0x194c48(arg0[0x20], arg1, r1, arg3);

label_0x19a4a8: ;
    goto label_0x19a4bc;

label_0x19a4b4: ;

label_0x19a4bc: ;
    return hook_or_fn_0x192488();
}

// [0x19a4c4..0x19a600] // Refs: NSArray
DYVal hook_or_fn_0x19a4c4(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10;
    DYVal local_0x0, local_0x48;
    DYVal stack_chk_guard, v30, v8;
    r1 = hook_or_fn_0x19a600(arg0, @"level", v30, arg3);
    r2 = hook_or_fn_0x19a650(r1, @"level", v30, arg3);
    if (!r2) goto label_0x19a514;
    goto label_0x19a5e0;

label_0x19a514: ;
    r3 = hook_or_fn_0x19a600(arg1, @"flameInfosModelArray");
    r4 = DYMsg(objc_getClass("NSArray"), @selector(class));
    r5 = DYCallSDK(objc_opt_isKindOfClass, r3, r4);
    if (!(r5 & 1)) goto label_0x19a5b8;
    r6 = DYMsg(r3, @selector(countByEnumeratingWithState:objects:count:), &local_0x0, &local_0x48, 16);
    if (!r6) goto label_0x19a5d0;

label_0x19a560: ;
    if ((*DYVal(v8)) == @selector(iconOnlyMode)) goto label_0x19a574;
    r7 = DYCallSDK(objc_enumerationMutation, r3);
    r8 = hook_or_fn_0x19a600((*DYVal(v8))[0], @"level");
    r9 = hook_or_fn_0x19a650(r8, @"level");
    if ((r9 & 1)) goto label_0x19a5c4;
    if ((0 + 1) < r6) goto label_0x19a568;
    r10 = DYMsg(r3, @selector(countByEnumeratingWithState:objects:count:), &local_0x0, &local_0x48, 16);
    if (r10) goto label_0x19a560;
    goto label_0x19a5d8;

label_0x19a5b8: ;
    goto label_0x19a5dc;
    goto label_0x19a5d8;

label_0x19a5d0: ;
    if (stack_chk_guard != v8) goto label_0x19a5fc;
    return @"normal";

label_0x19a5fc: ;

label_0x19a568: ;
label_0x19a574: ;
label_0x19a5c4: ;
label_0x19a5d8: ;
label_0x19a5dc: ;
label_0x19a5e0: ;
    return (DYVal)DYVal();
}

// [0x19a600..0x19a650]
DYVal hook_or_fn_0x19a600(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3;
    r1 = DYMsg(arg0, @selector(valueForKey:), arg1);
    return r1;
    r2 = DYCallSDK(objc_begin_catch, r1, arg1, arg1, arg3);
    r3 = DYCallSDK(objc_end_catch, r2, arg1, arg1, arg3);
    goto label_0x19a62c;

label_0x19a62c: ;
    return (DYVal)DYVal();
}

// [0x19a650..0x19a6f4] // Refs: NSString
DYVal hook_or_fn_0x19a650(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6, r7;
    DYVal local_0x0, local_0x48;
    DYVal stack_chk_guard, v8;
    r1 = DYMsg(objc_getClass("NSString"), @selector(class));
    r2 = DYCallSDK(objc_opt_isKindOfClass, arg0, r1, arg2, arg3);
    if (!(r2 & 1)) goto label_0x19a6d4;
    r3 = DYMsg(arg0, @selector(length));
    if (!r3) goto label_0x19a6d4;
    r4 = DYMsg(@[@"disable", @"gray", @"recover_normal", @"to_recover", @"guide"], @selector(countByEnumeratingWithState:objects:count:), &local_0x0, &local_0x48, 16);
    if (!r4) goto label_0x19a6cc;

label_0x19a69c: ;
    if ((*DYVal(v8)) == @selector(iconOnlyMode)) goto label_0x19a6ac;
    r5 = DYCallSDK(objc_enumerationMutation, @[@"disable", @"gray", @"recover_normal", @"to_recover", @"guide"]);
    r6 = DYMsg(arg0, @selector(isEqual:), (*DYVal(v8))[0]);
    if ((r6 & 1)) goto label_0x19a6d4;
    if ((0 + 1) < r4) goto label_0x19a6a0;
    r7 = DYMsg(@[@"disable", @"gray", @"recover_normal", @"to_recover", @"guide"], @selector(countByEnumeratingWithState:objects:count:), &local_0x0, &local_0x48, 16);
    if (r7) goto label_0x19a69c;

label_0x19a6cc: ;
    goto label_0x19a6d8;

label_0x19a6d4: ;
    if (stack_chk_guard != v8) goto label_0x19a6f0;
    return 0;

label_0x19a6f0: ;

label_0x19a6a0: ;
label_0x19a6ac: ;
label_0x19a6d8: ;
    return (DYVal)DYVal();
}

// [0x19a6f4..0x19a9d0] // Refs: NSDictionary, NSNumber
DYVal hook_or_fn_0x19a6f4(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12, r13, r14, r15, r16;
    DYVal r17;
    DYVal local_0x10, local_0x50, local_0xd0;
    DYVal stack_chk_guard, v29, v30, v8;
    r1 = hook_or_fn_0x19a9d0(arg1, arg1, arg2, v30);
    if (!(r1 & 1)) goto label_0x19a83c;
    r2 = hook_or_fn_0x19ab10(arg0, @"AWEIMCodeGenStreakInfoModel", arg2, v30);
    if (!r2) goto label_0x19a848;
    r3 = DYMsg(arg1, @selector(objectForKey:), @"days");
    r4 = DYMsg(arg1, @selector(objectForKey:), @"lit");
    r5 = DYMsg(r4, @selector(boolValue));
    r6 = DYMsg(r3, @selector(stringValue));
    r7 = DYMsg(r3, @selector(stringValue));
    r8 = DYMsg(objc_getClass("NSNumber"), @selector(numberWithUnsignedInt:), ((r5 != 0) ? 1 : (1 + 1)));
    if (!r5) goto label_0x19a854;
    r9 = hook_or_fn_0x19a650(arg2, @"AWEIMCodeGenStreakInfoModel", ((r5 != 0) ? 1 : (1 + 1)), v30);
    goto label_0x19a85c;
    goto label_0x19a96c;
    goto label_0x19a968;

label_0x19a854: ;

label_0x19a85c: ;
    r10 = DYMsg(objc_getClass("NSDictionary"), @selector(dictionaryWithObjects:forKeys:count:), (v29 - 0xb8), &local_0xd0, 11);
    r11 = DYMsg(r10, @selector(countByEnumeratingWithState:objects:count:), &local_0x10, &local_0x50, 16);
    if (!r11) goto label_0x19a940;

label_0x19a8ec: ;
    if ((*DYVal(v8)) == @selector(iconOnlyMode)) goto label_0x19a8fc;
    r12 = DYCallSDK(objc_enumerationMutation, r10);

label_0x19a8fc: ;
    r13 = DYMsg(r10, @selector(objectForKey:), v8[0]);
    r14 = hook_or_fn_0x19abb8(r2, v8[0], r13);
    if (!(r14 & 1)) goto label_0x19a954;
    if ((0 + 1) < r11) goto label_0x19a8f0;
    r15 = DYMsg(r10, @selector(countByEnumeratingWithState:objects:count:), &local_0x10, &local_0x50, 16);
    if (r15) goto label_0x19a8ec;
    if (!arg0) goto label_0x19a98c;
    goto label_0x19a960;
    if (stack_chk_guard != v8) goto label_0x19a9cc;
    return arg0;

label_0x19a98c: ;
    r16 = hook_or_fn_0x19abb8(r2, @"start", @(9007199261256542));
    if (!r16) goto label_0x19a9c4;
    r17 = hook_or_fn_0x19abb8(r2, @"end", 0x8010c0);
    if (r17) goto label_0x19a948;

label_0x19a9c4: ;
    goto label_0x19a960;

label_0x19a9cc: ;

label_0x19a83c: ;
label_0x19a848: ;
label_0x19a8f0: ;
label_0x19a940: ;
label_0x19a948: ;
label_0x19a954: ;
label_0x19a960: ;
label_0x19a968: ;
label_0x19a96c: ;
    return (DYVal)DYVal();
}

// [0x19a9d0..0x19ab10] // Refs: NSDictionary, NSNumber
DYVal hook_or_fn_0x19a9d0(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10;
    DYVal v0, v10, w10, w12, w9;
    r1 = DYMsg(objc_getClass("NSDictionary"), @selector(class));
    r2 = DYCallSDK(objc_opt_isKindOfClass, arg0, r1, arg2, arg3);
    if (!(r2 & 1)) goto label_0x19aae0;
    r3 = DYMsg(arg0, @selector(objectForKey:), @"days");
    r4 = DYMsg(arg0, @selector(objectForKey:), @"lit");
    r5 = DYMsg(objc_getClass("NSNumber"), @selector(class));
    r6 = DYCallSDK(objc_opt_isKindOfClass, r4, r5, @"lit", arg3);
    if (!(r6 & 1)) goto label_0x19aae8;
    r7 = DYMsg(objc_getClass("NSNumber"), @selector(class));
    r8 = DYCallSDK(objc_opt_isKindOfClass, r3, r7, @"lit", arg3);
    if (!(r8 & 1)) goto label_0x19aae8;
    r9 = DYMsg(r3, @selector(stringValue));
    r10 = DYMsg(r9, @selector(UTF8String));
    if (!r10) goto label_0x19aaf0;
    if (!(*DYVal(r10))) goto label_0x19aaf0;
    if (!(*DYVal(r10))) goto label_0x19aac8;

label_0x19aa8c: ;
    if (w10 == 6) goto label_0x19aaf0;
    if (w9 < 48) goto label_0x19aaf0;
    if (w9 > 57) goto label_0x19aaf4;
    if (w12 > 0x270) goto label_0x19aaf4;
    if (v0[v10]) goto label_0x19aa8c;

label_0x19aac8: ;
    goto label_0x19aaf4;

label_0x19aae0: ;
    goto label_0x19ab00;

label_0x19aae8: ;
    goto label_0x19aaf8;

label_0x19aaf0: ;
    return 0;

label_0x19aaf4: ;
label_0x19aaf8: ;
label_0x19ab00: ;
    return (DYVal)DYVal();
}

// [0x19ab10..0x19abb8] // Refs: arg1
DYVal hook_or_fn_0x19ab10(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8;
    DYVal w1;
    if (!DYCallSDK(NSClassFromString, arg1)) goto label_0x19aba0;
    if (!arg0) goto label_0x19ab6c;
    r1 = DYCallSDK(objc_opt_isKindOfClass, arg0, DYCallSDK(NSClassFromString, arg1), arg2, arg3);
    if (!(r1 & 1)) goto label_0x19ab9c;
    r2 = DYCallSDK(objc_opt_respondsToSelector, arg0, @selector(copyWithZone:), arg2, arg3);
    if (!(r2 & 1)) goto label_0x19ab9c;
    r3 = DYMsg(arg0, @selector(copy));
    if (r3 == arg0) goto label_0x19ab78;
    r4 = DYCallSDK(objc_opt_isKindOfClass, r3, DYCallSDK(NSClassFromString, arg1), arg2, arg3);
    goto label_0x19ab7c;
    r5 = DYMsg(((r3 != arg0) ? DYVal(r3 ) : DYVal(0)), @selector(new));
    goto label_0x19aba0;

label_0x19ab78: ;
    goto label_0x19aba0;
    goto label_0x19ab8c;

label_0x19ab8c: ;
    if (w1 != 1) goto label_0x19abb4;
    r6 = DYCallSDK(objc_begin_catch);
    r7 = DYCallSDK(objc_end_catch, r6);

label_0x19ab9c: ;
    return 0;

label_0x19abb4: ;
    r8 = __Unwind_Resume();

label_0x19ab6c: ;
label_0x19ab7c: ;
label_0x19aba0: ;
    return (DYVal)DYVal();
}

// [0x19abb8..0x19ac88] // Refs: NSString
DYVal hook_or_fn_0x19abb8(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10;
    DYVal v30;
    r1 = DYMsg(arg1, @selector(substringToIndex:), 1);
    r2 = DYMsg(r1, @selector(uppercaseString));
    r3 = DYMsg(arg1, @selector(substringFromIndex:), 1);
    r4 = DYMsg(objc_getClass("NSString"), @selector(stringWithFormat:), @"set%@%@:");
    r5 = DYCallSDK(NSSelectorFromString, r4, arg1, @"set%@%@:", v30);
    r6 = DYCallSDK(objc_opt_respondsToSelector, arg0, r5, @"set%@%@:", v30);
    if (!(r6 & 1)) goto label_0x19ac64;
    r7 = DYMsg(arg0, @selector(setValue:forKey:), arg2, arg1);
    goto label_0x19ac68;
    if (r5 != 1) goto label_0x19ac84;
    r8 = DYCallSDK(objc_begin_catch, r7, r5, arg2, arg1);
    r9 = DYCallSDK(objc_end_catch, r8, r5, arg2, arg1);

label_0x19ac64: ;
    return 0;

label_0x19ac84: ;
    r10 = __Unwind_Resume();

label_0x19ac68: ;
    return (DYVal)DYVal();
}

// [0x19ac88..0x19b0b8] // Refs: NSDictionary, NSNumber, NSString
DYVal hook_or_fn_0x19ac88(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12, r13, r14, r15, r16;
    DYVal r17, r18, r19, r20, r21, r22, r23, r24, r25, r26, r27, r28, r29, r30, r31, r32;
    DYVal r33, r34, r35, r36, r37, r38, r39, r40, r41, r42, r43, r44, r45, r46, r47, r48;
    DYVal r49;
    DYVal local_0x40, local_0x80, local_0xc0;
    DYVal stack_chk_guard, v0, v29, v30, v8;
    r1 = DYMsg(objc_getClass("NSDictionary"), @selector(class));
    r2 = DYCallSDK(objc_opt_isKindOfClass, arg0, r1, arg2, v30);
    if (!(r2 & 1)) goto label_0x19b06c;
    r3 = DYMsg(objc_getClass("NSDictionary"), @selector(class));
    r4 = DYCallSDK(objc_opt_isKindOfClass, arg1, r3, arg2, v30);
    if (!(r4 & 1)) goto label_0x19b06c;
    r5 = DYMsg(arg2, @selector(countByEnumeratingWithState:objects:count:), &local_0x40, &local_0xc0, 16);
    if (!r5) goto label_0x19b078;

label_0x19acfc: ;

label_0x19ad00: ;
    if ((*DYVal(v8)) == (*stack_chk_guard)) goto label_0x19ad10;
    r6 = DYCallSDK(objc_enumerationMutation, arg2);

label_0x19ad10: ;
    r7 = DYMsg(arg0, @selector(objectForKey:), v8[0]);
    r8 = DYMsg(arg1, @selector(objectForKey:), v8[0]);
    r9 = DYMsg(v8[0], @selector(isEqual:), @"flame");
    if (!r9) goto label_0x19aec4;
    r10 = DYMsg(objc_getClass("NSDictionary"), @selector(class));
    r11 = DYCallSDK(objc_opt_isKindOfClass, r7, r10, @"flame");
    if (!(r11 & 1)) goto label_0x19aea8;
    r12 = DYMsg(objc_getClass("NSDictionary"), @selector(class));
    r13 = DYCallSDK(objc_opt_isKindOfClass, r8, r12, @"flame");
    if (!(r13 & 1)) goto label_0x19aea8;
    r14 = DYMsg(r8, @selector(objectForKey:), @"state");
    r15 = DYMsg(objc_getClass("NSNumber"), @selector(class));
    r16 = DYCallSDK(objc_opt_isKindOfClass, r14, r15, @"state");
    if (!(r16 & 1)) goto label_0x19aea4;
    r17 = DYMsg(r8, @selector(objectForKey:), @"consecutive_days");
    r18 = DYMsg(objc_getClass("NSNumber"), @selector(class));
    r19 = DYCallSDK(objc_opt_isKindOfClass, r17, r18, @"consecutive_days");
    if (!(r19 & 1)) goto label_0x19aea8;
    r20 = DYMsg(@[@"state", @"consecutive_days", @"relight_days"], @selector(countByEnumeratingWithState:objects:count:), &local_0x80, (v29 - 0xe0), 16);
    if (!r20) goto label_0x19b030;

label_0x19adf8: ;

label_0x19adfc: ;
    if ((*DYVal(v8)) == @selector(iconOnlyMode)) goto label_0x19ae14;
    r21 = DYCallSDK(objc_enumerationMutation, @[@"state", @"consecutive_days", @"relight_days"]);

label_0x19ae14: ;
    r22 = DYMsg(r7, @selector(objectForKey:), v8[0]);
    r23 = DYMsg(r8, @selector(objectForKey:), v8[0]);
    if (!v8) goto label_0x19ae78;
    r24 = DYMsg(r22, @selector(isEqual:), r23);
    if ((r24 & 1)) goto label_0x19ae78;
    if (0) goto label_0x19ae64;
    r25 = DYMsg(r7, @selector(mutableCopy));

label_0x19ae64: ;
    if (!r23) goto label_0x19ae74;
    r26 = DYMsg(r25, @selector(setObject:forKey:), r23, v8[0]);
    goto label_0x19ae78;
    r27 = DYMsg(r26, @selector(removeObjectForKey:), v8[0]);
    if ((0 + 1) < r20) goto label_0x19adfc;
    r28 = DYMsg(@[@"state", @"consecutive_days", @"relight_days"], @selector(countByEnumeratingWithState:objects:count:), &local_0x80, (v29 - 0xe0), 16);
    if (r28) goto label_0x19adf8;
    goto label_0x19b034;

label_0x19aec4: ;
    r29 = DYMsg(v8[0], @selector(isEqual:), @"a:pet_elf_parenting");
    if (!r29) goto label_0x19af00;
    r30 = DYMsg(r28[0xc18], @selector(class));
    r31 = DYCallSDK(objc_opt_isKindOfClass, r7, r30, @"a:pet_elf_parenting");
    if (!(r31 & 1)) goto label_0x19af3c;
    r32 = DYMsg(r7, @selector(objectForKey:), @"color");
    goto label_0x19af40;

label_0x19af00: ;
    if (!r7) goto label_0x19af30;

label_0x19af08: ;
    r33 = DYMsg(r7, @selector(isEqual:), r7);
    if ((r33 & 1)) goto label_0x19af30;
    if (r33) goto label_0x19af20;
    r34 = DYMsg((0 + 1), @selector(mutableCopy));

label_0x19af20: ;
    if (!r7) goto label_0x19afac;
    r35 = DYMsg(v0, @selector(setObject:forKey:), r7, v8[0]);

label_0x19af30: ;

label_0x19af34: ;
    goto label_0x19af98;

label_0x19af3c: ;
    r36 = DYMsg(objc_getClass("NSDictionary"), @selector(class));
    r37 = DYCallSDK(objc_opt_isKindOfClass, r7, r36);
    if (!(r37 & 1)) goto label_0x19af90;
    r38 = DYMsg(objc_getClass("NSDictionary"), @selector(class));
    r39 = DYCallSDK(objc_opt_isKindOfClass, r7, r38);
    if (!(r39 & 1)) goto label_0x19af90;
    if (!0) goto label_0x19af68;
    r40 = DYMsg(objc_getClass("NSString"), @selector(class));
    r41 = DYCallSDK(objc_opt_isKindOfClass, 0, r40);
    if (!(r41 & 1)) goto label_0x19af90;

label_0x19af68: ;
    r42 = DYMsg(r7, @selector(objectForKey:), @"color");
    r43 = DYMsg(r42, @selector(isEqual:), 0);
    if (!r43) goto label_0x19afb8;
    if ((0 + 1) < r5) goto label_0x19ad00;
    goto label_0x19b058;
    r44 = DYMsg(r7, @selector(removeObjectForKey:), r42);
    goto label_0x19af34;

label_0x19afb8: ;
    if (!0) goto label_0x19afc8;
    goto label_0x19aff4;

label_0x19afc8: ;
    r45 = DYMsg(r7, @selector(objectForKey:), @"color");
    if (!r45) goto label_0x19af90;
    r46 = DYMsg(r7, @selector(mutableCopy));
    if (!0) goto label_0x19b014;
    r47 = DYMsg(r46, @selector(setObject:forKey:), 0, @"color");
    goto label_0x19b01c;
    r48 = DYMsg(r47, @selector(removeObjectForKey:), @"color");
    if (r7) goto label_0x19af08;
    goto label_0x19af30;

label_0x19b030: ;

label_0x19b034: ;
    goto label_0x19aeb0;
    r49 = DYMsg(r22, @selector(countByEnumeratingWithState:objects:count:), &local_0x40, &local_0xc0, 16);
    if (r49) goto label_0x19acfc;
    goto label_0x19b07c;
    goto label_0x19b094;

label_0x19b078: ;
    if (stack_chk_guard != v8) goto label_0x19b0b4;
    return ((0 == 0) ? (0 + 1) : 0);

label_0x19b0b4: ;

label_0x19ae74: ;
label_0x19ae78: ;
label_0x19aea4: ;
label_0x19aea8: ;
label_0x19aeb0: ;
label_0x19af40: ;
label_0x19af90: ;
label_0x19af98: ;
label_0x19afac: ;
label_0x19aff4: ;
label_0x19b014: ;
label_0x19b01c: ;
label_0x19b058: ;
label_0x19b06c: ;
label_0x19b07c: ;
label_0x19b094: ;
    return (DYVal)DYVal();
}

// [0x19b0b8..0x19b510] // Refs: NSCharacterSet, NSDictionary, NSNumber, NSString
DYVal hook_or_fn_0x19b0b8(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12, r13, r14, r15, r16;
    DYVal r17, r18, r19, r20, r21, r22, r23, r24, r25, r26, r27, r28, r29, r30, r31, r32;
    DYVal r33, r34, r35, r36, r37, r38, r39, r40, r41, r42, r43, r44, r45, r46, r47, r48;
    DYVal local_0x40, local_0x80;
    DYVal stack_chk_guard, v30, v8;
    r1 = DYMsg(objc_getClass("NSDictionary"), @selector(class));
    r2 = DYCallSDK(objc_opt_isKindOfClass, arg0, r1, arg2, v30);
    if (!(r2 & 1)) goto label_0x19b25c;
    r3 = hook_or_fn_0x19ac88(arg0, arg1, @[@"a:consecutive_chat_data", @"streak_status", @"a:pet_elf_parenting"], v30);
    r4 = DYMsg(arg0, @selector(objectForKey:), @"biz_ext");
    r5 = hook_or_fn_0x19ac88(r4, arg1, @[@"a:consecutive_chat_data", @"streak_status", @"a:pet_elf_parenting"], v30);
    if (r5 == r4) goto label_0x19b160;
    r6 = DYMsg(r3, @selector(mutableCopy));
    r7 = DYMsg(r6, @selector(setObject:forKey:), r5, @"biz_ext");

label_0x19b160: ;
    r8 = DYMsg(arg0, @selector(objectForKey:), @"conversation_info");
    r9 = DYMsg(objc_getClass("NSDictionary"), @selector(class));
    r10 = DYCallSDK(objc_opt_isKindOfClass, r8, r9, @"conversation_info");
    if (!(r10 & 1)) goto label_0x19b330;
    r11 = DYMsg(r8, @selector(objectForKey:), @"conversation_core_ext");
    r12 = hook_or_fn_0x19ac88(r11, arg1, @[@"a:consecutive_chat_data"]);
    r13 = DYMsg(objc_getClass("NSDictionary"), @selector(class));
    r14 = DYCallSDK(objc_opt_isKindOfClass, r12, r13, @[@"a:consecutive_chat_data"]);
    if (!(r14 & 1)) goto label_0x19b2bc;
    r15 = DYMsg(r12, @selector(objectForKey:), @"a:consecutive_chat");
    r16 = DYMsg(objc_getClass("NSString"), @selector(class));
    r17 = DYCallSDK(objc_opt_isKindOfClass, r15, r16, @"a:consecutive_chat");
    if (!(r17 & 1)) goto label_0x19b268;
    r18 = DYMsg(objc_getClass("NSNumber"), @selector(class));
    r19 = DYCallSDK(objc_opt_isKindOfClass, arg2, r18, @"a:consecutive_chat");
    if (!(r19 & 1)) goto label_0x19b268;
    r20 = DYMsg(arg2, @selector(longLongValue));
    if (((r20 >> 63) & 1)) goto label_0x19b268;
    r21 = DYMsg(r15, @selector(componentsSeparatedByString:), @"|");
    r22 = DYMsg(r21, @selector(mutableCopy));
    r23 = DYMsg(r22, @selector(count));
    if (!r23) goto label_0x19b250;
    r24 = DYMsg(r22, @selector(count));
    if (r24 < 4) goto label_0x19b35c;
    goto label_0x19b504;
    goto label_0x19b33c;
    if (r15 == r15) goto label_0x19b2b0;
    r25 = DYMsg(r15, @selector(isEqual:), r15);
    if ((r25 & 1)) goto label_0x19b2b0;
    r26 = DYMsg(r12, @selector(mutableCopy));
    r27 = DYMsg(r26, @selector(setObject:forKey:), r15, @"a:consecutive_chat");

label_0x19b2bc: ;
    if (r26 == r11) goto label_0x19b328;
    r28 = DYMsg(r8, @selector(mutableCopy));
    r29 = DYMsg(r28, @selector(setObject:forKey:), r26, @"conversation_core_ext");
    r30 = DYMsg(arg0, @selector(mutableCopy));
    r31 = DYMsg(r30, @selector(setObject:forKey:), r28, @"conversation_info");
    if (stack_chk_guard != v8) goto label_0x19b50c;
    return r30;
    r32 = DYMsg(r11, @selector(objectAtIndex:), 0);
    r33 = DYMsg(r32, @selector(componentsSeparatedByString:), @":");
    r34 = DYMsg(r33, @selector(mutableCopy));
    r35 = DYMsg(r34, @selector(count));
    if (r35 == 3) goto label_0x19b3b4;
    r36 = DYMsg(r34, @selector(count));
    if (r36 != 5) goto label_0x19b4f8;

label_0x19b3b4: ;
    r37 = DYMsg(objc_getClass("NSCharacterSet"), @selector(characterSetWithCharactersInString:), @"0123456789");
    r38 = DYMsg(r37, @selector(invertedSet));
    r39 = DYMsg(r34, @selector(countByEnumeratingWithState:objects:count:), &local_0x40, &local_0x80, 16);
    if (!r39) goto label_0x19b46c;

label_0x19b40c: ;

label_0x19b410: ;
    if ((*DYVal(v8)) == @selector(iconOnlyMode)) goto label_0x19b420;
    r40 = DYCallSDK(objc_enumerationMutation, r34);

label_0x19b420: ;
    r41 = DYMsg(v8[0], @selector(length));
    if (!r41) goto label_0x19b4e0;
    r42 = DYMsg(v8[0], @selector(rangeOfCharacterFromSet:), r38);
    if (r42 != 9223372036854775807) goto label_0x19b4e0;
    if ((0 + 1) < r39) goto label_0x19b410;
    r43 = DYMsg(r34, @selector(countByEnumeratingWithState:objects:count:), &local_0x40, &local_0x80, 16);
    if (r43) goto label_0x19b40c;
    r44 = DYMsg(arg2, @selector(stringValue));
    r45 = DYMsg(r34, @selector(replaceObjectAtIndex:withObject:), 0, r44);
    r46 = DYMsg(r34, @selector(componentsJoinedByString:), @":");
    r47 = DYMsg(r22, @selector(replaceObjectAtIndex:withObject:), 0, r46);
    r48 = DYMsg(r22, @selector(componentsJoinedByString:), @"|");
    goto label_0x19b4f0;

label_0x19b4e0: ;
    goto label_0x19b500;
    goto label_0x19b270;

label_0x19b50c: ;

label_0x19b250: ;
label_0x19b25c: ;
label_0x19b268: ;
label_0x19b270: ;
label_0x19b2b0: ;
label_0x19b328: ;
label_0x19b330: ;
label_0x19b33c: ;
label_0x19b35c: ;
label_0x19b46c: ;
label_0x19b4f0: ;
label_0x19b4f8: ;
label_0x19b500: ;
label_0x19b504: ;
    return (DYVal)DYVal();
}

#pragma mark - @implementation DAISparkFriend

@implementation DAISparkFriend

// [0x19b510..0x19b67c]
- (id)displayTitle {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12, r13, r14, r15, r16;
    DYVal r17;
    r1 = DYMsg(self, @selector(remarkName));
    r2 = DYMsg(r1, @selector(length));
    if (!r2) goto label_0x19b5e0;
    r3 = DYMsg(self, @selector(nickname));
    r4 = DYMsg(r3, @selector(length));
    if (!r4) goto label_0x19b5dc;
    r5 = DYMsg(self, @selector(remarkName));
    r6 = DYMsg(self, @selector(nickname));
    r7 = DYMsg(r5, @selector(isEqualToString:), r6);
    if ((r7 & 1)) goto label_0x19b5e4;
    r8 = DYMsg(self, @selector(remarkName));
    r9 = DYMsg(self, @selector(nickname));
    r10 = DYMsg(objc_getClass("NSString"), @selector(stringWithFormat:), @"%@（%@）");
    goto label_0x19b66c;

label_0x19b5e4: ;
    r11 = DYMsg(r10, @selector(remarkName));
    r12 = DYMsg(r11, @selector(length));
    if (!r12) goto label_0x19b618;
    r13 = DYMsg(r10, @selector(remarkName));
    goto label_0x19b670;

label_0x19b618: ;
    r14 = DYMsg(r13, @selector(nickname));
    r15 = DYMsg(r14, @selector(length));
    if (!r15) goto label_0x19b648;
    r16 = DYMsg(r13, @selector(nickname));
    goto label_0x19b668;

label_0x19b648: ;
    r17 = DYMsg(r16, @selector(uid));

label_0x19b668: ;

label_0x19b66c: ;

label_0x19b670: ;
    return ((r17 == 0) ? DYVal(@"" ) : DYVal(r17));

label_0x19b5dc: ;
label_0x19b5e0: ;
    return (id)DYVal();
}

// [0x19b67c..0x19b7e4]
- (id)toDictionary {
    DYVal r1, r2, r3, r4, r5, r6, r7;
    DYVal local_0x38, local_0x8;
    DYVal stack_chk_guard;
    r1 = DYMsg(self, @selector(uid));
    r2 = DYMsg(self, @selector(secUid));
    r3 = DYMsg(self, @selector(nickname));
    r4 = DYMsg(self, @selector(remarkName));
    r5 = DYMsg(self, @selector(uniqueId));
    r6 = DYMsg(self, @selector(avatarURL));
    r7 = DYMsg(objc_getClass("NSDictionary"), @selector(dictionaryWithObjects:forKeys:count:), &local_0x38, &local_0x8, 6);
    if (stack_chk_guard != @selector(iconOnlyMode)) goto label_0x19b7e0;
    return r7;

label_0x19b7e0: ;
    return (id)DYVal();
}

// [0x19b7e4..0x19b7e8]
- (id)uid {
    return self->_uid;
}

// [0x19b7e8..0x19b7ec]
- (void)setUid:(id)uid {
    self->_uid = uid;
    return;
}

// [0x19b7ec..0x19b7f0]
- (id)secUid {
    return self->_secUid;
}

// [0x19b7f0..0x19b7f4]
- (void)setSecUid:(id)secUid {
    self->_secUid = secUid;
    return;
}

// [0x19b7f4..0x19b7f8]
- (id)nickname {
    return self->_nickname;
}

// [0x19b7f8..0x19b7fc]
- (void)setNickname:(id)nickname {
    self->_nickname = nickname;
    return;
}

// [0x19b7fc..0x19b800]
- (id)remarkName {
    return self->_remarkName;
}

// [0x19b800..0x19b804]
- (void)setRemarkName:(id)remarkName {
    self->_remarkName = remarkName;
    return;
}

// [0x19b804..0x19b808]
- (id)uniqueId {
    return self->_uniqueId;
}

// [0x19b808..0x19b80c]
- (void)setUniqueId:(id)uniqueId {
    self->_uniqueId = uniqueId;
    return;
}

// [0x19b80c..0x19b810]
- (id)avatarURL {
    return self->_avatarURL;
}

// [0x19b810..0x19b814]
- (void)setAvatarURL:(id)avatarURL {
    self->_avatarURL = avatarURL;
    return;
}

// [0x19b814..0x19b818]
- (BOOL)selected {
    return self->_selected;
}

// [0x19b818..0x19b81c]
- (void)setSelected:(BOOL)selected {
    self->_selected = selected;
    return;
}


// [0x19b848..0x19baf4]
+ (id)fromDictionary:(id)fromDictionary {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12, r13, r14, r15, r16;
    DYVal r17, r18, r19, r20, r21, r22, r23, r24, r25, r26, r27, r28, r29, r30, r31, r32;
    DYVal r33, r34, r35, r36, r37;
    r1 = DYMsg(objc_getClass("NSDictionary"), @selector(class));
    r2 = DYCallSDK(objc_opt_isKindOfClass, fromDictionary, r1, fromDictionary);
    if (!(r2 & 1)) goto label_0x19b8ac;
    r3 = DYMsg(fromDictionary, @selector(objectForKeyedSubscript:), @"uid");
    r4 = DYMsg(objc_getClass("NSString"), @selector(class));
    r5 = DYCallSDK(objc_opt_isKindOfClass, r3, r4, @"uid");
    if (!(r5 & 1)) goto label_0x19b8b4;
    r6 = DYMsg(fromDictionary, @selector(objectForKeyedSubscript:), @"uid");
    goto label_0x19b8b8;

label_0x19b8ac: ;
    goto label_0x19bae4;
    r7 = DYMsg(@"", @selector(length));
    if (!r7) goto label_0x19b918;
    r8 = DYMsg(DYMsg(objc_getClass("DAISparkFriend"), @selector(alloc)), @selector(init));
    r9 = DYMsg(r8, @selector(setUid:), @"");
    r10 = DYMsg(fromDictionary, @selector(objectForKeyedSubscript:), @"secUid");
    r11 = DYMsg(objc_getClass("NSString"), @selector(class));
    r12 = DYCallSDK(objc_opt_isKindOfClass, r10, r11, @"secUid");
    if (!(r12 & 1)) goto label_0x19b920;
    r13 = DYMsg(fromDictionary, @selector(objectForKeyedSubscript:), @"secUid");
    goto label_0x19b924;

label_0x19b918: ;
    goto label_0x19bae0;
    r14 = DYMsg(0, @selector(setSecUid:), @"");
    if (!(r12 & 1)) goto label_0x19b934;
    r15 = DYMsg(fromDictionary, @selector(objectForKeyedSubscript:), @"nickname");
    r16 = DYMsg(objc_getClass("NSString"), @selector(class));
    r17 = DYCallSDK(objc_opt_isKindOfClass, r15, r16, @"nickname");
    if (!(r17 & 1)) goto label_0x19b98c;
    r18 = DYMsg(fromDictionary, @selector(objectForKeyedSubscript:), @"nickname");
    r19 = DYMsg(r18, @selector(length));
    if (!r19) goto label_0x19b994;
    r20 = DYMsg(fromDictionary, @selector(objectForKeyedSubscript:), @"nickname");
    goto label_0x19b99c;

label_0x19b98c: ;
    goto label_0x19b998;

label_0x19b994: ;

label_0x19b998: ;
    r21 = DYMsg(0, @selector(setNickname:), @"");
    if (!0) goto label_0x19b9ac;

label_0x19b9ac: ;
    if (!(r17 & 1)) goto label_0x19b9b4;
    r22 = DYMsg(fromDictionary, @selector(objectForKeyedSubscript:), @"remarkName");
    r23 = DYMsg(objc_getClass("NSString"), @selector(class));
    r24 = DYCallSDK(objc_opt_isKindOfClass, r22, r23, @"remarkName");
    if (!(r24 & 1)) goto label_0x19ba00;
    r25 = DYMsg(fromDictionary, @selector(objectForKeyedSubscript:), @"remarkName");
    goto label_0x19ba04;
    r26 = DYMsg(0, @selector(setRemarkName:), @"");
    if (!(r24 & 1)) goto label_0x19ba14;
    r27 = DYMsg(fromDictionary, @selector(objectForKeyedSubscript:), @"uniqueId");
    r28 = DYMsg(objc_getClass("NSString"), @selector(class));
    r29 = DYCallSDK(objc_opt_isKindOfClass, r27, r28, @"uniqueId");
    if (!(r29 & 1)) goto label_0x19ba60;
    r30 = DYMsg(fromDictionary, @selector(objectForKeyedSubscript:), @"uniqueId");
    goto label_0x19ba64;
    r31 = DYMsg(0, @selector(setUniqueId:), @"");
    if (!(r29 & 1)) goto label_0x19ba74;
    r32 = DYMsg(fromDictionary, @selector(objectForKeyedSubscript:), @"avatarURL");
    r33 = DYMsg(objc_getClass("NSString"), @selector(class));
    r34 = DYCallSDK(objc_opt_isKindOfClass, r32, r33, @"avatarURL");
    if (!(r34 & 1)) goto label_0x19bac0;
    r35 = DYMsg(fromDictionary, @selector(objectForKeyedSubscript:), @"avatarURL");
    goto label_0x19bac4;
    r36 = DYMsg(0, @selector(setAvatarURL:), @"");
    if (!(r34 & 1)) goto label_0x19bad4;
    r37 = DYMsg(0, @selector(setSelected:), 1);
    return 0;

label_0x19b8b4: ;
label_0x19b8b8: ;
label_0x19b920: ;
label_0x19b924: ;
label_0x19b934: ;
label_0x19b99c: ;
label_0x19b9b4: ;
label_0x19ba00: ;
label_0x19ba04: ;
label_0x19ba14: ;
label_0x19ba60: ;
label_0x19ba64: ;
label_0x19ba74: ;
label_0x19bac0: ;
label_0x19bac4: ;
label_0x19bad4: ;
label_0x19bae0: ;
label_0x19bae4: ;
    return (id)DYVal();
}

@end
