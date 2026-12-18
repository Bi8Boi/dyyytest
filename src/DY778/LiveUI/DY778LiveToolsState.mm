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
    return [arg0[0x20] openEditor];
}

// [0x3027c4..0x302804]
DYVal hook_or_fn_0x3027c4(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1;
    DYVal v0;
    if (!arg0) goto label_0x3027fc;
    if (!arg1) goto label_0x3027fc;
    if (!(*arg0)) goto label_0x302800;
    if (!(*arg1)) goto label_0x302800;
    r1 = DY_SDK_CALL(strcmp, arg0, arg1, arg2, arg3);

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
    r1 = [(id)arg0 length];
    if (!r1) goto label_0x302970;
    r2 = [(id)g_data_0x88e958 allObjects];
    r3 = [(id)r2 reverseObjectEnumerator];
    r4 = [(id)r3 countByEnumeratingWithState:&local_0x0 objects:&local_0x40 count:16];
    if (!r4) goto label_0x302968;

label_0x302870: ;
    if ((*v8) == g_data_0x88e000) goto label_0x302880;
    r5 = DY_SDK_CALL(objc_enumerationMutation, r3);

label_0x302880: ;
    if (!v8[0]) goto label_0x302914;
    r6 = DY_SDK_CALL(NSSelectorFromString, @"sendComment:commentContext:completion:");
    r7 = hook_or_fn_0x3029ec(v8[0], r6, "@@@");
    if ((r7 & 1)) goto label_0x3028b8;
    r8 = DY_SDK_CALL(NSSelectorFromString, @"sendBarrage:commentContext:completion:", r6, "@@@");
    r9 = hook_or_fn_0x3029ec(v8[0], r8, "@@@");
    if (!r9) goto label_0x302920;

label_0x3028bc: ;
    r10 = hook_or_fn_0x2f7764(v8[0]);
    r11 = [(id)r10 length];
    if (!r11) goto label_0x302910;
    r12 = DY_SDK_CALL(objc_getAssociatedObject, v8[0], 0x88be8a);
    r13 = [(id)r12 length];
    if (!r13) goto label_0x302900;
    r14 = [(id)r12 isEqualToString:r10];
    if (!r14) goto label_0x30290c;
    r15 = [(id)arg0 isEqualToString:r10];
    if ((r15 & 1)) goto label_0x302978;
    if ((0 + 1) < r4) goto label_0x302874;
    goto label_0x30295c;

label_0x302920: ;
    r16 = hook_or_fn_0x190d78(v8[0], @"store");
    r17 = DY_SDK_CALL(NSSelectorFromString, @"sendCommentWithCommentContext:completion:", @"store");
    r18 = hook_or_fn_0x3029ec(r16, r17, "@@");
    if (r18) goto label_0x3028bc;
    goto label_0x302914;
    r19 = [(id)r3 countByEnumeratingWithState:&local_0x0 objects:&local_0x40 count:16];
    if (r19) goto label_0x302870;

label_0x302968: ;
    goto label_0x302984;

label_0x302970: ;
    goto label_0x302988;
    if ((*stack_chk_guard) != v8) goto label_0x3029a0;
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
    r1 = DY_SDK_CALL(object_getClass, arg0, arg1, arg2, arg3);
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
    r1 = DY_SDK_CALL(class_getInstanceMethod, arg0, arg1, arg2, arg3);
    if (!r1) goto label_0x302ad0;
    r2 = DY_SDK_CALL(method_getNumberOfArguments, r1, arg1, arg2, arg3);
    r3 = DY_SDK_CALL(strlen, arg3, arg1, arg2, arg3);
    if (cond != 0) goto label_0x302ac4;
    r4 = DY_SDK_CALL(method_getReturnType, r1, &local_0x0, 32, arg3);
    r5 = DY_SDK_CALL(strchr, arg2, &local_0x0, 32, arg3);
    if (!r5) goto label_0x302ad0;
    r6 = DY_SDK_CALL(strlen, arg3, &local_0x0, 32, arg3);
    if (0 >= r6) goto label_0x302acc;
    r7 = DY_SDK_CALL(method_getArgumentType, r1, (0 + 2), &local_0x0, 32);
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
    if ((*stack_chk_guard) != (*stack_chk_guard)) goto label_0x302ae0;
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
    r1 = [NSThread isMainThread];
    if (!(r1 & 1)) goto label_0x302bf8;
    r2 = [(id)g_data_0x88e948 allObjects];
    r3 = [(id)r2 countByEnumeratingWithState:&local_0x0 objects:&local_0x40 count:16];
    if (!r3) goto label_0x302c1c;

label_0x302b34: ;
    if ((*v8) == g_data_0x88e000) goto label_0x302b44;
    r4 = DY_SDK_CALL(objc_enumerationMutation, r2);
    r5 = [(*v8)[0] active];
    if (!r5) goto label_0x302be0;
    r6 = [(*v8)[0] owner];
    if (!r6) goto label_0x302be0;
    r7 = [(*v8)[0] roomID];
    r8 = [(id)r7 length];
    if (!r8) goto label_0x302bd8;
    r9 = [(*v8)[0] owner];
    r10 = [(*v8)[0] roomID];
    r11 = hook_or_fn_0x302d00(r9, r10);
    if ((r11 & 1)) goto label_0x302c08;
    r12 = [(*v8)[0] roomID];
    r13 = hook_or_fn_0x2db9dc(r12, r10);
    if ((r13 & 1)) goto label_0x302c18;
    goto label_0x302be0;
    if ((0 + 1) < r3) goto label_0x302b38;
    r14 = [(id)r2 countByEnumeratingWithState:&local_0x0 objects:&local_0x40 count:16];
    if (r14) goto label_0x302b34;
    goto label_0x302c1c;

label_0x302bf8: ;
    goto label_0x302c2c;

label_0x302c18: ;
    if ((*stack_chk_guard) != 0x88be89) goto label_0x302c40;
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
    r1 = [NSThread isMainThread];
    if (!r1) goto label_0x302c70;
    return (arg0[0x10])(arg0, arg1, arg2, arg3);
    goto label_0x302c74;
    r2 = DY_SDK_CALL(dispatch_async, dispatch_main_q, arg0, arg2, arg3);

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
    r1 = DY_SDK_CALL(CACurrentMediaTime, arg0, arg1, arg2, arg3);
    if ((d0 - d1) <= 0.45) goto label_0x302cb4;
    return r1;

label_0x302cb4: ;
    *(v8 + 0x938) = d0;
    r2 = hook_or_fn_0x192894(@"liveTools", ((0x88be72 != 0) ? @"直播身份尚未确认，互动操作已暂停" : @"当前为游客身份，暂不支持此操作"), 0, 0);
    r3 = [[UIImpactFeedbackGenerator alloc] initWithStyle:0];
    r4 = [(id)r3 prepare];
    r5 = [(id)r3 impactOccurred];
    return r3;
}

// [0x302d00..0x302ecc] // Refs: UIApplication
DYVal hook_or_fn_0x302d00(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12, r13, r14, r15, r16;
    DYVal r17, r18, r19, r20, r21, r22, r23, r24, r25, r26, r27, r28;
    DYVal v3, v30;
    double d0 = 0.0, d9 = 0.0;
    r1 = DY_SDK_CALL(objc_getAssociatedObject, arg0, 0x88be88, v30, arg3);
    r2 = [(id)arg0 viewIfLoaded];
    r3 = [(id)r2 window];
    r4 = [(id)r1 active];
    if (!r4) goto label_0x302dcc;
    r5 = [(id)arg1 length];
    if (!r5) goto label_0x302dcc;
    r6 = [(id)r1 roomID];
    r7 = [(id)r6 isEqualToString:arg1];
    if (!(r7 & 1)) goto label_0x302dc8;
    r8 = hook_or_fn_0x2f7764(arg0, 0x88be88, arg1, arg3);
    r9 = [(id)arg1 isEqualToString:r8];
    if (!r9) goto label_0x302dc4;
    if (!r3) goto label_0x302dc4;
    r10 = [(id)r3 isHidden];
    if ((r10 & 1)) goto label_0x302dc4;
    r11 = [(id)r2 bounds];
    r12 = DY_SDK_CALL(CGRectIsEmpty, r11, 0x88be88, r8, arg3);
    if ((r12 & 1)) goto label_0x302dc4;
    r13 = [(id)arg0 isBeingDismissed];
    if ((r13 & 1)) goto label_0x302dc4;
    r14 = [(id)arg0 isMovingFromParentViewController];
    if (!(r14 & 1)) goto label_0x302df0;

label_0x302dcc: ;
    return 0;
    r15 = UIApplication.sharedApplication;
    r16 = [(id)r15 applicationState];
    if (r16) goto label_0x302dcc;
    if (!r2) goto label_0x302e58;
    r17 = [(id)r2 isHidden];
    if ((r17 & 1)) goto label_0x302dc8;
    r18 = [(id)r2 alpha];
    if (d0 > 0.05) goto label_0x302dc8;
    r19 = [(id)r2 superview];
    if (r19) goto label_0x302e28;
    r20 = [(id)r2 bounds];
    r21 = [(id)r2 convertRect:r3 toView:v3];
    r22 = [(id)r3 bounds];
    r23 = DY_SDK_CALL(CGRectIntersection, r22, r3);
    r24 = DY_SDK_CALL(CGRectIsNull, r23, r3);
    if ((r24 & 1)) goto label_0x302dcc;
    r25 = [(id)r3 bounds];
    r26 = [(id)r2 bounds];
    if (d9 < (d0 * 0.85)) goto label_0x302dcc;
    r27 = [(id)r3 bounds];
    r28 = [(id)r2 bounds];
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
    r1 = [(id)*(arg0 + 0x20) generation];
    if (r1 != arg0[0x28]) goto label_0x302ef8;
    r2 = [(id)*(arg0 + 0x20) sendScheduledText];

label_0x302ef8: ;
    return *(arg0 + 0x20);
}

