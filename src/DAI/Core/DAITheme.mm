// ============================================================================
//  DAITheme.mm
//  Subsystem : DAI / Core
//  Hierarchy : DAITheme : NSObject
//  Layout    : Binary Class @ 0x88a098 | Instance Size: 8 bytes
//  Members   : 0 ivars, 0 properties, 31 methods, 42 helper/hook funcs
//  Pref Keys : dai_v45_recall_archive_list, dai_v45_recall_content_cache
//  Class Refs: DAIConfig, DAIInsDialogAction, DAIVideoExtractor, DKPromptContent, NSArray, NSAttributedString, NSDate, NSDateFormatter (+32 more)
// ============================================================================

#import "DYinsHeaders.h"
#import "HostAppHeaders.h"

#pragma mark - Associated Static Helpers, Block Callbacks & Hook Replacements

// [0x1c984c..0x1c9870]
DYVal hook_or_fn_0x1c984c(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2;
    r1 = __Block_object_assign((arg0 + 0x28), arg1[0x28], 8, arg3);
    r2 = __Block_object_assign((arg0 + 0x30), arg1[0x30], 8, arg3);
    return __Block_object_assign((arg0 + 0x38), arg1[0x38], 8, arg3);
}

// [0x1c9870..0x1c9898]
DYVal hook_or_fn_0x1c9870(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3;
    r1 = __Block_object_dispose(arg0[0x38], 8, arg2, arg3);
    r2 = __Block_object_dispose(arg0[0x30], 8, arg2, arg3);
    r3 = __Block_object_dispose(arg0[0x28], 8, arg2, arg3);
    return arg0[0x20];
}

// [0x1c9898..0x1c98c4]
DYVal hook_or_fn_0x1c9898(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1;
    r1 = DYMsg(g_data_0x88d708, @selector(containsObject:), arg0[0x20]);
    *(arg0[0x28][0x8] + 0x18) = r1;
    return r1;
}

// [0x1c98c4..0x1c994c]
DYVal hook_or_fn_0x1c98c4(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4;
    DYVal local_0x0, local_0x48;
    DYVal stack_chk_guard, v8;
    r1 = DYMsg(arg0[0x20], @selector(countByEnumeratingWithState:objects:count:), &local_0x0, &local_0x48, 16);
    if (!r1) goto label_0x1c9934;

label_0x1c98f4: ;
    if ((*DYVal(v8)) == (*stack_chk_guard)) goto label_0x1c9904;
    r2 = DYCallSDK(objc_enumerationMutation, arg0[0x20]);
    r3 = DYMsg(g_data_0x88d700, @selector(containsObject:), (*DYVal(v8))[0]);
    if (r3) goto label_0x1c992c;
    if ((0 + 1) < r1) goto label_0x1c98f8;
    r4 = DYMsg(arg0[0x20], @selector(countByEnumeratingWithState:objects:count:), &local_0x0, &local_0x48, 16);
    if (r4) goto label_0x1c98f4;
    goto label_0x1c9934;

label_0x1c992c: ;
    *(arg0[0x28][0x8] + 0x18) = 1;
    if (stack_chk_guard != arg0[0x28][0x8]) goto label_0x1c9948;
    return arg0[0x20];

label_0x1c9948: ;

label_0x1c98f8: ;
label_0x1c9904: ;
label_0x1c9934: ;
    return (DYVal)DYVal();
}

// [0x1c994c..0x1c99b4] // Refs: NSNumber, NSString
DYVal hook_or_fn_0x1c994c(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5;
    r1 = DYMsg(objc_getClass("NSString"), @selector(class));
    r2 = DYCallSDK(objc_opt_isKindOfClass, arg0, r1, arg2, arg3);
    if (!(r2 & 1)) goto label_0x1c9974;
    goto label_0x1c99a4;
    r3 = DYMsg(objc_getClass("NSNumber"), @selector(class));
    r4 = DYCallSDK(objc_opt_isKindOfClass, arg0, r3, arg2, arg3);
    if (!(r4 & 1)) goto label_0x1c999c;
    r5 = DYMsg(arg0, @selector(stringValue));
    goto label_0x1c99a4;

label_0x1c999c: ;
    return @"";

label_0x1c9974: ;
label_0x1c99a4: ;
    return (DYVal)DYVal();
}

// [0x1c99b4..0x1c99cc] // GlobalBlock struct @ 0x740748
DYVal __global_block_invoke_0x1c99b4(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    g_data_0x88d758 = @[@"serverMessageID", @"identifier", @"messageID", @"clientMessageID", @"svrMsgId", @"msgId", @"msgID", @"awe_messageID", @"realMessageID"];
    return g_data_0x88d758;
}

// [0x1c99cc..0x1c99e4] // GlobalBlock struct @ 0x7407b8
DYVal __global_block_invoke_0x1c99cc(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    g_data_0x88d770 = @[@"message", @"viewModel", @"messageViewModel", @"props", @"presenter", @"rootPresenter", @"cellPresenter", @"model", @"cellModel", @"renderModel", @"dataModel", @"uiModel", /* +14 more */];
    return g_data_0x88d770;
}

// [0x1c99e4..0x1c9a30]
DYVal hook_or_fn_0x1c99e4(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2;
    DYVal v0, w8;
    r1 = DYMsg(g_data_0x88d700, @selector(count));
    if (!r1) goto label_0x1c9a0c;
    goto label_0x1c9a1c;
    r2 = DYMsg(g_data_0x88d708, @selector(count));

label_0x1c9a1c: ;
    *(arg0[0x20][0x8] + 0x18) = w8;
    return v0;

label_0x1c9a0c: ;
    return (DYVal)DYVal();
}

// [0x1c9a30..0x1c9a58]
DYVal hook_or_fn_0x1c9a30(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1;
    DYVal v30;
    if (!arg0[0x20][0x8][0x18]) goto label_0x1c9a54;
    r1 = (arg0[0x20][0x8][0x18])(arg1, arg0[0x28], arg2, v30);

label_0x1c9a54: ;
    return hook_or_fn_0x1c9a58();
}

// [0x1c9a58..0x1c9a70]
DYVal hook_or_fn_0x1c9a58(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    return DYCallSDK(dispatch_async, dispatch_main_q, __global_block_0x1c9a70, arg2, arg3);
}

// [0x1c9a70..0x1c9ab0] // GlobalBlock struct @ 0x740808
DYVal __global_block_invoke_0x1c9a70(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5;
    r1 = hook_or_fn_0x1c9ab0(arg0, arg1, arg2, arg3);
    r2 = DYCallSDK(dispatch_time, 0, 0xbebc200, arg2, arg3);
    r3 = DYCallSDK(dispatch_after, r2, dispatch_main_q, __global_block_0x1c9b1c, arg3);
    r4 = DYCallSDK(dispatch_time, 0, 0x2cb41780, __global_block_0x1c9b1c, arg3);
    r5 = DYCallSDK(dispatch_after, r4, dispatch_main_q, __global_block_0x1c9b18, arg3);
    return dispatch_main_q;
}

// [0x1c9ab0..0x1c9b18] // Refs: DAIConfig, DAIVideoExtractor
DYVal hook_or_fn_0x1c9ab0(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5;
    DYVal v0;
    r1 = DYMsg(objc_getClass("DAIConfig"), @selector(shared));
    r2 = DYMsg(r1, @selector(recallGuardEnabled));
    if (!r2) goto label_0x1c9b04;
    r3 = hook_or_fn_0x1c8d50(r2, arg1, arg2, arg3);
    if (!r3) goto label_0x1c9b10;
    r4 = DYMsg(objc_getClass("DAIVideoExtractor"), @selector(activeKeyWindow));
    if (!r4) goto label_0x1c9b04;
    r5 = hook_or_fn_0x1c9b20(r4, 0, arg2, arg3);

label_0x1c9b04: ;
    return r4;

label_0x1c9b10: ;
    return v0;
}

// [0x1c9b18..0x1c9b1c] // GlobalBlock struct @ 0x740848
DYVal __global_block_invoke_0x1c9b18(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    return hook_or_fn_0x1c9ab0(arg0, arg1, arg2, arg3);
}

// [0x1c9b1c..0x1c9b20] // GlobalBlock struct @ 0x740828
DYVal __global_block_invoke_0x1c9b1c(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    return hook_or_fn_0x1c9ab0(arg0, arg1, arg2, arg3);
}

// [0x1c9b20..0x1c9d30] // Refs: TKKSChatBackingState, UICollectionView, UITableView
DYVal hook_or_fn_0x1c9b20(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12, r13, r14, r15, r16;
    DYVal r17, r18, r19, r20, r21, r22, r23, r24, r25, r26, r27, r28, r29, r30;
    DYVal local_0x0, local_0x140, local_0x40, local_0x80, local_0xc0;
    DYVal stack_chk_guard, v29, v30, v8;
    if (!arg0) goto label_0x1c9d14;
    r1 = DYMsg(arg0, @selector(isHidden));
    if (arg1 > 14) goto label_0x1c9d14;
    if ((r1 & 1)) goto label_0x1c9d14;
    r2 = DYMsg(objc_getClass("UITableView"), @selector(class));
    r3 = DYCallSDK(objc_opt_isKindOfClass, arg0, r2, v30, arg3);
    if (!(r3 & 1)) goto label_0x1c9c04;
    r4 = DYMsg(arg0, @selector(visibleCells));
    r5 = DYMsg(r4, @selector(countByEnumeratingWithState:objects:count:), &local_0x80, (v29 - 0xe0), 16);
    if (!r5) goto label_0x1c9d10;

label_0x1c9b94: ;

label_0x1c9b98: ;
    if ((*DYVal(v8)) == objc_getClass("TKKSChatBackingState")) goto label_0x1c9ba8;
    r6 = DYCallSDK(objc_enumerationMutation, r4);
    r7 = DYMsg((*DYVal(v8))[0], @selector(class));
    r8 = DYCallSDK(NSStringFromClass, r7);
    r9 = DYMsg(r8, @selector(hasPrefix:), @"AWEIM");
    if ((r9 & 1)) goto label_0x1c9bdc;
    r10 = DYMsg(r8, @selector(hasPrefix:), @"IESIM");
    if ((r10 & 1)) goto label_0x1c9bdc;
    r11 = DYMsg(r8, @selector(containsString:), @"Message");
    if (!r11) goto label_0x1c9be4;

label_0x1c9bdc: ;
    r12 = hook_or_fn_0x1c8104((*DYVal(v8))[0]);
    if ((0 + 1) < r5) goto label_0x1c9b98;
    r13 = DYMsg(r4, @selector(countByEnumeratingWithState:objects:count:), &local_0x80, (v29 - 0xe0), 16);
    if (r13) goto label_0x1c9b94;
    goto label_0x1c9d10;

label_0x1c9c04: ;
    r14 = DYMsg(objc_getClass("UICollectionView"), @selector(class));
    r15 = DYCallSDK(objc_opt_isKindOfClass, arg0, r14);
    if (!(r15 & 1)) goto label_0x1c9cb8;
    r16 = DYMsg(arg0, @selector(visibleCells));
    r17 = DYMsg(r16, @selector(countByEnumeratingWithState:objects:count:), &local_0x40, &local_0x140, 16);
    if (!r17) goto label_0x1c9d10;

label_0x1c9c48: ;
    if ((*DYVal(v8)) == @selector(iconOnlyMode)) goto label_0x1c9c58;
    r18 = DYCallSDK(objc_enumerationMutation, r16);

label_0x1c9c58: ;
    r19 = DYMsg(v8[0], @selector(class));
    r20 = DYCallSDK(NSStringFromClass, r19);
    r21 = DYMsg(r20, @selector(hasPrefix:), @"AWEIM");
    if ((r21 & 1)) goto label_0x1c9c90;
    r22 = DYMsg(r20, @selector(hasPrefix:), @"IESIM");
    if ((r22 & 1)) goto label_0x1c9c90;
    r23 = DYMsg(r20, @selector(containsString:), @"Message");
    if (!r23) goto label_0x1c9c98;

label_0x1c9c90: ;
    r24 = hook_or_fn_0x1c8104(v8[0]);
    if ((0 + 1) < r17) goto label_0x1c9c4c;
    r25 = DYMsg(r16, @selector(countByEnumeratingWithState:objects:count:), &local_0x40, &local_0x140, 16);
    if (r25) goto label_0x1c9c48;
    goto label_0x1c9d10;
    r26 = DYMsg(arg0, @selector(subviews));
    r27 = DYMsg(r26, @selector(countByEnumeratingWithState:objects:count:), &local_0x0, &local_0xc0, 16);
    if (!r27) goto label_0x1c9d10;

label_0x1c9cdc: ;
    if ((*DYVal(v8)) == (*DYVal(v8))) goto label_0x1c9cec;
    r28 = DYCallSDK(objc_enumerationMutation, r26);
    r29 = hook_or_fn_0x1c9b20((*DYVal(v8))[0], 0x786cc9);
    if ((0 + 1) < r27) goto label_0x1c9ce0;
    r30 = DYMsg(r26, @selector(countByEnumeratingWithState:objects:count:), &local_0x0, &local_0xc0, 16);
    if (r30) goto label_0x1c9cdc;
    if (stack_chk_guard != (*DYVal(v8))) goto label_0x1c9d2c;
    return arg0;

label_0x1c9d2c: ;

label_0x1c9ba8: ;
label_0x1c9be4: ;
label_0x1c9c4c: ;
label_0x1c9c98: ;
label_0x1c9cb8: ;
label_0x1c9ce0: ;
label_0x1c9cec: ;
label_0x1c9d10: ;
label_0x1c9d14: ;
    return (DYVal)DYVal();
}

// [0x1c9d30..0x1c9d78]
DYVal hook_or_fn_0x1c9d30(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1;
    if (!arg0[0x20][0x8][0x18]) goto label_0x1c9d68;
    return (arg0[0x20][0x8][0x18])(arg1, arg0[0x28], arg2, arg3);
    r1 = hook_or_fn_0x1c8104(arg3, arg0[0x28], arg2, arg3);
    return arg3;

label_0x1c9d68: ;
    return (DYVal)DYVal();
}

// [0x1c9d78..0x1c9dc0]
DYVal hook_or_fn_0x1c9d78(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1;
    if (!arg0[0x20][0x8][0x18]) goto label_0x1c9db0;
    return (arg0[0x20][0x8][0x18])(arg1, arg0[0x28], arg2, arg3);
    r1 = hook_or_fn_0x1c8104(arg3, arg0[0x28], arg2, arg3);
    return arg3;

label_0x1c9db0: ;
    return (DYVal)DYVal();
}

// [0x1c9dc0..0x1c9e34]
DYVal hook_or_fn_0x1c9dc0(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3;
    DYVal v0;
    if (!arg0) goto label_0x1c9e00;
    if (!g_data_0x88d728) goto label_0x1c9e08;
    r1 = DYCallSDK(NSSelectorFromString, @"content", arg1, arg2, arg3);
    r2 = (g_data_0x88d728)(arg0, r1, arg2, arg3);
    goto label_0x1c9e20;

label_0x1c9e00: ;
    goto label_0x1c9e24;

label_0x1c9e08: ;
    r3 = hook_or_fn_0x1c8fc8(arg0, @"content");

label_0x1c9e20: ;
    return v0;

label_0x1c9e24: ;
    return (DYVal)DYVal();
}

// [0x1c9e34..0x1c9e8c] // Refs: NSDictionary
DYVal hook_or_fn_0x1c9e34(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4;
    r1 = DYMsg(objc_getClass("NSDictionary"), @selector(class));
    r2 = DYCallSDK(objc_opt_isKindOfClass, arg0, r1, arg2, arg3);
    if (!(r2 & 1)) goto label_0x1c9e6c;
    r3 = DYMsg(arg0, @selector(count));
    if (!r3) goto label_0x1c9e74;
    r4 = hook_or_fn_0x1ca32c(arg0, r1, arg2, arg3);
    goto label_0x1c9e78;

label_0x1c9e6c: ;
    goto label_0x1c9e7c;

label_0x1c9e74: ;
    return 0;

label_0x1c9e78: ;
label_0x1c9e7c: ;
    return (DYVal)DYVal();
}

// [0x1c9e8c..0x1c9f6c] // Refs: NSMutableSet
DYVal hook_or_fn_0x1c9e8c(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11;
    DYVal local_0x0;
    DYVal v30;
    if (!arg0) goto label_0x1c9f5c;
    r1 = hook_or_fn_0x1c9e34(arg1, arg1, v30, arg3);
    if (!r1) goto label_0x1c9f5c;
    r2 = hook_or_fn_0x1c615c(r1, arg1, v30, arg3);
    r3 = DYMsg(arg1, @selector(copy));
    r4 = DYCallSDK(objc_setAssociatedObject, arg0, 0x5c2818, r3, 3);
    r5 = DYMsg(objc_getClass("NSMutableSet"), @selector(set));
    r6 = hook_or_fn_0x1c8db8(arg0, r5, r3, 3);
    r7 = hook_or_fn_0x1ca074(arg0, r5, r3, 3);
    r8 = DYMsg(r7, @selector(length));
    if (!r8) goto label_0x1c9f00;
    r9 = DYMsg(r5, @selector(addObject:), r7);
    r10 = DYMsg(r5, @selector(count));
    if (!r10) goto label_0x1c9f50;
    r11 = DYCallSDK(dispatch_sync, g_data_0x88d6f0, &local_0x0, r7, 3);
    return arg0;

label_0x1c9f00: ;
label_0x1c9f50: ;
label_0x1c9f5c: ;
    return (DYVal)DYVal();
}

// [0x1c9f6c..0x1ca060]
DYVal hook_or_fn_0x1c9f6c(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8;
    DYVal local_0x0, local_0x30;
    if (!arg0) goto label_0x1c9fac;
    r1 = DYCallSDK(objc_getAssociatedObject, arg0, 0x5c2819, arg2, arg3);
    r2 = DYMsg(r1, @selector(boolValue));
    if (!(r2 & 1)) goto label_0x1c9fb4;
    goto label_0x1ca04c;

label_0x1c9fac: ;
    goto label_0x1ca050;

label_0x1c9fb4: ;
    r3 = hook_or_fn_0x1ca074(arg0);
    r4 = DYMsg(r3, @selector(length));
    if (!r4) goto label_0x1ca038;
    r5 = DYMsg(r3, @selector(length));
    if (!r5) goto label_0x1ca040;
    r6 = hook_or_fn_0x1c615c(r5);
    r7 = DYCallSDK(dispatch_sync, g_data_0x88d6f0, &local_0x0);
    r8 = __Block_object_dispose(&local_0x30, 8);
    goto label_0x1ca044;

label_0x1ca038: ;
    goto label_0x1ca048;

label_0x1ca040: ;
    return arg0;

label_0x1ca044: ;
label_0x1ca048: ;
label_0x1ca04c: ;
label_0x1ca050: ;
    return (DYVal)DYVal();
}

// [0x1ca060..0x1ca074]
DYVal hook_or_fn_0x1ca060(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    return DYMsg(g_data_0x88d700, @selector(unionSet:), arg0[0x20]);
}

// [0x1ca074..0x1ca1c4] // Refs: NSString
DYVal hook_or_fn_0x1ca074(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12, r13;
    r1 = hook_or_fn_0x1c8fc8(arg0, @"serverMessageID", arg2, arg3);
    r2 = hook_or_fn_0x1c994c(r1, @"serverMessageID", arg2, arg3);
    r3 = DYMsg(r2, @selector(length));
    if (!r3) goto label_0x1ca0cc;
    r4 = DYMsg(r2, @selector(isEqualToString:), @"0");
    if (!(r4 & 1)) goto label_0x1ca124;

label_0x1ca0cc: ;
    r5 = hook_or_fn_0x1c8fc8(arg0, @"identifier");
    r6 = hook_or_fn_0x1c994c(r5, @"identifier");
    r7 = DYMsg(r6, @selector(length));
    if (!r7) goto label_0x1ca148;
    r8 = DYMsg(objc_getClass("NSString"), @selector(stringWithFormat:), @"i:%@");
    goto label_0x1ca1ac;
    r9 = DYMsg(objc_getClass("NSString"), @selector(stringWithFormat:), @"s:%@");
    goto label_0x1ca1b0;

label_0x1ca148: ;
    r10 = hook_or_fn_0x1c8fc8(arg0, @"messageID");
    r11 = hook_or_fn_0x1c994c(r10, @"messageID");
    r12 = DYMsg(r11, @selector(length));
    if (!r12) goto label_0x1ca1a0;
    r13 = DYMsg(objc_getClass("NSString"), @selector(stringWithFormat:), @"m:%@");
    goto label_0x1ca1a8;

label_0x1ca1a0: ;
    return @"";

label_0x1ca124: ;
label_0x1ca1a8: ;
label_0x1ca1ac: ;
label_0x1ca1b0: ;
    return (DYVal)DYVal();
}

// [0x1ca1c4..0x1ca1f4]
DYVal hook_or_fn_0x1ca1c4(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1;
    r1 = DYMsg(g_data_0x88d700, @selector(containsObject:), arg0[0x20]);
    *(arg0[0x28][0x8] + 0x18) = r1;
    return r1;
}

// [0x1ca1f4..0x1ca31c]
DYVal hook_or_fn_0x1ca1f4(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12;
    DYVal local_0x0, local_0x48;
    DYVal stack_chk_guard, v8;
    r1 = DYMsg(arg0[0x20], @selector(countByEnumeratingWithState:objects:count:), &local_0x0, &local_0x48, 16);
    if (!r1) goto label_0x1ca25c;

label_0x1ca224: ;
    if ((*DYVal(v8)) == (*stack_chk_guard)) goto label_0x1ca234;
    r2 = DYCallSDK(objc_enumerationMutation, arg0[0x20]);

label_0x1ca234: ;
    r3 = DYMsg(g_data_0x88d6f8, @selector(setObject:forKeyedSubscript:), arg0[0x28], v8[0]);
    if ((0 + 1) < r1) goto label_0x1ca228;
    r4 = DYMsg(arg0[0x20], @selector(countByEnumeratingWithState:objects:count:), &local_0x0, &local_0x48, 16);
    if (r4) goto label_0x1ca224;
    r5 = DYMsg(g_data_0x88d6f8, @selector(count));
    if (r5 < 0x3b7) goto label_0x1ca2dc;
    r6 = DYMsg(g_data_0x88d6f8, @selector(allKeys));
    r7 = DYMsg(r6, @selector(count));

label_0x1ca29c: ;
    if ((((r7 > 0x28a) ? DYVal(r7 ) : DYVal(650)) - 0x28a) == 0) goto label_0x1ca2d8;
    r8 = DYMsg(r6, @selector(objectAtIndexedSubscript:), 0);
    r9 = DYMsg(g_data_0x88d700, @selector(containsObject:), r8);
    if ((r9 & 1)) goto label_0x1ca2cc;
    r10 = DYMsg(g_data_0x88d6f8, @selector(removeObjectForKey:), r8);
    goto label_0x1ca29c;

label_0x1ca2dc: ;
    if ((g_data_0x88be19 & 1)) goto label_0x1ca308;
    g_data_0x88be19 = 1;
    r11 = DYCallSDK(dispatch_time, 0, 0x14dc9380);
    r12 = DYCallSDK(dispatch_after, r11, g_data_0x88d6f0, __global_block_0x1ca31c);
    if (stack_chk_guard != 0x88d000) goto label_0x1ca318;
    return r12;

label_0x1ca318: ;

label_0x1ca228: ;
label_0x1ca25c: ;
label_0x1ca2cc: ;
label_0x1ca2d8: ;
label_0x1ca308: ;
    return (DYVal)DYVal();
}

