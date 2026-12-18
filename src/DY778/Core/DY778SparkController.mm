// ============================================================================
//  DY778SparkController.mm
//  Subsystem : DY778 / Core
//  Hierarchy : DY778SparkController : UITableViewController
//  Layout    : Binary Class @ 0x8830e0 | Instance Size: 32 bytes
//  Members   : 3 ivars, 3 properties, 22 methods, 46 helper/hook funcs
//  Pref Keys : DYInsSparkPreferencesChangedNotification
//  Class Refs: AWEIMMessageTabPlusButtonComponent, AWEIMStreakHunterBizDataInjector, BDXLynxView, DAIInsDialogAction, DAITheme, DY778SparkPanelBinding, HunterContainerViewModel, IESIMConversationUtility (+32 more)
// ============================================================================

#import "DYinsHeaders.h"
#import "HostAppHeaders.h"

#pragma mark - Associated Static Helpers, Block Callbacks & Hook Replacements

// [0x194390..0x19443c]
DYVal hook_or_fn_0x194390(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9;
    DYVal v0;
    r1 = DYMsg(arg0[0x20], @selector(validAccount));
    if (!r1) goto label_0x19441c;
    r2 = DYMsg(arg0[0x20], @selector(conversation));
    r3 = DYMsg(r2, @selector(length));
    r4 = DYMsg(arg0[0x20], @selector(account));
    if (!r3) goto label_0x194424;
    r5 = DYMsg(arg0[0x20], @selector(conversation));
    r6 = hook_or_fn_0x1947dc(r4, r5, 0, arg3);
    r7 = hook_or_fn_0x194938(r4, r5, 0, arg3);
    r8 = DYMsg(arg0[0x20], @selector(refresh));
    return hook_or_fn_0x192488(@"已恢复此聊天的火花显示", r5, 0, arg3);

label_0x19441c: ;
    return v0;

label_0x194424: ;
    r9 = hook_or_fn_0x194c48(r4);
    return DYMsg(arg0[0x20], @selector(refresh));
}

// [0x19443c..0x1944fc]
DYVal hook_or_fn_0x19443c(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6, r7;
    DYVal v0;
    if (!*(arg0 + 0x20)) goto label_0x1944f4;
    r1 = DYMsg(*(arg0 + 0x20), @selector(validAccount));
    if (!r1) goto label_0x1944f4;
    r2 = DYMsg(*(arg0 + 0x20), @selector(editableOptions));
    r3 = DYMsg(r2, @selector(setObject:forKeyedSubscript:), kCFBooleanTrue, @"lit");
    r4 = DYMsg(*(arg0 + 0x20), @selector(account));
    r5 = DYMsg(*(arg0 + 0x20), @selector(conversation));
    r6 = hook_or_fn_0x1947dc(r4, r5, r2, @"lit");
    r7 = hook_or_fn_0x192488(@"已设为点亮状态", r5, r2, @"lit");
    return r2;

label_0x1944f4: ;
    return v0;
}

// [0x1944fc..0x1945bc]
DYVal hook_or_fn_0x1944fc(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6, r7;
    DYVal v0;
    if (!*(arg0 + 0x20)) goto label_0x1945b4;
    r1 = DYMsg(*(arg0 + 0x20), @selector(validAccount));
    if (!r1) goto label_0x1945b4;
    r2 = DYMsg(*(arg0 + 0x20), @selector(editableOptions));
    r3 = DYMsg(r2, @selector(setObject:forKeyedSubscript:), kCFBooleanFalse, @"lit");
    r4 = DYMsg(*(arg0 + 0x20), @selector(account));
    r5 = DYMsg(*(arg0 + 0x20), @selector(conversation));
    r6 = hook_or_fn_0x1947dc(r4, r5, r2, @"lit");
    r7 = hook_or_fn_0x192488(@"已设为熄灭状态", r5, r2, @"lit");
    return r2;

label_0x1945b4: ;
    return v0;
}

// [0x1945bc..0x194628]
DYVal hook_or_fn_0x1945bc(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5;
    r1 = DYMsg(arg1, @selector(setKeyboardType:), 4);
    r2 = DYMsg(arg0[0x20], @selector(editableOptions));
    r3 = DYMsg(r2, @selector(objectForKeyedSubscript:), @"days");
    r4 = DYMsg(r3, @selector(stringValue));
    r5 = DYMsg(arg1, @selector(setText:), r4);
    return r2;
}

// [0x194628..0x194758] // Refs: NSNumber, NSString
DYVal hook_or_fn_0x194628(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12, r13, r14, r15;
    DYVal local_0xc;
    DYVal v0;
    r1 = DYMsg(arg0[0x20], @selector(validAccount));
    if (!r1) goto label_0x194750;
    r2 = DYMsg(arg0[0x28], @selector(textFields));
    r3 = DYMsg(r2, @selector(firstObject));
    r4 = DYMsg(r3, @selector(text));
    r5 = DYMsg(r4, @selector(UTF8String));
    r6 = hook_or_fn_0x194758(r5, &local_0xc, arg2, arg3);
    if (!(r6 & 1)) goto label_0x194744;
    r7 = DYMsg(arg0[0x20], @selector(editableOptions));
    r8 = DYMsg(objc_getClass("NSNumber"), @selector(numberWithUnsignedInt:), 0);
    r9 = DYMsg(r7, @selector(setObject:forKeyedSubscript:), r8, @"days");
    r10 = DYMsg(arg0[0x20], @selector(account));
    r11 = DYMsg(arg0[0x20], @selector(conversation));
    r12 = hook_or_fn_0x1947dc(r10, r11, r7, @"days");
    r13 = DYMsg(objc_getClass("NSString"), @selector(stringWithFormat:), @"已设置火花天数为 %u 天");
    r14 = hook_or_fn_0x192488(r13, r11, @"已设置火花天数为 %u 天", @"days");
    goto label_0x194750;

label_0x194744: ;
    r15 = hook_or_fn_0x192488(@"请输入 1–99999 的整数，原设置已保留");

label_0x194750: ;
    return v0;
}

// [0x194758..0x1947dc]
DYVal hook_or_fn_0x194758(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal v0, v1, v11, w10, w11, w13, w9;
    if (!arg0) goto label_0x1947c8;
    if (!(*DYVal(arg0))) goto label_0x1947c8;
    if (!(*DYVal(arg0))) goto label_0x1947b0;

label_0x194774: ;
    if (w11 == 6) goto label_0x1947c8;
    if (w10 < 48) goto label_0x1947c8;
    if (w10 > 57) goto label_0x1947cc;
    if (w13 > 0x270) goto label_0x1947cc;
    if (v0[v11]) goto label_0x194774;

label_0x1947b0: ;
    if ((w9 + 0xfffe7960) >= 0xfffe7960) goto label_0x1947d0;

label_0x1947c8: ;
    return 0;

label_0x1947d0: ;
    *v1 = w9;
    goto label_0x1947cc;

label_0x1947cc: ;
    return (DYVal)DYVal();
}

// [0x1947dc..0x1948e0] // Refs: NSDictionary, NSMutableDictionary
DYVal hook_or_fn_0x1947dc(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12, r13, r14, r15, r16;
    DYVal r17, r18;
    DYVal v0;
    r1 = DYMsg(arg0, @selector(length));
    if (!r1) goto label_0x1948cc;
    r2 = DYMsg(arg1, @selector(length));
    if (!r2) goto label_0x1948cc;
    r3 = hook_or_fn_0x191df0(r2, arg1, arg2, arg3);
    r4 = DYMsg(arg0, @selector(isEqual:), r3);
    if (!r4) goto label_0x1948cc;
    r5 = hook_or_fn_0x1948e0(r3, arg1, r3, arg3);
    r6 = DYMsg(r5, @selector(mutableCopy));
    r7 = DYMsg(r6, @selector(objectForKeyedSubscript:), arg0);
    r8 = DYMsg(objc_getClass("NSDictionary"), @selector(class));
    r9 = DYCallSDK(objc_opt_isKindOfClass, r7, r8, arg0, arg3);
    if (!(r9 & 1)) goto label_0x194864;
    r10 = DYMsg(r7, @selector(mutableCopy));
    goto label_0x194874;
    r11 = DYMsg(objc_getClass("NSMutableDictionary"), @selector(dictionary));

label_0x194874: ;
    r12 = DYMsg(arg2, @selector(count));
    if (!r12) goto label_0x19488c;
    r13 = DYMsg(v0, @selector(setObject:forKeyedSubscript:), arg2, arg1);
    goto label_0x194894;
    r14 = DYMsg(v0, @selector(removeObjectForKey:), arg1);
    r15 = DYMsg(v0, @selector(count));
    if (!r15) goto label_0x1948a8;
    r16 = DYMsg(r6, @selector(setObject:forKeyedSubscript:), v0, arg0);
    goto label_0x1948b0;
    r17 = DYMsg(r6, @selector(removeObjectForKey:), arg0);

label_0x1948b0: ;
    r18 = hook_or_fn_0x191c70(@"spark.settings", r6);
    return arg0;

label_0x194864: ;
label_0x19488c: ;
label_0x194894: ;
label_0x1948a8: ;
label_0x1948cc: ;
    return (DYVal)DYVal();
}

// [0x1948e0..0x194938] // Refs: NSDictionary, NSUserDefaults
DYVal hook_or_fn_0x1948e0(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4;
    DYVal cond;
    r1 = DYMsg(objc_getClass("NSUserDefaults"), @selector(standardUserDefaults));
    r2 = DYMsg(r1, @selector(objectForKey:), @"spark.settings");
    r3 = DYMsg(objc_getClass("NSDictionary"), @selector(class));
    r4 = DYCallSDK(objc_opt_isKindOfClass, r2, r3, @"spark.settings", arg3);
    return ((cond != 0) ? DYVal(r2 ) : DYVal(NSDictionary0__struct));
}

// [0x194938..0x194c48] // Refs: NSThread
DYVal hook_or_fn_0x194938(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12, r13, r14, r15, r16;
    DYVal r17, r18, r19, r20, r21, r22, r23, r24, r25, r26, r27, r28, r29, r30, r31, r32;
    DYVal r33, r34, r35, r36, r37, r38;
    DYVal local_0x10, local_0x150, local_0x50, local_0x90, local_0xd0;
    DYVal stack_chk_guard, v29, v8, w10;
    r1 = DYMsg(objc_getClass("NSThread"), @selector(isMainThread));
    if (!r1) goto label_0x194c24;
    if (w10) goto label_0x194964;
    r2 = DYCallSDK(NSSelectorFromString, @"imStreakDataDidUpdateWithConversation:", arg1, arg2, arg3);
    r3 = hook_or_fn_0x194d20(r2, arg1, arg2, arg3);
    r4 = DYMsg(r3, @selector(countByEnumeratingWithState:objects:count:), &local_0x90, (v29 - 0xe0), 16);
    if (!r4) goto label_0x194a34;

label_0x1949a8: ;

label_0x1949ac: ;
    if ((*DYVal(v8)) == g_data_0x88d4b0) goto label_0x1949bc;
    r5 = DYCallSDK(objc_enumerationMutation, r3);

label_0x1949bc: ;
    r6 = hook_or_fn_0x190d78(v8[0], @"conversation");
    r7 = hook_or_fn_0x194d7c(r6, @"conversation");
    r8 = DYMsg(r7, @selector(length));
    if (!r8) goto label_0x194a14;
    r9 = DYMsg(v8[0], @selector(class));
    r10 = DYCallSDK(class_getInstanceMethod, r9, r2);
    r11 = hook_or_fn_0x194f90(r10, 118, "@");
    if (!(r11 & 1)) goto label_0x194a18;
    r12 = DYMsg(v8[0], r2, r6);
    goto label_0x194a18;
    if ((0 + 1) < r4) goto label_0x1949ac;
    r13 = DYMsg(r3, @selector(countByEnumeratingWithState:objects:count:), &local_0x90, (v29 - 0xe0), 16);
    if (r13) goto label_0x1949a8;
    r14 = DYCallSDK(NSSelectorFromString, @"containerStartLoadingWithType:", r2, &local_0x90, (v29 - 0xe0));
    r15 = DYMsg(g_data_0x88d478, @selector(allObjects));
    r16 = DYMsg(r15, @selector(countByEnumeratingWithState:objects:count:), &local_0x50, &local_0x150, 16);
    if (!r16) goto label_0x194b0c;

label_0x194a84: ;
    if ((*DYVal(v8)) == g_data_0x88d000) goto label_0x194a94;
    r17 = DYCallSDK(objc_enumerationMutation, r15);

label_0x194a94: ;
    r18 = hook_or_fn_0x190d78(v8[0], @"dynamicPatchModel");
    r19 = hook_or_fn_0x195030(v8[0], r18);
    r20 = hook_or_fn_0x1951b0(r19, r18);
    if (!r20) goto label_0x194af0;
    r21 = DYMsg(v8[0], @selector(class));
    r22 = DYCallSDK(class_getInstanceMethod, r21, r14);
    r23 = hook_or_fn_0x194f90(r22, 118, "q");
    if (!r23) goto label_0x194af0;
    r24 = DYMsg(v8[0], r14, 6);
    if ((0 + 1) < r16) goto label_0x194a88;
    r25 = DYMsg(r15, @selector(countByEnumeratingWithState:objects:count:), &local_0x50, &local_0x150, 16);
    if (r25) goto label_0x194a84;
    r26 = DYCallSDK(NSSelectorFromString, @"updateData:processorName:", r14, &local_0x50, &local_0x150);
    r27 = DYMsg(g_data_0x88d480, @selector(allObjects));
    r28 = DYMsg(r27, @selector(countByEnumeratingWithState:objects:count:), &local_0x10, &local_0xd0, 16);
    if (!r28) goto label_0x194c0c;

label_0x194b4c: ;
    if ((*DYVal(v8)) == g_data_0x88d000) goto label_0x194b5c;
    r29 = DYCallSDK(objc_enumerationMutation, r27);

label_0x194b5c: ;
    r30 = hook_or_fn_0x195290(v8[0]);
    r31 = hook_or_fn_0x1954b4(r30);
    if (!r31) goto label_0x194bec;
    r32 = DYMsg(v8[0], @selector(class));
    r33 = DYCallSDK(class_getInstanceMethod, r32, r26);
    r34 = hook_or_fn_0x194f90(r33, 118, "@@");
    if (!r34) goto label_0x194bec;
    r35 = hook_or_fn_0x190d78(v8[0], @"getCurrentData", "@@");
    r36 = hook_or_fn_0x1957d4(r35, r30, "@@");
    if (r36 == r35) goto label_0x194be4;
    r37 = DYMsg(v8[0], r26, r36);
    if ((0 + 1) < r28) goto label_0x194b50;
    r38 = DYMsg(r27, @selector(countByEnumeratingWithState:objects:count:), &local_0x10, &local_0xd0, 16);
    if (r38) goto label_0x194b4c;
    if (stack_chk_guard != v8) goto label_0x194c44;
    return r27;
    if (stack_chk_guard != v8) goto label_0x194c44;
    return DYCallSDK(dispatch_async, dispatch_main_q, __global_block_0x197710, &local_0x10, &local_0xd0);

label_0x194c44: ;

label_0x194964: ;
label_0x194a14: ;
label_0x194a18: ;
label_0x194a34: ;
label_0x194a88: ;
label_0x194af0: ;
label_0x194b0c: ;
label_0x194b50: ;
label_0x194be4: ;
label_0x194bec: ;
label_0x194c0c: ;
label_0x194c24: ;
    return (DYVal)DYVal();
}

// [0x194c48..0x194d18] // Refs: NSThread
DYVal hook_or_fn_0x194c48(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12, r13;
    DYVal local_0x8;
    r1 = DYMsg(objc_getClass("NSThread"), @selector(isMainThread));
    if (!(r1 & 1)) goto label_0x194ccc;
    r2 = DYMsg(arg0, @selector(length));
    if (!r2) goto label_0x194d00;
    r3 = hook_or_fn_0x191df0(r2, arg1, arg2, arg3);
    r4 = DYMsg(arg0, @selector(isEqual:), r3);
    if (!(r4 & 1)) goto label_0x194d00;
    r5 = hook_or_fn_0x1948e0(r3, arg1, r3, arg3);
    r6 = DYMsg(r5, @selector(mutableCopy));
    r7 = DYMsg(r6, @selector(removeObjectForKey:), arg0);
    r8 = hook_or_fn_0x191c70(@"spark.settings", r6, arg0, arg3);
    r9 = hook_or_fn_0x194938(r8, r6, arg0, arg3);
    r10 = hook_or_fn_0x192488(@"已恢复当前账号的火花显示", r6, arg0, arg3);
    goto label_0x194cf8;
    r11 = DYMsg(arg0, @selector(copy));
    r12 = DYCallSDK(dispatch_async, dispatch_main_q, &local_0x8, arg0, arg3);

label_0x194cf8: ;
    goto label_0x194d0c;

label_0x194d00: ;
    r13 = hook_or_fn_0x192488(@"账号已变化，请重新打开当前页面");
    return arg0;

label_0x194ccc: ;
label_0x194d0c: ;
    return (DYVal)DYVal();
}

