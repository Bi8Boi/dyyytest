// ============================================================================
//  DY778IdentityPresentationEpoch.mm
//  Subsystem : DY778 / Core
//  Hierarchy : DY778IdentityPresentationEpoch : NSObject
//  Layout    : Binary Class @ 0x885c50 | Instance Size: 112 bytes
//  Members   : 20 ivars, 20 properties, 41 methods, 28 helper/hook funcs
//  Class Refs: HTSLiveUserAPI, NSDate, NSDictionary, NSMutableArray, NSMutableDictionary, NSObject, NSString, NSThread
// ============================================================================

#import "DYinsHeaders.h"
#import "HostAppHeaders.h"

#pragma mark - Associated Static Helpers, Block Callbacks & Hook Replacements

// [0x2dc5e0..0x2dc6d8]
DYVal hook_or_fn_0x2dc5e0(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8;
    DYVal local_0x38, local_0x8;
    r1 = DYCallSDK(objc_getAssociatedObject, arg1, 0x88be73, arg2, arg3);
    r2 = DYMsg(r1, @selector(boolValue));
    if ((r2 & 1)) goto label_0x2dc6c4;
    r3 = hook_or_fn_0x302ae4(r1, 0x88be73, arg2, arg3);
    if (!r3) goto label_0x2dc658;
    r4 = hook_or_fn_0x2f5498(arg3, 0x88be73, arg2, arg3);
    if (!r4) goto label_0x2dc658;
    r5 = hook_or_fn_0x2dc730(arg1, &local_0x38, arg2, arg3);
    if (!r5) goto label_0x2dc6c0;
    goto label_0x2dc660;

label_0x2dc658: ;

label_0x2dc660: ;
    r6 = DYCallSDK(NSSelectorFromString, @"channel:closed:");
    r7 = (arg0[0x20][0x8][0x18])(arg1, r6, arg2, arg3);
    if (!0) goto label_0x2dc6c0;
    r8 = hook_or_fn_0x2db54c(&local_0x8, r6, arg2, arg3);
    return arg1;

label_0x2dc6c0: ;
label_0x2dc6c4: ;
    return (DYVal)DYVal();
}

// [0x2dc6d8..0x2dc730]
DYVal hook_or_fn_0x2dc6d8(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2;
    DYVal v8;
    r1 = DYCallSDK(objc_getAssociatedObject, arg1, 0x88be73, arg2, arg3);
    r2 = DYMsg(r1, @selector(boolValue));
    if ((r2 & 1)) goto label_0x2dc71c;
    return (v8[0x8][0x18])(arg1, 0x88be73, arg2, arg3);
    return arg1;

label_0x2dc71c: ;
    return (DYVal)DYVal();
}

// [0x2dc730..0x2dc7b8]
DYVal hook_or_fn_0x2dc730(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8;
    r1 = DYCallSDK(objc_sync_enter, arg0, arg1, arg2, arg3);
    r2 = DYCallSDK(objc_getAssociatedObject, arg0, 0x88be73, arg2, arg3);
    r3 = DYMsg(r2, @selector(boolValue));
    if ((r3 & 1)) goto label_0x2dc798;
    if (!arg1) goto label_0x2dc78c;
    r4 = DYCallSDK(objc_getAssociatedObject, arg0, 0x88be74, arg2, arg3);
    *arg1 = r4;
    r5 = DYCallSDK(objc_setAssociatedObject, arg0, 0x88be73, kCFBooleanTrue, 769);
    r6 = DYCallSDK(objc_sync_exit, arg0, 0x88be73, kCFBooleanTrue, 769);
    return arg0;
    r7 = DYCallSDK(objc_sync_exit, arg0, 0x88be73, kCFBooleanTrue, 769);
    r8 = __Unwind_Resume(arg0, 0x88be73, kCFBooleanTrue, 769);

label_0x2dc78c: ;
label_0x2dc798: ;
    return (DYVal)DYVal();
}

// [0x2dc7b8..0x2dc900]
DYVal hook_or_fn_0x2dc7b8(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11;
    DYVal local_0x10, local_0x50;
    DYVal stack_chk_guard, v8;
    r1 = hook_or_fn_0x2dc900(arg0[0x20], arg0[0x28], arg2, arg3);
    if (!r1) goto label_0x2dc8ec;
    r2 = hook_or_fn_0x2da990(arg0[0x20], @"stop", arg2, arg3);
    r3 = DYMsg(g_data_0x88e800, @selector(allObjects));
    r4 = DYMsg(r3, @selector(countByEnumeratingWithState:objects:count:), &local_0x10, &local_0x50, 16);
    if (!r4) goto label_0x2dc8e8;

label_0x2dc820: ;

label_0x2dc824: ;
    if ((*DYVal(v8)) == g_data_0x88e000) goto label_0x2dc834;
    r5 = DYCallSDK(objc_enumerationMutation, r3);

label_0x2dc834: ;
    if (!arg0[0x28]) goto label_0x2dc868;
    r6 = DYMsg(v8[0], @selector(identityToken));
    if (r6 == arg0[0x28]) goto label_0x2dc868;
    goto label_0x2dc8d0;

label_0x2dc868: ;
    r7 = DYMsg(v8[0], @selector(owner));
    r8 = hook_or_fn_0x2f751c(r7, @"messageActionCreator");
    r9 = hook_or_fn_0x2f751c(r8, @"imClient");
    if (!arg0[0x28]) goto label_0x2dc8b8;

label_0x2dc8b8: ;
    if (r9 != arg0[0x20]) goto label_0x2dc8d0;
    r10 = DYMsg(v8[0], @selector(fail:), @"游客消息连接需要验证，已暂停自动请求。请更新游客会话后重新进入");
    if ((0 + 1) < r4) goto label_0x2dc824;
    r11 = DYMsg(r3, @selector(countByEnumeratingWithState:objects:count:), &local_0x10, &local_0x50, 16);
    if (r11) goto label_0x2dc820;
    if (stack_chk_guard != v8) goto label_0x2dc8fc;
    return r3;

label_0x2dc8fc: ;

label_0x2dc8d0: ;
label_0x2dc8e8: ;
label_0x2dc8ec: ;
    return (DYVal)DYVal();
}

// [0x2dc900..0x2dc970]
DYVal hook_or_fn_0x2dc900(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3;
    r1 = DYCallSDK(objc_getAssociatedObject, arg0, 0x88be74, arg2, arg3);
    if (r1 == arg1) goto label_0x2dc944;
    goto label_0x2dc95c;
    r2 = DYCallSDK(objc_getAssociatedObject, arg0, 0x88be73, arg2, arg3);
    r3 = DYMsg(r2, @selector(boolValue));
    return r3;

label_0x2dc944: ;
label_0x2dc95c: ;
    return (DYVal)DYVal();
}

// [0x2dc970..0x2dca48] // GlobalBlock struct @ 0x746428
DYVal __global_block_invoke_0x2dc970(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8;
    DYVal local_0x8;
    DYVal v29;
    r1 = DYCallSDK(objc_getAssociatedObject, arg1, 0x88be73, arg2, arg3);
    r2 = DYMsg(r1, @selector(boolValue));
    if ((r2 & 1)) goto label_0x2dca30;
    r3 = hook_or_fn_0x302ae4(r1, 0x88be73, arg2, arg3);
    if (!r3) goto label_0x2dca10;
    r4 = hook_or_fn_0x2f5498(arg2, 0x88be73, arg2, arg3);
    if (!r4) goto label_0x2dca10;
    r5 = hook_or_fn_0x2dc730(arg1, (v29 - 0x28), arg2, arg3);
    if (!r5) goto label_0x2dca40;
    r6 = hook_or_fn_0x2db54c(&local_0x8, (v29 - 0x28), arg2, arg3);

label_0x2dca10: ;
    r7 = DYCallSDK(NSSelectorFromString, @"handleRemoteError:");
    r8 = (g_data_0x88e830)(arg1, r7, arg2);
    return arg1;
    goto label_0x2dca30;

label_0x2dca30: ;
label_0x2dca40: ;
    return (DYVal)DYVal();
}

