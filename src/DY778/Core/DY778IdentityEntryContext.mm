// ============================================================================
//  DY778IdentityEntryContext.mm
//  Subsystem : DY778 / Core
//  Hierarchy : DY778IdentityEntryContext : NSObject
//  Layout    : Binary Class @ 0x885c00 | Instance Size: 88 bytes
//  Members   : 11 ivars, 11 properties, 23 methods, 18 helper/hook funcs
//  Pref Keys : DY778.liveIdentity.entry
//  Class Refs: NSDictionary, NSNumber, NSObject, NSString, NSThread, arg0
// ============================================================================

#import "DYinsHeaders.h"
#import "HostAppHeaders.h"

#pragma mark - Associated Static Helpers, Block Callbacks & Hook Replacements

// [0x2daf3c..0x2dafbc]
DYVal hook_or_fn_0x2daf3c(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3;
    DYVal v8;
    double d0 = 0.0;
    if (!*(arg0 + 0x20)) goto label_0x2dafa8;
    r1 = DYCallSDK(CACurrentMediaTime, *(arg0 + 0x20), arg1, arg2, arg3);
    if (v8 < 9218868437227405311) goto label_0x2dafac;
    if (d0 > *(arg0 + 0x20)[0x18]) goto label_0x2dafac;
    *(*(arg0 + 0x20) + 0x10) = 4;
    *(*(arg0 + 0x20) + 0x8) = (*(arg0 + 0x20)[0x8] + 1);
    r2 = DYMsg(*(arg0 + 0x20), @selector(fail:), @"切换超时，已暂停自动请求。请退出直播间后重试");
    goto label_0x2dafac;
    r3 = DYMsg(arg1, @selector(invalidate));
    return arg1;

label_0x2dafa8: ;
label_0x2dafac: ;
    return (DYVal)DYVal();
}

// [0x2dafbc..0x2db034]
DYVal hook_or_fn_0x2dafbc(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2;
    DYVal local_0x8;
    r1 = hook_or_fn_0x2db54c(&local_0x8, (arg0 + 0x28), arg2, arg3);
    return (&local_0x8 + 0x28);
    r2 = __Unwind_Resume((&local_0x8 + 0x28), (arg0 + 0x28), arg2, arg3);
    return (DYVal)DYVal();
}