// [0x194d18..0x194d20]
DYVal hook_or_fn_0x194d18(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    return hook_or_fn_0x194c48(arg0[0x20], arg1, arg2, arg3);
}

// [0x194d20..0x194d7c]
DYVal hook_or_fn_0x194d20(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6;
    r1 = hook_or_fn_0x1963e8(arg0, arg1, arg2, arg3);
    r2 = DYCallSDK(objc_sync_enter, r1, arg1, arg2, arg3);
    r3 = DYMsg(g_data_0x88d470, @selector(allObjects));
    r4 = DYCallSDK(objc_sync_exit, r1, arg1, arg2, arg3);
    return ((r3 == 0) ? DYVal(NSArray0__struct ) : DYVal(r3));
    r5 = DYCallSDK(objc_sync_exit, r1, arg1, arg2, arg3);
    r6 = __Unwind_Resume(((r3 == 0) ? DYVal(NSArray0__struct ) : DYVal(r3)), arg1, arg2, arg3);
    return (DYVal)DYVal();
}

// [0x194d7c..0x194f90] // Refs: NSNumber
DYVal hook_or_fn_0x194d7c(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12, r13, r14, r15, r16;
    DYVal r17, r18, r19, r20, r21, r22, r23, r24;
    DYVal v30, v8;
    r1 = hook_or_fn_0x191df0(arg0, v30, arg2, arg3);
    r2 = hook_or_fn_0x196c68(arg0, v30, arg2, arg3);
    r3 = hook_or_fn_0x1974b0(arg0, v30, arg2, arg3);
    r4 = hook_or_fn_0x190d78(arg0, @"con", arg2, arg3);
    r5 = hook_or_fn_0x190d78(((r4 == 0) ? DYVal(arg0 ) : DYVal(r4)), @"type", arg2, arg3);
    r6 = hook_or_fn_0x190d78(((r4 == 0) ? DYVal(arg0 ) : DYVal(r4)), @"isCurrentUserAParticipant", arg2, arg3);
    r7 = DYMsg(objc_getClass("NSNumber"), @selector(class));
    r8 = DYCallSDK(objc_opt_isKindOfClass, r5, r7, arg2, arg3);
    if (!(r8 & 1)) goto label_0x194e70;
    r9 = DYMsg(r5, @selector(unsignedIntegerValue));
    if (r9 != 2) goto label_0x194e70;
    r10 = DYMsg(r2, @selector(UTF8String));
    r11 = DYMsg(r1, @selector(UTF8String));
    r12 = DYMsg(r3, @selector(UTF8String));
    r13 = DYMsg(objc_getClass("NSNumber"), @selector(class));
    r14 = DYCallSDK(objc_opt_isKindOfClass, r6, r13, arg2, arg3);
    if (!(r14 & 1)) goto label_0x194ef4;
    r15 = DYMsg(r6, @selector(boolValue));
    if (r10) goto label_0x194efc;
    goto label_0x194f44;
    r16 = DYMsg(objc_getClass("NSNumber"), @selector(class));
    r17 = DYCallSDK(objc_opt_isKindOfClass, r5, r16, arg2, arg3);
    if (!(r17 & 1)) goto label_0x194e88;
    r18 = DYMsg(r5, @selector(unsignedIntegerValue));
    if (r18 != 1) goto label_0x194eec;
    r19 = DYMsg(r2, @selector(UTF8String));
    r20 = DYMsg(r1, @selector(UTF8String));
    r21 = DYMsg(r3, @selector(UTF8String));
    r22 = hook_or_fn_0x1975c8(r19, r20, r21, 0);
    return ((r22 != 0) ? DYVal(r1 ) : DYVal(0));

label_0x194eec: ;
    goto label_0x194ec4;

label_0x194ef4: ;
    if (!r19) goto label_0x194f44;

label_0x194efc: ;
    if (!r11) goto label_0x194ec0;
    if (!(*DYVal(r19))) goto label_0x194ec0;
    if (!r12) goto label_0x194ec0;
    if (!(*DYVal(r11))) goto label_0x194ec0;
    if (((((*DYVal(r12)) != 0) ? (*DYVal(r12)) : (0 + 1)) & 1)) goto label_0x194f44;
    r23 = DYCallSDK(strcmp, r11, r12);
    if (!r23) goto label_0x194f4c;

label_0x194f44: ;
    goto label_0x194ec0;

label_0x194f4c: ;

label_0x194f50: ;
    if (!r19[v8]) goto label_0x194f78;
    if (v8 > 0x1ff) goto label_0x194ec0;
    if ((r19[v8] - 0x7f) >= -0x5e) goto label_0x194f50;
    goto label_0x194ec0;
    r24 = hook_or_fn_0x196ecc(r19, 0, 0, 0);
    goto label_0x194ec0;

label_0x194e70: ;
label_0x194e88: ;
label_0x194ec0: ;
label_0x194ec4: ;
label_0x194f78: ;
    return (DYVal)DYVal();
}

// [0x194f90..0x195030] // Refs: NSMethodSignature
DYVal hook_or_fn_0x194f90(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6;
    DYVal cond;
    if (!arg0) goto label_0x195018;
    r1 = DYCallSDK(method_getTypeEncoding, arg0, arg1, arg2, arg3);
    r2 = DYMsg(objc_getClass("NSMethodSignature"), @selector(signatureWithObjCTypes:), r1);
    r3 = DYMsg(r2, @selector(methodReturnType));
    if (cond != 0) goto label_0x19500c;
    r4 = DYMsg(r2, @selector(numberOfArguments));
    r5 = DYCallSDK(strlen, arg2, arg1, r1, arg3);
    if (r4 != (r5 + 2)) goto label_0x19500c;

label_0x194ff4: ;
    if (!arg2[0]) goto label_0x195028;
    r6 = DYMsg(r2, @selector(getArgumentTypeAtIndex:), (0 + 2));
    if ((*DYVal(r6)) == arg2[0]) goto label_0x194ff4;

label_0x19500c: ;
    goto label_0x19501c;

label_0x195018: ;

label_0x19501c: ;
    return 0;

label_0x195028: ;
    goto label_0x195010;

label_0x195010: ;
    return (DYVal)DYVal();
}

// [0x195030..0x1951b0] // Refs: NSHashTable, NSThread
DYVal hook_or_fn_0x195030(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12, r13, r14, r15, r16;
    DYVal r17;
    DYVal v30;
    r1 = DYMsg(objc_getClass("NSThread"), @selector(isMainThread));
    if (!r1) goto label_0x1950b8;
    r2 = hook_or_fn_0x190d78(arg1, @"schema", v30, arg3);
    r3 = hook_or_fn_0x196758(r2, @"schema", v30, arg3);
    r4 = DYCallSDK(objc_getAssociatedObject, arg0, 0x88be09, v30, arg3);
    if (!r4) goto label_0x1950e8;
    r5 = DYMsg(r4, @selector(model));
    if (r5 == arg1) goto label_0x1950c0;
    goto label_0x1950e4;

label_0x1950b8: ;
    goto label_0x19519c;

label_0x1950c0: ;
    r6 = hook_or_fn_0x1973f0(r3);
    r7 = hook_or_fn_0x1967dc(0, r6);
    if ((r7 & 1)) goto label_0x1950fc;

label_0x1950e8: ;
    r8 = hook_or_fn_0x197468(r3);
    r9 = DYCallSDK(objc_setAssociatedObject, arg0, 0x88be09, r8, 1);
    if (!r8) goto label_0x195198;
    r10 = DYMsg(r8, @selector(setModel:), arg1);
    r11 = DYMsg(r8, @selector(setViewModel:), arg0);
    r12 = hook_or_fn_0x190d78(arg0, @"context", arg0, 1);
    r13 = hook_or_fn_0x190d78(r12, @"bdxContext", arg0, 1);
    r14 = DYMsg(r8, @selector(setContext:), r13);
    if (!r13) goto label_0x195160;
    r15 = DYCallSDK(objc_setAssociatedObject, r13, 0x88be09, r8, 1);

label_0x195160: ;
    if (g_data_0x88d478) goto label_0x195190;
    r16 = DYMsg(objc_getClass("NSHashTable"), @selector(weakObjectsHashTable));
    g_data_0x88d478 = r16;
    r17 = DYMsg(g_data_0x88d478, @selector(addObject:), arg0);
    return r8;

label_0x1950e4: ;
label_0x1950fc: ;
label_0x195190: ;
label_0x195198: ;
label_0x19519c: ;
    return (DYVal)DYVal();
}

// [0x1951b0..0x195290]
DYVal hook_or_fn_0x1951b0(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11;
    DYVal v0, v30;
    if (!arg0) goto label_0x19528c;
    r1 = DYMsg(arg0, @selector(account));
    r2 = DYMsg(r1, @selector(UTF8String));
    r3 = DYMsg(arg0, @selector(conversation));
    r4 = DYMsg(r3, @selector(UTF8String));
    r5 = DYMsg(arg0, @selector(nativeConversation));
    r6 = hook_or_fn_0x194d7c(r5, v30, arg2, arg3);
    r7 = DYMsg(r6, @selector(UTF8String));
    r8 = DYMsg(arg0, @selector(nativeConversation));
    r9 = hook_or_fn_0x196c68(r8, v30, arg2, arg3);
    r10 = DYMsg(r9, @selector(UTF8String));
    r11 = hook_or_fn_0x196014(r2, r4, r7, r10);

label_0x19528c: ;
    return v0;
}

// [0x195290..0x1954b4] // Refs: NSHashTable, NSMutableDictionary, NSThread
DYVal hook_or_fn_0x195290(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12, r13, r14, r15, r16;
    DYVal r17, r18, r19, r20, r21, r22;
    DYVal local_0xf;
    r1 = DYMsg(objc_getClass("NSThread"), @selector(isMainThread));
    if (!r1) goto label_0x195350;
    r2 = hook_or_fn_0x190d78(arg0, @"params", arg2, arg3);
    r3 = hook_or_fn_0x190d78(r2, @"context", arg2, arg3);
    r4 = DYMsg(objc_getClass("NSMutableDictionary"), @selector(dictionary));
    r5 = hook_or_fn_0x196460(r4, r2, &local_0xf, arg3);
    if (!r5) goto label_0x195358;
    r6 = hook_or_fn_0x196460(r4, r3, &local_0xf, arg3);
    if (!r6) goto label_0x195358;
    r7 = hook_or_fn_0x190d78(r2, @"originURL", &local_0xf, arg3);
    r8 = hook_or_fn_0x196758(r7, @"originURL", &local_0xf, arg3);
    if (!r8) goto label_0x195360;
    goto label_0x195388;

label_0x195350: ;
    goto label_0x19548c;
    goto label_0x1953b4;
    r9 = hook_or_fn_0x190d78(r3, @"originURL");
    r10 = hook_or_fn_0x196758(r9, @"originURL");
    r11 = DYMsg(0, @selector(count));
    if (r11 != 3) goto label_0x1953ac;
    r12 = DYMsg(0, @selector(copy));
    goto label_0x1953b0;

label_0x1953ac: ;
    r13 = DYCallSDK(objc_getAssociatedObject, arg0, 0x88be09);
    if (!r13) goto label_0x195418;
    r14 = DYMsg(r13, @selector(model));
    if (r14 != r2) goto label_0x195410;
    r15 = DYMsg(r13, @selector(context));
    if (r15 == r3) goto label_0x19549c;
    r16 = hook_or_fn_0x1969a8(r10, 0);
    r17 = DYCallSDK(objc_setAssociatedObject, arg0, 0x88be09, r16, 1);
    if (!r16) goto label_0x19547c;
    r18 = DYMsg(r16, @selector(setModel:), r2);
    r19 = DYMsg(r16, @selector(setContext:), r3);
    if (g_data_0x88d480) goto label_0x195478;
    r20 = DYMsg(objc_getClass("NSHashTable"), @selector(weakObjectsHashTable));
    g_data_0x88d480 = r20;
    r21 = DYMsg(g_data_0x88d480, @selector(addObject:), arg0);
    return r16;
    r22 = hook_or_fn_0x1967dc(r16, 0, arg0, 1);
    if (!(r22 & 1)) goto label_0x195414;
    goto label_0x19542c;

label_0x195358: ;
label_0x195360: ;
label_0x195388: ;
label_0x1953b0: ;
label_0x1953b4: ;
label_0x195410: ;
label_0x195414: ;
label_0x195418: ;
label_0x19542c: ;
label_0x195478: ;
label_0x19547c: ;
label_0x19548c: ;
label_0x19549c: ;
    return (DYVal)DYVal();
}

// [0x1954b4..0x1957d4] // Refs: AWEIMStreakHunterBizDataInjector, NSDictionary, NSNumber
DYVal hook_or_fn_0x1954b4(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12, r13, r14, r15, r16;
    DYVal r17, r18, r19, r20, r21, r22, r23, r24, r25, r26, r27, r28, r29, r30, r31, r32;
    DYVal r33, r34, r35, r36, r37, r38;
    DYVal local_0x18, local_0x8;
    DYVal stack_chk_guard, v0, v30, w1;
    r1 = hook_or_fn_0x1951b0(arg0, v30, arg2, arg3);
    if (!r1) goto label_0x195798;
    if (!g_data_0x88d4c8) goto label_0x195798;
    r2 = DYMsg(arg0, @selector(account));
    r3 = DYMsg(arg0, @selector(conversation));
    r4 = hook_or_fn_0x196088(r2, r3, arg2, arg3);
    if (!r4) goto label_0x1956b0;
    if ((*DYVal(0x88d488))) goto label_0x195538;
    r5 = DYMsg(DYCallSDK(NSClassFromString, @"AWEIMStreakHunterBizDataInjector"), @selector(new));
    if (!r5) goto label_0x1956b0;

label_0x195538: ;
    r6 = DYCallSDK(NSSelectorFromString, @"achievementIMHunterServerDataWithConversation:");
    r7 = DYMsg(arg0, @selector(nativeConversation));
    r8 = (g_data_0x88d4c8)(v0, r6, r7);
    r9 = DYMsg(arg0, @selector(account));
    r10 = DYMsg(arg0, @selector(conversation));
    r11 = hook_or_fn_0x1961ac(r9, r10, r7);
    r12 = DYMsg(objc_getClass("NSDictionary"), @selector(class));
    r13 = DYCallSDK(objc_opt_isKindOfClass, r8, r12, r7);
    if (!(r13 & 1)) goto label_0x1956b8;
    r14 = hook_or_fn_0x19a9d0(r11, r12, r7);
    if (!(r14 & 1)) goto label_0x1956b8;
    r15 = DYMsg(r8, @selector(objectForKey:), @"flame");
    r16 = DYMsg(objc_getClass("NSDictionary"), @selector(class));
    r17 = DYCallSDK(objc_opt_isKindOfClass, r15, r16, @"flame");
    if (!(r17 & 1)) goto label_0x1956c4;
    r18 = DYMsg(r15, @selector(mutableCopy));
    r19 = DYMsg(r11, @selector(objectForKey:), @"lit");
    r20 = DYMsg(r19, @selector(boolValue));
    r21 = DYMsg(objc_getClass("NSNumber"), @selector(numberWithUnsignedInt:), @"lit");
    r22 = DYMsg(r18, @selector(setObject:forKey:), r21, @"state");
    r23 = DYMsg(r11, @selector(objectForKey:), @"days");
    r24 = DYMsg(r18, @selector(setObject:forKey:), r23, @"consecutive_days");
    r25 = DYMsg(r18, @selector(removeObjectForKey:), @"relight_days");
    r26 = DYMsg(r8, @selector(mutableCopy));
    r27 = DYMsg(r26, @selector(setObject:forKey:), r18, @"flame");
    goto label_0x1956cc;

label_0x1956b0: ;
    goto label_0x195798;
    goto label_0x1956d0;
    if (!g_data_0x88d4c0) goto label_0x195724;
    r28 = DYCallSDK(NSSelectorFromString, @"achievementIMHunterClientDataWithConversation:");
    r29 = DYMsg(arg0, @selector(nativeConversation));
    r30 = (g_data_0x88d4c0)(v0, r28, r29);
    goto label_0x195728;

label_0x195724: ;

label_0x195728: ;
    r31 = DYMsg(objc_getClass("NSDictionary"), @selector(class));
    r32 = DYCallSDK(objc_opt_isKindOfClass, r8, r31);
    if (!(r32 & 1)) goto label_0x195788;
    r33 = DYMsg(objc_getClass("NSDictionary"), @selector(class));
    r34 = DYCallSDK(objc_opt_isKindOfClass, 0, r33);
    if (!(r34 & 1)) goto label_0x195788;
    r35 = DYMsg(objc_getClass("NSDictionary"), @selector(dictionaryWithObjects:forKeys:count:), &local_0x18, &local_0x8, 2);
    goto label_0x19578c;

label_0x195788: ;
    if (stack_chk_guard != stack_chk_guard) goto label_0x1957b0;
    return 0;

label_0x1957b0: ;
    goto label_0x1957bc;

label_0x1957b8: ;
    r36 = __Unwind_Resume();

label_0x1957bc: ;
    if (w1 != 1) goto label_0x1957b8;
    r37 = DYCallSDK(objc_begin_catch);
    r38 = DYCallSDK(objc_end_catch, r37);
    goto label_0x195794;

label_0x1956b8: ;
label_0x1956c4: ;
label_0x1956cc: ;
label_0x1956d0: ;
label_0x19578c: ;
label_0x195794: ;
label_0x195798: ;
    return (DYVal)DYVal();
}