// [0x2dca48..0x2dcb00]
DYVal hook_or_fn_0x2dca48(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6, r7;
    DYVal v0;
    r1 = hook_or_fn_0x2dc900(arg0[0x20], arg0[0x28], arg2, arg3);
    if (!r1) goto label_0x2dcaf8;
    r2 = hook_or_fn_0x2da990(arg0[0x20], @"cancelPermissionTimer", arg2, arg3);
    r3 = hook_or_fn_0x2f751c(arg0[0x20], @"audiencePing", arg2, arg3);
    r4 = hook_or_fn_0x2da990(r3, @"stopAudiencePing", arg2, arg3);
    r5 = hook_or_fn_0x2dcb00(arg0[0x20], @"guarder", arg2, arg3);
    if (!arg0[0x28]) goto label_0x2dcadc;
    r6 = DYMsg(r5, @selector(identityToken));
    if (r6 != arg0[0x28]) goto label_0x2dcaec;

label_0x2dcadc: ;
    r7 = DYMsg(r5, @selector(fail:), @"游客连接需要验证，已暂停自动请求。请更新游客会话后重新进入");

label_0x2dcaec: ;
    return r5;

label_0x2dcaf8: ;
    return v0;
}

// [0x2dcb00..0x2dcc2c]
DYVal hook_or_fn_0x2dcb00(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11;
    DYVal local_0x10, local_0x50;
    DYVal stack_chk_guard, v8;
    r1 = DYMsg(g_data_0x88e800, @selector(allObjects));
    r2 = DYMsg(r1, @selector(countByEnumeratingWithState:objects:count:), &local_0x10, &local_0x50, 16);
    if (!r2) goto label_0x2dcbf8;

label_0x2dcb48: ;
    if ((*DYVal(v8)) == g_data_0x88e000) goto label_0x2dcb58;
    r3 = DYCallSDK(objc_enumerationMutation, r1);
    r4 = DYMsg(arg1, @selector(isEqualToString:), @"guarder");
    r5 = DYMsg((*DYVal(v8))[0], @selector(owner));
    if (!(r4 & 1)) goto label_0x2dcba4;
    r6 = hook_or_fn_0x2f751c(r5, @"enterProcess", @"guarder");
    r7 = hook_or_fn_0x2f751c(r6, @"roomGuarder", @"guarder");
    goto label_0x2dcbb8;

label_0x2dcba4: ;
    r8 = hook_or_fn_0x2f751c(arg1);
    if (r8 != arg0) goto label_0x2dcbe0;
    r9 = DYMsg((*DYVal(v8))[0], @selector(roomID));
    r10 = DYMsg(r9, @selector(length));
    if (r10) goto label_0x2dcc00;
    if ((0 + 1) < r2) goto label_0x2dcb4c;
    r11 = DYMsg(r1, @selector(countByEnumeratingWithState:objects:count:), &local_0x10, &local_0x50, 16);
    if (r11) goto label_0x2dcb48;

label_0x2dcbf8: ;
    goto label_0x2dcc08;
    if (stack_chk_guard != v8) goto label_0x2dcc28;
    return 0;

label_0x2dcc28: ;

label_0x2dcb4c: ;
label_0x2dcb58: ;
label_0x2dcbb8: ;
label_0x2dcbe0: ;
label_0x2dcc00: ;
label_0x2dcc08: ;
    return (DYVal)DYVal();
}

// [0x2dcc2c..0x2dccbc] // GlobalBlock struct @ 0x746408
DYVal __global_block_invoke_0x2dcc2c(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6, r7;
    r1 = DYCallSDK(objc_getAssociatedObject, arg1, 0x88be73, arg2, arg3);
    r2 = DYMsg(r1, @selector(boolValue));
    if (!(r2 & 1)) goto label_0x2dcc68;

label_0x2dcc60: ;
    goto label_0x2dcca8;

label_0x2dcc68: ;
    r3 = hook_or_fn_0x302ae4();
    if (!r3) goto label_0x2dcc84;
    r4 = hook_or_fn_0x2f5498(arg2);
    if (!r4) goto label_0x2dcc84;
    r5 = hook_or_fn_0x2dc730(arg1, 0);
    goto label_0x2dcc60;

label_0x2dcc84: ;
    r6 = DYCallSDK(NSSelectorFromString, @"noNeedRetryEnterRoom:");
    r7 = (g_data_0x88e828)(arg1, r6, arg2);
    return r7;

label_0x2dcca8: ;
    return (DYVal)DYVal();
}

// [0x2dccbc..0x2dcdb4]
DYVal hook_or_fn_0x2dccbc(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4;
    DYVal local_0x8;
    r1 = DYCallSDK(objc_sync_enter, arg0[0x20], arg1, arg2, arg3);
    if (!(arg0[0x48][0x8][0x18] & 1)) goto label_0x2dccfc;
    r2 = DYCallSDK(objc_sync_exit, arg0[0x20], arg1, arg2, arg3);
    goto label_0x2dcda0;
    *(arg0[0x48][0x8] + 0x18) = 1;
    r3 = DYCallSDK(objc_sync_exit, arg0[0x20], arg1, arg2, arg3);
    r4 = hook_or_fn_0x2db54c(&local_0x8, arg1, arg2, arg3);

label_0x2dcda0: ;
    return arg1;

label_0x2dccfc: ;
    return (DYVal)DYVal();
}

