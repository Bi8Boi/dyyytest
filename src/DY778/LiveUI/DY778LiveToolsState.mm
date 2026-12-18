// ============================================================================
//  DY778LiveToolsState.mm
//  Subsystem : DY778 / LiveUI
//  Hierarchy : DY778LiveToolsState : NSObject <UIGestureRecognizerDelegate>
//  Layout    : Binary Class @ 0x886308 | Instance Size: 176 bytes
//  Members   : 26 ivars, 30 properties, 74 methods, 49 helper/hook funcs
//  Class Refs: DY778IdentityState, DY778LampRun, DY778LampVisit, DY778LiveEntryCollection, DY778LiveFloatingButton, DY778LiveToolsEditorController, DY778LiveToolsLongPress, DY778OverlayDoubleTap (+19 more)
// ============================================================================

#import "DYinsHeaders.h"
#import "HostAppHeaders.h"

#pragma mark - Associated Static Helpers, Block Callbacks & Hook Replacements

// [0x3027bc..0x3027c4]
DYVal hook_or_fn_0x3027bc(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    return DYMsg(arg0[0x20], @selector(openEditor));
}

// [0x3027c4..0x302804]
DYVal hook_or_fn_0x3027c4(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1;
    DYVal v0;
    if (!arg0) goto label_0x3027fc;
    if (!arg1) goto label_0x3027fc;
    if (!(*DYVal(arg0))) goto label_0x302800;
    if (!(*DYVal(arg1))) goto label_0x302800;
    r1 = DYCallSDK(strcmp, arg0, arg1, arg2, arg3);

label_0x3027fc: ;
    return v0;
    return 0;

label_0x302800: ;
    return (DYVal)DYVal();
}

// [0x302804..0x3029a4]
DYVal hook_or_fn_0x302804(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12, r13, r14, r15, r16;
    DYVal r17, r18, r19;
    DYVal local_0x0, local_0x40;
    DYVal stack_chk_guard, v8;
    r1 = DYMsg(arg0, @selector(length));
    if (!r1) goto label_0x302970;
    r2 = DYMsg(g_data_0x88e958, @selector(allObjects));
    r3 = DYMsg(r2, @selector(reverseObjectEnumerator));
    r4 = DYMsg(r3, @selector(countByEnumeratingWithState:objects:count:), &local_0x0, &local_0x40, 16);
    if (!r4) goto label_0x302968;

label_0x302870: ;
    if ((*DYVal(v8)) == g_data_0x88e000) goto label_0x302880;
    r5 = DYCallSDK(objc_enumerationMutation, r3);

label_0x302880: ;
    if (!v8[0]) goto label_0x302914;
    r6 = DYCallSDK(NSSelectorFromString, @"sendComment:commentContext:completion:");
    r7 = hook_or_fn_0x3029ec(v8[0], r6, "@@@");
    if ((r7 & 1)) goto label_0x3028b8;
    r8 = DYCallSDK(NSSelectorFromString, @"sendBarrage:commentContext:completion:", r6, "@@@");
    r9 = hook_or_fn_0x3029ec(v8[0], r8, "@@@");
    if (!r9) goto label_0x302920;

label_0x3028bc: ;
    r10 = hook_or_fn_0x2f7764(v8[0]);
    r11 = DYMsg(r10, @selector(length));
    if (!r11) goto label_0x302910;
    r12 = DYCallSDK(objc_getAssociatedObject, v8[0], 0x88be8a);
    r13 = DYMsg(r12, @selector(length));
    if (!r13) goto label_0x302900;
    r14 = DYMsg(r12, @selector(isEqualToString:), r10);
    if (!r14) goto label_0x30290c;
    r15 = DYMsg(arg0, @selector(isEqualToString:), r10);
    if ((r15 & 1)) goto label_0x302978;
    if ((0 + 1) < r4) goto label_0x302874;
    goto label_0x30295c;

label_0x302920: ;
    r16 = hook_or_fn_0x190d78(v8[0], @"store");
    r17 = DYCallSDK(NSSelectorFromString, @"sendCommentWithCommentContext:completion:", @"store");
    r18 = hook_or_fn_0x3029ec(r16, r17, "@@");
    if (r18) goto label_0x3028bc;
    goto label_0x302914;
    r19 = DYMsg(r3, @selector(countByEnumeratingWithState:objects:count:), &local_0x0, &local_0x40, 16);
    if (r19) goto label_0x302870;

label_0x302968: ;
    goto label_0x302984;

label_0x302970: ;
    goto label_0x302988;
    if (stack_chk_guard != v8) goto label_0x3029a0;
    return 0;

label_0x3029a0: ;

label_0x302874: ;
label_0x3028b8: ;
label_0x302900: ;
label_0x30290c: ;
label_0x302910: ;
label_0x302914: ;
label_0x30295c: ;
label_0x302978: ;
label_0x302984: ;
label_0x302988: ;
    return (DYVal)DYVal();
}

// [0x3029a4..0x3029e0]
DYVal hook_or_fn_0x3029a4(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3;
    DYVal v0;
    if (!(0x88be72 & 1)) goto label_0x3029c8;

label_0x3029b4: ;
    r1 = hook_or_fn_0x302c44(__global_block_0x302c80);
    goto label_0x3029d8;

label_0x3029c8: ;
    r2 = hook_or_fn_0x302ae4();
    if (!r2) goto label_0x3029d8;
    r3 = hook_or_fn_0x302aec(r2);
    if (r3) goto label_0x3029b4;

label_0x3029d8: ;
    return v0;
}

// [0x3029e0..0x3029ec]
DYVal hook_or_fn_0x3029e0(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal v0;
    if (!arg2) goto label_0x3029e8;
    return hook_or_fn_0x190f6c(arg0, arg1, arg2, arg3);

label_0x3029e8: ;
    return v0;
}

// [0x3029ec..0x302a20]
DYVal hook_or_fn_0x3029ec(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1;
    DYVal v0;
    if (!arg0) goto label_0x302a1c;
    r1 = DYCallSDK(object_getClass, arg0, arg1, arg2, arg3);
    return hook_or_fn_0x302a20(r1, arg1, "v", arg2);

label_0x302a1c: ;
    return v0;
}

// [0x302a20..0x302ae4]
DYVal hook_or_fn_0x302a20(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6, r7;
    DYVal local_0x0;
    DYVal cond, stack_chk_guard, w8, w9;
    if (!arg0) goto label_0x302ad0;
    r1 = DYCallSDK(class_getInstanceMethod, arg0, arg1, arg2, arg3);
    if (!r1) goto label_0x302ad0;
    r2 = DYCallSDK(method_getNumberOfArguments, r1, arg1, arg2, arg3);
    r3 = DYCallSDK(strlen, arg3, arg1, arg2, arg3);
    if (cond != 0) goto label_0x302ac4;
    r4 = DYCallSDK(method_getReturnType, r1, &local_0x0, 32, arg3);
    r5 = DYCallSDK(strchr, arg2, &local_0x0, 32, arg3);
    if (!r5) goto label_0x302ad0;
    r6 = DYCallSDK(strlen, arg3, &local_0x0, 32, arg3);
    if (0 >= r6) goto label_0x302acc;
    r7 = DYCallSDK(method_getArgumentType, r1, (0 + 2), &local_0x0, 32);
    if (arg3[0] == 0x51) goto label_0x302aa8;
    if (arg3[0] != 0x42) goto label_0x302ab4;
    if ((r3 + 2) == 0x42) goto label_0x302abc;
    if ((r3 + 2) != 0x63) goto label_0x302ac4;
    goto label_0x302abc;
    if ((r3 + 2) != 0x51) goto label_0x302ac4;
    goto label_0x302abc;

label_0x302ab4: ;
    if (w8 != w9) goto label_0x302ac4;

label_0x302abc: ;
    goto label_0x302a6c;

label_0x302ac4: ;
    goto label_0x302ad0;

label_0x302acc: ;
    if (stack_chk_guard != stack_chk_guard) goto label_0x302ae0;
    return 1;

label_0x302ae0: ;

label_0x302a6c: ;
label_0x302aa8: ;
label_0x302ad0: ;
    return (DYVal)DYVal();
}

// [0x302ae4..0x302aec]
DYVal hook_or_fn_0x302ae4(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    return hook_or_fn_0x2dad14(0, arg1, arg2, arg3);
}

// [0x302aec..0x302c44] // Refs: NSThread
DYVal hook_or_fn_0x302aec(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12, r13, r14;
    DYVal local_0x0, local_0x40;
    DYVal stack_chk_guard, v8;
    r1 = DYMsg(objc_getClass("NSThread"), @selector(isMainThread));
    if (!(r1 & 1)) goto label_0x302bf8;
    r2 = DYMsg(g_data_0x88e948, @selector(allObjects));
    r3 = DYMsg(r2, @selector(countByEnumeratingWithState:objects:count:), &local_0x0, &local_0x40, 16);
    if (!r3) goto label_0x302c1c;

label_0x302b34: ;
    if ((*DYVal(v8)) == g_data_0x88e000) goto label_0x302b44;
    r4 = DYCallSDK(objc_enumerationMutation, r2);
    r5 = DYMsg((*DYVal(v8))[0], @selector(active));
    if (!r5) goto label_0x302be0;
    r6 = DYMsg((*DYVal(v8))[0], @selector(owner));
    if (!r6) goto label_0x302be0;
    r7 = DYMsg((*DYVal(v8))[0], @selector(roomID));
    r8 = DYMsg(r7, @selector(length));
    if (!r8) goto label_0x302bd8;
    r9 = DYMsg((*DYVal(v8))[0], @selector(owner));
    r10 = DYMsg((*DYVal(v8))[0], @selector(roomID));
    r11 = hook_or_fn_0x302d00(r9, r10);
    if ((r11 & 1)) goto label_0x302c08;
    r12 = DYMsg((*DYVal(v8))[0], @selector(roomID));
    r13 = hook_or_fn_0x2db9dc(r12, r10);
    if ((r13 & 1)) goto label_0x302c18;
    goto label_0x302be0;
    if ((0 + 1) < r3) goto label_0x302b38;
    r14 = DYMsg(r2, @selector(countByEnumeratingWithState:objects:count:), &local_0x0, &local_0x40, 16);
    if (r14) goto label_0x302b34;
    goto label_0x302c1c;

label_0x302bf8: ;
    goto label_0x302c2c;

label_0x302c18: ;
    if (stack_chk_guard != 0x88be89) goto label_0x302c40;
    return 1;

label_0x302c40: ;

label_0x302b38: ;
label_0x302b44: ;
label_0x302bd8: ;
label_0x302be0: ;
label_0x302c08: ;
label_0x302c1c: ;
label_0x302c2c: ;
    return (DYVal)DYVal();
}

// [0x302c44..0x302c80] // Refs: NSThread
DYVal hook_or_fn_0x302c44(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2;
    r1 = DYMsg(objc_getClass("NSThread"), @selector(isMainThread));
    if (!r1) goto label_0x302c70;
    return (arg0[0x10])(arg0, arg1, arg2, arg3);
    goto label_0x302c74;
    r2 = DYCallSDK(dispatch_async, dispatch_main_q, arg0, arg2, arg3);

label_0x302c74: ;
    return arg0;

label_0x302c70: ;
    return (DYVal)DYVal();
}

// [0x302c80..0x302d00] // GlobalBlock struct @ 0x746cc8 | Refs: UIImpactFeedbackGenerator
DYVal __global_block_invoke_0x302c80(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5;
    DYVal v8;
    double d0 = 0.0, d1 = 0.0;
    r1 = DYCallSDK(CACurrentMediaTime, arg0, arg1, arg2, arg3);
    if ((d0 - d1) <= 0.45) goto label_0x302cb4;
    return r1;

label_0x302cb4: ;
    *(v8 + 0x938) = d0;
    r2 = hook_or_fn_0x192894(@"liveTools", ((0x88be72 != 0) ? DYVal(@"直播身份尚未确认，互动操作已暂停" ) : DYVal(@"当前为游客身份，暂不支持此操作")), 0, 0);
    r3 = DYMsg(DYMsg(objc_getClass("UIImpactFeedbackGenerator"), @selector(alloc)), @selector(initWithStyle:), 0);
    r4 = DYMsg(r3, @selector(prepare));
    r5 = DYMsg(r3, @selector(impactOccurred));
    return r3;
}

// [0x302d00..0x302ecc] // Refs: UIApplication
DYVal hook_or_fn_0x302d00(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12, r13, r14, r15, r16;
    DYVal r17, r18, r19, r20, r21, r22, r23, r24, r25, r26, r27, r28;
    DYVal v3, v30;
    double d0 = 0.0, d9 = 0.0;
    r1 = DYCallSDK(objc_getAssociatedObject, arg0, 0x88be88, v30, arg3);
    r2 = DYMsg(arg0, @selector(viewIfLoaded));
    r3 = DYMsg(r2, @selector(window));
    r4 = DYMsg(r1, @selector(active));
    if (!r4) goto label_0x302dcc;
    r5 = DYMsg(arg1, @selector(length));
    if (!r5) goto label_0x302dcc;
    r6 = DYMsg(r1, @selector(roomID));
    r7 = DYMsg(r6, @selector(isEqualToString:), arg1);
    if (!(r7 & 1)) goto label_0x302dc8;
    r8 = hook_or_fn_0x2f7764(arg0, 0x88be88, arg1, arg3);
    r9 = DYMsg(arg1, @selector(isEqualToString:), r8);
    if (!r9) goto label_0x302dc4;
    if (!r3) goto label_0x302dc4;
    r10 = DYMsg(r3, @selector(isHidden));
    if ((r10 & 1)) goto label_0x302dc4;
    r11 = DYMsg(r2, @selector(bounds));
    r12 = DYCallSDK(CGRectIsEmpty, r11, 0x88be88, r8, arg3);
    if ((r12 & 1)) goto label_0x302dc4;
    r13 = DYMsg(arg0, @selector(isBeingDismissed));
    if ((r13 & 1)) goto label_0x302dc4;
    r14 = DYMsg(arg0, @selector(isMovingFromParentViewController));
    if (!(r14 & 1)) goto label_0x302df0;

label_0x302dcc: ;
    return 0;
    r15 = DYMsg(objc_getClass("UIApplication"), @selector(sharedApplication));
    r16 = DYMsg(r15, @selector(applicationState));
    if (r16) goto label_0x302dcc;
    if (!r2) goto label_0x302e58;
    r17 = DYMsg(r2, @selector(isHidden));
    if ((r17 & 1)) goto label_0x302dc8;
    r18 = DYMsg(r2, @selector(alpha));
    if (d0 > 0.05) goto label_0x302dc8;
    r19 = DYMsg(r2, @selector(superview));
    if (r19) goto label_0x302e28;
    r20 = DYMsg(r2, @selector(bounds));
    r21 = DYMsg(r2, @selector(convertRect:toView:), r3, v3);
    r22 = DYMsg(r3, @selector(bounds));
    r23 = DYCallSDK(CGRectIntersection, r22, r3);
    r24 = DYCallSDK(CGRectIsNull, r23, r3);
    if ((r24 & 1)) goto label_0x302dcc;
    r25 = DYMsg(r3, @selector(bounds));
    r26 = DYMsg(r2, @selector(bounds));
    if (d9 < (d0 * 0.85)) goto label_0x302dcc;
    r27 = DYMsg(r3, @selector(bounds));
    r28 = DYMsg(r2, @selector(bounds));
    goto label_0x302dd0;

label_0x302dc4: ;
label_0x302dc8: ;
label_0x302dd0: ;
label_0x302df0: ;
label_0x302e28: ;
label_0x302e58: ;
    return (DYVal)DYVal();
}