// [0x1957d4..0x1959e8] // Refs: LynxTemplateData, NSDictionary, NSJSONSerialization, NSString
DYVal hook_or_fn_0x1957d4(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12, r13, r14, r15, r16;
    DYVal r17, r18, r19, r20, r21, r22, r23, r24, r25;
    DYVal v30, v8;
    r1 = hook_or_fn_0x1951b0(arg1, arg1, v30, arg3);
    if (!r1) goto label_0x1959ac;
    r2 = hook_or_fn_0x1959e8(arg0, arg1, v30, arg3);
    if (!(r2 & 1)) goto label_0x1959ac;
    r3 = DYMsg(objc_getClass("NSDictionary"), @selector(class));
    r4 = DYCallSDK(objc_opt_isKindOfClass, arg0, r3, v30, arg3);
    if (!(r4 & 1)) goto label_0x19582c;
    r5 = hook_or_fn_0x195c70(arg0, arg1, v30, arg3);
    goto label_0x1959b4;

label_0x19582c: ;
    r6 = DYMsg(objc_getClass("NSString"), @selector(class));
    r7 = DYCallSDK(objc_opt_isKindOfClass, arg0, r6);
    if (!(r7 & 1)) goto label_0x1958e4;
    r8 = DYMsg(arg0, @selector(length));
    if (v8) goto label_0x1958e4;
    r9 = DYMsg(arg0, @selector(dataUsingEncoding:), 4);
    r10 = DYMsg(objc_getClass("NSJSONSerialization"), @selector(JSONObjectWithData:options:error:), r9, 0, 0);
    r11 = hook_or_fn_0x195c70(r10, arg1, r9, 0);
    if (r11 == r10) goto label_0x195994;
    r12 = DYMsg(objc_getClass("NSJSONSerialization"), @selector(isValidJSONObject:), r11);
    if (!r12) goto label_0x195994;
    r13 = DYMsg(objc_getClass("NSJSONSerialization"), @selector(dataWithJSONObject:options:error:), r11, 0, 0);
    if (!r13) goto label_0x1959c8;
    r14 = DYMsg(DYMsg(objc_getClass("NSString"), @selector(alloc)), @selector(initWithData:encoding:), r13, 4);
    r15 = hook_or_fn_0x195f30(r14, arg1, r13, 4);
    goto label_0x1959d0;
    r16 = DYCallSDK(objc_opt_isKindOfClass, arg0, DYCallSDK(NSClassFromString, @"LynxTemplateData"), r13, 4);
    if (!(r16 & 1)) goto label_0x1959ac;
    r17 = hook_or_fn_0x190d78(arg0, @"dictionary", r13, 4);
    r18 = hook_or_fn_0x195c70(r17, arg1, r13, 4);
    if (r18 == r17) goto label_0x19599c;
    r19 = hook_or_fn_0x190d78(arg0, @"deepClone", r13, 4);
    r20 = DYCallSDK(NSSelectorFromString, @"updateWithDictionary:", @"deepClone", r13, 4);
    if (!r19) goto label_0x19598c;
    if (r19 == arg0) goto label_0x19598c;
    r21 = DYMsg(r19, @selector(class));
    r22 = DYCallSDK(class_getInstanceMethod, r21, r20, r13, 4);
    r23 = hook_or_fn_0x194f90(r22, 118, "@", 4);
    if (!r23) goto label_0x19598c;
    r24 = DYMsg(r19, r20, r18);
    r25 = hook_or_fn_0x195f30(r19, arg1, r18, 4);
    goto label_0x1959a0;

label_0x195994: ;
    goto label_0x1959d8;

label_0x19599c: ;
    if (!1) goto label_0x1959b4;
    return arg0;
    if ((0 & 1)) goto label_0x1959ac;
    goto label_0x1959b4;

label_0x1958e4: ;
label_0x19598c: ;
label_0x1959a0: ;
label_0x1959ac: ;
label_0x1959b4: ;
label_0x1959c8: ;
label_0x1959d0: ;
label_0x1959d8: ;
    return (DYVal)DYVal();
}

// [0x1959e8..0x195c70] // Refs: LynxTemplateData, NSDictionary, NSJSONSerialization
DYVal hook_or_fn_0x1959e8(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12, r13, r14, r15, r16;
    DYVal r17, r18, r19, r20, r21, r22, r23, r24, r25, r26, r27, r28, r29, r30, r31, r32;
    DYVal v30, v8;
    r1 = DYCallSDK(objc_getAssociatedObject, arg0, 0x88ba30, v30, arg3);
    if (!r1) goto label_0x195ac8;
    if (!arg1) goto label_0x195ac0;
    r2 = DYMsg(r1, @selector(objectForKeyedSubscript:), @"account");
    r3 = DYMsg(r2, @selector(UTF8String));
    r4 = DYMsg(r1, @selector(objectForKeyedSubscript:), @"conversation");
    r5 = DYMsg(r4, @selector(UTF8String));
    r6 = DYMsg(arg1, @selector(account));
    r7 = DYMsg(r6, @selector(UTF8String));
    r8 = DYMsg(arg1, @selector(conversation));
    r9 = DYMsg(r8, @selector(UTF8String));
    r10 = hook_or_fn_0x196014(r3, r5, r7, r9);
    if ((r10 & 1)) goto label_0x195acc;

label_0x195ac0: ;
    goto label_0x195c50;

label_0x195ac8: ;
    if (!arg1) goto label_0x195b1c;
    r11 = DYMsg(objc_getClass("NSDictionary"), @selector(class));
    r12 = DYCallSDK(objc_opt_isKindOfClass, arg0, r11);
    if (!(r12 & 1)) goto label_0x195af0;
    goto label_0x195b74;
    r13 = DYCallSDK(objc_opt_isKindOfClass, arg0, DYCallSDK(NSClassFromString, @"LynxTemplateData"));
    if (!(r13 & 1)) goto label_0x195b24;
    r14 = hook_or_fn_0x190d78(arg0, @"dictionary");
    goto label_0x195b74;

label_0x195b1c: ;
    goto label_0x195c50;
    r15 = DYMsg(DYVal(1)[0xb88], @selector(class));
    r16 = DYCallSDK(objc_opt_isKindOfClass, arg0, r15);
    if (!(r16 & 1)) goto label_0x195b70;
    r17 = DYMsg(arg0, @selector(length));
    if (v8) goto label_0x195b70;
    r18 = DYMsg(arg0, @selector(dataUsingEncoding:), 4);
    r19 = DYMsg(objc_getClass("NSJSONSerialization"), @selector(JSONObjectWithData:options:error:), r18, 0, 0);
    goto label_0x195b74;

label_0x195b70: ;
    r20 = DYMsg(objc_getClass("NSDictionary"), @selector(class));
    r21 = DYCallSDK(objc_opt_isKindOfClass, 0, r20);
    if (!(r21 & 1)) goto label_0x195bd8;
    r22 = DYMsg(0, @selector(objectForKeyedSubscript:), @"__clientData");
    r23 = DYMsg(objc_getClass("NSDictionary"), @selector(class));
    r24 = DYCallSDK(objc_opt_isKindOfClass, ((r22 == 0) ? DYVal(0 ) : DYVal(r22)), r23, @"__clientData");
    if (!(r24 & 1)) goto label_0x195be0;
    r25 = DYMsg(((r22 == 0) ? DYVal(0 ) : DYVal(r22)), @selector(objectForKeyedSubscript:), @"conversation_info");
    goto label_0x195be4;

label_0x195bd8: ;
    goto label_0x195c4c;

label_0x195be0: ;
    r26 = DYMsg(objc_getClass("NSDictionary"), @selector(class));
    r27 = DYCallSDK(objc_opt_isKindOfClass, 0, r26);
    if (!(r27 & 1)) goto label_0x195c38;
    r28 = DYMsg(0, @selector(objectForKeyedSubscript:), @"conversation_id");
    if (!r28) goto label_0x195c3c;
    r29 = DYMsg(DYVal(1)[0xb88], @selector(class));
    r30 = DYCallSDK(objc_opt_isKindOfClass, r28, r29, @"conversation_id");
    if (!(r30 & 1)) goto label_0x195c68;
    r31 = DYMsg(arg1, @selector(conversation));
    r32 = DYMsg(r28, @selector(isEqual:), r31);
    goto label_0x195c40;

label_0x195c38: ;

label_0x195c3c: ;
    return 1;

label_0x195c68: ;
    goto label_0x195c40;

label_0x195acc: ;
label_0x195af0: ;
label_0x195b24: ;
label_0x195b74: ;
label_0x195be4: ;
label_0x195c40: ;
label_0x195c4c: ;
label_0x195c50: ;
    return (DYVal)DYVal();
}

// [0x195c70..0x195f30] // Refs: NSDictionary
DYVal hook_or_fn_0x195c70(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12, r13, r14, r15, r16;
    DYVal r17, r18, r19, r20, r21, r22, r23, r24, r25, r26;
    DYVal local_0x30, local_0x70;
    DYVal stack_chk_guard, v30, v8;
    r1 = DYMsg(objc_getClass("NSDictionary"), @selector(class));
    r2 = DYCallSDK(objc_opt_isKindOfClass, arg0, r1, v30, arg3);
    if (!(r2 & 1)) goto label_0x195d3c;
    r3 = hook_or_fn_0x1951b0(arg1, r1, v30, arg3);
    if (!(r3 & 1)) goto label_0x195d3c;
    r4 = hook_or_fn_0x1954b4(arg1, r1, v30, arg3);
    if (!r4) goto label_0x195d48;
    r5 = DYMsg(r4, @selector(objectForKeyedSubscript:), @"server");
    r6 = DYMsg(r4, @selector(objectForKeyedSubscript:), @"client");
    r7 = DYMsg(objc_getClass("NSDictionary"), @selector(class));
    r8 = DYCallSDK(objc_opt_isKindOfClass, arg0, r7, @"client", arg3);
    if (!(r8 & 1)) goto label_0x195d54;
    r9 = DYMsg(objc_getClass("NSDictionary"), @selector(class));
    r10 = DYCallSDK(objc_opt_isKindOfClass, r5, r9, @"client", arg3);
    if (!(r10 & 1)) goto label_0x195d60;
    r11 = DYMsg(r5, @selector(objectForKey:), @"flame");
    goto label_0x195d64;
    goto label_0x195f10;
    goto label_0x195f0c;
    goto label_0x195ed0;

label_0x195d60: ;
    r12 = DYMsg(objc_getClass("NSDictionary"), @selector(class));
    r13 = DYCallSDK(objc_opt_isKindOfClass, 0, r12);
    if (!(r13 & 1)) goto label_0x195d9c;
    r14 = DYMsg(0, @selector(objectForKey:), @"consecutive_days");
    goto label_0x195da0;

label_0x195d9c: ;
    r15 = DYMsg(@[@"__serverData", @"__serverDataExtra", @"__clientData"], @selector(countByEnumeratingWithState:objects:count:), &local_0x30, &local_0x70, 16);
    if (!r15) goto label_0x195e7c;

label_0x195dc4: ;
    if ((*DYVal(v8)) == (*DYVal(v8))) goto label_0x195ddc;
    r16 = DYCallSDK(objc_enumerationMutation, @[@"__serverData", @"__serverDataExtra", @"__clientData"]);

label_0x195ddc: ;
    r17 = DYMsg(arg0, @selector(objectForKey:), v8[0]);
    r18 = DYMsg(v8[0], @selector(isEqual:), @"__clientData");
    if (!(r18 & 1)) goto label_0x195e1c;
    r19 = hook_or_fn_0x19b0b8(r17, 0);
    goto label_0x195e34;
    r20 = hook_or_fn_0x19ac88(r17, @[@"flame"]);
    if (r20 == r17) goto label_0x195e50;
    if (0) goto label_0x195e48;
    r21 = DYMsg(arg0, @selector(mutableCopy));
    r22 = DYMsg(r21, @selector(setObject:forKey:), r20, v8[0]);
    if ((0 + 1) < r15) goto label_0x195dc8;
    r23 = DYMsg(@[@"__serverData", @"__serverDataExtra", @"__clientData"], @selector(countByEnumeratingWithState:objects:count:), &local_0x30, &local_0x70, 16);
    if (r23) goto label_0x195dc4;
    goto label_0x195e80;

label_0x195e7c: ;

label_0x195e80: ;
    r24 = hook_or_fn_0x19ac88(((0 == 0) ? DYVal(arg0 ) : DYVal(0)), @"__clientData", @[@"flame"]);
    r25 = hook_or_fn_0x19b0b8(r24, (0 + 1), 0);
    if (r25 == arg0) goto label_0x195f04;
    r26 = hook_or_fn_0x195f30(r25, v8[0], 0);
    goto label_0x195f08;

label_0x195f04: ;
    if (stack_chk_guard != v8) goto label_0x195f2c;
    return r25;

label_0x195f2c: ;

label_0x195d3c: ;
label_0x195d48: ;
label_0x195d54: ;
label_0x195d64: ;
label_0x195da0: ;
label_0x195dc8: ;
label_0x195e1c: ;
label_0x195e34: ;
label_0x195e48: ;
label_0x195e50: ;
label_0x195ed0: ;
label_0x195f08: ;
label_0x195f0c: ;
label_0x195f10: ;
    return (DYVal)DYVal();
}

// [0x195f30..0x196014] // Refs: NSDictionary
DYVal hook_or_fn_0x195f30(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8;
    DYVal local_0x18, local_0x8;
    DYVal stack_chk_guard;
    if (!arg0) goto label_0x195ff8;
    r1 = DYMsg(arg1, @selector(account));
    r2 = DYMsg(r1, @selector(length));
    if (!r2) goto label_0x195ff4;
    r3 = DYMsg(arg1, @selector(conversation));
    r4 = DYMsg(r3, @selector(length));
    if (!r4) goto label_0x195ff8;
    r5 = DYMsg(arg1, @selector(account));
    r6 = DYMsg(arg1, @selector(conversation));
    r7 = DYMsg(objc_getClass("NSDictionary"), @selector(dictionaryWithObjects:forKeys:count:), &local_0x18, &local_0x8, 2);
    r8 = DYCallSDK(objc_setAssociatedObject, arg0, 0x88ba30, r7, 1);
    if (stack_chk_guard != stack_chk_guard) goto label_0x196010;
    return arg0;

label_0x196010: ;

label_0x195ff4: ;
label_0x195ff8: ;
    return (DYVal)DYVal();
}

// [0x196014..0x196088]
DYVal hook_or_fn_0x196014(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2;
    DYVal v0;
    if (!arg0) goto label_0x196084;
    if (!arg1) goto label_0x19607c;
    if (!(*DYVal(arg0))) goto label_0x19607c;
    if (!arg3) goto label_0x19607c;
    if (!arg2) goto label_0x19607c;
    if (!(*DYVal(arg1))) goto label_0x19607c;
    r1 = DYCallSDK(strcmp, arg0, arg2, arg2, arg3);
    if (!r1) goto label_0x19606c;
    goto label_0x19607c;
    r2 = DYCallSDK(strcmp, arg1, arg3, arg2, arg3);

label_0x19607c: ;

label_0x196084: ;
    return v0;

label_0x19606c: ;
    return (DYVal)DYVal();
}

