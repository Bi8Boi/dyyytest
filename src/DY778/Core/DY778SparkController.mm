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
    r1 = [arg0[0x20] validAccount];
    if (!r1) goto label_0x19441c;
    r2 = [arg0[0x20] conversation];
    r3 = [(id)r2 length];
    r4 = [arg0[0x20] account];
    if (!r3) goto label_0x194424;
    r5 = [arg0[0x20] conversation];
    r6 = hook_or_fn_0x1947dc(r4, r5, 0, arg3);
    r7 = hook_or_fn_0x194938(r4, r5, 0, arg3);
    r8 = [arg0[0x20] refresh];
    return hook_or_fn_0x192488(@"已恢复此聊天的火花显示", r5, 0, arg3);

label_0x19441c: ;
    return v0;

label_0x194424: ;
    r9 = hook_or_fn_0x194c48(r4);
    return [arg0[0x20] refresh];
}

// [0x19443c..0x1944fc]
DYVal hook_or_fn_0x19443c(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6, r7;
    DYVal v0;
    if (!*(arg0 + 0x20)) goto label_0x1944f4;
    r1 = [(id)*(arg0 + 0x20) validAccount];
    if (!r1) goto label_0x1944f4;
    r2 = [(id)*(arg0 + 0x20) editableOptions];
    r3 = [(id)r2 setObject:kCFBooleanTrue forKeyedSubscript:@"lit"];
    r4 = [(id)*(arg0 + 0x20) account];
    r5 = [(id)*(arg0 + 0x20) conversation];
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
    r1 = [(id)*(arg0 + 0x20) validAccount];
    if (!r1) goto label_0x1945b4;
    r2 = [(id)*(arg0 + 0x20) editableOptions];
    r3 = [(id)r2 setObject:kCFBooleanFalse forKeyedSubscript:@"lit"];
    r4 = [(id)*(arg0 + 0x20) account];
    r5 = [(id)*(arg0 + 0x20) conversation];
    r6 = hook_or_fn_0x1947dc(r4, r5, r2, @"lit");
    r7 = hook_or_fn_0x192488(@"已设为熄灭状态", r5, r2, @"lit");
    return r2;

label_0x1945b4: ;
    return v0;
}

// [0x1945bc..0x194628]
DYVal hook_or_fn_0x1945bc(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5;
    r1 = [(id)arg1 setKeyboardType:4];
    r2 = [arg0[0x20] editableOptions];
    r3 = [(id)r2 objectForKeyedSubscript:@"days"];
    r4 = [(id)r3 stringValue];
    r5 = [(id)arg1 setText:r4];
    return r2;
}

// [0x194628..0x194758] // Refs: NSNumber, NSString
DYVal hook_or_fn_0x194628(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12, r13, r14, r15;
    DYVal local_0xc;
    DYVal v0;
    r1 = [arg0[0x20] validAccount];
    if (!r1) goto label_0x194750;
    r2 = [arg0[0x28] textFields];
    r3 = [(id)r2 firstObject];
    r4 = [(id)r3 text];
    r5 = [(id)r4 UTF8String];
    r6 = hook_or_fn_0x194758(r5, &local_0xc, arg2, arg3);
    if (!(r6 & 1)) goto label_0x194744;
    r7 = [arg0[0x20] editableOptions];
    r8 = [NSNumber numberWithUnsignedInt:0];
    r9 = [(id)r7 setObject:r8 forKeyedSubscript:@"days"];
    r10 = [arg0[0x20] account];
    r11 = [arg0[0x20] conversation];
    r12 = hook_or_fn_0x1947dc(r10, r11, r7, @"days");
    r13 = [NSString stringWithFormat:@"已设置火花天数为 %u 天"];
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
    if (!(*arg0)) goto label_0x1947c8;
    if (!(*arg0)) goto label_0x1947b0;

label_0x194774: ;
    if (w11 == 6) goto label_0x1947c8;
    if (w10 < 48) goto label_0x1947c8;
    if (w10 hi 57) goto label_0x1947cc;
    if (w13 hi 0x270) goto label_0x1947cc;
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
    r1 = [(id)arg0 length];
    if (!r1) goto label_0x1948cc;
    r2 = [(id)arg1 length];
    if (!r2) goto label_0x1948cc;
    r3 = hook_or_fn_0x191df0(r2, arg1, arg2, arg3);
    r4 = [(id)arg0 isEqual:r3];
    if (!r4) goto label_0x1948cc;
    r5 = hook_or_fn_0x1948e0(r3, arg1, r3, arg3);
    r6 = [(id)r5 mutableCopy];
    r7 = [(id)r6 objectForKeyedSubscript:arg0];
    r8 = [NSDictionary class];
    r9 = DY_SDK_CALL(objc_opt_isKindOfClass, r7, r8, arg0, arg3);
    if (!(r9 & 1)) goto label_0x194864;
    r10 = [(id)r7 mutableCopy];
    goto label_0x194874;
    r11 = [NSMutableDictionary dictionary];

label_0x194874: ;
    r12 = [(id)arg2 count];
    if (!r12) goto label_0x19488c;
    r13 = [(id)v0 setObject:arg2 forKeyedSubscript:arg1];
    goto label_0x194894;
    r14 = [(id)v0 removeObjectForKey:arg1];
    r15 = [(id)v0 count];
    if (!r15) goto label_0x1948a8;
    r16 = [(id)r6 setObject:v0 forKeyedSubscript:arg0];
    goto label_0x1948b0;
    r17 = [(id)r6 removeObjectForKey:arg0];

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
    r1 = NSUserDefaults.standardUserDefaults;
    r2 = [(id)r1 objectForKey:@"spark.settings"];
    r3 = [NSDictionary class];
    r4 = DY_SDK_CALL(objc_opt_isKindOfClass, r2, r3, @"spark.settings", arg3);
    return ((cond != 0) ? r2 : NSDictionary0__struct);
}