// [0x1ca31c..0x1ca32c] // GlobalBlock struct @ 0x740768
DYVal __global_block_invoke_0x1ca31c(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    g_data_0x88be19 = 0;
    return hook_or_fn_0x1c68a0(1, arg1, arg2, arg3);
}

// [0x1ca32c..0x1ca3d0] // Refs: NSDictionary, NSString
DYVal hook_or_fn_0x1ca32c(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9;
    if (!arg0) goto label_0x1ca3bc;
    r1 = DYMsg(objc_getClass("NSString"), @selector(class));
    r2 = DYCallSDK(objc_opt_isKindOfClass, arg0, r1, arg2, arg3);
    if (!(r2 & 1)) goto label_0x1ca36c;
    r3 = DYMsg(arg0, @selector(isEqualToString:), @"Recall Content Hided");
    goto label_0x1ca3c0;
    r4 = DYMsg(objc_getClass("NSDictionary"), @selector(class));
    r5 = DYCallSDK(objc_opt_isKindOfClass, arg0, r4, @"Recall Content Hided", arg3);
    if (!(r5 & 1)) goto label_0x1ca3bc;
    r6 = DYMsg(arg0, @selector(objectForKeyedSubscript:), @"text");
    r7 = DYMsg(r3[0xb88], @selector(class));
    r8 = DYCallSDK(objc_opt_isKindOfClass, r6, r7, @"text", arg3);
    if (!(r8 & 1)) goto label_0x1ca3b8;
    r9 = DYMsg(r6, @selector(isEqualToString:), @"Recall Content Hided");
    goto label_0x1ca3c0;

label_0x1ca3bc: ;
    return 0;

label_0x1ca36c: ;
label_0x1ca3b8: ;
label_0x1ca3c0: ;
    return (DYVal)DYVal();
}

// [0x1ca3d0..0x1ca4c4] // Refs: DAIConfig
DYVal hook_or_fn_0x1ca3d0(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12, r13, r14, r15;
    r1 = DYMsg(objc_getClass("DAIConfig"), @selector(shared));
    r2 = DYMsg(r1, @selector(recallGuardEnabled));
    if (!(r2 & 1)) goto label_0x1ca4a8;
    r3 = hook_or_fn_0x1c9dc0(arg0, arg1, arg2, arg3);
    r4 = hook_or_fn_0x1c9e34(r3, arg1, arg2, arg3);
    if (!r4) goto label_0x1ca42c;
    r5 = hook_or_fn_0x1c9e8c(arg0, r3, arg2, arg3);

label_0x1ca42c: ;
    if (!arg3) goto label_0x1ca438;
    r6 = (arg3)(arg0, arg1, arg2);

label_0x1ca438: ;
    r7 = hook_or_fn_0x1c9dc0(arg0);
    r8 = hook_or_fn_0x1ca4c4(arg0);
    r9 = hook_or_fn_0x1c9e34(r7);
    if (!r9) goto label_0x1ca464;
    r10 = hook_or_fn_0x1c9e8c(arg0, r7);

label_0x1ca464: ;
    if ((r8 & 1)) goto label_0x1ca474;
    r11 = hook_or_fn_0x1ca32c(r7);
    if (!r11) goto label_0x1ca49c;

label_0x1ca474: ;
    r12 = hook_or_fn_0x1ca55c(arg0);
    r13 = hook_or_fn_0x1c9e34(r12);
    if (!r13) goto label_0x1ca498;
    r14 = hook_or_fn_0x1ca6c0(arg0, r12);
    goto label_0x1ca4b4;

label_0x1ca4a8: ;
    if (!r7) goto label_0x1ca4b4;
    r15 = (r7)(arg0, r12, arg2);
    return arg0;

label_0x1ca498: ;
label_0x1ca49c: ;
label_0x1ca4b4: ;
    return (DYVal)DYVal();
}

// [0x1ca4c4..0x1ca55c]
DYVal hook_or_fn_0x1ca4c4(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5;
    if (!arg0) goto label_0x1ca504;
    if (!g_data_0x88d738) goto label_0x1ca50c;
    r1 = DYCallSDK(NSSelectorFromString, @"recalled", arg1, arg2, arg3);
    r2 = (g_data_0x88d738)(arg0, r1, arg2, arg3);
    goto label_0x1ca54c;

label_0x1ca504: ;
    goto label_0x1ca54c;

label_0x1ca50c: ;
    r3 = hook_or_fn_0x1c8fc8(arg0, @"recalled");
    r4 = DYCallSDK(objc_opt_respondsToSelector, r3, @selector(boolValue));
    if (!(r4 & 1)) goto label_0x1ca544;
    r5 = DYMsg(r3, @selector(boolValue));
    goto label_0x1ca548;

label_0x1ca544: ;
    return 0;

label_0x1ca548: ;
label_0x1ca54c: ;
    return (DYVal)DYVal();
}

// [0x1ca55c..0x1ca6c0] // Refs: NSMutableSet
DYVal hook_or_fn_0x1ca55c(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12, r13, r14;
    DYVal local_0x0, local_0x30;
    if (!arg0) goto label_0x1ca5a8;
    r1 = DYCallSDK(objc_getAssociatedObject, arg0, 0x5c2818, arg2, arg3);
    r2 = hook_or_fn_0x1c9e34(r1, 0x5c2818, arg2, arg3);
    if (!r2) goto label_0x1ca5b0;
    goto label_0x1ca698;

label_0x1ca5a8: ;
    goto label_0x1ca69c;
    r3 = DYMsg(objc_getClass("NSMutableSet"), @selector(set));
    r4 = hook_or_fn_0x1c8db8(arg0, r3);
    r5 = hook_or_fn_0x1ca074(arg0, r3);
    r6 = DYMsg(r5, @selector(length));
    if (!r6) goto label_0x1ca5e4;
    r7 = DYMsg(r3, @selector(addObject:), r5);
    r8 = DYMsg(r3, @selector(count));
    if (!r8) goto label_0x1ca674;
    r9 = hook_or_fn_0x1c615c(r8, r3, r5);
    r10 = DYCallSDK(dispatch_sync, g_data_0x88d6f0, &local_0x0, r5);
    r11 = hook_or_fn_0x1c9e34(g_data_0x1cb8ac, &local_0x0, r5);
    if (!r11) goto label_0x1ca67c;
    goto label_0x1ca680;

label_0x1ca674: ;
    goto label_0x1ca690;

label_0x1ca67c: ;
    r12 = __Block_object_dispose(&local_0x30, 8);
    return 0;
    r13 = __Block_object_dispose(&local_0x30, 8);
    r14 = __Unwind_Resume(0, 8);

label_0x1ca5b0: ;
label_0x1ca5e4: ;
label_0x1ca680: ;
label_0x1ca690: ;
label_0x1ca698: ;
label_0x1ca69c: ;
    return (DYVal)DYVal();
}

// [0x1ca6c0..0x1caf10] // Refs: DAIConfig, NSDate, NSDateFormatter, NSDictionary
DYVal hook_or_fn_0x1ca6c0(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12, r13, r14, r15, r16;
    DYVal r17, r18, r19, r20, r21, r22, r23, r24, r25, r26, r27, r28, r29, r30, r31, r32;
    DYVal r33, r34, r35, r36, r37, r38, r39, r40, r41, r42, r43, r44, r45, r46, r47, r48;
    DYVal r49, r50, r51, r52, r53, r54, r55, r56, r57, r58, r59, r60, r61, r62, r63, r64;
    DYVal r65, r66, r67, r68, r69, r70, r71, r72, r73, r74, r75, r76, r77;
    DYVal local_0x20, local_0x90, local_0xd0;
    DYVal stack_chk_guard, v30, v8, w1;
    if (!arg0) goto label_0x1caed0;
    r1 = hook_or_fn_0x1caf10(arg0, arg1, v30, arg3);
    if ((r1 & 1)) goto label_0x1caed0;
    r2 = hook_or_fn_0x1c615c(r1, arg1, v30, arg3);
    r3 = DYCallSDK(objc_setAssociatedObject, arg0, 0x5c2819, kCFBooleanTrue, 1);
    r4 = DYMsg(objc_getClass("NSMutableSet"), @selector(set));
    r5 = hook_or_fn_0x1c8db8(arg0, r4, kCFBooleanTrue, 1);
    r6 = hook_or_fn_0x1ca074(arg0, r4, kCFBooleanTrue, 1);
    r7 = DYMsg(r6, @selector(length));
    if (r7) goto label_0x1ca750;
    r8 = DYMsg(objc_getClass("NSString"), @selector(stringWithFormat:), @"ptr:%p");
    r9 = hook_or_fn_0x1c672c(r8, r4, @"ptr:%p", 1);
    r10 = DYMsg(objc_getClass("NSString"), @selector(stringWithFormat:), @"ptr:%p");
    r11 = DYMsg(r4, @selector(addObject:), r10);
    r12 = hook_or_fn_0x1c9e34(arg1, r4, r10, 1);
    if (!r12) goto label_0x1ca794;
    goto label_0x1ca7a8;

label_0x1ca794: ;
    r13 = hook_or_fn_0x1ca55c(arg0);
    r14 = hook_or_fn_0x1c9e34(r13);
    if (!r14) goto label_0x1ca7c8;
    r15 = DYMsg(r13, @selector(copy));
    r16 = DYCallSDK(objc_setAssociatedObject, arg0, 0x5c2818, r15, 3);
    r17 = DYMsg(objc_getClass("NSDictionary"), @selector(class));
    r18 = DYCallSDK(objc_opt_isKindOfClass, r13, r17, r15, 3);
    if (!(r18 & 1)) goto label_0x1cac64;
    r19 = DYMsg(r13, @selector(objectForKeyedSubscript:), @"text");
    r20 = hook_or_fn_0x1c994c(r19, r17, @"text", 3);
    r21 = DYMsg(r20, @selector(length));
    if (!r21) goto label_0x1ca820;
    r22 = DYMsg(r20, @selector(isEqualToString:), @"Recall Content Hided");
    if (!(r22 & 1)) goto label_0x1ca938;
    r23 = DYMsg(@[@"title", @"item_title", @"desc", @"content_title", @"aweType_desc", @"display_name", @"hint"], @selector(countByEnumeratingWithState:objects:count:), &local_0x90, &local_0xd0, 16);
    if (!r23) goto label_0x1ca8b0;

label_0x1ca84c: ;

label_0x1ca850: ;
    if ((*DYVal(v8)) == @selector(iconOnlyMode)) goto label_0x1ca860;
    r24 = DYCallSDK(objc_enumerationMutation, @[@"title", @"item_title", @"desc", @"content_title", @"aweType_desc", @"display_name", @"hint"]);

label_0x1ca860: ;
    r25 = DYMsg(r13, @selector(objectForKeyedSubscript:), v8[0]);
    r26 = hook_or_fn_0x1c994c(r25, v8[0]);
    r27 = DYMsg(r26, @selector(length));
    if (r27) goto label_0x1ca914;
    if ((0 + 1) < r23) goto label_0x1ca850;
    r28 = DYMsg(@[@"title", @"item_title", @"desc", @"content_title", @"aweType_desc", @"display_name", @"hint"], @selector(countByEnumeratingWithState:objects:count:), &local_0x90, &local_0xd0, 16);
    if (r28) goto label_0x1ca84c;

label_0x1ca8b0: ;
    r29 = DYMsg(r13, @selector(objectForKeyedSubscript:), @"display_name");
    if (r29) goto label_0x1ca904;
    r30 = DYMsg(r13, @selector(objectForKeyedSubscript:), @"animate_url");
    if (r30) goto label_0x1ca904;
    r31 = DYMsg(r13, @selector(objectForKeyedSubscript:), @"static_url");
    if (!r31) goto label_0x1ca948;

label_0x1ca904: ;

label_0x1ca908: ;
    goto label_0x1ca940;

label_0x1ca914: ;
    r32 = DYMsg(objc_getClass("NSString"), @selector(stringWithFormat:), @"[卡片/分享] %@");
    goto label_0x1ca940;
    goto label_0x1cac6c;

label_0x1ca948: ;
    r33 = DYMsg(r13, @selector(objectForKeyedSubscript:), @"sticker_id");
    if (!((r33 == 0) & 1)) goto label_0x1ca908;
    r34 = DYMsg(r13, @selector(objectForKeyedSubscript:), @"resource_url");
    if (r34) goto label_0x1ca9c4;
    r35 = DYMsg(r13, @selector(objectForKeyedSubscript:), @"md5");
    if (r35) goto label_0x1ca9c4;
    r36 = DYMsg(r13, @selector(objectForKeyedSubscript:), @"origin_url");
    if (!r36) goto label_0x1ca9d4;

label_0x1ca9c4: ;

label_0x1ca9c8: ;
    goto label_0x1ca940;

label_0x1ca9d4: ;
    r37 = DYMsg(r13, @selector(objectForKeyedSubscript:), @"image_url");
    if (!((r37 == 0) & 1)) goto label_0x1ca9c8;
    r38 = DYMsg(r13, @selector(objectForKeyedSubscript:), @"video_id");
    if (r38) goto label_0x1caa50;
    r39 = DYMsg(r13, @selector(objectForKeyedSubscript:), @"cover_url");
    if (r39) goto label_0x1caa50;
    r40 = DYMsg(r13, @selector(objectForKeyedSubscript:), @"aweme_id");
    if (!r40) goto label_0x1caaf4;

label_0x1caa50: ;

label_0x1caa54: ;
    r41 = DYMsg(r13, @selector(objectForKeyedSubscript:), @"aweme_id");
    if (r41) goto label_0x1caa90;
    r42 = DYMsg(r13, @selector(objectForKeyedSubscript:), @"itemId");

label_0x1caa90: ;
    r43 = hook_or_fn_0x1c994c(r42);
    if (!(r41 == 0)) goto label_0x1caab4;
    r44 = DYMsg(r43, @selector(length));
    if (!r44) goto label_0x1caae4;
    r45 = DYMsg(objc_getClass("NSString"), @selector(stringWithFormat:), @"[分享视频 #%@]");
    goto label_0x1caaec;

label_0x1caae4: ;
    goto label_0x1ca940;

label_0x1caaf4: ;
    r46 = DYMsg(r13, @selector(objectForKeyedSubscript:), @"itemId");
    if (!((r46 == 0) & 1)) goto label_0x1caa54;
    r47 = DYMsg(r13, @selector(objectForKeyedSubscript:), @"duration");
    if (r47) goto label_0x1cab54;
    r48 = DYMsg(r13, @selector(objectForKeyedSubscript:), @"skey");
    if (!r48) goto label_0x1cab64;

label_0x1cab54: ;

label_0x1cab58: ;
    goto label_0x1ca940;

label_0x1cab64: ;
    r49 = DYMsg(r13, @selector(objectForKeyedSubscript:), @"voice_url");
    if (!((r49 == 0) & 1)) goto label_0x1cab58;
    r50 = DYMsg(objc_getClass("NSJSONSerialization"), @selector(isValidJSONObject:), r13);
    if (!r50) goto label_0x1cac60;
    r51 = DYMsg(objc_getClass("NSJSONSerialization"), @selector(dataWithJSONObject:options:error:), r13, 0, 0);
    r52 = DYMsg(r51, @selector(length));
    if (!r52) goto label_0x1cac30;
    r53 = DYMsg(DYMsg(objc_getClass("NSString"), @selector(alloc)), @selector(initWithData:encoding:), r51, 4);
    r54 = DYMsg(r53, @selector(length));
    if (r54 < 0x8d) goto label_0x1cac14;
    r55 = DYMsg(r53, @selector(substringToIndex:), 140);
    r56 = DYMsg(r55, @selector(stringByAppendingString:), @"…");

label_0x1cac14: ;
    goto label_0x1cac30;

label_0x1cac30: ;
    if (((r52 == 0) & 1)) goto label_0x1cac64;
    goto label_0x1cac6c;
    goto label_0x1cac50;
    goto label_0x1cac50;
    if (w1 != 1) goto label_0x1caf0c;
    r57 = DYCallSDK(objc_begin_catch, r20);
    r58 = DYCallSDK(objc_end_catch, r57);

label_0x1cac64: ;
    r59 = hook_or_fn_0x1c8fc8(arg0, @"sender");
    r60 = hook_or_fn_0x1c994c(r59, @"sender");
    r61 = hook_or_fn_0x1c8fc8(arg0, @"belongingConversationIdentifier");
    if (r61) goto label_0x1cacdc;
    r62 = hook_or_fn_0x1c8fc8(arg0, @"conversationID");

label_0x1cacdc: ;
    r63 = hook_or_fn_0x1c994c(r62);
    if (!(r61 == 0)) goto label_0x1cad00;
    r64 = DYMsg(DYMsg(objc_getClass("NSDateFormatter"), @selector(alloc)), @selector(init));
    r65 = DYMsg(r64, @selector(setDateFormat:), @"MM-dd HH:mm:ss");
    r66 = DYMsg(objc_getClass("NSDate"), @selector(date));
    r67 = DYMsg(r64, @selector(stringFromDate:), r66);
    r68 = hook_or_fn_0x1c9e34(r13, r66);
    r69 = DYMsg(r4, @selector(allObjects));
    r70 = DYCallSDK(dispatch_sync, g_data_0x88d6f0, &local_0x20, r66);
    if (&local_0x90[0x18] != 1) goto label_0x1cae64;
    r71 = DYMsg(objc_getClass("DAIConfig"), @selector(shared));
    r72 = DYMsg(r71, @selector(recallShowToast));
    if (!r72) goto label_0x1cae60;
    r73 = DYCallSDK(dispatch_async, dispatch_main_q, &local_0xd0, r66);

label_0x1cae64: ;
    r74 = hook_or_fn_0x1c9a58();
    r75 = __Block_object_dispose(&local_0x90, 8);
    if (stack_chk_guard != v8) goto label_0x1caef4;
    return v30;

label_0x1caef4: ;
    goto label_0x1caefc;

label_0x1caefc: ;
    r76 = __Block_object_dispose(&local_0x90, 8);
    goto label_0x1caf0c;
    r77 = __Unwind_Resume(r76, 8);

label_0x1ca750: ;
label_0x1ca7a8: ;
label_0x1ca7c8: ;
label_0x1ca820: ;
label_0x1ca938: ;
label_0x1ca940: ;
label_0x1caab4: ;
label_0x1caaec: ;
label_0x1cac50: ;
label_0x1cac60: ;
label_0x1cac6c: ;
label_0x1cad00: ;
label_0x1cae60: ;
label_0x1caed0: ;
label_0x1caf0c: ;
    return (DYVal)DYVal();
}

// [0x1caf10..0x1cb1d0]
DYVal hook_or_fn_0x1caf10(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12, r13, r14, r15, r16;
    DYVal r17, r18, r19, r20, r21, r22, r23, r24, r25, r26;
    DYVal local_0x30, local_0x70, local_0xb0;
    DYVal stack_chk_guard, v10, v2, v29, v8;
    if (!arg0) goto label_0x1cb16c;
    r1 = hook_or_fn_0x1c8fc8(arg0, @"isSelf", arg2, arg3);
    r2 = DYCallSDK(objc_opt_respondsToSelector, r1, @selector(boolValue), arg2, arg3);
    if (!(r2 & 1)) goto label_0x1caf70;
    r3 = DYMsg(r1, @selector(boolValue));
    if (!(r3 & 1)) goto label_0x1caf70;
    goto label_0x1cb1a8;

label_0x1caf70: ;
    r4 = hook_or_fn_0x1c8fc8(arg0, @"sender");
    r5 = hook_or_fn_0x1c994c(r4, @"sender");
    r6 = DYMsg(r5, @selector(length));
    if (!r6) goto label_0x1cb194;
    r7 = DYMsg(@[@"AWEUserService", @"DYUserServiceImp", @"AWEAccountManager"], @selector(countByEnumeratingWithState:objects:count:), &local_0x70, (v29 - 0xe0), 16);
    if (!r7) goto label_0x1cb160;

label_0x1cafe0: ;
    if ((*DYVal(v8)) == (*DYVal(r7))) goto label_0x1cb004;
    r8 = DYCallSDK(objc_enumerationMutation, @[@"AWEUserService", @"DYUserServiceImp", @"AWEAccountManager"]);

label_0x1cb004: ;
    if (!DYCallSDK(NSClassFromString, v8[v10])) goto label_0x1cb138;
    r9 = DYMsg(@[@"sharedService", @"sharedInstance", @"defaultService", @"sharedManager"], @selector(countByEnumeratingWithState:objects:count:), &local_0x30, &local_0xb0, 16);
    if (!r9) goto label_0x1cb138;

label_0x1cb034: ;
    if ((*DYVal(v8)) == (*DYVal(v8))) goto label_0x1cb044;
    r10 = DYCallSDK(objc_enumerationMutation, @[@"sharedService", @"sharedInstance", @"defaultService", @"sharedManager"]);

label_0x1cb044: ;
    r11 = DYCallSDK(NSSelectorFromString, v8[0]);
    r12 = DYCallSDK(objc_opt_respondsToSelector, DYCallSDK(NSClassFromString, v8[v10]), r11);
    if (!(r12 & 1)) goto label_0x1cb108;
    r13 = DYMsg(DYCallSDK(NSClassFromString, v8[v10]), r11, v2);
    if (!r13) goto label_0x1cb108;
    r14 = hook_or_fn_0x1c8fc8(r13, @"currentLoginUser");
    if (!r14) goto label_0x1cb0a0;
    goto label_0x1cb0bc;

label_0x1cb0a0: ;
    r15 = hook_or_fn_0x1c8fc8(r13, @"currentUser");
    r16 = hook_or_fn_0x1c8fc8(r15, @"userID");
    r17 = hook_or_fn_0x1c994c(r16, @"userID");
    r18 = DYMsg(r17, @selector(length));
    if (!r18) goto label_0x1cb0fc;
    r19 = DYMsg(r17, @selector(isEqualToString:), @"0");
    if (!r19) goto label_0x1cb174;
    if ((0 + 1) < r9) goto label_0x1cb038;
    goto label_0x1cb128;
    if (@"userID" != 1) goto label_0x1cb1cc;
    r20 = DYCallSDK(objc_begin_catch, r13, @"userID", @"0");
    r21 = DYCallSDK(objc_end_catch, r20, @"userID", @"0");
    goto label_0x1cb108;
    r22 = DYMsg(@[@"sharedService", @"sharedInstance", @"defaultService", @"sharedManager"], @selector(countByEnumeratingWithState:objects:count:), &local_0x30, &local_0xb0, 16);
    if (r22) goto label_0x1cb034;

label_0x1cb138: ;
    if ((v10 + 1) < v8) goto label_0x1cafe4;
    r23 = DYMsg(@[@"AWEUserService", @"DYUserServiceImp", @"AWEAccountManager"], @selector(countByEnumeratingWithState:objects:count:), &local_0x70, (v29 - 0xe0), 16);
    if (r23) goto label_0x1cafe0;

label_0x1cb160: ;
    goto label_0x1cb17c;

label_0x1cb16c: ;
    goto label_0x1cb1ac;
    r24 = DYMsg(@"", @selector(length));
    if (!r24) goto label_0x1cb19c;
    r25 = DYMsg(r5, @selector(isEqualToString:), @"");
    goto label_0x1cb1a0;

label_0x1cb194: ;
    goto label_0x1cb1a4;

label_0x1cb19c: ;
    if (stack_chk_guard != v8) goto label_0x1cb1c8;
    return 0;

label_0x1cb1c8: ;

label_0x1cb1cc: ;
    r26 = __Unwind_Resume();

label_0x1cafe4: ;
label_0x1cb038: ;
label_0x1cb0bc: ;
label_0x1cb0fc: ;
label_0x1cb108: ;
label_0x1cb128: ;
label_0x1cb174: ;
label_0x1cb17c: ;
label_0x1cb1a0: ;
label_0x1cb1a4: ;
label_0x1cb1a8: ;
label_0x1cb1ac: ;
    return (DYVal)DYVal();
}