// [0x302f04..0x302f78]
DYVal hook_or_fn_0x302f04(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6;
    r1 = [(id)*(arg0 + 0x28) active];
    if (!r1) goto label_0x302f68;
    r2 = [arg0[0x20] UTF8String];
    r3 = [(id)*(arg0 + 0x28) roomID];
    r4 = [(id)r3 UTF8String];
    r5 = hook_or_fn_0x3027c4(r2, r4, arg2, arg3);
    if (!r5) goto label_0x302f68;
    r6 = [(id)*(arg0 + 0x28) startScheduleWithText:arg1 interval:arg3];
    return arg1;

label_0x302f68: ;
    return (DYVal)DYVal();
}

// [0x302f78..0x302fa0]
DYVal hook_or_fn_0x302f78(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1;
    if (!*(arg0 + 0x20)) goto label_0x302f94;
    r1 = [(id)*(arg0 + 0x20) stopSchedule];

label_0x302f94: ;
    return *(arg0 + 0x20);
}

// [0x302fa0..0x302fc4]
DYVal hook_or_fn_0x302fa0(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1;
    r1 = [(id)*(arg0 + 0x20) setEditorPending:0];
    return *(arg0 + 0x20);
}

// [0x302fc4..0x303070]
DYVal hook_or_fn_0x302fc4(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6;
    if (!*(arg0 + 0x28)) goto label_0x303054;
    r1 = [(id)*(arg0 + 0x28) roomID];
    r2 = [arg0[0x20] isEqualToString:r1];
    if (!r2) goto label_0x303050;
    r3 = [(id)*(arg0 + 0x28) owner];
    r4 = hook_or_fn_0x302d00(r3, arg0[0x20], r1, arg3);
    if (!r4) goto label_0x30304c;
    r5 = hook_or_fn_0x2dad14(arg0[0x20], arg0[0x20], r1, arg3);
    if (!r5) goto label_0x30304c;
    if ((arg0 & 1)) goto label_0x303054;
    goto label_0x303060;
    r6 = [(id)*(arg0 + 0x28) setGuestNoticePending:0];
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
    r1 = [(id)*(arg0 + 0x28) setGuestNoticeRoomID:arg0[0x20]];
    r2 = [(id)*(arg0 + 0x28) setGuestNoticePending:0];
    return *(arg0 + 0x28);
}

// [0x3030a8..0x3030c8]
DYVal hook_or_fn_0x3030a8(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1;
    r1 = [(id)*(arg0 + 0x20) refresh];
    return *(arg0 + 0x20);
}

// [0x3030c8..0x3031b0] // Refs: NSThread
DYVal hook_or_fn_0x3030c8(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10;
    DYVal local_0x0, local_0x48;
    DYVal stack_chk_guard, v8;
    r1 = [NSThread isMainThread];
    if (!r1) goto label_0x303184;
    r2 = [(id)arg0 length];
    if (!r2) goto label_0x303184;
    r3 = [(id)g_data_0x88e948 allObjects];
    r4 = [(id)r3 countByEnumeratingWithState:&local_0x0 objects:&local_0x48 count:16];
    if (!r4) goto label_0x303190;

label_0x303114: ;
    if ((*v8) == g_data_0x88e000) goto label_0x303124;
    r5 = DY_SDK_CALL(objc_enumerationMutation, r3);
    r6 = [(*v8)[0] roomID];
    r7 = [(id)r6 isEqual:arg0];
    if (!(r7 & 1)) goto label_0x303168;
    r8 = [(*v8)[0] owner];
    r9 = hook_or_fn_0x302d00(r8, arg0, arg0);
    if ((r9 & 1)) goto label_0x30318c;
    goto label_0x30316c;
    if ((0 + 1) < r4) goto label_0x303118;
    r10 = [(id)r3 countByEnumeratingWithState:&local_0x0 objects:&local_0x48 count:16];
    if (r10) goto label_0x303114;
    goto label_0x303190;

label_0x303184: ;
    goto label_0x303194;

label_0x30318c: ;
    if ((*stack_chk_guard) != v8) goto label_0x3031ac;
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
    r5 = [(id)r4 length];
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
    r1 = [NSString stringWithFormat:@"%@.%@"];
    if (!v4) goto label_0x30330c;
    if (!v5) goto label_0x30330c;
    if ((*v5)) goto label_0x30330c;
    r2 = [(id)g_data_0x88e940 containsObject:r1];
    if ((r2 & 1)) goto label_0x30330c;
    r3 = DY_SDK_CALL(NSSelectorFromString, arg1, arg1, r1, arg3);
    r4 = hook_or_fn_0x302a20(DY_SDK_CALL(NSClassFromString, arg0), r3, arg2, arg3);
    if (!r4) goto label_0x30330c;
    r5 = hook_or_fn_0x190c48(DY_SDK_CALL(NSClassFromString, arg0), r3, v4, v5);
    if (!r5) goto label_0x3032e8;
    r6 = [(id)g_data_0x88e940 addObject:r1];

label_0x3032e8: ;
    r7 = [@"直播间工具 / " stringByAppendingString:r1];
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
    r5 = [(id)r4 length];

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
    r1 = [super init];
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
    r1 = [self roomRefreshTimer];
    r2 = [(id)r1 invalidate];
    r3 = [self stopSchedule];
    r4 = [self gesture];
    r5 = [(id)r4 view];
    r6 = [self gesture];
    r7 = [(id)r5 removeGestureRecognizer:r6];
    r8 = [self entryButton];
    r9 = [(id)r8 removeFromSuperview];
    r10 = [super dealloc];
    return;
}

