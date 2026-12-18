// ============================================================================
//  DILiveMysteryProfile.mm
//  Subsystem : DI / Live
//  Hierarchy : DILiveMysteryProfile : NSObject
//  Layout    : Binary Class @ 0x883a18 | Instance Size: 72 bytes
//  Members   : 8 ivars, 8 properties, 17 methods, 25 helper/hook funcs
//  Pref Keys : DYInsSparkPreferencesChangedNotification
//  Class Refs: AWEIMMessage, AWEIMMessageBaseHeaderView, AWEIMMessageListViewController, NSArray, NSDate, NSHashTable, NSMutableIndexSet, NSMutableSet (+15 more)
// ============================================================================

#import "DYinsHeaders.h"
#import "HostAppHeaders.h"

#pragma mark - Associated Static Helpers, Block Callbacks & Hook Replacements

// [0x1fbb94..0x1fbc0c] // GlobalBlock struct @ 0x7429d0 | Refs: UIColor
DYVal __global_block_invoke_0x1fbb94(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2;
    DYVal v0, v2, v3, v4, v5;
    r1 = DYMsg(arg1, @selector(userInterfaceStyle));
    if (r1 != 2) goto label_0x1fbbd8;
    goto label_0x1fbbf8;

label_0x1fbbd8: ;

label_0x1fbbf8: ;
    r2 = DYMsg(v0, @selector(colorWithRed:green:blue:alpha:), v2, v3, v4, v5);
    return r2;
}

// [0x1fbc0c..0x1fbea0] // Refs: NSMutableIndexSet, NSThread, TKKSChatBackingState, UITableView
DYVal hook_or_fn_0x1fbc0c(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12, r13, r14, r15, r16;
    DYVal r17, r18, r19, r20, r21, r22, r23, r24, r25, r26;
    DYVal local_0x108, local_0x18, local_0x188, local_0x40, local_0x80, local_0xc0;
    DYVal stack_chk_guard, v29, v8;
    r1 = DYMsg(objc_getClass("NSThread"), @selector(isMainThread));
    if (!(r1 & 1)) goto label_0x1fbe7c;
    r2 = DYMsg(g_data_0x88dfc8, @selector(allObjects));
    r3 = DYMsg(r2, @selector(countByEnumeratingWithState:objects:count:), &local_0xc0, (v29 - 0xf8), 16);
    if (!r3) goto label_0x1fbe64;

label_0x1fbc7c: ;
    if ((*DYVal(v8)) == g_data_0x88d000) goto label_0x1fbc90;
    r4 = DYCallSDK(objc_enumerationMutation, r2);

label_0x1fbc90: ;
    r5 = DYMsg(v8[0], @selector(isViewLoaded));
    if (!r5) goto label_0x1fbe4c;
    r6 = DYMsg(v8[0], @selector(view));
    r7 = DYMsg(r6, @selector(window));
    if (!r7) goto label_0x1fbe4c;
    r8 = hook_or_fn_0x190d78(v8[0], @"tableView");
    r9 = DYMsg(objc_getClass("UITableView"), @selector(class));
    r10 = DYCallSDK(objc_opt_isKindOfClass, r8, r9);
    if (!(r10 & 1)) goto label_0x1fbe48;
    r11 = DYMsg(r8, @selector(visibleCells));
    r12 = DYMsg(r11, @selector(countByEnumeratingWithState:objects:count:), &local_0x80, &local_0x188, 16);
    if (!r12) goto label_0x1fbd74;

label_0x1fbd24: ;
    if ((*DYVal(v8)) == (*&local_0x80)) goto label_0x1fbd34;
    r13 = DYCallSDK(objc_enumerationMutation, r11);
    r14 = DYCallSDK(objc_getAssociatedObject, (*DYVal(v8))[0], 0x88be28);
    r15 = DYMsg(r14, @selector(boolValue));
    if ((r15 & 1)) goto label_0x1fbd5c;
    r16 = hook_or_fn_0x1fbea0((*DYVal(v8))[0], 0x88be28);
    if ((0 + 1) < r12) goto label_0x1fbd28;
    r17 = DYMsg(r11, @selector(countByEnumeratingWithState:objects:count:), &local_0x80, &local_0x188, 16);
    if (r17) goto label_0x1fbd24;
    r18 = DYMsg(objc_getClass("NSMutableIndexSet"), @selector(indexSet));
    r19 = DYMsg(r8, @selector(indexPathsForVisibleRows));
    r20 = DYMsg(r19, @selector(countByEnumeratingWithState:objects:count:), &local_0x40, &local_0x108, 16);
    if (!r20) goto label_0x1fbe00;

label_0x1fbdc4: ;
    if ((*DYVal(v8)) == objc_getClass("TKKSChatBackingState")) goto label_0x1fbdd4;
    r21 = DYCallSDK(objc_enumerationMutation, r19);

label_0x1fbdd4: ;
    r22 = DYMsg(v8[0], @selector(section));
    r23 = DYMsg(r18, @selector(addIndex:), r22);
    if ((0 + 1) < r20) goto label_0x1fbdc8;
    r24 = DYMsg(r19, @selector(countByEnumeratingWithState:objects:count:), &local_0x40, &local_0x108, 16);
    if (r24) goto label_0x1fbdc4;
    r25 = DYMsg(r18, @selector(enumerateIndexesUsingBlock:), &local_0x18);
    if ((0 + 1) < r3) goto label_0x1fbc84;
    r26 = DYMsg(objc_getClass("TKKSChatBackingState"), @selector(countByEnumeratingWithState:objects:count:), &local_0xc0, (v29 - 0xf8), 16);
    if (r26) goto label_0x1fbc7c;
    if (stack_chk_guard != 0x74fdf8) goto label_0x1fbe9c;
    return objc_getClass("TKKSChatBackingState");
    if (stack_chk_guard != 0x74fdf8) goto label_0x1fbe9c;
    return DYCallSDK(dispatch_async, dispatch_main_q, __global_block_0x1fd4a8, &local_0xc0, (v29 - 0xf8));

label_0x1fbe9c: ;

label_0x1fbc84: ;
label_0x1fbd28: ;
label_0x1fbd34: ;
label_0x1fbd5c: ;
label_0x1fbd74: ;
label_0x1fbdc8: ;
label_0x1fbe00: ;
label_0x1fbe48: ;
label_0x1fbe4c: ;
label_0x1fbe64: ;
label_0x1fbe7c: ;
    return (DYVal)DYVal();
}

// [0x1fbea0..0x1fbf3c]
DYVal hook_or_fn_0x1fbea0(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6;
    DYVal local_0x0, local_0x28;
    if (!arg0) goto label_0x1fbf30;
    r1 = DYCallSDK(objc_getAssociatedObject, arg0, 0x88be28, arg2, arg3);
    r2 = DYMsg(r1, @selector(boolValue));
    if ((r2 & 1)) goto label_0x1fbf30;
    r3 = hook_or_fn_0x1fa074(arg0, 1, arg2, arg3);
    r4 = DYMsg(r3, @selector(queued));
    if ((r4 & 1)) goto label_0x1fbf2c;
    r5 = DYMsg(r3, @selector(setQueued:), 1);
    *&local_0x28 = /* weak */ arg0;
    r6 = DYCallSDK(dispatch_async, dispatch_main_q, &local_0x0, 1, arg3);
    return arg0;

label_0x1fbf2c: ;
label_0x1fbf30: ;
    return (DYVal)DYVal();
}

// [0x1fbf3c..0x1fbf70]
DYVal hook_or_fn_0x1fbf3c(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2;
    r1 = DYMsg(arg0[0x20], @selector(headerViewForSection:), arg1);
    r2 = hook_or_fn_0x1fbf70(r1, arg1, arg1, arg3);
    return r1;
}