// [0x2db034..0x2db54c]
DYVal hook_or_fn_0x2db034(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12, r13, r14, r15, r16;
    DYVal r17, r18, r19, r20, r21, r22, r23, r24, r25, r26, r27, r28, r29, r30, r31, r32;
    DYVal r33, r34, r35, r36, r37, r38, r39, r40, r41, r42, r43, r44, r45, r46, r47, r48;
    DYVal r49, r50, r51, r52, r53, r54, r55, r56, r57, r58, r59, r60, r61, r62, r63, r64;
    DYVal r65;
    DYVal local_0x10, local_0x50;
    DYVal stack_chk_guard, v0, v1, v8, w1;
    double d8 = 0.0;
    if (!*(arg0 + 0x28)) goto label_0x2db1dc;
    if (stack_chk_guard != arg0[0x30]) goto label_0x2db1dc;
    if (*(arg0 + 0x28)[0x10] != 1) goto label_0x2db1dc;
    r1 = DYMsg(*(arg0 + 0x28), @selector(isCurrent));
    if (!r1) goto label_0x2db1d0;
    r2 = DYMsg(*(arg0 + 0x28), @selector(accountID));
    r3 = DYMsg(*(arg0 + 0x28), @selector(accountGeneration));
    r4 = hook_or_fn_0x2da8c0(r2, r3, arg2, arg3);
    if (!(r4 & 1)) goto label_0x2db1d0;
    r5 = DYCallSDK(CACurrentMediaTime, r2, r3, arg2, arg3);
    r6 = hook_or_fn_0x2da938(*(arg0 + 0x28), arg0[0x30], 1, arg3);
    if (!r6) goto label_0x2db1f0;
    *(*(arg0 + 0x28) + 0x10) = ((arg0[0x40] != 0) ? DYVal(2 ) : DYVal(4));
    *(*(arg0 + 0x28) + 0x18) = (d8 + 15);
    if (!(arg0[0x40] & 1)) goto label_0x2db1f0;
    r7 = hook_or_fn_0x2da848(r6, arg0[0x30], 1, arg3);
    r8 = DYMsg(*(arg0 + 0x28), @selector(targetGuest));
    r9 = DYMsg(*(arg0 + 0x28), @selector(identityToken));
    r10 = DYMsg(r7, @selector(setGuest:token:), r8, r9);
    if (!(r10 & 1)) goto label_0x2db1fc;
    r11 = hook_or_fn_0x2da848(r7, arg0[0x30], r8, r9);
    r12 = DYMsg(*(arg0 + 0x28), @selector(targetGuest));
    r13 = DYMsg(*(arg0 + 0x28), @selector(roomID));
    r14 = DYMsg(r11, @selector(pushRequestGuest:roomID:), r12, r13);
    r15 = DYMsg(*(arg0 + 0x28), @selector(usesMessageClient));
    if (!r15) goto label_0x2db208;
    r16 = DYMsg(*(arg0 + 0x28), @selector(config));
    r17 = DYMsg(*(arg0 + 0x28), @selector(receiver));
    r18 = DYMsg(*(arg0 + 0x28), @selector(diContext));
    r19 = DYMsg(DYMsg(arg0[0x38], @selector(alloc)), @selector(initWithConfig:receiver:diContext:), r16, r17, r18);
    goto label_0x2db24c;

label_0x2db1d0: ;
    r20 = DYMsg(*(arg0 + 0x28), @selector(fail:), @"房间或账号已变化，本次切换已停止");
    if (stack_chk_guard != v8) goto label_0x2db4b4;
    return *(arg0 + 0x28);

label_0x2db1f0: ;
    goto label_0x2db1d8;

label_0x2db1fc: ;
    goto label_0x2db1d8;

label_0x2db208: ;
    r21 = DYMsg(*(arg0 + 0x28), @selector(config));
    r22 = DYMsg(*(arg0 + 0x28), @selector(creator));
    r23 = DYMsg(*(arg0 + 0x28), @selector(decoder));
    r24 = DYMsg(DYMsg(v0, @selector(alloc)), @selector(initWithConfig:netConfig:decoder:), r21, r22, r23);
    if (!r24) goto label_0x2db3cc;
    r25 = DYMsg(*(arg0 + 0x28), @selector(roomID));
    r26 = hook_or_fn_0x2dae1c(r24, r25, r21, r22);
    r27 = DYMsg(*(arg0 + 0x28), @selector(config));
    r28 = DYMsg(*(arg0 + 0x28), @selector(roomID));
    r29 = hook_or_fn_0x2dae1c(r27, r28, r21, r22);
    r30 = DYMsg(*(arg0 + 0x28), @selector(identityToken));
    r31 = DYCallSDK(objc_setAssociatedObject, r24, 0x88be74, r30, 769);
    r32 = DYCallSDK(objc_setAssociatedObject, r24, 0x88be73, kCFBooleanTrue, 769);
    r33 = DYMsg(*(arg0 + 0x28), @selector(usesMessageClient));
    if (!r33) goto label_0x2db3dc;
    r34 = DYMsg(@[@"httpFetchParamsCallback", @"wsFetchParamsCallback", @"heartbeatData", @"firstFetchProcess", @"wrdsPreloadRoomIdArray", @"wrdsPreloadRangeN", @"enableStartEarlier", @"memberEnterFilter", @"memberEnterDiscard", @"messageFrequency"], @selector(countByEnumeratingWithState:objects:count:), &local_0x10, &local_0x50, 16);
    if (!r34) goto label_0x2db370;

label_0x2db310: ;
    if ((*DYVal(v8)) == (*DYVal(v8))) goto label_0x2db320;
    r35 = DYCallSDK(objc_enumerationMutation, @[@"httpFetchParamsCallback", @"wsFetchParamsCallback", @"heartbeatData", @"firstFetchProcess", @"wrdsPreloadRoomIdArray", @"wrdsPreloadRangeN", @"enableStartEarlier", @"memberEnterFilter", @"memberEnterDiscard", @"messageFrequency"]);
    r36 = DYMsg(*(arg0 + 0x28), @selector(previousClient));
    r37 = hook_or_fn_0x2f751c(r36, (*DYVal(v8))[0]);
    if (!r37) goto label_0x2db358;
    r38 = hook_or_fn_0x190f6c(r24, (*DYVal(v8))[0], r37);
    if ((0 + 1) < r34) goto label_0x2db314;
    r39 = DYMsg(@[@"httpFetchParamsCallback", @"wsFetchParamsCallback", @"heartbeatData", @"firstFetchProcess", @"wrdsPreloadRoomIdArray", @"wrdsPreloadRangeN", @"enableStartEarlier", @"memberEnterFilter", @"memberEnterDiscard", @"messageFrequency"], @selector(countByEnumeratingWithState:objects:count:), &local_0x10, &local_0x50, 16);
    if (r39) goto label_0x2db310;

label_0x2db370: ;
    r40 = DYMsg(*(arg0 + 0x28), @selector(targetGuest));
    if ((r40 & 1)) goto label_0x2db434;
    r41 = DYMsg(*(arg0 + 0x28), @selector(previousClient));
    r42 = hook_or_fn_0x2f751c(r41, @"decisionService");
    if (((r42 == 0) & 1)) goto label_0x2db434;
    r43 = hook_or_fn_0x2da990(r24, @"setupDecisionService");
    goto label_0x2db434;

label_0x2db3cc: ;
    r44 = DYMsg(*(arg0 + 0x28), @selector(fail:), @"直播连接未能重建，请退出直播间后重新进入");
    goto label_0x2db484;

label_0x2db3dc: ;
    r45 = DYMsg(*(arg0 + 0x28), @selector(creator));
    r46 = DYCallSDK(NSSelectorFromString, @"setUseUnifiedClient:");
    r47 = DYMsg(r45, r46, 0);
    r48 = DYMsg(*(arg0 + 0x28), @selector(creator));
    r49 = hook_or_fn_0x2db588(r24, @"setDataReceiver:", r48);

label_0x2db434: ;
    r50 = DYMsg(*(arg0 + 0x28), @selector(creator));
    r51 = hook_or_fn_0x2db588(r50, @"setImClient:", r24);
    r52 = DYMsg(*(arg0 + 0x28), @selector(setPreviousClient:), 0);
    r53 = DYCallSDK(objc_setAssociatedObject, arg0[0x20], 0x88be75, kCFBooleanTrue, 769);
    r54 = hook_or_fn_0x2da990(arg0[0x20], @"enterRoomWithoutDispatch", kCFBooleanTrue, 769);

label_0x2db488: ;

label_0x2db48c: ;
    r55 = hook_or_fn_0x2da848();
    r56 = DYMsg(r55, @selector(restoreRequestContext:), r14);
    if (0) goto label_0x2db4b8;
    goto label_0x2db1dc;

label_0x2db4b4: ;

label_0x2db4b8: ;
    r57 = DYCallSDK(objc_exception_rethrow);
    goto label_0x2db4f8;
    goto label_0x2db4d4;
    if (!0) goto label_0x2db548;

label_0x2db4d4: ;
    r58 = DYCallSDK(objc_end_catch);
    goto label_0x2db548;
    if (!w1) goto label_0x2db544;
    r59 = DYCallSDK(objc_terminate, r58);
    goto label_0x2db4f8;
    if (w1) goto label_0x2db504;
    goto label_0x2db548;
    goto label_0x2db4f8;

label_0x2db4f8: ;
    if (!v1) goto label_0x2db548;

label_0x2db504: ;
    if (w1 != 2) goto label_0x2db538;
    r60 = DYCallSDK(objc_begin_catch, v0);
    r61 = DYMsg(*(arg0 + 0x28), @selector(fail:), @"直播连接刷新失败，请退出直播间后重新进入");
    r62 = DYCallSDK(objc_end_catch, r60, @"直播连接刷新失败，请退出直播间后重新进入");
    goto label_0x2db488;
    if (!w1) goto label_0x2db548;
    r63 = DYCallSDK(objc_end_catch, r62, @"直播连接刷新失败，请退出直播间后重新进入");
    r64 = DYCallSDK(objc_begin_catch, r62, @"直播连接刷新失败，请退出直播间后重新进入");
    goto label_0x2db48c;

label_0x2db544: ;
    r65 = __Unwind_Resume(v0);

label_0x2db1d8: ;
label_0x2db1dc: ;
label_0x2db24c: ;
label_0x2db314: ;
label_0x2db320: ;
label_0x2db358: ;
label_0x2db484: ;
label_0x2db538: ;
label_0x2db548: ;
    return (DYVal)DYVal();
}