// [0x1cb1d0..0x1cb794] // Keys: dai_v45_recall_archive_list, dai_v45_recall_content_cache | Refs: NSArray, NSDictionary, NSMutableArray, NSMutableDictionary
DYVal hook_or_fn_0x1cb1d0(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12, r13, r14, r15, r16;
    DYVal r17, r18, r19, r20, r21, r22, r23, r24, r25, r26, r27, r28, r29, r30, r31, r32;
    DYVal r33, r34, r35, r36, r37, r38, r39, r40, r41, r42, r43, r44, r45, r46, r47, r48;
    DYVal r49, r50, r51, r52, r53, r54, r55, r56, r57, r58, r59, r60, r61, r62, r63, r64;
    DYVal local_0x10, local_0x100, local_0x130, local_0x1b0, local_0x50, local_0x90, local_0xd0;
    DYVal stack_chk_guard, v0, v2, v29, v3, v8, v9, w8;
    r1 = DYMsg(arg0[0x20], @selector(countByEnumeratingWithState:objects:count:), &local_0x90, (v29 - 0xe0), 16);
    if (!r1) goto label_0x1cb254;

label_0x1cb210: ;
    if ((*DYVal(v8)) == (*stack_chk_guard)) goto label_0x1cb220;
    r2 = DYCallSDK(objc_enumerationMutation, arg0[0x20]);
    r3 = DYMsg(g_data_0x88d710, @selector(containsObject:), (*DYVal(v8))[0]);
    if ((r3 & 1)) goto label_0x1cb25c;
    r4 = DYMsg(g_data_0x88d700, @selector(containsObject:), (*DYVal(v8))[0]);
    if ((r4 & 1)) goto label_0x1cb25c;
    if ((0 + 1) < r1) goto label_0x1cb214;
    r5 = DYMsg(arg0[0x20], @selector(countByEnumeratingWithState:objects:count:), &local_0x90, (v29 - 0xe0), 16);
    if (r5) goto label_0x1cb210;

label_0x1cb254: ;
    goto label_0x1cb260;
    r6 = DYMsg(arg0[0x20], @selector(countByEnumeratingWithState:objects:count:), &local_0x50, &local_0x1b0, 16);
    if (!r6) goto label_0x1cb2cc;

label_0x1cb288: ;
    if ((*DYVal(v8)) == (*1)) goto label_0x1cb298;
    r7 = DYCallSDK(objc_enumerationMutation, arg0[0x20]);

label_0x1cb298: ;
    r8 = DYMsg(g_data_0x88d700, @selector(addObject:), v8[0]);
    r9 = DYMsg(g_data_0x88d710, @selector(addObject:), v8[0]);
    if ((0 + 1) < r6) goto label_0x1cb28c;
    r10 = DYMsg(arg0[0x20], @selector(countByEnumeratingWithState:objects:count:), &local_0x50, &local_0x1b0, 16);
    if (r10) goto label_0x1cb288;
    r11 = DYMsg(objc_getClass("NSString"), @selector(class));
    r12 = DYCallSDK(objc_opt_isKindOfClass, arg0[0x28], r11, &local_0x50, &local_0x1b0);
    if (!(r12 & 1)) goto label_0x1cb300;
    r13 = DYMsg(arg0[0x28], @selector(length));
    if (!r13) goto label_0x1cb300;
    r14 = DYMsg(arg0[0x28], @selector(hasPrefix:), @"[");
    if ((r14 & 1)) goto label_0x1cb300;
    r15 = DYMsg(g_data_0x88d708, @selector(addObject:), arg0[0x28]);

label_0x1cb300: ;
    if (arg0[0x68] != 1) goto label_0x1cb31c;
    r16 = DYMsg(g_data_0x88d6f8, @selector(setObject:forKeyedSubscript:), v2, v3);
    r17 = DYMsg(objc_getClass("NSUserDefaults"), @selector(standardUserDefaults));
    r18 = DYMsg(r17, @selector(arrayForKey:), @"dai_v45_recall_archive_list");
    r19 = DYMsg(r18, @selector(mutableCopy));
    if (!r19) goto label_0x1cb358;
    goto label_0x1cb36c;
    r20 = DYMsg(objc_getClass("NSMutableArray"), @selector(array));
    r21 = DYMsg(r20, @selector(count));
    if (0 >= r21) goto label_0x1cb5e8;
    r22 = DYMsg(r20, @selector(objectAtIndexedSubscript:), 0);
    r23 = DYMsg(objc_getClass("NSDictionary"), @selector(class));
    r24 = DYCallSDK(objc_opt_isKindOfClass, r22, r23, 0);
    if (!(r24 & 1)) goto label_0x1cb47c;
    r25 = DYMsg(r22, @selector(objectForKeyedSubscript:), @"msgKey");
    r26 = DYMsg(r25, @selector(isEqualToString:), arg0[0x30]);
    if ((r26 & 1)) goto label_0x1cb490;
    r27 = DYMsg(r22, @selector(objectForKeyedSubscript:), @"allIds");
    r28 = DYMsg(objc_getClass("NSArray"), @selector(class));
    r29 = DYCallSDK(objc_opt_isKindOfClass, r27, r28, @"allIds");
    if (!(r29 & 1)) goto label_0x1cb47c;
    r30 = DYMsg(r22, @selector(objectForKeyedSubscript:), @"allIds");
    r31 = DYMsg(r30, @selector(countByEnumeratingWithState:objects:count:), &local_0x10, &local_0x130, 16);
    if (!r31) goto label_0x1cb470;

label_0x1cb428: ;
    if ((*DYVal(v8)) == @selector(iconOnlyMode)) goto label_0x1cb43c;
    r32 = DYCallSDK(objc_enumerationMutation, r30);

label_0x1cb43c: ;
    r33 = DYMsg(arg0[0x40], @selector(containsObject:), v8[0]);
    if (r33) goto label_0x1cb488;
    if ((0 + 1) < r31) goto label_0x1cb430;
    r34 = DYMsg(r30, @selector(countByEnumeratingWithState:objects:count:), &local_0x10, &local_0x130, 16);
    if (r34) goto label_0x1cb428;
    goto label_0x1cb384;
    r35 = DYMsg(r22, @selector(mutableCopy));
    r36 = DYMsg(r22, @selector(objectForKeyedSubscript:), @"summary");
    r37 = DYMsg(r36, @selector(hasPrefix:), @"[");
    if (!r37) goto label_0x1cb4dc;
    r38 = DYMsg(arg0[0x28], @selector(hasPrefix:), @"[");
    if ((r38 & 1)) goto label_0x1cb4e0;
    r39 = DYMsg(r35, @selector(setObject:forKeyedSubscript:), arg0[0x28], @"summary");
    goto label_0x1cb4e0;
    r40 = DYMsg(objc_getClass("NSMutableSet"), @selector(setWithArray:), arg0[0x20]);
    r41 = DYMsg(r22, @selector(objectForKeyedSubscript:), @"allIds");
    r42 = DYMsg(g_data_0x787b30, @selector(class));
    r43 = DYCallSDK(objc_opt_isKindOfClass, r41, r42, @"allIds", @"summary");
    if (!(r43 & 1)) goto label_0x1cb53c;
    r44 = DYMsg(r22, @selector(objectForKeyedSubscript:), @"allIds");
    r45 = DYMsg(r40, @selector(addObjectsFromArray:), r44);

label_0x1cb53c: ;
    r46 = DYMsg(r40, @selector(allObjects));
    r47 = DYMsg(r35, @selector(setObject:forKeyedSubscript:), r46, @"allIds");
    r48 = DYMsg(r20, @selector(setObject:atIndexedSubscript:), r35, (0 + 1));

label_0x1cb580: ;
    r49 = DYMsg(r17, @selector(setObject:forKey:), r20, @"dai_v45_recall_archive_list");
    if (!(v9 & 1)) goto label_0x1cb5a4;
    if (arg0[0x68]) goto label_0x1cb5b8;
    goto label_0x1cb6e4;

label_0x1cb5a4: ;
    if (!w8) goto label_0x1cb6e4;
    *(arg0[0x60][0x8] + 0x18) = 1;
    if (!(arg0[0x68] & 1)) goto label_0x1cb6e4;

label_0x1cb5b8: ;
    r50 = DYMsg(r17, @selector(dictionaryForKey:), @"dai_v45_recall_content_cache");
    r51 = DYMsg(r50, @selector(mutableCopy));
    if (!r51) goto label_0x1cb654;
    goto label_0x1cb668;

label_0x1cb5e8: ;
    if (arg0[0x68] != 1) goto label_0x1cb700;
    r52 = DYMsg(v0, @selector(length));
    if (!r52) goto label_0x1cb710;
    goto label_0x1cb718;
    r53 = DYMsg(objc_getClass("NSMutableDictionary"), @selector(dictionary));
    r54 = hook_or_fn_0x1c69f8(arg0[0x38]);
    r55 = DYMsg(r53, @selector(setObject:forKeyedSubscript:), r54, arg0[0x30]);
    r56 = DYMsg(r53, @selector(count));
    if (r56 < 61) goto label_0x1cb6d0;
    r57 = DYMsg(r53, @selector(allKeys));
    r58 = DYMsg(r57, @selector(firstObject));
    if (!r58) goto label_0x1cb6d0;
    r59 = DYMsg(r53, @selector(removeObjectForKey:), r58);
    goto label_0x1cb68c;

label_0x1cb6d0: ;
    r60 = DYMsg(r17, @selector(setObject:forKey:), r53, @"dai_v45_recall_content_cache");
    if (stack_chk_guard != v8) goto label_0x1cb790;
    return r17;

label_0x1cb700: ;
    goto label_0x1cb580;

label_0x1cb710: ;

label_0x1cb718: ;
    r61 = DYMsg(r51[0xc18], @selector(dictionaryWithObjects:forKeys:count:), &local_0x100, &local_0xd0, 6);
    r62 = DYMsg(r20, @selector(insertObject:atIndex:), r61, 0);
    r63 = DYMsg(r20, @selector(count));
    if (r63 < 0x65) goto label_0x1cb57c;
    r64 = DYMsg(r20, @selector(removeLastObject));
    goto label_0x1cb778;

label_0x1cb790: ;

label_0x1cb214: ;
label_0x1cb220: ;
label_0x1cb25c: ;
label_0x1cb260: ;
label_0x1cb28c: ;
label_0x1cb2cc: ;
label_0x1cb31c: ;
label_0x1cb358: ;
label_0x1cb36c: ;
label_0x1cb384: ;
label_0x1cb430: ;
label_0x1cb470: ;
label_0x1cb47c: ;
label_0x1cb488: ;
label_0x1cb490: ;
label_0x1cb4dc: ;
label_0x1cb4e0: ;
label_0x1cb57c: ;
label_0x1cb654: ;
label_0x1cb668: ;
label_0x1cb68c: ;
label_0x1cb6e4: ;
label_0x1cb778: ;
    return (DYVal)DYVal();
}

// [0x1cb794..0x1cb87c] // Refs: DAIVideoExtractor, DKPromptContent
DYVal hook_or_fn_0x1cb794(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10;
    r1 = DYMsg(((arg0[0x20] == 0) ? DYVal(@"[消息]" ) : DYVal(arg0[0x20])), @selector(length));
    if (r1 < 37) goto label_0x1cb7fc;
    r2 = DYMsg(((arg0[0x20] == 0) ? DYVal(@"[消息]" ) : DYVal(arg0[0x20])), @selector(substringToIndex:), 36);
    r3 = DYMsg(r2, @selector(stringByAppendingString:), @"…");

label_0x1cb7fc: ;
    r4 = DYMsg(objc_getClass("DAIVideoExtractor"), @selector(activeKeyWindow));
    r5 = DYMsg(r4, @selector(windowScene));
    r6 = DYMsg(objc_getClass("DKPromptContent"), @selector(new));
    r7 = DYMsg(r6, @selector(setTone:), 1);
    r8 = DYMsg(r6, @selector(setTitle:), @"已拦截对方撤回");
    r9 = DYMsg(r6, @selector(setSubtitle:), r3);
    r10 = hook_or_fn_0x02e570(r6, r5, @"dyins.recall");
    return r3;
}

// [0x1cb87c..0x1cb880]
DYVal hook_or_fn_0x1cb87c(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    *(arg0 + 0x28) = arg1[0x28];
    *(arg1 + 0x28) = 0;
    return arg0;
}

// [0x1cb880..0x1cb884]
DYVal hook_or_fn_0x1cb880(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    return arg0[0x28];
}

// [0x1cb884..0x1cb920]
DYVal hook_or_fn_0x1cb884(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5;
    DYVal local_0x0, local_0x48;
    DYVal stack_chk_guard, v8;
    r1 = DYMsg(arg0[0x20], @selector(countByEnumeratingWithState:objects:count:), &local_0x0, &local_0x48, 16);
    if (!r1) goto label_0x1cb908;

label_0x1cb8b4: ;
    if ((*DYVal(v8)) == (*stack_chk_guard)) goto label_0x1cb8c4;
    r2 = DYCallSDK(objc_enumerationMutation, arg0[0x20]);
    r3 = DYMsg(g_data_0x88d6f8, @selector(objectForKeyedSubscript:), (*DYVal(v8))[0]);
    r4 = hook_or_fn_0x1c9e34(r3, (*DYVal(v8))[0]);
    if (r4) goto label_0x1cb8fc;
    if ((0 + 1) < r1) goto label_0x1cb8b8;
    r5 = DYMsg(arg0[0x20], @selector(countByEnumeratingWithState:objects:count:), &local_0x0, &local_0x48, 16);
    if (r5) goto label_0x1cb8b4;
    goto label_0x1cb908;
    *(arg0[0x28][0x8] + 0x28) = r3;
    if (stack_chk_guard != arg0[0x28][0x8]) goto label_0x1cb91c;
    return arg0[0x20];

label_0x1cb91c: ;

label_0x1cb8b8: ;
label_0x1cb8c4: ;
label_0x1cb8fc: ;
label_0x1cb908: ;
    return (DYVal)DYVal();
}

// [0x1cb920..0x1cbb0c] // Refs: NSValue
DYVal hook_or_fn_0x1cb920(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12, r13, r14, r15, r16;
    DYVal r17, r18, r19, r20, r21, r22, r23, r24;
    DYVal local_0xc;
    DYVal v0, v4, v5;
    if (!v4) goto label_0x1cba48;
    if (!arg0) goto label_0x1cba48;
    if (!arg1) goto label_0x1cba48;
    if (!v5) goto label_0x1cba48;
    if (g_data_0x88d788 != -1) goto label_0x1cbaf4;

label_0x1cb970: ;
    if (!arg2) goto label_0x1cb980;
    r1 = DYCallSDK(object_getClass, arg0);
    if (!r1) goto label_0x1cba44;
    r2 = DYCallSDK(class_copyMethodList, r1, &local_0xc);

label_0x1cb990: ;
    if (0 >= 0) goto label_0x1cb9c4;
    r3 = DYCallSDK(method_getName, r2[0]);
    if (r3 != arg1) goto label_0x1cb990;
    r4 = DYCallSDK(free, r2);
    if (!arg2) goto label_0x1cb9cc;
    r5 = DYCallSDK(class_getClassMethod, arg0, arg1);
    goto label_0x1cb9d0;
    r6 = DYCallSDK(free, r2, arg1);
    goto label_0x1cba44;

label_0x1cb9cc: ;
    r7 = DYCallSDK(class_getInstanceMethod);

label_0x1cb9d0: ;
    if (!v0) goto label_0x1cba44;
    r8 = DYCallSDK(strlen, v4);
    r9 = DYCallSDK(method_getNumberOfArguments, v0);
    if (r9 != (r8 + 2)) goto label_0x1cba44;
    r10 = DYCallSDK(method_copyReturnType, v0);
    r11 = hook_or_fn_0x1cbb0c(r10, arg3);
    r12 = DYCallSDK(free, r10, arg3);
    if (!r11) goto label_0x1cba44;

label_0x1cba14: ;
    if (!r8) goto label_0x1cba54;
    r13 = DYCallSDK(method_copyArgumentType, v0, 2);
    r14 = hook_or_fn_0x1cbb0c(r13, 2);
    r15 = DYCallSDK(free, r13, 2);
    if ((r14 & 1)) goto label_0x1cba14;

label_0x1cba44: ;

label_0x1cba48: ;
    return 0;
    r16 = hook_or_fn_0x1cbc3c(arg0, arg1, arg2);
    r17 = DYCallSDK(os_unfair_lock_lock, 0x88bfac, arg1, arg2);
    r18 = DYMsg(g_data_0x88d780, @selector(objectForKeyedSubscript:), r16);
    if (!r18) goto label_0x1cba9c;
    r19 = DYMsg(r18, @selector(pointerValue));
    goto label_0x1cbae4;
    r20 = DYCallSDK(method_getImplementation, v0, arg1, r16);
    if (!r20) goto label_0x1cbae4;
    if (r20 == v5) goto label_0x1cbae4;
    r21 = DYMsg(objc_getClass("NSValue"), @selector(valueWithPointer:), r20);
    r22 = DYMsg(g_data_0x88d780, @selector(setObject:forKeyedSubscript:), r21, r16);
    DYCallSDK(method_setImplementation, v0, v5, r21, r16);
    r23 = DYCallSDK(os_unfair_lock_unlock, 0x88bfac, v5, r21, r16);
    goto label_0x1cba48;

label_0x1cbaf4: ;
    r24 = DYCallSDK(dispatch_once, 0x88d788, __global_block_0x1cbcb4);
    goto label_0x1cb970;

label_0x1cb980: ;
label_0x1cb9c4: ;
label_0x1cba54: ;
label_0x1cba9c: ;
label_0x1cbae4: ;
    return (DYVal)DYVal();
}

// [0x1cbb0c..0x1cbc3c]
DYVal hook_or_fn_0x1cbb0c(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1;
    DYVal v0, w1, w8;
    if (!arg0) goto label_0x1cbb9c;

label_0x1cbb24: ;
    if (((*DYVal(v0)) - 0x4e) == 36) goto label_0x1cbb48;
    goto label_0x1cbb24;

label_0x1cbb48: ;
    if (!w8) goto label_0x1cbc34;
    if (w1 == 64) goto label_0x1cbbd4;
    if (w1 == 0x42) goto label_0x1cbc1c;
    if (w1 == 0x50) goto label_0x1cbbf8;
    if (w1 == 0x52) goto label_0x1cbba4;
    if (w1 == 0x64) goto label_0x1cbbcc;
    if (w1 == 0x66) goto label_0x1cbbec;
    if (w1 == 0x70) goto label_0x1cbbe4;
    if (w1 == 0x71) goto label_0x1cbbb8;
    if (w1 != 0x76) goto label_0x1cbc14;
    goto label_0x1cbbf0;

label_0x1cbb9c: ;
    goto label_0x1cbc38;

label_0x1cbba4: ;
    if (w8 != 0x7b) goto label_0x1cbc14;
    goto label_0x1cbc08;

label_0x1cbbb8: ;
    goto label_0x1cbc2c;

label_0x1cbbcc: ;
    goto label_0x1cbbf0;

label_0x1cbbd4: ;
    goto label_0x1cbbf0;

label_0x1cbbe4: ;
    goto label_0x1cbbf0;

label_0x1cbbec: ;

label_0x1cbbf0: ;
    goto label_0x1cbc34;

label_0x1cbbf8: ;
    if (w8 != 0x7b) goto label_0x1cbc14;

label_0x1cbc08: ;
    r1 = DYCallSDK(strstr);
    goto label_0x1cbc34;

label_0x1cbc14: ;
    goto label_0x1cbc34;

label_0x1cbc1c: ;

label_0x1cbc2c: ;

label_0x1cbc34: ;
    return v0;

label_0x1cbc38: ;
    return (DYVal)DYVal();
}

// [0x1cbc3c..0x1cbcb4] // Refs: NSString
DYVal hook_or_fn_0x1cbc3c(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3;
    r1 = DYCallSDK(NSStringFromClass, arg0, arg1, arg2, arg3);
    r2 = DYCallSDK(NSStringFromSelector, arg1, arg1, arg2, arg3);
    r3 = DYMsg(objc_getClass("NSString"), @selector(stringWithFormat:), @"%@|%@|%d");
    return r3;
}

// [0x1cbcb4..0x1cbce8] // GlobalBlock struct @ 0x740868 | Refs: NSMutableDictionary
DYVal __global_block_invoke_0x1cbcb4(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1;
    r1 = DYMsg(objc_getClass("NSMutableDictionary"), @selector(dictionary));
    g_data_0x88d780 = r1;
    return g_data_0x88d780;
}

// [0x1cbce8..0x1cbd80]
DYVal hook_or_fn_0x1cbce8(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6;
    if (!arg0) goto label_0x1cbd74;
    if (!arg1) goto label_0x1cbd74;
    if (!g_data_0x88d780) goto label_0x1cbd74;
    r1 = DYCallSDK(os_unfair_lock_lock, 0x88bfac, arg1, arg2, arg3);
    if (!arg0) goto label_0x1cbd5c;

label_0x1cbd20: ;
    r2 = hook_or_fn_0x1cbc3c(arg0, arg1, 0);
    r3 = DYMsg(g_data_0x88d780, @selector(objectForKeyedSubscript:), r2);
    if (r3) goto label_0x1cbd64;
    r4 = DYCallSDK(class_getSuperclass, arg0, arg1, r2);
    if (r4) goto label_0x1cbd20;

label_0x1cbd5c: ;
    goto label_0x1cbd70;

label_0x1cbd64: ;
    r5 = DYMsg(r3, @selector(pointerValue));
    r6 = DYCallSDK(os_unfair_lock_unlock, 0x88bfac);

label_0x1cbd74: ;
    return r5;

label_0x1cbd70: ;
    return (DYVal)DYVal();
}

#pragma mark - @implementation DAITheme

@implementation DAITheme

// [0x1cbd80..0x1cbd9c]
+ (id)canvasBg {
    return hook_or_fn_0x1d2604(0xf4f4f6, 0);
}

// [0x1cbd9c..0x1cbdb8]
+ (id)cardBg {
    return hook_or_fn_0x1d2604(16777215, 0x141416);
}

// [0x1cbdb8..0x1cbdd8]
+ (id)cardHighlightBg {
    return hook_or_fn_0x1d2604(0xececef, 0x1f1f23);
}