// [0x2dcdb4..0x2dd238]
DYVal hook_or_fn_0x2dcdb4(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12, r13, r14, r15, r16;
    DYVal r17, r18, r19, r20, r21, r22, r23, r24, r25, r26, r27, r28, r29, r30, r31, r32;
    DYVal r33, r34, r35, r36, r37, r38, r39, r40, r41, r42, r43, r44, r45, r46, r47, r48;
    DYVal r49, r50, r51, r52;
    DYVal v0;
    r1 = DYCallSDK(objc_getAssociatedObject, arg0[0x20], 0x88be79, arg2, arg3);
    if (r1 == arg0[0x28]) goto label_0x2dcdfc;

label_0x2dcdf4: ;
    return v0;

label_0x2dcdfc: ;
    if (!r1) goto label_0x2dce70;
    r2 = DYMsg(r1, @selector(service));
    if (!r2) goto label_0x2dce70;
    r3 = DYMsg(r1, @selector(service));
    r4 = DYCallSDK(objc_getAssociatedObject, r3, 0x88be79);
    r5 = DYMsg(r1, @selector(requestToken));
    if (r4 == r5) goto label_0x2dce80;
    return r1;

label_0x2dce80: ;
    r6 = DYMsg(r1, @selector(accountID));
    r7 = DYMsg(r1, @selector(accountGeneration));
    r8 = hook_or_fn_0x2da8c0(r6, r7);
    if (!r8) goto label_0x2dce70;
    r9 = hook_or_fn_0x2f7764(arg0[0x28], r7);
    r10 = DYMsg(r9, @selector(length));
    if (!r10) goto label_0x2dcf14;
    r11 = DYMsg(r1, @selector(roomID));
    r12 = DYMsg(r11, @selector(length));
    if (!r12) goto label_0x2dcf10;
    r13 = DYMsg(r1, @selector(roomID));
    r14 = DYMsg(r9, @selector(isEqual:), r13);
    if (!r14) goto label_0x2dce6c;
    goto label_0x2dcf14;

label_0x2dcf14: ;
    r15 = DYMsg(r1, @selector(state));
    if (!r15) goto label_0x2dcf38;
    goto label_0x2dcf60;

label_0x2dcf38: ;
    r16 = DYMsg(r1, @selector(service));
    r17 = hook_or_fn_0x2dcb00(r16, @"roomModel");
    r18 = DYMsg(r1, @selector(hadState));
    if (!r18) goto label_0x2dcfb8;
    if (!r17) goto label_0x2dce68;
    r19 = DYMsg(r17, @selector(identityToken));
    r20 = DYMsg(r1, @selector(session));
    if (r19 != r20) goto label_0x2dce60;
    r21 = DYMsg(r1, @selector(stateGeneration));
    if (r17[0x8] != r21) goto label_0x2dce68;
    r22 = DYMsg(r1, @selector(ticket));
    if (!r22) goto label_0x2dcff0;
    if (!r17) goto label_0x2dce68;
    r23 = DYMsg(r1, @selector(ticket));
    if (r17[0x8] != r23) goto label_0x2dce68;
    if (r17[0x10] != 2) goto label_0x2dce68;
    r24 = DYMsg(r17, @selector(isCurrent));
    if (!(r24 & 1)) goto label_0x2dce68;
    goto label_0x2dcff4;

label_0x2dcff0: ;
    if (!r17) goto label_0x2dd08c;

label_0x2dcff4: ;
    r25 = DYMsg(r17, @selector(roomID));
    r26 = DYMsg(r1, @selector(roomID));
    r27 = DYMsg(r25, @selector(isEqual:), r26);
    if (!r27) goto label_0x2dce60;
    r28 = DYMsg(r17, @selector(owner));
    r29 = hook_or_fn_0x2f751c(r28, @"roomModel", r26);
    r30 = DYMsg(r1, @selector(service));
    if (r29 == r30) goto label_0x2dd068;
    goto label_0x2dce60;

label_0x2dd068: ;
    if (r17[0x10] == 1) goto label_0x2dce68;

label_0x2dd08c: ;
    r31 = DYMsg(r1, @selector(roomID));
    r32 = DYMsg(r31, @selector(length));
    if (!r32) goto label_0x2dd0e8;
    r33 = DYMsg(r1, @selector(roomID));
    r34 = hook_or_fn_0x2dad14(r33);
    r35 = DYMsg(r1, @selector(guest));
    if (r34 != r35) goto label_0x2dcdf4;
    goto label_0x2dd0fc;

label_0x2dd0fc: ;
    r36 = DYMsg(arg0[0x30], @selector(state));
    if (!r36) goto label_0x2dd120;
    goto label_0x2dd148;

label_0x2dd120: ;
    r37 = DYMsg(arg0[0x30], @selector(service));
    r38 = hook_or_fn_0x2dcb00(r37, @"roomModel");
    r39 = hook_or_fn_0x2da848(r36, @"roomModel");
    r40 = DYMsg(r39, @selector(pushRequestGuest:roomID:), arg0[0x60], arg0[0x40]);
    if (!arg0[0x50]) goto label_0x2dd18c;
    r41 = (arg0[0x50][0x10])(arg0[0x50], arg0[0x38], arg0[0x48], arg0[0x40]);

label_0x2dd18c: ;
    if (arg0[0x61] != 1) goto label_0x2dd1e4;
    if (!arg0[0x58]) goto label_0x2dd1b4;
    r42 = DYMsg(r38, @selector(receivedEntry:error:ticket:), arg0[0x38], arg0[0x48], arg0[0x58]);
    goto label_0x2dd1e4;

label_0x2dd1b4: ;
    if (arg0[0x60] != 1) goto label_0x2dd1e4;
    r43 = hook_or_fn_0x2dad14(arg0[0x40]);
    if (!r43) goto label_0x2dd1e4;
    r44 = hook_or_fn_0x2f5498(arg0[0x48]);
    if (!r44) goto label_0x2dd1e4;
    r45 = DYMsg(r38, @selector(fail:), @"游客连接需要验证，已暂停自动请求。请更新游客会话后重新进入");

label_0x2dd1e4: ;

label_0x2dd1e8: ;
    r46 = hook_or_fn_0x2da848();
    r47 = DYMsg(r46, @selector(restoreRequestContext:), r40);
    if (!0) goto label_0x2dce70;
    r48 = DYCallSDK(objc_exception_rethrow, r46, r40);
    goto label_0x2dd220;
    if (!0) goto label_0x2dd224;

label_0x2dd220: ;
    r49 = DYCallSDK(objc_end_catch);
    r50 = __Unwind_Resume(r48);
    r51 = DYCallSDK(objc_terminate, r50);
    r52 = DYCallSDK(objc_begin_catch, r51);
    goto label_0x2dd1e8;

label_0x2dce60: ;
label_0x2dce68: ;
label_0x2dce6c: ;
label_0x2dce70: ;
label_0x2dcf10: ;
label_0x2dcf60: ;
label_0x2dcfb8: ;
label_0x2dd0e8: ;
label_0x2dd148: ;
label_0x2dd224: ;
    return (DYVal)DYVal();
}

// [0x2dd238..0x2dd26c]
DYVal hook_or_fn_0x2dd238(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    return __Block_object_assign((arg0 + 0x50), arg1[0x50], 7, arg3);
}

// [0x2dd26c..0x2dd35c] // GlobalBlock struct @ 0x746308
DYVal __global_block_invoke_0x2dd26c(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10;
    r1 = hook_or_fn_0x2db860(arg2, arg1, arg2, arg3);
    if (!r1) goto label_0x2dd2b4;
    goto label_0x2dd2fc;

label_0x2dd2b4: ;
    r2 = hook_or_fn_0x2db860(arg1);
    if (!r2) goto label_0x2dd2d8;
    goto label_0x2dd2f8;

label_0x2dd2d8: ;
    r3 = hook_or_fn_0x2da848();
    r4 = DYMsg(r3, @selector(currentRoomID));
    r5 = hook_or_fn_0x2dae1c(arg1, r4);
    r6 = hook_or_fn_0x2dae1c(arg2, r4);
    r7 = hook_or_fn_0x2dae1c(arg3, r4);
    r8 = DYCallSDK(objc_setAssociatedObject, arg1, 0x88be76, arg3, 1);
    r9 = DYCallSDK(NSSelectorFromString, @"setupWithMessageConfig:decoder:", 0x88be76, arg3, 1);
    r10 = (g_data_0x88e820)(arg1, r9, arg2, arg3);
    return arg1;

label_0x2dd2f8: ;
label_0x2dd2fc: ;
    return (DYVal)DYVal();
}

// [0x2dd35c..0x2dd3bc] // GlobalBlock struct @ 0x7462c8
DYVal __global_block_invoke_0x2dd35c(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4;
    r1 = DYCallSDK(objc_getAssociatedObject, arg1, 0x88be73, arg2, arg3);
    r2 = DYMsg(r1, @selector(boolValue));
    if ((r2 & 1)) goto label_0x2dd3b0;
    r3 = DYCallSDK(NSSelectorFromString, @"requestWithOnlyStatus:", 0x88be73, arg2, arg3);
    r4 = (g_data_0x88e818)(arg1, r3, arg2, arg3);

label_0x2dd3b0: ;
    return arg1;
}

// [0x2dd3bc..0x2dd420] // GlobalBlock struct @ 0x746288
DYVal __global_block_invoke_0x2dd3bc(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4;
    r1 = DYCallSDK(objc_getAssociatedObject, arg1, 0x88be73, arg2, arg3);
    r2 = DYMsg(r1, @selector(boolValue));
    if ((r2 & 1)) goto label_0x2dd410;
    r3 = DYCallSDK(NSSelectorFromString, @"fetchPermissionaWithSyncData:", 0x88be73, arg2, arg3);
    r4 = (g_data_0x88e810)(arg1, r3, arg2, arg3);
    return arg1;

label_0x2dd410: ;
    return (DYVal)DYVal();
}