// [0x1fbf70..0x1fc20c] // Refs: NSArray, NSNull, NSNumber, UIView
DYVal hook_or_fn_0x1fbf70(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12, r13, r14, r15, r16;
    DYVal r17, r18, r19, r20, r21, r22, r23, r24, r25, r26, r27, r28, r29, r30, r31, r32;
    DYVal r33, r34;
    DYVal local_0x8;
    DYVal stack_chk_guard, v2, v30;
    if (!arg0) goto label_0x1fc1f4;
    r1 = hook_or_fn_0x1f988c(arg0, v30, arg2, arg3);
    if (!(r1 & 1)) goto label_0x1fc02c;
    r2 = hook_or_fn_0x190d78(arg0, @"timeLabel", arg2, arg3);
    r3 = hook_or_fn_0x190d78(arg0, @"timeLabelBgView", arg2, arg3);
    r4 = DYMsg(objc_getClass("UIView"), @selector(class));
    r5 = DYCallSDK(objc_opt_isKindOfClass, r2, r4, arg2, arg3);
    if ((r5 & 1)) goto label_0x1fbfe8;
    r6 = DYMsg(objc_getClass("UIView"), @selector(class));
    r7 = DYCallSDK(objc_opt_isKindOfClass, r3, r6, arg2, arg3);
    if (!(r7 & 1)) goto label_0x1fc1ec;
    r8 = DYCallSDK(objc_getAssociatedObject, arg0, 0x88bae9, arg2, arg3);
    r9 = DYMsg(r8, @selector(count));
    if (r9 != 4) goto label_0x1fc0a4;
    r10 = DYMsg(r8, @selector(objectAtIndexedSubscript:), 0);
    if (!r2) goto label_0x1fc038;
    if (r10 != r2) goto label_0x1fc054;
    goto label_0x1fc05c;

label_0x1fc02c: ;
    r11 = hook_or_fn_0x1fc20c(arg0);
    goto label_0x1fc1f4;

label_0x1fc038: ;
    r12 = DYMsg(objc_getClass("NSNull"), @selector(null));
    if (r10 == r12) goto label_0x1fc05c;
    goto label_0x1fc0a4;
    r13 = DYMsg(r8, @selector(objectAtIndexedSubscript:), 2);
    if (r3) goto label_0x1fc08c;
    r14 = DYMsg(objc_getClass("NSNull"), @selector(null));
    if (r2) goto label_0x1fc098;
    if (r13 == r14) goto label_0x1fc1b8;

label_0x1fc0a4: ;
    r15 = hook_or_fn_0x1fc20c(arg0);
    if (!r2) goto label_0x1fc0c8;
    r16 = DYMsg(r2, @selector(isHidden));
    goto label_0x1fc0e4;

label_0x1fc0c8: ;
    r17 = DYMsg(objc_getClass("NSNull"), @selector(null));

label_0x1fc0e4: ;
    r18 = DYMsg(objc_getClass("NSNumber"), @selector(numberWithInt:), v2);
    if (!r3) goto label_0x1fc148;
    r19 = DYMsg(r3, @selector(isHidden));
    r20 = DYMsg(objc_getClass("NSNumber"), @selector(numberWithInt:), r19);
    r21 = DYMsg(objc_getClass("NSArray"), @selector(arrayWithObjects:count:), &local_0x8, 4);
    r22 = DYCallSDK(objc_setAssociatedObject, arg0, 0x88bae9, r21, 1);
    goto label_0x1fc1a4;

label_0x1fc148: ;
    r23 = DYMsg(objc_getClass("NSNull"), @selector(null));
    r24 = DYMsg(r21[0xba0], @selector(numberWithInt:), 0);
    r25 = DYMsg(objc_getClass("NSArray"), @selector(arrayWithObjects:count:), &local_0x8, 4);
    r26 = DYCallSDK(objc_setAssociatedObject, arg0, 0x88bae9, r25, 1);
    if (r2) goto label_0x1fc1b8;
    r27 = DYMsg(objc_getClass("UIView"), @selector(class));
    r28 = DYCallSDK(objc_opt_isKindOfClass, r2, r27, r25, 1);
    if (!(r28 & 1)) goto label_0x1fc1d0;
    r29 = DYMsg(r2, @selector(isHidden));
    if ((r29 & 1)) goto label_0x1fc1d0;
    r30 = DYMsg(r2, @selector(setHidden:), 1);
    r31 = DYMsg(objc_getClass("UIView"), @selector(class));
    r32 = DYCallSDK(objc_opt_isKindOfClass, r3, r31, 1, 1);
    if (!(r32 & 1)) goto label_0x1fc1e8;
    r33 = DYMsg(r3, @selector(isHidden));
    if ((r33 & 1)) goto label_0x1fc1e8;
    r34 = DYMsg(r3, @selector(setHidden:), 1);
    if (stack_chk_guard != stack_chk_guard) goto label_0x1fc208;
    return arg0;

label_0x1fc208: ;

label_0x1fbfe8: ;
label_0x1fc054: ;
label_0x1fc05c: ;
label_0x1fc08c: ;
label_0x1fc098: ;
label_0x1fc1a4: ;
label_0x1fc1b8: ;
label_0x1fc1d0: ;
label_0x1fc1e8: ;
label_0x1fc1ec: ;
label_0x1fc1f4: ;
    return (DYVal)DYVal();
}

// [0x1fc20c..0x1fc358] // Refs: UIView
DYVal hook_or_fn_0x1fc20c(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12, r13, r14, r15, r16;
    DYVal r17, r18, r19, r20, r21;
    r1 = DYCallSDK(objc_getAssociatedObject, arg0, 0x88bae9, arg2, arg3);
    r2 = DYMsg(r1, @selector(count));
    if (r2 != 4) goto label_0x1fc348;
    r3 = DYMsg(r1, @selector(objectAtIndexedSubscript:), 0);
    r4 = DYMsg(objc_getClass("UIView"), @selector(class));
    r5 = DYCallSDK(objc_opt_isKindOfClass, r3, r4, 0, arg3);
    if (!(r5 & 1)) goto label_0x1fc2bc;
    r6 = DYMsg(r1, @selector(objectAtIndexedSubscript:), 0);
    r7 = DYMsg(r6, @selector(isHidden));
    if (!r7) goto label_0x1fc2c0;
    r8 = DYMsg(r1, @selector(objectAtIndexedSubscript:), 0);
    r9 = DYMsg(r1, @selector(objectAtIndexedSubscript:), 1);
    r10 = DYMsg(r9, @selector(boolValue));
    r11 = DYMsg(r8, @selector(setHidden:), r10);
    r12 = DYMsg(r1, @selector(objectAtIndexedSubscript:), 2);
    r13 = DYMsg(objc_getClass("UIView"), @selector(class));
    r14 = DYCallSDK(objc_opt_isKindOfClass, r12, r13, 2, arg3);
    if (!(r14 & 1)) goto label_0x1fc338;
    r15 = DYMsg(r1, @selector(objectAtIndexedSubscript:), 2);
    r16 = DYMsg(r15, @selector(isHidden));
    if (!r16) goto label_0x1fc33c;
    r17 = DYMsg(r1, @selector(objectAtIndexedSubscript:), 2);
    r18 = DYMsg(r1, @selector(objectAtIndexedSubscript:), 3);
    r19 = DYMsg(r18, @selector(boolValue));
    r20 = DYMsg(r17, @selector(setHidden:), r19);

label_0x1fc33c: ;
    r21 = DYCallSDK(objc_setAssociatedObject, arg0, 0x88bae9, 0, 1);
    return arg0;

label_0x1fc2bc: ;
label_0x1fc2c0: ;
label_0x1fc338: ;
label_0x1fc348: ;
    return (DYVal)DYVal();
}

