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
    r1 = [(id)g_data_0x88d708 containsObject:arg0[0x20]];
    *(arg0[0x28][0x8] + 0x18) = r1;
    return r1;
}

// [0x1c98c4..0x1c994c]
DYVal hook_or_fn_0x1c98c4(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4;
    DYVal local_0x0, local_0x48;
    DYVal stack_chk_guard, v8;
    r1 = [arg0[0x20] countByEnumeratingWithState:&local_0x0 objects:&local_0x48 count:16];
    if (!r1) goto label_0x1c9934;

label_0x1c98f4: ;
    if ((*v8) == (*(*stack_chk_guard))) goto label_0x1c9904;
    r2 = DY_SDK_CALL(objc_enumerationMutation, arg0[0x20]);
    r3 = [(id)g_data_0x88d700 containsObject:(*v8)[0]];
    if (r3) goto label_0x1c992c;
    if ((0 + 1) < r1) goto label_0x1c98f8;
    r4 = [arg0[0x20] countByEnumeratingWithState:&local_0x0 objects:&local_0x48 count:16];
    if (r4) goto label_0x1c98f4;
    goto label_0x1c9934;

label_0x1c992c: ;
    *(arg0[0x28][0x8] + 0x18) = 1;
    if ((*stack_chk_guard) != arg0[0x28][0x8]) goto label_0x1c9948;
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
    r1 = [NSString class];
    r2 = DY_SDK_CALL(objc_opt_isKindOfClass, arg0, r1, arg2, arg3);
    if (!(r2 & 1)) goto label_0x1c9974;
    goto label_0x1c99a4;
    r3 = [NSNumber class];
    r4 = DY_SDK_CALL(objc_opt_isKindOfClass, arg0, r3, arg2, arg3);
    if (!(r4 & 1)) goto label_0x1c999c;
    r5 = [(id)arg0 stringValue];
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
    r1 = [(id)g_data_0x88d700 count];
    if (!r1) goto label_0x1c9a0c;
    goto label_0x1c9a1c;
    r2 = [(id)g_data_0x88d708 count];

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
    return DY_SDK_CALL(dispatch_async, dispatch_main_q, __global_block_0x1c9a70, arg2, arg3);
}

// [0x1c9a70..0x1c9ab0] // GlobalBlock struct @ 0x740808
DYVal __global_block_invoke_0x1c9a70(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5;
    r1 = hook_or_fn_0x1c9ab0(arg0, arg1, arg2, arg3);
    r2 = DY_SDK_CALL(dispatch_time, 0, 0xbebc200, arg2, arg3);
    r3 = DY_SDK_CALL(dispatch_after, r2, dispatch_main_q, __global_block_0x1c9b1c, arg3);
    r4 = DY_SDK_CALL(dispatch_time, 0, 0x2cb41780, __global_block_0x1c9b1c, arg3);
    r5 = DY_SDK_CALL(dispatch_after, r4, dispatch_main_q, __global_block_0x1c9b18, arg3);
    return dispatch_main_q;
}

// [0x1c9ab0..0x1c9b18] // Refs: DAIConfig, DAIVideoExtractor
DYVal hook_or_fn_0x1c9ab0(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5;
    DYVal v0;
    r1 = [DAIConfig shared];
    r2 = [(id)r1 recallGuardEnabled];
    if (!r2) goto label_0x1c9b04;
    r3 = hook_or_fn_0x1c8d50(r2, arg1, arg2, arg3);
    if (!r3) goto label_0x1c9b10;
    r4 = [DAIVideoExtractor activeKeyWindow];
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
    r1 = [(id)arg0 isHidden];
    if (arg1 > 14) goto label_0x1c9d14;
    if ((r1 & 1)) goto label_0x1c9d14;
    r2 = [UITableView class];
    r3 = DY_SDK_CALL(objc_opt_isKindOfClass, arg0, r2, v30, arg3);
    if (!(r3 & 1)) goto label_0x1c9c04;
    r4 = [(id)arg0 visibleCells];
    r5 = [(id)r4 countByEnumeratingWithState:&local_0x80 objects:(v29 - 0xe0) count:16];
    if (!r5) goto label_0x1c9d10;

label_0x1c9b94: ;

label_0x1c9b98: ;
    if ((*v8) == TKKSChatBackingState) goto label_0x1c9ba8;
    r6 = DY_SDK_CALL(objc_enumerationMutation, r4);
    r7 = [(*v8)[0] class];
    r8 = DY_SDK_CALL(NSStringFromClass, r7);
    r9 = [(id)r8 hasPrefix:@"AWEIM"];
    if ((r9 & 1)) goto label_0x1c9bdc;
    r10 = [(id)r8 hasPrefix:@"IESIM"];
    if ((r10 & 1)) goto label_0x1c9bdc;
    r11 = [(id)r8 containsString:@"Message"];
    if (!r11) goto label_0x1c9be4;

label_0x1c9bdc: ;
    r12 = hook_or_fn_0x1c8104((*v8)[0]);
    if ((0 + 1) < r5) goto label_0x1c9b98;
    r13 = [(id)r4 countByEnumeratingWithState:&local_0x80 objects:(v29 - 0xe0) count:16];
    if (r13) goto label_0x1c9b94;
    goto label_0x1c9d10;

label_0x1c9c04: ;
    r14 = [UICollectionView class];
    r15 = DY_SDK_CALL(objc_opt_isKindOfClass, arg0, r14);
    if (!(r15 & 1)) goto label_0x1c9cb8;
    r16 = [(id)arg0 visibleCells];
    r17 = [(id)r16 countByEnumeratingWithState:&local_0x40 objects:&local_0x140 count:16];
    if (!r17) goto label_0x1c9d10;

label_0x1c9c48: ;
    if ((*v8) == @selector(iconOnlyMode)) goto label_0x1c9c58;
    r18 = DY_SDK_CALL(objc_enumerationMutation, r16);

label_0x1c9c58: ;
    r19 = [v8[0] class];
    r20 = DY_SDK_CALL(NSStringFromClass, r19);
    r21 = [(id)r20 hasPrefix:@"AWEIM"];
    if ((r21 & 1)) goto label_0x1c9c90;
    r22 = [(id)r20 hasPrefix:@"IESIM"];
    if ((r22 & 1)) goto label_0x1c9c90;
    r23 = [(id)r20 containsString:@"Message"];
    if (!r23) goto label_0x1c9c98;

label_0x1c9c90: ;
    r24 = hook_or_fn_0x1c8104(v8[0]);
    if ((0 + 1) < r17) goto label_0x1c9c4c;
    r25 = [(id)r16 countByEnumeratingWithState:&local_0x40 objects:&local_0x140 count:16];
    if (r25) goto label_0x1c9c48;
    goto label_0x1c9d10;
    r26 = [(id)arg0 subviews];
    r27 = [(id)r26 countByEnumeratingWithState:&local_0x0 objects:&local_0xc0 count:16];
    if (!r27) goto label_0x1c9d10;

label_0x1c9cdc: ;
    if ((*v8) == (*v8)) goto label_0x1c9cec;
    r28 = DY_SDK_CALL(objc_enumerationMutation, r26);
    r29 = hook_or_fn_0x1c9b20((*v8)[0], 0x786cc9);
    if ((0 + 1) < r27) goto label_0x1c9ce0;
    r30 = [(id)r26 countByEnumeratingWithState:&local_0x0 objects:&local_0xc0 count:16];
    if (r30) goto label_0x1c9cdc;
    if ((*stack_chk_guard) != (*v8)) goto label_0x1c9d2c;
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
    r1 = DY_SDK_CALL(NSSelectorFromString, @"content", arg1, arg2, arg3);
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
    r1 = [NSDictionary class];
    r2 = DY_SDK_CALL(objc_opt_isKindOfClass, arg0, r1, arg2, arg3);
    if (!(r2 & 1)) goto label_0x1c9e6c;
    r3 = [(id)arg0 count];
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
    r3 = [(id)arg1 copy];
    r4 = DY_SDK_CALL(objc_setAssociatedObject, arg0, 0x5c2818, r3, 3);
    r5 = [NSMutableSet set];
    r6 = hook_or_fn_0x1c8db8(arg0, r5, r3, 3);
    r7 = hook_or_fn_0x1ca074(arg0, r5, r3, 3);
    r8 = [(id)r7 length];
    if (!r8) goto label_0x1c9f00;
    r9 = [(id)r5 addObject:r7];
    r10 = [(id)r5 count];
    if (!r10) goto label_0x1c9f50;
    r11 = DY_SDK_CALL(dispatch_sync, g_data_0x88d6f0, &local_0x0, r7, 3);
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
    r1 = DY_SDK_CALL(objc_getAssociatedObject, arg0, 0x5c2819, arg2, arg3);
    r2 = [(id)r1 boolValue];
    if (!(r2 & 1)) goto label_0x1c9fb4;
    goto label_0x1ca04c;

label_0x1c9fac: ;
    goto label_0x1ca050;

label_0x1c9fb4: ;
    r3 = hook_or_fn_0x1ca074(arg0);
    r4 = [(id)r3 length];
    if (!r4) goto label_0x1ca038;
    r5 = [(id)r3 length];
    if (!r5) goto label_0x1ca040;
    r6 = hook_or_fn_0x1c615c(r5);
    r7 = DY_SDK_CALL(dispatch_sync, g_data_0x88d6f0, &local_0x0);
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
    return [(id)g_data_0x88d700 unionSet:arg0[0x20]];
}

// [0x1ca074..0x1ca1c4] // Refs: NSString
DYVal hook_or_fn_0x1ca074(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12, r13;
    r1 = hook_or_fn_0x1c8fc8(arg0, @"serverMessageID", arg2, arg3);
    r2 = hook_or_fn_0x1c994c(r1, @"serverMessageID", arg2, arg3);
    r3 = [(id)r2 length];
    if (!r3) goto label_0x1ca0cc;
    r4 = [(id)r2 isEqualToString:@"0"];
    if (!(r4 & 1)) goto label_0x1ca124;

label_0x1ca0cc: ;
    r5 = hook_or_fn_0x1c8fc8(arg0, @"identifier");
    r6 = hook_or_fn_0x1c994c(r5, @"identifier");
    r7 = [(id)r6 length];
    if (!r7) goto label_0x1ca148;
    r8 = [NSString stringWithFormat:@"i:%@"];
    goto label_0x1ca1ac;
    r9 = [NSString stringWithFormat:@"s:%@"];
    goto label_0x1ca1b0;

label_0x1ca148: ;
    r10 = hook_or_fn_0x1c8fc8(arg0, @"messageID");
    r11 = hook_or_fn_0x1c994c(r10, @"messageID");
    r12 = [(id)r11 length];
    if (!r12) goto label_0x1ca1a0;
    r13 = [NSString stringWithFormat:@"m:%@"];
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
    r1 = [(id)g_data_0x88d700 containsObject:arg0[0x20]];
    *(arg0[0x28][0x8] + 0x18) = r1;
    return r1;
}