// [0x1cbdd8..0x1cbdec]
+ (id)cardBorder {
    return hook_or_fn_0x1d2604(0, 16777215);
}

// [0x1cbdec..0x1cbe00]
+ (id)separatorColor {
    return hook_or_fn_0x1d2604(0, 16777215);
}

// [0x1cbe00..0x1cbe04]
+ (id)amberAccent {
    return hook_or_fn_0x1d2604(0x111113, 0xf5f5f7);
}

// [0x1cbe04..0x1cbe18]
+ (id)amberSoftBg {
    return hook_or_fn_0x1d2604(0, 16777215);
}

// [0x1cbe18..0x1cbe1c]
+ (id)amberLightText {
    return hook_or_fn_0x1d2604(0x111113, 0xf5f5f7);
}

// [0x1cbe1c..0x1cbe20]
+ (id)primaryText {
    return hook_or_fn_0x1d2604(0x111113, 0xf5f5f7);
}

// [0x1cbe20..0x1cbe40]
+ (id)secondaryText {
    return hook_or_fn_0x1d2604(0x6e6e73, 0x8e8e93);
}

// [0x1cbe40..0x1cbe60]
+ (id)emeraldAccent {
    return hook_or_fn_0x1d2604(0x16a34a, 0x30d158);
}

// [0x1cbe60..0x1cbe80]
+ (id)coralDanger {
    return hook_or_fn_0x1d2604(0xe11d48, 0xff453a);
}

// [0x1cbe80..0x1cbe84]
+ (id)monoAccentBg {
    return hook_or_fn_0x1d2604(0x111113, 0xf5f5f7);
}

// [0x1cbe84..0x1cbea0]
+ (id)monoAccentFg {
    return hook_or_fn_0x1d2604(16777215, 0x111113);
}

// [0x1cbea0..0x1cbeb4]
+ (id)monoSoftBg {
    return hook_or_fn_0x1d2604(0, 16777215);
}

// [0x1cbeb4..0x1cbed0]
+ (id)toastBg {
    return hook_or_fn_0x1d2604(16777215, 0x1a1a1e);
}

// [0x1cbed0..0x1cc088]
+ (void)applyAmberStyleToViewController:(id)applyAmberStyleToViewController {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12, r13, r14, r15, r16;
    DYVal r17, r18, r19, r20, r21;
    DYVal local_0x18, local_0x8;
    DYVal stack_chk_guard, v3;
    if (!applyAmberStyleToViewController) goto label_0x1cc074;
    r1 = DYMsg(self, @selector(canvasBg));
    r2 = DYMsg(applyAmberStyleToViewController, @selector(view));
    r3 = DYMsg(r2, @selector(setBackgroundColor:), r1);
    r4 = DYMsg(applyAmberStyleToViewController, @selector(navigationController));
    if (!r4) goto label_0x1cc070;
    r5 = DYMsg(DYMsg(objc_getClass("UINavigationBarAppearance"), @selector(alloc)), @selector(init));
    r6 = DYMsg(r5, @selector(configureWithDefaultBackground));
    r7 = hook_or_fn_0x1d2604(0xf4f4f6, 0, r1);
    r8 = DYMsg(r5, @selector(setBackgroundColor:), r7);
    r9 = DYMsg(objc_getClass("UIColor"), @selector(clearColor));
    r10 = DYMsg(r5, @selector(setShadowColor:), r9);
    r11 = DYMsg(self, @selector(primaryText));
    r12 = DYMsg(objc_getClass("UIFont"), @selector(systemFontOfSize:weight:), r9, v3);
    r13 = DYMsg(objc_getClass("NSDictionary"), @selector(dictionaryWithObjects:forKeys:count:), &local_0x18, &local_0x8, 2);
    r14 = DYMsg(r5, @selector(setTitleTextAttributes:), r13);
    r15 = DYMsg(r4, @selector(navigationBar));
    r16 = DYMsg(r15, @selector(setStandardAppearance:), r5);
    r17 = DYMsg(r4, @selector(navigationBar));
    r18 = DYMsg(r17, @selector(setScrollEdgeAppearance:), r5);
    r19 = DYMsg(self, @selector(primaryText));
    r20 = DYMsg(r4, @selector(navigationBar));
    r21 = DYMsg(r20, @selector(setTintColor:), r19);
    if (stack_chk_guard != stack_chk_guard) goto label_0x1cc084;
    return;

label_0x1cc084: ;

label_0x1cc070: ;
label_0x1cc074: ;
    return;
}

// [0x1cc088..0x1cc100]
+ (void)applyAmberStyleToTableView:(id)applyAmberStyleToTableView {
    DYVal r1, r2, r3, r4, r5, r6;
    if (!applyAmberStyleToTableView) goto label_0x1cc0fc;
    r1 = DYMsg(self, @selector(canvasBg));
    r2 = DYMsg(applyAmberStyleToTableView, @selector(setBackgroundColor:), r1);
    r3 = DYMsg(self, @selector(separatorColor));
    r4 = DYMsg(applyAmberStyleToTableView, @selector(setSeparatorColor:), r3);
    r5 = DYMsg(self, @selector(amberAccent));
    r6 = DYMsg(applyAmberStyleToTableView, @selector(setTintColor:), r5);
    return;

label_0x1cc0fc: ;
    return;
}

// [0x1cc100..0x1cc1dc]
+ (void)styleCell:(id)styleCell {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12, r13, r14;
    if (!styleCell) goto label_0x1cc1d8;
    r1 = DYMsg(self, @selector(cardBg));
    r2 = DYMsg(styleCell, @selector(setBackgroundColor:), r1);
    r3 = DYMsg(self, @selector(primaryText));
    r4 = DYMsg(styleCell, @selector(textLabel));
    r5 = DYMsg(r4, @selector(setTextColor:), r3);
    r6 = DYMsg(self, @selector(secondaryText));
    r7 = DYMsg(styleCell, @selector(detailTextLabel));
    r8 = DYMsg(r7, @selector(setTextColor:), r6);
    r9 = DYMsg(self, @selector(amberAccent));
    r10 = DYMsg(styleCell, @selector(setTintColor:), r9);
    r11 = DYMsg(DYMsg(objc_getClass("UIView"), @selector(alloc)), @selector(init));
    r12 = DYMsg(self, @selector(cardHighlightBg));
    r13 = DYMsg(r11, @selector(setBackgroundColor:), r12);
    r14 = DYMsg(styleCell, @selector(setSelectedBackgroundView:), r11);
    return;

label_0x1cc1d8: ;
    return;
}

// [0x1cc1dc..0x1cc254]
+ (id)amberSwitchOn:(BOOL)amberSwitchOn target:(id)target action:(SEL)action {
    DYVal r1, r2, r3, r4, r5;
    r1 = DYMsg(DYMsg(objc_getClass("UISwitch"), @selector(alloc)), @selector(init));
    r2 = DYMsg(r1, @selector(setOn:), amberSwitchOn);
    r3 = hook_or_fn_0x1d2604(0x111113, 0x2c2c2e, amberSwitchOn, target);
    r4 = DYMsg(r1, @selector(setOnTintColor:), r3);
    r5 = DYMsg(r1, @selector(addTarget:action:forControlEvents:), target, action, 0x1000);
    return r1;
}

// [0x1cc254..0x1cc314]
+ (id)amberSymbol:(id)amberSymbol tint:(id)tint {
    DYVal r1, r2, r3, r4;
    r1 = DYMsg(objc_getClass("UIImageSymbolConfiguration"), @selector(configurationWithPointSize:weight:), 5, tint);
    r2 = DYMsg(objc_getClass("UIImage"), @selector(systemImageNamed:withConfiguration:), amberSymbol, r1);
    if (!r2) goto label_0x1cc2c8;
    if (!tint) goto label_0x1cc2d0;
    goto label_0x1cc2e4;

label_0x1cc2c8: ;
    goto label_0x1cc2fc;

label_0x1cc2d0: ;
    r3 = DYMsg(0, @selector(primaryText));
    r4 = DYMsg(r2, @selector(imageWithTintColor:renderingMode:), r3, 1);
    return r4;

label_0x1cc2e4: ;
label_0x1cc2fc: ;
    return (id)DYVal();
}

// [0x1cc314..0x1cc478]
+ (id)makeTopBarPillButtonWithTitle:(id)title target:(id)target action:(SEL)action {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12, r13, r14, r15, r16;
    DYVal r17, r18, r19, r20, r21;
    r1 = DYMsg(objc_getClass("UIButton"), @selector(buttonWithType:), 1);
    r2 = DYMsg(r1, @selector(setTitle:forState:), title, 0);
    r3 = DYMsg(self, @selector(primaryText));
    r4 = DYMsg(r1, @selector(setTitleColor:forState:), r3, 0);
    r5 = DYMsg(objc_getClass("UIFont"), @selector(systemFontOfSize:weight:), r3, 0);
    r6 = DYMsg(r1, @selector(titleLabel));
    r7 = DYMsg(r6, @selector(setFont:), r5);
    r8 = DYMsg(self, @selector(cardBg));
    r9 = DYMsg(r1, @selector(setBackgroundColor:), r8);
    r10 = DYMsg(r1, @selector(layer));
    r11 = DYMsg(r10, @selector(setCornerRadius:), 15);
    r12 = DYMsg(r1, @selector(layer));
    r13 = DYMsg(r12, @selector(setCornerCurve:), DYVal(kCACornerCurveContinuous));
    r14 = DYMsg(r1, @selector(layer));
    r15 = DYMsg(r14, @selector(setBorderWidth:), 0.7);
    r16 = DYMsg(self, @selector(cardBorder));
    r17 = DYMsg(r16, @selector(CGColor));
    r18 = DYMsg(r1, @selector(layer));
    r19 = DYMsg(r18, @selector(setBorderColor:), r17);
    r20 = DYMsg(r1, @selector(setContentEdgeInsets:), r17);
    r21 = DYMsg(r1, @selector(addTarget:action:forControlEvents:), target, action, 64);
    return r1;
}

// [0x1cc478..0x1ccc40]
+ (id)buildDYinsTopBarForViewController:(id)buildDYinsTopBarForViewController title:(id)title rightButtons:(id)rightButtons {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12, r13, r14, r15, r16;
    DYVal r17, r18, r19, r20, r21, r22, r23, r24, r25, r26, r27, r28, r29, r30, r31, r32;
    DYVal r33, r34, r35, r36, r37, r38, r39, r40, r41, r42, r43, r44, r45, r46, r47, r48;
    DYVal r49, r50, r51, r52, r53, r54, r55, r56, r57, r58, r59, r60, r61, r62, r63, r64;
    DYVal r65, r66, r67, r68, r69, r70, r71, r72, r73, r74, r75, r76, r77, r78, r79, r80;
    DYVal r81, r82, r83, r84, r85, r86, r87, r88, r89;
    DYVal local_0x140, local_0x188, local_0x1b0, local_0x1b8;
    DYVal stack_chk_guard, v29, v8;
    r1 = DYMsg(DYMsg(objc_getClass("UIView"), @selector(alloc)), @selector(init));
    r2 = DYMsg(r1, @selector(setTranslatesAutoresizingMaskIntoConstraints:), 0);
    r3 = DYMsg(objc_getClass("UIColor"), @selector(clearColor));
    r4 = DYMsg(r1, @selector(setBackgroundColor:), r3);
    r5 = DYMsg(r1, @selector(setClipsToBounds:), 0);
    r6 = DYMsg(DYMsg(objc_getClass("TKKSFeatherMistView"), @selector(alloc)), @selector(initWithBottom:), 0);
    r7 = DYMsg(r6, @selector(setTranslatesAutoresizingMaskIntoConstraints:), 0);
    r8 = DYMsg(r6, @selector(setUserInteractionEnabled:), 0);
    r9 = DYMsg(r1, @selector(addSubview:), r6);
    r10 = DYMsg(objc_getClass("UIButton"), @selector(buttonWithType:), 1);
    r11 = DYMsg(r10, @selector(setTranslatesAutoresizingMaskIntoConstraints:), 0);
    r12 = DYMsg(objc_getClass("UIImageSymbolConfiguration"), @selector(configurationWithPointSize:weight:), 6, title);
    r13 = DYMsg(objc_getClass("UIImage"), @selector(systemImageNamed:withConfiguration:), @"chevron.left", r12);
    r14 = DYMsg(r13, @selector(imageWithRenderingMode:), 2);
    r15 = DYMsg(r10, @selector(setImage:forState:), r14, 0);
    r16 = DYMsg(self, @selector(primaryText));
    r17 = DYMsg(r10, @selector(setTintColor:), r16);
    r18 = DYMsg(self, @selector(cardBg));
    r19 = DYMsg(r10, @selector(setBackgroundColor:), r18);
    r20 = DYMsg(r10, @selector(layer));
    r21 = DYMsg(r20, @selector(setCornerRadius:), 18);
    r22 = DYMsg(r10, @selector(layer));
    r23 = DYMsg(r22, @selector(setBorderWidth:), 0.5);
    r24 = DYMsg(self, @selector(cardBorder));
    r25 = DYMsg(r24, @selector(CGColor));
    r26 = DYMsg(r10, @selector(layer));
    r27 = DYMsg(r26, @selector(setBorderColor:), r25);
    *&local_0x1b0 = /* weak */ buildDYinsTopBarForViewController;
    r28 = DYMsg(objc_getClass("UIAction"), @selector(actionWithHandler:), &local_0x188);
    r29 = DYMsg(r10, @selector(addAction:forControlEvents:), r28, 64);
    r30 = DYMsg(r1, @selector(addSubview:), r10);
    r31 = DYMsg(DYMsg(objc_getClass("UILabel"), @selector(alloc)), @selector(init));
    r32 = DYMsg(r31, @selector(setTranslatesAutoresizingMaskIntoConstraints:), 0);
    r33 = DYMsg(r31, @selector(setText:), ((title == 0) ? DYVal(@"" ) : DYVal(title)));
    r34 = DYMsg(objc_getClass("UIFont"), @selector(systemFontOfSize:weight:), ((title == 0) ? DYVal(@"" ) : DYVal(title)), 64);
    r35 = DYMsg(r31, @selector(setFont:), r34);
    r36 = DYMsg(self, @selector(primaryText));
    r37 = DYMsg(r31, @selector(setTextColor:), r36);
    r38 = DYMsg(r31, @selector(setTextAlignment:), 1);
    r39 = DYMsg(r38, @selector(addSubview:), 1);
    r40 = DYMsg(DYMsg(objc_getClass("UIStackView"), @selector(alloc)), @selector(init));
    r41 = DYMsg(r40, @selector(setTranslatesAutoresizingMaskIntoConstraints:), 0);
    r42 = DYMsg(r40, @selector(setAxis:), 0);
    r43 = DYMsg(r40, @selector(setSpacing:), 0);
    r44 = DYMsg(r40, @selector(setAlignment:), 3);
    r45 = DYMsg(rightButtons, @selector(countByEnumeratingWithState:objects:count:), &local_0x140, (v29 - 0xe0), 16);
    if (!r45) goto label_0x1cc79c;

label_0x1cc760: ;

label_0x1cc764: ;
    if ((*DYVal(v8)) == @selector(iconOnlyMode)) goto label_0x1cc774;
    r46 = DYCallSDK(objc_enumerationMutation, rightButtons);

label_0x1cc774: ;
    r47 = DYMsg(r40, @selector(addArrangedSubview:), v8[0]);
    if ((0 + 1) < r45) goto label_0x1cc764;
    r48 = DYMsg(rightButtons, @selector(countByEnumeratingWithState:objects:count:), &local_0x140, (v29 - 0xe0), 16);
    if (r48) goto label_0x1cc760;
    r49 = DYMsg(r1, @selector(addSubview:), r40);
    r50 = DYMsg(r6, @selector(topAnchor));
    r51 = DYMsg(r1, @selector(topAnchor));
    r52 = DYMsg(r51, @selector(constraintEqualToAnchor:), r40);
    r53 = DYMsg(r6, @selector(leadingAnchor));
    r54 = DYMsg(r1, @selector(leadingAnchor));
    r55 = DYMsg(r54, @selector(constraintEqualToAnchor:), r40);
    r56 = DYMsg(r6, @selector(trailingAnchor));
    r57 = DYMsg(r1, @selector(trailingAnchor));
    r58 = DYMsg(r57, @selector(constraintEqualToAnchor:), r40);
    r59 = DYMsg(r6, @selector(bottomAnchor));
    r60 = DYMsg(r1, @selector(bottomAnchor));
    r61 = DYMsg(r60, @selector(constraintEqualToAnchor:constant:), r40, (v29 - 0xe0));
    r62 = DYMsg(r10, @selector(leadingAnchor));
    r63 = DYMsg(r1, @selector(leadingAnchor));
    r64 = DYMsg(r63, @selector(constraintEqualToAnchor:constant:), r40, (v29 - 0xe0));
    r65 = DYMsg(r10, @selector(bottomAnchor));
    r66 = DYMsg(r1, @selector(bottomAnchor));
    r67 = DYMsg(r66, @selector(constraintEqualToAnchor:constant:), r40, (v29 - 0xe0));
    r68 = DYMsg(r10, @selector(widthAnchor));
    r69 = DYMsg(r68, @selector(constraintEqualToConstant:), r40);
    r70 = DYMsg(r10, @selector(heightAnchor));
    r71 = DYMsg(r70, @selector(constraintEqualToConstant:), r40);
    r72 = DYMsg(r31, @selector(centerYAnchor));
    r73 = DYMsg(r10, @selector(centerYAnchor));
    r74 = DYMsg(r73, @selector(constraintEqualToAnchor:), r40);
    r75 = DYMsg(r31, @selector(centerXAnchor));
    r76 = DYMsg(r1, @selector(centerXAnchor));
    r77 = DYMsg(r76, @selector(constraintEqualToAnchor:), r40);
    r78 = DYMsg(r31, @selector(leadingAnchor));
    r79 = DYMsg(r10, @selector(trailingAnchor));
    r80 = DYMsg(r79, @selector(constraintGreaterThanOrEqualToAnchor:constant:), r40, (v29 - 0xe0));
    r81 = DYMsg(r40, @selector(trailingAnchor));
    r82 = DYMsg(r1, @selector(trailingAnchor));
    r83 = DYMsg(r81, @selector(constraintEqualToAnchor:constant:), r82, (v29 - 0xe0));
    r84 = DYMsg(r40, @selector(centerYAnchor));
    r85 = DYMsg(r10, @selector(centerYAnchor));
    r86 = DYMsg(r84, @selector(constraintEqualToAnchor:), r85);
    r87 = DYMsg(objc_getClass("NSArray"), @selector(arrayWithObjects:count:), &local_0x1b8, 13);
    r88 = DYMsg(objc_getClass("NSLayoutConstraint"), @selector(activateConstraints:), r87);
    if (stack_chk_guard != &local_0x188) goto label_0x1ccc08;
    return r1;

label_0x1ccc08: ;
    goto label_0x1ccc24;
    goto label_0x1ccc24;
    goto label_0x1ccc24;
    goto label_0x1ccc24;
    goto label_0x1ccc24;
    goto label_0x1ccc24;

label_0x1ccc24: ;
    goto label_0x1ccc3c;
    r89 = __Unwind_Resume(&local_0x1b0);

label_0x1cc79c: ;
label_0x1ccc3c: ;
    return (id)DYVal();
}

// [0x1ccc40..0x1ccdd8]
+ (id)makeCheckBadgeSelected:(BOOL)makeCheckBadgeSelected {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12, r13, r14, r15, r16;
    DYVal r17, r18, r19, r20, r21, r22, r23, r24;
    DYVal v3;
    r1 = DYMsg(DYMsg(objc_getClass("UIView"), @selector(alloc)), @selector(initWithFrame:), CGRectMake(0.0, 0.0, 22, 22));
    r2 = DYMsg(r1, @selector(layer));
    r3 = DYMsg(r2, @selector(setCornerRadius:), 11);
    r4 = DYMsg(r1, @selector(setUserInteractionEnabled:), 0);
    if (!makeCheckBadgeSelected) goto label_0x1ccd44;
    r5 = DYMsg(self, @selector(monoAccentBg));
    r6 = DYMsg(r1, @selector(setBackgroundColor:), r5);
    r7 = DYMsg(objc_getClass("UIImageSymbolConfiguration"), @selector(configurationWithPointSize:weight:), 7, v3);
    r8 = DYMsg(DYMsg(objc_getClass("UIImageView"), @selector(alloc)), @selector(initWithFrame:), CGRectMake(4, 4, 14, 14));
    r9 = DYMsg(objc_getClass("UIImage"), @selector(systemImageNamed:withConfiguration:), @"checkmark", r7);
    r10 = DYMsg(r9, @selector(imageWithRenderingMode:), 2);
    r11 = DYMsg(r8, @selector(setImage:), r10);
    r12 = DYMsg(self, @selector(monoAccentFg));
    r13 = DYMsg(r8, @selector(setTintColor:), r12);
    r14 = DYMsg(r8, @selector(setContentMode:), 1);
    r15 = DYMsg(r1, @selector(addSubview:), r8);
    goto label_0x1ccdc4;
    r16 = DYMsg(objc_getClass("UIColor"), @selector(clearColor));
    r17 = DYMsg(r1, @selector(setBackgroundColor:), r16);
    r18 = DYMsg(r1, @selector(layer));
    r19 = DYMsg(r18, @selector(setBorderWidth:), 1.5);
    r20 = DYMsg(r12, @selector(secondaryText));
    r21 = DYMsg(r20, @selector(colorWithAlphaComponent:), r16);
    r22 = DYMsg(r21, @selector(CGColor));
    r23 = DYMsg(r1, @selector(layer));
    r24 = DYMsg(r23, @selector(setBorderColor:), r22);
    return r1;

label_0x1ccd44: ;
label_0x1ccdc4: ;
    return (id)DYVal();
}