// [0x1fc358..0x1fcc0c] // Refs: AWEIMMessage, NSNumber, NSObject, UIView
DYVal hook_or_fn_0x1fc358(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12, r13, r14, r15, r16;
    DYVal r17, r18, r19, r20, r21, r22, r23, r24, r25, r26, r27, r28, r29, r30, r31, r32;
    DYVal r33, r34, r35, r36, r37, r38, r39, r40, r41, r42, r43, r44, r45, r46, r47, r48;
    DYVal r49, r50, r51, r52, r53, r54, r55, r56, r57, r58, r59, r60, r61, r62, r63, r64;
    DYVal r65, r66, r67, r68, r69, r70, r71, r72, r73, r74, r75, r76, r77, r78, r79, r80;
    DYVal r81, r82, r83, r84, r85, r86, r87, r88, r89, r90;
    DYVal local_0x50, local_0x90, local_0xf0;
    DYVal stack_chk_guard, v0, v8;
    double d0 = 0.0, d8 = 0.0;
    if (!*(arg0 + 0x20)) goto label_0x1fcb94;
    r1 = hook_or_fn_0x1fa074(*(arg0 + 0x20), 0, arg2, arg3);
    if (!r1) goto label_0x1fc3a0;
    r2 = DYMsg(r1, @selector(setQueued:), 0);

label_0x1fc3a0: ;
    r3 = DYMsg(*(arg0 + 0x20), @selector(window));
    if (!r3) goto label_0x1fcb8c;
    r4 = DYCallSDK(objc_getAssociatedObject, *(arg0 + 0x20), 0x88be28);
    r5 = DYMsg(r4, @selector(boolValue));
    if ((r5 & 1)) goto label_0x1fcb8c;
    r6 = hook_or_fn_0x1fa074(*(arg0 + 0x20), 0);
    r7 = hook_or_fn_0x1f9880(r6, 0);
    if (!(r7 & 1)) goto label_0x1fc780;
    r8 = hook_or_fn_0x1fcc0c(*(arg0 + 0x20), 0);
    r9 = hook_or_fn_0x1fcc0c(*(arg0 + 0x20), 0);
    r10 = hook_or_fn_0x190d78(r9, @"iesMessage");
    if (r10) goto label_0x1fc460;
    r11 = hook_or_fn_0x190d78(r9, @"message");
    if (!r11) goto label_0x1fc9dc;

label_0x1fc460: ;
    r12 = hook_or_fn_0x190d78(*(arg0 + 0x20), @"currentContext");
    r13 = hook_or_fn_0x190d78(r8, @"message");
    r14 = hook_or_fn_0x190d78(r8, @"componentContext");
    r15 = hook_or_fn_0x190d78(r8, @"iesMessage");
    r16 = hook_or_fn_0x190d78(r14, @"message");
    r17 = hook_or_fn_0x190d78(*(arg0 + 0x20), @"message");
    r18 = hook_or_fn_0x190d78(r12, @"message");
    r19 = hook_or_fn_0x190d78(*(arg0 + 0x20), @"cellModel");
    r20 = hook_or_fn_0x190d78(*(arg0 + 0x20), @"cellVM");
    r21 = hook_or_fn_0x190d78(*(arg0 + 0x20), @"visibleContentView");
    r22 = hook_or_fn_0x190d78(*(arg0 + 0x20), @"contentTargetView");

label_0x1fc618: ;
    if (0 == 12) goto label_0x1fca80;
    if (!&local_0x90[0]) goto label_0x1fc774;
    r23 = DYMsg(&local_0x90[0], @selector(class));

label_0x1fc638: ;
    if (!v0) goto label_0x1fc67c;
    r24 = DYMsg(objc_getClass("NSObject"), @selector(class));
    if (v0 == r24) goto label_0x1fc67c;
    r25 = DYCallSDK(NSStringFromClass, v0);
    r26 = hook_or_fn_0x1fccc4(r25);
    if ((r26 & 1)) goto label_0x1fc7b4;
    r27 = DYMsg(v0, @selector(superclass));
    goto label_0x1fc638;

label_0x1fc67c: ;
    r28 = hook_or_fn_0x190d78(&local_0x90[0], @"contentComponentName");
    r29 = hook_or_fn_0x1fccc4(r28, @"contentComponentName");
    if ((r29 & 1)) goto label_0x1fc7bc;
    r30 = DYMsg(@[@"isSystemType", @"isSystemMessage"], @selector(countByEnumeratingWithState:objects:count:), &local_0x50, &local_0xf0, 16);
    if (!r30) goto label_0x1fc724;

label_0x1fc6c0: ;
    if ((*DYVal(v8)) == (*DYVal(v8))) goto label_0x1fc6d0;
    r31 = DYCallSDK(objc_enumerationMutation, @[@"isSystemType", @"isSystemMessage"]);

label_0x1fc6d0: ;
    r32 = hook_or_fn_0x190d78(&local_0x90[0], v8[0]);
    r33 = DYMsg(objc_getClass("NSNumber"), @selector(class));
    r34 = DYCallSDK(objc_opt_isKindOfClass, r32, r33);
    if (!(r34 & 1)) goto label_0x1fc708;
    r35 = DYMsg(r32, @selector(boolValue));
    if ((r35 & 1)) goto label_0x1fc7b8;
    if ((0 + 1) < r30) goto label_0x1fc6c4;
    r36 = DYMsg(@[@"isSystemType", @"isSystemMessage"], @selector(countByEnumeratingWithState:objects:count:), &local_0x50, &local_0xf0, 16);
    if (r36) goto label_0x1fc6c0;

label_0x1fc724: ;
    if (!DYCallSDK(NSClassFromString, @"AWEIMMessage")) goto label_0x1fc774;
    r37 = DYCallSDK(objc_opt_isKindOfClass, &local_0x90[0], DYCallSDK(NSClassFromString, @"AWEIMMessage"));
    if (!(r37 & 1)) goto label_0x1fc774;
    r38 = hook_or_fn_0x190d78(&local_0x90[0], @"userGenerated");
    r39 = DYMsg(objc_getClass("NSNumber"), @selector(class));
    r40 = DYCallSDK(objc_opt_isKindOfClass, r38, r39);
    if (!(r40 & 1)) goto label_0x1fc76c;
    r41 = DYMsg(r38, @selector(boolValue));
    if (!r41) goto label_0x1fc7b8;
    goto label_0x1fc618;

label_0x1fc780: ;
    r42 = DYMsg((0 + 1), @selector(timeLabel));
    if (!r42) goto label_0x1fcb88;
    r43 = DYMsg((0 + 1), @selector(timeLabel));
    r44 = DYMsg(r43, @selector(setHidden:), 1);
    goto label_0x1fcb88;

label_0x1fc7b4: ;

label_0x1fc7c0: ;

label_0x1fc7c4: ;

label_0x1fc7cc: ;
    if ((88 - 8) != -8) goto label_0x1fc7cc;
    if (!(0 & 1)) goto label_0x1fc870;
    r45 = hook_or_fn_0x1fcda0(v0);
    if (d0 > 0.0) goto label_0x1fc818;
    r46 = hook_or_fn_0x1fcda0(r8);

label_0x1fc818: ;
    if (d8 <= 0.0) goto label_0x1fc8a0;
    r47 = hook_or_fn_0x190d78(*(arg0 + 0x20), @"visibleContentView");
    r48 = DYMsg(objc_getClass("UIView"), @selector(class));
    r49 = DYCallSDK(objc_opt_isKindOfClass, r47, r48);
    if (!(r49 & 1)) goto label_0x1fc8d0;
    r50 = hook_or_fn_0x1fcf10(r47, *(arg0 + 0x20));
    if (!r50) goto label_0x1fc8d0;
    goto label_0x1fc914;

label_0x1fc870: ;
    r51 = DYMsg(r6, @selector(timeLabel));
    if (!r51) goto label_0x1fcb7c;
    r52 = DYMsg(r6, @selector(timeLabel));
    r53 = DYMsg(r52, @selector(setHidden:), 1);
    goto label_0x1fcb78;

label_0x1fc8a0: ;
    r54 = DYMsg(r6, @selector(timeLabel));
    if (!r54) goto label_0x1fcb7c;
    r55 = DYMsg(r6, @selector(timeLabel));
    r56 = DYMsg(r55, @selector(setHidden:), 1);
    goto label_0x1fcb78;

label_0x1fc8d0: ;
    r57 = DYMsg(*(arg0 + 0x20), @selector(contentView));
    r58 = hook_or_fn_0x1fd0d8(r57, *(arg0 + 0x20), 0, &local_0x90);
    if (!0) goto label_0x1fca48;
    r59 = DYMsg(0, @selector(bounds));
    r60 = DYMsg(0, @selector(convertRect:toView:), *(arg0 + 0x20), &local_0x90);
    r61 = DYMsg(*(arg0 + 0x20), @selector(bounds));
    r62 = DYCallSDK(CGRectGetWidth, r61, *(arg0 + 0x20), *(arg0 + 0x20), &local_0x90);
    if (!v0) goto label_0x1fcb3c;
    r63 = hook_or_fn_0x191df0(v0, *(arg0 + 0x20), *(arg0 + 0x20), &local_0x90);
    r64 = hook_or_fn_0x190d78(v0, @"sender", *(arg0 + 0x20), &local_0x90);
    r65 = hook_or_fn_0x191d50(r64, @"sender", *(arg0 + 0x20), &local_0x90);
    r66 = DYMsg(r65, @selector(length));
    if (r66) goto label_0x1fc9c0;
    r67 = hook_or_fn_0x190d78(v0, @"fromUid", *(arg0 + 0x20), &local_0x90);
    r68 = hook_or_fn_0x191d50(r67, @"fromUid", *(arg0 + 0x20), &local_0x90);
    r69 = DYMsg(r63, @selector(length));
    if (!r69) goto label_0x1fca90;
    r70 = DYMsg(r68, @selector(length));
    if (!r70) goto label_0x1fca90;
    r71 = DYMsg(r63, @selector(isEqualToString:), r68);
    goto label_0x1fcb2c;

label_0x1fc9dc: ;
    r72 = hook_or_fn_0x190d78(r71, @"componentContext");
    r73 = hook_or_fn_0x190d78(r72, @"message");
    if (r73) goto label_0x1fc464;
    r74 = hook_or_fn_0x190d78(*(arg0 + 0x20), @"currentContext");
    r75 = hook_or_fn_0x190d78(r74, @"message");
    if (!r75) goto label_0x1fcbc4;
    goto label_0x1fcbdc;

label_0x1fca48: ;
    r76 = DYMsg(r6, @selector(timeLabel));
    if (!r76) goto label_0x1fca78;
    r77 = DYMsg(r6, @selector(timeLabel));
    r78 = DYMsg(r77, @selector(setHidden:), 1);

label_0x1fca78: ;
    goto label_0x1fcb78;

label_0x1fca80: ;
    if (!(1 & 1)) goto label_0x1fcbac;
    goto label_0x1fc7c4;
    r79 = DYMsg(@[@"isOutgoing", @"isFromMe", @"isSelfSend"], @selector(countByEnumeratingWithState:objects:count:), &local_0x90, &local_0xf0, 16);
    if (!r79) goto label_0x1fcb1c;

label_0x1fcabc: ;
    if ((*DYVal(r13)) == (*DYVal(r13))) goto label_0x1fcacc;
    r80 = DYCallSDK(objc_enumerationMutation, @[@"isOutgoing", @"isFromMe", @"isSelfSend"]);

label_0x1fcacc: ;
    r81 = hook_or_fn_0x190d78(v0, v0[0]);
    r82 = DYMsg(r75[0xba0], @selector(class));
    r83 = DYCallSDK(objc_opt_isKindOfClass, r81, r82);
    if ((r83 & 1)) goto label_0x1fcb24;
    if ((0 + 1) < r79) goto label_0x1fcac0;
    r84 = DYMsg(@[@"isOutgoing", @"isFromMe", @"isSelfSend"], @selector(countByEnumeratingWithState:objects:count:), &local_0x90, &local_0xf0, 16);
    if (r84) goto label_0x1fcabc;

label_0x1fcb1c: ;
    goto label_0x1fcb30;
    r85 = DYMsg(r81, @selector(boolValue));

label_0x1fcb2c: ;
    if (!0) goto label_0x1fcb54;
    r86 = DYCallSDK(CGRectGetMidX, r75);
    r87 = hook_or_fn_0x1fa0e4(*(arg0 + 0x20), 0, 0);
    if (stack_chk_guard != v8) goto label_0x1fcbe8;
    return *(arg0 + 0x20);

label_0x1fcbac: ;
    if (!v0) goto label_0x1fc7c0;
    r88 = hook_or_fn_0x1fcda0(v0);
    goto label_0x1fc7c4;
    r89 = hook_or_fn_0x190d78(*(arg0 + 0x20), @"message");
    goto label_0x1fc464;

label_0x1fcbe8: ;

label_0x1fcbf0: ;
    if (r89 != (d0 > 0.0)) goto label_0x1fcbf0;
    goto label_0x1fcc08;
    r90 = __Unwind_Resume(v0);

label_0x1fc464: ;
label_0x1fc6c4: ;
label_0x1fc708: ;
label_0x1fc76c: ;
label_0x1fc774: ;
label_0x1fc7b8: ;
label_0x1fc7bc: ;
label_0x1fc914: ;
label_0x1fc9c0: ;
label_0x1fca90: ;
label_0x1fcac0: ;
label_0x1fcb24: ;
label_0x1fcb30: ;
label_0x1fcb3c: ;
label_0x1fcb54: ;
label_0x1fcb78: ;
label_0x1fcb7c: ;
label_0x1fcb88: ;
label_0x1fcb8c: ;
label_0x1fcb94: ;
label_0x1fcbc4: ;
label_0x1fcbdc: ;
label_0x1fcc08: ;
    return (DYVal)DYVal();
}