// [0x194938..0x194c48] // Refs: NSThread
DYVal hook_or_fn_0x194938(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12, r13, r14, r15, r16;
    DYVal r17, r18, r19, r20, r21, r22, r23, r24, r25, r26, r27, r28, r29, r30, r31, r32;
    DYVal r33, r34, r35, r36, r37, r38;
    DYVal local_0x10, local_0x150, local_0x50, local_0x90, local_0xd0;
    DYVal stack_chk_guard, v29, v8, w10;
    r1 = [NSThread isMainThread];
    if (!r1) goto label_0x194c24;
    if (w10) goto label_0x194964;
    r2 = DY_SDK_CALL(NSSelectorFromString, @"imStreakDataDidUpdateWithConversation:", arg1, arg2, arg3);
    r3 = hook_or_fn_0x194d20(r2, arg1, arg2, arg3);
    r4 = [(id)r3 countByEnumeratingWithState:&local_0x90 objects:(v29 - 0xe0) count:16];
    if (!r4) goto label_0x194a34;

label_0x1949a8: ;

label_0x1949ac: ;
    if ((*v8) == g_data_0x88d4b0) goto label_0x1949bc;
    r5 = DY_SDK_CALL(objc_enumerationMutation, r3);

label_0x1949bc: ;
    r6 = hook_or_fn_0x190d78(v8[0], @"conversation");
    r7 = hook_or_fn_0x194d7c(r6, @"conversation");
    r8 = [(id)r7 length];
    if (!r8) goto label_0x194a14;
    r9 = [v8[0] class];
    r10 = DY_SDK_CALL(class_getInstanceMethod, r9, r2);
    r11 = hook_or_fn_0x194f90(r10, 118, "@");
    if (!(r11 & 1)) goto label_0x194a18;
    r12 = objc_msgSend(v8[0], r2, r6);
    goto label_0x194a18;
    if ((0 + 1) < r4) goto label_0x1949ac;
    r13 = [(id)r3 countByEnumeratingWithState:&local_0x90 objects:(v29 - 0xe0) count:16];
    if (r13) goto label_0x1949a8;
    r14 = DY_SDK_CALL(NSSelectorFromString, @"containerStartLoadingWithType:", r2, &local_0x90, (v29 - 0xe0));
    r15 = [(id)g_data_0x88d478 allObjects];
    r16 = [(id)r15 countByEnumeratingWithState:&local_0x50 objects:&local_0x150 count:16];
    if (!r16) goto label_0x194b0c;

label_0x194a84: ;
    if ((*v8) == g_data_0x88d000) goto label_0x194a94;
    r17 = DY_SDK_CALL(objc_enumerationMutation, r15);

label_0x194a94: ;
    r18 = hook_or_fn_0x190d78(v8[0], @"dynamicPatchModel");
    r19 = hook_or_fn_0x195030(v8[0], r18);
    r20 = hook_or_fn_0x1951b0(r19, r18);
    if (!r20) goto label_0x194af0;
    r21 = [v8[0] class];
    r22 = DY_SDK_CALL(class_getInstanceMethod, r21, r14);
    r23 = hook_or_fn_0x194f90(r22, 118, "q");
    if (!r23) goto label_0x194af0;
    r24 = objc_msgSend(v8[0], r14, 6);
    if ((0 + 1) < r16) goto label_0x194a88;
    r25 = [(id)r15 countByEnumeratingWithState:&local_0x50 objects:&local_0x150 count:16];
    if (r25) goto label_0x194a84;
    r26 = DY_SDK_CALL(NSSelectorFromString, @"updateData:processorName:", r14, &local_0x50, &local_0x150);
    r27 = [(id)g_data_0x88d480 allObjects];
    r28 = [(id)r27 countByEnumeratingWithState:&local_0x10 objects:&local_0xd0 count:16];
    if (!r28) goto label_0x194c0c;

label_0x194b4c: ;
    if ((*v8) == g_data_0x88d000) goto label_0x194b5c;
    r29 = DY_SDK_CALL(objc_enumerationMutation, r27);

label_0x194b5c: ;
    r30 = hook_or_fn_0x195290(v8[0]);
    r31 = hook_or_fn_0x1954b4(r30);
    if (!r31) goto label_0x194bec;
    r32 = [v8[0] class];
    r33 = DY_SDK_CALL(class_getInstanceMethod, r32, r26);
    r34 = hook_or_fn_0x194f90(r33, 118, "@@");
    if (!r34) goto label_0x194bec;
    r35 = hook_or_fn_0x190d78(v8[0], @"getCurrentData", "@@");
    r36 = hook_or_fn_0x1957d4(r35, r30, "@@");
    if (r36 == r35) goto label_0x194be4;
    r37 = objc_msgSend(v8[0], r26, r36);
    if ((0 + 1) < r28) goto label_0x194b50;
    r38 = [(id)r27 countByEnumeratingWithState:&local_0x10 objects:&local_0xd0 count:16];
    if (r38) goto label_0x194b4c;
    if ((*stack_chk_guard) != v8) goto label_0x194c44;
    return r27;
    if ((*stack_chk_guard) != v8) goto label_0x194c44;
    return DY_SDK_CALL(dispatch_async, dispatch_main_q, __global_block_0x197710, &local_0x10, &local_0xd0);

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
    r1 = [NSThread isMainThread];
    if (!(r1 & 1)) goto label_0x194ccc;
    r2 = [(id)arg0 length];
    if (!r2) goto label_0x194d00;
    r3 = hook_or_fn_0x191df0(r2, arg1, arg2, arg3);
    r4 = [(id)arg0 isEqual:r3];
    if (!(r4 & 1)) goto label_0x194d00;
    r5 = hook_or_fn_0x1948e0(r3, arg1, r3, arg3);
    r6 = [(id)r5 mutableCopy];
    r7 = [(id)r6 removeObjectForKey:arg0];
    r8 = hook_or_fn_0x191c70(@"spark.settings", r6, arg0, arg3);
    r9 = hook_or_fn_0x194938(r8, r6, arg0, arg3);
    r10 = hook_or_fn_0x192488(@"已恢复当前账号的火花显示", r6, arg0, arg3);
    goto label_0x194cf8;
    r11 = [(id)arg0 copy];
    r12 = DY_SDK_CALL(dispatch_async, dispatch_main_q, &local_0x8, arg0, arg3);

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
    r2 = DY_SDK_CALL(objc_sync_enter, r1, arg1, arg2, arg3);
    r3 = [(id)g_data_0x88d470 allObjects];
    r4 = DY_SDK_CALL(objc_sync_exit, r1, arg1, arg2, arg3);
    return ((r3 == 0) ? NSArray0__struct : r3);
    r5 = DY_SDK_CALL(objc_sync_exit, r1, arg1, arg2, arg3);
    r6 = __Unwind_Resume(((r3 == 0) ? NSArray0__struct : r3), arg1, arg2, arg3);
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
    r5 = hook_or_fn_0x190d78(((r4 == 0) ? arg0 : r4), @"type", arg2, arg3);
    r6 = hook_or_fn_0x190d78(((r4 == 0) ? arg0 : r4), @"isCurrentUserAParticipant", arg2, arg3);
    r7 = [NSNumber class];
    r8 = DY_SDK_CALL(objc_opt_isKindOfClass, r5, r7, arg2, arg3);
    if (!(r8 & 1)) goto label_0x194e70;
    r9 = [(id)r5 unsignedIntegerValue];
    if (r9 != 2) goto label_0x194e70;
    r10 = [(id)r2 UTF8String];
    r11 = [(id)r1 UTF8String];
    r12 = [(id)r3 UTF8String];
    r13 = [NSNumber class];
    r14 = DY_SDK_CALL(objc_opt_isKindOfClass, r6, r13, arg2, arg3);
    if (!(r14 & 1)) goto label_0x194ef4;
    r15 = [(id)r6 boolValue];
    if (r10) goto label_0x194efc;
    goto label_0x194f44;
    r16 = [NSNumber class];
    r17 = DY_SDK_CALL(objc_opt_isKindOfClass, r5, r16, arg2, arg3);
    if (!(r17 & 1)) goto label_0x194e88;
    r18 = [(id)r5 unsignedIntegerValue];
    if (r18 != 1) goto label_0x194eec;
    r19 = [(id)r2 UTF8String];
    r20 = [(id)r1 UTF8String];
    r21 = [(id)r3 UTF8String];
    r22 = hook_or_fn_0x1975c8(r19, r20, r21, 0);
    return ((r22 != 0) ? r1 : 0);

label_0x194eec: ;
    goto label_0x194ec4;

label_0x194ef4: ;
    if (!r19) goto label_0x194f44;

label_0x194efc: ;
    if (!r11) goto label_0x194ec0;
    if (!(*r19)) goto label_0x194ec0;
    if (!r12) goto label_0x194ec0;
    if (!(*r11)) goto label_0x194ec0;
    if (((((*r12) != 0) ? (*r12) : (0 + 1)) & 1)) goto label_0x194f44;
    r23 = DY_SDK_CALL(strcmp, r11, r12);
    if (!r23) goto label_0x194f4c;

label_0x194f44: ;
    goto label_0x194ec0;

label_0x194f4c: ;

label_0x194f50: ;
    if (!r19[v8]) goto label_0x194f78;
    if (v8 hi 0x1ff) goto label_0x194ec0;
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
    r1 = DY_SDK_CALL(method_getTypeEncoding, arg0, arg1, arg2, arg3);
    r2 = [NSMethodSignature signatureWithObjCTypes:r1];
    r3 = [(id)r2 methodReturnType];
    if (cond != 0) goto label_0x19500c;
    r4 = [(id)r2 numberOfArguments];
    r5 = DY_SDK_CALL(strlen, arg2, arg1, r1, arg3);
    if (r4 != (r5 + 2)) goto label_0x19500c;

label_0x194ff4: ;
    if (!arg2[0]) goto label_0x195028;
    r6 = [(id)r2 getArgumentTypeAtIndex:(0 + 2)];
    if ((*r6) == arg2[0]) goto label_0x194ff4;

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
    r1 = [NSThread isMainThread];
    if (!r1) goto label_0x1950b8;
    r2 = hook_or_fn_0x190d78(arg1, @"schema", v30, arg3);
    r3 = hook_or_fn_0x196758(r2, @"schema", v30, arg3);
    r4 = DY_SDK_CALL(objc_getAssociatedObject, arg0, 0x88be09, v30, arg3);
    if (!r4) goto label_0x1950e8;
    r5 = [(id)r4 model];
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
    r9 = DY_SDK_CALL(objc_setAssociatedObject, arg0, 0x88be09, r8, 1);
    if (!r8) goto label_0x195198;
    r10 = [(id)r8 setModel:arg1];
    r11 = [(id)r8 setViewModel:arg0];
    r12 = hook_or_fn_0x190d78(arg0, @"context", arg0, 1);
    r13 = hook_or_fn_0x190d78(r12, @"bdxContext", arg0, 1);
    r14 = [(id)r8 setContext:r13];
    if (!r13) goto label_0x195160;
    r15 = DY_SDK_CALL(objc_setAssociatedObject, r13, 0x88be09, r8, 1);

label_0x195160: ;
    if (g_data_0x88d478) goto label_0x195190;
    r16 = [NSHashTable weakObjectsHashTable];
    g_data_0x88d478 = r16;
    r17 = [(id)g_data_0x88d478 addObject:arg0];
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
    r1 = [(id)arg0 account];
    r2 = [(id)r1 UTF8String];
    r3 = [(id)arg0 conversation];
    r4 = [(id)r3 UTF8String];
    r5 = [(id)arg0 nativeConversation];
    r6 = hook_or_fn_0x194d7c(r5, v30, arg2, arg3);
    r7 = [(id)r6 UTF8String];
    r8 = [(id)arg0 nativeConversation];
    r9 = hook_or_fn_0x196c68(r8, v30, arg2, arg3);
    r10 = [(id)r9 UTF8String];
    r11 = hook_or_fn_0x196014(r2, r4, r7, r10);

label_0x19528c: ;
    return v0;
}