// [0x1ccdd8..0x1cd194]
+ (id)buildComplianceNoticeBannerWithWidth:(double)width title:(id)title message:(id)message {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12, r13, r14, r15, r16;
    DYVal r17, r18, r19, r20, r21, r22, r23, r24, r25, r26, r27, r28, r29, r30, r31, r32;
    DYVal r33, r34, r35, r36, r37, r38, r39, r40, r41, r42, r43, r44, r45, r46, r47, r48;
    DYVal local_0x20, local_0x8;
    DYVal stack_chk_guard, v2;
    double d11 = 0.0, d2 = 0.0, d8 = 0.0, d9 = 0.0;
    if (d9 > 120) goto label_0x1cce30;
    r1 = DYMsg(objc_getClass("UIScreen"), @selector(mainScreen));
    r2 = DYMsg(r1, @selector(bounds));

label_0x1cce30: ;
    r3 = DYMsg(DYMsg(objc_getClass("NSMutableParagraphStyle"), @selector(alloc)), @selector(init));
    r4 = DYMsg(r3, @selector(setLineSpacing:), v2);
    r5 = DYMsg(objc_getClass("UIFont"), @selector(systemFontOfSize:), 12);
    r6 = DYMsg(self, @selector(secondaryText));
    r7 = DYMsg(objc_getClass("NSDictionary"), @selector(dictionaryWithObjects:forKeys:count:), &local_0x20, &local_0x8, 3);
    r8 = DYMsg(DYMsg(objc_getClass("NSAttributedString"), @selector(alloc)), @selector(initWithString:attributes:), ((title == 0) ? DYVal(@"" ) : DYVal(title)), r7);
    r9 = DYMsg(r8, @selector(boundingRectWithSize:options:context:), 3, 0, 3);
    r10 = DYMsg(DYMsg(objc_getClass("UIView"), @selector(alloc)), @selector(initWithFrame:), CGRectMake(0.0, 0.0, d2, ((d11 + 46) + 16)));
    r11 = DYMsg(objc_getClass("UIColor"), @selector(clearColor));
    r12 = DYMsg(r10, @selector(setBackgroundColor:), r11);
    r13 = DYMsg(r10, @selector(setAutoresizingMask:), 2);
    r14 = DYMsg(DYMsg(objc_getClass("UIView"), @selector(alloc)), @selector(initWithFrame:), CGRectMake(16, 10, d2, ((d11 + 46) + 16)));
    r15 = DYMsg(r14, @selector(setAutoresizingMask:), 2);
    r16 = DYMsg(self, @selector(cardBg));
    r17 = DYMsg(r14, @selector(setBackgroundColor:), r16);
    r18 = DYMsg(r14, @selector(layer));
    r19 = DYMsg(r18, @selector(setCornerRadius:), 16);
    r20 = DYMsg(r14, @selector(layer));
    r21 = DYMsg(r20, @selector(setCornerCurve:), DYVal(kCACornerCurveContinuous));
    r22 = DYMsg(r14, @selector(layer));
    r23 = DYMsg(r22, @selector(setBorderWidth:), 1);
    r24 = DYMsg(self, @selector(coralDanger));
    r25 = DYMsg(r24, @selector(colorWithAlphaComponent:), DYVal(kCACornerCurveContinuous));
    r26 = DYMsg(r25, @selector(CGColor));
    r27 = DYMsg(r14, @selector(layer));
    r28 = DYMsg(r27, @selector(setBorderColor:), r26);
    r29 = DYMsg(r10, @selector(addSubview:), r14);
    r30 = DYMsg(DYMsg(objc_getClass("UIImageView"), @selector(alloc)), @selector(initWithFrame:), CGRectMake(14, 13, 16, 16));
    r31 = DYMsg(self, @selector(coralDanger));
    r32 = DYMsg(self, @selector(amberSymbol:tint:), @"exclamationmark.shield.fill", r31);
    r33 = DYMsg(r30, @selector(setImage:), r32);
    r34 = DYMsg(r30, @selector(setContentMode:), 1);
    r35 = DYMsg(r14, @selector(addSubview:), r30);
    r36 = DYMsg(DYMsg(objc_getClass("UILabel"), @selector(alloc)), @selector(initWithFrame:), CGRectMake(36, 12, (d8 + -50), 18));
    r37 = DYMsg(r36, @selector(setAutoresizingMask:), 2);
    r38 = DYMsg(r36, @selector(setText:), ((width == 0) ? DYVal(@"合规与免责提示" ) : DYVal(width)));
    r39 = DYMsg(objc_getClass("UIFont"), @selector(systemFontOfSize:weight:), ((width == 0) ? DYVal(@"合规与免责提示" ) : DYVal(width)), r31);
    r40 = DYMsg(r36, @selector(setFont:), r39);
    r41 = DYMsg(self, @selector(coralDanger));
    r42 = DYMsg(r36, @selector(setTextColor:), r41);
    r43 = DYMsg(r14, @selector(addSubview:), r36);
    r44 = DYMsg(DYMsg(objc_getClass("UILabel"), @selector(alloc)), @selector(initWithFrame:), CGRectMake(14, 35, (d8 + -28), (d11 + 4)));
    r45 = DYMsg(r44, @selector(setAutoresizingMask:), 2);
    r46 = DYMsg(r44, @selector(setNumberOfLines:), 0);
    r47 = DYMsg(r44, @selector(setAttributedText:), r8);
    r48 = DYMsg(r14, @selector(addSubview:), r44);
    if (stack_chk_guard != stack_chk_guard) goto label_0x1cd190;
    return r10;

label_0x1cd190: ;
    return (id)DYVal();
}

// [0x1cd194..0x1cf020]
+ (void)presentSheetFromViewController:(id)presentSheetFromViewController title:(id)title subtitle:(id)subtitle clauses:(id)clauses checkboxText:(id)checkboxText countdownSeconds:(NSInteger)countdownSeconds confirmButtonTitle:(id)confirmButtonTitle cancelButtonTitle:(id)cancelButtonTitle welcomeStyle:(BOOL)welcomeStyle onAccepted:(id /* block */)onAccepted onCancelled:(id /* block */)onCancelled {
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
    DYVal r161, r162, r163, r164, r165, r166, r167, r168, r169, r170, r171, r172, r173, r174, r175, r176;
    DYVal r177, r178, r179, r180, r181, r182, r183, r184, r185, r186, r187, r188, r189, r190, r191, r192;
    DYVal r193, r194, r195, r196, r197, r198, r199, r200, r201, r202, r203, r204, r205, r206, r207, r208;
    DYVal r209, r210, r211, r212, r213, r214, r215, r216, r217, r218, r219, r220, r221, r222, r223, r224;
    DYVal r225, r226, r227, r228, r229, r230, r231, r232, r233, r234, r235, r236, r237, r238, r239, r240;
    DYVal r241, r242, r243, r244, r245, r246, r247, r248, r249, r250, r251, r252, r253, r254, r255, r256;
    DYVal r257, r258, r259, r260, r261, r262, r263, r264, r265, r266, r267, r268, r269, r270, r271, r272;
    DYVal r273, r274, r275, r276, r277, r278, r279, r280, r281, r282, r283, r284, r285, r286, r287, r288;
    DYVal r289, r290, r291, r292, r293, r294, r295, r296, r297, r298, r299, r300, r301, r302, r303, r304;
    DYVal r305, r306, r307, r308, r309, r310, r311, r312, r313, r314, r315, r316, r317, r318, r319, r320;
    DYVal r321, r322, r323, r324, r325, r326, r327;
    DYVal local_0x1c0, local_0x1f0, local_0x220, local_0x288, local_0x2c0, local_0x2f0, local_0x368, local_0x398, local_0x3f0, local_0x3f8, local_0x400, local_0x408;
    DYVal local_0x410, local_0x440, local_0x460, local_0x480, local_0x4c0, local_0x4e0, local_0x4f8, local_0x510;
    DYVal stack_chk_guard, v0, v2, v25, v29, v3, v4;
    if (!presentSheetFromViewController) goto label_0x1cef54;
    r1 = DYMsg(DYMsg(objc_getClass("UIViewController"), @selector(alloc)), @selector(init));
    r2 = DYMsg(r1, @selector(setModalPresentationStyle:), 5);
    r3 = DYMsg(objc_getClass("UIColor"), @selector(clearColor));
    r4 = DYMsg(r1, @selector(view));
    r5 = DYMsg(r4, @selector(setBackgroundColor:), r3);
    r6 = DYMsg(DYMsg(objc_getClass("UIView"), @selector(alloc)), @selector(init));
    r7 = DYMsg(r6, @selector(setTranslatesAutoresizingMaskIntoConstraints:), 0);
    r8 = DYMsg(objc_getClass("UIColor"), @selector(colorWithWhite:alpha:), 0, title);
    r9 = DYMsg(r6, @selector(setBackgroundColor:), r8);
    r10 = DYMsg(r6, @selector(setAlpha:), 0.0);
    r11 = DYMsg(r1, @selector(view));
    r12 = DYMsg(r11, @selector(addSubview:), r6);
    r13 = DYMsg(r6, @selector(topAnchor));
    r14 = DYMsg(r1, @selector(view));
    r15 = DYMsg(r14, @selector(topAnchor));
    r16 = DYMsg(r13, @selector(constraintEqualToAnchor:), r15);
    r17 = DYMsg(r6, @selector(bottomAnchor));
    r18 = DYMsg(r1, @selector(view));
    r19 = DYMsg(r18, @selector(bottomAnchor));
    r20 = DYMsg(r17, @selector(constraintEqualToAnchor:), r19);
    r21 = DYMsg(r6, @selector(leadingAnchor));
    r22 = DYMsg(r1, @selector(view));
    r23 = DYMsg(r22, @selector(leadingAnchor));
    r24 = DYMsg(r21, @selector(constraintEqualToAnchor:), r23);
    r25 = DYMsg(r6, @selector(trailingAnchor));
    r26 = DYMsg(r1, @selector(view));
    r27 = DYMsg(r26, @selector(trailingAnchor));
    r28 = DYMsg(r25, @selector(constraintEqualToAnchor:), r27);
    r29 = DYMsg(objc_getClass("NSArray"), @selector(arrayWithObjects:count:), (v29 - 0x98), 4);
    r30 = DYMsg(objc_getClass("NSLayoutConstraint"), @selector(activateConstraints:), r29);
    r31 = DYMsg(DYMsg(objc_getClass("UIView"), @selector(alloc)), @selector(init));
    r32 = DYMsg(r31, @selector(setTranslatesAutoresizingMaskIntoConstraints:), 0);
    if (!v29[0x20]) goto label_0x1cd47c;
    r33 = hook_or_fn_0x1d2604(16777215, 0x161618, 0, 4);
    goto label_0x1cd498;

label_0x1cd47c: ;
    r34 = hook_or_fn_0x1d2604(16777215, 0x161618);

label_0x1cd498: ;
    r35 = DYMsg(r31, @selector(setBackgroundColor:), v0);
    r36 = DYMsg(r31, @selector(layer));
    r37 = DYMsg(r36, @selector(setCornerRadius:), 22);
    r38 = DYMsg(r31, @selector(layer));
    r39 = DYMsg(r38, @selector(setCornerCurve:), DYVal(kCACornerCurveContinuous));
    r40 = DYMsg(r31, @selector(layer));
    r41 = DYMsg(r40, @selector(setBorderWidth:), 22);
    r42 = DYMsg(self, @selector(cardBorder));
    r43 = DYMsg(r42, @selector(CGColor));
    r44 = DYMsg(r31, @selector(layer));
    r45 = DYMsg(r44, @selector(setBorderColor:), r43);
    r46 = DYMsg(objc_getClass("UIColor"), @selector(blackColor));
    r47 = DYMsg(r46, @selector(CGColor));
    r48 = DYMsg(r31, @selector(layer));
    r49 = DYMsg(r48, @selector(setShadowColor:), r47);
    r50 = DYMsg(r31, @selector(layer));
    r51 = DYMsg(r50, @selector(setShadowOpacity:), r47);
    r52 = DYMsg(r31, @selector(layer));
    r53 = DYMsg(r52, @selector(setShadowRadius:), r47);
    r54 = DYMsg(r31, @selector(layer));
    r55 = DYMsg(r54, @selector(setShadowOffset:), r47);
    r56 = DYMsg(r1, @selector(view));
    r57 = DYMsg(r56, @selector(addSubview:), r31);
    r58 = DYMsg(r31, @selector(centerXAnchor));
    r59 = DYMsg(r1, @selector(view));
    r60 = DYMsg(r59, @selector(centerXAnchor));
    r61 = DYMsg(r60, @selector(constraintEqualToAnchor:), r31);
    r62 = DYMsg(r31, @selector(centerYAnchor));
    r63 = DYMsg(r1, @selector(view));
    r64 = DYMsg(r63, @selector(centerYAnchor));
    r65 = DYMsg(r62, @selector(constraintEqualToAnchor:), r64);
    r66 = DYMsg(r31, @selector(widthAnchor));
    r67 = DYMsg(r1, @selector(view));
    r68 = DYMsg(r67, @selector(widthAnchor));
    r69 = DYMsg(r66, @selector(constraintEqualToAnchor:multiplier:), r68, v3);
    r70 = DYMsg(r31, @selector(widthAnchor));
    r71 = DYMsg(r70, @selector(constraintLessThanOrEqualToConstant:), r68);
    r72 = DYMsg(objc_getClass("NSArray"), @selector(arrayWithObjects:count:), (v29 - 0xb8), 4);
    r73 = DYMsg(objc_getClass("NSLayoutConstraint"), @selector(activateConstraints:), r72);
    r74 = DYMsg(DYMsg(objc_getClass("UIStackView"), @selector(alloc)), @selector(init));
    r75 = DYMsg(r74, @selector(setTranslatesAutoresizingMaskIntoConstraints:), 0);
    r76 = DYMsg(r74, @selector(setAxis:), 1);
    r77 = DYMsg(r74, @selector(setSpacing:), 1);
    r78 = DYMsg(r31, @selector(addSubview:), r74);
    r79 = DYMsg(r74, @selector(topAnchor));
    r80 = DYMsg(r31, @selector(topAnchor));
    r81 = DYMsg(r79, @selector(constraintEqualToAnchor:constant:), r80, 4);
    r82 = DYMsg(r74, @selector(bottomAnchor));
    r83 = DYMsg(r31, @selector(bottomAnchor));
    r84 = DYMsg(r82, @selector(constraintEqualToAnchor:constant:), r83, 4);
    r85 = DYMsg(r74, @selector(leadingAnchor));
    r86 = DYMsg(r31, @selector(leadingAnchor));
    r87 = DYMsg(r85, @selector(constraintEqualToAnchor:constant:), r86, 4);
    r88 = DYMsg(r74, @selector(trailingAnchor));
    r89 = DYMsg(r31, @selector(trailingAnchor));
    r90 = DYMsg(r88, @selector(constraintEqualToAnchor:constant:), r89, 4);
    r91 = DYMsg(objc_getClass("NSArray"), @selector(arrayWithObjects:count:), (v29 - 0xd8), 4);
    r92 = DYMsg(objc_getClass("NSLayoutConstraint"), @selector(activateConstraints:), r91);
    r93 = DYMsg(DYMsg(objc_getClass("UIView"), @selector(alloc)), @selector(init));
    r94 = DYMsg(r93, @selector(setTranslatesAutoresizingMaskIntoConstraints:), 0);
    r95 = DYMsg(DYMsg(objc_getClass("UIView"), @selector(alloc)), @selector(init));
    r96 = DYMsg(r95, @selector(setTranslatesAutoresizingMaskIntoConstraints:), 0);
    if (!v29[0x20]) goto label_0x1cd998;
    r97 = DYMsg(self, @selector(monoSoftBg));
    goto label_0x1cd9c4;

label_0x1cd998: ;
    r98 = DYMsg(self, @selector(coralDanger));
    r99 = DYMsg(r98, @selector(colorWithAlphaComponent:), v2);

label_0x1cd9c4: ;
    r100 = DYMsg(r95, @selector(setBackgroundColor:), r99);
    if ((v29[0x20] & 1)) goto label_0x1cd9d8;
    r101 = DYMsg(r95, @selector(layer));
    r102 = DYMsg(r101, @selector(setCornerRadius:), 22);
    r103 = DYMsg(r101, @selector(addSubview:), r99);
    r104 = DYMsg(DYMsg(objc_getClass("UIImageView"), @selector(alloc)), @selector(init));
    r105 = DYMsg(r104, @selector(setTranslatesAutoresizingMaskIntoConstraints:), 0);
    if (!v29[0x20]) goto label_0x1cda4c;
    r106 = DYMsg(self, @selector(primaryText));
    r107 = DYMsg(self, @selector(amberSymbol:tint:), @"sparkles", r106);
    goto label_0x1cda7c;

label_0x1cda4c: ;
    r108 = DYMsg(self, @selector(coralDanger));
    r109 = DYMsg(self, @selector(amberSymbol:tint:), @"exclamationmark.shield.fill", r108);

label_0x1cda7c: ;
    r110 = DYMsg(r104, @selector(setImage:), v0);
    r111 = DYMsg(r104, @selector(setContentMode:), 1);
    r112 = DYMsg(r95, @selector(addSubview:), r104);
    r113 = DYMsg(DYMsg(objc_getClass("UILabel"), @selector(alloc)), @selector(init));
    r114 = DYMsg(r113, @selector(setTranslatesAutoresizingMaskIntoConstraints:), 0);
    r115 = DYMsg(r113, @selector(setText:), ((title == 0) ? DYVal(@"合规与免责声明" ) : DYVal(title)));
    r116 = DYMsg(objc_getClass("UIFont"), @selector(systemFontOfSize:weight:), ((title == 0) ? DYVal(@"合规与免责声明" ) : DYVal(title)), v3);
    r117 = DYMsg(r113, @selector(setFont:), r116);
    r118 = DYMsg(self, @selector(primaryText));
    r119 = DYMsg(r113, @selector(setTextColor:), r118);
    r120 = DYMsg(r113, @selector(setTextAlignment:), 1);
    r121 = DYMsg(r93, @selector(addSubview:), r113);
    r122 = DYMsg(DYMsg(objc_getClass("UILabel"), @selector(alloc)), @selector(init));
    r123 = DYMsg(r122, @selector(setTranslatesAutoresizingMaskIntoConstraints:), 0);
    r124 = DYMsg(r122, @selector(setText:), ((subtitle == 0) ? DYVal(@"请仔细阅读以下条款后再启用" ) : DYVal(subtitle)));
    r125 = DYMsg(objc_getClass("UIFont"), @selector(systemFontOfSize:), 12.5);
    r126 = DYMsg(r122, @selector(setFont:), r125);
    r127 = DYMsg(self, @selector(secondaryText));
    r128 = DYMsg(r122, @selector(setTextColor:), r127);
    r129 = DYMsg(r122, @selector(setTextAlignment:), 1);
    r130 = DYMsg(r122, @selector(setNumberOfLines:), 0);
    r131 = DYMsg(r130, @selector(addSubview:), 0);
    r132 = DYMsg(r95, @selector(topAnchor));
    r133 = DYMsg(r93, @selector(topAnchor));
    r134 = DYMsg(r132, @selector(constraintEqualToAnchor:), r133);
    r135 = DYMsg(r95, @selector(centerXAnchor));
    r136 = DYMsg(r93, @selector(centerXAnchor));
    r137 = DYMsg(r135, @selector(constraintEqualToAnchor:), r136);
    r138 = DYMsg(r95, @selector(widthAnchor));
    r139 = DYMsg(r138, @selector(constraintEqualToConstant:), r136);
    r140 = DYMsg(r95, @selector(heightAnchor));
    r141 = DYMsg(r140, @selector(constraintEqualToConstant:), r136);
    r142 = DYMsg(r104, @selector(centerXAnchor));
    r143 = DYMsg(r95, @selector(centerXAnchor));
    r144 = DYMsg(r143, @selector(constraintEqualToAnchor:), r136);
    r145 = DYMsg(r104, @selector(centerYAnchor));
    r146 = DYMsg(r95, @selector(centerYAnchor));
    r147 = DYMsg(r146, @selector(constraintEqualToAnchor:), r136);
    r148 = DYMsg(r104, @selector(widthAnchor));
    r149 = DYMsg(r148, @selector(constraintEqualToConstant:), r136);
    r150 = DYMsg(r104, @selector(heightAnchor));
    r151 = DYMsg(r150, @selector(constraintEqualToConstant:), r136);
    r152 = DYMsg(r113, @selector(topAnchor));
    r153 = DYMsg(r95, @selector(bottomAnchor));
    r154 = DYMsg(r153, @selector(constraintEqualToAnchor:constant:), r136, v3);
    r155 = DYMsg(r113, @selector(leadingAnchor));
    r156 = DYMsg(r93, @selector(leadingAnchor));
    r157 = DYMsg(r156, @selector(constraintEqualToAnchor:), r136);
    r158 = DYMsg(r113, @selector(trailingAnchor));
    r159 = DYMsg(r93, @selector(trailingAnchor));
    r160 = DYMsg(r159, @selector(constraintEqualToAnchor:), r136);
    r161 = DYMsg(r122, @selector(topAnchor));
    r162 = DYMsg(r113, @selector(bottomAnchor));
    r163 = DYMsg(r162, @selector(constraintEqualToAnchor:constant:), r136, v3);
    r164 = DYMsg(r122, @selector(leadingAnchor));
    r165 = DYMsg(r93, @selector(leadingAnchor));
    r166 = DYMsg(r164, @selector(constraintEqualToAnchor:), r165);
    r167 = DYMsg(r122, @selector(trailingAnchor));
    r168 = DYMsg(r93, @selector(trailingAnchor));
    r169 = DYMsg(r167, @selector(constraintEqualToAnchor:), r168);
    r170 = DYMsg(r122, @selector(bottomAnchor));
    r171 = DYMsg(r93, @selector(bottomAnchor));
    r172 = DYMsg(r170, @selector(constraintEqualToAnchor:), r171);
    r173 = DYMsg(objc_getClass("NSArray"), @selector(arrayWithObjects:count:), &local_0x510, 15);
    r174 = DYMsg(objc_getClass("NSLayoutConstraint"), @selector(activateConstraints:), r173);
    r175 = DYMsg(r74, @selector(addArrangedSubview:), r93);
    r176 = DYMsg(DYMsg(objc_getClass("UIView"), @selector(alloc)), @selector(init));
    r177 = DYMsg(self, @selector(canvasBg));
    r178 = DYMsg(r176, @selector(setBackgroundColor:), r177);
    r179 = DYMsg(r176, @selector(layer));
    r180 = DYMsg(r179, @selector(setCornerRadius:), 14);
    r181 = DYMsg(r176, @selector(layer));
    r182 = DYMsg(r181, @selector(setCornerCurve:), DYVal(kCACornerCurveContinuous));
    r183 = DYMsg(r176, @selector(layer));
    r184 = DYMsg(r183, @selector(setBorderWidth:), 0.6);
    r185 = DYMsg(self, @selector(cardBorder));
    r186 = DYMsg(r185, @selector(CGColor));
    r187 = DYMsg(r176, @selector(layer));
    r188 = DYMsg(r187, @selector(setBorderColor:), r186);
    r189 = DYMsg(DYMsg(objc_getClass("NSMutableParagraphStyle"), @selector(alloc)), @selector(init));
    r190 = DYMsg(r189, @selector(setLineSpacing:), r186);
    r191 = DYMsg(r189, @selector(setParagraphSpacing:), r186);
    r192 = DYMsg(clauses, @selector(componentsJoinedByString:), @"\n");
    r193 = DYMsg(DYMsg(objc_getClass("UILabel"), @selector(alloc)), @selector(init));
    r194 = DYMsg(r193, @selector(setTranslatesAutoresizingMaskIntoConstraints:), 0);
    r195 = DYMsg(r193, @selector(setNumberOfLines:), 0);
    r196 = DYMsg(objc_getClass("UIFont"), @selector(systemFontOfSize:), 12.6);
    r197 = DYMsg(self, @selector(primaryText));
    r198 = DYMsg(objc_getClass("NSDictionary"), @selector(dictionaryWithObjects:forKeys:count:), &local_0x4f8, &local_0x4e0, 3);
    r199 = DYMsg(DYMsg(objc_getClass("NSAttributedString"), @selector(alloc)), @selector(initWithString:attributes:), ((r192 == 0) ? DYVal(@"" ) : DYVal(r192)), r198);
    r200 = DYMsg(r193, @selector(setAttributedText:), r199);
    r201 = DYMsg(r176, @selector(addSubview:), r193);
    r202 = DYMsg(r193, @selector(topAnchor));
    r203 = DYMsg(r176, @selector(topAnchor));
    r204 = DYMsg(r202, @selector(constraintEqualToAnchor:constant:), r203, r198);
    r205 = DYMsg(r193, @selector(bottomAnchor));
    r206 = DYMsg(r176, @selector(bottomAnchor));
    r207 = DYMsg(r205, @selector(constraintEqualToAnchor:constant:), r206, r198);
    r208 = DYMsg(r193, @selector(leadingAnchor));
    r209 = DYMsg(r176, @selector(leadingAnchor));
    r210 = DYMsg(r208, @selector(constraintEqualToAnchor:constant:), r209, r198);
    r211 = DYMsg(r193, @selector(trailingAnchor));
    r212 = DYMsg(r176, @selector(trailingAnchor));
    r213 = DYMsg(r211, @selector(constraintEqualToAnchor:constant:), r212, r198);
    r214 = DYMsg(objc_getClass("NSArray"), @selector(arrayWithObjects:count:), &local_0x4c0, 4);
    r215 = DYMsg(objc_getClass("NSLayoutConstraint"), @selector(activateConstraints:), r214);
    r216 = DYMsg(r74, @selector(addArrangedSubview:), r176);
    r217 = DYMsg(objc_getClass("UIButton"), @selector(buttonWithType:), 0);
    if (!v29[0x20]) goto label_0x1ce490;
    r218 = DYMsg(self, @selector(monoSoftBg));
    goto label_0x1ce4bc;

label_0x1ce490: ;
    r219 = DYMsg(self, @selector(coralDanger));
    r220 = DYMsg(r219, @selector(colorWithAlphaComponent:), v2);

label_0x1ce4bc: ;
    r221 = DYMsg(r217, @selector(setBackgroundColor:), r220);
    if ((v29[0x20] & 1)) goto label_0x1ce4d0;
    r222 = DYMsg(r217, @selector(layer));
    r223 = DYMsg(r222, @selector(setCornerRadius:), 12);
    r224 = DYMsg(r217, @selector(layer));
    r225 = DYMsg(r224, @selector(setCornerCurve:), DYVal(kCACornerCurveContinuous));
    r226 = DYMsg(r217, @selector(layer));
    r227 = DYMsg(r226, @selector(setBorderWidth:), 12);
    if (!v29[0x20]) goto label_0x1ce548;
    r228 = DYMsg(self, @selector(cardBorder));
    r229 = DYMsg(r228, @selector(CGColor));
    goto label_0x1ce578;

label_0x1ce548: ;
    r230 = DYMsg(self, @selector(coralDanger));
    r231 = DYMsg(r230, @selector(colorWithAlphaComponent:), v2);
    r232 = DYMsg(r231, @selector(CGColor));

label_0x1ce578: ;
    r233 = DYMsg(r217, @selector(layer));
    r234 = DYMsg(r233, @selector(setBorderColor:), r232);
    if ((v29[0x20] & 1)) goto label_0x1ce59c;
    r235 = DYMsg(DYMsg(objc_getClass("UIImageView"), @selector(alloc)), @selector(init));
    r236 = DYMsg(r235, @selector(setTranslatesAutoresizingMaskIntoConstraints:), 0);
    r237 = DYMsg(self, @selector(secondaryText));
    r238 = DYMsg(self, @selector(amberSymbol:tint:), @"circle", r237);
    r239 = DYMsg(r235, @selector(setImage:), r238);
    r240 = DYMsg(r235, @selector(setUserInteractionEnabled:), 0);
    r241 = DYMsg(r217, @selector(addSubview:), r235);
    r242 = DYMsg(DYMsg(objc_getClass("UILabel"), @selector(alloc)), @selector(init));
    r243 = DYMsg(r242, @selector(setTranslatesAutoresizingMaskIntoConstraints:), 0);
    r244 = DYMsg(r242, @selector(setText:), ((checkboxText == 0) ? DYVal(@"我已阅读并知晓：仅限本机娱乐演示，严禁违法违规，一切后果自负，与作者无关" ) : DYVal(checkboxText)));
    r245 = DYMsg(objc_getClass("UIFont"), @selector(systemFontOfSize:weight:), ((checkboxText == 0) ? DYVal(@"我已阅读并知晓：仅限本机娱乐演示，严禁违法违规，一切后果自负，与作者无关" ) : DYVal(checkboxText)), r237);
    r246 = DYMsg(r242, @selector(setFont:), r245);
    r247 = DYMsg(self, @selector(primaryText));
    r248 = DYMsg(r242, @selector(setTextColor:), r247);
    r249 = DYMsg(r242, @selector(setNumberOfLines:), 0);
    r250 = DYMsg(r242, @selector(setUserInteractionEnabled:), 0);
    r251 = DYMsg(r217, @selector(addSubview:), r242);
    r252 = DYMsg(r235, @selector(leadingAnchor));
    r253 = DYMsg(r217, @selector(leadingAnchor));
    r254 = DYMsg(r253, @selector(constraintEqualToAnchor:constant:), r242, r237);
    r255 = DYMsg(r235, @selector(centerYAnchor));
    r256 = DYMsg(r217, @selector(centerYAnchor));
    r257 = DYMsg(r256, @selector(constraintEqualToAnchor:), r242);
    r258 = DYMsg(r235, @selector(widthAnchor));
    r259 = DYMsg(r258, @selector(constraintEqualToConstant:), r242);
    r260 = DYMsg(r235, @selector(heightAnchor));
    r261 = DYMsg(r260, @selector(constraintEqualToConstant:), r242);
    r262 = DYMsg(r242, @selector(topAnchor));
    r263 = DYMsg(r217, @selector(topAnchor));
    r264 = DYMsg(r263, @selector(constraintEqualToAnchor:constant:), r242, r237);
    r265 = DYMsg(r242, @selector(bottomAnchor));
    r266 = DYMsg(r217, @selector(bottomAnchor));
    r267 = DYMsg(r265, @selector(constraintEqualToAnchor:constant:), r266, r237);
    r268 = DYMsg(r242, @selector(leadingAnchor));
    r269 = DYMsg(r235, @selector(trailingAnchor));
    r270 = DYMsg(r268, @selector(constraintEqualToAnchor:constant:), r269, r237);
    r271 = DYMsg(r242, @selector(trailingAnchor));
    r272 = DYMsg(r217, @selector(trailingAnchor));
    r273 = DYMsg(r271, @selector(constraintEqualToAnchor:constant:), r272, r237);
    r274 = DYMsg(objc_getClass("NSArray"), @selector(arrayWithObjects:count:), &local_0x480, 8);
    r275 = DYMsg(objc_getClass("NSLayoutConstraint"), @selector(activateConstraints:), r274);
    r276 = DYMsg(r252, @selector(addArrangedSubview:), r274);
    r277 = DYMsg(objc_getClass("UIButton"), @selector(buttonWithType:), 1);
    r278 = DYMsg(self, @selector(monoAccentBg));
    r279 = DYMsg(r277, @selector(setBackgroundColor:), r278);
    r280 = DYMsg(self, @selector(monoAccentFg));
    r281 = DYMsg(r277, @selector(setTitleColor:forState:), r280, 0);
    r282 = DYMsg(objc_getClass("UIFont"), @selector(systemFontOfSize:weight:), r280, 0);
    r283 = DYMsg(r277, @selector(titleLabel));
    r284 = DYMsg(r283, @selector(setFont:), r282);
    r285 = DYMsg(r277, @selector(layer));
    r286 = DYMsg(r285, @selector(setCornerRadius:), 13);
    r287 = DYMsg(r277, @selector(layer));
    r288 = DYMsg(r287, @selector(setCornerCurve:), DYVal(kCACornerCurveContinuous));
    r289 = DYMsg(r277, @selector(setEnabled:), 0);
    r290 = DYMsg(r277, @selector(setAlpha:), 0.38);
    r291 = DYMsg(r277, @selector(heightAnchor));
    r292 = DYMsg(r291, @selector(constraintEqualToConstant:), 0);
    r293 = DYMsg(r292, @selector(setActive:), 1);
    r294 = DYMsg(r74, @selector(addArrangedSubview:), r277);
    if (!v29[0x20]) goto label_0x1cea54;
    r295 = DYMsg(v25, @selector(length));
    if (!r295) goto label_0x1cef8c;
    r296 = DYMsg(objc_getClass("UIButton"), @selector(buttonWithType:), 1);
    r297 = DYMsg(r296, @selector(setTitle:forState:), ((v25 == 0) ? DYVal(@"暂不使用" ) : DYVal(v25)), 0);
    r298 = DYMsg(self, @selector(secondaryText));
    r299 = DYMsg(r296, @selector(setTitleColor:forState:), r298, 0);
    r300 = DYMsg(objc_getClass("UIFont"), @selector(systemFontOfSize:weight:), r298, 0);
    r301 = DYMsg(r296, @selector(titleLabel));
    r302 = DYMsg(r301, @selector(setFont:), r300);
    r303 = DYMsg(r296, @selector(heightAnchor));
    r304 = DYMsg(r303, @selector(constraintEqualToConstant:), r300);
    r305 = DYMsg(r304, @selector(setActive:), 1);
    r306 = DYMsg(r74, @selector(addArrangedSubview:), r296);

label_0x1ceb08: ;
    *&local_0x408 = /* weak */ r1;
    *&local_0x400 = /* weak */ r277;
    *&local_0x3f8 = /* weak */ r235;
    *&local_0x3f0 = /* weak */ r217;
    r307 = (DYVal(&local_0x398[0x10]))(&local_0x398, &local_0x400);
    r308 = DYMsg(objc_getClass("UIAction"), @selector(actionWithHandler:), &local_0x368);
    r309 = DYMsg(r217, @selector(addAction:forControlEvents:), r308, 64);
    r310 = DYMsg(objc_getClass("UIAction"), @selector(actionWithHandler:), &local_0x2f0);
    r311 = DYMsg(r277, @selector(addAction:forControlEvents:), r310, 64);
    r312 = DYMsg(objc_getClass("UIAction"), @selector(actionWithHandler:), &local_0x2c0);
    r313 = DYMsg(r296, @selector(addAction:forControlEvents:), r312, 64);
    if (&local_0x440[0x18] < 1) goto label_0x1cedb8;
    r314 = DYMsg(objc_getClass("NSTimer"), @selector(scheduledTimerWithTimeInterval:repeats:block:), 1, &local_0x288, v4);
    *(&local_0x410 + 0x28) = r314;

label_0x1cedb8: ;
    r315 = DYMsg(r31, @selector(setAlpha:), 0.0);
    r316 = DYCallSDK(CGAffineTransformMakeScale, r315);
    r317 = DYCallSDK(CGAffineTransformMakeTranslation, r316);
    r318 = DYCallSDK(CGAffineTransformConcat, &local_0x220, &local_0x1f0);
    r319 = DYMsg(r31, @selector(setTransform:), &local_0x220);
    r320 = DYMsg(presentSheetFromViewController, @selector(presentViewController:animated:completion:), r1, 0, &local_0x1c0);
    r321 = __Block_object_dispose(&local_0x410, 8, r1, 0);
    r322 = __Block_object_dispose(&local_0x440, 8, r1, 0);
    r323 = __Block_object_dispose(&local_0x460, 8, r1, 0);
    if (stack_chk_guard != &local_0x398) goto label_0x1cef94;
    return;

label_0x1cef8c: ;
    goto label_0x1ceb08;

label_0x1cef94: ;
    goto label_0x1cefb0;
    goto label_0x1ceff8;

label_0x1cefb0: ;
    goto label_0x1ceffc;
    goto label_0x1ceff8;
    goto label_0x1ceff8;
    goto label_0x1ceff8;

label_0x1ceff8: ;

label_0x1ceffc: ;
    r324 = __Block_object_dispose(&local_0x410, 8);
    r325 = __Block_object_dispose(&local_0x440, 8);
    r326 = __Block_object_dispose(&local_0x460, 8);
    goto label_0x1cf01c;
    r327 = __Unwind_Resume(r326, 8);

label_0x1cd9d8: ;
label_0x1ce4d0: ;
label_0x1ce59c: ;
label_0x1cea54: ;
label_0x1cef54: ;
label_0x1cf01c: ;
    return;
}