// [0x1fcc0c..0x1fccc4]
DYVal hook_or_fn_0x1fcc0c(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4;
    r1 = hook_or_fn_0x190d78(arg0, @"currentContext", arg2, arg3);
    r2 = hook_or_fn_0x190d78(r1, @"messageViewModel", arg2, arg3);
    if (!r2) goto label_0x1fcc60;
    goto label_0x1fccac;

label_0x1fcc60: ;
    r3 = hook_or_fn_0x190d78(arg0, @"viewModel");
    if (!r3) goto label_0x1fcc8c;
    goto label_0x1fcca8;

label_0x1fcc8c: ;
    r4 = hook_or_fn_0x190d78(arg0, @"messageViewModel");
    return r4;

label_0x1fcca8: ;
label_0x1fccac: ;
    return (DYVal)DYVal();
}

// [0x1fccc4..0x1fcda0] // Refs: NSString
DYVal hook_or_fn_0x1fccc4(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9;
    DYVal local_0x0, local_0x48;
    DYVal stack_chk_guard, v8;
    r1 = DYMsg(objc_getClass("NSString"), @selector(class));
    r2 = DYCallSDK(objc_opt_isKindOfClass, arg0, r1, arg2, arg3);
    if (!(r2 & 1)) goto label_0x1fcd68;
    r3 = DYMsg(arg0, @selector(length));
    if (!r3) goto label_0x1fcd68;
    if (g_data_0x88dfe8 != -1) goto label_0x1fcd84;

label_0x1fcd00: ;
    r4 = DYMsg(g_data_0x88dfe0, @selector(containsObject:), arg0);
    if (!(r4 & 1)) goto label_0x1fcd18;

label_0x1fcd10: ;
    goto label_0x1fcd6c;
    r5 = DYMsg(@[@"AWEIMEnterpriseServiceEvaluate", @"AWEIMEnterpriseContentEvaluate", @"AWEEnterpriseServiceEvaluate", @"AWEEnterpriseContentEvaluate", @"AWEECOMIMRating", @"AWEIMCustomerServiceNoticeTip", @"AWEIMMessageNotice", @"AWEIMMessageNewStyleNotice", @"AWEIMNonUserOneCard", @"AWEIMSystemMessage", @"IESIMDividingLine", @"IESIMThreadDividingLine"], @selector(countByEnumeratingWithState:objects:count:), &local_0x0, &local_0x48, 16);
    if (!r5) goto label_0x1fcd68;

label_0x1fcd38: ;
    if ((*DYVal(v8)) == (*DYVal(v8))) goto label_0x1fcd48;
    r6 = DYCallSDK(objc_enumerationMutation, @[@"AWEIMEnterpriseServiceEvaluate", @"AWEIMEnterpriseContentEvaluate", @"AWEEnterpriseServiceEvaluate", @"AWEEnterpriseContentEvaluate", @"AWEECOMIMRating", @"AWEIMCustomerServiceNoticeTip", @"AWEIMMessageNotice", @"AWEIMMessageNewStyleNotice", @"AWEIMNonUserOneCard", @"AWEIMSystemMessage", @"IESIMDividingLine", @"IESIMThreadDividingLine"]);
    r7 = DYMsg(arg0, @selector(hasPrefix:), (*DYVal(v8))[0]);
    if ((r7 & 1)) goto label_0x1fcd10;
    if ((0 + 1) < r5) goto label_0x1fcd3c;
    r8 = DYMsg(@[@"AWEIMEnterpriseServiceEvaluate", @"AWEIMEnterpriseContentEvaluate", @"AWEEnterpriseServiceEvaluate", @"AWEEnterpriseContentEvaluate", @"AWEECOMIMRating", @"AWEIMCustomerServiceNoticeTip", @"AWEIMMessageNotice", @"AWEIMMessageNewStyleNotice", @"AWEIMNonUserOneCard", @"AWEIMSystemMessage", @"IESIMDividingLine", @"IESIMThreadDividingLine"], @selector(countByEnumeratingWithState:objects:count:), &local_0x0, &local_0x48, 16);
    if (r8) goto label_0x1fcd38;

label_0x1fcd68: ;
    if (stack_chk_guard != v8) goto label_0x1fcd9c;
    return 0;

label_0x1fcd84: ;
    r9 = DYCallSDK(dispatch_once, 0x88dfe8, __global_block_0x1fd46c);
    goto label_0x1fcd00;

label_0x1fcd9c: ;

label_0x1fcd18: ;
label_0x1fcd3c: ;
label_0x1fcd48: ;
label_0x1fcd6c: ;
    return (DYVal)DYVal();
}

// [0x1fcda0..0x1fcf10] // Refs: NSDate, NSNumber, NSScanner, NSString
DYVal hook_or_fn_0x1fcda0(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12, r13, r14, r15, r16;
    DYVal r17, r18;
    DYVal local_0x10, local_0x50, local_0x8;
    DYVal stack_chk_guard, v30, v8;
    double d0 = 0.0;
    if (!arg0) goto label_0x1fcee4;
    r1 = DYMsg(@[@"serverCreatedAt", @"createdAt", @"createTime", @"clientCreatedAt", @"localCreatedAt", @"create_time", @"sendTime", @"timestamp"], @selector(countByEnumeratingWithState:objects:count:), &local_0x10, &local_0x50, 16);
    if (!r1) goto label_0x1fcee4;

label_0x1fcdec: ;
    if ((*DYVal(v8)) == (*stack_chk_guard)) goto label_0x1fcdfc;
    r2 = DYCallSDK(objc_enumerationMutation, @[@"serverCreatedAt", @"createdAt", @"createTime", @"clientCreatedAt", @"localCreatedAt", @"create_time", @"sendTime", @"timestamp"]);

label_0x1fcdfc: ;
    r3 = hook_or_fn_0x190d78(arg0, v8[0]);
    r4 = DYMsg(objc_getClass("NSDate"), @selector(class));
    r5 = DYCallSDK(objc_opt_isKindOfClass, r3, r4);
    if (!(r5 & 1)) goto label_0x1fce34;
    r6 = DYMsg(r3, @selector(timeIntervalSince1970));
    goto label_0x1fcea8;

label_0x1fce34: ;
    r7 = DYMsg(objc_getClass("NSNumber"), @selector(class));
    r8 = DYCallSDK(objc_opt_isKindOfClass, r3, r7);
    if (!(r8 & 1)) goto label_0x1fce60;
    r9 = DYMsg(r3, @selector(class));
    r10 = DYMsg(kCFBooleanTrue, @selector(class));
    if (r9 == r10) goto label_0x1fce60;
    r11 = DYMsg(r3, @selector(doubleValue));
    goto label_0x1fcea8;
    r12 = DYMsg(objc_getClass("NSString"), @selector(class));
    r13 = DYCallSDK(objc_opt_isKindOfClass, r3, r12);
    if (!(r13 & 1)) goto label_0x1fceb4;
    r14 = DYMsg(objc_getClass("NSScanner"), @selector(scannerWithString:), r3);
    r15 = DYMsg(r14, @selector(scanDouble:), &local_0x8);
    if (!(r15 & 1)) goto label_0x1fcec4;
    r16 = DYMsg(r14, @selector(isAtEnd));
    if (!r16) goto label_0x1fceb4;

label_0x1fcea8: ;
    r17 = hook_or_fn_0x1f9f14();
    if (d0 > 0.0) goto label_0x1fcedc;
    if ((0 + 1) < r1) goto label_0x1fcdf0;
    goto label_0x1fcecc;
    goto label_0x1fceb4;
    r18 = DYMsg(@[@"serverCreatedAt", @"createdAt", @"createTime", @"clientCreatedAt", @"localCreatedAt", @"create_time", @"sendTime", @"timestamp"], @selector(countByEnumeratingWithState:objects:count:), &local_0x10, &local_0x50, 16);
    if (r18) goto label_0x1fcdec;
    goto label_0x1fcee4;
    if (stack_chk_guard != v8) goto label_0x1fcf0c;
    return v30;

label_0x1fcf0c: ;

label_0x1fcdf0: ;
label_0x1fce60: ;
label_0x1fceb4: ;
label_0x1fcec4: ;
label_0x1fcecc: ;
label_0x1fcedc: ;
label_0x1fcee4: ;
    return (DYVal)DYVal();
}