// [0x2db54c..0x2db588] // Refs: NSThread
DYVal hook_or_fn_0x2db54c(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2;
    r1 = DYMsg(objc_getClass("NSThread"), @selector(isMainThread));
    if (!r1) goto label_0x2db578;
    return (arg0[0x10])(arg0, arg1, arg2, arg3);
    goto label_0x2db57c;
    r2 = DYCallSDK(dispatch_async, dispatch_main_q, arg0, arg2, arg3);

label_0x2db57c: ;
    return arg0;

label_0x2db578: ;
    return (DYVal)DYVal();
}

// [0x2db588..0x2db5d8]
DYVal hook_or_fn_0x2db588(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3;
    r1 = hook_or_fn_0x2da9d0(arg0, arg1, "@", arg3);
    if (!r1) goto label_0x2db5c4;
    r2 = DYCallSDK(NSSelectorFromString, arg1, arg1, "@", arg3);
    r3 = DYMsg(arg0, r2, arg2);
    return arg0;

label_0x2db5c4: ;
    return (DYVal)DYVal();
}

// [0x2db6ac..0x2db760]
DYVal hook_or_fn_0x2db6ac(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9;
    r1 = hook_or_fn_0x2da848(arg2, arg1, arg2, arg3);
    r2 = DYMsg(r1, @selector(pushRequestGuest:roomID:), arg1, arg0);
    return (arg2[0x10])(arg2, arg1, arg1, arg0);

label_0x2db6fc: ;
    r3 = hook_or_fn_0x2da848();
    r4 = DYMsg(r3, @selector(restoreRequestContext:), r2);
    if (0) goto label_0x2db730;
    return arg0;

label_0x2db730: ;
    r5 = DYCallSDK(objc_exception_rethrow);
    goto label_0x2db748;
    if (!0) goto label_0x2db74c;

label_0x2db748: ;
    r6 = DYCallSDK(objc_end_catch);
    r7 = __Unwind_Resume(r5);
    r8 = DYCallSDK(objc_terminate, r7);
    r9 = DYCallSDK(objc_begin_catch, r8);
    goto label_0x2db6fc;

label_0x2db74c: ;
    return (DYVal)DYVal();
}