// [0x196088..0x1961ac] // Refs: NSArray, NSMutableSet
DYVal hook_or_fn_0x196088(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12, r13, r14;
    DYVal local_0x8;
    DYVal stack_chk_guard, v30;
    r1 = DYMsg(arg0, @selector(length));
    if (!r1) goto label_0x19615c;
    r2 = DYMsg(arg1, @selector(length));
    if (!r2) goto label_0x19615c;
    r3 = hook_or_fn_0x191df0(r2, arg1, v30, arg3);
    r4 = DYMsg(arg0, @selector(isEqual:), r3);
    if (!r4) goto label_0x19615c;
    r5 = DYMsg(objc_getClass("NSArray"), @selector(arrayWithObjects:count:), &local_0x8, 2);
    r6 = hook_or_fn_0x1961ac(arg0, arg1, &local_0x8, 2);
    r7 = hook_or_fn_0x1963e8(r6, arg1, &local_0x8, 2);
    r8 = DYCallSDK(objc_sync_enter, r7, arg1, &local_0x8, 2);
    if (((r6 == 0) & 1)) goto label_0x19617c;
    if (g_data_0x88ba20) goto label_0x196150;
    r9 = DYMsg(objc_getClass("NSMutableSet"), @selector(set));
    g_data_0x88ba20 = r9;
    r10 = DYMsg(g_data_0x88ba20, @selector(addObject:), r5);
    goto label_0x196184;

label_0x19615c: ;
    if (stack_chk_guard != stack_chk_guard) goto label_0x196194;
    return 0;
    r11 = DYMsg(0, @selector(containsObject:), r5);
    r12 = DYCallSDK(objc_sync_exit, r7, r5);
    goto label_0x196160;

label_0x196194: ;
    r13 = DYCallSDK(objc_sync_exit, r7);
    goto label_0x1961a8;
    r14 = __Unwind_Resume(r13);

label_0x196150: ;
label_0x196160: ;
label_0x19617c: ;
label_0x196184: ;
label_0x1961a8: ;
    return (DYVal)DYVal();
}

// [0x1961ac..0x19632c] // Refs: NSNumber
DYVal hook_or_fn_0x1961ac(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12, r13, r14, r15, r16;
    DYVal r17, r18, r19, r20, r21;
    DYVal local_0xc;
    DYVal v30;
    r1 = DYMsg(arg0, @selector(length));
    if (!r1) goto label_0x196300;
    r2 = DYMsg(arg1, @selector(length));
    if (!r2) goto label_0x196300;
    r3 = hook_or_fn_0x191df0(r2, arg1, v30, arg3);
    r4 = DYMsg(arg0, @selector(isEqual:), r3);
    if (!r4) goto label_0x196310;
    r5 = hook_or_fn_0x190cc4(@"spark.enabled", arg1, r3, arg3);
    if (!r5) goto label_0x196300;
    r6 = hook_or_fn_0x19632c(arg0, arg1, r3, arg3);
    r7 = DYMsg(r6, @selector(objectForKeyedSubscript:), @"enabled");
    r8 = DYMsg(objc_getClass("NSNumber"), @selector(class));
    r9 = DYCallSDK(objc_opt_isKindOfClass, r7, r8, @"enabled", arg3);
    if (!(r9 & 1)) goto label_0x19630c;
    r10 = DYMsg(r6, @selector(objectForKeyedSubscript:), @"enabled");
    r11 = DYMsg(r10, @selector(boolValue));
    if (!r11) goto label_0x196310;
    r12 = DYMsg(r6, @selector(objectForKeyedSubscript:), @"lit");
    r13 = DYMsg(objc_getClass("NSNumber"), @selector(class));
    r14 = DYCallSDK(objc_opt_isKindOfClass, r12, r13, @"lit", arg3);
    if (!(r14 & 1)) goto label_0x19630c;
    r15 = DYMsg(r6, @selector(objectForKeyedSubscript:), @"days");
    r16 = DYMsg(objc_getClass("NSNumber"), @selector(class));
    r17 = DYCallSDK(objc_opt_isKindOfClass, r15, r16, @"days", arg3);
    if (!(r17 & 1)) goto label_0x196308;
    r18 = DYMsg(r6, @selector(objectForKeyedSubscript:), @"days");
    r19 = DYMsg(r18, @selector(stringValue));
    r20 = DYMsg(r19, @selector(UTF8String));
    r21 = hook_or_fn_0x194758(r20, &local_0xc, @"days", arg3);
    if (!r21) goto label_0x196310;
    goto label_0x196314;

label_0x196300: ;
    goto label_0x196318;

label_0x196310: ;
    return 0;

label_0x196308: ;
label_0x19630c: ;
label_0x196314: ;
label_0x196318: ;
    return (DYVal)DYVal();
}

// [0x19632c..0x1963e8] // Refs: NSDictionary
DYVal hook_or_fn_0x19632c(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9;
    DYVal cond;
    r1 = DYMsg(arg0, @selector(length));
    if (!r1) goto label_0x1963a8;
    r2 = DYMsg(arg1, @selector(length));
    if (!r2) goto label_0x1963d4;
    r3 = hook_or_fn_0x1948e0(r2, arg1, arg2, arg3);
    r4 = DYMsg(r3, @selector(objectForKeyedSubscript:), arg0);
    r5 = DYMsg(objc_getClass("NSDictionary"), @selector(class));
    r6 = DYCallSDK(objc_opt_isKindOfClass, r4, r5, arg0, arg3);
    if (!(r6 & 1)) goto label_0x1963b0;
    r7 = DYMsg(r4, @selector(objectForKeyedSubscript:), arg1);
    goto label_0x1963b4;
    goto label_0x1963d4;

label_0x1963b0: ;

label_0x1963b4: ;
    r8 = DYMsg(objc_getClass("NSDictionary"), @selector(class));
    r9 = DYCallSDK(objc_opt_isKindOfClass, 0, r8);
    return ((cond != 0) ? DYVal(0 ) : DYVal(NSDictionary0__struct));

label_0x1963a8: ;
label_0x1963d4: ;
    return (DYVal)DYVal();
}

// [0x1963e8..0x196434]
DYVal hook_or_fn_0x1963e8(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1;
    if (g_data_0x88d4a8 != -1) goto label_0x19641c;

label_0x196404: ;
    return g_data_0x88d4a0;

label_0x19641c: ;
    r1 = DYCallSDK(dispatch_once, 0x88d4a8, __global_block_0x196434);
    goto label_0x196404;
    return (DYVal)DYVal();
}

// [0x196434..0x196460] // GlobalBlock struct @ 0x73f6a0 | Refs: NSObject
DYVal __global_block_invoke_0x196434(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1;
    r1 = DYMsg(objc_getClass("NSObject"), @selector(new));
    g_data_0x88d4a0 = r1;
    return g_data_0x88d4a0;
}

// [0x196460..0x196758] // Refs: NSArray, NSDictionary, NSMutableDictionary, NSNull
DYVal hook_or_fn_0x196460(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12, r13, r14, r15, r16;
    DYVal r17, r18, r19, r20, r21, r22, r23, r24, r25, r26;
    DYVal local_0x30, local_0x70, local_0xb0;
    DYVal stack_chk_guard, v29, v30, v8;
    if (!arg1) goto label_0x196528;
    r1 = DYMsg(objc_getClass("NSNull"), @selector(null));
    if (arg1 == r1) goto label_0x196528;
    r2 = hook_or_fn_0x190d78(arg1, @"originURL", arg2, v30);
    r3 = hook_or_fn_0x197068(arg0, r2, arg2, v30);
    if (!r3) goto label_0x196530;
    r4 = hook_or_fn_0x190d78(arg1, @"schemaParams", arg2, v30);
    if (!r4) goto label_0x196538;
    r5 = hook_or_fn_0x190d78(r4, @"originURL", arg2, v30);
    r6 = hook_or_fn_0x197068(arg0, r5, arg2, v30);
    if (!r6) goto label_0x196720;
    goto label_0x196554;

label_0x196528: ;
    goto label_0x196734;

label_0x196530: ;
    goto label_0x196734;
    r7 = DYMsg(objc_getClass("NSNull"), @selector(null));

label_0x196554: ;
    r8 = DYMsg(objc_getClass("NSArray"), @selector(arrayWithObjects:count:), (v29 - 0xf0), 2);
    if (r4) goto label_0x196578;

label_0x196578: ;
    r9 = DYMsg(r8, @selector(countByEnumeratingWithState:objects:count:), &local_0x70, (v29 - 0xe0), 16);
    if (!r9) goto label_0x196728;

label_0x196594: ;
    if ((*DYVal(v8)) == (*DYVal(v8))) goto label_0x1965a8;
    r10 = DYCallSDK(objc_enumerationMutation, r8);

label_0x1965a8: ;
    r11 = DYMsg(objc_getClass("NSNull"), @selector(null));
    if (v8[0] == r11) goto label_0x1966e4;
    r12 = hook_or_fn_0x190d78(v8[0], @"queryItems");
    if (!r12) goto label_0x196608;
    r13 = DYMsg(objc_getClass("NSDictionary"), @selector(class));
    r14 = DYCallSDK(objc_opt_isKindOfClass, r12, r13);
    if (!(r14 & 1)) goto label_0x196710;
    r15 = hook_or_fn_0x197240(arg0, r12, arg2);
    if (!r15) goto label_0x196710;

label_0x196608: ;
    r16 = DYMsg(objc_getClass("NSMutableDictionary"), @selector(dictionary));
    r17 = DYMsg(@[@"channel", @"bundle"], @selector(countByEnumeratingWithState:objects:count:), &local_0x30, &local_0xb0, 16);
    if (!r17) goto label_0x1966b8;

label_0x196640: ;
    if ((*DYVal(v8)) == @selector(iconOnlyMode)) goto label_0x196658;
    r18 = DYCallSDK(objc_enumerationMutation, @[@"channel", @"bundle"]);

label_0x196658: ;
    r19 = hook_or_fn_0x190d78(v8[0], v8[0]);
    if (!r19) goto label_0x196684;
    r20 = DYMsg(objc_getClass("NSString"), @selector(class));
    r21 = DYCallSDK(objc_opt_isKindOfClass, r19, r20);
    if (!(r21 & 1)) goto label_0x196704;
    r22 = DYMsg(r19, @selector(length));
    if (!r22) goto label_0x196694;
    r23 = DYMsg(r16, @selector(setObject:forKeyedSubscript:), r19, v8[0]);
    if ((0 + 1) < r17) goto label_0x196644;
    r24 = DYMsg(@[@"channel", @"bundle"], @selector(countByEnumeratingWithState:objects:count:), &local_0x30, &local_0xb0, 16);
    if (r24) goto label_0x196640;
    r25 = hook_or_fn_0x197240(arg0, r16, r19, &local_0xb0);
    if (!r25) goto label_0x196714;
    if ((0 + 1) < r9) goto label_0x19659c;
    r26 = DYMsg(r24, @selector(countByEnumeratingWithState:objects:count:), &local_0x70, (v29 - 0xe0), 16);
    if (r26) goto label_0x196594;
    goto label_0x196718;

label_0x196714: ;

label_0x196718: ;
    goto label_0x19672c;

label_0x196720: ;
    goto label_0x196730;

label_0x196728: ;
    if (stack_chk_guard != v8) goto label_0x196754;
    return 1;

label_0x196754: ;

label_0x196538: ;
label_0x19659c: ;
label_0x196644: ;
label_0x196684: ;
label_0x196694: ;
label_0x1966b8: ;
label_0x1966e4: ;
label_0x196704: ;
label_0x196710: ;
label_0x19672c: ;
label_0x196730: ;
label_0x196734: ;
    return (DYVal)DYVal();
}

// [0x196758..0x1967dc] // Refs: NSString, NSURL
DYVal hook_or_fn_0x196758(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6, r7;
    r1 = DYMsg(objc_getClass("NSString"), @selector(class));
    r2 = DYCallSDK(objc_opt_isKindOfClass, arg0, r1, arg2, arg3);
    if (!(r2 & 1)) goto label_0x19678c;
    r3 = DYMsg(arg0, @selector(length));
    goto label_0x1967cc;

label_0x19678c: ;
    r4 = DYMsg(objc_getClass("NSURL"), @selector(class));
    r5 = DYCallSDK(objc_opt_isKindOfClass, arg0, r4);
    if (!(r5 & 1)) goto label_0x1967c8;
    r6 = DYMsg(arg0, @selector(absoluteString));
    r7 = DYMsg(r6, @selector(length));
    goto label_0x1967cc;

label_0x1967c8: ;
    return 0;

label_0x1967cc: ;
    return (DYVal)DYVal();
}

// [0x1967dc..0x1969a8]
DYVal hook_or_fn_0x1967dc(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12, r13, r14, r15, r16;
    DYVal r17, r18, r19, r20;
    DYVal v30;
    r1 = hook_or_fn_0x1951b0(arg0, arg1, v30, arg3);
    if (!r1) goto label_0x196958;
    r2 = DYMsg(arg0, @selector(account));
    r3 = DYMsg(r2, @selector(UTF8String));
    r4 = DYMsg(arg0, @selector(conversation));
    r5 = DYMsg(r4, @selector(UTF8String));
    r6 = hook_or_fn_0x191df0(r5, arg1, v30, arg3);
    r7 = DYMsg(r6, @selector(UTF8String));
    r8 = DYMsg(arg1, @selector(objectForKeyedSubscript:), @"conversation_id");
    r9 = DYMsg(r8, @selector(UTF8String));
    r10 = DYMsg(arg0, @selector(channel));
    r11 = DYMsg(r10, @selector(UTF8String));
    r12 = DYMsg(arg0, @selector(bundle));
    r13 = DYMsg(r12, @selector(UTF8String));
    r14 = DYMsg(arg1, @selector(objectForKeyedSubscript:), @"channel");
    r15 = DYMsg(r14, @selector(UTF8String));
    r16 = DYMsg(arg1, @selector(objectForKeyedSubscript:), @"bundle");
    r17 = DYMsg(r16, @selector(UTF8String));
    r18 = hook_or_fn_0x196014(r17, arg1, r7, r9);
    if (!r11) goto label_0x196974;
    if (!r18) goto label_0x196974;
    if (!r13) goto label_0x196974;
    if (!(*DYVal(r11))) goto label_0x196974;
    if (!r17) goto label_0x196974;
    if (!r15) goto label_0x196974;
    if (!(*DYVal(r13))) goto label_0x196974;
    r19 = DYCallSDK(strcmp, r11, r15, r7, r9);
    if (!r19) goto label_0x196960;
    goto label_0x196974;

label_0x196958: ;
    goto label_0x196994;

label_0x196960: ;
    r20 = DYCallSDK(strcmp, r13, r17);
    return (r20 == 0);

label_0x196974: ;
label_0x196994: ;
    return (DYVal)DYVal();
}

// [0x1969a8..0x196b5c] // Refs: IESIMConversationUtility, NSThread
DYVal hook_or_fn_0x1969a8(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12, r13, r14, r15, r16;
    DYVal r17, r18;
    DYVal local_0x0, local_0x48;
    DYVal stack_chk_guard, v8;
    r1 = DYMsg(objc_getClass("NSThread"), @selector(isMainThread));
    if (!arg1) goto label_0x196b34;
    if (!r1) goto label_0x196b34;
    r2 = DYMsg(g_data_0x88ba18, @selector(reverseObjectEnumerator));
    r3 = DYMsg(r2, @selector(countByEnumeratingWithState:objects:count:), &local_0x0, &local_0x48, 16);
    if (!r3) goto label_0x196a2c;

label_0x1969f8: ;
    if ((*DYVal(v8)) == g_data_0x88b000) goto label_0x196a08;
    r4 = DYCallSDK(objc_enumerationMutation, r2);
    r5 = hook_or_fn_0x1967dc((*DYVal(v8))[0], arg1);
    if ((r5 & 1)) goto label_0x196b00;
    if ((0 + 1) < r3) goto label_0x1969fc;
    r6 = DYMsg(r2, @selector(countByEnumeratingWithState:objects:count:), &local_0x0, &local_0x48, 16);
    if (r6) goto label_0x1969f8;
    r7 = DYMsg(arg1, @selector(objectForKeyedSubscript:), @"channel");
    r8 = DYMsg(r7, @selector(isEqual:), @"im_flame_reactlynx");
    if (!r8) goto label_0x196b2c;
    r9 = DYMsg(arg1, @selector(objectForKeyedSubscript:), @"bundle");
    r10 = DYMsg(r9, @selector(isEqual:), @"react_popup_fire_achievement/template.js");
    if (!r10) goto label_0x196b50;
    r11 = DYCallSDK(NSSelectorFromString, @"conversationForIdentifier:", arg1, @"react_popup_fire_achievement/template.js", &local_0x48);
    r12 = DYCallSDK(class_getClassMethod, DYCallSDK(NSClassFromString, @"IESIMConversationUtility"), r11, @"react_popup_fire_achievement/template.js", &local_0x48);
    r13 = hook_or_fn_0x194f90(r12, 64, "@", &local_0x48);
    if (!r13) goto label_0x196b50;
    r14 = DYMsg(arg1, @selector(objectForKeyedSubscript:), @"conversation_id");
    r15 = DYMsg(DYCallSDK(NSClassFromString, @"IESIMConversationUtility"), r11, r14);
    r16 = hook_or_fn_0x196b5c(r15, arg0, arg1, &local_0x48);
    goto label_0x196b30;

label_0x196b00: ;
    r17 = DYMsg(r14, @selector(nativeConversation));
    r18 = hook_or_fn_0x196b5c(r17, arg0, arg1);
    goto label_0x196b30;

label_0x196b2c: ;
    if (stack_chk_guard != v8) goto label_0x196b58;
    return 0;

label_0x196b50: ;
    goto label_0x196b34;

label_0x196b58: ;

label_0x1969fc: ;
label_0x196a08: ;
label_0x196a2c: ;
label_0x196b30: ;
label_0x196b34: ;
    return (DYVal)DYVal();
}