// [0x302ecc..0x302f04]
DYVal hook_or_fn_0x302ecc(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2;
    if (!*(arg0 + 0x20)) goto label_0x302ef8;
    r1 = DYMsg(*(arg0 + 0x20), @selector(generation));
    if (r1 != arg0[0x28]) goto label_0x302ef8;
    r2 = DYMsg(*(arg0 + 0x20), @selector(sendScheduledText));

label_0x302ef8: ;
    return *(arg0 + 0x20);
}

// [0x302f04..0x302f78]
DYVal hook_or_fn_0x302f04(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6;
    r1 = DYMsg(*(arg0 + 0x28), @selector(active));
    if (!r1) goto label_0x302f68;
    r2 = DYMsg(arg0[0x20], @selector(UTF8String));
    r3 = DYMsg(*(arg0 + 0x28), @selector(roomID));
    r4 = DYMsg(r3, @selector(UTF8String));
    r5 = hook_or_fn_0x3027c4(r2, r4, arg2, arg3);
    if (!r5) goto label_0x302f68;
    r6 = DYMsg(*(arg0 + 0x28), @selector(startScheduleWithText:interval:), arg1, arg3);
    return arg1;

label_0x302f68: ;
    return (DYVal)DYVal();
}

// [0x302f78..0x302fa0]
DYVal hook_or_fn_0x302f78(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1;
    if (!*(arg0 + 0x20)) goto label_0x302f94;
    r1 = DYMsg(*(arg0 + 0x20), @selector(stopSchedule));

label_0x302f94: ;
    return *(arg0 + 0x20);
}

// [0x302fa0..0x302fc4]
DYVal hook_or_fn_0x302fa0(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1;
    r1 = DYMsg(*(arg0 + 0x20), @selector(setEditorPending:), 0);
    return *(arg0 + 0x20);
}

// [0x302fc4..0x303070]
DYVal hook_or_fn_0x302fc4(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6;
    if (!*(arg0 + 0x28)) goto label_0x303054;
    r1 = DYMsg(*(arg0 + 0x28), @selector(roomID));
    r2 = DYMsg(arg0[0x20], @selector(isEqualToString:), r1);
    if (!r2) goto label_0x303050;
    r3 = DYMsg(*(arg0 + 0x28), @selector(owner));
    r4 = hook_or_fn_0x302d00(r3, arg0[0x20], r1, arg3);
    if (!r4) goto label_0x30304c;
    r5 = hook_or_fn_0x2dad14(arg0[0x20], arg0[0x20], r1, arg3);
    if (!r5) goto label_0x30304c;
    if ((arg0 & 1)) goto label_0x303054;
    goto label_0x303060;
    r6 = DYMsg(*(arg0 + 0x28), @selector(setGuestNoticePending:), 0);
    return 0;

label_0x30304c: ;
label_0x303050: ;
label_0x303054: ;
label_0x303060: ;
    return (DYVal)DYVal();
}

// [0x303070..0x3030a8]
DYVal hook_or_fn_0x303070(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2;
    r1 = DYMsg(*(arg0 + 0x28), @selector(setGuestNoticeRoomID:), arg0[0x20]);
    r2 = DYMsg(*(arg0 + 0x28), @selector(setGuestNoticePending:), 0);
    return *(arg0 + 0x28);
}

// [0x3030a8..0x3030c8]
DYVal hook_or_fn_0x3030a8(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1;
    r1 = DYMsg(*(arg0 + 0x20), @selector(refresh));
    return *(arg0 + 0x20);
}

// [0x3030c8..0x3031b0] // Refs: NSThread
DYVal hook_or_fn_0x3030c8(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10;
    DYVal local_0x0, local_0x48;
    DYVal stack_chk_guard, v8;
    r1 = DYMsg(objc_getClass("NSThread"), @selector(isMainThread));
    if (!r1) goto label_0x303184;
    r2 = DYMsg(arg0, @selector(length));
    if (!r2) goto label_0x303184;
    r3 = DYMsg(g_data_0x88e948, @selector(allObjects));
    r4 = DYMsg(r3, @selector(countByEnumeratingWithState:objects:count:), &local_0x0, &local_0x48, 16);
    if (!r4) goto label_0x303190;

label_0x303114: ;
    if ((*DYVal(v8)) == g_data_0x88e000) goto label_0x303124;
    r5 = DYCallSDK(objc_enumerationMutation, r3);
    r6 = DYMsg((*DYVal(v8))[0], @selector(roomID));
    r7 = DYMsg(r6, @selector(isEqual:), arg0);
    if (!(r7 & 1)) goto label_0x303168;
    r8 = DYMsg((*DYVal(v8))[0], @selector(owner));
    r9 = hook_or_fn_0x302d00(r8, arg0, arg0);
    if ((r9 & 1)) goto label_0x30318c;
    goto label_0x30316c;
    if ((0 + 1) < r4) goto label_0x303118;
    r10 = DYMsg(r3, @selector(countByEnumeratingWithState:objects:count:), &local_0x0, &local_0x48, 16);
    if (r10) goto label_0x303114;
    goto label_0x303190;

label_0x303184: ;
    goto label_0x303194;

label_0x30318c: ;
    if (stack_chk_guard != v8) goto label_0x3031ac;
    return 1;

label_0x3031ac: ;

label_0x303118: ;
label_0x303124: ;
label_0x303168: ;
label_0x30316c: ;
label_0x303190: ;
label_0x303194: ;
    return (DYVal)DYVal();
}

// [0x3031b0..0x30323c]
DYVal hook_or_fn_0x3031b0(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6;
    r1 = hook_or_fn_0x2f7764(arg0, arg1, arg2, arg3);
    r2 = hook_or_fn_0x2dad14(r1, arg1, arg2, arg3);
    if (!(r2 & 1)) goto label_0x3031e8;
    goto label_0x303228;

label_0x3031e8: ;
    r3 = hook_or_fn_0x2db9dc(r1);
    if (!r3) goto label_0x303214;
    r4 = hook_or_fn_0x191df0(r3);
    r5 = DYMsg(r4, @selector(length));
    if (!r5) goto label_0x303214;
    goto label_0x303228;

label_0x303214: ;
    r6 = (g_data_0x88e988)(arg0, 1);
    return r6;

label_0x303228: ;
    return (DYVal)DYVal();
}

// [0x30323c..0x303320] // Refs: NSString, arg0
DYVal hook_or_fn_0x30323c(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8;
    DYVal v4, v5;
    r1 = DYMsg(objc_getClass("NSString"), @selector(stringWithFormat:), @"%@.%@");
    if (!v4) goto label_0x30330c;
    if (!v5) goto label_0x30330c;
    if ((*DYVal(v5))) goto label_0x30330c;
    r2 = DYMsg(g_data_0x88e940, @selector(containsObject:), r1);
    if ((r2 & 1)) goto label_0x30330c;
    r3 = DYCallSDK(NSSelectorFromString, arg1, arg1, r1, arg3);
    r4 = hook_or_fn_0x302a20(DYCallSDK(NSClassFromString, arg0), r3, arg2, arg3);
    if (!r4) goto label_0x30330c;
    r5 = hook_or_fn_0x190c48(DYCallSDK(NSClassFromString, arg0), r3, v4, v5);
    if (!r5) goto label_0x3032e8;
    r6 = DYMsg(g_data_0x88e940, @selector(addObject:), r1);

label_0x3032e8: ;
    r7 = DYMsg(@"直播间工具 / ", @selector(stringByAppendingString:), r1);
    r8 = hook_or_fn_0x19213c(r7, r5, r1);
    return arg0;

label_0x30330c: ;
    return (DYVal)DYVal();
}

// [0x303320..0x303360]
DYVal hook_or_fn_0x303320(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2;
    r1 = (g_data_0x88e990)(arg0, arg1, arg2, arg3);
    r2 = hook_or_fn_0x304960(r1, arg1, arg2, arg3);
    return r2;
}

// [0x303360..0x3033a0]
DYVal hook_or_fn_0x303360(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2;
    r1 = (g_data_0x88e998)(arg0, arg1, arg2, arg3);
    r2 = hook_or_fn_0x304960(r1, arg1, arg2, arg3);
    return r2;
}

// [0x3033a0..0x303454]
DYVal hook_or_fn_0x3033a0(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6;
    r1 = hook_or_fn_0x2f7764(arg3, arg1, arg2, arg3);
    r2 = hook_or_fn_0x2dad14(r1, arg1, arg2, arg3);
    if (!(r2 & 1)) goto label_0x3033f4;
    goto label_0x30341c;

label_0x3033f4: ;
    r3 = hook_or_fn_0x2db9dc(r1);
    if (!r3) goto label_0x30341c;
    r4 = hook_or_fn_0x191df0(r3);
    r5 = DYMsg(r4, @selector(length));

label_0x30341c: ;
    r6 = (g_data_0x88e9a0)(arg0, arg1, ((r5 == 0) ? 0 : (0 + 1)), arg3);
    return arg0;
}

// [0x303454..0x303460]
DYVal hook_or_fn_0x303454(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    return (g_data_0x88e9a8)(arg0, arg1, arg2, arg3);
}

// [0x303460..0x30346c]
DYVal hook_or_fn_0x303460(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    return (g_data_0x88e9b0)(arg0, arg1, arg2, arg3);
}

// [0x30346c..0x303478]
DYVal hook_or_fn_0x30346c(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    return (g_data_0x88e9b8)(arg0, arg1, arg2, arg3);
}

// [0x303478..0x303484]
DYVal hook_or_fn_0x303478(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    return (g_data_0x88e9c0)(arg0, arg1, arg2, arg3);
}

// [0x303484..0x303490]
DYVal hook_or_fn_0x303484(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    return (g_data_0x88e9c8)(arg0, arg1, arg2, arg3);
}

// [0x303490..0x3034e8]
DYVal hook_or_fn_0x303490(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1;
    DYVal v4;
    r1 = hook_or_fn_0x3029a4(v4, arg1, arg2, arg3);
    if ((r1 & 1)) goto label_0x3034d0;
    return (g_data_0x88e9d0)(arg0, arg1, arg2, arg3);
    return arg0;

label_0x3034d0: ;
    return (DYVal)DYVal();
}

// [0x3034e8..0x303540]
DYVal hook_or_fn_0x3034e8(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1;
    DYVal v4;
    r1 = hook_or_fn_0x3029a4(v4, arg1, arg2, arg3);
    if ((r1 & 1)) goto label_0x303528;
    return (g_data_0x88e9d8)(arg0, arg1, arg2, arg3);
    return arg0;

label_0x303528: ;
    return (DYVal)DYVal();
}

// [0x303540..0x303598]
DYVal hook_or_fn_0x303540(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1;
    DYVal v4;
    r1 = hook_or_fn_0x3029a4(v4, arg1, arg2, arg3);
    if ((r1 & 1)) goto label_0x303580;
    return (g_data_0x88e9e0)(arg0, arg1, arg2, arg3);
    return arg0;

label_0x303580: ;
    return (DYVal)DYVal();
}

// [0x303598..0x303610]
DYVal hook_or_fn_0x303598(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2;
    DYVal v6;
    r1 = hook_or_fn_0x3029a4(v6, arg1, arg2, arg3);
    if ((r1 & 1)) goto label_0x3035f4;
    r2 = (g_data_0x88e9e8)(arg0, arg1, arg2, arg3);
    return arg0;

label_0x3035f4: ;
    return (DYVal)DYVal();
}

// [0x303610..0x30365c]
DYVal hook_or_fn_0x303610(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1;
    r1 = hook_or_fn_0x3029a4(arg3, arg1, arg2, arg3);
    if ((r1 & 1)) goto label_0x303648;
    return (g_data_0x88e9f0)(arg0, arg1, arg2, arg3);
    return arg0;

label_0x303648: ;
    return (DYVal)DYVal();
}

// [0x30365c..0x3036a8]
DYVal hook_or_fn_0x30365c(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1;
    r1 = hook_or_fn_0x3029a4(arg3, arg1, arg2, arg3);
    if ((r1 & 1)) goto label_0x303694;
    return (g_data_0x88e9f8)(arg0, arg1, arg2, arg3);
    return arg0;

label_0x303694: ;
    return (DYVal)DYVal();
}

// [0x3036a8..0x3036f8]
DYVal hook_or_fn_0x3036a8(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1;
    DYVal v4;
    r1 = hook_or_fn_0x3029a4(v4, arg1, arg2, arg3);
    if ((r1 & 1)) goto label_0x3036e4;
    return (g_data_0x88ea00)(arg0, arg1, arg2, arg3);
    return arg0;

label_0x3036e4: ;
    return (DYVal)DYVal();
}

// [0x3036f8..0x303748]
DYVal hook_or_fn_0x3036f8(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1;
    DYVal v4;
    r1 = hook_or_fn_0x3029a4(v4, arg1, arg2, arg3);
    if ((r1 & 1)) goto label_0x303734;
    return (g_data_0x88ea08)(arg0, arg1, arg2, arg3);
    return arg0;

label_0x303734: ;
    return (DYVal)DYVal();
}

// [0x303748..0x303788]
DYVal hook_or_fn_0x303748(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2;
    r1 = hook_or_fn_0x3029a4(arg2, arg1, arg2, arg3);
    if ((r1 & 1)) goto label_0x303778;
    r2 = (g_data_0x88ea10)(arg0, arg1, arg2, arg3);
    return arg0;

label_0x303778: ;
    return (DYVal)DYVal();
}

// [0x303788..0x3037cc]
DYVal hook_or_fn_0x303788(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1;
    r1 = hook_or_fn_0x3029a4(arg2, arg1, arg2, arg3);
    if ((r1 & 1)) goto label_0x3037bc;
    return (g_data_0x88ea18)(arg0, arg1, arg2, arg3);
    return arg0;

label_0x3037bc: ;
    return (DYVal)DYVal();
}

// [0x3037cc..0x30381c]
DYVal hook_or_fn_0x3037cc(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1;
    DYVal v4;
    r1 = hook_or_fn_0x3029a4(v4, arg1, arg2, arg3);
    if ((r1 & 1)) goto label_0x303808;
    return (g_data_0x88ea20)(arg0, arg1, arg2, arg3);
    return arg0;

label_0x303808: ;
    return (DYVal)DYVal();
}

// [0x30381c..0x303888]
DYVal hook_or_fn_0x30381c(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2;
    DYVal v5;
    r1 = hook_or_fn_0x3029a4(v5, arg1, arg2, arg3);
    if ((r1 & 1)) goto label_0x303870;
    r2 = (g_data_0x88ea28)(arg0, arg1, arg2, arg3);
    return arg0;

label_0x303870: ;
    return (DYVal)DYVal();
}

// [0x303888..0x303900]
DYVal hook_or_fn_0x303888(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1;
    DYVal v29;
    r1 = hook_or_fn_0x3029a4(v29[0x10], arg1, arg2, arg3);
    if ((r1 & 1)) goto label_0x3038dc;
    return (g_data_0x88ea30)(arg0, arg1, arg2, arg3);
    return arg0;

label_0x3038dc: ;
    return (DYVal)DYVal();
}

// [0x303900..0x303978]
DYVal hook_or_fn_0x303900(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1;
    DYVal v29;
    r1 = hook_or_fn_0x3029a4(v29[0x10], arg1, arg2, arg3);
    if ((r1 & 1)) goto label_0x303954;
    return (g_data_0x88ea38)(arg0, arg1, arg2, arg3);
    return arg0;

label_0x303954: ;
    return (DYVal)DYVal();
}