// [0x2db760..0x2db860]
DYVal hook_or_fn_0x2db760(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11;
    r1 = hook_or_fn_0x2db860(arg0, arg1, arg2, arg3);
    if (!r1) goto label_0x2db7a0;
    goto label_0x2db7b4;

label_0x2db7a0: ;
    r2 = hook_or_fn_0x2db860(arg1);
    r3 = DYMsg(r2, @selector(length));
    if (r3) goto label_0x2db830;
    if (!arg0) goto label_0x2db7dc;
    r4 = DYCallSDK(object_getClass, arg0);
    r5 = DYCallSDK(NSStringFromClass, r4);
    goto label_0x2db7e4;

label_0x2db7dc: ;

label_0x2db7e4: ;
    r6 = DYMsg(@"", @selector(hasPrefix:), @"IESLiveIM");
    if ((r6 & 1)) goto label_0x2db804;
    r7 = DYMsg(@"", @selector(hasPrefix:), @"HTSLiveMessageActionCreator");
    if (!r7) goto label_0x2db82c;

label_0x2db804: ;
    r8 = hook_or_fn_0x2da848();
    r9 = DYMsg(r8, @selector(currentRoomID));
    r10 = DYMsg(r9, @selector(length));
    if (!r10) goto label_0x2db844;
    r11 = hook_or_fn_0x2dad14(r9);
    goto label_0x2db848;

label_0x2db844: ;
    return 0;

label_0x2db7b4: ;
label_0x2db82c: ;
label_0x2db830: ;
label_0x2db848: ;
    return (DYVal)DYVal();
}

// [0x2db860..0x2db994] // Refs: NSString
DYVal hook_or_fn_0x2db860(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12;
    DYVal local_0x0, local_0x48;
    DYVal stack_chk_guard, v8;
    if (!arg0) goto label_0x2db8ec;
    r1 = DYCallSDK(objc_getAssociatedObject, arg0, 0x88bb97, arg2, arg3);
    r2 = DYMsg(objc_getClass("NSString"), @selector(class));
    r3 = DYCallSDK(objc_opt_isKindOfClass, r1, r2, arg2, arg3);
    if (!(r3 & 1)) goto label_0x2db8c0;
    r4 = DYMsg(r1, @selector(length));
    if (!r4) goto label_0x2db8c0;
    goto label_0x2db8e4;

label_0x2db8c0: ;
    r5 = hook_or_fn_0x2f7764(arg0);
    r6 = DYMsg(r5, @selector(length));
    if (!r6) goto label_0x2db908;
    goto label_0x2db8f0;

label_0x2db8ec: ;
    if (stack_chk_guard != v8) goto label_0x2db990;
    return 0;
    r7 = DYMsg(@[@"roomModel", @"room", @"context"], @selector(countByEnumeratingWithState:objects:count:), &local_0x0, &local_0x48, 16);
    if (!r7) goto label_0x2db988;

label_0x2db928: ;
    if ((*DYVal(v8)) == (*DYVal(v8))) goto label_0x2db93c;
    r8 = DYCallSDK(objc_enumerationMutation, @[@"roomModel", @"room", @"context"]);
    r9 = hook_or_fn_0x2f751c(arg0, (*DYVal(v8))[0]);
    r10 = hook_or_fn_0x2f7764(r9, (*DYVal(v8))[0]);
    r11 = DYMsg(r10, @selector(length));
    if (r11) goto label_0x2db8d8;
    if ((0 + 1) < r7) goto label_0x2db930;
    r12 = DYMsg(@[@"roomModel", @"room", @"context"], @selector(countByEnumeratingWithState:objects:count:), &local_0x0, &local_0x48, 16);
    if (r12) goto label_0x2db928;

label_0x2db988: ;
    goto label_0x2db8e0;

label_0x2db990: ;

label_0x2db8d8: ;
label_0x2db8e0: ;
label_0x2db8e4: ;
label_0x2db8f0: ;
label_0x2db908: ;
label_0x2db930: ;
label_0x2db93c: ;
    return (DYVal)DYVal();
}

// [0x2db994..0x2db9dc]
DYVal hook_or_fn_0x2db994(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2;
    r1 = hook_or_fn_0x2da848(arg0, arg1, arg2, arg3);
    r2 = DYMsg(r1, @selector(setNextRoomGuest:roomID:), arg1, arg0);
    return r2;
}

// [0x2db9dc..0x2dba18]
DYVal hook_or_fn_0x2db9dc(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2;
    r1 = hook_or_fn_0x2da848(arg0, arg1, arg2, arg3);
    r2 = DYMsg(r1, @selector(hasRoom:), arg0);
    return r2;
}

// [0x2dba18..0x2dba94]
DYVal hook_or_fn_0x2dba18(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8;
    r1 = DYMsg(arg0, @selector(length));
    if (!r1) goto label_0x2dba44;
    r2 = hook_or_fn_0x2dad14(arg0, arg1, arg2, arg3);
    if (!(r2 & 1)) goto label_0x2dba54;
    goto label_0x2dba7c;

label_0x2dba44: ;
    goto label_0x2dba7c;

label_0x2dba54: ;
    r3 = hook_or_fn_0x2da848();
    r4 = DYCallSDK(objc_sync_enter, r3);
    r5 = DYMsg(g_data_0x88e7f0, @selector(containsObject:), arg0);
    r6 = DYCallSDK(objc_sync_exit, r3, arg0);
    return r5;
    r7 = DYCallSDK(objc_sync_exit, r3, arg0);
    r8 = __Unwind_Resume(r5, arg0);

label_0x2dba7c: ;
    return (DYVal)DYVal();
}