// [0x1ca1f4..0x1ca31c]
DYVal hook_or_fn_0x1ca1f4(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12;
    DYVal local_0x0, local_0x48;
    DYVal stack_chk_guard, v8;
    r1 = [arg0[0x20] countByEnumeratingWithState:&local_0x0 objects:&local_0x48 count:16];
    if (!r1) goto label_0x1ca25c;

label_0x1ca224: ;
    if ((*v8) == (*(*stack_chk_guard))) goto label_0x1ca234;
    r2 = DY_SDK_CALL(objc_enumerationMutation, arg0[0x20]);

label_0x1ca234: ;
    r3 = [(id)g_data_0x88d6f8 setObject:arg0[0x28] forKeyedSubscript:v8[0]];
    if ((0 + 1) < r1) goto label_0x1ca228;
    r4 = [arg0[0x20] countByEnumeratingWithState:&local_0x0 objects:&local_0x48 count:16];
    if (r4) goto label_0x1ca224;
    r5 = [(id)g_data_0x88d6f8 count];
    if (r5 < 0x3b7) goto label_0x1ca2dc;
    r6 = [(id)g_data_0x88d6f8 allKeys];
    r7 = [(id)r6 count];

label_0x1ca29c: ;
    if ((((r7 > 0x28a) ? r7 : 650) - 0x28a) == 0) goto label_0x1ca2d8;
    r8 = [(id)r6 objectAtIndexedSubscript:0];
    r9 = [(id)g_data_0x88d700 containsObject:r8];
    if ((r9 & 1)) goto label_0x1ca2cc;
    r10 = [(id)g_data_0x88d6f8 removeObjectForKey:r8];
    goto label_0x1ca29c;

label_0x1ca2dc: ;
    if ((g_data_0x88be19 & 1)) goto label_0x1ca308;
    g_data_0x88be19 = 1;
    r11 = DY_SDK_CALL(dispatch_time, 0, 0x14dc9380);
    r12 = DY_SDK_CALL(dispatch_after, r11, g_data_0x88d6f0, __global_block_0x1ca31c);
    if ((*stack_chk_guard) != 0x88d000) goto label_0x1ca318;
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
    r1 = [NSString class];
    r2 = DY_SDK_CALL(objc_opt_isKindOfClass, arg0, r1, arg2, arg3);
    if (!(r2 & 1)) goto label_0x1ca36c;
    r3 = [(id)arg0 isEqualToString:@"Recall Content Hided"];
    goto label_0x1ca3c0;
    r4 = [NSDictionary class];
    r5 = DY_SDK_CALL(objc_opt_isKindOfClass, arg0, r4, @"Recall Content Hided", arg3);
    if (!(r5 & 1)) goto label_0x1ca3bc;
    r6 = [(id)arg0 objectForKeyedSubscript:@"text"];
    r7 = [r3[0xb88] class];
    r8 = DY_SDK_CALL(objc_opt_isKindOfClass, r6, r7, @"text", arg3);
    if (!(r8 & 1)) goto label_0x1ca3b8;
    r9 = [(id)r6 isEqualToString:@"Recall Content Hided"];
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
    r1 = [DAIConfig shared];
    r2 = [(id)r1 recallGuardEnabled];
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
    r1 = DY_SDK_CALL(NSSelectorFromString, @"recalled", arg1, arg2, arg3);
    r2 = (g_data_0x88d738)(arg0, r1, arg2, arg3);
    goto label_0x1ca54c;

label_0x1ca504: ;
    goto label_0x1ca54c;

label_0x1ca50c: ;
    r3 = hook_or_fn_0x1c8fc8(arg0, @"recalled");
    r4 = DY_SDK_CALL(objc_opt_respondsToSelector, r3, @selector(boolValue));
    if (!(r4 & 1)) goto label_0x1ca544;
    r5 = [(id)r3 boolValue];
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
    r1 = DY_SDK_CALL(objc_getAssociatedObject, arg0, 0x5c2818, arg2, arg3);
    r2 = hook_or_fn_0x1c9e34(r1, 0x5c2818, arg2, arg3);
    if (!r2) goto label_0x1ca5b0;
    goto label_0x1ca698;

label_0x1ca5a8: ;
    goto label_0x1ca69c;
    r3 = [NSMutableSet set];
    r4 = hook_or_fn_0x1c8db8(arg0, r3);
    r5 = hook_or_fn_0x1ca074(arg0, r3);
    r6 = [(id)r5 length];
    if (!r6) goto label_0x1ca5e4;
    r7 = [(id)r3 addObject:r5];
    r8 = [(id)r3 count];
    if (!r8) goto label_0x1ca674;
    r9 = hook_or_fn_0x1c615c(r8, r3, r5);
    r10 = DY_SDK_CALL(dispatch_sync, g_data_0x88d6f0, &local_0x0, r5);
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
    r3 = DY_SDK_CALL(objc_setAssociatedObject, arg0, 0x5c2819, kCFBooleanTrue, 1);
    r4 = [NSMutableSet set];
    r5 = hook_or_fn_0x1c8db8(arg0, r4, kCFBooleanTrue, 1);
    r6 = hook_or_fn_0x1ca074(arg0, r4, kCFBooleanTrue, 1);
    r7 = [(id)r6 length];
    if (r7) goto label_0x1ca750;
    r8 = [NSString stringWithFormat:@"ptr:%p"];
    r9 = hook_or_fn_0x1c672c(r8, r4, @"ptr:%p", 1);
    r10 = [NSString stringWithFormat:@"ptr:%p"];
    r11 = [(id)r4 addObject:r10];
    r12 = hook_or_fn_0x1c9e34(arg1, r4, r10, 1);
    if (!r12) goto label_0x1ca794;
    goto label_0x1ca7a8;

label_0x1ca794: ;
    r13 = hook_or_fn_0x1ca55c(arg0);
    r14 = hook_or_fn_0x1c9e34(r13);
    if (!r14) goto label_0x1ca7c8;
    r15 = [(id)r13 copy];
    r16 = DY_SDK_CALL(objc_setAssociatedObject, arg0, 0x5c2818, r15, 3);
    r17 = [NSDictionary class];
    r18 = DY_SDK_CALL(objc_opt_isKindOfClass, r13, r17, r15, 3);
    if (!(r18 & 1)) goto label_0x1cac64;
    r19 = [(id)r13 objectForKeyedSubscript:@"text"];
    r20 = hook_or_fn_0x1c994c(r19, r17, @"text", 3);
    r21 = [(id)r20 length];
    if (!r21) goto label_0x1ca820;
    r22 = [(id)r20 isEqualToString:@"Recall Content Hided"];
    if (!(r22 & 1)) goto label_0x1ca938;
    r23 = [@[@"title", @"item_title", @"desc", @"content_title", @"aweType_desc", @"display_name", @"hint"] countByEnumeratingWithState:&local_0x90 objects:&local_0xd0 count:16];
    if (!r23) goto label_0x1ca8b0;

label_0x1ca84c: ;

label_0x1ca850: ;
    if ((*v8) == @selector(iconOnlyMode)) goto label_0x1ca860;
    r24 = DY_SDK_CALL(objc_enumerationMutation, @[@"title", @"item_title", @"desc", @"content_title", @"aweType_desc", @"display_name", @"hint"]);

label_0x1ca860: ;
    r25 = [(id)r13 objectForKeyedSubscript:v8[0]];
    r26 = hook_or_fn_0x1c994c(r25, v8[0]);
    r27 = [(id)r26 length];
    if (r27) goto label_0x1ca914;
    if ((0 + 1) < r23) goto label_0x1ca850;
    r28 = [@[@"title", @"item_title", @"desc", @"content_title", @"aweType_desc", @"display_name", @"hint"] countByEnumeratingWithState:&local_0x90 objects:&local_0xd0 count:16];
    if (r28) goto label_0x1ca84c;

label_0x1ca8b0: ;
    r29 = [(id)r13 objectForKeyedSubscript:@"display_name"];
    if (r29) goto label_0x1ca904;
    r30 = [(id)r13 objectForKeyedSubscript:@"animate_url"];
    if (r30) goto label_0x1ca904;
    r31 = [(id)r13 objectForKeyedSubscript:@"static_url"];
    if (!r31) goto label_0x1ca948;

label_0x1ca904: ;

label_0x1ca908: ;
    goto label_0x1ca940;

label_0x1ca914: ;
    r32 = [NSString stringWithFormat:@"[卡片/分享] %@"];
    goto label_0x1ca940;
    goto label_0x1cac6c;

label_0x1ca948: ;
    r33 = [(id)r13 objectForKeyedSubscript:@"sticker_id"];
    if (!((r33 == 0) & 1)) goto label_0x1ca908;
    r34 = [(id)r13 objectForKeyedSubscript:@"resource_url"];
    if (r34) goto label_0x1ca9c4;
    r35 = [(id)r13 objectForKeyedSubscript:@"md5"];
    if (r35) goto label_0x1ca9c4;
    r36 = [(id)r13 objectForKeyedSubscript:@"origin_url"];
    if (!r36) goto label_0x1ca9d4;

label_0x1ca9c4: ;

label_0x1ca9c8: ;
    goto label_0x1ca940;

label_0x1ca9d4: ;
    r37 = [(id)r13 objectForKeyedSubscript:@"image_url"];
    if (!((r37 == 0) & 1)) goto label_0x1ca9c8;
    r38 = [(id)r13 objectForKeyedSubscript:@"video_id"];
    if (r38) goto label_0x1caa50;
    r39 = [(id)r13 objectForKeyedSubscript:@"cover_url"];
    if (r39) goto label_0x1caa50;
    r40 = [(id)r13 objectForKeyedSubscript:@"aweme_id"];
    if (!r40) goto label_0x1caaf4;

label_0x1caa50: ;

label_0x1caa54: ;
    r41 = [(id)r13 objectForKeyedSubscript:@"aweme_id"];
    if (r41) goto label_0x1caa90;
    r42 = [(id)r13 objectForKeyedSubscript:@"itemId"];

label_0x1caa90: ;
    r43 = hook_or_fn_0x1c994c(r42);
    if (!(r41 == 0)) goto label_0x1caab4;
    r44 = [(id)r43 length];
    if (!r44) goto label_0x1caae4;
    r45 = [NSString stringWithFormat:@"[分享视频 #%@]"];
    goto label_0x1caaec;

label_0x1caae4: ;
    goto label_0x1ca940;

label_0x1caaf4: ;
    r46 = [(id)r13 objectForKeyedSubscript:@"itemId"];
    if (!((r46 == 0) & 1)) goto label_0x1caa54;
    r47 = [(id)r13 objectForKeyedSubscript:@"duration"];
    if (r47) goto label_0x1cab54;
    r48 = [(id)r13 objectForKeyedSubscript:@"skey"];
    if (!r48) goto label_0x1cab64;

label_0x1cab54: ;

label_0x1cab58: ;
    goto label_0x1ca940;

label_0x1cab64: ;
    r49 = [(id)r13 objectForKeyedSubscript:@"voice_url"];
    if (!((r49 == 0) & 1)) goto label_0x1cab58;
    r50 = [NSJSONSerialization isValidJSONObject:r13];
    if (!r50) goto label_0x1cac60;
    r51 = [NSJSONSerialization dataWithJSONObject:r13 options:0 error:0];
    r52 = [(id)r51 length];
    if (!r52) goto label_0x1cac30;
    r53 = [[NSString alloc] initWithData:r51 encoding:4];
    r54 = [(id)r53 length];
    if (r54 < 0x8d) goto label_0x1cac14;
    r55 = [(id)r53 substringToIndex:140];
    r56 = [(id)r55 stringByAppendingString:@"…"];

label_0x1cac14: ;
    goto label_0x1cac30;

label_0x1cac30: ;
    if (((r52 == 0) & 1)) goto label_0x1cac64;
    goto label_0x1cac6c;
    goto label_0x1cac50;
    goto label_0x1cac50;
    if (w1 != 1) goto label_0x1caf0c;
    r57 = DY_SDK_CALL(objc_begin_catch, r20);
    r58 = DY_SDK_CALL(objc_end_catch, r57);

label_0x1cac64: ;
    r59 = hook_or_fn_0x1c8fc8(arg0, @"sender");
    r60 = hook_or_fn_0x1c994c(r59, @"sender");
    r61 = hook_or_fn_0x1c8fc8(arg0, @"belongingConversationIdentifier");
    if (r61) goto label_0x1cacdc;
    r62 = hook_or_fn_0x1c8fc8(arg0, @"conversationID");

label_0x1cacdc: ;
    r63 = hook_or_fn_0x1c994c(r62);
    if (!(r61 == 0)) goto label_0x1cad00;
    r64 = [[NSDateFormatter alloc] init];
    r65 = [(id)r64 setDateFormat:@"MM-dd HH:mm:ss"];
    r66 = [NSDate date];
    r67 = [(id)r64 stringFromDate:r66];
    r68 = hook_or_fn_0x1c9e34(r13, r66);
    r69 = [(id)r4 allObjects];
    r70 = DY_SDK_CALL(dispatch_sync, g_data_0x88d6f0, &local_0x20, r66);
    if (&local_0x90[0x18] != 1) goto label_0x1cae64;
    r71 = [DAIConfig shared];
    r72 = [(id)r71 recallShowToast];
    if (!r72) goto label_0x1cae60;
    r73 = DY_SDK_CALL(dispatch_async, dispatch_main_q, &local_0xd0, r66);

label_0x1cae64: ;
    r74 = hook_or_fn_0x1c9a58();
    r75 = __Block_object_dispose(&local_0x90, 8);
    if ((*stack_chk_guard) != v8) goto label_0x1caef4;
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
    r2 = DY_SDK_CALL(objc_opt_respondsToSelector, r1, @selector(boolValue), arg2, arg3);
    if (!(r2 & 1)) goto label_0x1caf70;
    r3 = [(id)r1 boolValue];
    if (!(r3 & 1)) goto label_0x1caf70;
    goto label_0x1cb1a8;

label_0x1caf70: ;
    r4 = hook_or_fn_0x1c8fc8(arg0, @"sender");
    r5 = hook_or_fn_0x1c994c(r4, @"sender");
    r6 = [(id)r5 length];
    if (!r6) goto label_0x1cb194;
    r7 = [@[@"AWEUserService", @"DYUserServiceImp", @"AWEAccountManager"] countByEnumeratingWithState:&local_0x70 objects:(v29 - 0xe0) count:16];
    if (!r7) goto label_0x1cb160;

label_0x1cafe0: ;
    if ((*v8) == (*r7)) goto label_0x1cb004;
    r8 = DY_SDK_CALL(objc_enumerationMutation, @[@"AWEUserService", @"DYUserServiceImp", @"AWEAccountManager"]);

label_0x1cb004: ;
    if (!DY_SDK_CALL(NSClassFromString, v8[v10])) goto label_0x1cb138;
    r9 = [@[@"sharedService", @"sharedInstance", @"defaultService", @"sharedManager"] countByEnumeratingWithState:&local_0x30 objects:&local_0xb0 count:16];
    if (!r9) goto label_0x1cb138;

label_0x1cb034: ;
    if ((*v8) == (*v8)) goto label_0x1cb044;
    r10 = DY_SDK_CALL(objc_enumerationMutation, @[@"sharedService", @"sharedInstance", @"defaultService", @"sharedManager"]);

label_0x1cb044: ;
    r11 = DY_SDK_CALL(NSSelectorFromString, v8[0]);
    r12 = DY_SDK_CALL(objc_opt_respondsToSelector, DY_SDK_CALL(NSClassFromString, v8[v10]), r11);
    if (!(r12 & 1)) goto label_0x1cb108;
    r13 = objc_msgSend(DY_SDK_CALL(NSClassFromString, v8[v10]), r11, v2);
    if (!r13) goto label_0x1cb108;
    r14 = hook_or_fn_0x1c8fc8(r13, @"currentLoginUser");
    if (!r14) goto label_0x1cb0a0;
    goto label_0x1cb0bc;

label_0x1cb0a0: ;
    r15 = hook_or_fn_0x1c8fc8(r13, @"currentUser");
    r16 = hook_or_fn_0x1c8fc8(r15, @"userID");
    r17 = hook_or_fn_0x1c994c(r16, @"userID");
    r18 = [(id)r17 length];
    if (!r18) goto label_0x1cb0fc;
    r19 = [(id)r17 isEqualToString:@"0"];
    if (!r19) goto label_0x1cb174;
    if ((0 + 1) < r9) goto label_0x1cb038;
    goto label_0x1cb128;
    if (@"userID" != 1) goto label_0x1cb1cc;
    r20 = DY_SDK_CALL(objc_begin_catch, r13, @"userID", @"0");
    r21 = DY_SDK_CALL(objc_end_catch, r20, @"userID", @"0");
    goto label_0x1cb108;
    r22 = [@[@"sharedService", @"sharedInstance", @"defaultService", @"sharedManager"] countByEnumeratingWithState:&local_0x30 objects:&local_0xb0 count:16];
    if (r22) goto label_0x1cb034;

label_0x1cb138: ;
    if ((v10 + 1) < v8) goto label_0x1cafe4;
    r23 = [@[@"AWEUserService", @"DYUserServiceImp", @"AWEAccountManager"] countByEnumeratingWithState:&local_0x70 objects:(v29 - 0xe0) count:16];
    if (r23) goto label_0x1cafe0;

label_0x1cb160: ;
    goto label_0x1cb17c;

label_0x1cb16c: ;
    goto label_0x1cb1ac;
    r24 = [@"" length];
    if (!r24) goto label_0x1cb19c;
    r25 = [(id)r5 isEqualToString:@""];
    goto label_0x1cb1a0;

label_0x1cb194: ;
    goto label_0x1cb1a4;

label_0x1cb19c: ;
    if ((*stack_chk_guard) != v8) goto label_0x1cb1c8;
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
    r1 = [arg0[0x20] countByEnumeratingWithState:&local_0x90 objects:(v29 - 0xe0) count:16];
    if (!r1) goto label_0x1cb254;

label_0x1cb210: ;
    if ((*v8) == (*(*stack_chk_guard))) goto label_0x1cb220;
    r2 = DY_SDK_CALL(objc_enumerationMutation, arg0[0x20]);
    r3 = [(id)g_data_0x88d710 containsObject:(*v8)[0]];
    if ((r3 & 1)) goto label_0x1cb25c;
    r4 = [(id)g_data_0x88d700 containsObject:(*v8)[0]];
    if ((r4 & 1)) goto label_0x1cb25c;
    if ((0 + 1) < r1) goto label_0x1cb214;
    r5 = [arg0[0x20] countByEnumeratingWithState:&local_0x90 objects:(v29 - 0xe0) count:16];
    if (r5) goto label_0x1cb210;

label_0x1cb254: ;
    goto label_0x1cb260;
    r6 = [arg0[0x20] countByEnumeratingWithState:&local_0x50 objects:&local_0x1b0 count:16];
    if (!r6) goto label_0x1cb2cc;

label_0x1cb288: ;
    if ((*v8) == (*1)) goto label_0x1cb298;
    r7 = DY_SDK_CALL(objc_enumerationMutation, arg0[0x20]);

label_0x1cb298: ;
    r8 = [(id)g_data_0x88d700 addObject:v8[0]];
    r9 = [(id)g_data_0x88d710 addObject:v8[0]];
    if ((0 + 1) < r6) goto label_0x1cb28c;
    r10 = [arg0[0x20] countByEnumeratingWithState:&local_0x50 objects:&local_0x1b0 count:16];
    if (r10) goto label_0x1cb288;
    r11 = [NSString class];
    r12 = DY_SDK_CALL(objc_opt_isKindOfClass, arg0[0x28], r11, &local_0x50, &local_0x1b0);
    if (!(r12 & 1)) goto label_0x1cb300;
    r13 = [arg0[0x28] length];
    if (!r13) goto label_0x1cb300;
    r14 = [arg0[0x28] hasPrefix:@"["];
    if ((r14 & 1)) goto label_0x1cb300;
    r15 = [(id)g_data_0x88d708 addObject:arg0[0x28]];

label_0x1cb300: ;
    if (arg0[0x68] != 1) goto label_0x1cb31c;
    r16 = [(id)g_data_0x88d6f8 setObject:v2 forKeyedSubscript:v3];
    r17 = NSUserDefaults.standardUserDefaults;
    r18 = [(id)r17 arrayForKey:@"dai_v45_recall_archive_list"];
    r19 = [(id)r18 mutableCopy];
    if (!r19) goto label_0x1cb358;
    goto label_0x1cb36c;
    r20 = [NSMutableArray array];
    r21 = [(id)r20 count];
    if (0 >= r21) goto label_0x1cb5e8;
    r22 = [(id)r20 objectAtIndexedSubscript:0];
    r23 = [NSDictionary class];
    r24 = DY_SDK_CALL(objc_opt_isKindOfClass, r22, r23, 0);
    if (!(r24 & 1)) goto label_0x1cb47c;
    r25 = [(id)r22 objectForKeyedSubscript:@"msgKey"];
    r26 = [(id)r25 isEqualToString:arg0[0x30]];
    if ((r26 & 1)) goto label_0x1cb490;
    r27 = [(id)r22 objectForKeyedSubscript:@"allIds"];
    r28 = [NSArray class];
    r29 = DY_SDK_CALL(objc_opt_isKindOfClass, r27, r28, @"allIds");
    if (!(r29 & 1)) goto label_0x1cb47c;
    r30 = [(id)r22 objectForKeyedSubscript:@"allIds"];
    r31 = [(id)r30 countByEnumeratingWithState:&local_0x10 objects:&local_0x130 count:16];
    if (!r31) goto label_0x1cb470;

label_0x1cb428: ;
    if ((*v8) == @selector(iconOnlyMode)) goto label_0x1cb43c;
    r32 = DY_SDK_CALL(objc_enumerationMutation, r30);

label_0x1cb43c: ;
    r33 = [arg0[0x40] containsObject:v8[0]];
    if (r33) goto label_0x1cb488;
    if ((0 + 1) < r31) goto label_0x1cb430;
    r34 = [(id)r30 countByEnumeratingWithState:&local_0x10 objects:&local_0x130 count:16];
    if (r34) goto label_0x1cb428;
    goto label_0x1cb384;
    r35 = [(id)r22 mutableCopy];
    r36 = [(id)r22 objectForKeyedSubscript:@"summary"];
    r37 = [(id)r36 hasPrefix:@"["];
    if (!r37) goto label_0x1cb4dc;
    r38 = [arg0[0x28] hasPrefix:@"["];
    if ((r38 & 1)) goto label_0x1cb4e0;
    r39 = [(id)r35 setObject:arg0[0x28] forKeyedSubscript:@"summary"];
    goto label_0x1cb4e0;
    r40 = [NSMutableSet setWithArray:arg0[0x20]];
    r41 = [(id)r22 objectForKeyedSubscript:@"allIds"];
    r42 = [(id)g_data_0x787b30 class];
    r43 = DY_SDK_CALL(objc_opt_isKindOfClass, r41, r42, @"allIds", @"summary");
    if (!(r43 & 1)) goto label_0x1cb53c;
    r44 = [(id)r22 objectForKeyedSubscript:@"allIds"];
    r45 = [(id)r40 addObjectsFromArray:r44];

label_0x1cb53c: ;
    r46 = [(id)r40 allObjects];
    r47 = [(id)r35 setObject:r46 forKeyedSubscript:@"allIds"];
    r48 = [(id)r20 setObject:r35 atIndexedSubscript:(0 + 1)];

label_0x1cb580: ;
    r49 = [(id)r17 setObject:r20 forKey:@"dai_v45_recall_archive_list"];
    if (!(v9 & 1)) goto label_0x1cb5a4;
    if (arg0[0x68]) goto label_0x1cb5b8;
    goto label_0x1cb6e4;

label_0x1cb5a4: ;
    if (!w8) goto label_0x1cb6e4;
    *(arg0[0x60][0x8] + 0x18) = 1;
    if (!(arg0[0x68] & 1)) goto label_0x1cb6e4;

label_0x1cb5b8: ;
    r50 = [(id)r17 dictionaryForKey:@"dai_v45_recall_content_cache"];
    r51 = [(id)r50 mutableCopy];
    if (!r51) goto label_0x1cb654;
    goto label_0x1cb668;

label_0x1cb5e8: ;
    if (arg0[0x68] != 1) goto label_0x1cb700;
    r52 = [(id)v0 length];
    if (!r52) goto label_0x1cb710;
    goto label_0x1cb718;
    r53 = [NSMutableDictionary dictionary];
    r54 = hook_or_fn_0x1c69f8(arg0[0x38]);
    r55 = [(id)r53 setObject:r54 forKeyedSubscript:arg0[0x30]];
    r56 = [(id)r53 count];
    if (r56 < 61) goto label_0x1cb6d0;
    r57 = [(id)r53 allKeys];
    r58 = [(id)r57 firstObject];
    if (!r58) goto label_0x1cb6d0;
    r59 = [(id)r53 removeObjectForKey:r58];
    goto label_0x1cb68c;

label_0x1cb6d0: ;
    r60 = [(id)r17 setObject:r53 forKey:@"dai_v45_recall_content_cache"];
    if ((*stack_chk_guard) != v8) goto label_0x1cb790;
    return r17;

label_0x1cb700: ;
    goto label_0x1cb580;

label_0x1cb710: ;

label_0x1cb718: ;
    r61 = [r51[0xc18] dictionaryWithObjects:&local_0x100 forKeys:&local_0xd0 count:6];
    r62 = [(id)r20 insertObject:r61 atIndex:0];
    r63 = [(id)r20 count];
    if (r63 < 0x65) goto label_0x1cb57c;
    r64 = [(id)r20 removeLastObject];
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
    r1 = [((arg0[0x20] == 0) ? @"[消息]" : arg0[0x20]) length];
    if (r1 < 37) goto label_0x1cb7fc;
    r2 = [((arg0[0x20] == 0) ? @"[消息]" : arg0[0x20]) substringToIndex:36];
    r3 = [(id)r2 stringByAppendingString:@"…"];

label_0x1cb7fc: ;
    r4 = [DAIVideoExtractor activeKeyWindow];
    r5 = [(id)r4 windowScene];
    r6 = [DKPromptContent new];
    r7 = [(id)r6 setTone:1];
    r8 = [(id)r6 setTitle:@"已拦截对方撤回"];
    r9 = [(id)r6 setSubtitle:r3];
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
    r1 = [arg0[0x20] countByEnumeratingWithState:&local_0x0 objects:&local_0x48 count:16];
    if (!r1) goto label_0x1cb908;

label_0x1cb8b4: ;
    if ((*v8) == (*(*stack_chk_guard))) goto label_0x1cb8c4;
    r2 = DY_SDK_CALL(objc_enumerationMutation, arg0[0x20]);
    r3 = [(id)g_data_0x88d6f8 objectForKeyedSubscript:(*v8)[0]];
    r4 = hook_or_fn_0x1c9e34(r3, (*v8)[0]);
    if (r4) goto label_0x1cb8fc;
    if ((0 + 1) < r1) goto label_0x1cb8b8;
    r5 = [arg0[0x20] countByEnumeratingWithState:&local_0x0 objects:&local_0x48 count:16];
    if (r5) goto label_0x1cb8b4;
    goto label_0x1cb908;
    *(arg0[0x28][0x8] + 0x28) = r3;
    if ((*stack_chk_guard) != arg0[0x28][0x8]) goto label_0x1cb91c;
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
    r1 = DY_SDK_CALL(object_getClass, arg0);
    if (!r1) goto label_0x1cba44;
    r2 = DY_SDK_CALL(class_copyMethodList, r1, &local_0xc);

label_0x1cb990: ;
    if (0 >= 0) goto label_0x1cb9c4;
    r3 = DY_SDK_CALL(method_getName, r2[0]);
    if (r3 != arg1) goto label_0x1cb990;
    r4 = DY_SDK_CALL(free, r2);
    if (!arg2) goto label_0x1cb9cc;
    r5 = DY_SDK_CALL(class_getClassMethod, arg0, arg1);
    goto label_0x1cb9d0;
    r6 = DY_SDK_CALL(free, r2, arg1);
    goto label_0x1cba44;

label_0x1cb9cc: ;
    r7 = DY_SDK_CALL(class_getInstanceMethod);

label_0x1cb9d0: ;
    if (!v0) goto label_0x1cba44;
    r8 = DY_SDK_CALL(strlen, v4);
    r9 = DY_SDK_CALL(method_getNumberOfArguments, v0);
    if (r9 != (r8 + 2)) goto label_0x1cba44;
    r10 = DY_SDK_CALL(method_copyReturnType, v0);
    r11 = hook_or_fn_0x1cbb0c(r10, arg3);
    r12 = DY_SDK_CALL(free, r10, arg3);
    if (!r11) goto label_0x1cba44;

label_0x1cba14: ;
    if (!r8) goto label_0x1cba54;
    r13 = DY_SDK_CALL(method_copyArgumentType, v0, 2);
    r14 = hook_or_fn_0x1cbb0c(r13, 2);
    r15 = DY_SDK_CALL(free, r13, 2);
    if ((r14 & 1)) goto label_0x1cba14;

label_0x1cba44: ;

label_0x1cba48: ;
    return 0;
    r16 = hook_or_fn_0x1cbc3c(arg0, arg1, arg2);
    r17 = DY_SDK_CALL(os_unfair_lock_lock, 0x88bfac, arg1, arg2);
    r18 = [(id)g_data_0x88d780 objectForKeyedSubscript:r16];
    if (!r18) goto label_0x1cba9c;
    r19 = [(id)r18 pointerValue];
    goto label_0x1cbae4;
    r20 = DY_SDK_CALL(method_getImplementation, v0, arg1, r16);
    if (!r20) goto label_0x1cbae4;
    if (r20 == v5) goto label_0x1cbae4;
    r21 = [NSValue valueWithPointer:r20];
    r22 = [(id)g_data_0x88d780 setObject:r21 forKeyedSubscript:r16];
    DY_SDK_CALL(method_setImplementation, v0, v5, r21, r16);
    r23 = DY_SDK_CALL(os_unfair_lock_unlock, 0x88bfac, v5, r21, r16);
    goto label_0x1cba48;

label_0x1cbaf4: ;
    r24 = DY_SDK_CALL(dispatch_once, 0x88d788, __global_block_0x1cbcb4);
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
    if (((*v0) - 0x4e) == 36) goto label_0x1cbb48;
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
    r1 = DY_SDK_CALL(strstr);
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
    r1 = DY_SDK_CALL(NSStringFromClass, arg0, arg1, arg2, arg3);
    r2 = DY_SDK_CALL(NSStringFromSelector, arg1, arg1, arg2, arg3);
    r3 = [NSString stringWithFormat:@"%@|%@|%d"];
    return r3;
}