// [0x303978..0x303a14]
DYVal hook_or_fn_0x303978(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2;
    DYVal v25;
    r1 = hook_or_fn_0x3029a4(v25, arg1, arg2, arg3);
    if ((r1 & 1)) goto label_0x3039f4;
    r2 = (g_data_0x88ea40)(arg0, arg1, arg2, arg3);
    return arg0;

label_0x3039f4: ;
    return (DYVal)DYVal();
}

// [0x303a14..0x303a54]
DYVal hook_or_fn_0x303a14(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2;
    r1 = hook_or_fn_0x3029a4(arg2, arg1, arg2, arg3);
    if ((r1 & 1)) goto label_0x303a44;
    r2 = (g_data_0x88ea48)(arg0, arg1, arg2, arg3);
    return arg0;

label_0x303a44: ;
    return (DYVal)DYVal();
}

// [0x303a54..0x303aa0]
DYVal hook_or_fn_0x303a54(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1;
    r1 = hook_or_fn_0x3029a4(arg3, arg1, arg2, arg3);
    if ((r1 & 1)) goto label_0x303a8c;
    return (g_data_0x88ea50)(arg0, arg1, arg2, arg3);
    return arg0;

label_0x303a8c: ;
    return (DYVal)DYVal();
}

// [0x303aa0..0x303af0]
DYVal hook_or_fn_0x303aa0(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1;
    DYVal v4;
    r1 = hook_or_fn_0x3029a4(v4, arg1, arg2, arg3);
    if ((r1 & 1)) goto label_0x303adc;
    return (g_data_0x88ea58)(arg0, arg1, arg2, arg3);
    return arg0;

label_0x303adc: ;
    return (DYVal)DYVal();
}

// [0x303af0..0x303b60]
DYVal hook_or_fn_0x303af0(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2;
    DYVal v5;
    r1 = hook_or_fn_0x3029a4(v5, arg1, arg2, arg3);
    if ((r1 & 1)) goto label_0x303b44;
    r2 = (g_data_0x88ea60)(arg0, arg1, arg2, arg3);
    return arg0;

label_0x303b44: ;
    return (DYVal)DYVal();
}

#pragma mark - @implementation DY778LiveToolsState

@implementation DY778LiveToolsState

// [0x2fef00..0x2fefa0]
- (id)initWithOwner:(id)owner {
    DYVal r1, r2, r3;
    r1 = DYMsgSuper(self, class_getSuperclass(objc_getClass("DY778LiveToolsState")), @selector(init));
    if (!r1) goto label_0x2fef90;
    *(r1 + 0x18) = /* weak */ owner;
    r2 = hook_or_fn_0x191bfc(@"liveTools.text", owner, owner);
    *(r1 + 0x68) = r2;
    r3 = hook_or_fn_0x191ba4(@"liveTools.interval", owner, owner);
    *(r1 + 0x88) = 3;
    return r1;

label_0x2fef90: ;
    return (id)DYVal();
}

// [0x2fefa0..0x2ff04c]
- (void)dealloc {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10;
    r1 = DYMsg(self, @selector(roomRefreshTimer));
    r2 = DYMsg(r1, @selector(invalidate));
    r3 = DYMsg(self, @selector(stopSchedule));
    r4 = DYMsg(self, @selector(gesture));
    r5 = DYMsg(r4, @selector(view));
    r6 = DYMsg(self, @selector(gesture));
    r7 = DYMsg(r5, @selector(removeGestureRecognizer:), r6);
    r8 = DYMsg(self, @selector(entryButton));
    r9 = DYMsg(r8, @selector(removeFromSuperview));
    r10 = DYMsgSuper(self, class_getSuperclass(objc_getClass("DY778LiveToolsState")), @selector(dealloc));
    return;
}

// [0x2ff04c..0x2ff284]
- (void)activate {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12, r13, r14, r15, r16;
    DYVal r17, r18, r19, r20, r21, r22, r23, r24, r25, r26, r27, r28, r29, r30, r31;
    DYVal local_0x0, local_0x28;
    DYVal v4;
    r1 = DYMsg(self, @selector(setActive:), 1);
    r2 = DYMsg(self, @selector(roomRefreshTimer));
    if (r2) goto label_0x2ff118;
    *&local_0x28 = /* weak */ self;
    r3 = DYMsg(objc_getClass("NSTimer"), @selector(timerWithTimeInterval:repeats:block:), 1, &local_0x0, v4);
    r4 = DYMsg(self, @selector(setRoomRefreshTimer:), r3);
    r5 = DYMsg(objc_getClass("NSRunLoop"), @selector(mainRunLoop));
    r6 = DYMsg(self, @selector(roomRefreshTimer));
    r7 = DYMsg(r5, @selector(addTimer:forMode:), r6, DYVal(NSRunLoopCommonModes));

label_0x2ff118: ;
    r8 = DYMsg(self, @selector(accountID));
    r9 = DYMsg(r8, @selector(length));
    if (r9) goto label_0x2ff14c;
    r10 = hook_or_fn_0x191df0(r8);
    r11 = DYMsg(self, @selector(setAccountID:), r10);

label_0x2ff14c: ;
    r12 = DYMsg(self, @selector(roomID));
    r13 = DYMsg(r12, @selector(length));
    if (r13) goto label_0x2ff198;
    r14 = DYMsg(self, @selector(owner));
    r15 = hook_or_fn_0x2f7764(r14);
    r16 = DYMsg(self, @selector(setRoomID:), r15);

label_0x2ff198: ;
    r17 = DYMsg(self, @selector(preservedIdentityRoomID));
    r18 = DYMsg(r17, @selector(length));
    if (!r18) goto label_0x2ff228;
    r19 = DYMsg(self, @selector(roomID));
    r20 = DYMsg(r19, @selector(length));
    if (!r20) goto label_0x2ff224;
    r21 = DYMsg(self, @selector(preservedIdentityRoomID));
    r22 = DYMsg(self, @selector(roomID));
    r23 = DYMsg(r21, @selector(isEqualToString:), r22);
    if ((r23 & 1)) goto label_0x2ff22c;
    r24 = DYMsg(self, @selector(owner));
    r25 = hook_or_fn_0x2dbaac(r24, r22);
    goto label_0x2ff260;

label_0x2ff22c: ;
    r26 = DYMsg(self, @selector(preservedIdentityRoomID));
    r27 = DYMsg(self, @selector(roomID));
    r28 = DYMsg(r26, @selector(isEqualToString:), r27);
    if (!r28) goto label_0x2ff268;
    r29 = DYMsg(self, @selector(setPreservedIdentityRoomID:), 0);
    r30 = DYMsg(self, @selector(refresh));
    return;
    goto label_0x2ff278;
    r31 = __Unwind_Resume(r30, 0);

label_0x2ff224: ;
label_0x2ff228: ;
label_0x2ff260: ;
label_0x2ff268: ;
label_0x2ff278: ;
    return;
}

// [0x2ff284..0x2ff3fc]
- (void)enterRoom:(id)enterRoom {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12, r13, r14, r15, r16;
    DYVal r17, r18, r19, r20, r21, r22, r23, r24;
    r1 = hook_or_fn_0x2f7764(enterRoom, enterRoom);
    if (!r1) goto label_0x2ff2bc;
    goto label_0x2ff2e0;

label_0x2ff2bc: ;
    r2 = DYMsg(self, @selector(owner));
    r3 = hook_or_fn_0x2f7764(r2);
    r4 = DYMsg(self, @selector(preservedIdentityRoomID));
    r5 = DYMsg(r4, @selector(length));
    if (!r5) goto label_0x2ff348;
    r6 = DYMsg(r3, @selector(length));
    if (!r6) goto label_0x2ff348;
    r7 = DYMsg(self, @selector(preservedIdentityRoomID));
    r8 = DYMsg(r7, @selector(isEqualToString:), r3);
    if ((r8 & 1)) goto label_0x2ff34c;
    r9 = DYMsg(self, @selector(owner));
    r10 = hook_or_fn_0x2dbaac(r9, r3);
    goto label_0x2ff368;

label_0x2ff34c: ;
    r11 = DYMsg(self, @selector(preservedIdentityRoomID));
    r12 = DYMsg(r11, @selector(isEqualToString:), r3);
    if (!r12) goto label_0x2ff370;
    r13 = DYMsg(self, @selector(setPreservedIdentityRoomID:), 0);
    r14 = DYMsg(r3, @selector(length));
    if (!r14) goto label_0x2ff3c0;
    r15 = DYMsg(self, @selector(roomID));
    r16 = DYMsg(r15, @selector(length));
    if (!r16) goto label_0x2ff3bc;
    r17 = DYMsg(self, @selector(roomID));
    r18 = DYMsg(r3, @selector(isEqualToString:), r17);
    if ((r18 & 1)) goto label_0x2ff3c0;
    r19 = DYMsg(self, @selector(deactivate));
    goto label_0x2ff3c0;
    r20 = DYMsg(r3, @selector(length));
    if (!r20) goto label_0x2ff3d0;
    r21 = DYMsg(self, @selector(setRoomID:), r3);

label_0x2ff3d0: ;
    r22 = hook_or_fn_0x191df0();
    r23 = DYMsg(self, @selector(setAccountID:), r22);
    r24 = DYMsg(self, @selector(activate));
    return;

label_0x2ff2e0: ;
label_0x2ff348: ;
label_0x2ff368: ;
label_0x2ff370: ;
label_0x2ff3bc: ;
label_0x2ff3c0: ;
    return;
}

// [0x2ff3fc..0x2ff6b0]
- (void)deactivate {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12, r13, r14, r15, r16;
    DYVal r17, r18, r19, r20, r21, r22, r23, r24, r25, r26, r27, r28, r29, r30, r31, r32;
    DYVal r33, r34, r35, r36, r37, r38, r39, r40, r41, r42, r43, r44, r45, r46, r47, r48;
    DYVal r49, r50, r51, r52;
    r1 = DYMsg(self, @selector(active));
    if ((r1 & 1)) goto label_0x2ff434;
    r2 = DYMsg(self, @selector(roomID));
    r3 = DYMsg(r2, @selector(length));
    if (!r3) goto label_0x2ff6a8;

label_0x2ff434: ;
    r4 = DYMsg(self, @selector(roomID));
    r5 = DYMsg(self, @selector(setEditorPending:), 0);
    r6 = DYMsg(self, @selector(setGestureArmed:), 0);
    r7 = DYMsg(self, @selector(setActive:), 0);
    r8 = DYMsg(self, @selector(roomRefreshTimer));
    r9 = DYMsg(r8, @selector(invalidate));
    r10 = DYMsg(self, @selector(setRoomRefreshTimer:), 0);
    r11 = DYMsg(self, @selector(setGuestNoticePending:), 0);
    r12 = hook_or_fn_0x302aec(r11, 0);
    r13 = DYMsg(self, @selector(preserveIdentityOnDeactivate));
    if (!r13) goto label_0x2ff4f8;
    r14 = DYMsg(r4, @selector(length));
    if (!r14) goto label_0x2ff4a8;
    r15 = DYMsg(self, @selector(setPreservedIdentityRoomID:), r4);

label_0x2ff4a8: ;
    r16 = DYMsg(self, @selector(owner));
    r17 = DYCallSDK(objc_getAssociatedObject, r16, 0x88be77);
    r18 = DYMsg(r17, @selector(button));
    r19 = DYMsg(r18, @selector(removeFromSuperview));
    if (!r17) goto label_0x2ff4ec;
    r20 = hook_or_fn_0x2daad8(r18, 0x88be77);
    goto label_0x2ff51c;

label_0x2ff4f8: ;
    r21 = DYMsg(self, @selector(owner));
    r22 = hook_or_fn_0x2dbaac(r21);
    r23 = DYMsg(self, @selector(setPreservedIdentityRoomID:), 0);
    r24 = DYMsg(self, @selector(setPreserveIdentityOnDeactivate:), 0);
    r25 = DYMsg(self, @selector(stopSchedule));
    r26 = DYMsg(self, @selector(owner));
    r27 = hook_or_fn_0x25fb1c(r26, 0);
    r28 = DYMsg(self, @selector(owner));
    r29 = hook_or_fn_0x2796fc(r28, 0);
    r30 = DYMsg(self, @selector(owner));
    r31 = hook_or_fn_0x346800(r30, 0);
    r32 = DYMsg(self, @selector(owner));
    r33 = hook_or_fn_0x2e36e8(r32, 0);
    r34 = DYMsg(self, @selector(gesture));
    r35 = DYMsg(r34, @selector(view));
    r36 = DYMsg(self, @selector(gesture));
    r37 = DYMsg(r35, @selector(removeGestureRecognizer:), r36);
    r38 = DYMsg(self, @selector(setGesture:), 0);
    r39 = DYMsg(self, @selector(entryButton));
    r40 = DYMsg(r39, @selector(removeFromSuperview));
    r41 = DYMsg(self, @selector(setEntryButton:), 0);
    r42 = DYMsg(self, @selector(setRoomID:), 0);
    r43 = DYMsg(self, @selector(setGuestNoticeRoomID:), 0);
    r44 = DYMsg(self, @selector(setAccountID:), 0);
    r45 = DYMsg(self, @selector(editor));
    r46 = DYMsg(r45, @selector(setStartAction:), 0);
    r47 = DYMsg(self, @selector(editor));
    r48 = DYMsg(r47, @selector(setStopAction:), 0);
    r49 = DYMsg(self, @selector(editor));
    r50 = DYMsg(r49, @selector(presentingViewController));
    if (!r50) goto label_0x2ff69c;
    r51 = DYMsg(self, @selector(editor));
    r52 = DYMsg(r51, @selector(dismissViewControllerAnimated:completion:), 0, 0);

label_0x2ff69c: ;
    return;

label_0x2ff6a8: ;
    return;

label_0x2ff4ec: ;
label_0x2ff51c: ;
    return;
}

// [0x2ff6b0..0x2ff710]
- (void)leaveRoom {
    DYVal r1, r2, r3, r4, r5, r6;
    r1 = DYMsg(self, @selector(owner));
    r2 = hook_or_fn_0x2eb0d4(r1);
    r3 = DYMsg(self, @selector(setPreserveIdentityOnDeactivate:), 0);
    r4 = DYMsg(self, @selector(deactivate));
    r5 = DYMsg(self, @selector(owner));
    r6 = hook_or_fn_0x2dbaac(r5, 0);
    DYMsg(self, @selector(setPreservedIdentityRoomID:), 0);
    return;
}

// [0x2ff710..0x2ff750]
- (void)closeRoomKeepingIdentity {
    DYVal r1, r2, r3;
    r1 = DYMsg(self, @selector(owner));
    r2 = hook_or_fn_0x2eb0d4(r1);
    r3 = DYMsg(self, @selector(setPreserveIdentityOnDeactivate:), 1);
    DYMsg(self, @selector(deactivate));
    return;
}