// [0x196b5c..0x196c68] // Refs: DY778SparkPanelBinding
DYVal hook_or_fn_0x196b5c(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12, r13, r14;
    DYVal v30;
    r1 = hook_or_fn_0x194d7c(arg0, arg1, arg2, v30);
    r2 = hook_or_fn_0x196c68(arg0, arg1, arg2, v30);
    if (!arg2) goto label_0x196c44;
    r3 = DYMsg(r1, @selector(length));
    if (!r3) goto label_0x196c44;
    r4 = DYMsg(arg2, @selector(objectForKeyedSubscript:), @"conversation_id");
    r5 = DYMsg(r2, @selector(isEqual:), r4);
    if (!r5) goto label_0x196c44;
    r6 = DYMsg(objc_getClass("DY778SparkPanelBinding"), @selector(new));
    r7 = DYMsg(r6, @selector(setAccount:), r1);
    r8 = DYMsg(r6, @selector(setConversation:), r2);
    r9 = DYMsg(r6, @selector(setNativeConversation:), arg0);
    r10 = DYMsg(r6, @selector(setSchema:), arg1);
    r11 = DYMsg(arg2, @selector(objectForKeyedSubscript:), @"channel");
    r12 = DYMsg(r6, @selector(setChannel:), r11);
    r13 = DYMsg(arg2, @selector(objectForKeyedSubscript:), @"bundle");
    r14 = DYMsg(r6, @selector(setBundle:), r13);
    goto label_0x196c48;

label_0x196c44: ;
    return 0;

label_0x196c48: ;
    return (DYVal)DYVal();
}

// [0x196c68..0x196ecc] // Refs: NSNumber
DYVal hook_or_fn_0x196c68(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12, r13, r14, r15, r16;
    DYVal r17, r18, r19, r20, r21, r22, r23, r24, r25, r26;
    if (!arg0) goto label_0x196cd4;
    r1 = hook_or_fn_0x190d78(arg0, @"con", arg2, arg3);
    r2 = hook_or_fn_0x190d78(arg0, @"conversationID", arg2, arg3);
    r3 = hook_or_fn_0x191d50(r2, @"conversationID", arg2, arg3);
    if (!r3) goto label_0x196cdc;
    goto label_0x196d04;

label_0x196cd4: ;
    goto label_0x196ebc;
    r4 = hook_or_fn_0x190d78(arg0, @"identifier");
    r5 = hook_or_fn_0x191d50(r4, @"identifier");
    r6 = hook_or_fn_0x190d78(r1, @"identifier");
    r7 = hook_or_fn_0x191d50(r6, @"identifier");
    r8 = DYMsg(r5, @selector(length));
    if (!r8) goto label_0x196d4c;
    r9 = DYMsg(r7, @selector(length));
    if (!r9) goto label_0x196d4c;
    r10 = DYMsg(r5, @selector(isEqual:), r7);
    if (!r10) goto label_0x196dc0;

label_0x196d4c: ;
    r11 = hook_or_fn_0x190d78(arg0, @"conversationID");
    r12 = hook_or_fn_0x191d50(r11, @"conversationID");
    if (!r12) goto label_0x196d88;
    goto label_0x196e0c;
    r13 = hook_or_fn_0x190d78(arg0, @"identifier");
    r14 = hook_or_fn_0x191d50(r13, @"identifier");
    if (!r14) goto label_0x196dc8;
    goto label_0x196e04;

label_0x196dc0: ;
    goto label_0x196eb0;
    r15 = hook_or_fn_0x190d78(arg0, @"con");
    r16 = hook_or_fn_0x190d78(r15, @"identifier");
    r17 = hook_or_fn_0x191d50(r16, @"identifier");
    r18 = DYMsg(r17, @selector(length));
    if (!r18) goto label_0x196e28;
    r19 = DYMsg(r17, @selector(length));
    if (r19 <= 0x200) goto label_0x196e30;

label_0x196e28: ;
    goto label_0x196eac;
    r20 = hook_or_fn_0x190d78(arg0, @"con");
    r21 = hook_or_fn_0x190d78(((r20 == 0) ? DYVal(arg0 ) : DYVal(r20)), @"type");
    r22 = DYMsg(objc_getClass("NSNumber"), @selector(class));
    r23 = DYCallSDK(objc_opt_isKindOfClass, r21, r22);
    if (!(r23 & 1)) goto label_0x196e88;
    r24 = DYMsg(r21, @selector(unsignedIntegerValue));
    if (r24 == 2) goto label_0x196ea4;
    r25 = DYMsg(r17, @selector(UTF8String));
    r26 = hook_or_fn_0x196ecc(r25, 0, 0, 0);
    return ((r26 != 0) ? DYVal(r17 ) : DYVal(0));

label_0x196cdc: ;
label_0x196d04: ;
label_0x196d88: ;
label_0x196dc8: ;
label_0x196e04: ;
label_0x196e0c: ;
label_0x196e30: ;
label_0x196e88: ;
label_0x196ea4: ;
label_0x196eac: ;
label_0x196eb0: ;
label_0x196ebc: ;
    return (DYVal)DYVal();
}

// [0x196ecc..0x197068]
DYVal hook_or_fn_0x196ecc(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1;
    DYVal cond, stack_chk_guard, v10, v11, v12, v13, v14, v23, v24, v25, v26, v4, v8, w14, w15, w9;
    if (!arg0) goto label_0x197000;
    if (!(*DYVal(arg0))) goto label_0x196ffc;
    if (!(*DYVal(arg0))) goto label_0x196f94;

label_0x196f1c: ;
    if (!v11) goto label_0x196ffc;
    if (cond != 0) goto label_0x196f5c;
    if (v12[v8] == 0) goto label_0x196ffc;
    if (w9 != 45) goto label_0x196f50;
    if (v8) goto label_0x196f50;
    if (v12[v8] == 1) goto label_0x196ffc;

label_0x196f50: ;
    v13[(v8 + 1)] = v10;
    goto label_0x196f88;

label_0x196f5c: ;
    if (w15 > -11) goto label_0x196f7c;
    if (w14 != 45) goto label_0x197000;
    if (v8) goto label_0x197000;
    if (v14) goto label_0x197000;

label_0x196f7c: ;
    v12[v8] = (v12[v8] + 1);

label_0x196f88: ;
    if (w14) goto label_0x196f1c;

label_0x196f94: ;
    if (v8 != 3) goto label_0x197000;
    if (v23 != 0) goto label_0x197000;
    if ((*DYVal(v8)) != 49) goto label_0x197000;
    if (v26 > 32) goto label_0x197000;
    if (v23 > 32) goto label_0x197000;
    if ((*DYVal(v25)) == 48) goto label_0x196ffc;
    if ((*DYVal(v24)) != 48) goto label_0x197024;

label_0x196ffc: ;
    if (stack_chk_guard != stack_chk_guard) goto label_0x197064;
    return 0;

label_0x197024: ;
    if (v26 != v23) goto label_0x19703c;
    r1 = DYCallSDK(memcmp, v25, v24, v23);
    if (!r1) goto label_0x197000;

label_0x19703c: ;
    if (!arg1) goto label_0x197044;
    *arg1 = v25;

label_0x197044: ;
    if (!arg2) goto label_0x19704c;
    *arg2 = v26;

label_0x19704c: ;
    if (!arg3) goto label_0x197054;
    *arg3 = v24;

label_0x197054: ;
    if (!v4) goto label_0x19705c;
    *v4 = v23;

label_0x19705c: ;
    goto label_0x197000;

label_0x197064: ;

label_0x197000: ;
    return (DYVal)DYVal();
}

// [0x197068..0x197240] // Refs: NSMutableDictionary, NSURLComponents
DYVal hook_or_fn_0x197068(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12, r13, r14, r15, r16;
    DYVal r17, r18;
    DYVal local_0x20, local_0x60;
    DYVal stack_chk_guard, v30, v8;
    if (!arg1) goto label_0x1971ec;
    r1 = hook_or_fn_0x196758(arg1, arg1, arg2, v30);
    r2 = DYMsg(r1, @selector(length));
    if (!r2) goto label_0x1971f4;
    r3 = DYMsg(objc_getClass("NSURLComponents"), @selector(componentsWithString:), r1);
    if (!r3) goto label_0x1971fc;
    r4 = DYMsg(objc_getClass("NSMutableDictionary"), @selector(dictionary));
    r5 = DYMsg(r3, @selector(queryItems));
    r6 = DYMsg(r5, @selector(countByEnumeratingWithState:objects:count:), &local_0x20, &local_0x60, 16);
    if (!r6) goto label_0x1971d0;

label_0x19710c: ;
    if ((*DYVal(v8)) == @selector(iconOnlyMode)) goto label_0x19711c;
    r7 = DYCallSDK(objc_enumerationMutation, r5);
    r8 = DYMsg((*DYVal(v8))[0], @selector(name));
    r9 = DYMsg(@[@"conversation_id", @"channel", @"bundle"], @selector(containsObject:), r8);
    if (!r9) goto label_0x1971b8;
    r10 = DYMsg((*DYVal(v8))[0], @selector(value));
    r11 = DYMsg(r10, @selector(length));
    if (!r11) goto label_0x197204;
    r12 = DYMsg((*DYVal(v8))[0], @selector(name));
    r13 = DYMsg(r4, @selector(objectForKeyedSubscript:), r12);
    if (r13) goto label_0x197208;
    r14 = DYMsg((*DYVal(v8))[0], @selector(value));
    r15 = DYMsg((*DYVal(v8))[0], @selector(name));
    r16 = DYMsg(r4, @selector(setObject:forKeyedSubscript:), r14, r15);
    if ((0 + 1) < r6) goto label_0x197110;
    r17 = DYMsg(r5, @selector(countByEnumeratingWithState:objects:count:), &local_0x20, &local_0x60, 16);
    if (r17) goto label_0x19710c;
    r18 = hook_or_fn_0x197240((0 + 1), r4, arg2, &local_0x60);
    goto label_0x197214;

label_0x1971ec: ;
    goto label_0x197224;

label_0x1971f4: ;
    goto label_0x197220;

label_0x1971fc: ;
    goto label_0x19721c;
    if (stack_chk_guard != v8) goto label_0x19723c;
    return 0;

label_0x19723c: ;

label_0x197110: ;
label_0x19711c: ;
label_0x1971b8: ;
label_0x1971d0: ;
label_0x197204: ;
label_0x197208: ;
label_0x197214: ;
label_0x19721c: ;
label_0x197220: ;
label_0x197224: ;
    return (DYVal)DYVal();
}

// [0x197240..0x1973f0] // Refs: NSDictionary, NSNull, NSString
DYVal hook_or_fn_0x197240(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12, r13, r14, r15, r16;
    DYVal r17, r18;
    DYVal local_0x10, local_0x50;
    DYVal stack_chk_guard, v30, v8;
    r1 = DYMsg(objc_getClass("NSDictionary"), @selector(class));
    r2 = DYCallSDK(objc_opt_isKindOfClass, arg1, r1, arg2, v30);
    if (!(r2 & 1)) goto label_0x1973b8;
    r3 = DYMsg(@[@"conversation_id", @"channel", @"bundle"], @selector(countByEnumeratingWithState:objects:count:), &local_0x10, &local_0x50, 16);
    if (!r3) goto label_0x1973d0;

label_0x19728c: ;
    if ((*DYVal(v8)) == (*1)) goto label_0x1972a4;
    r4 = DYCallSDK(objc_enumerationMutation, @[@"conversation_id", @"channel", @"bundle"]);

label_0x1972a4: ;
    r5 = DYMsg(arg1, @selector(objectForKeyedSubscript:), v8[0]);
    if (!r5) goto label_0x197398;
    r6 = DYMsg(arg1, @selector(objectForKeyedSubscript:), v8[0]);
    r7 = DYMsg(objc_getClass("NSNull"), @selector(null));
    if (r6 == r7) goto label_0x1973c8;
    r8 = hook_or_fn_0x191d50(r6, v8[0]);
    r9 = DYMsg(r8, @selector(length));
    if (!r9) goto label_0x1973c4;
    r10 = DYMsg(v8[0], @selector(isEqual:), @"conversation_id");
    if ((r10 & 1)) goto label_0x19732c;
    r11 = DYMsg(objc_getClass("NSString"), @selector(class));
    r12 = DYCallSDK(objc_opt_isKindOfClass, r6, r11, @"conversation_id");
    if (!(r12 & 1)) goto label_0x1973c4;

label_0x19732c: ;
    *arg2 = 1;
    r13 = DYMsg(arg0, @selector(objectForKeyedSubscript:), v8[0]);
    r14 = DYMsg(r13, @selector(UTF8String));
    r15 = DYMsg(r8, @selector(UTF8String));
    if (!r14) goto label_0x197384;
    if (!r15) goto label_0x197384;
    if (!(*DYVal(r14))) goto label_0x197384;
    if (!(*DYVal(r15))) goto label_0x197384;
    r16 = DYCallSDK(strcmp, r14, r15, v8[0]);
    if (r16) goto label_0x1973c0;

label_0x197384: ;
    r17 = DYMsg(arg0, @selector(setObject:forKeyedSubscript:), r8, v8[0]);
    if ((0 + 1) < r3) goto label_0x197290;
    r18 = DYMsg(@[@"conversation_id", @"channel", @"bundle"], @selector(countByEnumeratingWithState:objects:count:), &local_0x10, &local_0x50, 16);
    if (r18) goto label_0x19728c;
    goto label_0x1973d0;
    if (stack_chk_guard != 1) goto label_0x1973ec;
    return 0;

label_0x1973ec: ;

label_0x197290: ;
label_0x197398: ;
label_0x1973b8: ;
label_0x1973c0: ;
label_0x1973c4: ;
label_0x1973c8: ;
label_0x1973d0: ;
    return (DYVal)DYVal();
}

// [0x1973f0..0x197468] // Refs: NSMutableDictionary
DYVal hook_or_fn_0x1973f0(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4;
    DYVal local_0xf;
    r1 = DYMsg(objc_getClass("NSMutableDictionary"), @selector(dictionary));
    r2 = hook_or_fn_0x197068(r1, arg0, &local_0xf, arg3);
    if (!r2) goto label_0x197454;
    r3 = DYMsg(r1, @selector(count));
    if (r3 != 3) goto label_0x197454;
    r4 = DYMsg(r1, @selector(copy));
    goto label_0x197458;

label_0x197454: ;
    return 0;

label_0x197458: ;
    return (DYVal)DYVal();
}

// [0x197468..0x1974b0]
DYVal hook_or_fn_0x197468(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2;
    r1 = hook_or_fn_0x1973f0(arg0, arg1, arg2, arg3);
    r2 = hook_or_fn_0x1969a8(arg0, r1, arg2, arg3);
    return r2;
}