// [0x1cbcb4..0x1cbce8] // GlobalBlock struct @ 0x740868 | Refs: NSMutableDictionary
DYVal __global_block_invoke_0x1cbcb4(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1;
    r1 = [NSMutableDictionary dictionary];
    g_data_0x88d780 = r1;
    return g_data_0x88d780;
}

// [0x1cbce8..0x1cbd80]
DYVal hook_or_fn_0x1cbce8(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6;
    if (!arg0) goto label_0x1cbd74;
    if (!arg1) goto label_0x1cbd74;
    if (!g_data_0x88d780) goto label_0x1cbd74;
    r1 = DY_SDK_CALL(os_unfair_lock_lock, 0x88bfac, arg1, arg2, arg3);
    if (!arg0) goto label_0x1cbd5c;

label_0x1cbd20: ;
    r2 = hook_or_fn_0x1cbc3c(arg0, arg1, 0);
    r3 = [(id)g_data_0x88d780 objectForKeyedSubscript:r2];
    if (r3) goto label_0x1cbd64;
    r4 = DY_SDK_CALL(class_getSuperclass, arg0, arg1, r2);
    if (r4) goto label_0x1cbd20;

label_0x1cbd5c: ;
    goto label_0x1cbd70;

label_0x1cbd64: ;
    r5 = [(id)r3 pointerValue];
    r6 = DY_SDK_CALL(os_unfair_lock_unlock, 0x88bfac);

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
    r1 = [self canvasBg];
    r2 = applyAmberStyleToViewController.view;
    r3 = [(id)r2 setBackgroundColor:r1];
    r4 = applyAmberStyleToViewController.navigationController;
    if (!r4) goto label_0x1cc070;
    r5 = [[UINavigationBarAppearance alloc] init];
    r6 = [(id)r5 configureWithDefaultBackground];
    r7 = hook_or_fn_0x1d2604(0xf4f4f6, 0, r1);
    r8 = [(id)r5 setBackgroundColor:r7];
    r9 = [UIColor clearColor];
    r10 = [(id)r5 setShadowColor:r9];
    r11 = [self primaryText];
    r12 = [UIFont systemFontOfSize:r9 weight:v3];
    r13 = [NSDictionary dictionaryWithObjects:&local_0x18 forKeys:&local_0x8 count:2];
    r14 = [(id)r5 setTitleTextAttributes:r13];
    r15 = [(id)r4 navigationBar];
    r16 = [(id)r15 setStandardAppearance:r5];
    r17 = [(id)r4 navigationBar];
    r18 = [(id)r17 setScrollEdgeAppearance:r5];
    r19 = [self primaryText];
    r20 = [(id)r4 navigationBar];
    r21 = [(id)r20 setTintColor:r19];
    if ((*stack_chk_guard) != (*stack_chk_guard)) goto label_0x1cc084;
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
    r1 = [self canvasBg];
    r2 = [applyAmberStyleToTableView setBackgroundColor:r1];
    r3 = [self separatorColor];
    r4 = [applyAmberStyleToTableView setSeparatorColor:r3];
    r5 = [self amberAccent];
    r6 = [applyAmberStyleToTableView setTintColor:r5];
    return;

label_0x1cc0fc: ;
    return;
}