// [0x2dd420..0x2dd4b4] // GlobalBlock struct @ 0x746268
DYVal __global_block_invoke_0x2dd420(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6;
    if (!arg3) goto label_0x2dd448;
    goto label_0x2dd468;
    r1 = DYCallSDK(objc_getAssociatedObject, arg1, 0x88be75, arg2, arg3);
    r2 = DYMsg(r1, @selector(boolValue));
    r3 = DYCallSDK(objc_getAssociatedObject, arg1, 0x88be73, arg2, arg3);
    r4 = DYMsg(r3, @selector(boolValue));
    if (!r4) goto label_0x2dd488;
    if ((1 & 1)) goto label_0x2dd4a8;

label_0x2dd488: ;
    r5 = DYCallSDK(NSSelectorFromString, @"tryEnterRoom:retryIndex:");
    r6 = (g_data_0x88e808)(arg1, r5, arg2, arg3);

label_0x2dd4a8: ;
    return arg1;

label_0x2dd448: ;
label_0x2dd468: ;
    return (DYVal)DYVal();
}

// [0x2dd5e4..0x2dd658]
DYVal hook_or_fn_0x2dd5e4(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8;
    if (!arg0) goto label_0x2dd644;
    r1 = DYCallSDK(objc_setAssociatedObject, arg0, 0x88be7b, 0, 1);
    r2 = DYCallSDK(objc_getAssociatedObject, arg0, 0x88be7c, 0, 1);
    if (!r2) goto label_0x2dd640;
    r3 = hook_or_fn_0x2dd658(r2, 0x88be7c, 0, 1);
    r4 = DYCallSDK(objc_sync_enter, r3, 0x88be7c, 0, 1);
    r5 = DYMsg(r2, @selector(setRetired:), 1);
    r6 = DYCallSDK(objc_sync_exit, r3, 0x88be7c, 1, 1);

label_0x2dd644: ;
    return arg0;
    r7 = DYCallSDK(objc_sync_exit, r3);
    r8 = __Unwind_Resume(arg0);

label_0x2dd640: ;
    return (DYVal)DYVal();
}

// [0x2dd658..0x2dd6a4]
DYVal hook_or_fn_0x2dd658(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1;
    if (g_data_0x88e860 != -1) goto label_0x2dd68c;

label_0x2dd674: ;
    return g_data_0x88e858;

label_0x2dd68c: ;
    r1 = DYCallSDK(dispatch_once, 0x88e860, __global_block_0x2dd6a4);
    goto label_0x2dd674;
    return (DYVal)DYVal();
}

// [0x2dd6a4..0x2dd6e8] // GlobalBlock struct @ 0x746558 | Refs: NSMutableDictionary, NSObject
DYVal __global_block_invoke_0x2dd6a4(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2;
    r1 = DYMsg(objc_getClass("NSObject"), @selector(new));
    g_data_0x88e858 = r1;
    r2 = DYMsg(objc_getClass("NSMutableDictionary"), @selector(new));
    g_data_0x88e848 = r2;
    return g_data_0x88e848;
}

// [0x2dd6e8..0x2dda78] // Refs: NSThread
DYVal hook_or_fn_0x2dd6e8(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12, r13, r14, r15, r16;
    DYVal r17, r18, r19, r20, r21, r22, r23, r24, r25, r26, r27, r28, r29, r30, r31, r32;
    DYVal r33, r34, r35, r36, r37, r38, r39, r40, r41, r42, r43, r44, r45, r46, r47, r48;
    r1 = DYMsg(objc_getClass("NSThread"), @selector(isMainThread));
    if (!arg2) goto label_0x2dda1c;
    if (!arg0) goto label_0x2dda1c;
    if (!r1) goto label_0x2dda1c;
    r2 = DYMsg(arg1, @selector(length));
    if (!r2) goto label_0x2dda1c;
    r3 = hook_or_fn_0x2dda78(arg0, @"roomModel", arg2, arg3);
    r4 = hook_or_fn_0x2dda78(arg0, @"roomDI", arg2, arg3);
    if (!r3) goto label_0x2dda14;
    if (!r4) goto label_0x2dda14;
    r5 = hook_or_fn_0x2f7764(r3, @"roomDI", arg2, arg3);
    r6 = DYMsg(r5, @selector(isEqual:), arg1);
    if (!r6) goto label_0x2dda10;
    r7 = hook_or_fn_0x2ddae0(r4, @"IESLiveRoomService", arg1, arg3);
    if (r7 != r3) goto label_0x2dda14;
    r8 = DYCallSDK(objc_getAssociatedObject, arg0, 0x88be7c, arg1, arg3);
    if (!r8) goto label_0x2dd82c;
    r9 = DYMsg(r8, @selector(session));
    if (r9 != arg2) goto label_0x2dd828;
    r10 = DYMsg(r8, @selector(roomID));
    r11 = DYMsg(r10, @selector(isEqual:), arg1);
    if (!r11) goto label_0x2dd824;
    r12 = DYMsg(r8, @selector(guest));
    if (arg3 != r12) goto label_0x2dd824;
    r13 = DYMsg(r8, @selector(service));
    if (r13 == r3) goto label_0x2dda30;

label_0x2dd82c: ;
    r14 = hook_or_fn_0x21179c();
    r15 = hook_or_fn_0x2ddd90(arg1, 1);
    r16 = hook_or_fn_0x2dd658(r15, 1);
    r17 = DYCallSDK(objc_sync_enter, r16, 1);
    if (!r15) goto label_0x2dd894;
    r18 = DYMsg(r15, @selector(bound));
    if ((r18 & 1)) goto label_0x2dd88c;
    r19 = DYMsg(r15, @selector(retired));
    if ((r19 & 1)) goto label_0x2dd88c;
    r20 = DYMsg(r15, @selector(guest));
    if (arg3 == r20) goto label_0x2dd8b8;
    r21 = DYMsg(r15, @selector(setRetired:), 1);
    r22 = DYMsg(g_data_0x88e848, @selector(removeObjectForKey:), arg1);
    r23 = hook_or_fn_0x2ddd90(arg1, 1, arg1);
    if (!r23) goto label_0x2dd9ec;

label_0x2dd8b8: ;
    if (!r8) goto label_0x2dd8cc;
    if (r8 == r23) goto label_0x2dd8cc;
    r24 = DYMsg(r8, @selector(setRetired:), 1);
    r25 = DYMsg(r23, @selector(setOwner:), arg0);
    r26 = DYMsg(r23, @selector(setService:), r3);
    r27 = DYMsg(r23, @selector(setRoomDI:), r4);
    r28 = DYMsg(r23, @selector(setSession:), arg2);
    r29 = DYMsg(r23, @selector(setBound:), 1);
    r30 = DYCallSDK(objc_setAssociatedObject, arg0, 0x88be7c, r23, 1);
    r31 = DYCallSDK(objc_sync_exit, r16, 0x88be7c, r23, 1);
    r32 = DYCallSDK(objc_getAssociatedObject, arg0, 0x88be7b, r23, 1);
    if (!r32) goto label_0x2dda00;
    r33 = DYMsg(r32, @selector(objectForKeyedSubscript:), @"session");
    if (r33 != arg2) goto label_0x2dd9fc;
    r34 = DYMsg(r32, @selector(objectForKeyedSubscript:), @"room");
    r35 = DYMsg(r34, @selector(isEqual:), arg1);
    if (!r35) goto label_0x2dd9f8;
    r36 = DYMsg(r32, @selector(objectForKeyedSubscript:), @"guest");
    r37 = DYMsg(r36, @selector(boolValue));
    if (arg3 != r37) goto label_0x2dda00;
    r38 = DYMsg(r23, @selector(setNeedsRefresh:), 1);
    r39 = DYMsg(r32, @selector(objectForKeyedSubscript:), @"deadline");
    r40 = DYMsg(r39, @selector(doubleValue));
    r41 = DYMsg(r23, @selector(setRefreshDeadline:), @"deadline");
    r42 = DYCallSDK(objc_setAssociatedObject, arg0, 0x88be7b, 0, 1);
    goto label_0x2dda00;
    r43 = DYCallSDK(objc_sync_exit, r32, 0x88be7b, 0, 1);
    goto label_0x2dda0c;

label_0x2dda00: ;
    r44 = hook_or_fn_0x2ddc64(r32);
    return arg0;

label_0x2dda30: ;
    r45 = DYMsg(r8, @selector(roomDI));
    if (r45 != r4) goto label_0x2dd82c;
    r46 = hook_or_fn_0x2ddc64(r8);
    goto label_0x2dda10;
    r47 = DYCallSDK(objc_sync_exit, r32);
    r48 = __Unwind_Resume(r46);

label_0x2dd824: ;
label_0x2dd828: ;
label_0x2dd88c: ;
label_0x2dd894: ;
label_0x2dd8cc: ;
label_0x2dd9ec: ;
label_0x2dd9f8: ;
label_0x2dd9fc: ;
label_0x2dda0c: ;
label_0x2dda10: ;
label_0x2dda14: ;
label_0x2dda1c: ;
    return (DYVal)DYVal();
}