// [0x195290..0x1954b4] // Refs: NSHashTable, NSMutableDictionary, NSThread
DYVal hook_or_fn_0x195290(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12, r13, r14, r15, r16;
    DYVal r17, r18, r19, r20, r21, r22;
    DYVal local_0xf;
    r1 = [NSThread isMainThread];
    if (!r1) goto label_0x195350;
    r2 = hook_or_fn_0x190d78(arg0, @"params", arg2, arg3);
    r3 = hook_or_fn_0x190d78(r2, @"context", arg2, arg3);
    r4 = [NSMutableDictionary dictionary];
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
    r11 = [0 count];
    if (r11 != 3) goto label_0x1953ac;
    r12 = [0 copy];
    goto label_0x1953b0;

label_0x1953ac: ;
    r13 = DY_SDK_CALL(objc_getAssociatedObject, arg0, 0x88be09);
    if (!r13) goto label_0x195418;
    r14 = [(id)r13 model];
    if (r14 != r2) goto label_0x195410;
    r15 = [(id)r13 context];
    if (r15 == r3) goto label_0x19549c;
    r16 = hook_or_fn_0x1969a8(r10, 0);
    r17 = DY_SDK_CALL(objc_setAssociatedObject, arg0, 0x88be09, r16, 1);
    if (!r16) goto label_0x19547c;
    r18 = [(id)r16 setModel:r2];
    r19 = [(id)r16 setContext:r3];
    if (g_data_0x88d480) goto label_0x195478;
    r20 = [NSHashTable weakObjectsHashTable];
    g_data_0x88d480 = r20;
    r21 = [(id)g_data_0x88d480 addObject:arg0];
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
    r2 = [(id)arg0 account];
    r3 = [(id)arg0 conversation];
    r4 = hook_or_fn_0x196088(r2, r3, arg2, arg3);
    if (!r4) goto label_0x1956b0;
    if (*0x88d488) goto label_0x195538;
    r5 = [DY_SDK_CALL(NSClassFromString, @"AWEIMStreakHunterBizDataInjector") new];
    if (!r5) goto label_0x1956b0;

label_0x195538: ;
    r6 = DY_SDK_CALL(NSSelectorFromString, @"achievementIMHunterServerDataWithConversation:");
    r7 = [(id)arg0 nativeConversation];
    r8 = (g_data_0x88d4c8)(v0, r6, r7);
    r9 = [(id)arg0 account];
    r10 = [(id)arg0 conversation];
    r11 = hook_or_fn_0x1961ac(r9, r10, r7);
    r12 = [NSDictionary class];
    r13 = DY_SDK_CALL(objc_opt_isKindOfClass, r8, r12, r7);
    if (!(r13 & 1)) goto label_0x1956b8;
    r14 = hook_or_fn_0x19a9d0(r11, r12, r7);
    if (!(r14 & 1)) goto label_0x1956b8;
    r15 = [(id)r8 objectForKey:@"flame"];
    r16 = [NSDictionary class];
    r17 = DY_SDK_CALL(objc_opt_isKindOfClass, r15, r16, @"flame");
    if (!(r17 & 1)) goto label_0x1956c4;
    r18 = [(id)r15 mutableCopy];
    r19 = [(id)r11 objectForKey:@"lit"];
    r20 = [(id)r19 boolValue];
    r21 = [NSNumber numberWithUnsignedInt:@"lit"];
    r22 = [(id)r18 setObject:r21 forKey:@"state"];
    r23 = [(id)r11 objectForKey:@"days"];
    r24 = [(id)r18 setObject:r23 forKey:@"consecutive_days"];
    r25 = [(id)r18 removeObjectForKey:@"relight_days"];
    r26 = [(id)r8 mutableCopy];
    r27 = [(id)r26 setObject:r18 forKey:@"flame"];
    goto label_0x1956cc;

label_0x1956b0: ;
    goto label_0x195798;
    goto label_0x1956d0;
    if (!g_data_0x88d4c0) goto label_0x195724;
    r28 = DY_SDK_CALL(NSSelectorFromString, @"achievementIMHunterClientDataWithConversation:");
    r29 = [(id)arg0 nativeConversation];
    r30 = (g_data_0x88d4c0)(v0, r28, r29);
    goto label_0x195728;

label_0x195724: ;

label_0x195728: ;
    r31 = [NSDictionary class];
    r32 = DY_SDK_CALL(objc_opt_isKindOfClass, r8, r31);
    if (!(r32 & 1)) goto label_0x195788;
    r33 = [NSDictionary class];
    r34 = DY_SDK_CALL(objc_opt_isKindOfClass, 0, r33);
    if (!(r34 & 1)) goto label_0x195788;
    r35 = [NSDictionary dictionaryWithObjects:&local_0x18 forKeys:&local_0x8 count:2];
    goto label_0x19578c;

label_0x195788: ;
    if ((*stack_chk_guard) != (*stack_chk_guard)) goto label_0x1957b0;
    return 0;

label_0x1957b0: ;
    goto label_0x1957bc;

label_0x1957b8: ;
    r36 = __Unwind_Resume();

label_0x1957bc: ;
    if (w1 != 1) goto label_0x1957b8;
    r37 = DY_SDK_CALL(objc_begin_catch);
    r38 = DY_SDK_CALL(objc_end_catch, r37);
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
    r3 = [NSDictionary class];
    r4 = DY_SDK_CALL(objc_opt_isKindOfClass, arg0, r3, v30, arg3);
    if (!(r4 & 1)) goto label_0x19582c;
    r5 = hook_or_fn_0x195c70(arg0, arg1, v30, arg3);
    goto label_0x1959b4;

label_0x19582c: ;
    r6 = [NSString class];
    r7 = DY_SDK_CALL(objc_opt_isKindOfClass, arg0, r6);
    if (!(r7 & 1)) goto label_0x1958e4;
    r8 = [(id)arg0 length];
    if (v8) goto label_0x1958e4;
    r9 = [(id)arg0 dataUsingEncoding:4];
    r10 = [NSJSONSerialization JSONObjectWithData:r9 options:0 error:0];
    r11 = hook_or_fn_0x195c70(r10, arg1, r9, 0);
    if (r11 == r10) goto label_0x195994;
    r12 = [NSJSONSerialization isValidJSONObject:r11];
    if (!r12) goto label_0x195994;
    r13 = [NSJSONSerialization dataWithJSONObject:r11 options:0 error:0];
    if (!r13) goto label_0x1959c8;
    r14 = [[NSString alloc] initWithData:r13 encoding:4];
    r15 = hook_or_fn_0x195f30(r14, arg1, r13, 4);
    goto label_0x1959d0;
    r16 = DY_SDK_CALL(objc_opt_isKindOfClass, arg0, DY_SDK_CALL(NSClassFromString, @"LynxTemplateData"), r13, 4);
    if (!(r16 & 1)) goto label_0x1959ac;
    r17 = hook_or_fn_0x190d78(arg0, @"dictionary", r13, 4);
    r18 = hook_or_fn_0x195c70(r17, arg1, r13, 4);
    if (r18 == r17) goto label_0x19599c;
    r19 = hook_or_fn_0x190d78(arg0, @"deepClone", r13, 4);
    r20 = DY_SDK_CALL(NSSelectorFromString, @"updateWithDictionary:", @"deepClone", r13, 4);
    if (!r19) goto label_0x19598c;
    if (r19 == arg0) goto label_0x19598c;
    r21 = [(id)r19 class];
    r22 = DY_SDK_CALL(class_getInstanceMethod, r21, r20, r13, 4);
    r23 = hook_or_fn_0x194f90(r22, 118, "@", 4);
    if (!r23) goto label_0x19598c;
    r24 = objc_msgSend(r19, r20, r18);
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
    r1 = DY_SDK_CALL(objc_getAssociatedObject, arg0, 0x88ba30, v30, arg3);
    if (!r1) goto label_0x195ac8;
    if (!arg1) goto label_0x195ac0;
    r2 = [(id)r1 objectForKeyedSubscript:@"account"];
    r3 = [(id)r2 UTF8String];
    r4 = [(id)r1 objectForKeyedSubscript:@"conversation"];
    r5 = [(id)r4 UTF8String];
    r6 = [(id)arg1 account];
    r7 = [(id)r6 UTF8String];
    r8 = [(id)arg1 conversation];
    r9 = [(id)r8 UTF8String];
    r10 = hook_or_fn_0x196014(r3, r5, r7, r9);
    if ((r10 & 1)) goto label_0x195acc;

label_0x195ac0: ;
    goto label_0x195c50;

label_0x195ac8: ;
    if (!arg1) goto label_0x195b1c;
    r11 = [NSDictionary class];
    r12 = DY_SDK_CALL(objc_opt_isKindOfClass, arg0, r11);
    if (!(r12 & 1)) goto label_0x195af0;
    goto label_0x195b74;
    r13 = DY_SDK_CALL(objc_opt_isKindOfClass, arg0, DY_SDK_CALL(NSClassFromString, @"LynxTemplateData"));
    if (!(r13 & 1)) goto label_0x195b24;
    r14 = hook_or_fn_0x190d78(arg0, @"dictionary");
    goto label_0x195b74;

label_0x195b1c: ;
    goto label_0x195c50;
    r15 = [1[0xb88] class];
    r16 = DY_SDK_CALL(objc_opt_isKindOfClass, arg0, r15);
    if (!(r16 & 1)) goto label_0x195b70;
    r17 = [(id)arg0 length];
    if (v8) goto label_0x195b70;
    r18 = [(id)arg0 dataUsingEncoding:4];
    r19 = [NSJSONSerialization JSONObjectWithData:r18 options:0 error:0];
    goto label_0x195b74;

label_0x195b70: ;
    r20 = [NSDictionary class];
    r21 = DY_SDK_CALL(objc_opt_isKindOfClass, 0, r20);
    if (!(r21 & 1)) goto label_0x195bd8;
    r22 = [0 objectForKeyedSubscript:@"__clientData"];
    r23 = [NSDictionary class];
    r24 = DY_SDK_CALL(objc_opt_isKindOfClass, ((r22 == 0) ? 0 : r22), r23, @"__clientData");
    if (!(r24 & 1)) goto label_0x195be0;
    r25 = [((r22 == 0) ? 0 : r22) objectForKeyedSubscript:@"conversation_info"];
    goto label_0x195be4;

label_0x195bd8: ;
    goto label_0x195c4c;

label_0x195be0: ;
    r26 = [NSDictionary class];
    r27 = DY_SDK_CALL(objc_opt_isKindOfClass, 0, r26);
    if (!(r27 & 1)) goto label_0x195c38;
    r28 = [0 objectForKeyedSubscript:@"conversation_id"];
    if (!r28) goto label_0x195c3c;
    r29 = [1[0xb88] class];
    r30 = DY_SDK_CALL(objc_opt_isKindOfClass, r28, r29, @"conversation_id");
    if (!(r30 & 1)) goto label_0x195c68;
    r31 = [(id)arg1 conversation];
    r32 = [(id)r28 isEqual:r31];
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
    r1 = [NSDictionary class];
    r2 = DY_SDK_CALL(objc_opt_isKindOfClass, arg0, r1, v30, arg3);
    if (!(r2 & 1)) goto label_0x195d3c;
    r3 = hook_or_fn_0x1951b0(arg1, r1, v30, arg3);
    if (!(r3 & 1)) goto label_0x195d3c;
    r4 = hook_or_fn_0x1954b4(arg1, r1, v30, arg3);
    if (!r4) goto label_0x195d48;
    r5 = [(id)r4 objectForKeyedSubscript:@"server"];
    r6 = [(id)r4 objectForKeyedSubscript:@"client"];
    r7 = [NSDictionary class];
    r8 = DY_SDK_CALL(objc_opt_isKindOfClass, arg0, r7, @"client", arg3);
    if (!(r8 & 1)) goto label_0x195d54;
    r9 = [NSDictionary class];
    r10 = DY_SDK_CALL(objc_opt_isKindOfClass, r5, r9, @"client", arg3);
    if (!(r10 & 1)) goto label_0x195d60;
    r11 = [(id)r5 objectForKey:@"flame"];
    goto label_0x195d64;
    goto label_0x195f10;
    goto label_0x195f0c;
    goto label_0x195ed0;

label_0x195d60: ;
    r12 = [NSDictionary class];
    r13 = DY_SDK_CALL(objc_opt_isKindOfClass, 0, r12);
    if (!(r13 & 1)) goto label_0x195d9c;
    r14 = [0 objectForKey:@"consecutive_days"];
    goto label_0x195da0;

label_0x195d9c: ;
    r15 = [@[@"__serverData", @"__serverDataExtra", @"__clientData"] countByEnumeratingWithState:&local_0x30 objects:&local_0x70 count:16];
    if (!r15) goto label_0x195e7c;

label_0x195dc4: ;
    if ((*v8) == (*v8)) goto label_0x195ddc;
    r16 = DY_SDK_CALL(objc_enumerationMutation, @[@"__serverData", @"__serverDataExtra", @"__clientData"]);

label_0x195ddc: ;
    r17 = [(id)arg0 objectForKey:v8[0]];
    r18 = [v8[0] isEqual:@"__clientData"];
    if (!(r18 & 1)) goto label_0x195e1c;
    r19 = hook_or_fn_0x19b0b8(r17, 0);
    goto label_0x195e34;
    r20 = hook_or_fn_0x19ac88(r17, @[@"flame"]);
    if (r20 == r17) goto label_0x195e50;
    if (0) goto label_0x195e48;
    r21 = [(id)arg0 mutableCopy];
    r22 = [(id)r21 setObject:r20 forKey:v8[0]];
    if ((0 + 1) < r15) goto label_0x195dc8;
    r23 = [@[@"__serverData", @"__serverDataExtra", @"__clientData"] countByEnumeratingWithState:&local_0x30 objects:&local_0x70 count:16];
    if (r23) goto label_0x195dc4;
    goto label_0x195e80;

label_0x195e7c: ;

label_0x195e80: ;
    r24 = hook_or_fn_0x19ac88(((0 == 0) ? arg0 : 0), @"__clientData", @[@"flame"]);
    r25 = hook_or_fn_0x19b0b8(r24, (0 + 1), 0);
    if (r25 == arg0) goto label_0x195f04;
    r26 = hook_or_fn_0x195f30(r25, v8[0], 0);
    goto label_0x195f08;

label_0x195f04: ;
    if ((*stack_chk_guard) != v8) goto label_0x195f2c;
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
    r1 = [(id)arg1 account];
    r2 = [(id)r1 length];
    if (!r2) goto label_0x195ff4;
    r3 = [(id)arg1 conversation];
    r4 = [(id)r3 length];
    if (!r4) goto label_0x195ff8;
    r5 = [(id)arg1 account];
    r6 = [(id)arg1 conversation];
    r7 = [NSDictionary dictionaryWithObjects:&local_0x18 forKeys:&local_0x8 count:2];
    r8 = DY_SDK_CALL(objc_setAssociatedObject, arg0, 0x88ba30, r7, 1);
    if ((*stack_chk_guard) != (*stack_chk_guard)) goto label_0x196010;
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
    if (!(*arg0)) goto label_0x19607c;
    if (!arg3) goto label_0x19607c;
    if (!arg2) goto label_0x19607c;
    if (!(*arg1)) goto label_0x19607c;
    r1 = DY_SDK_CALL(strcmp, arg0, arg2, arg2, arg3);
    if (!r1) goto label_0x19606c;
    goto label_0x19607c;
    r2 = DY_SDK_CALL(strcmp, arg1, arg3, arg2, arg3);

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
    r1 = [(id)arg0 length];
    if (!r1) goto label_0x19615c;
    r2 = [(id)arg1 length];
    if (!r2) goto label_0x19615c;
    r3 = hook_or_fn_0x191df0(r2, arg1, v30, arg3);
    r4 = [(id)arg0 isEqual:r3];
    if (!r4) goto label_0x19615c;
    r5 = [NSArray arrayWithObjects:&local_0x8 count:2];
    r6 = hook_or_fn_0x1961ac(arg0, arg1, &local_0x8, 2);
    r7 = hook_or_fn_0x1963e8(r6, arg1, &local_0x8, 2);
    r8 = DY_SDK_CALL(objc_sync_enter, r7, arg1, &local_0x8, 2);
    if (((r6 == 0) & 1)) goto label_0x19617c;
    if (g_data_0x88ba20) goto label_0x196150;
    r9 = [NSMutableSet set];
    g_data_0x88ba20 = r9;
    r10 = [(id)g_data_0x88ba20 addObject:r5];
    goto label_0x196184;

label_0x19615c: ;
    if ((*stack_chk_guard) != (*stack_chk_guard)) goto label_0x196194;
    return 0;
    r11 = [0 containsObject:r5];
    r12 = DY_SDK_CALL(objc_sync_exit, r7, r5);
    goto label_0x196160;

label_0x196194: ;
    r13 = DY_SDK_CALL(objc_sync_exit, r7);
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
    r1 = [(id)arg0 length];
    if (!r1) goto label_0x196300;
    r2 = [(id)arg1 length];
    if (!r2) goto label_0x196300;
    r3 = hook_or_fn_0x191df0(r2, arg1, v30, arg3);
    r4 = [(id)arg0 isEqual:r3];
    if (!r4) goto label_0x196310;
    r5 = hook_or_fn_0x190cc4(@"spark.enabled", arg1, r3, arg3);
    if (!r5) goto label_0x196300;
    r6 = hook_or_fn_0x19632c(arg0, arg1, r3, arg3);
    r7 = [(id)r6 objectForKeyedSubscript:@"enabled"];
    r8 = [NSNumber class];
    r9 = DY_SDK_CALL(objc_opt_isKindOfClass, r7, r8, @"enabled", arg3);
    if (!(r9 & 1)) goto label_0x19630c;
    r10 = [(id)r6 objectForKeyedSubscript:@"enabled"];
    r11 = [(id)r10 boolValue];
    if (!r11) goto label_0x196310;
    r12 = [(id)r6 objectForKeyedSubscript:@"lit"];
    r13 = [NSNumber class];
    r14 = DY_SDK_CALL(objc_opt_isKindOfClass, r12, r13, @"lit", arg3);
    if (!(r14 & 1)) goto label_0x19630c;
    r15 = [(id)r6 objectForKeyedSubscript:@"days"];
    r16 = [NSNumber class];
    r17 = DY_SDK_CALL(objc_opt_isKindOfClass, r15, r16, @"days", arg3);
    if (!(r17 & 1)) goto label_0x196308;
    r18 = [(id)r6 objectForKeyedSubscript:@"days"];
    r19 = [(id)r18 stringValue];
    r20 = [(id)r19 UTF8String];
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
    r1 = [(id)arg0 length];
    if (!r1) goto label_0x1963a8;
    r2 = [(id)arg1 length];
    if (!r2) goto label_0x1963d4;
    r3 = hook_or_fn_0x1948e0(r2, arg1, arg2, arg3);
    r4 = [(id)r3 objectForKeyedSubscript:arg0];
    r5 = [NSDictionary class];
    r6 = DY_SDK_CALL(objc_opt_isKindOfClass, r4, r5, arg0, arg3);
    if (!(r6 & 1)) goto label_0x1963b0;
    r7 = [(id)r4 objectForKeyedSubscript:arg1];
    goto label_0x1963b4;
    goto label_0x1963d4;

label_0x1963b0: ;

label_0x1963b4: ;
    r8 = [NSDictionary class];
    r9 = DY_SDK_CALL(objc_opt_isKindOfClass, 0, r8);
    return ((cond != 0) ? 0 : NSDictionary0__struct);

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
    r1 = DY_SDK_CALL(dispatch_once, 0x88d4a8, __global_block_0x196434);
    goto label_0x196404;
    return (DYVal)DYVal();
}