// [0x1cc100..0x1cc1dc]
+ (void)styleCell:(id)styleCell {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12, r13, r14;
    if (!styleCell) goto label_0x1cc1d8;
    r1 = [self cardBg];
    r2 = [styleCell setBackgroundColor:r1];
    r3 = [self primaryText];
    r4 = styleCell.textLabel;
    r5 = [(id)r4 setTextColor:r3];
    r6 = [self secondaryText];
    r7 = styleCell.detailTextLabel;
    r8 = [(id)r7 setTextColor:r6];
    r9 = [self amberAccent];
    r10 = [styleCell setTintColor:r9];
    r11 = [[UIView alloc] init];
    r12 = [self cardHighlightBg];
    r13 = [(id)r11 setBackgroundColor:r12];
    r14 = [styleCell setSelectedBackgroundView:r11];
    return;

label_0x1cc1d8: ;
    return;
}

// [0x1cc1dc..0x1cc254]
+ (id)amberSwitchOn:(BOOL)amberSwitchOn target:(id)target action:(SEL)action {
    DYVal r1, r2, r3, r4, r5;
    r1 = [[UISwitch alloc] init];
    r2 = [(id)r1 setOn:amberSwitchOn];
    r3 = hook_or_fn_0x1d2604(0x111113, 0x2c2c2e, amberSwitchOn, target);
    r4 = [(id)r1 setOnTintColor:r3];
    r5 = [(id)r1 addTarget:target action:action forControlEvents:0x1000];
    return r1;
}

// [0x1cc254..0x1cc314]
+ (id)amberSymbol:(id)amberSymbol tint:(id)tint {
    DYVal r1, r2, r3, r4;
    r1 = [UIImageSymbolConfiguration configurationWithPointSize:5 weight:tint];
    r2 = [UIImage systemImageNamed:amberSymbol withConfiguration:r1];
    if (!r2) goto label_0x1cc2c8;
    if (!tint) goto label_0x1cc2d0;
    goto label_0x1cc2e4;

label_0x1cc2c8: ;
    goto label_0x1cc2fc;

label_0x1cc2d0: ;
    r3 = [0 primaryText];
    r4 = [(id)r2 imageWithTintColor:r3 renderingMode:1];
    return r4;

label_0x1cc2e4: ;
label_0x1cc2fc: ;
    return (id)DYVal();
}