// [0x1cf020..0x1cf04c]
+ (void)presentComplianceGateFromViewController:(id)presentComplianceGateFromViewController title:(id)title subtitle:(id)subtitle clauses:(id)clauses checkboxText:(id)checkboxText countdownSeconds:(NSInteger)countdownSeconds confirmButtonTitle:(id)confirmButtonTitle cancelButtonTitle:(id)cancelButtonTitle onAccepted:(id /* block */)onAccepted {
    DYVal r1;
    DYVal v11, v12, v29, v8, v9;
    r1 = DYMsg(self, @selector(presentSheetFromViewController:title:subtitle:clauses:checkboxText:countdownSeconds:confirmButtonTitle:cancelButtonTitle:welcomeStyle:onAccepted:onCancelled:), presentComplianceGateFromViewController, title, subtitle, clauses, checkboxText, countdownSeconds, v8, v9, v29[0x20], v11, v12);
    return;
}

// [0x1cf04c..0x1cf07c]
+ (void)presentWelcomeSheetFromViewController:(id)presentWelcomeSheetFromViewController title:(id)title subtitle:(id)subtitle clauses:(id)clauses checkboxText:(id)checkboxText countdownSeconds:(NSInteger)countdownSeconds confirmButtonTitle:(id)confirmButtonTitle cancelButtonTitle:(id)cancelButtonTitle onAccepted:(id /* block */)onAccepted onCancelled:(id /* block */)onCancelled {
    DYVal r1;
    DYVal v11, v12, v8, v9;
    r1 = DYMsg(self, @selector(presentSheetFromViewController:title:subtitle:clauses:checkboxText:countdownSeconds:confirmButtonTitle:cancelButtonTitle:welcomeStyle:onAccepted:onCancelled:), presentWelcomeSheetFromViewController, title, subtitle, clauses, checkboxText, countdownSeconds, v8, v9, 1, v11, v12);
    return;
}

// [0x1cf07c..0x1cf17c]
+ (void)presentInsDialogFromViewController:(id)presentInsDialogFromViewController symbolName:(id)symbolName title:(id)title message:(id)message primaryButtonTitle:(id)primaryButtonTitle secondaryButtonTitle:(id)secondaryButtonTitle onPrimary:(id /* block */)onPrimary onSecondary:(id /* block */)onSecondary {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8;
    DYVal v25, v26;
    r1 = DYMsg(objc_getClass("NSMutableArray"), @selector(array));
    r2 = DYMsg(primaryButtonTitle, @selector(length));
    if (!r2) goto label_0x1cf110;
    r3 = DYMsg(objc_getClass("DAIInsDialogAction"), @selector(actionWithTitle:style:handler:), primaryButtonTitle, 0, v25);
    r4 = DYMsg(r1, @selector(addObject:), r3);
    r5 = DYMsg(secondaryButtonTitle, @selector(length));
    if (!r5) goto label_0x1cf140;
    r6 = DYMsg(objc_getClass("DAIInsDialogAction"), @selector(actionWithTitle:style:handler:), secondaryButtonTitle, 3, v26);
    r7 = DYMsg(r1, @selector(addObject:), r6);

label_0x1cf140: ;
    r8 = DYMsg(self, @selector(presentInsActionsDialogFromViewController:symbolName:title:message:actions:), presentInsDialogFromViewController, symbolName, title, message, r1);
    return;

label_0x1cf110: ;
    return;
}