// [0x2dba94..0x2dbaac]
DYVal hook_or_fn_0x2dba94(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    if (!(0x88be72 & 1)) goto label_0x2dbaa8;
    return 1;

label_0x2dbaa8: ;
    return hook_or_fn_0x302ae4();
}

// [0x2dbaac..0x2dbb6c]
DYVal hook_or_fn_0x2dbaac(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9;
    r1 = DYCallSDK(objc_getAssociatedObject, arg0, 0x88be77, arg2, arg3);
    r2 = DYMsg(r1, @selector(roomID));
    if (!r2) goto label_0x2dbafc;
    goto label_0x2dbb10;

label_0x2dbafc: ;
    r3 = hook_or_fn_0x2f7764(arg0);
    r4 = hook_or_fn_0x2da848(r2);
    r5 = DYMsg(r1, @selector(identityToken));
    r6 = DYMsg(r4, @selector(clearRoomGuest:token:), r3, r5);
    r7 = DYMsg(r1, @selector(invalidate));
    r8 = DYCallSDK(objc_setAssociatedObject, arg0, 0x88be77, 0, 1);
    if (!r1) goto label_0x2dbb58;
    r9 = hook_or_fn_0x2daad8(r8, 0x88be77, 0, 1);
    return arg0;

label_0x2dbb10: ;
label_0x2dbb58: ;
    return (DYVal)DYVal();
}

// [0x2dbb6c..0x2dbbbc]
DYVal hook_or_fn_0x2dbb6c(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3;
    r1 = DYCallSDK(objc_getAssociatedObject, arg0, 0x88be77, arg2, arg3);
    if (!r1) goto label_0x2dbbac;
    if ((r1[0x10] - 1) > 1) goto label_0x2dbbac;
    r2 = DYMsg(r1, @selector(fail:), @"切换已暂停，请返回直播间后退出重进");
    r3 = DYMsg(r1, @selector(refresh));
    return r1;

label_0x2dbbac: ;
    return (DYVal)DYVal();
}

// [0x2dbbbc..0x2dbd78]
DYVal hook_or_fn_0x2dbbbc(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12, r13, r14, r15, r16;
    DYVal r17, r18, r19, r20, r21, r22, r23, r24;
    DYVal v8;
    r1 = DYMsg(arg0[0x20], @selector(isEqualToString:), @"enterRoomWithoutDispatch");
    if (!r1) goto label_0x2dbc0c;
    r2 = DYCallSDK(objc_getAssociatedObject, arg1, 0x88be75, @"enterRoomWithoutDispatch", arg3);
    r3 = DYMsg(r2, @selector(boolValue));
    goto label_0x2dbc10;

label_0x2dbc0c: ;
    r4 = DYCallSDK(objc_getAssociatedObject, arg1, 0x88be73);
    r5 = DYMsg(r4, @selector(boolValue));
    if (!r5) goto label_0x2dbc30;
    if ((1 & 1)) goto label_0x2dbd3c;

label_0x2dbc30: ;
    r6 = hook_or_fn_0x2f7764(arg1);
    if (!r6) goto label_0x2dbc54;
    goto label_0x2dbc9c;

label_0x2dbc54: ;
    r7 = hook_or_fn_0x2db860(arg1);
    if (!r7) goto label_0x2dbc78;
    goto label_0x2dbc98;

label_0x2dbc78: ;
    r8 = hook_or_fn_0x2da848();
    r9 = DYMsg(r8, @selector(currentRoomID));
    r10 = hook_or_fn_0x2dae1c(arg1, r9);
    r11 = hook_or_fn_0x2f751c(arg1, @"imClient");
    r12 = hook_or_fn_0x2dae1c(r11, r9);
    r13 = hook_or_fn_0x2da848(r11, r9);
    r14 = hook_or_fn_0x2dad14(r9, r9);
    r15 = DYMsg(r13, @selector(pushRequestGuest:roomID:), r14, r9);
    r16 = DYCallSDK(NSSelectorFromString, r13, r9, r14, r9);
    r17 = (v8[0x8][0x18])(arg1, r16, r14, r9);

label_0x2dbd14: ;
    r18 = hook_or_fn_0x2da848();
    r19 = DYMsg(r18, @selector(restoreRequestContext:), r15);
    if (0) goto label_0x2dbd48;

label_0x2dbd3c: ;
    return arg1;

label_0x2dbd48: ;
    r20 = DYCallSDK(objc_exception_rethrow);
    goto label_0x2dbd60;
    if (!0) goto label_0x2dbd64;

label_0x2dbd60: ;
    r21 = DYCallSDK(objc_end_catch);
    r22 = __Unwind_Resume(r20);
    r23 = DYCallSDK(objc_terminate, r22);
    r24 = DYCallSDK(objc_begin_catch, r23);
    goto label_0x2dbd14;

label_0x2dbc10: ;
label_0x2dbc98: ;
label_0x2dbc9c: ;
label_0x2dbd64: ;
    return (DYVal)DYVal();
}