// [0x2ff04c..0x2ff284]
- (void)activate {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12, r13, r14, r15, r16;
    DYVal r17, r18, r19, r20, r21, r22, r23, r24, r25, r26, r27, r28, r29, r30, r31;
    DYVal local_0x0, local_0x28;
    DYVal v4;
    r1 = [self setActive:1];
    r2 = [self roomRefreshTimer];
    if (r2) goto label_0x2ff118;
    *&local_0x28 = /* weak */ self;
    r3 = [NSTimer timerWithTimeInterval:1 repeats:&local_0x0 block:v4];
    r4 = [self setRoomRefreshTimer:r3];
    r5 = [NSRunLoop mainRunLoop];
    r6 = [self roomRefreshTimer];
    r7 = [(id)r5 addTimer:r6 forMode:(*NSRunLoopCommonModes)];

label_0x2ff118: ;
    r8 = [self accountID];
    r9 = [(id)r8 length];
    if (r9) goto label_0x2ff14c;
    r10 = hook_or_fn_0x191df0(r8);
    r11 = [self setAccountID:r10];

label_0x2ff14c: ;
    r12 = [self roomID];
    r13 = [(id)r12 length];
    if (r13) goto label_0x2ff198;
    r14 = [self owner];
    r15 = hook_or_fn_0x2f7764(r14);
    r16 = [self setRoomID:r15];

label_0x2ff198: ;
    r17 = [self preservedIdentityRoomID];
    r18 = [(id)r17 length];
    if (!r18) goto label_0x2ff228;
    r19 = [self roomID];
    r20 = [(id)r19 length];
    if (!r20) goto label_0x2ff224;
    r21 = [self preservedIdentityRoomID];
    r22 = [self roomID];
    r23 = [(id)r21 isEqualToString:r22];
    if ((r23 & 1)) goto label_0x2ff22c;
    r24 = [self owner];
    r25 = hook_or_fn_0x2dbaac(r24, r22);
    goto label_0x2ff260;

label_0x2ff22c: ;
    r26 = [self preservedIdentityRoomID];
    r27 = [self roomID];
    r28 = [(id)r26 isEqualToString:r27];
    if (!r28) goto label_0x2ff268;
    r29 = [self setPreservedIdentityRoomID:0];
    r30 = [self refresh];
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
    r2 = [self owner];
    r3 = hook_or_fn_0x2f7764(r2);
    r4 = [self preservedIdentityRoomID];
    r5 = [(id)r4 length];
    if (!r5) goto label_0x2ff348;
    r6 = [(id)r3 length];
    if (!r6) goto label_0x2ff348;
    r7 = [self preservedIdentityRoomID];
    r8 = [(id)r7 isEqualToString:r3];
    if ((r8 & 1)) goto label_0x2ff34c;
    r9 = [self owner];
    r10 = hook_or_fn_0x2dbaac(r9, r3);
    goto label_0x2ff368;

label_0x2ff34c: ;
    r11 = [self preservedIdentityRoomID];
    r12 = [(id)r11 isEqualToString:r3];
    if (!r12) goto label_0x2ff370;
    r13 = [self setPreservedIdentityRoomID:0];
    r14 = [(id)r3 length];
    if (!r14) goto label_0x2ff3c0;
    r15 = [self roomID];
    r16 = [(id)r15 length];
    if (!r16) goto label_0x2ff3bc;
    r17 = [self roomID];
    r18 = [(id)r3 isEqualToString:r17];
    if ((r18 & 1)) goto label_0x2ff3c0;
    r19 = [self deactivate];
    goto label_0x2ff3c0;
    r20 = [(id)r3 length];
    if (!r20) goto label_0x2ff3d0;
    r21 = [self setRoomID:r3];

label_0x2ff3d0: ;
    r22 = hook_or_fn_0x191df0();
    r23 = [self setAccountID:r22];
    r24 = [self activate];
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
    r1 = [self active];
    if ((r1 & 1)) goto label_0x2ff434;
    r2 = [self roomID];
    r3 = [(id)r2 length];
    if (!r3) goto label_0x2ff6a8;

label_0x2ff434: ;
    r4 = [self roomID];
    r5 = [self setEditorPending:0];
    r6 = [self setGestureArmed:0];
    r7 = [self setActive:0];
    r8 = [self roomRefreshTimer];
    r9 = [(id)r8 invalidate];
    r10 = [self setRoomRefreshTimer:0];
    r11 = [self setGuestNoticePending:0];
    r12 = hook_or_fn_0x302aec(r11, 0);
    r13 = [self preserveIdentityOnDeactivate];
    if (!r13) goto label_0x2ff4f8;
    r14 = [(id)r4 length];
    if (!r14) goto label_0x2ff4a8;
    r15 = [self setPreservedIdentityRoomID:r4];

label_0x2ff4a8: ;
    r16 = [self owner];
    r17 = DY_SDK_CALL(objc_getAssociatedObject, r16, 0x88be77);
    r18 = [(id)r17 button];
    r19 = [(id)r18 removeFromSuperview];
    if (!r17) goto label_0x2ff4ec;
    r20 = hook_or_fn_0x2daad8(r18, 0x88be77);
    goto label_0x2ff51c;

label_0x2ff4f8: ;
    r21 = [self owner];
    r22 = hook_or_fn_0x2dbaac(r21);
    r23 = [self setPreservedIdentityRoomID:0];
    r24 = [self setPreserveIdentityOnDeactivate:0];
    r25 = [self stopSchedule];
    r26 = [self owner];
    r27 = hook_or_fn_0x25fb1c(r26, 0);
    r28 = [self owner];
    r29 = hook_or_fn_0x2796fc(r28, 0);
    r30 = [self owner];
    r31 = hook_or_fn_0x346800(r30, 0);
    r32 = [self owner];
    r33 = hook_or_fn_0x2e36e8(r32, 0);
    r34 = [self gesture];
    r35 = [(id)r34 view];
    r36 = [self gesture];
    r37 = [(id)r35 removeGestureRecognizer:r36];
    r38 = [self setGesture:0];
    r39 = [self entryButton];
    r40 = [(id)r39 removeFromSuperview];
    r41 = [self setEntryButton:0];
    r42 = [self setRoomID:0];
    r43 = [self setGuestNoticeRoomID:0];
    r44 = [self setAccountID:0];
    r45 = [self editor];
    r46 = [(id)r45 setStartAction:0];
    r47 = [self editor];
    r48 = [(id)r47 setStopAction:0];
    r49 = [self editor];
    r50 = [(id)r49 presentingViewController];
    if (!r50) goto label_0x2ff69c;
    r51 = [self editor];
    r52 = [(id)r51 dismissViewControllerAnimated:0 completion:0];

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
    r1 = [self owner];
    r2 = hook_or_fn_0x2eb0d4(r1);
    r3 = [self setPreserveIdentityOnDeactivate:0];
    r4 = [self deactivate];
    r5 = [self owner];
    r6 = hook_or_fn_0x2dbaac(r5, 0);
    [self setPreservedIdentityRoomID:0];
    return;
}

// [0x2ff710..0x2ff750]
- (void)closeRoomKeepingIdentity {
    DYVal r1, r2, r3;
    r1 = [self owner];
    r2 = hook_or_fn_0x2eb0d4(r1);
    r3 = [self setPreserveIdentityOnDeactivate:1];
    [self deactivate];
    return;
}

// [0x2ff750..0x2ff8a4]
- (void)temporarilyDisappear {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12, r13, r14, r15, r16;
    DYVal r17, r18;
    DYVal v8;
    r1 = [self active];
    if (!r1) goto label_0x2ff89c;
    r2 = [self owner];
    r3 = [(id)r2 isBeingDismissed];
    if ((r3 & 1)) goto label_0x2ff7a4;
    r4 = [self owner];
    r5 = [(id)r4 isMovingFromParentViewController];
    if (!(r5 & 1)) goto label_0x2ff874;

label_0x2ff7a8: ;
    r6 = [self editorPending];
    r7 = [self editor];
    r8 = [(id)r7 presentingViewController];
    r9 = [self owner];
    r10 = [(id)r9 isBeingDismissed];
    if (!r10) goto label_0x2ff834;
    r11 = [self stopSchedule];
    r12 = [self owner];
    r13 = hook_or_fn_0x2dbb6c(r12);
    r14 = [self setPreserveIdentityOnDeactivate:1];
    [self deactivate];
    return;

label_0x2ff834: ;
    r15 = [self owner];
    r16 = [(id)r15 isMovingFromParentViewController];
    if ((v8 & 1)) goto label_0x2ff7f4;
    if (r16) goto label_0x2ff7f4;
    goto label_0x2ff89c;

label_0x2ff874: ;
    r17 = [self owner];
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
    r1 = [self lastRoomSize];
    r2 = [self owner];
    r3 = [(id)r2 viewIfLoaded];
    r4 = [(id)r3 bounds];
    if (d8 == d2) goto label_0x2ff8fc;
    goto label_0x2ff924;

label_0x2ff8fc: ;
    r5 = DY_SDK_CALL(CACurrentMediaTime);
    r6 = [self lastRoomRefresh];
    if ((d8 - d0) >= 0.25) goto label_0x2ff924;
    return;

label_0x2ff924: ;
    [self refresh];
    return;
}