// [0x1974b0..0x1975c8] // Refs: TIMXOModel
DYVal hook_or_fn_0x1974b0(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10;
    r1 = hook_or_fn_0x190d78(arg0, @"con", arg2, arg3);
    if (!DYCallSDK(NSClassFromString, @"TIMXOModel")) goto label_0x19759c;
    r2 = DYCallSDK(objc_opt_isKindOfClass, ((r1 == 0) ? DYVal(arg0 ) : DYVal(r1)), DYCallSDK(NSClassFromString, @"TIMXOModel"), arg2, arg3);
    if (!(r2 & 1)) goto label_0x19759c;
    r3 = DYCallSDK(class_getInstanceVariable, DYCallSDK(NSClassFromString, @"TIMXOModel"), "_r", arg2, arg3);
    if (!r3) goto label_0x19759c;
    r4 = DYCallSDK(ivar_getTypeEncoding, r3, "_r", arg2, arg3);
    if (!r4) goto label_0x19759c;
    if ((*DYVal(r4)) != 64) goto label_0x19759c;
    r5 = DYCallSDK(object_getIvar, ((r1 == 0) ? DYVal(arg0 ) : DYVal(r1)), r3, arg2, arg3);
    r6 = hook_or_fn_0x190d78(r5, @"config", arg2, arg3);
    r7 = hook_or_fn_0x190d78(r6, @"uid", arg2, arg3);
    r8 = hook_or_fn_0x191d50(r7, @"uid", arg2, arg3);
    r9 = DYMsg(r8, @selector(length));
    if (!r9) goto label_0x1975b4;
    r10 = DYMsg(r8, @selector(isEqualToString:), @"0");
    goto label_0x1975b8;

label_0x19759c: ;
    return 0;

label_0x1975b4: ;
    goto label_0x1975a0;

label_0x1975a0: ;
label_0x1975b8: ;
    return (DYVal)DYVal();
}

// [0x1975c8..0x197648]
DYVal hook_or_fn_0x1975c8(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3;
    DYVal local_0x7;
    DYVal stack_chk_guard;
    r1 = hook_or_fn_0x197648(arg0, arg1, &local_0x7, arg3);
    if (!r1) goto label_0x197634;
    if (!arg2) goto label_0x197614;
    if (!(*DYVal(arg2))) goto label_0x197614;
    r2 = DYCallSDK(strcmp, arg2, arg1, &local_0x7, arg3);
    if (!r2) goto label_0x197614;
    goto label_0x197634;

label_0x197614: ;
    if (!arg3) goto label_0x197630;
    if (!(*DYVal(arg3))) goto label_0x197630;
    r3 = DYCallSDK(strcmp, arg3, &local_0x7);
    goto label_0x197634;

label_0x197630: ;
    if (stack_chk_guard != stack_chk_guard) goto label_0x197644;
    return 1;

label_0x197644: ;

label_0x197634: ;
    return (DYVal)DYVal();
}

// [0x197648..0x197710]
DYVal hook_or_fn_0x197648(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5;
    DYVal local_0x10, local_0x18, local_0x8;
    DYVal v0, v20, v8;
    if (!arg1) goto label_0x1976d4;
    if (!(*DYVal(arg1))) goto label_0x1976c8;
    r1 = hook_or_fn_0x196ecc(arg0, &local_0x18, &local_0x8, &local_0x10);
    if (!r1) goto label_0x1976cc;
    r2 = DYCallSDK(strlen, arg1, &local_0x18, &local_0x8, &local_0x10);
    if (r2 != v20) goto label_0x1976ac;
    r3 = DYCallSDK(memcmp, arg1, &local_0x18, r2, &local_0x10);
    if (!r3) goto label_0x1976d8;

label_0x1976ac: ;
    if (r2 != v8) goto label_0x1976c8;
    r4 = DYCallSDK(memcmp, arg1, r2);
    if (!r4) goto label_0x1976e4;

label_0x1976c8: ;

label_0x1976cc: ;
    return v0;
    return 0;

label_0x1976d8: ;
    goto label_0x1976e8;

label_0x1976e4: ;

label_0x1976e8: ;
    if (!(*DYVal(v8))) goto label_0x1976cc;
    if (v20 > 32) goto label_0x1976cc;
    r5 = DYCallSDK(memcpy, arg2, (*DYVal(v8)), v20);
    arg2[v20] = 0;
    goto label_0x1976cc;

label_0x1976d4: ;
    return (DYVal)DYVal();
}

// [0x197710..0x197714] // GlobalBlock struct @ 0x73f750
DYVal __global_block_invoke_0x197710(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    return hook_or_fn_0x194938(arg0, arg1, arg2, arg3);
}

// [0x197714..0x1978d0] // Refs: DAITheme, UIFont, UIListContentConfiguration, UITableViewCell
DYVal hook_or_fn_0x197714(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12, r13, r14, r15, r16;
    DYVal r17, r18, r19, r20, r21, r22, r23, r24, r25;
    r1 = DYMsg(DYMsg(objc_getClass("UITableViewCell"), @selector(alloc)), @selector(initWithStyle:reuseIdentifier:), 3, 0);
    r2 = DYMsg(objc_getClass("DAITheme"), @selector(cardBg));
    r3 = DYMsg(r1, @selector(setBackgroundColor:), r2);
    r4 = DYMsg(objc_getClass("UIListContentConfiguration"), @selector(subtitleCellConfiguration));
    r5 = DYMsg(r4, @selector(setText:), arg0);
    r6 = DYMsg(r4, @selector(setSecondaryText:), arg1);
    r7 = DYMsg(objc_getClass("UIFont"), @selector(systemFontOfSize:weight:), arg1, 0);
    r8 = DYMsg(r4, @selector(textProperties));
    r9 = DYMsg(r8, @selector(setFont:), r7);
    r10 = DYMsg(objc_getClass("UIFont"), @selector(systemFontOfSize:weight:), r7, 0);
    r11 = DYMsg(r4, @selector(secondaryTextProperties));
    r12 = DYMsg(r11, @selector(setFont:), r10);
    r13 = DYMsg(r4, @selector(textProperties));
    r14 = DYMsg(r13, @selector(setNumberOfLines:), 0);
    r15 = DYMsg(r4, @selector(secondaryTextProperties));
    r16 = DYMsg(r15, @selector(setNumberOfLines:), 0);
    r17 = DYMsg(objc_getClass("DAITheme"), @selector(primaryText));
    r18 = DYMsg(r4, @selector(textProperties));
    r19 = DYMsg(r18, @selector(setColor:), r17);
    r20 = DYMsg(objc_getClass("DAITheme"), @selector(secondaryText));
    r21 = DYMsg(r4, @selector(secondaryTextProperties));
    r22 = DYMsg(r21, @selector(setColor:), r20);
    r23 = DYMsg(r4, @selector(setDirectionalLayoutMargins:), r20);
    r24 = DYMsg(r1, @selector(setContentConfiguration:), r4);
    r25 = DYMsg(r1, @selector(setAccessoryType:), arg2);
    return r1;
}

// [0x1978d0..0x1979a0]
DYVal hook_or_fn_0x1978d0(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r2, r3, r4, r5, r6, r7, r8, tmp1;
    if (!arg0) goto label_0x19796c;
    if (!DYVal(0x88cd60)[((arg2 != 0) ? DYVal(0x730 ) : DYVal(0x738))]) goto label_0x19796c;
    return (g_data_0x88b600)(0x88b600, arg1, arg2, arg3);
    g_data_0x88b600 = (g_data_0x88b600 + 1);
    tmp1 = ((arg2 != 0) ? DYVal(@"imStreakInfoChatDataModelForConversation) : DYVal(" : @"imStreakFlameInfoModelForConversation:"));
    r2 = DYCallSDK(NSSelectorFromString, tmp1, arg1, arg2, arg3);
    r3 = (DYVal(0x88cd60)[((arg2 != 0) ? DYVal(0x730 ) : DYVal(0x738))])(arg0, r2, arg1, arg3);
    g_data_0x88b600 = (g_data_0x88b600 - 1);
    return r3;
    r4 = DYCallSDK(objc_begin_catch, r3, r2, arg1, arg3);
    g_data_0x88b600 = (g_data_0x88b600 - 1);
    r5 = DYCallSDK(objc_exception_rethrow, r4, r2, arg1, arg3);
    r6 = DYCallSDK(objc_end_catch, r5, r2, arg1, arg3);
    r7 = __Unwind_Resume(r5, r2, arg1, arg3);
    r8 = DYCallSDK(objc_terminate, r7, r2, arg1, arg3);

label_0x19796c: ;
    return (DYVal)DYVal();
}

// [0x1979a0..0x198258] // Refs: AWEIMMessageTabPlusButtonComponent, AWEIMStreakHunterBizDataInjector, BDXLynxView, HunterContainerViewModel
DYVal hook_or_fn_0x1979a0(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12, r13, r14, r15, r16;
    DYVal r17, r18, r19, r20, r21, r22, r23, r24, r25, r26, r27, r28, r29, r30, r31, r32;
    DYVal r33, r34, r35, r36, r37, r38, r39, r40, r41, r42, r43, r44, r45, r46, r47, r48;
    DYVal r49, r50, r51, r52, r53, r54, r55, r56, r57, r58, r59, r60, r61, r62, r63, r64;
    DYVal r65, r66, r67, r68, r69, r70, r71, r72, r73, r74, r75, r76, r77, r78, r79, r80;
    DYVal r81, r82, r83, r84, r85, r86, r87, r88, r89;
    DYVal local_0x38, local_0x68, local_0x8, local_0x98;
    DYVal stack_chk_guard, v29, v30, v8;
    r1 = DYMsg(objc_getClass("NSThread"), @selector(isMainThread));
    if (!(r1 & 1)) goto label_0x1981e8;
    r2 = DYMsg(objc_getClass("NSUserDefaults"), @selector(standardUserDefaults));
    r3 = DYMsg(objc_getClass("NSDictionary"), @selector(dictionaryWithObjects:forKeys:count:), (v29 - 0x80), (v29 - 0x90), 2);
    r4 = DYMsg(r2, @selector(registerDefaults:), r3);
    r5 = DYMsg(@[@"imStreakFlameInfoModelForConversation:", @"imStreakInfoChatDataModelForConversation:"], @selector(count));
    if (0 >= r5) goto label_0x197b08;
    if (((0x88bd68 + 0)[0x227] & 1)) goto label_0x197b00;
    r6 = DYMsg(@[@"imStreakFlameInfoModelForConversation:", @"imStreakInfoChatDataModelForConversation:"], @selector(objectAtIndexedSubscript:), 0);
    r7 = DYCallSDK(NSSelectorFromString, r6, arg1, 0, (v29 - 0x90));
    r8 = DYCallSDK(class_getInstanceMethod, DYCallSDK(NSClassFromString, @"_TtC15AWEIMGrowthImpl23StreakModuleServiceImpl"), r7, 0, (v29 - 0x90));
    r9 = hook_or_fn_0x194f90(r8, 64, "@", (v29 - 0x90));
    if (!r9) goto label_0x197b00;
    r10 = DYCallSDK(method_getImplementation, r8, 64, "@", (v29 - 0x90));
    DYVal(0x88cd60)[((0 == 0) ? DYVal(0x738 ) : DYVal(0x730))] = r10;
    r11 = DYCallSDK(imp_implementationWithBlock, (v29 - 0xe8), 64, "@", (v29 - 0x90));
    r12 = DYCallSDK(method_getTypeEncoding, r8, 64, "@", (v29 - 0x90));
    DYCallSDK(class_replaceMethod, DYCallSDK(NSClassFromString, @"_TtC15AWEIMGrowthImpl23StreakModuleServiceImpl"), r7, r11, r12);
    *((0x88bd68 + 0) + 0x227) = 1;

label_0x197b00: ;
    goto label_0x197a54;

label_0x197b08: ;
    r13 = hook_or_fn_0x19213c(@"spark.nativeFlameSource", g_data_0x88bf8f);
    r14 = hook_or_fn_0x19213c(@"spark.nativeChatSource", g_data_0x88bf90);
    r15 = DYMsg(@[@"setupWithConversation:", @"setupWithConversation:peerUser:"], @selector(count));
    if (0 >= r15) goto label_0x197c1c;
    if (((0x88bd68 + 0)[0x229] & 1)) goto label_0x197c14;
    r16 = DYMsg(@[@"setupWithConversation:", @"setupWithConversation:peerUser:"], @selector(objectAtIndexedSubscript:), 0);
    r17 = DYCallSDK(NSSelectorFromString, r16, g_data_0x88bf90, 0);
    r18 = DYCallSDK(class_getInstanceMethod, DYCallSDK(NSClassFromString, @"_TtC15AWEIMGrowthImpl20StreakDisplayManager"), r17, 0);
    r19 = hook_or_fn_0x194f90(r18, 118, ((0 == 0) ? DYVal("@" ) : DYVal("@@")));
    if (!r19) goto label_0x197c14;
    r20 = DYCallSDK(method_getImplementation, r18, 118, ((0 == 0) ? DYVal("@" ) : DYVal("@@")));
    if (!0) goto label_0x197bd0;
    goto label_0x197bf0;

label_0x197bd0: ;

label_0x197bf0: ;
    r21 = DYCallSDK(imp_implementationWithBlock, v8);
    r22 = DYCallSDK(method_getTypeEncoding, r18);
    DYCallSDK(class_replaceMethod, DYCallSDK(NSClassFromString, @"_TtC15AWEIMGrowthImpl20StreakDisplayManager"), r17, r21, r22);
    *((0x88bd68 + 0) + 0x229) = 1;

label_0x197c14: ;
    goto label_0x197b50;

label_0x197c1c: ;
    r23 = DYMsg(@[@"getStreakAttributedStringWithCompletion:", @"getStreakYYAttributedStringWithCompletion:"], @selector(count));
    if (0 >= r23) goto label_0x197cc8;
    if (((0x88bd68 + 0)[0x22b] & 1)) goto label_0x197cc0;
    r24 = DYMsg(@[@"getStreakAttributedStringWithCompletion:", @"getStreakYYAttributedStringWithCompletion:"], @selector(objectAtIndexedSubscript:), 0);
    r25 = DYCallSDK(NSSelectorFromString, r24, 0);
    r26 = DYCallSDK(class_getInstanceMethod, DYCallSDK(NSClassFromString, @"_TtC15AWEIMGrowthImpl20StreakDisplayManager"), r25, 0);
    r27 = hook_or_fn_0x194f90(r26, 118, "@");
    if (!r27) goto label_0x197cc0;
    r28 = DYCallSDK(method_getImplementation, r26, 118, "@");
    r29 = DYCallSDK(imp_implementationWithBlock, &local_0x98, 118, "@");
    r30 = DYCallSDK(method_getTypeEncoding, r26, 118, "@");
    DYCallSDK(class_replaceMethod, DYCallSDK(NSClassFromString, @"_TtC15AWEIMGrowthImpl20StreakDisplayManager"), r25, r29, r30);
    *((0x88bd68 + 0) + 0x22b) = 1;

label_0x197cc0: ;
    goto label_0x197c38;

label_0x197cc8: ;
    r31 = hook_or_fn_0x19213c(@"spark.nativeManagerScope");
    r32 = hook_or_fn_0x19213c(@"spark.nativeDeliveryScope");
    r33 = DYCallSDK(NSSelectorFromString, @"achievementIMHunterClientDataWithConversation:");
    r34 = DYCallSDK(class_getInstanceMethod, DYCallSDK(NSClassFromString, @"AWEIMStreakHunterBizDataInjector"), r33);
    if (g_data_0x88d4c0) goto label_0x197d34;
    r35 = hook_or_fn_0x194f90(r34, 64, "@");
    if (!r35) goto label_0x197d34;
    r36 = DYCallSDK(method_getImplementation, r34, 64, "@");
    g_data_0x88d4c0 = r36;
    r37 = DYCallSDK(NSSelectorFromString, @"achievementIMHunterServerDataWithConversation:", 64, "@");
    r38 = DYCallSDK(class_getInstanceMethod, DYCallSDK(NSClassFromString, @"AWEIMStreakHunterBizDataInjector"), r37, "@");
    if ((g_data_0x88be05 & 1)) goto label_0x197db0;
    r39 = hook_or_fn_0x194f90(r38, 64, "@");
    if (!r39) goto label_0x197db0;
    r40 = DYCallSDK(method_getImplementation, r38, 64, "@");
    g_data_0x88d4c8 = r40;
    r41 = DYCallSDK(imp_implementationWithBlock, (v29 - 0xb8), 64, "@");
    r42 = DYCallSDK(method_getTypeEncoding, r38, 64, "@");
    DYCallSDK(class_replaceMethod, DYCallSDK(NSClassFromString, @"AWEIMStreakHunterBizDataInjector"), r37, r41, r42);
    g_data_0x88be05 = 1;

label_0x197db0: ;
    r43 = DYCallSDK(NSSelectorFromString, @"setConversation:");
    r44 = DYCallSDK(class_getInstanceMethod, DYCallSDK(NSClassFromString, @"IESIMOpenHunterContainerParamModel"), r43);
    if ((g_data_0x88be06 & 1)) goto label_0x197e3c;
    r45 = hook_or_fn_0x194f90(r44, 118, "@");
    if (!r45) goto label_0x197e3c;
    r46 = DYCallSDK(method_getImplementation, r44, 118, "@");
    r47 = DYCallSDK(imp_implementationWithBlock, (v29 - 0xe8), 118, "@");
    r48 = DYCallSDK(method_getTypeEncoding, r44, 118, "@");
    DYCallSDK(class_replaceMethod, DYCallSDK(NSClassFromString, @"IESIMOpenHunterContainerParamModel"), r43, r47, r48);
    g_data_0x88be06 = 1;

label_0x197e3c: ;
    r49 = DYMsg(@[@"getContainerData", @"getUpdatedContainerDataWithDynamicPatchModel:"], @selector(count));
    if (0 >= r49) goto label_0x197f34;
    if (((0x88bd68 + 0)[0x22d] & 1)) goto label_0x197f2c;
    r50 = DYMsg(@[@"getContainerData", @"getUpdatedContainerDataWithDynamicPatchModel:"], @selector(objectAtIndexedSubscript:), 0);
    r51 = DYCallSDK(NSSelectorFromString, r50, 0);
    r52 = DYCallSDK(class_getInstanceMethod, DYCallSDK(NSClassFromString, @"HunterContainerViewModel"), r51, 0);
    r53 = hook_or_fn_0x194f90(r52, 64, ((0 == 0) ? DYVal("" ) : DYVal("@")));
    if (!r53) goto label_0x197f2c;
    r54 = DYCallSDK(method_getImplementation, r52, 64, ((0 == 0) ? DYVal("" ) : DYVal("@")));
    if (!0) goto label_0x197ee8;
    goto label_0x197f04;

label_0x197ee8: ;

label_0x197f04: ;
    r55 = DYCallSDK(imp_implementationWithBlock, v8);
    r56 = DYCallSDK(method_getTypeEncoding, r52);
    DYCallSDK(class_replaceMethod, DYCallSDK(NSClassFromString, @"HunterContainerViewModel"), r51, r55, r56);
    *((0x88bd68 + 0) + 0x22d) = 1;

label_0x197f2c: ;
    goto label_0x197e64;

label_0x197f34: ;
    r57 = DYCallSDK(NSSelectorFromString, @"onHunterProcessEnd:");
    r58 = DYCallSDK(class_getInstanceMethod, DYCallSDK(NSClassFromString, @"IESIMHunterDataInjectionPlugin"), r57);
    if ((g_data_0x88be08 & 1)) goto label_0x197fb8;
    r59 = hook_or_fn_0x194f90(r58, 118, "@");
    if (!r59) goto label_0x197fb8;
    r60 = DYCallSDK(method_getImplementation, r58, 118, "@");
    r61 = DYCallSDK(imp_implementationWithBlock, &local_0x68, 118, "@");
    r62 = DYCallSDK(method_getTypeEncoding, r58, 118, "@");
    DYCallSDK(class_replaceMethod, DYCallSDK(NSClassFromString, @"IESIMHunterDataInjectionPlugin"), r57, r61, r62);
    g_data_0x88be08 = 1;

label_0x197fb8: ;
    r63 = DYMsg(@[@"getNewInitialData", @"p_generateInitData_deprecated"], @selector(count));
    if (0 >= r63) goto label_0x198078;
    if (((0x88bd68 + 0)[0x22f] & 1)) goto label_0x198070;
    r64 = DYMsg(@[@"getNewInitialData", @"p_generateInitData_deprecated"], @selector(objectAtIndexedSubscript:), 0);
    r65 = DYCallSDK(NSSelectorFromString, r64, 0);
    r66 = DYCallSDK(class_getInstanceMethod, DYCallSDK(NSClassFromString, @"BDXLynxView"), r65, 0);
    r67 = hook_or_fn_0x194f90(r66, 64, "");
    if (!r67) goto label_0x198070;
    r68 = DYCallSDK(method_getImplementation, r66, 64, "");
    r69 = DYCallSDK(imp_implementationWithBlock, &local_0x38, 64, "");
    r70 = DYCallSDK(method_getTypeEncoding, r66, 64, "");
    DYCallSDK(class_replaceMethod, DYCallSDK(NSClassFromString, @"BDXLynxView"), r65, r69, r70);
    *((0x88bd68 + 0) + 0x22f) = 1;

label_0x198070: ;
    goto label_0x197fdc;
    r71 = DYCallSDK(NSSelectorFromString, @"updateData:processorName:");
    r72 = DYCallSDK(class_getInstanceMethod, DYCallSDK(NSClassFromString, @"BDXLynxView"), r71);
    if ((g_data_0x88be07 & 1)) goto label_0x1980ec;
    r73 = hook_or_fn_0x194f90(r72, 118, "@@");
    if (!r73) goto label_0x1980ec;
    r74 = DYCallSDK(method_getImplementation, r72, 118, "@@");
    r75 = DYCallSDK(imp_implementationWithBlock, &local_0x8, 118, "@@");
    r76 = DYCallSDK(method_getTypeEncoding, r72, 118, "@@");
    DYCallSDK(class_replaceMethod, DYCallSDK(NSClassFromString, @"BDXLynxView"), r71, r75, r76);
    g_data_0x88be07 = 1;

label_0x1980ec: ;
    r77 = hook_or_fn_0x19213c(@"spark.nativeDetailSource", g_data_0x88be05);
    r78 = hook_or_fn_0x19213c(@"spark.nativeDetailClientSource", (g_data_0x88d4c0 != 0));
    r79 = hook_or_fn_0x19213c(@"spark.detailRoute", g_data_0x88be06);
    r80 = hook_or_fn_0x19213c(@"spark.detailContainer", g_data_0x88be06);
    r81 = hook_or_fn_0x19213c(@"spark.detailFinalInjection", g_data_0x88be08);
    r82 = hook_or_fn_0x19213c(@"spark.detailGeneratedData", g_data_0x88be08);
    r83 = hook_or_fn_0x19213c(@"spark.detailUpdate", g_data_0x88be07);
    if (g_data_0x88d468 != -1) goto label_0x19823c;

label_0x198190: ;
    if ((g_data_0x88be0a & 1)) goto label_0x19822c;
    r84 = DYCallSDK(NSSelectorFromString, @"p_showBarPlusList:");
    r85 = DYCallSDK(class_getInstanceMethod, DYCallSDK(NSClassFromString, @"AWEIMMessageTabPlusButtonComponent"), r84);
    r86 = hook_or_fn_0x199ba0(r85, 118, "@");
    if (!(r86 & 1)) goto label_0x198214;
    r87 = hook_or_fn_0x190c48(DYCallSDK(NSClassFromString, @"AWEIMMessageTabPlusButtonComponent"), r84, &hook_or_fn_0x199c40, 0x88d4d0);
    g_data_0x88be0a = r87;
    goto label_0x198218;
    if (stack_chk_guard != g_data_0x88be0a) goto label_0x198254;
    return DYCallSDK(dispatch_async, dispatch_main_q, __global_block_0x1993d0, v30, 0x88d4d0);

label_0x198214: ;

label_0x198218: ;
    r88 = hook_or_fn_0x19213c(@"spark.message-menu");
    if (stack_chk_guard != @"spark.message-menu") goto label_0x198254;
    return r88;

label_0x19823c: ;
    r89 = DYCallSDK(dispatch_once, 0x88d468, __global_block_0x198fb4);
    goto label_0x198190;

label_0x198254: ;

label_0x197a54: ;
label_0x197b50: ;
label_0x197c38: ;
label_0x197d34: ;
label_0x197e64: ;
label_0x197fdc: ;
label_0x198078: ;
label_0x1981e8: ;
label_0x19822c: ;
    return (DYVal)DYVal();
}