// [0x2dda78..0x2ddae0]
DYVal hook_or_fn_0x2dda78(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5;
    r1 = hook_or_fn_0x2de720(arg0, arg1, "@", NSArray0__struct);
    if (!r1) goto label_0x2ddac8;
    r2 = DYCallSDK(NSSelectorFromString, arg1, arg1, "@", NSArray0__struct);
    r3 = DYMsg(arg0, r2, "@");
    goto label_0x2ddacc;
    r4 = DYCallSDK(objc_begin_catch, r3, r2, "@", NSArray0__struct);
    r5 = DYCallSDK(objc_end_catch, r4, r2, "@", NSArray0__struct);

label_0x2ddac8: ;
    return 0;

label_0x2ddacc: ;
    return (DYVal)DYVal();
}

// [0x2ddae0..0x2ddc64] // Refs: NSMutableArray
DYVal hook_or_fn_0x2ddae0(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12, r13, r14, r15, r16;
    DYVal v30, w1;
    r1 = DYCallSDK(NSProtocolFromString, arg1, arg1, v30, arg3);
    r2 = DYMsg(objc_getClass("NSMutableArray"), @selector(new));
    if (!arg0) goto label_0x2ddc18;
    r3 = DYMsg(r2, @selector(count));
    if (r3 > 7) goto label_0x2ddc18;
    r4 = DYMsg(r2, @selector(containsObject:), arg0);
    if ((r4 & 1)) goto label_0x2ddc18;
    r5 = DYMsg(r2, @selector(addObject:), arg0);
    r6 = hook_or_fn_0x2dda78(arg0, @"realDI", arg0, arg3);
    r7 = hook_or_fn_0x2de720(r6, @"singletonObjectWithProtocol:protocolName:", "@", @[@"@", @"@"]);
    if (!r7) goto label_0x2ddba4;
    r8 = DYCallSDK(NSSelectorFromString, @"singletonObjectWithProtocol:protocolName:", @"singletonObjectWithProtocol:protocolName:", "@", @[@"@", @"@"]);
    r9 = DYMsg(r6, r8, r1);
    if (r9) goto label_0x2ddc20;

label_0x2ddba4: ;
    if (!r1) goto label_0x2ddbf0;
    r10 = hook_or_fn_0x2de720(arg0, @"cacheObjectWithProtocol:", "@", @[@"@"]);
    if (!r10) goto label_0x2ddbf0;
    r11 = DYCallSDK(NSSelectorFromString, @"cacheObjectWithProtocol:", @"cacheObjectWithProtocol:", "@", @[@"@"]);
    r12 = DYMsg(arg0, r11, r1);
    if (r12) goto label_0x2ddc20;

label_0x2ddbf0: ;
    r13 = hook_or_fn_0x2dda78(arg0, @"parentDI");
    if (r13) goto label_0x2ddb40;

label_0x2ddc18: ;
    goto label_0x2ddc24;
    return 0;
    goto label_0x2ddc4c;
    goto label_0x2ddc4c;
    goto label_0x2ddc4c;

label_0x2ddc4c: ;
    if (w1 != 1) goto label_0x2ddc60;
    r14 = DYCallSDK(objc_begin_catch);
    r15 = DYCallSDK(objc_end_catch, r14);
    goto label_0x2ddc18;

label_0x2ddc60: ;
    r16 = __Unwind_Resume();

label_0x2ddb40: ;
label_0x2ddc20: ;
label_0x2ddc24: ;
    return (DYVal)DYVal();
}

// [0x2ddc64..0x2ddd90] // Refs: NSDate
DYVal hook_or_fn_0x2ddc64(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12, r13, r14, r15, r16;
    DYVal r17, r18;
    DYVal local_0x8;
    DYVal v30;
    double d0 = 0.0, d8 = 0.0;
    r1 = DYMsg(arg0, @selector(needsRefresh));
    if (!r1) goto label_0x2ddd84;
    r2 = hook_or_fn_0x2ddf94(arg0, v30, arg2, arg3);
    if (!r2) goto label_0x2ddd84;
    r3 = DYMsg(arg0, @selector(bound));
    if (!r3) goto label_0x2ddd84;
    r4 = DYMsg(arg0, @selector(profileReloaded));
    if (!r4) goto label_0x2ddccc;
    r5 = DYMsg(arg0, @selector(fansRequested));
    if (!r5) goto label_0x2ddccc;
    r6 = DYMsg(arg0, @selector(vipRequested));
    if (!r6) goto label_0x2ddccc;
    r7 = DYMsg(arg0, @selector(ownerRequested));
    if ((r7 & 1)) goto label_0x2ddd84;

label_0x2ddccc: ;
    r8 = DYMsg(objc_getClass("NSDate"), @selector(date));
    r9 = DYMsg(r8, @selector(timeIntervalSince1970));
    r10 = DYMsg(arg0, @selector(refreshDeadline));
    if (d8 > d0) goto label_0x2ddd84;
    r11 = DYMsg(arg0, @selector(refreshAttempts));
    if (r11 > 19) goto label_0x2ddd84;
    r12 = DYMsg(arg0, @selector(nextRefreshAttempt));
    if (d8 > d0) goto label_0x2ddd84;
    r13 = DYMsg(arg0, @selector(refreshAttempts));
    r14 = DYMsg(arg0, @selector(setRefreshAttempts:), (r13 + 1));
    r15 = DYMsg(arg0, @selector(setNextRefreshAttempt:), (r13 + 1));
    r16 = DYMsg(arg0, @selector(roomID));
    r17 = DYMsg(arg0, @selector(guest));
    r18 = hook_or_fn_0x2db6ac(r16, r17, &local_0x8);
    return arg0;

label_0x2ddd84: ;
    return (DYVal)DYVal();
}