// [0x196434..0x196460] // GlobalBlock struct @ 0x73f6a0 | Refs: NSObject
DYVal __global_block_invoke_0x196434(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1;
    r1 = [NSObject new];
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
    r1 = [NSNull null];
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
    r7 = [NSNull null];

label_0x196554: ;
    r8 = [NSArray arrayWithObjects:(v29 - 0xf0) count:2];
    if (r4) goto label_0x196578;

label_0x196578: ;
    r9 = [(id)r8 countByEnumeratingWithState:&local_0x70 objects:(v29 - 0xe0) count:16];
    if (!r9) goto label_0x196728;

label_0x196594: ;
    if ((*v8) == (*v8)) goto label_0x1965a8;
    r10 = DY_SDK_CALL(objc_enumerationMutation, r8);

label_0x1965a8: ;
    r11 = [NSNull null];
    if (v8[0] == r11) goto label_0x1966e4;
    r12 = hook_or_fn_0x190d78(v8[0], @"queryItems");
    if (!r12) goto label_0x196608;
    r13 = [NSDictionary class];
    r14 = DY_SDK_CALL(objc_opt_isKindOfClass, r12, r13);
    if (!(r14 & 1)) goto label_0x196710;
    r15 = hook_or_fn_0x197240(arg0, r12, arg2);
    if (!r15) goto label_0x196710;

label_0x196608: ;
    r16 = [NSMutableDictionary dictionary];
    r17 = [@[@"channel", @"bundle"] countByEnumeratingWithState:&local_0x30 objects:&local_0xb0 count:16];
    if (!r17) goto label_0x1966b8;

label_0x196640: ;
    if ((*v8) == @selector(iconOnlyMode)) goto label_0x196658;
    r18 = DY_SDK_CALL(objc_enumerationMutation, @[@"channel", @"bundle"]);

label_0x196658: ;
    r19 = hook_or_fn_0x190d78(v8[0], v8[0]);
    if (!r19) goto label_0x196684;
    r20 = [NSString class];
    r21 = DY_SDK_CALL(objc_opt_isKindOfClass, r19, r20);
    if (!(r21 & 1)) goto label_0x196704;
    r22 = [(id)r19 length];
    if (!r22) goto label_0x196694;
    r23 = [(id)r16 setObject:r19 forKeyedSubscript:v8[0]];
    if ((0 + 1) < r17) goto label_0x196644;
    r24 = [@[@"channel", @"bundle"] countByEnumeratingWithState:&local_0x30 objects:&local_0xb0 count:16];
    if (r24) goto label_0x196640;
    r25 = hook_or_fn_0x197240(arg0, r16, r19, &local_0xb0);
    if (!r25) goto label_0x196714;
    if ((0 + 1) < r9) goto label_0x19659c;
    r26 = [(id)r24 countByEnumeratingWithState:&local_0x70 objects:(v29 - 0xe0) count:16];
    if (r26) goto label_0x196594;
    goto label_0x196718;

label_0x196714: ;

label_0x196718: ;
    goto label_0x19672c;

label_0x196720: ;
    goto label_0x196730;

label_0x196728: ;
    if ((*stack_chk_guard) != v8) goto label_0x196754;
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
    r1 = [NSString class];
    r2 = DY_SDK_CALL(objc_opt_isKindOfClass, arg0, r1, arg2, arg3);
    if (!(r2 & 1)) goto label_0x19678c;
    r3 = [(id)arg0 length];
    goto label_0x1967cc;

label_0x19678c: ;
    r4 = [NSURL class];
    r5 = DY_SDK_CALL(objc_opt_isKindOfClass, arg0, r4);
    if (!(r5 & 1)) goto label_0x1967c8;
    r6 = [(id)arg0 absoluteString];
    r7 = [(id)r6 length];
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
    r2 = [(id)arg0 account];
    r3 = [(id)r2 UTF8String];
    r4 = [(id)arg0 conversation];
    r5 = [(id)r4 UTF8String];
    r6 = hook_or_fn_0x191df0(r5, arg1, v30, arg3);
    r7 = [(id)r6 UTF8String];
    r8 = [(id)arg1 objectForKeyedSubscript:@"conversation_id"];
    r9 = [(id)r8 UTF8String];
    r10 = [(id)arg0 channel];
    r11 = [(id)r10 UTF8String];
    r12 = [(id)arg0 bundle];
    r13 = [(id)r12 UTF8String];
    r14 = [(id)arg1 objectForKeyedSubscript:@"channel"];
    r15 = [(id)r14 UTF8String];
    r16 = [(id)arg1 objectForKeyedSubscript:@"bundle"];
    r17 = [(id)r16 UTF8String];
    r18 = hook_or_fn_0x196014(r17, arg1, r7, r9);
    if (!r11) goto label_0x196974;
    if (!r18) goto label_0x196974;
    if (!r13) goto label_0x196974;
    if (!(*r11)) goto label_0x196974;
    if (!r17) goto label_0x196974;
    if (!r15) goto label_0x196974;
    if (!(*r13)) goto label_0x196974;
    r19 = DY_SDK_CALL(strcmp, r11, r15, r7, r9);
    if (!r19) goto label_0x196960;
    goto label_0x196974;

label_0x196958: ;
    goto label_0x196994;

label_0x196960: ;
    r20 = DY_SDK_CALL(strcmp, r13, r17);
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
    r1 = [NSThread isMainThread];
    if (!arg1) goto label_0x196b34;
    if (!r1) goto label_0x196b34;
    r2 = [(id)g_data_0x88ba18 reverseObjectEnumerator];
    r3 = [(id)r2 countByEnumeratingWithState:&local_0x0 objects:&local_0x48 count:16];
    if (!r3) goto label_0x196a2c;

label_0x1969f8: ;
    if ((*v8) == g_data_0x88b000) goto label_0x196a08;
    r4 = DY_SDK_CALL(objc_enumerationMutation, r2);
    r5 = hook_or_fn_0x1967dc((*v8)[0], arg1);
    if ((r5 & 1)) goto label_0x196b00;
    if ((0 + 1) < r3) goto label_0x1969fc;
    r6 = [(id)r2 countByEnumeratingWithState:&local_0x0 objects:&local_0x48 count:16];
    if (r6) goto label_0x1969f8;
    r7 = [(id)arg1 objectForKeyedSubscript:@"channel"];
    r8 = [(id)r7 isEqual:@"im_flame_reactlynx"];
    if (!r8) goto label_0x196b2c;
    r9 = [(id)arg1 objectForKeyedSubscript:@"bundle"];
    r10 = [(id)r9 isEqual:@"react_popup_fire_achievement/template.js"];
    if (!r10) goto label_0x196b50;
    r11 = DY_SDK_CALL(NSSelectorFromString, @"conversationForIdentifier:", arg1, @"react_popup_fire_achievement/template.js", &local_0x48);
    r12 = DY_SDK_CALL(class_getClassMethod, DY_SDK_CALL(NSClassFromString, @"IESIMConversationUtility"), r11, @"react_popup_fire_achievement/template.js", &local_0x48);
    r13 = hook_or_fn_0x194f90(r12, 64, "@", &local_0x48);
    if (!r13) goto label_0x196b50;
    r14 = [(id)arg1 objectForKeyedSubscript:@"conversation_id"];
    r15 = objc_msgSend(DY_SDK_CALL(NSClassFromString, @"IESIMConversationUtility"), r11, r14);
    r16 = hook_or_fn_0x196b5c(r15, arg0, arg1, &local_0x48);
    goto label_0x196b30;

label_0x196b00: ;
    r17 = [(id)r14 nativeConversation];
    r18 = hook_or_fn_0x196b5c(r17, arg0, arg1);
    goto label_0x196b30;

label_0x196b2c: ;
    if ((*stack_chk_guard) != v8) goto label_0x196b58;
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
    r3 = [(id)r1 length];
    if (!r3) goto label_0x196c44;
    r4 = [(id)arg2 objectForKeyedSubscript:@"conversation_id"];
    r5 = [(id)r2 isEqual:r4];
    if (!r5) goto label_0x196c44;
    r6 = [DY778SparkPanelBinding new];
    r7 = [(id)r6 setAccount:r1];
    r8 = [(id)r6 setConversation:r2];
    r9 = [(id)r6 setNativeConversation:arg0];
    r10 = [(id)r6 setSchema:arg1];
    r11 = [(id)arg2 objectForKeyedSubscript:@"channel"];
    r12 = [(id)r6 setChannel:r11];
    r13 = [(id)arg2 objectForKeyedSubscript:@"bundle"];
    r14 = [(id)r6 setBundle:r13];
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
    r8 = [(id)r5 length];
    if (!r8) goto label_0x196d4c;
    r9 = [(id)r7 length];
    if (!r9) goto label_0x196d4c;
    r10 = [(id)r5 isEqual:r7];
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
    r18 = [(id)r17 length];
    if (!r18) goto label_0x196e28;
    r19 = [(id)r17 length];
    if (r19 ls 0x200) goto label_0x196e30;

label_0x196e28: ;
    goto label_0x196eac;
    r20 = hook_or_fn_0x190d78(arg0, @"con");
    r21 = hook_or_fn_0x190d78(((r20 == 0) ? arg0 : r20), @"type");
    r22 = [NSNumber class];
    r23 = DY_SDK_CALL(objc_opt_isKindOfClass, r21, r22);
    if (!(r23 & 1)) goto label_0x196e88;
    r24 = [(id)r21 unsignedIntegerValue];
    if (r24 == 2) goto label_0x196ea4;
    r25 = [(id)r17 UTF8String];
    r26 = hook_or_fn_0x196ecc(r25, 0, 0, 0);
    return ((r26 != 0) ? r17 : 0);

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
    if (!(*arg0)) goto label_0x196ffc;
    if (!(*arg0)) goto label_0x196f94;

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
    if (w15 hi -11) goto label_0x196f7c;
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
    if ((*v8) != 49) goto label_0x197000;
    if (v26 hi 32) goto label_0x197000;
    if (v23 hi 32) goto label_0x197000;
    if ((*v25) == 48) goto label_0x196ffc;
    if ((*v24) != 48) goto label_0x197024;

label_0x196ffc: ;
    if ((*stack_chk_guard) != (*stack_chk_guard)) goto label_0x197064;
    return 0;

label_0x197024: ;
    if (v26 != v23) goto label_0x19703c;
    r1 = DY_SDK_CALL(memcmp, v25, v24, v23);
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
    r2 = [(id)r1 length];
    if (!r2) goto label_0x1971f4;
    r3 = [NSURLComponents componentsWithString:r1];
    if (!r3) goto label_0x1971fc;
    r4 = [NSMutableDictionary dictionary];
    r5 = [(id)r3 queryItems];
    r6 = [(id)r5 countByEnumeratingWithState:&local_0x20 objects:&local_0x60 count:16];
    if (!r6) goto label_0x1971d0;

label_0x19710c: ;
    if ((*v8) == @selector(iconOnlyMode)) goto label_0x19711c;
    r7 = DY_SDK_CALL(objc_enumerationMutation, r5);
    r8 = [(*v8)[0] name];
    r9 = [@[@"conversation_id", @"channel", @"bundle"] containsObject:r8];
    if (!r9) goto label_0x1971b8;
    r10 = [(*v8)[0] value];
    r11 = [(id)r10 length];
    if (!r11) goto label_0x197204;
    r12 = [(*v8)[0] name];
    r13 = [(id)r4 objectForKeyedSubscript:r12];
    if (r13) goto label_0x197208;
    r14 = [(*v8)[0] value];
    r15 = [(*v8)[0] name];
    r16 = [(id)r4 setObject:r14 forKeyedSubscript:r15];
    if ((0 + 1) < r6) goto label_0x197110;
    r17 = [(id)r5 countByEnumeratingWithState:&local_0x20 objects:&local_0x60 count:16];
    if (r17) goto label_0x19710c;
    r18 = hook_or_fn_0x197240((0 + 1), r4, arg2, &local_0x60);
    goto label_0x197214;

label_0x1971ec: ;
    goto label_0x197224;

label_0x1971f4: ;
    goto label_0x197220;

label_0x1971fc: ;
    goto label_0x19721c;
    if ((*stack_chk_guard) != v8) goto label_0x19723c;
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
    r1 = [NSDictionary class];
    r2 = DY_SDK_CALL(objc_opt_isKindOfClass, arg1, r1, arg2, v30);
    if (!(r2 & 1)) goto label_0x1973b8;
    r3 = [@[@"conversation_id", @"channel", @"bundle"] countByEnumeratingWithState:&local_0x10 objects:&local_0x50 count:16];
    if (!r3) goto label_0x1973d0;

label_0x19728c: ;
    if ((*v8) == (*1)) goto label_0x1972a4;
    r4 = DY_SDK_CALL(objc_enumerationMutation, @[@"conversation_id", @"channel", @"bundle"]);

label_0x1972a4: ;
    r5 = [(id)arg1 objectForKeyedSubscript:v8[0]];
    if (!r5) goto label_0x197398;
    r6 = [(id)arg1 objectForKeyedSubscript:v8[0]];
    r7 = [NSNull null];
    if (r6 == r7) goto label_0x1973c8;
    r8 = hook_or_fn_0x191d50(r6, v8[0]);
    r9 = [(id)r8 length];
    if (!r9) goto label_0x1973c4;
    r10 = [v8[0] isEqual:@"conversation_id"];
    if ((r10 & 1)) goto label_0x19732c;
    r11 = [NSString class];
    r12 = DY_SDK_CALL(objc_opt_isKindOfClass, r6, r11, @"conversation_id");
    if (!(r12 & 1)) goto label_0x1973c4;

label_0x19732c: ;
    *arg2 = 1;
    r13 = [(id)arg0 objectForKeyedSubscript:v8[0]];
    r14 = [(id)r13 UTF8String];
    r15 = [(id)r8 UTF8String];
    if (!r14) goto label_0x197384;
    if (!r15) goto label_0x197384;
    if (!(*r14)) goto label_0x197384;
    if (!(*r15)) goto label_0x197384;
    r16 = DY_SDK_CALL(strcmp, r14, r15, v8[0]);
    if (r16) goto label_0x1973c0;

label_0x197384: ;
    r17 = [(id)arg0 setObject:r8 forKeyedSubscript:v8[0]];
    if ((0 + 1) < r3) goto label_0x197290;
    r18 = [@[@"conversation_id", @"channel", @"bundle"] countByEnumeratingWithState:&local_0x10 objects:&local_0x50 count:16];
    if (r18) goto label_0x19728c;
    goto label_0x1973d0;
    if ((*stack_chk_guard) != 1) goto label_0x1973ec;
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
    r1 = [NSMutableDictionary dictionary];
    r2 = hook_or_fn_0x197068(r1, arg0, &local_0xf, arg3);
    if (!r2) goto label_0x197454;
    r3 = [(id)r1 count];
    if (r3 != 3) goto label_0x197454;
    r4 = [(id)r1 copy];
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
    if (!DY_SDK_CALL(NSClassFromString, @"TIMXOModel")) goto label_0x19759c;
    r2 = DY_SDK_CALL(objc_opt_isKindOfClass, ((r1 == 0) ? arg0 : r1), DY_SDK_CALL(NSClassFromString, @"TIMXOModel"), arg2, arg3);
    if (!(r2 & 1)) goto label_0x19759c;
    r3 = DY_SDK_CALL(class_getInstanceVariable, DY_SDK_CALL(NSClassFromString, @"TIMXOModel"), "_r", arg2, arg3);
    if (!r3) goto label_0x19759c;
    r4 = DY_SDK_CALL(ivar_getTypeEncoding, r3, "_r", arg2, arg3);
    if (!r4) goto label_0x19759c;
    if ((*r4) != 64) goto label_0x19759c;
    r5 = DY_SDK_CALL(object_getIvar, ((r1 == 0) ? arg0 : r1), r3, arg2, arg3);
    r6 = hook_or_fn_0x190d78(r5, @"config", arg2, arg3);
    r7 = hook_or_fn_0x190d78(r6, @"uid", arg2, arg3);
    r8 = hook_or_fn_0x191d50(r7, @"uid", arg2, arg3);
    r9 = [(id)r8 length];
    if (!r9) goto label_0x1975b4;
    r10 = [(id)r8 isEqualToString:@"0"];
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
    if (!(*arg2)) goto label_0x197614;
    r2 = DY_SDK_CALL(strcmp, arg2, arg1, &local_0x7, arg3);
    if (!r2) goto label_0x197614;
    goto label_0x197634;

label_0x197614: ;
    if (!arg3) goto label_0x197630;
    if (!(*arg3)) goto label_0x197630;
    r3 = DY_SDK_CALL(strcmp, arg3, &local_0x7);
    goto label_0x197634;

label_0x197630: ;
    if ((*stack_chk_guard) != (*stack_chk_guard)) goto label_0x197644;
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
    if (!(*arg1)) goto label_0x1976c8;
    r1 = hook_or_fn_0x196ecc(arg0, &local_0x18, &local_0x8, &local_0x10);
    if (!r1) goto label_0x1976cc;
    r2 = DY_SDK_CALL(strlen, arg1, &local_0x18, &local_0x8, &local_0x10);
    if (r2 != v20) goto label_0x1976ac;
    r3 = DY_SDK_CALL(memcmp, arg1, &local_0x18, r2, &local_0x10);
    if (!r3) goto label_0x1976d8;

label_0x1976ac: ;
    if (r2 != v8) goto label_0x1976c8;
    r4 = DY_SDK_CALL(memcmp, arg1, r2);
    if (!r4) goto label_0x1976e4;

label_0x1976c8: ;

label_0x1976cc: ;
    return v0;
    return 0;

label_0x1976d8: ;
    goto label_0x1976e8;

label_0x1976e4: ;

label_0x1976e8: ;
    if (!(*v8)) goto label_0x1976cc;
    if (v20 hi 32) goto label_0x1976cc;
    r5 = DY_SDK_CALL(memcpy, arg2, (*v8), v20);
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
    r1 = [[UITableViewCell alloc] initWithStyle:3 reuseIdentifier:0];
    r2 = [DAITheme cardBg];
    r3 = [(id)r1 setBackgroundColor:r2];
    r4 = [UIListContentConfiguration subtitleCellConfiguration];
    r5 = [(id)r4 setText:arg0];
    r6 = [(id)r4 setSecondaryText:arg1];
    r7 = [UIFont systemFontOfSize:arg1 weight:0];
    r8 = [(id)r4 textProperties];
    r9 = [(id)r8 setFont:r7];
    r10 = [UIFont systemFontOfSize:r7 weight:0];
    r11 = [(id)r4 secondaryTextProperties];
    r12 = [(id)r11 setFont:r10];
    r13 = [(id)r4 textProperties];
    r14 = [(id)r13 setNumberOfLines:0];
    r15 = [(id)r4 secondaryTextProperties];
    r16 = [(id)r15 setNumberOfLines:0];
    r17 = [DAITheme primaryText];
    r18 = [(id)r4 textProperties];
    r19 = [(id)r18 setColor:r17];
    r20 = [DAITheme secondaryText];
    r21 = [(id)r4 secondaryTextProperties];
    r22 = [(id)r21 setColor:r20];
    r23 = [(id)r4 setDirectionalLayoutMargins:r20];
    r24 = [(id)r1 setContentConfiguration:r4];
    r25 = [(id)r1 setAccessoryType:arg2];
    return r1;
}