// [0x2dbd78..0x2dbe5c] // Refs: NSString, arg0
DYVal hook_or_fn_0x2dbd78(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10;
    DYVal v4, v5;
    r1 = DYMsg(objc_getClass("NSString"), @selector(stringWithFormat:), @"%@.%@");
    r2 = DYCallSDK(NSSelectorFromString, arg1, arg1, @"%@.%@", arg3);
    r3 = DYMsg(g_data_0x88e7f8, @selector(containsObject:), r1);
    if ((r3 & 1)) goto label_0x2dbe4c;
    r4 = hook_or_fn_0x2dad5c(DYCallSDK(NSClassFromString, arg0), r2, arg2, arg3);
    if (!r4) goto label_0x2dbe4c;
    r5 = DYCallSDK(imp_implementationWithBlock, v4, r2, arg2, arg3);
    r6 = hook_or_fn_0x190c48(DYCallSDK(NSClassFromString, arg0), r2, r5, v5);
    if (!r6) goto label_0x2dbe28;
    r7 = DYMsg(g_data_0x88e7f8, @selector(addObject:), r1);
    goto label_0x2dbe2c;
    r8 = DYCallSDK(imp_removeBlock, r5, r2, r1, v5);

label_0x2dbe2c: ;
    r9 = DYMsg(@"LiveIdentity.", @selector(stringByAppendingString:), r1);
    r10 = hook_or_fn_0x19213c(r9, r6, r1);
    return v4;

label_0x2dbe28: ;
label_0x2dbe4c: ;
    return (DYVal)DYVal();
}