// [0x2ff750..0x2ff8a4]
- (void)temporarilyDisappear {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12, r13, r14, r15, r16;
    DYVal r17, r18;
    DYVal v8;
    r1 = DYMsg(self, @selector(active));
    if (!r1) goto label_0x2ff89c;
    r2 = DYMsg(self, @selector(owner));
    r3 = DYMsg(r2, @selector(isBeingDismissed));
    if ((r3 & 1)) goto label_0x2ff7a4;
    r4 = DYMsg(self, @selector(owner));
    r5 = DYMsg(r4, @selector(isMovingFromParentViewController));
    if (!(r5 & 1)) goto label_0x2ff874;

label_0x2ff7a8: ;
    r6 = DYMsg(self, @selector(editorPending));
    r7 = DYMsg(self, @selector(editor));
    r8 = DYMsg(r7, @selector(presentingViewController));
    r9 = DYMsg(self, @selector(owner));
    r10 = DYMsg(r9, @selector(isBeingDismissed));
    if (!r10) goto label_0x2ff834;
    r11 = DYMsg(self, @selector(stopSchedule));
    r12 = DYMsg(self, @selector(owner));
    r13 = hook_or_fn_0x2dbb6c(r12);
    r14 = DYMsg(self, @selector(setPreserveIdentityOnDeactivate:), 1);
    DYMsg(self, @selector(deactivate));
    return;

label_0x2ff834: ;
    r15 = DYMsg(self, @selector(owner));
    r16 = DYMsg(r15, @selector(isMovingFromParentViewController));
    if ((v8 & 1)) goto label_0x2ff7f4;
    if (r16) goto label_0x2ff7f4;
    goto label_0x2ff89c;

label_0x2ff874: ;
    r17 = DYMsg(self, @selector(owner));
    r18 = hook_or_fn_0x2e33e0(r17);
    if (!(r18 & 1)) goto label_0x2ff7a8;

label_0x2ff89c: ;
    return;

label_0x2ff7a4: ;
label_0x2ff7f4: ;
    return;
}

// [0x2ff8a4..0x2ff93c]
- (void)refreshAfterLayout {
    DYVal r1, r2, r3, r4, r5, r6;
    double d0 = 0.0, d2 = 0.0, d8 = 0.0;
    r1 = DYMsg(self, @selector(lastRoomSize));
    r2 = DYMsg(self, @selector(owner));
    r3 = DYMsg(r2, @selector(viewIfLoaded));
    r4 = DYMsg(r3, @selector(bounds));
    if (d8 == d2) goto label_0x2ff8fc;
    goto label_0x2ff924;

label_0x2ff8fc: ;
    r5 = DYCallSDK(CACurrentMediaTime);
    r6 = DYMsg(self, @selector(lastRoomRefresh));
    if ((d8 - d0) >= 0.25) goto label_0x2ff924;
    return;

label_0x2ff924: ;
    DYMsg(self, @selector(refresh));
    return;
}

// [0x2ff93c..0x2ff9f4]
- (void)refresh {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12, r13, r14, r15;
    r1 = DYMsg(self, @selector(refreshingRoom));
    if ((r1 & 1)) goto label_0x2ff9bc;
    r2 = DYMsg(self, @selector(setRefreshingRoom:), 1);
    r3 = DYCallSDK(CACurrentMediaTime, r2, 1);
    r4 = DYMsg(self, @selector(setLastRoomRefresh:), 1);
    r5 = DYMsg(self, @selector(owner));
    r6 = DYMsg(r5, @selector(viewIfLoaded));
    r7 = DYMsg(r6, @selector(bounds));
    r8 = DYMsg(self, @selector(setLastRoomSize:), 1);
    r9 = DYMsg(self, @selector(refreshRoom));
    r10 = DYMsg(self, @selector(setRefreshingRoom:), 0);
    if (0) goto label_0x2ff9c4;

label_0x2ff9bc: ;
    return;

label_0x2ff9c4: ;
    r11 = DYCallSDK(objc_exception_rethrow);
    goto label_0x2ff9dc;
    if (!0) goto label_0x2ff9e0;

label_0x2ff9dc: ;
    r12 = DYCallSDK(objc_end_catch);
    r13 = __Unwind_Resume(r11);
    r14 = DYCallSDK(objc_terminate, r13);
    r15 = DYCallSDK(objc_begin_catch, r14);
    goto label_0x2ff9b0;

label_0x2ff9b0: ;
label_0x2ff9e0: ;
    return;
}