// [0x1cf17c..0x1d0c3c]
+ (void)presentInsActionsDialogFromViewController:(id)presentInsActionsDialogFromViewController symbolName:(id)symbolName title:(id)title message:(id)message actions:(id)actions {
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
    DYVal r161, r162, r163, r164, r165, r166, r167, r168, r169, r170, r171, r172, r173, r174, r175, r176;
    DYVal r177, r178, r179, r180, r181, r182, r183, r184, r185, r186, r187, r188, r189, r190, r191, r192;
    DYVal r193, r194, r195, r196, r197, r198, r199, r200, r201, r202, r203, r204, r205, r206, r207, r208;
    DYVal r209, r210, r211, r212, r213, r214, r215, r216, r217, r218, r219, r220, r221, r222, r223, r224;
    DYVal r225, r226, r227, r228, r229, r230, r231, r232, r233, r234, r235, r236, r237, r238, r239, r240;
    DYVal r241, r242, r243, r244, r245, r246, r247, r248, r249, r250, r251, r252, r253, r254, r255, r256;
    DYVal r257, r258, r259, r260, r261, r262, r263, r264, r265, r266, r267, r268, r269, r270, r271, r272;
    DYVal r273, r274, r275, r276, r277, r278, r279, r280, r281, r282, r283, r284, r285, r286, r287, r288;
    DYVal r289, r290, r291, r292, r293;
    DYVal local_0x140, local_0x170, local_0x1a0, local_0x208, local_0x250, local_0x290, local_0x2d0, local_0x318, local_0x360, local_0x3a0, local_0x3e8, local_0x3f0;
    DYVal local_0x470, local_0x4f0, local_0x520, local_0x5a0, local_0x620, local_0x650, local_0x668, local_0x680, local_0x6e0;
    DYVal stack_chk_guard, v0, v29, v3, v8;
    if (!presentInsActionsDialogFromViewController) goto label_0x1d0b54;

label_0x1cf1d4: ;
    r1 = DYMsg(presentInsActionsDialogFromViewController, @selector(presentedViewController));
    if (!r1) goto label_0x1cf224;
    r2 = DYMsg(presentInsActionsDialogFromViewController, @selector(presentedViewController));
    r3 = DYMsg(r2, @selector(isBeingDismissed));
    if ((r3 & 1)) goto label_0x1cf224;
    r4 = DYMsg(presentInsActionsDialogFromViewController, @selector(presentedViewController));
    goto label_0x1cf1d4;

label_0x1cf224: ;
    r5 = DYMsg(DYMsg(objc_getClass("UIViewController"), @selector(alloc)), @selector(init));
    r6 = DYMsg(r5, @selector(setModalPresentationStyle:), 5);
    r7 = DYMsg(objc_getClass("UIColor"), @selector(clearColor));
    r8 = DYMsg(r5, @selector(view));
    r9 = DYMsg(r8, @selector(setBackgroundColor:), r7);
    *&local_0x3e8 = /* weak */ r5;
    r10 = DYMsg(objc_getClass("UIButton"), @selector(buttonWithType:), 0);
    r11 = DYMsg(r10, @selector(setTranslatesAutoresizingMaskIntoConstraints:), 0);
    r12 = DYMsg(objc_getClass("UIColor"), @selector(colorWithWhite:alpha:), 0, v3);
    r13 = DYMsg(r10, @selector(setBackgroundColor:), r12);
    r14 = DYMsg(r10, @selector(setAlpha:), 0.0);
    r15 = DYMsg(r5, @selector(view));
    r16 = DYMsg(r15, @selector(addSubview:), r10);
    r17 = DYMsg(r10, @selector(topAnchor));
    r18 = DYMsg(r5, @selector(view));
    r19 = DYMsg(r18, @selector(topAnchor));
    r20 = DYMsg(r19, @selector(constraintEqualToAnchor:), r10);
    r21 = DYMsg(r20, @selector(bottomAnchor));
    r22 = DYMsg(r5, @selector(view));
    r23 = DYMsg(r22, @selector(bottomAnchor));
    r24 = DYMsg(r23, @selector(constraintEqualToAnchor:), r10);
    r25 = DYMsg(r10, @selector(leadingAnchor));
    r26 = DYMsg(r5, @selector(view));
    r27 = DYMsg(r26, @selector(leadingAnchor));
    r28 = DYMsg(r25, @selector(constraintEqualToAnchor:), r27);
    r29 = DYMsg(r10, @selector(trailingAnchor));
    r30 = DYMsg(r5, @selector(view));
    r31 = DYMsg(r30, @selector(trailingAnchor));
    r32 = DYMsg(r29, @selector(constraintEqualToAnchor:), r31);
    r33 = DYMsg(objc_getClass("NSArray"), @selector(arrayWithObjects:count:), (v29 - 0x98), 4);
    r34 = DYMsg(objc_getClass("NSLayoutConstraint"), @selector(activateConstraints:), r33);
    r35 = DYMsg(DYMsg(objc_getClass("UIView"), @selector(alloc)), @selector(init));
    r36 = DYMsg(r35, @selector(setTranslatesAutoresizingMaskIntoConstraints:), 0);
    r37 = hook_or_fn_0x1d2604(16777215, 0x161618, 0, 4);
    r38 = DYMsg(r35, @selector(setBackgroundColor:), r37);
    r39 = DYMsg(r35, @selector(layer));
    r40 = DYMsg(r39, @selector(setCornerRadius:), 22);
    r41 = DYMsg(r35, @selector(layer));
    r42 = DYMsg(r41, @selector(setCornerCurve:), DYVal(kCACornerCurveContinuous));
    r43 = DYMsg(r35, @selector(layer));
    r44 = DYMsg(r43, @selector(setBorderWidth:), 0.8);
    r45 = DYMsg(self, @selector(cardBorder));
    r46 = DYMsg(r45, @selector(CGColor));
    r47 = DYMsg(r35, @selector(layer));
    r48 = DYMsg(r47, @selector(setBorderColor:), r46);
    r49 = DYMsg(objc_getClass("UIColor"), @selector(blackColor));
    r50 = DYMsg(r49, @selector(CGColor));
    r51 = DYMsg(r35, @selector(layer));
    r52 = DYMsg(r51, @selector(setShadowColor:), r50);
    r53 = DYMsg(r35, @selector(layer));
    r54 = DYMsg(r53, @selector(setShadowOpacity:), r50);
    r55 = DYMsg(r35, @selector(layer));
    r56 = DYMsg(r55, @selector(setShadowRadius:), r50);
    r57 = DYMsg(r35, @selector(layer));
    r58 = DYMsg(r57, @selector(setShadowOffset:), r50);
    r59 = DYMsg(r5, @selector(view));
    r60 = DYMsg(r59, @selector(addSubview:), r35);
    r61 = DYMsg(r35, @selector(centerXAnchor));
    r62 = DYMsg(r5, @selector(view));
    r63 = DYMsg(r62, @selector(centerXAnchor));
    r64 = DYMsg(r61, @selector(constraintEqualToAnchor:), r63);
    r65 = DYMsg(r35, @selector(centerYAnchor));
    r66 = DYMsg(r5, @selector(view));
    r67 = DYMsg(r66, @selector(centerYAnchor));
    r68 = DYMsg(r67, @selector(constraintEqualToAnchor:), r63);
    r69 = DYMsg(r35, @selector(widthAnchor));
    r70 = DYMsg(r5, @selector(view));
    r71 = DYMsg(r70, @selector(widthAnchor));
    r72 = DYMsg(r71, @selector(constraintEqualToAnchor:multiplier:), r63, 4);
    r73 = DYMsg(r35, @selector(widthAnchor));
    r74 = DYMsg(r73, @selector(constraintLessThanOrEqualToConstant:), r63);
    r75 = DYMsg(r35, @selector(heightAnchor));
    r76 = DYMsg(r5, @selector(view));
    r77 = DYMsg(r76, @selector(safeAreaLayoutGuide));
    r78 = DYMsg(r77, @selector(heightAnchor));
    r79 = DYMsg(r75, @selector(constraintLessThanOrEqualToAnchor:constant:), r78, 4);
    r80 = DYMsg(objc_getClass("NSArray"), @selector(arrayWithObjects:count:), (v29 - 0xc0), 5);
    r81 = DYMsg(objc_getClass("NSLayoutConstraint"), @selector(activateConstraints:), r80);
    r82 = DYMsg(DYMsg(objc_getClass("UIStackView"), @selector(alloc)), @selector(init));
    r83 = DYMsg(r82, @selector(setTranslatesAutoresizingMaskIntoConstraints:), 0);
    r84 = DYMsg(r82, @selector(setAxis:), 1);
    r85 = DYMsg(r82, @selector(setSpacing:), 1);
    r86 = DYMsg(r35, @selector(addSubview:), r82);
    r87 = DYMsg(r82, @selector(topAnchor));
    r88 = DYMsg(r35, @selector(topAnchor));
    r89 = DYMsg(r87, @selector(constraintEqualToAnchor:constant:), r88, 5);
    r90 = DYMsg(r82, @selector(bottomAnchor));
    r91 = DYMsg(r35, @selector(bottomAnchor));
    r92 = DYMsg(r91, @selector(constraintEqualToAnchor:constant:), r88, 5);
    r93 = DYMsg(r82, @selector(leadingAnchor));
    r94 = DYMsg(r35, @selector(leadingAnchor));
    r95 = DYMsg(r93, @selector(constraintEqualToAnchor:constant:), r94, 5);
    r96 = DYMsg(r82, @selector(trailingAnchor));
    r97 = DYMsg(r35, @selector(trailingAnchor));
    r98 = DYMsg(r96, @selector(constraintEqualToAnchor:constant:), r97, 5);
    r99 = DYMsg(objc_getClass("NSArray"), @selector(arrayWithObjects:count:), (v29 - 0xe0), 4);
    r100 = DYMsg(objc_getClass("NSLayoutConstraint"), @selector(activateConstraints:), r99);
    r101 = DYMsg(actions, @selector(countByEnumeratingWithState:objects:count:), &local_0x3a0, &local_0x6e0, 16);
    if (!r101) goto label_0x1cfa34;

label_0x1cf9e8: ;

label_0x1cf9ec: ;
    if ((*DYVal(v8)) == @selector(iconOnlyMode)) goto label_0x1cfa00;
    r102 = DYCallSDK(objc_enumerationMutation, actions);

label_0x1cfa00: ;
    r103 = DYMsg(v8[0], @selector(style));
    if (r103 == 2) goto label_0x1cfa3c;
    if ((0 + 1) < r101) goto label_0x1cf9ec;
    r104 = DYMsg(actions, @selector(countByEnumeratingWithState:objects:count:), &local_0x3a0, &local_0x6e0, 16);
    if (r104) goto label_0x1cf9e8;

label_0x1cfa34: ;
    goto label_0x1cfa40;

label_0x1cfa3c: ;
    r105 = DYMsg(DYMsg(objc_getClass("UIView"), @selector(alloc)), @selector(init));
    r106 = DYMsg(r105, @selector(setTranslatesAutoresizingMaskIntoConstraints:), 0);
    r107 = DYMsg(DYMsg(objc_getClass("UIView"), @selector(alloc)), @selector(init));
    r108 = DYMsg(r107, @selector(setTranslatesAutoresizingMaskIntoConstraints:), 0);
    if (!1) goto label_0x1cfa9c;
    r109 = DYMsg(self, @selector(coralDanger));
    r110 = DYMsg(r109, @selector(colorWithAlphaComponent:), 0);
    goto label_0x1cfab0;

label_0x1cfa9c: ;
    r111 = DYMsg(self, @selector(monoSoftBg));

label_0x1cfab0: ;
    r112 = DYMsg(r107, @selector(setBackgroundColor:), r111);
    if (!1) goto label_0x1cfac0;
    r113 = DYMsg(r107, @selector(layer));
    r114 = DYMsg(r113, @selector(setCornerRadius:), 22);
    r115 = DYMsg(r105, @selector(addSubview:), r107);
    r116 = DYMsg(DYMsg(objc_getClass("UIImageView"), @selector(alloc)), @selector(init));
    r117 = DYMsg(r116, @selector(setTranslatesAutoresizingMaskIntoConstraints:), 0);
    r118 = DYMsg(symbolName, @selector(length));
    if (!1) goto label_0x1cfb38;
    r119 = DYMsg(self, @selector(coralDanger));
    goto label_0x1cfb48;

label_0x1cfb38: ;
    r120 = DYMsg(self, @selector(primaryText));

label_0x1cfb48: ;
    r121 = DYMsg(self, @selector(amberSymbol:tint:), ((r118 == 0) ? ((1 != 0) ? DYVal(@"exclamationmark.triangle" ) : DYVal(@"sparkles")) : symbolName), v0);
    r122 = DYMsg(r116, @selector(setImage:), r121);
    r123 = DYMsg(r116, @selector(setContentMode:), 1);
    r124 = DYMsg(r107, @selector(addSubview:), r116);
    r125 = DYMsg(DYMsg(objc_getClass("UILabel"), @selector(alloc)), @selector(init));
    r126 = DYMsg(r125, @selector(setTranslatesAutoresizingMaskIntoConstraints:), 0);
    r127 = DYMsg(r125, @selector(setText:), ((title == 0) ? DYVal(@"提示" ) : DYVal(title)));
    r128 = DYMsg(objc_getClass("UIFont"), @selector(systemFontOfSize:weight:), ((title == 0) ? DYVal(@"提示" ) : DYVal(title)), v0);
    r129 = DYMsg(r125, @selector(setFont:), r128);
    r130 = DYMsg(self, @selector(primaryText));
    r131 = DYMsg(r125, @selector(setTextColor:), r130);
    r132 = DYMsg(r125, @selector(setTextAlignment:), 1);
    r133 = DYMsg(r125, @selector(setNumberOfLines:), 0);
    r134 = DYMsg(r125, @selector(setContentCompressionResistancePriority:forAxis:), 1, v0);
    r135 = DYMsg(r105, @selector(addSubview:), r125);
    r136 = DYMsg(r107, @selector(topAnchor));
    r137 = DYMsg(r105, @selector(topAnchor));
    r138 = DYMsg(r136, @selector(constraintEqualToAnchor:), r137);
    r139 = DYMsg(r107, @selector(centerXAnchor));
    r140 = DYMsg(r105, @selector(centerXAnchor));
    r141 = DYMsg(r140, @selector(constraintEqualToAnchor:), r137);
    r142 = DYMsg(r107, @selector(widthAnchor));
    r143 = DYMsg(r142, @selector(constraintEqualToConstant:), r137);
    r144 = DYMsg(r107, @selector(heightAnchor));
    r145 = DYMsg(r144, @selector(constraintEqualToConstant:), r137);
    r146 = DYMsg(r116, @selector(centerXAnchor));
    r147 = DYMsg(r107, @selector(centerXAnchor));
    r148 = DYMsg(r147, @selector(constraintEqualToAnchor:), r137);
    r149 = DYMsg(r116, @selector(centerYAnchor));
    r150 = DYMsg(r107, @selector(centerYAnchor));
    r151 = DYMsg(r150, @selector(constraintEqualToAnchor:), r137);
    r152 = DYMsg(r116, @selector(widthAnchor));
    r153 = DYMsg(r152, @selector(constraintEqualToConstant:), r137);
    r154 = DYMsg(r116, @selector(heightAnchor));
    r155 = DYMsg(r154, @selector(constraintEqualToConstant:), r137);
    r156 = DYMsg(r125, @selector(topAnchor));
    r157 = DYMsg(r107, @selector(bottomAnchor));
    r158 = DYMsg(r157, @selector(constraintEqualToAnchor:constant:), r137, v0);
    r159 = DYMsg(r125, @selector(leadingAnchor));
    r160 = DYMsg(r105, @selector(leadingAnchor));
    r161 = DYMsg(r160, @selector(constraintEqualToAnchor:), r137);
    r162 = DYMsg(r125, @selector(trailingAnchor));
    r163 = DYMsg(r105, @selector(trailingAnchor));
    r164 = DYMsg(r162, @selector(constraintEqualToAnchor:), r163);
    r165 = DYMsg(r125, @selector(bottomAnchor));
    r166 = DYMsg(r105, @selector(bottomAnchor));
    r167 = DYMsg(r165, @selector(constraintEqualToAnchor:), r166);
    r168 = DYMsg(objc_getClass("NSArray"), @selector(arrayWithObjects:count:), &local_0x680, 12);
    r169 = DYMsg(objc_getClass("NSLayoutConstraint"), @selector(activateConstraints:), r168);
    r170 = DYMsg(r82, @selector(addArrangedSubview:), r105);
    r171 = DYMsg(message, @selector(length));
    if (!r171) goto label_0x1d03a8;
    r172 = DYMsg(DYMsg(objc_getClass("UIScrollView"), @selector(alloc)), @selector(init));
    r173 = DYMsg(r172, @selector(setTranslatesAutoresizingMaskIntoConstraints:), 0);
    r174 = DYMsg(r172, @selector(setShowsVerticalScrollIndicator:), 1);
    r175 = DYMsg(r172, @selector(setAlwaysBounceVertical:), 0);
    r176 = DYMsg(r172, @selector(setContentCompressionResistancePriority:forAxis:), 1, 12);
    r177 = DYMsg(DYMsg(objc_getClass("UILabel"), @selector(alloc)), @selector(init));
    r178 = DYMsg(r177, @selector(setTranslatesAutoresizingMaskIntoConstraints:), 0);
    r179 = DYMsg(r177, @selector(setTextAlignment:), 1);
    r180 = DYMsg(r177, @selector(setNumberOfLines:), 0);
    r181 = DYMsg(DYMsg(objc_getClass("NSMutableParagraphStyle"), @selector(alloc)), @selector(init));
    r182 = DYMsg(r181, @selector(setLineSpacing:), 0);
    r183 = DYMsg(r181, @selector(setAlignment:), 1);
    r184 = DYMsg(objc_getClass("UIFont"), @selector(systemFontOfSize:), 13.5);
    r185 = DYMsg(self, @selector(secondaryText));
    r186 = DYMsg(objc_getClass("NSDictionary"), @selector(dictionaryWithObjects:forKeys:count:), &local_0x668, &local_0x650, 3);
    r187 = DYMsg(DYMsg(objc_getClass("NSAttributedString"), @selector(alloc)), @selector(initWithString:attributes:), message, r186);
    r188 = DYMsg(r177, @selector(setAttributedText:), r187);
    r189 = DYMsg(r172, @selector(addSubview:), r177);
    r190 = DYMsg(r172, @selector(heightAnchor));
    r191 = DYMsg(r172, @selector(contentLayoutGuide));
    r192 = DYMsg(r191, @selector(heightAnchor));
    r193 = DYMsg(r190, @selector(constraintEqualToAnchor:), r192);
    r194 = DYMsg(r193, @selector(setPriority:), r192);
    r195 = DYMsg(r177, @selector(topAnchor));
    r196 = DYMsg(r172, @selector(contentLayoutGuide));
    r197 = DYMsg(r196, @selector(topAnchor));
    r198 = DYMsg(r197, @selector(constraintEqualToAnchor:), r192);
    r199 = DYMsg(r177, @selector(bottomAnchor));
    r200 = DYMsg(r172, @selector(contentLayoutGuide));
    r201 = DYMsg(r200, @selector(bottomAnchor));
    r202 = DYMsg(r201, @selector(constraintEqualToAnchor:), r192);
    r203 = DYMsg(r177, @selector(leadingAnchor));
    r204 = DYMsg(r172, @selector(contentLayoutGuide));
    r205 = DYMsg(r204, @selector(leadingAnchor));
    r206 = DYMsg(r205, @selector(constraintEqualToAnchor:), r192);
    r207 = DYMsg(r177, @selector(trailingAnchor));
    r208 = DYMsg(r172, @selector(contentLayoutGuide));
    r209 = DYMsg(r208, @selector(trailingAnchor));
    r210 = DYMsg(r207, @selector(constraintEqualToAnchor:), r209);
    r211 = DYMsg(r177, @selector(widthAnchor));
    r212 = DYMsg(r172, @selector(frameLayoutGuide));
    r213 = DYMsg(r212, @selector(widthAnchor));
    r214 = DYMsg(r211, @selector(constraintEqualToAnchor:), r213);
    r215 = DYMsg(objc_getClass("NSArray"), @selector(arrayWithObjects:count:), &local_0x620, 6);
    r216 = DYMsg(objc_getClass("NSLayoutConstraint"), @selector(activateConstraints:), r215);
    r217 = DYMsg(r82, @selector(setCustomSpacing:afterView:), r105, 6);
    r218 = DYMsg(r82, @selector(addArrangedSubview:), r172);
    r219 = DYMsg(r82, @selector(setCustomSpacing:afterView:), r172, 6);
    goto label_0x1d03b0;

label_0x1d03a8: ;
    r220 = DYMsg(r82, @selector(setCustomSpacing:afterView:), r105, v3);

label_0x1d03b0: ;
    r221 = DYMsg(objc_getClass("NSMutableArray"), @selector(array));
    r222 = DYMsg(objc_getClass("NSMutableArray"), @selector(array));
    r223 = DYMsg(actions, @selector(countByEnumeratingWithState:objects:count:), &local_0x360, &local_0x5a0, 16);
    if (!r223) goto label_0x1d0478;

label_0x1d040c: ;

label_0x1d0410: ;
    if ((*DYVal(v8)) == (*DYVal(v8))) goto label_0x1d0424;
    r224 = DYCallSDK(objc_enumerationMutation, actions);

label_0x1d0424: ;
    r225 = DYMsg(v8[0], @selector(style));
    if (r225 != 3) goto label_0x1d0454;
    if (0) goto label_0x1d0448;

label_0x1d0448: ;
    r226 = DYMsg(r222, @selector(addObject:), v8[0]);
    goto label_0x1d0458;
    r227 = DYMsg(r221, @selector(addObject:), v8[0]);
    if ((0 + 1) < r223) goto label_0x1d0410;
    r228 = DYMsg(actions, @selector(countByEnumeratingWithState:objects:count:), &local_0x360, &local_0x5a0, 16);
    if (r228) goto label_0x1d040c;
    r229 = DYMsg(r221, @selector(count));
    if (r229 < 6) goto label_0x1d0888;
    r230 = DYMsg(DYMsg(objc_getClass("UIScrollView"), @selector(alloc)), @selector(init));
    r231 = DYMsg(r230, @selector(setTranslatesAutoresizingMaskIntoConstraints:), 0);
    r232 = DYMsg(r230, @selector(setShowsVerticalScrollIndicator:), 1);
    r233 = DYMsg(r230, @selector(setAlwaysBounceVertical:), 0);
    r234 = DYMsg(r230, @selector(setContentCompressionResistancePriority:forAxis:), 1, &local_0x5a0);
    r235 = DYMsg(DYMsg(objc_getClass("UIStackView"), @selector(alloc)), @selector(init));
    r236 = DYMsg(r235, @selector(setTranslatesAutoresizingMaskIntoConstraints:), 0);
    r237 = DYMsg(r235, @selector(setAxis:), 1);
    r238 = DYMsg(r235, @selector(setSpacing:), 1);
    r239 = DYMsg(r221, @selector(countByEnumeratingWithState:objects:count:), &local_0x2d0, &local_0x520, 16);
    if (!r239) goto label_0x1d05cc;

label_0x1d0574: ;

label_0x1d0578: ;
    if ((*DYVal(v8)) == @selector(iconOnlyMode)) goto label_0x1d0588;
    r240 = DYCallSDK(objc_enumerationMutation, r221);

label_0x1d0588: ;
    r241 = (DYVal(&local_0x318[0x10]))(&local_0x318, v8[0]);
    r242 = DYMsg(r235, @selector(addArrangedSubview:), r241);
    if ((0 + 1) < r239) goto label_0x1d0578;
    r243 = DYMsg(r221, @selector(countByEnumeratingWithState:objects:count:), &local_0x2d0, &local_0x520, 16);
    if (r243) goto label_0x1d0574;
    r244 = DYMsg(r230, @selector(addSubview:), r235);
    r245 = DYMsg(r230, @selector(heightAnchor));
    r246 = DYMsg(r230, @selector(contentLayoutGuide));
    r247 = DYMsg(r246, @selector(heightAnchor));
    r248 = DYMsg(r245, @selector(constraintEqualToAnchor:), r247);
    r249 = DYMsg(r248, @selector(setPriority:), r247);
    r250 = DYMsg(r235, @selector(topAnchor));
    r251 = DYMsg(r230, @selector(contentLayoutGuide));
    r252 = DYMsg(r251, @selector(topAnchor));
    r253 = DYMsg(r252, @selector(constraintEqualToAnchor:), r247);
    r254 = DYMsg(r235, @selector(bottomAnchor));
    r255 = DYMsg(r230, @selector(contentLayoutGuide));
    r256 = DYMsg(r255, @selector(bottomAnchor));
    r257 = DYMsg(r256, @selector(constraintEqualToAnchor:), r247);
    r258 = DYMsg(r235, @selector(leadingAnchor));
    r259 = DYMsg(r230, @selector(contentLayoutGuide));
    r260 = DYMsg(r259, @selector(leadingAnchor));
    r261 = DYMsg(r260, @selector(constraintEqualToAnchor:), r247);
    r262 = DYMsg(r235, @selector(trailingAnchor));
    r263 = DYMsg(r230, @selector(contentLayoutGuide));
    r264 = DYMsg(r263, @selector(trailingAnchor));
    r265 = DYMsg(r264, @selector(constraintEqualToAnchor:), r247);
    r266 = DYMsg(r235, @selector(widthAnchor));
    r267 = DYMsg(r230, @selector(frameLayoutGuide));
    r268 = DYMsg(r267, @selector(widthAnchor));
    r269 = DYMsg(r266, @selector(constraintEqualToAnchor:), r268);
    r270 = DYMsg(objc_getClass("NSArray"), @selector(arrayWithObjects:count:), &local_0x4f0, 6);
    r271 = DYMsg(objc_getClass("NSLayoutConstraint"), @selector(activateConstraints:), r270);
    r272 = DYMsg(r82, @selector(addArrangedSubview:), r230);
    goto label_0x1d0908;
    r273 = DYMsg(r221, @selector(countByEnumeratingWithState:objects:count:), &local_0x290, &local_0x470, 16);
    if (!r273) goto label_0x1d0908;

label_0x1d08ac: ;

label_0x1d08b0: ;
    if ((*DYVal(v8)) == @selector(iconOnlyMode)) goto label_0x1d08c0;
    r274 = DYCallSDK(objc_enumerationMutation, r221);

label_0x1d08c0: ;
    r275 = (DYVal(&local_0x318[0x10]))(&local_0x318, v8[0]);
    r276 = DYMsg(r82, @selector(addArrangedSubview:), r275);
    if ((0 + 1) < r273) goto label_0x1d08b0;
    r277 = DYMsg(r221, @selector(countByEnumeratingWithState:objects:count:), &local_0x290, &local_0x470, 16);
    if (r277) goto label_0x1d08ac;

label_0x1d0908: ;
    r278 = DYMsg(r222, @selector(countByEnumeratingWithState:objects:count:), &local_0x250, &local_0x3f0, 16);
    if (!r278) goto label_0x1d0988;

label_0x1d0930: ;

label_0x1d0934: ;
    if ((*DYVal(v8)) == (*DYVal(v8))) goto label_0x1d0944;
    r279 = DYCallSDK(objc_enumerationMutation, r222);

label_0x1d0944: ;
    r280 = (DYVal(&local_0x318[0x10]))(&local_0x318, v8[0]);
    r281 = DYMsg(r82, @selector(addArrangedSubview:), r280);
    if ((0 + 1) < r278) goto label_0x1d0934;
    r282 = DYMsg(r222, @selector(countByEnumeratingWithState:objects:count:), &local_0x250, &local_0x3f0, 16);
    if (r282) goto label_0x1d0930;
    r283 = DYMsg(v8[0], @selector(handler));
    r284 = DYMsg(r283, @selector(copy));
    r285 = DYMsg(objc_getClass("UIAction"), @selector(actionWithHandler:), &local_0x208);
    r286 = DYMsg(r10, @selector(addAction:forControlEvents:), r285, 64);
    r287 = DYMsg(r35, @selector(setAlpha:), 0.0);
    r288 = DYCallSDK(CGAffineTransformMakeScale, r287, &local_0x3e8, r285, 64);
    r289 = DYCallSDK(CGAffineTransformMakeTranslation, r288, &local_0x3e8, r285, 64);
    r290 = DYCallSDK(CGAffineTransformConcat, &local_0x1a0, &local_0x170, r285, 64);
    r291 = DYMsg(r35, @selector(setTransform:), &local_0x1a0);
    r292 = DYMsg(r4, @selector(presentViewController:animated:completion:), r5, 0, &local_0x140);
    if (stack_chk_guard != &local_0x318) goto label_0x1d0b7c;
    return;

label_0x1d0b7c: ;
    goto label_0x1d0c14;
    goto label_0x1d0c14;
    goto label_0x1d0c24;
    goto label_0x1d0c14;
    goto label_0x1d0c14;
    goto label_0x1d0c24;
    goto label_0x1d0c24;
    goto label_0x1d0c24;
    goto label_0x1d0c24;
    goto label_0x1d0c18;
    goto label_0x1d0c14;
    goto label_0x1d0c24;
    goto label_0x1d0c14;
    goto label_0x1d0c14;
    goto label_0x1d0c24;
    goto label_0x1d0c18;
    goto label_0x1d0c24;
    goto label_0x1d0c24;
    goto label_0x1d0c24;
    goto label_0x1d0c24;
    goto label_0x1d0c14;
    goto label_0x1d0c14;
    goto label_0x1d0c14;
    goto label_0x1d0c24;
    goto label_0x1d0c24;
    goto label_0x1d0c14;
    goto label_0x1d0c24;
    goto label_0x1d0c24;
    goto label_0x1d0c24;
    goto label_0x1d0c24;
    goto label_0x1d0c24;
    goto label_0x1d0c14;
    goto label_0x1d0c14;

label_0x1d0c14: ;

label_0x1d0c18: ;
    goto label_0x1d0c28;

label_0x1d0c24: ;

label_0x1d0c28: ;
    goto label_0x1d0c38;
    r293 = __Unwind_Resume(&local_0x3e8);

label_0x1cfa40: ;
label_0x1cfac0: ;
label_0x1d0454: ;
label_0x1d0458: ;
label_0x1d0478: ;
label_0x1d05cc: ;
label_0x1d0888: ;
label_0x1d0988: ;
label_0x1d0b54: ;
label_0x1d0c38: ;
    return;
}