// [0x2ddd90..0x2ddf94] // Refs: DY778IdentityPresentationEpoch
DYVal hook_or_fn_0x2ddd90(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12, r13, r14, r15, r16;
    DYVal r17, r18, r19, r20, r21, r22, r23, r24, r25, r26, r27, r28;
    DYVal local_0x10, local_0x58, local_0x60;
    DYVal stack_chk_guard, v0, v30, v8;
    r1 = DYMsg(arg0, @selector(length));
    if (!r1) goto label_0x2ddf54;
    r2 = hook_or_fn_0x2db9dc(arg0, arg1, v30, arg3);
    if (!r2) goto label_0x2ddf54;
    r3 = hook_or_fn_0x2dd658(r2, arg1, v30, arg3);
    r4 = DYCallSDK(objc_sync_enter, r3, arg1, v30, arg3);
    r5 = DYMsg(g_data_0x88e848, @selector(objectForKeyedSubscript:), arg0);
    if (!arg1) goto label_0x2ddf44;
    if (r5) goto label_0x2ddf44;
    r6 = DYMsg(objc_getClass("DY778IdentityPresentationEpoch"), @selector(new));
    r7 = DYMsg(r6, @selector(setRoomID:), arg0);
    r8 = hook_or_fn_0x211e1c(&local_0x58, arg1, arg0, arg3);
    r9 = DYMsg(r6, @selector(setAccountID:), r8);
    r10 = DYMsg(r6, @selector(setAccountGeneration:), r8);
    r11 = hook_or_fn_0x2dad14(arg0, arg1, r8, arg3);
    r12 = DYMsg(r6, @selector(setGuest:), r11);
    r13 = DYMsg(g_data_0x88e848, @selector(setObject:forKeyedSubscript:), r6, arg0);
    r14 = DYMsg(g_data_0x88e848, @selector(count));
    if (r14 < 25) goto label_0x2ddf44;
    r15 = DYMsg(g_data_0x88e848, @selector(allKeys));
    r16 = DYMsg(r15, @selector(countByEnumeratingWithState:objects:count:), &local_0x10, &local_0x60, 16);
    if (!r16) goto label_0x2ddf40;

label_0x2dde90: ;
    if ((*DYVal(v8)) == g_data_0x88e000) goto label_0x2ddea0;
    r17 = DYCallSDK(objc_enumerationMutation, r15);
    r18 = DYMsg((*DYVal(v8))[0], @selector(isEqual:), arg0);
    if ((r18 & 1)) goto label_0x2ddf28;
    r19 = DYMsg(g_data_0x88e848, @selector(objectForKeyedSubscript:), (*DYVal(v8))[0]);
    r20 = DYMsg(r19, @selector(owner));
    if (!r20) goto label_0x2ddf0c;
    r21 = DYMsg(g_data_0x88e848, @selector(objectForKeyedSubscript:), (*DYVal(v8))[0]);
    r22 = DYMsg(r21, @selector(retired));
    if ((r22 & 1)) goto label_0x2ddf10;
    goto label_0x2ddf28;
    r23 = DYMsg(g_data_0x88e848, @selector(removeObjectForKey:), (*DYVal(v8))[0]);
    r24 = DYMsg(g_data_0x88e848, @selector(count));
    if (r24 < 25) goto label_0x2ddf40;
    if ((0 + 1) < r16) goto label_0x2dde94;
    r25 = DYMsg(r15, @selector(countByEnumeratingWithState:objects:count:), &local_0x10, &local_0x60, 16);
    if (r25) goto label_0x2dde90;

label_0x2ddf44: ;
    r26 = DYCallSDK(objc_sync_exit, r3);
    goto label_0x2ddf58;

label_0x2ddf54: ;
    if (stack_chk_guard != v8) goto label_0x2ddf70;
    return 0;

label_0x2ddf70: ;
    goto label_0x2ddf8c;
    goto label_0x2ddf8c;
    goto label_0x2ddf8c;
    goto label_0x2ddf8c;
    goto label_0x2ddf90;
    r27 = DYCallSDK(objc_sync_exit, r3);
    r28 = __Unwind_Resume(v0);

label_0x2dde94: ;
label_0x2ddea0: ;
label_0x2ddf0c: ;
label_0x2ddf10: ;
label_0x2ddf28: ;
label_0x2ddf40: ;
label_0x2ddf58: ;
label_0x2ddf8c: ;
label_0x2ddf90: ;
    return (DYVal)DYVal();
}

// [0x2ddf94..0x2de254]
DYVal hook_or_fn_0x2ddf94(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12, r13, r14, r15, r16;
    DYVal r17, r18, r19, r20, r21, r22, r23, r24, r25, r26, r27, r28, r29, r30;
    DYVal local_0x28;
    DYVal v30;
    if (!arg0) goto label_0x2de014;
    r1 = hook_or_fn_0x2dd658(arg0, v30, arg2, arg3);
    r2 = DYCallSDK(objc_sync_enter, r1, v30, arg2, arg3);
    r3 = DYMsg(arg0, @selector(retired));
    if (!(r3 & 1)) goto label_0x2ddfd4;
    r4 = DYCallSDK(objc_sync_exit, r1, v30, arg2, arg3);
    goto label_0x2de014;

label_0x2ddfd4: ;
    r5 = DYMsg(arg0, @selector(roomID));
    r6 = DYMsg(g_data_0x88e848, @selector(objectForKeyedSubscript:), r5);
    r7 = DYCallSDK(objc_sync_exit, r1, r5);
    if (r6 == arg0) goto label_0x2de028;

label_0x2de014: ;
    return 0;

label_0x2de028: ;
    r8 = hook_or_fn_0x21179c();
    r9 = hook_or_fn_0x211e1c(&local_0x28);
    r10 = DYMsg(arg0, @selector(accountGeneration));
    if (r5 != r10) goto label_0x2de0bc;
    r11 = DYMsg(arg0, @selector(accountID));
    r12 = DYMsg(r9, @selector(isEqual:), r11);
    if (!r12) goto label_0x2de0c4;
    r13 = DYMsg(arg0, @selector(roomID));
    r14 = hook_or_fn_0x2db9dc(r13, r11);
    if (!r14) goto label_0x2de0cc;
    r15 = DYMsg(arg0, @selector(roomID));
    r16 = hook_or_fn_0x2dad14(r15, r11);
    r17 = DYMsg(arg0, @selector(guest));
    if (r16 == r17) goto label_0x2de0d4;
    goto label_0x2de238;

label_0x2de0bc: ;
    goto label_0x2de244;

label_0x2de0c4: ;
    goto label_0x2de240;

label_0x2de0cc: ;
    goto label_0x2de23c;
    r18 = DYMsg(arg0, @selector(bound));
    if (!r18) goto label_0x2de14c;
    r19 = DYMsg(arg0, @selector(owner));
    r20 = DYMsg(arg0, @selector(service));
    r21 = DYMsg(arg0, @selector(roomDI));
    if (!r19) goto label_0x2de228;
    if (!r20) goto label_0x2de228;
    if (!r21) goto label_0x2de228;
    r22 = DYCallSDK(objc_getAssociatedObject, r19, 0x88be7c);
    if (r22 == arg0) goto label_0x2de154;
    goto label_0x2de224;

label_0x2de14c: ;
    goto label_0x2de234;

label_0x2de154: ;
    r23 = hook_or_fn_0x2dda78(r19, @"roomModel");
    if (r23 == r20) goto label_0x2de17c;
    goto label_0x2de220;

label_0x2de17c: ;
    r24 = hook_or_fn_0x2dda78(r19, @"roomDI");
    if (r24 == r21) goto label_0x2de1a8;
    goto label_0x2de218;

label_0x2de1a8: ;
    r25 = hook_or_fn_0x2ddae0(r21, @"IESLiveRoomService");
    if (r25 == r20) goto label_0x2de1d8;
    goto label_0x2de210;

label_0x2de1d8: ;
    r26 = hook_or_fn_0x2f7764(r20);
    r27 = DYMsg(arg0, @selector(roomID));
    r28 = DYMsg(r26, @selector(isEqual:), r27);

label_0x2de218: ;

label_0x2de220: ;
    goto label_0x2de018;
    r29 = DYCallSDK(objc_sync_exit, r9);
    r30 = __Unwind_Resume(r9);

label_0x2de018: ;
label_0x2de0d4: ;
label_0x2de210: ;
label_0x2de224: ;
label_0x2de228: ;
label_0x2de234: ;
label_0x2de238: ;
label_0x2de23c: ;
label_0x2de240: ;
label_0x2de244: ;
    return (DYVal)DYVal();
}