// [0x2ff93c..0x2ff9f4]
- (void)refresh {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12, r13, r14, r15;
    r1 = [self refreshingRoom];
    if ((r1 & 1)) goto label_0x2ff9bc;
    r2 = [self setRefreshingRoom:1];
    r3 = DY_SDK_CALL(CACurrentMediaTime, r2, 1);
    r4 = [self setLastRoomRefresh:1];
    r5 = [self owner];
    r6 = [(id)r5 viewIfLoaded];
    r7 = [(id)r6 bounds];
    r8 = [self setLastRoomSize:1];
    r9 = [self refreshRoom];
    r10 = [self setRefreshingRoom:0];
    if (0) goto label_0x2ff9c4;

label_0x2ff9bc: ;
    return;

label_0x2ff9c4: ;
    r11 = DY_SDK_CALL(objc_exception_rethrow);
    goto label_0x2ff9dc;
    if (!0) goto label_0x2ff9e0;

label_0x2ff9dc: ;
    r12 = DY_SDK_CALL(objc_end_catch);
    r13 = __Unwind_Resume(r11);
    r14 = DY_SDK_CALL(objc_terminate, r13);
    r15 = DY_SDK_CALL(objc_begin_catch, r14);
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
    r1 = [self active];
    if (!r1) goto label_0x2ffb14;
    r2 = [self owner];
    r3 = hook_or_fn_0x2f7764(r2, v30);
    r4 = [(id)r3 length];
    if (!r4) goto label_0x2ffb10;
    r5 = [self roomID];
    r6 = [(id)r3 isEqualToString:r5];
    if ((r6 & 1)) goto label_0x2ffb10;
    r7 = [self roomID];
    r8 = [(id)r7 length];
    if (!r8) goto label_0x2ffaac;
    r9 = [self deactivate];
    r10 = [self activate];
    if ((*stack_chk_guard) != (*stack_chk_guard)) goto label_0x3014a8;
    return;

label_0x2ffaac: ;
    r11 = [(id)v0 preservedIdentityRoomID];
    r12 = [(id)r11 length];
    if (!r12) goto label_0x2ffb08;
    r13 = [self preservedIdentityRoomID];
    r14 = [(id)r13 isEqualToString:r3];
    if ((r14 & 1)) goto label_0x2ffb00;
    r15 = [self owner];
    r16 = hook_or_fn_0x2dbaac(r15, r3);
    r17 = [self setPreservedIdentityRoomID:0];
    r18 = [self setRoomID:r3];

label_0x2ffb14: ;
    r19 = hook_or_fn_0x302aec();
    r20 = [self active];
    if (!r20) goto label_0x2ffee8;
    r21 = [self roomID];
    r22 = [(id)r21 length];
    if (!r22) goto label_0x2ffee8;
    r23 = [self owner];
    r24 = [self roomID];
    r25 = [(id)r23 viewIfLoaded];
    if (!r25) goto label_0x2ffed4;
    r26 = [(id)r24 length];
    if (!r26) goto label_0x2ffed4;
    r27 = DY_SDK_CALL(objc_getAssociatedObject, r23, 0x88be7d);
    if (!r27) goto label_0x2ffc34;
    r28 = [(id)r27 roomID];
    r29 = [(id)r28 isEqualToString:r24];
    if (!(r29 & 1)) goto label_0x2ffc24;
    r30 = [(id)r27 root];
    if (r30 != r25) goto label_0x2ffc28;
    r31 = [(id)r27 bounds];
    r32 = [(id)r25 bounds];
    r33 = DY_SDK_CALL(CGRectEqualToRect, r32, 0x88be7d, r24);
    if (!r33) goto label_0x2ffcfc;
    r34 = [(id)r27 insets];
    r35 = [(id)r25 safeAreaInsets];
    if (d9 != d1) goto label_0x2ffcfc;
    goto label_0x2ffd40;

label_0x2ffc28: ;
    r36 = hook_or_fn_0x2e36e8(r23);

label_0x2ffc34: ;
    r37 = [DY778OverlaySession new];
    r38 = [(id)r37 setHost:r23];
    r39 = [(id)r37 setRoot:r25];
    r40 = [(id)r37 setRoomID:r24];
    r41 = [[DY778OverlayDoubleTap alloc] initWithTarget:r37 action:@selector(toggle:)];
    r42 = [(id)r37 setGesture:r41];
    r43 = [(id)r37 gesture];
    r44 = [(id)r43 setDelegate:r37];
    r45 = [(id)r37 gesture];
    r46 = [(id)r45 setAccessibilityLabel:@"双指双击显隐浮窗"];
    r47 = [(id)r37 gesture];
    r48 = [(id)r25 addGestureRecognizer:r47];
    r49 = DY_SDK_CALL(objc_setAssociatedObject, r23, 0x88be7d, r37, 1);
    r50 = DY_SDK_CALL(objc_setAssociatedObject, r25, 0x88be7d, r37, 1);
    r51 = [(id)r25 bounds];
    r52 = [(id)r37 setBounds:r37];
    r53 = [(id)r25 safeAreaInsets];
    r54 = [(id)r37 setInsets:r37];
    r55 = NSNotificationCenter.defaultCenter;
    r56 = [(id)r55 postNotificationName:@"DY778LiveOverlaysVisibilityDidChange" object:r25];
    r57 = [(id)r23 viewIfLoaded];
    if (!r57) goto label_0x2ffec0;
    r58 = [(id)r24 length];
    if (!r58) goto label_0x2ffec0;
    if (g_data_0x88e6d0 != -1) goto label_0x301468;
    r59 = DY_SDK_CALL(objc_getAssociatedObject, r57, 0x88be70, @"DY778LiveOverlaysVisibilityDidChange", r25);
    if (r59) goto label_0x2ffdbc;
    r60 = [DY778LiveEntryCollection new];
    r61 = [(id)r60 setRoot:r57];
    r62 = DY_SDK_CALL(objc_setAssociatedObject, r57, 0x88be70, r60, 1);
    r63 = [(id)g_data_0x88e6d8 addObject:r60];

label_0x2ffdbc: ;
    r64 = [(id)r60 roomID];
    r65 = [(id)r64 length];
    if (!r65) goto label_0x2ffe98;
    r66 = [(id)r60 roomID];
    r67 = [(id)r66 isEqualToString:r24];
    if ((r67 & 1)) goto label_0x2ffe9c;
    r68 = [(id)r60 close];
    r69 = [(id)r60 setClockRecord:0];
    r70 = [(id)r57 subviews];
    r71 = [(id)r70 countByEnumeratingWithState:&local_0xe0 objects:(v29 - 0x100) count:16];
    if (!r71) goto label_0x2ffe8c;

label_0x2ffe40: ;
    if ((*v8) == (*v8)) goto label_0x2ffe50;
    r72 = DY_SDK_CALL(objc_enumerationMutation, r70);

label_0x2ffe50: ;
    r73 = DY_SDK_CALL(objc_getAssociatedObject, v8[0], 0x88be6f);
    if (!r73) goto label_0x2ffe74;
    r74 = [v8[0] setHidden:1];
    if ((0 + 1) < r71) goto label_0x2ffe44;
    r75 = [(id)r70 countByEnumeratingWithState:&local_0xe0 objects:(v29 - 0x100) count:16];
    if (r75) goto label_0x2ffe40;
    goto label_0x2ffe9c;

label_0x2ffe9c: ;
    r76 = [(id)r60 setHost:r23];
    r77 = [(id)r60 setRoomID:r24];
    r78 = [(id)r60 queueRefresh];

label_0x2ffee8: ;
    r79 = [self owner];
    r80 = [self active];
    if (!r80) goto label_0x2fff20;
    r81 = [self roomID];
    goto label_0x2fff24;

label_0x2fff20: ;
    r82 = hook_or_fn_0x278904(r79, 0);
    if (!r80) goto label_0x2fff34;
    r83 = [self owner];
    r84 = [self active];
    if (!r84) goto label_0x2fff70;
    r85 = [self roomID];
    goto label_0x2fff74;

label_0x2fff70: ;
    r86 = hook_or_fn_0x346648(r83, 0);
    if (!r84) goto label_0x2fff84;
    r87 = [self active];
    if (!r87) goto label_0x300348;
    r88 = [self owner];
    r89 = [self roomID];
    r90 = [(id)r88 viewIfLoaded];
    r91 = [(id)r90 window];
    r92 = [(id)r89 length];
    if (!r92) goto label_0x30032c;
    if (!r91) goto label_0x30032c;
    r93 = hook_or_fn_0x21e224(r90, 0x88be3c);
    if ((r93 & 1)) goto label_0x30032c;
    r94 = hook_or_fn_0x190cc4(@"redEnvelope.closeMiss", 0x88be3c);
    r95 = hook_or_fn_0x190cc4(@"lucky.closeMiss", 0x88be3c);
    r96 = hook_or_fn_0x190cc4(@"superLucky.closeMiss", 0x88be3c);
    if (!((r96 != 0) ? 4 : 0)) goto label_0x30032c;
    r97 = hook_or_fn_0x302d00(r88, r89);
    if (!r97) goto label_0x30032c;
    r98 = hook_or_fn_0x21e27c(r90, 0x88be3c);
    r99 = [(id)r91 windowScene];
    if (!r99) goto label_0x3000a4;
    r100 = [(id)r91 windowScene];
    goto label_0x3000b8;

label_0x3000a4: ;
    r101 = UIApplication.sharedApplication;

label_0x3000b8: ;
    r102 = [(id)v0 windows];
    r103 = [(id)r102 reverseObjectEnumerator];
    r104 = [(id)r103 countByEnumeratingWithState:&local_0x160 objects:(v29 - 0x100) count:16];
    if (!r104) goto label_0x3001c0;

label_0x300104: ;

label_0x300108: ;
    if ((*v8) == (*v8)) goto label_0x300118;
    r105 = DY_SDK_CALL(objc_enumerationMutation, r103);

label_0x300118: ;
    if (v8[0] == r91) goto label_0x3001a4;
    r106 = [v8[0] windowLevel];
    r107 = [(id)r91 windowLevel];
    if (d8 > d0) goto label_0x3001a4;
    r108 = [v8[0] isUserInteractionEnabled];
    if (!r108) goto label_0x3001a4;
    r109 = hook_or_fn_0x21e2cc(v8[0]);
    if (!r109) goto label_0x3001a4;
    r110 = [v8[0] class];
    r111 = DY_SDK_CALL(NSStringFromClass, r110);
    r112 = [(id)r111 hasPrefix:@"DY778"];
    if ((r112 & 1)) goto label_0x3001a0;
    r113 = [(id)r111 hasPrefix:@"UIText"];
    if ((r113 & 1)) goto label_0x3001a0;
    r114 = [(id)r111 containsString:@"Keyboard"];
    if ((r114 & 1)) goto label_0x3001a0;
    r115 = hook_or_fn_0x21e384(v8[0], r89, ((r96 != 0) ? 4 : 0), 0);
    if ((r115 & 1)) goto label_0x300320;
    if ((0 + 1) < r104) goto label_0x300108;
    r116 = [(id)r103 countByEnumeratingWithState:&local_0x160 objects:(v29 - 0x100) count:16];
    if (r116) goto label_0x300104;
    r117 = [(id)r88 presentedViewController];
    if (r117) goto label_0x300224;
    r118 = [(id)r91 rootViewController];
    r119 = [(id)r118 presentedViewController];
    if (r119) goto label_0x300224;
    goto label_0x300288;

label_0x30020c: ;
    r120 = [(id)r119 presentedViewController];

label_0x300224: ;
    r121 = [(id)r120 presentedViewController];
    if (r121) goto label_0x30020c;
    r122 = [(id)r120 isBeingDismissed];
    if ((r122 & 1)) goto label_0x300288;
    r123 = [(id)r120 class];
    r124 = DY_SDK_CALL(NSStringFromClass, r123);
    r125 = [(id)r124 hasPrefix:@"DY778"];
    if ((r125 & 1)) goto label_0x300284;
    r126 = [(id)r120 viewIfLoaded];
    r127 = [(id)r90 isDescendantOfView:r126];
    if (!(r127 & 1)) goto label_0x3011c0;
    r128 = hook_or_fn_0x21e384(r90, r89, ((r96 != 0) ? 4 : 0), 0);
    if ((r128 & 1)) goto label_0x300324;
    r129 = [(id)r91 subviews];
    r130 = [(id)r129 reverseObjectEnumerator];
    r131 = [(id)r130 countByEnumeratingWithState:&local_0xa0 objects:&local_0xe0 count:16];
    if (!r131) goto label_0x300320;

label_0x3002d0: ;
    if ((*v8) == (*v8)) goto label_0x3002e0;
    r132 = DY_SDK_CALL(objc_enumerationMutation, r130);

label_0x3002e0: ;
    r133 = [(id)r90 isDescendantOfView:v8[0]];
    if ((((v8[0] != r90) ? r133 : (0 + 1)) & 1)) goto label_0x300308;
    r134 = hook_or_fn_0x21e384(v8[0], r89, ((r96 != 0) ? 4 : 0), 0);
    if ((r134 & 1)) goto label_0x300320;
    if ((0 + 1) < r131) goto label_0x3002d4;
    r135 = [(id)r130 countByEnumeratingWithState:&local_0xa0 objects:&local_0xe0 count:16];
    if (r135) goto label_0x3002d0;
    r136 = [self active];
    if (!r136) goto label_0x300820;
    r137 = [self roomID];
    r138 = [(id)r137 length];
    if (!r138) goto label_0x300820;
    r139 = [self owner];
    r140 = [self roomID];
    if (!r139) goto label_0x300808;
    r141 = [(id)r140 length];
    if (!r141) goto label_0x300808;
    r142 = DY_SDK_CALL(objc_getAssociatedObject, r139, 0x88be77, &local_0xa0, &local_0xe0);
    if (!r142) goto label_0x300434;
    r143 = [(id)r142 roomID];
    r144 = [(id)r143 isEqualToString:r140];
    if ((r144 & 1)) goto label_0x3007a4;
    r145 = hook_or_fn_0x2da848(r143, 0x88be77, r140, &local_0xe0);
    r146 = [(id)r142 roomID];
    r147 = [(id)r142 identityToken];
    r148 = [(id)r145 clearRoomGuest:r146 token:r147];
    r149 = [(id)r142 invalidate];

label_0x300434: ;
    r150 = [DY778IdentityState new];
    r151 = [(id)r150 setOwner:r139];
    r152 = [(id)r150 setRoomID:r140];
    r153 = [NSObject new];
    r154 = [(id)r150 setIdentityToken:r153];
    r155 = DY_SDK_CALL(objc_setAssociatedObject, r139, 0x88be77, r150, 1);
    r156 = [(id)g_data_0x88e800 addObject:r150];
    r157 = hook_or_fn_0x2f751c(r139, @"enterProcess", r150, 1);
    r158 = hook_or_fn_0x2f751c(r139, @"messageActionCreator", r150, 1);
    r159 = hook_or_fn_0x2f751c(r157, @"roomGuarder", r150, 1);
    if (r158) goto label_0x3004ec;
    r160 = [NSNull null];

label_0x3004ec: ;
    if (r157) goto label_0x30050c;
    r161 = [NSNull null];

label_0x30050c: ;
    if (r159) goto label_0x30053c;
    r162 = [NSNull null];

label_0x30053c: ;
    r163 = hook_or_fn_0x2f751c(@"audiencePing");
    if (r163) goto label_0x300570;
    r164 = [NSNull null];

label_0x300570: ;
    r165 = hook_or_fn_0x2f751c(r158, @"imClient");
    if (r165) goto label_0x3005a8;
    r166 = [NSNull null];

label_0x3005a8: ;
    r167 = [NSArray arrayWithObjects:&local_0x160 count:5];
    if (!(r165 == 0)) goto label_0x3005dc;

label_0x3005dc: ;
    if (!(r163 == 0)) goto label_0x3005f0;

label_0x3005f0: ;
    if (!(r159 == 0)) goto label_0x300604;

label_0x300604: ;
    if (v8) goto label_0x300610;

label_0x300610: ;
    if (r158) goto label_0x30061c;
    r168 = [(id)r167 countByEnumeratingWithState:&local_0xe0 objects:(v29 - 0x100) count:16];
    if (!r168) goto label_0x30076c;

label_0x300640: ;

label_0x300644: ;
    if ((*v8) == (*r158)) goto label_0x300654;
    r169 = DY_SDK_CALL(objc_enumerationMutation, r167);

label_0x300654: ;
    r170 = [NSNull null];
    if (((v8[0] == r170) & 1)) goto label_0x300710;
    r171 = DY_SDK_CALL(objc_getAssociatedObject, v8[0], 0x88be74);
    if (!r171) goto label_0x3006c4;
    r172 = [(id)r150 identityToken];
    if (((r171 == r172) & 1)) goto label_0x3006e4;
    r173 = DY_SDK_CALL(objc_setAssociatedObject, v8[0], 0x88be73, 0, 1);
    goto label_0x3006e4;

label_0x3006c4: ;
    r174 = DY_SDK_CALL(objc_getAssociatedObject, v8[0], 0x88be73);
    r175 = [(id)r174 boolValue];

label_0x3006e4: ;
    r176 = [(id)r150 identityToken];
    r177 = DY_SDK_CALL(objc_setAssociatedObject, v8[0], 0x88be74, r176, 1);
    r178 = hook_or_fn_0x2dae1c(v8[0], r140, r176, 1);
    if ((0 + 1) < r168) goto label_0x300644;
    r179 = [(id)r167 countByEnumeratingWithState:&local_0xe0 objects:(v29 - 0x100) count:16];
    if (r179) goto label_0x300640;
    r180 = hook_or_fn_0x2dae1c(r139, r140, &local_0xe0, (v29 - 0x100));
    r181 = hook_or_fn_0x2f751c(r158, @"imClient", &local_0xe0, (v29 - 0x100));
    r182 = hook_or_fn_0x2dae1c(r181, r140, &local_0xe0, (v29 - 0x100));
    if (!(0 & 1)) goto label_0x300798;
    r183 = [(id)r150 fail:@"游客连接需要验证，已暂停自动请求。请更新游客会话后重新进入"];
    goto label_0x300798;
    r184 = hook_or_fn_0x2dae1c(r139, r140, @"游客连接需要验证，已暂停自动请求。请更新游客会话后重新进入", (v29 - 0x100));
    r185 = hook_or_fn_0x2f751c(r158, @"imClient", @"游客连接需要验证，已暂停自动请求。请更新游客会话后重新进入", (v29 - 0x100));
    r186 = hook_or_fn_0x2dae1c(r185, r140, @"游客连接需要验证，已暂停自动请求。请更新游客会话后重新进入", (v29 - 0x100));

label_0x3007a4: ;
    r187 = [(id)r150 isCurrent];
    if (!r187) goto label_0x3007f8;
    r188 = hook_or_fn_0x2da848(r187);
    r189 = [(id)r150 identityToken];
    r190 = hook_or_fn_0x2dacc4(r189);
    r191 = [(id)r188 bindRoomID:r140 token:r189 defaultGuest:r190];
    r192 = [(id)r150 refresh];
    r193 = hook_or_fn_0x2daad8(r192, r140, r189);

label_0x300808: ;

label_0x300820: ;
    r194 = [self owner];
    r195 = [self active];
    if (!r195) goto label_0x300858;
    r196 = [self roomID];
    goto label_0x30085c;

label_0x300858: ;
    r197 = [NSThread isMainThread];
    if (!r194) goto label_0x300924;
    if (!r197) goto label_0x300924;
    r198 = hook_or_fn_0x25f9f8(r197);
    if (!r198) goto label_0x30091c;
    r199 = [0 length];
    if (!r199) goto label_0x30091c;
    if (!g_data_0x88e568) goto label_0x30089c;
    r200 = [(id)g_data_0x88e568 current];
    if ((r200 & 1)) goto label_0x30089c;
    r201 = [(id)g_data_0x88e568 cancel];

label_0x30089c: ;
    r202 = [(id)r194 viewIfLoaded];
    r203 = [(id)r202 window];
    if (!r203) goto label_0x300914;
    r204 = UIApplication.sharedApplication;
    r205 = [(id)r204 applicationState];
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
    r212 = [self setGuestNoticeRoomID:0];

label_0x30095c: ;
    r213 = [self roomID];
    r214 = hook_or_fn_0x2dad14(r213);
    if (!r214) goto label_0x3009d8;
    if ((v8 & 1)) goto label_0x3009d8;
    r215 = [self owner];
    r216 = [self roomID];
    r217 = hook_or_fn_0x302d00(r215, r216);
    if (!r217) goto label_0x3009d0;
    r218 = [self roomID];
    r219 = hook_or_fn_0x2db9dc(r218, r216);
    if (!r219) goto label_0x3009cc;
    r220 = [self guestNoticePending];
    if (!(r220 & 1)) goto label_0x300b98;

label_0x3009dc: ;
    r221 = hook_or_fn_0x2dba94();
    if ((r221 & 1)) goto label_0x300a7c;
    r222 = [self active];
    if (!r222) goto label_0x300a7c;
    r223 = hook_or_fn_0x190cc4(@"liveTools.scheduler");
    if (!(r223 & 1)) goto label_0x300a7c;
    r224 = [self owner];
    r225 = [(id)r224 viewIfLoaded];
    r226 = [(id)r225 window];
    if (!r226) goto label_0x300a5c;
    r227 = UIApplication.sharedApplication;
    r228 = [(id)r227 applicationState];
    if (((r228 == 0) & 1)) goto label_0x300cf4;

label_0x300a5c: ;
    r229 = [self entryButton];
    r230 = [(id)r229 setHidden:1];
    goto label_0x300b84;

label_0x300a7c: ;
    r231 = [self stopSchedule];
    r232 = [self gesture];
    r233 = [(id)r232 view];
    r234 = [self gesture];
    r235 = [(id)r233 removeGestureRecognizer:r234];
    r236 = [self setGesture:0];
    r237 = [self entryButton];
    r238 = [(id)r237 removeFromSuperview];
    r239 = [self setEntryButton:0];
    r240 = [self setEditorPending:0];
    r241 = [self setGestureArmed:0];
    r242 = [self editor];
    r243 = [(id)r242 setStartAction:0];
    r244 = [self editor];
    r245 = [(id)r244 setStopAction:0];
    r246 = [self editor];
    r247 = [(id)r246 presentingViewController];
    if (!r247) goto label_0x300b84;
    r248 = [self editor];
    r249 = [(id)r248 dismissViewControllerAnimated:0 completion:0];
    if ((*stack_chk_guard) != v8) goto label_0x3014a8;
    return;

label_0x300b98: ;
    r250 = [self guestNoticeRoomID];
    r251 = [self roomID];
    r252 = [(id)r250 isEqualToString:r251];
    if ((r252 & 1)) goto label_0x3009dc;
    r253 = [self setGuestNoticePending:1];
    r254 = [self roomID];
    r255 = [(id)r254 copy];
    *(v29 - 0x100) = /* weak */ self;
    r256 = [self owner];
    r257 = [(id)r256 viewIfLoaded];
    r258 = [(id)r257 window];
    r259 = hook_or_fn_0x1928a4(@"liveGuestEntry", @"已以游客身份进入 · 评论、送礼、福袋和红包等互动暂不可用", r258, &local_0x70);
    goto label_0x3009dc;
    r260 = hook_or_fn_0x190cc4(@"liveTools.longPressEntry", @"已以游客身份进入 · 评论、送礼、福袋和红包等互动暂不可用", r258, &local_0x70);
    r261 = [self gesture];
    if (!(r260 & 1)) goto label_0x300e9c;
    if (!r261) goto label_0x300d50;
    r262 = [self gesture];
    r263 = [(id)r262 view];
    if (((r263 == r255) & 1)) goto label_0x300ee0;

label_0x300d50: ;
    r264 = [self gesture];
    r265 = [(id)r264 view];
    r266 = [self gesture];
    r267 = [(id)r265 removeGestureRecognizer:r266];
    r268 = [[DY778LiveToolsLongPress alloc] initWithTarget:self action:@selector(handleGesture:)];
    r269 = [self setGesture:r268];
    r270 = [self gesture];
    r271 = [(id)r270 setMinimumPressDuration:r268];
    r272 = [self gesture];
    r273 = [(id)r272 setNumberOfTouchesRequired:2];
    r274 = [self gesture];
    r275 = [(id)r274 setCancelsTouchesInView:1];
    r276 = [self gesture];
    r277 = [(id)r276 setAllowableMovement:1];
    r278 = [self gesture];
    r279 = [(id)r278 setDelegate:self];
    r280 = [self gesture];
    r281 = [(id)r280 setAccessibilityLabel:@"双指长按打开定时弹幕"];
    r282 = [self gesture];
    r283 = [(id)r255 addGestureRecognizer:r282];
    goto label_0x300ee0;

label_0x300e9c: ;
    r284 = [(id)r282 view];
    r285 = [self gesture];
    r286 = [(id)r284 removeGestureRecognizer:r285];
    r287 = [self setGesture:0];
    r288 = [self setGestureArmed:0];

label_0x300ee0: ;
    r289 = hook_or_fn_0x190cc4(@"liveTools.floatingEntry");
    r290 = [self entryButton];
    if (!r289) goto label_0x3010d8;
    if (!(r290 == 0)) goto label_0x301024;
    r291 = [[DY778LiveFloatingButton alloc] initWithFrame:CGRectMake(d0, d1, d2, d3)];
    r292 = [self setEntryButton:r291];
    r293 = [self entryButton];
    r294 = [(id)r293 setPositionKey:@"liveTools.schedulerPosition"];
    r295 = [self entryButton];
    r296 = [(id)r295 setDefaultPosition:@"liveTools.schedulerPosition"];
    r297 = [UIImage systemImageNamed:@"clock.badge.checkmark"];
    r298 = [self entryButton];
    r299 = [(id)r298 symbol];
    r300 = [(id)r299 setImage:r297];
    r301 = [self entryButton];
    r302 = [(id)r301 setAccessibilityLabel:@"直播定时弹幕"];
    r303 = [self entryButton];
    r304 = [(id)r303 addTarget:self action:@selector(openEditor) forControlEvents:64];

label_0x301024: ;
    r305 = [self entryButton];
    r306 = [(id)r305 superview];
    if (((r306 == r255) & 1)) goto label_0x301070;
    r307 = [self entryButton];
    r308 = [(id)r255 addSubview:r307];

label_0x301070: ;
    r309 = [self scheduleActive];
    r310 = [self entryButton];
    r311 = [(id)r310 detail];
    r312 = [(id)r311 setText:((r309 != 0) ? @"发送中" : @"弹幕")];
    r313 = hook_or_fn_0x2e3630(r255, ((r309 != 0) ? @"发送中" : @"弹幕"));
    if (!(r313 & 1)) goto label_0x3010ec;
    goto label_0x301144;
    r314 = [(id)r313 removeFromSuperview];
    r315 = [self setEntryButton:0];
    goto label_0x300a74;

label_0x3010ec: ;
    r316 = [self owner];
    r317 = [self roomID];
    r318 = hook_or_fn_0x302d00(r316, r317);
    if (!r318) goto label_0x30113c;
    r319 = [self owner];
    r320 = hook_or_fn_0x2e2910(r319, 0);
    goto label_0x301144;

label_0x30113c: ;

label_0x301144: ;
    r321 = [self entryButton];
    r322 = [(id)r321 setHidden:1];
    if (!0) goto label_0x301164;

label_0x301164: ;
    if ((r313 & 1)) goto label_0x301170;

label_0x301170: ;
    r323 = [self entryButton];
    r324 = [(id)r323 setNeedsLayout];
    r325 = [self entryButton];
    r326 = [(id)r325 fitInParent];
    r327 = [self entryButton];
    r328 = [(id)r255 bringSubviewToFront:r327];
    goto label_0x300a74;

label_0x3011c0: ;
    r329 = [(id)r321 viewIfLoaded];
    r330 = hook_or_fn_0x21e384(r329, r325, r167, 1);
    if (!(r330 & 1)) goto label_0x300288;
    goto label_0x300324;

label_0x3011f8: ;
    r331 = hook_or_fn_0x2db9dc(r316);
    if (!r331) goto label_0x300924;
    r332 = hook_or_fn_0x191df0(r319);
    r333 = hook_or_fn_0x211e1c((v29 - 0x100));
    r334 = [(id)r333 length];
    if (!r334) goto label_0x301460;
    r335 = DY_SDK_CALL(objc_getAssociatedObject, r255, 0x88be5b);
    r336 = hook_or_fn_0x25fa1c(r335, 0x88be5b);
    if (!r335) goto label_0x30133c;
    r337 = [(id)r335 room];
    r338 = [(id)r337 isEqual:r316];
    if (!r338) goto label_0x301348;
    r339 = [(id)r335 account];
    r340 = [(id)r339 isEqual:r333];
    if (!r340) goto label_0x301344;
    r341 = [(id)r335 generation];
    if (r341 != v8) goto label_0x301344;
    r342 = [(id)r335 mask];
    if (!(r342 == r317)) goto label_0x301350;
    r343 = [(id)r335 day];
    r344 = [(id)r343 isEqual:r336];
    if (!r344) goto label_0x301480;
    r345 = [(id)r335 run];
    r346 = [(id)r345 finished];
    if (!r346) goto label_0x301334;
    r347 = [(id)r335 run];
    r348 = [(id)r347 done];
    if (!(r348 & 1)) goto label_0x301480;

label_0x301334: ;
    goto label_0x301458;

label_0x30133c: ;
    goto label_0x301350;

label_0x301348: ;

label_0x301350: ;
    r349 = [(id)r335 run];
    r350 = [(id)r349 cancel];
    if (!r330[0x568]) goto label_0x301398;
    r351 = [r330[0x568] owner];
    if (((r351 == r255) & 1)) goto label_0x301398;
    r352 = [r330[0x568] cancel];

label_0x301398: ;
    r353 = [DY778LampVisit new];
    r354 = [(id)r353 setRoom:r316];
    r355 = [(id)r353 setAccount:r333];
    r356 = [(id)r353 setGeneration:(r351 == r255)];
    r357 = [(id)r353 setMask:r317];
    r358 = [(id)r353 setDay:r336];
    r359 = [DY778LampRun new];
    r360 = [(id)r359 setOwner:r255];
    r361 = [(id)r359 setRoom:r316];
    r362 = [(id)r359 setAccount:r333];
    r363 = [(id)r359 setGeneration:(r351 == r255)];
    r364 = [(id)r359 setMask:r317];
    r365 = [(id)r359 setDay:r336];
    r366 = [(id)r359 setCrossedDay:0];
    r367 = [(id)r353 setRun:r359];
    *(r330 + 0x568) = r359;
    r368 = DY_SDK_CALL(objc_setAssociatedObject, r255, 0x88be5b, r353, 1);
    r369 = [(id)r359 start];
    goto label_0x300924;

label_0x301468: ;
    r370 = DY_SDK_CALL(dispatch_once, 0x88e6d0, __global_block_0x2cf97c);
    goto label_0x2ffd78;

label_0x301480: ;
    r371 = [(id)r359 day];
    r372 = [(id)r371 compare:r336];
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
    [self stopSchedule];
    return;
    r2 = [self active];
    if (!r2) goto label_0x301524;
    r3 = hook_or_fn_0x190cc4(@"liveTools.scheduler", v30);
    if (!r3) goto label_0x301524;
    r4 = [self editorPending];
    if (!(r4 & 1)) goto label_0x30152c;

label_0x301524: ;
    return;

label_0x30152c: ;
    r5 = [self editor];
    r6 = [(id)r5 presentingViewController];
    if (!r6) goto label_0x30156c;

label_0x301550: ;
    return;

label_0x30156c: ;
    r7 = [self owner];
    r8 = [(id)r7 viewIfLoaded];
    r9 = [(id)r8 window];
    if (!r9) goto label_0x3018c4;
    r10 = UIApplication.sharedApplication;
    r11 = [(id)r10 applicationState];
    if (r11) goto label_0x301524;
    r12 = [self owner];
    r13 = [(id)r12 presentedViewController];
    if (r13) goto label_0x3018bc;
    r14 = [self setEditorPending:1];
    r15 = [self roomID];
    r16 = [(id)r15 copy];
    r17 = [DY778LiveToolsEditorController new];
    r18 = [self scheduleText];
    if (r18) goto label_0x301654;
    r19 = hook_or_fn_0x191bfc(@"liveTools.text", 1);
    r20 = [(id)r17 setInitialText:r19];
    if (r18) goto label_0x301664;
    r21 = [self scheduleInterval];
    r22 = [(id)r17 setInitialInterval:r19];
    r23 = [self scheduleActive];
    r24 = [(id)r17 setScheduleActive:r23];
    *(v29 - 0x70) = /* weak */ self;
    r25 = [(id)r17 setStartAction:&local_0x50];
    r26 = [(id)r17 setStopAction:&local_0x28];
    r27 = [(id)r17 setModalPresentationStyle:5];
    r28 = [(id)r17 setModalTransitionStyle:2];
    r29 = [self setEditor:r17];
    r30 = [NSThread isMainThread];
    if ((((r17 != 0) ? @selector(iconOnlyMode) : (0 + 1)) & 1)) goto label_0x301860;
    r31 = [(id)g_data_0x88e870 host];
    if (!r31) goto label_0x301860;
    r32 = [(id)r12 viewIfLoaded];
    r33 = [(id)r32 window];
    r34 = [(id)g_data_0x88e870 host];
    r35 = [(id)r34 viewIfLoaded];
    r36 = [(id)r35 window];
    if (!r33) goto label_0x301858;
    if (!r36) goto label_0x301858;
    if (r36 == r33) goto label_0x301804;
    r37 = [(id)r36 windowScene];
    if (!r37) goto label_0x301858;
    r38 = [(id)r36 windowScene];
    r39 = [(id)r33 windowScene];
    if (r38 != r39) goto label_0x301858;
    r40 = [(id)g_data_0x88e870 host];
    r41 = [(id)g_data_0x88e870 room];
    r42 = hook_or_fn_0x302d00(r40, r41, r17);
    if (!r42) goto label_0x301858;
    r43 = [(id)g_data_0x88e870 panels];
    r44 = [(id)r43 addObject:r17];
    r45 = DY_SDK_CALL(UIAccessibilityIsReduceMotionEnabled, r12, r41, r17);
    r46 = [(id)r12 presentViewController:r17 animated:v3 completion:&local_0x0];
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
    r2 = [self stopSchedule];
    goto label_0x301a10;

label_0x301938: ;
    r3 = hook_or_fn_0x191df0();
    r4 = [self owner];
    r5 = hook_or_fn_0x2f7764(r4);
    r6 = [self active];
    if (!r6) goto label_0x3019f8;
    r7 = [self roomID];
    r8 = hook_or_fn_0x2db9dc(r7);
    if (!r8) goto label_0x3019f4;
    r9 = hook_or_fn_0x190cc4(@"liveTools.scheduler");
    if (!r9) goto label_0x3019f4;
    r10 = [self owner];
    r11 = [(id)r10 viewIfLoaded];
    r12 = [(id)r11 window];
    if (!r12) goto label_0x3019ec;
    r13 = UIApplication.sharedApplication;
    r14 = [(id)r13 applicationState];
    if (!r14) goto label_0x301a28;
    r15 = hook_or_fn_0x192894(@"liveTools", @"当前房间或评论通道尚未就绪，请稍后再试", 0, 0);
    if ((*stack_chk_guard) != (*stack_chk_guard)) goto label_0x301e0c;
    return;
    r16 = [(id)r3 length];
    if (!r16) goto label_0x3019e4;
    r17 = [(id)r3 isEqualToString:@"0"];
    if ((r17 & 1)) goto label_0x3019e4;
    r18 = [self roomID];
    r19 = [(id)r18 UTF8String];
    r20 = [(id)r5 UTF8String];
    r21 = hook_or_fn_0x3027c4(r19, r20, @"0", 0);
    if (!r21) goto label_0x301bb0;
    r22 = [self roomID];
    r23 = hook_or_fn_0x302804(r22, r20, @"0", 0);
    if (!r23) goto label_0x3019f8;
    r24 = [self setAccountID:r3];
    r25 = [NSCharacterSet whitespaceAndNewlineCharacterSet];
    r26 = [text stringByTrimmingCharactersInSet:r25];
    r27 = [(id)r26 length];
    if (!r27) goto label_0x301c08;
    r28 = hook_or_fn_0x3095dc(r26, r20, r25, 0);
    r29 = [self stopSchedule];
    r30 = [self setScheduleText:r28];
    r31 = hook_or_fn_0x191ba4(@"liveTools.sendMode", r20, r28, 0);
    r32 = [self setSendMode:((d0 != 1) ? ((d0 == 2) ? 2 : 0) : (0 + 1))];
    r33 = NSUserDefaults.standardUserDefaults;
    r34 = [(id)r33 objectForKey:@"liveTools.presets"];
    r35 = hook_or_fn_0x3096e8(r34, 0, 1, 0);
    r36 = [self sendMode];
    if (!r36) goto label_0x301bb8;
    r37 = [(id)r35 containsObject:r28];
    if (!(r37 & 1)) goto label_0x301bb8;
    goto label_0x301bdc;
    goto label_0x3019e4;

label_0x301bb8: ;
    r38 = [NSArray arrayWithObjects:&local_0x50 count:1];
    r39 = [self setSchedulePresets:r38];
    if (!1) goto label_0x301bec;

label_0x301bec: ;
    r40 = [self sendMode];
    if (r40 != 2) goto label_0x301c10;
    goto label_0x301c2c;

label_0x301c08: ;
    goto label_0x301e04;

label_0x301c10: ;
    r41 = [self schedulePresets];
    r42 = [(id)r41 indexOfObject:r35];

label_0x301c2c: ;
    r43 = [self setScheduleIndex:v2];
    if (((r40 == 2) & 1)) goto label_0x301c44;
    r44 = [self setScheduleInterval:v2];
    r45 = [self setScheduleActive:1];
    r46 = [self setSentCount:0];
    r47 = hook_or_fn_0x191c70(@"liveTools.text", r35, 0);
    r48 = [self scheduleInterval];
    r49 = [NSNumber numberWithDouble:d0];
    r50 = hook_or_fn_0x191c70(@"liveTools.interval", r49, 0);
    r51 = [self generation];
    *&local_0x48 = /* weak */ self;
    r52 = [self scheduleInterval];
    r53 = [NSTimer timerWithTimeInterval:1 repeats:&local_0x18 block:v4];
    r54 = [self setTimer:r53];
    r55 = [self scheduleInterval];
    r56 = [self timer];
    r57 = [(id)r56 setTolerance:r53];
    r58 = [NSRunLoop mainRunLoop];
    r59 = [self timer];
    r60 = [(id)r58 addTimer:r59 forMode:(*NSRunLoopCommonModes)];
    r61 = [self scheduleInterval];
    r62 = [self intervalText:r59];
    r63 = [NSString stringWithFormat:@"定时弹幕已启动 · 每 %@"];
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
    r1 = [NSString stringWithFormat:@"%.0f 秒"];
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
    r2 = [self active];
    if (!r2) goto label_0x301ec4;
    r3 = [self scheduleActive];
    if (!r3) goto label_0x301ec4;
    r4 = hook_or_fn_0x190cc4(@"liveTools.scheduler", v30);
    if (!r4) goto label_0x301ec4;
    r5 = UIApplication.sharedApplication;
    r6 = [(id)r5 applicationState];
    if (!r6) goto label_0x301edc;

label_0x301ec4: ;
    [self stopSchedule];
    return;

label_0x301edc: ;
    r7 = hook_or_fn_0x191df0();
    r8 = [(id)r7 length];
    if (!r8) goto label_0x302068;
    r9 = [self accountID];
    r10 = [(id)r9 length];
    if (!r10) goto label_0x302064;
    r11 = [self accountID];
    r12 = [(id)r11 isEqualToString:r7];
    if (!(r12 & 1)) goto label_0x302068;
    r13 = [self owner];
    r14 = hook_or_fn_0x2f7764(r13, r7);
    r15 = [self roomID];
    r16 = hook_or_fn_0x2db9dc(r15, r7);
    if (!r16) goto label_0x30207c;
    r17 = [self roomID];
    r18 = [(id)r17 UTF8String];
    r19 = [(id)r14 UTF8String];
    r20 = hook_or_fn_0x3027c4(r18, r19, r7);
    if (!r20) goto label_0x302078;
    r21 = [self owner];
    r22 = [(id)r21 viewIfLoaded];
    r23 = [(id)r22 window];
    if (!r23) goto label_0x302080;
    r24 = [self roomID];
    r25 = hook_or_fn_0x302804(r24, r19, r7);
    r26 = [self schedulePresets];
    r27 = [self scheduleIndex];
    r28 = [self sentCount];
    if (r28) goto label_0x302034;
    r29 = [self sendMode];
    if (r29 != 2) goto label_0x3020c4;
    r30 = [(id)r26 count];
    r31 = [(id)r26 count];
    r32 = [self sendMode];
    if (r32 >= 2) goto label_0x30208c;
    goto label_0x302098;
    r33 = [self stopSchedule];

label_0x30206c: ;
    return;
    r34 = [self stopSchedule];
    goto label_0x30206c;

label_0x30208c: ;
    r35 = DY_SDK_CALL(arc4random_uniform, (r30 - (r27 < r31)));
    r36 = [self sendMode];
    r37 = [(id)r26 count];
    if ((r37 - 0x33) >= -50) goto label_0x3020b8;
    goto label_0x3020c4;

label_0x3020b8: ;
    if ((r37 - 0x33) != -50) goto label_0x302200;

label_0x3020c0: ;

label_0x3020c4: ;
    if (!r25) goto label_0x30233c;
    r38 = [(id)r26 count];
    if (0 >= r38) goto label_0x30233c;
    r39 = [(id)r26 objectAtIndexedSubscript:0];
    r40 = hook_or_fn_0x3029a4(r39, 0);
    if ((r40 & 1)) goto label_0x302330;
    r41 = [(id)r39 length];
    if (!r41) goto label_0x302330;
    r42 = DY_SDK_CALL(NSSelectorFromString, @"initWithState:enterSource:type:", 0);
    r43 = DY_SDK_CALL(class_getInstanceMethod, DY_SDK_CALL(NSClassFromString, @"IESLiveCommentContext"), r42, 0);
    if (!DY_SDK_CALL(NSClassFromString, @"IESLiveCommentContext")) goto label_0x30225c;
    if (!r43) goto label_0x30225c;
    r44 = DY_SDK_CALL(method_getNumberOfArguments, r43, r42, 0);
    if (r44 != 5) goto label_0x302258;
    r45 = objc_msgSend([DY_SDK_CALL(NSClassFromString, @"IESLiveCommentContext") alloc], r42, 0);
    if (!r45) goto label_0x3021f8;
    r46 = hook_or_fn_0x3029e0(r45, @"plainText", r39, 0);
    r47 = [[NSAttributedString alloc] initWithString:r39];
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
    r53 = DY_SDK_CALL(NSSelectorFromString, @"sendComment:commentContext:completion:");
    r54 = hook_or_fn_0x3029ec(r25, r53, "@@@");
    if ((r54 & 1)) goto label_0x302284;
    r55 = DY_SDK_CALL(NSSelectorFromString, @"sendBarrage:commentContext:completion:", r53, "@@@");
    r56 = hook_or_fn_0x3029ec(r25, r55, "@@@");
    if (!(r56 & 1)) goto label_0x3022e0;

label_0x302284: ;
    r57 = objc_msgSend(r25, r55, r39);
    r58 = [self setScheduleIndex:((v8 < 0) ? v8 : (v8 + 1))];
    r59 = [self sentCount];
    r60 = [self setSentCount:(r59 + 1)];
    r61 = hook_or_fn_0x192894(@"liveTools", @"已提交定时弹幕", 0, 0);
    r62 = [[UIImpactFeedbackGenerator alloc] initWithStyle:0];
    r63 = [(id)r62 impactOccurred];
    goto label_0x302350;

label_0x3022e0: ;
    r64 = hook_or_fn_0x190d78(r25, @"store");
    r65 = DY_SDK_CALL(NSSelectorFromString, @"sendCommentWithCommentContext:completion:", @"store");
    r66 = hook_or_fn_0x3029ec(r64, r65, "@@");
    if (!r66) goto label_0x302328;
    r67 = objc_msgSend(r64, r65, 0);
    goto label_0x302298;
    r68 = [(id)r62 stopSchedule];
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
    r1 = [self generation];
    r2 = [self setGeneration:(r1 + 1)];
    r3 = [self timer];
    r4 = [(id)r3 invalidate];
    r5 = [self setTimer:0];
    r6 = [self setScheduleActive:0];
    r7 = [self setSchedulePresets:0];
    r8 = [self editor];
    r9 = [(id)r8 setScheduleActive:0];
    return;
}