// [0x1fcf10..0x1fd0d8] // Refs: UIView
DYVal hook_or_fn_0x1fcf10(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12, r13, r14, r15, r16;
    DYVal r17, r18;
    DYVal local_0x0, local_0x48;
    DYVal stack_chk_guard, v3, v30, v8;
    double d0 = 0.0, d10 = 0.0, d2 = 0.0, d8 = 0.0;
    r1 = DYMsg(objc_getClass("UIView"), @selector(class));
    r2 = DYCallSDK(objc_opt_isKindOfClass, arg0, r1, v30, arg3);
    if (arg0 == arg1) goto label_0x1fcfcc;
    if (!(r2 & 1)) goto label_0x1fcfcc;
    r3 = DYMsg(arg1, @selector(contentView));
    if (arg0 == r3) goto label_0x1fcfcc;

label_0x1fcf7c: ;
    if ((arg0 < 0) != 1) goto label_0x1fd010;
    r4 = DYMsg(arg0, @selector(isHidden));
    if ((r4 & 1)) goto label_0x1fd004;
    r5 = DYMsg(arg0, @selector(alpha));
    if (d0 > d8) goto label_0x1fd004;
    if (arg0 == arg1) goto label_0x1fd00c;
    r6 = DYMsg(arg0, @selector(superview));
    goto label_0x1fcf7c;

label_0x1fcfd4: ;
    if (stack_chk_guard != v8) goto label_0x1fd0d4;
    return 0;

label_0x1fd004: ;
    goto label_0x1fd010;

label_0x1fd00c: ;

label_0x1fd010: ;
    if (0 != 1) goto label_0x1fcfd4;
    r7 = DYMsg(arg0, @selector(bounds));
    r8 = DYMsg(arg0, @selector(convertRect:toView:), arg1, v3);
    r9 = hook_or_fn_0x1fad70(r8, arg1);
    if (!r9) goto label_0x1fcfd4;
    r10 = DYMsg(arg1, @selector(bounds));
    if (d10 > (d2 + -24)) goto label_0x1fcfd4;
    r11 = DYMsg(arg1, @selector(bounds));
    r12 = DYCallSDK(CGRectIntersectsRect, r11, arg1);
    if (!r12) goto label_0x1fcfd4;
    r13 = DYMsg(arg0, @selector(class));
    r14 = DYCallSDK(NSStringFromClass, r13, arg1);
    r15 = DYMsg(@[@"Avatar", @"Nickname", @"NameLabel", @"State", @"ReplyButton", @"QuickReply", @"Header", @"Footer"], @selector(countByEnumeratingWithState:objects:count:), &local_0x0, &local_0x48, 16);
    if (!r15) goto label_0x1fd0c0;

label_0x1fd090: ;
    if ((*DYVal(v8)) == (*DYVal(v8))) goto label_0x1fd0a0;
    r16 = DYCallSDK(objc_enumerationMutation, @[@"Avatar", @"Nickname", @"NameLabel", @"State", @"ReplyButton", @"QuickReply", @"Header", @"Footer"]);
    r17 = DYMsg(r14, @selector(containsString:), (*DYVal(v8))[0]);
    if ((r17 & 1)) goto label_0x1fd0c8;
    if ((0 + 1) < r15) goto label_0x1fd094;
    r18 = DYMsg(@[@"Avatar", @"Nickname", @"NameLabel", @"State", @"ReplyButton", @"QuickReply", @"Header", @"Footer"], @selector(countByEnumeratingWithState:objects:count:), &local_0x0, &local_0x48, 16);
    if (r18) goto label_0x1fd090;

label_0x1fd0c0: ;
    goto label_0x1fd0cc;

label_0x1fd0c8: ;
    goto label_0x1fcfd8;

label_0x1fd0d4: ;

label_0x1fcfcc: ;
label_0x1fcfd8: ;
label_0x1fd094: ;
label_0x1fd0a0: ;
label_0x1fd0cc: ;
    return (DYVal)DYVal();
}