// [0x2de254..0x2de720] // Refs: HTSLiveUserAPI, NSDictionary, NSObject, NSString
DYVal hook_or_fn_0x2de254(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12, r13, r14, r15, r16;
    DYVal r17, r18, r19, r20, r21, r22, r23, r24, r25, r26, r27, r28, r29, r30, r31, r32;
    DYVal r33, r34, r35, r36, r37, r38, r39, r40, r41, r42, r43, r44, r45, r46, r47, r48;
    DYVal r49, r50;
    DYVal local_0x48, local_0x68, local_0x70;
    DYVal stack_chk_guard, v0, v29, v8, w1;
    r1 = DYMsg(arg0[0x20], @selector(ownerRequested));
    if ((r1 & 1)) goto label_0x2de534;
    r2 = DYMsg(arg0[0x20], @selector(guest));
    if (!r2) goto label_0x2de294;
    r3 = DYMsg(arg0[0x20], @selector(setOwnerRequested:), 1);
    goto label_0x2de534;

label_0x2de294: ;
    r4 = DYMsg(arg0[0x20], @selector(service));
    r5 = hook_or_fn_0x2dda78(r4, @"owner");
    r6 = hook_or_fn_0x2dda78(r5, @"idStr");
    r7 = hook_or_fn_0x2dda78(r5, @"secUid");
    r8 = DYMsg(objc_getClass("NSString"), @selector(class));
    r9 = DYCallSDK(objc_opt_isKindOfClass, r6, r8);
    if (!(r9 & 1)) goto label_0x2de528;
    r10 = DYMsg(r6, @selector(length));
    if (!r10) goto label_0x2de528;
    r11 = DYMsg(DYCallSDK(NSClassFromString, @"HTSLiveUserAPI"), @selector(new));
    r12 = hook_or_fn_0x2de720(r11, @"fetchUserInfoWithParams:tintTags:finished:", "v", @[@"@", @"@", @"@?"]);
    if (!r12) goto label_0x2de524;
    r13 = DYMsg(arg0[0x20], @selector(setOwnerRequested:), 1);
    r14 = DYMsg(arg0[0x20], @selector(setOwnerAPI:), r11);
    r15 = DYMsg(arg0[0x20], @selector(roomID));
    r16 = DYMsg(arg0[0x20], @selector(roomID));
    r17 = DYMsg(objc_getClass("NSDictionary"), @selector(dictionaryWithObjects:forKeys:count:), (v29 - 0xb8), &local_0x70, 11);
    *&local_0x68 = /* weak */ arg0[0x20];
    r18 = DYMsg(objc_getClass("NSObject"), @selector(new));
    r19 = DYCallSDK(NSSelectorFromString, @"fetchUserInfoWithParams:tintTags:finished:", &local_0x68, (v29 - 0xb8), &local_0x70);
    r20 = DYMsg(r11, r19, r17);
    r21 = __Block_object_dispose(&local_0x48, 8, r17, NSDictionary0__struct);
    r22 = DYMsg(arg0[0x20], @selector(profileReloaded));
    if ((r22 & 1)) goto label_0x2de55c;
    r23 = hook_or_fn_0x2de914(r22, 8, r17, NSDictionary0__struct);
    r24 = DYMsg((*DYVal(arg0)), @selector(setProfileReloaded:), r23);

label_0x2de55c: ;
    r25 = DYMsg(arg0[0x20], @selector(roomDI));
    r26 = hook_or_fn_0x2ddae0(r25, @"IESLiveUserRightsModuleFansGroupInterface");
    if (r26) goto label_0x2de5b8;
    r27 = DYMsg(arg0[0x20], @selector(roomDI));
    r28 = hook_or_fn_0x2ddae0(r27, @"IESLiveMixFansGroupSwiftRouter");

label_0x2de5b8: ;
    r29 = DYMsg(arg0[0x20], @selector(fansRequested));
    if ((r29 & 1)) goto label_0x2de604;
    r30 = hook_or_fn_0x2de720(r28, @"requestFansClubEntryInfoWithSource:", "v", @[@"Q"]);
    if (!r30) goto label_0x2de604;
    r31 = DYMsg(arg0[0x20], @selector(setFansRequested:), 1);
    r32 = DYCallSDK(NSSelectorFromString, @"requestFansClubEntryInfoWithSource:", @"requestFansClubEntryInfoWithSource:", 1, @[@"Q"]);
    r33 = DYMsg(r28, r32, 1);

label_0x2de604: ;
    r34 = DYMsg(v0, @selector(roomDI));
    r35 = hook_or_fn_0x2ddae0(r34, @"IESLivePrivilegeModuleSubscribeVIPInterface");
    r36 = DYMsg((*DYVal(arg0)), @selector(vipRequested));
    if ((r36 & 1)) goto label_0x2de684;
    r37 = hook_or_fn_0x2de720(r35, @"updateSubscribeVIPInfoWithType:completion:", "v", @[@"q", @"@?"]);
    if (!r37) goto label_0x2de684;
    r38 = DYMsg(arg0[0x20], @selector(setVipRequested:), 1);
    r39 = DYCallSDK(NSSelectorFromString, @"updateSubscribeVIPInfoWithType:completion:", @"updateSubscribeVIPInfoWithType:completion:", 1, @[@"q", @"@?"]);
    r40 = DYMsg(r35, r39, 1);
    if (stack_chk_guard != v8) goto label_0x2de69c;
    return r28;

label_0x2de69c: ;
    goto label_0x2de718;
    if (w1 != 1) goto label_0x2de6d8;
    r41 = DYCallSDK(objc_begin_catch, &local_0x68);
    r42 = DYMsg(r28, @selector(setOwnerAPI:), 0);
    r43 = DYCallSDK(objc_end_catch, r41, 0);
    goto label_0x2de4f4;
    r44 = DYCallSDK(objc_end_catch, r43, 0);

label_0x2de6d8: ;
    r45 = __Block_object_dispose(&local_0x48, 8);
    goto label_0x2de6a4;
    if (8 != 1) goto label_0x2de718;
    r46 = DYCallSDK(objc_begin_catch, r45, 8);
    r47 = DYCallSDK(objc_end_catch, r46, 8);
    goto label_0x2de684;
    if (8 != 1) goto label_0x2de718;
    r48 = DYCallSDK(objc_begin_catch, r47, 8);
    r49 = DYCallSDK(objc_end_catch, r48, 8);
    goto label_0x2de604;

label_0x2de718: ;
    r50 = __Unwind_Resume(r49);

label_0x2de4f4: ;
label_0x2de524: ;
label_0x2de528: ;
label_0x2de534: ;
label_0x2de684: ;
label_0x2de6a4: ;
    return (DYVal)DYVal();
}

// [0x2de720..0x2de834]
DYVal hook_or_fn_0x2de720(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12, r13, r14, r15, r16;
    DYVal r17;
    DYVal w1;
    if (!arg0) goto label_0x2de814;
    r1 = DYCallSDK(NSSelectorFromString, arg1, arg1, arg2, arg3);
    r2 = DYCallSDK(objc_opt_respondsToSelector, arg0, r1, arg2, arg3);
    if (!(r2 & 1)) goto label_0x2de814;
    r3 = DYMsg(arg0, @selector(methodSignatureForSelector:), r1);
    if (!r3) goto label_0x2de7e8;
    r4 = DYMsg(r3, @selector(methodReturnType));
    r5 = hook_or_fn_0x2defc8(r4, r1, r1, arg3);
    r6 = DYCallSDK(strcmp, r5, arg2, r1, arg3);
    if (r6) goto label_0x2de7e8;
    r7 = DYMsg(r3, @selector(numberOfArguments));
    r8 = DYMsg(arg3, @selector(count));
    if (r7 != (r8 + 2)) goto label_0x2de7e8;
    r9 = DYMsg(arg3, @selector(count));
    if (0 >= r9) goto label_0x2de7f4;
    r10 = DYMsg(r3, @selector(getArgumentTypeAtIndex:), (0 + 2));
    r11 = hook_or_fn_0x2defc8(r10, arg2, (0 + 2), arg3);
    r12 = DYMsg(arg3, @selector(objectAtIndexedSubscript:), ((0 + 2) - 2));
    r13 = DYMsg(r12, @selector(UTF8String));
    r14 = DYCallSDK(strcmp, r11, r13, ((0 + 2) - 2), arg3);
    if (!r14) goto label_0x2de794;

label_0x2de7e8: ;
    goto label_0x2de818;

label_0x2de7f4: ;
    goto label_0x2de7ec;
    goto label_0x2de804;
    goto label_0x2de804;

label_0x2de804: ;
    if (w1 != 1) goto label_0x2de830;
    r15 = DYCallSDK(objc_begin_catch);
    r16 = DYCallSDK(objc_end_catch, r15);

label_0x2de814: ;
    return 0;

label_0x2de830: ;
    r17 = __Unwind_Resume();

label_0x2de794: ;
label_0x2de7ec: ;
label_0x2de818: ;
    return (DYVal)DYVal();
}