// [0x3023c0..0x30246c]
- (void)handleGesture:(id)handleGesture {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11;
    DYVal local_0x8;
    r1 = [handleGesture state];
    if (r1 != 1) goto label_0x302400;
    r2 = [self setGestureArmed:1];
    r3 = [[UIImpactFeedbackGenerator alloc] initWithStyle:0];
    r4 = [(id)r3 impactOccurred];
    goto label_0x302460;
    r5 = [handleGesture state];
    if (r5 != 3) goto label_0x302440;
    r6 = [(id)r3 gestureArmed];
    r7 = [(id)r3 setGestureArmed:0];
    if (!r6) goto label_0x302460;
    r8 = DY_SDK_CALL(dispatch_async, dispatch_main_q, &local_0x8, 0);
    goto label_0x302460;
    r9 = [handleGesture state];
    if (r9 == 4) goto label_0x302458;
    r10 = [handleGesture state];
    if (r10 != 5) goto label_0x302460;
    r11 = [(id)r3 setGestureArmed:0];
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
    r1 = [self active];
    if (!r1) goto label_0x3024ec;
    r2 = hook_or_fn_0x190cc4(@"liveTools.longPressEntry", gestureRecognizerShouldBegin);
    if (!r2) goto label_0x3024ec;
    r3 = [gestureRecognizerShouldBegin numberOfTouches];
    if (r3 != 2) goto label_0x3024ec;
    r4 = [self owner];
    r5 = hook_or_fn_0x2e2910(r4, 0, gestureRecognizerShouldBegin);
    if (!r5) goto label_0x3024e0;
    r6 = hook_or_fn_0x190cc4(@"liveTools.scheduler", 0, gestureRecognizerShouldBegin);
    if (!r6) goto label_0x3024e0;
    r7 = hook_or_fn_0x2dba94(r6, 0, gestureRecognizerShouldBegin);
    if ((r7 & 1)) goto label_0x3024e0;
    r8 = [self editorPending];
    if (!(r8 & 1)) goto label_0x302500;

label_0x3024e0: ;
    goto label_0x3024f0;

label_0x3024ec: ;
    return 0;

label_0x302500: ;
    r9 = [0 editor];
    r10 = [(id)r9 presentingViewController];
    if (!r10) goto label_0x302530;
    goto label_0x30255c;

label_0x302530: ;
    r11 = [0 owner];
    r12 = [(id)r11 presentedViewController];
    goto label_0x3024e4;

label_0x3024e4: ;
label_0x3024f0: ;
label_0x30255c: ;
    return (BOOL)DYVal();
}

// [0x302568..0x3025d0]
- (BOOL)gestureRecognizer:(id)gestureRecognizer shouldReceiveTouch:(id)shouldReceiveTouch {
    DYVal r1, r2, r3, r4;
    r1 = [self owner];
    r2 = hook_or_fn_0x2e2910(r1, shouldReceiveTouch, gestureRecognizer, shouldReceiveTouch);
    if ((r2 & 1)) goto label_0x3025c0;
    r3 = [gestureRecognizer state];
    r4 = [gestureRecognizer setState:((r3 != 0) ? 4 : (4 + 1))];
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
    r1 = [UILongPressGestureRecognizer class];
    r2 = DY_SDK_CALL(objc_opt_isKindOfClass, shouldBeRequiredToFailByGestureRecognizer, r1, gestureRecognizer, shouldBeRequiredToFailByGestureRecognizer);
    if (!(r2 & 1)) goto label_0x30260c;
    r3 = [shouldBeRequiredToFailByGestureRecognizer numberOfTouchesRequired];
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

// [0x302778..0x3027bc]
- (void).cxx_destruct {
    // Compiler-synthesized ARC ivar destructor (.cxx_destruct)
    return;
}

@end