// [0x1978d0..0x1979a0]
DYVal hook_or_fn_0x1978d0(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r2, r3, r4, r5, r6, r7, r8, tmp1;
    if (!arg0) goto label_0x19796c;
    if (!0x88cd60[((arg2 != 0) ? 0x730 : 0x738)]) goto label_0x19796c;
    return (g_data_0x88b600)(0x88b600, arg1, arg2, arg3);
    g_data_0x88b600 = (g_data_0x88b600 + 1);
    tmp1 = ((arg2 != 0) ? @"imStreakInfoChatDataModelForConversation:" : @"imStreakFlameInfoModelForConversation:");
    r2 = DY_SDK_CALL(NSSelectorFromString, tmp1, arg1, arg2, arg3);
    r3 = (0x88cd60[((arg2 != 0) ? 0x730 : 0x738)])(arg0, r2, arg1, arg3);
    g_data_0x88b600 = (g_data_0x88b600 - 1);
    return r3;
    r4 = DY_SDK_CALL(objc_begin_catch, r3, r2, arg1, arg3);
    g_data_0x88b600 = (g_data_0x88b600 - 1);
    r5 = DY_SDK_CALL(objc_exception_rethrow, r4, r2, arg1, arg3);
    r6 = DY_SDK_CALL(objc_end_catch, r5, r2, arg1, arg3);
    r7 = __Unwind_Resume(r5, r2, arg1, arg3);
    r8 = DY_SDK_CALL(objc_terminate, r7, r2, arg1, arg3);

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
    r1 = [NSThread isMainThread];
    if (!(r1 & 1)) goto label_0x1981e8;
    r2 = NSUserDefaults.standardUserDefaults;
    r3 = [NSDictionary dictionaryWithObjects:(v29 - 0x80) forKeys:(v29 - 0x90) count:2];
    r4 = [(id)r2 registerDefaults:r3];
    r5 = [@[@"imStreakFlameInfoModelForConversation:", @"imStreakInfoChatDataModelForConversation:"] count];
    if (0 >= r5) goto label_0x197b08;
    if (((0x88bd68 + 0)[0x227] & 1)) goto label_0x197b00;
    r6 = [@[@"imStreakFlameInfoModelForConversation:", @"imStreakInfoChatDataModelForConversation:"] objectAtIndexedSubscript:0];
    r7 = DY_SDK_CALL(NSSelectorFromString, r6, arg1, 0, (v29 - 0x90));
    r8 = DY_SDK_CALL(class_getInstanceMethod, DY_SDK_CALL(NSClassFromString, @"_TtC15AWEIMGrowthImpl23StreakModuleServiceImpl"), r7, 0, (v29 - 0x90));
    r9 = hook_or_fn_0x194f90(r8, 64, "@", (v29 - 0x90));
    if (!r9) goto label_0x197b00;
    r10 = DY_SDK_CALL(method_getImplementation, r8, 64, "@", (v29 - 0x90));
    0x88cd60[((0 == 0) ? 0x738 : 0x730)] = r10;
    r11 = DY_SDK_CALL(imp_implementationWithBlock, (v29 - 0xe8), 64, "@", (v29 - 0x90));
    r12 = DY_SDK_CALL(method_getTypeEncoding, r8, 64, "@", (v29 - 0x90));
    DY_SDK_CALL(class_replaceMethod, DY_SDK_CALL(NSClassFromString, @"_TtC15AWEIMGrowthImpl23StreakModuleServiceImpl"), r7, r11, r12);
    *((0x88bd68 + 0) + 0x227) = 1;

label_0x197b00: ;
    goto label_0x197a54;

label_0x197b08: ;
    r13 = hook_or_fn_0x19213c(@"spark.nativeFlameSource", g_data_0x88bf8f);
    r14 = hook_or_fn_0x19213c(@"spark.nativeChatSource", g_data_0x88bf90);
    r15 = [@[@"setupWithConversation:", @"setupWithConversation:peerUser:"] count];
    if (0 >= r15) goto label_0x197c1c;
    if (((0x88bd68 + 0)[0x229] & 1)) goto label_0x197c14;
    r16 = [@[@"setupWithConversation:", @"setupWithConversation:peerUser:"] objectAtIndexedSubscript:0];
    r17 = DY_SDK_CALL(NSSelectorFromString, r16, g_data_0x88bf90, 0);
    r18 = DY_SDK_CALL(class_getInstanceMethod, DY_SDK_CALL(NSClassFromString, @"_TtC15AWEIMGrowthImpl20StreakDisplayManager"), r17, 0);
    r19 = hook_or_fn_0x194f90(r18, 118, ((0 == 0) ? "@" : "@@"));
    if (!r19) goto label_0x197c14;
    r20 = DY_SDK_CALL(method_getImplementation, r18, 118, ((0 == 0) ? "@" : "@@"));
    if (!0) goto label_0x197bd0;
    goto label_0x197bf0;

label_0x197bd0: ;

label_0x197bf0: ;
    r21 = DY_SDK_CALL(imp_implementationWithBlock, v8);
    r22 = DY_SDK_CALL(method_getTypeEncoding, r18);
    DY_SDK_CALL(class_replaceMethod, DY_SDK_CALL(NSClassFromString, @"_TtC15AWEIMGrowthImpl20StreakDisplayManager"), r17, r21, r22);
    *((0x88bd68 + 0) + 0x229) = 1;

label_0x197c14: ;
    goto label_0x197b50;

label_0x197c1c: ;
    r23 = [@[@"getStreakAttributedStringWithCompletion:", @"getStreakYYAttributedStringWithCompletion:"] count];
    if (0 >= r23) goto label_0x197cc8;
    if (((0x88bd68 + 0)[0x22b] & 1)) goto label_0x197cc0;
    r24 = [@[@"getStreakAttributedStringWithCompletion:", @"getStreakYYAttributedStringWithCompletion:"] objectAtIndexedSubscript:0];
    r25 = DY_SDK_CALL(NSSelectorFromString, r24, 0);
    r26 = DY_SDK_CALL(class_getInstanceMethod, DY_SDK_CALL(NSClassFromString, @"_TtC15AWEIMGrowthImpl20StreakDisplayManager"), r25, 0);
    r27 = hook_or_fn_0x194f90(r26, 118, "@");
    if (!r27) goto label_0x197cc0;
    r28 = DY_SDK_CALL(method_getImplementation, r26, 118, "@");
    r29 = DY_SDK_CALL(imp_implementationWithBlock, &local_0x98, 118, "@");
    r30 = DY_SDK_CALL(method_getTypeEncoding, r26, 118, "@");
    DY_SDK_CALL(class_replaceMethod, DY_SDK_CALL(NSClassFromString, @"_TtC15AWEIMGrowthImpl20StreakDisplayManager"), r25, r29, r30);
    *((0x88bd68 + 0) + 0x22b) = 1;

label_0x197cc0: ;
    goto label_0x197c38;

label_0x197cc8: ;
    r31 = hook_or_fn_0x19213c(@"spark.nativeManagerScope");
    r32 = hook_or_fn_0x19213c(@"spark.nativeDeliveryScope");
    r33 = DY_SDK_CALL(NSSelectorFromString, @"achievementIMHunterClientDataWithConversation:");
    r34 = DY_SDK_CALL(class_getInstanceMethod, DY_SDK_CALL(NSClassFromString, @"AWEIMStreakHunterBizDataInjector"), r33);
    if (g_data_0x88d4c0) goto label_0x197d34;
    r35 = hook_or_fn_0x194f90(r34, 64, "@");
    if (!r35) goto label_0x197d34;
    r36 = DY_SDK_CALL(method_getImplementation, r34, 64, "@");
    g_data_0x88d4c0 = r36;
    r37 = DY_SDK_CALL(NSSelectorFromString, @"achievementIMHunterServerDataWithConversation:", 64, "@");
    r38 = DY_SDK_CALL(class_getInstanceMethod, DY_SDK_CALL(NSClassFromString, @"AWEIMStreakHunterBizDataInjector"), r37, "@");
    if ((g_data_0x88be05 & 1)) goto label_0x197db0;
    r39 = hook_or_fn_0x194f90(r38, 64, "@");
    if (!r39) goto label_0x197db0;
    r40 = DY_SDK_CALL(method_getImplementation, r38, 64, "@");
    g_data_0x88d4c8 = r40;
    r41 = DY_SDK_CALL(imp_implementationWithBlock, (v29 - 0xb8), 64, "@");
    r42 = DY_SDK_CALL(method_getTypeEncoding, r38, 64, "@");
    DY_SDK_CALL(class_replaceMethod, DY_SDK_CALL(NSClassFromString, @"AWEIMStreakHunterBizDataInjector"), r37, r41, r42);
    g_data_0x88be05 = 1;

label_0x197db0: ;
    r43 = DY_SDK_CALL(NSSelectorFromString, @"setConversation:");
    r44 = DY_SDK_CALL(class_getInstanceMethod, DY_SDK_CALL(NSClassFromString, @"IESIMOpenHunterContainerParamModel"), r43);
    if ((g_data_0x88be06 & 1)) goto label_0x197e3c;
    r45 = hook_or_fn_0x194f90(r44, 118, "@");
    if (!r45) goto label_0x197e3c;
    r46 = DY_SDK_CALL(method_getImplementation, r44, 118, "@");
    r47 = DY_SDK_CALL(imp_implementationWithBlock, (v29 - 0xe8), 118, "@");
    r48 = DY_SDK_CALL(method_getTypeEncoding, r44, 118, "@");
    DY_SDK_CALL(class_replaceMethod, DY_SDK_CALL(NSClassFromString, @"IESIMOpenHunterContainerParamModel"), r43, r47, r48);
    g_data_0x88be06 = 1;

label_0x197e3c: ;
    r49 = [@[@"getContainerData", @"getUpdatedContainerDataWithDynamicPatchModel:"] count];
    if (0 >= r49) goto label_0x197f34;
    if (((0x88bd68 + 0)[0x22d] & 1)) goto label_0x197f2c;
    r50 = [@[@"getContainerData", @"getUpdatedContainerDataWithDynamicPatchModel:"] objectAtIndexedSubscript:0];
    r51 = DY_SDK_CALL(NSSelectorFromString, r50, 0);
    r52 = DY_SDK_CALL(class_getInstanceMethod, DY_SDK_CALL(NSClassFromString, @"HunterContainerViewModel"), r51, 0);
    r53 = hook_or_fn_0x194f90(r52, 64, ((0 == 0) ? "" : "@"));
    if (!r53) goto label_0x197f2c;
    r54 = DY_SDK_CALL(method_getImplementation, r52, 64, ((0 == 0) ? "" : "@"));
    if (!0) goto label_0x197ee8;
    goto label_0x197f04;

label_0x197ee8: ;

label_0x197f04: ;
    r55 = DY_SDK_CALL(imp_implementationWithBlock, v8);
    r56 = DY_SDK_CALL(method_getTypeEncoding, r52);
    DY_SDK_CALL(class_replaceMethod, DY_SDK_CALL(NSClassFromString, @"HunterContainerViewModel"), r51, r55, r56);
    *((0x88bd68 + 0) + 0x22d) = 1;

label_0x197f2c: ;
    goto label_0x197e64;

label_0x197f34: ;
    r57 = DY_SDK_CALL(NSSelectorFromString, @"onHunterProcessEnd:");
    r58 = DY_SDK_CALL(class_getInstanceMethod, DY_SDK_CALL(NSClassFromString, @"IESIMHunterDataInjectionPlugin"), r57);
    if ((g_data_0x88be08 & 1)) goto label_0x197fb8;
    r59 = hook_or_fn_0x194f90(r58, 118, "@");
    if (!r59) goto label_0x197fb8;
    r60 = DY_SDK_CALL(method_getImplementation, r58, 118, "@");
    r61 = DY_SDK_CALL(imp_implementationWithBlock, &local_0x68, 118, "@");
    r62 = DY_SDK_CALL(method_getTypeEncoding, r58, 118, "@");
    DY_SDK_CALL(class_replaceMethod, DY_SDK_CALL(NSClassFromString, @"IESIMHunterDataInjectionPlugin"), r57, r61, r62);
    g_data_0x88be08 = 1;

label_0x197fb8: ;
    r63 = [@[@"getNewInitialData", @"p_generateInitData_deprecated"] count];
    if (0 >= r63) goto label_0x198078;
    if (((0x88bd68 + 0)[0x22f] & 1)) goto label_0x198070;
    r64 = [@[@"getNewInitialData", @"p_generateInitData_deprecated"] objectAtIndexedSubscript:0];
    r65 = DY_SDK_CALL(NSSelectorFromString, r64, 0);
    r66 = DY_SDK_CALL(class_getInstanceMethod, DY_SDK_CALL(NSClassFromString, @"BDXLynxView"), r65, 0);
    r67 = hook_or_fn_0x194f90(r66, 64, "");
    if (!r67) goto label_0x198070;
    r68 = DY_SDK_CALL(method_getImplementation, r66, 64, "");
    r69 = DY_SDK_CALL(imp_implementationWithBlock, &local_0x38, 64, "");
    r70 = DY_SDK_CALL(method_getTypeEncoding, r66, 64, "");
    DY_SDK_CALL(class_replaceMethod, DY_SDK_CALL(NSClassFromString, @"BDXLynxView"), r65, r69, r70);
    *((0x88bd68 + 0) + 0x22f) = 1;

label_0x198070: ;
    goto label_0x197fdc;
    r71 = DY_SDK_CALL(NSSelectorFromString, @"updateData:processorName:");
    r72 = DY_SDK_CALL(class_getInstanceMethod, DY_SDK_CALL(NSClassFromString, @"BDXLynxView"), r71);
    if ((g_data_0x88be07 & 1)) goto label_0x1980ec;
    r73 = hook_or_fn_0x194f90(r72, 118, "@@");
    if (!r73) goto label_0x1980ec;
    r74 = DY_SDK_CALL(method_getImplementation, r72, 118, "@@");
    r75 = DY_SDK_CALL(imp_implementationWithBlock, &local_0x8, 118, "@@");
    r76 = DY_SDK_CALL(method_getTypeEncoding, r72, 118, "@@");
    DY_SDK_CALL(class_replaceMethod, DY_SDK_CALL(NSClassFromString, @"BDXLynxView"), r71, r75, r76);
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
    r84 = DY_SDK_CALL(NSSelectorFromString, @"p_showBarPlusList:");
    r85 = DY_SDK_CALL(class_getInstanceMethod, DY_SDK_CALL(NSClassFromString, @"AWEIMMessageTabPlusButtonComponent"), r84);
    r86 = hook_or_fn_0x199ba0(r85, 118, "@");
    if (!(r86 & 1)) goto label_0x198214;
    r87 = hook_or_fn_0x190c48(DY_SDK_CALL(NSClassFromString, @"AWEIMMessageTabPlusButtonComponent"), r84, &hook_or_fn_0x199c40, 0x88d4d0);
    g_data_0x88be0a = r87;
    goto label_0x198218;
    if ((*stack_chk_guard) != g_data_0x88be0a) goto label_0x198254;
    return DY_SDK_CALL(dispatch_async, dispatch_main_q, __global_block_0x1993d0, v30, 0x88d4d0);

label_0x198214: ;

label_0x198218: ;
    r88 = hook_or_fn_0x19213c(@"spark.message-menu");
    if ((*stack_chk_guard) != @"spark.message-menu") goto label_0x198254;
    return r88;

label_0x19823c: ;
    r89 = DY_SDK_CALL(dispatch_once, 0x88d468, __global_block_0x198fb4);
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
    r1 = [super initWithStyle:2];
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
    r1 = [super viewDidLoad];
    r2 = [self conversation];
    r3 = [(id)r2 length];
    r4 = [self setTitle:((r3 == 0) ? @"聊天火花" : @"自定义火花")];
    r5 = [DAITheme canvasBg];
    r6 = [self tableView];
    r7 = [(id)r6 setBackgroundColor:r5];
    r8 = [DAITheme separatorColor];
    r9 = [self tableView];
    r10 = [(id)r9 setSeparatorColor:r8];
    r11 = [self tableView];
    r12 = [(id)r11 setRowHeight:r8];
    r13 = [self tableView];
    r14 = [(id)r13 setEstimatedRowHeight:r8];
    r15 = [self personName];
    r16 = [(id)r15 length];
    r17 = [[UIView alloc] initWithFrame:CGRectMake(0.0, 0.0, 320, d3)];
    r18 = [UIColor clearColor];
    r19 = [(id)r17 setBackgroundColor:r18];
    r20 = [[UILabel alloc] init];
    r21 = [self title];
    r22 = [(id)r20 setText:r21];
    r23 = [UIFont systemFontOfSize:r21 weight:v3];
    r24 = [(id)r20 setFont:r23];
    r25 = [DAITheme primaryText];
    r26 = [(id)r20 setTextColor:r25];
    r27 = [(id)r20 setTextAlignment:1];
    r28 = [(id)r20 setTranslatesAutoresizingMaskIntoConstraints:0];
    r29 = [(id)r17 addSubview:r20];
    r30 = [(id)r20 topAnchor];
    r31 = [(id)r17 topAnchor];
    r32 = [(id)r30 constraintEqualToAnchor:r31 constant:v3];
    r33 = [(id)r20 centerXAnchor];
    r34 = [(id)r17 centerXAnchor];
    r35 = [(id)r33 constraintEqualToAnchor:r34];
    r36 = [NSArray arrayWithObjects:&local_0x38 count:2];
    r37 = [NSLayoutConstraint activateConstraints:r36];
    r38 = [self personName];
    r39 = [(id)r38 length];
    if (!r39) goto label_0x1935f0;
    r40 = [[UILabel alloc] init];
    r41 = [self personName];
    r42 = [(id)r40 setText:r41];
    r43 = [UIFont systemFontOfSize:r41 weight:2];
    r44 = [(id)r40 setFont:r43];
    r45 = [DAITheme secondaryText];
    r46 = [(id)r40 setTextColor:r45];
    r47 = [(id)r40 setTextAlignment:1];
    r48 = [(id)r40 setTranslatesAutoresizingMaskIntoConstraints:0];
    r49 = [(id)r17 addSubview:r40];
    r50 = [(id)r40 topAnchor];
    r51 = [(id)r20 bottomAnchor];
    r52 = [(id)r50 constraintEqualToAnchor:r51 constant:2];
    r53 = [(id)r40 centerXAnchor];
    r54 = [(id)r17 centerXAnchor];
    r55 = [(id)r53 constraintEqualToAnchor:r54];
    r56 = [NSArray arrayWithObjects:&local_0x28 count:2];
    r57 = [NSLayoutConstraint activateConstraints:r56];

label_0x1935f0: ;
    r58 = [self tableView];
    r59 = [(id)r58 setTableHeaderView:r17];
    r60 = NSNotificationCenter.defaultCenter;
    r61 = [(id)r60 addObserver:self selector:@selector(refresh) name:@"DYInsSparkPreferencesChangedNotification" object:0];
    r62 = [self refresh];
    if ((*stack_chk_guard) != (*stack_chk_guard)) goto label_0x19365c;
    return;

label_0x19365c: ;
    return;
}