// [0x1fd0d8..0x1fd46c] // Refs: UIView
DYVal hook_or_fn_0x1fd0d8(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12, r13, r14, r15, r16;
    DYVal r17, r18, r19, r20, r21, r22, r23, r24, r25, r26, r27, r28, r29, r30, r31, r32;
    DYVal r33, r34, r35, r36, r37, r38, r39, r40, r41, r42, r43, r44, r45, r46;
    DYVal local_0x10, local_0x50, local_0x90;
    DYVal stack_chk_guard, v29, v4, v5, v8;
    double d0 = 0.0;
    if (arg2 > 8) goto label_0x1fd44c;
    if (!(*DYVal(arg3))) goto label_0x1fd44c;
    r1 = DYMsg(arg0, @selector(isHidden));
    if ((r1 & 1)) goto label_0x1fd44c;
    r2 = DYMsg(arg0, @selector(alpha));
    if (d0 > 0.01) goto label_0x1fd44c;
    *arg3 = ((*DYVal(arg3)) - 1);
    r3 = DYMsg(arg0, @selector(class));
    r4 = DYCallSDK(NSStringFromClass, r3, arg1, arg2, arg3);
    r5 = DYMsg(r4, @selector(isEqualToString:), @"AWEIMMessageBubbleGradientView");
    if (!(r5 & 1)) goto label_0x1fd158;
    goto label_0x1fd2e8;

label_0x1fd158: ;
    r6 = DYMsg(r4, @selector(isEqualToString:), @"AWEIMShapeView");
    if (!(r6 & 1)) goto label_0x1fd170;
    goto label_0x1fd2e8;

label_0x1fd170: ;
    r7 = DYMsg(r4, @selector(isEqualToString:), @"AWEIMMessageBubbleThemeView");
    if (!(r7 & 1)) goto label_0x1fd188;
    goto label_0x1fd2e8;
    r8 = DYMsg(r4, @selector(hasPrefix:), @"AWEIM");
    if (!r8) goto label_0x1fd1a8;
    r9 = DYMsg(r4, @selector(containsString:), @"CardView");
    if (!(r9 & 1)) goto label_0x1fd1a8;

label_0x1fd1a0: ;
    goto label_0x1fd2e8;
    r10 = DYMsg(r4, @selector(hasPrefix:), @"AWEIM");
    if (!r10) goto label_0x1fd1d0;
    r11 = DYMsg(r4, @selector(containsString:), @"Bubble");
    if (!r11) goto label_0x1fd1d0;
    r12 = DYMsg(r4, @selector(containsString:), @"Window");
    if (!r12) goto label_0x1fd2e4;
    r13 = DYMsg(r4, @selector(hasPrefix:), @"AWEIM");
    if (!r13) goto label_0x1fd210;
    r14 = DYMsg(r4, @selector(containsString:), @"ImageContentView");
    if ((r14 & 1)) goto label_0x1fd208;
    r15 = DYMsg(r4, @selector(containsString:), @"VideoContentView");
    if ((r15 & 1)) goto label_0x1fd208;
    r16 = DYMsg(r4, @selector(containsString:), @"AudioContentView");
    if (!(r16 & 1)) goto label_0x1fd210;

label_0x1fd208: ;
    goto label_0x1fd2e8;
    r17 = DYMsg(r4, @selector(hasPrefix:), @"AWEIM");
    if (!r17) goto label_0x1fd230;
    r18 = DYMsg(r4, @selector(containsString:), @"GiphyContentView");
    if (!(r18 & 1)) goto label_0x1fd230;
    goto label_0x1fd2e8;
    r19 = DYMsg(r4, @selector(hasPrefix:), @"AWEIM");
    if (!r19) goto label_0x1fd2ac;
    r20 = DYMsg(r4, @selector(hasSuffix:), @"ContentView");
    if (!r20) goto label_0x1fd2ac;
    r21 = DYMsg(r4, @selector(containsString:), @"Share");
    if ((r21 & 1)) goto label_0x1fd1a0;
    r22 = DYMsg(r4, @selector(containsString:), @"Feed");
    if ((r22 & 1)) goto label_0x1fd1a0;
    r23 = DYMsg(r4, @selector(containsString:), @"Aweme");
    if ((r23 & 1)) goto label_0x1fd1a0;
    r24 = DYMsg(r4, @selector(containsString:), @"Lynx");
    if ((r24 & 1)) goto label_0x1fd1a0;
    r25 = DYMsg(r4, @selector(containsString:), @"BigPicture");
    if ((r25 & 1)) goto label_0x1fd1a0;
    r26 = DYMsg(r4, @selector(containsString:), @"LinkPreview");
    if ((r26 & 1)) goto label_0x1fd1a0;
    r27 = DYMsg(r4, @selector(hasPrefix:), @"AWEIM");
    if (!r27) goto label_0x1fd2dc;
    r28 = DYMsg(r4, @selector(containsString:), @"TextContent");
    if ((r28 & 1)) goto label_0x1fd2d4;
    r29 = DYMsg(r4, @selector(containsString:), @"RichText");
    if (!(r29 & 1)) goto label_0x1fd2dc;

label_0x1fd2d4: ;
    goto label_0x1fd2e8;

label_0x1fd2dc: ;
    goto label_0x1fd2e8;

label_0x1fd2e4: ;
    if (100 <= (*DYVal(v5))) goto label_0x1fd3e4;
    r30 = hook_or_fn_0x1fcf10(arg0, arg1);
    if (!r30) goto label_0x1fd3e4;
    r31 = DYMsg(arg0, @selector(class));
    r32 = DYCallSDK(NSStringFromClass, r31, arg1);
    r33 = DYMsg(r32, @selector(isEqualToString:), @"AWEIMMessageBubbleGradientView");
    if (!r33) goto label_0x1fd3d4;
    r34 = DYMsg(@[@"userBubbleView", @"gradientView"], @selector(countByEnumeratingWithState:objects:count:), &local_0x50, (v29 - 0xe0), 16);
    if (!r34) goto label_0x1fd3d4;

label_0x1fd34c: ;
    if ((*DYVal(v8)) == (*(*DYVal(v5)))) goto label_0x1fd364;
    r35 = DYCallSDK(objc_enumerationMutation, @[@"userBubbleView", @"gradientView"]);

label_0x1fd364: ;
    r36 = hook_or_fn_0x190d78(arg0, v8[0]);
    r37 = DYMsg(objc_getClass("UIView"), @selector(class));
    r38 = DYCallSDK(objc_opt_isKindOfClass, r36, r37);
    if (!(r38 & 1)) goto label_0x1fd3a0;
    r39 = hook_or_fn_0x1fcf10(r36, arg1);
    if (!r39) goto label_0x1fd3a0;
    r40 = DYMsg(r36, @selector(isDescendantOfView:), arg0);
    if (r40) goto label_0x1fd3cc;
    if ((0 + 1) < r34) goto label_0x1fd350;
    r41 = DYMsg(@[@"userBubbleView", @"gradientView"], @selector(countByEnumeratingWithState:objects:count:), &local_0x50, (v29 - 0xe0), 16);
    if (r41) goto label_0x1fd34c;
    goto label_0x1fd3d0;

label_0x1fd3d0: ;
    *v4 = arg0;
    *v5 = 100;
    r42 = DYMsg(arg0, @selector(subviews));
    r43 = DYMsg(r42, @selector(countByEnumeratingWithState:objects:count:), &local_0x10, &local_0x90, 16);
    if (!r43) goto label_0x1fd448;

label_0x1fd408: ;
    if ((*DYVal(v8)) == (*DYVal(v8))) goto label_0x1fd418;
    r44 = DYCallSDK(objc_enumerationMutation, r42);
    r45 = hook_or_fn_0x1fd0d8((*DYVal(v8))[0], arg1, (arg2 + 1), arg3);
    if ((0 + 1) < r43) goto label_0x1fd40c;
    r46 = DYMsg(r42, @selector(countByEnumeratingWithState:objects:count:), &local_0x10, &local_0x90, 16);
    if (r46) goto label_0x1fd408;
    if (stack_chk_guard != (*DYVal(v8))) goto label_0x1fd468;
    return arg0;

label_0x1fd468: ;

label_0x1fd188: ;
label_0x1fd1a8: ;
label_0x1fd1d0: ;
label_0x1fd210: ;
label_0x1fd230: ;
label_0x1fd2ac: ;
label_0x1fd2e8: ;
label_0x1fd350: ;
label_0x1fd3a0: ;
label_0x1fd3cc: ;
label_0x1fd3d4: ;
label_0x1fd3e4: ;
label_0x1fd40c: ;
label_0x1fd418: ;
label_0x1fd448: ;
label_0x1fd44c: ;
    return (DYVal)DYVal();
}

// [0x1fd46c..0x1fd4a8] // GlobalBlock struct @ 0x7429f0 | Refs: NSSet
DYVal __global_block_invoke_0x1fd46c(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1;
    r1 = DYMsg(objc_getClass("NSSet"), @selector(setWithArray:), @[@"AWEIMSystemMessageTableViewCell", @"AWEIMNoticeMessageViewModel", @"AWEIMNoticeMessage", @"AWEIMStrongNoticeMessage", @"AWEIMDividingLineMessage", @"AWEIMRecallMessage", @"AWEIMCustomerServiceNoticeTipMessageViewModel", @"AWEIMCustomerServiceNoticeTipMessage", @"AWEIMGroupNoticeMessage", @"AWEIMGroupNoticeModifyMessage", @"AWEIMFansGroupNoticeTipMessage", @"AWEIMFansGroupWelcomeMessage", /* +16 more */]);
    g_data_0x88dfe0 = r1;
    return g_data_0x88dfe0;
}

// [0x1fd4a8..0x1fd4ac] // GlobalBlock struct @ 0x742920
DYVal __global_block_invoke_0x1fd4a8(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    return hook_or_fn_0x1fbc0c(arg0, arg1, arg2, arg3);
}