// [0x2ff9f4..0x3014d0]
- (void)refreshRoom {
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
    DYVal r321, r322, r323, r324, r325, r326, r327, r328, r329, r330, r331, r332, r333, r334, r335, r336;
    DYVal r337, r338, r339, r340, r341, r342, r343, r344, r345, r346, r347, r348, r349, r350, r351, r352;
    DYVal r353, r354, r355, r356, r357, r358, r359, r360, r361, r362, r363, r364, r365, r366, r367, r368;
    DYVal r369, r370, r371, r372, r373;
    DYVal local_0x160, local_0x70, local_0xa0, local_0xe0;
    DYVal stack_chk_guard, v0, v29, v30, v8;
    double d0 = 0.0, d1 = 0.0, d2 = 0.0, d3 = 0.0, d8 = 0.0, d9 = 0.0;
    r1 = DYMsg(self, @selector(active));
    if (!r1) goto label_0x2ffb14;
    r2 = DYMsg(self, @selector(owner));
    r3 = hook_or_fn_0x2f7764(r2, v30);
    r4 = DYMsg(r3, @selector(length));
    if (!r4) goto label_0x2ffb10;
    r5 = DYMsg(self, @selector(roomID));
    r6 = DYMsg(r3, @selector(isEqualToString:), r5);
    if ((r6 & 1)) goto label_0x2ffb10;
    r7 = DYMsg(self, @selector(roomID));
    r8 = DYMsg(r7, @selector(length));
    if (!r8) goto label_0x2ffaac;
    r9 = DYMsg(self, @selector(deactivate));
    r10 = DYMsg(self, @selector(activate));
    if (stack_chk_guard != stack_chk_guard) goto label_0x3014a8;
    return;

label_0x2ffaac: ;
    r11 = DYMsg(v0, @selector(preservedIdentityRoomID));
    r12 = DYMsg(r11, @selector(length));
    if (!r12) goto label_0x2ffb08;
    r13 = DYMsg(self, @selector(preservedIdentityRoomID));
    r14 = DYMsg(r13, @selector(isEqualToString:), r3);
    if ((r14 & 1)) goto label_0x2ffb00;
    r15 = DYMsg(self, @selector(owner));
    r16 = hook_or_fn_0x2dbaac(r15, r3);
    r17 = DYMsg(self, @selector(setPreservedIdentityRoomID:), 0);
    r18 = DYMsg(self, @selector(setRoomID:), r3);

label_0x2ffb14: ;
    r19 = hook_or_fn_0x302aec();
    r20 = DYMsg(self, @selector(active));
    if (!r20) goto label_0x2ffee8;
    r21 = DYMsg(self, @selector(roomID));
    r22 = DYMsg(r21, @selector(length));
    if (!r22) goto label_0x2ffee8;
    r23 = DYMsg(self, @selector(owner));
    r24 = DYMsg(self, @selector(roomID));
    r25 = DYMsg(r23, @selector(viewIfLoaded));
    if (!r25) goto label_0x2ffed4;
    r26 = DYMsg(r24, @selector(length));
    if (!r26) goto label_0x2ffed4;
    r27 = DYCallSDK(objc_getAssociatedObject, r23, 0x88be7d);
    if (!r27) goto label_0x2ffc34;
    r28 = DYMsg(r27, @selector(roomID));
    r29 = DYMsg(r28, @selector(isEqualToString:), r24);
    if (!(r29 & 1)) goto label_0x2ffc24;
    r30 = DYMsg(r27, @selector(root));
    if (r30 != r25) goto label_0x2ffc28;
    r31 = DYMsg(r27, @selector(bounds));
    r32 = DYMsg(r25, @selector(bounds));
    r33 = DYCallSDK(CGRectEqualToRect, r32, 0x88be7d, r24);
    if (!r33) goto label_0x2ffcfc;
    r34 = DYMsg(r27, @selector(insets));
    r35 = DYMsg(r25, @selector(safeAreaInsets));
    if (d9 != d1) goto label_0x2ffcfc;
    goto label_0x2ffd40;

label_0x2ffc28: ;
    r36 = hook_or_fn_0x2e36e8(r23);

label_0x2ffc34: ;
    r37 = DYMsg(objc_getClass("DY778OverlaySession"), @selector(new));
    r38 = DYMsg(r37, @selector(setHost:), r23);
    r39 = DYMsg(r37, @selector(setRoot:), r25);
    r40 = DYMsg(r37, @selector(setRoomID:), r24);
    r41 = DYMsg(DYMsg(objc_getClass("DY778OverlayDoubleTap"), @selector(alloc)), @selector(initWithTarget:action:), r37, @selector(toggle:));
    r42 = DYMsg(r37, @selector(setGesture:), r41);
    r43 = DYMsg(r37, @selector(gesture));
    r44 = DYMsg(r43, @selector(setDelegate:), r37);
    r45 = DYMsg(r37, @selector(gesture));
    r46 = DYMsg(r45, @selector(setAccessibilityLabel:), @"双指双击显隐浮窗");
    r47 = DYMsg(r37, @selector(gesture));
    r48 = DYMsg(r25, @selector(addGestureRecognizer:), r47);
    r49 = DYCallSDK(objc_setAssociatedObject, r23, 0x88be7d, r37, 1);
    r50 = DYCallSDK(objc_setAssociatedObject, r25, 0x88be7d, r37, 1);
    r51 = DYMsg(r25, @selector(bounds));
    r52 = DYMsg(r37, @selector(setBounds:), r37);
    r53 = DYMsg(r25, @selector(safeAreaInsets));
    r54 = DYMsg(r37, @selector(setInsets:), r37);
    r55 = DYMsg(objc_getClass("NSNotificationCenter"), @selector(defaultCenter));
    r56 = DYMsg(r55, @selector(postNotificationName:object:), @"DY778LiveOverlaysVisibilityDidChange", r25);
    r57 = DYMsg(r23, @selector(viewIfLoaded));
    if (!r57) goto label_0x2ffec0;
    r58 = DYMsg(r24, @selector(length));
    if (!r58) goto label_0x2ffec0;
    if (g_data_0x88e6d0 != -1) goto label_0x301468;
    r59 = DYCallSDK(objc_getAssociatedObject, r57, 0x88be70, @"DY778LiveOverlaysVisibilityDidChange", r25);
    if (r59) goto label_0x2ffdbc;
    r60 = DYMsg(objc_getClass("DY778LiveEntryCollection"), @selector(new));
    r61 = DYMsg(r60, @selector(setRoot:), r57);
    r62 = DYCallSDK(objc_setAssociatedObject, r57, 0x88be70, r60, 1);
    r63 = DYMsg(g_data_0x88e6d8, @selector(addObject:), r60);

label_0x2ffdbc: ;
    r64 = DYMsg(r60, @selector(roomID));
    r65 = DYMsg(r64, @selector(length));
    if (!r65) goto label_0x2ffe98;
    r66 = DYMsg(r60, @selector(roomID));
    r67 = DYMsg(r66, @selector(isEqualToString:), r24);
    if ((r67 & 1)) goto label_0x2ffe9c;
    r68 = DYMsg(r60, @selector(close));
    r69 = DYMsg(r60, @selector(setClockRecord:), 0);
    r70 = DYMsg(r57, @selector(subviews));
    r71 = DYMsg(r70, @selector(countByEnumeratingWithState:objects:count:), &local_0xe0, (v29 - 0x100), 16);
    if (!r71) goto label_0x2ffe8c;

label_0x2ffe40: ;
    if ((*DYVal(v8)) == (*DYVal(v8))) goto label_0x2ffe50;
    r72 = DYCallSDK(objc_enumerationMutation, r70);

label_0x2ffe50: ;
    r73 = DYCallSDK(objc_getAssociatedObject, v8[0], 0x88be6f);
    if (!r73) goto label_0x2ffe74;
    r74 = DYMsg(v8[0], @selector(setHidden:), 1);
    if ((0 + 1) < r71) goto label_0x2ffe44;
    r75 = DYMsg(r70, @selector(countByEnumeratingWithState:objects:count:), &local_0xe0, (v29 - 0x100), 16);
    if (r75) goto label_0x2ffe40;
    goto label_0x2ffe9c;

label_0x2ffe9c: ;
    r76 = DYMsg(r60, @selector(setHost:), r23);
    r77 = DYMsg(r60, @selector(setRoomID:), r24);
    r78 = DYMsg(r60, @selector(queueRefresh));

label_0x2ffee8: ;
    r79 = DYMsg(self, @selector(owner));
    r80 = DYMsg(self, @selector(active));
    if (!r80) goto label_0x2fff20;
    r81 = DYMsg(self, @selector(roomID));
    goto label_0x2fff24;

label_0x2fff20: ;
    r82 = hook_or_fn_0x278904(r79, 0);
    if (!r80) goto label_0x2fff34;
    r83 = DYMsg(self, @selector(owner));
    r84 = DYMsg(self, @selector(active));
    if (!r84) goto label_0x2fff70;
    r85 = DYMsg(self, @selector(roomID));
    goto label_0x2fff74;

label_0x2fff70: ;
    r86 = hook_or_fn_0x346648(r83, 0);
    if (!r84) goto label_0x2fff84;
    r87 = DYMsg(self, @selector(active));
    if (!r87) goto label_0x300348;
    r88 = DYMsg(self, @selector(owner));
    r89 = DYMsg(self, @selector(roomID));
    r90 = DYMsg(r88, @selector(viewIfLoaded));
    r91 = DYMsg(r90, @selector(window));
    r92 = DYMsg(r89, @selector(length));
    if (!r92) goto label_0x30032c;
    if (!r91) goto label_0x30032c;
    r93 = hook_or_fn_0x21e224(r90, 0x88be3c);
    if ((r93 & 1)) goto label_0x30032c;
    r94 = hook_or_fn_0x190cc4(@"redEnvelope.closeMiss", 0x88be3c);
    r95 = hook_or_fn_0x190cc4(@"lucky.closeMiss", 0x88be3c);
    r96 = hook_or_fn_0x190cc4(@"superLucky.closeMiss", 0x88be3c);
    if (!((r96 != 0) ? DYVal(4 ) : DYVal(0))) goto label_0x30032c;
    r97 = hook_or_fn_0x302d00(r88, r89);
    if (!r97) goto label_0x30032c;
    r98 = hook_or_fn_0x21e27c(r90, 0x88be3c);
    r99 = DYMsg(r91, @selector(windowScene));
    if (!r99) goto label_0x3000a4;
    r100 = DYMsg(r91, @selector(windowScene));
    goto label_0x3000b8;

label_0x3000a4: ;
    r101 = DYMsg(objc_getClass("UIApplication"), @selector(sharedApplication));

label_0x3000b8: ;
    r102 = DYMsg(v0, @selector(windows));
    r103 = DYMsg(r102, @selector(reverseObjectEnumerator));
    r104 = DYMsg(r103, @selector(countByEnumeratingWithState:objects:count:), &local_0x160, (v29 - 0x100), 16);
    if (!r104) goto label_0x3001c0;

label_0x300104: ;

label_0x300108: ;
    if ((*DYVal(v8)) == (*DYVal(v8))) goto label_0x300118;
    r105 = DYCallSDK(objc_enumerationMutation, r103);

label_0x300118: ;
    if (v8[0] == r91) goto label_0x3001a4;
    r106 = DYMsg(v8[0], @selector(windowLevel));
    r107 = DYMsg(r91, @selector(windowLevel));
    if (d8 > d0) goto label_0x3001a4;
    r108 = DYMsg(v8[0], @selector(isUserInteractionEnabled));
    if (!r108) goto label_0x3001a4;
    r109 = hook_or_fn_0x21e2cc(v8[0]);
    if (!r109) goto label_0x3001a4;
    r110 = DYMsg(v8[0], @selector(class));
    r111 = DYCallSDK(NSStringFromClass, r110);
    r112 = DYMsg(r111, @selector(hasPrefix:), @"DY778");
    if ((r112 & 1)) goto label_0x3001a0;
    r113 = DYMsg(r111, @selector(hasPrefix:), @"UIText");
    if ((r113 & 1)) goto label_0x3001a0;
    r114 = DYMsg(r111, @selector(containsString:), @"Keyboard");
    if ((r114 & 1)) goto label_0x3001a0;
    r115 = hook_or_fn_0x21e384(v8[0], r89, ((r96 != 0) ? DYVal(4 ) : DYVal(0)), 0);
    if ((r115 & 1)) goto label_0x300320;
    if ((0 + 1) < r104) goto label_0x300108;
    r116 = DYMsg(r103, @selector(countByEnumeratingWithState:objects:count:), &local_0x160, (v29 - 0x100), 16);
    if (r116) goto label_0x300104;
    r117 = DYMsg(r88, @selector(presentedViewController));
    if (r117) goto label_0x300224;
    r118 = DYMsg(r91, @selector(rootViewController));
    r119 = DYMsg(r118, @selector(presentedViewController));
    if (r119) goto label_0x300224;
    goto label_0x300288;

label_0x30020c: ;
    r120 = DYMsg(r119, @selector(presentedViewController));

label_0x300224: ;
    r121 = DYMsg(r120, @selector(presentedViewController));
    if (r121) goto label_0x30020c;
    r122 = DYMsg(r120, @selector(isBeingDismissed));
    if ((r122 & 1)) goto label_0x300288;
    r123 = DYMsg(r120, @selector(class));
    r124 = DYCallSDK(NSStringFromClass, r123);
    r125 = DYMsg(r124, @selector(hasPrefix:), @"DY778");
    if ((r125 & 1)) goto label_0x300284;
    r126 = DYMsg(r120, @selector(viewIfLoaded));
    r127 = DYMsg(r90, @selector(isDescendantOfView:), r126);
    if (!(r127 & 1)) goto label_0x3011c0;
    r128 = hook_or_fn_0x21e384(r90, r89, ((r96 != 0) ? DYVal(4 ) : DYVal(0)), 0);
    if ((r128 & 1)) goto label_0x300324;
    r129 = DYMsg(r91, @selector(subviews));
    r130 = DYMsg(r129, @selector(reverseObjectEnumerator));
    r131 = DYMsg(r130, @selector(countByEnumeratingWithState:objects:count:), &local_0xa0, &local_0xe0, 16);
    if (!r131) goto label_0x300320;

label_0x3002d0: ;
    if ((*DYVal(v8)) == (*DYVal(v8))) goto label_0x3002e0;
    r132 = DYCallSDK(objc_enumerationMutation, r130);

label_0x3002e0: ;
    r133 = DYMsg(r90, @selector(isDescendantOfView:), v8[0]);
    if ((((v8[0] != r90) ? r133 : (0 + 1)) & 1)) goto label_0x300308;
    r134 = hook_or_fn_0x21e384(v8[0], r89, ((r96 != 0) ? DYVal(4 ) : DYVal(0)), 0);
    if ((r134 & 1)) goto label_0x300320;
    if ((0 + 1) < r131) goto label_0x3002d4;
    r135 = DYMsg(r130, @selector(countByEnumeratingWithState:objects:count:), &local_0xa0, &local_0xe0, 16);
    if (r135) goto label_0x3002d0;
    r136 = DYMsg(self, @selector(active));
    if (!r136) goto label_0x300820;
    r137 = DYMsg(self, @selector(roomID));
    r138 = DYMsg(r137, @selector(length));
    if (!r138) goto label_0x300820;
    r139 = DYMsg(self, @selector(owner));
    r140 = DYMsg(self, @selector(roomID));
    if (!r139) goto label_0x300808;
    r141 = DYMsg(r140, @selector(length));
    if (!r141) goto label_0x300808;
    r142 = DYCallSDK(objc_getAssociatedObject, r139, 0x88be77, &local_0xa0, &local_0xe0);
    if (!r142) goto label_0x300434;
    r143 = DYMsg(r142, @selector(roomID));
    r144 = DYMsg(r143, @selector(isEqualToString:), r140);
    if ((r144 & 1)) goto label_0x3007a4;
    r145 = hook_or_fn_0x2da848(r143, 0x88be77, r140, &local_0xe0);
    r146 = DYMsg(r142, @selector(roomID));
    r147 = DYMsg(r142, @selector(identityToken));
    r148 = DYMsg(r145, @selector(clearRoomGuest:token:), r146, r147);
    r149 = DYMsg(r142, @selector(invalidate));

label_0x300434: ;
    r150 = DYMsg(objc_getClass("DY778IdentityState"), @selector(new));
    r151 = DYMsg(r150, @selector(setOwner:), r139);
    r152 = DYMsg(r150, @selector(setRoomID:), r140);
    r153 = DYMsg(objc_getClass("NSObject"), @selector(new));
    r154 = DYMsg(r150, @selector(setIdentityToken:), r153);
    r155 = DYCallSDK(objc_setAssociatedObject, r139, 0x88be77, r150, 1);
    r156 = DYMsg(g_data_0x88e800, @selector(addObject:), r150);
    r157 = hook_or_fn_0x2f751c(r139, @"enterProcess", r150, 1);
    r158 = hook_or_fn_0x2f751c(r139, @"messageActionCreator", r150, 1);
    r159 = hook_or_fn_0x2f751c(r157, @"roomGuarder", r150, 1);
    if (r158) goto label_0x3004ec;
    r160 = DYMsg(objc_getClass("NSNull"), @selector(null));

label_0x3004ec: ;
    if (r157) goto label_0x30050c;
    r161 = DYMsg(objc_getClass("NSNull"), @selector(null));

label_0x30050c: ;
    if (r159) goto label_0x30053c;
    r162 = DYMsg(objc_getClass("NSNull"), @selector(null));

label_0x30053c: ;
    r163 = hook_or_fn_0x2f751c(@"audiencePing");
    if (r163) goto label_0x300570;
    r164 = DYMsg(objc_getClass("NSNull"), @selector(null));

label_0x300570: ;
    r165 = hook_or_fn_0x2f751c(r158, @"imClient");
    if (r165) goto label_0x3005a8;
    r166 = DYMsg(objc_getClass("NSNull"), @selector(null));

label_0x3005a8: ;
    r167 = DYMsg(objc_getClass("NSArray"), @selector(arrayWithObjects:count:), &local_0x160, 5);
    if (!(r165 == 0)) goto label_0x3005dc;

label_0x3005dc: ;
    if (!(r163 == 0)) goto label_0x3005f0;

label_0x3005f0: ;
    if (!(r159 == 0)) goto label_0x300604;

label_0x300604: ;
    if (v8) goto label_0x300610;

label_0x300610: ;
    if (r158) goto label_0x30061c;
    r168 = DYMsg(r167, @selector(countByEnumeratingWithState:objects:count:), &local_0xe0, (v29 - 0x100), 16);
    if (!r168) goto label_0x30076c;

label_0x300640: ;

label_0x300644: ;
    if ((*DYVal(v8)) == (*DYVal(r158))) goto label_0x300654;
    r169 = DYCallSDK(objc_enumerationMutation, r167);

label_0x300654: ;
    r170 = DYMsg(objc_getClass("NSNull"), @selector(null));
    if (((v8[0] == r170) & 1)) goto label_0x300710;
    r171 = DYCallSDK(objc_getAssociatedObject, v8[0], 0x88be74);
    if (!r171) goto label_0x3006c4;
    r172 = DYMsg(r150, @selector(identityToken));
    if (((r171 == r172) & 1)) goto label_0x3006e4;
    r173 = DYCallSDK(objc_setAssociatedObject, v8[0], 0x88be73, 0, 1);
    goto label_0x3006e4;

label_0x3006c4: ;
    r174 = DYCallSDK(objc_getAssociatedObject, v8[0], 0x88be73);
    r175 = DYMsg(r174, @selector(boolValue));

label_0x3006e4: ;
    r176 = DYMsg(r150, @selector(identityToken));
    r177 = DYCallSDK(objc_setAssociatedObject, v8[0], 0x88be74, r176, 1);
    r178 = hook_or_fn_0x2dae1c(v8[0], r140, r176, 1);
    if ((0 + 1) < r168) goto label_0x300644;
    r179 = DYMsg(r167, @selector(countByEnumeratingWithState:objects:count:), &local_0xe0, (v29 - 0x100), 16);
    if (r179) goto label_0x300640;
    r180 = hook_or_fn_0x2dae1c(r139, r140, &local_0xe0, (v29 - 0x100));
    r181 = hook_or_fn_0x2f751c(r158, @"imClient", &local_0xe0, (v29 - 0x100));
    r182 = hook_or_fn_0x2dae1c(r181, r140, &local_0xe0, (v29 - 0x100));
    if (!(0 & 1)) goto label_0x300798;
    r183 = DYMsg(r150, @selector(fail:), @"游客连接需要验证，已暂停自动请求。请更新游客会话后重新进入");
    goto label_0x300798;
    r184 = hook_or_fn_0x2dae1c(r139, r140, @"游客连接需要验证，已暂停自动请求。请更新游客会话后重新进入", (v29 - 0x100));
    r185 = hook_or_fn_0x2f751c(r158, @"imClient", @"游客连接需要验证，已暂停自动请求。请更新游客会话后重新进入", (v29 - 0x100));
    r186 = hook_or_fn_0x2dae1c(r185, r140, @"游客连接需要验证，已暂停自动请求。请更新游客会话后重新进入", (v29 - 0x100));

label_0x3007a4: ;
    r187 = DYMsg(r150, @selector(isCurrent));
    if (!r187) goto label_0x3007f8;
    r188 = hook_or_fn_0x2da848(r187);
    r189 = DYMsg(r150, @selector(identityToken));
    r190 = hook_or_fn_0x2dacc4(r189);
    r191 = DYMsg(r188, @selector(bindRoomID:token:defaultGuest:), r140, r189, r190);
    r192 = DYMsg(r150, @selector(refresh));
    r193 = hook_or_fn_0x2daad8(r192, r140, r189);

label_0x300808: ;

label_0x300820: ;
    r194 = DYMsg(self, @selector(owner));
    r195 = DYMsg(self, @selector(active));
    if (!r195) goto label_0x300858;
    r196 = DYMsg(self, @selector(roomID));
    goto label_0x30085c;

label_0x300858: ;
    r197 = DYMsg(objc_getClass("NSThread"), @selector(isMainThread));
    if (!r194) goto label_0x300924;
    if (!r197) goto label_0x300924;
    r198 = hook_or_fn_0x25f9f8(r197);
    if (!r198) goto label_0x30091c;
    r199 = DYMsg(0, @selector(length));
    if (!r199) goto label_0x30091c;
    if (!g_data_0x88e568) goto label_0x30089c;
    r200 = DYMsg(g_data_0x88e568, @selector(current));
    if ((r200 & 1)) goto label_0x30089c;
    r201 = DYMsg(g_data_0x88e568, @selector(cancel));

label_0x30089c: ;
    r202 = DYMsg(r194, @selector(viewIfLoaded));
    r203 = DYMsg(r202, @selector(window));
    if (!r203) goto label_0x300914;
    r204 = DYMsg(objc_getClass("UIApplication"), @selector(sharedApplication));
    r205 = DYMsg(r204, @selector(applicationState));
    if (r205) goto label_0x30090c;
    r206 = hook_or_fn_0x302d00(r194, 0);
    if (!r206) goto label_0x30090c;
    r207 = hook_or_fn_0x2dba94(r206, 0);
    if ((r207 & 1)) goto label_0x30090c;
    r208 = hook_or_fn_0x2dad14(0, 0);
    if ((r208 & 1)) goto label_0x30090c;
    r209 = hook_or_fn_0x2dba18(0, 0);
    if (!(r209 & 1)) goto label_0x3011f8;
    goto label_0x300924;

label_0x30091c: ;
    r210 = hook_or_fn_0x25fb1c(r194);
    if (!r195) goto label_0x300934;
    r211 = hook_or_fn_0x302ae4(r194);
    if ((r211 & 1)) goto label_0x30095c;
    if ((v8 & 1)) goto label_0x30095c;
    r212 = DYMsg(self, @selector(setGuestNoticeRoomID:), 0);

label_0x30095c: ;
    r213 = DYMsg(self, @selector(roomID));
    r214 = hook_or_fn_0x2dad14(r213);
    if (!r214) goto label_0x3009d8;
    if ((v8 & 1)) goto label_0x3009d8;
    r215 = DYMsg(self, @selector(owner));
    r216 = DYMsg(self, @selector(roomID));
    r217 = hook_or_fn_0x302d00(r215, r216);
    if (!r217) goto label_0x3009d0;
    r218 = DYMsg(self, @selector(roomID));
    r219 = hook_or_fn_0x2db9dc(r218, r216);
    if (!r219) goto label_0x3009cc;
    r220 = DYMsg(self, @selector(guestNoticePending));
    if (!(r220 & 1)) goto label_0x300b98;

label_0x3009dc: ;
    r221 = hook_or_fn_0x2dba94();
    if ((r221 & 1)) goto label_0x300a7c;
    r222 = DYMsg(self, @selector(active));
    if (!r222) goto label_0x300a7c;
    r223 = hook_or_fn_0x190cc4(@"liveTools.scheduler");
    if (!(r223 & 1)) goto label_0x300a7c;
    r224 = DYMsg(self, @selector(owner));
    r225 = DYMsg(r224, @selector(viewIfLoaded));
    r226 = DYMsg(r225, @selector(window));
    if (!r226) goto label_0x300a5c;
    r227 = DYMsg(objc_getClass("UIApplication"), @selector(sharedApplication));
    r228 = DYMsg(r227, @selector(applicationState));
    if (((r228 == 0) & 1)) goto label_0x300cf4;

label_0x300a5c: ;
    r229 = DYMsg(self, @selector(entryButton));
    r230 = DYMsg(r229, @selector(setHidden:), 1);
    goto label_0x300b84;

label_0x300a7c: ;
    r231 = DYMsg(self, @selector(stopSchedule));
    r232 = DYMsg(self, @selector(gesture));
    r233 = DYMsg(r232, @selector(view));
    r234 = DYMsg(self, @selector(gesture));
    r235 = DYMsg(r233, @selector(removeGestureRecognizer:), r234);
    r236 = DYMsg(self, @selector(setGesture:), 0);
    r237 = DYMsg(self, @selector(entryButton));
    r238 = DYMsg(r237, @selector(removeFromSuperview));
    r239 = DYMsg(self, @selector(setEntryButton:), 0);
    r240 = DYMsg(self, @selector(setEditorPending:), 0);
    r241 = DYMsg(self, @selector(setGestureArmed:), 0);
    r242 = DYMsg(self, @selector(editor));
    r243 = DYMsg(r242, @selector(setStartAction:), 0);
    r244 = DYMsg(self, @selector(editor));
    r245 = DYMsg(r244, @selector(setStopAction:), 0);
    r246 = DYMsg(self, @selector(editor));
    r247 = DYMsg(r246, @selector(presentingViewController));
    if (!r247) goto label_0x300b84;
    r248 = DYMsg(self, @selector(editor));
    r249 = DYMsg(r248, @selector(dismissViewControllerAnimated:completion:), 0, 0);
    if (stack_chk_guard != v8) goto label_0x3014a8;
    return;

label_0x300b98: ;
    r250 = DYMsg(self, @selector(guestNoticeRoomID));
    r251 = DYMsg(self, @selector(roomID));
    r252 = DYMsg(r250, @selector(isEqualToString:), r251);
    if ((r252 & 1)) goto label_0x3009dc;
    r253 = DYMsg(self, @selector(setGuestNoticePending:), 1);
    r254 = DYMsg(self, @selector(roomID));
    r255 = DYMsg(r254, @selector(copy));
    *(v29 - 0x100) = /* weak */ self;
    r256 = DYMsg(self, @selector(owner));
    r257 = DYMsg(r256, @selector(viewIfLoaded));
    r258 = DYMsg(r257, @selector(window));
    r259 = hook_or_fn_0x1928a4(@"liveGuestEntry", @"已以游客身份进入 · 评论、送礼、福袋和红包等互动暂不可用", r258, &local_0x70);
    goto label_0x3009dc;
    r260 = hook_or_fn_0x190cc4(@"liveTools.longPressEntry", @"已以游客身份进入 · 评论、送礼、福袋和红包等互动暂不可用", r258, &local_0x70);
    r261 = DYMsg(self, @selector(gesture));
    if (!(r260 & 1)) goto label_0x300e9c;
    if (!r261) goto label_0x300d50;
    r262 = DYMsg(self, @selector(gesture));
    r263 = DYMsg(r262, @selector(view));
    if (((r263 == r255) & 1)) goto label_0x300ee0;

label_0x300d50: ;
    r264 = DYMsg(self, @selector(gesture));
    r265 = DYMsg(r264, @selector(view));
    r266 = DYMsg(self, @selector(gesture));
    r267 = DYMsg(r265, @selector(removeGestureRecognizer:), r266);
    r268 = DYMsg(DYMsg(objc_getClass("DY778LiveToolsLongPress"), @selector(alloc)), @selector(initWithTarget:action:), self, @selector(handleGesture:));
    r269 = DYMsg(self, @selector(setGesture:), r268);
    r270 = DYMsg(self, @selector(gesture));
    r271 = DYMsg(r270, @selector(setMinimumPressDuration:), r268);
    r272 = DYMsg(self, @selector(gesture));
    r273 = DYMsg(r272, @selector(setNumberOfTouchesRequired:), 2);
    r274 = DYMsg(self, @selector(gesture));
    r275 = DYMsg(r274, @selector(setCancelsTouchesInView:), 1);
    r276 = DYMsg(self, @selector(gesture));
    r277 = DYMsg(r276, @selector(setAllowableMovement:), 1);
    r278 = DYMsg(self, @selector(gesture));
    r279 = DYMsg(r278, @selector(setDelegate:), self);
    r280 = DYMsg(self, @selector(gesture));
    r281 = DYMsg(r280, @selector(setAccessibilityLabel:), @"双指长按打开定时弹幕");
    r282 = DYMsg(self, @selector(gesture));
    r283 = DYMsg(r255, @selector(addGestureRecognizer:), r282);
    goto label_0x300ee0;

label_0x300e9c: ;
    r284 = DYMsg(r282, @selector(view));
    r285 = DYMsg(self, @selector(gesture));
    r286 = DYMsg(r284, @selector(removeGestureRecognizer:), r285);
    r287 = DYMsg(self, @selector(setGesture:), 0);
    r288 = DYMsg(self, @selector(setGestureArmed:), 0);

label_0x300ee0: ;
    r289 = hook_or_fn_0x190cc4(@"liveTools.floatingEntry");
    r290 = DYMsg(self, @selector(entryButton));
    if (!r289) goto label_0x3010d8;
    if (!(r290 == 0)) goto label_0x301024;
    r291 = DYMsg(DYMsg(objc_getClass("DY778LiveFloatingButton"), @selector(alloc)), @selector(initWithFrame:), CGRectMake(d0, d1, d2, d3));
    r292 = DYMsg(self, @selector(setEntryButton:), r291);
    r293 = DYMsg(self, @selector(entryButton));
    r294 = DYMsg(r293, @selector(setPositionKey:), @"liveTools.schedulerPosition");
    r295 = DYMsg(self, @selector(entryButton));
    r296 = DYMsg(r295, @selector(setDefaultPosition:), @"liveTools.schedulerPosition");
    r297 = DYMsg(objc_getClass("UIImage"), @selector(systemImageNamed:), @"clock.badge.checkmark");
    r298 = DYMsg(self, @selector(entryButton));
    r299 = DYMsg(r298, @selector(symbol));
    r300 = DYMsg(r299, @selector(setImage:), r297);
    r301 = DYMsg(self, @selector(entryButton));
    r302 = DYMsg(r301, @selector(setAccessibilityLabel:), @"直播定时弹幕");
    r303 = DYMsg(self, @selector(entryButton));
    r304 = DYMsg(r303, @selector(addTarget:action:forControlEvents:), self, @selector(openEditor), 64);

label_0x301024: ;
    r305 = DYMsg(self, @selector(entryButton));
    r306 = DYMsg(r305, @selector(superview));
    if (((r306 == r255) & 1)) goto label_0x301070;
    r307 = DYMsg(self, @selector(entryButton));
    r308 = DYMsg(r255, @selector(addSubview:), r307);

label_0x301070: ;
    r309 = DYMsg(self, @selector(scheduleActive));
    r310 = DYMsg(self, @selector(entryButton));
    r311 = DYMsg(r310, @selector(detail));
    r312 = DYMsg(r311, @selector(setText:), ((r309 != 0) ? DYVal(@"发送中" ) : DYVal(@"弹幕")));
    r313 = hook_or_fn_0x2e3630(r255, ((r309 != 0) ? DYVal(@"发送中" ) : DYVal(@"弹幕")));
    if (!(r313 & 1)) goto label_0x3010ec;
    goto label_0x301144;
    r314 = DYMsg(r313, @selector(removeFromSuperview));
    r315 = DYMsg(self, @selector(setEntryButton:), 0);
    goto label_0x300a74;

label_0x3010ec: ;
    r316 = DYMsg(self, @selector(owner));
    r317 = DYMsg(self, @selector(roomID));
    r318 = hook_or_fn_0x302d00(r316, r317);
    if (!r318) goto label_0x30113c;
    r319 = DYMsg(self, @selector(owner));
    r320 = hook_or_fn_0x2e2910(r319, 0);
    goto label_0x301144;

label_0x30113c: ;

label_0x301144: ;
    r321 = DYMsg(self, @selector(entryButton));
    r322 = DYMsg(r321, @selector(setHidden:), 1);
    if (!0) goto label_0x301164;

label_0x301164: ;
    if ((r313 & 1)) goto label_0x301170;

label_0x301170: ;
    r323 = DYMsg(self, @selector(entryButton));
    r324 = DYMsg(r323, @selector(setNeedsLayout));
    r325 = DYMsg(self, @selector(entryButton));
    r326 = DYMsg(r325, @selector(fitInParent));
    r327 = DYMsg(self, @selector(entryButton));
    r328 = DYMsg(r255, @selector(bringSubviewToFront:), r327);
    goto label_0x300a74;

label_0x3011c0: ;
    r329 = DYMsg(r321, @selector(viewIfLoaded));
    r330 = hook_or_fn_0x21e384(r329, r325, r167, 1);
    if (!(r330 & 1)) goto label_0x300288;
    goto label_0x300324;

label_0x3011f8: ;
    r331 = hook_or_fn_0x2db9dc(r316);
    if (!r331) goto label_0x300924;
    r332 = hook_or_fn_0x191df0(r319);
    r333 = hook_or_fn_0x211e1c((v29 - 0x100));
    r334 = DYMsg(r333, @selector(length));
    if (!r334) goto label_0x301460;
    r335 = DYCallSDK(objc_getAssociatedObject, r255, 0x88be5b);
    r336 = hook_or_fn_0x25fa1c(r335, 0x88be5b);
    if (!r335) goto label_0x30133c;
    r337 = DYMsg(r335, @selector(room));
    r338 = DYMsg(r337, @selector(isEqual:), r316);
    if (!r338) goto label_0x301348;
    r339 = DYMsg(r335, @selector(account));
    r340 = DYMsg(r339, @selector(isEqual:), r333);
    if (!r340) goto label_0x301344;
    r341 = DYMsg(r335, @selector(generation));
    if (r341 != v8) goto label_0x301344;
    r342 = DYMsg(r335, @selector(mask));
    if (!(r342 == r317)) goto label_0x301350;
    r343 = DYMsg(r335, @selector(day));
    r344 = DYMsg(r343, @selector(isEqual:), r336);
    if (!r344) goto label_0x301480;
    r345 = DYMsg(r335, @selector(run));
    r346 = DYMsg(r345, @selector(finished));
    if (!r346) goto label_0x301334;
    r347 = DYMsg(r335, @selector(run));
    r348 = DYMsg(r347, @selector(done));
    if (!(r348 & 1)) goto label_0x301480;

label_0x301334: ;
    goto label_0x301458;

label_0x30133c: ;
    goto label_0x301350;

label_0x301348: ;

label_0x301350: ;
    r349 = DYMsg(r335, @selector(run));
    r350 = DYMsg(r349, @selector(cancel));
    if (!r330[0x568]) goto label_0x301398;
    r351 = DYMsg(r330[0x568], @selector(owner));
    if (((r351 == r255) & 1)) goto label_0x301398;
    r352 = DYMsg(r330[0x568], @selector(cancel));

label_0x301398: ;
    r353 = DYMsg(objc_getClass("DY778LampVisit"), @selector(new));
    r354 = DYMsg(r353, @selector(setRoom:), r316);
    r355 = DYMsg(r353, @selector(setAccount:), r333);
    r356 = DYMsg(r353, @selector(setGeneration:), (r351 == r255));
    r357 = DYMsg(r353, @selector(setMask:), r317);
    r358 = DYMsg(r353, @selector(setDay:), r336);
    r359 = DYMsg(objc_getClass("DY778LampRun"), @selector(new));
    r360 = DYMsg(r359, @selector(setOwner:), r255);
    r361 = DYMsg(r359, @selector(setRoom:), r316);
    r362 = DYMsg(r359, @selector(setAccount:), r333);
    r363 = DYMsg(r359, @selector(setGeneration:), (r351 == r255));
    r364 = DYMsg(r359, @selector(setMask:), r317);
    r365 = DYMsg(r359, @selector(setDay:), r336);
    r366 = DYMsg(r359, @selector(setCrossedDay:), 0);
    r367 = DYMsg(r353, @selector(setRun:), r359);
    *(r330 + 0x568) = r359;
    r368 = DYCallSDK(objc_setAssociatedObject, r255, 0x88be5b, r353, 1);
    r369 = DYMsg(r359, @selector(start));
    goto label_0x300924;

label_0x301468: ;
    r370 = DYCallSDK(dispatch_once, 0x88e6d0, __global_block_0x2cf97c);
    goto label_0x2ffd78;

label_0x301480: ;
    r371 = DYMsg(r359, @selector(day));
    r372 = DYMsg(r371, @selector(compare:), r336);
    goto label_0x30134c;

label_0x3014a8: ;
    goto label_0x3014c0;
    goto label_0x3014cc;
    r373 = __Unwind_Resume((v29 - 0x100));

label_0x2ffb00: ;
label_0x2ffb08: ;
label_0x2ffb10: ;
label_0x2ffc24: ;
label_0x2ffcfc: ;
label_0x2ffd40: ;
label_0x2ffd78: ;
label_0x2ffe44: ;
label_0x2ffe74: ;
label_0x2ffe8c: ;
label_0x2ffe98: ;
label_0x2ffec0: ;
label_0x2ffed4: ;
label_0x2fff24: ;
label_0x2fff34: ;
label_0x2fff74: ;
label_0x2fff84: ;
label_0x3001a0: ;
label_0x3001a4: ;
label_0x3001c0: ;
label_0x300284: ;
label_0x300288: ;
label_0x3002d4: ;
label_0x300308: ;
label_0x300320: ;
label_0x300324: ;
label_0x30032c: ;
label_0x300348: ;
label_0x30061c: ;
label_0x300710: ;
label_0x30076c: ;
label_0x300798: ;
label_0x3007f8: ;
label_0x30085c: ;
label_0x30090c: ;
label_0x300914: ;
label_0x300924: ;
label_0x300934: ;
label_0x3009cc: ;
label_0x3009d0: ;
label_0x3009d8: ;
label_0x300a74: ;
label_0x300b84: ;
label_0x300cf4: ;
label_0x3010d8: ;
label_0x301344: ;
label_0x30134c: ;
label_0x301458: ;
label_0x301460: ;
label_0x3014c0: ;
label_0x3014cc: ;
    return;
}