// [0x1cc314..0x1cc478]
+ (id)makeTopBarPillButtonWithTitle:(id)title target:(id)target action:(SEL)action {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12, r13, r14, r15, r16;
    DYVal r17, r18, r19, r20, r21;
    r1 = [UIButton buttonWithType:1];
    r2 = [(id)r1 setTitle:title forState:0];
    r3 = [self primaryText];
    r4 = [(id)r1 setTitleColor:r3 forState:0];
    r5 = [UIFont systemFontOfSize:r3 weight:0];
    r6 = [(id)r1 titleLabel];
    r7 = [(id)r6 setFont:r5];
    r8 = [self cardBg];
    r9 = [(id)r1 setBackgroundColor:r8];
    r10 = [(id)r1 layer];
    r11 = [(id)r10 setCornerRadius:15];
    r12 = [(id)r1 layer];
    r13 = [(id)r12 setCornerCurve:(*kCACornerCurveContinuous)];
    r14 = [(id)r1 layer];
    r15 = [(id)r14 setBorderWidth:0.7];
    r16 = [self cardBorder];
    r17 = [(id)r16 CGColor];
    r18 = [(id)r1 layer];
    r19 = [(id)r18 setBorderColor:r17];
    r20 = [(id)r1 setContentEdgeInsets:r17];
    r21 = [(id)r1 addTarget:target action:action forControlEvents:64];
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
    r1 = [[UIView alloc] init];
    r2 = [(id)r1 setTranslatesAutoresizingMaskIntoConstraints:0];
    r3 = [UIColor clearColor];
    r4 = [(id)r1 setBackgroundColor:r3];
    r5 = [(id)r1 setClipsToBounds:0];
    r6 = [[TKKSFeatherMistView alloc] initWithBottom:0];
    r7 = [(id)r6 setTranslatesAutoresizingMaskIntoConstraints:0];
    r8 = [(id)r6 setUserInteractionEnabled:0];
    r9 = [(id)r1 addSubview:r6];
    r10 = [UIButton buttonWithType:1];
    r11 = [(id)r10 setTranslatesAutoresizingMaskIntoConstraints:0];
    r12 = [UIImageSymbolConfiguration configurationWithPointSize:6 weight:title];
    r13 = [UIImage systemImageNamed:@"chevron.left" withConfiguration:r12];
    r14 = [(id)r13 imageWithRenderingMode:2];
    r15 = [(id)r10 setImage:r14 forState:0];
    r16 = [self primaryText];
    r17 = [(id)r10 setTintColor:r16];
    r18 = [self cardBg];
    r19 = [(id)r10 setBackgroundColor:r18];
    r20 = [(id)r10 layer];
    r21 = [(id)r20 setCornerRadius:18];
    r22 = [(id)r10 layer];
    r23 = [(id)r22 setBorderWidth:0.5];
    r24 = [self cardBorder];
    r25 = [(id)r24 CGColor];
    r26 = [(id)r10 layer];
    r27 = [(id)r26 setBorderColor:r25];
    *&local_0x1b0 = /* weak */ buildDYinsTopBarForViewController;
    r28 = [UIAction actionWithHandler:&local_0x188];
    r29 = [(id)r10 addAction:r28 forControlEvents:64];
    r30 = [(id)r1 addSubview:r10];
    r31 = [[UILabel alloc] init];
    r32 = [(id)r31 setTranslatesAutoresizingMaskIntoConstraints:0];
    r33 = [(id)r31 setText:((title == 0) ? @"" : title)];
    r34 = [UIFont systemFontOfSize:((title == 0) ? @"" : title) weight:64];
    r35 = [(id)r31 setFont:r34];
    r36 = [self primaryText];
    r37 = [(id)r31 setTextColor:r36];
    r38 = [(id)r31 setTextAlignment:1];
    r39 = [(id)r38 addSubview:1];
    r40 = [[UIStackView alloc] init];
    r41 = [(id)r40 setTranslatesAutoresizingMaskIntoConstraints:0];
    r42 = [(id)r40 setAxis:0];
    r43 = [(id)r40 setSpacing:0];
    r44 = [(id)r40 setAlignment:3];
    r45 = [rightButtons countByEnumeratingWithState:&local_0x140 objects:(v29 - 0xe0) count:16];
    if (!r45) goto label_0x1cc79c;

label_0x1cc760: ;

label_0x1cc764: ;
    if ((*v8) == @selector(iconOnlyMode)) goto label_0x1cc774;
    r46 = DY_SDK_CALL(objc_enumerationMutation, rightButtons);

label_0x1cc774: ;
    r47 = [(id)r40 addArrangedSubview:v8[0]];
    if ((0 + 1) < r45) goto label_0x1cc764;
    r48 = [rightButtons countByEnumeratingWithState:&local_0x140 objects:(v29 - 0xe0) count:16];
    if (r48) goto label_0x1cc760;
    r49 = [(id)r1 addSubview:r40];
    r50 = [(id)r6 topAnchor];
    r51 = [(id)r1 topAnchor];
    r52 = [(id)r51 constraintEqualToAnchor:r40];
    r53 = [(id)r6 leadingAnchor];
    r54 = [(id)r1 leadingAnchor];
    r55 = [(id)r54 constraintEqualToAnchor:r40];
    r56 = [(id)r6 trailingAnchor];
    r57 = [(id)r1 trailingAnchor];
    r58 = [(id)r57 constraintEqualToAnchor:r40];
    r59 = [(id)r6 bottomAnchor];
    r60 = [(id)r1 bottomAnchor];
    r61 = [(id)r60 constraintEqualToAnchor:r40 constant:(v29 - 0xe0)];
    r62 = [(id)r10 leadingAnchor];
    r63 = [(id)r1 leadingAnchor];
    r64 = [(id)r63 constraintEqualToAnchor:r40 constant:(v29 - 0xe0)];
    r65 = [(id)r10 bottomAnchor];
    r66 = [(id)r1 bottomAnchor];
    r67 = [(id)r66 constraintEqualToAnchor:r40 constant:(v29 - 0xe0)];
    r68 = [(id)r10 widthAnchor];
    r69 = [(id)r68 constraintEqualToConstant:r40];
    r70 = [(id)r10 heightAnchor];
    r71 = [(id)r70 constraintEqualToConstant:r40];
    r72 = [(id)r31 centerYAnchor];
    r73 = [(id)r10 centerYAnchor];
    r74 = [(id)r73 constraintEqualToAnchor:r40];
    r75 = [(id)r31 centerXAnchor];
    r76 = [(id)r1 centerXAnchor];
    r77 = [(id)r76 constraintEqualToAnchor:r40];
    r78 = [(id)r31 leadingAnchor];
    r79 = [(id)r10 trailingAnchor];
    r80 = [(id)r79 constraintGreaterThanOrEqualToAnchor:r40 constant:(v29 - 0xe0)];
    r81 = [(id)r40 trailingAnchor];
    r82 = [(id)r1 trailingAnchor];
    r83 = [(id)r81 constraintEqualToAnchor:r82 constant:(v29 - 0xe0)];
    r84 = [(id)r40 centerYAnchor];
    r85 = [(id)r10 centerYAnchor];
    r86 = [(id)r84 constraintEqualToAnchor:r85];
    r87 = [NSArray arrayWithObjects:&local_0x1b8 count:13];
    r88 = [NSLayoutConstraint activateConstraints:r87];
    if ((*stack_chk_guard) != &local_0x188) goto label_0x1ccc08;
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
    r1 = [[UIView alloc] initWithFrame:CGRectMake(0.0, 0.0, 22, 22)];
    r2 = [(id)r1 layer];
    r3 = [(id)r2 setCornerRadius:11];
    r4 = [(id)r1 setUserInteractionEnabled:0];
    if (!makeCheckBadgeSelected) goto label_0x1ccd44;
    r5 = [self monoAccentBg];
    r6 = [(id)r1 setBackgroundColor:r5];
    r7 = [UIImageSymbolConfiguration configurationWithPointSize:7 weight:v3];
    r8 = [[UIImageView alloc] initWithFrame:CGRectMake(4, 4, 14, 14)];
    r9 = [UIImage systemImageNamed:@"checkmark" withConfiguration:r7];
    r10 = [(id)r9 imageWithRenderingMode:2];
    r11 = [(id)r8 setImage:r10];
    r12 = [self monoAccentFg];
    r13 = [(id)r8 setTintColor:r12];
    r14 = [(id)r8 setContentMode:1];
    r15 = [(id)r1 addSubview:r8];
    goto label_0x1ccdc4;
    r16 = [UIColor clearColor];
    r17 = [(id)r1 setBackgroundColor:r16];
    r18 = [(id)r1 layer];
    r19 = [(id)r18 setBorderWidth:1.5];
    r20 = [(id)r12 secondaryText];
    r21 = [(id)r20 colorWithAlphaComponent:r16];
    r22 = [(id)r21 CGColor];
    r23 = [(id)r1 layer];
    r24 = [(id)r23 setBorderColor:r22];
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
    r1 = UIScreen.mainScreen;
    r2 = [(id)r1 bounds];

label_0x1cce30: ;
    r3 = [[NSMutableParagraphStyle alloc] init];
    r4 = [(id)r3 setLineSpacing:v2];
    r5 = [UIFont systemFontOfSize:12];
    r6 = [self secondaryText];
    r7 = [NSDictionary dictionaryWithObjects:&local_0x20 forKeys:&local_0x8 count:3];
    r8 = [[NSAttributedString alloc] initWithString:((title == 0) ? @"" : title) attributes:r7];
    r9 = [(id)r8 boundingRectWithSize:3 options:0 context:3];
    r10 = [[UIView alloc] initWithFrame:CGRectMake(0.0, 0.0, d2, ((d11 + 46) + 16))];
    r11 = [UIColor clearColor];
    r12 = [(id)r10 setBackgroundColor:r11];
    r13 = [(id)r10 setAutoresizingMask:2];
    r14 = [[UIView alloc] initWithFrame:CGRectMake(16, 10, d2, ((d11 + 46) + 16))];
    r15 = [(id)r14 setAutoresizingMask:2];
    r16 = [self cardBg];
    r17 = [(id)r14 setBackgroundColor:r16];
    r18 = [(id)r14 layer];
    r19 = [(id)r18 setCornerRadius:16];
    r20 = [(id)r14 layer];
    r21 = [(id)r20 setCornerCurve:(*kCACornerCurveContinuous)];
    r22 = [(id)r14 layer];
    r23 = [(id)r22 setBorderWidth:1];
    r24 = [self coralDanger];
    r25 = [(id)r24 colorWithAlphaComponent:(*kCACornerCurveContinuous)];
    r26 = [(id)r25 CGColor];
    r27 = [(id)r14 layer];
    r28 = [(id)r27 setBorderColor:r26];
    r29 = [(id)r10 addSubview:r14];
    r30 = [[UIImageView alloc] initWithFrame:CGRectMake(14, 13, 16, 16)];
    r31 = [self coralDanger];
    r32 = [self amberSymbol:@"exclamationmark.shield.fill" tint:r31];
    r33 = [(id)r30 setImage:r32];
    r34 = [(id)r30 setContentMode:1];
    r35 = [(id)r14 addSubview:r30];
    r36 = [[UILabel alloc] initWithFrame:CGRectMake(36, 12, (d8 + -50), 18)];
    r37 = [(id)r36 setAutoresizingMask:2];
    r38 = [(id)r36 setText:((width == 0) ? @"合规与免责提示" : width)];
    r39 = [UIFont systemFontOfSize:((width == 0) ? @"合规与免责提示" : width) weight:r31];
    r40 = [(id)r36 setFont:r39];
    r41 = [self coralDanger];
    r42 = [(id)r36 setTextColor:r41];
    r43 = [(id)r14 addSubview:r36];
    r44 = [[UILabel alloc] initWithFrame:CGRectMake(14, 35, (d8 + -28), (d11 + 4))];
    r45 = [(id)r44 setAutoresizingMask:2];
    r46 = [(id)r44 setNumberOfLines:0];
    r47 = [(id)r44 setAttributedText:r8];
    r48 = [(id)r14 addSubview:r44];
    if ((*stack_chk_guard) != (*stack_chk_guard)) goto label_0x1cd190;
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
    r1 = [[UIViewController alloc] init];
    r2 = [(id)r1 setModalPresentationStyle:5];
    r3 = [UIColor clearColor];
    r4 = [(id)r1 view];
    r5 = [(id)r4 setBackgroundColor:r3];
    r6 = [[UIView alloc] init];
    r7 = [(id)r6 setTranslatesAutoresizingMaskIntoConstraints:0];
    r8 = [UIColor colorWithWhite:0 alpha:title];
    r9 = [(id)r6 setBackgroundColor:r8];
    r10 = [(id)r6 setAlpha:0.0];
    r11 = [(id)r1 view];
    r12 = [(id)r11 addSubview:r6];
    r13 = [(id)r6 topAnchor];
    r14 = [(id)r1 view];
    r15 = [(id)r14 topAnchor];
    r16 = [(id)r13 constraintEqualToAnchor:r15];
    r17 = [(id)r6 bottomAnchor];
    r18 = [(id)r1 view];
    r19 = [(id)r18 bottomAnchor];
    r20 = [(id)r17 constraintEqualToAnchor:r19];
    r21 = [(id)r6 leadingAnchor];
    r22 = [(id)r1 view];
    r23 = [(id)r22 leadingAnchor];
    r24 = [(id)r21 constraintEqualToAnchor:r23];
    r25 = [(id)r6 trailingAnchor];
    r26 = [(id)r1 view];
    r27 = [(id)r26 trailingAnchor];
    r28 = [(id)r25 constraintEqualToAnchor:r27];
    r29 = [NSArray arrayWithObjects:(v29 - 0x98) count:4];
    r30 = [NSLayoutConstraint activateConstraints:r29];
    r31 = [[UIView alloc] init];
    r32 = [(id)r31 setTranslatesAutoresizingMaskIntoConstraints:0];
    if (!v29[0x20]) goto label_0x1cd47c;
    r33 = hook_or_fn_0x1d2604(16777215, 0x161618, 0, 4);
    goto label_0x1cd498;

label_0x1cd47c: ;
    r34 = hook_or_fn_0x1d2604(16777215, 0x161618);

label_0x1cd498: ;
    r35 = [(id)r31 setBackgroundColor:v0];
    r36 = [(id)r31 layer];
    r37 = [(id)r36 setCornerRadius:22];
    r38 = [(id)r31 layer];
    r39 = [(id)r38 setCornerCurve:(*kCACornerCurveContinuous)];
    r40 = [(id)r31 layer];
    r41 = [(id)r40 setBorderWidth:22];
    r42 = [self cardBorder];
    r43 = [(id)r42 CGColor];
    r44 = [(id)r31 layer];
    r45 = [(id)r44 setBorderColor:r43];
    r46 = [UIColor blackColor];
    r47 = [(id)r46 CGColor];
    r48 = [(id)r31 layer];
    r49 = [(id)r48 setShadowColor:r47];
    r50 = [(id)r31 layer];
    r51 = [(id)r50 setShadowOpacity:r47];
    r52 = [(id)r31 layer];
    r53 = [(id)r52 setShadowRadius:r47];
    r54 = [(id)r31 layer];
    r55 = [(id)r54 setShadowOffset:r47];
    r56 = [(id)r1 view];
    r57 = [(id)r56 addSubview:r31];
    r58 = [(id)r31 centerXAnchor];
    r59 = [(id)r1 view];
    r60 = [(id)r59 centerXAnchor];
    r61 = [(id)r60 constraintEqualToAnchor:r31];
    r62 = [(id)r31 centerYAnchor];
    r63 = [(id)r1 view];
    r64 = [(id)r63 centerYAnchor];
    r65 = [(id)r62 constraintEqualToAnchor:r64];
    r66 = [(id)r31 widthAnchor];
    r67 = [(id)r1 view];
    r68 = [(id)r67 widthAnchor];
    r69 = [(id)r66 constraintEqualToAnchor:r68 multiplier:v3];
    r70 = [(id)r31 widthAnchor];
    r71 = [(id)r70 constraintLessThanOrEqualToConstant:r68];
    r72 = [NSArray arrayWithObjects:(v29 - 0xb8) count:4];
    r73 = [NSLayoutConstraint activateConstraints:r72];
    r74 = [[UIStackView alloc] init];
    r75 = [(id)r74 setTranslatesAutoresizingMaskIntoConstraints:0];
    r76 = [(id)r74 setAxis:1];
    r77 = [(id)r74 setSpacing:1];
    r78 = [(id)r31 addSubview:r74];
    r79 = [(id)r74 topAnchor];
    r80 = [(id)r31 topAnchor];
    r81 = [(id)r79 constraintEqualToAnchor:r80 constant:4];
    r82 = [(id)r74 bottomAnchor];
    r83 = [(id)r31 bottomAnchor];
    r84 = [(id)r82 constraintEqualToAnchor:r83 constant:4];
    r85 = [(id)r74 leadingAnchor];
    r86 = [(id)r31 leadingAnchor];
    r87 = [(id)r85 constraintEqualToAnchor:r86 constant:4];
    r88 = [(id)r74 trailingAnchor];
    r89 = [(id)r31 trailingAnchor];
    r90 = [(id)r88 constraintEqualToAnchor:r89 constant:4];
    r91 = [NSArray arrayWithObjects:(v29 - 0xd8) count:4];
    r92 = [NSLayoutConstraint activateConstraints:r91];
    r93 = [[UIView alloc] init];
    r94 = [(id)r93 setTranslatesAutoresizingMaskIntoConstraints:0];
    r95 = [[UIView alloc] init];
    r96 = [(id)r95 setTranslatesAutoresizingMaskIntoConstraints:0];
    if (!v29[0x20]) goto label_0x1cd998;
    r97 = [self monoSoftBg];
    goto label_0x1cd9c4;

label_0x1cd998: ;
    r98 = [self coralDanger];
    r99 = [(id)r98 colorWithAlphaComponent:v2];

label_0x1cd9c4: ;
    r100 = [(id)r95 setBackgroundColor:r99];
    if ((v29[0x20] & 1)) goto label_0x1cd9d8;
    r101 = [(id)r95 layer];
    r102 = [(id)r101 setCornerRadius:22];
    r103 = [(id)r101 addSubview:r99];
    r104 = [[UIImageView alloc] init];
    r105 = [(id)r104 setTranslatesAutoresizingMaskIntoConstraints:0];
    if (!v29[0x20]) goto label_0x1cda4c;
    r106 = [self primaryText];
    r107 = [self amberSymbol:@"sparkles" tint:r106];
    goto label_0x1cda7c;

label_0x1cda4c: ;
    r108 = [self coralDanger];
    r109 = [self amberSymbol:@"exclamationmark.shield.fill" tint:r108];

label_0x1cda7c: ;
    r110 = [(id)r104 setImage:v0];
    r111 = [(id)r104 setContentMode:1];
    r112 = [(id)r95 addSubview:r104];
    r113 = [[UILabel alloc] init];
    r114 = [(id)r113 setTranslatesAutoresizingMaskIntoConstraints:0];
    r115 = [(id)r113 setText:((title == 0) ? @"合规与免责声明" : title)];
    r116 = [UIFont systemFontOfSize:((title == 0) ? @"合规与免责声明" : title) weight:v3];
    r117 = [(id)r113 setFont:r116];
    r118 = [self primaryText];
    r119 = [(id)r113 setTextColor:r118];
    r120 = [(id)r113 setTextAlignment:1];
    r121 = [(id)r93 addSubview:r113];
    r122 = [[UILabel alloc] init];
    r123 = [(id)r122 setTranslatesAutoresizingMaskIntoConstraints:0];
    r124 = [(id)r122 setText:((subtitle == 0) ? @"请仔细阅读以下条款后再启用" : subtitle)];
    r125 = [UIFont systemFontOfSize:12.5];
    r126 = [(id)r122 setFont:r125];
    r127 = [self secondaryText];
    r128 = [(id)r122 setTextColor:r127];
    r129 = [(id)r122 setTextAlignment:1];
    r130 = [(id)r122 setNumberOfLines:0];
    r131 = [(id)r130 addSubview:0];
    r132 = [(id)r95 topAnchor];
    r133 = [(id)r93 topAnchor];
    r134 = [(id)r132 constraintEqualToAnchor:r133];
    r135 = [(id)r95 centerXAnchor];
    r136 = [(id)r93 centerXAnchor];
    r137 = [(id)r135 constraintEqualToAnchor:r136];
    r138 = [(id)r95 widthAnchor];
    r139 = [(id)r138 constraintEqualToConstant:r136];
    r140 = [(id)r95 heightAnchor];
    r141 = [(id)r140 constraintEqualToConstant:r136];
    r142 = [(id)r104 centerXAnchor];
    r143 = [(id)r95 centerXAnchor];
    r144 = [(id)r143 constraintEqualToAnchor:r136];
    r145 = [(id)r104 centerYAnchor];
    r146 = [(id)r95 centerYAnchor];
    r147 = [(id)r146 constraintEqualToAnchor:r136];
    r148 = [(id)r104 widthAnchor];
    r149 = [(id)r148 constraintEqualToConstant:r136];
    r150 = [(id)r104 heightAnchor];
    r151 = [(id)r150 constraintEqualToConstant:r136];
    r152 = [(id)r113 topAnchor];
    r153 = [(id)r95 bottomAnchor];
    r154 = [(id)r153 constraintEqualToAnchor:r136 constant:v3];
    r155 = [(id)r113 leadingAnchor];
    r156 = [(id)r93 leadingAnchor];
    r157 = [(id)r156 constraintEqualToAnchor:r136];
    r158 = [(id)r113 trailingAnchor];
    r159 = [(id)r93 trailingAnchor];
    r160 = [(id)r159 constraintEqualToAnchor:r136];
    r161 = [(id)r122 topAnchor];
    r162 = [(id)r113 bottomAnchor];
    r163 = [(id)r162 constraintEqualToAnchor:r136 constant:v3];
    r164 = [(id)r122 leadingAnchor];
    r165 = [(id)r93 leadingAnchor];
    r166 = [(id)r164 constraintEqualToAnchor:r165];
    r167 = [(id)r122 trailingAnchor];
    r168 = [(id)r93 trailingAnchor];
    r169 = [(id)r167 constraintEqualToAnchor:r168];
    r170 = [(id)r122 bottomAnchor];
    r171 = [(id)r93 bottomAnchor];
    r172 = [(id)r170 constraintEqualToAnchor:r171];
    r173 = [NSArray arrayWithObjects:&local_0x510 count:15];
    r174 = [NSLayoutConstraint activateConstraints:r173];
    r175 = [(id)r74 addArrangedSubview:r93];
    r176 = [[UIView alloc] init];
    r177 = [self canvasBg];
    r178 = [(id)r176 setBackgroundColor:r177];
    r179 = [(id)r176 layer];
    r180 = [(id)r179 setCornerRadius:14];
    r181 = [(id)r176 layer];
    r182 = [(id)r181 setCornerCurve:(*kCACornerCurveContinuous)];
    r183 = [(id)r176 layer];
    r184 = [(id)r183 setBorderWidth:0.6];
    r185 = [self cardBorder];
    r186 = [(id)r185 CGColor];
    r187 = [(id)r176 layer];
    r188 = [(id)r187 setBorderColor:r186];
    r189 = [[NSMutableParagraphStyle alloc] init];
    r190 = [(id)r189 setLineSpacing:r186];
    r191 = [(id)r189 setParagraphSpacing:r186];
    r192 = [clauses componentsJoinedByString:@"\n"];
    r193 = [[UILabel alloc] init];
    r194 = [(id)r193 setTranslatesAutoresizingMaskIntoConstraints:0];
    r195 = [(id)r193 setNumberOfLines:0];
    r196 = [UIFont systemFontOfSize:12.6];
    r197 = [self primaryText];
    r198 = [NSDictionary dictionaryWithObjects:&local_0x4f8 forKeys:&local_0x4e0 count:3];
    r199 = [[NSAttributedString alloc] initWithString:((r192 == 0) ? @"" : r192) attributes:r198];
    r200 = [(id)r193 setAttributedText:r199];
    r201 = [(id)r176 addSubview:r193];
    r202 = [(id)r193 topAnchor];
    r203 = [(id)r176 topAnchor];
    r204 = [(id)r202 constraintEqualToAnchor:r203 constant:r198];
    r205 = [(id)r193 bottomAnchor];
    r206 = [(id)r176 bottomAnchor];
    r207 = [(id)r205 constraintEqualToAnchor:r206 constant:r198];
    r208 = [(id)r193 leadingAnchor];
    r209 = [(id)r176 leadingAnchor];
    r210 = [(id)r208 constraintEqualToAnchor:r209 constant:r198];
    r211 = [(id)r193 trailingAnchor];
    r212 = [(id)r176 trailingAnchor];
    r213 = [(id)r211 constraintEqualToAnchor:r212 constant:r198];
    r214 = [NSArray arrayWithObjects:&local_0x4c0 count:4];
    r215 = [NSLayoutConstraint activateConstraints:r214];
    r216 = [(id)r74 addArrangedSubview:r176];
    r217 = [UIButton buttonWithType:0];
    if (!v29[0x20]) goto label_0x1ce490;
    r218 = [self monoSoftBg];
    goto label_0x1ce4bc;

label_0x1ce490: ;
    r219 = [self coralDanger];
    r220 = [(id)r219 colorWithAlphaComponent:v2];

label_0x1ce4bc: ;
    r221 = [(id)r217 setBackgroundColor:r220];
    if ((v29[0x20] & 1)) goto label_0x1ce4d0;
    r222 = [(id)r217 layer];
    r223 = [(id)r222 setCornerRadius:12];
    r224 = [(id)r217 layer];
    r225 = [(id)r224 setCornerCurve:(*kCACornerCurveContinuous)];
    r226 = [(id)r217 layer];
    r227 = [(id)r226 setBorderWidth:12];
    if (!v29[0x20]) goto label_0x1ce548;
    r228 = [self cardBorder];
    r229 = [(id)r228 CGColor];
    goto label_0x1ce578;

label_0x1ce548: ;
    r230 = [self coralDanger];
    r231 = [(id)r230 colorWithAlphaComponent:v2];
    r232 = [(id)r231 CGColor];

label_0x1ce578: ;
    r233 = [(id)r217 layer];
    r234 = [(id)r233 setBorderColor:r232];
    if ((v29[0x20] & 1)) goto label_0x1ce59c;
    r235 = [[UIImageView alloc] init];
    r236 = [(id)r235 setTranslatesAutoresizingMaskIntoConstraints:0];
    r237 = [self secondaryText];
    r238 = [self amberSymbol:@"circle" tint:r237];
    r239 = [(id)r235 setImage:r238];
    r240 = [(id)r235 setUserInteractionEnabled:0];
    r241 = [(id)r217 addSubview:r235];
    r242 = [[UILabel alloc] init];
    r243 = [(id)r242 setTranslatesAutoresizingMaskIntoConstraints:0];
    r244 = [(id)r242 setText:((checkboxText == 0) ? @"我已阅读并知晓：仅限本机娱乐演示，严禁违法违规，一切后果自负，与作者无关" : checkboxText)];
    r245 = [UIFont systemFontOfSize:((checkboxText == 0) ? @"我已阅读并知晓：仅限本机娱乐演示，严禁违法违规，一切后果自负，与作者无关" : checkboxText) weight:r237];
    r246 = [(id)r242 setFont:r245];
    r247 = [self primaryText];
    r248 = [(id)r242 setTextColor:r247];
    r249 = [(id)r242 setNumberOfLines:0];
    r250 = [(id)r242 setUserInteractionEnabled:0];
    r251 = [(id)r217 addSubview:r242];
    r252 = [(id)r235 leadingAnchor];
    r253 = [(id)r217 leadingAnchor];
    r254 = [(id)r253 constraintEqualToAnchor:r242 constant:r237];
    r255 = [(id)r235 centerYAnchor];
    r256 = [(id)r217 centerYAnchor];
    r257 = [(id)r256 constraintEqualToAnchor:r242];
    r258 = [(id)r235 widthAnchor];
    r259 = [(id)r258 constraintEqualToConstant:r242];
    r260 = [(id)r235 heightAnchor];
    r261 = [(id)r260 constraintEqualToConstant:r242];
    r262 = [(id)r242 topAnchor];
    r263 = [(id)r217 topAnchor];
    r264 = [(id)r263 constraintEqualToAnchor:r242 constant:r237];
    r265 = [(id)r242 bottomAnchor];
    r266 = [(id)r217 bottomAnchor];
    r267 = [(id)r265 constraintEqualToAnchor:r266 constant:r237];
    r268 = [(id)r242 leadingAnchor];
    r269 = [(id)r235 trailingAnchor];
    r270 = [(id)r268 constraintEqualToAnchor:r269 constant:r237];
    r271 = [(id)r242 trailingAnchor];
    r272 = [(id)r217 trailingAnchor];
    r273 = [(id)r271 constraintEqualToAnchor:r272 constant:r237];
    r274 = [NSArray arrayWithObjects:&local_0x480 count:8];
    r275 = [NSLayoutConstraint activateConstraints:r274];
    r276 = [(id)r252 addArrangedSubview:r274];
    r277 = [UIButton buttonWithType:1];
    r278 = [self monoAccentBg];
    r279 = [(id)r277 setBackgroundColor:r278];
    r280 = [self monoAccentFg];
    r281 = [(id)r277 setTitleColor:r280 forState:0];
    r282 = [UIFont systemFontOfSize:r280 weight:0];
    r283 = [(id)r277 titleLabel];
    r284 = [(id)r283 setFont:r282];
    r285 = [(id)r277 layer];
    r286 = [(id)r285 setCornerRadius:13];
    r287 = [(id)r277 layer];
    r288 = [(id)r287 setCornerCurve:(*kCACornerCurveContinuous)];
    r289 = [(id)r277 setEnabled:0];
    r290 = [(id)r277 setAlpha:0.38];
    r291 = [(id)r277 heightAnchor];
    r292 = [(id)r291 constraintEqualToConstant:0];
    r293 = [(id)r292 setActive:1];
    r294 = [(id)r74 addArrangedSubview:r277];
    if (!v29[0x20]) goto label_0x1cea54;
    r295 = [(id)v25 length];
    if (!r295) goto label_0x1cef8c;
    r296 = [UIButton buttonWithType:1];
    r297 = [(id)r296 setTitle:((v25 == 0) ? @"暂不使用" : v25) forState:0];
    r298 = [self secondaryText];
    r299 = [(id)r296 setTitleColor:r298 forState:0];
    r300 = [UIFont systemFontOfSize:r298 weight:0];
    r301 = [(id)r296 titleLabel];
    r302 = [(id)r301 setFont:r300];
    r303 = [(id)r296 heightAnchor];
    r304 = [(id)r303 constraintEqualToConstant:r300];
    r305 = [(id)r304 setActive:1];
    r306 = [(id)r74 addArrangedSubview:r296];

label_0x1ceb08: ;
    *&local_0x408 = /* weak */ r1;
    *&local_0x400 = /* weak */ r277;
    *&local_0x3f8 = /* weak */ r235;
    *&local_0x3f0 = /* weak */ r217;
    r307 = (&local_0x398[0x10])(&local_0x398, &local_0x400);
    r308 = [UIAction actionWithHandler:&local_0x368];
    r309 = [(id)r217 addAction:r308 forControlEvents:64];
    r310 = [UIAction actionWithHandler:&local_0x2f0];
    r311 = [(id)r277 addAction:r310 forControlEvents:64];
    r312 = [UIAction actionWithHandler:&local_0x2c0];
    r313 = [(id)r296 addAction:r312 forControlEvents:64];
    if (&local_0x440[0x18] < 1) goto label_0x1cedb8;
    r314 = [NSTimer scheduledTimerWithTimeInterval:1 repeats:&local_0x288 block:v4];
    *(&local_0x410 + 0x28) = r314;

label_0x1cedb8: ;
    r315 = [(id)r31 setAlpha:0.0];
    r316 = DY_SDK_CALL(CGAffineTransformMakeScale, r315);
    r317 = DY_SDK_CALL(CGAffineTransformMakeTranslation, r316);
    r318 = DY_SDK_CALL(CGAffineTransformConcat, &local_0x220, &local_0x1f0);
    r319 = [(id)r31 setTransform:&local_0x220];
    r320 = [presentSheetFromViewController presentViewController:r1 animated:0 completion:&local_0x1c0];
    r321 = __Block_object_dispose(&local_0x410, 8, r1, 0);
    r322 = __Block_object_dispose(&local_0x440, 8, r1, 0);
    r323 = __Block_object_dispose(&local_0x460, 8, r1, 0);
    if ((*stack_chk_guard) != &local_0x398) goto label_0x1cef94;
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
    r1 = [self presentSheetFromViewController:presentComplianceGateFromViewController title:title subtitle:subtitle clauses:clauses checkboxText:checkboxText countdownSeconds:countdownSeconds confirmButtonTitle:v8 cancelButtonTitle:v9 welcomeStyle:v29[0x20] onAccepted:v11 onCancelled:v12];
    return;
}