// [0x193660..0x193694]
- (void)viewWillAppear:(BOOL)viewWillAppear {
    DYVal r1, r2;
    r1 = [super viewWillAppear:viewWillAppear];
    r2 = [self refresh];
    return;
}

// [0x193694..0x1936e0]
- (void)dealloc {
    DYVal r1, r2, r3;
    r1 = NSNotificationCenter.defaultCenter;
    r2 = [(id)r1 removeObserver:self];
    r3 = [super dealloc];
    return;
}

// [0x1936e0..0x193718]
- (void)refresh {
    DYVal r1, r2, r3;
    if (!self) goto label_0x1936f8;
    r1 = [DAITheme applyAmberStyleToViewController:self];

label_0x1936f8: ;
    r2 = [self tableView];
    r3 = [(id)r2 reloadData];
    return;
}

// [0x193718..0x193798]
- (BOOL)validAccount {
    DYVal r1, r2, r3, r4, r5, r6;
    DYVal v0;
    r1 = [self account];
    r2 = [(id)r1 length];
    if (!r2) goto label_0x19377c;
    r3 = [self account];
    r4 = hook_or_fn_0x191df0(r3);
    r5 = [(id)r3 isEqual:r4];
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
    r1 = [self account];
    r2 = [self conversation];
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
    r1 = [self options];
    r2 = [(id)r1 mutableCopy];
    r3 = [self account];
    r4 = [self conversation];
    r5 = hook_or_fn_0x194d20(r3, v30);
    r6 = [(id)r5 countByEnumeratingWithState:&local_0x20 objects:&local_0x80 count:16];
    if (!r6) goto label_0x193920;

label_0x19386c: ;
    if ((*v8) == (*(*stack_chk_guard))) goto label_0x19387c;
    r7 = DY_SDK_CALL(objc_enumerationMutation, r5);

label_0x19387c: ;
    r8 = hook_or_fn_0x190d78(v8[0], @"conversation");
    r9 = [(id)r3 UTF8String];
    r10 = [(id)r4 UTF8String];
    r11 = hook_or_fn_0x194d7c(r8, @"conversation");
    r12 = [(id)r11 UTF8String];
    r13 = hook_or_fn_0x196c68(r8, @"conversation");
    r14 = [(id)r13 UTF8String];
    r15 = hook_or_fn_0x196014(r9, r10, r12, r14);
    if (r15) goto label_0x19392c;
    if ((0 + 1) < r6) goto label_0x193870;
    r16 = [(id)r5 countByEnumeratingWithState:&local_0x20 objects:&local_0x80 count:16];
    if (r16) goto label_0x19386c;

label_0x193920: ;
    goto label_0x193a44;

label_0x19392c: ;
    r17 = hook_or_fn_0x1978d0(*0x88ba28, r8, 0);
    r18 = hook_or_fn_0x190d78(r17, @"days", 0);
    r19 = [NSNumber class];
    r20 = DY_SDK_CALL(objc_opt_isKindOfClass, r18, r19, 0);
    if (!(r20 & 1)) goto label_0x1939b0;
    r21 = [(id)r18 stringValue];
    r22 = [(id)r21 UTF8String];
    r23 = hook_or_fn_0x194758(r22, &local_0x1c, 0);

label_0x1939b0: ;
    r24 = [NSNumber numberWithUnsignedInt:1];
    r25 = hook_or_fn_0x190d78(r17, @"state", 1);
    r26 = [(id)r25 longLongValue];
    r27 = [NSNumber numberWithInt:(r26 == 1)];
    r28 = [NSDictionary dictionaryWithObjects:&local_0x70 forKeys:&local_0x60 count:2];
    r29 = [(id)r2 objectForKeyedSubscript:@"days"];
    r30 = [NSNumber class];
    r31 = DY_SDK_CALL(objc_opt_isKindOfClass, r29, r30, @"days", &local_0x60);
    if ((r31 & 1)) goto label_0x193aa0;
    r32 = [(id)r28 objectForKeyedSubscript:@"days"];
    r33 = [(id)r2 setObject:r32 forKeyedSubscript:@"days"];

label_0x193aa0: ;
    r34 = [(id)r2 objectForKeyedSubscript:@"lit"];
    r35 = [NSNumber class];
    r36 = DY_SDK_CALL(objc_opt_isKindOfClass, r34, r35, @"lit");
    if ((r36 & 1)) goto label_0x193af0;
    r37 = [(id)r28 objectForKeyedSubscript:@"lit"];
    r38 = [(id)r2 setObject:r37 forKeyedSubscript:@"lit"];
    if ((*stack_chk_guard) != v8) goto label_0x193b08;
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
    r1 = [(id)v0 conversation];
    r2 = [(id)r1 length];

label_0x193b48: ;
    return ((r2 != 0) ? 3 : (0 + 1));
}