// [0x2dbe5c..0x2dc474] // Keys: DY778.liveIdentity.entry | Refs: DY778IdentityEntryContext, NSDictionary, NSNumber, NSObject
DYVal hook_or_fn_0x2dbe5c(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12, r13, r14, r15, r16;
    DYVal r17, r18, r19, r20, r21, r22, r23, r24, r25, r26, r27, r28, r29, r30, r31, r32;
    DYVal r33, r34, r35, r36, r37, r38, r39, r40, r41, r42, r43, r44, r45, r46, r47, r48;
    DYVal r49, r50, r51, r52, r53, r54, r55, r56, r57, r58, r59, r60, r61, r62, r63, r64;
    DYVal r65, r66;
    DYVal local_0x30, local_0x90;
    DYVal stack_chk_guard, v0, v2, v29, v8, w1;
    r1 = DYMsg(arg3, @selector(copy));
    r2 = hook_or_fn_0x2f7764(arg2, arg1, arg2, arg3);
    if (!r2) goto label_0x2dbeb4;
    goto label_0x2dbec8;

label_0x2dbeb4: ;
    r3 = hook_or_fn_0x2f7764(arg1);
    r4 = hook_or_fn_0x2f274c(r3);
    r5 = hook_or_fn_0x2da848(r4);
    r6 = hook_or_fn_0x2dacc4(r5);
    r7 = DYMsg(r5, @selector(prepareRoomID:defaultGuest:), r3, r6);
    r8 = hook_or_fn_0x2dae1c(arg1, r3, r3, r6);
    r9 = hook_or_fn_0x2dae1c(arg2, r3, r3, r6);
    r10 = DYMsg(objc_getClass("NSNumber"), @selector(numberWithBool:), r7);
    r11 = DYMsg(objc_getClass("NSDictionary"), @selector(dictionaryWithObjects:forKeys:count:), (v29 - 0x70), (v29 - 0x80), 2);
    r12 = DYCallSDK(objc_setAssociatedObject, arg1, 0x88be78, r11, 769);
    if (arg0[0x28] != 1) goto label_0x2dbfdc;
    r13 = DYMsg(objc_getClass("NSThread"), @selector(isMainThread));
    if (!r13) goto label_0x2dbfdc;
    r14 = hook_or_fn_0x2dcb00(arg1, @"roomModel", r11, 769);
    if (!r14) goto label_0x2dbfdc;
    if (r14[0x10] != 2) goto label_0x2dbfd4;
    r15 = DYMsg(r14, @selector(entryCaptured));
    if (!(r15 & 1)) goto label_0x2dc348;

label_0x2dbfd4: ;
    goto label_0x2dc398;

label_0x2dbfdc: ;

label_0x2dbfe8: ;
    r16 = DYMsg(objc_getClass("NSObject"), @selector(new));
    r17 = DYCallSDK(objc_setAssociatedObject, arg1, 0x88be79, r16, 769);
    if (arg0[0x28] != 1) goto label_0x2dc06c;
    r18 = DYMsg(objc_getClass("DY778IdentityEntryContext"), @selector(new));
    r19 = DYMsg(r18, @selector(setService:), arg1);
    r20 = DYMsg(r18, @selector(setState:), 0);
    r21 = DYMsg(0, @selector(identityToken));
    r22 = DYMsg(r18, @selector(setSession:), r21);
    r23 = DYMsg(r18, @selector(setHadState:), 0);
    if (!0) goto label_0x2dc098;
    goto label_0x2dc09c;

label_0x2dc06c: ;
    r24 = DYCallSDK(objc_getAssociatedObject, arg2, 0x88be7a);
    if (!r24) goto label_0x2dc120;
    goto label_0x2dc170;

label_0x2dc098: ;

label_0x2dc09c: ;
    r25 = DYMsg(r24, @selector(setStateGeneration:), v2);
    r26 = DYMsg(r24, @selector(setRequestToken:), r16);
    r27 = DYMsg(r24, @selector(setRoomID:), r3);
    r28 = DYMsg(r24, @selector(setGuest:), r7);
    r29 = DYMsg(r24, @selector(setTicket:), 0);
    r30 = hook_or_fn_0x191df0(r29, 0);
    r31 = hook_or_fn_0x211e1c(&local_0x90, 0);
    r32 = DYMsg(r24, @selector(setAccountID:), r31);
    r33 = DYMsg(r24, @selector(setAccountGeneration:), r31);
    if (!arg2) goto label_0x2dc1c0;
    r34 = DYCallSDK(objc_setAssociatedObject, arg2, 0x88be7a, r24, 769);
    goto label_0x2dc1c0;

label_0x2dc120: ;
    r35 = DYMsg(objc_getClass("NSThread"), @selector(currentThread));
    r36 = DYMsg(r35, @selector(threadDictionary));
    r37 = DYMsg(r36, @selector(objectForKeyedSubscript:), @"DY778.liveIdentity.entry");
    if (!r37) goto label_0x2dc1c0;

label_0x2dc170: ;
    r38 = DYMsg(r37, @selector(roomID));
    r39 = DYMsg(r38, @selector(length));
    if (!r39) goto label_0x2dc1bc;
    r40 = DYMsg(r3, @selector(length));
    if (!r40) goto label_0x2dc1bc;
    r41 = DYMsg(r37, @selector(roomID));
    r42 = DYMsg(r41, @selector(isEqual:), r3);
    if ((r42 & 1)) goto label_0x2dc1c0;
    goto label_0x2dc1c0;

label_0x2dc1c0: ;
    if (0) goto label_0x2dc1ec;
    if (!(arg0[0x28] & 1)) goto label_0x2dc290;
    r43 = DYMsg(&local_0x30, @selector(copy));

label_0x2dc290: ;
    r44 = hook_or_fn_0x2da848();
    r45 = DYMsg(r44, @selector(pushRequestGuest:roomID:), r7, r3);
    r46 = DYMsg(objc_getClass("NSThread"), @selector(currentThread));
    r47 = DYMsg(r46, @selector(threadDictionary));
    r48 = DYMsg(r47, @selector(objectForKeyedSubscript:), @"DY778.liveIdentity.entry");
    if (!0) goto label_0x2dc308;
    r49 = DYMsg(r47, @selector(setObject:forKeyedSubscript:), 0, @"DY778.liveIdentity.entry");

label_0x2dc308: ;
    r50 = DYCallSDK(NSSelectorFromString, @"enterRoomWithRequestModel:finish:");
    r51 = (arg0[0x20][0x8][0x18])(arg1, r50, arg2, r43);
    if (!r48) goto label_0x2dc3c0;

label_0x2dc334: ;
    r52 = DYMsg(r47, @selector(setObject:forKeyedSubscript:), r48, @"DY778.liveIdentity.entry");
    goto label_0x2dc3cc;

label_0x2dc348: ;
    r53 = DYMsg(0, @selector(setEntryCaptured:), 1);
    r54 = DYMsg(0, @selector(owner));
    r55 = hook_or_fn_0x2f751c(r54, @"enterProcess", 1);
    r56 = DYCallSDK(objc_setAssociatedObject, r55, 0x88be75, 0, 769);

label_0x2dc398: ;
    goto label_0x2dbfe8;
    goto label_0x2dc460;
    goto label_0x2dc460;
    goto label_0x2dc460;
    if (!w1) goto label_0x2dc470;
    r57 = DYCallSDK(objc_begin_catch, v0);
    if (r48) goto label_0x2dc334;

label_0x2dc3c0: ;
    r58 = DYMsg(r55, @selector(removeObjectForKey:), @"DY778.liveIdentity.entry");

label_0x2dc3cc: ;
    r59 = hook_or_fn_0x2da848();
    r60 = DYMsg(r59, @selector(restoreRequestContext:), r45);
    if (1) goto label_0x2dc434;
    r61 = __Block_object_dispose(&local_0x90, 8, r45);
    if (stack_chk_guard != v8) goto label_0x2dc43c;
    return arg1;

label_0x2dc434: ;
    r62 = DYCallSDK(objc_exception_rethrow);

label_0x2dc43c: ;
    goto label_0x2dc450;
    if (!(1 & 1)) goto label_0x2dc464;

label_0x2dc450: ;
    r63 = DYCallSDK(objc_end_catch);
    goto label_0x2dc464;
    if (!w1) goto label_0x2dc46c;
    r64 = DYCallSDK(objc_terminate, r63);

label_0x2dc460: ;
    r65 = __Block_object_dispose(&local_0x90, 8);
    goto label_0x2dc470;

label_0x2dc46c: ;
    r66 = __Unwind_Resume(v0);

label_0x2dbec8: ;
label_0x2dc1bc: ;
label_0x2dc1ec: ;
label_0x2dc464: ;
label_0x2dc470: ;
    return (DYVal)DYVal();
}