// [0x2de834..0x2de914] // Refs: NSThread
DYVal hook_or_fn_0x2de834(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6;
    DYVal local_0x0;
    r1 = DYCallSDK(objc_sync_enter, arg0[0x20], arg1, arg2, arg3);
    if (!(arg0[0x30][0x8][0x18] & 1)) goto label_0x2de870;
    r2 = DYCallSDK(objc_sync_exit, arg0[0x20], arg1, arg2, arg3);
    goto label_0x2de8f8;
    *(arg0[0x30][0x8] + 0x18) = 1;
    r3 = DYCallSDK(objc_sync_exit, arg0[0x20], arg1, arg2, arg3);
    r4 = DYMsg(objc_getClass("NSThread"), @selector(isMainThread));
    if (!r4) goto label_0x2de8dc;
    return (DYVal(&local_0x0[0x10]))(&local_0x0, (arg0 + 0x38), arg2, arg3);
    goto label_0x2de8e4;
    r5 = DYCallSDK(dispatch_async, dispatch_main_q, &local_0x0, arg2, arg3);
    return arg1;
    r6 = __Unwind_Resume(arg1, &local_0x0, arg2, arg3);

label_0x2de870: ;
label_0x2de8dc: ;
label_0x2de8e4: ;
label_0x2de8f8: ;
    return (DYVal)DYVal();
}

#pragma mark - @implementation DY778IdentityPresentationEpoch

@implementation DY778IdentityPresentationEpoch

// [0x2dd4b4..0x2dd4b8]
- (id)roomID {
    return self->_roomID;
}

// [0x2dd4b8..0x2dd4bc]
- (void)setRoomID:(id)roomID {
    self->_roomID = roomID;
    return;
}

// [0x2dd4bc..0x2dd4c0]
- (id)accountID {
    return self->_accountID;
}

// [0x2dd4c0..0x2dd4c4]
- (void)setAccountID:(id)accountID {
    self->_accountID = accountID;
    return;
}

// [0x2dd4c4..0x2dd4c8]
- (NSUInteger)accountGeneration {
    return self->_accountGeneration;
}

// [0x2dd4c8..0x2dd4cc]
- (void)setAccountGeneration:(NSUInteger)accountGeneration {
    self->_accountGeneration = accountGeneration;
    return;
}

// [0x2dd4cc..0x2dd4e0]
- (id)owner {
    return self->_owner;
}

// [0x2dd4e0..0x2dd4e4]
- (void)setOwner:(id)owner {
    self->_owner = owner;
    return;
}

// [0x2dd4e4..0x2dd4f8]
- (id)service {
    return self->_service;
}

// [0x2dd4f8..0x2dd4fc]
- (void)setService:(id)service {
    self->_service = service;
    return;
}

// [0x2dd4fc..0x2dd510]
- (id)roomDI {
    return self->_roomDI;
}

// [0x2dd510..0x2dd514]
- (void)setRoomDI:(id)roomDI {
    self->_roomDI = roomDI;
    return;
}

// [0x2dd514..0x2dd518]
- (id)session {
    return self->_session;
}

// [0x2dd518..0x2dd534]
- (void)setSession:(id)session {
    self->_session = session;
    return;
}

// [0x2dd534..0x2dd538]
- (BOOL)guest {
    return self->_guest;
}

// [0x2dd538..0x2dd53c]
- (void)setGuest:(BOOL)guest {
    self->_guest = guest;
    return;
}

// [0x2dd53c..0x2dd540]
- (BOOL)bound {
    return self->_bound;
}

// [0x2dd540..0x2dd544]
- (void)setBound:(BOOL)bound {
    self->_bound = bound;
    return;
}

// [0x2dd544..0x2dd548]
- (BOOL)retired {
    return self->_retired;
}

// [0x2dd548..0x2dd54c]
- (void)setRetired:(BOOL)retired {
    self->_retired = retired;
    return;
}

// [0x2dd54c..0x2dd550]
- (BOOL)needsRefresh {
    return self->_needsRefresh;
}

// [0x2dd550..0x2dd554]
- (void)setNeedsRefresh:(BOOL)needsRefresh {
    self->_needsRefresh = needsRefresh;
    return;
}

// [0x2dd554..0x2dd558]
- (BOOL)profileReloaded {
    return self->_profileReloaded;
}

// [0x2dd558..0x2dd55c]
- (void)setProfileReloaded:(BOOL)profileReloaded {
    self->_profileReloaded = profileReloaded;
    return;
}

// [0x2dd55c..0x2dd560]
- (BOOL)fansRequested {
    return self->_fansRequested;
}

// [0x2dd560..0x2dd564]
- (void)setFansRequested:(BOOL)fansRequested {
    self->_fansRequested = fansRequested;
    return;
}

// [0x2dd564..0x2dd568]
- (BOOL)vipRequested {
    return self->_vipRequested;
}

// [0x2dd568..0x2dd56c]
- (void)setVipRequested:(BOOL)vipRequested {
    self->_vipRequested = vipRequested;
    return;
}

// [0x2dd56c..0x2dd570]
- (BOOL)ownerRequested {
    return self->_ownerRequested;
}

// [0x2dd570..0x2dd574]
- (void)setOwnerRequested:(BOOL)ownerRequested {
    self->_ownerRequested = ownerRequested;
    return;
}

// [0x2dd574..0x2dd578]
- (BOOL)ownerLoaded {
    return self->_ownerLoaded;
}

// [0x2dd578..0x2dd57c]
- (void)setOwnerLoaded:(BOOL)ownerLoaded {
    self->_ownerLoaded = ownerLoaded;
    return;
}

// [0x2dd57c..0x2dd580]
- (id)ownerAPI {
    return self->_ownerAPI;
}

// [0x2dd580..0x2dd59c]
- (void)setOwnerAPI:(id)ownerAPI {
    self->_ownerAPI = ownerAPI;
    return;
}

// [0x2dd59c..0x2dd5a0]
- (NSUInteger)refreshAttempts {
    return self->_refreshAttempts;
}

// [0x2dd5a0..0x2dd5a4]
- (void)setRefreshAttempts:(NSUInteger)refreshAttempts {
    self->_refreshAttempts = refreshAttempts;
    return;
}

// [0x2dd5a4..0x2dd5a8]
- (double)refreshDeadline {
    return self->_refreshDeadline;
}

// [0x2dd5a8..0x2dd5ac]
- (void)setRefreshDeadline:(double)refreshDeadline {
    self->_refreshDeadline = refreshDeadline;
    return;
}

// [0x2dd5ac..0x2dd5b0]
- (double)nextRefreshAttempt {
    return self->_nextRefreshAttempt;
}

// [0x2dd5b0..0x2dd5b4]
- (void)setNextRefreshAttempt:(double)nextRefreshAttempt {
    self->_nextRefreshAttempt = nextRefreshAttempt;
    return;
}


@end