// [0x193b54..0x193b84]
- (id)tableView:(id)tableView titleForHeaderInSection:(NSInteger)titleForHeaderInSection {
    return ((titleForHeaderInSection == 0) ? @"显示设置" : @"恢复原状");
}

// [0x193b84..0x193c00]
- (id)tableView:(id)tableView titleForFooterInSection:(NSInteger)titleForFooterInSection {
    DYVal r1, r2, r3, tmp4;
    if (titleForFooterInSection != 1) goto label_0x193bb0;
    goto label_0x193bf0;

label_0x193bb0: ;
    r1 = [@"仅改变本机显示，不影响真实火花与对方看到的内容。" conversation];
    r2 = [(id)r1 length];
    if (!r2) goto label_0x193be8;
    r3 = hook_or_fn_0x190cc4(@"spark.enabled");
    tmp4 = ((r3 != 0) ? @"支持已点亮、已熄灭与点亮中，详情未刷新时退出重进即可。" : @"总开关未开启，请先在 DYins → 更多功能 → 聊天火花本地自定义 中开启。");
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
    r1 = [cellForRowAtIndexPath section];
    if (r1 != 1) goto label_0x193c6c;
    r2 = [self conversation];
    r3 = [(id)r2 length];
    r4 = hook_or_fn_0x197714(((r3 == 0) ? @"恢复当前账号全部火花" : @"恢复此聊天原状"), @"清除自定义显示设置", 0, cellForRowAtIndexPath);
    goto label_0x193e50;
    r5 = [cellForRowAtIndexPath row];
    if (!r5) goto label_0x193ce0;
    r6 = [cellForRowAtIndexPath row];
    if (r6 != 1) goto label_0x193da4;
    r7 = [self editableOptions];
    r8 = [(id)r7 objectForKeyedSubscript:@"lit"];
    r9 = [(id)r8 boolValue];
    r10 = hook_or_fn_0x197714(@"火花状态", ((r9 != 0) ? @"点亮" : @"熄灭"), 1, cellForRowAtIndexPath);
    goto label_0x193e10;

label_0x193ce0: ;
    r11 = [(id)r8 conversation];
    r12 = [(id)r11 length];
    r13 = hook_or_fn_0x197714(((r12 == 0) ? @"启用火花自定义" : @"启用此聊天"), @"仅修改本机显示", 0);
    r14 = [UISwitch new];
    r15 = [DAITheme monoAccentBg];
    r16 = [(id)r14 setOnTintColor:r15];
    r17 = [(id)r8 conversation];
    r18 = [(id)r17 length];
    if (!r18) goto label_0x193e18;
    r19 = [(id)r8 options];
    r20 = [(id)r19 objectForKeyedSubscript:@"enabled"];
    r21 = [(id)r20 boolValue];
    goto label_0x193e20;

label_0x193da4: ;
    r22 = [(id)r8 editableOptions];
    r23 = [(id)r22 objectForKeyedSubscript:@"days"];
    r24 = [NSString stringWithFormat:@"%@ 天"];
    r25 = hook_or_fn_0x197714(@"显示天数", r24, 1);
    goto label_0x193e50;
    r26 = hook_or_fn_0x190cc4(@"spark.enabled", r24, 1);

label_0x193e20: ;
    r27 = [(id)r22 setOn:v2];
    if (!r18) goto label_0x193e34;
    r28 = [(id)r22 addTarget:r23 action:@selector(toggle:) forControlEvents:0x1000];
    r29 = [(id)r25 setAccessoryView:r22];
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
    r1 = [self validAccount];
    if (!(r1 & 1)) goto label_0x193f20;
    r2 = [self conversation];
    r3 = [(id)r2 length];
    if (!r3) goto label_0x193f28;
    r4 = [self editableOptions];
    r5 = [toggle isOn];
    r6 = [NSNumber numberWithBool:r5];
    r7 = [(id)r4 setObject:r6 forKeyedSubscript:@"enabled"];
    r8 = [self account];
    r9 = [self conversation];
    r10 = hook_or_fn_0x1947dc(r8, r9, r4, @"enabled");
    goto label_0x193f54;
    r11 = [self refresh];
    goto label_0x193fb0;

label_0x193f28: ;
    r12 = [toggle isOn];
    r13 = [NSNumber numberWithBool:r12];
    r14 = hook_or_fn_0x191c70(@"spark.enabled", r13, r12);
    r15 = [toggle isOn];
    if (!r15) goto label_0x193f9c;
    r16 = [self conversation];
    r17 = [(id)r16 length];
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
    r1 = [tableView deselectRowAtIndexPath:didSelectRowAtIndexPath animated:1];
    r2 = [self validAccount];
    if (!r2) goto label_0x1942dc;
    r3 = [didSelectRowAtIndexPath section];
    r4 = [self conversation];
    r5 = [(id)r4 length];
    if (r3 != 1) goto label_0x194074;
    r6 = hook_or_fn_0x192fe4(self, @"恢复火花原状？", ((r5 == 0) ? @"将清除当前账号所有聊天的火花自定义显示，其他账号的设置不受影响。" : @"将清除此聊天的自定义天数和状态，并恢复抖音原始显示。"), @"恢复原状");
    goto label_0x1942dc;

label_0x194074: ;
    if (!v0) goto label_0x1941b8;
    r7 = [didSelectRowAtIndexPath row];
    if (!r7) goto label_0x1942dc;
    r8 = [didSelectRowAtIndexPath row];
    if (r8 != 1) goto label_0x1941c0;
    *&local_0xa8 = /* weak */ self;
    r9 = [DAIInsDialogAction actionWithTitle:@"点亮" style:0 handler:&local_0x80];
    r10 = [DAIInsDialogAction actionWithTitle:@"熄灭" style:1 handler:&local_0x58];
    r11 = [DAIInsDialogAction actionWithTitle:@"取消" style:3 handler:0];
    r12 = [NSArray arrayWithObjects:(v29 - 0x88) count:3];
    r13 = [DAITheme presentInsActionsDialogFromViewController:self symbolName:@"flame.fill" title:@"火花状态" message:@"仅改变本机显示" actions:r12];
    goto label_0x1942dc;
    goto label_0x1942dc;

label_0x1941c0: ;
    r14 = [UIAlertController alertControllerWithTitle:@"显示天数" message:@"输入 1–99999 的整数，仅用于本机展示。" preferredStyle:1];
    r15 = hook_or_fn_0x192208(r14, @"显示天数", @"输入 1–99999 的整数，仅用于本机展示。");
    r16 = [(id)r14 setOverrideUserInterfaceStyle:r15];
    r17 = [DAITheme primaryText];
    r18 = [(id)r14 view];
    r19 = [(id)r18 setTintColor:r17];
    r20 = [(id)r14 addTextFieldWithConfigurationHandler:&local_0x30];
    r21 = [UIAlertAction actionWithTitle:@"取消" style:1 handler:0];
    r22 = [(id)r14 addAction:r21];
    r23 = [UIAlertAction actionWithTitle:@"保存" style:0 handler:&local_0x0];
    r24 = [(id)r14 addAction:r23];
    r25 = [self presentViewController:r14 animated:1 completion:0];
    if ((*stack_chk_guard) != &hook_or_fn_0x194628) goto label_0x1942f4;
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

// [0x194364..0x194390]
- (void).cxx_destruct {
    // Compiler-synthesized ARC ivar destructor (.cxx_destruct)
    return;
}

@end