// [0x2dc474..0x2dc5e0]
DYVal hook_or_fn_0x2dc474(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12, r13, r14, r15, r16;
    DYVal r17, r18;
    DYVal v30;
    r1 = DYMsg(arg2, @selector(copy));
    r2 = DYCallSDK(objc_getAssociatedObject, arg1, 0x88be78, arg2, v30);
    r3 = DYMsg(r2, @selector(objectForKeyedSubscript:), @"room");
    if (!r3) goto label_0x2dc4dc;
    goto label_0x2dc4f0;

label_0x2dc4dc: ;
    r4 = hook_or_fn_0x2f7764(arg1);
    if (!r2) goto label_0x2dc51c;
    r5 = DYMsg(r2, @selector(objectForKeyedSubscript:), @"guest");
    r6 = DYMsg(r5, @selector(boolValue));
    goto label_0x2dc528;

label_0x2dc51c: ;
    r7 = hook_or_fn_0x2dad14(r4);

label_0x2dc528: ;
    r8 = hook_or_fn_0x2da848();
    r9 = DYMsg(r8, @selector(pushRequestGuest:roomID:), r7, r4);
    r10 = DYCallSDK(NSSelectorFromString, @"exitRoom:", r7, r4);
    r11 = (arg0[0x20][0x8][0x18])(arg1, r10, r1, r4);

label_0x2dc570: ;
    r12 = hook_or_fn_0x2da848();
    r13 = DYMsg(r12, @selector(restoreRequestContext:), r9);
    if (0) goto label_0x2dc5b0;
    return arg1;

label_0x2dc5b0: ;
    r14 = DYCallSDK(objc_exception_rethrow);
    goto label_0x2dc5c8;
    if (!0) goto label_0x2dc5cc;

label_0x2dc5c8: ;
    r15 = DYCallSDK(objc_end_catch);
    r16 = __Unwind_Resume(r14);
    r17 = DYCallSDK(objc_terminate, r16);
    r18 = DYCallSDK(objc_begin_catch, r17);
    goto label_0x2dc570;

label_0x2dc4f0: ;
label_0x2dc5cc: ;
    return (DYVal)DYVal();
}

#pragma mark - @implementation DY778IdentityEntryContext

@implementation DY778IdentityEntryContext

// [0x2db5d8..0x2db5ec]
- (id)service {
    return self->_service;
}

// [0x2db5ec..0x2db5f0]
- (void)setService:(id)service {
    self->_service = service;
    return;
}

// [0x2db5f0..0x2db604]
- (id)state {
    return self->_state;
}

// [0x2db604..0x2db608]
- (void)setState:(id)state {
    self->_state = state;
    return;
}

// [0x2db608..0x2db60c]
- (id)session {
    return self->_session;
}

// [0x2db60c..0x2db628]
- (void)setSession:(id)session {
    self->_session = session;
    return;
}

// [0x2db628..0x2db62c]
- (id)requestToken {
    return self->_requestToken;
}

// [0x2db62c..0x2db648]
- (void)setRequestToken:(id)requestToken {
    self->_requestToken = requestToken;
    return;
}

// [0x2db648..0x2db64c]
- (id)roomID {
    return self->_roomID;
}

// [0x2db64c..0x2db650]
- (void)setRoomID:(id)roomID {
    self->_roomID = roomID;
    return;
}

// [0x2db650..0x2db654]
- (id)accountID {
    return self->_accountID;
}

// [0x2db654..0x2db658]
- (void)setAccountID:(id)accountID {
    self->_accountID = accountID;
    return;
}

// [0x2db658..0x2db65c]
- (NSUInteger)accountGeneration {
    return self->_accountGeneration;
}

// [0x2db65c..0x2db660]
- (void)setAccountGeneration:(NSUInteger)accountGeneration {
    self->_accountGeneration = accountGeneration;
    return;
}

// [0x2db660..0x2db664]
- (NSUInteger)ticket {
    return self->_ticket;
}

// [0x2db664..0x2db668]
- (void)setTicket:(NSUInteger)ticket {
    self->_ticket = ticket;
    return;
}

// [0x2db668..0x2db66c]
- (NSUInteger)stateGeneration {
    return self->_stateGeneration;
}

// [0x2db66c..0x2db670]
- (void)setStateGeneration:(NSUInteger)stateGeneration {
    self->_stateGeneration = stateGeneration;
    return;
}

// [0x2db670..0x2db674]
- (BOOL)guest {
    return self->_guest;
}

// [0x2db674..0x2db678]
- (void)setGuest:(BOOL)guest {
    self->_guest = guest;
    return;
}

// [0x2db678..0x2db67c]
- (BOOL)hadState {
    return self->_hadState;
}

// [0x2db67c..0x2db680]
- (void)setHadState:(BOOL)hadState {
    self->_hadState = hadState;
    return;
}


@end