// [0x1d0c3c..0x1d22f0]
+ (void)presentInsInputDialogFromViewController:(id)presentInsInputDialogFromViewController symbolName:(id)symbolName title:(id)title message:(id)message initialText:(id)initialText placeholder:(id)placeholder confirmTitle:(id)confirmTitle cancelTitle:(id)cancelTitle onConfirm:(id /* block */)onConfirm onCancel:(id /* block */)onCancel {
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
    DYVal r161, r162, r163, r164, r165, r166, r167, r168, r169, r170, r171, r172, r173, r174, r175, r176;
    DYVal r177, r178, r179, r180, r181, r182, r183, r184, r185, r186, r187, r188, r189, r190, r191, r192;
    DYVal r193, r194, r195, r196, r197, r198, r199, r200, r201, r202, r203, r204, r205, r206, r207, r208;
    DYVal r209, r210, r211, r212, r213, r214, r215, r216, r217, r218, r219, r220, r221, r222, r223, r224;
    DYVal r225, r226, r227, r228, r229, r230, r231, r232, r233, r234, r235, r236, r237, r238, r239, r240;
    DYVal r241, r242, r243, r244, r245, r246, r247, r248, r249, r250, r251, r252, r253, r254, r255, r256;
    DYVal r257, r258, r259, r260, r261, r262, r263, r264, r265, r266, r267;
    DYVal local_0x1c8, local_0x200, local_0x230, local_0x290, local_0x2c0, local_0x2f0, local_0x328, local_0x370, local_0x378, local_0x380, local_0x3a0;
    DYVal stack_chk_guard, v25, v26, v27, v28, v29, v3;

label_0x1d0cbc: ;
    r1 = DYMsg(presentInsInputDialogFromViewController, @selector(presentedViewController));
    if (!r1) goto label_0x1d0d0c;
    r2 = DYMsg(presentInsInputDialogFromViewController, @selector(presentedViewController));
    r3 = DYMsg(r2, @selector(isBeingDismissed));
    if ((r3 & 1)) goto label_0x1d0d0c;
    r4 = DYMsg(presentInsInputDialogFromViewController, @selector(presentedViewController));
    goto label_0x1d0cbc;

label_0x1d0d0c: ;
    if (!r4) goto label_0x1d224c;
    r5 = DYMsg(DYMsg(objc_getClass("UIViewController"), @selector(alloc)), @selector(init));
    r6 = DYMsg(r5, @selector(setModalPresentationStyle:), 5);
    r7 = DYMsg(r5, @selector(setModalTransitionStyle:), 2);
    r8 = DYMsg(objc_getClass("UIColor"), @selector(clearColor));
    r9 = DYMsg(r5, @selector(view));
    r10 = DYMsg(r9, @selector(setBackgroundColor:), r8);
    r11 = DYMsg(objc_getClass("UIButton"), @selector(buttonWithType:), 0);
    r12 = DYMsg(r11, @selector(setTranslatesAutoresizingMaskIntoConstraints:), 0);
    r13 = DYMsg(objc_getClass("UIColor"), @selector(colorWithWhite:alpha:), 0, v3);
    r14 = DYMsg(r11, @selector(setBackgroundColor:), r13);
    r15 = DYMsg(r11, @selector(setAlpha:), 0.0);
    r16 = DYMsg(r5, @selector(view));
    r17 = DYMsg(r16, @selector(addSubview:), r11);
    r18 = DYMsg(DYMsg(objc_getClass("UIView"), @selector(alloc)), @selector(init));
    r19 = DYMsg(r18, @selector(setTranslatesAutoresizingMaskIntoConstraints:), 0);
    r20 = DYMsg(self, @selector(cardBg));
    r21 = DYMsg(r18, @selector(setBackgroundColor:), r20);
    r22 = DYMsg(r18, @selector(layer));
    r23 = DYMsg(r22, @selector(setCornerRadius:), 24);
    r24 = DYMsg(r18, @selector(layer));
    r25 = DYMsg(r24, @selector(setCornerCurve:), DYVal(kCACornerCurveContinuous));
    r26 = DYMsg(r18, @selector(layer));
    r27 = DYMsg(r26, @selector(setBorderWidth:), 0.5);
    r28 = DYMsg(self, @selector(cardBorder));
    r29 = DYMsg(r28, @selector(CGColor));
    r30 = DYMsg(r18, @selector(layer));
    r31 = DYMsg(r30, @selector(setBorderColor:), r29);
    r32 = DYMsg(objc_getClass("UIColor"), @selector(blackColor));
    r33 = DYMsg(r32, @selector(CGColor));
    r34 = DYMsg(r18, @selector(layer));
    r35 = DYMsg(r34, @selector(setShadowColor:), r33);
    r36 = DYMsg(r18, @selector(layer));
    r37 = DYMsg(r36, @selector(setShadowOpacity:), r33);
    r38 = DYMsg(r18, @selector(layer));
    r39 = DYMsg(r38, @selector(setShadowRadius:), r33);
    r40 = DYMsg(r18, @selector(layer));
    r41 = DYMsg(r40, @selector(setShadowOffset:), r33);
    r42 = DYMsg(r5, @selector(view));
    r43 = DYMsg(r42, @selector(addSubview:), r18);
    r44 = DYMsg(DYMsg(objc_getClass("UIStackView"), @selector(alloc)), @selector(init));
    r45 = DYMsg(r44, @selector(setTranslatesAutoresizingMaskIntoConstraints:), 0);
    r46 = DYMsg(r44, @selector(setAxis:), 1);
    r47 = DYMsg(r44, @selector(setSpacing:), 1);
    r48 = DYMsg(r18, @selector(addSubview:), r44);
    r49 = DYMsg(r11, @selector(topAnchor));
    r50 = DYMsg(r5, @selector(view));
    r51 = DYMsg(r50, @selector(topAnchor));
    r52 = DYMsg(r49, @selector(constraintEqualToAnchor:), r51);
    r53 = DYMsg(r11, @selector(bottomAnchor));
    r54 = DYMsg(r5, @selector(view));
    r55 = DYMsg(r54, @selector(bottomAnchor));
    r56 = DYMsg(r53, @selector(constraintEqualToAnchor:), r55);
    r57 = DYMsg(r11, @selector(leadingAnchor));
    r58 = DYMsg(r5, @selector(view));
    r59 = DYMsg(r58, @selector(leadingAnchor));
    r60 = DYMsg(r57, @selector(constraintEqualToAnchor:), r59);
    r61 = DYMsg(r11, @selector(trailingAnchor));
    r62 = DYMsg(r5, @selector(view));
    r63 = DYMsg(r62, @selector(trailingAnchor));
    r64 = DYMsg(r61, @selector(constraintEqualToAnchor:), r63);
    r65 = DYMsg(r18, @selector(centerXAnchor));
    r66 = DYMsg(r5, @selector(view));
    r67 = DYMsg(r66, @selector(centerXAnchor));
    r68 = DYMsg(r65, @selector(constraintEqualToAnchor:), r67);
    r69 = DYMsg(r18, @selector(centerYAnchor));
    r70 = DYMsg(r5, @selector(view));
    r71 = DYMsg(r70, @selector(centerYAnchor));
    r72 = DYMsg(r69, @selector(constraintEqualToAnchor:constant:), r71, v3);
    r73 = DYMsg(r18, @selector(leadingAnchor));
    r74 = DYMsg(r5, @selector(view));
    r75 = DYMsg(r74, @selector(leadingAnchor));
    r76 = DYMsg(r73, @selector(constraintGreaterThanOrEqualToAnchor:constant:), r75, v3);
    r77 = DYMsg(r18, @selector(trailingAnchor));
    r78 = DYMsg(r5, @selector(view));
    r79 = DYMsg(r78, @selector(trailingAnchor));
    r80 = DYMsg(r77, @selector(constraintLessThanOrEqualToAnchor:constant:), r79, v3);
    r81 = DYMsg(r18, @selector(widthAnchor));
    r82 = DYMsg(r81, @selector(constraintLessThanOrEqualToConstant:), r79);
    r83 = DYMsg(r18, @selector(widthAnchor));
    r84 = DYMsg(r83, @selector(constraintGreaterThanOrEqualToConstant:), r79);
    r85 = DYMsg(r44, @selector(topAnchor));
    r86 = DYMsg(r18, @selector(topAnchor));
    r87 = DYMsg(r85, @selector(constraintEqualToAnchor:constant:), r86, v3);
    r88 = DYMsg(r44, @selector(bottomAnchor));
    r89 = DYMsg(r18, @selector(bottomAnchor));
    r90 = DYMsg(r88, @selector(constraintEqualToAnchor:constant:), r89, v3);
    r91 = DYMsg(r44, @selector(leadingAnchor));
    r92 = DYMsg(r18, @selector(leadingAnchor));
    r93 = DYMsg(r91, @selector(constraintEqualToAnchor:constant:), r92, v3);
    r94 = DYMsg(r44, @selector(trailingAnchor));
    r95 = DYMsg(r18, @selector(trailingAnchor));
    r96 = DYMsg(r94, @selector(constraintEqualToAnchor:constant:), r95, v3);
    r97 = DYMsg(objc_getClass("NSArray"), @selector(arrayWithObjects:count:), (v29 - 0xe0), 14);
    r98 = DYMsg(objc_getClass("NSLayoutConstraint"), @selector(activateConstraints:), r97);
    r99 = DYMsg(DYMsg(objc_getClass("UIView"), @selector(alloc)), @selector(init));
    r100 = DYMsg(r99, @selector(setTranslatesAutoresizingMaskIntoConstraints:), 0);
    r101 = DYMsg(DYMsg(objc_getClass("UIView"), @selector(alloc)), @selector(init));
    r102 = DYMsg(r101, @selector(setTranslatesAutoresizingMaskIntoConstraints:), 0);
    r103 = DYMsg(self, @selector(monoSoftBg));
    r104 = DYMsg(r101, @selector(setBackgroundColor:), r103);
    r105 = DYMsg(r101, @selector(layer));
    r106 = DYMsg(r105, @selector(setCornerRadius:), 22);
    r107 = DYMsg(r99, @selector(addSubview:), r101);
    r108 = DYMsg(self, @selector(primaryText));
    r109 = DYMsg(self, @selector(amberSymbol:tint:), ((symbolName == 0) ? DYVal(@"pencil" ) : DYVal(symbolName)), r108);
    r110 = DYMsg(DYMsg(objc_getClass("UIImageView"), @selector(alloc)), @selector(initWithImage:), r109);
    r111 = DYMsg(r110, @selector(setTranslatesAutoresizingMaskIntoConstraints:), 0);
    r112 = DYMsg(r110, @selector(setContentMode:), 1);
    r113 = DYMsg(r101, @selector(addSubview:), r110);
    r114 = DYMsg(DYMsg(objc_getClass("UILabel"), @selector(alloc)), @selector(init));
    r115 = DYMsg(r114, @selector(setTranslatesAutoresizingMaskIntoConstraints:), 0);
    r116 = DYMsg(r114, @selector(setText:), ((title == 0) ? DYVal(@"输入" ) : DYVal(title)));
    r117 = DYMsg(objc_getClass("UIFont"), @selector(systemFontOfSize:weight:), ((title == 0) ? DYVal(@"输入" ) : DYVal(title)), r108);
    r118 = DYMsg(r114, @selector(setFont:), r117);
    r119 = DYMsg(self, @selector(primaryText));
    r120 = DYMsg(r114, @selector(setTextColor:), r119);
    r121 = DYMsg(r114, @selector(setTextAlignment:), 1);
    r122 = DYMsg(r114, @selector(setNumberOfLines:), 0);
    r123 = DYMsg(r122, @selector(addSubview:), 0);
    r124 = DYMsg(r101, @selector(topAnchor));
    r125 = DYMsg(r99, @selector(topAnchor));
    r126 = DYMsg(r125, @selector(constraintEqualToAnchor:), 0);
    r127 = DYMsg(r101, @selector(centerXAnchor));
    r128 = DYMsg(r99, @selector(centerXAnchor));
    r129 = DYMsg(r128, @selector(constraintEqualToAnchor:), 0);
    r130 = DYMsg(r101, @selector(widthAnchor));
    r131 = DYMsg(r130, @selector(constraintEqualToConstant:), 0);
    r132 = DYMsg(r101, @selector(heightAnchor));
    r133 = DYMsg(r132, @selector(constraintEqualToConstant:), 0);
    r134 = DYMsg(r110, @selector(centerXAnchor));
    r135 = DYMsg(r101, @selector(centerXAnchor));
    r136 = DYMsg(r135, @selector(constraintEqualToAnchor:), 0);
    r137 = DYMsg(r110, @selector(centerYAnchor));
    r138 = DYMsg(r101, @selector(centerYAnchor));
    r139 = DYMsg(r138, @selector(constraintEqualToAnchor:), 0);
    r140 = DYMsg(r110, @selector(widthAnchor));
    r141 = DYMsg(r140, @selector(constraintEqualToConstant:), 0);
    r142 = DYMsg(r110, @selector(heightAnchor));
    r143 = DYMsg(r142, @selector(constraintEqualToConstant:), 0);
    r144 = DYMsg(r114, @selector(topAnchor));
    r145 = DYMsg(r101, @selector(bottomAnchor));
    r146 = DYMsg(r145, @selector(constraintEqualToAnchor:constant:), 0, r108);
    r147 = DYMsg(r114, @selector(leadingAnchor));
    r148 = DYMsg(r99, @selector(leadingAnchor));
    r149 = DYMsg(r147, @selector(constraintEqualToAnchor:), r148);
    r150 = DYMsg(r114, @selector(trailingAnchor));
    r151 = DYMsg(r99, @selector(trailingAnchor));
    r152 = DYMsg(r150, @selector(constraintEqualToAnchor:), r151);
    r153 = DYMsg(r114, @selector(bottomAnchor));
    r154 = DYMsg(r99, @selector(bottomAnchor));
    r155 = DYMsg(r153, @selector(constraintEqualToAnchor:), r154);
    r156 = DYMsg(objc_getClass("NSArray"), @selector(arrayWithObjects:count:), &local_0x3a0, 12);
    r157 = DYMsg(objc_getClass("NSLayoutConstraint"), @selector(activateConstraints:), r156);
    r158 = DYMsg(r44, @selector(addArrangedSubview:), r99);
    r159 = DYMsg(message, @selector(length));
    if (!r159) goto label_0x1d1a10;
    r160 = DYMsg(DYMsg(objc_getClass("UILabel"), @selector(alloc)), @selector(init));
    r161 = DYMsg(r160, @selector(setText:), message);
    r162 = DYMsg(objc_getClass("UIFont"), @selector(systemFontOfSize:), 13);
    r163 = DYMsg(r160, @selector(setFont:), r162);
    r164 = DYMsg(self, @selector(secondaryText));
    r165 = DYMsg(r160, @selector(setTextColor:), r164);
    r166 = DYMsg(r160, @selector(setTextAlignment:), 1);
    r167 = DYMsg(r160, @selector(setNumberOfLines:), 0);
    r168 = DYMsg(r44, @selector(setCustomSpacing:afterView:), r99, 12);
    r169 = DYMsg(r44, @selector(addArrangedSubview:), r160);
    r170 = DYMsg(r44, @selector(setCustomSpacing:afterView:), r160, 12);
    goto label_0x1d1a18;

label_0x1d1a10: ;
    r171 = DYMsg(r44, @selector(setCustomSpacing:afterView:), r99, v3);
    r172 = DYMsg(DYMsg(objc_getClass("UIView"), @selector(alloc)), @selector(init));
    r173 = DYMsg(self, @selector(monoSoftBg));
    r174 = DYMsg(r172, @selector(setBackgroundColor:), r173);
    r175 = DYMsg(r172, @selector(layer));
    r176 = DYMsg(r175, @selector(setCornerRadius:), 13);
    r177 = DYMsg(r172, @selector(layer));
    r178 = DYMsg(r177, @selector(setCornerCurve:), DYVal(kCACornerCurveContinuous));
    r179 = DYMsg(r172, @selector(layer));
    r180 = DYMsg(r179, @selector(setBorderWidth:), 0.5);
    r181 = DYMsg(self, @selector(cardBorder));
    r182 = DYMsg(r181, @selector(CGColor));
    r183 = DYMsg(r172, @selector(layer));
    r184 = DYMsg(r183, @selector(setBorderColor:), r182);
    r185 = DYMsg(r172, @selector(heightAnchor));
    r186 = DYMsg(r185, @selector(constraintEqualToConstant:), r182);
    r187 = DYMsg(r186, @selector(setActive:), 1);
    r188 = DYMsg(DYMsg(objc_getClass("UITextField"), @selector(alloc)), @selector(init));
    r189 = DYMsg(r188, @selector(setTranslatesAutoresizingMaskIntoConstraints:), 0);
    r190 = DYMsg(r188, @selector(setText:), ((initialText == 0) ? DYVal(@"" ) : DYVal(initialText)));
    r191 = DYMsg(r188, @selector(setPlaceholder:), ((placeholder == 0) ? DYVal(@"" ) : DYVal(placeholder)));
    r192 = DYMsg(objc_getClass("UIFont"), @selector(systemFontOfSize:), 14.5);
    r193 = DYMsg(r188, @selector(setFont:), r192);
    r194 = DYMsg(self, @selector(primaryText));
    r195 = DYMsg(r188, @selector(setTextColor:), r194);
    r196 = DYMsg(r188, @selector(setClearButtonMode:), 1);
    r197 = DYMsg(r188, @selector(setAutocorrectionType:), 1);
    r198 = DYMsg(r188, @selector(setAutocapitalizationType:), 0);
    r199 = DYMsg(r188, @selector(setReturnKeyType:), 9);
    r200 = DYMsg(r199, @selector(addSubview:), 9);
    r201 = DYMsg(r188, @selector(leadingAnchor));
    r202 = DYMsg(r172, @selector(leadingAnchor));
    r203 = DYMsg(r201, @selector(constraintEqualToAnchor:constant:), r202, v3);
    r204 = DYMsg(r188, @selector(trailingAnchor));
    r205 = DYMsg(r172, @selector(trailingAnchor));
    r206 = DYMsg(r204, @selector(constraintEqualToAnchor:constant:), r205, v3);
    r207 = DYMsg(r188, @selector(topAnchor));
    r208 = DYMsg(r172, @selector(topAnchor));
    r209 = DYMsg(r207, @selector(constraintEqualToAnchor:), r208);
    r210 = DYMsg(r188, @selector(bottomAnchor));
    r211 = DYMsg(r172, @selector(bottomAnchor));
    r212 = DYMsg(r210, @selector(constraintEqualToAnchor:), r211);
    r213 = DYMsg(objc_getClass("NSArray"), @selector(arrayWithObjects:count:), &local_0x380, 4);
    r214 = DYMsg(objc_getClass("NSLayoutConstraint"), @selector(activateConstraints:), r213);
    r215 = DYMsg(r44, @selector(addArrangedSubview:), r172);
    r216 = DYMsg(r44, @selector(setCustomSpacing:afterView:), r172, 4);
    r217 = DYMsg(DYMsg(objc_getClass("UIStackView"), @selector(alloc)), @selector(init));
    r218 = DYMsg(r217, @selector(setAxis:), 0);
    r219 = DYMsg(r217, @selector(setDistribution:), 1);
    r220 = DYMsg(r217, @selector(setSpacing:), 1);
    r221 = DYMsg(r217, @selector(heightAnchor));
    r222 = DYMsg(r221, @selector(constraintEqualToConstant:), 1);
    r223 = DYMsg(r222, @selector(setActive:), 1);
    r224 = DYMsg(objc_getClass("UIButton"), @selector(buttonWithType:), 1);
    r225 = DYMsg(r224, @selector(setTitle:forState:), ((v26 == 0) ? DYVal(@"取消" ) : DYVal(v26)), 0);
    r226 = DYMsg(self, @selector(monoSoftBg));
    r227 = DYMsg(r224, @selector(setBackgroundColor:), r226);
    r228 = DYMsg(self, @selector(secondaryText));
    r229 = DYMsg(r224, @selector(setTitleColor:forState:), r228, 0);
    r230 = DYMsg(objc_getClass("UIFont"), @selector(systemFontOfSize:weight:), r228, 0);
    r231 = DYMsg(r224, @selector(titleLabel));
    r232 = DYMsg(r231, @selector(setFont:), r230);
    r233 = DYMsg(r224, @selector(layer));
    r234 = DYMsg(r233, @selector(setCornerRadius:), 13);
    r235 = DYMsg(r224, @selector(layer));
    r236 = DYMsg(r235, @selector(setCornerCurve:), DYVal(kCACornerCurveContinuous));
    r237 = DYMsg(objc_getClass("UIButton"), @selector(buttonWithType:), 1);
    r238 = DYMsg(r237, @selector(setTitle:forState:), ((v25 == 0) ? DYVal(@"保存" ) : DYVal(v25)), 0);
    r239 = DYMsg(self, @selector(monoAccentBg));
    r240 = DYMsg(r237, @selector(setBackgroundColor:), r239);
    r241 = DYMsg(self, @selector(monoAccentFg));
    r242 = DYMsg(r237, @selector(setTitleColor:forState:), r241, 0);
    r243 = DYMsg(objc_getClass("UIFont"), @selector(systemFontOfSize:weight:), r241, 0);
    r244 = DYMsg(r237, @selector(titleLabel));
    r245 = DYMsg(r244, @selector(setFont:), r243);
    r246 = DYMsg(r237, @selector(layer));
    r247 = DYMsg(r246, @selector(setCornerRadius:), 13);
    r248 = DYMsg(r237, @selector(layer));
    r249 = DYMsg(r248, @selector(setCornerCurve:), DYVal(kCACornerCurveContinuous));
    r250 = DYMsg(r217, @selector(addArrangedSubview:), r224);
    r251 = DYMsg(r217, @selector(addArrangedSubview:), r237);
    r252 = DYMsg(r251, @selector(addArrangedSubview:), r237);
    *&local_0x378 = /* weak */ r5;
    *&local_0x370 = /* weak */ r188;
    r253 = DYMsg(v27, @selector(copy));
    r254 = DYMsg(v28, @selector(copy));
    r255 = DYMsg(objc_getClass("UIAction"), @selector(actionWithHandler:), &local_0x2f0);
    r256 = DYMsg(r237, @selector(addAction:forControlEvents:), r255, 64);
    r257 = DYMsg(objc_getClass("UIAction"), @selector(actionWithHandler:), &local_0x2c0);
    r258 = DYMsg(r224, @selector(addAction:forControlEvents:), r257, 64);
    r259 = DYMsg(objc_getClass("UIAction"), @selector(actionWithHandler:), &local_0x290);
    r260 = DYMsg(r11, @selector(addAction:forControlEvents:), r259, 64);
    r261 = DYMsg(r18, @selector(setAlpha:), 0.0);
    r262 = DYCallSDK(CGAffineTransformMakeScale, r261, &local_0x370, r259, 64);
    r263 = DYCallSDK(CGAffineTransformMakeTranslation, r262, &local_0x370, r259, 64);
    r264 = DYCallSDK(CGAffineTransformConcat, &local_0x230, &local_0x200, r259, 64);
    r265 = DYMsg(r18, @selector(setTransform:), &local_0x230);
    r266 = DYMsg(r4, @selector(presentViewController:animated:completion:), r5, 0, &local_0x1c8);
    if (stack_chk_guard != &local_0x328) goto label_0x1d228c;
    return;

label_0x1d228c: ;
    goto label_0x1d22bc;
    goto label_0x1d22a0;

label_0x1d22a0: ;
    goto label_0x1d22c4;
    goto label_0x1d22c4;

label_0x1d22bc: ;

label_0x1d22c4: ;
    goto label_0x1d22ec;
    r267 = __Unwind_Resume(&local_0x378);

label_0x1d1a18: ;
label_0x1d224c: ;
label_0x1d22ec: ;
    return;
}

@end