// [0x1fd4ac..0x1fdaa0] // Refs: AWEIMMessageBaseHeaderView, AWEIMMessageListViewController, NSHashTable, NSMutableSet
DYVal hook_or_fn_0x1fd4ac(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12, r13, r14, r15, r16;
    DYVal r17, r18, r19, r20, r21, r22, r23, r24, r25, r26, r27, r28, r29, r30, r31, r32;
    DYVal r33, r34, r35, r36, r37, r38, r39, r40, r41, r42, r43, r44, r45, r46, r47, r48;
    DYVal r49, r50, r51, r52, r53, r54, r55, r56;
    DYVal local_0x10, local_0x120, local_0x148, local_0x168, local_0x190, local_0x40, local_0x80, local_0xb0, local_0xf8;
    DYVal stack_chk_guard, v29, v8;
    double d9 = 0.0;
    r1 = DYMsg(objc_getClass("NSThread"), @selector(isMainThread));
    if (!(r1 & 1)) goto label_0x1fd624;
    if (g_data_0x88dfc0) goto label_0x1fd500;
    r2 = DYMsg(objc_getClass("NSMutableSet"), @selector(set));
    g_data_0x88dfc0 = r2;

label_0x1fd500: ;
    if (g_data_0x88dfc8) goto label_0x1fd52c;
    r3 = DYMsg(objc_getClass("NSHashTable"), @selector(weakObjectsHashTable));
    g_data_0x88dfc8 = r3;

label_0x1fd52c: ;
    if (g_data_0x88dfd0 != -1) goto label_0x1fda4c;

label_0x1fd53c: ;
    if (!DYCallSDK(NSClassFromString, @"AWEIMMessageListViewController")) goto label_0x1fd764;
    if (g_data_0x88dfd8) goto label_0x1fd588;
    r4 = hook_or_fn_0x1fdaa0(DYCallSDK(NSClassFromString, @"AWEIMMessageListViewController"), @selector(tableView:willDisplayCell:forRowAtIndexPath:), 5);
    if (!r4) goto label_0x1fd588;
    r5 = hook_or_fn_0x190c48(DYCallSDK(NSClassFromString, @"AWEIMMessageListViewController"), @selector(tableView:willDisplayCell:forRowAtIndexPath:), &hook_or_fn_0x1fdb10, 0x88dfd8);
    r6 = DYMsg(g_data_0x88dfc0, @selector(containsObject:), @"list:viewDidAppear:");
    if ((r6 & 1)) goto label_0x1fd650;
    r7 = hook_or_fn_0x1fdaa0(DYCallSDK(NSClassFromString, @"AWEIMMessageListViewController"), @selector(viewDidAppear:), 3, 0x88dfd8);
    if (!r7) goto label_0x1fd650;
    r8 = DYCallSDK(imp_implementationWithBlock, &local_0xf8, @selector(viewDidAppear:), 3, 0x88dfd8);
    r9 = hook_or_fn_0x190c48(DYCallSDK(NSClassFromString, @"AWEIMMessageListViewController"), @selector(viewDidAppear:), r8, (&local_0x168 + 0x18));
    if (!r9) goto label_0x1fd644;
    r10 = DYMsg(g_data_0x88dfc0, @selector(addObject:), @"list:viewDidAppear:");
    goto label_0x1fd648;
    if (stack_chk_guard != 0x88d000) goto label_0x1fda64;
    return DYCallSDK(dispatch_async, dispatch_main_q, __global_block_0x1fde10, @"list:viewDidAppear:", (&local_0x168 + 0x18));
    r11 = DYCallSDK(imp_removeBlock, r8, __global_block_0x1fde10, @"list:viewDidAppear:", (&local_0x168 + 0x18));

label_0x1fd648: ;
    r12 = __Block_object_dispose(&local_0x168, 8);
    r13 = DYMsg(@[@"vm_afterReloadData", @"vm_afterUpdateData"], @selector(countByEnumeratingWithState:objects:count:), &local_0xb0, (v29 - 0xf0), 16);
    if (!r13) goto label_0x1fd764;

label_0x1fd690: ;

label_0x1fd694: ;
    if ((*DYVal(v8)) == (*DYVal(v8))) goto label_0x1fd6a4;
    r14 = DYCallSDK(objc_enumerationMutation, @[@"vm_afterReloadData", @"vm_afterUpdateData"]);

label_0x1fd6a4: ;
    r15 = DYMsg(@"list:", @selector(stringByAppendingString:), v8[0]);
    r16 = DYCallSDK(NSSelectorFromString, v8[0], v8[0]);
    r17 = DYMsg(g_data_0x88dfc0, @selector(containsObject:), r15);
    if ((r17 & 1)) goto label_0x1fd748;
    r18 = hook_or_fn_0x1fdaa0(DYCallSDK(NSClassFromString, @"AWEIMMessageListViewController"), r16, 2);
    if (!r18) goto label_0x1fd748;
    r19 = DYCallSDK(imp_implementationWithBlock, &local_0x80, r16, 2);
    r20 = hook_or_fn_0x190c48(DYCallSDK(NSClassFromString, @"AWEIMMessageListViewController"), r16, r19, 0x745468);
    if (!r20) goto label_0x1fd73c;
    r21 = DYMsg(g_data_0x88dfc0, @selector(addObject:), r15);
    goto label_0x1fd740;
    r22 = DYCallSDK(imp_removeBlock, r19, r16, r15, 0x745468);

label_0x1fd740: ;
    r23 = __Block_object_dispose(&local_0x168, 8);
    if ((0 + 1) < r13) goto label_0x1fd694;
    r24 = DYMsg(@[@"vm_afterReloadData", @"vm_afterUpdateData"], @selector(countByEnumeratingWithState:objects:count:), &local_0xb0, (v29 - 0xf0), 16);
    if (r24) goto label_0x1fd690;
    r25 = DYMsg(@[@"AWEIMReusableCommonCell", @"AWEIMMessageBaseTableViewCell", @"AWEIMUserMessageTableViewCell", @"AWEIMCloseFriendInviteMessageTableViewCell", @"AWEIMInviteFriendTableViewCell", @"AWEIMShareH5GoodsMessageTableViewCell", @"AWEIMShareGameMessageTableViewCell", @"AWEIMShareLiveMessageTableViewCell", @"AWEIMTextLinkMessageTableViewCell", @"AWEIMThirdPartLinkMessageTableViewCell", @"AWEIMVoipMessageTableViewCell"], @selector(countByEnumeratingWithState:objects:count:), &local_0x40, &local_0x190, 16);
    if (!r25) goto label_0x1fd970;

label_0x1fd798: ;
    if ((*@selector(prepareForReuse)) == (*DYVal(v8))) goto label_0x1fd7c4;
    r26 = DYCallSDK(objc_enumerationMutation, @[@"AWEIMReusableCommonCell", @"AWEIMMessageBaseTableViewCell", @"AWEIMUserMessageTableViewCell", @"AWEIMCloseFriendInviteMessageTableViewCell", @"AWEIMInviteFriendTableViewCell", @"AWEIMShareH5GoodsMessageTableViewCell", @"AWEIMShareGameMessageTableViewCell", @"AWEIMShareLiveMessageTableViewCell", @"AWEIMTextLinkMessageTableViewCell", @"AWEIMThirdPartLinkMessageTableViewCell", @"AWEIMVoipMessageTableViewCell"]);

label_0x1fd7c4: ;
    if (!DYCallSDK(NSClassFromString, v8[0])) goto label_0x1fd948;
    r27 = DYMsg(objc_getClass("UITableViewCell"), @selector(class));
    r28 = DYMsg(DYCallSDK(NSClassFromString, v8[0]), @selector(isSubclassOfClass:), r27);
    if (!r28) goto label_0x1fd948;
    r29 = DYMsg(v8[0], @selector(stringByAppendingString:), @":layoutSubviews");
    r30 = DYMsg(g_data_0x88dfc0, @selector(containsObject:), r29);
    if ((r30 & 1)) goto label_0x1fd894;
    r31 = hook_or_fn_0x1fdaa0(DYCallSDK(NSClassFromString, v8[0]), 2);
    if (!r31) goto label_0x1fd894;
    r32 = DYCallSDK(imp_implementationWithBlock, &local_0x168, 2);
    r33 = hook_or_fn_0x190c48(DYCallSDK(NSClassFromString, v8[0]), r32, 0x742a28);
    if (!r33) goto label_0x1fd888;
    r34 = DYMsg(g_data_0x88dfc0, @selector(addObject:), r29);
    goto label_0x1fd88c;
    r35 = DYCallSDK(imp_removeBlock, r32, r29, 0x742a28);

label_0x1fd88c: ;
    r36 = __Block_object_dispose(&local_0x120, 8);

label_0x1fd894: ;
    r37 = DYMsg(v8[0], @selector(stringByAppendingString:), @":prepareForReuse");
    r38 = DYMsg(g_data_0x88dfc0, @selector(containsObject:), r37);
    if ((r38 & 1)) goto label_0x1fd940;
    r39 = hook_or_fn_0x1fdaa0(DYCallSDK(NSClassFromString, v8[0]), 2);
    if (!r39) goto label_0x1fd940;
    r40 = DYCallSDK(imp_implementationWithBlock, &local_0x120, 2);
    r41 = hook_or_fn_0x190c48(DYCallSDK(NSClassFromString, v8[0]), r40, 0x742a28);
    if (!r41) goto label_0x1fd934;
    r42 = DYMsg(g_data_0x88dfc0, @selector(addObject:), r37);
    goto label_0x1fd938;
    r43 = DYCallSDK(imp_removeBlock, r40, r37, 0x742a28);

label_0x1fd938: ;
    r44 = __Block_object_dispose(&local_0x148, 8);
    if ((0 + 1) < r25) goto label_0x1fd7b0;
    r45 = DYMsg(@[@"AWEIMReusableCommonCell", @"AWEIMMessageBaseTableViewCell", @"AWEIMUserMessageTableViewCell", @"AWEIMCloseFriendInviteMessageTableViewCell", @"AWEIMInviteFriendTableViewCell", @"AWEIMShareH5GoodsMessageTableViewCell", @"AWEIMShareGameMessageTableViewCell", @"AWEIMShareLiveMessageTableViewCell", @"AWEIMTextLinkMessageTableViewCell", @"AWEIMThirdPartLinkMessageTableViewCell", @"AWEIMVoipMessageTableViewCell"], @selector(countByEnumeratingWithState:objects:count:), &local_0x40, &local_0x190, 16);
    if (r45) goto label_0x1fd798;

label_0x1fd970: ;
    r46 = DYCallSDK(NSSelectorFromString, @"configWithText:chatHasBackground:");
    if (!DYCallSDK(NSClassFromString, @"AWEIMMessageBaseHeaderView")) goto label_0x1fda38;
    r47 = DYMsg(g_data_0x88dfc0, @selector(containsObject:), @"header:configWithText:chatHasBackground:");
    if ((r47 & 1)) goto label_0x1fda38;
    r48 = hook_or_fn_0x1fdaa0(DYCallSDK(NSClassFromString, @"AWEIMMessageBaseHeaderView"), r46, 4);
    if (!r48) goto label_0x1fda38;
    r49 = DYCallSDK(imp_implementationWithBlock, &local_0x10, r46, 4);
    r50 = hook_or_fn_0x190c48(DYCallSDK(NSClassFromString, @"AWEIMMessageBaseHeaderView"), r46, r49, (d9 + 0x18));
    if (!r50) goto label_0x1fda2c;
    r51 = DYMsg(g_data_0x88dfc0, @selector(addObject:), @"header:configWithText:chatHasBackground:");
    goto label_0x1fda30;
    r52 = DYCallSDK(imp_removeBlock, r49, r46, @"header:configWithText:chatHasBackground:", (d9 + 0x18));

label_0x1fda30: ;
    r53 = __Block_object_dispose(&local_0x168, 8);
    if (stack_chk_guard != v8) goto label_0x1fda64;
    return r53;

label_0x1fda4c: ;
    r54 = DYCallSDK(dispatch_once, 0x88dfd0, __global_block_0x1fdda4);
    goto label_0x1fd53c;

label_0x1fda64: ;
    goto label_0x1fda88;
    goto label_0x1fda88;
    goto label_0x1fda90;
    goto label_0x1fda90;

label_0x1fda88: ;
    r55 = __Block_object_dispose(&local_0x168, 8);
    goto label_0x1fda9c;
    r56 = __Unwind_Resume(r55, 8);

label_0x1fd588: ;
label_0x1fd624: ;
label_0x1fd644: ;
label_0x1fd650: ;
label_0x1fd73c: ;
label_0x1fd748: ;
label_0x1fd764: ;
label_0x1fd7b0: ;
label_0x1fd888: ;
label_0x1fd934: ;
label_0x1fd940: ;
label_0x1fd948: ;
label_0x1fda2c: ;
label_0x1fda38: ;
label_0x1fda90: ;
label_0x1fda9c: ;
    return (DYVal)DYVal();
}