// [0x1cf04c..0x1cf07c]
+ (void)presentWelcomeSheetFromViewController:(id)presentWelcomeSheetFromViewController title:(id)title subtitle:(id)subtitle clauses:(id)clauses checkboxText:(id)checkboxText countdownSeconds:(NSInteger)countdownSeconds confirmButtonTitle:(id)confirmButtonTitle cancelButtonTitle:(id)cancelButtonTitle onAccepted:(id /* block */)onAccepted onCancelled:(id /* block */)onCancelled {
    DYVal r1;
    DYVal v11, v12, v8, v9;
    r1 = [self presentSheetFromViewController:presentWelcomeSheetFromViewController title:title subtitle:subtitle clauses:clauses checkboxText:checkboxText countdownSeconds:countdownSeconds confirmButtonTitle:v8 cancelButtonTitle:v9 welcomeStyle:1 onAccepted:v11 onCancelled:v12];
    return;
}

// [0x1cf07c..0x1cf17c]
+ (void)presentInsDialogFromViewController:(id)presentInsDialogFromViewController symbolName:(id)symbolName title:(id)title message:(id)message primaryButtonTitle:(id)primaryButtonTitle secondaryButtonTitle:(id)secondaryButtonTitle onPrimary:(id /* block */)onPrimary onSecondary:(id /* block */)onSecondary {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8;
    DYVal v25, v26;
    r1 = [NSMutableArray array];
    r2 = primaryButtonTitle.length;
    if (!r2) goto label_0x1cf110;
    r3 = [DAIInsDialogAction actionWithTitle:primaryButtonTitle style:0 handler:v25];
    r4 = [(id)r1 addObject:r3];
    r5 = secondaryButtonTitle.length;
    if (!r5) goto label_0x1cf140;
    r6 = [DAIInsDialogAction actionWithTitle:secondaryButtonTitle style:3 handler:v26];
    r7 = [(id)r1 addObject:r6];

label_0x1cf140: ;
    r8 = [self presentInsActionsDialogFromViewController:presentInsDialogFromViewController symbolName:symbolName title:title message:message actions:r1];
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
    r1 = presentInsActionsDialogFromViewController.presentedViewController;
    if (!r1) goto label_0x1cf224;
    r2 = presentInsActionsDialogFromViewController.presentedViewController;
    r3 = [(id)r2 isBeingDismissed];
    if ((r3 & 1)) goto label_0x1cf224;
    r4 = presentInsActionsDialogFromViewController.presentedViewController;
    goto label_0x1cf1d4;

label_0x1cf224: ;
    r5 = [[UIViewController alloc] init];
    r6 = [(id)r5 setModalPresentationStyle:5];
    r7 = [UIColor clearColor];
    r8 = [(id)r5 view];
    r9 = [(id)r8 setBackgroundColor:r7];
    *&local_0x3e8 = /* weak */ r5;
    r10 = [UIButton buttonWithType:0];
    r11 = [(id)r10 setTranslatesAutoresizingMaskIntoConstraints:0];
    r12 = [UIColor colorWithWhite:0 alpha:v3];
    r13 = [(id)r10 setBackgroundColor:r12];
    r14 = [(id)r10 setAlpha:0.0];
    r15 = [(id)r5 view];
    r16 = [(id)r15 addSubview:r10];
    r17 = [(id)r10 topAnchor];
    r18 = [(id)r5 view];
    r19 = [(id)r18 topAnchor];
    r20 = [(id)r19 constraintEqualToAnchor:r10];
    r21 = [(id)r20 bottomAnchor];
    r22 = [(id)r5 view];
    r23 = [(id)r22 bottomAnchor];
    r24 = [(id)r23 constraintEqualToAnchor:r10];
    r25 = [(id)r10 leadingAnchor];
    r26 = [(id)r5 view];
    r27 = [(id)r26 leadingAnchor];
    r28 = [(id)r25 constraintEqualToAnchor:r27];
    r29 = [(id)r10 trailingAnchor];
    r30 = [(id)r5 view];
    r31 = [(id)r30 trailingAnchor];
    r32 = [(id)r29 constraintEqualToAnchor:r31];
    r33 = [NSArray arrayWithObjects:(v29 - 0x98) count:4];
    r34 = [NSLayoutConstraint activateConstraints:r33];
    r35 = [[UIView alloc] init];
    r36 = [(id)r35 setTranslatesAutoresizingMaskIntoConstraints:0];
    r37 = hook_or_fn_0x1d2604(16777215, 0x161618, 0, 4);
    r38 = [(id)r35 setBackgroundColor:r37];
    r39 = [(id)r35 layer];
    r40 = [(id)r39 setCornerRadius:22];
    r41 = [(id)r35 layer];
    r42 = [(id)r41 setCornerCurve:(*kCACornerCurveContinuous)];
    r43 = [(id)r35 layer];
    r44 = [(id)r43 setBorderWidth:0.8];
    r45 = [self cardBorder];
    r46 = [(id)r45 CGColor];
    r47 = [(id)r35 layer];
    r48 = [(id)r47 setBorderColor:r46];
    r49 = [UIColor blackColor];
    r50 = [(id)r49 CGColor];
    r51 = [(id)r35 layer];
    r52 = [(id)r51 setShadowColor:r50];
    r53 = [(id)r35 layer];
    r54 = [(id)r53 setShadowOpacity:r50];
    r55 = [(id)r35 layer];
    r56 = [(id)r55 setShadowRadius:r50];
    r57 = [(id)r35 layer];
    r58 = [(id)r57 setShadowOffset:r50];
    r59 = [(id)r5 view];
    r60 = [(id)r59 addSubview:r35];
    r61 = [(id)r35 centerXAnchor];
    r62 = [(id)r5 view];
    r63 = [(id)r62 centerXAnchor];
    r64 = [(id)r61 constraintEqualToAnchor:r63];
    r65 = [(id)r35 centerYAnchor];
    r66 = [(id)r5 view];
    r67 = [(id)r66 centerYAnchor];
    r68 = [(id)r67 constraintEqualToAnchor:r63];
    r69 = [(id)r35 widthAnchor];
    r70 = [(id)r5 view];
    r71 = [(id)r70 widthAnchor];
    r72 = [(id)r71 constraintEqualToAnchor:r63 multiplier:4];
    r73 = [(id)r35 widthAnchor];
    r74 = [(id)r73 constraintLessThanOrEqualToConstant:r63];
    r75 = [(id)r35 heightAnchor];
    r76 = [(id)r5 view];
    r77 = [(id)r76 safeAreaLayoutGuide];
    r78 = [(id)r77 heightAnchor];
    r79 = [(id)r75 constraintLessThanOrEqualToAnchor:r78 constant:4];
    r80 = [NSArray arrayWithObjects:(v29 - 0xc0) count:5];
    r81 = [NSLayoutConstraint activateConstraints:r80];
    r82 = [[UIStackView alloc] init];
    r83 = [(id)r82 setTranslatesAutoresizingMaskIntoConstraints:0];
    r84 = [(id)r82 setAxis:1];
    r85 = [(id)r82 setSpacing:1];
    r86 = [(id)r35 addSubview:r82];
    r87 = [(id)r82 topAnchor];
    r88 = [(id)r35 topAnchor];
    r89 = [(id)r87 constraintEqualToAnchor:r88 constant:5];
    r90 = [(id)r82 bottomAnchor];
    r91 = [(id)r35 bottomAnchor];
    r92 = [(id)r91 constraintEqualToAnchor:r88 constant:5];
    r93 = [(id)r82 leadingAnchor];
    r94 = [(id)r35 leadingAnchor];
    r95 = [(id)r93 constraintEqualToAnchor:r94 constant:5];
    r96 = [(id)r82 trailingAnchor];
    r97 = [(id)r35 trailingAnchor];
    r98 = [(id)r96 constraintEqualToAnchor:r97 constant:5];
    r99 = [NSArray arrayWithObjects:(v29 - 0xe0) count:4];
    r100 = [NSLayoutConstraint activateConstraints:r99];
    r101 = [actions countByEnumeratingWithState:&local_0x3a0 objects:&local_0x6e0 count:16];
    if (!r101) goto label_0x1cfa34;

label_0x1cf9e8: ;

label_0x1cf9ec: ;
    if ((*v8) == @selector(iconOnlyMode)) goto label_0x1cfa00;
    r102 = DY_SDK_CALL(objc_enumerationMutation, actions);

label_0x1cfa00: ;
    r103 = [v8[0] style];
    if (r103 == 2) goto label_0x1cfa3c;
    if ((0 + 1) < r101) goto label_0x1cf9ec;
    r104 = [actions countByEnumeratingWithState:&local_0x3a0 objects:&local_0x6e0 count:16];
    if (r104) goto label_0x1cf9e8;

label_0x1cfa34: ;
    goto label_0x1cfa40;

label_0x1cfa3c: ;
    r105 = [[UIView alloc] init];
    r106 = [(id)r105 setTranslatesAutoresizingMaskIntoConstraints:0];
    r107 = [[UIView alloc] init];
    r108 = [(id)r107 setTranslatesAutoresizingMaskIntoConstraints:0];
    if (!1) goto label_0x1cfa9c;
    r109 = [self coralDanger];
    r110 = [(id)r109 colorWithAlphaComponent:0];
    goto label_0x1cfab0;

label_0x1cfa9c: ;
    r111 = [self monoSoftBg];

label_0x1cfab0: ;
    r112 = [(id)r107 setBackgroundColor:r111];
    if (!1) goto label_0x1cfac0;
    r113 = [(id)r107 layer];
    r114 = [(id)r113 setCornerRadius:22];
    r115 = [(id)r105 addSubview:r107];
    r116 = [[UIImageView alloc] init];
    r117 = [(id)r116 setTranslatesAutoresizingMaskIntoConstraints:0];
    r118 = symbolName.length;
    if (!1) goto label_0x1cfb38;
    r119 = [self coralDanger];
    goto label_0x1cfb48;

label_0x1cfb38: ;
    r120 = [self primaryText];

label_0x1cfb48: ;
    r121 = [self amberSymbol:((r118 == 0) ? ((1 != 0) ? @"exclamationmark.triangle" : @"sparkles") : symbolName) tint:v0];
    r122 = [(id)r116 setImage:r121];
    r123 = [(id)r116 setContentMode:1];
    r124 = [(id)r107 addSubview:r116];
    r125 = [[UILabel alloc] init];
    r126 = [(id)r125 setTranslatesAutoresizingMaskIntoConstraints:0];
    r127 = [(id)r125 setText:((title == 0) ? @"提示" : title)];
    r128 = [UIFont systemFontOfSize:((title == 0) ? @"提示" : title) weight:v0];
    r129 = [(id)r125 setFont:r128];
    r130 = [self primaryText];
    r131 = [(id)r125 setTextColor:r130];
    r132 = [(id)r125 setTextAlignment:1];
    r133 = [(id)r125 setNumberOfLines:0];
    r134 = [(id)r125 setContentCompressionResistancePriority:1 forAxis:v0];
    r135 = [(id)r105 addSubview:r125];
    r136 = [(id)r107 topAnchor];
    r137 = [(id)r105 topAnchor];
    r138 = [(id)r136 constraintEqualToAnchor:r137];
    r139 = [(id)r107 centerXAnchor];
    r140 = [(id)r105 centerXAnchor];
    r141 = [(id)r140 constraintEqualToAnchor:r137];
    r142 = [(id)r107 widthAnchor];
    r143 = [(id)r142 constraintEqualToConstant:r137];
    r144 = [(id)r107 heightAnchor];
    r145 = [(id)r144 constraintEqualToConstant:r137];
    r146 = [(id)r116 centerXAnchor];
    r147 = [(id)r107 centerXAnchor];
    r148 = [(id)r147 constraintEqualToAnchor:r137];
    r149 = [(id)r116 centerYAnchor];
    r150 = [(id)r107 centerYAnchor];
    r151 = [(id)r150 constraintEqualToAnchor:r137];
    r152 = [(id)r116 widthAnchor];
    r153 = [(id)r152 constraintEqualToConstant:r137];
    r154 = [(id)r116 heightAnchor];
    r155 = [(id)r154 constraintEqualToConstant:r137];
    r156 = [(id)r125 topAnchor];
    r157 = [(id)r107 bottomAnchor];
    r158 = [(id)r157 constraintEqualToAnchor:r137 constant:v0];
    r159 = [(id)r125 leadingAnchor];
    r160 = [(id)r105 leadingAnchor];
    r161 = [(id)r160 constraintEqualToAnchor:r137];
    r162 = [(id)r125 trailingAnchor];
    r163 = [(id)r105 trailingAnchor];
    r164 = [(id)r162 constraintEqualToAnchor:r163];
    r165 = [(id)r125 bottomAnchor];
    r166 = [(id)r105 bottomAnchor];
    r167 = [(id)r165 constraintEqualToAnchor:r166];
    r168 = [NSArray arrayWithObjects:&local_0x680 count:12];
    r169 = [NSLayoutConstraint activateConstraints:r168];
    r170 = [(id)r82 addArrangedSubview:r105];
    r171 = message.length;
    if (!r171) goto label_0x1d03a8;
    r172 = [[UIScrollView alloc] init];
    r173 = [(id)r172 setTranslatesAutoresizingMaskIntoConstraints:0];
    r174 = [(id)r172 setShowsVerticalScrollIndicator:1];
    r175 = [(id)r172 setAlwaysBounceVertical:0];
    r176 = [(id)r172 setContentCompressionResistancePriority:1 forAxis:12];
    r177 = [[UILabel alloc] init];
    r178 = [(id)r177 setTranslatesAutoresizingMaskIntoConstraints:0];
    r179 = [(id)r177 setTextAlignment:1];
    r180 = [(id)r177 setNumberOfLines:0];
    r181 = [[NSMutableParagraphStyle alloc] init];
    r182 = [(id)r181 setLineSpacing:0];
    r183 = [(id)r181 setAlignment:1];
    r184 = [UIFont systemFontOfSize:13.5];
    r185 = [self secondaryText];
    r186 = [NSDictionary dictionaryWithObjects:&local_0x668 forKeys:&local_0x650 count:3];
    r187 = [[NSAttributedString alloc] initWithString:message attributes:r186];
    r188 = [(id)r177 setAttributedText:r187];
    r189 = [(id)r172 addSubview:r177];
    r190 = [(id)r172 heightAnchor];
    r191 = [(id)r172 contentLayoutGuide];
    r192 = [(id)r191 heightAnchor];
    r193 = [(id)r190 constraintEqualToAnchor:r192];
    r194 = [(id)r193 setPriority:r192];
    r195 = [(id)r177 topAnchor];
    r196 = [(id)r172 contentLayoutGuide];
    r197 = [(id)r196 topAnchor];
    r198 = [(id)r197 constraintEqualToAnchor:r192];
    r199 = [(id)r177 bottomAnchor];
    r200 = [(id)r172 contentLayoutGuide];
    r201 = [(id)r200 bottomAnchor];
    r202 = [(id)r201 constraintEqualToAnchor:r192];
    r203 = [(id)r177 leadingAnchor];
    r204 = [(id)r172 contentLayoutGuide];
    r205 = [(id)r204 leadingAnchor];
    r206 = [(id)r205 constraintEqualToAnchor:r192];
    r207 = [(id)r177 trailingAnchor];
    r208 = [(id)r172 contentLayoutGuide];
    r209 = [(id)r208 trailingAnchor];
    r210 = [(id)r207 constraintEqualToAnchor:r209];
    r211 = [(id)r177 widthAnchor];
    r212 = [(id)r172 frameLayoutGuide];
    r213 = [(id)r212 widthAnchor];
    r214 = [(id)r211 constraintEqualToAnchor:r213];
    r215 = [NSArray arrayWithObjects:&local_0x620 count:6];
    r216 = [NSLayoutConstraint activateConstraints:r215];
    r217 = [(id)r82 setCustomSpacing:r105 afterView:6];
    r218 = [(id)r82 addArrangedSubview:r172];
    r219 = [(id)r82 setCustomSpacing:r172 afterView:6];
    goto label_0x1d03b0;

label_0x1d03a8: ;
    r220 = [(id)r82 setCustomSpacing:r105 afterView:v3];

label_0x1d03b0: ;
    r221 = [NSMutableArray array];
    r222 = [NSMutableArray array];
    r223 = [actions countByEnumeratingWithState:&local_0x360 objects:&local_0x5a0 count:16];
    if (!r223) goto label_0x1d0478;

label_0x1d040c: ;

label_0x1d0410: ;
    if ((*v8) == (*v8)) goto label_0x1d0424;
    r224 = DY_SDK_CALL(objc_enumerationMutation, actions);

label_0x1d0424: ;
    r225 = [v8[0] style];
    if (r225 != 3) goto label_0x1d0454;
    if (0) goto label_0x1d0448;

label_0x1d0448: ;
    r226 = [(id)r222 addObject:v8[0]];
    goto label_0x1d0458;
    r227 = [(id)r221 addObject:v8[0]];
    if ((0 + 1) < r223) goto label_0x1d0410;
    r228 = [actions countByEnumeratingWithState:&local_0x360 objects:&local_0x5a0 count:16];
    if (r228) goto label_0x1d040c;
    r229 = [(id)r221 count];
    if (r229 < 6) goto label_0x1d0888;
    r230 = [[UIScrollView alloc] init];
    r231 = [(id)r230 setTranslatesAutoresizingMaskIntoConstraints:0];
    r232 = [(id)r230 setShowsVerticalScrollIndicator:1];
    r233 = [(id)r230 setAlwaysBounceVertical:0];
    r234 = [(id)r230 setContentCompressionResistancePriority:1 forAxis:&local_0x5a0];
    r235 = [[UIStackView alloc] init];
    r236 = [(id)r235 setTranslatesAutoresizingMaskIntoConstraints:0];
    r237 = [(id)r235 setAxis:1];
    r238 = [(id)r235 setSpacing:1];
    r239 = [(id)r221 countByEnumeratingWithState:&local_0x2d0 objects:&local_0x520 count:16];
    if (!r239) goto label_0x1d05cc;

label_0x1d0574: ;

label_0x1d0578: ;
    if ((*v8) == @selector(iconOnlyMode)) goto label_0x1d0588;
    r240 = DY_SDK_CALL(objc_enumerationMutation, r221);

label_0x1d0588: ;
    r241 = (&local_0x318[0x10])(&local_0x318, v8[0]);
    r242 = [(id)r235 addArrangedSubview:r241];
    if ((0 + 1) < r239) goto label_0x1d0578;
    r243 = [(id)r221 countByEnumeratingWithState:&local_0x2d0 objects:&local_0x520 count:16];
    if (r243) goto label_0x1d0574;
    r244 = [(id)r230 addSubview:r235];
    r245 = [(id)r230 heightAnchor];
    r246 = [(id)r230 contentLayoutGuide];
    r247 = [(id)r246 heightAnchor];
    r248 = [(id)r245 constraintEqualToAnchor:r247];
    r249 = [(id)r248 setPriority:r247];
    r250 = [(id)r235 topAnchor];
    r251 = [(id)r230 contentLayoutGuide];
    r252 = [(id)r251 topAnchor];
    r253 = [(id)r252 constraintEqualToAnchor:r247];
    r254 = [(id)r235 bottomAnchor];
    r255 = [(id)r230 contentLayoutGuide];
    r256 = [(id)r255 bottomAnchor];
    r257 = [(id)r256 constraintEqualToAnchor:r247];
    r258 = [(id)r235 leadingAnchor];
    r259 = [(id)r230 contentLayoutGuide];
    r260 = [(id)r259 leadingAnchor];
    r261 = [(id)r260 constraintEqualToAnchor:r247];
    r262 = [(id)r235 trailingAnchor];
    r263 = [(id)r230 contentLayoutGuide];
    r264 = [(id)r263 trailingAnchor];
    r265 = [(id)r264 constraintEqualToAnchor:r247];
    r266 = [(id)r235 widthAnchor];
    r267 = [(id)r230 frameLayoutGuide];
    r268 = [(id)r267 widthAnchor];
    r269 = [(id)r266 constraintEqualToAnchor:r268];
    r270 = [NSArray arrayWithObjects:&local_0x4f0 count:6];
    r271 = [NSLayoutConstraint activateConstraints:r270];
    r272 = [(id)r82 addArrangedSubview:r230];
    goto label_0x1d0908;
    r273 = [(id)r221 countByEnumeratingWithState:&local_0x290 objects:&local_0x470 count:16];
    if (!r273) goto label_0x1d0908;

label_0x1d08ac: ;

label_0x1d08b0: ;
    if ((*v8) == @selector(iconOnlyMode)) goto label_0x1d08c0;
    r274 = DY_SDK_CALL(objc_enumerationMutation, r221);

label_0x1d08c0: ;
    r275 = (&local_0x318[0x10])(&local_0x318, v8[0]);
    r276 = [(id)r82 addArrangedSubview:r275];
    if ((0 + 1) < r273) goto label_0x1d08b0;
    r277 = [(id)r221 countByEnumeratingWithState:&local_0x290 objects:&local_0x470 count:16];
    if (r277) goto label_0x1d08ac;

label_0x1d0908: ;
    r278 = [(id)r222 countByEnumeratingWithState:&local_0x250 objects:&local_0x3f0 count:16];
    if (!r278) goto label_0x1d0988;

label_0x1d0930: ;

label_0x1d0934: ;
    if ((*v8) == (*v8)) goto label_0x1d0944;
    r279 = DY_SDK_CALL(objc_enumerationMutation, r222);

label_0x1d0944: ;
    r280 = (&local_0x318[0x10])(&local_0x318, v8[0]);
    r281 = [(id)r82 addArrangedSubview:r280];
    if ((0 + 1) < r278) goto label_0x1d0934;
    r282 = [(id)r222 countByEnumeratingWithState:&local_0x250 objects:&local_0x3f0 count:16];
    if (r282) goto label_0x1d0930;
    r283 = [v8[0] handler];
    r284 = [(id)r283 copy];
    r285 = [UIAction actionWithHandler:&local_0x208];
    r286 = [(id)r10 addAction:r285 forControlEvents:64];
    r287 = [(id)r35 setAlpha:0.0];
    r288 = DY_SDK_CALL(CGAffineTransformMakeScale, r287, &local_0x3e8, r285, 64);
    r289 = DY_SDK_CALL(CGAffineTransformMakeTranslation, r288, &local_0x3e8, r285, 64);
    r290 = DY_SDK_CALL(CGAffineTransformConcat, &local_0x1a0, &local_0x170, r285, 64);
    r291 = [(id)r35 setTransform:&local_0x1a0];
    r292 = [(id)r4 presentViewController:r5 animated:0 completion:&local_0x140];
    if ((*stack_chk_guard) != &local_0x318) goto label_0x1d0b7c;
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
    r1 = presentInsInputDialogFromViewController.presentedViewController;
    if (!r1) goto label_0x1d0d0c;
    r2 = presentInsInputDialogFromViewController.presentedViewController;
    r3 = [(id)r2 isBeingDismissed];
    if ((r3 & 1)) goto label_0x1d0d0c;
    r4 = presentInsInputDialogFromViewController.presentedViewController;
    goto label_0x1d0cbc;

label_0x1d0d0c: ;
    if (!r4) goto label_0x1d224c;
    r5 = [[UIViewController alloc] init];
    r6 = [(id)r5 setModalPresentationStyle:5];
    r7 = [(id)r5 setModalTransitionStyle:2];
    r8 = [UIColor clearColor];
    r9 = [(id)r5 view];
    r10 = [(id)r9 setBackgroundColor:r8];
    r11 = [UIButton buttonWithType:0];
    r12 = [(id)r11 setTranslatesAutoresizingMaskIntoConstraints:0];
    r13 = [UIColor colorWithWhite:0 alpha:v3];
    r14 = [(id)r11 setBackgroundColor:r13];
    r15 = [(id)r11 setAlpha:0.0];
    r16 = [(id)r5 view];
    r17 = [(id)r16 addSubview:r11];
    r18 = [[UIView alloc] init];
    r19 = [(id)r18 setTranslatesAutoresizingMaskIntoConstraints:0];
    r20 = [self cardBg];
    r21 = [(id)r18 setBackgroundColor:r20];
    r22 = [(id)r18 layer];
    r23 = [(id)r22 setCornerRadius:24];
    r24 = [(id)r18 layer];
    r25 = [(id)r24 setCornerCurve:(*kCACornerCurveContinuous)];
    r26 = [(id)r18 layer];
    r27 = [(id)r26 setBorderWidth:0.5];
    r28 = [self cardBorder];
    r29 = [(id)r28 CGColor];
    r30 = [(id)r18 layer];
    r31 = [(id)r30 setBorderColor:r29];
    r32 = [UIColor blackColor];
    r33 = [(id)r32 CGColor];
    r34 = [(id)r18 layer];
    r35 = [(id)r34 setShadowColor:r33];
    r36 = [(id)r18 layer];
    r37 = [(id)r36 setShadowOpacity:r33];
    r38 = [(id)r18 layer];
    r39 = [(id)r38 setShadowRadius:r33];
    r40 = [(id)r18 layer];
    r41 = [(id)r40 setShadowOffset:r33];
    r42 = [(id)r5 view];
    r43 = [(id)r42 addSubview:r18];
    r44 = [[UIStackView alloc] init];
    r45 = [(id)r44 setTranslatesAutoresizingMaskIntoConstraints:0];
    r46 = [(id)r44 setAxis:1];
    r47 = [(id)r44 setSpacing:1];
    r48 = [(id)r18 addSubview:r44];
    r49 = [(id)r11 topAnchor];
    r50 = [(id)r5 view];
    r51 = [(id)r50 topAnchor];
    r52 = [(id)r49 constraintEqualToAnchor:r51];
    r53 = [(id)r11 bottomAnchor];
    r54 = [(id)r5 view];
    r55 = [(id)r54 bottomAnchor];
    r56 = [(id)r53 constraintEqualToAnchor:r55];
    r57 = [(id)r11 leadingAnchor];
    r58 = [(id)r5 view];
    r59 = [(id)r58 leadingAnchor];
    r60 = [(id)r57 constraintEqualToAnchor:r59];
    r61 = [(id)r11 trailingAnchor];
    r62 = [(id)r5 view];
    r63 = [(id)r62 trailingAnchor];
    r64 = [(id)r61 constraintEqualToAnchor:r63];
    r65 = [(id)r18 centerXAnchor];
    r66 = [(id)r5 view];
    r67 = [(id)r66 centerXAnchor];
    r68 = [(id)r65 constraintEqualToAnchor:r67];
    r69 = [(id)r18 centerYAnchor];
    r70 = [(id)r5 view];
    r71 = [(id)r70 centerYAnchor];
    r72 = [(id)r69 constraintEqualToAnchor:r71 constant:v3];
    r73 = [(id)r18 leadingAnchor];
    r74 = [(id)r5 view];
    r75 = [(id)r74 leadingAnchor];
    r76 = [(id)r73 constraintGreaterThanOrEqualToAnchor:r75 constant:v3];
    r77 = [(id)r18 trailingAnchor];
    r78 = [(id)r5 view];
    r79 = [(id)r78 trailingAnchor];
    r80 = [(id)r77 constraintLessThanOrEqualToAnchor:r79 constant:v3];
    r81 = [(id)r18 widthAnchor];
    r82 = [(id)r81 constraintLessThanOrEqualToConstant:r79];
    r83 = [(id)r18 widthAnchor];
    r84 = [(id)r83 constraintGreaterThanOrEqualToConstant:r79];
    r85 = [(id)r44 topAnchor];
    r86 = [(id)r18 topAnchor];
    r87 = [(id)r85 constraintEqualToAnchor:r86 constant:v3];
    r88 = [(id)r44 bottomAnchor];
    r89 = [(id)r18 bottomAnchor];
    r90 = [(id)r88 constraintEqualToAnchor:r89 constant:v3];
    r91 = [(id)r44 leadingAnchor];
    r92 = [(id)r18 leadingAnchor];
    r93 = [(id)r91 constraintEqualToAnchor:r92 constant:v3];
    r94 = [(id)r44 trailingAnchor];
    r95 = [(id)r18 trailingAnchor];
    r96 = [(id)r94 constraintEqualToAnchor:r95 constant:v3];
    r97 = [NSArray arrayWithObjects:(v29 - 0xe0) count:14];
    r98 = [NSLayoutConstraint activateConstraints:r97];
    r99 = [[UIView alloc] init];
    r100 = [(id)r99 setTranslatesAutoresizingMaskIntoConstraints:0];
    r101 = [[UIView alloc] init];
    r102 = [(id)r101 setTranslatesAutoresizingMaskIntoConstraints:0];
    r103 = [self monoSoftBg];
    r104 = [(id)r101 setBackgroundColor:r103];
    r105 = [(id)r101 layer];
    r106 = [(id)r105 setCornerRadius:22];
    r107 = [(id)r99 addSubview:r101];
    r108 = [self primaryText];
    r109 = [self amberSymbol:((symbolName == 0) ? @"pencil" : symbolName) tint:r108];
    r110 = [[UIImageView alloc] initWithImage:r109];
    r111 = [(id)r110 setTranslatesAutoresizingMaskIntoConstraints:0];
    r112 = [(id)r110 setContentMode:1];
    r113 = [(id)r101 addSubview:r110];
    r114 = [[UILabel alloc] init];
    r115 = [(id)r114 setTranslatesAutoresizingMaskIntoConstraints:0];
    r116 = [(id)r114 setText:((title == 0) ? @"输入" : title)];
    r117 = [UIFont systemFontOfSize:((title == 0) ? @"输入" : title) weight:r108];
    r118 = [(id)r114 setFont:r117];
    r119 = [self primaryText];
    r120 = [(id)r114 setTextColor:r119];
    r121 = [(id)r114 setTextAlignment:1];
    r122 = [(id)r114 setNumberOfLines:0];
    r123 = [(id)r122 addSubview:0];
    r124 = [(id)r101 topAnchor];
    r125 = [(id)r99 topAnchor];
    r126 = [(id)r125 constraintEqualToAnchor:0];
    r127 = [(id)r101 centerXAnchor];
    r128 = [(id)r99 centerXAnchor];
    r129 = [(id)r128 constraintEqualToAnchor:0];
    r130 = [(id)r101 widthAnchor];
    r131 = [(id)r130 constraintEqualToConstant:0];
    r132 = [(id)r101 heightAnchor];
    r133 = [(id)r132 constraintEqualToConstant:0];
    r134 = [(id)r110 centerXAnchor];
    r135 = [(id)r101 centerXAnchor];
    r136 = [(id)r135 constraintEqualToAnchor:0];
    r137 = [(id)r110 centerYAnchor];
    r138 = [(id)r101 centerYAnchor];
    r139 = [(id)r138 constraintEqualToAnchor:0];
    r140 = [(id)r110 widthAnchor];
    r141 = [(id)r140 constraintEqualToConstant:0];
    r142 = [(id)r110 heightAnchor];
    r143 = [(id)r142 constraintEqualToConstant:0];
    r144 = [(id)r114 topAnchor];
    r145 = [(id)r101 bottomAnchor];
    r146 = [(id)r145 constraintEqualToAnchor:0 constant:r108];
    r147 = [(id)r114 leadingAnchor];
    r148 = [(id)r99 leadingAnchor];
    r149 = [(id)r147 constraintEqualToAnchor:r148];
    r150 = [(id)r114 trailingAnchor];
    r151 = [(id)r99 trailingAnchor];
    r152 = [(id)r150 constraintEqualToAnchor:r151];
    r153 = [(id)r114 bottomAnchor];
    r154 = [(id)r99 bottomAnchor];
    r155 = [(id)r153 constraintEqualToAnchor:r154];
    r156 = [NSArray arrayWithObjects:&local_0x3a0 count:12];
    r157 = [NSLayoutConstraint activateConstraints:r156];
    r158 = [(id)r44 addArrangedSubview:r99];
    r159 = message.length;
    if (!r159) goto label_0x1d1a10;
    r160 = [[UILabel alloc] init];
    r161 = [(id)r160 setText:message];
    r162 = [UIFont systemFontOfSize:13];
    r163 = [(id)r160 setFont:r162];
    r164 = [self secondaryText];
    r165 = [(id)r160 setTextColor:r164];
    r166 = [(id)r160 setTextAlignment:1];
    r167 = [(id)r160 setNumberOfLines:0];
    r168 = [(id)r44 setCustomSpacing:r99 afterView:12];
    r169 = [(id)r44 addArrangedSubview:r160];
    r170 = [(id)r44 setCustomSpacing:r160 afterView:12];
    goto label_0x1d1a18;

label_0x1d1a10: ;
    r171 = [(id)r44 setCustomSpacing:r99 afterView:v3];
    r172 = [[UIView alloc] init];
    r173 = [self monoSoftBg];
    r174 = [(id)r172 setBackgroundColor:r173];
    r175 = [(id)r172 layer];
    r176 = [(id)r175 setCornerRadius:13];
    r177 = [(id)r172 layer];
    r178 = [(id)r177 setCornerCurve:(*kCACornerCurveContinuous)];
    r179 = [(id)r172 layer];
    r180 = [(id)r179 setBorderWidth:0.5];
    r181 = [self cardBorder];
    r182 = [(id)r181 CGColor];
    r183 = [(id)r172 layer];
    r184 = [(id)r183 setBorderColor:r182];
    r185 = [(id)r172 heightAnchor];
    r186 = [(id)r185 constraintEqualToConstant:r182];
    r187 = [(id)r186 setActive:1];
    r188 = [[UITextField alloc] init];
    r189 = [(id)r188 setTranslatesAutoresizingMaskIntoConstraints:0];
    r190 = [(id)r188 setText:((initialText == 0) ? @"" : initialText)];
    r191 = [(id)r188 setPlaceholder:((placeholder == 0) ? @"" : placeholder)];
    r192 = [UIFont systemFontOfSize:14.5];
    r193 = [(id)r188 setFont:r192];
    r194 = [self primaryText];
    r195 = [(id)r188 setTextColor:r194];
    r196 = [(id)r188 setClearButtonMode:1];
    r197 = [(id)r188 setAutocorrectionType:1];
    r198 = [(id)r188 setAutocapitalizationType:0];
    r199 = [(id)r188 setReturnKeyType:9];
    r200 = [(id)r199 addSubview:9];
    r201 = [(id)r188 leadingAnchor];
    r202 = [(id)r172 leadingAnchor];
    r203 = [(id)r201 constraintEqualToAnchor:r202 constant:v3];
    r204 = [(id)r188 trailingAnchor];
    r205 = [(id)r172 trailingAnchor];
    r206 = [(id)r204 constraintEqualToAnchor:r205 constant:v3];
    r207 = [(id)r188 topAnchor];
    r208 = [(id)r172 topAnchor];
    r209 = [(id)r207 constraintEqualToAnchor:r208];
    r210 = [(id)r188 bottomAnchor];
    r211 = [(id)r172 bottomAnchor];
    r212 = [(id)r210 constraintEqualToAnchor:r211];
    r213 = [NSArray arrayWithObjects:&local_0x380 count:4];
    r214 = [NSLayoutConstraint activateConstraints:r213];
    r215 = [(id)r44 addArrangedSubview:r172];
    r216 = [(id)r44 setCustomSpacing:r172 afterView:4];
    r217 = [[UIStackView alloc] init];
    r218 = [(id)r217 setAxis:0];
    r219 = [(id)r217 setDistribution:1];
    r220 = [(id)r217 setSpacing:1];
    r221 = [(id)r217 heightAnchor];
    r222 = [(id)r221 constraintEqualToConstant:1];
    r223 = [(id)r222 setActive:1];
    r224 = [UIButton buttonWithType:1];
    r225 = [(id)r224 setTitle:((v26 == 0) ? @"取消" : v26) forState:0];
    r226 = [self monoSoftBg];
    r227 = [(id)r224 setBackgroundColor:r226];
    r228 = [self secondaryText];
    r229 = [(id)r224 setTitleColor:r228 forState:0];
    r230 = [UIFont systemFontOfSize:r228 weight:0];
    r231 = [(id)r224 titleLabel];
    r232 = [(id)r231 setFont:r230];
    r233 = [(id)r224 layer];
    r234 = [(id)r233 setCornerRadius:13];
    r235 = [(id)r224 layer];
    r236 = [(id)r235 setCornerCurve:(*kCACornerCurveContinuous)];
    r237 = [UIButton buttonWithType:1];
    r238 = [(id)r237 setTitle:((v25 == 0) ? @"保存" : v25) forState:0];
    r239 = [self monoAccentBg];
    r240 = [(id)r237 setBackgroundColor:r239];
    r241 = [self monoAccentFg];
    r242 = [(id)r237 setTitleColor:r241 forState:0];
    r243 = [UIFont systemFontOfSize:r241 weight:0];
    r244 = [(id)r237 titleLabel];
    r245 = [(id)r244 setFont:r243];
    r246 = [(id)r237 layer];
    r247 = [(id)r246 setCornerRadius:13];
    r248 = [(id)r237 layer];
    r249 = [(id)r248 setCornerCurve:(*kCACornerCurveContinuous)];
    r250 = [(id)r217 addArrangedSubview:r224];
    r251 = [(id)r217 addArrangedSubview:r237];
    r252 = [(id)r251 addArrangedSubview:r237];
    *&local_0x378 = /* weak */ r5;
    *&local_0x370 = /* weak */ r188;
    r253 = [(id)v27 copy];
    r254 = [(id)v28 copy];
    r255 = [UIAction actionWithHandler:&local_0x2f0];
    r256 = [(id)r237 addAction:r255 forControlEvents:64];
    r257 = [UIAction actionWithHandler:&local_0x2c0];
    r258 = [(id)r224 addAction:r257 forControlEvents:64];
    r259 = [UIAction actionWithHandler:&local_0x290];
    r260 = [(id)r11 addAction:r259 forControlEvents:64];
    r261 = [(id)r18 setAlpha:0.0];
    r262 = DY_SDK_CALL(CGAffineTransformMakeScale, r261, &local_0x370, r259, 64);
    r263 = DY_SDK_CALL(CGAffineTransformMakeTranslation, r262, &local_0x370, r259, 64);
    r264 = DY_SDK_CALL(CGAffineTransformConcat, &local_0x230, &local_0x200, r259, 64);
    r265 = [(id)r18 setTransform:&local_0x230];
    r266 = [(id)r4 presentViewController:r5 animated:0 completion:&local_0x1c8];
    if ((*stack_chk_guard) != &local_0x328) goto label_0x1d228c;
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