#pragma mark - @implementation DY778SparkController

@implementation DY778SparkController

// [0x1931ec..0x193214]
- (id)init {
    DYVal r1;
    r1 = DYMsgSuper(self, class_getSuperclass(objc_getClass("DY778SparkController")), @selector(initWithStyle:), 2);
    return r1;
}

// [0x193214..0x193660] // Keys: DYInsSparkPreferencesChangedNotification
- (void)viewDidLoad {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12, r13, r14, r15, r16;
    DYVal r17, r18, r19, r20, r21, r22, r23, r24, r25, r26, r27, r28, r29, r30, r31, r32;
    DYVal r33, r34, r35, r36, r37, r38, r39, r40, r41, r42, r43, r44, r45, r46, r47, r48;
    DYVal r49, r50, r51, r52, r53, r54, r55, r56, r57, r58, r59, r60, r61, r62;
    DYVal local_0x28, local_0x38;
    DYVal stack_chk_guard, v3;
    double d3 = 0.0;
    r1 = DYMsgSuper(self, class_getSuperclass(objc_getClass("DY778SparkController")), @selector(viewDidLoad));
    r2 = DYMsg(self, @selector(conversation));
    r3 = DYMsg(r2, @selector(length));
    r4 = DYMsg(self, @selector(setTitle:), ((r3 == 0) ? DYVal(@"聊天火花" ) : DYVal(@"自定义火花")));
    r5 = DYMsg(objc_getClass("DAITheme"), @selector(canvasBg));
    r6 = DYMsg(self, @selector(tableView));
    r7 = DYMsg(r6, @selector(setBackgroundColor:), r5);
    r8 = DYMsg(objc_getClass("DAITheme"), @selector(separatorColor));
    r9 = DYMsg(self, @selector(tableView));
    r10 = DYMsg(r9, @selector(setSeparatorColor:), r8);
    r11 = DYMsg(self, @selector(tableView));
    r12 = DYMsg(r11, @selector(setRowHeight:), r8);
    r13 = DYMsg(self, @selector(tableView));
    r14 = DYMsg(r13, @selector(setEstimatedRowHeight:), r8);
    r15 = DYMsg(self, @selector(personName));
    r16 = DYMsg(r15, @selector(length));
    r17 = DYMsg(DYMsg(objc_getClass("UIView"), @selector(alloc)), @selector(initWithFrame:), CGRectMake(0.0, 0.0, 320, d3));
    r18 = DYMsg(objc_getClass("UIColor"), @selector(clearColor));
    r19 = DYMsg(r17, @selector(setBackgroundColor:), r18);
    r20 = DYMsg(DYMsg(objc_getClass("UILabel"), @selector(alloc)), @selector(init));
    r21 = DYMsg(self, @selector(title));
    r22 = DYMsg(r20, @selector(setText:), r21);
    r23 = DYMsg(objc_getClass("UIFont"), @selector(systemFontOfSize:weight:), r21, v3);
    r24 = DYMsg(r20, @selector(setFont:), r23);
    r25 = DYMsg(objc_getClass("DAITheme"), @selector(primaryText));
    r26 = DYMsg(r20, @selector(setTextColor:), r25);
    r27 = DYMsg(r20, @selector(setTextAlignment:), 1);
    r28 = DYMsg(r20, @selector(setTranslatesAutoresizingMaskIntoConstraints:), 0);
    r29 = DYMsg(r17, @selector(addSubview:), r20);
    r30 = DYMsg(r20, @selector(topAnchor));
    r31 = DYMsg(r17, @selector(topAnchor));
    r32 = DYMsg(r30, @selector(constraintEqualToAnchor:constant:), r31, v3);
    r33 = DYMsg(r20, @selector(centerXAnchor));
    r34 = DYMsg(r17, @selector(centerXAnchor));
    r35 = DYMsg(r33, @selector(constraintEqualToAnchor:), r34);
    r36 = DYMsg(objc_getClass("NSArray"), @selector(arrayWithObjects:count:), &local_0x38, 2);
    r37 = DYMsg(objc_getClass("NSLayoutConstraint"), @selector(activateConstraints:), r36);
    r38 = DYMsg(self, @selector(personName));
    r39 = DYMsg(r38, @selector(length));
    if (!r39) goto label_0x1935f0;
    r40 = DYMsg(DYMsg(objc_getClass("UILabel"), @selector(alloc)), @selector(init));
    r41 = DYMsg(self, @selector(personName));
    r42 = DYMsg(r40, @selector(setText:), r41);
    r43 = DYMsg(objc_getClass("UIFont"), @selector(systemFontOfSize:weight:), r41, 2);
    r44 = DYMsg(r40, @selector(setFont:), r43);
    r45 = DYMsg(objc_getClass("DAITheme"), @selector(secondaryText));
    r46 = DYMsg(r40, @selector(setTextColor:), r45);
    r47 = DYMsg(r40, @selector(setTextAlignment:), 1);
    r48 = DYMsg(r40, @selector(setTranslatesAutoresizingMaskIntoConstraints:), 0);
    r49 = DYMsg(r17, @selector(addSubview:), r40);
    r50 = DYMsg(r40, @selector(topAnchor));
    r51 = DYMsg(r20, @selector(bottomAnchor));
    r52 = DYMsg(r50, @selector(constraintEqualToAnchor:constant:), r51, 2);
    r53 = DYMsg(r40, @selector(centerXAnchor));
    r54 = DYMsg(r17, @selector(centerXAnchor));
    r55 = DYMsg(r53, @selector(constraintEqualToAnchor:), r54);
    r56 = DYMsg(objc_getClass("NSArray"), @selector(arrayWithObjects:count:), &local_0x28, 2);
    r57 = DYMsg(objc_getClass("NSLayoutConstraint"), @selector(activateConstraints:), r56);

label_0x1935f0: ;
    r58 = DYMsg(self, @selector(tableView));
    r59 = DYMsg(r58, @selector(setTableHeaderView:), r17);
    r60 = DYMsg(objc_getClass("NSNotificationCenter"), @selector(defaultCenter));
    r61 = DYMsg(r60, @selector(addObserver:selector:name:object:), self, @selector(refresh), @"DYInsSparkPreferencesChangedNotification", 0);
    r62 = DYMsg(self, @selector(refresh));
    if (stack_chk_guard != stack_chk_guard) goto label_0x19365c;
    return;

label_0x19365c: ;
    return;
}

// [0x193660..0x193694]
- (void)viewWillAppear:(BOOL)viewWillAppear {
    DYVal r1, r2;
    r1 = DYMsgSuper(self, class_getSuperclass(objc_getClass("DY778SparkController")), @selector(viewWillAppear:), viewWillAppear);
    r2 = DYMsg(self, @selector(refresh));
    return;
}

// [0x193694..0x1936e0]
- (void)dealloc {
    DYVal r1, r2, r3;
    r1 = DYMsg(objc_getClass("NSNotificationCenter"), @selector(defaultCenter));
    r2 = DYMsg(r1, @selector(removeObserver:), self);
    r3 = DYMsgSuper(self, class_getSuperclass(objc_getClass("DY778SparkController")), @selector(dealloc));
    return;
}

// [0x1936e0..0x193718]
- (void)refresh {
    DYVal r1, r2, r3;
    if (!self) goto label_0x1936f8;
    r1 = DYMsg(objc_getClass("DAITheme"), @selector(applyAmberStyleToViewController:), self);

label_0x1936f8: ;
    r2 = DYMsg(self, @selector(tableView));
    r3 = DYMsg(r2, @selector(reloadData));
    return;
}

// [0x193718..0x193798]
- (BOOL)validAccount {
    DYVal r1, r2, r3, r4, r5, r6;
    DYVal v0;
    r1 = DYMsg(self, @selector(account));
    r2 = DYMsg(r1, @selector(length));
    if (!r2) goto label_0x19377c;
    r3 = DYMsg(self, @selector(account));
    r4 = hook_or_fn_0x191df0(r3);
    r5 = DYMsg(r3, @selector(isEqual:), r4);
    if (!(r5 & 1)) goto label_0x193780;
    goto label_0x193790;

label_0x193780: ;
    r6 = hook_or_fn_0x192488(@"账号已变化，请重新打开火花设置");

label_0x193790: ;
    return v0;

label_0x19377c: ;
    return (BOOL)DYVal();
}

// [0x193798..0x1937ec]
- (id)options {
    DYVal r1, r2, r3;
    r1 = DYMsg(self, @selector(account));
    r2 = DYMsg(self, @selector(conversation));
    r3 = hook_or_fn_0x19632c(r1, r2);
    return r3;
}