// [0x1fdaa0..0x1fdb10]
DYVal hook_or_fn_0x1fdaa0(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3;
    DYVal local_0x0;
    DYVal stack_chk_guard, v0, v8;
    if (!arg1) goto label_0x1fdaf4;
    r1 = DYCallSDK(class_getInstanceMethod, arg0, arg1, arg2, arg3);
    if (!r1) goto label_0x1fdaf8;
    r2 = DYCallSDK(method_getNumberOfArguments, r1, arg1, arg2, arg3);
    if (r2 != arg2) goto label_0x1fdaf4;
    r3 = DYCallSDK(method_getReturnType, r1, &local_0x0, 32, arg3);
    goto label_0x1fdaf8;

label_0x1fdaf4: ;

label_0x1fdaf8: ;
    if (stack_chk_guard != v8) goto label_0x1fdb0c;
    return v0;

label_0x1fdb0c: ;
    return (DYVal)DYVal();
}

// [0x1fdb10..0x1fdb90] // Refs: UITableViewCell, UIViewController
DYVal hook_or_fn_0x1fdb10(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6, r7;
    r1 = (g_data_0x88dfd8)(arg0, arg1, arg2, arg3);
    r2 = DYMsg(objc_getClass("UIViewController"), @selector(class));
    r3 = DYCallSDK(objc_opt_isKindOfClass, arg0, r2, arg2, arg3);
    if (!(r3 & 1)) goto label_0x1fdb64;
    r4 = DYMsg(g_data_0x88dfc8, @selector(addObject:), arg0);

label_0x1fdb64: ;
    r5 = DYMsg(objc_getClass("UITableViewCell"), @selector(class));
    r6 = DYCallSDK(objc_opt_isKindOfClass, arg3, r5);
    if (!(r6 & 1)) goto label_0x1fdb80;
    r7 = hook_or_fn_0x1fbea0(arg3, r5);
    return arg0;

label_0x1fdb80: ;
    return (DYVal)DYVal();
}

// [0x1fdb90..0x1fdbe0]
DYVal hook_or_fn_0x1fdb90(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2;
    r1 = (arg0[0x20][0x8][0x18])(arg1, @selector(viewDidAppear:), arg2, arg3);
    r2 = DYMsg(g_data_0x88dfc8, @selector(addObject:), arg1);
    return hook_or_fn_0x1fbc0c(arg1, @selector(viewDidAppear:), arg1, arg3);
}

// [0x1fdbe0..0x1fdc20]
DYVal hook_or_fn_0x1fdbe0(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2;
    DYVal v20, v8;
    r1 = (v8[0x8][0x18])(arg1, v20, arg2, arg3);
    r2 = DYMsg(g_data_0x88dfc8, @selector(addObject:), arg1);
    return hook_or_fn_0x1fbc0c(arg1, v20, arg1, arg3);
}

// [0x1fdc20..0x1fdce0]
DYVal hook_or_fn_0x1fdc20(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12, r13;
    r1 = hook_or_fn_0x1fa074(arg1, 0, arg2, arg3);
    if (!r1) goto label_0x1fdc58;
    r2 = DYMsg(r1, @selector(layoutDepth));
    r3 = DYMsg(r1, @selector(setLayoutDepth:), (r2 + 1));
    return (arg0[0x20][0x8][0x18])(arg1, @selector(layoutSubviews), (r2 + 1), arg3);
    if (!r1) goto label_0x1fdc9c;
    r4 = DYMsg(r1, @selector(layoutDepth));
    if (!r4) goto label_0x1fdc88;
    r5 = DYMsg(r1, @selector(layoutDepth));
    r6 = DYMsg(r1, @selector(setLayoutDepth:), (r5 - 1));

label_0x1fdc88: ;
    if (0) goto label_0x1fdcbc;
    r7 = DYMsg(r1, @selector(layoutDepth));
    if (r7) goto label_0x1fdc9c;
    r8 = hook_or_fn_0x1fbea0(arg1);
    return arg1;
    r9 = DYCallSDK(objc_begin_catch, arg1);
    if (!r1) goto label_0x1fdcbc;
    goto label_0x1fdc70;

label_0x1fdcbc: ;
    r10 = DYCallSDK(objc_exception_rethrow);
    goto label_0x1fdcd4;
    if (!(1 & 1)) goto label_0x1fdcd8;

label_0x1fdcd4: ;
    r11 = DYCallSDK(objc_end_catch);
    r12 = __Unwind_Resume(r10);
    r13 = DYCallSDK(objc_terminate, r12);

label_0x1fdc58: ;
label_0x1fdc70: ;
label_0x1fdc9c: ;
label_0x1fdcd8: ;
    return (DYVal)DYVal();
}

// [0x1fdce0..0x1fdd54]
DYVal hook_or_fn_0x1fdce0(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4;
    r1 = hook_or_fn_0x1fa074(arg1, 0, arg2, arg3);
    r2 = DYMsg(r1, @selector(timeLabel));
    if (!r2) goto label_0x1fdd34;
    r3 = DYMsg(r1, @selector(timeLabel));
    r4 = DYMsg(r3, @selector(setHidden:), 1);
    return (arg0[0x20][0x8][0x18])(arg1, @selector(prepareForReuse), 1, arg3);
    return arg1;

label_0x1fdd34: ;
    return (DYVal)DYVal();
}

// [0x1fdd54..0x1fdda4]
DYVal hook_or_fn_0x1fdd54(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3;
    DYVal v8;
    r1 = hook_or_fn_0x1fc20c(arg1, arg1, arg2, arg3);
    r2 = (v8[0x8][0x18])(arg1, arg1, arg2, arg3);
    r3 = hook_or_fn_0x1fbf70(arg1, arg1, arg2, arg3);
    return arg1;
}

// [0x1fdda4..0x1fde0c] // GlobalBlock struct @ 0x742960 | Keys: DYInsSparkPreferencesChangedNotification | Refs: NSNotificationCenter, NSOperationQueue
DYVal __global_block_invoke_0x1fdda4(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3;
    r1 = DYMsg(objc_getClass("NSNotificationCenter"), @selector(defaultCenter));
    r2 = DYMsg(objc_getClass("NSOperationQueue"), @selector(mainQueue));
    r3 = DYMsg(r1, @selector(addObserverForName:object:queue:usingBlock:), @"DYInsSparkPreferencesChangedNotification", 0, r2, __global_block_0x1fde0c);
    return r1;
}

// [0x1fde0c..0x1fde10] // GlobalBlock struct @ 0x742980
DYVal __global_block_invoke_0x1fde0c(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    return hook_or_fn_0x1fbc0c(arg0, arg1, arg2, arg3);
}

// [0x1fde10..0x1fde14] // GlobalBlock struct @ 0x742940
DYVal __global_block_invoke_0x1fde10(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    return hook_or_fn_0x1fd4ac(arg0, arg1, arg2, arg3);
}

#pragma mark - @implementation DILiveMysteryProfile

@implementation DILiveMysteryProfile

// [0x1fde14..0x1fde18]
- (id)secUid {
    return self->_secUid;
}

// [0x1fde18..0x1fde1c]
- (void)setSecUid:(id)secUid {
    self->_secUid = secUid;
    return;
}

// [0x1fde1c..0x1fde20]
- (id)uid {
    return self->_uid;
}

// [0x1fde20..0x1fde24]
- (void)setUid:(id)uid {
    self->_uid = uid;
    return;
}

// [0x1fde24..0x1fde28]
- (id)nickname {
    return self->_nickname;
}

// [0x1fde28..0x1fde2c]
- (void)setNickname:(id)nickname {
    self->_nickname = nickname;
    return;
}

// [0x1fde2c..0x1fde30]
- (id)douyinId {
    return self->_douyinId;
}

// [0x1fde30..0x1fde34]
- (void)setDouyinId:(id)douyinId {
    self->_douyinId = douyinId;
    return;
}

// [0x1fde34..0x1fde38]
- (id)ipLocation {
    return self->_ipLocation;
}

// [0x1fde38..0x1fde3c]
- (void)setIpLocation:(id)ipLocation {
    self->_ipLocation = ipLocation;
    return;
}

// [0x1fde3c..0x1fde40]
- (id)avatarURL {
    return self->_avatarURL;
}

// [0x1fde40..0x1fde44]
- (void)setAvatarURL:(id)avatarURL {
    self->_avatarURL = avatarURL;
    return;
}

// [0x1fde44..0x1fde48]
- (NSInteger)followerCount {
    return self->_followerCount;
}

// [0x1fde48..0x1fde4c]
- (void)setFollowerCount:(NSInteger)followerCount {
    self->_followerCount = followerCount;
    return;
}

// [0x1fde4c..0x1fde50]
- (double)fetchedAt {
    return self->_fetchedAt;
}

// [0x1fde50..0x1fde54]
- (void)setFetchedAt:(double)fetchedAt {
    self->_fetchedAt = fetchedAt;
    return;
}


@end