// [0x3014d0..0x3018fc]
- (void)openEditor {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12, r13, r14, r15, r16;
    DYVal r17, r18, r19, r20, r21, r22, r23, r24, r25, r26, r27, r28, r29, r30, r31, r32;
    DYVal r33, r34, r35, r36, r37, r38, r39, r40, r41, r42, r43, r44, r45, r46, r47;
    DYVal local_0x0, local_0x28, local_0x50;
    DYVal v0, v29, v3, v30;
    r1 = hook_or_fn_0x3029a4(self, v30);
    if (!r1) goto label_0x301508;
    DYMsg(self, @selector(stopSchedule));
    return;
    r2 = DYMsg(self, @selector(active));
    if (!r2) goto label_0x301524;
    r3 = hook_or_fn_0x190cc4(@"liveTools.scheduler", v30);
    if (!r3) goto label_0x301524;
    r4 = DYMsg(self, @selector(editorPending));
    if (!(r4 & 1)) goto label_0x30152c;

label_0x301524: ;
    return;

label_0x30152c: ;
    r5 = DYMsg(self, @selector(editor));
    r6 = DYMsg(r5, @selector(presentingViewController));
    if (!r6) goto label_0x30156c;

label_0x301550: ;
    return;

label_0x30156c: ;
    r7 = DYMsg(self, @selector(owner));
    r8 = DYMsg(r7, @selector(viewIfLoaded));
    r9 = DYMsg(r8, @selector(window));
    if (!r9) goto label_0x3018c4;
    r10 = DYMsg(objc_getClass("UIApplication"), @selector(sharedApplication));
    r11 = DYMsg(r10, @selector(applicationState));
    if (r11) goto label_0x301524;
    r12 = DYMsg(self, @selector(owner));
    r13 = DYMsg(r12, @selector(presentedViewController));
    if (r13) goto label_0x3018bc;
    r14 = DYMsg(self, @selector(setEditorPending:), 1);
    r15 = DYMsg(self, @selector(roomID));
    r16 = DYMsg(r15, @selector(copy));
    r17 = DYMsg(objc_getClass("DY778LiveToolsEditorController"), @selector(new));
    r18 = DYMsg(self, @selector(scheduleText));
    if (r18) goto label_0x301654;
    r19 = hook_or_fn_0x191bfc(@"liveTools.text", 1);
    r20 = DYMsg(r17, @selector(setInitialText:), r19);
    if (r18) goto label_0x301664;
    r21 = DYMsg(self, @selector(scheduleInterval));
    r22 = DYMsg(r17, @selector(setInitialInterval:), r19);
    r23 = DYMsg(self, @selector(scheduleActive));
    r24 = DYMsg(r17, @selector(setScheduleActive:), r23);
    *(v29 - 0x70) = /* weak */ self;
    r25 = DYMsg(r17, @selector(setStartAction:), &local_0x50);
    r26 = DYMsg(r17, @selector(setStopAction:), &local_0x28);
    r27 = DYMsg(r17, @selector(setModalPresentationStyle:), 5);
    r28 = DYMsg(r17, @selector(setModalTransitionStyle:), 2);
    r29 = DYMsg(self, @selector(setEditor:), r17);
    r30 = DYMsg(objc_getClass("NSThread"), @selector(isMainThread));
    if ((((r17 != 0) ? @selector(iconOnlyMode) : (0 + 1)) & 1)) goto label_0x301860;
    r31 = DYMsg(g_data_0x88e870, @selector(host));
    if (!r31) goto label_0x301860;
    r32 = DYMsg(r12, @selector(viewIfLoaded));
    r33 = DYMsg(r32, @selector(window));
    r34 = DYMsg(g_data_0x88e870, @selector(host));
    r35 = DYMsg(r34, @selector(viewIfLoaded));
    r36 = DYMsg(r35, @selector(window));
    if (!r33) goto label_0x301858;
    if (!r36) goto label_0x301858;
    if (r36 == r33) goto label_0x301804;
    r37 = DYMsg(r36, @selector(windowScene));
    if (!r37) goto label_0x301858;
    r38 = DYMsg(r36, @selector(windowScene));
    r39 = DYMsg(r33, @selector(windowScene));
    if (r38 != r39) goto label_0x301858;
    r40 = DYMsg(g_data_0x88e870, @selector(host));
    r41 = DYMsg(g_data_0x88e870, @selector(room));
    r42 = hook_or_fn_0x302d00(r40, r41, r17);
    if (!r42) goto label_0x301858;
    r43 = DYMsg(g_data_0x88e870, @selector(panels));
    r44 = DYMsg(r43, @selector(addObject:), r17);
    r45 = DYCallSDK(UIAccessibilityIsReduceMotionEnabled, r12, r41, r17);
    r46 = DYMsg(r12, @selector(presentViewController:animated:completion:), r17, v3, &local_0x0);
    goto label_0x301524;
    goto label_0x301550;
    goto label_0x3018e8;
    goto label_0x3018e4;
    goto label_0x3018ec;

label_0x3018e4: ;

label_0x3018ec: ;
    r47 = __Unwind_Resume(v0);

label_0x301508: ;
label_0x301654: ;
label_0x301664: ;
label_0x301804: ;
label_0x301858: ;
label_0x301860: ;
label_0x3018bc: ;
label_0x3018c4: ;
label_0x3018e8: ;
    return;
}