// [0x1937ec..0x193b0c]
- (id)editableOptions {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12, r13, r14, r15, r16;
    DYVal r17, r18, r19, r20, r21, r22, r23, r24, r25, r26, r27, r28, r29, r30, r31, r32;
    DYVal r33, r34, r35, r36, r37, r38;
    DYVal local_0x1c, local_0x20, local_0x60, local_0x70, local_0x80;
    DYVal stack_chk_guard, v30, v8;
    r1 = DYMsg(self, @selector(options));
    r2 = DYMsg(r1, @selector(mutableCopy));
    r3 = DYMsg(self, @selector(account));
    r4 = DYMsg(self, @selector(conversation));
    r5 = hook_or_fn_0x194d20(r3, v30);
    r6 = DYMsg(r5, @selector(countByEnumeratingWithState:objects:count:), &local_0x20, &local_0x80, 16);
    if (!r6) goto label_0x193920;

label_0x19386c: ;
    if ((*DYVal(v8)) == (*stack_chk_guard)) goto label_0x19387c;
    r7 = DYCallSDK(objc_enumerationMutation, r5);

label_0x19387c: ;
    r8 = hook_or_fn_0x190d78(v8[0], @"conversation");
    r9 = DYMsg(r3, @selector(UTF8String));
    r10 = DYMsg(r4, @selector(UTF8String));
    r11 = hook_or_fn_0x194d7c(r8, @"conversation");
    r12 = DYMsg(r11, @selector(UTF8String));
    r13 = hook_or_fn_0x196c68(r8, @"conversation");
    r14 = DYMsg(r13, @selector(UTF8String));
    r15 = hook_or_fn_0x196014(r9, r10, r12, r14);
    if (r15) goto label_0x19392c;
    if ((0 + 1) < r6) goto label_0x193870;
    r16 = DYMsg(r5, @selector(countByEnumeratingWithState:objects:count:), &local_0x20, &local_0x80, 16);
    if (r16) goto label_0x19386c;

label_0x193920: ;
    goto label_0x193a44;

label_0x19392c: ;
    r17 = hook_or_fn_0x1978d0((*DYVal(0x88ba28)), r8, 0);
    r18 = hook_or_fn_0x190d78(r17, @"days", 0);
    r19 = DYMsg(objc_getClass("NSNumber"), @selector(class));
    r20 = DYCallSDK(objc_opt_isKindOfClass, r18, r19, 0);
    if (!(r20 & 1)) goto label_0x1939b0;
    r21 = DYMsg(r18, @selector(stringValue));
    r22 = DYMsg(r21, @selector(UTF8String));
    r23 = hook_or_fn_0x194758(r22, &local_0x1c, 0);

label_0x1939b0: ;
    r24 = DYMsg(objc_getClass("NSNumber"), @selector(numberWithUnsignedInt:), 1);
    r25 = hook_or_fn_0x190d78(r17, @"state", 1);
    r26 = DYMsg(r25, @selector(longLongValue));
    r27 = DYMsg(objc_getClass("NSNumber"), @selector(numberWithInt:), (r26 == 1));
    r28 = DYMsg(objc_getClass("NSDictionary"), @selector(dictionaryWithObjects:forKeys:count:), &local_0x70, &local_0x60, 2);
    r29 = DYMsg(r2, @selector(objectForKeyedSubscript:), @"days");
    r30 = DYMsg(objc_getClass("NSNumber"), @selector(class));
    r31 = DYCallSDK(objc_opt_isKindOfClass, r29, r30, @"days", &local_0x60);
    if ((r31 & 1)) goto label_0x193aa0;
    r32 = DYMsg(r28, @selector(objectForKeyedSubscript:), @"days");
    r33 = DYMsg(r2, @selector(setObject:forKeyedSubscript:), r32, @"days");

label_0x193aa0: ;
    r34 = DYMsg(r2, @selector(objectForKeyedSubscript:), @"lit");
    r35 = DYMsg(objc_getClass("NSNumber"), @selector(class));
    r36 = DYCallSDK(objc_opt_isKindOfClass, r34, r35, @"lit");
    if ((r36 & 1)) goto label_0x193af0;
    r37 = DYMsg(r28, @selector(objectForKeyedSubscript:), @"lit");
    r38 = DYMsg(r2, @selector(setObject:forKeyedSubscript:), r37, @"lit");
    if (stack_chk_guard != v8) goto label_0x193b08;
    return r2;

label_0x193b08: ;

label_0x193870: ;
label_0x193a44: ;
label_0x193af0: ;
    return (id)DYVal();
}

// [0x193b0c..0x193b10]
- (NSInteger)numberOfSectionsInTableView:(id)numberOfSectionsInTableView {
    return 2;
}

// [0x193b10..0x193b54]
- (NSInteger)tableView:(id)tableView numberOfRowsInSection:(NSInteger)numberOfRowsInSection {
    DYVal r1, r2;
    DYVal v0;
    if (!numberOfRowsInSection) goto label_0x193b28;
    goto label_0x193b48;

label_0x193b28: ;
    r1 = DYMsg(v0, @selector(conversation));
    r2 = DYMsg(r1, @selector(length));

label_0x193b48: ;
    return ((r2 != 0) ? 3 : (0 + 1));
}

// [0x193b54..0x193b84]
- (id)tableView:(id)tableView titleForHeaderInSection:(NSInteger)titleForHeaderInSection {
    return ((titleForHeaderInSection == 0) ? DYVal(@"显示设置" ) : DYVal(@"恢复原状"));
}

// [0x193b84..0x193c00]
- (id)tableView:(id)tableView titleForFooterInSection:(NSInteger)titleForFooterInSection {
    DYVal r1, r2, r3, tmp4;
    if (titleForFooterInSection != 1) goto label_0x193bb0;
    goto label_0x193bf0;

label_0x193bb0: ;
    r1 = DYMsg(@"仅改变本机显示，不影响真实火花与对方看到的内容。", @selector(conversation));
    r2 = DYMsg(r1, @selector(length));
    if (!r2) goto label_0x193be8;
    r3 = hook_or_fn_0x190cc4(@"spark.enabled");
    tmp4 = ((r3 != 0) ? DYVal(@"支持已点亮、已熄灭与点亮中，详情未刷新时退出重进即可。" ) : DYVal(@"总开关未开启，请先在 DYins → 更多功能 → 聊天火花本地自定义 中开启。"));
    goto label_0x193bf0;

label_0x193be8: ;
    return @"开启后在单聊/群聊右上角信息页点「自定义火花」即可修改天数和状态。";

label_0x193bf0: ;
    return (id)DYVal();
}

// [0x193c00..0x193e64]
- (id)tableView:(id)tableView cellForRowAtIndexPath:(id)cellForRowAtIndexPath {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12, r13, r14, r15, r16;
    DYVal r17, r18, r19, r20, r21, r22, r23, r24, r25, r26, r27, r28, r29;
    DYVal v2;
    r1 = DYMsg(cellForRowAtIndexPath, @selector(section));
    if (r1 != 1) goto label_0x193c6c;
    r2 = DYMsg(self, @selector(conversation));
    r3 = DYMsg(r2, @selector(length));
    r4 = hook_or_fn_0x197714(((r3 == 0) ? DYVal(@"恢复当前账号全部火花" ) : DYVal(@"恢复此聊天原状")), @"清除自定义显示设置", 0, cellForRowAtIndexPath);
    goto label_0x193e50;
    r5 = DYMsg(cellForRowAtIndexPath, @selector(row));
    if (!r5) goto label_0x193ce0;
    r6 = DYMsg(cellForRowAtIndexPath, @selector(row));
    if (r6 != 1) goto label_0x193da4;
    r7 = DYMsg(self, @selector(editableOptions));
    r8 = DYMsg(r7, @selector(objectForKeyedSubscript:), @"lit");
    r9 = DYMsg(r8, @selector(boolValue));
    r10 = hook_or_fn_0x197714(@"火花状态", ((r9 != 0) ? DYVal(@"点亮" ) : DYVal(@"熄灭")), 1, cellForRowAtIndexPath);
    goto label_0x193e10;

label_0x193ce0: ;
    r11 = DYMsg(r8, @selector(conversation));
    r12 = DYMsg(r11, @selector(length));
    r13 = hook_or_fn_0x197714(((r12 == 0) ? DYVal(@"启用火花自定义" ) : DYVal(@"启用此聊天")), @"仅修改本机显示", 0);
    r14 = DYMsg(objc_getClass("UISwitch"), @selector(new));
    r15 = DYMsg(objc_getClass("DAITheme"), @selector(monoAccentBg));
    r16 = DYMsg(r14, @selector(setOnTintColor:), r15);
    r17 = DYMsg(r8, @selector(conversation));
    r18 = DYMsg(r17, @selector(length));
    if (!r18) goto label_0x193e18;
    r19 = DYMsg(r8, @selector(options));
    r20 = DYMsg(r19, @selector(objectForKeyedSubscript:), @"enabled");
    r21 = DYMsg(r20, @selector(boolValue));
    goto label_0x193e20;

label_0x193da4: ;
    r22 = DYMsg(r8, @selector(editableOptions));
    r23 = DYMsg(r22, @selector(objectForKeyedSubscript:), @"days");
    r24 = DYMsg(objc_getClass("NSString"), @selector(stringWithFormat:), @"%@ 天");
    r25 = hook_or_fn_0x197714(@"显示天数", r24, 1);
    goto label_0x193e50;
    r26 = hook_or_fn_0x190cc4(@"spark.enabled", r24, 1);

label_0x193e20: ;
    r27 = DYMsg(r22, @selector(setOn:), v2);
    if (!r18) goto label_0x193e34;
    r28 = DYMsg(r22, @selector(addTarget:action:forControlEvents:), r23, @selector(toggle:), 0x1000);
    r29 = DYMsg(r25, @selector(setAccessoryView:), r22);
    return r25;

label_0x193c6c: ;
label_0x193e10: ;
label_0x193e18: ;
label_0x193e34: ;
label_0x193e50: ;
    return (id)DYVal();
}

// [0x193e64..0x193fbc]
- (void)toggle:(id)toggle {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12, r13, r14, r15, r16;
    DYVal r17, r18, r19;
    r1 = DYMsg(self, @selector(validAccount));
    if (!(r1 & 1)) goto label_0x193f20;
    r2 = DYMsg(self, @selector(conversation));
    r3 = DYMsg(r2, @selector(length));
    if (!r3) goto label_0x193f28;
    r4 = DYMsg(self, @selector(editableOptions));
    r5 = DYMsg(toggle, @selector(isOn));
    r6 = DYMsg(objc_getClass("NSNumber"), @selector(numberWithBool:), r5);
    r7 = DYMsg(r4, @selector(setObject:forKeyedSubscript:), r6, @"enabled");
    r8 = DYMsg(self, @selector(account));
    r9 = DYMsg(self, @selector(conversation));
    r10 = hook_or_fn_0x1947dc(r8, r9, r4, @"enabled");
    goto label_0x193f54;
    r11 = DYMsg(self, @selector(refresh));
    goto label_0x193fb0;

label_0x193f28: ;
    r12 = DYMsg(toggle, @selector(isOn));
    r13 = DYMsg(objc_getClass("NSNumber"), @selector(numberWithBool:), r12);
    r14 = hook_or_fn_0x191c70(@"spark.enabled", r13, r12);
    r15 = DYMsg(toggle, @selector(isOn));
    if (!r15) goto label_0x193f9c;
    r16 = DYMsg(self, @selector(conversation));
    r17 = DYMsg(r16, @selector(length));
    if (!r17) goto label_0x193fa4;
    r18 = hook_or_fn_0x190cc4(@"spark.enabled", r13, r12);
    goto label_0x193fa4;

label_0x193f9c: ;
    r19 = hook_or_fn_0x192488(@"已恢复抖音原始显示");
    if (!r15) goto label_0x193fb0;

label_0x193fb0: ;
    return;

label_0x193f20: ;
label_0x193f54: ;
label_0x193fa4: ;
    return;
}

// [0x193fbc..0x19431c]
- (void)tableView:(id)tableView didSelectRowAtIndexPath:(id)didSelectRowAtIndexPath {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12, r13, r14, r15, r16;
    DYVal r17, r18, r19, r20, r21, r22, r23, r24, r25, r26;
    DYVal local_0x0, local_0x30, local_0x58, local_0x80, local_0xa8;
    DYVal stack_chk_guard, v0, v29;
    r1 = DYMsg(tableView, @selector(deselectRowAtIndexPath:animated:), didSelectRowAtIndexPath, 1);
    r2 = DYMsg(self, @selector(validAccount));
    if (!r2) goto label_0x1942dc;
    r3 = DYMsg(didSelectRowAtIndexPath, @selector(section));
    r4 = DYMsg(self, @selector(conversation));
    r5 = DYMsg(r4, @selector(length));
    if (r3 != 1) goto label_0x194074;
    r6 = hook_or_fn_0x192fe4(self, @"恢复火花原状？", ((r5 == 0) ? DYVal(@"将清除当前账号所有聊天的火花自定义显示，其他账号的设置不受影响。" ) : DYVal(@"将清除此聊天的自定义天数和状态，并恢复抖音原始显示。")), @"恢复原状");
    goto label_0x1942dc;

label_0x194074: ;
    if (!v0) goto label_0x1941b8;
    r7 = DYMsg(didSelectRowAtIndexPath, @selector(row));
    if (!r7) goto label_0x1942dc;
    r8 = DYMsg(didSelectRowAtIndexPath, @selector(row));
    if (r8 != 1) goto label_0x1941c0;
    *&local_0xa8 = /* weak */ self;
    r9 = DYMsg(objc_getClass("DAIInsDialogAction"), @selector(actionWithTitle:style:handler:), @"点亮", 0, &local_0x80);
    r10 = DYMsg(objc_getClass("DAIInsDialogAction"), @selector(actionWithTitle:style:handler:), @"熄灭", 1, &local_0x58);
    r11 = DYMsg(objc_getClass("DAIInsDialogAction"), @selector(actionWithTitle:style:handler:), @"取消", 3, 0);
    r12 = DYMsg(objc_getClass("NSArray"), @selector(arrayWithObjects:count:), (v29 - 0x88), 3);
    r13 = DYMsg(objc_getClass("DAITheme"), @selector(presentInsActionsDialogFromViewController:symbolName:title:message:actions:), self, @"flame.fill", @"火花状态", @"仅改变本机显示", r12);
    goto label_0x1942dc;
    goto label_0x1942dc;

label_0x1941c0: ;
    r14 = DYMsg(objc_getClass("UIAlertController"), @selector(alertControllerWithTitle:message:preferredStyle:), @"显示天数", @"输入 1–99999 的整数，仅用于本机展示。", 1);
    r15 = hook_or_fn_0x192208(r14, @"显示天数", @"输入 1–99999 的整数，仅用于本机展示。");
    r16 = DYMsg(r14, @selector(setOverrideUserInterfaceStyle:), r15);
    r17 = DYMsg(objc_getClass("DAITheme"), @selector(primaryText));
    r18 = DYMsg(r14, @selector(view));
    r19 = DYMsg(r18, @selector(setTintColor:), r17);
    r20 = DYMsg(r14, @selector(addTextFieldWithConfigurationHandler:), &local_0x30);
    r21 = DYMsg(objc_getClass("UIAlertAction"), @selector(actionWithTitle:style:handler:), @"取消", 1, 0);
    r22 = DYMsg(r14, @selector(addAction:), r21);
    r23 = DYMsg(objc_getClass("UIAlertAction"), @selector(actionWithTitle:style:handler:), @"保存", 0, &local_0x0);
    r24 = DYMsg(r14, @selector(addAction:), r23);
    r25 = DYMsg(self, @selector(presentViewController:animated:completion:), r14, 1, 0);
    if (stack_chk_guard != &hook_or_fn_0x194628) goto label_0x1942f4;
    return;

label_0x1942f4: ;
    goto label_0x194308;
    goto label_0x194318;
    r26 = __Unwind_Resume(&local_0xa8);

label_0x1941b8: ;
label_0x1942dc: ;
label_0x194308: ;
label_0x194318: ;
    return;
}

// [0x19431c..0x194328]
- (id)account {
    return self->_account;
}

// [0x194328..0x194334]
- (void)setAccount:(id)account {
    self->_account = account;
    return;
}

// [0x194334..0x194340]
- (id)conversation {
    return self->_conversation;
}

// [0x194340..0x19434c]
- (void)setConversation:(id)conversation {
    self->_conversation = conversation;
    return;
}

// [0x19434c..0x194358]
- (id)personName {
    return self->_personName;
}

// [0x194358..0x194364]
- (void)setPersonName:(id)personName {
    self->_personName = personName;
    return;
}


@end