// [0x3018fc..0x301e40]
- (void)startScheduleWithText:(id)text interval:(double)interval {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12, r13, r14, r15, r16;
    DYVal r17, r18, r19, r20, r21, r22, r23, r24, r25, r26, r27, r28, r29, r30, r31, r32;
    DYVal r33, r34, r35, r36, r37, r38, r39, r40, r41, r42, r43, r44, r45, r46, r47, r48;
    DYVal r49, r50, r51, r52, r53, r54, r55, r56, r57, r58, r59, r60, r61, r62, r63, r64;
    DYVal r65;
    DYVal local_0x18, local_0x48, local_0x50;
    DYVal stack_chk_guard, v2, v30, v4;
    double d0 = 0.0;
    r1 = hook_or_fn_0x3029a4(text, v30, text, interval);
    if (!r1) goto label_0x301938;
    r2 = DYMsg(self, @selector(stopSchedule));
    goto label_0x301a10;

label_0x301938: ;
    r3 = hook_or_fn_0x191df0();
    r4 = DYMsg(self, @selector(owner));
    r5 = hook_or_fn_0x2f7764(r4);
    r6 = DYMsg(self, @selector(active));
    if (!r6) goto label_0x3019f8;
    r7 = DYMsg(self, @selector(roomID));
    r8 = hook_or_fn_0x2db9dc(r7);
    if (!r8) goto label_0x3019f4;
    r9 = hook_or_fn_0x190cc4(@"liveTools.scheduler");
    if (!r9) goto label_0x3019f4;
    r10 = DYMsg(self, @selector(owner));
    r11 = DYMsg(r10, @selector(viewIfLoaded));
    r12 = DYMsg(r11, @selector(window));
    if (!r12) goto label_0x3019ec;
    r13 = DYMsg(objc_getClass("UIApplication"), @selector(sharedApplication));
    r14 = DYMsg(r13, @selector(applicationState));
    if (!r14) goto label_0x301a28;
    r15 = hook_or_fn_0x192894(@"liveTools", @"当前房间或评论通道尚未就绪，请稍后再试", 0, 0);
    if (stack_chk_guard != stack_chk_guard) goto label_0x301e0c;
    return;
    r16 = DYMsg(r3, @selector(length));
    if (!r16) goto label_0x3019e4;
    r17 = DYMsg(r3, @selector(isEqualToString:), @"0");
    if ((r17 & 1)) goto label_0x3019e4;
    r18 = DYMsg(self, @selector(roomID));
    r19 = DYMsg(r18, @selector(UTF8String));
    r20 = DYMsg(r5, @selector(UTF8String));
    r21 = hook_or_fn_0x3027c4(r19, r20, @"0", 0);
    if (!r21) goto label_0x301bb0;
    r22 = DYMsg(self, @selector(roomID));
    r23 = hook_or_fn_0x302804(r22, r20, @"0", 0);
    if (!r23) goto label_0x3019f8;
    r24 = DYMsg(self, @selector(setAccountID:), r3);
    r25 = DYMsg(objc_getClass("NSCharacterSet"), @selector(whitespaceAndNewlineCharacterSet));
    r26 = DYMsg(text, @selector(stringByTrimmingCharactersInSet:), r25);
    r27 = DYMsg(r26, @selector(length));
    if (!r27) goto label_0x301c08;
    r28 = hook_or_fn_0x3095dc(r26, r20, r25, 0);
    r29 = DYMsg(self, @selector(stopSchedule));
    r30 = DYMsg(self, @selector(setScheduleText:), r28);
    r31 = hook_or_fn_0x191ba4(@"liveTools.sendMode", r20, r28, 0);
    r32 = DYMsg(self, @selector(setSendMode:), ((d0 != 1) ? ((d0 == 2) ? DYVal(2 ) : DYVal(0)) : (0 + 1)));
    r33 = DYMsg(objc_getClass("NSUserDefaults"), @selector(standardUserDefaults));
    r34 = DYMsg(r33, @selector(objectForKey:), @"liveTools.presets");
    r35 = hook_or_fn_0x3096e8(r34, 0, 1, 0);
    r36 = DYMsg(self, @selector(sendMode));
    if (!r36) goto label_0x301bb8;
    r37 = DYMsg(r35, @selector(containsObject:), r28);
    if (!(r37 & 1)) goto label_0x301bb8;
    goto label_0x301bdc;
    goto label_0x3019e4;

label_0x301bb8: ;
    r38 = DYMsg(objc_getClass("NSArray"), @selector(arrayWithObjects:count:), &local_0x50, 1);
    r39 = DYMsg(self, @selector(setSchedulePresets:), r38);
    if (!1) goto label_0x301bec;

label_0x301bec: ;
    r40 = DYMsg(self, @selector(sendMode));
    if (r40 != 2) goto label_0x301c10;
    goto label_0x301c2c;

label_0x301c08: ;
    goto label_0x301e04;

label_0x301c10: ;
    r41 = DYMsg(self, @selector(schedulePresets));
    r42 = DYMsg(r41, @selector(indexOfObject:), r35);

label_0x301c2c: ;
    r43 = DYMsg(self, @selector(setScheduleIndex:), v2);
    if (((r40 == 2) & 1)) goto label_0x301c44;
    r44 = DYMsg(self, @selector(setScheduleInterval:), v2);
    r45 = DYMsg(self, @selector(setScheduleActive:), 1);
    r46 = DYMsg(self, @selector(setSentCount:), 0);
    r47 = hook_or_fn_0x191c70(@"liveTools.text", r35, 0);
    r48 = DYMsg(self, @selector(scheduleInterval));
    r49 = DYMsg(objc_getClass("NSNumber"), @selector(numberWithDouble:), d0);
    r50 = hook_or_fn_0x191c70(@"liveTools.interval", r49, 0);
    r51 = DYMsg(self, @selector(generation));
    *&local_0x48 = /* weak */ self;
    r52 = DYMsg(self, @selector(scheduleInterval));
    r53 = DYMsg(objc_getClass("NSTimer"), @selector(timerWithTimeInterval:repeats:block:), 1, &local_0x18, v4);
    r54 = DYMsg(self, @selector(setTimer:), r53);
    r55 = DYMsg(self, @selector(scheduleInterval));
    r56 = DYMsg(self, @selector(timer));
    r57 = DYMsg(r56, @selector(setTolerance:), r53);
    r58 = DYMsg(objc_getClass("NSRunLoop"), @selector(mainRunLoop));
    r59 = DYMsg(self, @selector(timer));
    r60 = DYMsg(r58, @selector(addTimer:forMode:), r59, DYVal(NSRunLoopCommonModes));
    r61 = DYMsg(self, @selector(scheduleInterval));
    r62 = DYMsg(self, @selector(intervalText:), r59);
    r63 = DYMsg(objc_getClass("NSString"), @selector(stringWithFormat:), @"定时弹幕已启动 · 每 %@");
    r64 = hook_or_fn_0x192894(@"liveTools", r63, 0, 0);
    goto label_0x301a08;

label_0x301e0c: ;
    goto label_0x301e28;
    goto label_0x301e30;
    goto label_0x301e30;

label_0x301e28: ;
    goto label_0x301e3c;
    r65 = __Unwind_Resume(&local_0x48);

label_0x3019e4: ;
label_0x3019ec: ;
label_0x3019f4: ;
label_0x3019f8: ;
label_0x301a08: ;
label_0x301a10: ;
label_0x301a28: ;
label_0x301bb0: ;
label_0x301bdc: ;
label_0x301c44: ;
label_0x301e04: ;
label_0x301e30: ;
label_0x301e3c: ;
    return;
}

// [0x301e40..0x301e6c]
- (id)intervalText:(double)intervalText {
    DYVal r1;
    r1 = DYMsg(objc_getClass("NSString"), @selector(stringWithFormat:), @"%.0.0f 秒");
    return r1;
}

// [0x301e6c..0x30235c]
- (void)sendScheduledText {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12, r13, r14, r15, r16;
    DYVal r17, r18, r19, r20, r21, r22, r23, r24, r25, r26, r27, r28, r29, r30, r31, r32;
    DYVal r33, r34, r35, r36, r37, r38, r39, r40, r41, r42, r43, r44, r45, r46, r47, r48;
    DYVal r49, r50, r51, r52, r53, r54, r55, r56, r57, r58, r59, r60, r61, r62, r63, r64;
    DYVal r65, r66, r67, r68, r69;
    DYVal v0, v30, v8;
    r1 = hook_or_fn_0x2dba94(self, v30);
    if ((r1 & 1)) goto label_0x301ec4;
    r2 = DYMsg(self, @selector(active));
    if (!r2) goto label_0x301ec4;
    r3 = DYMsg(self, @selector(scheduleActive));
    if (!r3) goto label_0x301ec4;
    r4 = hook_or_fn_0x190cc4(@"liveTools.scheduler", v30);
    if (!r4) goto label_0x301ec4;
    r5 = DYMsg(objc_getClass("UIApplication"), @selector(sharedApplication));
    r6 = DYMsg(r5, @selector(applicationState));
    if (!r6) goto label_0x301edc;

label_0x301ec4: ;
    DYMsg(self, @selector(stopSchedule));
    return;

label_0x301edc: ;
    r7 = hook_or_fn_0x191df0();
    r8 = DYMsg(r7, @selector(length));
    if (!r8) goto label_0x302068;
    r9 = DYMsg(self, @selector(accountID));
    r10 = DYMsg(r9, @selector(length));
    if (!r10) goto label_0x302064;
    r11 = DYMsg(self, @selector(accountID));
    r12 = DYMsg(r11, @selector(isEqualToString:), r7);
    if (!(r12 & 1)) goto label_0x302068;
    r13 = DYMsg(self, @selector(owner));
    r14 = hook_or_fn_0x2f7764(r13, r7);
    r15 = DYMsg(self, @selector(roomID));
    r16 = hook_or_fn_0x2db9dc(r15, r7);
    if (!r16) goto label_0x30207c;
    r17 = DYMsg(self, @selector(roomID));
    r18 = DYMsg(r17, @selector(UTF8String));
    r19 = DYMsg(r14, @selector(UTF8String));
    r20 = hook_or_fn_0x3027c4(r18, r19, r7);
    if (!r20) goto label_0x302078;
    r21 = DYMsg(self, @selector(owner));
    r22 = DYMsg(r21, @selector(viewIfLoaded));
    r23 = DYMsg(r22, @selector(window));
    if (!r23) goto label_0x302080;
    r24 = DYMsg(self, @selector(roomID));
    r25 = hook_or_fn_0x302804(r24, r19, r7);
    r26 = DYMsg(self, @selector(schedulePresets));
    r27 = DYMsg(self, @selector(scheduleIndex));
    r28 = DYMsg(self, @selector(sentCount));
    if (r28) goto label_0x302034;
    r29 = DYMsg(self, @selector(sendMode));
    if (r29 != 2) goto label_0x3020c4;
    r30 = DYMsg(r26, @selector(count));
    r31 = DYMsg(r26, @selector(count));
    r32 = DYMsg(self, @selector(sendMode));
    if (r32 >= 2) goto label_0x30208c;
    goto label_0x302098;
    r33 = DYMsg(self, @selector(stopSchedule));

label_0x30206c: ;
    return;
    r34 = DYMsg(self, @selector(stopSchedule));
    goto label_0x30206c;

label_0x30208c: ;
    r35 = DYCallSDK(arc4random_uniform, (r30 - (r27 < r31)));
    r36 = DYMsg(self, @selector(sendMode));
    r37 = DYMsg(r26, @selector(count));
    if ((r37 - 0x33) >= -50) goto label_0x3020b8;
    goto label_0x3020c4;

label_0x3020b8: ;
    if ((r37 - 0x33) != -50) goto label_0x302200;

label_0x3020c0: ;

label_0x3020c4: ;
    if (!r25) goto label_0x30233c;
    r38 = DYMsg(r26, @selector(count));
    if (0 >= r38) goto label_0x30233c;
    r39 = DYMsg(r26, @selector(objectAtIndexedSubscript:), 0);
    r40 = hook_or_fn_0x3029a4(r39, 0);
    if ((r40 & 1)) goto label_0x302330;
    r41 = DYMsg(r39, @selector(length));
    if (!r41) goto label_0x302330;
    r42 = DYCallSDK(NSSelectorFromString, @"initWithState:enterSource:type:", 0);
    r43 = DYCallSDK(class_getInstanceMethod, DYCallSDK(NSClassFromString, @"IESLiveCommentContext"), r42, 0);
    if (!DYCallSDK(NSClassFromString, @"IESLiveCommentContext")) goto label_0x30225c;
    if (!r43) goto label_0x30225c;
    r44 = DYCallSDK(method_getNumberOfArguments, r43, r42, 0);
    if (r44 != 5) goto label_0x302258;
    r45 = DYMsg(DYMsg(DYCallSDK(NSClassFromString, @"IESLiveCommentContext"), @selector(alloc)), r42, 0);
    if (!r45) goto label_0x3021f8;
    r46 = hook_or_fn_0x3029e0(r45, @"plainText", r39, 0);
    r47 = DYMsg(DYMsg(objc_getClass("NSAttributedString"), @selector(alloc)), @selector(initWithString:), r39);
    r48 = hook_or_fn_0x3029e0(r45, @"displayedText", r47, 0);
    r49 = hook_or_fn_0x190f6c(r45, @"currentState", @(9007199261256542), 0);
    r50 = hook_or_fn_0x190f6c(r45, @"publicScreenID", 0x801d20, 0);
    r51 = hook_or_fn_0x190f6c(r45, @"publicScreenType", @(9007199261256542), 0);
    r52 = hook_or_fn_0x190f6c(r45, @"requestSource", @"DY778LiveTools", 0);
    goto label_0x30225c;

label_0x302200: ;
    if (r39 != 2) goto label_0x302224;
    if (0 >= v0) goto label_0x30224c;
    goto label_0x3020c4;

label_0x302224: ;
    if (((v8 < 0) ? v8 : (v8 + 1)) >= v0) goto label_0x3020c0;
    if (r39 != 1) goto label_0x3020c4;
    goto label_0x3020c4;

label_0x30224c: ;
    goto label_0x3020c4;

label_0x302258: ;
    if (!0) goto label_0x302330;
    r53 = DYCallSDK(NSSelectorFromString, @"sendComment:commentContext:completion:");
    r54 = hook_or_fn_0x3029ec(r25, r53, "@@@");
    if ((r54 & 1)) goto label_0x302284;
    r55 = DYCallSDK(NSSelectorFromString, @"sendBarrage:commentContext:completion:", r53, "@@@");
    r56 = hook_or_fn_0x3029ec(r25, r55, "@@@");
    if (!(r56 & 1)) goto label_0x3022e0;

label_0x302284: ;
    r57 = DYMsg(r25, r55, r39);
    r58 = DYMsg(self, @selector(setScheduleIndex:), ((v8 < 0) ? v8 : (v8 + 1)));
    r59 = DYMsg(self, @selector(sentCount));
    r60 = DYMsg(self, @selector(setSentCount:), (r59 + 1));
    r61 = hook_or_fn_0x192894(@"liveTools", @"已提交定时弹幕", 0, 0);
    r62 = DYMsg(DYMsg(objc_getClass("UIImpactFeedbackGenerator"), @selector(alloc)), @selector(initWithStyle:), 0);
    r63 = DYMsg(r62, @selector(impactOccurred));
    goto label_0x302350;

label_0x3022e0: ;
    r64 = hook_or_fn_0x190d78(r25, @"store");
    r65 = DYCallSDK(NSSelectorFromString, @"sendCommentWithCommentContext:completion:", @"store");
    r66 = hook_or_fn_0x3029ec(r64, r65, "@@");
    if (!r66) goto label_0x302328;
    r67 = DYMsg(r64, r65, 0);
    goto label_0x302298;
    r68 = DYMsg(r62, @selector(stopSchedule));
    r69 = hook_or_fn_0x192894(@"liveTools", @"评论通道不可用，定时任务已停止", 0, 0);
    goto label_0x302084;

label_0x302034: ;
label_0x302064: ;
label_0x302068: ;
label_0x302078: ;
label_0x30207c: ;
label_0x302080: ;
label_0x302084: ;
label_0x302098: ;
label_0x3021f8: ;
label_0x30225c: ;
label_0x302298: ;
label_0x302328: ;
label_0x302330: ;
label_0x30233c: ;
label_0x302350: ;
    return;
}

// [0x30235c..0x3023c0]
- (void)stopSchedule {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9;
    r1 = DYMsg(self, @selector(generation));
    r2 = DYMsg(self, @selector(setGeneration:), (r1 + 1));
    r3 = DYMsg(self, @selector(timer));
    r4 = DYMsg(r3, @selector(invalidate));
    r5 = DYMsg(self, @selector(setTimer:), 0);
    r6 = DYMsg(self, @selector(setScheduleActive:), 0);
    r7 = DYMsg(self, @selector(setSchedulePresets:), 0);
    r8 = DYMsg(self, @selector(editor));
    r9 = DYMsg(r8, @selector(setScheduleActive:), 0);
    return;
}

// [0x3023c0..0x30246c]
- (void)handleGesture:(id)handleGesture {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11;
    DYVal local_0x8;
    r1 = DYMsg(handleGesture, @selector(state));
    if (r1 != 1) goto label_0x302400;
    r2 = DYMsg(self, @selector(setGestureArmed:), 1);
    r3 = DYMsg(DYMsg(objc_getClass("UIImpactFeedbackGenerator"), @selector(alloc)), @selector(initWithStyle:), 0);
    r4 = DYMsg(r3, @selector(impactOccurred));
    goto label_0x302460;
    r5 = DYMsg(handleGesture, @selector(state));
    if (r5 != 3) goto label_0x302440;
    r6 = DYMsg(r3, @selector(gestureArmed));
    r7 = DYMsg(r3, @selector(setGestureArmed:), 0);
    if (!r6) goto label_0x302460;
    r8 = DYCallSDK(dispatch_async, dispatch_main_q, &local_0x8, 0);
    goto label_0x302460;
    r9 = DYMsg(handleGesture, @selector(state));
    if (r9 == 4) goto label_0x302458;
    r10 = DYMsg(handleGesture, @selector(state));
    if (r10 != 5) goto label_0x302460;
    r11 = DYMsg(r3, @selector(setGestureArmed:), 0);
    return;

label_0x302400: ;
label_0x302440: ;
label_0x302458: ;
label_0x302460: ;
    return;
}

// [0x30246c..0x302568]
- (BOOL)gestureRecognizerShouldBegin:(id)gestureRecognizerShouldBegin {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12;
    r1 = DYMsg(self, @selector(active));
    if (!r1) goto label_0x3024ec;
    r2 = hook_or_fn_0x190cc4(@"liveTools.longPressEntry", gestureRecognizerShouldBegin);
    if (!r2) goto label_0x3024ec;
    r3 = DYMsg(gestureRecognizerShouldBegin, @selector(numberOfTouches));
    if (r3 != 2) goto label_0x3024ec;
    r4 = DYMsg(self, @selector(owner));
    r5 = hook_or_fn_0x2e2910(r4, 0, gestureRecognizerShouldBegin);
    if (!r5) goto label_0x3024e0;
    r6 = hook_or_fn_0x190cc4(@"liveTools.scheduler", 0, gestureRecognizerShouldBegin);
    if (!r6) goto label_0x3024e0;
    r7 = hook_or_fn_0x2dba94(r6, 0, gestureRecognizerShouldBegin);
    if ((r7 & 1)) goto label_0x3024e0;
    r8 = DYMsg(self, @selector(editorPending));
    if (!(r8 & 1)) goto label_0x302500;

label_0x3024e0: ;
    goto label_0x3024f0;

label_0x3024ec: ;
    return 0;

label_0x302500: ;
    r9 = DYMsg(0, @selector(editor));
    r10 = DYMsg(r9, @selector(presentingViewController));
    if (!r10) goto label_0x302530;
    goto label_0x30255c;

label_0x302530: ;
    r11 = DYMsg(0, @selector(owner));
    r12 = DYMsg(r11, @selector(presentedViewController));
    goto label_0x3024e4;

label_0x3024e4: ;
label_0x3024f0: ;
label_0x30255c: ;
    return (BOOL)DYVal();
}

// [0x302568..0x3025d0]
- (BOOL)gestureRecognizer:(id)gestureRecognizer shouldReceiveTouch:(id)shouldReceiveTouch {
    DYVal r1, r2, r3, r4;
    r1 = DYMsg(self, @selector(owner));
    r2 = hook_or_fn_0x2e2910(r1, shouldReceiveTouch, gestureRecognizer, shouldReceiveTouch);
    if ((r2 & 1)) goto label_0x3025c0;
    r3 = DYMsg(gestureRecognizer, @selector(state));
    r4 = DYMsg(gestureRecognizer, @selector(setState:), ((r3 != 0) ? 4 : (4 + 1)));
    return r2;

label_0x3025c0: ;
    return (BOOL)DYVal();
}

// [0x3025d0..0x3025d8]
- (BOOL)gestureRecognizer:(id)gestureRecognizer shouldRecognizeSimultaneouslyWithGestureRecognizer:(id)shouldRecognizeSimultaneouslyWithGestureRecognizer {
    return hook_or_fn_0x2fee84(shouldRecognizeSimultaneouslyWithGestureRecognizer, gestureRecognizer, shouldRecognizeSimultaneouslyWithGestureRecognizer);
}

// [0x3025d8..0x302620]
- (BOOL)gestureRecognizer:(id)gestureRecognizer shouldBeRequiredToFailByGestureRecognizer:(id)shouldBeRequiredToFailByGestureRecognizer {
    DYVal r1, r2, r3;
    r1 = DYMsg(objc_getClass("UILongPressGestureRecognizer"), @selector(class));
    r2 = DYCallSDK(objc_opt_isKindOfClass, shouldBeRequiredToFailByGestureRecognizer, r1, gestureRecognizer, shouldBeRequiredToFailByGestureRecognizer);
    if (!(r2 & 1)) goto label_0x30260c;
    r3 = DYMsg(shouldBeRequiredToFailByGestureRecognizer, @selector(numberOfTouchesRequired));
    goto label_0x302610;

label_0x30260c: ;
    return 0;

label_0x302610: ;
    return (BOOL)DYVal();
}

// [0x302620..0x302624]
- (id)guestNoticeRoomID {
    return self->_guestNoticeRoomID;
}

// [0x302624..0x302628]
- (void)setGuestNoticeRoomID:(id)guestNoticeRoomID {
    self->_guestNoticeRoomID = guestNoticeRoomID;
    return;
}

// [0x302628..0x30263c]
- (id)owner {
    return self->_owner;
}

// [0x30263c..0x302640]
- (void)setOwner:(id)owner {
    self->_owner = owner;
    return;
}

// [0x302640..0x302644]
- (id)gesture {
    return self->_gesture;
}

// [0x302644..0x302660]
- (void)setGesture:(id)gesture {
    self->_gesture = gesture;
    return;
}

// [0x302660..0x302664]
- (id)entryButton {
    return self->_entryButton;
}

// [0x302664..0x302680]
- (void)setEntryButton:(id)entryButton {
    self->_entryButton = entryButton;
    return;
}

// [0x302680..0x302694]
- (id)editor {
    return self->_editor;
}

// [0x302694..0x302698]
- (void)setEditor:(id)editor {
    self->_editor = editor;
    return;
}

// [0x302698..0x30269c]
- (id)timer {
    return self->_timer;
}

// [0x30269c..0x3026b8]
- (void)setTimer:(id)timer {
    self->_timer = timer;
    return;
}

// [0x3026b8..0x3026bc]
- (id)roomRefreshTimer {
    return self->_roomRefreshTimer;
}

// [0x3026bc..0x3026d8]
- (void)setRoomRefreshTimer:(id)roomRefreshTimer {
    self->_roomRefreshTimer = roomRefreshTimer;
    return;
}

// [0x3026d8..0x3026dc]
- (BOOL)guestNoticePending {
    return self->_guestNoticePending;
}

// [0x3026dc..0x3026e0]
- (void)setGuestNoticePending:(BOOL)guestNoticePending {
    self->_guestNoticePending = guestNoticePending;
    return;
}

// [0x3026e0..0x3026e4]
- (BOOL)refreshingRoom {
    return self->_refreshingRoom;
}

// [0x3026e4..0x3026e8]
- (void)setRefreshingRoom:(BOOL)refreshingRoom {
    self->_refreshingRoom = refreshingRoom;
    return;
}

// [0x3026e8..0x3026ec]
- (double)lastRoomRefresh {
    return self->_lastRoomRefresh;
}

// [0x3026ec..0x3026f0]
- (void)setLastRoomRefresh:(double)lastRoomRefresh {
    self->_lastRoomRefresh = lastRoomRefresh;
    return;
}

// [0x3026f0..0x3026f8]
- (CGSize)lastRoomSize {
    return self->_lastRoomSize;
}

// [0x3026f8..0x302700]
- (void)setLastRoomSize:(CGSize)lastRoomSize {
    self->_lastRoomSize = lastRoomSize;
    return;
}

// [0x302700..0x302704]
- (id)roomID {
    return self->_roomID;
}

// [0x302704..0x302708]
- (void)setRoomID:(id)roomID {
    self->_roomID = roomID;
    return;
}

// [0x302708..0x30270c]
- (id)preservedIdentityRoomID {
    return self->_preservedIdentityRoomID;
}

// [0x30270c..0x302710]
- (void)setPreservedIdentityRoomID:(id)preservedIdentityRoomID {
    self->_preservedIdentityRoomID = preservedIdentityRoomID;
    return;
}

// [0x302710..0x302714]
- (id)accountID {
    return self->_accountID;
}

// [0x302714..0x302718]
- (void)setAccountID:(id)accountID {
    self->_accountID = accountID;
    return;
}

// [0x302718..0x30271c]
- (id)scheduleText {
    return self->_scheduleText;
}

// [0x30271c..0x302720]
- (void)setScheduleText:(id)scheduleText {
    self->_scheduleText = scheduleText;
    return;
}

// [0x302720..0x302724]
- (id)schedulePresets {
    return self->_schedulePresets;
}

// [0x302724..0x302728]
- (void)setSchedulePresets:(id)schedulePresets {
    self->_schedulePresets = schedulePresets;
    return;
}

// [0x302728..0x30272c]
- (NSUInteger)sendMode {
    return self->_sendMode;
}

// [0x30272c..0x302730]
- (void)setSendMode:(NSUInteger)sendMode {
    self->_sendMode = sendMode;
    return;
}

// [0x302730..0x302734]
- (NSUInteger)scheduleIndex {
    return self->_scheduleIndex;
}

// [0x302734..0x302738]
- (void)setScheduleIndex:(NSUInteger)scheduleIndex {
    self->_scheduleIndex = scheduleIndex;
    return;
}

// [0x302738..0x30273c]
- (double)scheduleInterval {
    return self->_scheduleInterval;
}

// [0x30273c..0x302740]
- (void)setScheduleInterval:(double)scheduleInterval {
    self->_scheduleInterval = scheduleInterval;
    return;
}

// [0x302740..0x302744]
- (NSUInteger)generation {
    return self->_generation;
}

// [0x302744..0x302748]
- (void)setGeneration:(NSUInteger)generation {
    self->_generation = generation;
    return;
}

// [0x302748..0x30274c]
- (NSUInteger)sentCount {
    return self->_sentCount;
}

// [0x30274c..0x302750]
- (void)setSentCount:(NSUInteger)sentCount {
    self->_sentCount = sentCount;
    return;
}

// [0x302750..0x302754]
- (BOOL)active {
    return self->_active;
}

// [0x302754..0x302758]
- (void)setActive:(BOOL)active {
    self->_active = active;
    return;
}

// [0x302758..0x30275c]
- (BOOL)scheduleActive {
    return self->_scheduleActive;
}

// [0x30275c..0x302760]
- (void)setScheduleActive:(BOOL)scheduleActive {
    self->_scheduleActive = scheduleActive;
    return;
}

// [0x302760..0x302764]
- (BOOL)gestureArmed {
    return self->_gestureArmed;
}

// [0x302764..0x302768]
- (void)setGestureArmed:(BOOL)gestureArmed {
    self->_gestureArmed = gestureArmed;
    return;
}

// [0x302768..0x30276c]
- (BOOL)editorPending {
    return self->_editorPending;
}

// [0x30276c..0x302770]
- (void)setEditorPending:(BOOL)editorPending {
    self->_editorPending = editorPending;
    return;
}

// [0x302770..0x302774]
- (BOOL)preserveIdentityOnDeactivate {
    return self->_preserveIdentityOnDeactivate;
}

// [0x302774..0x302778]
- (void)setPreserveIdentityOnDeactivate:(BOOL)preserveIdentityOnDeactivate {
    self->_preserveIdentityOnDeactivate = preserveIdentityOnDeactivate;
    return;
}


@end
